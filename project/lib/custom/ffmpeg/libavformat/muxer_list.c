#include "config.h"
#include "config_components.h"
static const FFOutputFormat * const muxer_list[] = {
/* Muxers, for hxffmpeg's Recorder (HXFFMPEG_ENCODE) */
#if CONFIG_MOV_MUXER
    &ff_mov_muxer,
#endif
#if CONFIG_MP4_MUXER
    &ff_mp4_muxer,
#endif
#if CONFIG_MATROSKA_MUXER
    &ff_matroska_muxer,
#endif
#if CONFIG_WEBM_MUXER
    &ff_webm_muxer,
#endif
#if CONFIG_GIF_MUXER
    &ff_gif_muxer,
#endif
#if CONFIG_APNG_MUXER
    &ff_apng_muxer,
#endif
#if CONFIG_WAV_MUXER
    &ff_wav_muxer,
#endif
#if CONFIG_MP3_MUXER
    &ff_mp3_muxer,
#endif
#if CONFIG_OGG_MUXER
    &ff_ogg_muxer,
#endif
#if CONFIG_OPUS_MUXER
    &ff_opus_muxer,
#endif
#if CONFIG_FLAC_MUXER
    &ff_flac_muxer,
#endif
#if CONFIG_ADTS_MUXER
    &ff_adts_muxer,
#endif
#if CONFIG_LATM_MUXER
    &ff_latm_muxer,
#endif
#if CONFIG_IMAGE2_MUXER
    &ff_image2_muxer,
#endif
#if CONFIG_WEBP_MUXER
    &ff_webp_muxer,
#endif
#if CONFIG_AVI_MUXER
    &ff_avi_muxer,
#endif
#if CONFIG_FLV_MUXER
    &ff_flv_muxer,
#endif
#if CONFIG_MPEGTS_MUXER
    &ff_mpegts_muxer,
#endif
#if CONFIG_IVF_MUXER
    &ff_ivf_muxer,
#endif
    NULL };
