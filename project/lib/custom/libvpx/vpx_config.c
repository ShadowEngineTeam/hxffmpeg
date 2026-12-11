/* hxffmpeg: what libvpx's configure writes */
#include "vpx/vpx_codec.h"
static const char *const cfg = "--disable-vp8-decoder --disable-vp9-decoder --enable-runtime-cpu-detect --disable-avx512";
const char *vpx_codec_build_config(void) { return cfg; }
