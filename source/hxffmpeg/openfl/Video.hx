package hxffmpeg.openfl;

#if openfl
import haxe.Int64;
import haxe.io.Bytes;
import haxe.io.BytesData;

import hxffmpeg.HxFFmpeg;

import lime.app.Event;
import lime.graphics.bgfx.BGFXRendererType;
import lime.utils.UInt8Array;

import openfl.Lib;
import openfl.display.Bitmap;
import openfl.display.BitmapData;
import openfl.events.Event as OpenFLEvent;
import openfl.utils.Assets;

import sys.FileSystem;

#if lime_miniaudio
import cpp.Pointer;

import lime.media.AudioBuffer;
import lime.media.AudioSource;
import lime.media.miniaudio.MAAudioRingBuffer;
import lime.media.miniaudio.MAAudioRingBufferConfig;
#end

using StringTools;

/**
 * This class is a video player that uses FFmpeg to demux, WebCodecs to decode on the GPU where the browser can, and
 * FFmpeg's own decoders where it can not. Frames go to the GPU without passing through the CPU on WebGPU and WebGL 2;
 * audio plays through a lime `AudioSource`, like hxvlc's.
 */
@:access(openfl.display3D.textures.TextureBase)
@:access(openfl.display3D.Context3D)
@:access(openfl.display.BitmapData)
@:access(lime.media.AudioBuffer)
class Video extends Bitmap
{
	/** The media resource locator (MRL). */
	public var mrl(get, never):Null<String>;

	/** Duration of the media in milliseconds. */
	public var duration(get, never):Int64;

	/** Indicates whether the media is currently playing. */
	public var isPlaying(get, never):Bool;

	/** Length of the media in milliseconds. */
	public var length(get, never):Int64;

	/** Current time position in the media in milliseconds. */
	public var time(get, set):Int64;

	/** Current playback position as a percentage (0.0 to 1.0). */
	public var position(get, set):Single;

	/** Playback rate of the media. */
	public var rate(get, set):Single;

	/** Volume of the media, from 0 to 1. */
	public var volume(get, set):Float;

	/** Indicates whether seeking is supported. */
	public var isSeekable(get, never):Bool;

	/** Number of video tracks, 0 or 1. */
	public var videoTrackCount(get, never):Int;

	/** The video track, 0, or -1 without video. */
	public var videoTrack(get, set):Int;

	/** Number of audio tracks. */
	public var audioTrackCount(get, never):Int;

	/** The selected audio track, -1 for none. */
	public var audioTrack(get, set):Int;

	/** Number of subtitle tracks. */
	public var spuTrackCount(get, never):Int;

	/** The selected subtitle track, -1 for none. */
	public var spuTrack(get, set):Int;

	/** The subtitle on screen, as plain text (lines separated by `\n`), or `null`. */
	public var subtitle(default, null):Null<String>;

	/** Who decodes the video: `HxFFmpeg.BACKEND_*`. */
	public var videoBackend(get, never):Int;

	/** Event triggered when the media is opening. */
	public var onOpening(default, null):Event<Void->Void> = new Event<Void->Void>();

	/** Event triggered when playback starts. */
	public var onPlaying(default, null):Event<Void->Void> = new Event<Void->Void>();

	/** Event triggered when playback stops. */
	public var onStopped(default, null):Event<Void->Void> = new Event<Void->Void>();

	/** Event triggered when playback is paused. */
	public var onPaused(default, null):Event<Void->Void> = new Event<Void->Void>();

	/** Event triggered when the end of the media is reached. */
	public var onEndReached(default, null):Event<Void->Void> = new Event<Void->Void>();

	/** Event triggered when an error occurs. */
	public var onEncounteredError(default, null):Event<String->Void> = new Event<String->Void>();

	/** Event triggered when the time changes. */
	public var onTimeChanged(default, null):Event<Int64->Void> = new Event<Int64->Void>();

	/** Event triggered when the position changes. */
	public var onPositionChanged(default, null):Event<Single->Void> = new Event<Single->Void>();

	/** Event triggered when the length changes. */
	public var onLengthChanged(default, null):Event<Int64->Void> = new Event<Int64->Void>();

