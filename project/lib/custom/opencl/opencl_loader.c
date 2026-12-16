/* hxffmpeg: OpenCL.dll or libOpenCL.so, opened at run time; a call fails as the library would without a platform */
#define CL_TARGET_OPENCL_VERSION 300
#define CL_USE_DEPRECATED_OPENCL_1_2_APIS
/* The real names here */
#define HXFFMPEG_OPENCL_H
#include <stddef.h>
#ifdef _WIN32
#include <windows.h>
#else
#include <dlfcn.h>
#endif
#include <CL/cl.h>
#include <CL/cl_ext.h>

static void *symbol(const char *name)
{
#ifdef _WIN32
	static HMODULE library;
	static int tried;

	if (!tried)
	{
		tried = 1;
		library = LoadLibraryExA("OpenCL.dll", NULL, LOAD_LIBRARY_SEARCH_SYSTEM32);
	}

	return library ? (void *)GetProcAddress(library, name) : NULL;
#else
	static void *library;
	static int tried;
	static const char *const names[] = {"libOpenCL.so.1", "libOpenCL.so", "/vendor/lib64/libOpenCL.so", "/vendor/lib/libOpenCL.so", "/system/vendor/lib64/libOpenCL.so", "/system/vendor/lib/libOpenCL.so"};

	for (size_t i = 0; !tried && !library && i < sizeof(names) / sizeof(*names); i++)
		library = dlopen(names[i], RTLD_NOW | RTLD_LOCAL);

	tried = 1;
	return library ? dlsym(library, name) : NULL;
#endif
}

cl_int CL_API_CALL hxffmpeg_clBuildProgram(cl_program program, cl_uint num_devices, const cl_device_id *device_list, const char *options, void (CL_CALLBACK *pfn_notify)(cl_program, void *), void *user_data)
{
	static cl_int (CL_API_CALL *function)(cl_program, cl_uint, const cl_device_id *, const char *, void (CL_CALLBACK *)(cl_program, void *), void *);

	if (!function && !(function = (cl_int (CL_API_CALL *)(cl_program, cl_uint, const cl_device_id *, const char *, void (CL_CALLBACK *)(cl_program, void *), void *))symbol("clBuildProgram")))
		return CL_INVALID_OPERATION;

	return function(program, num_devices, device_list, options, pfn_notify, user_data);
}

cl_mem CL_API_CALL hxffmpeg_clCreateBuffer(cl_context context, cl_mem_flags flags, size_t size, void *host_ptr, cl_int *errcode_ret)
{
	static cl_mem (CL_API_CALL *function)(cl_context, cl_mem_flags, size_t, void *, cl_int *);

	if (!function && !(function = (cl_mem (CL_API_CALL *)(cl_context, cl_mem_flags, size_t, void *, cl_int *))symbol("clCreateBuffer")))
	{
		if (errcode_ret)
			*errcode_ret = CL_INVALID_OPERATION;

		return NULL;
	}

	return function(context, flags, size, host_ptr, errcode_ret);
}

cl_command_queue CL_API_CALL hxffmpeg_clCreateCommandQueue(cl_context context, cl_device_id device, cl_command_queue_properties properties, cl_int *errcode_ret)
{
	static cl_command_queue (CL_API_CALL *function)(cl_context, cl_device_id, cl_command_queue_properties, cl_int *);

	if (!function && !(function = (cl_command_queue (CL_API_CALL *)(cl_context, cl_device_id, cl_command_queue_properties, cl_int *))symbol("clCreateCommandQueue")))
	{
		if (errcode_ret)
			*errcode_ret = CL_INVALID_OPERATION;

		return NULL;
	}

	return function(context, device, properties, errcode_ret);
}

cl_command_queue CL_API_CALL hxffmpeg_clCreateCommandQueueWithProperties(cl_context context, cl_device_id device, const cl_queue_properties *properties, cl_int *errcode_ret)
{
	static cl_command_queue (CL_API_CALL *function)(cl_context, cl_device_id, const cl_queue_properties *, cl_int *);

	if (!function && !(function = (cl_command_queue (CL_API_CALL *)(cl_context, cl_device_id, const cl_queue_properties *, cl_int *))symbol("clCreateCommandQueueWithProperties")))
	{
		if (errcode_ret)
			*errcode_ret = CL_INVALID_OPERATION;

		return NULL;
	}

	return function(context, device, properties, errcode_ret);
}

