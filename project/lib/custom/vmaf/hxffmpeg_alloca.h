#ifndef HXFFMPEG_VMAF_ALLOCA_H
#define HXFFMPEG_VMAF_ALLOCA_H

/* MSVC has no variable-length arrays, so the copies in custom/vmaf/src use alloca */
#if defined(_MSC_VER) || defined(__MINGW32__)
#include <malloc.h>
#define hxffmpeg_alloca _alloca
#else
#include <alloca.h>
#define hxffmpeg_alloca alloca
#endif

#endif
