/* hxffmpeg: libX11.so.6, opened at run time; a call fails as the library would when it is missing */
#include <dlfcn.h>
#include <stddef.h>
#include "hxffmpeg_hwload.h"
#include <X11/Xlib.h>

static void *symbol(const char *name)
{
	static void *libraries[1];
	static const char *const names[1] = {"libX11.so.6"};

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

int hxffmpeg_XCloseDisplay(Display *display)
{
	static int (*function)(Display *);

	if (!function && !(function = (int (*)(Display *))symbol("XCloseDisplay")))
		return 0;

	return function(display);
}

int hxffmpeg_XDefaultScreen(Display *display)
{
	static int (*function)(Display *);

	if (!function && !(function = (int (*)(Display *))symbol("XDefaultScreen")))
		return 0;

	return function(display);
}

char *hxffmpeg_XDisplayName(const char *string)
{
	static char * (*function)(const char *);

	if (!function && !(function = (char * (*)(const char *))symbol("XDisplayName")))
		return NULL;

	return function(string);
}

char *hxffmpeg_XDisplayString(Display *display)
{
	static char * (*function)(Display *);

	if (!function && !(function = (char * (*)(Display *))symbol("XDisplayString")))
		return NULL;

	return function(display);
}

Display *hxffmpeg_XOpenDisplay(const char *display_name)
{
	static Display * (*function)(const char *);

	if (!function && !(function = (Display * (*)(const char *))symbol("XOpenDisplay")))
		return NULL;

	return function(display_name);
}
