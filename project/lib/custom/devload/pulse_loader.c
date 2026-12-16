/* hxffmpeg: libpulse.so.0, opened at run time; a call fails as the library would when it is missing */
#include <dlfcn.h>
#include <errno.h>
#include <stddef.h>
#include <stdarg.h>
#include "hxffmpeg_devload.h"
#include <pulse/pulseaudio.h>

static void *symbol(const char *name)
{
	static void *libraries[1];
	static const char *const names[1] = {"libpulse.so.0"};

	for (int i = 0; i < 1; i++)
	{
		if (!libraries[i])
			libraries[i] = dlopen(names[i], RTLD_NOW | RTLD_LOCAL);

		void *found = libraries[i] ? dlsym(libraries[i], name) : NULL;

		if (found)
			return found;
	}

	return NULL;
}

pa_channel_map *hxffmpeg_pa_channel_map_init_extend(pa_channel_map *m, unsigned int channels, pa_channel_map_def_t def)
{
	static pa_channel_map * (*function)(pa_channel_map *, unsigned int, pa_channel_map_def_t);

	if (!function && !(function = (pa_channel_map * (*)(pa_channel_map *, unsigned int, pa_channel_map_def_t))symbol("pa_channel_map_init_extend")))
		return NULL;

	return function(m, channels, def);
}

int hxffmpeg_pa_channel_map_valid(const pa_channel_map *map)
{
	static int (*function)(const pa_channel_map *);

	if (!function && !(function = (int (*)(const pa_channel_map *))symbol("pa_channel_map_valid")))
		return -1;

	return function(map);
}

int hxffmpeg_pa_context_connect(pa_context *c, const char *server, pa_context_flags_t flags, const pa_spawn_api *api)
{
	static int (*function)(pa_context *, const char *, pa_context_flags_t, const pa_spawn_api *);

	if (!function && !(function = (int (*)(pa_context *, const char *, pa_context_flags_t, const pa_spawn_api *))symbol("pa_context_connect")))
		return -1;

	return function(c, server, flags, api);
}

void hxffmpeg_pa_context_disconnect(pa_context *c)
{
	static void (*function)(pa_context *);

	if (!function && !(function = (void (*)(pa_context *))symbol("pa_context_disconnect")))
		return;

	function(c);
}

int hxffmpeg_pa_context_errno(const pa_context *c)
{
	static int (*function)(const pa_context *);

	if (!function && !(function = (int (*)(const pa_context *))symbol("pa_context_errno")))
		return -1;

	return function(c);
}

pa_operation *hxffmpeg_pa_context_get_server_info(pa_context *c, pa_server_info_cb_t cb, void *userdata)
{
	static pa_operation * (*function)(pa_context *, pa_server_info_cb_t, void *);

	if (!function && !(function = (pa_operation * (*)(pa_context *, pa_server_info_cb_t, void *))symbol("pa_context_get_server_info")))
		return NULL;

	return function(c, cb, userdata);
}

pa_operation *hxffmpeg_pa_context_get_sink_info_by_name(pa_context *c, const char *name, pa_sink_info_cb_t cb, void *userdata)
{
	static pa_operation * (*function)(pa_context *, const char *, pa_sink_info_cb_t, void *);

	if (!function && !(function = (pa_operation * (*)(pa_context *, const char *, pa_sink_info_cb_t, void *))symbol("pa_context_get_sink_info_by_name")))
		return NULL;

	return function(c, name, cb, userdata);
}

pa_operation *hxffmpeg_pa_context_get_sink_info_list(pa_context *c, pa_sink_info_cb_t cb, void *userdata)
{
	static pa_operation * (*function)(pa_context *, pa_sink_info_cb_t, void *);

	if (!function && !(function = (pa_operation * (*)(pa_context *, pa_sink_info_cb_t, void *))symbol("pa_context_get_sink_info_list")))
		return NULL;

	return function(c, cb, userdata);
}

pa_operation *hxffmpeg_pa_context_get_sink_input_info(pa_context *c, uint32_t idx, pa_sink_input_info_cb_t cb, void *userdata)
{
	static pa_operation * (*function)(pa_context *, uint32_t, pa_sink_input_info_cb_t, void *);

	if (!function && !(function = (pa_operation * (*)(pa_context *, uint32_t, pa_sink_input_info_cb_t, void *))symbol("pa_context_get_sink_input_info")))
		return NULL;

	return function(c, idx, cb, userdata);
}

