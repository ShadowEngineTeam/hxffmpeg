#include "player.h"

#ifdef __EMSCRIPTEN__

#include <emscripten.h>

/*
 * WebCodecs for the player keyed by its address. Everything here runs on the main browser thread, which owns
 * WebCodecs and the GPU device; player.c only calls it from hxffmpeg_player_update and _upload.
 *
 * Module.hxffmpeg[key] = {
 *   decoder, config, state (WEB_VIDEO_*), frames: decoded VideoFrames not shown yet, oldest first,
 *   shown: the VideoFrame on screen, gpu: false once a GPU copy failed
 * }
 */

/* $WebGPU only exists when the app links emdawnwebgpu (lime's bgfx does), so it is looked up at run time */
EM_JS_DEPS(hxffmpeg_web, "$GL");

EM_JS(int, web_video_available, (void), {
	return typeof VideoDecoder != "undefined" && typeof EncodedVideoChunk != "undefined" ? 1 : 0;
});

EM_JS(void, web_video_configure, (uintptr_t key, const char *codec, const uint8_t *description, int description_size, int width, int height), {
	var players = Module.hxffmpeg || (Module.hxffmpeg = {});
	var entry = { decoder: null, config: null, state: 0, frames: [], shown: null, gpu: true, needsKey: true };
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

EM_JS(double, web_video_first_timestamp, (uintptr_t key), {
	var entry = Module.hxffmpeg && Module.hxffmpeg[key];
	if (!entry || entry.frames.length == 0) return -1;
	var first = entry.frames[0].timestamp;
	for (var i = 1; i < entry.frames.length; i++) first = Math.min(first, entry.frames[i].timestamp);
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
	var keep = [];
	var chosen = best >= 0 ? frames[best] : null;
	for (var i = 0; i < frames.length; i++)
	{
		var frame = frames[i];
		if (frame === chosen) continue;
		if (frame.timestamp < not_before - 1000 || (chosen && frame.timestamp < chosen.timestamp)) frame.close();
		else keep.push(frame);
	}
	entry.frames = keep;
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
		device.pushErrorScope("validation");
		try
		{
			device.queue.copyExternalImageToTexture({ source: frame }, { texture: WebGPU.getJsObject(texture) }, [width, height]);
		}
		catch (error)
		{
			entry.gpu = false;
		}
		device.popErrorScope().then(function(error) {
			if (error)
			{
				console.error("hxffmpeg: " + error.message);
				entry.gpu = false;
			}
		});
		return entry.gpu ? 1 : -1;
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
	if (entry.decoder && entry.decoder.state != "closed") entry.decoder.close();
});

#else

/* No WebCodecs here: every video is decoded by FFmpeg */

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

double web_video_first_timestamp(uintptr_t key)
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

int web_video_upload(uintptr_t key, int renderer, double texture, int width, int height)
{
	return -1;
}

void web_video_dispose(uintptr_t key)
{
}

#endif
