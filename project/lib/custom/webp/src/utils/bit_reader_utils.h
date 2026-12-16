/* hxffmpeg: libwebp's header, with the reader's two calls pointed at their renamed names (its macros drop a label) */
#include "../../../../libwebp/src/utils/bit_reader_utils.h"

#ifndef HXFFMPEG_WEBP_BIT_READER_UTILS_H
#define HXFFMPEG_WEBP_BIT_READER_UTILS_H
#if !(BITTRACE > 0)
#undef VP8GetValue
#undef VP8GetSignedValue
#define VP8GetValue(BR, N, L) hxffmpeg_VP8GetValue(BR, N)
#define VP8GetSignedValue(BR, N, L) hxffmpeg_VP8GetSignedValue(BR, N)
uint32_t hxffmpeg_VP8GetValue(VP8BitReader* const br, int num_bits);
int32_t hxffmpeg_VP8GetSignedValue(VP8BitReader* const br, int num_bits);
#endif
#endif