pa_operation *hxffmpeg_pa_context_get_source_info_list(pa_context *c, pa_source_info_cb_t cb, void *userdata)
{
	static pa_operation * (*function)(pa_context *, pa_source_info_cb_t, void *);

	if (!function && !(function = (pa_operation * (*)(pa_context *, pa_source_info_cb_t, void *))symbol("pa_context_get_source_info_list")))
		return NULL;

	return function(c, cb, userdata);
}

pa_context_state_t hxffmpeg_pa_context_get_state(const pa_context *c)
{
	static pa_context_state_t (*function)(const pa_context *);

	if (!function && !(function = (pa_context_state_t (*)(const pa_context *))symbol("pa_context_get_state")))
		return 0;

	return function(c);
}

pa_context *hxffmpeg_pa_context_new(pa_mainloop_api *mainloop, const char *name)
{
	static pa_context * (*function)(pa_mainloop_api *, const char *);

	if (!function && !(function = (pa_context * (*)(pa_mainloop_api *, const char *))symbol("pa_context_new")))
		return NULL;

	return function(mainloop, name);
}

pa_operation *hxffmpeg_pa_context_set_sink_input_mute(pa_context *c, uint32_t idx, int mute, pa_context_success_cb_t cb, void *userdata)
{
	static pa_operation * (*function)(pa_context *, uint32_t, int, pa_context_success_cb_t, void *);

	if (!function && !(function = (pa_operation * (*)(pa_context *, uint32_t, int, pa_context_success_cb_t, void *))symbol("pa_context_set_sink_input_mute")))
		return NULL;

	return function(c, idx, mute, cb, userdata);
}

pa_operation *hxffmpeg_pa_context_set_sink_input_volume(pa_context *c, uint32_t idx, const pa_cvolume *volume, pa_context_success_cb_t cb, void *userdata)
{
	static pa_operation * (*function)(pa_context *, uint32_t, const pa_cvolume *, pa_context_success_cb_t, void *);

	if (!function && !(function = (pa_operation * (*)(pa_context *, uint32_t, const pa_cvolume *, pa_context_success_cb_t, void *))symbol("pa_context_set_sink_input_volume")))
		return NULL;

	return function(c, idx, volume, cb, userdata);
}

void hxffmpeg_pa_context_set_state_callback(pa_context *c, pa_context_notify_cb_t cb, void *userdata)
{
	static void (*function)(pa_context *, pa_context_notify_cb_t, void *);

	if (!function && !(function = (void (*)(pa_context *, pa_context_notify_cb_t, void *))symbol("pa_context_set_state_callback")))
		return;

	function(c, cb, userdata);
}

void hxffmpeg_pa_context_set_subscribe_callback(pa_context *c, pa_context_subscribe_cb_t cb, void *userdata)
{
	static void (*function)(pa_context *, pa_context_subscribe_cb_t, void *);

	if (!function && !(function = (void (*)(pa_context *, pa_context_subscribe_cb_t, void *))symbol("pa_context_set_subscribe_callback")))
		return;

	function(c, cb, userdata);
}

pa_operation *hxffmpeg_pa_context_subscribe(pa_context *c, pa_subscription_mask_t m, pa_context_success_cb_t cb, void *userdata)
{
	static pa_operation * (*function)(pa_context *, pa_subscription_mask_t, pa_context_success_cb_t, void *);

	if (!function && !(function = (pa_operation * (*)(pa_context *, pa_subscription_mask_t, pa_context_success_cb_t, void *))symbol("pa_context_subscribe")))
		return NULL;

	return function(c, m, cb, userdata);
}

void hxffmpeg_pa_context_unref(pa_context *c)
{
	static void (*function)(pa_context *);

	if (!function && !(function = (void (*)(pa_context *))symbol("pa_context_unref")))
		return;

	function(c);
}

pa_volume_t hxffmpeg_pa_cvolume_avg(const pa_cvolume *a)
{
	static pa_volume_t (*function)(const pa_cvolume *);

	if (!function && !(function = (pa_volume_t (*)(const pa_cvolume *))symbol("pa_cvolume_avg")))
		return 0;

	return function(a);
}

