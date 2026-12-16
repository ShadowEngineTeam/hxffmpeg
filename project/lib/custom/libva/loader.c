#ifdef _WIN32
#include <windows.h>
#include <va/va_win32.h>
#else
#include <dlfcn.h>
#include <va/va_drm.h>
#endif
#include <va/va_str.h>
#include <va/va_vpp.h>

/* Index 1 is the display library: libva-drm on Linux, va_win32 on Windows */
static void *symbol(int display, const char *name)
{
#ifdef _WIN32
	static HMODULE libraries[2];
	static const char *const names[2] = {"va.dll", "va_win32.dll"};

	if (!libraries[display])
		libraries[display] = LoadLibraryA(names[display]);

	return libraries[display] ? (void *)GetProcAddress(libraries[display], name) : NULL;
#else
	static void *libraries[2];
	static const char *const names[2] = {"libva.so.2", "libva-drm.so.2"};

	if (!libraries[display])
		libraries[display] = dlopen(names[display], RTLD_NOW | RTLD_LOCAL);

	return libraries[display] ? dlsym(libraries[display], name) : NULL;
#endif
}

VAStatus hxffmpeg_vaAcquireBufferHandle(VADisplay dpy, VABufferID buf_id, VABufferInfo *buf_info)
{
	static VAStatus (*function)(VADisplay dpy, VABufferID buf_id, VABufferInfo *buf_info);

	if (!function && !(function = (VAStatus (*)(VADisplay dpy, VABufferID buf_id, VABufferInfo *buf_info))symbol(0, "vaAcquireBufferHandle")))
		return VA_STATUS_ERROR_OPERATION_FAILED;

	return function(dpy, buf_id, buf_info);
}

VAStatus hxffmpeg_vaBeginPicture(VADisplay dpy, VAContextID context, VASurfaceID render_target)
{
	static VAStatus (*function)(VADisplay dpy, VAContextID context, VASurfaceID render_target);

	if (!function && !(function = (VAStatus (*)(VADisplay dpy, VAContextID context, VASurfaceID render_target))symbol(0, "vaBeginPicture")))
		return VA_STATUS_ERROR_OPERATION_FAILED;

	return function(dpy, context, render_target);
}

VAStatus hxffmpeg_vaCreateBuffer(VADisplay dpy, VAContextID context, VABufferType type, unsigned int size, unsigned int num_elements, void *data, VABufferID *buf_id)
{
	static VAStatus (*function)(VADisplay dpy, VAContextID context, VABufferType type, unsigned int size, unsigned int num_elements, void *data, VABufferID *buf_id);

	if (!function && !(function = (VAStatus (*)(VADisplay dpy, VAContextID context, VABufferType type, unsigned int size, unsigned int num_elements, void *data, VABufferID *buf_id))symbol(0, "vaCreateBuffer")))
		return VA_STATUS_ERROR_OPERATION_FAILED;

	return function(dpy, context, type, size, num_elements, data, buf_id);
}

VAStatus hxffmpeg_vaCreateConfig(VADisplay dpy, VAProfile profile, VAEntrypoint entrypoint, VAConfigAttrib *attrib_list, int num_attribs, VAConfigID *config_id)
{
	static VAStatus (*function)(VADisplay dpy, VAProfile profile, VAEntrypoint entrypoint, VAConfigAttrib *attrib_list, int num_attribs, VAConfigID *config_id);

	if (!function && !(function = (VAStatus (*)(VADisplay dpy, VAProfile profile, VAEntrypoint entrypoint, VAConfigAttrib *attrib_list, int num_attribs, VAConfigID *config_id))symbol(0, "vaCreateConfig")))
		return VA_STATUS_ERROR_OPERATION_FAILED;

	return function(dpy, profile, entrypoint, attrib_list, num_attribs, config_id);
}

VAStatus hxffmpeg_vaCreateContext(VADisplay dpy, VAConfigID config_id, int picture_width, int picture_height, int flag, VASurfaceID *render_targets, int num_render_targets, VAContextID *context)
{
	static VAStatus (*function)(VADisplay dpy, VAConfigID config_id, int picture_width, int picture_height, int flag, VASurfaceID *render_targets, int num_render_targets, VAContextID *context);

	if (!function && !(function = (VAStatus (*)(VADisplay dpy, VAConfigID config_id, int picture_width, int picture_height, int flag, VASurfaceID *render_targets, int num_render_targets, VAContextID *context))symbol(0, "vaCreateContext")))
		return VA_STATUS_ERROR_OPERATION_FAILED;

	return function(dpy, config_id, picture_width, picture_height, flag, render_targets, num_render_targets, context);
}

