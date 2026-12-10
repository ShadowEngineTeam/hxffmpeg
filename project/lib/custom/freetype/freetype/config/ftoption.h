/* hxffmpeg: FreeType's options, less what libass does not load: compressed (WOFF, gzip, LZW), Mac resource fork
   and SVG fonts */

#include "../../../../freetype/include/freetype/config/ftoption.h"

#undef FT_CONFIG_OPTION_ENVIRONMENT_PROPERTIES
#undef FT_CONFIG_OPTION_USE_LZW
#undef FT_CONFIG_OPTION_USE_ZLIB
#undef FT_CONFIG_OPTION_MAC_FONTS
#undef FT_CONFIG_OPTION_GUESSING_EMBEDDED_RFORK
#undef FT_CONFIG_OPTION_SVG
