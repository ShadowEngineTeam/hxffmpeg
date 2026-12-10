static const FFInputFormat * const demuxer_list[] = {
#if HXFFMPEG_AUDIO
    &ff_aa_demuxer,
    &ff_aac_demuxer,
    &ff_aax_demuxer,
    &ff_ac3_demuxer,
    &ff_ac4_demuxer,
    &ff_ace_demuxer,
    &ff_acm_demuxer,
    &ff_act_demuxer,
#endif
    &ff_adf_demuxer,
#if HXFFMPEG_AUDIO
    &ff_adp_demuxer,
    &ff_ads_demuxer,
    &ff_adx_demuxer,
    &ff_aea_demuxer,
    &ff_afc_demuxer,
    &ff_aiff_demuxer,
    &ff_aix_demuxer,
    &ff_alp_demuxer,
    &ff_amr_demuxer,
    &ff_amrnb_demuxer,
    &ff_amrwb_demuxer,
#endif
    &ff_anm_demuxer,
#if HXFFMPEG_AUDIO
    &ff_apac_demuxer,
    &ff_apc_demuxer,
    &ff_ape_demuxer,
    &ff_apm_demuxer,
#endif
#if HXFFMPEG_IMAGES
    &ff_apng_demuxer,
#endif
#if HXFFMPEG_AUDIO
    &ff_aptx_demuxer,
    &ff_aptx_hd_demuxer,
#endif
    &ff_apv_demuxer,
#if HXFFMPEG_SUBTITLES
    &ff_aqtitle_demuxer,
#endif
#if HXFFMPEG_AUDIO
    &ff_argo_asf_demuxer,
#endif
    &ff_argo_brp_demuxer,
#if HXFFMPEG_AUDIO
    &ff_argo_cvg_demuxer,
#endif
    &ff_asf_demuxer,
#if HXFFMPEG_SUBTITLES
    &ff_ass_demuxer,
#endif
#if HXFFMPEG_AUDIO
    &ff_ast_demuxer,
#endif
#if HXFFMPEG_IMAGES
    &ff_astc_demuxer,
#endif
#if HXFFMPEG_AUDIO
    &ff_au_demuxer,
#endif
    &ff_av1_demuxer,
    &ff_avi_demuxer,
#if HXFFMPEG_AUDIO
    &ff_avr_demuxer,
#endif
    &ff_avs_demuxer,
    &ff_avs2_demuxer,
    &ff_avs3_demuxer,
    &ff_bethsoftvid_demuxer,
    &ff_bfi_demuxer,
    &ff_bintext_demuxer,
    &ff_bink_demuxer,
#if HXFFMPEG_AUDIO
    &ff_binka_demuxer,
    &ff_bit_demuxer,
#endif
    &ff_bitpacked_demuxer,
    &ff_bmv_demuxer,
#if HXFFMPEG_AUDIO
    &ff_bfstm_demuxer,
    &ff_brstm_demuxer,
    &ff_boa_demuxer,
    &ff_bonk_demuxer,
#endif
    &ff_c93_demuxer,
#if HXFFMPEG_AUDIO
    &ff_caf_demuxer,
#endif
    &ff_cavsvideo_demuxer,
    &ff_cdg_demuxer,
    &ff_cdxl_demuxer,
    &ff_cine_demuxer,
#if HXFFMPEG_AUDIO
    &ff_codec2_demuxer,
    &ff_codec2raw_demuxer,
#endif
    &ff_concat_demuxer,
#if HXFFMPEG_DASH
    &ff_dash_demuxer,
#endif
    &ff_data_demuxer,
#if HXFFMPEG_AUDIO
    &ff_daud_demuxer,
    &ff_dcstr_demuxer,
    &ff_derf_demuxer,
#endif
    &ff_dfa_demuxer,
#if HXFFMPEG_AUDIO
    &ff_dfpwm_demuxer,
#endif
    &ff_dhav_demuxer,
    &ff_dirac_demuxer,
    &ff_dnxhd_demuxer,
#if HXFFMPEG_AUDIO
    &ff_dsf_demuxer,
#endif
    &ff_dsicin_demuxer,
#if HXFFMPEG_AUDIO
    &ff_dss_demuxer,
    &ff_dts_demuxer,
    &ff_dtshd_demuxer,
#endif
    &ff_dv_demuxer,
#if HXFFMPEG_SUBTITLES
    &ff_dvbsub_demuxer,
    &ff_dvbtxt_demuxer,
#endif
    &ff_dxa_demuxer,
    &ff_ea_demuxer,
#if HXFFMPEG_AUDIO
    &ff_ea_cdata_demuxer,
    &ff_eac3_demuxer,
    &ff_epaf_demuxer,
#endif
    &ff_evc_demuxer,
    &ff_ffmetadata_demuxer,
    &ff_filmstrip_demuxer,
#if HXFFMPEG_IMAGES
    &ff_fits_demuxer,
#endif
#if HXFFMPEG_AUDIO
    &ff_flac_demuxer,
#endif
    &ff_flic_demuxer,
    &ff_flv_demuxer,
    &ff_live_flv_demuxer,
    &ff_fourxm_demuxer,
#if HXFFMPEG_IMAGES
    &ff_frm_demuxer,
#endif
#if HXFFMPEG_AUDIO
    &ff_fsb_demuxer,
    &ff_fwse_demuxer,
    &ff_g722_demuxer,
    &ff_g723_1_demuxer,
    &ff_g726_demuxer,
    &ff_g726le_demuxer,
    &ff_g728_demuxer,
    &ff_g729_demuxer,
#endif
    &ff_gdv_demuxer,
#if HXFFMPEG_AUDIO
    &ff_genh_demuxer,
#endif
#if HXFFMPEG_IMAGES
    &ff_gif_demuxer,
#endif
#if HXFFMPEG_AUDIO
    &ff_gsm_demuxer,
#endif
    &ff_gxf_demuxer,
    &ff_h261_demuxer,
    &ff_h263_demuxer,
    &ff_h264_demuxer,
#if HXFFMPEG_AUDIO
    &ff_hca_demuxer,
    &ff_hcom_demuxer,
#endif
    &ff_hevc_demuxer,
    &ff_hls_demuxer,
    &ff_hnm_demuxer,
    &ff_hxvs_demuxer,
#if HXFFMPEG_AUDIO
    &ff_iamf_demuxer,
#endif
#if HXFFMPEG_IMAGES
    &ff_ico_demuxer,
#endif
    &ff_idcin_demuxer,
    &ff_idf_demuxer,
    &ff_iff_demuxer,
    &ff_ifv_demuxer,
#if HXFFMPEG_AUDIO
    &ff_ilbc_demuxer,
#endif
#if HXFFMPEG_IMAGES
    &ff_image2_demuxer,
    &ff_image2pipe_demuxer,
    &ff_image2_alias_pix_demuxer,
    &ff_image2_brender_pix_demuxer,
#endif
#if HXFFMPEG_FULL
    &ff_imf_demuxer,
#endif
    &ff_ingenient_demuxer,
    &ff_ipmovie_demuxer,
    &ff_ipu_demuxer,
#if HXFFMPEG_AUDIO
    &ff_ircam_demuxer,
    &ff_iss_demuxer,
#endif
    &ff_iv8_demuxer,
    &ff_ivf_demuxer,
    &ff_ivr_demuxer,
#if HXFFMPEG_SUBTITLES
    &ff_jacosub_demuxer,
#endif
    &ff_jv_demuxer,
#if HXFFMPEG_IMAGES
    &ff_jpeg_mpf_demuxer,
    &ff_jpegxl_anim_demuxer,
    &ff_ktx_demuxer,
#endif
    &ff_kux_demuxer,
#if HXFFMPEG_AUDIO
    &ff_kvag_demuxer,
    &ff_laf_demuxer,
    &ff_lc3_demuxer,
#endif
    &ff_lmlm4_demuxer,
#if HXFFMPEG_AUDIO
    &ff_loas_demuxer,
#endif
    &ff_luodat_demuxer,
#if HXFFMPEG_SUBTITLES
    &ff_lrc_demuxer,
#endif
    &ff_lvf_demuxer,
    &ff_lxf_demuxer,
    &ff_m4v_demuxer,
#if HXFFMPEG_AUDIO
    &ff_mca_demuxer,
#endif
#if HXFFMPEG_SUBTITLES
    &ff_mcc_demuxer,
#endif
    &ff_matroska_demuxer,
    &ff_mgsts_demuxer,
#if HXFFMPEG_SUBTITLES
    &ff_microdvd_demuxer,
#endif
    &ff_mjpeg_demuxer,
    &ff_mjpeg_2000_demuxer,
#if HXFFMPEG_AUDIO
    &ff_mlp_demuxer,
#endif
    &ff_mlv_demuxer,
    &ff_mm_demuxer,
#if HXFFMPEG_AUDIO
    &ff_mmf_demuxer,
    &ff_mods_demuxer,
#endif
    &ff_moflex_demuxer,
    &ff_mov_demuxer,
#if HXFFMPEG_AUDIO
    &ff_mp3_demuxer,
    &ff_mpc_demuxer,
    &ff_mpc8_demuxer,
#endif
    &ff_mpegps_demuxer,
    &ff_mpegts_demuxer,
    &ff_mpegtsraw_demuxer,
    &ff_mpegvideo_demuxer,
    &ff_mpjpeg_demuxer,
#if HXFFMPEG_SUBTITLES
    &ff_mpl2_demuxer,
    &ff_mpsub_demuxer,
#endif
#if HXFFMPEG_AUDIO
    &ff_msf_demuxer,
#endif
    &ff_msnwc_tcp_demuxer,
#if HXFFMPEG_IMAGES
    &ff_msp_demuxer,
#endif
#if HXFFMPEG_AUDIO
    &ff_mtaf_demuxer,
#endif
    &ff_mtv_demuxer,
#if HXFFMPEG_AUDIO
    &ff_musx_demuxer,
#endif
    &ff_mv_demuxer,
    &ff_mvi_demuxer,
    &ff_mvr_demuxer,
    &ff_mxf_demuxer,
    &ff_mxg_demuxer,
    &ff_nc_demuxer,
#if HXFFMPEG_AUDIO
    &ff_nistsphere_demuxer,
    &ff_nsp_demuxer,
#endif
    &ff_nsv_demuxer,
    &ff_nut_demuxer,
    &ff_nuv_demuxer,
    &ff_obu_demuxer,
    &ff_ogg_demuxer,
#if HXFFMPEG_AUDIO
    &ff_oma_demuxer,
    &ff_osq_demuxer,
#endif
    &ff_paf_demuxer,
#if HXFFMPEG_AUDIO
    &ff_pcm_alaw_demuxer,
    &ff_pcm_mulaw_demuxer,
    &ff_pcm_vidc_demuxer,
    &ff_pcm_f64be_demuxer,
    &ff_pcm_f64le_demuxer,
    &ff_pcm_f32be_demuxer,
    &ff_pcm_f32le_demuxer,
    &ff_pcm_s32be_demuxer,
    &ff_pcm_s32le_demuxer,
    &ff_pcm_s24be_demuxer,
    &ff_pcm_s24le_demuxer,
    &ff_pcm_s16be_demuxer,
    &ff_pcm_s16le_demuxer,
    &ff_pcm_s8_demuxer,
    &ff_pcm_u32be_demuxer,
    &ff_pcm_u32le_demuxer,
    &ff_pcm_u24be_demuxer,
    &ff_pcm_u24le_demuxer,
    &ff_pcm_u16be_demuxer,
    &ff_pcm_u16le_demuxer,
    &ff_pcm_u8_demuxer,
#endif
    &ff_pdv_demuxer,
#if HXFFMPEG_SUBTITLES
    &ff_pjs_demuxer,
#endif
    &ff_pmp_demuxer,
#if HXFFMPEG_AUDIO
    &ff_pp_bnk_demuxer,
#endif
    &ff_pva_demuxer,
#if HXFFMPEG_AUDIO
    &ff_pvf_demuxer,
    &ff_qcp_demuxer,
    &ff_qoa_demuxer,
#endif
    &ff_r3d_demuxer,
    &ff_rawvideo_demuxer,
#if HXFFMPEG_SUBTITLES
    &ff_rcwt_demuxer,
    &ff_realtext_demuxer,
#endif
#if HXFFMPEG_AUDIO
    &ff_redspark_demuxer,
    &ff_rka_demuxer,
#endif
    &ff_rl2_demuxer,
    &ff_rm_demuxer,
    &ff_roq_demuxer,
    &ff_rpl_demuxer,
#if HXFFMPEG_AUDIO
    &ff_rsd_demuxer,
    &ff_rso_demuxer,
    &ff_s337m_demuxer,
#endif
#if HXFFMPEG_SUBTITLES
    &ff_sami_demuxer,
#endif
#if HXFFMPEG_AUDIO
    &ff_sbc_demuxer,
    &ff_sbg_demuxer,
#endif
#if HXFFMPEG_SUBTITLES
    &ff_scc_demuxer,
#endif
#if HXFFMPEG_AUDIO
    &ff_scd_demuxer,
    &ff_sdns_demuxer,
#endif
    &ff_sdr2_demuxer,
#if HXFFMPEG_AUDIO
    &ff_sds_demuxer,
    &ff_sdx_demuxer,
#endif
    &ff_segafilm_demuxer,
    &ff_ser_demuxer,
    &ff_sga_demuxer,
#if HXFFMPEG_AUDIO
    &ff_shorten_demuxer,
#endif
    &ff_siff_demuxer,
    &ff_simbiosis_imx_demuxer,
#if HXFFMPEG_AUDIO
    &ff_sln_demuxer,
#endif
    &ff_smacker_demuxer,
    &ff_smjpeg_demuxer,
    &ff_smush_demuxer,
#if HXFFMPEG_AUDIO
    &ff_sol_demuxer,
    &ff_sox_demuxer,
    &ff_spdif_demuxer,
#endif
#if HXFFMPEG_SUBTITLES
    &ff_srt_demuxer,
#endif
    &ff_str_demuxer,
#if HXFFMPEG_SUBTITLES
    &ff_stl_demuxer,
    &ff_subviewer1_demuxer,
    &ff_subviewer_demuxer,
    &ff_sup_demuxer,
#endif
#if HXFFMPEG_AUDIO
    &ff_svag_demuxer,
    &ff_svs_demuxer,
#endif
    &ff_swf_demuxer,
#if HXFFMPEG_AUDIO
    &ff_tak_demuxer,
#endif
#if HXFFMPEG_SUBTITLES
    &ff_tedcaptions_demuxer,
#endif
    &ff_thp_demuxer,
    &ff_threedostr_demuxer,
    &ff_tiertexseq_demuxer,
    &ff_tmv_demuxer,
#if HXFFMPEG_AUDIO
    &ff_truehd_demuxer,
    &ff_tta_demuxer,
#endif
#if HXFFMPEG_IMAGES
    &ff_txd_demuxer,
#endif
    &ff_tty_demuxer,
    &ff_ty_demuxer,
    &ff_usm_demuxer,
    &ff_v210_demuxer,
    &ff_v210x_demuxer,
#if HXFFMPEG_AUDIO
    &ff_vag_demuxer,
#endif
    &ff_vc1_demuxer,
    &ff_vc1t_demuxer,
    &ff_vividas_demuxer,
    &ff_vivo_demuxer,
    &ff_vmd_demuxer,
#if HXFFMPEG_SUBTITLES
    &ff_vobsub_demuxer,
#endif
#if HXFFMPEG_AUDIO
    &ff_voc_demuxer,
    &ff_vpk_demuxer,
#endif
#if HXFFMPEG_SUBTITLES
    &ff_vplayer_demuxer,
#endif
#if HXFFMPEG_AUDIO
    &ff_vqf_demuxer,
#endif
    &ff_vvc_demuxer,
#if HXFFMPEG_AUDIO
    &ff_w64_demuxer,
    &ff_wady_demuxer,
    &ff_wavarc_demuxer,
    &ff_wav_demuxer,
#endif
    &ff_wc3_demuxer,
    &ff_webm_dash_manifest_demuxer,
#if HXFFMPEG_IMAGES
    &ff_webp_anim_demuxer,
#endif
#if HXFFMPEG_SUBTITLES
    &ff_webvtt_demuxer,
#endif
#if HXFFMPEG_AUDIO
    &ff_wsaud_demuxer,
    &ff_wsd_demuxer,
#endif
    &ff_wsvqa_demuxer,
    &ff_wtv_demuxer,
#if HXFFMPEG_AUDIO
    &ff_wve_demuxer,
    &ff_wv_demuxer,
    &ff_xa_demuxer,
#endif
    &ff_xbin_demuxer,
#if HXFFMPEG_AUDIO
    &ff_xmd_demuxer,
#endif
    &ff_xmv_demuxer,
#if HXFFMPEG_AUDIO
    &ff_xvag_demuxer,
    &ff_xwma_demuxer,
#endif
    &ff_yop_demuxer,
    &ff_yuv4mpegpipe_demuxer,
#if HXFFMPEG_IMAGES
    &ff_image_bmp_pipe_demuxer,
    &ff_image_cri_pipe_demuxer,
    &ff_image_dds_pipe_demuxer,
    &ff_image_dpx_pipe_demuxer,
    &ff_image_exr_pipe_demuxer,
    &ff_image_gem_pipe_demuxer,
    &ff_image_gif_pipe_demuxer,
    &ff_image_hdr_pipe_demuxer,
    &ff_image_j2k_pipe_demuxer,
    &ff_image_jpeg_pipe_demuxer,
    &ff_image_jpegls_pipe_demuxer,
    &ff_image_jpegxl_pipe_demuxer,
    &ff_image_jpegxs_pipe_demuxer,
    &ff_image_pam_pipe_demuxer,
    &ff_image_pbm_pipe_demuxer,
    &ff_image_pcx_pipe_demuxer,
    &ff_image_pfm_pipe_demuxer,
    &ff_image_pgmyuv_pipe_demuxer,
    &ff_image_pgm_pipe_demuxer,
    &ff_image_pgx_pipe_demuxer,
    &ff_image_phm_pipe_demuxer,
    &ff_image_photocd_pipe_demuxer,
    &ff_image_pictor_pipe_demuxer,
    &ff_image_png_pipe_demuxer,
    &ff_image_ppm_pipe_demuxer,
    &ff_image_psd_pipe_demuxer,
    &ff_image_qdraw_pipe_demuxer,
    &ff_image_qoi_pipe_demuxer,
    &ff_image_rw2_pipe_demuxer,
    &ff_image_sgi_pipe_demuxer,
    &ff_image_svg_pipe_demuxer,
    &ff_image_sunrast_pipe_demuxer,
    &ff_image_tiff_pipe_demuxer,
    &ff_image_vbn_pipe_demuxer,
    &ff_image_webp_pipe_demuxer,
    &ff_image_xbm_pipe_demuxer,
    &ff_image_xpm_pipe_demuxer,
    &ff_image_xwd_pipe_demuxer,
#endif
    NULL };