VAStatus hxffmpeg_vaCreateImage(VADisplay dpy, VAImageFormat *format, int width, int height, VAImage *image)
{
	static VAStatus (*function)(VADisplay dpy, VAImageFormat *format, int width, int height, VAImage *image);

	if (!function && !(function = (VAStatus (*)(VADisplay dpy, VAImageFormat *format, int width, int height, VAImage *image))symbol(0, "vaCreateImage")))
		return VA_STATUS_ERROR_OPERATION_FAILED;

	return function(dpy, format, width, height, image);
}

VAStatus hxffmpeg_vaCreateSurfaces(VADisplay dpy, unsigned int format, unsigned int width, unsigned int height, VASurfaceID *surfaces, unsigned int num_surfaces, VASurfaceAttrib *attrib_list, unsigned int num_attribs)
{
	static VAStatus (*function)(VADisplay dpy, unsigned int format, unsigned int width, unsigned int height, VASurfaceID *surfaces, unsigned int num_surfaces, VASurfaceAttrib *attrib_list, unsigned int num_attribs);

	if (!function && !(function = (VAStatus (*)(VADisplay dpy, unsigned int format, unsigned int width, unsigned int height, VASurfaceID *surfaces, unsigned int num_surfaces, VASurfaceAttrib *attrib_list, unsigned int num_attribs))symbol(0, "vaCreateSurfaces")))
		return VA_STATUS_ERROR_OPERATION_FAILED;

	return function(dpy, format, width, height, surfaces, num_surfaces, attrib_list, num_attribs);
}

VAStatus hxffmpeg_vaDeriveImage(VADisplay dpy, VASurfaceID surface, VAImage *image)
{
	static VAStatus (*function)(VADisplay dpy, VASurfaceID surface, VAImage *image);

	if (!function && !(function = (VAStatus (*)(VADisplay dpy, VASurfaceID surface, VAImage *image))symbol(0, "vaDeriveImage")))
		return VA_STATUS_ERROR_OPERATION_FAILED;

	return function(dpy, surface, image);
}

VAStatus hxffmpeg_vaDestroyBuffer(VADisplay dpy, VABufferID buffer_id)
{
	static VAStatus (*function)(VADisplay dpy, VABufferID buffer_id);

	if (!function && !(function = (VAStatus (*)(VADisplay dpy, VABufferID buffer_id))symbol(0, "vaDestroyBuffer")))
		return VA_STATUS_ERROR_OPERATION_FAILED;

	return function(dpy, buffer_id);
}

VAStatus hxffmpeg_vaDestroyConfig(VADisplay dpy, VAConfigID config_id)
{
	static VAStatus (*function)(VADisplay dpy, VAConfigID config_id);

	if (!function && !(function = (VAStatus (*)(VADisplay dpy, VAConfigID config_id))symbol(0, "vaDestroyConfig")))
		return VA_STATUS_ERROR_OPERATION_FAILED;

	return function(dpy, config_id);
}

VAStatus hxffmpeg_vaDestroyContext(VADisplay dpy, VAContextID context)
{
	static VAStatus (*function)(VADisplay dpy, VAContextID context);

	if (!function && !(function = (VAStatus (*)(VADisplay dpy, VAContextID context))symbol(0, "vaDestroyContext")))
		return VA_STATUS_ERROR_OPERATION_FAILED;

	return function(dpy, context);
}

VAStatus hxffmpeg_vaDestroyImage(VADisplay dpy, VAImageID image)
{
	static VAStatus (*function)(VADisplay dpy, VAImageID image);

	if (!function && !(function = (VAStatus (*)(VADisplay dpy, VAImageID image))symbol(0, "vaDestroyImage")))
		return VA_STATUS_ERROR_OPERATION_FAILED;

	return function(dpy, image);
}

