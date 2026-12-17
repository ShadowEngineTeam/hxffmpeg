package;

import flixel.FlxBasic;
import flixel.FlxG;
import flixel.FlxState;

/** Plays the same video through every display class, the compatibility packages included, then exits with the result. */
class TestState extends FlxState
{
	static inline final VIDEO:String = 'assets/video.mp4';

	static inline final TIMEOUT:Float = 20;

	final tests:Array<{name:String, start:(Void->Void)->Void}> = [];

	var elapsed:Float = 0;

	var current:Int = -1;

	var failures:Int = 0;

	override public function create():Void
	{
		super.create();

		FlxG.autoPause = false;

		test('hxffmpeg.openfl.Video', openflVideo);
		test('hxffmpeg.flixel.FlxVideo', flxVideo);
		test('hxffmpeg.flixel.FlxVideoSprite', flxVideoSprite);
		test('hxvlc', hxvlcClasses);
		test('hxcodec.flixel.FlxVideo', hxcodecFlxVideo);
		test('hxcodec.flixel.FlxVideoSprite', hxcodecFlxVideoSprite);
		test('VideoHandler', done -> handler(new VideoHandler(), done));
		test('hxcodec.VideoHandler', done -> handler(new hxcodec.VideoHandler(), done));
		test('hxffmpeg.flixel.FlxVideo.resizeMode', resizeMode);
		test('hxcodec.VideoHandler looping', function(done:Void->Void):Void
		{
			final video:hxcodec.VideoHandler = new hxcodec.VideoHandler();

			video.playVideo(VIDEO, true);
			loops(video, done);
		});
		test('hxcodec.flixel.FlxVideo looping', function(done:Void->Void):Void
		{
			final video:hxcodec.flixel.FlxVideo = new hxcodec.flixel.FlxVideo();

			video.playMP4(VIDEO, true);
			loops(video, done);
		});
		test('hxcodec.flixel.FlxVideoSprite looping', function(done:Void->Void):Void
		{
			final video:hxcodec.flixel.FlxVideoSprite = new hxcodec.flixel.FlxVideoSprite();

			add(video);
			video.play(VIDEO, true);
			loops(video.bitmap, done);
		});
		test('vlc.MP4Handler looping', function(done:Void->Void):Void
		{
			final video:vlc.MP4Handler = new vlc.MP4Handler();

			video.playVideo(VIDEO, true);
			loops(video, done);
		});
		test('VideoSprite', videoSprite);
		test('hxcodec.VideoSprite', hxcodecVideoSprite);
		test('vlc.MP4Handler', mp4Handler);
		test('vlc.MP4Sprite', mp4Sprite);

		next();
	}

	function test(name:String, start:(Void->Void)->Void):Void
	{
		tests.push({name: name, start: start});
	}

	function next():Void
	{
		current++;
		elapsed = 0;

		if (current >= tests.length)
		{
			Sys.println(failures == 0 ? 'All tests passed.' : '$failures test(s) failed.');
			Sys.exit(failures == 0 ? 0 : 1);
		}

		final index:Int = current;

		tests[index].start(function():Void
		{
			if (index == current)
				finish('PASS');
		});
	}

	function finish(result:String):Void
	{
		Sys.println('$result ${tests[current].name}');

		if (result != 'PASS')
			failures++;

		forEach(basic -> basic.destroy());
		clear();
		next();
	}

	override public function update(elapsed:Float):Void
	{
		super.update(elapsed);

		this.elapsed += elapsed;

		if (this.elapsed > TIMEOUT)
			finish('FAIL');
	}

	/** Calls `done` once `condition` holds. */
	function when(condition:Void->Bool, done:Void->Void):Void
	{
		final watcher:Watcher = new Watcher(condition, done);

		add(watcher);
	}

	function openflVideo(done:Void->Void):Void
	{
		final video:hxffmpeg.openfl.Video = new hxffmpeg.openfl.Video();

		FlxG.stage.addChild(video);
		video.load(VIDEO);
		video.play();
		when(() -> video.isPlaying && video.time > 500 && video.bitmapData != null && video.bitmapData.width > 1, function():Void
		{
			video.position = 0.5;
			when(() -> video.position >= 0.5, function():Void
			{
				FlxG.stage.removeChild(video);
				video.dispose();
				done();
			});
		});
	}

	function flxVideo(done:Void->Void):Void
	{
		final video:hxffmpeg.flixel.FlxVideo = new hxffmpeg.flixel.FlxVideo();

		FlxG.addChildBelowMouse(video);
		video.onEndReached.add(function():Void
		{
			FlxG.removeChild(video);
			video.dispose();
			done();
		});
		video.load(VIDEO);
		video.play();
		when(() -> video.time > 200, () -> video.time = video.length - 300);
	}

