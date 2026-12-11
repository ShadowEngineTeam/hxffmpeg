#ifndef HXFFMPEG_ZLIB_H
#define HXFFMPEG_ZLIB_H

/*
 * FFmpeg's zlib API over hxcpp's zlib-ng, which hxcpp builds in its own API (zng_ names). With HXCPP_LINK_NO_ZLIB
 * this header is not used: FFmpeg gets the vendored zlib instead. Covers only what the built FFmpeg sources call.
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
#define inflateReset(strm) zng_inflateReset(strm)
#define inflateSync(strm) zng_inflateSync(strm)
#define deflateInit(strm, level) zng_deflateInit(strm, level)
#define deflate(strm, flush) zng_deflate(strm, flush)
#define deflateEnd(strm) zng_deflateEnd(strm)
#define deflateReset(strm) zng_deflateReset(strm)
#define deflateBound(strm, sourceLen) ((uLong)zng_deflateBound(strm, (unsigned long)(sourceLen)))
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