VAStatus hxffmpeg_vaDestroySurfaces(VADisplay dpy, VASurfaceID *surfaces, int num_surfaces)
{
	static VAStatus (*function)(VADisplay dpy, VASurfaceID *surfaces, int num_surfaces);

	if (!function && !(function = (VAStatus (*)(VADisplay dpy, VASurfaceID *surfaces, int num_surfaces))symbol(0, "vaDestroySurfaces")))
		return VA_STATUS_ERROR_OPERATION_FAILED;

	return function(dpy, surfaces, num_surfaces);
}

VAStatus hxffmpeg_vaEndPicture(VADisplay dpy, VAContextID context)
{
	static VAStatus (*function)(VADisplay dpy, VAContextID context);

	if (!function && !(function = (VAStatus (*)(VADisplay dpy, VAContextID context))symbol(0, "vaEndPicture")))
		return VA_STATUS_ERROR_OPERATION_FAILED;

	return function(dpy, context);
}

const char * hxffmpeg_vaEntrypointStr(VAEntrypoint entrypoint)
{
	static const char * (*function)(VAEntrypoint entrypoint);

	if (!function && !(function = (const char * (*)(VAEntrypoint entrypoint))symbol(0, "vaEntrypointStr")))
		return 0;

	return function(entrypoint);
}

const char * hxffmpeg_vaErrorStr(VAStatus error_status)
{
	static const char * (*function)(VAStatus error_status);

	if (!function && !(function = (const char * (*)(VAStatus error_status))symbol(0, "vaErrorStr")))
		return 0;

	return function(error_status);
}

VAStatus hxffmpeg_vaExportSurfaceHandle(VADisplay dpy, VASurfaceID surface_id, uint32_t mem_type, uint32_t flags, void *descriptor)
{
	static VAStatus (*function)(VADisplay dpy, VASurfaceID surface_id, uint32_t mem_type, uint32_t flags, void *descriptor);

	if (!function && !(function = (VAStatus (*)(VADisplay dpy, VASurfaceID surface_id, uint32_t mem_type, uint32_t flags, void *descriptor))symbol(0, "vaExportSurfaceHandle")))
		return VA_STATUS_ERROR_OPERATION_FAILED;

	return function(dpy, surface_id, mem_type, flags, descriptor);
}

VAStatus hxffmpeg_vaGetConfigAttributes(VADisplay dpy, VAProfile profile, VAEntrypoint entrypoint, VAConfigAttrib *attrib_list, int num_attribs)
{
	static VAStatus (*function)(VADisplay dpy, VAProfile profile, VAEntrypoint entrypoint, VAConfigAttrib *attrib_list, int num_attribs);

	if (!function && !(function = (VAStatus (*)(VADisplay dpy, VAProfile profile, VAEntrypoint entrypoint, VAConfigAttrib *attrib_list, int num_attribs))symbol(0, "vaGetConfigAttributes")))
		return VA_STATUS_ERROR_OPERATION_FAILED;

	return function(dpy, profile, entrypoint, attrib_list, num_attribs);
}

VAStatus hxffmpeg_vaGetDisplayAttributes(VADisplay dpy, VADisplayAttribute *attr_list, int num_attributes)
{
	static VAStatus (*function)(VADisplay dpy, VADisplayAttribute *attr_list, int num_attributes);

	if (!function && !(function = (VAStatus (*)(VADisplay dpy, VADisplayAttribute *attr_list, int num_attributes))symbol(0, "vaGetDisplayAttributes")))
		return VA_STATUS_ERROR_OPERATION_FAILED;

	return function(dpy, attr_list, num_attributes);
}

#ifdef _WIN32
VADisplay hxffmpeg_vaGetDisplayWin32(const LUID *adapter_luid)
{
	static VADisplay (*function)(const LUID *adapter_luid);

	if (!function && !(function = (VADisplay (*)(const LUID *adapter_luid))symbol(1, "vaGetDisplayWin32")))
		return NULL;

	return function(adapter_luid);
}
#else
VADisplay hxffmpeg_vaGetDisplayDRM(int fd)
{
	static VADisplay (*function)(int fd);

	if (!function && !(function = (VADisplay (*)(int fd))symbol(1, "vaGetDisplayDRM")))
		return 0;

	return function(fd);
}
#endif

