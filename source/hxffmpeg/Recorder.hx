package hxffmpeg;

#if !cpp
#error 'hxffmpeg supports only C++ target platforms.'
#end

#if !HXFFMPEG_ENCODE
#error 'hxffmpeg.Recorder needs -D HXFFMPEG_ENCODE.'
#end

import haxe.io.Bytes;

/** How a `Recorder` encodes; every field is optional. */
typedef RecorderOptions =
{
	/**
	 * The video encoder: `h264` (also `libx264`, `x264`, `avc`), `hevc` (also `libx265`, `x265`, `h265`), `av1`,
	 * `vp8`, `vp9`, `vvc` (also `h266`), `evc`, `webp`, `jpeg2000`, `prores`, `ffv1`, `mjpeg`, `png`, `gif`, or any FFmpeg
	 * encoder's name. The aliases try the device's hardware encoders first, then OpenH264, Kvazaar, SVT-AV1 or
	 * libvpx. Defaults by the file's extension.
	 */
	?videoCodec:String,

	/** Video bits per second; `0` picks one from the size and frame rate. */
	?videoBitrate:Int,

	/** Whether the aliases may use hardware encoders; `true` by default. */
	?hardware:Bool,

	/**
	 * The audio encoder: `aac`, `opus`, `vorbis`, `mp3`, `flac`, `alac`, `ac3`, `lc3`, `codec2`, `speex`, `ilbc`,
	 * `gsm`, `pcm_s16le`, `none`, or any FFmpeg encoder's name. Defaults by the file's extension.
	 */
	?audioCodec:String,

	/** Audio bits per second; `0` for the encoder's default. */
	?audioBitrate:Int,

	/** The sample rate of the audio given to `addAudio`; `44100` by default. */
	?sampleRate:Int,

	/** The channels of the audio given to `addAudio`, 1 or 2; `2` by default. */
	?channels:Int,

	/** FFmpeg options for the video encoder, such as `preset=p4:rc=vbr`. */
	?videoOptions:String,

	/** Whether frames are given bottom row first, as OpenGL reads them. */
	?flipY:Bool,

	/**
	 * Whether `addVideo` drops a frame rather than wait when the encoder falls behind; for recording while
	 * playing. Rendering a song offline wants every frame: leave it `false`.
	 */
	?realtime:Bool,

	/**
	 * An FFmpeg `-vf` graph for the frames, such as `scale=1280:-2,fps=30`; the encoder takes its size and rate.
	 * Needs `-D HXFFMPEG_FILTERS`. With `filterDevice`, hardware filters work too: `format=nv12,hwupload,scale_vaapi=1280:720`
	 * hands the frames to `h264_vaapi` on the device.
	 */
	?videoFilter:String,

	/** An FFmpeg `-af` graph for the audio, such as `loudnorm`. Needs `-D HXFFMPEG_FILTERS`. */
	?audioFilter:String,

	/** A device for hardware filters, `type` or `type:device`, as `-filter_hw_device`: `vaapi`, `vulkan`, `cuda`... */
	?filterDevice:String,

	/**
	 * The container, as FFmpeg's `-f`, when the extension does not say it. With `-D HXFFMPEG_DEVICES` also an output
	 * device, the path then naming what it opens: `pulse`, `alsa`, `v4l2`, `fbdev`, `oss`, `audiotoolbox`.
	 */
	?format:String,
}

/**
 * Encodes frames and audio to a file, on a thread of its own: MP4, MOV, MKV, WebM, AVI, FLV, MPEG-TS, IVF, GIF,
 * APNG, WebP, an image sequence (`frame%04d.png`), or audio alone to WAV, MP3, Ogg, Opus, FLAC or AAC, by the
 * file's extension. An `srt://` or `rist://` address streams MPEG-TS.
 *
 * Only free encoders are built: OpenH264, Kvazaar, SVT-AV1, VVenC, libvpx, libwebp, OpenJPEG, Opus, Vorbis, LAME,
 * FFmpeg's own and the system's hardware encoders (NVENC, Quick Sync, AMF, VA-API, Vulkan, Media Foundation, D3D12,
 * VideoToolbox, AudioToolbox, MediaCodec).
 */
#if (dce == "no")
@:buildXml('<include name="${haxelib:hxffmpeg}/project/Build.xml" />')
#else
@:buildXml('<set name="HXFFMPEG_DCE" value="1" /><include name="${haxelib:hxffmpeg}/project/Build.xml" />')
#end
class Recorder
{
	/** Why the recorder failed, or which encoders could not open before one did. */
	public var error(get, never):Null<String>;

	/** The video encoder in use, such as `h264_nvenc` or `libopenh264`. */
	public var videoCodec(get, never):Null<String>;

	/** The audio encoder in use. */
	public var audioCodec(get, never):Null<String>;

	/** Frames dropped in realtime mode because the encoder fell behind. */
	public var droppedFrames(get, never):Int;

	@:noCompletion
	private var handle:Null<cpp.Star<NativeRecorder>>;

	@:noCompletion
	private var text:Bytes = Bytes.alloc(512);

	/** Initializes a Recorder object. */
	public function new():Void
	{
		handle = NativeRecorderApi.create();
	}

