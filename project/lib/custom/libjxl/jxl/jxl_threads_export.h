/* hxffmpeg: what CMake's generate_export_header writes for a static library */
#ifndef JXL_THREADS_EXPORT_H_
#define JXL_THREADS_EXPORT_H_

#define JXL_THREADS_EXPORT
#define JXL_THREADS_NO_EXPORT

#ifdef _MSC_VER
#define JXL_THREADS_DEPRECATED __declspec(deprecated)
#else
#define JXL_THREADS_DEPRECATED __attribute__((__deprecated__))
#endif
#define JXL_THREADS_DEPRECATED_EXPORT JXL_THREADS_EXPORT JXL_THREADS_DEPRECATED
#define JXL_THREADS_DEPRECATED_NO_EXPORT JXL_THREADS_NO_EXPORT JXL_THREADS_DEPRECATED

#endif
