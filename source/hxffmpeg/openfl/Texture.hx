package hxffmpeg.openfl;

#if openfl
import hxffmpeg.impl.FrameLayout;

import lime.utils.UInt8Array;

import openfl.display3D.Context3D;
import openfl.display3D.Context3DTextureFormat;
import openfl.display3D.textures.TextureBase;

#if lime_bgfx
import lime.graphics.bgfx.BGFXTexture;

/** A bgfx texture that video frames are uploaded to. */
@:access(openfl.display3D.Context3D)
class Texture extends TextureBase
{
	@:noCompletion
	private var __frameSize:Int = 0;

	/**
	 * Initializes a Texture object.
	 * 
	 * @param context The context to use for texture operations.
	 * @param width The width dimension to allocate for the texture.
	 * @param height The height dimension to allocate for the texture.
	 * @param format (Optional) The pixel format of the frames, BGRA by default.
	 */
	public function new(context:Context3D, width:Int, height:Int, ?format:Context3DTextureFormat):Void
	{
		super(context, format);

		__width = width;

		__height = height;

		__frameSize = width * height * 4;

		__textureID = __context.bgfx.createTexture2D(__width, __height, false, 1, __internalFormat, __context.bgfx.TEXTURE_RT, null);
	}

	/**
	 * Updates the texture content with new data from a typed array.
	 * 
	 * @param data The new pixel data.
	 */
	public function uploadFromTypedArray(data:UInt8Array):Void
	{
		if (data.length != __frameSize)
			return;

		__context.bgfx.updateTexture2D(__textureID, 0, 0, 0, 0, __width, __height, __context.bgfx.copy(data));
	}

	/**
	 * Takes a texture made for bgfx's video decoder in place of this one's own, which is destroyed.
	 * Frames can not be uploaded to it after.
	 */
	public function useVideoTexture(texture:BGFXTexture):Void
	{
		if (__textureID != null)
			__context.bgfx.destroyTexture(__textureID);

		__textureID = texture;
		__frameSize = -1;
	}

	@:noCompletion
	private override function __setSamplerState(state:openfl.display._internal.SamplerState):Bool
	{
		if (super.__setSamplerState(state))
		{
			if (state != null && state.filter != null)
			{
				switch (state.filter)
				{
					case ANISOTROPIC2X, ANISOTROPIC4X, ANISOTROPIC8X, ANISOTROPIC16X:
						__samplerStateFlags |= __context.bgfx.SAMPLER_MAG_ANISOTROPIC;
						__samplerStateFlags |= __context.bgfx.SAMPLER_MIN_ANISOTROPIC;
					default:
				}
			}

			return true;
		}

		return false;
	}
}
#else
import lime.graphics.WebGLRenderContext;
import lime.graphics.opengl.GLBuffer;
import lime.graphics.opengl.GL.GLObject;
import lime.graphics.opengl.GLFramebuffer;
import lime.graphics.opengl.GLProgram;
import lime.graphics.opengl.GLShader;
import lime.graphics.opengl.GLTexture;
import lime.graphics.opengl.GLUniformLocation;
import lime.utils.Float32Array;
import lime.utils.Int32Array;

/** An OpenGL texture that video frames are uploaded to, as RGBA or as NV12 converted on the GPU. */
@:access(openfl.display3D.Context3D)
class Texture extends TextureBase
{
	@:noCompletion
	private var __frameSize:Int = 0;

	@:noCompletion
	private var __planes:Null<Planes>;

	/**
	 * Initializes a Texture object.
	 * 
	 * @param context The context to use for texture operations.
	 * @param width The width dimension to allocate for the texture.
	 * @param height The height dimension to allocate for the texture.
	 */
	public function new(context:Context3D, width:Int, height:Int):Void
	{
		super(context);

		__width = width;

		__height = height;

		__frameSize = width * height * 4;

		final gl = __context.gl;

		__textureTarget = gl.TEXTURE_2D;
		__internalFormat = gl.RGBA;
		__format = gl.RGBA;

		__context.__bindGLTexture2D(__textureID);
		gl.texImage2D(__textureTarget, 0, __internalFormat, __width, __height, 0, __format, gl.UNSIGNED_BYTE, null);
		// Left bound: OpenFL keeps track of what is bound, and binds what it draws with
	}

	/**
	 * Updates the texture content with new data from a typed array.
	 * 
	 * @param data The new pixel data.
	 */
	public function uploadFromTypedArray(data:UInt8Array):Void
	{
		if (data.length != __frameSize)
			return;

		final gl = __context.gl;

		__context.__bindGLTexture2D(__textureID);
		gl.texSubImage2D(__textureTarget, 0, 0, 0, __width, __height, __format, gl.UNSIGNED_BYTE, data);
	}

