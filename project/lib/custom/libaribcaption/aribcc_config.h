/* hxffmpeg: what CMake writes for libaribcaption 1.1.2, drawn with hxffmpeg's FreeType; fonts come from GDI, CoreText or Android's fonts.xml */
#ifndef ARIBCAPTION_ARIBCC_CONFIG_H
#define ARIBCAPTION_ARIBCC_CONFIG_H

#define ARIBCC_VERSION "1.1.2"
#define ARIBCC_VERSION_MAJOR 1
#define ARIBCC_VERSION_MINOR 1
#define ARIBCC_VERSION_PATCH 2

#define ARIBCC_USE_FREETYPE 1
#if defined(_WIN32)
#define ARIBCC_USE_GDI_FONT 1
#elif defined(__APPLE__)
#define ARIBCC_USE_CORETEXT 1
#elif defined(__ANDROID__)
#define ARIBCC_IS_ANDROID 1
#endif

#endif
