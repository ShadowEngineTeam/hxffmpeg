package hxcodec.flixel;

import flixel.FlxG;
import hxvlc.openfl.Video as HxvlcVideo;
import openfl.events.Event;
import sys.FileSystem;

class FlxVideo extends HxvlcVideo
{
	public var autoResize:Bool = true;

	public function new():Void
	{
		super();

		onOpening.add(function()
		{
			#if FLX_SOUND_SYSTEM
			volume = (FlxG.sound.muted ? 0 : 1) * FlxG.sound.volume;
			#end
		});

		FlxG.addChildBelowMouse(this);
	}

	public function playMP4(location:String, shouldLoop:Bool = false):Bool
	{
		if (FlxG.autoPause)
		{
			if (!FlxG.signals.focusGained.has(resume))
				FlxG.signals.focusGained.add(resume);

			if (!FlxG.signals.focusLost.has(pause))
				FlxG.signals.focusLost.add(pause);
		}

		FlxG.stage.addEventListener(Event.ENTER_FRAME, onEnterFrame);

		var videoPath = location;
		if (FileSystem.exists(Sys.getCwd() + location))
			videoPath = Sys.getCwd() + location;

		if (!load(videoPath, shouldLoop ? ['input-repeat=65535'] : null))
			return false;

		resume();
		return true;
	}

	override public function dispose():Void
	{
		if (FlxG.autoPause)
		{
			if (FlxG.signals.focusGained.has(resume))
				FlxG.signals.focusGained.remove(resume);

			if (FlxG.signals.focusLost.has(pause))
				FlxG.signals.focusLost.remove(pause);
		}

		if (FlxG.stage.hasEventListener(Event.ENTER_FRAME))
			FlxG.stage.removeEventListener(Event.ENTER_FRAME, onEnterFrame);

		FlxG.removeChild(this);

		super.dispose();
	}

	@:noCompletion private function onEnterFrame(e:Event):Void
	{
		if (autoResize)
		{
			var aspectRatio:Float = FlxG.width / FlxG.height;

			if (FlxG.stage.stageWidth / FlxG.stage.stageHeight > aspectRatio)
			{
				// stage is wider than video
				width = FlxG.stage.stageHeight * aspectRatio;
				height = FlxG.stage.stageHeight;
			}
			else
			{
				// stage is taller than video
				width = FlxG.stage.stageWidth;
				height = FlxG.stage.stageWidth * (1 / aspectRatio);
			}
		}

		#if FLX_SOUND_SYSTEM
		volume = (FlxG.sound.muted ? 0 : 1) * FlxG.sound.volume;
		#end
	}
}
