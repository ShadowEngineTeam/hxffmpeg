#include "web.h"

#ifdef __EMSCRIPTEN__

#include <emscripten.h>

/*
 * WebCodecs for the player keyed by its address. Everything here runs on the main browser thread, which owns
 * WebCodecs and the GPU device; the player only calls it from hxffmpeg_player_update and _upload.
 *
 * Module.hxffmpeg[key] = {
 *   decoder, config, state (WEB_VIDEO_*), frames: decoded VideoFrames not shown yet, oldest first,
 *   shown: the VideoFrame on screen, gpu: false once a GPU copy failed
 * }
 */

/* $WebGPU only exists when the app links emdawnwebgpu (lime's bgfx does), so it is looked up at run time */
EM_JS_DEPS(hxffmpeg_web, "$GL");

EM_JS(int, web_video_available_js, (void), {
	return typeof VideoDecoder != "undefined" && typeof EncodedVideoChunk != "undefined" ? 1 : 0;
});

/* A real definition, so the linker pulls this object (and its EM_JS imports) out of a static archive */
int web_video_available(void)
{
	return web_video_available_js();
}

EM_JS(void, web_video_configure, (uintptr_t key, const char *codec, const uint8_t *description, int description_size, int width, int height), {
	var players = Module.hxffmpeg || (Module.hxffmpeg = {});
	var entry = { decoder: null, config: null, state: 0, frames: [], shown: null, gpu: true, needsKey: true, generation: 0 };
	players[key] = entry;

	var config = { codec: UTF8ToString(codec), codedWidth: width, codedHeight: height, optimizeForLatency: false };
	if (description && description_size > 0) config.description = HEAPU8.slice(description, description + description_size);

	var tryConfig = function(acceleration) {
		var candidate = Object.assign({}, config, { hardwareAcceleration: acceleration });
		return VideoDecoder.isConfigSupported(candidate).then(function(result) {
			return result.supported ? candidate : null;
		}, function() {
			return null;
		});
	};

	tryConfig("prefer-hardware").then(function(hardware) {
		if (hardware) return { config: hardware, state: 1 };
		return tryConfig("no-preference").then(function(software) {
			return software ? { config: software, state: 2 } : null;
		});
	}).then(function(chosen) {
		if (players[key] !== entry) return;
		if (!chosen)
		{
			entry.state = 3;
			return;
		}
		try
		{
			entry.decoder = new VideoDecoder({
				output: function(frame) {
					if (players[key] !== entry) { frame.close(); return; }
					entry.frames.push(frame);
				},
				error: function(error) {
					console.error("hxffmpeg: " + error);
					entry.state = 4;
				}
			});
			entry.decoder.configure(chosen.config);
			entry.config = chosen.config;
			entry.state = chosen.state;
		}
		catch (error)
		{
			console.error("hxffmpeg: " + error);
			entry.state = 3;
		}
	});
});

EM_JS(int, web_video_state, (uintptr_t key), {
	var entry = Module.hxffmpeg && Module.hxffmpeg[key];
	return entry ? entry.state : 3;
});

EM_JS(int, web_video_pending, (uintptr_t key), {
	var entry = Module.hxffmpeg && Module.hxffmpeg[key];
	if (!entry || !entry.decoder || entry.decoder.state == "closed") return 0;
	return entry.decoder.decodeQueueSize + entry.frames.length;
});

EM_JS(void, web_video_decode, (uintptr_t key, const uint8_t *data, int size, double timestamp, int keyframe), {
	var entry = Module.hxffmpeg && Module.hxffmpeg[key];
	if (!entry || !entry.decoder || entry.decoder.state != "configured") return;
	/* After a reset the decoder needs a keyframe first */
	if (entry.needsKey && !keyframe) return;
	entry.needsKey = false;
	try
	{
		/* A copy: the wasm memory is shared between threads, which a chunk does not take everywhere */
		entry.decoder.decode(new EncodedVideoChunk({ type: keyframe ? "key" : "delta", timestamp: timestamp, data: HEAPU8.slice(data, data + size) }));
	}
	catch (error)
	{
		console.error("hxffmpeg: " + error);
		entry.state = 4;
	}
});

