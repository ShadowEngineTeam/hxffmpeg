package;

import haxe.Int64;
import haxe.io.Bytes;

import hxffmpeg.Recorder;
import hxffmpeg.impl.FrameLayout;
import hxffmpeg.impl.Player;
import hxffmpeg.impl.PlayerEvent;

import sys.io.File;

/** Run from the `tests` folder: opens, decodes, seeks, loops, records and closes media without a window. */
class Main
{
	static inline final ASSETS:String = '../examples/assets';

	static var failures:Int = 0;

	static function main():Void
	{
		run('version', version);
		run('video from a file', () -> video(player -> player.openFile('$ASSETS/video.mp4')));
		run('video from bytes', () -> video(player -> player.openBytes(File.getBytes('$ASSETS/video.mp4'))));
		run('audio', audio);
		run('subtitles', subtitles);
		run('repeat', repeat);
		run('filters', filters);
		run('errors', errors);
		run('disposing while opening', disposeEarly);
		run('recorder', record);

		Sys.println(failures == 0 ? 'All tests passed.' : '$failures test(s) failed.');
		Sys.exit(failures == 0 ? 0 : 1);
	}

	static function run(name:String, test:Void->Void):Void
	{
		try
		{
			test();
			Sys.println('PASS $name');
		}
		catch (e:haxe.Exception)
		{
			failures++;
			Sys.println('FAIL $name: ${e.message}');
		}
	}

	static function check(condition:Bool, message:String):Void
	{
		if (!condition)
			throw message;
	}

	/** Updates the player until `done`, reading audio as an output would. */
	static function pump(player:Player, what:String, done:PlayerEvent->Bool, seconds:Float = 15):Void
	{
		final samples:Bytes = Bytes.alloc(48000 * 4);
		final end:Float = Sys.time() + seconds;

		while (Sys.time() < end)
		{
			player.update();

			final event:PlayerEvent = player.pollEvent();

			player.readAudio(samples);

			if (done(event))
				return;

			if (event == ERROR)
				throw '$what: ${player.error}';

			if (event == NONE)
				Sys.sleep(0.002);
		}

		throw 'timed out waiting for $what';
	}

	static function waitEvent(player:Player, event:PlayerEvent, what:String):Void
	{
		pump(player, what, current -> current == event);
	}

	static function waitFrame(player:Player, pixels:Bytes, what:String):Void
	{
		pump(player, what, _ -> player.copyFrame(pixels));
	}

	static function isBlank(pixels:Bytes):Bool
	{
		final first:Int = pixels.getInt32(0);

		for (i in 0...Std.int(pixels.length / 4))
		{
			if (pixels.getInt32(i * 4) != first)
				return false;
		}

		return true;
	}

	static function version():Void
	{
		check(Player.version.length > 0, 'no version');
		check(Player.configuration.length > 0, 'no configuration');
	}

	static function video(open:Player->Bool):Void
	{
		final player:Player = new Player();

		check(open(player), 'could not open');
		player.play();
		waitEvent(player, VIDEO_FORMAT, 'the video format');
		check(player.videoWidth > 0 && player.videoHeight > 0, 'no size');
		check(player.length > 0, 'no length');
		check(player.isSeekable, 'not seekable');

		final pixels:Bytes = Bytes.alloc(player.videoWidth * player.videoHeight * 4);
		final target:Int64 = player.length / 2;

		waitFrame(player, pixels, 'the first frame');
		check(player.isPlaying, 'not playing');
		check(player.frameLayout() == FrameLayout.RGBA, 'not RGBA');

		player.time = target;
		pump(player, 'the time sought', _ -> player.time >= target - 100 && player.time < target + 3000);
		waitFrame(player, pixels, 'a frame after the seek');
		check(!isBlank(pixels), 'the frame is one colour');

		player.pause();
		waitEvent(player, PAUSED, 'the pause');

		final paused:Int64 = player.time;

		Sys.sleep(0.1);
		player.update();
		check(player.time == paused, 'the clock runs while paused');

		player.rate = 2;
		check(player.rate == 2, 'rate not kept');
		player.resume();
		player.time = player.length - 300;
		waitEvent(player, END_REACHED, 'the end');

		player.stop();
		player.dispose();
		check(!player.isPlaying && !player.copyFrame(pixels), 'alive after dispose');
		player.dispose();
	}