	function flxVideoSprite(done:Void->Void):Void
	{
		final video:hxffmpeg.flixel.FlxVideoSprite = new hxffmpeg.flixel.FlxVideoSprite();

		add(video);
		video.load(VIDEO);
		video.play();
		when(() -> video.frameWidth > 1 && video.bitmap.time > 200, done);
	}

	function hxvlcClasses(done:Void->Void):Void
	{
		final sprite:hxvlc.flixel.FlxVideoSprite = new hxvlc.flixel.FlxVideoSprite();
		final video:hxvlc.flixel.FlxVideo = new hxvlc.flixel.FlxVideo();
		final bitmap:hxvlc.openfl.Video = new hxvlc.openfl.Video();

		add(sprite);

		for (load in [sprite.load, video.load, bitmap.load])
			load(VIDEO);

		for (play in [sprite.play, video.play, bitmap.play])
			play();

		when(() -> sprite.bitmap.time > 200 && video.time > 200 && bitmap.time > 200, function():Void
		{
			video.dispose();
			bitmap.dispose();
			done();
		});
	}

	function hxcodecFlxVideo(done:Void->Void):Void
	{
		final video:hxcodec.flixel.FlxVideo = new hxcodec.flixel.FlxVideo();

		video.playMP4(VIDEO);
		when(() -> video.time > 200, function():Void
		{
			video.dispose();

			// Disposed of, the player is gone and reports no length
			when(() -> video.length < 0, done);
		});
	}

	function hxcodecFlxVideoSprite(done:Void->Void):Void
	{
		final video:hxcodec.flixel.FlxVideoSprite = new hxcodec.flixel.FlxVideoSprite();

		add(video);
		video.play(VIDEO);
		when(() -> video.frameWidth > 1 && video.bitmap.time > 200, done);
	}

	function handler(video:hxcodec.VideoHandler, done:Void->Void):Void
	{
		video.finishCallback = done;
		video.playVideo(VIDEO);
		when(() -> video.isDisplaying && video.videoWidth > 1 && video.time > 200, () -> video.time = video.length - 300);
	}

	/** Goes near the end and waits for the start to play again. */
	function loops(video:hxffmpeg.openfl.Video, done:Void->Void):Void
	{
		when(() -> video.time > 200, function():Void
		{
			video.time = video.length - 300;
			when(() -> video.time > video.length - 250, () -> when(() -> video.isPlaying && video.time > 100 && video.time < 2000, function():Void
			{
				video.dispose();
				done();
			}));
		});
	}

	function resizeMode(done:Void->Void):Void
	{
		final video:hxffmpeg.flixel.FlxVideo = new hxffmpeg.flixel.FlxVideo();

		FlxG.addChildBelowMouse(video);
		video.load(VIDEO);
		video.play();
		when(() -> video.bitmapData != null && video.bitmapData.width > 1, function():Void
		{
			video.width = 10;
			video.resizeMode = flixel.util.FlxAxes.X;

			final resized:Bool = Math.abs(video.width - FlxG.scaleMode.gameSize.x) < 1 && Math.abs(video.height - video.bitmapData.height) < 1;

			video.width = 10;
			video.resizeMode = flixel.util.FlxAxes.NONE;

			final kept:Bool = Math.abs(video.width - 10) < 1;

			FlxG.removeChild(video);
			video.dispose();

			if (resized && kept)
				done();
		});
	}

	function videoSprite(done:Void->Void):Void
	{
		final video:VideoSprite = new VideoSprite();

		add(video);
		video.graphicLoadedCallback = done;
		video.playVideo(VIDEO);
	}

	function hxcodecVideoSprite(done:Void->Void):Void
	{
		final video:hxcodec.VideoSprite = new hxcodec.VideoSprite();

		add(video);
		video.graphicLoadedCallback = done;
		video.playVideo(VIDEO);
	}

	function mp4Handler(done:Void->Void):Void
	{
		final video:vlc.MP4Handler = new vlc.MP4Handler();

		video.finishCallback = done;
		video.playVideo(VIDEO);
		when(() -> video.isPlaying && video.time > 200, () -> video.time = video.length - 300);
	}

	function mp4Sprite(done:Void->Void):Void
	{
		final video:vlc.MP4Sprite = new vlc.MP4Sprite();

		add(video);
		video.readyCallback = () -> when(() -> video.frameWidth > 1, done);
		video.playVideo(VIDEO);
	}
}

private class Watcher extends FlxBasic
{
	final condition:Void->Bool;

	final done:Void->Void;

	public function new(condition:Void->Bool, done:Void->Void):Void
	{
		super();

		this.condition = condition;
		this.done = done;
	}

	override public function update(elapsed:Float):Void
	{
		if (active && condition())
		{
			active = false;
			done();
		}
	}
}
