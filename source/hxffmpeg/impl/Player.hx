package hxffmpeg.impl;

#if !cpp
#error 'hxffmpeg supports only C++ target platforms.'
#end

import haxe.Int64;
import haxe.io.Bytes;

/**
 * A media player. FFmpeg reads and demuxes the media on a thread of the player's own; the video is decoded by the
 * browser's decoder (WebCodecs) where it can, on the GPU where the device allows, else by FFmpeg on another thread.
 *
 * `update`, `upload`, `copyFrame` and `readAudio` must be called once a frame from the thread that renders: on the
 * web, WebCodecs and the GPU device live there.
 */
#if (dce == "no")
@:buildXml('<include name="${haxelib:hxffmpeg}/project/Build.xml" />')
#else
// Haxe's dead code elimination reaches the native code too: the linker drops what nothing reaches
@:buildXml('<set name="HXFFMPEG_DCE" value="1" /><include name="${haxelib:hxffmpeg}/project/Build.xml" />')
#end
class Player
{
	/** FFmpeg's version, such as `9.1`. */
	public static var version(get, never):String;

	/** The options FFmpeg was configured with. */
	public static var configuration(get, never):String;

	/** Indicates whether players opened from now on may decode on the device's hardware. */
	public static var hardware(get, set):Bool;

	/**
	 * FFmpeg decoders to try first, by name and separated by commas, such as `h264_cuvid,hevc_qsv,av1_amf`.
	 * Each is used for the streams of its codec. The `HXFFMPEG_DECODERS` environment variable wins over it.
	 */
	public static var decoders(get, set):String;

	/**
	 * The hardware devices to decode on, in order and separated by commas, in place of the platform's own list,
	 * such as `cuda,vulkan,d3d12va`. The `HXFFMPEG_HWDEVICES` environment variable wins over it.
	 */
	public static var hardwareDevices(get, set):String;

	/** Indicates whether the media is playing. */
	public var isPlaying(get, never):Bool;
	public var wantsPlayback(get, never):Bool;

	/** The time in the media, in milliseconds. */
	public var time(get, set):Int64;

	/** The length of the media in milliseconds, `-1` when it is not known. */
	public var length(get, never):Int64;

	/** Indicates whether the media can seek. */
	public var isSeekable(get, never):Bool;

	/** The playback rate. */
	public var rate(get, set):Float;

	/** Why the media could not be played, after `PlayerEvent.ERROR`. */
	public var error(get, never):Null<String>;

	/** The video's width, `0` without video. */
	public var videoWidth(get, never):Int;

	/** The video's height, `0` without video. */
	public var videoHeight(get, never):Int;

	/** The audio's sample rate, `0` without audio. */
	public var audioRate(get, never):Int;

	/** The audio's channels, 1 or 2, `0` without audio. */
	public var audioChannels(get, never):Int;

	/** Who decodes the video. */
	public var videoBackend(get, never):VideoBackend;

	/** Number of audio tracks. */
	public var audioTrackCount(get, never):Int;

	/** The selected audio track, `-1` for none. */
	public var audioTrack(get, set):Int;

	/** Number of subtitle tracks. */
	public var subtitleTrackCount(get, never):Int;

	/** The selected subtitle track, `-1` for none. */
	public var subtitleTrack(get, set):Int;

	/** The subtitle on screen as plain text, lines separated by `\n`, or `null`. */
	public var subtitle(get, never):Null<String>;

	@:noCompletion
	private var handle:Null<cpp.Star<NativePlayer>>;

	@:noCompletion
	private var text:Bytes = Bytes.alloc(4096);

	/** Initializes a Player object. */
	public function new():Void
	{
		handle = Native.create();
	}

	/**
	 * How many times the media plays again after its end: `0` once, `-1` forever.
	 * Set it before opening a media.
	 */
	public function setRepeat(repeat:Int):Void
	{
		if (handle != null)
			Native.setRepeat(handle, repeat);
	}

