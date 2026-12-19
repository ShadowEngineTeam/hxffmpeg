package hxffmpeg.openfl;

#if openfl
import haxe.Int64;
import haxe.io.Bytes;

import hxffmpeg.impl.Player;
import hxffmpeg.impl.FrameLayout;
import hxffmpeg.impl.PlayerEvent;
import hxffmpeg.impl.Renderer;
import hxffmpeg.impl.VideoBackend;

import lime.app.Event;
#if lime_bgfx
import hxffmpeg.util.DecoderStatus;

import lime.graphics.bgfx.BGFXMemoryRef;
import lime.graphics.bgfx.BGFXRendererType;
import lime.graphics.bgfx.BGFXTexture;
import lime.graphics.bgfx.BGFXTextureFormat;
import lime.system.CFFIPointer;
#end
import lime.utils.UInt8Array;

import openfl.Lib;
import openfl.display.Bitmap;
import openfl.display.BitmapData;
import openfl.events.Event as OpenFLEvent;
import openfl.utils.Assets;

import sys.FileSystem;

using StringTools;

/**
 * This class is a video player that uses FFmpeg to demux, WebCodecs to decode on the GPU where the browser can, and
 * FFmpeg's own decoders where it can not. Frames go to the GPU without passing through the CPU on WebGPU and WebGL 2;
 * audio plays through a lime `AudioSource`, like hxvlc's.
 */
@:access(lime.graphics.opengl.GLObject)
@:access(openfl.display3D.textures.TextureBase)
@:access(openfl.display3D.Context3D)
@:access(openfl.display.BitmapData)
class Video extends Bitmap
{
	/** The media resource locator (MRL). */
	public var mrl(get, never):Null<String>;

	/** Duration of the media in milliseconds. */
	public var duration(get, never):Int64;

	/** Indicates whether the media is currently playing. */
	public var isPlaying(get, never):Bool;

	/** Whether playback was requested, including while the first frame is still loading. */
	public var wantsPlayback(get, never):Bool;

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

	/** Who decodes the video. */
	public var videoBackend(get, never):VideoBackend;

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
	private var player:Null<Player>;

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

	#if lime_bgfx
	/** The texture bgfx's video decoder writes to, while it decodes the video. */
	@:noCompletion
	private var gpuTexture:Null<BGFXTexture>;

	@:noCompletion
	private var gpuChecked:Int = 0;

	@:noCompletion
	private var gpuFailed:Int = 0;

	@:noCompletion
	private var gpuPresented:Int = 0;
	#end

	@:noCompletion
	private var audioStream:Null<AudioStream>;

	@:noCompletion
	private var audioSamples:Null<Bytes>;

	@:noCompletion
	private var audioChannels:Int = 0;

	@:noCompletion
	private var audioSourceInitialGain:Float = 1;

	/** The most audio, in seconds, that may wait in the output's ring buffer before it counts as late. */
	@:noCompletion
	private static inline final AUDIO_MAX_QUEUED:Float = 0.15;

	/**
	 * Initializes a Video object.
	 *
	 * @param smoothing Whether or not the object is smoothed when scaled.
	 */
	public function new(smoothing:Bool = true):Void
	{
		super(new BitmapData(1, 1, true, 0x000000), NEVER, smoothing);

		player = new Player();
		#if lime_bgfx
		player.setGpuWanted(true);
		#else
		player.setPlanar(true);
		player.setZeroCopy(true);
		#end

		Lib.current.stage.addEventListener(OpenFLEvent.ENTER_FRAME, updatePlayer);
	}