	/**
	 * Converts an NV12 frame into the texture.
	 *
	 * @param data The Y plane, then the interleaved UV plane.
	 * @param layout The frame's `FrameLayout` flags.
	 * @return `false` when the GL can not draw into the texture; send RGBA then.
	 */
	public function uploadNV12(data:UInt8Array, layout:Int):Bool
	{
		if (__planes == null)
			__planes = Planes.create(__context.gl, __width, __height);

		return __planes?.convert(data, layout, __textureID) ?? false;
	}

	/**
	 * Converts NV12 planes already in GL textures into the texture.
	 *
	 * @param luma The GL name of the Y plane's texture.
	 * @param chroma The GL name of the UV plane's texture.
	 * @param layout The frame's `FrameLayout` flags.
	 * @return `false` when the GL can not draw into the texture.
	 */
	public function drawPlanes(luma:Int, chroma:Int, layout:Int):Bool
	{
		if (__planes == null)
			__planes = Planes.create(__context.gl, __width, __height);

		return __planes?.drawTextures(GLObject.fromInt(TEXTURE, luma), GLObject.fromInt(TEXTURE, chroma), layout, __textureID) ?? false;
	}

	public override function dispose():Void
	{
		if (__planes != null)
		{
			__planes.dispose();
			__planes = null;
		}

		super.dispose();
	}
}

/** The Y and UV textures of an NV12 frame and the pass that draws them as RGBA into another texture. */
@:access(openfl.display3D.Context3D)
private class Planes
{
	private static inline final TEXTURE_RECTANGLE:Int = 0x84F5;

	private final gl:WebGLRenderContext;
	private final width:Int;
	private final height:Int;
	private final chromaWidth:Int;
	private final chromaHeight:Int;
	private final pass:Pass;
	/** For rectangle textures, made when first needed. */
	private var rectPass:Null<Pass>;
	private var rectFailed:Bool = false;
	private final buffer:GLBuffer;
	private final framebuffer:GLFramebuffer;
	private final lumaTexture:GLTexture;
	private final chromaTexture:GLTexture;
	/** The last attribute: OpenFL's own start at 0. lime can not read back where one points, so this one is left disabled. */
	private final attribute:Int;
	private var target:Null<GLTexture>;

	/** `null` when the shaders do not build. */
	public static function create(gl:WebGLRenderContext, width:Int, height:Int):Null<Planes>
	{
		final attribute:Int = gl.getParameter(gl.MAX_VERTEX_ATTRIBS) - 1;
		final pass:Null<Pass> = Pass.create(gl, attribute, false);
		return pass != null ? new Planes(gl, width, height, pass, attribute) : null;
	}

	private function new(gl:WebGLRenderContext, width:Int, height:Int, pass:Pass, attribute:Int):Void
	{
		this.gl = gl;
		this.attribute = attribute;
		this.width = width;
		this.height = height;
		this.pass = pass;
		chromaWidth = (width + 1) >> 1;
		chromaHeight = (height + 1) >> 1;

		final saved:SavedState = new SavedState(gl, attribute, false);

		buffer = gl.createBuffer();
		gl.bindBuffer(gl.ARRAY_BUFFER, buffer);
		gl.bufferData(gl.ARRAY_BUFFER, new Float32Array([-1.0, -1.0, 3.0, -1.0, -1.0, 3.0]), gl.STATIC_DRAW);

		gl.activeTexture(gl.TEXTURE0);
		lumaTexture = plane(gl, gl.LUMINANCE, width, height);
		chromaTexture = plane(gl, gl.LUMINANCE_ALPHA, chromaWidth, chromaHeight);

		framebuffer = gl.createFramebuffer();

		saved.restore(gl);
	}

