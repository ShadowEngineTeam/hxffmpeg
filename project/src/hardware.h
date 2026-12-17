#pragma once

/* Hardware frames into GL */

#ifdef _WIN32
/* WGL_NV_DX_interop2: D3D11 frames go through the video processor into a BGRA texture GL shares, then one GPU copy into the
   video's texture. opengl32 is the renderer's: its functions are looked up, not linked */
#define INTEROP_READ_FRAMEBUFFER 0x8CA8
#define INTEROP_READ_FRAMEBUFFER_BINDING 0x8CAA
#define INTEROP_TEXTURE_2D 0x0DE1
#define INTEROP_TEXTURE_BINDING_2D 0x8069
#define INTEROP_COLOR_ATTACHMENT0 0x8CE0
#define INTEROP_FRAMEBUFFER_COMPLETE 0x8CD5
#define INTEROP_ACCESS_READ_ONLY 0x0000

typedef struct D3DInterop
{
	ID3D11Device *device;
	/* A device of the player's own, on this adapter */
	int own;
	LUID luid;
	ID3D11VideoDevice *video_device;
	ID3D11VideoContext *video_context;
	ID3D11VideoContext1 *video_context1;
	ID3D11VideoProcessorEnumerator *enumerator;
	ID3D11VideoProcessor *processor;
	ID3D11Texture2D *texture;
	ID3D11VideoProcessorOutputView *output;
	int in_width, in_height, width, height;
	DXGI_FORMAT in_format;
	HANDLE gl_device, gl_object;
	unsigned int gl_texture, gl_framebuffer;

	void(WINAPI *GetIntegerv)(unsigned int, int *);
	void(WINAPI *BindTexture)(unsigned int, unsigned int);
	void(WINAPI *GenTextures)(int, unsigned int *);
	void(WINAPI *DeleteTextures)(int, const unsigned int *);
	void(WINAPI *CopyTexSubImage2D)(unsigned int, int, int, int, int, int, int, int);
	void(WINAPI *GenFramebuffers)(int, unsigned int *);
	void(WINAPI *DeleteFramebuffers)(int, const unsigned int *);
	void(WINAPI *BindFramebuffer)(unsigned int, unsigned int);
	void(WINAPI *FramebufferTexture2D)(unsigned int, unsigned int, unsigned int, unsigned int, int);
	unsigned int(WINAPI *CheckFramebufferStatus)(unsigned int);
	HANDLE(WINAPI *DXOpenDevice)(void *);
	BOOL(WINAPI *DXCloseDevice)(HANDLE);
	HANDLE(WINAPI *DXRegisterObject)(HANDLE, void *, unsigned int, unsigned int, unsigned int);
	BOOL(WINAPI *DXUnregisterObject)(HANDLE, HANDLE);
	BOOL(WINAPI *DXLockObjects)(HANDLE, int, HANDLE *);
	BOOL(WINAPI *DXUnlockObjects)(HANDLE, int, HANDLE *);
} D3DInterop;

#define INTEROP_RELEASE(object) \
	do \
	{ \
		if (object) \
		{ \
			(object)->Release(); \
			(object) = NULL; \
		} \
	} while (0)

static void *gl_function(const char *name)
{
	HMODULE module = GetModuleHandleA("opengl32.dll");

	if (!module)
		return NULL;

	void *function = (void *)GetProcAddress(module, name);

	if (!function)
	{
		typedef PROC(WINAPI * GetProc)(LPCSTR);
		GetProc get = (GetProc)(void *)GetProcAddress(module, "wglGetProcAddress");
		function = get ? (void *)get(name) : NULL;
		const intptr_t value = (intptr_t)function;

		if (value >= -1 && value <= 3)
			function = NULL;
	}

	return function;
}

static void d3d_release_processor(D3DInterop *interop)
{
	if (interop->gl_object)
	{
		interop->DXUnregisterObject(interop->gl_device, interop->gl_object);
		interop->gl_object = NULL;
	}

	if (interop->gl_framebuffer)
		interop->DeleteFramebuffers(1, &interop->gl_framebuffer);

	if (interop->gl_texture)
		interop->DeleteTextures(1, &interop->gl_texture);

	interop->gl_framebuffer = 0;
	interop->gl_texture = 0;
	INTEROP_RELEASE(interop->output);
	INTEROP_RELEASE(interop->texture);
	INTEROP_RELEASE(interop->processor);
	INTEROP_RELEASE(interop->enumerator);
	interop->width = interop->height = 0;
}

/* Main thread, with the renderer's GL context current */
static void d3d_free(D3DInterop *interop)
{
	if (!interop)
		return;

	d3d_release_processor(interop);

	if (interop->gl_device)
		interop->DXCloseDevice(interop->gl_device);

	INTEROP_RELEASE(interop->video_context1);
	INTEROP_RELEASE(interop->video_context);
	INTEROP_RELEASE(interop->video_device);
	INTEROP_RELEASE(interop->device);
	av_free(interop);
}

#define INTEROP_LOAD(field, name) \
	if (!(*(void **)&interop->field = gl_function(name))) \
		goto fail;

static D3DInterop *d3d_create(ID3D11Device *device)
{
	typedef HGLRC(WINAPI * CurrentContext)(void);
	CurrentContext current = (CurrentContext)gl_function("wglGetCurrentContext");

	/* No desktop GL here, as with ANGLE */
	if (!current || !current())
		return NULL;

	D3DInterop *interop = (D3DInterop *)av_mallocz(sizeof(D3DInterop));

	if (!interop)
		return NULL;

	INTEROP_LOAD(GetIntegerv, "glGetIntegerv");
	INTEROP_LOAD(BindTexture, "glBindTexture");
	INTEROP_LOAD(GenTextures, "glGenTextures");
	INTEROP_LOAD(DeleteTextures, "glDeleteTextures");
	INTEROP_LOAD(CopyTexSubImage2D, "glCopyTexSubImage2D");
	INTEROP_LOAD(GenFramebuffers, "glGenFramebuffers");
	INTEROP_LOAD(DeleteFramebuffers, "glDeleteFramebuffers");
	INTEROP_LOAD(BindFramebuffer, "glBindFramebuffer");
	INTEROP_LOAD(FramebufferTexture2D, "glFramebufferTexture2D");
	INTEROP_LOAD(CheckFramebufferStatus, "glCheckFramebufferStatus");
	INTEROP_LOAD(DXOpenDevice, "wglDXOpenDeviceNV");
	INTEROP_LOAD(DXCloseDevice, "wglDXCloseDeviceNV");
	INTEROP_LOAD(DXRegisterObject, "wglDXRegisterObjectNV");
	INTEROP_LOAD(DXUnregisterObject, "wglDXUnregisterObjectNV");
	INTEROP_LOAD(DXLockObjects, "wglDXLockObjectsNV");
	INTEROP_LOAD(DXUnlockObjects, "wglDXUnlockObjectsNV");

	interop->device = device;
	device->AddRef();

	if (FAILED(device->QueryInterface(__uuidof(ID3D11VideoDevice), (void **)&interop->video_device)))
		goto fail;

	{
		ID3D11DeviceContext *context = NULL;
		device->GetImmediateContext(&context);
		const HRESULT result = context->QueryInterface(__uuidof(ID3D11VideoContext), (void **)&interop->video_context);

		if (SUCCEEDED(result) && FAILED(context->QueryInterface(__uuidof(ID3D11VideoContext1), (void **)&interop->video_context1)))
			interop->video_context1 = NULL;

		context->Release();

		if (FAILED(result))
			goto fail;
	}

	if (!(interop->gl_device = interop->DXOpenDevice(device)))
		goto fail;

	return interop;

fail:
	d3d_free(interop);
	return NULL;
}

static int d3d_setup_processor(D3DInterop *interop, int in_width, int in_height, DXGI_FORMAT in_format, int width, int height)
{
	if (interop->processor && interop->in_width == in_width && interop->in_height == in_height && interop->in_format == in_format &&
		interop->width == width && interop->height == height)
		return 1;

	d3d_release_processor(interop);

	D3D11_VIDEO_PROCESSOR_CONTENT_DESC content;
	memset(&content, 0, sizeof(content));
	content.InputFrameFormat = D3D11_VIDEO_FRAME_FORMAT_PROGRESSIVE;
	content.InputWidth = in_width;
	content.InputHeight = in_height;
	content.OutputWidth = width;
	content.OutputHeight = height;
	content.Usage = D3D11_VIDEO_USAGE_PLAYBACK_NORMAL;

	if (FAILED(interop->video_device->CreateVideoProcessorEnumerator(&content, &interop->enumerator)))
		return 0;

	UINT support = 0;

	if (FAILED(interop->enumerator->CheckVideoProcessorFormat(in_format, &support)) || !(support & D3D11_VIDEO_PROCESSOR_FORMAT_SUPPORT_INPUT))
		return 0;

	if (FAILED(interop->enumerator->CheckVideoProcessorFormat(DXGI_FORMAT_B8G8R8A8_UNORM, &support)) ||
		!(support & D3D11_VIDEO_PROCESSOR_FORMAT_SUPPORT_OUTPUT))
		return 0;

	if (FAILED(interop->video_device->CreateVideoProcessor(interop->enumerator, 0, &interop->processor)))
		return 0;

	D3D11_TEXTURE2D_DESC texture;
	memset(&texture, 0, sizeof(texture));
	texture.Width = width;
	texture.Height = height;
	texture.MipLevels = 1;
	texture.ArraySize = 1;
	texture.Format = DXGI_FORMAT_B8G8R8A8_UNORM;
	texture.SampleDesc.Count = 1;
	texture.Usage = D3D11_USAGE_DEFAULT;
	texture.BindFlags = D3D11_BIND_RENDER_TARGET | D3D11_BIND_SHADER_RESOURCE;

	D3D11_VIDEO_PROCESSOR_OUTPUT_VIEW_DESC view;
	memset(&view, 0, sizeof(view));
	view.ViewDimension = D3D11_VPOV_DIMENSION_TEXTURE2D;

	interop->GenTextures(1, &interop->gl_texture);

	/* Some drivers only share textures made shareable */
	for (int attempt = 0; attempt < 2 && !interop->gl_object; attempt++)
	{
		texture.MiscFlags = attempt ? D3D11_RESOURCE_MISC_SHARED : 0;
		INTEROP_RELEASE(interop->texture);

		if (FAILED(interop->device->CreateTexture2D(&texture, NULL, &interop->texture)))
			continue;

		interop->gl_object = interop->DXRegisterObject(interop->gl_device, interop->texture, interop->gl_texture, INTEROP_TEXTURE_2D,
			INTEROP_ACCESS_READ_ONLY);
	}

	if (!interop->gl_object ||
		FAILED(interop->video_device->CreateVideoProcessorOutputView(interop->texture, interop->enumerator, &view, &interop->output)))
		return 0;

	int framebuffer = 0;
	interop->GetIntegerv(INTEROP_READ_FRAMEBUFFER_BINDING, &framebuffer);
	interop->GenFramebuffers(1, &interop->gl_framebuffer);
	interop->DXLockObjects(interop->gl_device, 1, &interop->gl_object);
	interop->BindFramebuffer(INTEROP_READ_FRAMEBUFFER, interop->gl_framebuffer);
	interop->FramebufferTexture2D(INTEROP_READ_FRAMEBUFFER, INTEROP_COLOR_ATTACHMENT0, INTEROP_TEXTURE_2D, interop->gl_texture, 0);
	const int complete = interop->CheckFramebufferStatus(INTEROP_READ_FRAMEBUFFER) == INTEROP_FRAMEBUFFER_COMPLETE;
	interop->BindFramebuffer(INTEROP_READ_FRAMEBUFFER, (unsigned int)framebuffer);
	interop->DXUnlockObjects(interop->gl_device, 1, &interop->gl_object);

	if (!complete)
		return 0;

	interop->in_width = in_width;
	interop->in_height = in_height;
	interop->in_format = in_format;
	interop->width = width;
	interop->height = height;
	return 1;
}

