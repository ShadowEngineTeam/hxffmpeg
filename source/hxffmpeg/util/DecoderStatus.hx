package hxffmpeg.util;

#if macro
import haxe.macro.Context;
import haxe.macro.Expr;
#end

/** bgfx's video decoder status, where the lime in use reports it, as ShadowEngineTeam's fork does; others give `null`. */
class DecoderStatus
{
	/** Whether the lime in use reports the status. */
	public static macro function available():Expr
	{
		return macro $v{exists()};
	}

	/** The status of a video texture, `null` where lime does not report it or bgfx has not made the decoder. */
	public static macro function get(bgfx:Expr, texture:Expr):Expr
	{
		if (exists())
			return macro($bgfx.getVideoDecoderStatus($texture) : Null<{decoded:Int, failed:Int, presented:Int}>);

		return macro(null : Null<{decoded:Int, failed:Int, presented:Int}>);
	}

	#if macro
	private static function exists():Bool
	{
		try
		{
			return Context.getType('lime.graphics.bgfx.BGFXVideoDecoderStatus') != null;
		}
		catch (_:Dynamic)
		{
			return false;
		}
	}
	#end
}
