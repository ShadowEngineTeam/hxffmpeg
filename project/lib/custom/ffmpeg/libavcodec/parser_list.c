static const FFCodecParser * const parser_list[] = {
    &ff_aac_parser,
    &ff_aac_latm_parser,
    &ff_ac3_parser,
    &ff_adx_parser,
    &ff_amr_parser,
    &ff_apv_parser,
    &ff_av1_parser,
    &ff_avs2_parser,
    &ff_avs3_parser,
#if HXFFMPEG_IMAGES
    &ff_bmp_parser,
#endif
    &ff_cavsvideo_parser,
    &ff_cook_parser,
#if HXFFMPEG_IMAGES
    &ff_cri_parser,
#endif
    &ff_dca_parser,
    &ff_dirac_parser,
    &ff_dnxhd_parser,
    &ff_dnxuc_parser,
    &ff_dolby_e_parser,
#if HXFFMPEG_IMAGES
    &ff_dpx_parser,
#endif
    &ff_dvaudio_parser,
#if HXFFMPEG_SUBTITLES
    &ff_dvbsub_parser,
    &ff_dvdsub_parser,
#endif
    &ff_dvd_nav_parser,
    &ff_evc_parser,
    &ff_flac_parser,
    &ff_ftr_parser,
    &ff_ffv1_parser,
    &ff_g723_1_parser,
    &ff_g729_parser,
#if HXFFMPEG_IMAGES
    &ff_gif_parser,
#endif
    &ff_gsm_parser,
    &ff_h261_parser,
    &ff_h263_parser,
    &ff_h264_parser,
    &ff_hevc_parser,
#if HXFFMPEG_IMAGES
    &ff_hdr_parser,
#endif
    &ff_ipu_parser,
    &ff_jpeg2000_parser,
#if HXFFMPEG_IMAGES
    &ff_jpegxl_parser,
    &ff_jpegxs_parser,
#endif
    &ff_lcevc_parser,
    &ff_misc4_parser,
    &ff_mjpeg_parser,
    &ff_mlp_parser,
    &ff_mpeg4video_parser,
    &ff_mpegaudio_parser,
    &ff_mpegvideo_parser,
    &ff_opus_parser,
    &ff_prores_parser,
    &ff_png_parser,
#if HXFFMPEG_IMAGES
    &ff_pnm_parser,
#endif
    &ff_prores_raw_parser,
#if HXFFMPEG_IMAGES
    &ff_qoi_parser,
#endif
    &ff_rv34_parser,
#if HXFFMPEG_IMAGES
    &ff_rw2_parser,
#endif
    &ff_sbc_parser,
    &ff_sipr_parser,
    &ff_tak_parser,
    &ff_vc1_parser,
    &ff_vorbis_parser,
    &ff_vp3_parser,
    &ff_vp8_parser,
    &ff_vp9_parser,
    &ff_vvc_parser,
#if HXFFMPEG_IMAGES
    &ff_webp_parser,
    &ff_xbm_parser,
#endif
    &ff_xma_parser,
#if HXFFMPEG_IMAGES
    &ff_xwd_parser,
#endif
    NULL };