EM_JS(void, web_video_reset, (uintptr_t key), {
	var entry = Module.hxffmpeg && Module.hxffmpeg[key];
	if (!entry) return;
	entry.generation++;
	if (entry.bitmap) entry.bitmap.close();
	entry.bitmap = entry.bitmapOf = null;
	entry.frames.forEach(function(frame) { frame.close(); });
	entry.frames = [];
	if (entry.shown) { entry.shown.close(); entry.shown = null; }
	if (entry.decoder && entry.decoder.state != "closed")
	{
		entry.decoder.reset();
		entry.decoder.configure(entry.config);
	}
	entry.needsKey = true;
});

EM_JS(void, web_video_flush, (uintptr_t key), {
	var entry = Module.hxffmpeg && Module.hxffmpeg[key];
	if (entry && entry.decoder && entry.decoder.state == "configured")
	{
		entry.decoder.flush().catch(function() {});
		/* After a flush the next chunk has to be a keyframe, as after a reset */
		entry.needsKey = true;
	}
});

/* The earliest frame from not_before on; frames before it (decoded from the keyframe before a seek's target) are closed */
EM_JS(double, web_video_first_timestamp, (uintptr_t key, double not_before), {
	var entry = Module.hxffmpeg && Module.hxffmpeg[key];
	if (!entry) return -1;
	var first = -1;
	entry.frames = entry.frames.filter(function(frame) {
		if (frame.timestamp < not_before - 1000)
		{
			frame.close();
			return false;
		}
		if (first < 0 || frame.timestamp < first) first = frame.timestamp;
		return true;
	});
	return first;
});

EM_JS(int, web_video_select, (uintptr_t key, double clock, double not_before), {
	var entry = Module.hxffmpeg && Module.hxffmpeg[key];
	if (!entry) return 0;
	var frames = entry.frames;
	var best = -1;
	for (var i = 0; i < frames.length; i++)
	{
		var timestamp = frames[i].timestamp;
		if (timestamp <= clock && timestamp >= not_before - 1000 && (best < 0 || timestamp > frames[best].timestamp)) best = i;
	}
	/* Frames before the one to show, or before a seek's target, are closed unseen */
	var kept = 0;
	var chosen = best >= 0 ? frames[best] : null;
	for (var i = 0; i < frames.length; i++)
	{
		var frame = frames[i];
		if (frame === chosen) continue;
		if (frame.timestamp < not_before - 1000 || (chosen && frame.timestamp <= chosen.timestamp)) frame.close();
		else frames[kept++] = frame;
	}
	frames.length = kept;
	if (!chosen) return 0;
	if (entry.shown) entry.shown.close();
	entry.shown = chosen;
	return 1;
});

EM_JS(int, web_video_has_frame, (uintptr_t key), {
	var entry = Module.hxffmpeg && Module.hxffmpeg[key];
	return entry && entry.shown ? 1 : 0;
});