cl_context CL_API_CALL hxffmpeg_clCreateContext(const cl_context_properties *properties, cl_uint num_devices, const cl_device_id *devices, void (CL_CALLBACK *pfn_notify)(const char *, const void *, size_t, void *), void *user_data, cl_int *errcode_ret)
{
	static cl_context (CL_API_CALL *function)(const cl_context_properties *, cl_uint, const cl_device_id *, void (CL_CALLBACK *)(const char *, const void *, size_t, void *), void *, cl_int *);

	if (!function && !(function = (cl_context (CL_API_CALL *)(const cl_context_properties *, cl_uint, const cl_device_id *, void (CL_CALLBACK *)(const char *, const void *, size_t, void *), void *, cl_int *))symbol("clCreateContext")))
	{
		if (errcode_ret)
			*errcode_ret = CL_INVALID_OPERATION;

		return NULL;
	}

	return function(properties, num_devices, devices, pfn_notify, user_data, errcode_ret);
}

cl_mem CL_API_CALL hxffmpeg_clCreateImage(cl_context context, cl_mem_flags flags, const cl_image_format *image_format, const cl_image_desc *image_desc, void *host_ptr, cl_int *errcode_ret)
{
	static cl_mem (CL_API_CALL *function)(cl_context, cl_mem_flags, const cl_image_format *, const cl_image_desc *, void *, cl_int *);

	if (!function && !(function = (cl_mem (CL_API_CALL *)(cl_context, cl_mem_flags, const cl_image_format *, const cl_image_desc *, void *, cl_int *))symbol("clCreateImage")))
	{
		if (errcode_ret)
			*errcode_ret = CL_INVALID_OPERATION;

		return NULL;
	}

	return function(context, flags, image_format, image_desc, host_ptr, errcode_ret);
}

cl_kernel CL_API_CALL hxffmpeg_clCreateKernel(cl_program program, const char *kernel_name, cl_int *errcode_ret)
{
	static cl_kernel (CL_API_CALL *function)(cl_program, const char *, cl_int *);

	if (!function && !(function = (cl_kernel (CL_API_CALL *)(cl_program, const char *, cl_int *))symbol("clCreateKernel")))
	{
		if (errcode_ret)
			*errcode_ret = CL_INVALID_OPERATION;

		return NULL;
	}

	return function(program, kernel_name, errcode_ret);
}

cl_program CL_API_CALL hxffmpeg_clCreateProgramWithSource(cl_context context, cl_uint count, const char **strings, const size_t *lengths, cl_int *errcode_ret)
{
	static cl_program (CL_API_CALL *function)(cl_context, cl_uint, const char **, const size_t *, cl_int *);

	if (!function && !(function = (cl_program (CL_API_CALL *)(cl_context, cl_uint, const char **, const size_t *, cl_int *))symbol("clCreateProgramWithSource")))
	{
		if (errcode_ret)
			*errcode_ret = CL_INVALID_OPERATION;

		return NULL;
	}

	return function(context, count, strings, lengths, errcode_ret);
}

cl_mem CL_API_CALL hxffmpeg_clCreateSubBuffer(cl_mem buffer, cl_mem_flags flags, cl_buffer_create_type buffer_create_type, const void *buffer_create_info, cl_int *errcode_ret)
{
	static cl_mem (CL_API_CALL *function)(cl_mem, cl_mem_flags, cl_buffer_create_type, const void *, cl_int *);

	if (!function && !(function = (cl_mem (CL_API_CALL *)(cl_mem, cl_mem_flags, cl_buffer_create_type, const void *, cl_int *))symbol("clCreateSubBuffer")))
	{
		if (errcode_ret)
			*errcode_ret = CL_INVALID_OPERATION;

		return NULL;
	}

	return function(buffer, flags, buffer_create_type, buffer_create_info, errcode_ret);
}