	/** Event triggered when the duration of the media changes. */
	public var onMediaDurationChanged(default, null):Event<Int64->Void> = new Event<Int64->Void>();

	/** Event triggered when the subtitle on screen changes; see `subtitle`. */
	public var onSubtitleChanged(default, null):Event<Null<String>->Void> = new Event<Null<String>->Void>();

	/** Event triggered when the format setup is initialized. */
	@:deprecated("onFormatSetup is deprecated, use onVideoFormatSetup instead")
	public var onFormatSetup(get, never):Event<Void->Void>;

	/** Event triggered when the video format setup is initialized. */
	public var onVideoFormatSetup(default, null):Event<Void->Void> = new Event<Void->Void>();

	/** Event triggered when the audio format setup is initialized. */
	public var onAudioFormatSetup(default, null):Event<Void->Void> = new Event<Void->Void>();

	@:noCompletion
	private var player:Null<cpp.Star<HxFFmpegPlayer>>;

	@:noCompletion
	private var currentMrl:Null<String>;

	@:noCompletion
	private var pixels:Null<Bytes>;

	@:noCompletion
	private var pixelsArray:Null<UInt8Array>;

	@:noCompletion
	private var internalTexture:Float = 0;

	@:noCompletion
	private var lastTime:Int64 = -1;

	@:noCompletion
	private var textBuffer:Bytes = Bytes.alloc(4096);

	#if lime_miniaudio
	@:noCompletion
	private var audioSource:Null<AudioSource>;

	@:noCompletion
	private var audioSamples:Null<Bytes>;

	@:noCompletion
	private var audioChannels:Int = 0;
	#end

	@:noCompletion
	private var audioSourceInitialGain:Float = 1;

	/**
	 * Initializes a Video object.
	 *
	 * @param smoothing Whether or not the object is smoothed when scaled.
	 */
	public function new(smoothing:Bool = true):Void
	{
		super(new BitmapData(1, 1, true, 0x000000), NEVER, smoothing);

		player = HxFFmpeg.create();

		Lib.current.stage.addEventListener(OpenFLEvent.ENTER_FRAME, updatePlayer);
	}

	/**
	 * Loads a media from the specified location.
	 *
	 * @param location A path, an asset, a URL (`http://`, `https://`), or the media's bytes.
	 * @param options VLC style options: `input-repeat=N` (65535 loops forever), `:sub-language=`, `:audio-language=`.
	 * @return `true` if the media was loaded successfully, `false` otherwise.
	 */
	public function load(location:Location, ?options:Array<String>):Bool
	{
		final player:Null<cpp.Star<HxFFmpegPlayer>> = this.player;

		if (location == null || player == null)
			return false;

		var repeat:Int = 0;
		var audioLanguage:String = '';
		var subtitleLanguage:String = '';

		if (options != null)
		{
			for (option in options)
			{
				final option:String = option.startsWith(':') ? option.substr(1) : option;

				if (option.startsWith('input-repeat='))
				{
					final value:Int = Std.parseInt(option.substr(13)) ?? 0;
					repeat = value >= 65535 ? -1 : value;
				}
				else if (option.startsWith('sub-language='))
					subtitleLanguage = option.substr(13);
				else if (option.startsWith('audio-language='))
					audioLanguage = option.substr(15);
				else if (option == 'no-sub-autodetect-file' || option == 'no-spu')
					subtitleLanguage = 'none';
				else if (option == 'no-audio')
					audioLanguage = 'none';
			}
		}

		HxFFmpeg.set_repeat(player, repeat);
		HxFFmpeg.set_audio_language(player, audioLanguage);
		HxFFmpeg.set_subtitle_language(player, subtitleLanguage);

		if ((location is Bytes))
		{
			final bytes:Bytes = cast(location, Bytes);

			if (bytes.length == 0)
				return false;

			final data:BytesData = bytes.getData();

			currentMrl = null;

			return HxFFmpeg.open_memory(player, cast cpp.NativeArray.address(data, 0).constRaw, bytes.length) >= 0;
		}

		final location:String = cast(location, String);
		var result:Int = -1;

		if (location.contains('://'))
			result = HxFFmpeg.open_url(player, location);
		else if (FileSystem.exists(location))
			result = HxFFmpeg.open_file(player, location);
		else if (Assets.exists(location))
		{
			final path:String = Assets.getPath(location) ?? location;

			#if emscripten
			// The page serves assets beside it
			result = FileSystem.exists(path) ? HxFFmpeg.open_file(player, path) : HxFFmpeg.open_url(player, path);
			#else
			result = HxFFmpeg.open_file(player, path);
			#end
		}
		#if emscripten
		else
			result = HxFFmpeg.open_url(player, location);
		#end

		if (result < 0)
			return false;

		currentMrl = location;

		return true;
	}

