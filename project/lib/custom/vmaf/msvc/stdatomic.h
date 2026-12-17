/* hxffmpeg: libvmaf's stdatomic.h for MSVC tests __has_include_next for clang-cl; MSVC's conforming
   preprocessor (C11) has no such macro and rejects the line, so it answers 0 there */
#ifndef HXFFMPEG_VMAF_STDATOMIC_H
#define HXFFMPEG_VMAF_STDATOMIC_H
#if !defined(__clang__) && !defined(__has_include_next)
#define __has_include_next(x) 0
#define HXFFMPEG_VMAF_HAS_INCLUDE_NEXT
#endif
#include "../../../vmaf/libvmaf/src/compat/msvc/stdatomic.h"
#ifdef HXFFMPEG_VMAF_HAS_INCLUDE_NEXT
#undef __has_include_next
#undef HXFFMPEG_VMAF_HAS_INCLUDE_NEXT
#endif
#endif