cl_int CL_API_CALL hxffmpeg_clEnqueueCopyImage(cl_command_queue command_queue, cl_mem src_image, cl_mem dst_image, const size_t *src_origin, const size_t *dst_origin, const size_t *region, cl_uint num_events_in_wait_list, const cl_event *event_wait_list, cl_event *event)
{
	static cl_int (CL_API_CALL *function)(cl_command_queue, cl_mem, cl_mem, const size_t *, const size_t *, const size_t *, cl_uint, const cl_event *, cl_event *);

	if (!function && !(function = (cl_int (CL_API_CALL *)(cl_command_queue, cl_mem, cl_mem, const size_t *, const size_t *, const size_t *, cl_uint, const cl_event *, cl_event *))symbol("clEnqueueCopyImage")))
		return CL_INVALID_OPERATION;

	return function(command_queue, src_image, dst_image, src_origin, dst_origin, region, num_events_in_wait_list, event_wait_list, event);
}

cl_int CL_API_CALL hxffmpeg_clEnqueueFillBuffer(cl_command_queue command_queue, cl_mem buffer, const void *pattern, size_t pattern_size, size_t offset, size_t size, cl_uint num_events_in_wait_list, const cl_event *event_wait_list, cl_event *event)
{
	static cl_int (CL_API_CALL *function)(cl_command_queue, cl_mem, const void *, size_t, size_t, size_t, cl_uint, const cl_event *, cl_event *);

	if (!function && !(function = (cl_int (CL_API_CALL *)(cl_command_queue, cl_mem, const void *, size_t, size_t, size_t, cl_uint, const cl_event *, cl_event *))symbol("clEnqueueFillBuffer")))
		return CL_INVALID_OPERATION;

	return function(command_queue, buffer, pattern, pattern_size, offset, size, num_events_in_wait_list, event_wait_list, event);
}

void * CL_API_CALL hxffmpeg_clEnqueueMapBuffer(cl_command_queue command_queue, cl_mem buffer, cl_bool blocking_map, cl_map_flags map_flags, size_t offset, size_t size, cl_uint num_events_in_wait_list, const cl_event *event_wait_list, cl_event *event, cl_int *errcode_ret)
{
	static void * (CL_API_CALL *function)(cl_command_queue, cl_mem, cl_bool, cl_map_flags, size_t, size_t, cl_uint, const cl_event *, cl_event *, cl_int *);

	if (!function && !(function = (void * (CL_API_CALL *)(cl_command_queue, cl_mem, cl_bool, cl_map_flags, size_t, size_t, cl_uint, const cl_event *, cl_event *, cl_int *))symbol("clEnqueueMapBuffer")))
	{
		if (errcode_ret)
			*errcode_ret = CL_INVALID_OPERATION;

		return NULL;
	}

	return function(command_queue, buffer, blocking_map, map_flags, offset, size, num_events_in_wait_list, event_wait_list, event, errcode_ret);
}

void * CL_API_CALL hxffmpeg_clEnqueueMapImage(cl_command_queue command_queue, cl_mem image, cl_bool blocking_map, cl_map_flags map_flags, const size_t *origin, const size_t *region, size_t *image_row_pitch, size_t *image_slice_pitch, cl_uint num_events_in_wait_list, const cl_event *event_wait_list, cl_event *event, cl_int *errcode_ret)
{
	static void * (CL_API_CALL *function)(cl_command_queue, cl_mem, cl_bool, cl_map_flags, const size_t *, const size_t *, size_t *, size_t *, cl_uint, const cl_event *, cl_event *, cl_int *);

	if (!function && !(function = (void * (CL_API_CALL *)(cl_command_queue, cl_mem, cl_bool, cl_map_flags, const size_t *, const size_t *, size_t *, size_t *, cl_uint, const cl_event *, cl_event *, cl_int *))symbol("clEnqueueMapImage")))
	{
		if (errcode_ret)
			*errcode_ret = CL_INVALID_OPERATION;

		return NULL;
	}

	return function(command_queue, image, blocking_map, map_flags, origin, region, image_row_pitch, image_slice_pitch, num_events_in_wait_list, event_wait_list, event, errcode_ret);
}