pa_cvolume *hxffmpeg_pa_cvolume_set(pa_cvolume *a, unsigned int channels, pa_volume_t v)
{
	static pa_cvolume * (*function)(pa_cvolume *, unsigned int, pa_volume_t);

	if (!function && !(function = (pa_cvolume * (*)(pa_cvolume *, unsigned int, pa_volume_t))symbol("pa_cvolume_set")))
		return NULL;

	return function(a, channels, v);
}

size_t hxffmpeg_pa_frame_size(const pa_sample_spec *spec)
{
	static size_t (*function)(const pa_sample_spec *);

	if (!function && !(function = (size_t (*)(const pa_sample_spec *))symbol("pa_frame_size")))
		return 0;

	return function(spec);
}

void hxffmpeg_pa_mainloop_free(pa_mainloop *m)
{
	static void (*function)(pa_mainloop *);

	if (!function && !(function = (void (*)(pa_mainloop *))symbol("pa_mainloop_free")))
		return;

	function(m);
}

pa_mainloop_api *hxffmpeg_pa_mainloop_get_api(pa_mainloop *m)
{
	static pa_mainloop_api * (*function)(pa_mainloop *);

	if (!function && !(function = (pa_mainloop_api * (*)(pa_mainloop *))symbol("pa_mainloop_get_api")))
		return NULL;

	return function(m);
}

int hxffmpeg_pa_mainloop_iterate(pa_mainloop *m, int block, int *retval)
{
	static int (*function)(pa_mainloop *, int, int *);

	if (!function && !(function = (int (*)(pa_mainloop *, int, int *))symbol("pa_mainloop_iterate")))
		return -1;

	return function(m, block, retval);
}

pa_mainloop *hxffmpeg_pa_mainloop_new(void)
{
	static pa_mainloop * (*function)(void);

	if (!function && !(function = (pa_mainloop * (*)(void))symbol("pa_mainloop_new")))
		return NULL;

	return function();
}

pa_operation_state_t hxffmpeg_pa_operation_get_state(const pa_operation *o)
{
	static pa_operation_state_t (*function)(const pa_operation *);

	if (!function && !(function = (pa_operation_state_t (*)(const pa_operation *))symbol("pa_operation_get_state")))
		return 0;

	return function(o);
}

void hxffmpeg_pa_operation_unref(pa_operation *o)
{
	static void (*function)(pa_operation *);

	if (!function && !(function = (void (*)(pa_operation *))symbol("pa_operation_unref")))
		return;

	function(o);
}

int hxffmpeg_pa_sample_spec_valid(const pa_sample_spec *spec)
{
	static int (*function)(const pa_sample_spec *);

	if (!function && !(function = (int (*)(const pa_sample_spec *))symbol("pa_sample_spec_valid")))
		return -1;

	return function(spec);
}

int hxffmpeg_pa_stream_connect_playback(pa_stream *s, const char *dev, const pa_buffer_attr *attr, pa_stream_flags_t flags, const pa_cvolume *volume, pa_stream *sync_stream)
{
	static int (*function)(pa_stream *, const char *, const pa_buffer_attr *, pa_stream_flags_t, const pa_cvolume *, pa_stream *);

	if (!function && !(function = (int (*)(pa_stream *, const char *, const pa_buffer_attr *, pa_stream_flags_t, const pa_cvolume *, pa_stream *))symbol("pa_stream_connect_playback")))
		return -1;

	return function(s, dev, attr, flags, volume, sync_stream);
}

int hxffmpeg_pa_stream_connect_record(pa_stream *s, const char *dev, const pa_buffer_attr *attr, pa_stream_flags_t flags)
{
	static int (*function)(pa_stream *, const char *, const pa_buffer_attr *, pa_stream_flags_t);

	if (!function && !(function = (int (*)(pa_stream *, const char *, const pa_buffer_attr *, pa_stream_flags_t))symbol("pa_stream_connect_record")))
		return -1;

	return function(s, dev, attr, flags);
}

