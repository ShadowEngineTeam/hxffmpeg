package hxffmpeg.impl;

/** Flags for the layout of a frame from `Player.copyFrame`. */
enum abstract FrameLayout(Int) from Int to Int
{
	/** Four bytes a pixel. */
	var RGBA = 1;

	/** A full size Y plane, then a half size plane of interleaved U and V. BT.601 unless a matrix flag is set. */
	var NV12 = 2;

	var BT709 = 4;

	var BT2020 = 8;

	/** Y and UV use all of 0 to 255, in place of 16 to 235 and 16 to 240. */
	var FULL_RANGE = 16;

	/** Kept on the GPU: drawn with `Player.presentHardware`, `copyFrame` can not give it. */
	var HARDWARE = 32;

	/** The NV12 chroma plane's U and V are red and green, not luminance and alpha. */
	var CHROMA_RG = 64;

	/** The planes are rectangle textures (`GL_TEXTURE_RECTANGLE`), sampled in pixels. */
	var RECT = 128;

	/** One external texture (`GL_TEXTURE_EXTERNAL_OES`) that the GL samples as RGB; no chroma plane. */
	var EXTERNAL = 256;
}