	/**
	 * Loads a media from the specified location.
	 *
	 * @param location A path, an asset, a URL (`http://`, `https://`), or the media's bytes.
	 * @param options VLC style options: `input-repeat=N` (65535 loops forever), `:sub-language=`, `:audio-language=`,
	 *                `:freetype-font=` (the font file subtitles fall back on), `:vf=` and `:af=` (FFmpeg filtergraphs,
	 *                with `-D HXFFMPEG_FILTERS`), `:filter-device=` (see `Player.setFilterDevice`), `:device-options=` (see
	 *                `Player.setDeviceOptions`, for a `<device>://` location with `-D HXFFMPEG_DEVICES`).
	 * @return `true` if the media was loaded successfully, `false` otherwise.
	 */
	public function load(location:Location, ?options:Array<String>):Bool
	{
		final player:Null<Player> = this.player;

		if (location == null || player == null)
			return false;

		var repeat:Int = 0;
		var audioLanguage:String = '';
		var subtitleLanguage:String = '';
		var subtitleFont:String = '';
		var videoFilter:String = '';
		var audioFilter:String = '';
		var filterDevice:String = '';
		var deviceOptions:String = '';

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
				else if (option.startsWith('freetype-font='))
					subtitleFont = option.substr(14);
				else if (option.startsWith('vf='))
					videoFilter = option.substr(3);
				else if (option.startsWith('af='))
					audioFilter = option.substr(3);
				else if (option.startsWith('filter-device='))
					filterDevice = option.substr(14);
				else if (option.startsWith('device-options='))
					deviceOptions = option.substr(15);
			}
		}

		player.setRepeat(repeat);
		player.setAudioLanguage(audioLanguage);
		player.setSubtitleLanguage(subtitleLanguage);
		player.setSubtitleFont(subtitleFont);
		player.setVideoFilter(videoFilter);
		player.setAudioFilter(audioFilter);
		player.setFilterDevice(filterDevice);
		player.setDeviceOptions(deviceOptions);

		if ((location is Bytes))
		{
			currentMrl = null;

			return player.openBytes(cast(location, Bytes));
		}

		final location:String = cast(location, String);
		var result:Bool = false;

		if (location.contains('://'))
			result = player.openUrl(location);
		else if (FileSystem.exists(location))
			result = player.openFile(location);
		else if (Assets.exists(location))
		{
			final path:String = Assets.getPath(location) ?? location;

			#if emscripten
			// The page serves assets beside it
			result = FileSystem.exists(path) ? player.openFile(path) : player.openUrl(path);
			#else
			if (FileSystem.exists(path))
				result = player.openFile(path);
			else
			{
				final bytes:Null<Bytes> = Assets.getBytes(location);

				if (bytes != null)
					result = player.openBytes(bytes);
			}
			#end
		}
		#if emscripten
		else
			result = player.openUrl(location);
		#end

		if (!result)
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
		final player:Null<Player> = this.player;

		if (player == null)
			return false;

		player.play();

		return true;
	}

	/** Stops playback. */
	public function stop():Void
	{
		final player:Null<Player> = this.player;

		if (player != null)
			player.stop();
	}

	/** Pauses playback. */
	public function pause():Void
	{
		final player:Null<Player> = this.player;

		if (player != null)
			player.pause();

		pauseAudio();
	}

	/** Resumes playback. */
	public function resume():Void
	{
		final player:Null<Player> = this.player;

		if (player != null)
			player.resume();
	}

	/** Toggles the pause state. */
	public function togglePaused():Void
	{
		if (isPlaying)
			pause();
		else
			resume();
	}

	/** The title or language of an audio track, or `null`. */
	public function getAudioTrackName(track:Int):Null<String>
	{
		return player?.getAudioTrackName(track);
	}

	/** The title or language of a subtitle track, or `null`. */
	public function getSubtitleTrackName(track:Int):Null<String>
	{
		return player?.getSubtitleTrackName(track);
	}

	/** Frees the memory that is used to store the Video object. */
	public function dispose():Void
	{
		Lib.current.stage.removeEventListener(OpenFLEvent.ENTER_FRAME, updatePlayer);

		final player:Null<Player> = this.player;

		if (player != null)
		{
			player.dispose();

			this.player = null;
		}

		disposeAudio();

		pixels = null;
		pixelsArray = null;
		internalTexture = 0;
		#if lime_bgfx
		gpuTexture = null;
		#end

		if (bitmapData != null)
			bitmapData.dispose();
	}

	@:noCompletion
	private function updatePlayer(_:OpenFLEvent):Void
	{
		final player:Null<Player> = this.player;

		if (player == null)
			return;

		player.update();

		var event:PlayerEvent = player.pollEvent();

		while (event != PlayerEvent.NONE)
		{
			switch (event)
			{
				case OPENING:
					lastTime = -1;
					onOpening.dispatch();
				case VIDEO_FORMAT:
					setupFrame(player.videoWidth, player.videoHeight);
				case AUDIO_FORMAT:
					setupAudio(player.audioRate, player.audioChannels);
				case PLAYING:
					if (audioStream != null)
						audioStream.play();
					onPlaying.dispatch();
				case PAUSED:
					pauseAudio();
					onPaused.dispatch();
				case STOPPED:
					pauseAudio();
					onStopped.dispatch();
				case END_REACHED:
					pauseAudio();
					onEndReached.dispatch();
				case ERROR:
					onEncounteredError.dispatch(player.error ?? 'Unknown Error');
				case LENGTH_CHANGED:
					onLengthChanged.dispatch(length);
					onMediaDurationChanged.dispatch(duration);
				case SUBTITLE_CHANGED:
					subtitle = player.subtitle;
					onSubtitleChanged.dispatch(subtitle);
				case NONE:
			}

			// A callback may have disposed of this video
			if (this.player == null)
				return;

			event = player.pollEvent();
		}

		updateFrame(player);
		updateAudio(player);

		if (player.isPlaying)
		{
			final time:Int64 = player.time;

			if (time != lastTime)
			{
				lastTime = time;
				onTimeChanged.dispatch(time);
				onPositionChanged.dispatch(position);
			}
		}
	}

	@:noCompletion
	private function updateFrame(player:Player):Void
	{
		#if lime_bgfx
		// Without a stage there will be no texture for bgfx's decoder; otherwise the video's texture is still to come
		if (Lib.current.stage?.context3D == null)
			declineGpu(player);
		#end

		if (bitmapData == null || bitmapData.__texture == null)
			return;

		#if lime_bgfx
		final bgfx = bitmapData.__texture.__context.bgfx;

		final texture:Null<Texture> = Std.downcast(bitmapData.__texture, Texture);

		if (texture == null)
			return;

		if (updateGpu(player, texture))
			return;

		// bgfx makes the texture on its next frame; the handle is looked up once, as WebGPU's lookup has a cost
		if (internalTexture == 0)
			internalTexture = bgfx.getInternalTexture(bitmapData.__texture.__textureID);

		final renderer:Renderer = switch (bgfx.getRendererType())
		{
			case BGFXRendererType.WEBGPU: Renderer.WEBGPU;
			case BGFXRendererType.OPENGLES, BGFXRendererType.OPENGL: Renderer.WEBGL;
			default: Renderer.NONE;
		}

		final uploaded:Int = player.upload(renderer, internalTexture);

		if (uploaded > 0)
		{
			__setRenderDirty();
			return;
		}

		if (uploaded == 0)
			return;
		#end

		#if !lime_bgfx
		if ((player.frameLayout() & FrameLayout.HARDWARE) != 0)
		{
			final texture:Null<Texture> = Std.downcast(bitmapData.__texture, Texture);

			if (texture == null)
				return;

			// On failure the frame is lost; the next ones come as pixels
			switch (player.presentHardware(texture.__textureID.id))
			{
				case 1:
					__setRenderDirty();
				case 3:
					if (texture.drawPlanes(player.hardwarePlane(0), player.hardwarePlane(1), player.hardwareLayout(), player.hardwareScale(0),
						player.hardwareScale(1)))
						__setRenderDirty();
					else
						player.setZeroCopy(false);
				default:
			}

			return;
		}
		#end

		// Decoded by FFmpeg, or the GPU could not take the frame: its pixels go up the usual way
		if (pixels == null)
		{
			pixels = Bytes.alloc(bitmapData.width * bitmapData.height * 4);
			pixelsArray = UInt8Array.fromBytes(pixels);
		}
		if (pixelsArray == null || !player.copyFrame(pixels))
			return;

		final texture:Null<Texture> = Std.downcast(bitmapData.__texture, Texture);

		if (texture == null)
			return;

		#if !lime_bgfx
		final layout:Int = player.frameLayout();

		if ((layout & FrameLayout.NV12) != 0)
		{
			// The GL can not convert: later frames come as RGBA
			if (!texture.uploadNV12(pixelsArray, layout))
				player.setPlanar(false);
			else
				__setRenderDirty();

			return;
		}
		#end

		texture.uploadFromTypedArray(pixelsArray);

		__setRenderDirty();
	}

	#if lime_bgfx
	/** Hands the video to bgfx's decoder while it takes it; `false` when the frames come the usual way. */
	@:noCompletion
	private function updateGpu(player:Player, texture:Texture):Bool
	{
		final bgfx = texture.__context.bgfx;
		final video:Null<BGFXTexture> = gpuTexture ?? startGpu(player, texture);

		if (video == null)
			return false;

		// Fell back to FFmpeg, or the texture was replaced (drawn into): a plain texture again
		if (player.videoBackend != VideoBackend.GPU || texture.__textureID != video)
		{
			if (player.videoBackend == VideoBackend.GPU)
				player.setGpu(false);

			setupFrame(player.videoWidth, player.videoHeight, true);
			return false;
		}

		final size:Int = player.gpuPrepare();

		if (size > 0)
		{
			final frame:BGFXMemoryRef = bgfx.alloc(size);

			if (player.gpuFillFrame((frame : CFFIPointer).get()))
				bgfx.updateTexture2D(video, 0, 0, 0, 0, texture.__width, texture.__height, frame);
		}

		if (player.gpuTickDue())
		{
			final tick:BGFXMemoryRef = bgfx.alloc(Player.gpuTickSize());

			if (player.gpuFillTick((tick : CFFIPointer).get()))
			{
				bgfx.updateTexture2D(video, 0, 0, 0, 0, texture.__width, texture.__height, tick);
				__setRenderDirty();
			}
		}

		checkGpu(player, video);
		return true;
	}

	/** No texture of the video's own to offer bgfx's decoder: FFmpeg decodes. */
	@:noCompletion
	private function declineGpu(player:Player):Void
	{
		if (player.gpuCodec() >= 0)
			player.setGpu(false);
	}

	/** Offers bgfx's decoder a texture for the video; `null` when it is not for it. */
	@:noCompletion
	private function startGpu(player:Player, texture:Texture):Null<BGFXTexture>
	{
		if (player.gpuCodec() < 0)
			return null;

		final bgfx = texture.__context.bgfx;
		final init:BGFXMemoryRef = bgfx.alloc(player.gpuInitSize());
		final created:Null<BGFXTexture> = player.gpuFillInit((init : CFFIPointer).get())
			? bgfx.createTexture2D(texture.__width, texture.__height, false, 1, BGFXTextureFormat.RGBA8, 0, init)
			: null;

		if (created == null)
		{
			player.setGpu(false);
			return null;
		}

		texture.useVideoTexture(created);
		gpuTexture = created;
		gpuChecked = gpuFailed = gpuPresented = 0;
		player.setGpu(true);
		return created;
	}

	/** Where lime reports how bgfx's decoder does, FFmpeg takes over from a decoder that fails. */
	@:noCompletion
	private function checkGpu(player:Player, video:BGFXTexture):Void
	{
		if (!DecoderStatus.available())
			return;

		final submitted:Int = player.gpuSubmitted();

		if (submitted < gpuChecked + 30)
			return;

		gpuChecked = submitted;

		final status = DecoderStatus.get(bitmapData.__texture.__context.bgfx, video);
		final failing:Bool = status == null
			|| (status.decoded == 0 && status.failed > 0)
			|| (status.failed > gpuFailed + 8 && status.presented == gpuPresented);

		if (status != null)
		{
			gpuFailed = status.failed;
			gpuPresented = status.presented;
		}

		if (failing)
		{
			player.setGpu(false);
			setupFrame(player.videoWidth, player.videoHeight, true);
		}
	}
	#end

	@:noCompletion
	private function updateAudio(player:Player):Void
	{
		final samples:Null<Bytes> = audioSamples;
		final stream:Null<AudioStream> = audioStream;

		if (stream == null || samples == null || audioChannels <= 0)
			return;

		final maxFrames:Int = Std.int(samples.length / (2 * audioChannels));

		/*
		 * The player hands out audio up to a tenth of a second ahead. More than that waiting to play means the output is
		 * not taking it on time: suspended until the page gets a click (browsers do that), or stalled. That audio would
		 * play late for good, so until it is gone, new audio is thrown away and the sound lines up with the video again.
		 */
		final queued:Int = stream.queued;
		final behind:Bool = queued > Std.int(player.audioRate * AUDIO_MAX_QUEUED);

		var frames:Int = player.readAudio(samples, #if emscripten queued #else 0 #end);

		while (frames > 0)
		{
			if (!behind)
				stream.write(samples, frames);

			if (frames < maxFrames)
				break;

			frames = player.readAudio(samples, #if emscripten stream.queued #else 0 #end);
		}

		if (!stream.playing && player.isPlaying)
			stream.play();
	}

	@:noCompletion
	private function setupFrame(width:Int, height:Int, fresh:Bool = false):Void
	{
		if (width <= 0 || height <= 0 || Lib.current.stage?.context3D == null)
			return;

		#if lime_bgfx
		// A texture bgfx's decoder had is no good for uploads, nor for another media's decoder
		if (gpuTexture != null)
		{
			fresh = true;
			gpuTexture = null;
		}
		#end

		if (!fresh && bitmapData != null && bitmapData.__texture != null && bitmapData.width == width && bitmapData.height == height)
			return;

		if (bitmapData != null)
			bitmapData.dispose();

		bitmapData = new BitmapData(0, 0, true, 0);

		bitmapData.rect.setTo(0, 0, width, height);

		bitmapData.__texture = new Texture(Lib.current.stage.context3D, width, height #if lime_bgfx , RGBA #end);
		bitmapData.__textureContext = bitmapData.__texture.__textureContext;
		bitmapData.__resize(width, height);
		bitmapData.__isValid = true;

		pixels = null;
		pixelsArray = null;
		internalTexture = 0;

		onVideoFormatSetup.dispatch();
	}

	@:noCompletion
	private function setupAudio(rate:Int, channels:Int):Void
	{
		disposeAudio();

		if (rate <= 0 || channels <= 0)
			return;

		final stream:AudioStream = new AudioStream(rate, channels);

		if (!stream.isValid())
			return;

		stream.gain = audioSourceInitialGain;

		audioStream = stream;
		audioChannels = channels;
		// A quarter second at a time
		audioSamples = Bytes.alloc(Std.int(rate / 4) * channels * 2);

		onAudioFormatSetup.dispatch();
	}

	@:noCompletion
	private function pauseAudio():Void
	{
		if (audioStream != null)
			audioStream.pause();
	}

	@:noCompletion
	private function disposeAudio():Void
	{
		if (audioStream != null)
		{
			audioStream.dispose();
			audioStream = null;
		}

		audioSamples = null;
		audioChannels = 0;
	}

	@:noCompletion
	private override function __enterFrame(_):Void {}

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
		final player:Null<Player> = this.player;

		return player != null && player.isPlaying;
	}

	private function get_wantsPlayback():Bool
	{
		return player?.wantsPlayback ?? false;
	}

	@:noCompletion
	private function get_length():Int64
	{
		final player:Null<Player> = this.player;

		return player != null ? player.length : -1;
	}

	@:noCompletion
	private function get_time():Int64
	{
		final player:Null<Player> = this.player;

		return player != null ? player.time : 0;
	}

	@:noCompletion
	private function set_time(value:Int64):Int64
	{
		final player:Null<Player> = this.player;

		if (player != null)
			player.time = value;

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
		final player:Null<Player> = this.player;

		return player != null ? player.rate : 1;
	}

	@:noCompletion
	private function set_rate(value:Single):Single
	{
		final player:Null<Player> = this.player;

		if (player != null)
			player.rate = value;

		return value;
	}

	@:noCompletion
	private function get_volume():Float
	{
		if (audioStream != null)
			return audioStream.gain;

		return audioSourceInitialGain;
	}

	@:noCompletion
	private function set_volume(value:Float):Float
	{
		if (audioStream != null)
			audioStream.gain = value;

		return audioSourceInitialGain = value;
	}

	@:noCompletion
	private function get_isSeekable():Bool
	{
		final player:Null<Player> = this.player;

		return player != null && player.isSeekable;
	}

	@:noCompletion
	private function get_videoBackend():VideoBackend
	{
		final player:Null<Player> = this.player;

		return player != null ? player.videoBackend : VideoBackend.NONE;
	}

	@:noCompletion
	private function get_videoTrackCount():Int
	{
		final player:Null<Player> = this.player;

		return player != null && player.videoWidth > 0 ? 1 : 0;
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
		final player:Null<Player> = this.player;

		return player != null ? player.audioTrackCount : 0;
	}

	@:noCompletion
	private function get_audioTrack():Int
	{
		final player:Null<Player> = this.player;

		return player != null ? player.audioTrack : -1;
	}

	@:noCompletion
	private function set_audioTrack(value:Int):Int
	{
		final player:Null<Player> = this.player;

		if (player != null)
			player.audioTrack = value;

		return value;
	}

	@:noCompletion
	private function get_spuTrackCount():Int
	{
		final player:Null<Player> = this.player;

		return player != null ? player.subtitleTrackCount : 0;
	}

	@:noCompletion
	private function get_spuTrack():Int
	{
		final player:Null<Player> = this.player;

		return player != null ? player.subtitleTrack : -1;
	}

	@:noCompletion
	private function set_spuTrack(value:Int):Int
	{
		final player:Null<Player> = this.player;

		if (player != null)
			player.subtitleTrack = value;

		return value;
	}
}
#end
