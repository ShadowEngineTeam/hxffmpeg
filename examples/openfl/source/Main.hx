package;

import hxffmpeg.impl.VideoBackend;
import hxffmpeg.openfl.Video;

#if lime_bgfx
import lime.graphics.bgfx.BGFXRendererType;
#end

import openfl.Lib;
import openfl.display.Sprite;
import openfl.events.Event;
import openfl.events.MouseEvent;
import openfl.text.TextField;
import openfl.text.TextFormat;
import openfl.text.TextFormatAlign;

/**
 * Plays assets/video.mp4, the asset named by `?video=` on the web, or the path or URL given as the first argument.
 * Tap the middle to pause and resume, the left or right third to seek 5 seconds.
 */
@:cppFileCode("#ifdef __EMSCRIPTEN__\n#include <emscripten.h>\n#endif")
@:access(openfl.display3D.Context3D)
class Main extends Sprite
{
	var video:Video;

	var status:TextField;

	var subtitle:TextField;

	var frames:Int = 0;

	var fps:Int = 0;

	var fpsTime:Int = 0;

	public function new():Void
	{
		super();

		video = new Video();
		video.onVideoFormatSetup.add(resize);
		video.onEndReached.add(function():Void
		{
			trace('Done.');
		});
		video.onEncounteredError.add(function(message:String):Void
		{
			trace('Error: $message');
			status.text = 'Error: $message';
		});
		video.onSubtitleChanged.add(function(text:Null<String>):Void
		{
			subtitle.text = text ?? '';
			resize();
		});
		addChild(video);

		status = new TextField();
		status.defaultTextFormat = new TextFormat('_sans', 16, 0xFFFFFF);
		status.background = true;
		status.backgroundColor = 0x000000;
		status.autoSize = LEFT;
		status.selectable = false;
		status.mouseEnabled = false;
		addChild(status);

		subtitle = new TextField();
		subtitle.defaultTextFormat = new TextFormat('_sans', 26, 0xFFFFFF, true, null, null, null, null, TextFormatAlign.CENTER);
		subtitle.multiline = true;
		subtitle.wordWrap = true;
		subtitle.selectable = false;
		subtitle.mouseEnabled = false;
		addChild(subtitle);

		stage.addEventListener(Event.RESIZE, function(_):Void resize());
		stage.addEventListener(MouseEvent.MOUSE_DOWN, onTap);
		stage.addEventListener(Event.ENTER_FRAME, onFrame);

		resize();

		final location:String = requestedVideo();

		if (video.load(location, [':sub-language=eng']))
			video.play();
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

	function onTap(event:MouseEvent):Void
	{
		final third:Float = stage.stageWidth / 3;

		if (event.stageX < third)
			video.time = video.time - 5000 < 0 ? 0 : video.time - 5000;
		else if (event.stageX > third * 2)
			video.time = video.time + 5000;
		else
			video.togglePaused();
	}

	function onFrame(_):Void
	{
		frames++;

		final now:Int = Std.int(Lib.getTimer());

		// The text is drawn into a texture each time it changes, so it changes at most once a second
		if (now - fpsTime < 1000)
			return;

		fps = frames;
		frames = 0;
		fpsTime = now;

		#if lime_bgfx
		final renderer:String = switch (stage.context3D?.bgfx?.getRendererType())
		{
			case BGFXRendererType.WEBGPU: 'WebGPU';
			case BGFXRendererType.OPENGLES: 'WebGL 2';
			case null: 'none';
			case other: 'bgfx $other';
		}
		#else
		final renderer:String = 'OpenGL';
		#end

		final backend:String = switch (video.videoBackend)
		{
			case VideoBackend.WEBCODECS_HARDWARE: 'WebCodecs (hardware)';
			case VideoBackend.WEBCODECS: 'WebCodecs';
			case VideoBackend.SOFTWARE: 'FFmpeg (software)';
			case VideoBackend.HARDWARE: 'FFmpeg (hardware)';
			case VideoBackend.GPU: 'bgfx (hardware)';
			default: '...';
		}

		final size:String = video.bitmapData != null ? '${video.bitmapData.width}x${video.bitmapData.height}' : '';

		final text:String = '$renderer | $backend $size | ${seconds(video.time)} / ${seconds(video.length)} | $fps fps${video.isPlaying ? '' : ' | paused'}';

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

	function resize():Void
	{
		subtitle.width = stage.stageWidth * 0.9;
		subtitle.height = 90;
		subtitle.x = stage.stageWidth * 0.05;
		subtitle.y = stage.stageHeight - 100;

		if (video.bitmapData == null || video.bitmapData.width <= 1)
			return;

		final scale:Float = Math.min(stage.stageWidth / video.bitmapData.width, stage.stageHeight / video.bitmapData.height);

		video.width = video.bitmapData.width * scale;
		video.height = video.bitmapData.height * scale;
		video.x = (stage.stageWidth - video.width) / 2;
		video.y = (stage.stageHeight - video.height) / 2;
	}
}