	/**
	 * The audio track to take: matched against the tracks' language tags and titles; `none` for no audio.
	 * Set it before opening a media.
	 */
	public function setAudioLanguage(language:String):Void
	{
		if (handle != null)
			Native.setAudioLanguage(handle, language);
	}

	/**
	 * The subtitle track to take: matched against the tracks' language tags and titles; `none` for no subtitles.
	 * Set it before opening a media.
	 */
	public function setSubtitleLanguage(language:String):Void
	{
		if (handle != null)
			Native.setSubtitleLanguage(handle, language);
	}

	/**
	 * The font file subtitles fall back on when the media brings none for a style and the system has no font for it.
	 * Set it before opening a media.
	 */
	public function setSubtitleFont(path:String):Void
	{
		if (handle != null)
			Native.setSubtitleFont(handle, path);
	}

	/**
	 * A filtergraph the video goes through, in FFmpeg's `-vf` syntax, e.g. `hflip,scale=640:-2`.
	 * Needs `-D HXFFMPEG_FILTERS`. Set it before opening a media.
	 */
	public function setVideoFilter(filter:String):Void
	{
		if (handle != null)
			Native.setVideoFilter(handle, filter);
	}

	/**
	 * The hardware device filters get when the video is decoded without one, as FFmpeg's `-filter_hw_device`:
	 * a type (`vulkan`, `vaapi`, `cuda`, `qsv`, `d3d11va`, `opencl`, ...), then `:` and the device, e.g. `vaapi:/dev/dri/renderD128`.
	 * Set it before opening a media.
	 */
	public function setFilterDevice(device:String):Void
	{
		if (handle != null)
			Native.setFilterDevice(handle, device);
	}

	/**
	 * Options for the capture device `openUrl` opens, `key=value` pairs split by `:`, e.g. `video_size=1280x720:framerate=30`.
	 * Needs `-D HXFFMPEG_DEVICES`. Set it before opening.
	 */
	public function setDeviceOptions(options:String):Void
	{
		if (handle != null)
			Native.setDeviceOptions(handle, options);
	}

	/**
	 * A filtergraph the audio goes through, in FFmpeg's `-af` syntax, e.g. `atempo=1.5`.
	 * Needs `-D HXFFMPEG_FILTERS`. Set it before opening a media.
	 */
	public function setAudioFilter(filter:String):Void
	{
		if (handle != null)
			Native.setAudioFilter(handle, filter);
	}

	/** Opens a file. Returns `false` when it can not be read. */
	public function openFile(path:String):Bool
	{
		return handle != null && Native.openFile(handle, path) >= 0;
	}

	/**
	 * Opens a URL, streamed with HTTP Range requests. On the web a relative one is resolved against the page.
	 * With `-D HXFFMPEG_DEVICES`, `<device>://` opens a capture device: `v4l2:///dev/video0`, `x11grab://:0.0`, `kmsgrab://`,
	 * `pulse://default`, `alsa://hw:0`, `dshow://video=Camera`, `gdigrab://desktop`, `avfoundation://0:0`, `android_camera://0`...
	 */
	public function openUrl(url:String):Bool
	{
		#if android
		writeCertificates();
		#end

		return handle != null && Native.openUrl(handle, url) >= 0;
	}

	#if android
	static var certificatesWritten:Bool = false;

	/**
	 * Android keeps one file per trusted certificate, and FFmpeg's TLS reads a single bundle: write the system's into
	 * one, once a run, for https to check servers against. Without it https still works, unchecked.
	 */
	static function writeCertificates():Void
	{
		if (certificatesWritten)
			return;

		certificatesWritten = true;

		try
		{
			// Android 14 updates them in the Conscrypt module
			var folder:String = '/apex/com.android.conscrypt/cacerts';

			if (!sys.FileSystem.exists(folder))
				folder = '/system/etc/security/cacerts';

			final bundle:StringBuf = new StringBuf();
			final pem:EReg = ~/-----BEGIN CERTIFICATE-----[^-]+-----END CERTIFICATE-----/;

			for (name in sys.FileSystem.readDirectory(folder))
			{
				final text:String = sys.io.File.getContent('$folder/$name');

				if (pem.match(text))
				{
					bundle.add(pem.matched(0));
					bundle.add('\n');
				}
			}

			if (bundle.length == 0)
				return;

			final path:String = haxe.io.Path.join([lime.system.System.applicationStorageDirectory, 'hxffmpeg-certificates.pem']);
			sys.io.File.saveContent(path, bundle.toString());
			Native.setCaFile(path);
		}
		catch (e:Dynamic)
		{
			trace('hxffmpeg: could not read the system certificates, https will not check servers: $e');
		}
	}
	#end

