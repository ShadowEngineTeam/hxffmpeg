/* liblzma's configuration, for decoding only (FFmpeg's TIFF decoder) */
#define HAVE_CHECK_CRC32 1
#define HAVE_CHECK_CRC64 1
#define HAVE_CHECK_SHA256 1
#define HAVE_DECODERS 1
#define HAVE_DECODER_LZMA1 1
#define HAVE_DECODER_LZMA2 1
#define HAVE_DECODER_DELTA 1
#define HAVE_DECODER_X86 1
#define HAVE_DECODER_POWERPC 1
#define HAVE_DECODER_IA64 1
#define HAVE_DECODER_ARM 1
#define HAVE_DECODER_ARMTHUMB 1
#define HAVE_DECODER_ARM64 1
#define HAVE_DECODER_SPARC 1
#define HAVE_DECODER_RISCV 1
#define HAVE_LZIP_DECODER 1
#define HAVE_MICROLZMA 1
#define HAVE_STDBOOL_H 1
#define HAVE__BOOL 1
#define HAVE_INTTYPES_H 1
#define HAVE_STDINT_H 1
#define HAVE_VISIBILITY 0
/* x86: CRC32 and CRC64 with CLMUL (SSSE3, SSE4.1, PCLMUL), picked at run time, and SSE2 match finding. */
#if defined(__x86_64__) || defined(_M_X64) || defined(__i386__) || defined(_M_IX86)
#define TUKLIB_FAST_UNALIGNED_ACCESS 1
#define HAVE_IMMINTRIN_H 1
#define HAVE__MM_MOVEMASK_EPI8 1
#define HAVE_USABLE_CLMUL 1
#if !defined(_MSC_VER)
#define HAVE_CPUID_H 1
#endif
#endif

/* ARM64: CRC32 instructions, picked at run time where the OS can tell. */
#if defined(__aarch64__) || defined(_M_ARM64)
#define TUKLIB_FAST_UNALIGNED_ACCESS 1
#define HAVE_ARM64_CRC32 1
#if defined(__linux__)
#include <sys/auxv.h>
#if defined(__ANDROID__)
#include <asm/hwcap.h>
#endif
#define HAVE_GETAUXVAL 1
#if defined(HWCAP_CRC32)
#define HAVE_HWCAP_CRC32 1
#endif
#elif defined(__APPLE__)
#define HAVE_SYSCTLBYNAME 1
#endif
#endif
#define TUKLIB_SYMBOL_PREFIX lzma_
#define PACKAGE_NAME "XZ Utils"
#define PACKAGE_URL "https://tukaani.org/xz/"
