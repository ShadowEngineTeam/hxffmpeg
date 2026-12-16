#include "hxffmpeg_hwload.h" /* hxffmpeg */
/* hxffmpeg: the part of Xlib FFmpeg's VDPAU code uses; libX11 is opened at run time, by custom/hwload/vdpau.c */
#ifndef _X11_XLIB_H_
#define _X11_XLIB_H_

typedef unsigned long XID;
typedef XID Drawable;
typedef struct _XDisplay Display;

Display *XOpenDisplay(const char *display_name);
int XCloseDisplay(Display *display);
char *XDisplayName(const char *string);
char *XDisplayString(Display *display);
int XDefaultScreen(Display *display);

#endif