pa_operation *hxffmpeg_pa_stream_cork(pa_stream *s, int b, pa_stream_success_cb_t cb, void *userdata)
{
	static pa_operation * (*function)(pa_stream *, int, pa_stream_success_cb_t, void *);

	if (!function && !(function = (pa_operation * (*)(pa_stream *, int, pa_stream_success_cb_t, void *))symbol("pa_stream_cork")))
		return NULL;

	return function(s, b, cb, userdata);
}

int hxffmpeg_pa_stream_disconnect(pa_stream *s)
{
	static int (*function)(pa_stream *);

	if (!function && !(function = (int (*)(pa_stream *))symbol("pa_stream_disconnect")))
		return -1;

	return function(s);
}

int hxffmpeg_pa_stream_drop(pa_stream *p)
{
	static int (*function)(pa_stream *);

	if (!function && !(function = (int (*)(pa_stream *))symbol("pa_stream_drop")))
		return -1;

	return function(p);
}

pa_operation *hxffmpeg_pa_stream_flush(pa_stream *s, pa_stream_success_cb_t cb, void *userdata)
{
	static pa_operation * (*function)(pa_stream *, pa_stream_success_cb_t, void *);

	if (!function && !(function = (pa_operation * (*)(pa_stream *, pa_stream_success_cb_t, void *))symbol("pa_stream_flush")))
		return NULL;

	return function(s, cb, userdata);
}

const pa_buffer_attr *hxffmpeg_pa_stream_get_buffer_attr(pa_stream *s)
{
	static const pa_buffer_attr * (*function)(pa_stream *);

	if (!function && !(function = (const pa_buffer_attr * (*)(pa_stream *))symbol("pa_stream_get_buffer_attr")))
		return NULL;

	return function(s);
}

uint32_t hxffmpeg_pa_stream_get_index(const pa_stream *s)
{
	static uint32_t (*function)(const pa_stream *);

	if (!function && !(function = (uint32_t (*)(const pa_stream *))symbol("pa_stream_get_index")))
		return 0;

	return function(s);
}

int hxffmpeg_pa_stream_get_latency(pa_stream *s, pa_usec_t *r_usec, int *negative)
{
	static int (*function)(pa_stream *, pa_usec_t *, int *);

	if (!function && !(function = (int (*)(pa_stream *, pa_usec_t *, int *))symbol("pa_stream_get_latency")))
		return -1;

	return function(s, r_usec, negative);
}

const pa_sample_spec *hxffmpeg_pa_stream_get_sample_spec(pa_stream *s)
{
	static const pa_sample_spec * (*function)(pa_stream *);

	if (!function && !(function = (const pa_sample_spec * (*)(pa_stream *))symbol("pa_stream_get_sample_spec")))
		return NULL;

	return function(s);
}

pa_stream_state_t hxffmpeg_pa_stream_get_state(const pa_stream *p)
{
	static pa_stream_state_t (*function)(const pa_stream *);

	if (!function && !(function = (pa_stream_state_t (*)(const pa_stream *))symbol("pa_stream_get_state")))
		return 0;

	return function(p);
}

int hxffmpeg_pa_stream_is_corked(const pa_stream *s)
{
	static int (*function)(const pa_stream *);

	if (!function && !(function = (int (*)(const pa_stream *))symbol("pa_stream_is_corked")))
		return -1;

	return function(s);
}

pa_stream *hxffmpeg_pa_stream_new(pa_context *c, const char *name, const pa_sample_spec *ss, const pa_channel_map *map)
{
	static pa_stream * (*function)(pa_context *, const char *, const pa_sample_spec *, const pa_channel_map *);

	if (!function && !(function = (pa_stream * (*)(pa_context *, const char *, const pa_sample_spec *, const pa_channel_map *))symbol("pa_stream_new")))
		return NULL;

	return function(c, name, ss, map);
}

int hxffmpeg_pa_stream_peek(pa_stream *p, const void **data, size_t *nbytes)
{
	static int (*function)(pa_stream *, const void **, size_t *);

	if (!function && !(function = (int (*)(pa_stream *, const void **, size_t *))symbol("pa_stream_peek")))
		return -1;

	return function(p, data, nbytes);
}

