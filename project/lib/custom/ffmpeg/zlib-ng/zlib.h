#ifndef HXFFMPEG_ZLIB_H
#define HXFFMPEG_ZLIB_H

/*
 * The zlib API the FFmpeg sources hxffmpeg builds use (libavformat/matroskadec.c, mov.c, id3v2.c, and http.c on native
 * targets, for gzip responses), over
 * hxcpp's zlib-ng. hxcpp builds zlib-ng in its own API (zng_ names, no ZLIB_COMPAT), and hxffmpeg includes
 * hxcpp's zlib Build.xml so it is linked even when DCE drops haxe.zip. With HXCPP_LINK_NO_ZLIB hxcpp leaves
 * zlib-ng out, and this header is not used: FFmpeg gets the vendored zlib (project/lib/zlib) instead.
 *
 * Covers only what those files call. A new FFmpeg component that uses more of zlib needs it added here.
 */

#include <stddef.h>
#include <stdint.h>

/* zconf-ng.h includes <unistd.h> when HAVE_UNISTD_H is defined at all, and FFmpeg's config.h defines it as 0 where
   there is none (Windows) */
#if defined(HAVE_UNISTD_H) && !HAVE_UNISTD_H
#pragma push_macro("HAVE_UNISTD_H")
#undef HAVE_UNISTD_H
#include <zlib-ng.h>
#pragma pop_macro("HAVE_UNISTD_H")
#else
#include <zlib-ng.h>
#endif

typedef uint8_t Bytef;
typedef unsigned int uInt;
typedef unsigned long uLong;
typedef unsigned long uLongf;

typedef zng_stream z_stream;
typedef zng_stream *z_streamp;

#define inflateInit(strm) zng_inflateInit(strm)
#define inflateInit2(strm, windowBits) zng_inflateInit2(strm, windowBits)
#define inflate(strm, flush) zng_inflate(strm, flush)
#define inflateEnd(strm) zng_inflateEnd(strm)
#define zlibVersion() zlibng_version()
#define zlibCompileFlags() zng_zlibCompileFlags()

static inline int hxffmpeg_uncompress(Bytef *dest, uLongf *destLen, const Bytef *source, uLong sourceLen)
{
	size_t length = (size_t)*destLen;
	int32_t result = zng_uncompress(dest, &length, source, (size_t)sourceLen);
	*destLen = (uLongf)length;
	return (int)result;
}

#define uncompress(dest, destLen, source, sourceLen) hxffmpeg_uncompress(dest, destLen, source, sourceLen)

#endif