static DXGI_COLOR_SPACE_TYPE d3d_color_space(const AVFrame *frame, int height)
{
	const int full = frame->color_range == AVCOL_RANGE_JPEG;

	if (frame->colorspace == AVCOL_SPC_BT2020_NCL || frame->colorspace == AVCOL_SPC_BT2020_CL)
	{
		if (frame->color_trc == AVCOL_TRC_SMPTE2084)
			return DXGI_COLOR_SPACE_YCBCR_STUDIO_G2084_LEFT_P2020;

		return full ? DXGI_COLOR_SPACE_YCBCR_FULL_G22_LEFT_P2020 : DXGI_COLOR_SPACE_YCBCR_STUDIO_G22_LEFT_P2020;
	}

	if (frame->colorspace == AVCOL_SPC_BT709 || (frame->colorspace == AVCOL_SPC_UNSPECIFIED && height > 576))
		return full ? DXGI_COLOR_SPACE_YCBCR_FULL_G22_LEFT_P709 : DXGI_COLOR_SPACE_YCBCR_STUDIO_G22_LEFT_P709;

	return full ? DXGI_COLOR_SPACE_YCBCR_FULL_G22_LEFT_P601 : DXGI_COLOR_SPACE_YCBCR_STUDIO_G22_LEFT_P601;
}

/* `source`, a texture of the interop's device, through the video processor into `target`; `locked` is the device FFmpeg
   shares, locked while the processor runs */
static int d3d_process(HxFFmpegPlayer *player, D3DInterop *interop, ID3D11Texture2D *source, UINT slice, const AVFrame *frame,
	unsigned int target, AVD3D11VADeviceContext *locked)
{
	D3D11_TEXTURE2D_DESC source_desc;
	source->GetDesc(&source_desc);

	if (!d3d_setup_processor(interop, frame->width, frame->height, source_desc.Format, player->width, player->height))
		return 0;

	D3D11_VIDEO_PROCESSOR_INPUT_VIEW_DESC input_desc;
	memset(&input_desc, 0, sizeof(input_desc));
	input_desc.ViewDimension = D3D11_VPIV_DIMENSION_TEXTURE2D;
	input_desc.Texture2D.ArraySlice = slice;

	ID3D11VideoProcessorInputView *input = NULL;

	if (FAILED(interop->video_device->CreateVideoProcessorInputView(source, interop->enumerator, &input_desc, &input)))
		return 0;

	RECT source_rect = {0, 0, frame->width, frame->height};
	RECT target_rect = {0, 0, player->width, player->height};
	D3D11_VIDEO_PROCESSOR_STREAM stream;
	memset(&stream, 0, sizeof(stream));
	stream.Enable = TRUE;
	stream.pInputSurface = input;

	if (locked)
		locked->lock(locked->lock_ctx);

	if (interop->video_context1)
	{
		interop->video_context1->VideoProcessorSetStreamColorSpace1(interop->processor, 0, d3d_color_space(frame, player->height));
		interop->video_context1->VideoProcessorSetOutputColorSpace1(interop->processor, DXGI_COLOR_SPACE_RGB_FULL_G22_NONE_P709);
	}
	else
	{
		D3D11_VIDEO_PROCESSOR_COLOR_SPACE space;
		memset(&space, 0, sizeof(space));
		space.YCbCr_Matrix = frame->colorspace == AVCOL_SPC_BT709 || (frame->colorspace == AVCOL_SPC_UNSPECIFIED && player->height > 576);
		space.Nominal_Range = frame->color_range == AVCOL_RANGE_JPEG ? D3D11_VIDEO_PROCESSOR_NOMINAL_RANGE_0_255 : D3D11_VIDEO_PROCESSOR_NOMINAL_RANGE_16_235;
		interop->video_context->VideoProcessorSetStreamColorSpace(interop->processor, 0, &space);
		memset(&space, 0, sizeof(space));
		interop->video_context->VideoProcessorSetOutputColorSpace(interop->processor, &space);
	}

	interop->video_context->VideoProcessorSetStreamFrameFormat(interop->processor, 0, D3D11_VIDEO_FRAME_FORMAT_PROGRESSIVE);
	interop->video_context->VideoProcessorSetStreamSourceRect(interop->processor, 0, TRUE, &source_rect);
	interop->video_context->VideoProcessorSetStreamDestRect(interop->processor, 0, TRUE, &target_rect);
	interop->video_context->VideoProcessorSetOutputTargetRect(interop->processor, TRUE, &target_rect);
	const HRESULT result = interop->video_context->VideoProcessorBlt(interop->processor, interop->output, 0, 1, &stream);

	if (locked)
		locked->unlock(locked->lock_ctx);

	input->Release();

	if (FAILED(result) || !interop->DXLockObjects(interop->gl_device, 1, &interop->gl_object))
		return 0;

	int framebuffer = 0, texture = 0;
	interop->GetIntegerv(INTEROP_READ_FRAMEBUFFER_BINDING, &framebuffer);
	interop->GetIntegerv(INTEROP_TEXTURE_BINDING_2D, &texture);
	interop->BindFramebuffer(INTEROP_READ_FRAMEBUFFER, interop->gl_framebuffer);
	interop->BindTexture(INTEROP_TEXTURE_2D, target);
	interop->CopyTexSubImage2D(INTEROP_TEXTURE_2D, 0, 0, 0, 0, 0, player->width, player->height);
	interop->BindTexture(INTEROP_TEXTURE_2D, (unsigned int)texture);
	interop->BindFramebuffer(INTEROP_READ_FRAMEBUFFER, (unsigned int)framebuffer);
	interop->DXUnlockObjects(interop->gl_device, 1, &interop->gl_object);
	return 1;
}

static int d3d_present(HxFFmpegPlayer *player, const AVFrame *frame, unsigned int target)
{
	AVHWFramesContext *frames = (AVHWFramesContext *)frame->hw_frames_ctx->data;
	AVD3D11VADeviceContext *device = (AVD3D11VADeviceContext *)frames->device_ctx->hwctx;
	D3DInterop *interop = (D3DInterop *)player->interop;

	if (interop && interop->device != device->device)
	{
		d3d_free(interop);
		player->interop = interop = NULL;
	}

	if (!interop && !(player->interop = interop = d3d_create(device->device)))
		return 0;

	return d3d_process(player, interop, (ID3D11Texture2D *)frame->data[0], (UINT)(intptr_t)frame->data[1], frame, target, device);
}
#endif


#if defined(__linux__) && !defined(__ANDROID__)
/* Frames that map to DRM PRIME are dma-bufs, imported plane by plane as EGL images under two GL textures the renderer draws
   from. Needs the renderer's context to be EGL's (Wayland, or SDL made to use EGL); libEGL is the renderer's, looked up */
#define INTEROP_EGL_EXTENSIONS 0x3055
#define INTEROP_EGL_HEIGHT 0x3056
#define INTEROP_EGL_WIDTH 0x3057
#define INTEROP_EGL_NONE 0x3038
#define INTEROP_EGL_LINUX_DMA_BUF 0x3270
#define INTEROP_EGL_LINUX_DRM_FOURCC 0x3271
#define INTEROP_EGL_DMA_BUF_PLANE0_FD 0x3272
#define INTEROP_EGL_DMA_BUF_PLANE0_OFFSET 0x3273
#define INTEROP_EGL_DMA_BUF_PLANE0_PITCH 0x3274
#define INTEROP_EGL_DMA_BUF_PLANE0_MODIFIER_LO 0x3443
#define INTEROP_EGL_DMA_BUF_PLANE0_MODIFIER_HI 0x3444
#define INTEROP_DRM_FORMAT_MOD_INVALID 0x00ffffffffffffffULL
#define INTEROP_TEXTURE_2D 0x0DE1
#define INTEROP_TEXTURE_BINDING_2D 0x8069
#define INTEROP_TEXTURE_MAG_FILTER 0x2800
#define INTEROP_TEXTURE_MIN_FILTER 0x2801
#define INTEROP_TEXTURE_WRAP_S 0x2802
#define INTEROP_TEXTURE_WRAP_T 0x2803
#define INTEROP_LINEAR 0x2601
#define INTEROP_CLAMP_TO_EDGE 0x812F

typedef struct VaInterop
{
	void *library;
	void *display;
	int modifiers;
	unsigned int textures[2];
	void *images[2];

	void *(*GetProcAddress)(const char *);
	void *(*GetCurrentDisplay)(void);
	void *(*GetCurrentContext)(void);
	const char *(*QueryString)(void *, int);
	void *(*CreateImage)(void *, void *, unsigned int, void *, const int32_t *);
	unsigned int (*DestroyImage)(void *, void *);
	void (*ImageTargetTexture2D)(unsigned int, void *);
	void (*GetIntegerv)(unsigned int, int *);
	void (*GenTextures)(int, unsigned int *);
	void (*DeleteTextures)(int, const unsigned int *);
	void (*BindTexture)(unsigned int, unsigned int);
	void (*TexParameteri)(unsigned int, unsigned int, int);
} VaInterop;

static void va_release_images(VaInterop *interop)
{
	for (int i = 0; i < 2; i++)
	{
		if (interop->images[i])
			interop->DestroyImage(interop->display, interop->images[i]);

		interop->images[i] = NULL;
	}
}

/* Main thread, with the renderer's GL context current */
static void va_free(VaInterop *interop)
{
	if (!interop)
		return;

	if (interop->DestroyImage)
		va_release_images(interop);

	if (interop->textures[0])
		interop->DeleteTextures(2, interop->textures);

	if (interop->library)
		dlclose(interop->library);

	av_free(interop);
}

static void *va_function(VaInterop *interop, const char *name)
{
	void *function = dlsym(interop->library, name);
	return function ? function : interop->GetProcAddress(name);
}

#define INTEROP_LOAD(field, name) \
	if (!(*(void **)&interop->field = va_function(interop, name))) \
		goto fail;

