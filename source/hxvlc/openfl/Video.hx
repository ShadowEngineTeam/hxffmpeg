package hxvlc.openfl;

#if openfl
class Video extends hxffmpeg.openfl.Video
{
	public function new(?instance:hxvlc.impl.Instance, smoothing:Bool = true):Void
	{
		super(smoothing);
	}
}
#end
