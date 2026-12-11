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
    NULL };