	/**
	 * Loads a media and gets it ready to play, paused.
	 *
	 * @param location A path, an asset, a URL, or the media's bytes.
	 * @param options VLC style options; see `load`.
	 * @return `true` if the media was loaded successfully, `false` otherwise.
	 */
	public function precache(location:Location, ?options:Array<String>):Bool
	{
		return load(location, options);
	}

	/**
	 * Starts playback.
	 *
	 * @return `true` if playback started successfully, `false` otherwise.
	 */
	public function play():Bool
	{
		final player:Null<cpp.Star<HxFFmpegPlayer>> = this.player;

		if (player == null)
			return false;

		HxFFmpeg.play(player);

		return true;
	}

	/** Stops playback. */
	public function stop():Void
	{
		final player:Null<cpp.Star<HxFFmpegPlayer>> = this.player;

		if (player != null)
			HxFFmpeg.stop(player);
	}

	/** Pauses playback. */
	public function pause():Void
	{
		final player:Null<cpp.Star<HxFFmpegPlayer>> = this.player;

		if (player != null)
			HxFFmpeg.pause(player);
	}

	/** Resumes playback. */
	public function resume():Void
	{
		final player:Null<cpp.Star<HxFFmpegPlayer>> = this.player;

		if (player != null)
			HxFFmpeg.resume(player);
	}

	/** Toggles the pause state. */
	public function togglePaused():Void
	{
		if (isPlaying)
			pause();
		else
			resume();
	}

	/** The name of a track: its title or language. `kind` is `HxFFmpeg.TRACK_AUDIO` or `TRACK_SUBTITLE`. */
	public function getTrackName(kind:Int, track:Int):Null<String>
	{
		final player:Null<cpp.Star<HxFFmpegPlayer>> = this.player;

		if (player == null)
			return null;

		return readText(HxFFmpeg.get_track_name(player, kind, track, rawText(), textBuffer.length));
	}

	/** Frees the memory that is used to store the Video object. */
	public function dispose():Void
	{
		Lib.current.stage.removeEventListener(OpenFLEvent.ENTER_FRAME, updatePlayer);

		final player:Null<cpp.Star<HxFFmpegPlayer>> = this.player;

		if (player != null)
		{
			HxFFmpeg.destroy(player);

			this.player = null;
		}

		disposeAudio();

		pixels = null;
		pixelsArray = null;
		internalTexture = 0;

		if (bitmapData != null)
			bitmapData.dispose();
	}