void hxffmpeg_pa_stream_set_latency_update_callback(pa_stream *p, pa_stream_notify_cb_t cb, void *userdata)
{
	static void (*function)(pa_stream *, pa_stream_notify_cb_t, void *);

	if (!function && !(function = (void (*)(pa_stream *, pa_stream_notify_cb_t, void *))symbol("pa_stream_set_latency_update_callback")))
		return;

	function(p, cb, userdata);
}

void hxffmpeg_pa_stream_set_overflow_callback(pa_stream *p, pa_stream_notify_cb_t cb, void *userdata)
{
	static void (*function)(pa_stream *, pa_stream_notify_cb_t, void *);

	if (!function && !(function = (void (*)(pa_stream *, pa_stream_notify_cb_t, void *))symbol("pa_stream_set_overflow_callback")))
		return;

	function(p, cb, userdata);
}

void hxffmpeg_pa_stream_set_read_callback(pa_stream *p, pa_stream_request_cb_t cb, void *userdata)
{
	static void (*function)(pa_stream *, pa_stream_request_cb_t, void *);

	if (!function && !(function = (void (*)(pa_stream *, pa_stream_request_cb_t, void *))symbol("pa_stream_set_read_callback")))
		return;

	function(p, cb, userdata);
}

void hxffmpeg_pa_stream_set_state_callback(pa_stream *s, pa_stream_notify_cb_t cb, void *userdata)
{
	static void (*function)(pa_stream *, pa_stream_notify_cb_t, void *);

	if (!function && !(function = (void (*)(pa_stream *, pa_stream_notify_cb_t, void *))symbol("pa_stream_set_state_callback")))
		return;

	function(s, cb, userdata);
}

void hxffmpeg_pa_stream_set_underflow_callback(pa_stream *p, pa_stream_notify_cb_t cb, void *userdata)
{
	static void (*function)(pa_stream *, pa_stream_notify_cb_t, void *);

	if (!function && !(function = (void (*)(pa_stream *, pa_stream_notify_cb_t, void *))symbol("pa_stream_set_underflow_callback")))
		return;

	function(p, cb, userdata);
}

void hxffmpeg_pa_stream_set_write_callback(pa_stream *p, pa_stream_request_cb_t cb, void *userdata)
{
	static void (*function)(pa_stream *, pa_stream_request_cb_t, void *);

	if (!function && !(function = (void (*)(pa_stream *, pa_stream_request_cb_t, void *))symbol("pa_stream_set_write_callback")))
		return;

	function(p, cb, userdata);
}

void hxffmpeg_pa_stream_unref(pa_stream *s)
{
	static void (*function)(pa_stream *);

	if (!function && !(function = (void (*)(pa_stream *))symbol("pa_stream_unref")))
		return;

	function(s);
}

pa_operation *hxffmpeg_pa_stream_update_timing_info(pa_stream *p, pa_stream_success_cb_t cb, void *userdata)
{
	static pa_operation * (*function)(pa_stream *, pa_stream_success_cb_t, void *);

	if (!function && !(function = (pa_operation * (*)(pa_stream *, pa_stream_success_cb_t, void *))symbol("pa_stream_update_timing_info")))
		return NULL;

	return function(p, cb, userdata);
}

size_t hxffmpeg_pa_stream_writable_size(const pa_stream *p)
{
	static size_t (*function)(const pa_stream *);

	if (!function && !(function = (size_t (*)(const pa_stream *))symbol("pa_stream_writable_size")))
		return 0;

	return function(p);
}

int hxffmpeg_pa_stream_write(pa_stream *p, const void *data, size_t nbytes, pa_free_cb_t free_cb, int64_t offset, pa_seek_mode_t seek)
{
	static int (*function)(pa_stream *, const void *, size_t, pa_free_cb_t, int64_t, pa_seek_mode_t);

	if (!function && !(function = (int (*)(pa_stream *, const void *, size_t, pa_free_cb_t, int64_t, pa_seek_mode_t))symbol("pa_stream_write")))
		return -1;

	return function(p, data, nbytes, free_cb, offset, seek);
}

const char *hxffmpeg_pa_strerror(int error)
{
	static const char * (*function)(int);

	if (!function && !(function = (const char * (*)(int))symbol("pa_strerror")))
		return "PulseAudio is not installed";

	return function(error);
}

