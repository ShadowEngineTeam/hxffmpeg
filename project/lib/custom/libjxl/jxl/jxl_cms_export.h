/* hxffmpeg: what CMake's generate_export_header writes for a static library */
#ifndef JXL_CMS_EXPORT_H_
#define JXL_CMS_EXPORT_H_

#define JXL_CMS_EXPORT
#define JXL_CMS_NO_EXPORT

#ifdef _MSC_VER
#define JXL_CMS_DEPRECATED __declspec(deprecated)
#else
#define JXL_CMS_DEPRECATED __attribute__((__deprecated__))
#endif
#define JXL_CMS_DEPRECATED_EXPORT JXL_CMS_EXPORT JXL_CMS_DEPRECATED
#define JXL_CMS_DEPRECATED_NO_EXPORT JXL_CMS_NO_EXPORT JXL_CMS_DEPRECATED

#endif
