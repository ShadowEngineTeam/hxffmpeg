/* hxffmpeg's Speex config: floating point, no Vorbis psychoacoustics */
#define FLOATING_POINT
#define EXPORT
#ifndef _MSC_VER
#define VAR_ARRAYS
#endif
#if defined(__SSE__) || defined(_M_X64) || (defined(_M_IX86_FP) && _M_IX86_FP >= 1)
#define _USE_SSE
#endif
#if defined(__SSE2__) || defined(_M_X64) || (defined(_M_IX86_FP) && _M_IX86_FP >= 2)
#define _USE_SSE2
#endif