cl_int CL_API_CALL hxffmpeg_clEnqueueNDRangeKernel(cl_command_queue command_queue, cl_kernel kernel, cl_uint work_dim, const size_t *global_work_offset, const size_t *global_work_size, const size_t *local_work_size, cl_uint num_events_in_wait_list, const cl_event *event_wait_list, cl_event *event)
{
	static cl_int (CL_API_CALL *function)(cl_command_queue, cl_kernel, cl_uint, const size_t *, const size_t *, const size_t *, cl_uint, const cl_event *, cl_event *);

	if (!function && !(function = (cl_int (CL_API_CALL *)(cl_command_queue, cl_kernel, cl_uint, const size_t *, const size_t *, const size_t *, cl_uint, const cl_event *, cl_event *))symbol("clEnqueueNDRangeKernel")))
		return CL_INVALID_OPERATION;

	return function(command_queue, kernel, work_dim, global_work_offset, global_work_size, local_work_size, num_events_in_wait_list, event_wait_list, event);
}

cl_int CL_API_CALL hxffmpeg_clEnqueueReadBuffer(cl_command_queue command_queue, cl_mem buffer, cl_bool blocking_read, size_t offset, size_t size, void *ptr, cl_uint num_events_in_wait_list, const cl_event *event_wait_list, cl_event *event)
{
	static cl_int (CL_API_CALL *function)(cl_command_queue, cl_mem, cl_bool, size_t, size_t, void *, cl_uint, const cl_event *, cl_event *);

	if (!function && !(function = (cl_int (CL_API_CALL *)(cl_command_queue, cl_mem, cl_bool, size_t, size_t, void *, cl_uint, const cl_event *, cl_event *))symbol("clEnqueueReadBuffer")))
		return CL_INVALID_OPERATION;

	return function(command_queue, buffer, blocking_read, offset, size, ptr, num_events_in_wait_list, event_wait_list, event);
}

cl_int CL_API_CALL hxffmpeg_clEnqueueReadImage(cl_command_queue command_queue, cl_mem image, cl_bool blocking_read, const size_t *origin, const size_t *region, size_t row_pitch, size_t slice_pitch, void *ptr, cl_uint num_events_in_wait_list, const cl_event *event_wait_list, cl_event *event)
{
	static cl_int (CL_API_CALL *function)(cl_command_queue, cl_mem, cl_bool, const size_t *, const size_t *, size_t, size_t, void *, cl_uint, const cl_event *, cl_event *);

	if (!function && !(function = (cl_int (CL_API_CALL *)(cl_command_queue, cl_mem, cl_bool, const size_t *, const size_t *, size_t, size_t, void *, cl_uint, const cl_event *, cl_event *))symbol("clEnqueueReadImage")))
		return CL_INVALID_OPERATION;

	return function(command_queue, image, blocking_read, origin, region, row_pitch, slice_pitch, ptr, num_events_in_wait_list, event_wait_list, event);
}

cl_int CL_API_CALL hxffmpeg_clEnqueueUnmapMemObject(cl_command_queue command_queue, cl_mem memobj, void *mapped_ptr, cl_uint num_events_in_wait_list, const cl_event *event_wait_list, cl_event *event)
{
	static cl_int (CL_API_CALL *function)(cl_command_queue, cl_mem, void *, cl_uint, const cl_event *, cl_event *);

	if (!function && !(function = (cl_int (CL_API_CALL *)(cl_command_queue, cl_mem, void *, cl_uint, const cl_event *, cl_event *))symbol("clEnqueueUnmapMemObject")))
		return CL_INVALID_OPERATION;

	return function(command_queue, memobj, mapped_ptr, num_events_in_wait_list, event_wait_list, event);
}

cl_int CL_API_CALL hxffmpeg_clEnqueueWriteBuffer(cl_command_queue command_queue, cl_mem buffer, cl_bool blocking_write, size_t offset, size_t size, const void *ptr, cl_uint num_events_in_wait_list, const cl_event *event_wait_list, cl_event *event)
{
	static cl_int (CL_API_CALL *function)(cl_command_queue, cl_mem, cl_bool, size_t, size_t, const void *, cl_uint, const cl_event *, cl_event *);

	if (!function && !(function = (cl_int (CL_API_CALL *)(cl_command_queue, cl_mem, cl_bool, size_t, size_t, const void *, cl_uint, const cl_event *, cl_event *))symbol("clEnqueueWriteBuffer")))
		return CL_INVALID_OPERATION;

	return function(command_queue, buffer, blocking_write, offset, size, ptr, num_events_in_wait_list, event_wait_list, event);
}

