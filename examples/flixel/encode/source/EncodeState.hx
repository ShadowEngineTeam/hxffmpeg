package;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxState;
import flixel.group.FlxGroup.FlxTypedGroup;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import flixel.util.FlxTimer;

import haxe.io.Bytes;

import hxffmpeg.Recorder;
import hxffmpeg.flixel.FlxVideoSprite;

import lime.graphics.PixelFormat;
import lime.math.Rectangle;

import openfl.display.BitmapData;

/**
 * Records five seconds of the game, with a tone as its audio, to `recording.mp4` (or the path given as the first
 * argument) with a `Recorder`, then plays the file back in an `FlxVideoSprite`.
 */
class EncodeState extends FlxState
{
	static inline final FPS:Int = 30;

	static inline final SECONDS:Float = 5;

	static inline final RATE:Int = 44100;

	var boxes:FlxTypedGroup<FlxSprite>;

	var status:FlxText;

	var recorder:Null<Recorder>;

	var capture:BitmapData;

	var path:String = 'recording.mp4';

	var time:Float = 0;

	var nextFrame:Float = 0;

	var frames:Int = 0;

	var samplesDone:Int = 0;

	override public function create():Void
	{
		super.create();

		#if sys
		if (Sys.args().length > 0)
			path = Sys.args()[0];
		#end

		boxes = new FlxTypedGroup<FlxSprite>();

		for (i in 0...24)
		{
			final box:FlxSprite = new FlxSprite(FlxG.random.float(0, FlxG.width - 64), FlxG.random.float(0, FlxG.height - 64));
			box.makeGraphic(64, 64, FlxColor.fromHSB(i * 15, 0.8, 1));
			box.velocity.set(FlxG.random.float(-300, 300), FlxG.random.float(-300, 300));
			box.angularVelocity = FlxG.random.float(-180, 180);
			box.elasticity = 1;
			boxes.add(box);
		}

		add(boxes);

		status = new FlxText(0, 0, 0, '', 24);
		status.setBorderStyle(OUTLINE, FlxColor.BLACK, 2);
		add(status);

		capture = new BitmapData(FlxG.width, FlxG.height, false, FlxColor.BLACK);

		recorder = new Recorder();

		if (!recorder.start(path, FlxG.width, FlxG.height, FPS, {videoCodec: 'h264', audioCodec: 'aac', sampleRate: RATE, channels: 2}))
		{
			status.text = 'Could not record: ${recorder.error}';
			recorder.dispose();
			recorder = null;
		}
	}

	override public function update(elapsed:Float):Void
	{
		super.update(elapsed);

		for (box in boxes)
		{
			if ((box.x < 0 && box.velocity.x < 0) || (box.x > FlxG.width - box.width && box.velocity.x > 0))
				box.velocity.x = -box.velocity.x;

			if ((box.y < 0 && box.velocity.y < 0) || (box.y > FlxG.height - box.height && box.velocity.y > 0))
				box.velocity.y = -box.velocity.y;
		}

		final recorder:Null<Recorder> = this.recorder;

		if (recorder == null)
			return;

		time += elapsed;
		status.text = 'Recording ${Math.floor(time * 10) / 10}s to $path';

		// The frame drawn last, at the encoder's frame rate
		if (time >= nextFrame)
		{
			capture.fillRect(capture.rect, FlxColor.BLACK);
			capture.draw(FlxG.game);

			final pixels:Bytes = capture.image.getPixels(new Rectangle(0, 0, capture.width, capture.height), PixelFormat.RGBA32);

			recorder.addVideo(pixels, nextFrame * 1000);
			nextFrame += 1 / FPS;
			frames++;
		}

		addTone(recorder, Std.int(time * RATE) - samplesDone);

		if (time >= SECONDS)
			finish(recorder);
	}

	/** A 440 Hz tone that rises an octave over the recording. */
	function addTone(recorder:Recorder, count:Int):Void
	{
		if (count <= 0)
			return;

		final samples:Bytes = Bytes.alloc(count * 4);

		for (i in 0...count)
		{
			final t:Float = (samplesDone + i) / RATE;
			final value:Int = Std.int(Math.sin(2 * Math.PI * 440 * Math.pow(2, t / SECONDS) * t) * 8000);
			samples.setUInt16(i * 4, value & 0xFFFF);
			samples.setUInt16(i * 4 + 2, value & 0xFFFF);
		}

		recorder.addAudio(samples, count);
		samplesDone += count;
	}

	function finish(recorder:Recorder):Void
	{
		this.recorder = null;

		final done:Bool = recorder.finish();
		final codec:String = '${recorder.videoCodec} and ${recorder.audioCodec}';
		final dropped:Int = recorder.droppedFrames;
		recorder.dispose();

		remove(boxes);

		if (!done)
		{
			status.text = 'Recording failed';
			return;
		}

		trace('Recorded $frames frames with $codec to $path, $dropped dropped');

		final video:FlxVideoSprite = new FlxVideoSprite();
		video.bitmap.onEncounteredError.add(function(message:String):Void
		{
			status.text = 'Error: $message';
		});
		video.bitmap.onEndReached.add(function():Void
		{
			trace('Done.');
		});
		insert(0, video);

		status.text = 'Recorded $frames frames with $codec, playing $path';

		if (video.load(path))
			FlxTimer.wait(0.001, () -> video.play());
	}
}
