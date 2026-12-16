/* hxffmpeg: libdrm.so.2, opened at run time; a call fails as the library would when it is missing */
#include <dlfcn.h>
#include <stddef.h>
#include "hxffmpeg_hwload.h"
#include <xf86drm.h>

static void *symbol(const char *name)
{
	static void *libraries[1];
	static const char *const names[1] = {"libdrm.so.2"};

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

void hxffmpeg_drmFreeDevice(drmDevicePtr *device)
{
	static void (*function)(drmDevicePtr *);

	if (!function && !(function = (void (*)(drmDevicePtr *))symbol("drmFreeDevice")))
		return;

	function(device);
}

void hxffmpeg_drmFreeVersion(drmVersionPtr a0)
{
	static void (*function)(drmVersionPtr);

	if (!function && !(function = (void (*)(drmVersionPtr))symbol("drmFreeVersion")))
		return;

	function(a0);
}

int hxffmpeg_drmGetDevice(int fd, drmDevicePtr *device)
{
	static int (*function)(int, drmDevicePtr *);

	if (!function && !(function = (int (*)(int, drmDevicePtr *))symbol("drmGetDevice")))
		return -1;

	return function(fd, device);
}

int hxffmpeg_drmGetNodeTypeFromFd(int fd)
{
	static int (*function)(int);

	if (!function && !(function = (int (*)(int))symbol("drmGetNodeTypeFromFd")))
		return -1;

	return function(fd);
}

char *hxffmpeg_drmGetRenderDeviceNameFromFd(int fd)
{
	static char * (*function)(int);

	if (!function && !(function = (char * (*)(int))symbol("drmGetRenderDeviceNameFromFd")))
		return NULL;

	return function(fd);
}

drmVersionPtr hxffmpeg_drmGetVersion(int fd)
{
	static drmVersionPtr (*function)(int);

	if (!function && !(function = (drmVersionPtr (*)(int))symbol("drmGetVersion")))
		return 0;

	return function(fd);
}
