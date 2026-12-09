package hxvlc.flixel;

#if flixel
class FlxInternalVideo extends hxffmpeg.flixel.FlxInternalVideo
{
	public function new(?instance:Dynamic, smoothing:Bool = true):Void
	{
		super(smoothing);
	}
}
#end