EM_JS(int, web_video_upload, (uintptr_t key, int renderer, double texture, int width, int height), {
	var entry = Module.hxffmpeg && Module.hxffmpeg[key];
	if (!entry || !entry.shown) return 0;
	var frame = entry.shown;
	/* bgfx makes the texture on its next frame; until then there is nothing to copy into, which is not a failure */
	if (!texture) return 0;
	if (frame.displayWidth != width || frame.displayHeight != height || !entry.gpu) return -1;

	if (renderer == 1)
	{
		var device = Module.preinitializedWebGPUDevice;
		if (!device || typeof WebGPU == "undefined") return -1;
		var target;
		try
		{
			target = WebGPU.getJsObject(texture);
		}
		catch (error)
		{
			entry.gpu = false;
			return -1;
		}
		/*
		 * The frame goes to a RENDER_ATTACHMENT texture of our own (bgfx's are not, and copyExternalImageToTexture needs it), then across.
		 * Some browsers (Firefox) take no VideoFrame there: they get an ImageBitmap of it instead, made a frame ahead.
		 */
		var source = frame;
		var again = false;
		if (entry.gpuMode == 1)
		{
			if (entry.bitmapOf !== frame && !entry.bitmapPending)
			{
				var of = frame;
				var generation = entry.generation;
				entry.bitmapPending = true;
				createImageBitmap(frame).then(function(bitmap) {
					entry.bitmapPending = false;
					if (Module.hxffmpeg[key] !== entry || entry.generation !== generation)
					{
						bitmap.close();
						return;
					}
					if (entry.bitmap) entry.bitmap.close();
					entry.bitmap = bitmap;
					entry.bitmapOf = of;
					entry.bitmapShown = false;
				}, function(error) {
					entry.bitmapPending = false;
					if (Module.hxffmpeg[key] !== entry || entry.generation !== generation) return;
					console.error("hxffmpeg: " + error);
					entry.gpu = false;
				});
			}
			/* Until the bitmap of this frame is shown, the player asks again each frame */
			again = entry.bitmapOf !== frame;
			if (!entry.bitmap || entry.bitmapShown) return 0;
			source = entry.bitmap;
			entry.bitmapShown = true;
		}
		var staging = entry.staging;
		/* The first copies of each kind are checked for validation errors; after that a promise a frame is not worth it */
		var checking = (entry.gpuChecks || 0) < 4;
		if (checking) device.pushErrorScope("validation");
		var failed = null;
		try
		{
			if (!staging || staging.width != width || staging.height != height || staging.format != target.format)
			{
				if (staging) staging.destroy();
				staging = entry.staging = device.createTexture({
					size: [width, height],
					format: target.format,
					usage: GPUTextureUsage.RENDER_ATTACHMENT | GPUTextureUsage.COPY_DST | GPUTextureUsage.COPY_SRC
				});
			}
			device.queue.copyExternalImageToTexture({ source: source }, { texture: staging }, [width, height]);
			var encoder = device.createCommandEncoder();
			encoder.copyTextureToTexture({ texture: staging }, { texture: target }, [width, height]);
			device.queue.submit([encoder.finish()]);
		}
		catch (error)
		{
			failed = error;
		}
		var mode = entry.gpuMode || 0;
		var fail = function(error) {
			if ((entry.gpuMode || 0) != mode) return;
			console.warn("hxffmpeg: " + (mode == 0 ? "no VideoFrame copies, trying ImageBitmap: " : "no GPU copies: ") + (error.message || error));
			if (mode == 0)
			{
				entry.gpuMode = 1;
				entry.gpuChecks = 0;
			}
			else
				entry.gpu = false;
		};
		if (checking)
		{
			entry.gpuChecks = (entry.gpuChecks || 0) + 1;
			device.popErrorScope().then(function(error) { if (error) fail(error); }, function() {});
		}
		if (failed)
		{
			fail(failed);
			/* With ImageBitmap next, nothing is shown this time; without, the frame is read back */
			return entry.gpu ? 0 : -1;
		}
		return again ? 2 : 1;
	}

	if (renderer == 2)
	{
		var gl = GLctx;
		var glTexture = GL.textures[texture];
		if (!gl || !glTexture) return -1;
		/* bgfx keeps its own idea of this state, so everything touched is put back */
		var bound = gl.getParameter(gl.TEXTURE_BINDING_2D);
		var unpackBuffer = gl.getParameter(gl.PIXEL_UNPACK_BUFFER_BINDING);
		var alignment = gl.getParameter(gl.UNPACK_ALIGNMENT);
		var rowLength = gl.getParameter(gl.UNPACK_ROW_LENGTH);
		var skipRows = gl.getParameter(gl.UNPACK_SKIP_ROWS);
		var skipPixels = gl.getParameter(gl.UNPACK_SKIP_PIXELS);
		var flipY = gl.getParameter(gl.UNPACK_FLIP_Y_WEBGL);
		var premultiply = gl.getParameter(gl.UNPACK_PREMULTIPLY_ALPHA_WEBGL);
		var ok = true;
		try
		{
			gl.bindBuffer(gl.PIXEL_UNPACK_BUFFER, null);
			gl.pixelStorei(gl.UNPACK_ALIGNMENT, 4);
			gl.pixelStorei(gl.UNPACK_ROW_LENGTH, 0);
			gl.pixelStorei(gl.UNPACK_SKIP_ROWS, 0);
			gl.pixelStorei(gl.UNPACK_SKIP_PIXELS, 0);
			gl.pixelStorei(gl.UNPACK_FLIP_Y_WEBGL, false);
			gl.pixelStorei(gl.UNPACK_PREMULTIPLY_ALPHA_WEBGL, false);
			gl.bindTexture(gl.TEXTURE_2D, glTexture);
			gl.texSubImage2D(gl.TEXTURE_2D, 0, 0, 0, width, height, gl.RGBA, gl.UNSIGNED_BYTE, frame);
		}
		catch (error)
		{
			console.error("hxffmpeg: " + error);
			ok = false;
		}
		gl.bindTexture(gl.TEXTURE_2D, bound);
		gl.bindBuffer(gl.PIXEL_UNPACK_BUFFER, unpackBuffer);
		gl.pixelStorei(gl.UNPACK_ALIGNMENT, alignment);
		gl.pixelStorei(gl.UNPACK_ROW_LENGTH, rowLength);
		gl.pixelStorei(gl.UNPACK_SKIP_ROWS, skipRows);
		gl.pixelStorei(gl.UNPACK_SKIP_PIXELS, skipPixels);
		gl.pixelStorei(gl.UNPACK_FLIP_Y_WEBGL, flipY);
		gl.pixelStorei(gl.UNPACK_PREMULTIPLY_ALPHA_WEBGL, premultiply);
		if (!ok) entry.gpu = false;
		return ok ? 1 : -1;
	}

	return -1;
});

