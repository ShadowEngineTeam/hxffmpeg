#include "hxffmpeg_components.h"

static const FFCodecParser * const parser_list[] = {
#if HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_aac_parser,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_aac_latm_parser,
    &ff_ahx_parser,
    &ff_ac3_parser,
    &ff_adx_parser,
    &ff_amr_parser,
    &ff_apv_parser,
#endif
#if HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_av1_parser,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_avs2_parser,
    &ff_avs3_parser,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_IMAGES)
    &ff_bmp_parser,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_cavsvideo_parser,
    &ff_cook_parser,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_cri_parser,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_dca_parser,
    &ff_dirac_parser,
    &ff_dnxhd_parser,
    &ff_dnxuc_parser,
    &ff_dolby_e_parser,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_dpx_parser,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_dvaudio_parser,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_SUBTITLES)
    &ff_dvbsub_parser,
    &ff_dvdsub_parser,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_dvd_nav_parser,
    &ff_evc_parser,
#endif
#if HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_flac_parser,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_ftr_parser,
    &ff_ffv1_parser,
    &ff_g723_1_parser,
    &ff_g729_parser,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_IMAGES)
    &ff_gif_parser,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_gsm_parser,
    &ff_h261_parser,
    &ff_h263_parser,
#endif
#if HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_h264_parser,
    &ff_hevc_parser,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_hdr_parser,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_ipu_parser,
    &ff_jpeg2000_parser,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_jpegxl_parser,
    &ff_jpegxs_parser,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_lcevc_parser,
    &ff_misc4_parser,
    &ff_mjpeg_parser,
    &ff_mlp_parser,
    &ff_mpeg4video_parser,
#endif
#if HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_mpegaudio_parser,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_mpegvideo_parser,
#endif
#if HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_opus_parser,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_prores_parser,
    &ff_png_parser,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_IMAGES)
    &ff_pnm_parser,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_prores_raw_parser,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_qoi_parser,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_rv34_parser,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_rw2_parser,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_sbc_parser,
    &ff_sipr_parser,
    &ff_tak_parser,
    &ff_vc1_parser,
#endif
#if HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_vorbis_parser,
    &ff_vp3_parser,
    &ff_vp8_parser,
    &ff_vp9_parser,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_vvc_parser,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_IMAGES)
    &ff_webp_parser,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_xbm_parser,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_xma_parser,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_xwd_parser,
#endif
    NULL };
