package hxvlc.flixel;

#if flixel
class FlxVideo extends hxffmpeg.flixel.FlxVideo
{
	public function new(?instance:Dynamic, smoothing:Bool = true):Void
	{
		super(smoothing);
	}
}
#end
