package;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxState;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import flixel.util.FlxTimer;

import hxffmpeg.flixel.FlxVideo;

/**
 * Plays assets/audio.opus, or the file given as the first argument (FLAC, Opus, tracker modules, game music...),
 * through an `FlxVideo` with no picture. Click to pause and resume; the bar shows where it is.
 */
class AudioState extends FlxState
{
	var audio:FlxVideo;

	var status:FlxText;

	var bar:FlxSprite;

	override public function create():Void
	{
		super.create();

		status = new FlxText(0, FlxG.height / 2 - 60, FlxG.width, '', 24);
		status.alignment = CENTER;
		add(status);

		bar = new FlxSprite(FlxG.width * 0.1, FlxG.height / 2).makeGraphic(1, 12, FlxColor.WHITE);
		bar.origin.set(0, 0);
		add(bar);

		audio = new FlxVideo();
		audio.onEncounteredError.add(function(message:String):Void
		{
			status.text = 'Error: $message';
		});
		audio.onEndReached.add(function():Void
		{
			trace('Done.');
		});
		audio.onAudioFormatSetup.add(function():Void
		{
			trace('Audio track ${audio.audioTrack + 1} of ${audio.audioTrackCount}');
		});

		var location:String = 'assets/audio.opus';

		#if sys
		if (Sys.args().length > 0)
			location = Sys.args()[0];
		#end

		if (audio.load(location))
			FlxTimer.wait(0.001, () -> audio.play());
		else
			status.text = 'Could not load $location';
	}

	override public function update(elapsed:Float):Void
	{
		super.update(elapsed);

		if (FlxG.mouse.justPressed || FlxG.keys.justPressed.SPACE)
		{
			if (audio.isPlaying)
				audio.pause();
			else
				audio.resume();
		}

		final time:Int = haxe.Int64.toInt(audio.time);
		final length:Int = haxe.Int64.toInt(audio.length);

		bar.scale.x = length > 0 ? FlxG.width * 0.8 * Math.min(time / length, 1) : 0;

		final line:String = '${seconds(time)} / ${seconds(length)}${audio.isPlaying ? '' : ' | paused'}';

		if (status.text != line && !StringTools.startsWith(status.text, 'Error'))
			status.text = line;
	}

	function seconds(ms:Int):String
	{
		final total:Int = Std.int(ms / 1000);

		return total < 0 ? '--' : '${Std.int(total / 60)}:${StringTools.lpad(Std.string(total % 60), '0', 2)}';
	}
}
