/* MSVC keeps calls under a constant false condition in debug builds, where FFmpeg counts on the compiler dropping
   them: stand-ins for what is not built, never called */
#include "config.h"
#include "config_components.h"
#include "libavcodec/h261.h"
#include "libavcodec/rv10dec.h"
#include "libavcodec/wmv2dec.h"
#include "libavformat/dv.h"

#if !CONFIG_H261_DECODER && !CONFIG_H261_ENCODER
void ff_h261_loop_filter(struct MpegEncContext *s) {}
#endif

#if !CONFIG_RV10_DECODER && !CONFIG_RV20_DECODER
int ff_rv_decode_dc(struct H263DecContext *const h, int n) { return 0; }
#endif

#if !CONFIG_WMV2_DECODER
void ff_wmv2_add_mb(MpegEncContext *s, int16_t block[6][64], uint8_t *dest_y, uint8_t *dest_cb, uint8_t *dest_cr) {}
#endif

#if !CONFIG_DV_DEMUXER
void ff_dv_ts_reset(DVDemuxContext *c, int64_t ts_video) {}
#endif
