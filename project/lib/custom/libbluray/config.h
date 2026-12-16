/* hxffmpeg: libbluray's config.h, for every platform, without fonts, libxml2 or fontconfig */
#define VERSION "1.5.2"
#define JDK_HOME ""
#if defined(__x86_64__) || defined(_M_X64)
#define JAVA_ARCH "amd64"
#elif defined(__i386__) || defined(_M_IX86)
#define JAVA_ARCH "i386"
#elif defined(__aarch64__) || defined(_M_ARM64)
#define JAVA_ARCH "aarch64"
#else
#define JAVA_ARCH "arm"
#endif
#ifndef _WIN32
#define HAVE_DIRENT_H 1
#define HAVE_DLFCN_H 1
#define HAVE_STRINGS_H 1
#define HAVE_SYS_TIME_H 1
#define HAVE_PTHREAD_H 1
#endif
#if defined(__linux__) && !defined(__ANDROID__)
#define HAVE_MNTENT_H 1
#endif