	static function audio():Void
	{
		final player:Player = new Player();
		final samples:Bytes = Bytes.alloc(48000 * 4);
		var frames:Int = 0;
		var loud:Bool = false;

		check(player.openFile('$ASSETS/audio.opus'), 'could not open');
		player.play();
		waitEvent(player, AUDIO_FORMAT, 'the audio format');
		check(player.audioRate > 0 && player.audioChannels > 0 && player.audioTrackCount == 1, 'wrong format');

		final end:Float = Sys.time() + 15;

		while ((frames < player.audioRate || !loud) && Sys.time() < end)
		{
			player.update();

			final read:Int = player.readAudio(samples);

			for (i in 0...read * player.audioChannels)
				loud = loud || samples.getUInt16(i * 2) != 0;

			frames += read;
			Sys.sleep(0.005);
		}

		check(frames >= player.audioRate, 'less than a second of audio');
		check(loud, 'silence');
		player.dispose();
	}

	static function subtitles():Void
	{
		final player:Player = new Player();

		player.setSubtitleLanguage('eng');
		check(player.openFile('$ASSETS/subtitles.mkv'), 'could not open');
		player.play();
		pump(player, 'a subtitle', event -> event == SUBTITLE_CHANGED && player.subtitle != null);
		check(player.subtitleTrackCount > 0, 'no tracks');
		player.subtitleTrack = -1;
		check(player.subtitleTrack == -1, 'the track is still on');
		player.dispose();
	}

	static function repeat():Void
	{
		final player:Player = new Player();

		player.setRepeat(1);
		check(player.openFile('$ASSETS/video.mp4'), 'could not open');
		player.play();
		waitEvent(player, LENGTH_CHANGED, 'the length');

		var last:Int64 = player.length - 400;
		var loops:Int = 0;

		player.time = last;
		pump(player, 'the loop', function(event:PlayerEvent):Bool
		{
			check(event != END_REACHED, 'ended instead of looping');

			if (player.time < last - 1000)
				loops++;

			last = player.time;
			return loops > 0;
		});

		player.setRepeat(0);
		player.time = player.length - 300;
		waitEvent(player, END_REACHED, 'the end without a repeat');
		player.dispose();
	}

	static function filters():Void
	{
		final player:Player = new Player();

		player.setVideoFilter('scale=64:36,hflip');
		player.setAudioFilter('atempo=1.5');
		check(player.openFile('$ASSETS/video.mp4'), 'could not open');
		player.play();
		waitEvent(player, VIDEO_FORMAT, 'the video format');
		check(player.videoWidth == 64 && player.videoHeight == 36, 'the graph did not scale: ${player.videoWidth}x${player.videoHeight}');
		waitFrame(player, Bytes.alloc(64 * 36 * 4), 'a frame');
		player.dispose();
	}

	static function errors():Void
	{
		final player:Player = new Player();

		if (player.openFile('missing.mp4'))
			pump(player, 'the error', event -> event == ERROR);

		check(!player.openBytes(Bytes.alloc(0)), 'opened nothing');

		if (player.openBytes(Bytes.ofString('This is not a video.')))
		{
			player.play();
			pump(player, 'the error', event -> event == ERROR);
			check(player.error != null && player.error.length > 0, 'no message');
		}

		player.dispose();
	}

	static function disposeEarly():Void
	{
		for (i in 0...20)
		{
			final player:Player = new Player();

			player.openFile('$ASSETS/video.mp4');
			player.play();
			Sys.sleep(i * 0.003);
			player.update();
			player.dispose();
		}
	}

	static function record():Void
	{
		final path:String = 'export/recording.mp4';
		final recorder:Recorder = new Recorder();

		check(recorder.start(path, 320, 180, 30, {videoCodec: 'h264', audioCodec: 'aac', hardware: false}), 'could not start: ${recorder.error}');

		final pixels:Bytes = Bytes.alloc(320 * 180 * 4);

		for (i in 0...30)
		{
			for (p in 0...320 * 180)
				pixels.setInt32(p * 4, 0xFF000000 | ((p + i * 8) % 256) << 8 | i * 8);

			check(recorder.addVideo(pixels), 'frame $i refused: ${recorder.error}');
			check(recorder.addAudio(Bytes.alloc(1470 * 4)), 'audio $i refused: ${recorder.error}');
		}

		check(recorder.finish(), 'could not finish: ${recorder.error}');
		recorder.dispose();

		final player:Player = new Player();

		check(player.openFile(path), 'could not open the recording');
		player.play();
		waitEvent(player, VIDEO_FORMAT, 'the recording');
		check(player.videoWidth == 320 && player.videoHeight == 180, 'wrong size');
		check(player.length > 900 && player.length < 1200, 'wrong length: ${player.length}');
		waitEvent(player, END_REACHED, 'the end of the recording');
		player.dispose();
	}
}