	/** Opens a media from its bytes, which are copied. */
	public function openBytes(bytes:Bytes):Bool
	{
		if (handle == null || bytes.length == 0)
			return false;

		return Native.openMemory(handle, cast cpp.NativeArray.address(bytes.getData(), 0).constRaw, bytes.length) >= 0;
	}

	/** Starts playing, or plays again from the start after `stop` or the end. */
	public function play():Void
	{
		if (handle != null)
			Native.play(handle);
	}

	/** Pauses playback. */
	public function pause():Void
	{
		if (handle != null)
			Native.pause(handle);
	}

	/** Resumes playback; starts a media that was opened and never played. */
	public function resume():Void
	{
		if (handle != null)
			Native.resume(handle);
	}

	/** Stops playback and goes back to the start. */
	public function stop():Void
	{
		if (handle != null)
			Native.stop(handle);
	}

	/** The next event, `PlayerEvent.NONE` when there is none. */
	public function pollEvent():PlayerEvent
	{
		return handle != null ? Native.pollEvent(handle) : NONE;
	}

	/** The title or language of an audio track, or `null`. */
	public function getAudioTrackName(track:Int):Null<String>
	{
		return handle != null ? readText(Native.getTrackName(handle, 0, track, rawText(), text.length)) : null;
	}

	/** The title or language of a subtitle track, or `null`. */
	public function getSubtitleTrackName(track:Int):Null<String>
	{
		return handle != null ? readText(Native.getTrackName(handle, 1, track, rawText(), text.length)) : null;
	}

	/**
	 * Advances the clock, feeds the decoders and picks the frame to show. Once a frame, before `upload`.
	 *
	 * @return `true` when the frame to show changed.
	 */
	public function update():Bool
	{
		return handle != null && Native.update(handle) != 0;
	}

	/**
	 * Copies the frame to show into a texture of the video's size, on the GPU, when WebCodecs decoded it.
	 *
	 * @param renderer What the texture belongs to.
	 * @param texture The texture's handle, as `bgfx.getInternalTexture` gives it.
	 * @return `1` when copied, `0` when there was
	 *         nothing new to copy, `-1` when the frame can only be read with `copyFrame` (as while subtitles are on screen).
	 */
	public function upload(renderer:Renderer, texture:Float):Int
	{
		return handle != null ? Native.upload(handle, renderer, texture) : -1;
	}

	/**
	 * Lets bgfx's video decoder take the video, which `Video` does where lime has bgfx. Until it is offered a texture
	 * with `gpuCodec`, the player waits instead of decoding with FFmpeg.
	 */
	public function setGpuWanted(wanted:Bool):Void
	{
		if (handle != null)
			Native.setGpuWanted(handle, wanted ? 1 : 0);
	}

	/**
	 * The codec for bgfx's decoder, `-1` when the video is not for it: H.264 `0`, H.265 `1`, AV1 `2` (bgfx's `VideoCodec`).
	 * After `-1` the player does not ask again for this media.
	 */
	public function gpuCodec():Int
	{
		return handle != null ? Native.gpuCodec(handle) : -1;
	}

	/** The bytes of the memory `gpuFillInit` fills. */
	public function gpuInitSize():Int
	{
		return handle != null ? Native.gpuInitSize(handle) : 0;
	}

	/**
	 * Fills memory from `bgfx.alloc`, for `createTexture2D`, with what bgfx's decoder needs to start.
	 *
	 * @param memory The memory's native pointer, as `CFFIPointer.get` gives it.
	 */
	public function gpuFillInit(memory:Float):Bool
	{
		return handle != null && Native.gpuFillInit(handle, memory) != 0;
	}