	private static function plane(gl:WebGLRenderContext, format:Int, width:Int, height:Int):GLTexture
	{
		final texture:GLTexture = gl.createTexture();

		gl.bindTexture(gl.TEXTURE_2D, texture);
		gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MIN_FILTER, gl.LINEAR);
		gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MAG_FILTER, gl.LINEAR);
		gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_S, gl.CLAMP_TO_EDGE);
		gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_T, gl.CLAMP_TO_EDGE);
		gl.texImage2D(gl.TEXTURE_2D, 0, format, width, height, 0, format, gl.UNSIGNED_BYTE, null);
		return texture;
	}

	/** `false` when the GL can not draw into `texture`. */
	public function convert(data:UInt8Array, layout:Int, texture:GLTexture):Bool
	{
		final lumaSize:Int = width * height;
		final chromaSize:Int = chromaWidth * chromaHeight * 2;

		if (data.length < lumaSize + chromaSize || gl.getVertexAttrib(attribute, gl.VERTEX_ATTRIB_ARRAY_ENABLED) != 0)
			return false;

		final saved:SavedState = new SavedState(gl, attribute, false);

		gl.pixelStorei(gl.UNPACK_ALIGNMENT, 1);
		gl.activeTexture(gl.TEXTURE0);
		gl.bindTexture(gl.TEXTURE_2D, chromaTexture);
		gl.texSubImage2D(gl.TEXTURE_2D, 0, 0, 0, chromaWidth, chromaHeight, gl.LUMINANCE_ALPHA, gl.UNSIGNED_BYTE,
			data.subarray(lumaSize, lumaSize + chromaSize));
		gl.bindTexture(gl.TEXTURE_2D, lumaTexture);
		gl.texSubImage2D(gl.TEXTURE_2D, 0, 0, 0, width, height, gl.LUMINANCE, gl.UNSIGNED_BYTE, data.subarray(0, lumaSize));

		final drawn:Bool = draw(pass, gl.TEXTURE_2D, lumaTexture, chromaTexture, layout, texture);
		saved.restore(gl);
		return drawn;
	}

	/** Draws planes already in GL textures. `false` when the GL can not draw into `texture`. */
	public function drawTextures(luma:GLTexture, chroma:GLTexture, layout:Int, texture:GLTexture):Bool
	{
		final rect:Bool = (layout & FrameLayout.RECT) != 0;

		if (rect && rectPass == null && !rectFailed)
		{
			rectPass = Pass.create(gl, attribute, true);
			rectFailed = rectPass == null;
		}

		final chosen:Null<Pass> = rect ? rectPass : pass;

		if (chosen == null || gl.getVertexAttrib(attribute, gl.VERTEX_ATTRIB_ARRAY_ENABLED) != 0)
			return false;

		final saved:SavedState = new SavedState(gl, attribute, rect);
		final drawn:Bool = draw(chosen, rect ? TEXTURE_RECTANGLE : gl.TEXTURE_2D, luma, chroma, layout, texture);
		saved.restore(gl);
		return drawn;
	}

	/** With the state saved by the caller. */
	private function draw(pass:Pass, planeTarget:Int, luma:GLTexture, chroma:GLTexture, layout:Int, texture:GLTexture):Bool
	{
		gl.bindFramebuffer(gl.FRAMEBUFFER, framebuffer);

		if (target != texture)
		{
			gl.framebufferTexture2D(gl.FRAMEBUFFER, gl.COLOR_ATTACHMENT0, gl.TEXTURE_2D, texture, 0);
			target = texture;

			if (gl.checkFramebufferStatus(gl.FRAMEBUFFER) != gl.FRAMEBUFFER_COMPLETE)
				return false;
		}

		gl.activeTexture(gl.TEXTURE1);
		gl.bindTexture(planeTarget, chroma);
		gl.activeTexture(gl.TEXTURE0);
		gl.bindTexture(planeTarget, luma);

		pass.use(gl, layout, width, height);

		gl.bindBuffer(gl.ARRAY_BUFFER, buffer);
		gl.enableVertexAttribArray(attribute);
		gl.vertexAttribPointer(attribute, 2, gl.FLOAT, false, 0, 0);

		gl.viewport(0, 0, width, height);
		gl.disable(gl.BLEND);
		gl.disable(gl.SCISSOR_TEST);
		gl.disable(gl.DEPTH_TEST);
		gl.disable(gl.STENCIL_TEST);
		gl.disable(gl.CULL_FACE);
		gl.colorMask(true, true, true, true);

		gl.drawArrays(gl.TRIANGLES, 0, 3);
		return true;
	}

	public function dispose():Void
	{
		pass.dispose(gl);
		rectPass?.dispose(gl);
		gl.deleteBuffer(buffer);
		gl.deleteFramebuffer(framebuffer);
		gl.deleteTexture(lumaTexture);
		gl.deleteTexture(chromaTexture);
	}
}

/** The NV12 to RGBA program, for 2D or rectangle textures. */
private class Pass
{
	private static final VERTEX:String = "attribute vec2 aPosition;
varying vec2 vTexCoord;
void main()
{
	vTexCoord = aPosition * 0.5 + 0.5;
	gl_Position = vec4(aPosition, 0.0, 1.0);
}";

