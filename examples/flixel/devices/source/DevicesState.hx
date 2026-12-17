package;

import flixel.FlxG;
import flixel.FlxState;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import flixel.util.FlxTimer;

import hxffmpeg.flixel.FlxVideoSprite;

/**
 * Shows a capture device through FFmpeg's libavdevice: the camera (the screen on Windows), or the device given as the
 * first argument, such as `x11grab://:0.0`, `dshow://video=<camera name>` or `v4l2:///dev/video2`.
 */
class DevicesState extends FlxState
{
	var video:FlxVideoSprite;

	var status:FlxText;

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

		#if windows
		// A camera is dshow://video=<its name>
		var location:String = 'gdigrab://desktop';
		#elseif mac
		var location:String = 'avfoundation://0';
		#elseif android
		var location:String = 'android_camera://0';
		#else
		var location:String = 'v4l2:///dev/video0';
		#end

		#if sys
		if (Sys.args().length > 0)
			location = Sys.args()[0];
		#end

		status.text = location;

		if (video.load(location, [':device-options=framerate=30']))
			FlxTimer.wait(0.001, () -> video.play());
		else
			status.text = 'Could not open $location';
	}

	function fit():Void
	{
		if (video.bitmap == null || video.bitmap.bitmapData == null)
			return;

		final scale:Float = Math.min(FlxG.width / video.bitmap.bitmapData.width, FlxG.height / video.bitmap.bitmapData.height);

		video.setGraphicSize(video.bitmap.bitmapData.width * scale, video.bitmap.bitmapData.height * scale);
		video.updateHitbox();
		video.screenCenter();

		status.text += ' ${video.bitmap.bitmapData.width}x${video.bitmap.bitmapData.height}';
	}
}
