package;

import flixel.FlxG;
import flixel.FlxState;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import flixel.util.FlxTimer;

import hxffmpeg.flixel.FlxVideoSprite;

/**
 * Plays assets/video.mp4 through FFmpeg filtergraphs, given as `:vf=` and `:af=` options. Click for the next graph.
 */
class FiltersState extends FlxState
{
	static final GRAPHS:Array<{video:String, audio:String}> = [
		{video: 'hflip', audio: ''},
		{video: 'hue=s=0,curves=preset=strong_contrast', audio: 'aecho=0.8:0.8:250:0.4'},
		{video: 'edgedetect=mode=colormix', audio: ''},
		{video: 'gblur=sigma=8', audio: 'lowpass=f=600'},
		{video: 'drawgrid=w=64:h=64:t=2:c=white@0.5,negate', audio: ''},
		{video: 'zscale=w=320:h=180:filter=point:pin=709:tin=709:min=709:p=709:t=709:m=709,zscale=w=640:h=360:filter=point', audio: ''},
		{video: 'qrencode=text=hxffmpeg:q=100:Q=140:x=20:y=20,quirc', audio: 'atempo=1.25'},
	];

	var video:FlxVideoSprite;

	var status:FlxText;

	var graph:Int = 0;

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
		add(video);

		status = new FlxText(0, 0, 0, '', 20);
		status.setBorderStyle(OUTLINE, FlxColor.BLACK, 2);
		add(status);

		load();
	}

	function load():Void
	{
		final time:haxe.Int64 = video.bitmap.time;
		final current:{video:String, audio:String} = GRAPHS[graph];

		status.text = '-vf ${current.video}${current.audio.length > 0 ? '  -af ${current.audio}' : ''}';

		if (video.load('assets/video.mp4', [':vf=${current.video}', ':af=${current.audio}']))
		{
			FlxTimer.wait(0.001, function():Void
			{
				video.play();
				video.bitmap.time = time;
			});
		}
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

		if (FlxG.mouse.justPressed || FlxG.keys.justPressed.SPACE)
		{
			graph = (graph + 1) % GRAPHS.length;
			load();
		}
	}
}