VAStatus hxffmpeg_vaGetImage(VADisplay dpy, VASurfaceID surface, int x, int y, unsigned int width, unsigned int height, VAImageID image)
{
	static VAStatus (*function)(VADisplay dpy, VASurfaceID surface, int x, int y, unsigned int width, unsigned int height, VAImageID image);

	if (!function && !(function = (VAStatus (*)(VADisplay dpy, VASurfaceID surface, int x, int y, unsigned int width, unsigned int height, VAImageID image))symbol(0, "vaGetImage")))
		return VA_STATUS_ERROR_OPERATION_FAILED;

	return function(dpy, surface, x, y, width, height, image);
}

VAStatus hxffmpeg_vaInitialize(VADisplay dpy, int *major_version, int *minor_version)
{
	static VAStatus (*function)(VADisplay dpy, int *major_version, int *minor_version);

	if (!function && !(function = (VAStatus (*)(VADisplay dpy, int *major_version, int *minor_version))symbol(0, "vaInitialize")))
		return VA_STATUS_ERROR_OPERATION_FAILED;

	return function(dpy, major_version, minor_version);
}

VAStatus hxffmpeg_vaMapBuffer(VADisplay dpy, VABufferID buf_id, void **pbuf)
{
	static VAStatus (*function)(VADisplay dpy, VABufferID buf_id, void **pbuf);

	if (!function && !(function = (VAStatus (*)(VADisplay dpy, VABufferID buf_id, void **pbuf))symbol(0, "vaMapBuffer")))
		return VA_STATUS_ERROR_OPERATION_FAILED;

	return function(dpy, buf_id, pbuf);
}

VAStatus hxffmpeg_vaMapBuffer2(VADisplay dpy, VABufferID buf_id, void **pbuf, uint32_t flags)
{
	static VAStatus (*function)(VADisplay dpy, VABufferID buf_id, void **pbuf, uint32_t flags);

	if (!function && !(function = (VAStatus (*)(VADisplay dpy, VABufferID buf_id, void **pbuf, uint32_t flags))symbol(0, "vaMapBuffer2")))
		return VA_STATUS_ERROR_OPERATION_FAILED;

	return function(dpy, buf_id, pbuf, flags);
}

int hxffmpeg_vaMaxNumEntrypoints(VADisplay dpy)
{
	static int (*function)(VADisplay dpy);

	if (!function && !(function = (int (*)(VADisplay dpy))symbol(0, "vaMaxNumEntrypoints")))
		return 0;

	return function(dpy);
}

int hxffmpeg_vaMaxNumImageFormats(VADisplay dpy)
{
	static int (*function)(VADisplay dpy);

	if (!function && !(function = (int (*)(VADisplay dpy))symbol(0, "vaMaxNumImageFormats")))
		return 0;

	return function(dpy);
}

int hxffmpeg_vaMaxNumProfiles(VADisplay dpy)
{
	static int (*function)(VADisplay dpy);

	if (!function && !(function = (int (*)(VADisplay dpy))symbol(0, "vaMaxNumProfiles")))
		return 0;

	return function(dpy);
}

const char * hxffmpeg_vaProfileStr(VAProfile profile)
{
	static const char * (*function)(VAProfile profile);

	if (!function && !(function = (const char * (*)(VAProfile profile))symbol(0, "vaProfileStr")))
		return 0;

	return function(profile);
}

VAStatus hxffmpeg_vaPutImage(VADisplay dpy, VASurfaceID surface, VAImageID image, int src_x, int src_y, unsigned int src_width, unsigned int src_height, int dest_x, int dest_y, unsigned int dest_width, unsigned int dest_height)
{
	static VAStatus (*function)(VADisplay dpy, VASurfaceID surface, VAImageID image, int src_x, int src_y, unsigned int src_width, unsigned int src_height, int dest_x, int dest_y, unsigned int dest_width, unsigned int dest_height);

	if (!function && !(function = (VAStatus (*)(VADisplay dpy, VASurfaceID surface, VAImageID image, int src_x, int src_y, unsigned int src_width, unsigned int src_height, int dest_x, int dest_y, unsigned int dest_width, unsigned int dest_height))symbol(0, "vaPutImage")))
		return VA_STATUS_ERROR_OPERATION_FAILED;

	return function(dpy, surface, image, src_x, src_y, src_width, src_height, dest_x, dest_y, dest_width, dest_height);
}

