package;

import flixel.FlxG;
import flixel.FlxState;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import flixel.util.FlxTimer;

import hxffmpeg.flixel.FlxVideoSprite;

/**
 * Plays assets/subtitles.mkv, or the file given as the first argument, with its subtitles drawn over the frames
 * (libass for text, the pictures of PGS, DVD and DVB as they are). Click for the next subtitle track, or none.
 */
class SubtitlesState extends FlxState
{
	var video:FlxVideoSprite;

	var status:FlxText;

	var text:FlxText;

	override public function create():Void
	{
		super.create();

		video = new FlxVideoSprite();
		video.antialiasing = true;
		video.bitmap.onVideoFormatSetup.add(fit);
		video.bitmap.onEncounteredError.add(function(message:String):Void
		{
			status.text = 'Error: $message';
		});
		// The cue as text too, for a game that draws its own
		video.bitmap.onSubtitleChanged.add(function(cue:Null<String>):Void
		{
			text.text = cue ?? '';
		});
		add(video);

		status = new FlxText(0, 0, 0, '', 20);
		status.setBorderStyle(OUTLINE, FlxColor.BLACK, 2);
		add(status);

		text = new FlxText(0, FlxG.height - 40, FlxG.width, '', 16);
		text.setFormat(null, 16, FlxColor.GRAY, CENTER);
		add(text);

		var location:String = 'assets/subtitles.mkv';

		#if sys
		if (Sys.args().length > 0)
			location = Sys.args()[0];
		#end

		if (video.load(location, [':sub-language=eng', ':input-repeat=65535']))
			FlxTimer.wait(0.001, () -> video.play());
	}

	function fit():Void
	{
		if (video.bitmap == null || video.bitmap.bitmapData == null)
			return;

		final scale:Float = Math.min(FlxG.width / video.bitmap.bitmapData.width, FlxG.height / video.bitmap.bitmapData.height);

		video.setGraphicSize(video.bitmap.bitmapData.width * scale, video.bitmap.bitmapData.height * scale);
		video.updateHitbox();
		video.screenCenter();
	}

	override public function update(elapsed:Float):Void
	{
		super.update(elapsed);

		final bitmap:Null<hxffmpeg.flixel.FlxInternalVideo> = video.bitmap;

		if (bitmap == null)
			return;

		// Tracks count from 0; -1 is none
		if ((FlxG.mouse.justPressed || FlxG.keys.justPressed.SPACE) && bitmap.spuTrackCount > 0)
			bitmap.spuTrack = bitmap.spuTrack + 1 >= bitmap.spuTrackCount ? -1 : bitmap.spuTrack + 1;

		final track:String = bitmap.spuTrack < 0 ? 'none' : '${bitmap.spuTrack + 1} of ${bitmap.spuTrackCount}';
		final line:String = 'Subtitle track: $track';

		if (status.text != line)
			status.text = line;
	}
}