EM_JS(void, web_video_dispose, (uintptr_t key), {
	var entry = Module.hxffmpeg && Module.hxffmpeg[key];
	if (!entry) return;
	delete Module.hxffmpeg[key];
	entry.frames.forEach(function(frame) { frame.close(); });
	if (entry.shown) entry.shown.close();
	if (entry.staging) entry.staging.destroy();
	if (entry.bitmap) entry.bitmap.close();
	if (entry.decoder && entry.decoder.state != "closed") entry.decoder.close();
});

/* The frame on screen as RGBA, for when the GPU could not take it; 0 when there is none */
EM_JS(int, web_video_read, (uintptr_t key, uint8_t *out, int width, int height), {
	var entry = Module.hxffmpeg && Module.hxffmpeg[key];
	if (!entry || !entry.shown) return 0;
	try
	{
		if (!entry.canvas || entry.canvas.width != width || entry.canvas.height != height)
		{
			entry.canvas = new OffscreenCanvas(width, height);
			entry.context = entry.canvas.getContext("2d", { willReadFrequently: true });
		}
		entry.context.drawImage(entry.shown, 0, 0, width, height);
		HEAPU8.set(entry.context.getImageData(0, 0, width, height).data, out);
		return 1;
	}
	catch (error)
	{
		return 0;
	}
});

/*
 * Audio: Module.hxffmpegAudio[key] = { decoder, state (WEB_VIDEO_*), data: decoded AudioData not taken yet, needsKey }
 * Every audio chunk can start decoding, so all are given as key chunks.
 */

EM_JS(int, web_audio_available, (void), {
	return typeof AudioDecoder != "undefined" && typeof EncodedAudioChunk != "undefined" ? 1 : 0;
});

