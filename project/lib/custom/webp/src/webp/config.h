#ifndef WEBP_CONFIG_H_
#define WEBP_CONFIG_H_

#if defined(__GNUC__) || defined(__clang__)
#define HAVE_BUILTIN_BSWAP16 1
#define HAVE_BUILTIN_BSWAP32 1
#define HAVE_BUILTIN_BSWAP64 1
#endif
#ifndef _WIN32
#define HAVE_UNISTD_H 1
#endif

#define PACKAGE "WebP"
#define PACKAGE_VERSION "1.6.0"
#define VERSION "1.6.0"

/* SIMD files are built for every x86 or ARM target; the CPU is checked at run time */
#if defined(__x86_64__) || defined(_M_X64) || defined(__i386__) || defined(_M_IX86)
#define WEBP_HAVE_SSE2 1
#define WEBP_HAVE_SSE41 1
#define WEBP_HAVE_AVX2 1
#elif defined(__aarch64__) || defined(_M_ARM64) || defined(__arm__)
#define WEBP_HAVE_NEON 1
#if defined(__arm__) && defined(__linux__)
#define WEBP_HAVE_NEON_RTCD 1
#endif
#endif

#define WEBP_NEAR_LOSSLESS 1
#define WEBP_USE_THREAD 1

#endif