static VaInterop *va_create(void)
{
	/* Only an EGL the renderer loaded already */
	void *library = dlopen("libEGL.so.1", RTLD_NOW | RTLD_NOLOAD);

	if (!library)
		return NULL;

	VaInterop *interop = (VaInterop *)av_mallocz(sizeof(VaInterop));

	if (!interop)
	{
		dlclose(library);
		return NULL;
	}

	interop->library = library;

	if (!(*(void **)&interop->GetProcAddress = dlsym(library, "eglGetProcAddress")))
		goto fail;

	INTEROP_LOAD(GetCurrentDisplay, "eglGetCurrentDisplay");
	INTEROP_LOAD(GetCurrentContext, "eglGetCurrentContext");
	INTEROP_LOAD(QueryString, "eglQueryString");

	if (!interop->GetCurrentContext() || !(interop->display = interop->GetCurrentDisplay()))
		goto fail;

	{
		const char *extensions = interop->QueryString(interop->display, INTEROP_EGL_EXTENSIONS);

		if (!extensions || !strstr(extensions, "EGL_EXT_image_dma_buf_import"))
			goto fail;

		interop->modifiers = strstr(extensions, "EGL_EXT_image_dma_buf_import_modifiers") != NULL;
	}

	INTEROP_LOAD(CreateImage, "eglCreateImageKHR");
	INTEROP_LOAD(DestroyImage, "eglDestroyImageKHR");
	INTEROP_LOAD(ImageTargetTexture2D, "glEGLImageTargetTexture2DOES");
	INTEROP_LOAD(GetIntegerv, "glGetIntegerv");
	INTEROP_LOAD(GenTextures, "glGenTextures");
	INTEROP_LOAD(DeleteTextures, "glDeleteTextures");
	INTEROP_LOAD(BindTexture, "glBindTexture");
	INTEROP_LOAD(TexParameteri, "glTexParameteri");

	{
		int bound = 0;
		interop->GetIntegerv(INTEROP_TEXTURE_BINDING_2D, &bound);
		interop->GenTextures(2, interop->textures);

		for (int i = 0; i < 2; i++)
		{
			interop->BindTexture(INTEROP_TEXTURE_2D, interop->textures[i]);
			interop->TexParameteri(INTEROP_TEXTURE_2D, INTEROP_TEXTURE_MIN_FILTER, INTEROP_LINEAR);
			interop->TexParameteri(INTEROP_TEXTURE_2D, INTEROP_TEXTURE_MAG_FILTER, INTEROP_LINEAR);
			interop->TexParameteri(INTEROP_TEXTURE_2D, INTEROP_TEXTURE_WRAP_S, INTEROP_CLAMP_TO_EDGE);
			interop->TexParameteri(INTEROP_TEXTURE_2D, INTEROP_TEXTURE_WRAP_T, INTEROP_CLAMP_TO_EDGE);
		}

		interop->BindTexture(INTEROP_TEXTURE_2D, (unsigned int)bound);
	}

	return interop;

fail:
	va_free(interop);
	return NULL;
}

#define INTEROP_FOURCC(a, b, c, d) ((uint32_t)(a) | ((uint32_t)(b) << 8) | ((uint32_t)(c) << 16) | ((uint32_t)(d) << 24))

typedef struct DrmPlane
{
	int fd;
	uint32_t format, offset, pitch;
	uint64_t modifier;
} DrmPlane;

/* The two planes, Y and UV, of a frame's dma-bufs, whether the layers hold one plane each or the whole format */
static int drm_planes(const AVDRMFrameDescriptor *descriptor, DrmPlane *planes)
{
	int count = 0;

	for (int i = 0; i < descriptor->nb_layers; i++)
	{
		const AVDRMLayerDescriptor *layer = &descriptor->layers[i];

		for (int j = 0; j < layer->nb_planes && count < 3; j++, count++)
		{
			const AVDRMPlaneDescriptor *plane = &layer->planes[j];
			uint32_t format = layer->format;

			if (layer->nb_planes > 1)
			{
				const int deep = format != INTEROP_FOURCC('N', 'V', '1', '2');

				if (format != INTEROP_FOURCC('N', 'V', '1', '2') && format != INTEROP_FOURCC('P', '0', '1', '0')
					&& format != INTEROP_FOURCC('P', '0', '1', '2') && format != INTEROP_FOURCC('P', '0', '1', '6'))
					return 0;

				format = j ? (deep ? INTEROP_FOURCC('G', 'R', '3', '2') : INTEROP_FOURCC('G', 'R', '8', '8'))
					: (deep ? INTEROP_FOURCC('R', '1', '6', ' ') : INTEROP_FOURCC('R', '8', ' ', ' '));
			}

			planes[count].fd = descriptor->objects[plane->object_index].fd;
			planes[count].format = format;
			planes[count].offset = (uint32_t)plane->offset;
			planes[count].pitch = (uint32_t)plane->pitch;
			planes[count].modifier = descriptor->objects[plane->object_index].format_modifier;
		}
	}

	return count == 2;
}

/* VA-API, Vulkan, Quick Sync, V4L2 and Rockchip frames as dma-bufs, each plane imported under a GL texture */
static int va_present(HxFFmpegPlayer *player, const AVFrame *frame)
{
	VaInterop *interop = (VaInterop *)player->interop;

	if (!interop && !(player->interop = interop = va_create()))
		return 0;

	AVFrame *mapped = NULL;
	const AVDRMFrameDescriptor *descriptor = (const AVDRMFrameDescriptor *)frame->data[0];

	if (frame->format != AV_PIX_FMT_DRM_PRIME)
	{
		if (!(mapped = av_frame_alloc()))
			return 0;

		mapped->format = AV_PIX_FMT_DRM_PRIME;

		if (av_hwframe_map(mapped, frame, AV_HWFRAME_MAP_READ) < 0)
		{
			av_frame_free(&mapped);
			return 0;
		}

		descriptor = (const AVDRMFrameDescriptor *)mapped->data[0];
	}

	DrmPlane planes[3];
	int imported = drm_planes(descriptor, planes);
	va_release_images(interop);

	int bound = 0;
	interop->GetIntegerv(INTEROP_TEXTURE_BINDING_2D, &bound);

	for (int i = 0; imported && i < 2; i++)
	{
		int32_t attributes[20];
		int count = 0;

		attributes[count++] = INTEROP_EGL_WIDTH;
		attributes[count++] = i ? (frame->width + 1) / 2 : frame->width;
		attributes[count++] = INTEROP_EGL_HEIGHT;
		attributes[count++] = i ? (frame->height + 1) / 2 : frame->height;
		attributes[count++] = INTEROP_EGL_LINUX_DRM_FOURCC;
		attributes[count++] = (int32_t)planes[i].format;
		attributes[count++] = INTEROP_EGL_DMA_BUF_PLANE0_FD;
		attributes[count++] = planes[i].fd;
		attributes[count++] = INTEROP_EGL_DMA_BUF_PLANE0_OFFSET;
		attributes[count++] = (int32_t)planes[i].offset;
		attributes[count++] = INTEROP_EGL_DMA_BUF_PLANE0_PITCH;
		attributes[count++] = (int32_t)planes[i].pitch;

		if (interop->modifiers && planes[i].modifier != INTEROP_DRM_FORMAT_MOD_INVALID)
		{
			attributes[count++] = INTEROP_EGL_DMA_BUF_PLANE0_MODIFIER_LO;
			attributes[count++] = (int32_t)(planes[i].modifier & 0xffffffff);
			attributes[count++] = INTEROP_EGL_DMA_BUF_PLANE0_MODIFIER_HI;
			attributes[count++] = (int32_t)(planes[i].modifier >> 32);
		}

		attributes[count] = INTEROP_EGL_NONE;
		interop->images[i] = interop->CreateImage(interop->display, NULL, INTEROP_EGL_LINUX_DMA_BUF, NULL, attributes);

		if (!interop->images[i])
		{
			imported = 0;
			break;
		}

		interop->BindTexture(INTEROP_TEXTURE_2D, interop->textures[i]);
		interop->ImageTargetTexture2D(INTEROP_TEXTURE_2D, interop->images[i]);
	}

	interop->BindTexture(INTEROP_TEXTURE_2D, (unsigned int)bound);

	/* The images hold the buffers now */
	av_frame_free(&mapped);
	return imported ? 3 : 0;
}
#endif

#ifdef __APPLE__
/* VideoToolbox frames are IOSurfaces: each plane goes under a GL texture without a copy. GL is the renderer's, looked up */
#define INTEROP_TEXTURE_2D 0x0DE1
#define INTEROP_TEXTURE_BINDING_2D 0x8069
#define INTEROP_TEXTURE_RECTANGLE 0x84F5
#define INTEROP_TEXTURE_BINDING_RECTANGLE 0x84F6
#define INTEROP_TEXTURE_MAG_FILTER 0x2800
#define INTEROP_TEXTURE_MIN_FILTER 0x2801
#define INTEROP_TEXTURE_WRAP_S 0x2802
#define INTEROP_TEXTURE_WRAP_T 0x2803
#define INTEROP_LINEAR 0x2601
#define INTEROP_CLAMP_TO_EDGE 0x812F
#define INTEROP_UNSIGNED_BYTE 0x1401
#define INTEROP_UNSIGNED_SHORT 0x1403
#define INTEROP_RED 0x1903
#define INTEROP_RG 0x8227
#define INTEROP_R8 0x8229
#define INTEROP_RG8 0x822B
#define INTEROP_R16 0x822A
#define INTEROP_RG16 0x822C
#define INTEROP_LUMINANCE 0x1909
#define INTEROP_LUMINANCE_ALPHA 0x190A

typedef struct AppleInterop
{
	unsigned int textures[2];
	/* FRAME_* flags for how the planes are sampled */
	int sampling;
#if TARGET_OS_IPHONE
	CVOpenGLESTextureCacheRef cache;
	CVOpenGLESTextureRef planes[2];
#else
	int luminance;
	void *(*CurrentContext)(void);
	int (*TexImageIOSurface2D)(void *, unsigned int, unsigned int, int, int, unsigned int, unsigned int, IOSurfaceRef, unsigned int);
	void (*GenTextures)(int, unsigned int *);
	void (*DeleteTextures)(int, const unsigned int *);
#endif
	void (*GetIntegerv)(unsigned int, int *);
	void (*BindTexture)(unsigned int, unsigned int);
	void (*TexParameteri)(unsigned int, unsigned int, int);
} AppleInterop;

#define INTEROP_LOAD(field, name) \
	if (!(*(void **)&interop->field = dlsym(RTLD_DEFAULT, name))) \
		goto fail;

static void apple_release_planes(AppleInterop *interop)
{
#if TARGET_OS_IPHONE
	for (int i = 0; i < 2; i++)
	{
		if (interop->planes[i])
			CFRelease(interop->planes[i]);

		interop->planes[i] = NULL;
		interop->textures[i] = 0;
	}
#else
	(void)interop;
#endif
}

/* Main thread, with the renderer's GL context current */
static void apple_free(AppleInterop *interop)
{
	if (!interop)
		return;

	apple_release_planes(interop);
#if TARGET_OS_IPHONE
	if (interop->cache)
		CFRelease(interop->cache);
#else
	if (interop->textures[0])
		interop->DeleteTextures(2, interop->textures);
#endif
	av_free(interop);
}

static void apple_parameters(AppleInterop *interop, unsigned int target, unsigned int texture)
{
	interop->BindTexture(target, texture);
	interop->TexParameteri(target, INTEROP_TEXTURE_MIN_FILTER, INTEROP_LINEAR);
	interop->TexParameteri(target, INTEROP_TEXTURE_MAG_FILTER, INTEROP_LINEAR);
	interop->TexParameteri(target, INTEROP_TEXTURE_WRAP_S, INTEROP_CLAMP_TO_EDGE);
	interop->TexParameteri(target, INTEROP_TEXTURE_WRAP_T, INTEROP_CLAMP_TO_EDGE);
}

