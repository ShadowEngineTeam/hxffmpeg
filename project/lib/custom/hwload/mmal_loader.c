/* hxffmpeg: libmmal_core.so, libmmal_util.so, libmmal_vc_client.so, libbcm_host.so, opened at run time; a call fails as the library would when it is missing */
#include <dlfcn.h>
#include <stddef.h>
#include "hxffmpeg_hwload.h"
#include <bcm_host.h>
#include <interface/mmal/mmal.h>
#include <interface/mmal/util/mmal_util.h>
#include <interface/mmal/util/mmal_util_params.h>
#include <interface/mmal/util/mmal_default_components.h>
#include <interface/mmal/vc/mmal_vc_api.h>

static void *symbol(const char *name)
{
	static void *libraries[8];
	static const char *const names[8] = {"libmmal_core.so", "libmmal_util.so", "libmmal_vc_client.so", "libbcm_host.so", "/opt/vc/lib/libmmal_core.so", "/opt/vc/lib/libmmal_util.so", "/opt/vc/lib/libmmal_vc_client.so", "/opt/vc/lib/libbcm_host.so"};

	for (int i = 0; i < 8; i++)
	{
		if (!libraries[i])
			libraries[i] = dlopen(names[i], RTLD_NOW | RTLD_LOCAL);

		void *found = libraries[i] ? dlsym(libraries[i], name) : NULL;

		if (found)
			return found;
	}

	return NULL;
}

void hxffmpeg_bcm_host_init(void)
{
	static void (*function)(void);

	if (!function && !(function = (void (*)(void))symbol("bcm_host_init")))
		return;

	function();
}

void hxffmpeg_mmal_buffer_header_acquire(MMAL_BUFFER_HEADER_T *header)
{
	static void (*function)(MMAL_BUFFER_HEADER_T *);

	if (!function && !(function = (void (*)(MMAL_BUFFER_HEADER_T *))symbol("mmal_buffer_header_acquire")))
		return;

	function(header);
}

void hxffmpeg_mmal_buffer_header_release(MMAL_BUFFER_HEADER_T *header)
{
	static void (*function)(MMAL_BUFFER_HEADER_T *);

	if (!function && !(function = (void (*)(MMAL_BUFFER_HEADER_T *))symbol("mmal_buffer_header_release")))
		return;

	function(header);
}

void hxffmpeg_mmal_buffer_header_reset(MMAL_BUFFER_HEADER_T *header)
{
	static void (*function)(MMAL_BUFFER_HEADER_T *);

	if (!function && !(function = (void (*)(MMAL_BUFFER_HEADER_T *))symbol("mmal_buffer_header_reset")))
		return;

	function(header);
}

MMAL_STATUS_T hxffmpeg_mmal_component_create(const char *name, MMAL_COMPONENT_T **component)
{
	static MMAL_STATUS_T (*function)(const char *, MMAL_COMPONENT_T **);

	if (!function && !(function = (MMAL_STATUS_T (*)(const char *, MMAL_COMPONENT_T **))symbol("mmal_component_create")))
		return MMAL_ENOSYS;

	return function(name, component);
}

MMAL_STATUS_T hxffmpeg_mmal_component_destroy(MMAL_COMPONENT_T *component)
{
	static MMAL_STATUS_T (*function)(MMAL_COMPONENT_T *);

	if (!function && !(function = (MMAL_STATUS_T (*)(MMAL_COMPONENT_T *))symbol("mmal_component_destroy")))
		return MMAL_ENOSYS;

	return function(component);
}

MMAL_STATUS_T hxffmpeg_mmal_component_enable(MMAL_COMPONENT_T *component)
{
	static MMAL_STATUS_T (*function)(MMAL_COMPONENT_T *);

	if (!function && !(function = (MMAL_STATUS_T (*)(MMAL_COMPONENT_T *))symbol("mmal_component_enable")))
		return MMAL_ENOSYS;

	return function(component);
}