	/**
	 * Whether bgfx's decoder took the video. Turned off after it did, FFmpeg decodes again from the time shown.
	 */
	public function setGpu(on:Bool):Void
	{
		if (handle != null)
			Native.setGpu(handle, on ? 1 : 0);
	}

	/** Takes the video due soon for bgfx's decoder; returns the bytes `gpuFillFrame` needs, `0` for nothing. */
	public function gpuPrepare():Int
	{
		return handle != null ? Native.gpuPrepare(handle) : 0;
	}

	/** Fills memory from `bgfx.alloc`, for `updateTexture2D`, with what `gpuPrepare` took. */
	public function gpuFillFrame(memory:Float):Bool
	{
		return handle != null && Native.gpuFillFrame(handle, memory) != 0;
	}

	/** The bytes of the memory `gpuFillTick` fills. */
	public static function gpuTickSize():Int
	{
		return Native.gpuTickSize();
	}

	/** Whether `gpuFillTick` has a new time to show. */
	public function gpuTickDue():Bool
	{
		return handle != null && Native.gpuTickDue(handle) != 0;
	}

	/** Fills memory from `bgfx.alloc`, for `updateTexture2D`, with the time to show; `false` before playback starts. */
	public function gpuFillTick(memory:Float):Bool
	{
		return handle != null && Native.gpuFillTick(handle, memory) != 0;
	}

	/** Access units handed to bgfx's decoder since it took the video. */
	public function gpuSubmitted():Int
	{
		return handle != null ? Native.gpuSubmitted(handle) : 0;
	}

	/**
	 * Lets FFmpeg's frames come as NV12 (a full size Y plane, then interleaved half size UV) for the GPU to convert,
	 * except while subtitles are on. `frameLayout` says which the next `copyFrame` gives.
	 */
	public function setPlanar(on:Bool):Void
	{
		if (handle != null)
			Native.setPlanar(handle, on ? 1 : 0);
	}

	/**
	 * Keeps hardware frames on the GPU for `presentHardware`, where the platform can: on Windows D3D11, D3D12, DXVA2, Quick Sync,
	 * VA-API and CUDA into desktop GL; on Linux VA-API, Vulkan, Quick Sync, V4L2 and Rockchip through EGL dma-bufs, CUDA and VDPAU;
	 * VideoToolbox on Apple; MediaCodec on Android.
	 * Call from the thread that renders.
	 */
	public function setZeroCopy(on:Bool):Void
	{
		if (handle != null)
			Native.setZeroCopy(handle, on ? 1 : 0);
	}

	/**
	 * Draws a `FrameLayout.HARDWARE` frame into a GL texture of the video's size, with the renderer's context current.
	 *
	 * @return `1` drawn, `2` nothing new, `3` the frame's planes are in `hardwarePlane`'s textures for the caller to draw,
	 *         `0` failed: the frame is lost and frames come as pixels from then on.
	 */
	public function presentHardware(glTexture:Int):Int
	{
		return handle != null ? Native.presentHardware(handle, glTexture) : 0;
	}

	/** The GL texture of plane `0` (Y) or `1` (UV) of the frame `presentHardware` gave `3` for. */
	public function hardwarePlane(plane:Int):Int
	{
		return handle != null ? Native.hardwarePlane(handle, plane) : 0;
	}

	/** The share of the planes' width (`0`) or height (`1`) that is picture, for `presentHardware`'s `3`. */
	public function hardwareScale(axis:Int):Float
	{
		return handle != null ? Native.hardwareScale(handle, axis) : 1;
	}

	/** `FrameLayout` flags of the planes `presentHardware` gave `3` for. */
	public function hardwareLayout():Int
	{
		return handle != null ? Native.hardwareLayout(handle) : 0;
	}

	/** `FrameLayout` flags of the frame `copyFrame` gives next. */
	public function frameLayout():Int
	{
		return handle != null ? Native.frameLayout(handle) : FrameLayout.RGBA;
	}

