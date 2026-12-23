package hxffmpeg.util;

#if macro
import haxe.macro.Compiler;

import sys.io.Process;

class NasmMacro
{
	/** Defines `HXFFMPEG_NASM_MISSING`, for `project/defines.xml`, when NASM is not in the `PATH`. */
	public static function check():Void
	{
		var found:Bool = false;

		try
		{
			final process:Process = new Process('nasm', ['-v']);
			found = process.exitCode() == 0;
			process.close();
		}
		catch (e:haxe.Exception) {}

		if (!found)
			Compiler.define('HXFFMPEG_NASM_MISSING');
	}
}
#end
