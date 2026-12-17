/* hxffmpeg: libvmaf's config.h, without CUDA or the float features */
#if defined(__x86_64__) || defined(_M_X64) || defined(__i386__) || defined(_M_IX86)
#define ARCH_X86 1
#if defined(__x86_64__) || defined(_M_X64)
#define ARCH_X86_64 1
/* MSVC does not compile adm_avx512.c, which subscripts __m128i */
#if !defined(_MSC_VER) || defined(__clang__)
#define HAVE_AVX512 1
#endif
#else
#define ARCH_X86_32 1
#endif
#elif defined(__aarch64__) || defined(_M_ARM64)
#define ARCH_AARCH64 1
#endif
#define VMAF_FLOAT_FEATURES 0
#define VMAF_BUILT_IN_MODELS 1