static AppleInterop *apple_create(void)
{
	AppleInterop *interop = (AppleInterop *)av_mallocz(sizeof(AppleInterop));

	if (!interop)
		return NULL;

	INTEROP_LOAD(GetIntegerv, "glGetIntegerv");
	INTEROP_LOAD(BindTexture, "glBindTexture");
	INTEROP_LOAD(TexParameteri, "glTexParameteri");

#if TARGET_OS_IPHONE
	{
		/* [EAGLContext currentContext] */
		Class type = objc_getClass("EAGLContext");
		id context = type ? ((id(*)(Class, SEL))objc_msgSend)(type, sel_registerName("currentContext")) : nil;

		if (!context || CVOpenGLESTextureCacheCreate(kCFAllocatorDefault, NULL, (CVEAGLContext)context, NULL, &interop->cache) != kCVReturnSuccess)
			goto fail;
	}
#else
	INTEROP_LOAD(CurrentContext, "CGLGetCurrentContext");
	INTEROP_LOAD(TexImageIOSurface2D, "CGLTexImageIOSurface2D");
	INTEROP_LOAD(GenTextures, "glGenTextures");
	INTEROP_LOAD(DeleteTextures, "glDeleteTextures");

	if (!interop->CurrentContext())
		goto fail;

	{
		int bound = 0;
		interop->GetIntegerv(INTEROP_TEXTURE_BINDING_RECTANGLE, &bound);
		interop->GenTextures(2, interop->textures);
		apple_parameters(interop, INTEROP_TEXTURE_RECTANGLE, interop->textures[0]);
		apple_parameters(interop, INTEROP_TEXTURE_RECTANGLE, interop->textures[1]);
		interop->BindTexture(INTEROP_TEXTURE_RECTANGLE, (unsigned int)bound);
	}
#endif

	return interop;

fail:
	apple_free(interop);
	return NULL;
}

static int apple_present(HxFFmpegPlayer *player, const AVFrame *frame)
{
	CVPixelBufferRef buffer = (CVPixelBufferRef)frame->data[3];
	AppleInterop *interop = (AppleInterop *)player->interop;

	if (!buffer || CVPixelBufferGetPlaneCount(buffer) != 2)
		return 0;

	if (!interop && !(player->interop = interop = apple_create()))
		return 0;

	const OSType format = CVPixelBufferGetPixelFormatType(buffer);
	const int deep = format == kCVPixelFormatType_420YpCbCr10BiPlanarVideoRange || format == kCVPixelFormatType_420YpCbCr10BiPlanarFullRange;

	apple_release_planes(interop);

#if TARGET_OS_IPHONE
	/* Half floats and 16 bit normalised formats are not for GLES 2: 8 bit only */
	if (deep)
		return 0;

	for (int i = 0; i < 2; i++)
	{
		if (CVOpenGLESTextureCacheCreateTextureFromImage(kCFAllocatorDefault, interop->cache, buffer, NULL, INTEROP_TEXTURE_2D,
				i ? INTEROP_RG : INTEROP_RED, (int)CVPixelBufferGetWidthOfPlane(buffer, i), (int)CVPixelBufferGetHeightOfPlane(buffer, i),
				i ? INTEROP_RG : INTEROP_RED, INTEROP_UNSIGNED_BYTE, i, &interop->planes[i]) != kCVReturnSuccess)
		{
			apple_release_planes(interop);
			return 0;
		}

		interop->textures[i] = CVOpenGLESTextureGetName(interop->planes[i]);
	}

	int bound = 0;
	interop->GetIntegerv(INTEROP_TEXTURE_BINDING_2D, &bound);
	apple_parameters(interop, CVOpenGLESTextureGetTarget(interop->planes[0]), interop->textures[0]);
	apple_parameters(interop, CVOpenGLESTextureGetTarget(interop->planes[1]), interop->textures[1]);
	interop->BindTexture(INTEROP_TEXTURE_2D, (unsigned int)bound);
	CVOpenGLESTextureCacheFlush(interop->cache, 0);
	interop->sampling = FRAME_CHROMA_RG;
	return 3;
#else
	IOSurfaceRef surface = CVPixelBufferGetIOSurface(buffer);

	if (!surface)
		return 0;

	void *context = interop->CurrentContext();
	int bound = 0;
	interop->GetIntegerv(INTEROP_TEXTURE_BINDING_RECTANGLE, &bound);
	int failed = 0;

	for (int i = 0; i < 2 && !failed; i++)
	{
		const int width = (int)CVPixelBufferGetWidthOfPlane(buffer, i), height = (int)CVPixelBufferGetHeightOfPlane(buffer, i);
		interop->BindTexture(INTEROP_TEXTURE_RECTANGLE, interop->textures[i]);

		/* Red and red-green where the context has them, else luminance and luminance-alpha */
		if (!interop->luminance && interop->TexImageIOSurface2D(context, INTEROP_TEXTURE_RECTANGLE, deep ? (i ? INTEROP_RG16 : INTEROP_R16) : (i ? INTEROP_RG8 : INTEROP_R8),
										width, height, i ? INTEROP_RG : INTEROP_RED, deep ? INTEROP_UNSIGNED_SHORT : INTEROP_UNSIGNED_BYTE, surface, i) == 0)
			continue;

		if (deep || i)
		{
			if (interop->luminance)
				failed = interop->TexImageIOSurface2D(context, INTEROP_TEXTURE_RECTANGLE, INTEROP_LUMINANCE_ALPHA, width, height, INTEROP_LUMINANCE_ALPHA,
					INTEROP_UNSIGNED_BYTE, surface, i) != 0;
			else
				failed = 1;
		}
		else
		{
			interop->luminance = 1;
			failed = interop->TexImageIOSurface2D(context, INTEROP_TEXTURE_RECTANGLE, INTEROP_LUMINANCE, width, height, INTEROP_LUMINANCE,
				INTEROP_UNSIGNED_BYTE, surface, i) != 0;
		}
	}

	interop->BindTexture(INTEROP_TEXTURE_RECTANGLE, (unsigned int)bound);
	interop->sampling = FRAME_RECT | (interop->luminance ? 0 : FRAME_CHROMA_RG);
	return failed ? 0 : 3;
#endif
}
#endif

#ifdef __ANDROID__
/* Each shown frame is rendered into the reader, and the image's hardware buffer goes under an external GL texture */
#define INTEROP_EGL_NONE 0x3038
#define INTEROP_EGL_NATIVE_BUFFER_ANDROID 0x3140
#define INTEROP_EGL_IMAGE_PRESERVED 0x30D2
#define INTEROP_TEXTURE_EXTERNAL 0x8D65
#define INTEROP_TEXTURE_BINDING_EXTERNAL 0x8D67
#define INTEROP_TEXTURE_MAG_FILTER 0x2800
#define INTEROP_TEXTURE_MIN_FILTER 0x2801
#define INTEROP_TEXTURE_WRAP_S 0x2802
#define INTEROP_TEXTURE_WRAP_T 0x2803
#define INTEROP_LINEAR 0x2601
#define INTEROP_CLAMP_TO_EDGE 0x812F

typedef struct AndroidInterop
{
	void *library;
	void *display;
	unsigned int texture;
	void *image;
	AImage *held;
	/* A frame rendered into the reader whose image has not come yet */
	int pending;
	double scale[2];

	void *(*GetProcAddress)(const char *);
	void *(*GetCurrentDisplay)(void);
	void *(*GetCurrentContext)(void);
	void *(*CreateImage)(void *, void *, unsigned int, void *, const int32_t *);
	unsigned int (*DestroyImage)(void *, void *);
	void *(*GetNativeClientBuffer)(const AHardwareBuffer *);
	void (*ImageTargetTexture2D)(unsigned int, void *);
	void (*GetIntegerv)(unsigned int, int *);
	void (*GenTextures)(int, unsigned int *);
	void (*DeleteTextures)(int, const unsigned int *);
	void (*BindTexture)(unsigned int, unsigned int);
	void (*TexParameteri)(unsigned int, unsigned int, int);
} AndroidInterop;

static void android_release_image(AndroidInterop *interop)
{
	if (interop->image)
		interop->DestroyImage(interop->display, interop->image);

	if (interop->held)
		reader_api.ImageDelete(interop->held);

	interop->image = NULL;
	interop->held = NULL;
}

/* Main thread, with the renderer's GL context current */
static void android_free(AndroidInterop *interop)
{
	if (!interop)
		return;

	if (interop->DestroyImage)
		android_release_image(interop);

	if (interop->texture)
		interop->DeleteTextures(1, &interop->texture);

	if (interop->library)
		dlclose(interop->library);

	av_free(interop);
}

static void *android_function(AndroidInterop *interop, const char *name)
{
	void *function = dlsym(interop->library, name);
	return function ? function : interop->GetProcAddress(name);
}

#define INTEROP_LOAD(field, name) \
	if (!(*(void **)&interop->field = android_function(interop, name))) \
		goto fail;

static AndroidInterop *android_create(void)
{
	void *library = dlopen("libEGL.so", RTLD_NOW | RTLD_NOLOAD);

	if (!library)
		return NULL;

	AndroidInterop *interop = (AndroidInterop *)av_mallocz(sizeof(AndroidInterop));

	if (!interop)
	{
		dlclose(library);
		return NULL;
	}

	interop->library = library;

	if (!(*(void **)&interop->GetProcAddress = dlsym(library, "eglGetProcAddress")))
		goto fail;

	INTEROP_LOAD(GetCurrentDisplay, "eglGetCurrentDisplay");
	INTEROP_LOAD(GetCurrentContext, "eglGetCurrentContext");
	INTEROP_LOAD(CreateImage, "eglCreateImageKHR");
	INTEROP_LOAD(DestroyImage, "eglDestroyImageKHR");
	INTEROP_LOAD(GetNativeClientBuffer, "eglGetNativeClientBufferANDROID");
	INTEROP_LOAD(ImageTargetTexture2D, "glEGLImageTargetTexture2DOES");
	INTEROP_LOAD(GetIntegerv, "glGetIntegerv");
	INTEROP_LOAD(GenTextures, "glGenTextures");
	INTEROP_LOAD(DeleteTextures, "glDeleteTextures");
	INTEROP_LOAD(BindTexture, "glBindTexture");
	INTEROP_LOAD(TexParameteri, "glTexParameteri");

	if (!interop->GetCurrentContext() || !(interop->display = interop->GetCurrentDisplay()))
		goto fail;

	{
		int bound = 0;
		interop->GetIntegerv(INTEROP_TEXTURE_BINDING_EXTERNAL, &bound);
		interop->GenTextures(1, &interop->texture);
		interop->BindTexture(INTEROP_TEXTURE_EXTERNAL, interop->texture);
		interop->TexParameteri(INTEROP_TEXTURE_EXTERNAL, INTEROP_TEXTURE_MIN_FILTER, INTEROP_LINEAR);
		interop->TexParameteri(INTEROP_TEXTURE_EXTERNAL, INTEROP_TEXTURE_MAG_FILTER, INTEROP_LINEAR);
		interop->TexParameteri(INTEROP_TEXTURE_EXTERNAL, INTEROP_TEXTURE_WRAP_S, INTEROP_CLAMP_TO_EDGE);
		interop->TexParameteri(INTEROP_TEXTURE_EXTERNAL, INTEROP_TEXTURE_WRAP_T, INTEROP_CLAMP_TO_EDGE);
		interop->BindTexture(INTEROP_TEXTURE_EXTERNAL, (unsigned int)bound);
	}

	return interop;

fail:
	android_free(interop);
	return NULL;
}

