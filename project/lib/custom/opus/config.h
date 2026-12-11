#ifndef OPUS_CONFIG_H
#define OPUS_CONFIG_H

/* hxffmpeg: Opus's configuration, the same file for every target, decided from the compiler's own macros. Floating
   point; the DNN features (deep PLC, DRED, OSCE) are off, as by default */

#define OPUS_BUILD 1
#define USE_ALLOCA 1
#define HAVE_LRINT 1
#define HAVE_LRINTF 1
#if !defined(_WIN32)
#define HAVE_ALLOCA_H 1
#endif

/* x86: every SIMD level is built, the CPU picks at run time */
#if defined(__x86_64__) || defined(_M_X64) || defined(__i386__) || defined(_M_IX86)
#define OPUS_HAVE_RTCD 1
#define OPUS_X86_MAY_HAVE_SSE 1
#define OPUS_X86_MAY_HAVE_SSE2 1
#define OPUS_X86_MAY_HAVE_SSE4_1 1
#define OPUS_X86_MAY_HAVE_AVX2 1
#if defined(__x86_64__) || defined(_M_X64)
#define OPUS_X86_PRESUME_SSE 1
#define OPUS_X86_PRESUME_SSE2 1
#endif
#if defined(_MSC_VER)
#define CPU_INFO_BY_C 1
#else
#define CPU_INFO_BY_ASM 1
#endif
#endif

/* ARM: NEON, which every ARMv7 and AArch64 target hxffmpeg builds for has */
#if defined(__aarch64__) || defined(_M_ARM64) || defined(__ARM_NEON) || defined(__ARM_NEON__)
#define OPUS_ARM_MAY_HAVE_NEON_INTR 1
#define OPUS_ARM_PRESUME_NEON_INTR 1
#if defined(__aarch64__) || defined(_M_ARM64)
#define OPUS_ARM_PRESUME_AARCH64_NEON_INTR 1
#endif
#endif

#define PACKAGE_VERSION "1.6.1"

#endif
