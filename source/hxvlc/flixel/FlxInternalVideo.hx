package hxvlc.flixel;

#if flixel
class FlxInternalVideo extends hxffmpeg.flixel.FlxInternalVideo
{
	public function new(?instance:hxvlc.impl.Instance, smoothing:Bool = true):Void
	{
		super(smoothing);
	}
}
#end
