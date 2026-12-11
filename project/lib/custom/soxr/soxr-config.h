#if !defined soxr_config_included
#define soxr_config_included

/* SSE and AVX kernels on x86, chosen at run time; plain C elsewhere */
#if defined(__x86_64__) || defined(_M_X64) || defined(__i386__) || defined(_M_IX86)
#define SOXR_X86 1
#else
#define SOXR_X86 0
#endif

#define AVCODEC_FOUND 0
#define AVUTIL_FOUND 0
#define WITH_PFFFT SOXR_X86

#define HAVE_FENV_H 1
#define HAVE_STDBOOL_H 1
#define HAVE_STDINT_H 1
#define HAVE_LRINT 1
#define HAVE_BIGENDIAN 0

#define WITH_CR32 1
#define WITH_CR32S SOXR_X86
#define WITH_CR64 1
#define WITH_CR64S SOXR_X86
#define WITH_VR32 1

#define WITH_HI_PREC_CLOCK 1
#define WITH_FLOAT_STD_PREC_CLOCK 0
#define WITH_DEV_TRACE 0

#endif
