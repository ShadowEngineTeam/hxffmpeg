/* hxffmpeg: libvdpau.so.1, opened at run time; a call fails as the library would when it is missing */
#include <dlfcn.h>
#include <stddef.h>
#include "hxffmpeg_hwload.h"
#include <vdpau/vdpau_x11.h>

static void *symbol(const char *name)
{
	static void *libraries[1];
	static const char *const names[1] = {"libvdpau.so.1"};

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

VdpStatus hxffmpeg_vdp_device_create_x11(Display *a0, int a1, VdpDevice *a2, VdpGetProcAddress **a3)
{
	static VdpStatus (*function)(Display *, int, VdpDevice *, VdpGetProcAddress **);

	if (!function && !(function = (VdpStatus (*)(Display *, int, VdpDevice *, VdpGetProcAddress **))symbol("vdp_device_create_x11")))
		return VDP_STATUS_ERROR;

	return function(a0, a1, a2, a3);
}