VAStatus hxffmpeg_vaQueryConfigEntrypoints(VADisplay dpy, VAProfile profile, VAEntrypoint *entrypoint_list, int *num_entrypoints)
{
	static VAStatus (*function)(VADisplay dpy, VAProfile profile, VAEntrypoint *entrypoint_list, int *num_entrypoints);

	if (!function && !(function = (VAStatus (*)(VADisplay dpy, VAProfile profile, VAEntrypoint *entrypoint_list, int *num_entrypoints))symbol(0, "vaQueryConfigEntrypoints")))
		return VA_STATUS_ERROR_OPERATION_FAILED;

	return function(dpy, profile, entrypoint_list, num_entrypoints);
}

VAStatus hxffmpeg_vaQueryConfigProfiles(VADisplay dpy, VAProfile *profile_list, int *num_profiles)
{
	static VAStatus (*function)(VADisplay dpy, VAProfile *profile_list, int *num_profiles);

	if (!function && !(function = (VAStatus (*)(VADisplay dpy, VAProfile *profile_list, int *num_profiles))symbol(0, "vaQueryConfigProfiles")))
		return VA_STATUS_ERROR_OPERATION_FAILED;

	return function(dpy, profile_list, num_profiles);
}

VAStatus hxffmpeg_vaQueryImageFormats(VADisplay dpy, VAImageFormat *format_list, int *num_formats)
{
	static VAStatus (*function)(VADisplay dpy, VAImageFormat *format_list, int *num_formats);

	if (!function && !(function = (VAStatus (*)(VADisplay dpy, VAImageFormat *format_list, int *num_formats))symbol(0, "vaQueryImageFormats")))
		return VA_STATUS_ERROR_OPERATION_FAILED;

	return function(dpy, format_list, num_formats);
}

VAStatus hxffmpeg_vaQuerySurfaceAttributes(VADisplay dpy, VAConfigID config, VASurfaceAttrib *attrib_list, unsigned int *num_attribs)
{
	static VAStatus (*function)(VADisplay dpy, VAConfigID config, VASurfaceAttrib *attrib_list, unsigned int *num_attribs);

	if (!function && !(function = (VAStatus (*)(VADisplay dpy, VAConfigID config, VASurfaceAttrib *attrib_list, unsigned int *num_attribs))symbol(0, "vaQuerySurfaceAttributes")))
		return VA_STATUS_ERROR_OPERATION_FAILED;

	return function(dpy, config, attrib_list, num_attribs);
}

VAStatus hxffmpeg_vaQueryVideoProcFilterCaps(VADisplay dpy, VAContextID context, VAProcFilterType type, void *filter_caps, unsigned int *num_filter_caps)
{
	static VAStatus (*function)(VADisplay dpy, VAContextID context, VAProcFilterType type, void *filter_caps, unsigned int *num_filter_caps);

	if (!function && !(function = (VAStatus (*)(VADisplay dpy, VAContextID context, VAProcFilterType type, void *filter_caps, unsigned int *num_filter_caps))symbol(0, "vaQueryVideoProcFilterCaps")))
		return VA_STATUS_ERROR_OPERATION_FAILED;

	return function(dpy, context, type, filter_caps, num_filter_caps);
}

VAStatus hxffmpeg_vaQueryVideoProcPipelineCaps(VADisplay dpy, VAContextID context, VABufferID *filters, unsigned int num_filters, VAProcPipelineCaps *pipeline_caps)
{
	static VAStatus (*function)(VADisplay dpy, VAContextID context, VABufferID *filters, unsigned int num_filters, VAProcPipelineCaps *pipeline_caps);

	if (!function && !(function = (VAStatus (*)(VADisplay dpy, VAContextID context, VABufferID *filters, unsigned int num_filters, VAProcPipelineCaps *pipeline_caps))symbol(0, "vaQueryVideoProcPipelineCaps")))
		return VA_STATUS_ERROR_OPERATION_FAILED;

	return function(dpy, context, filters, num_filters, pipeline_caps);
}

int hxffmpeg_vaDisplayIsValid(VADisplay dpy)
{
	static int (*function)(VADisplay dpy);

	if (!function && !(function = (int (*)(VADisplay dpy))symbol(0, "vaDisplayIsValid")))
		return 0;

	return function(dpy);
}

const char * hxffmpeg_vaQueryVendorString(VADisplay dpy)
{
	static const char * (*function)(VADisplay dpy);

	if (!function && !(function = (const char * (*)(VADisplay dpy))symbol(0, "vaQueryVendorString")))
		return 0;

	return function(dpy);
}