	@:noCompletion
	private function updatePlayer(_:OpenFLEvent):Void
	{
		final player:Null<cpp.Star<HxFFmpegPlayer>> = this.player;

		if (player == null)
			return;

		HxFFmpeg.update(player);

		var event:Int = HxFFmpeg.poll_event(player);

		while (event != HxFFmpeg.EVENT_NONE)
		{
			switch (event)
			{
				case HxFFmpeg.EVENT_OPENING:
					lastTime = -1;
					onOpening.dispatch();
				case HxFFmpeg.EVENT_VIDEO_FORMAT:
					setupFrame(HxFFmpeg.get_video_width(player), HxFFmpeg.get_video_height(player));
				case HxFFmpeg.EVENT_AUDIO_FORMAT:
					setupAudio(HxFFmpeg.get_audio_rate(player), HxFFmpeg.get_audio_channels(player));
				case HxFFmpeg.EVENT_PLAYING:
					#if lime_miniaudio
					if (audioSource != null && !audioSource.playing)
						audioSource.play();
					#end
					onPlaying.dispatch();
				case HxFFmpeg.EVENT_PAUSED:
					pauseAudio();
					onPaused.dispatch();
				case HxFFmpeg.EVENT_STOPPED:
					pauseAudio();
					onStopped.dispatch();
				case HxFFmpeg.EVENT_END_REACHED:
					pauseAudio();
					onEndReached.dispatch();
				case HxFFmpeg.EVENT_ERROR:
					onEncounteredError.dispatch(readText(HxFFmpeg.get_error(player, rawText(), textBuffer.length)) ?? 'Unknown Error');
				case HxFFmpeg.EVENT_LENGTH_CHANGED:
					onLengthChanged.dispatch(length);
					onMediaDurationChanged.dispatch(duration);
				case HxFFmpeg.EVENT_SUBTITLE_CHANGED:
					subtitle = readText(HxFFmpeg.get_subtitle(player, rawText(), textBuffer.length));
					onSubtitleChanged.dispatch(subtitle);
			}

			// A callback may have disposed of this video
			if (this.player == null)
				return;

			event = HxFFmpeg.poll_event(player);
		}

		updateFrame(player);
		updateAudio(player);

		if (HxFFmpeg.is_playing(player) != 0)
		{
			final time:Int64 = HxFFmpeg.get_time(player);

			if (time != lastTime)
			{
				lastTime = time;
				onTimeChanged.dispatch(time);
				onPositionChanged.dispatch(position);
			}
		}
	}

	@:noCompletion
	private function updateFrame(player:cpp.Star<HxFFmpegPlayer>):Void
	{
		if (bitmapData == null || bitmapData.__texture == null)
			return;

		final bgfx = bitmapData.__texture.__context.bgfx;

		// bgfx makes the texture on its next frame; the handle is looked up once, as WebGPU's lookup has a cost
		if (internalTexture == 0)
			internalTexture = bgfx.getInternalTexture(bitmapData.__texture.__textureID);

		final renderer:Int = switch (bgfx.getRendererType())
		{
			case BGFXRendererType.WEBGPU: HxFFmpeg.RENDERER_WEBGPU;
			case BGFXRendererType.OPENGLES, BGFXRendererType.OPENGL: HxFFmpeg.RENDERER_WEBGL;
			default: HxFFmpeg.RENDERER_NONE;
		}

		final uploaded:Int = HxFFmpeg.upload(player, renderer, internalTexture);

		if (uploaded > 0)
		{
			__setRenderDirty();
			return;
		}

		if (uploaded == 0)
			return;

		// Decoded by FFmpeg, or the GPU could not take the frame: its pixels go up the usual way
		final source:cpp.RawConstPointer<cpp.UInt8> = HxFFmpeg.get_frame_pixels(player);

		if (source == null || pixels == null || pixelsArray == null)
			return;

		cpp.Stdlib.nativeMemcpy(cast cpp.NativeArray.address(pixels.getData(), 0).raw, cast source, pixels.length);

		cast(bitmapData.__texture, Texture).uploadFromTypedArray(pixelsArray);

		__setRenderDirty();
	}

	@:noCompletion
	private function updateAudio(player:cpp.Star<HxFFmpegPlayer>):Void
	{
		#if lime_miniaudio
		final samples:Null<Bytes> = audioSamples;

		if (audioSource == null || samples == null || audioChannels <= 0)
			return;

		final ringBuffer:Null<MAAudioRingBuffer> = audioSource.buffer?.__srcMAAudioRingBuffer;

		if (ringBuffer == null)
			return;

		final maxFrames:Int = Std.int(samples.length / (2 * audioChannels));
		var frames:Int = HxFFmpeg.read_audio(player, cast cpp.NativeArray.address(samples.getData(), 0).raw, maxFrames);

		while (frames > 0)
		{
			ringBuffer.write_pcm_frames(Pointer.ofArray(samples.getData()), frames);

			if (frames < maxFrames)
				break;

			frames = HxFFmpeg.read_audio(player, cast cpp.NativeArray.address(samples.getData(), 0).raw, maxFrames);
		}

		if (!audioSource.playing && HxFFmpeg.is_playing(player) != 0)
			audioSource.play();
		#end
	}

