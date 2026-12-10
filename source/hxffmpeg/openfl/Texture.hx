package hxffmpeg.openfl;

#if openfl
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
/** An OpenGL texture that video frames, in RGBA, are uploaded to. */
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
}
#end
#end