VAStatus hxffmpeg_vaReleaseBufferHandle(VADisplay dpy, VABufferID buf_id)
{
	static VAStatus (*function)(VADisplay dpy, VABufferID buf_id);

	if (!function && !(function = (VAStatus (*)(VADisplay dpy, VABufferID buf_id))symbol(0, "vaReleaseBufferHandle")))
		return VA_STATUS_ERROR_OPERATION_FAILED;

	return function(dpy, buf_id);
}

VAStatus hxffmpeg_vaRenderPicture(VADisplay dpy, VAContextID context, VABufferID *buffers, int num_buffers)
{
	static VAStatus (*function)(VADisplay dpy, VAContextID context, VABufferID *buffers, int num_buffers);

	if (!function && !(function = (VAStatus (*)(VADisplay dpy, VAContextID context, VABufferID *buffers, int num_buffers))symbol(0, "vaRenderPicture")))
		return VA_STATUS_ERROR_OPERATION_FAILED;

	return function(dpy, context, buffers, num_buffers);
}

VAStatus hxffmpeg_vaSetDriverName(VADisplay dpy, char *driver_name)
{
	static VAStatus (*function)(VADisplay dpy, char *driver_name);

	if (!function && !(function = (VAStatus (*)(VADisplay dpy, char *driver_name))symbol(0, "vaSetDriverName")))
		return VA_STATUS_ERROR_OPERATION_FAILED;

	return function(dpy, driver_name);
}

VAMessageCallback hxffmpeg_vaSetErrorCallback(VADisplay dpy, VAMessageCallback callback, void *user_context)
{
	static VAMessageCallback (*function)(VADisplay dpy, VAMessageCallback callback, void *user_context);

	if (!function && !(function = (VAMessageCallback (*)(VADisplay dpy, VAMessageCallback callback, void *user_context))symbol(0, "vaSetErrorCallback")))
		return 0;

	return function(dpy, callback, user_context);
}

VAMessageCallback hxffmpeg_vaSetInfoCallback(VADisplay dpy, VAMessageCallback callback, void *user_context)
{
	static VAMessageCallback (*function)(VADisplay dpy, VAMessageCallback callback, void *user_context);

	if (!function && !(function = (VAMessageCallback (*)(VADisplay dpy, VAMessageCallback callback, void *user_context))symbol(0, "vaSetInfoCallback")))
		return 0;

	return function(dpy, callback, user_context);
}

VAStatus hxffmpeg_vaSyncBuffer(VADisplay dpy, VABufferID buf_id, uint64_t timeout_ns)
{
	static VAStatus (*function)(VADisplay dpy, VABufferID buf_id, uint64_t timeout_ns);

	if (!function && !(function = (VAStatus (*)(VADisplay dpy, VABufferID buf_id, uint64_t timeout_ns))symbol(0, "vaSyncBuffer")))
		return VA_STATUS_ERROR_OPERATION_FAILED;

	return function(dpy, buf_id, timeout_ns);
}

VAStatus hxffmpeg_vaSyncSurface(VADisplay dpy, VASurfaceID render_target)
{
	static VAStatus (*function)(VADisplay dpy, VASurfaceID render_target);

	if (!function && !(function = (VAStatus (*)(VADisplay dpy, VASurfaceID render_target))symbol(0, "vaSyncSurface")))
		return VA_STATUS_ERROR_OPERATION_FAILED;

	return function(dpy, render_target);
}

VAStatus hxffmpeg_vaTerminate(VADisplay dpy)
{
	static VAStatus (*function)(VADisplay dpy);

	if (!function && !(function = (VAStatus (*)(VADisplay dpy))symbol(0, "vaTerminate")))
		return VA_STATUS_ERROR_OPERATION_FAILED;

	return function(dpy);
}

VAStatus hxffmpeg_vaUnmapBuffer(VADisplay dpy, VABufferID buf_id)
{
	static VAStatus (*function)(VADisplay dpy, VABufferID buf_id);

	if (!function && !(function = (VAStatus (*)(VADisplay dpy, VABufferID buf_id))symbol(0, "vaUnmapBuffer")))
		return VA_STATUS_ERROR_OPERATION_FAILED;

	return function(dpy, buf_id);
}