	private static final SAMPLERS_2D:String = "uniform sampler2D uY;
uniform sampler2D uUV;
#define LUMA(p) texture2D(uY, p)
#define CHROMA(p) texture2D(uUV, p)
";

	private static final SAMPLERS_RECT:String = "uniform sampler2DRect uY;
uniform sampler2DRect uUV;
uniform vec2 uSize;
#define LUMA(p) texture2DRect(uY, (p) * uSize)
#define CHROMA(p) texture2DRect(uUV, (p) * uSize * 0.5)
";

	private static final FRAGMENT:String = "#ifdef GL_ES
#ifdef GL_FRAGMENT_PRECISION_HIGH
precision highp float;
#else
precision mediump float;
#endif
#endif
varying vec2 vTexCoord;
uniform vec3 uRange;
uniform vec4 uMatrix;
uniform float uChromaRG;
void main()
{
	float y = (LUMA(vTexCoord).r - uRange.x) * uRange.y;
	vec4 uv = CHROMA(vTexCoord);
	vec2 c = (mix(uv.ra, uv.rg, uChromaRG) - 128.0 / 255.0) * uRange.z;
	gl_FragColor = vec4(y + uMatrix.x * c.y, y - uMatrix.y * c.x - uMatrix.z * c.y, y + uMatrix.w * c.x, 1.0);
}";

	private final program:GLProgram;
	private final rangeLocation:GLUniformLocation;
	private final matrixLocation:GLUniformLocation;
	private final chromaLocation:GLUniformLocation;
	private final sizeLocation:GLUniformLocation;

	/** `null` when the shaders do not build. */
	public static function create(gl:WebGLRenderContext, attribute:Int, rect:Bool):Null<Pass>
	{
		final fragmentSource:String = rect ? "#extension GL_ARB_texture_rectangle : enable\n" + SAMPLERS_RECT + FRAGMENT : SAMPLERS_2D + FRAGMENT;
		final vertex:Null<GLShader> = compile(gl, gl.VERTEX_SHADER, VERTEX);
		final fragment:Null<GLShader> = compile(gl, gl.FRAGMENT_SHADER, fragmentSource);

		if (vertex == null || fragment == null)
		{
			if (vertex != null)
				gl.deleteShader(vertex);

			if (fragment != null)
				gl.deleteShader(fragment);

			return null;
		}

		final program:GLProgram = gl.createProgram();
		gl.attachShader(program, vertex);
		gl.attachShader(program, fragment);
		gl.bindAttribLocation(program, attribute, "aPosition");
		gl.linkProgram(program);
		gl.deleteShader(vertex);
		gl.deleteShader(fragment);

		if (gl.getProgramParameter(program, gl.LINK_STATUS) == 0)
		{
			gl.deleteProgram(program);
			return null;
		}

		return new Pass(gl, program);
	}

	private static function compile(gl:WebGLRenderContext, type:Int, source:String):Null<GLShader>
	{
		final shader:GLShader = gl.createShader(type);

		gl.shaderSource(shader, source);
		gl.compileShader(shader);

		if (gl.getShaderParameter(shader, gl.COMPILE_STATUS) != 0)
			return shader;

		trace("hxffmpeg: NV12 shader: " + gl.getShaderInfoLog(shader));
		gl.deleteShader(shader);
		return null;
	}

	private function new(gl:WebGLRenderContext, program:GLProgram):Void
	{
		this.program = program;

		final previous:GLProgram = gl.getParameter(gl.CURRENT_PROGRAM);
		gl.useProgram(program);
		gl.uniform1i(gl.getUniformLocation(program, "uY"), 0);
		gl.uniform1i(gl.getUniformLocation(program, "uUV"), 1);
		rangeLocation = gl.getUniformLocation(program, "uRange");
		matrixLocation = gl.getUniformLocation(program, "uMatrix");
		chromaLocation = gl.getUniformLocation(program, "uChromaRG");
		sizeLocation = gl.getUniformLocation(program, "uSize");
		gl.useProgram(previous);
	}