static int android_present(HxFFmpegPlayer *player, const AVFrame *frame, int changed)
{
	AndroidInterop *interop = (AndroidInterop *)player->interop;

	if (!player->reader || (!interop && !(player->interop = interop = android_create())))
		return 0;

	if (changed)
	{
		/* The codec's buffer goes to the reader's window; the frame keeps nothing after */
		if (av_mediacodec_release_buffer((AVMediaCodecBuffer *)frame->data[3], 1) < 0)
			return 2;

		interop->pending = 1;
	}

	AImage *image = NULL;

	/* The image comes a moment after the render */
	for (int waited = 0; waited < 30 && reader_api.AcquireLatestImage((AImageReader *)player->reader, &image) != AMEDIA_OK; waited++)
	{
		image = NULL;
		usleep(1000);
	}

	if (!image)
		return 2;

	interop->pending = 0;
	AHardwareBuffer *buffer = NULL;
	void *client = reader_api.GetHardwareBuffer(image, &buffer) == AMEDIA_OK && buffer ? interop->GetNativeClientBuffer(buffer) : NULL;
	const int32_t attributes[] = {INTEROP_EGL_IMAGE_PRESERVED, 1, INTEROP_EGL_NONE};
	void *egl_image = client ? interop->CreateImage(interop->display, NULL, INTEROP_EGL_NATIVE_BUFFER_ANDROID, client, attributes) : NULL;

	if (!egl_image)
	{
		reader_api.ImageDelete(image);
		return 0;
	}

	int bound = 0;
	interop->GetIntegerv(INTEROP_TEXTURE_BINDING_EXTERNAL, &bound);
	interop->BindTexture(INTEROP_TEXTURE_EXTERNAL, interop->texture);
	interop->ImageTargetTexture2D(INTEROP_TEXTURE_EXTERNAL, egl_image);
	interop->BindTexture(INTEROP_TEXTURE_EXTERNAL, (unsigned int)bound);

	/* The texture holds the buffer now; the previous image goes */
	android_release_image(interop);
	interop->image = egl_image;
	interop->held = image;

	/* Buffers are aligned past the picture */
	AImageCropRect crop;
	int32_t width = 0, height = 0;

	if (reader_api.GetCropRect(image, &crop) == AMEDIA_OK && reader_api.GetWidth(image, &width) == AMEDIA_OK &&
		reader_api.GetHeight(image, &height) == AMEDIA_OK && width > 0 && height > 0 && crop.right > 0 && crop.bottom > 0)
	{
		interop->scale[0] = (double)crop.right / width;
		interop->scale[1] = (double)crop.bottom / height;
	}
	else
		interop->scale[0] = interop->scale[1] = 1;

	return 3;
}
#endif

#if defined(_WIN32) || (defined(__linux__) && !defined(__ANDROID__))
/* GL as the renderer loaded it: desktop GL or GLES, through WGL, EGL or GLX */
static void *zc_gl_function(const char *name)
{
#ifdef _WIN32
	return gl_function(name);
#else
	static const char *const libraries[] = {"libGL.so.1", "libOpenGL.so.0", "libGLESv2.so.2", "libEGL.so.1"};

	for (int i = 0; i < 4; i++)
	{
		void *library = dlopen(libraries[i], RTLD_NOW | RTLD_NOLOAD);

		if (!library)
			continue;

		void *function = dlsym(library, name);

		if (!function)
		{
			typedef void *(*GetProc)(const char *);
			GetProc get = (GetProc)dlsym(library, i == 3 ? "eglGetProcAddress" : "glXGetProcAddressARB");
			function = get ? get(name) : NULL;
		}

		dlclose(library);

		if (function)
			return function;
	}

	return NULL;
#endif
}

#ifdef _WIN32
#define ZC_API WINAPI
#else
#define ZC_API
#endif

#define ZC_TEXTURE_2D 0x0DE1
#define ZC_TEXTURE_BINDING_2D 0x8069
#define ZC_TEXTURE_MAG_FILTER 0x2800
#define ZC_TEXTURE_MIN_FILTER 0x2801
#define ZC_TEXTURE_WRAP_S 0x2802
#define ZC_TEXTURE_WRAP_T 0x2803
#define ZC_LINEAR 0x2601
#define ZC_CLAMP_TO_EDGE 0x812F
#define ZC_RGBA8 0x8058
#define ZC_RGBA 0x1908
#define ZC_UNSIGNED_BYTE 0x1401
#define ZC_UNSIGNED_SHORT 0x1403
#define ZC_RED 0x1903
#define ZC_RG 0x8227
#define ZC_R8 0x8229
#define ZC_RG8 0x822B
#define ZC_R16 0x822A
#define ZC_RG16 0x822C
#define ZC_READ_FRAMEBUFFER 0x8CA8
#define ZC_READ_FRAMEBUFFER_BINDING 0x8CAA
#define ZC_COLOR_ATTACHMENT0 0x8CE0
#define ZC_FRAMEBUFFER_COMPLETE 0x8CD5

/* The GL a path draws with: textures, and a framebuffer that copies one into the caller's texture */
typedef struct ZcGl
{
	void(ZC_API *GetIntegerv)(unsigned int, int *);
	void(ZC_API *GenTextures)(int, unsigned int *);
	void(ZC_API *DeleteTextures)(int, const unsigned int *);
	void(ZC_API *BindTexture)(unsigned int, unsigned int);
	void(ZC_API *TexParameteri)(unsigned int, unsigned int, int);
	void(ZC_API *TexImage2D)(unsigned int, int, int, int, int, int, unsigned int, unsigned int, const void *);
	void(ZC_API *CopyTexSubImage2D)(unsigned int, int, int, int, int, int, int, int);
	void(ZC_API *GenFramebuffers)(int, unsigned int *);
	void(ZC_API *DeleteFramebuffers)(int, const unsigned int *);
	void(ZC_API *BindFramebuffer)(unsigned int, unsigned int);
	void(ZC_API *FramebufferTexture2D)(unsigned int, unsigned int, unsigned int, unsigned int, int);
	unsigned int(ZC_API *CheckFramebufferStatus)(unsigned int);
} ZcGl;

static int zc_gl_load(ZcGl *gl)
{
#define ZC_LOAD(field, name) \
	if (!(*(void **)&gl->field = zc_gl_function(name))) \
		return 0;

	ZC_LOAD(GetIntegerv, "glGetIntegerv");
	ZC_LOAD(GenTextures, "glGenTextures");
	ZC_LOAD(DeleteTextures, "glDeleteTextures");
	ZC_LOAD(BindTexture, "glBindTexture");
	ZC_LOAD(TexParameteri, "glTexParameteri");
	ZC_LOAD(TexImage2D, "glTexImage2D");
	ZC_LOAD(CopyTexSubImage2D, "glCopyTexSubImage2D");
	ZC_LOAD(GenFramebuffers, "glGenFramebuffers");
	ZC_LOAD(DeleteFramebuffers, "glDeleteFramebuffers");
	ZC_LOAD(BindFramebuffer, "glBindFramebuffer");
	ZC_LOAD(FramebufferTexture2D, "glFramebufferTexture2D");
	ZC_LOAD(CheckFramebufferStatus, "glCheckFramebufferStatus");
#undef ZC_LOAD
	return 1;
}

/* Textures sampled linearly, clamped, with storage when `format` is given */
static void zc_gl_textures(ZcGl *gl, int count, unsigned int *textures, const int *formats, const int *widths, const int *heights)
{
	int bound = 0;
	gl->GetIntegerv(ZC_TEXTURE_BINDING_2D, &bound);
	gl->GenTextures(count, textures);

	for (int i = 0; i < count; i++)
	{
		gl->BindTexture(ZC_TEXTURE_2D, textures[i]);
		gl->TexParameteri(ZC_TEXTURE_2D, ZC_TEXTURE_MIN_FILTER, ZC_LINEAR);
		gl->TexParameteri(ZC_TEXTURE_2D, ZC_TEXTURE_MAG_FILTER, ZC_LINEAR);
		gl->TexParameteri(ZC_TEXTURE_2D, ZC_TEXTURE_WRAP_S, ZC_CLAMP_TO_EDGE);
		gl->TexParameteri(ZC_TEXTURE_2D, ZC_TEXTURE_WRAP_T, ZC_CLAMP_TO_EDGE);

		if (formats)
		{
			const int format = formats[i];
			const unsigned int layout = format == ZC_R8 || format == ZC_R16 ? ZC_RED : format == ZC_RGBA8 ? ZC_RGBA : ZC_RG;
			const unsigned int type = format == ZC_R16 || format == ZC_RG16 ? ZC_UNSIGNED_SHORT : ZC_UNSIGNED_BYTE;
			gl->TexImage2D(ZC_TEXTURE_2D, 0, format, widths[i], heights[i], 0, layout, type, NULL);
		}
	}

	gl->BindTexture(ZC_TEXTURE_2D, (unsigned int)bound);
}

/* `source` copied into `target` through a framebuffer */
static int zc_gl_copy(ZcGl *gl, unsigned int *framebuffer, unsigned int source, unsigned int target, int width, int height)
{
	int read = 0, texture = 0;
	gl->GetIntegerv(ZC_READ_FRAMEBUFFER_BINDING, &read);
	gl->GetIntegerv(ZC_TEXTURE_BINDING_2D, &texture);

	if (!*framebuffer)
		gl->GenFramebuffers(1, framebuffer);

	gl->BindFramebuffer(ZC_READ_FRAMEBUFFER, *framebuffer);
	gl->FramebufferTexture2D(ZC_READ_FRAMEBUFFER, ZC_COLOR_ATTACHMENT0, ZC_TEXTURE_2D, source, 0);
	const int complete = gl->CheckFramebufferStatus(ZC_READ_FRAMEBUFFER) == ZC_FRAMEBUFFER_COMPLETE;

	if (complete)
	{
		gl->BindTexture(ZC_TEXTURE_2D, target);
		gl->CopyTexSubImage2D(ZC_TEXTURE_2D, 0, 0, 0, 0, 0, width, height);
	}

	gl->BindTexture(ZC_TEXTURE_2D, (unsigned int)texture);
	gl->BindFramebuffer(ZC_READ_FRAMEBUFFER, (unsigned int)read);
	return complete;
}

/* A path's own state, beside the platform's interop */
static void free_aux(HxFFmpegPlayer *player)
{
	if (player->aux_interop && player->aux_free)
		player->aux_free(player->aux_interop);

	player->aux_interop = NULL;
	player->aux_free = NULL;
}

static void *aux_get(HxFFmpegPlayer *player, void (*release)(void *))
{
	if (player->aux_interop && player->aux_free != release)
		free_aux(player);

	return player->aux_interop;
}

/* CUDA (NVDEC, CUVID): each plane copied on the GPU into a GL texture registered with CUDA */
typedef struct CudaInterop
{
	ZcGl gl;
	CudaFunctions *cu;
	CUcontext context;
	int width, height, deep;
	unsigned int textures[2];
	CUgraphicsResource resources[2];
} CudaInterop;

static void cuda_free(void *opaque)
{
	CudaInterop *interop = (CudaInterop *)opaque;
	CUcontext dummy;

	if (interop->cu && interop->cu->cuCtxPushCurrent(interop->context) == CUDA_SUCCESS)
	{
		for (int i = 0; i < 2; i++)
		{
			if (interop->resources[i])
				interop->cu->cuGraphicsUnregisterResource(interop->resources[i]);
		}

		interop->cu->cuCtxPopCurrent(&dummy);
	}

	if (interop->textures[0])
		interop->gl.DeleteTextures(2, interop->textures);

	av_free(interop);
}