	/**
	 * Opens the file and its encoders.
	 *
	 * @param path The file; its extension picks the container.
	 * @param width The frames' width.
	 * @param height The frames' height.
	 * @param fps Frames per second.
	 * @param options How to encode.
	 * @return Whether it started; see `error` if not.
	 */
	public function start(path:String, width:Int, height:Int, fps:Int, ?options:RecorderOptions):Bool
	{
		if (handle == null)
			return false;

		final o:RecorderOptions = options != null ? options : {};
		final videoCodec:String = o.videoCodec != null ? o.videoCodec : '';
		final videoOptions:String = o.videoOptions != null ? o.videoOptions : '';
		final audioCodec:String = o.audioCodec != null ? o.audioCodec : '';
		final videoBitrate:Float = o.videoBitrate != null ? o.videoBitrate : 0;
		final audioBitrate:Float = o.audioBitrate != null ? o.audioBitrate : 0;
		final sampleRate:Int = o.sampleRate != null ? o.sampleRate : 44100;
		final channels:Int = o.channels != null ? o.channels : 2;
		final videoFilter:String = o.videoFilter != null ? o.videoFilter : '';
		final audioFilter:String = o.audioFilter != null ? o.audioFilter : '';
		final filterDevice:String = o.filterDevice != null ? o.filterDevice : '';
		final format:String = o.format != null ? o.format : '';

		return NativeRecorderApi.start(handle, path, width, height, fps, videoCodec, videoBitrate, o.hardware != false ? 1 : 0, videoOptions, audioCodec,
			audioBitrate, sampleRate, channels, o.flipY == true ? 1 : 0, o.realtime == true ? 1 : 0, videoFilter, audioFilter, filterDevice,
			format) != 0;
	}

	/**
	 * Adds a frame of RGBA pixels, `width * height * 4` bytes.
	 *
	 * @param pixels The frame.
	 * @param time When it shows, in milliseconds; leave it out for the next frame.
	 * @return Whether it was taken.
	 */
	public function addVideo(pixels:Bytes, time:Float = -1):Bool
	{
		if (handle == null)
			return false;

		return NativeRecorderApi.addVideo(handle, cast cpp.NativeArray.address(pixels.getData(), 0).raw, pixels.length, time) != 0;
	}

	/**
	 * Adds interleaved signed 16 bit samples at the rate and channels given to `start`.
	 *
	 * @param samples The audio.
	 * @param frames How many frames of it; all of `samples` by default.
	 * @return Whether it was taken.
	 */
	public function addAudio(samples:Bytes, frames:Int = -1):Bool
	{
		if (handle == null)
			return false;

		return NativeRecorderApi.addAudio(handle, cast cpp.NativeArray.address(samples.getData(), 0).raw, samples.length, frames) != 0;
	}

	/**
	 * Encodes what is left and closes the file. Waits for the encoder.
	 *
	 * @return Whether the whole file was written.
	 */
	public function finish():Bool
	{
		return handle != null && NativeRecorderApi.finish(handle) != 0;
	}

	/** Closes the file if open and frees the recorder; the object does nothing after. */
	public function dispose():Void
	{
		if (handle != null)
		{
			NativeRecorderApi.destroy(handle);

			handle = null;
		}
	}

	@:noCompletion
	private function readText(which:Int):Null<String>
	{
		if (handle == null || NativeRecorderApi.text(handle, which, cast cpp.NativeArray.address(text.getData(), 0).raw, text.length) == 0)
			return null;

		var end:Int = 0;

		while (end < text.length && text.get(end) != 0)
			end++;

		return text.getString(0, end);
	}

	@:noCompletion
	private function get_error():Null<String>
	{
		return readText(0);
	}

	@:noCompletion
	private function get_videoCodec():Null<String>
	{
		return readText(1);
	}

	@:noCompletion
	private function get_audioCodec():Null<String>
	{
		return readText(2);
	}

	@:noCompletion
	private function get_droppedFrames():Int
	{
		return handle != null ? NativeRecorderApi.dropped(handle) : 0;
	}
}

@:include('hxffmpeg.h')
@:native('HxFFmpegRecorder')
@:unreflective
private extern class NativeRecorder {}

/** The functions of `project/src/recorder.cpp`. */
@:include('hxffmpeg.h')
@:unreflective
private extern class NativeRecorderApi
{
	@:native('hxffmpeg_recorder_create')
	static function create():cpp.Star<NativeRecorder>;

	@:native('hxffmpeg_recorder_start')
	static function start(rec:cpp.Star<NativeRecorder>, path:cpp.ConstCharStar, width:Int, height:Int, fps:Int, videoCodec:cpp.ConstCharStar,
		videoBitrate:Float, hardware:Int, videoOptions:cpp.ConstCharStar, audioCodec:cpp.ConstCharStar, audioBitrate:Float, sampleRate:Int, channels:Int,
		flip:Int, realtime:Int, videoFilter:cpp.ConstCharStar, audioFilter:cpp.ConstCharStar, filterDevice:cpp.ConstCharStar,
		format:cpp.ConstCharStar):Int;

	@:native('hxffmpeg_recorder_add_video')
	static function addVideo(rec:cpp.Star<NativeRecorder>, pixels:cpp.RawPointer<cpp.UInt8>, size:Int, time:Float):Int;

	@:native('hxffmpeg_recorder_add_audio')
	static function addAudio(rec:cpp.Star<NativeRecorder>, samples:cpp.RawPointer<cpp.UInt8>, size:Int, frames:Int):Int;

	@:native('hxffmpeg_recorder_finish')
	static function finish(rec:cpp.Star<NativeRecorder>):Int;

	@:native('hxffmpeg_recorder_dropped')
	static function dropped(rec:cpp.Star<NativeRecorder>):Int;

	@:native('hxffmpeg_recorder_text')
	static function text(rec:cpp.Star<NativeRecorder>, which:Int, out:cpp.RawPointer<cpp.Char>, size:Int):Int;

	@:native('hxffmpeg_recorder_destroy')
	static function destroy(rec:cpp.Star<NativeRecorder>):Void;
}