cl_int CL_API_CALL hxffmpeg_clEnqueueWriteImage(cl_command_queue command_queue, cl_mem image, cl_bool blocking_write, const size_t *origin, const size_t *region, size_t input_row_pitch, size_t input_slice_pitch, const void *ptr, cl_uint num_events_in_wait_list, const cl_event *event_wait_list, cl_event *event)
{
	static cl_int (CL_API_CALL *function)(cl_command_queue, cl_mem, cl_bool, const size_t *, const size_t *, size_t, size_t, const void *, cl_uint, const cl_event *, cl_event *);

	if (!function && !(function = (cl_int (CL_API_CALL *)(cl_command_queue, cl_mem, cl_bool, const size_t *, const size_t *, size_t, size_t, const void *, cl_uint, const cl_event *, cl_event *))symbol("clEnqueueWriteImage")))
		return CL_INVALID_OPERATION;

	return function(command_queue, image, blocking_write, origin, region, input_row_pitch, input_slice_pitch, ptr, num_events_in_wait_list, event_wait_list, event);
}

cl_int CL_API_CALL hxffmpeg_clFinish(cl_command_queue command_queue)
{
	static cl_int (CL_API_CALL *function)(cl_command_queue);

	if (!function && !(function = (cl_int (CL_API_CALL *)(cl_command_queue))symbol("clFinish")))
		return CL_INVALID_OPERATION;

	return function(command_queue);
}

cl_int CL_API_CALL hxffmpeg_clFlush(cl_command_queue command_queue)
{
	static cl_int (CL_API_CALL *function)(cl_command_queue);

	if (!function && !(function = (cl_int (CL_API_CALL *)(cl_command_queue))symbol("clFlush")))
		return CL_INVALID_OPERATION;

	return function(command_queue);
}

cl_int CL_API_CALL hxffmpeg_clGetContextInfo(cl_context context, cl_context_info param_name, size_t param_value_size, void *param_value, size_t *param_value_size_ret)
{
	static cl_int (CL_API_CALL *function)(cl_context, cl_context_info, size_t, void *, size_t *);

	if (!function && !(function = (cl_int (CL_API_CALL *)(cl_context, cl_context_info, size_t, void *, size_t *))symbol("clGetContextInfo")))
		return CL_INVALID_OPERATION;

	return function(context, param_name, param_value_size, param_value, param_value_size_ret);
}

cl_int CL_API_CALL hxffmpeg_clGetDeviceIDs(cl_platform_id platform, cl_device_type device_type, cl_uint num_entries, cl_device_id *devices, cl_uint *num_devices)
{
	static cl_int (CL_API_CALL *function)(cl_platform_id, cl_device_type, cl_uint, cl_device_id *, cl_uint *);

	if (!function && !(function = (cl_int (CL_API_CALL *)(cl_platform_id, cl_device_type, cl_uint, cl_device_id *, cl_uint *))symbol("clGetDeviceIDs")))
		return CL_INVALID_OPERATION;

	return function(platform, device_type, num_entries, devices, num_devices);
}

cl_int CL_API_CALL hxffmpeg_clGetDeviceInfo(cl_device_id device, cl_device_info param_name, size_t param_value_size, void *param_value, size_t *param_value_size_ret)
{
	static cl_int (CL_API_CALL *function)(cl_device_id, cl_device_info, size_t, void *, size_t *);

	if (!function && !(function = (cl_int (CL_API_CALL *)(cl_device_id, cl_device_info, size_t, void *, size_t *))symbol("clGetDeviceInfo")))
		return CL_INVALID_OPERATION;

	return function(device, param_name, param_value_size, param_value, param_value_size_ret);
}

cl_int CL_API_CALL hxffmpeg_clGetEventProfilingInfo(cl_event event, cl_profiling_info param_name, size_t param_value_size, void *param_value, size_t *param_value_size_ret)
{
	static cl_int (CL_API_CALL *function)(cl_event, cl_profiling_info, size_t, void *, size_t *);

	if (!function && !(function = (cl_int (CL_API_CALL *)(cl_event, cl_profiling_info, size_t, void *, size_t *))symbol("clGetEventProfilingInfo")))
		return CL_INVALID_OPERATION;

	return function(event, param_name, param_value_size, param_value, param_value_size_ret);
}