MMAL_EVENT_FORMAT_CHANGED_T *hxffmpeg_mmal_event_format_changed_get(MMAL_BUFFER_HEADER_T *buffer)
{
	static MMAL_EVENT_FORMAT_CHANGED_T * (*function)(MMAL_BUFFER_HEADER_T *);

	if (!function && !(function = (MMAL_EVENT_FORMAT_CHANGED_T * (*)(MMAL_BUFFER_HEADER_T *))symbol("mmal_event_format_changed_get")))
		return NULL;

	return function(buffer);
}

void hxffmpeg_mmal_format_copy(MMAL_ES_FORMAT_T *format_dest, MMAL_ES_FORMAT_T *format_src)
{
	static void (*function)(MMAL_ES_FORMAT_T *, MMAL_ES_FORMAT_T *);

	if (!function && !(function = (void (*)(MMAL_ES_FORMAT_T *, MMAL_ES_FORMAT_T *))symbol("mmal_format_copy")))
		return;

	function(format_dest, format_src);
}

MMAL_POOL_T *hxffmpeg_mmal_pool_create(unsigned int headers, uint32_t payload_size)
{
	static MMAL_POOL_T * (*function)(unsigned int, uint32_t);

	if (!function && !(function = (MMAL_POOL_T * (*)(unsigned int, uint32_t))symbol("mmal_pool_create")))
		return NULL;

	return function(headers, payload_size);
}

void hxffmpeg_mmal_pool_destroy(MMAL_POOL_T *pool)
{
	static void (*function)(MMAL_POOL_T *);

	if (!function && !(function = (void (*)(MMAL_POOL_T *))symbol("mmal_pool_destroy")))
		return;

	function(pool);
}

MMAL_STATUS_T hxffmpeg_mmal_port_disable(MMAL_PORT_T *port)
{
	static MMAL_STATUS_T (*function)(MMAL_PORT_T *);

	if (!function && !(function = (MMAL_STATUS_T (*)(MMAL_PORT_T *))symbol("mmal_port_disable")))
		return MMAL_ENOSYS;

	return function(port);
}

MMAL_STATUS_T hxffmpeg_mmal_port_enable(MMAL_PORT_T *port, MMAL_PORT_BH_CB_T cb)
{
	static MMAL_STATUS_T (*function)(MMAL_PORT_T *, MMAL_PORT_BH_CB_T);

	if (!function && !(function = (MMAL_STATUS_T (*)(MMAL_PORT_T *, MMAL_PORT_BH_CB_T))symbol("mmal_port_enable")))
		return MMAL_ENOSYS;

	return function(port, cb);
}

MMAL_STATUS_T hxffmpeg_mmal_port_flush(MMAL_PORT_T *port)
{
	static MMAL_STATUS_T (*function)(MMAL_PORT_T *);

	if (!function && !(function = (MMAL_STATUS_T (*)(MMAL_PORT_T *))symbol("mmal_port_flush")))
		return MMAL_ENOSYS;

	return function(port);
}

MMAL_STATUS_T hxffmpeg_mmal_port_format_commit(MMAL_PORT_T *port)
{
	static MMAL_STATUS_T (*function)(MMAL_PORT_T *);

	if (!function && !(function = (MMAL_STATUS_T (*)(MMAL_PORT_T *))symbol("mmal_port_format_commit")))
		return MMAL_ENOSYS;

	return function(port);
}

MMAL_STATUS_T hxffmpeg_mmal_port_parameter_get(MMAL_PORT_T *port, MMAL_PARAMETER_HEADER_T *param)
{
	static MMAL_STATUS_T (*function)(MMAL_PORT_T *, MMAL_PARAMETER_HEADER_T *);

	if (!function && !(function = (MMAL_STATUS_T (*)(MMAL_PORT_T *, MMAL_PARAMETER_HEADER_T *))symbol("mmal_port_parameter_get")))
		return MMAL_ENOSYS;

	return function(port, param);
}