	/**
	 * Copies the frame to show: RGBA with the subtitles drawn over it, or NV12 (see `setPlanar`).
	 *
	 * @param pixels At least `videoWidth * videoHeight * 4` bytes.
	 * @return `false` when there is no such frame.
	 */
	public function copyFrame(pixels:Bytes):Bool
	{
		if (handle == null || pixels.length < videoWidth * videoHeight * 4)
			return false;

		return Native.copyFrame(handle, cast cpp.NativeArray.address(pixels.getData(), 0).raw, pixels.length) != 0;
	}

	/**
	 * Takes the audio due by now plus the output's lead, as interleaved signed 16 bit samples.
	 *
	 * @param samples Where the audio goes.
	 * @param queuedFrames Samples per channel waiting in the output device, or -1 if unknown.
	 * @return The frames written.
	 */
	public function readAudio(samples:Bytes, queuedFrames:Int = -1):Int
	{
		final channels:Int = audioChannels;

		if (handle == null || channels <= 0)
			return 0;

		return Native.readAudio(handle, cast cpp.NativeArray.address(samples.getData(), 0).raw, Std.int(samples.length / (2 * channels)), queuedFrames);
	}

	/** Stops the player and frees it; the object does nothing after. */
	public function dispose():Void
	{
		if (handle != null)
		{
			Native.destroy(handle);

			handle = null;
		}
	}

	@:noCompletion
	private inline function rawText():cpp.RawPointer<cpp.Char>
	{
		return cast cpp.NativeArray.address(text.getData(), 0).raw;
	}

	@:noCompletion
	private function readText(size:Int):Null<String>
	{
		if (size < 0)
			return null;

		return text.getString(0, size < text.length ? size : text.length - 1);
	}

	@:noCompletion
	private static function get_version():String
	{
		return Native.version().toString();
	}

	@:noCompletion
	private static function get_configuration():String
	{
		return Native.configuration().toString();
	}

	@:noCompletion
	private static function get_hardware():Bool
	{
		return Native.getHardware() != 0;
	}

	@:noCompletion
	private static function set_hardware(value:Bool):Bool
	{
		Native.setHardware(value ? 1 : 0);
		return value;
	}

	@:noCompletion
	private static function get_decoders():String
	{
		return Native.getDecoders().toString();
	}

	@:noCompletion
	private static function set_decoders(value:String):String
	{
		Native.setDecoders(value != null ? value : '');
		return value;
	}

	@:noCompletion
	private static function get_hardwareDevices():String
	{
		return Native.getDevices().toString();
	}

	@:noCompletion
	private static function set_hardwareDevices(value:String):String
	{
		Native.setDevices(value != null ? value : '');
		return value;
	}

	@:noCompletion
	private function get_isPlaying():Bool
	{
		return handle != null && Native.isPlaying(handle) != 0;
	}

	private function get_wantsPlayback():Bool
	{
		return handle != null && Native.wantsPlayback(handle) != 0;
	}

	@:noCompletion
	private function get_time():Int64
	{
		return handle != null ? Native.getTime(handle) : 0;
	}

	@:noCompletion
	private function set_time(value:Int64):Int64
	{
		if (handle != null)
			Native.setTime(handle, value);

		return value;
	}

	@:noCompletion
	private function get_length():Int64
	{
		return handle != null ? Native.getLength(handle) : -1;
	}

	@:noCompletion
	private function get_isSeekable():Bool
	{
		return handle != null && Native.isSeekable(handle) != 0;
	}

	@:noCompletion
	private function get_rate():Float
	{
		return handle != null ? Native.getRate(handle) : 1;
	}

	@:noCompletion
	private function set_rate(value:Float):Float
	{
		if (handle != null)
			Native.setRate(handle, value);

		return value;
	}

	@:noCompletion
	private function get_error():Null<String>
	{
		return handle != null ? readText(Native.getError(handle, rawText(), text.length)) : null;
	}

	@:noCompletion
	private function get_videoWidth():Int
	{
		return handle != null ? Native.getVideoWidth(handle) : 0;
	}

