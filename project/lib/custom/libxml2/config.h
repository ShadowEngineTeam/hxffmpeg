#ifndef HXFFMPEG_LIBXML2_CONFIG_H
#define HXFFMPEG_LIBXML2_CONFIG_H
/* libxml2's configuration for hxffmpeg, the same file for every target: only its parser and tree, for FFmpeg's DASH
   demuxer. Whatever differs between targets is decided here from the compiler's own macros. */

/* Seeds its hash tables from getentropy where the C library surely has it, else from the time */
#if (defined(__GLIBC__) && (__GLIBC__ > 2 || __GLIBC_MINOR__ >= 25)) || \
	(defined(__ANDROID__) && __ANDROID_API__ >= 28) || defined(__EMSCRIPTEN__)
#define HAVE_DECL_GETENTROPY 1
#else
#define HAVE_DECL_GETENTROPY 0
#endif

#define HAVE_DECL_GLOB 0
#define HAVE_DECL_MMAP 0
#define HAVE_STDINT_H 1
#define XML_SYSCONFDIR "/etc"

#endif