pa_cvolume *hxffmpeg_pa_sw_cvolume_multiply_scalar(pa_cvolume *dest, const pa_cvolume *a, pa_volume_t b)
{
	static pa_cvolume * (*function)(pa_cvolume *, const pa_cvolume *, pa_volume_t);

	if (!function && !(function = (pa_cvolume * (*)(pa_cvolume *, const pa_cvolume *, pa_volume_t))symbol("pa_sw_cvolume_multiply_scalar")))
		return NULL;

	return function(dest, a, b);
}

pa_volume_t hxffmpeg_pa_sw_volume_divide(pa_volume_t a, pa_volume_t b)
{
	static pa_volume_t (*function)(pa_volume_t, pa_volume_t);

	if (!function && !(function = (pa_volume_t (*)(pa_volume_t, pa_volume_t))symbol("pa_sw_volume_divide")))
		return 0;

	return function(a, b);
}

pa_volume_t hxffmpeg_pa_sw_volume_multiply(pa_volume_t a, pa_volume_t b)
{
	static pa_volume_t (*function)(pa_volume_t, pa_volume_t);

	if (!function && !(function = (pa_volume_t (*)(pa_volume_t, pa_volume_t))symbol("pa_sw_volume_multiply")))
		return 0;

	return function(a, b);
}

void hxffmpeg_pa_threaded_mainloop_free(pa_threaded_mainloop *m)
{
	static void (*function)(pa_threaded_mainloop *);

	if (!function && !(function = (void (*)(pa_threaded_mainloop *))symbol("pa_threaded_mainloop_free")))
		return;

	function(m);
}

pa_mainloop_api *hxffmpeg_pa_threaded_mainloop_get_api(pa_threaded_mainloop *m)
{
	static pa_mainloop_api * (*function)(pa_threaded_mainloop *);

	if (!function && !(function = (pa_mainloop_api * (*)(pa_threaded_mainloop *))symbol("pa_threaded_mainloop_get_api")))
		return NULL;

	return function(m);
}

void hxffmpeg_pa_threaded_mainloop_lock(pa_threaded_mainloop *m)
{
	static void (*function)(pa_threaded_mainloop *);

	if (!function && !(function = (void (*)(pa_threaded_mainloop *))symbol("pa_threaded_mainloop_lock")))
		return;

	function(m);
}

pa_threaded_mainloop *hxffmpeg_pa_threaded_mainloop_new(void)
{
	static pa_threaded_mainloop * (*function)(void);

	if (!function && !(function = (pa_threaded_mainloop * (*)(void))symbol("pa_threaded_mainloop_new")))
		return NULL;

	return function();
}

void hxffmpeg_pa_threaded_mainloop_signal(pa_threaded_mainloop *m, int wait_for_accept)
{
	static void (*function)(pa_threaded_mainloop *, int);

	if (!function && !(function = (void (*)(pa_threaded_mainloop *, int))symbol("pa_threaded_mainloop_signal")))
		return;

	function(m, wait_for_accept);
}

int hxffmpeg_pa_threaded_mainloop_start(pa_threaded_mainloop *m)
{
	static int (*function)(pa_threaded_mainloop *);

	if (!function && !(function = (int (*)(pa_threaded_mainloop *))symbol("pa_threaded_mainloop_start")))
		return -1;

	return function(m);
}

void hxffmpeg_pa_threaded_mainloop_stop(pa_threaded_mainloop *m)
{
	static void (*function)(pa_threaded_mainloop *);

	if (!function && !(function = (void (*)(pa_threaded_mainloop *))symbol("pa_threaded_mainloop_stop")))
		return;

	function(m);
}

void hxffmpeg_pa_threaded_mainloop_unlock(pa_threaded_mainloop *m)
{
	static void (*function)(pa_threaded_mainloop *);

	if (!function && !(function = (void (*)(pa_threaded_mainloop *))symbol("pa_threaded_mainloop_unlock")))
		return;

	function(m);
}

void hxffmpeg_pa_threaded_mainloop_wait(pa_threaded_mainloop *m)
{
	static void (*function)(pa_threaded_mainloop *);

	if (!function && !(function = (void (*)(pa_threaded_mainloop *))symbol("pa_threaded_mainloop_wait")))
		return;

	function(m);
}