	public function use(gl:WebGLRenderContext, layout:Int, width:Int, height:Int):Void
	{
		gl.useProgram(program);
		gl.uniform1f(chromaLocation, (layout & FrameLayout.CHROMA_RG) != 0 ? 1 : 0);
		gl.uniform2f(sizeLocation, width, height);

		if ((layout & FrameLayout.FULL_RANGE) != 0)
			gl.uniform3f(rangeLocation, 0, 1, 1);
		else
			gl.uniform3f(rangeLocation, 16 / 255, 255 / 219, 255 / 224);

		if ((layout & FrameLayout.BT709) != 0)
			gl.uniform4f(matrixLocation, 1.5748, 0.187324, 0.468124, 1.8556);
		else if ((layout & FrameLayout.BT2020) != 0)
			gl.uniform4f(matrixLocation, 1.4746, 0.164553, 0.571353, 1.8814);
		else
			gl.uniform4f(matrixLocation, 1.402, 0.344136, 0.714136, 1.772);
	}

	public function dispose(gl:WebGLRenderContext):Void
	{
		gl.deleteProgram(program);
	}
}

/** The GL state the NV12 pass touches, put back as it was so OpenFL's view of it stays true. */
private class SavedState
{
	private final attribute:Int;
	private final framebuffer:GLFramebuffer;
	private final program:GLProgram;
	private final arrayBuffer:GLBuffer;
	private final activeTexture:Int;
	private final texture0:GLTexture;
	private final texture1:GLTexture;
	private final rect:Bool;
	private final rect0:GLTexture;
	private final rect1:GLTexture;
	private final viewport:Int32Array;
	private final colorMask:Array<Bool>;
	private final capabilities:Array<Bool>;
	private final unpackAlignment:Int;

	private static inline final TEXTURE_RECTANGLE:Int = 0x84F5;
	private static inline final TEXTURE_BINDING_RECTANGLE:Int = 0x84F6;

	public function new(gl:WebGLRenderContext, attribute:Int, rect:Bool):Void
	{
		this.attribute = attribute;
		this.rect = rect;
		framebuffer = gl.getParameter(gl.FRAMEBUFFER_BINDING);
		program = gl.getParameter(gl.CURRENT_PROGRAM);
		arrayBuffer = gl.getParameter(gl.ARRAY_BUFFER_BINDING);
		activeTexture = gl.getParameter(gl.ACTIVE_TEXTURE);
		gl.activeTexture(gl.TEXTURE1);
		texture1 = gl.getParameter(gl.TEXTURE_BINDING_2D);

		final rectBound1:Int = rect ? gl.getParameter(TEXTURE_BINDING_RECTANGLE) : 0;
		rect1 = rectBound1;

		gl.activeTexture(gl.TEXTURE0);
		texture0 = gl.getParameter(gl.TEXTURE_BINDING_2D);

		final rectBound0:Int = rect ? gl.getParameter(TEXTURE_BINDING_RECTANGLE) : 0;
		rect0 = rectBound0;
		viewport = gl.getParameter(gl.VIEWPORT);
		colorMask = gl.getParameter(gl.COLOR_WRITEMASK);
		capabilities = [for (capability in capabilityList(gl)) gl.isEnabled(capability)];
		unpackAlignment = gl.getParameter(gl.UNPACK_ALIGNMENT);
	}

	public function restore(gl:WebGLRenderContext):Void
	{
		gl.disableVertexAttribArray(attribute);
		gl.bindBuffer(gl.ARRAY_BUFFER, arrayBuffer);
		gl.bindFramebuffer(gl.FRAMEBUFFER, framebuffer);
		gl.useProgram(program);
		gl.activeTexture(gl.TEXTURE1);
		gl.bindTexture(gl.TEXTURE_2D, texture1);

		if (rect)
			gl.bindTexture(TEXTURE_RECTANGLE, rect1);

		gl.activeTexture(gl.TEXTURE0);
		gl.bindTexture(gl.TEXTURE_2D, texture0);

		if (rect)
			gl.bindTexture(TEXTURE_RECTANGLE, rect0);
		gl.activeTexture(activeTexture);
		gl.viewport(viewport[0], viewport[1], viewport[2], viewport[3]);
		gl.colorMask(colorMask[0], colorMask[1], colorMask[2], colorMask[3]);
		gl.pixelStorei(gl.UNPACK_ALIGNMENT, unpackAlignment);

		final list:Array<Int> = capabilityList(gl);

		for (i in 0...list.length)
		{
			if (capabilities[i])
				gl.enable(list[i]);
			else
				gl.disable(list[i]);
		}
	}

	private static inline function capabilityList(gl:WebGLRenderContext):Array<Int>
	{
		return [gl.BLEND, gl.SCISSOR_TEST, gl.DEPTH_TEST, gl.STENCIL_TEST, gl.CULL_FACE];
	}
}
#end
#end
