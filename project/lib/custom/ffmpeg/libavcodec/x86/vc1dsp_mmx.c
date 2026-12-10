/* hxffmpeg: FFmpeg's libavcodec/x86/vc1dsp_mmx.c, except in 32-bit position-independent code, where its inline
   assembly needs a register more than is left (FFmpeg reaches its constants there through the compiler, not by
   absolute address): VC-1 then uses its NASM and C functions */
#include "config.h"
#if HXFFMPEG_PIC32
#include "libavcodec/x86/vc1dsp.h"
void ff_vc1dsp_init_mmx(VC1DSPContext *dsp) {}
void ff_vc1dsp_init_mmxext(VC1DSPContext *dsp) {}
#else
#include "../../../../ffmpeg/libavcodec/x86/vc1dsp_mmx.c"
#endif