	@:noCompletion
	private function setupFrame(width:Int, height:Int):Void
	{
		if (width <= 0 || height <= 0 || Lib.current.stage?.context3D == null)
			return;

		if (bitmapData != null && bitmapData.__texture != null && bitmapData.width == width && bitmapData.height == height)
			return;

		if (bitmapData != null)
			bitmapData.dispose();

		bitmapData = new BitmapData(0, 0, true, 0);

		bitmapData.rect.setTo(0, 0, width, height);

		bitmapData.__texture = new Texture(Lib.current.stage.context3D, width, height, RGBA);
		bitmapData.__textureContext = bitmapData.__texture.__textureContext;
		bitmapData.__resize(width, height);
		bitmapData.__isValid = true;

		pixels = Bytes.alloc(width * height * 4);
		pixelsArray = UInt8Array.fromBytes(pixels);
		internalTexture = 0;

		onVideoFormatSetup.dispatch();
	}

	@:noCompletion
	private function setupAudio(rate:Int, channels:Int):Void
	{
		#if lime_miniaudio
		disposeAudio();

		if (rate <= 0 || channels <= 0)
			return;

		final ringBufferConfig:MAAudioRingBufferConfig = MAAudioRingBufferConfig.init(S16, channels, rate, rate * 2);

		final ringBuffer:MAAudioRingBuffer = MAAudioRingBuffer.init(ringBufferConfig);

		if (ringBuffer == null)
			return;

		final audioBuffer:AudioBuffer = new AudioBuffer();
		audioBuffer.frames = ringBuffer.get_length_in_pcm_frames();
		audioBuffer.sampleRate = ringBufferConfig.sampleRate;
		audioBuffer.channels = ringBufferConfig.channels;
		audioBuffer.format = ringBufferConfig.format;
		audioBuffer.__srcMAAudioRingBuffer = ringBuffer;

		final source:AudioSource = new AudioSource();
		source.buffer = audioBuffer;
		source.init();
		source.gain = audioSourceInitialGain;

		audioSource = source;
		audioChannels = channels;
		// A quarter second at a time
		audioSamples = Bytes.alloc(Std.int(rate / 4) * channels * 2);

		onAudioFormatSetup.dispatch();
		#end
	}

	@:noCompletion
	private function pauseAudio():Void
	{
		#if lime_miniaudio
		if (audioSource != null && audioSource.playing)
			audioSource.pause();
		#end
	}

	@:noCompletion
	private function disposeAudio():Void
	{
		#if lime_miniaudio
		final source:Null<AudioSource> = audioSource;

		if (source != null)
		{
			source.dispose();

			// The buffer owns the ring buffer, freed with it
			if (source.buffer != null)
				source.buffer.dispose();

			audioSource = null;
		}

		audioSamples = null;
		audioChannels = 0;
		#end
	}

	@:noCompletion
	private override function __enterFrame(_):Void {}

	@:noCompletion
	private inline function rawText():cpp.RawPointer<cpp.Char>
	{
		return cast cpp.NativeArray.address(textBuffer.getData(), 0).raw;
	}

	@:noCompletion
	private function readText(size:Int):Null<String>
	{
		if (size < 0)
			return null;

		return textBuffer.getString(0, size < textBuffer.length ? size : textBuffer.length - 1);
	}

	@:noCompletion
	private inline function get_onFormatSetup():Event<Void->Void>
	{
		return onVideoFormatSetup;
	}

	@:noCompletion
	private function get_mrl():Null<String>
	{
		return currentMrl;
	}

	@:noCompletion
	private function get_duration():Int64
	{
		return length;
	}

	@:noCompletion
	private function get_isPlaying():Bool
	{
		final player:Null<cpp.Star<HxFFmpegPlayer>> = this.player;

		return player != null && HxFFmpeg.is_playing(player) != 0;
	}

	@:noCompletion
	private function get_length():Int64
	{
		final player:Null<cpp.Star<HxFFmpegPlayer>> = this.player;

		return player != null ? HxFFmpeg.get_length(player) : -1;
	}

