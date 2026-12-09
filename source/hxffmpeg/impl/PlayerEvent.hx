package hxffmpeg.impl;

/** What `Player.pollEvent` reports. */
enum abstract PlayerEvent(Int) from Int to Int
{
	/** Nothing happened. */
	var NONE = 0;

	/** A media started opening. */
	var OPENING = 1;

	/** The video's size is known: make its texture now. */
	var VIDEO_FORMAT = 2;

	/** The audio's format is known: set up its output now. */
	var AUDIO_FORMAT = 3;

	/** Playback started or resumed. */
	var PLAYING = 4;

	/** Playback paused. */
	var PAUSED = 5;

	/** Playback stopped. */
	var STOPPED = 6;

	/** The media ended. */
	var END_REACHED = 7;

	/** The media can not be played; `Player.error` says why. */
	var ERROR = 8;

	/** The media's length is known. */
	var LENGTH_CHANGED = 9;

	/** The subtitle on screen changed. */
	var SUBTITLE_CHANGED = 10;
}
