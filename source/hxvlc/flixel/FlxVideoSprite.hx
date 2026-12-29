package hxvlc.flixel;

#if flixel
class FlxVideoSprite extends hxffmpeg.flixel.FlxVideoSprite
{
	public function new(?instance:Dynamic, ?x:Float = 0, ?y:Float = 0):Void
	{
		// Scripts can not skip the first argument as compiled code does, so (x, y) gives an x here
		if (instance is Float)
			super(instance, x);
		else
			super(x, y);
	}
}
#end