static int cuda_present(HxFFmpegPlayer *player, const AVFrame *frame)
{
	AVHWFramesContext *frames = (AVHWFramesContext *)frame->hw_frames_ctx->data;
	AVCUDADeviceContext *device = (AVCUDADeviceContext *)frames->device_ctx->hwctx;
	const int deep = frames->sw_format == AV_PIX_FMT_P010 || frames->sw_format == AV_PIX_FMT_P016;

	if (!deep && frames->sw_format != AV_PIX_FMT_NV12)
		return 0;

	/* libcuda, loaded once more for the GL calls */
	static CudaFunctions *cu;

	if (!cu && cuda_load_functions(&cu, NULL) < 0)
		cu = NULL;

	if (!cu)
		return 0;

	CudaInterop *interop = (CudaInterop *)aux_get(player, cuda_free);

	if (interop && (interop->context != device->cuda_ctx || interop->width != frame->width || interop->height != frame->height || interop->deep != deep))
	{
		free_aux(player);
		interop = NULL;
	}

	CUcontext dummy;

	if (cu->cuCtxPushCurrent(device->cuda_ctx) != CUDA_SUCCESS)
		return 0;

	if (!interop)
	{
		if (!(interop = (CudaInterop *)av_mallocz(sizeof(CudaInterop))) || !zc_gl_load(&interop->gl))
		{
			av_free(interop);
			cu->cuCtxPopCurrent(&dummy);
			return 0;
		}

		interop->cu = cu;
		interop->context = device->cuda_ctx;
		interop->width = frame->width;
		interop->height = frame->height;
		interop->deep = deep;
		player->aux_interop = interop;
		player->aux_free = cuda_free;

		const int formats[2] = {deep ? ZC_R16 : ZC_R8, deep ? ZC_RG16 : ZC_RG8};
		const int widths[2] = {frame->width, (frame->width + 1) / 2};
		const int heights[2] = {frame->height, (frame->height + 1) / 2};
		zc_gl_textures(&interop->gl, 2, interop->textures, formats, widths, heights);

		for (int i = 0; i < 2; i++)
		{
			if (cu->cuGraphicsGLRegisterImage(&interop->resources[i], interop->textures[i], ZC_TEXTURE_2D, CU_GRAPHICS_REGISTER_FLAGS_WRITE_DISCARD) != CUDA_SUCCESS)
			{
				interop->resources[i] = NULL;
				cu->cuCtxPopCurrent(&dummy);
				return 0;
			}
		}
	}

	int copied = cu->cuGraphicsMapResources(2, interop->resources, device->stream) == CUDA_SUCCESS;

	for (int i = 0; copied && i < 2; i++)
	{
		CUarray array;
		CUDA_MEMCPY2D copy;
		memset(&copy, 0, sizeof(copy));

		if (cu->cuGraphicsSubResourceGetMappedArray(&array, interop->resources[i], 0, 0) != CUDA_SUCCESS)
		{
			copied = 0;
			break;
		}

		copy.srcMemoryType = CU_MEMORYTYPE_DEVICE;
		copy.srcDevice = (CUdeviceptr)frame->data[i];
		copy.srcPitch = (size_t)frame->linesize[i];
		copy.dstMemoryType = CU_MEMORYTYPE_ARRAY;
		copy.dstArray = array;
		copy.WidthInBytes = (size_t)(i ? (frame->width + 1) / 2 * 2 : frame->width) << deep;
		copy.Height = (size_t)(i ? (frame->height + 1) / 2 : frame->height);
		copied = cu->cuMemcpy2DAsync(&copy, device->stream) == CUDA_SUCCESS;
	}

	if (copied || interop->resources[0])
		cu->cuGraphicsUnmapResources(2, interop->resources, device->stream);

	cu->cuCtxPopCurrent(&dummy);
	return copied ? 3 : 0;
}
#endif

#if defined(__linux__) && !defined(__ANDROID__)
/* VDPAU: the video mixer draws the surface into an output surface GL reads through NV_vdpau_interop */
#define ZC_READ_ONLY 0x88B8
#define ZC_VDP_LOAD(field, id) \
	if (device->get_proc_address(device->device, id, (void **)&interop->field) != VDP_STATUS_OK) \
		return 0;

typedef intptr_t ZcVdpauSurface;

typedef struct VdpauInterop
{
	ZcGl gl;
	VdpDevice device;
	VdpVideoMixer mixer;
	VdpOutputSurface output;
	VdpChromaType chroma;
	int in_width, in_height, width, height;
	int initialized;
	ZcVdpauSurface surface;
	unsigned int texture, framebuffer;

	VdpVideoMixerCreate *MixerCreate;
	VdpVideoMixerDestroy *MixerDestroy;
	VdpVideoMixerRender *MixerRender;
	VdpVideoMixerSetAttributeValues *MixerSetAttributeValues;
	VdpGenerateCSCMatrix *GenerateCSCMatrix;
	VdpOutputSurfaceCreate *OutputSurfaceCreate;
	VdpOutputSurfaceDestroy *OutputSurfaceDestroy;
	VdpVideoSurfaceGetParameters *SurfaceGetParameters;

	void (*Init)(const void *, const void *);
	void (*Fini)(void);
	ZcVdpauSurface (*RegisterOutputSurface)(const void *, unsigned int, int, const unsigned int *);
	void (*UnregisterSurface)(ZcVdpauSurface);
	void (*SurfaceAccess)(ZcVdpauSurface, unsigned int);
	void (*MapSurfaces)(int, const ZcVdpauSurface *);
	void (*UnmapSurfaces)(int, const ZcVdpauSurface *);
} VdpauInterop;

static void vdpau_release(VdpauInterop *interop)
{
	if (interop->surface)
		interop->UnregisterSurface(interop->surface);

	if (interop->output != VDP_INVALID_HANDLE)
		interop->OutputSurfaceDestroy(interop->output);

	if (interop->mixer != VDP_INVALID_HANDLE)
		interop->MixerDestroy(interop->mixer);

	if (interop->texture)
		interop->gl.DeleteTextures(1, &interop->texture);

	interop->surface = 0;
	interop->output = VDP_INVALID_HANDLE;
	interop->mixer = VDP_INVALID_HANDLE;
	interop->texture = 0;
}

static void vdpau_free(void *opaque)
{
	VdpauInterop *interop = (VdpauInterop *)opaque;
	vdpau_release(interop);

	if (interop->framebuffer)
		interop->gl.DeleteFramebuffers(1, &interop->framebuffer);

	if (interop->initialized)
		interop->Fini();

	av_free(interop);
}

static int vdpau_present(HxFFmpegPlayer *player, const AVFrame *frame, unsigned int target)
{
	AVHWFramesContext *frames = (AVHWFramesContext *)frame->hw_frames_ctx->data;
	AVVDPAUDeviceContext *device = (AVVDPAUDeviceContext *)frames->device_ctx->hwctx;
	const VdpVideoSurface surface = (VdpVideoSurface)(uintptr_t)frame->data[3];
	VdpauInterop *interop = (VdpauInterop *)aux_get(player, vdpau_free);

	if (interop && interop->device != device->device)
	{
		free_aux(player);
		interop = NULL;
	}

	if (!interop)
	{
		if (!(interop = (VdpauInterop *)av_mallocz(sizeof(VdpauInterop))))
			return 0;

		interop->mixer = VDP_INVALID_HANDLE;
		interop->output = VDP_INVALID_HANDLE;
		interop->device = device->device;
		player->aux_interop = interop;
		player->aux_free = vdpau_free;

		if (!zc_gl_load(&interop->gl))
			return 0;

		ZC_VDP_LOAD(MixerCreate, VDP_FUNC_ID_VIDEO_MIXER_CREATE);
		ZC_VDP_LOAD(MixerDestroy, VDP_FUNC_ID_VIDEO_MIXER_DESTROY);
		ZC_VDP_LOAD(MixerRender, VDP_FUNC_ID_VIDEO_MIXER_RENDER);
		ZC_VDP_LOAD(MixerSetAttributeValues, VDP_FUNC_ID_VIDEO_MIXER_SET_ATTRIBUTE_VALUES);
		ZC_VDP_LOAD(GenerateCSCMatrix, VDP_FUNC_ID_GENERATE_CSC_MATRIX);
		ZC_VDP_LOAD(OutputSurfaceCreate, VDP_FUNC_ID_OUTPUT_SURFACE_CREATE);
		ZC_VDP_LOAD(OutputSurfaceDestroy, VDP_FUNC_ID_OUTPUT_SURFACE_DESTROY);
		ZC_VDP_LOAD(SurfaceGetParameters, VDP_FUNC_ID_VIDEO_SURFACE_GET_PARAMETERS);

		if (!(*(void **)&interop->Init = zc_gl_function("glVDPAUInitNV")) || !(*(void **)&interop->Fini = zc_gl_function("glVDPAUFiniNV"))
			|| !(*(void **)&interop->RegisterOutputSurface = zc_gl_function("glVDPAURegisterOutputSurfaceNV"))
			|| !(*(void **)&interop->UnregisterSurface = zc_gl_function("glVDPAUUnregisterSurfaceNV"))
			|| !(*(void **)&interop->SurfaceAccess = zc_gl_function("glVDPAUSurfaceAccessNV"))
			|| !(*(void **)&interop->MapSurfaces = zc_gl_function("glVDPAUMapSurfacesNV"))
			|| !(*(void **)&interop->UnmapSurfaces = zc_gl_function("glVDPAUUnmapSurfacesNV")))
			return 0;

		interop->Init((const void *)(uintptr_t)device->device, (const void *)device->get_proc_address);
		interop->initialized = 1;
	}

	VdpChromaType chroma;
	uint32_t in_width, in_height;

	if (interop->SurfaceGetParameters(surface, &chroma, &in_width, &in_height) != VDP_STATUS_OK)
		return 0;

	if (interop->mixer == VDP_INVALID_HANDLE || interop->chroma != chroma || interop->in_width != (int)in_width || interop->in_height != (int)in_height
		|| interop->width != player->width || interop->height != player->height)
	{
		vdpau_release(interop);

		const VdpVideoMixerParameter parameters[] = {VDP_VIDEO_MIXER_PARAMETER_VIDEO_SURFACE_WIDTH,
			VDP_VIDEO_MIXER_PARAMETER_VIDEO_SURFACE_HEIGHT, VDP_VIDEO_MIXER_PARAMETER_CHROMA_TYPE};
		const void *values[] = {&in_width, &in_height, &chroma};

		if (interop->MixerCreate(interop->device, 0, NULL, 3, parameters, values, &interop->mixer) != VDP_STATUS_OK)
		{
			interop->mixer = VDP_INVALID_HANDLE;
			return 0;
		}

		if (interop->OutputSurfaceCreate(interop->device, VDP_RGBA_FORMAT_B8G8R8A8, (uint32_t)player->width, (uint32_t)player->height,
				&interop->output) != VDP_STATUS_OK)
		{
			interop->output = VDP_INVALID_HANDLE;
			return 0;
		}

		zc_gl_textures(&interop->gl, 1, &interop->texture, NULL, NULL, NULL);

		if (!(interop->surface = interop->RegisterOutputSurface((const void *)(uintptr_t)interop->output, ZC_TEXTURE_2D, 1, &interop->texture)))
			return 0;

		interop->SurfaceAccess(interop->surface, ZC_READ_ONLY);
		interop->chroma = chroma;
		interop->in_width = (int)in_width;
		interop->in_height = (int)in_height;
		interop->width = player->width;
		interop->height = player->height;
	}

	VdpCSCMatrix matrix;
	const int bt709 = frame->colorspace == AVCOL_SPC_BT709 || (frame->colorspace == AVCOL_SPC_UNSPECIFIED && player->height > 576);

	if (interop->GenerateCSCMatrix(NULL, bt709 ? VDP_COLOR_STANDARD_ITUR_BT_709 : VDP_COLOR_STANDARD_ITUR_BT_601, &matrix) == VDP_STATUS_OK)
	{
		const VdpVideoMixerAttribute attribute = VDP_VIDEO_MIXER_ATTRIBUTE_CSC_MATRIX;
		const void *value = &matrix;
		interop->MixerSetAttributeValues(interop->mixer, 1, &attribute, &value);
	}

	VdpRect source = {0, 0, (uint32_t)frame->width, (uint32_t)frame->height};

	if (interop->MixerRender(interop->mixer, VDP_INVALID_HANDLE, NULL, VDP_VIDEO_MIXER_PICTURE_STRUCTURE_FRAME, 0, NULL, surface, 0, NULL,
			&source, interop->output, NULL, NULL, 0, NULL) != VDP_STATUS_OK)
		return 0;

	interop->MapSurfaces(1, &interop->surface);
	const int copied = zc_gl_copy(&interop->gl, &interop->framebuffer, interop->texture, target, player->width, player->height);
	interop->UnmapSurfaces(1, &interop->surface);
	return copied;
}
#endif

