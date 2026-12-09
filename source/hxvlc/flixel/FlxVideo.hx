package hxvlc.flixel;

#if flixel
class FlxVideo extends hxffmpeg.flixel.FlxVideo
{
	public function new(?instance:hxvlc.impl.Instance, smoothing:Bool = true):Void
	{
		super(smoothing);
	}
}
#end
