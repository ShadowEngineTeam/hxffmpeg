/* hxffmpeg: libasound.so.2, opened at run time; a call fails as the library would when it is missing */
#include <dlfcn.h>
#include <errno.h>
#include <stddef.h>
#include <stdarg.h>
#include "hxffmpeg_devload.h"
#include <alsa/asoundlib.h>

static void *symbol(const char *name)
{
	static void *libraries[1];
	static const char *const names[1] = {"libasound.so.2"};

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

int hxffmpeg_snd_device_name_free_hint(void **hints)
{
	static int (*function)(void **);

	if (!function && !(function = (int (*)(void **))symbol("snd_device_name_free_hint")))
		return -ENOSYS;

	return function(hints);
}

char *hxffmpeg_snd_device_name_get_hint(const void *hint, const char *id)
{
	static char * (*function)(const void *, const char *);

	if (!function && !(function = (char * (*)(const void *, const char *))symbol("snd_device_name_get_hint")))
		return NULL;

	return function(hint, id);
}

int hxffmpeg_snd_device_name_hint(int card, const char *iface, void ***hints)
{
	static int (*function)(int, const char *, void ***);

	if (!function && !(function = (int (*)(int, const char *, void ***))symbol("snd_device_name_hint")))
		return -ENOSYS;

	return function(card, iface, hints);
}

int hxffmpeg_snd_pcm_close(snd_pcm_t *pcm)
{
	static int (*function)(snd_pcm_t *);

	if (!function && !(function = (int (*)(snd_pcm_t *))symbol("snd_pcm_close")))
		return -ENOSYS;

	return function(pcm);
}

int hxffmpeg_snd_pcm_delay(snd_pcm_t *pcm, snd_pcm_sframes_t *delayp)
{
	static int (*function)(snd_pcm_t *, snd_pcm_sframes_t *);

	if (!function && !(function = (int (*)(snd_pcm_t *, snd_pcm_sframes_t *))symbol("snd_pcm_delay")))
		return -ENOSYS;

	return function(pcm, delayp);
}

int hxffmpeg_snd_pcm_drain(snd_pcm_t *pcm)
{
	static int (*function)(snd_pcm_t *);

	if (!function && !(function = (int (*)(snd_pcm_t *))symbol("snd_pcm_drain")))
		return -ENOSYS;

	return function(pcm);
}

snd_pcm_chmap_t *hxffmpeg_snd_pcm_get_chmap(snd_pcm_t *pcm)
{
	static snd_pcm_chmap_t * (*function)(snd_pcm_t *);

	if (!function && !(function = (snd_pcm_chmap_t * (*)(snd_pcm_t *))symbol("snd_pcm_get_chmap")))
		return NULL;

	return function(pcm);
}

int hxffmpeg_snd_pcm_hw_params(snd_pcm_t *pcm, snd_pcm_hw_params_t *params)
{
	static int (*function)(snd_pcm_t *, snd_pcm_hw_params_t *);

	if (!function && !(function = (int (*)(snd_pcm_t *, snd_pcm_hw_params_t *))symbol("snd_pcm_hw_params")))
		return -ENOSYS;

	return function(pcm, params);
}

int hxffmpeg_snd_pcm_hw_params_any(snd_pcm_t *pcm, snd_pcm_hw_params_t *params)
{
	static int (*function)(snd_pcm_t *, snd_pcm_hw_params_t *);

	if (!function && !(function = (int (*)(snd_pcm_t *, snd_pcm_hw_params_t *))symbol("snd_pcm_hw_params_any")))
		return -ENOSYS;

	return function(pcm, params);
}

void hxffmpeg_snd_pcm_hw_params_free(snd_pcm_hw_params_t *obj)
{
	static void (*function)(snd_pcm_hw_params_t *);

	if (!function && !(function = (void (*)(snd_pcm_hw_params_t *))symbol("snd_pcm_hw_params_free")))
		return;

	function(obj);
}

int hxffmpeg_snd_pcm_hw_params_get_buffer_size_max(const snd_pcm_hw_params_t *params, snd_pcm_uframes_t *val)
{
	static int (*function)(const snd_pcm_hw_params_t *, snd_pcm_uframes_t *);

	if (!function && !(function = (int (*)(const snd_pcm_hw_params_t *, snd_pcm_uframes_t *))symbol("snd_pcm_hw_params_get_buffer_size_max")))
		return -ENOSYS;

	return function(params, val);
}

int hxffmpeg_snd_pcm_hw_params_get_channels_min(const snd_pcm_hw_params_t *params, unsigned int *val)
{
	static int (*function)(const snd_pcm_hw_params_t *, unsigned int *);

	if (!function && !(function = (int (*)(const snd_pcm_hw_params_t *, unsigned int *))symbol("snd_pcm_hw_params_get_channels_min")))
		return -ENOSYS;

	return function(params, val);
}

int hxffmpeg_snd_pcm_hw_params_get_period_size_min(const snd_pcm_hw_params_t *params, snd_pcm_uframes_t *frames, int *dir)
{
	static int (*function)(const snd_pcm_hw_params_t *, snd_pcm_uframes_t *, int *);

	if (!function && !(function = (int (*)(const snd_pcm_hw_params_t *, snd_pcm_uframes_t *, int *))symbol("snd_pcm_hw_params_get_period_size_min")))
		return -ENOSYS;

	return function(params, frames, dir);
}

int hxffmpeg_snd_pcm_hw_params_malloc(snd_pcm_hw_params_t **ptr)
{
	static int (*function)(snd_pcm_hw_params_t **);

	if (!function && !(function = (int (*)(snd_pcm_hw_params_t **))symbol("snd_pcm_hw_params_malloc")))
		return -ENOSYS;

	return function(ptr);
}

int hxffmpeg_snd_pcm_hw_params_set_access(snd_pcm_t *pcm, snd_pcm_hw_params_t *params, snd_pcm_access_t _access)
{
	static int (*function)(snd_pcm_t *, snd_pcm_hw_params_t *, snd_pcm_access_t);

	if (!function && !(function = (int (*)(snd_pcm_t *, snd_pcm_hw_params_t *, snd_pcm_access_t))symbol("snd_pcm_hw_params_set_access")))
		return -ENOSYS;

	return function(pcm, params, _access);
}

int hxffmpeg_snd_pcm_hw_params_set_buffer_size_near(snd_pcm_t *pcm, snd_pcm_hw_params_t *params, snd_pcm_uframes_t *val)
{
	static int (*function)(snd_pcm_t *, snd_pcm_hw_params_t *, snd_pcm_uframes_t *);

	if (!function && !(function = (int (*)(snd_pcm_t *, snd_pcm_hw_params_t *, snd_pcm_uframes_t *))symbol("snd_pcm_hw_params_set_buffer_size_near")))
		return -ENOSYS;

	return function(pcm, params, val);
}

int hxffmpeg_snd_pcm_hw_params_set_channels(snd_pcm_t *pcm, snd_pcm_hw_params_t *params, unsigned int val)
{
	static int (*function)(snd_pcm_t *, snd_pcm_hw_params_t *, unsigned int);

	if (!function && !(function = (int (*)(snd_pcm_t *, snd_pcm_hw_params_t *, unsigned int))symbol("snd_pcm_hw_params_set_channels")))
		return -ENOSYS;

	return function(pcm, params, val);
}

int hxffmpeg_snd_pcm_hw_params_set_format(snd_pcm_t *pcm, snd_pcm_hw_params_t *params, snd_pcm_format_t val)
{
	static int (*function)(snd_pcm_t *, snd_pcm_hw_params_t *, snd_pcm_format_t);

	if (!function && !(function = (int (*)(snd_pcm_t *, snd_pcm_hw_params_t *, snd_pcm_format_t))symbol("snd_pcm_hw_params_set_format")))
		return -ENOSYS;

	return function(pcm, params, val);
}

int hxffmpeg_snd_pcm_hw_params_set_period_size_near(snd_pcm_t *pcm, snd_pcm_hw_params_t *params, snd_pcm_uframes_t *val, int *dir)
{
	static int (*function)(snd_pcm_t *, snd_pcm_hw_params_t *, snd_pcm_uframes_t *, int *);

	if (!function && !(function = (int (*)(snd_pcm_t *, snd_pcm_hw_params_t *, snd_pcm_uframes_t *, int *))symbol("snd_pcm_hw_params_set_period_size_near")))
		return -ENOSYS;

	return function(pcm, params, val, dir);
}

int hxffmpeg_snd_pcm_hw_params_set_rate_near(snd_pcm_t *pcm, snd_pcm_hw_params_t *params, unsigned int *val, int *dir)
{
	static int (*function)(snd_pcm_t *, snd_pcm_hw_params_t *, unsigned int *, int *);

	if (!function && !(function = (int (*)(snd_pcm_t *, snd_pcm_hw_params_t *, unsigned int *, int *))symbol("snd_pcm_hw_params_set_rate_near")))
		return -ENOSYS;

	return function(pcm, params, val, dir);
}

int hxffmpeg_snd_pcm_hw_params_test_channels(snd_pcm_t *pcm, snd_pcm_hw_params_t *params, unsigned int val)
{
	static int (*function)(snd_pcm_t *, snd_pcm_hw_params_t *, unsigned int);

	if (!function && !(function = (int (*)(snd_pcm_t *, snd_pcm_hw_params_t *, unsigned int))symbol("snd_pcm_hw_params_test_channels")))
		return -ENOSYS;

	return function(pcm, params, val);
}

int hxffmpeg_snd_pcm_nonblock(snd_pcm_t *pcm, int nonblock)
{
	static int (*function)(snd_pcm_t *, int);

	if (!function && !(function = (int (*)(snd_pcm_t *, int))symbol("snd_pcm_nonblock")))
		return -ENOSYS;

	return function(pcm, nonblock);
}

int hxffmpeg_snd_pcm_open(snd_pcm_t **pcm, const char *name, snd_pcm_stream_t stream, int mode)
{
	static int (*function)(snd_pcm_t **, const char *, snd_pcm_stream_t, int);

	if (!function && !(function = (int (*)(snd_pcm_t **, const char *, snd_pcm_stream_t, int))symbol("snd_pcm_open")))
		return -ENOSYS;

	return function(pcm, name, stream, mode);
}

int hxffmpeg_snd_pcm_prepare(snd_pcm_t *pcm)
{
	static int (*function)(snd_pcm_t *);

	if (!function && !(function = (int (*)(snd_pcm_t *))symbol("snd_pcm_prepare")))
		return -ENOSYS;

	return function(pcm);
}

snd_pcm_sframes_t hxffmpeg_snd_pcm_readi(snd_pcm_t *pcm, void *buffer, snd_pcm_uframes_t size)
{
	static snd_pcm_sframes_t (*function)(snd_pcm_t *, void *, snd_pcm_uframes_t);

	if (!function && !(function = (snd_pcm_sframes_t (*)(snd_pcm_t *, void *, snd_pcm_uframes_t))symbol("snd_pcm_readi")))
		return -ENOSYS;

	return function(pcm, buffer, size);
}

snd_pcm_stream_t hxffmpeg_snd_pcm_stream(snd_pcm_t *pcm)
{
	static snd_pcm_stream_t (*function)(snd_pcm_t *);

	if (!function && !(function = (snd_pcm_stream_t (*)(snd_pcm_t *))symbol("snd_pcm_stream")))
		{ snd_pcm_stream_t none = {0}; return none; }

	return function(pcm);
}

snd_pcm_sframes_t hxffmpeg_snd_pcm_writei(snd_pcm_t *pcm, const void *buffer, snd_pcm_uframes_t size)
{
	static snd_pcm_sframes_t (*function)(snd_pcm_t *, const void *, snd_pcm_uframes_t);

	if (!function && !(function = (snd_pcm_sframes_t (*)(snd_pcm_t *, const void *, snd_pcm_uframes_t))symbol("snd_pcm_writei")))
		return -ENOSYS;

	return function(pcm, buffer, size);
}

const char *hxffmpeg_snd_strerror(int errnum)
{
	static const char * (*function)(int);

	if (!function && !(function = (const char * (*)(int))symbol("snd_strerror")))
		return "ALSA is not installed";

	return function(errnum);
}
