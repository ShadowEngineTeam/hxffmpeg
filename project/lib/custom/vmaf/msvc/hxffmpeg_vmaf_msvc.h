/* What MSVC lacks: mkdirp.h's mode_t, and __builtin_clz, which libvmaf defines in integer_vif.h only */
#ifndef HXFFMPEG_VMAF_MSVC_H
#define HXFFMPEG_VMAF_MSVC_H
typedef unsigned short mode_t;
#include "feature/integer_vif.h"
#endif
