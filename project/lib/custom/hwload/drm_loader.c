/* hxffmpeg: libdrm.so.2, opened at run time; a call fails as the library would when it is missing */
#include <dlfcn.h>
#include <errno.h>
#include <stddef.h>
#include "hxffmpeg_hwload.h"
#include <xf86drm.h>
#include <xf86drmMode.h>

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

void hxffmpeg_drmModeFreeFB(drmModeFBPtr ptr)
{
	static void (*function)(drmModeFBPtr);

	if (!function && !(function = (void (*)(drmModeFBPtr))symbol("drmModeFreeFB")))
		return;

	function(ptr);
}

void hxffmpeg_drmModeFreeFB2(drmModeFB2Ptr ptr)
{
	static void (*function)(drmModeFB2Ptr);

	if (!function && !(function = (void (*)(drmModeFB2Ptr))symbol("drmModeFreeFB2")))
		return;

	function(ptr);
}

void hxffmpeg_drmModeFreePlane(drmModePlanePtr ptr)
{
	static void (*function)(drmModePlanePtr);

	if (!function && !(function = (void (*)(drmModePlanePtr))symbol("drmModeFreePlane")))
		return;

	function(ptr);
}

void hxffmpeg_drmModeFreePlaneResources(drmModePlaneResPtr ptr)
{
	static void (*function)(drmModePlaneResPtr);

	if (!function && !(function = (void (*)(drmModePlaneResPtr))symbol("drmModeFreePlaneResources")))
		return;

	function(ptr);
}

drmModeFBPtr hxffmpeg_drmModeGetFB(int fd, uint32_t bufferId)
{
	static drmModeFBPtr (*function)(int, uint32_t);

	if (!function && !(function = (drmModeFBPtr (*)(int, uint32_t))symbol("drmModeGetFB")))
		{ drmModeFBPtr none = {0}; return none; }

	return function(fd, bufferId);
}

drmModeFB2Ptr hxffmpeg_drmModeGetFB2(int fd, uint32_t bufferId)
{
	static drmModeFB2Ptr (*function)(int, uint32_t);

	if (!function && !(function = (drmModeFB2Ptr (*)(int, uint32_t))symbol("drmModeGetFB2")))
		{ drmModeFB2Ptr none = {0}; return none; }

	return function(fd, bufferId);
}

drmModePlanePtr hxffmpeg_drmModeGetPlane(int fd, uint32_t plane_id)
{
	static drmModePlanePtr (*function)(int, uint32_t);

	if (!function && !(function = (drmModePlanePtr (*)(int, uint32_t))symbol("drmModeGetPlane")))
		{ drmModePlanePtr none = {0}; return none; }

	return function(fd, plane_id);
}

drmModePlaneResPtr hxffmpeg_drmModeGetPlaneResources(int fd)
{
	static drmModePlaneResPtr (*function)(int);

	if (!function && !(function = (drmModePlaneResPtr (*)(int))symbol("drmModeGetPlaneResources")))
		{ drmModePlaneResPtr none = {0}; return none; }

	return function(fd);
}

int hxffmpeg_drmPrimeHandleToFD(int fd, uint32_t handle, uint32_t flags, int *prime_fd)
{
	static int (*function)(int, uint32_t, uint32_t, int *);

	if (!function && !(function = (int (*)(int, uint32_t, uint32_t, int *))symbol("drmPrimeHandleToFD")))
		return -ENOSYS;

	return function(fd, handle, flags, prime_fd);
}

int hxffmpeg_drmSetClientCap(int fd, uint64_t capability, uint64_t value)
{
	static int (*function)(int, uint64_t, uint64_t);

	if (!function && !(function = (int (*)(int, uint64_t, uint64_t))symbol("drmSetClientCap")))
		return -ENOSYS;

	return function(fd, capability, value);
}