	@:noCompletion
	private function get_videoHeight():Int
	{
		return handle != null ? Native.getVideoHeight(handle) : 0;
	}

	@:noCompletion
	private function get_audioRate():Int
	{
		return handle != null ? Native.getAudioRate(handle) : 0;
	}

	@:noCompletion
	private function get_audioChannels():Int
	{
		return handle != null ? Native.getAudioChannels(handle) : 0;
	}

	@:noCompletion
	private function get_videoBackend():VideoBackend
	{
		return handle != null ? Native.getVideoBackend(handle) : NONE;
	}

	@:noCompletion
	private function get_audioTrackCount():Int
	{
		return handle != null ? Native.getAudioTrackCount(handle) : 0;
	}

	@:noCompletion
	private function get_audioTrack():Int
	{
		return handle != null ? Native.getAudioTrack(handle) : -1;
	}

	@:noCompletion
	private function set_audioTrack(value:Int):Int
	{
		if (handle != null)
			Native.setAudioTrack(handle, value);

		return value;
	}

	@:noCompletion
	private function get_subtitleTrackCount():Int
	{
		return handle != null ? Native.getSubtitleTrackCount(handle) : 0;
	}

	@:noCompletion
	private function get_subtitleTrack():Int
	{
		return handle != null ? Native.getSubtitleTrack(handle) : -1;
	}

	@:noCompletion
	private function set_subtitleTrack(value:Int):Int
	{
		if (handle != null)
			Native.setSubtitleTrack(handle, value);

		return value;
	}

	@:noCompletion
	private function get_subtitle():Null<String>
	{
		return handle != null ? readText(Native.getSubtitle(handle, rawText(), text.length)) : null;
	}
}

@:include('hxffmpeg.h')
@:native('HxFFmpegPlayer')
@:unreflective
private extern class NativePlayer {}

