package hxffmpeg.flixel;

#if flixel
import flixel.FlxG;

/** A wrapper class for displaying video files in HaxeFlixel using the `Video` class. */
class FlxInternalVideo extends hxffmpeg.openfl.Video
{
	/** The volume adjustment. */
	public var volumeAdjust(default, set):Float = 1.0;

	@:noCompletion
	private var resumePending:Bool = false;

	#if emscripten
	private var lostFocus:Bool = false;
	private var startedInSubState:Null<flixel.FlxSubState>;

	private function blockingSubState():Null<flixel.FlxSubState>
	{
		return FlxG.state != null && !FlxG.state.persistentUpdate ? FlxG.state.subState : null;
	}

	public override function play():Bool
	{
		startedInSubState = blockingSubState();
		resumePending = false;
		return super.play();
	}

	public override function pause():Void
	{
		resumePending = false;
		super.pause();
	}

	public override function stop():Void
	{
		resumePending = false;
		super.stop();
	}

	// Flixel applies a requested substate during the first update after focus returns.
	private function syncPlayback():Void
	{
		if (lostFocus) return;

		final menu:Null<flixel.FlxSubState> = blockingSubState();
		if (menu == null)
			startedInSubState = null;
		else if (menu != startedInSubState)
		{
			if (wantsPlayback)
			{
				resumePending = true;
				super.pause();
			}
			return;
		}

		if (resumePending)
		{
			resumePending = false;
			resume();
		}
	}
	#end

	/** Pauses for a game menu and returns whether the menu should resume playback. */
	public function pauseForGame():Bool
	{
		final shouldResume:Bool = resumePending || wantsPlayback;
		resumePending = false;
		pause();
		return shouldResume;
	}

	@:inheritDoc(hxffmpeg.openfl.Video.load)
	public override function load(location:hxffmpeg.openfl.Location, ?options:Array<String>):Bool
	{
		resumePending = false;
		final loaded:Bool = super.load(location, options);

		if (loaded)
		{
			#if emscripten
			if (!FlxG.signals.postUpdate.has(syncPlayback))
				FlxG.signals.postUpdate.add(syncPlayback);
			#end

			if (!FlxG.signals.focusGained.has(onFocusGained))
				FlxG.signals.focusGained.add(onFocusGained);

			if (!FlxG.signals.focusLost.has(onFocusLost))
				FlxG.signals.focusLost.add(onFocusLost);

			#if (FLX_SOUND_SYSTEM && flixel >= version("5.9.0"))
			if (!FlxG.sound.onVolumeChange.has(onVolumeChange))
				FlxG.sound.onVolumeChange.add(onVolumeChange);
			#elseif (FLX_SOUND_SYSTEM && flixel < version("5.9.0"))
			if (!FlxG.signals.postUpdate.has(onVolumeUpdate))
				FlxG.signals.postUpdate.add(onVolumeUpdate);
			#end

			onVolumeChange(#if FLX_SOUND_SYSTEM (FlxG.sound.muted ? 0 : 1) * FlxG.sound.volume #else 1 #end);
		}

		return loaded;
	}

	@:inheritDoc(hxffmpeg.openfl.Video.dispose)
	public override function dispose():Void
	{
		#if emscripten
		FlxG.signals.postUpdate.remove(syncPlayback);
		#end

		if (FlxG.signals.focusGained.has(onFocusGained))
			FlxG.signals.focusGained.remove(onFocusGained);

		if (FlxG.signals.focusLost.has(onFocusLost))
			FlxG.signals.focusLost.remove(onFocusLost);

		#if (FLX_SOUND_SYSTEM && flixel >= version("5.9.0"))
		if (FlxG.sound.onVolumeChange.has(onVolumeChange))
			FlxG.sound.onVolumeChange.remove(onVolumeChange);
		#elseif (FLX_SOUND_SYSTEM && flixel < version("5.9.0"))
		if (FlxG.signals.postUpdate.has(onVolumeUpdate))
			FlxG.signals.postUpdate.remove(onVolumeUpdate);
		#end

		super.dispose();
	}

	@:noCompletion
	private function onFocusGained():Void
	{
		#if emscripten
		lostFocus = false;
		#else
		if (!FlxG.autoPause)
			return;

		if (resumePending)
		{
			resumePending = false;

			resume();
		}
		#end
	}

	@:noCompletion
	private function onFocusLost():Void
	{
		if (!FlxG.autoPause)
			return;

		#if emscripten
		lostFocus = true;
		#end
		resumePending = resumePending || wantsPlayback;
		super.pause();
	}

	#if (FLX_SOUND_SYSTEM && flixel < version("5.9.0"))
	@:noCompletion
	private function onVolumeUpdate():Void
	{
		onVolumeChange(#if FLX_SOUND_SYSTEM (FlxG.sound.muted ? 0 : 1) * FlxG.sound.volume #else 1 #end);
	}
	#end

	@:noCompletion
	private function onVolumeChange(vol:Float):Void
	{
		volume = Math.abs(vol * volumeAdjust);
	}

	@:noCompletion
	private function set_volumeAdjust(value:Float):Float
	{
		volumeAdjust = value;

		onVolumeChange(#if FLX_SOUND_SYSTEM (FlxG.sound.muted ? 0 : 1) * FlxG.sound.volume #else 1 #end);

		return value;
	}
}
#end
