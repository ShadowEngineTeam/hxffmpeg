package hxffmpeg.openfl;

#if openfl
import haxe.io.Bytes;

#if lime_miniaudio
import cpp.Pointer;

import lime.media.AudioBuffer;
import lime.media.AudioSource;
import lime.media.miniaudio.MAAudioRingBuffer;
import lime.media.miniaudio.MAAudioRingBufferConfig;
#elseif lime_openal
import lime.media.openal.AL;
import lime.media.openal.ALBuffer;
import lime.media.openal.ALSource;
import lime.utils.UInt8Array;
#end

/**
 * Plays the player's 16-bit audio as it comes: through a miniaudio ring buffer on the ShadowEngineTeam lime, through a
 * queue of OpenAL buffers on lime's own.
 */
@:noCompletion
#if lime_miniaudio
@:access(lime.media.AudioBuffer)
#end
class AudioStream
{
	public var playing(get, never):Bool;

	public var gain(default, set):Float = 1;

	/** Frames written but not played yet. */
	public var queued(get, never):Int;

	private final channels:Int;

	#if lime_miniaudio
	private var source:Null<AudioSource>;

	private var ringBuffer:Null<MAAudioRingBuffer>;
	#elseif lime_openal
	private static inline final BUFFERS:Int = 16;

	private var source:Null<ALSource>;

	private var free:Array<ALBuffer> = [];

	private var sizes:Array<Int> = [];

	private var queuedFrames:Int = 0;

	private var wantPlay:Bool = false;

	private final rate:Int;
	#end

	public function new(rate:Int, channels:Int):Void
	{
		this.channels = channels;

		#if lime_miniaudio
		final config:MAAudioRingBufferConfig = MAAudioRingBufferConfig.init(S16, channels, rate, rate * 2);
		final ring:Null<MAAudioRingBuffer> = MAAudioRingBuffer.init(config);

		if (ring == null)
			return;

		final buffer:AudioBuffer = new AudioBuffer();
		buffer.frames = ring.get_length_in_pcm_frames();
		buffer.sampleRate = config.sampleRate;
		buffer.channels = config.channels;
		buffer.format = config.format;
		buffer.__srcMAAudioRingBuffer = ring;

		final audioSource:AudioSource = new AudioSource();
		audioSource.buffer = buffer;
		audioSource.init();

		source = audioSource;
		ringBuffer = ring;
		#elseif lime_openal
		this.rate = rate;

		source = AL.createSource();

		if (source != null)
			free = AL.genBuffers(BUFFERS);
		#end
	}

	/** Whether it was made: without an audio device, it does nothing. */
	public function isValid():Bool
	{
		return source != null;
	}

	/** Writes `frames` frames of `samples`, or as many as there is room for. */
	public function write(samples:Bytes, frames:Int):Void
	{
		#if lime_miniaudio
		if (ringBuffer != null)
			ringBuffer.write_pcm_frames(Pointer.ofArray(samples.getData()), frames);
		#elseif lime_openal
		final source:Null<ALSource> = this.source;

		if (source == null)
			return;

		reclaim(source);

		final buffer:Null<ALBuffer> = free.pop();

		if (buffer == null)
			return;
		final size:Int = frames * channels * 2;

		AL.bufferData(buffer, channels == 1 ? AL.FORMAT_MONO16 : AL.FORMAT_STEREO16, new UInt8Array(samples.getData(), 0, size), size, rate);
		AL.sourceQueueBuffers(source, 1, [buffer]);

		sizes.push(frames);
		queuedFrames += frames;

		// A source that ran out of buffers stops: it starts again with the next one
		if (wantPlay && AL.getSourcei(source, AL.SOURCE_STATE) != AL.PLAYING)
			AL.sourcePlay(source);
		#end
	}

	public function play():Void
	{
		#if lime_miniaudio
		if (source != null && !source.playing)
			source.play();
		#elseif lime_openal
		wantPlay = true;

		if (source != null && AL.getSourcei(source, AL.SOURCE_STATE) != AL.PLAYING)
			AL.sourcePlay(source);
		#end
	}

	public function pause():Void
	{
		#if lime_miniaudio
		if (source != null && source.playing)
			source.pause();
		#elseif lime_openal
		wantPlay = false;

		if (source != null)
			AL.sourcePause(source);
		#end
	}

	public function dispose():Void
	{
		#if lime_miniaudio
		if (source != null)
		{
			source.dispose();

			// The buffer owns the ring buffer, freed with it
			if (source.buffer != null)
				source.buffer.dispose();
		}

		ringBuffer = null;
		#elseif lime_openal
		final source:Null<ALSource> = this.source;

		if (source != null)
		{
			AL.sourceStop(source);
			// Stopped, every buffer counts as played
			reclaim(source);
			AL.deleteSource(source);
			AL.deleteBuffers(free);
		}

		free = [];
		sizes = [];
		queuedFrames = 0;
		#end

		this.source = null;
	}

	#if lime_openal
	private function reclaim(source:ALSource):Void
	{
		final processed:Int = AL.getSourcei(source, AL.BUFFERS_PROCESSED);

		if (processed <= 0)
			return;

		for (buffer in AL.sourceUnqueueBuffers(source, processed))
		{
			free.push(buffer);

			final frames:Null<Int> = sizes.shift();

			if (frames != null)
				queuedFrames -= frames;
		}
	}
	#end

	private function get_playing():Bool
	{
		#if lime_miniaudio
		return source != null && source.playing;
		#elseif lime_openal
		return wantPlay;
		#else
		return false;
		#end
	}

	private function get_queued():Int
	{
		#if lime_miniaudio
		return ringBuffer != null ? ringBuffer.get_length_in_pcm_frames() : 0;
		#elseif lime_openal
		final source:Null<ALSource> = this.source;

		if (source != null)
			reclaim(source);

		return queuedFrames;
		#else
		return 0;
		#end
	}

	private function set_gain(value:Float):Float
	{
		#if lime_miniaudio
		if (source != null)
			source.gain = value;
		#elseif lime_openal
		if (source != null)
			AL.sourcef(source, AL.GAIN, value);
		#end

		return gain = value;
	}
}
#end