/** The functions of `project/src/player.cpp`. */
@:include('hxffmpeg.h')
@:unreflective
private extern class Native
{
	@:native('hxffmpeg_version')
	static function version():cpp.ConstCharStar;

	@:native('hxffmpeg_configuration')
	static function configuration():cpp.ConstCharStar;

	@:native('hxffmpeg_get_hardware')
	static function getHardware():Int;

	@:native('hxffmpeg_set_hardware')
	static function setHardware(on:Int):Void;

	@:native('hxffmpeg_get_decoders')
	static function getDecoders():cpp.ConstCharStar;

	@:native('hxffmpeg_set_decoders')
	static function setDecoders(names:cpp.ConstCharStar):Void;

	@:native('hxffmpeg_get_devices')
	static function getDevices():cpp.ConstCharStar;

	@:native('hxffmpeg_set_devices')
	static function setDevices(names:cpp.ConstCharStar):Void;

	@:native('hxffmpeg_player_create')
	static function create():cpp.Star<NativePlayer>;

	@:native('hxffmpeg_player_destroy')
	static function destroy(player:cpp.Star<NativePlayer>):Void;

	@:native('hxffmpeg_player_set_repeat')
	static function setRepeat(player:cpp.Star<NativePlayer>, repeat:Int):Void;

	@:native('hxffmpeg_player_set_audio_language')
	static function setAudioLanguage(player:cpp.Star<NativePlayer>, language:cpp.ConstCharStar):Void;

	@:native('hxffmpeg_player_set_subtitle_language')
	static function setSubtitleLanguage(player:cpp.Star<NativePlayer>, language:cpp.ConstCharStar):Void;

	@:native('hxffmpeg_player_set_subtitle_font')
	static function setSubtitleFont(player:cpp.Star<NativePlayer>, path:cpp.ConstCharStar):Void;

	@:native('hxffmpeg_player_set_video_filter')
	static function setVideoFilter(player:cpp.Star<NativePlayer>, filter:cpp.ConstCharStar):Void;

	@:native('hxffmpeg_player_set_device_options')
	static function setDeviceOptions(player:cpp.Star<NativePlayer>, options:cpp.ConstCharStar):Void;

	@:native('hxffmpeg_player_set_filter_device')
	static function setFilterDevice(player:cpp.Star<NativePlayer>, device:cpp.ConstCharStar):Void;

	@:native('hxffmpeg_player_set_audio_filter')
	static function setAudioFilter(player:cpp.Star<NativePlayer>, filter:cpp.ConstCharStar):Void;

	@:native('hxffmpeg_player_open_file')
	static function openFile(player:cpp.Star<NativePlayer>, path:cpp.ConstCharStar):Int;

	@:native('hxffmpeg_set_ca_file')
	static function setCaFile(path:cpp.ConstCharStar):Void;

	@:native('hxffmpeg_player_open_url')
	static function openUrl(player:cpp.Star<NativePlayer>, url:cpp.ConstCharStar):Int;

	@:native('hxffmpeg_player_open_memory')
	static function openMemory(player:cpp.Star<NativePlayer>, data:cpp.RawConstPointer<cpp.UInt8>, size:cpp.SizeT):Int;

	@:native('hxffmpeg_player_play')
	static function play(player:cpp.Star<NativePlayer>):Void;

	@:native('hxffmpeg_player_pause')
	static function pause(player:cpp.Star<NativePlayer>):Void;

	@:native('hxffmpeg_player_resume')
	static function resume(player:cpp.Star<NativePlayer>):Void;

	@:native('hxffmpeg_player_stop')
	static function stop(player:cpp.Star<NativePlayer>):Void;

	@:native('hxffmpeg_player_is_playing')
	static function isPlaying(player:cpp.Star<NativePlayer>):Int;

	@:native('hxffmpeg_player_wants_playback')
	static function wantsPlayback(player:cpp.Star<NativePlayer>):Int;

	@:native('hxffmpeg_player_get_time')
	static function getTime(player:cpp.Star<NativePlayer>):cpp.Int64;

	@:native('hxffmpeg_player_set_time')
	static function setTime(player:cpp.Star<NativePlayer>, time:cpp.Int64):Void;

	@:native('hxffmpeg_player_get_length')
	static function getLength(player:cpp.Star<NativePlayer>):cpp.Int64;

	@:native('hxffmpeg_player_is_seekable')
	static function isSeekable(player:cpp.Star<NativePlayer>):Int;

	@:native('hxffmpeg_player_get_rate')
	static function getRate(player:cpp.Star<NativePlayer>):cpp.Float32;

	@:native('hxffmpeg_player_set_rate')
	static function setRate(player:cpp.Star<NativePlayer>, rate:cpp.Float32):Void;

	@:native('hxffmpeg_player_poll_event')
	static function pollEvent(player:cpp.Star<NativePlayer>):PlayerEvent;

	@:native('hxffmpeg_player_get_error')
	static function getError(player:cpp.Star<NativePlayer>, buffer:cpp.RawPointer<cpp.Char>, size:Int):Int;

	@:native('hxffmpeg_player_get_video_width')
	static function getVideoWidth(player:cpp.Star<NativePlayer>):Int;

	@:native('hxffmpeg_player_get_video_height')
	static function getVideoHeight(player:cpp.Star<NativePlayer>):Int;

	@:native('hxffmpeg_player_get_audio_rate')
	static function getAudioRate(player:cpp.Star<NativePlayer>):Int;

	@:native('hxffmpeg_player_get_audio_channels')
	static function getAudioChannels(player:cpp.Star<NativePlayer>):Int;

	@:native('hxffmpeg_player_get_video_backend')
	static function getVideoBackend(player:cpp.Star<NativePlayer>):VideoBackend;

	@:native('hxffmpeg_player_get_audio_track_count')
	static function getAudioTrackCount(player:cpp.Star<NativePlayer>):Int;

	@:native('hxffmpeg_player_get_audio_track')
	static function getAudioTrack(player:cpp.Star<NativePlayer>):Int;

	@:native('hxffmpeg_player_set_audio_track')
	static function setAudioTrack(player:cpp.Star<NativePlayer>, track:Int):Void;

	@:native('hxffmpeg_player_get_subtitle_track_count')
	static function getSubtitleTrackCount(player:cpp.Star<NativePlayer>):Int;

	@:native('hxffmpeg_player_get_subtitle_track')
	static function getSubtitleTrack(player:cpp.Star<NativePlayer>):Int;

	@:native('hxffmpeg_player_set_subtitle_track')
	static function setSubtitleTrack(player:cpp.Star<NativePlayer>, track:Int):Void;

	@:native('hxffmpeg_player_get_track_name')
	static function getTrackName(player:cpp.Star<NativePlayer>, kind:Int, track:Int, buffer:cpp.RawPointer<cpp.Char>, size:Int):Int;

	@:native('hxffmpeg_player_get_subtitle')
	static function getSubtitle(player:cpp.Star<NativePlayer>, buffer:cpp.RawPointer<cpp.Char>, size:Int):Int;

	@:native('hxffmpeg_player_update')
	static function update(player:cpp.Star<NativePlayer>):Int;

	@:native('hxffmpeg_player_upload')
	static function upload(player:cpp.Star<NativePlayer>, renderer:Renderer, texture:Float):Int;

	@:native('hxffmpeg_player_set_gpu_wanted')
	static function setGpuWanted(player:cpp.Star<NativePlayer>, wanted:Int):Void;

	@:native('hxffmpeg_player_gpu_codec')
	static function gpuCodec(player:cpp.Star<NativePlayer>):Int;

	@:native('hxffmpeg_player_gpu_init_size')
	static function gpuInitSize(player:cpp.Star<NativePlayer>):Int;

	@:native('hxffmpeg_player_gpu_fill_init')
	static function gpuFillInit(player:cpp.Star<NativePlayer>, memory:Float):Int;

	@:native('hxffmpeg_player_set_gpu')
	static function setGpu(player:cpp.Star<NativePlayer>, on:Int):Void;

	@:native('hxffmpeg_player_gpu_prepare')
	static function gpuPrepare(player:cpp.Star<NativePlayer>):Int;

	@:native('hxffmpeg_player_gpu_fill_frame')
	static function gpuFillFrame(player:cpp.Star<NativePlayer>, memory:Float):Int;

	@:native('hxffmpeg_player_gpu_tick_size')
	static function gpuTickSize():Int;

	@:native('hxffmpeg_player_gpu_tick_due')
	static function gpuTickDue(player:cpp.Star<NativePlayer>):Int;

	@:native('hxffmpeg_player_gpu_fill_tick')
	static function gpuFillTick(player:cpp.Star<NativePlayer>, memory:Float):Int;

	@:native('hxffmpeg_player_gpu_submitted')
	static function gpuSubmitted(player:cpp.Star<NativePlayer>):Int;

	@:native('hxffmpeg_player_set_zero_copy')
	static function setZeroCopy(player:cpp.Star<NativePlayer>, on:Int):Void;

	@:native('hxffmpeg_player_present_hardware')
	static function presentHardware(player:cpp.Star<NativePlayer>, glTexture:Int):Int;

	@:native('hxffmpeg_player_hardware_plane')
	static function hardwarePlane(player:cpp.Star<NativePlayer>, plane:Int):Int;

	@:native('hxffmpeg_player_hardware_scale')
	static function hardwareScale(player:cpp.Star<NativePlayer>, axis:Int):Float;

	@:native('hxffmpeg_player_hardware_layout')
	static function hardwareLayout(player:cpp.Star<NativePlayer>):Int;

	@:native('hxffmpeg_player_set_planar')
	static function setPlanar(player:cpp.Star<NativePlayer>, on:Int):Void;

	@:native('hxffmpeg_player_frame_layout')
	static function frameLayout(player:cpp.Star<NativePlayer>):Int;

	@:native('hxffmpeg_player_copy_frame')
	static function copyFrame(player:cpp.Star<NativePlayer>, pixels:cpp.RawPointer<cpp.UInt8>, size:Int):Int;

	@:native('hxffmpeg_player_read_queued_audio')
	static function readAudio(player:cpp.Star<NativePlayer>, out:cpp.RawPointer<cpp.Int16>, maxFrames:Int, queuedFrames:Int):Int;
}