#ifdef _WIN32
/* A D3D11 device of the player's own on the adapter `luid`, or the first hardware one, for frames shared into it */
static D3DInterop *d3d_own(HxFFmpegPlayer *player, const LUID *luid)
{
	D3DInterop *interop = (D3DInterop *)player->interop;

	if (interop && interop->own && (!luid || (interop->luid.LowPart == luid->LowPart && interop->luid.HighPart == luid->HighPart)))
		return interop;

	d3d_free(interop);
	player->interop = NULL;

	typedef HRESULT(WINAPI * CreateFactory)(REFIID, void **);
	typedef HRESULT(WINAPI * CreateDevice)(IDXGIAdapter *, D3D_DRIVER_TYPE, HMODULE, UINT, const D3D_FEATURE_LEVEL *, UINT, UINT, ID3D11Device **,
		D3D_FEATURE_LEVEL *, ID3D11DeviceContext **);
	HMODULE dxgi = LoadLibraryA("dxgi.dll"), d3d11 = LoadLibraryA("d3d11.dll");
	CreateFactory create_factory = dxgi ? (CreateFactory)(void *)GetProcAddress(dxgi, "CreateDXGIFactory1") : NULL;
	CreateDevice create_device = d3d11 ? (CreateDevice)(void *)GetProcAddress(d3d11, "D3D11CreateDevice") : NULL;
	IDXGIFactory1 *factory = NULL;

	if (!create_factory || !create_device || FAILED(create_factory(__uuidof(IDXGIFactory1), (void **)&factory)))
		return NULL;

	IDXGIAdapter1 *adapter = NULL, *found = NULL;
	DXGI_ADAPTER_DESC1 desc;

	for (UINT i = 0; !found && factory->EnumAdapters1(i, &adapter) != DXGI_ERROR_NOT_FOUND; i++)
	{
		adapter->GetDesc1(&desc);

		if (luid ? desc.AdapterLuid.LowPart == luid->LowPart && desc.AdapterLuid.HighPart == luid->HighPart : !(desc.Flags & DXGI_ADAPTER_FLAG_SOFTWARE))
			found = adapter;
		else
			adapter->Release();
	}

	factory->Release();

	if (!found)
		return NULL;

	ID3D11Device *device = NULL;
	const D3D_FEATURE_LEVEL levels[] = {D3D_FEATURE_LEVEL_11_1};
	const HRESULT result = create_device(found, D3D_DRIVER_TYPE_UNKNOWN, NULL, D3D11_CREATE_DEVICE_VIDEO_SUPPORT | D3D11_CREATE_DEVICE_BGRA_SUPPORT, levels, 1,
		D3D11_SDK_VERSION, &device, NULL, NULL);
	found->Release();

	if (FAILED(result))
		return NULL;

	interop = d3d_create(device);
	device->Release();

	if (!interop)
		return NULL;

	interop->own = 1;
	interop->luid = desc.AdapterLuid;
	player->interop = interop;
	return interop;
}

/* D3D12 (D3D12VA, and VA-API on D3D12): the frame copied on the GPU into a texture shared with the D3D11 device */
typedef struct D3D12Interop
{
	ID3D12Device *device;
	ID3D12CommandQueue *queue;
	ID3D12CommandAllocator *allocator;
	ID3D12GraphicsCommandList *list;
	ID3D12Resource *shared;
	ID3D12Fence *fence;
	HANDLE event;
	UINT64 value;
	ID3D11Device *device11;
	ID3D11Texture2D *texture;
	ID3D11Fence *fence11;
	UINT64 width;
	UINT height;
	DXGI_FORMAT format;
} D3D12Interop;

static void d3d12_free(void *opaque)
{
	D3D12Interop *interop = (D3D12Interop *)opaque;

	/* The last copy finishes before its objects go */
	if (interop->fence && interop->event && interop->fence->GetCompletedValue() < interop->value &&
		SUCCEEDED(interop->fence->SetEventOnCompletion(interop->value, interop->event)))
		WaitForSingleObject(interop->event, 1000);

	INTEROP_RELEASE(interop->fence11);
	INTEROP_RELEASE(interop->texture);
	INTEROP_RELEASE(interop->fence);
	INTEROP_RELEASE(interop->shared);
	INTEROP_RELEASE(interop->list);
	INTEROP_RELEASE(interop->allocator);
	INTEROP_RELEASE(interop->queue);
	INTEROP_RELEASE(interop->device);

	if (interop->event)
		CloseHandle(interop->event);

	av_free(interop);
}

static int d3d12_setup(D3D12Interop *interop, ID3D12Device *device, D3DInterop *d3d, const D3D12_RESOURCE_DESC *source)
{
	interop->device = device;
	device->AddRef();
	interop->device11 = d3d->device;
	interop->width = source->Width;
	interop->height = source->Height;
	interop->format = source->Format;

	D3D12_COMMAND_QUEUE_DESC queue_desc;
	memset(&queue_desc, 0, sizeof(queue_desc));
	queue_desc.Type = D3D12_COMMAND_LIST_TYPE_DIRECT;

	if (FAILED(device->CreateCommandQueue(&queue_desc, __uuidof(ID3D12CommandQueue), (void **)&interop->queue)) ||
		FAILED(device->CreateCommandAllocator(D3D12_COMMAND_LIST_TYPE_DIRECT, __uuidof(ID3D12CommandAllocator), (void **)&interop->allocator)) ||
		FAILED(device->CreateCommandList(0, D3D12_COMMAND_LIST_TYPE_DIRECT, interop->allocator, NULL, __uuidof(ID3D12GraphicsCommandList),
			(void **)&interop->list)) ||
		FAILED(interop->list->Close()))
		return 0;

	D3D12_HEAP_PROPERTIES heap;
	memset(&heap, 0, sizeof(heap));
	heap.Type = D3D12_HEAP_TYPE_DEFAULT;

	D3D12_RESOURCE_DESC desc;
	memset(&desc, 0, sizeof(desc));
	desc.Dimension = D3D12_RESOURCE_DIMENSION_TEXTURE2D;
	desc.Width = source->Width;
	desc.Height = source->Height;
	desc.DepthOrArraySize = 1;
	desc.MipLevels = 1;
	desc.Format = source->Format;
	desc.SampleDesc.Count = 1;

	if (FAILED(device->CreateCommittedResource(&heap, D3D12_HEAP_FLAG_SHARED, &desc, D3D12_RESOURCE_STATE_COMMON, NULL, __uuidof(ID3D12Resource),
			(void **)&interop->shared)) ||
		FAILED(device->CreateFence(0, D3D12_FENCE_FLAG_SHARED, __uuidof(ID3D12Fence), (void **)&interop->fence)) ||
		!(interop->event = CreateEventA(NULL, FALSE, FALSE, NULL)))
		return 0;

	ID3D11Device1 *device1 = NULL;
	ID3D11Device5 *device5 = NULL;
	HANDLE texture = NULL, fence = NULL;
	int opened = SUCCEEDED(device->CreateSharedHandle(interop->shared, NULL, GENERIC_ALL, NULL, &texture)) &&
		SUCCEEDED(device->CreateSharedHandle(interop->fence, NULL, GENERIC_ALL, NULL, &fence)) &&
		SUCCEEDED(d3d->device->QueryInterface(__uuidof(ID3D11Device1), (void **)&device1)) &&
		SUCCEEDED(d3d->device->QueryInterface(__uuidof(ID3D11Device5), (void **)&device5)) &&
		SUCCEEDED(device1->OpenSharedResource1(texture, __uuidof(ID3D11Texture2D), (void **)&interop->texture)) &&
		SUCCEEDED(device5->OpenSharedFence(fence, __uuidof(ID3D11Fence), (void **)&interop->fence11));

	if (texture)
		CloseHandle(texture);

	if (fence)
		CloseHandle(fence);

	INTEROP_RELEASE(device5);
	INTEROP_RELEASE(device1);
	return opened;
}

/* `source`'s subresource `index` (its planes after) once `wait` reaches `value`, copied and drawn into `target` */
static int d3d12_copy(HxFFmpegPlayer *player, const AVFrame *frame, unsigned int target, ID3D12Resource *source, UINT index, ID3D12Fence *wait,
	UINT64 value)
{
	ID3D12Device *device = NULL;

	if (FAILED(source->GetDevice(__uuidof(ID3D12Device), (void **)&device)))
		return 0;

	LUID luid;
	D3D12_RESOURCE_DESC desc;
#ifdef _MSC_VER
	luid = device->GetAdapterLuid();
	desc = source->GetDesc();
#else
	/* MinGW's headers return structures through a pointer */
	device->GetAdapterLuid(&luid);
	source->GetDesc(&desc);
#endif
	D3DInterop *d3d = d3d_own(player, &luid);
	D3D12Interop *interop = (D3D12Interop *)aux_get(player, d3d12_free);

	if (interop && (!d3d || interop->device != device || interop->device11 != d3d->device || interop->width != desc.Width ||
			interop->height != desc.Height || interop->format != desc.Format))
	{
		free_aux(player);
		interop = NULL;
	}

	if (d3d && !interop && (interop = (D3D12Interop *)av_mallocz(sizeof(D3D12Interop))))
	{
		player->aux_interop = interop;
		player->aux_free = d3d12_free;

		if (!d3d12_setup(interop, device, d3d, &desc))
			interop = NULL;
	}

	device->Release();

	if (!d3d || !interop)
		return 0;

	/* The allocator is used again once the last copy is done */
	if (interop->fence->GetCompletedValue() < interop->value)
	{
		if (FAILED(interop->fence->SetEventOnCompletion(interop->value, interop->event)) || WaitForSingleObject(interop->event, 1000) != WAIT_OBJECT_0)
			return 0;
	}

	if (wait && FAILED(interop->queue->Wait(wait, value)))
		return 0;

	if (FAILED(interop->allocator->Reset()) || FAILED(interop->list->Reset(interop->allocator, NULL)))
		return 0;

	D3D12_RESOURCE_BARRIER barrier;
	memset(&barrier, 0, sizeof(barrier));
	barrier.Type = D3D12_RESOURCE_BARRIER_TYPE_TRANSITION;
	barrier.Transition.pResource = interop->shared;
	barrier.Transition.Subresource = D3D12_RESOURCE_BARRIER_ALL_SUBRESOURCES;
	barrier.Transition.StateBefore = D3D12_RESOURCE_STATE_COMMON;
	barrier.Transition.StateAfter = D3D12_RESOURCE_STATE_COPY_DEST;
	interop->list->ResourceBarrier(1, &barrier);

	for (UINT plane = 0; plane < 2; plane++)
	{
		D3D12_TEXTURE_COPY_LOCATION to, from;
		memset(&to, 0, sizeof(to));
		memset(&from, 0, sizeof(from));
		to.pResource = interop->shared;
		to.Type = D3D12_TEXTURE_COPY_TYPE_SUBRESOURCE_INDEX;
		to.SubresourceIndex = plane;
		from.pResource = source;
		from.Type = D3D12_TEXTURE_COPY_TYPE_SUBRESOURCE_INDEX;
		from.SubresourceIndex = index * desc.MipLevels + plane * desc.MipLevels * desc.DepthOrArraySize;
		interop->list->CopyTextureRegion(&to, 0, 0, 0, &from, NULL);
	}

	barrier.Transition.StateBefore = D3D12_RESOURCE_STATE_COPY_DEST;
	barrier.Transition.StateAfter = D3D12_RESOURCE_STATE_COMMON;
	interop->list->ResourceBarrier(1, &barrier);

	if (FAILED(interop->list->Close()))
		return 0;

	ID3D12CommandList *lists[] = {interop->list};
	interop->queue->ExecuteCommandLists(1, lists);

	if (FAILED(interop->queue->Signal(interop->fence, ++interop->value)))
		return 0;

	ID3D11DeviceContext *context = NULL;
	ID3D11DeviceContext4 *context4 = NULL;
	d3d->device->GetImmediateContext(&context);
	const int waited = SUCCEEDED(context->QueryInterface(__uuidof(ID3D11DeviceContext4), (void **)&context4)) &&
		SUCCEEDED(context4->Wait(interop->fence11, interop->value));
	INTEROP_RELEASE(context4);
	INTEROP_RELEASE(context);

	return waited ? d3d_process(player, d3d, interop->texture, 0, frame, target, NULL) : 0;
}

