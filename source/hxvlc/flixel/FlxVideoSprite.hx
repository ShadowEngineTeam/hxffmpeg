package hxvlc.flixel;

#if flixel
class FlxVideoSprite extends hxffmpeg.flixel.FlxVideoSprite
{
	public function new(?instance:Dynamic, ?x:Float = 0, ?y:Float = 0):Void
	{
		super(x, y);
	}
}
#end