	@:noCompletion
	private function get_time():Int64
	{
		final player:Null<cpp.Star<HxFFmpegPlayer>> = this.player;

		return player != null ? HxFFmpeg.get_time(player) : 0;
	}

	@:noCompletion
	private function set_time(value:Int64):Int64
	{
		final player:Null<cpp.Star<HxFFmpegPlayer>> = this.player;

		if (player != null)
			HxFFmpeg.set_time(player, value);

		return value;
	}

	@:noCompletion
	private function get_position():Single
	{
		final length:Float = Int64.toInt(this.length);

		return length > 0 ? Int64.toInt(time) / length : 0;
	}

	@:noCompletion
	private function set_position(value:Single):Single
	{
		final length:Float = Int64.toInt(this.length);

		if (length > 0)
			time = Int64.fromFloat(value * length);

		return value;
	}

	@:noCompletion
	private function get_rate():Single
	{
		final player:Null<cpp.Star<HxFFmpegPlayer>> = this.player;

		return player != null ? HxFFmpeg.get_rate(player) : 1;
	}

	@:noCompletion
	private function set_rate(value:Single):Single
	{
		final player:Null<cpp.Star<HxFFmpegPlayer>> = this.player;

		if (player != null)
			HxFFmpeg.set_rate(player, value);

		return value;
	}

	@:noCompletion
	private function get_volume():Float
	{
		#if lime_miniaudio
		if (audioSource != null)
			return audioSource.gain;
		#end

		return audioSourceInitialGain;
	}

	@:noCompletion
	private function set_volume(value:Float):Float
	{
		#if lime_miniaudio
		if (audioSource != null)
			audioSource.gain = value;
		#end

		return audioSourceInitialGain = value;
	}

	@:noCompletion
	private function get_isSeekable():Bool
	{
		final player:Null<cpp.Star<HxFFmpegPlayer>> = this.player;

		return player != null && HxFFmpeg.is_seekable(player) != 0;
	}

	@:noCompletion
	private function get_videoBackend():Int
	{
		final player:Null<cpp.Star<HxFFmpegPlayer>> = this.player;

		return player != null ? HxFFmpeg.get_video_backend(player) : HxFFmpeg.BACKEND_NONE;
	}

	@:noCompletion
	private function get_videoTrackCount():Int
	{
		final player:Null<cpp.Star<HxFFmpegPlayer>> = this.player;

		return player != null && HxFFmpeg.get_video_width(player) > 0 ? 1 : 0;
	}

	@:noCompletion
	private function get_videoTrack():Int
	{
		return videoTrackCount > 0 ? 0 : -1;
	}

	@:noCompletion
	private function set_videoTrack(value:Int):Int
	{
		return value;
	}

	@:noCompletion
	private function get_audioTrackCount():Int
	{
		final player:Null<cpp.Star<HxFFmpegPlayer>> = this.player;

		return player != null ? HxFFmpeg.get_audio_track_count(player) : 0;
	}

	@:noCompletion
	private function get_audioTrack():Int
	{
		final player:Null<cpp.Star<HxFFmpegPlayer>> = this.player;

		return player != null ? HxFFmpeg.get_audio_track(player) : -1;
	}

	@:noCompletion
	private function set_audioTrack(value:Int):Int
	{
		final player:Null<cpp.Star<HxFFmpegPlayer>> = this.player;

		if (player != null)
			HxFFmpeg.set_audio_track(player, value);

		return value;
	}

	@:noCompletion
	private function get_spuTrackCount():Int
	{
		final player:Null<cpp.Star<HxFFmpegPlayer>> = this.player;

		return player != null ? HxFFmpeg.get_subtitle_track_count(player) : 0;
	}

	@:noCompletion
	private function get_spuTrack():Int
	{
		final player:Null<cpp.Star<HxFFmpegPlayer>> = this.player;

		return player != null ? HxFFmpeg.get_subtitle_track(player) : -1;
	}

	@:noCompletion
	private function set_spuTrack(value:Int):Int
	{
		final player:Null<cpp.Star<HxFFmpegPlayer>> = this.player;

		if (player != null)
			HxFFmpeg.set_subtitle_track(player, value);

		return value;
	}
}
#end