static int d3d12_present(HxFFmpegPlayer *player, const AVFrame *frame, unsigned int target)
{
	const AVD3D12VAFrame *source = (const AVD3D12VAFrame *)frame->data[0];
	return d3d12_copy(player, frame, target, source->texture, (UINT)source->subresource_index, source->sync_ctx.fence, source->sync_ctx.fence_value);
}

/* VA-API on Windows: Microsoft's driver hands out the surface's D3D12 resource */
static int vaapi_present(HxFFmpegPlayer *player, const AVFrame *frame, unsigned int target)
{
	AVHWFramesContext *frames = (AVHWFramesContext *)frame->hw_frames_ctx->data;
	AVVAAPIDeviceContext *device = (AVVAAPIDeviceContext *)frames->device_ctx->hwctx;
	const VASurfaceID surface = (VASurfaceID)(uintptr_t)frame->data[3];
	ID3D12Resource *resource = NULL;

	if (vaSyncSurface(device->display, surface) != VA_STATUS_SUCCESS ||
		vaExportSurfaceHandle(device->display, surface, VA_SURFACE_ATTRIB_MEM_TYPE_D3D12_RESOURCE, VA_EXPORT_SURFACE_READ_ONLY, &resource) !=
			VA_STATUS_SUCCESS ||
		!resource)
		return 0;

	return d3d12_copy(player, frame, target, resource, 0, NULL, 0);
}

/* DXVA2: StretchRect converts the surface into a D3D9 render target GL reads through WGL_NV_DX_interop */
typedef struct Dxva2Interop
{
	ZcGl gl;
	IDirect3DDeviceManager9 *manager;
	IDirect3DDevice9 *device;
	IDirect3DTexture9 *texture;
	IDirect3DSurface9 *surface;
	HANDLE gl_device, gl_object;
	unsigned int gl_texture, framebuffer;
	int width, height;

	HANDLE(WINAPI *DXOpenDevice)(void *);
	BOOL(WINAPI *DXCloseDevice)(HANDLE);
	BOOL(WINAPI *DXSetResourceShareHandle)(void *, HANDLE);
	HANDLE(WINAPI *DXRegisterObject)(HANDLE, void *, unsigned int, unsigned int, unsigned int);
	BOOL(WINAPI *DXUnregisterObject)(HANDLE, HANDLE);
	BOOL(WINAPI *DXLockObjects)(HANDLE, int, HANDLE *);
	BOOL(WINAPI *DXUnlockObjects)(HANDLE, int, HANDLE *);
} Dxva2Interop;

static void dxva2_release(Dxva2Interop *interop)
{
	if (interop->gl_object)
		interop->DXUnregisterObject(interop->gl_device, interop->gl_object);

	if (interop->gl_texture)
		interop->gl.DeleteTextures(1, &interop->gl_texture);

	interop->gl_object = NULL;
	interop->gl_texture = 0;
	INTEROP_RELEASE(interop->surface);
	INTEROP_RELEASE(interop->texture);
}

static void dxva2_free(void *opaque)
{
	Dxva2Interop *interop = (Dxva2Interop *)opaque;
	dxva2_release(interop);

	if (interop->framebuffer)
		interop->gl.DeleteFramebuffers(1, &interop->framebuffer);

	if (interop->gl_device)
		interop->DXCloseDevice(interop->gl_device);

	INTEROP_RELEASE(interop->device);
	av_free(interop);
}

static int dxva2_present(HxFFmpegPlayer *player, const AVFrame *frame, unsigned int target)
{
	AVHWFramesContext *frames = (AVHWFramesContext *)frame->hw_frames_ctx->data;
	AVDXVA2DeviceContext *device = (AVDXVA2DeviceContext *)frames->device_ctx->hwctx;
	Dxva2Interop *interop = (Dxva2Interop *)aux_get(player, dxva2_free);

	if (interop && interop->manager != device->devmgr)
	{
		free_aux(player);
		interop = NULL;
	}

	if (!interop)
	{
		if (!(interop = (Dxva2Interop *)av_mallocz(sizeof(Dxva2Interop))))
			return 0;

		interop->manager = device->devmgr;
		player->aux_interop = interop;
		player->aux_free = dxva2_free;

		if (!zc_gl_load(&interop->gl) || !(*(void **)&interop->DXOpenDevice = gl_function("wglDXOpenDeviceNV")) ||
			!(*(void **)&interop->DXCloseDevice = gl_function("wglDXCloseDeviceNV")) ||
			!(*(void **)&interop->DXSetResourceShareHandle = gl_function("wglDXSetResourceShareHandleNV")) ||
			!(*(void **)&interop->DXRegisterObject = gl_function("wglDXRegisterObjectNV")) ||
			!(*(void **)&interop->DXUnregisterObject = gl_function("wglDXUnregisterObjectNV")) ||
			!(*(void **)&interop->DXLockObjects = gl_function("wglDXLockObjectsNV")) ||
			!(*(void **)&interop->DXUnlockObjects = gl_function("wglDXUnlockObjectsNV")))
			return 0;

		HANDLE handle = NULL;

		if (FAILED(device->devmgr->OpenDeviceHandle(&handle)))
			return 0;

		const HRESULT locked = device->devmgr->LockDevice(handle, &interop->device, TRUE);

		if (SUCCEEDED(locked))
			device->devmgr->UnlockDevice(handle, FALSE);

		device->devmgr->CloseDeviceHandle(handle);

		if (FAILED(locked) || !(interop->gl_device = interop->DXOpenDevice(interop->device)))
			return 0;
	}

	if (!interop->gl_object || interop->width != player->width || interop->height != player->height)
	{
		dxva2_release(interop);
		HANDLE share = NULL;

		if (FAILED(interop->device->CreateTexture((UINT)player->width, (UINT)player->height, 1, D3DUSAGE_RENDERTARGET, D3DFMT_X8R8G8B8,
				D3DPOOL_DEFAULT, &interop->texture, &share)) ||
			FAILED(interop->texture->GetSurfaceLevel(0, &interop->surface)))
			return 0;

		interop->DXSetResourceShareHandle(interop->texture, share);
		zc_gl_textures(&interop->gl, 1, &interop->gl_texture, NULL, NULL, NULL);

		if (!(interop->gl_object = interop->DXRegisterObject(interop->gl_device, interop->texture, interop->gl_texture, ZC_TEXTURE_2D, 0)))
			return 0;

		interop->width = player->width;
		interop->height = player->height;
	}

	RECT source = {0, 0, frame->width, frame->height};

	if (FAILED(interop->device->StretchRect((IDirect3DSurface9 *)frame->data[3], &source, interop->surface, NULL, D3DTEXF_LINEAR)) ||
		!interop->DXLockObjects(interop->gl_device, 1, &interop->gl_object))
		return 0;

	const int copied = zc_gl_copy(&interop->gl, &interop->framebuffer, interop->gl_texture, target, player->width, player->height);
	interop->DXUnlockObjects(interop->gl_device, 1, &interop->gl_object);
	return copied;
}

/* Quick Sync: its surfaces are D3D11 (or DXVA2) ones underneath */
static int qsv_present(HxFFmpegPlayer *player, const AVFrame *frame, unsigned int target)
{
	AVFrame *mapped = av_frame_alloc();
	int result = 0;

	if (!mapped)
		return 0;

	mapped->format = AV_PIX_FMT_D3D11;

	if (av_hwframe_map(mapped, frame, AV_HWFRAME_MAP_READ) >= 0)
		result = d3d_present(player, mapped, target);
	else
	{
		av_frame_unref(mapped);
		mapped->format = AV_PIX_FMT_DXVA2_VLD;

		if (av_hwframe_map(mapped, frame, AV_HWFRAME_MAP_READ) >= 0)
			result = dxva2_present(player, mapped, target);
	}

	av_frame_free(&mapped);
	return result;
}
#endif

static int keeps_frame(const AVFrame *frame)
{
#ifdef _WIN32
	return frame->format == AV_PIX_FMT_D3D11 || frame->format == AV_PIX_FMT_D3D12 || frame->format == AV_PIX_FMT_DXVA2_VLD ||
		frame->format == AV_PIX_FMT_QSV || frame->format == AV_PIX_FMT_CUDA || frame->format == AV_PIX_FMT_VAAPI;
#elif defined(__linux__) && !defined(__ANDROID__)
	return frame->format == AV_PIX_FMT_VAAPI || frame->format == AV_PIX_FMT_DRM_PRIME || frame->format == AV_PIX_FMT_VULKAN
		|| frame->format == AV_PIX_FMT_QSV || frame->format == AV_PIX_FMT_CUDA || frame->format == AV_PIX_FMT_VDPAU;
#elif defined(__APPLE__)
	return frame->format == AV_PIX_FMT_VIDEOTOOLBOX;
#elif defined(__ANDROID__)
	return frame->format == AV_PIX_FMT_MEDIACODEC;
#else
	(void)frame;
	return 0;
#endif
}

static void free_interop(HxFFmpegPlayer *player)
{
#if defined(_WIN32) || (defined(__linux__) && !defined(__ANDROID__))
	free_aux(player);
#endif
#ifdef _WIN32
	d3d_free((D3DInterop *)player->interop);
#elif defined(__linux__) && !defined(__ANDROID__)
	va_free((VaInterop *)player->interop);
#elif defined(__APPLE__)
	apple_free((AppleInterop *)player->interop);
#elif defined(__ANDROID__)
	android_free((AndroidInterop *)player->interop);
#endif
	player->interop = NULL;
}
