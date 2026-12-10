package;

import flixel.FlxG;
import flixel.FlxState;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import flixel.util.FlxTimer;

import hxffmpeg.flixel.FlxVideoSprite;
import hxffmpeg.impl.VideoBackend;

/**
 * Plays assets/video.mp4, the asset named by `?video=` on the web, or the path or URL given as the first argument,
 * in an `FlxVideoSprite`. Click the middle to pause and resume, the left or right third to seek 5 seconds.
 */
@:cppFileCode("#ifdef __EMSCRIPTEN__\n#include <emscripten.h>\n#endif")
class PlayState extends FlxState
{
	var video:FlxVideoSprite;

	var status:FlxText;

	var subtitle:FlxText;

	var frames:Int = 0;

	var fpsTime:Float = 0;

	override public function create():Void
	{
		super.create();

		video = new FlxVideoSprite();
		video.antialiasing = true;
		video.bitmap.onVideoFormatSetup.add(fit);
		video.bitmap.onEndReached.add(function():Void
		{
			trace('Done.');
		});
		video.bitmap.onEncounteredError.add(function(message:String):Void
		{
			trace('Error: $message');
			status.text = 'Error: $message';
		});
		video.bitmap.onSubtitleChanged.add(function(text:Null<String>):Void
		{
			subtitle.text = text ?? '';
		});
		add(video);

		status = new FlxText(0, 0, 0, '', 16);
		status.setBorderStyle(OUTLINE, FlxColor.BLACK, 1);
		add(status);

		subtitle = new FlxText(FlxG.width * 0.05, FlxG.height - 100, FlxG.width * 0.9, '', 26);
		subtitle.setFormat(null, 26, FlxColor.WHITE, CENTER, OUTLINE, FlxColor.BLACK);
		subtitle.bold = true;
		add(subtitle);

		final location:String = requestedVideo();

		if (video.load(location, [':sub-language=eng']))
			FlxTimer.wait(0.001, () -> video.play());
		else
			status.text = 'Could not load $location';
	}

	function requestedVideo():String
	{
		#if emscripten
		final search:String = untyped __cpp__('::String(emscripten_run_script_string("new URLSearchParams(location.search).get(\'video\') || \'\'"))');

		if (search != null && search.length > 0 && search.indexOf('/') < 0)
			return 'assets/$search';
		#elseif sys
		final args:Array<String> = Sys.args();

		if (args.length > 0)
			return args[0];
		#end

		return 'assets/video.mp4';
	}

	function fit():Void
	{
		if (video.bitmap == null || video.bitmap.bitmapData == null)
			return;

		final scale:Float = Math.min(FlxG.width / video.bitmap.bitmapData.width, FlxG.height / video.bitmap.bitmapData.height);

		video.setGraphicSize(video.bitmap.bitmapData.width * scale, video.bitmap.bitmapData.height * scale);
		video.updateHitbox();
		video.screenCenter();
	}

	override public function update(elapsed:Float):Void
	{
		super.update(elapsed);

		if (FlxG.mouse.justPressed && video.bitmap != null)
		{
			final third:Float = FlxG.width / 3;

			if (FlxG.mouse.viewX < third)
				video.bitmap.time = video.bitmap.time - 5000 < 0 ? 0 : video.bitmap.time - 5000;
			else if (FlxG.mouse.viewX > third * 2)
				video.bitmap.time = video.bitmap.time + 5000;
			else
				video.togglePaused();
		}

		frames++;
		fpsTime += elapsed;

		// The text is drawn into a texture each time it changes, so it changes at most once a second
		if (fpsTime < 1)
			return;

		final fps:Int = frames;
		frames = 0;
		fpsTime = 0;

		final backend:String = switch (video.bitmap?.videoBackend)
		{
			case VideoBackend.WEBCODECS_HARDWARE: 'WebCodecs (hardware)';
			case VideoBackend.WEBCODECS: 'WebCodecs';
			case VideoBackend.SOFTWARE: 'FFmpeg (software)';
			case VideoBackend.HARDWARE: 'FFmpeg (hardware)';
			case VideoBackend.GPU: 'bgfx (hardware)';
			default: '...';
		}

		final bitmap:Null<hxffmpeg.flixel.FlxInternalVideo> = video.bitmap;
		final size:String = bitmap?.bitmapData != null ? '${bitmap.bitmapData.width}x${bitmap.bitmapData.height}' : '';
		final text:String = bitmap == null ? '' : '$backend $size | ${seconds(bitmap.time)} / ${seconds(bitmap.length)} | $fps fps${bitmap.isPlaying ? '' : ' | paused'}';

		if (status.text != text)
		{
			status.text = text;

			#if emscripten
			// For automated tests of the page
			untyped __cpp__('EM_ASM({ window.hxffmpegStatus = UTF8ToString($0); window.hxffmpegSubtitle = UTF8ToString($1); }, {0}.utf8_str(), {1}.utf8_str())', text, subtitle.text);
			#end
		}
	}

	function seconds(ms:haxe.Int64):String
	{
		final total:Int = Std.int(haxe.Int64.toInt(ms) / 1000);

		return total < 0 ? '--' : '${Std.int(total / 60)}:${StringTools.lpad(Std.string(total % 60), '0', 2)}';
	}
}
