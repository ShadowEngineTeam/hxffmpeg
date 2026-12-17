/* gzread.c undefines z_gzgetc before defining it, which drops the rename header's name for it */
#include "zlib.h"
#undef gzgetc
#define gzgetc hxffmpeg_z_gzgetc
#include "gzread.c"
