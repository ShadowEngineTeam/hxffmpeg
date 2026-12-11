/* hxffmpeg: FreeType's options, less what libass does not load: LZW, Mac resource fork and SVG fonts. WOFF and gzip
   fonts inflate with FFmpeg's zlib */

#include "../../../../freetype/include/freetype/config/ftoption.h"

#undef FT_CONFIG_OPTION_ENVIRONMENT_PROPERTIES
#undef FT_CONFIG_OPTION_USE_LZW
#undef FT_CONFIG_OPTION_MAC_FONTS
#undef FT_CONFIG_OPTION_GUESSING_EMBEDDED_RFORK
#undef FT_CONFIG_OPTION_SVG

#define FT_CONFIG_OPTION_SYSTEM_ZLIB
