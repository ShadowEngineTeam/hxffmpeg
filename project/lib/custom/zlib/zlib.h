/* When zlib.h wants 64-bit offsets it points seven z_ names at their 64-bit forms (renamed too):
   drop ours for those first, so it doesn't redefine them */
#ifndef HXFFMPEG_ZLIB_H
#define HXFFMPEG_ZLIB_H
#include "../../zlib/zconf.h"
#if !defined(ZLIB_INTERNAL) && defined(Z_WANT64) && defined(Z_PREFIX_SET)
#undef z_gzopen
#undef z_gzseek
#undef z_gztell
#undef z_gzoffset
#undef z_adler32_combine
#undef z_crc32_combine
#undef z_crc32_combine_gen
#endif
#include "../../zlib/zlib.h"
#endif
