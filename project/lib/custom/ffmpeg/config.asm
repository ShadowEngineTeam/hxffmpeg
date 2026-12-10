; FFmpeg's assembler configuration for hxffmpeg, written by hand from configure's: only the keys that FFmpeg's x86
; assembly reads, the same for every x86 target. The object format NASM was given (-f, see ffmpeg-files.xml) says
; which x86 it is; HXFFMPEG_AVX is set when the C code is built for AVX, as config.h's HAVE_X86_SSE2AVX is
%define ARCH_X86 1
%ifidn __OUTPUT_FORMAT__,elf32
    %define HXFFMPEG_X86_32 1
%elifidn __OUTPUT_FORMAT__,win32
    %define HXFFMPEG_X86_32 1
%elifidn __OUTPUT_FORMAT__,macho32
    %define HXFFMPEG_X86_32 1
%else
    %define HXFFMPEG_X86_32 0
%endif
%if HXFFMPEG_X86_32
    %define ARCH_X86_32 1
    %define ARCH_X86_64 0
%else
    %define ARCH_X86_32 0
    %define ARCH_X86_64 1
%endif
; 32-bit Windows only promises a 4-byte aligned stack, so the assembly realigns it there itself
%ifidn __OUTPUT_FORMAT__,win32
    %define HAVE_ALIGNED_STACK 0
%else
    %define HAVE_ALIGNED_STACK 1
%endif
%define HAVE_SSE2_EXTERNAL 1
%define HAVE_SSSE3_EXTERNAL 1
%define HAVE_AVX_EXTERNAL 1
%define HAVE_AVX2_EXTERNAL 1
%define HAVE_FMA3_EXTERNAL 1
%define HAVE_FMA4_EXTERNAL 1
%define HAVE_XOP_EXTERNAL 1
%define HAVE_AVX512_EXTERNAL 1
%define HAVE_AVX512ICL_EXTERNAL ARCH_X86_64
; Only builds the MMX functions that C's inline assembly calls; where C has none, nothing calls them
%define HAVE_MMX_INLINE 1
%ifdef HXFFMPEG_AVX
    %define HAVE_X86_SSE2AVX 1
%else
    %define HAVE_X86_SSE2AVX 0
%endif
%define CONFIG_VC1DSP 0
