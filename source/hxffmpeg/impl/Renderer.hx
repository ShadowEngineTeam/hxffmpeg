package hxffmpeg.impl;

/** What the texture given to `Player.upload` belongs to. */
enum abstract Renderer(Int) from Int to Int
{
	/** Something `Player.upload` can not copy into. */
	var NONE = 0;

	/** WebGPU: the handle is the texture's WebGPU handle. */
	var WEBGPU = 1;

	/** WebGL 2: the handle is the texture's GL name. */
	var WEBGL = 2;
}