EM_JS(void, web_audio_configure, (uintptr_t key, const char *codec, const uint8_t *description, int description_size, int rate, int channels), {
	var players = Module.hxffmpegAudio || (Module.hxffmpegAudio = {});
	/* outputs counts the AudioData decoded, for debugging */
	var entry = { decoder: null, config: null, state: 0, data: [], outputs: 0 };
	players[key] = entry;

	var config = { codec: UTF8ToString(codec), sampleRate: rate, numberOfChannels: channels };
	if (description && description_size > 0) config.description = HEAPU8.slice(description, description + description_size);

	AudioDecoder.isConfigSupported(config).then(function(result) {
		return result.supported ? result.config || config : null;
	}, function() {
		return null;
	}).then(function(chosen) {
		if (players[key] !== entry) return;
		if (!chosen)
		{
			entry.state = 3;
			return;
		}
		try
		{
			entry.decoder = new AudioDecoder({
				output: function(data) {
					if (players[key] !== entry) { data.close(); return; }
					entry.outputs++;
					entry.data.push(data);
				},
				error: function(error) {
					console.error("hxffmpeg: " + error);
					entry.state = 4;
				}
			});
			entry.decoder.configure(chosen);
			entry.config = chosen;
			/* AudioDecoder has no hardware preference; the browser picks */
			entry.state = 1;
		}
		catch (error)
		{
			console.error("hxffmpeg: " + error);
			entry.state = 3;
		}
	});
});

EM_JS(int, web_audio_state, (uintptr_t key), {
	var entry = Module.hxffmpegAudio && Module.hxffmpegAudio[key];
	return entry ? entry.state : 3;
});

EM_JS(int, web_audio_pending, (uintptr_t key), {
	var entry = Module.hxffmpegAudio && Module.hxffmpegAudio[key];
	if (!entry || !entry.decoder) return 0;
	return entry.decoder.decodeQueueSize + entry.data.length;
});

EM_JS(void, web_audio_decode, (uintptr_t key, const uint8_t *data, int size, double timestamp), {
	var entry = Module.hxffmpegAudio && Module.hxffmpegAudio[key];
	if (!entry || !entry.decoder || entry.decoder.state != "configured" || entry.state > 2) return;
	try
	{
		entry.decoder.decode(new EncodedAudioChunk({ type: "key", timestamp: timestamp, data: HEAPU8.slice(data, data + size) }));
	}
	catch (error)
	{
		console.error("hxffmpeg: " + error);
		entry.state = 4;
	}
});

EM_JS(void, web_audio_reset, (uintptr_t key), {
	var entry = Module.hxffmpegAudio && Module.hxffmpegAudio[key];
	if (!entry) return;
	entry.data.forEach(function(data) { data.close(); });
	entry.data = [];
	if (!entry.decoder || entry.decoder.state == "closed") return;
	/* reset() forgets the configuration, so it is given again */
	try
	{
		entry.decoder.reset();
		entry.decoder.configure(entry.config);
	}
	catch (error)
	{
		console.error("hxffmpeg: " + error);
		entry.state = 4;
	}
});

EM_JS(void, web_audio_flush, (uintptr_t key), {
	var entry = Module.hxffmpegAudio && Module.hxffmpegAudio[key];
	if (!entry || !entry.decoder || entry.decoder.state != "configured") return;
	entry.decoder.flush().catch(function() {});
});

EM_JS(int, web_audio_peek, (uintptr_t key, int *frames, int *channels, int *rate, double *timestamp), {
	var entry = Module.hxffmpegAudio && Module.hxffmpegAudio[key];
	if (!entry || entry.data.length == 0) return 0;
	var data = entry.data[0];
	HEAP32[frames >> 2] = data.numberOfFrames;
	HEAP32[channels >> 2] = data.numberOfChannels;
	HEAP32[rate >> 2] = data.sampleRate;
	HEAPF64[timestamp >> 3] = data.timestamp;
	return 1;
});

