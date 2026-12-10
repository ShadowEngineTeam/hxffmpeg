package hxffmpeg.impl;

/** Who decodes a player's video. */
enum abstract VideoBackend(Int) from Int to Int
{
	/** Nothing yet. */
	var NONE = 0;

	/** WebCodecs, on the device's hardware decoder. */
	var WEBCODECS_HARDWARE = 1;

	/** WebCodecs, on the browser's own software decoder. */
	var WEBCODECS = 2;

	/** FFmpeg's decoder, on the player's threads. */
	var SOFTWARE = 3;

	/** FFmpeg's decoder, on the device's hardware decoder. */
	var HARDWARE = 4;

	/** bgfx's decoder, on the GPU straight into the texture. */
	var GPU = 5;
}
