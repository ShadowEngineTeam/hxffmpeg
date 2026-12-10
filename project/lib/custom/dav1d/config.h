#ifndef HXFFMPEG_DAV1D_CONFIG_H
#define HXFFMPEG_DAV1D_CONFIG_H
/*
 * dav1d's configuration for hxffmpeg, the same file for every target, written by hand from its meson.build: whatever
 * differs between targets is decided here from the compiler's own macros.
 */

#if (defined(__x86_64__) || defined(_M_X64)) && !defined(_M_ARM64EC)
#define ARCH_X86_64 1
#else
#define ARCH_X86_64 0
#endif
#if defined(__i386__) || defined(_M_IX86)
#define ARCH_X86_32 1
#else
#define ARCH_X86_32 0
#endif
#define ARCH_X86 (ARCH_X86_32 || ARCH_X86_64)
#if defined(__aarch64__) || defined(_M_ARM64)
#define ARCH_AARCH64 1
#else
#define ARCH_AARCH64 0
#endif
#if defined(__arm__) || defined(_M_ARM)
#define ARCH_ARM 1
#else
#define ARCH_ARM 0
#endif
#define ARCH_LOONGARCH 0
#define ARCH_LOONGARCH32 0
#define ARCH_LOONGARCH64 0
#define ARCH_PPC64LE 0
#define ARCH_RISCV 0
#define ARCH_RV32 0
#define ARCH_RV64 0
#define ENDIANNESS_BIG 0

/* x86 uses its NASM assembly (dav1d-files.xml assembles it; HXFFMPEG_NO_NASM goes without), ARMv7 and AArch64 theirs
   (GNU as syntax, so never on Windows) */
#if ARCH_X86
#if defined(HXFFMPEG_NO_NASM)
#define HAVE_ASM 0
#else
#define HAVE_ASM 1
#endif
#elif ARCH_AARCH64 || ARCH_ARM
#if defined(_WIN32)
#define HAVE_ASM 0
#else
#define HAVE_ASM 1
#endif
#else
#define HAVE_ASM 0
#endif

#define CONFIG_8BPC 1
#define CONFIG_16BPC 1
#define CONFIG_ASM_DEBUG 0
#define CONFIG_LOG 1
/* Leaves out the C of what the build's baseline assembly always does, in optimised builds, as meson's default */
#if defined(__OPTIMIZE__) || (defined(_MSC_VER) && !defined(_DEBUG))
#define TRIM_DSP_FUNCTIONS HAVE_ASM
#else
#define TRIM_DSP_FUNCTIONS 0
#endif

#if defined(_WIN32)
#ifndef _WIN32_WINNT
#define _WIN32_WINNT 0x0601
#endif
#ifndef UNICODE
#define UNICODE 1
#endif
#ifndef _UNICODE
#define _UNICODE 1
#endif
#ifndef __USE_MINGW_ANSI_STDIO
#define __USE_MINGW_ANSI_STDIO 1
#endif
#define _CRT_DECLARE_NONSTDC_NAMES 1
#define HAVE_CLOCK_GETTIME 0
#define HAVE_SIGACTION 0
#define HAVE_POSIX_MEMALIGN 0
#define HAVE_MEMALIGN 0
#define HAVE_ALIGNED_ALLOC 0
#define HAVE_UNISTD_H 0
#define HAVE_IO_H 1
#else
#define HAVE_CLOCK_GETTIME 1
#define HAVE_SIGACTION 1
#define HAVE_POSIX_MEMALIGN 1
#if defined(__linux__)
#define HAVE_MEMALIGN 1
#else
#define HAVE_MEMALIGN 0
#endif
#define HAVE_ALIGNED_ALLOC 0
#define HAVE_UNISTD_H 1
#define HAVE_IO_H 0
#endif
#define HAVE_SYS_TYPES_H 1
#define HAVE_C11_GENERIC 1

#if defined(__linux__) && !defined(__ANDROID__)
#define HAVE_DLSYM 1
#define HAVE_PTHREAD_GETAFFINITY_NP 1
#define HAVE_PTHREAD_SETAFFINITY_NP 1
#else
#define HAVE_DLSYM 0
#define HAVE_PTHREAD_GETAFFINITY_NP 0
#define HAVE_PTHREAD_SETAFFINITY_NP 0
#endif
#if defined(__linux__) || defined(__APPLE__)
#define HAVE_PTHREAD_SETNAME_NP 1
#else
#define HAVE_PTHREAD_SETNAME_NP 0
#endif
#define HAVE_PTHREAD_SET_NAME_NP 0
#define HAVE_PTHREAD_NP_H 0
#if defined(__linux__)
#define HAVE_GETAUXVAL 1
#else
#define HAVE_GETAUXVAL 0
#endif
#define HAVE_ELF_AUX_INFO 0

/* Symbols take a leading underscore on Apple's platforms and 32-bit Windows */
#if defined(__APPLE__) || (defined(_WIN32) && ARCH_X86_32)
#define PREFIX 1
#endif

/* ARM assembly: what meson finds the assembler takes */
#if (ARCH_AARCH64 || ARCH_ARM) && (defined(__PIC__) || defined(__pic__))
#define PIC 3
#endif
#if defined(__APPLE__) || defined(_WIN32) || defined(__clang__)
#define HAVE_AS_FUNC 0
#else
#define HAVE_AS_FUNC 1
#endif
#if ARCH_AARCH64
#define HAVE_AS_ARCH_DIRECTIVE 1
#define AS_ARCH_LEVEL armv8.6-a+crc
#define HAVE_AS_ARCHEXT_DOTPROD_DIRECTIVE 1
#define HAVE_AS_ARCHEXT_I8MM_DIRECTIVE 1
#define HAVE_AS_ARCHEXT_SVE_DIRECTIVE 1
#define HAVE_AS_ARCHEXT_SVE2_DIRECTIVE 1
#define HAVE_DOTPROD 1
#define HAVE_I8MM 1
#define HAVE_SVE 1
#define HAVE_SVE2 1
#else
#define HAVE_AS_ARCH_DIRECTIVE 0
#define HAVE_AS_ARCHEXT_DOTPROD_DIRECTIVE 0
#define HAVE_AS_ARCHEXT_I8MM_DIRECTIVE 0
#define HAVE_AS_ARCHEXT_SVE_DIRECTIVE 0
#define HAVE_AS_ARCHEXT_SVE2_DIRECTIVE 0
#define HAVE_DOTPROD 0
#define HAVE_I8MM 0
#define HAVE_SVE 0
#define HAVE_SVE2 0
#endif

#endif