void * CL_API_CALL hxffmpeg_clGetExtensionFunctionAddressForPlatform(cl_platform_id platform, const char *func_name)
{
	static void * (CL_API_CALL *function)(cl_platform_id, const char *);

	if (!function && !(function = (void * (CL_API_CALL *)(cl_platform_id, const char *))symbol("clGetExtensionFunctionAddressForPlatform")))
		return NULL;

	return function(platform, func_name);
}

cl_int CL_API_CALL hxffmpeg_clGetImageInfo(cl_mem image, cl_image_info param_name, size_t param_value_size, void *param_value, size_t *param_value_size_ret)
{
	static cl_int (CL_API_CALL *function)(cl_mem, cl_image_info, size_t, void *, size_t *);

	if (!function && !(function = (cl_int (CL_API_CALL *)(cl_mem, cl_image_info, size_t, void *, size_t *))symbol("clGetImageInfo")))
		return CL_INVALID_OPERATION;

	return function(image, param_name, param_value_size, param_value, param_value_size_ret);
}

cl_int CL_API_CALL hxffmpeg_clGetMemObjectInfo(cl_mem memobj, cl_mem_info param_name, size_t param_value_size, void *param_value, size_t *param_value_size_ret)
{
	static cl_int (CL_API_CALL *function)(cl_mem, cl_mem_info, size_t, void *, size_t *);

	if (!function && !(function = (cl_int (CL_API_CALL *)(cl_mem, cl_mem_info, size_t, void *, size_t *))symbol("clGetMemObjectInfo")))
		return CL_INVALID_OPERATION;

	return function(memobj, param_name, param_value_size, param_value, param_value_size_ret);
}

cl_int CL_API_CALL hxffmpeg_clGetPlatformIDs(cl_uint num_entries, cl_platform_id *platforms, cl_uint *num_platforms)
{
	static cl_int (CL_API_CALL *function)(cl_uint, cl_platform_id *, cl_uint *);

	if (!function && !(function = (cl_int (CL_API_CALL *)(cl_uint, cl_platform_id *, cl_uint *))symbol("clGetPlatformIDs")))
		return CL_PLATFORM_NOT_FOUND_KHR;

	return function(num_entries, platforms, num_platforms);
}

cl_int CL_API_CALL hxffmpeg_clGetPlatformInfo(cl_platform_id platform, cl_platform_info param_name, size_t param_value_size, void *param_value, size_t *param_value_size_ret)
{
	static cl_int (CL_API_CALL *function)(cl_platform_id, cl_platform_info, size_t, void *, size_t *);

	if (!function && !(function = (cl_int (CL_API_CALL *)(cl_platform_id, cl_platform_info, size_t, void *, size_t *))symbol("clGetPlatformInfo")))
		return CL_INVALID_OPERATION;

	return function(platform, param_name, param_value_size, param_value, param_value_size_ret);
}

cl_int CL_API_CALL hxffmpeg_clGetProgramBuildInfo(cl_program program, cl_device_id device, cl_program_build_info param_name, size_t param_value_size, void *param_value, size_t *param_value_size_ret)
{
	static cl_int (CL_API_CALL *function)(cl_program, cl_device_id, cl_program_build_info, size_t, void *, size_t *);

	if (!function && !(function = (cl_int (CL_API_CALL *)(cl_program, cl_device_id, cl_program_build_info, size_t, void *, size_t *))symbol("clGetProgramBuildInfo")))
		return CL_INVALID_OPERATION;

	return function(program, device, param_name, param_value_size, param_value, param_value_size_ret);
}

cl_int CL_API_CALL hxffmpeg_clGetSupportedImageFormats(cl_context context, cl_mem_flags flags, cl_mem_object_type image_type, cl_uint num_entries, cl_image_format *image_formats, cl_uint *num_image_formats)
{
	static cl_int (CL_API_CALL *function)(cl_context, cl_mem_flags, cl_mem_object_type, cl_uint, cl_image_format *, cl_uint *);

	if (!function && !(function = (cl_int (CL_API_CALL *)(cl_context, cl_mem_flags, cl_mem_object_type, cl_uint, cl_image_format *, cl_uint *))symbol("clGetSupportedImageFormats")))
		return CL_INVALID_OPERATION;

	return function(context, flags, image_type, num_entries, image_formats, num_image_formats);
}

