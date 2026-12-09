package hxffmpeg.flixel;

#if flixel
import flixel.FlxG;
import flixel.FlxSprite;
import flixel.graphics.FlxGraphic;
import flixel.util.FlxColor;

import openfl.display.BitmapData;

/**
 * This class extends `FlxSprite` to display video files in HaxeFlixel.
 *
 * ```haxe
 * final video:FlxVideoSprite = new FlxVideoSprite(0, 0);
 * video.antialiasing = true;
 * video.bitmap.onVideoFormatSetup.add(function():Void
 * {
 * 	if (video.bitmap != null && video.bitmap.bitmapData != null)
 * 	{
 * 		final scale:Float = Math.min(FlxG.width / video.bitmap.bitmapData.width, FlxG.height / video.bitmap.bitmapData.height);
 * 
 * 		video.setGraphicSize(video.bitmap.bitmapData.width * scale, video.bitmap.bitmapData.height * scale);
 * 		video.updateHitbox();
 * 		video.screenCenter();
 * 	}
 * });
 * video.bitmap.onEndReached.add(video.destroy);
 * add(video);
 * 
 * if (video.load('assets/videos/video.mp4'))
 * 	FlxTimer.wait(0.001, () -> video.play());
 * ```
 */
class FlxVideoSprite extends FlxSprite
{
	/** The video bitmap object. */
	public var bitmap:Null<FlxInternalVideo>;

	/**
	 * Creates a `FlxVideoSprite` at a specified position.
	 * 
	 * @param x The initial X position of the sprite.
	 * @param y The initial Y position of the sprite.
	 */
	public function new(?x:Float = 0, ?y:Float = 0):Void
	{
		super(x, y);

		makeGraphic(1, 1, FlxColor.TRANSPARENT);

		bitmap = new FlxInternalVideo(antialiasing);
		bitmap.onVideoFormatSetup.add(function():Void
		{
			final videoBitmapData:Null<BitmapData> = bitmap?.bitmapData;

			if (videoBitmapData != null)
				loadGraphic(FlxGraphic.fromBitmapData(videoBitmapData, false, null, false));
		});
		bitmap.visible = false;
		FlxG.game.addChild(bitmap);
	}

	@:inheritDoc(hxffmpeg.openfl.Video.load)
	public function load(location:hxffmpeg.openfl.Location, ?options:Array<String>):Bool
	{
		return bitmap != null ? bitmap.load(location, options) : false;
	}

	@:inheritDoc(hxffmpeg.openfl.Video.precache)
	public function precache(location:hxffmpeg.openfl.Location, ?options:Array<String>):Bool
	{
		return bitmap != null ? bitmap.precache(location, options) : false;
	}

	@:inheritDoc(hxffmpeg.openfl.Video.play)
	public function play():Bool
	{
		return bitmap != null ? bitmap.play() : false;
	}

	@:inheritDoc(hxffmpeg.openfl.Video.stop)
	public function stop():Void
	{
		if (bitmap != null)
			bitmap.stop();
	}

	@:inheritDoc(hxffmpeg.openfl.Video.pause)
	public function pause():Void
	{
		if (bitmap != null)
			bitmap.pause();
	}

	@:inheritDoc(hxffmpeg.openfl.Video.resume)
	public function resume():Void
	{
		if (bitmap != null)
			bitmap.resume();
	}

	@:inheritDoc(hxffmpeg.openfl.Video.togglePaused)
	public function togglePaused():Void
	{
		if (bitmap != null)
			bitmap.togglePaused();
	}

	@:dox(hide)
	public override function destroy():Void
	{
		super.destroy();

		if (bitmap != null)
		{
			FlxG.removeChild(bitmap);
			bitmap.dispose();
			bitmap = null;
		}
	}

	@:dox(hide)
	public override function kill():Void
	{
		if (bitmap != null)
			bitmap.pause();

		super.kill();
	}

	@:dox(hide)
	public override function revive():Void
	{
		super.revive();

		if (bitmap != null)
			bitmap.resume();
	}

	@:noCompletion
	private override function set_antialiasing(value:Bool):Bool
	{
		return antialiasing = (bitmap == null ? value : (bitmap.smoothing = value));
	}
}
#end