MMAL_STATUS_T hxffmpeg_mmal_port_parameter_set_boolean(MMAL_PORT_T *port, uint32_t id, MMAL_BOOL_T value)
{
	static MMAL_STATUS_T (*function)(MMAL_PORT_T *, uint32_t, MMAL_BOOL_T);

	if (!function && !(function = (MMAL_STATUS_T (*)(MMAL_PORT_T *, uint32_t, MMAL_BOOL_T))symbol("mmal_port_parameter_set_boolean")))
		return MMAL_ENOSYS;

	return function(port, id, value);
}

MMAL_STATUS_T hxffmpeg_mmal_port_parameter_set_uint32(MMAL_PORT_T *port, uint32_t id, uint32_t value)
{
	static MMAL_STATUS_T (*function)(MMAL_PORT_T *, uint32_t, uint32_t);

	if (!function && !(function = (MMAL_STATUS_T (*)(MMAL_PORT_T *, uint32_t, uint32_t))symbol("mmal_port_parameter_set_uint32")))
		return MMAL_ENOSYS;

	return function(port, id, value);
}

MMAL_STATUS_T hxffmpeg_mmal_port_send_buffer(MMAL_PORT_T *port, MMAL_BUFFER_HEADER_T *buffer)
{
	static MMAL_STATUS_T (*function)(MMAL_PORT_T *, MMAL_BUFFER_HEADER_T *);

	if (!function && !(function = (MMAL_STATUS_T (*)(MMAL_PORT_T *, MMAL_BUFFER_HEADER_T *))symbol("mmal_port_send_buffer")))
		return MMAL_ENOSYS;

	return function(port, buffer);
}

MMAL_QUEUE_T *hxffmpeg_mmal_queue_create(void)
{
	static MMAL_QUEUE_T * (*function)(void);

	if (!function && !(function = (MMAL_QUEUE_T * (*)(void))symbol("mmal_queue_create")))
		return NULL;

	return function();
}

void hxffmpeg_mmal_queue_destroy(MMAL_QUEUE_T *queue)
{
	static void (*function)(MMAL_QUEUE_T *);

	if (!function && !(function = (void (*)(MMAL_QUEUE_T *))symbol("mmal_queue_destroy")))
		return;

	function(queue);
}

MMAL_BUFFER_HEADER_T *hxffmpeg_mmal_queue_get(MMAL_QUEUE_T *queue)
{
	static MMAL_BUFFER_HEADER_T * (*function)(MMAL_QUEUE_T *);

	if (!function && !(function = (MMAL_BUFFER_HEADER_T * (*)(MMAL_QUEUE_T *))symbol("mmal_queue_get")))
		return NULL;

	return function(queue);
}

void hxffmpeg_mmal_queue_put(MMAL_QUEUE_T *queue, MMAL_BUFFER_HEADER_T *buffer)
{
	static void (*function)(MMAL_QUEUE_T *, MMAL_BUFFER_HEADER_T *);

	if (!function && !(function = (void (*)(MMAL_QUEUE_T *, MMAL_BUFFER_HEADER_T *))symbol("mmal_queue_put")))
		return;

	function(queue, buffer);
}

MMAL_BUFFER_HEADER_T *hxffmpeg_mmal_queue_timedwait(MMAL_QUEUE_T *queue, VCOS_UNSIGNED timeout)
{
	static MMAL_BUFFER_HEADER_T * (*function)(MMAL_QUEUE_T *, VCOS_UNSIGNED);

	if (!function && !(function = (MMAL_BUFFER_HEADER_T * (*)(MMAL_QUEUE_T *, VCOS_UNSIGNED))symbol("mmal_queue_timedwait")))
		return NULL;

	return function(queue, timeout);
}

void hxffmpeg_mmal_vc_deinit(void)
{
	static void (*function)(void);

	if (!function && !(function = (void (*)(void))symbol("mmal_vc_deinit")))
		return;

	function();
}

MMAL_STATUS_T hxffmpeg_mmal_vc_init(void)
{
	static MMAL_STATUS_T (*function)(void);

	if (!function && !(function = (MMAL_STATUS_T (*)(void))symbol("mmal_vc_init")))
		return MMAL_ENOSYS;

	return function();
}