cl_mem CL_API_CALL hxffmpeg_clImportMemoryARM(cl_context context, cl_mem_flags flags, const cl_import_properties_arm *properties, void *memory, size_t size, cl_int *errcode_ret)
{
	static cl_mem (CL_API_CALL *function)(cl_context, cl_mem_flags, const cl_import_properties_arm *, void *, size_t, cl_int *);

	if (!function && !(function = (cl_mem (CL_API_CALL *)(cl_context, cl_mem_flags, const cl_import_properties_arm *, void *, size_t, cl_int *))symbol("clImportMemoryARM")))
	{
		if (errcode_ret)
			*errcode_ret = CL_INVALID_OPERATION;

		return NULL;
	}

	return function(context, flags, properties, memory, size, errcode_ret);
}

cl_int CL_API_CALL hxffmpeg_clReleaseCommandQueue(cl_command_queue command_queue)
{
	static cl_int (CL_API_CALL *function)(cl_command_queue);

	if (!function && !(function = (cl_int (CL_API_CALL *)(cl_command_queue))symbol("clReleaseCommandQueue")))
		return CL_INVALID_OPERATION;

	return function(command_queue);
}

cl_int CL_API_CALL hxffmpeg_clReleaseContext(cl_context context)
{
	static cl_int (CL_API_CALL *function)(cl_context);

	if (!function && !(function = (cl_int (CL_API_CALL *)(cl_context))symbol("clReleaseContext")))
		return CL_INVALID_OPERATION;

	return function(context);
}

cl_int CL_API_CALL hxffmpeg_clReleaseEvent(cl_event event)
{
	static cl_int (CL_API_CALL *function)(cl_event);

	if (!function && !(function = (cl_int (CL_API_CALL *)(cl_event))symbol("clReleaseEvent")))
		return CL_INVALID_OPERATION;

	return function(event);
}

cl_int CL_API_CALL hxffmpeg_clReleaseKernel(cl_kernel kernel)
{
	static cl_int (CL_API_CALL *function)(cl_kernel);

	if (!function && !(function = (cl_int (CL_API_CALL *)(cl_kernel))symbol("clReleaseKernel")))
		return CL_INVALID_OPERATION;

	return function(kernel);
}

cl_int CL_API_CALL hxffmpeg_clReleaseMemObject(cl_mem memobj)
{
	static cl_int (CL_API_CALL *function)(cl_mem);

	if (!function && !(function = (cl_int (CL_API_CALL *)(cl_mem))symbol("clReleaseMemObject")))
		return CL_INVALID_OPERATION;

	return function(memobj);
}

cl_int CL_API_CALL hxffmpeg_clReleaseProgram(cl_program program)
{
	static cl_int (CL_API_CALL *function)(cl_program);

	if (!function && !(function = (cl_int (CL_API_CALL *)(cl_program))symbol("clReleaseProgram")))
		return CL_INVALID_OPERATION;

	return function(program);
}

cl_int CL_API_CALL hxffmpeg_clRetainCommandQueue(cl_command_queue command_queue)
{
	static cl_int (CL_API_CALL *function)(cl_command_queue);

	if (!function && !(function = (cl_int (CL_API_CALL *)(cl_command_queue))symbol("clRetainCommandQueue")))
		return CL_INVALID_OPERATION;

	return function(command_queue);
}

cl_int CL_API_CALL hxffmpeg_clSetKernelArg(cl_kernel kernel, cl_uint arg_index, size_t arg_size, const void *arg_value)
{
	static cl_int (CL_API_CALL *function)(cl_kernel, cl_uint, size_t, const void *);

	if (!function && !(function = (cl_int (CL_API_CALL *)(cl_kernel, cl_uint, size_t, const void *))symbol("clSetKernelArg")))
		return CL_INVALID_OPERATION;

	return function(kernel, arg_index, arg_size, arg_value);
}

cl_int CL_API_CALL hxffmpeg_clWaitForEvents(cl_uint num_events, const cl_event *event_list)
{
	static cl_int (CL_API_CALL *function)(cl_uint, const cl_event *);

	if (!function && !(function = (cl_int (CL_API_CALL *)(cl_uint, const cl_event *))symbol("clWaitForEvents")))
		return CL_INVALID_OPERATION;

	return function(num_events, event_list);
}
