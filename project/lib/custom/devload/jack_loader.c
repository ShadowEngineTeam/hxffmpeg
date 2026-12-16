/* hxffmpeg: libjack.so.0, opened at run time; a call fails as the library would when it is missing */
#include <dlfcn.h>
#include <errno.h>
#include <stddef.h>
#include <stdarg.h>
#include "hxffmpeg_devload.h"
#include <jack/jack.h>

static void *symbol(const char *name)
{
	static void *libraries[1];
	static const char *const names[1] = {"libjack.so.0"};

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

int hxffmpeg_jack_activate(jack_client_t *client)
{
	static int (*function)(jack_client_t *);

	if (!function && !(function = (int (*)(jack_client_t *))symbol("jack_activate")))
		return -1;

	return function(client);
}

int hxffmpeg_jack_client_close(jack_client_t *client)
{
	static int (*function)(jack_client_t *);

	if (!function && !(function = (int (*)(jack_client_t *))symbol("jack_client_close")))
		return -1;

	return function(client);
}

jack_client_t *hxffmpeg_jack_client_open(const char *client_name, jack_options_t options, jack_status_t *status, ...)
{
	static jack_client_t * (*function)(const char *, jack_options_t, jack_status_t *, ...);

	if (!function && !(function = (jack_client_t * (*)(const char *, jack_options_t, jack_status_t *, ...))symbol("jack_client_open")))
		{ if (status) *status = (jack_status_t)(JackFailure | JackServerFailed); return NULL; }

	return function(client_name, options, status);
}

int hxffmpeg_jack_deactivate(jack_client_t *client)
{
	static int (*function)(jack_client_t *);

	if (!function && !(function = (int (*)(jack_client_t *))symbol("jack_deactivate")))
		return -1;

	return function(client);
}

jack_nframes_t hxffmpeg_jack_frames_since_cycle_start(const jack_client_t *a0)
{
	static jack_nframes_t (*function)(const jack_client_t *);

	if (!function && !(function = (jack_nframes_t (*)(const jack_client_t *))symbol("jack_frames_since_cycle_start")))
		return 0;

	return function(a0);
}

jack_nframes_t hxffmpeg_jack_get_buffer_size(jack_client_t *a0)
{
	static jack_nframes_t (*function)(jack_client_t *);

	if (!function && !(function = (jack_nframes_t (*)(jack_client_t *))symbol("jack_get_buffer_size")))
		return 0;

	return function(a0);
}

jack_nframes_t hxffmpeg_jack_get_sample_rate(jack_client_t *a0)
{
	static jack_nframes_t (*function)(jack_client_t *);

	if (!function && !(function = (jack_nframes_t (*)(jack_client_t *))symbol("jack_get_sample_rate")))
		return 0;

	return function(a0);
}

void hxffmpeg_jack_on_shutdown(jack_client_t *client, JackShutdownCallback shutdown_callback, void *arg)
{
	static void (*function)(jack_client_t *, JackShutdownCallback, void *);

	if (!function && !(function = (void (*)(jack_client_t *, JackShutdownCallback, void *))symbol("jack_on_shutdown")))
		return;

	function(client, shutdown_callback, arg);
}

void *hxffmpeg_jack_port_get_buffer(jack_port_t *port, jack_nframes_t a1)
{
	static void * (*function)(jack_port_t *, jack_nframes_t);

	if (!function && !(function = (void * (*)(jack_port_t *, jack_nframes_t))symbol("jack_port_get_buffer")))
		return NULL;

	return function(port, a1);
}

void hxffmpeg_jack_port_get_latency_range(jack_port_t *port, jack_latency_callback_mode_t mode, jack_latency_range_t *range)
{
	static void (*function)(jack_port_t *, jack_latency_callback_mode_t, jack_latency_range_t *);

	if (!function && !(function = (void (*)(jack_port_t *, jack_latency_callback_mode_t, jack_latency_range_t *))symbol("jack_port_get_latency_range")))
		return;

	function(port, mode, range);
}

jack_port_t *hxffmpeg_jack_port_register(jack_client_t *client, const char *port_name, const char *port_type, unsigned long flags, unsigned long buffer_size)
{
	static jack_port_t * (*function)(jack_client_t *, const char *, const char *, unsigned long, unsigned long);

	if (!function && !(function = (jack_port_t * (*)(jack_client_t *, const char *, const char *, unsigned long, unsigned long))symbol("jack_port_register")))
		return NULL;

	return function(client, port_name, port_type, flags, buffer_size);
}

int hxffmpeg_jack_set_process_callback(jack_client_t *client, JackProcessCallback process_callback, void *arg)
{
	static int (*function)(jack_client_t *, JackProcessCallback, void *);

	if (!function && !(function = (int (*)(jack_client_t *, JackProcessCallback, void *))symbol("jack_set_process_callback")))
		return -1;

	return function(client, process_callback, arg);
}

int hxffmpeg_jack_set_xrun_callback(jack_client_t *client, JackXRunCallback xrun_callback, void *arg)
{
	static int (*function)(jack_client_t *, JackXRunCallback, void *);

	if (!function && !(function = (int (*)(jack_client_t *, JackXRunCallback, void *))symbol("jack_set_xrun_callback")))
		return -1;

	return function(client, xrun_callback, arg);
}
