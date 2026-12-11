#define OPJ_PACKAGE_VERSION "2.5.4"

#if defined(_WIN32)
#define OPJ_HAVE__ALIGNED_MALLOC
#elif defined(__APPLE__)
#define OPJ_HAVE_FSEEKO ON
#define OPJ_HAVE_POSIX_MEMALIGN
#else
#define OPJ_HAVE_FSEEKO ON
#define OPJ_HAVE_MALLOC_H
#define OPJ_HAVE_MEMALIGN
#define OPJ_HAVE_POSIX_MEMALIGN
#endif

#if !defined(_POSIX_C_SOURCE) && !defined(_WIN32)
#define _POSIX_C_SOURCE 200112L
#endif

#if defined(__APPLE__) && defined(__BIG_ENDIAN__)
#define OPJ_BIG_ENDIAN
#endif
