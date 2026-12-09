#ifndef HXFFMPEG_H
#define HXFFMPEG_H

/*
 * hxffmpeg: the C API the Haxe classes call. FFmpeg's own headers stay out of it, so it can be included from the
 * C++ that hxcpp generates.
 */

#ifdef __cplusplus
extern "C" {
#endif

/* FFmpeg's version string, such as "9.1". */
const char *hxffmpeg_version(void);

/* The FFmpeg configure line hxffmpeg was configured with for this target. */
const char *hxffmpeg_configuration(void);

#ifdef __cplusplus
}
#endif

#endif