EM_JS(void, web_audio_take, (uintptr_t key, float *out), {
	var entry = Module.hxffmpegAudio && Module.hxffmpegAudio[key];
	if (!entry || entry.data.length == 0) return;
	var data = entry.data.shift();
	var frames = data.numberOfFrames;
	var channels = data.numberOfChannels;

	if (out)
	{
		var plane = new Float32Array(frames);
		for (var c = 0; c < channels; c++)
		{
			try
			{
				data.copyTo(plane, { planeIndex: c, format: "f32-planar" });
			}
			catch (error)
			{
				/* Browsers that can not convert: read the native format and convert here */
				var format = data.format;
				var interleaved = format.indexOf("-planar") < 0;
				var base = format.replace("-planar", "");
				var options = { planeIndex: interleaved ? 0 : c };
				var bytes = new ArrayBuffer(data.allocationSize(options));
				data.copyTo(bytes, options);
				var source = base == "f32" ? new Float32Array(bytes) : base == "s16" ? new Int16Array(bytes) : base == "s32" ? new Int32Array(bytes) : new Uint8Array(bytes);
				var scale = base == "f32" ? 1 : base == "s16" ? 1 / 32768 : base == "s32" ? 1 / 2147483648 : 1 / 128;
				var bias = base == "u8" ? 128 : 0;
				for (var i = 0; i < frames; i++) plane[i] = (source[interleaved ? i * channels + c : i] - bias) * scale;
			}
			HEAPF32.set(plane, (out >> 2) + c * frames);
		}
	}

	data.close();
});

EM_JS(void, web_audio_dispose, (uintptr_t key), {
	var entry = Module.hxffmpegAudio && Module.hxffmpegAudio[key];
	if (!entry) return;
	delete Module.hxffmpegAudio[key];
	entry.data.forEach(function(data) { data.close(); });
	if (entry.decoder && entry.decoder.state != "closed") entry.decoder.close();
});

#else

/* No WebCodecs here: every video is decoded by FFmpeg */

extern "C"
{

int web_video_available(void)
{
	return 0;
}

void web_video_configure(uintptr_t key, const char *codec, const uint8_t *description, int description_size, int width, int height)
{
}

int web_video_state(uintptr_t key)
{
	return WEB_VIDEO_UNSUPPORTED;
}

int web_video_pending(uintptr_t key)
{
	return 0;
}

void web_video_decode(uintptr_t key, const uint8_t *data, int size, double timestamp, int keyframe)
{
}

void web_video_reset(uintptr_t key)
{
}

void web_video_flush(uintptr_t key)
{
}

double web_video_first_timestamp(uintptr_t key, double not_before)
{
	return -1;
}

int web_video_select(uintptr_t key, double clock, double not_before)
{
	return 0;
}

int web_video_has_frame(uintptr_t key)
{
	return 0;
}

int web_video_read(uintptr_t key, uint8_t *out, int width, int height)
{
	return 0;
}

int web_video_upload(uintptr_t key, int renderer, double texture, int width, int height)
{
	return -1;
}

void web_video_dispose(uintptr_t key)
{
}

int web_audio_available(void)
{
	return 0;
}

void web_audio_configure(uintptr_t key, const char *codec, const uint8_t *description, int description_size, int rate, int channels)
{
}

int web_audio_state(uintptr_t key)
{
	return WEB_VIDEO_UNSUPPORTED;
}

int web_audio_pending(uintptr_t key)
{
	return 0;
}

void web_audio_decode(uintptr_t key, const uint8_t *data, int size, double timestamp)
{
}

void web_audio_reset(uintptr_t key)
{
}

void web_audio_flush(uintptr_t key)
{
}

int web_audio_peek(uintptr_t key, int *frames, int *channels, int *rate, double *timestamp)
{
	return 0;
}

void web_audio_take(uintptr_t key, float *out)
{
}

void web_audio_dispose(uintptr_t key)
{
}
}

#endif
