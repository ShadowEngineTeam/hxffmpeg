#include "config_components.h"
#include "hxffmpeg_components.h"

static const FFCodec * const codec_list[] = {
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_aasc_decoder,
    &ff_aic_decoder,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_alias_pix_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_agm_decoder,
    &ff_amv_decoder,
    &ff_anm_decoder,
    &ff_ansi_decoder,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_apng_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_apv_decoder,
    &ff_arbc_decoder,
    &ff_argo_decoder,
    &ff_asv1_decoder,
    &ff_asv2_decoder,
    &ff_aura_decoder,
    &ff_aura2_decoder,
    &ff_avrp_decoder,
    &ff_avrn_decoder,
    &ff_avs_decoder,
    &ff_avui_decoder,
    &ff_bethsoftvid_decoder,
    &ff_bfi_decoder,
    &ff_bink_decoder,
    &ff_bitpacked_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_IMAGES)
    &ff_bmp_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_bmv_video_decoder,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_brender_pix_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_c93_decoder,
    &ff_cavs_decoder,
    &ff_cdgraphics_decoder,
    &ff_cdtoons_decoder,
    &ff_cdxl_decoder,
    &ff_cfhd_decoder,
    &ff_cinepak_decoder,
    &ff_clearvideo_decoder,
    &ff_cljr_decoder,
    &ff_cllc_decoder,
    &ff_comfortnoise_decoder,
    &ff_cpia_decoder,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_cri_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_cscd_decoder,
    &ff_cyuv_decoder,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_dds_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_dfa_decoder,
    &ff_dirac_decoder,
    &ff_dnxhd_decoder,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_dpx_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_dsicinvideo_decoder,
    &ff_dvaudio_decoder,
    &ff_dvvideo_decoder,
    &ff_dxa_decoder,
    &ff_dxtory_decoder,
    &ff_dxv_decoder,
    &ff_eacmv_decoder,
    &ff_eamad_decoder,
    &ff_eatgq_decoder,
    &ff_eatgv_decoder,
    &ff_eatqi_decoder,
    &ff_eightbps_decoder,
    &ff_eightsvx_exp_decoder,
    &ff_eightsvx_fib_decoder,
    &ff_escape124_decoder,
    &ff_escape130_decoder,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_exr_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_ffv1_decoder,
    &ff_ffvhuff_decoder,
    &ff_fic_decoder,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_fits_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_flashsv_decoder,
    &ff_flashsv2_decoder,
    &ff_flic_decoder,
    &ff_flv_decoder,
    &ff_fmvc_decoder,
    &ff_fourxm_decoder,
    &ff_fraps_decoder,
    &ff_frwu_decoder,
    &ff_g2m_decoder,
    &ff_gdv_decoder,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_gem_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_IMAGES)
    &ff_gif_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_h261_decoder,
    &ff_h263_decoder,
    &ff_h263i_decoder,
    &ff_h263p_decoder,
#endif
#if HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_h264_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_hap_decoder,
#endif
#if HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_hevc_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_hnm4_video_decoder,
    &ff_hq_hqa_decoder,
    &ff_hqx_decoder,
    &ff_huffyuv_decoder,
    &ff_hymt_decoder,
    &ff_idcin_decoder,
    &ff_iff_ilbm_decoder,
    &ff_imm4_decoder,
    &ff_imm5_decoder,
    &ff_imm6_decoder,
    &ff_indeo2_decoder,
    &ff_indeo3_decoder,
    &ff_indeo4_decoder,
    &ff_indeo5_decoder,
    &ff_interplay_video_decoder,
    &ff_ipu_decoder,
    &ff_jpeg2000_decoder,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_jpegls_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_jv_decoder,
    &ff_kgv1_decoder,
    &ff_kmvc_decoder,
    &ff_lagarith_decoder,
    &ff_lead_decoder,
    &ff_loco_decoder,
    &ff_lscr_decoder,
    &ff_m101_decoder,
    &ff_magicyuv_decoder,
    &ff_mdec_decoder,
    &ff_media100_decoder,
    &ff_mimic_decoder,
    &ff_mjpeg_decoder,
    &ff_mjpegb_decoder,
    &ff_mmvideo_decoder,
    &ff_mobiclip_decoder,
    &ff_motionpixels_decoder,
    &ff_mpeg1video_decoder,
    &ff_mpeg2video_decoder,
    &ff_mpeg4_decoder,
    &ff_mpegvideo_decoder,
    &ff_msa1_decoder,
    &ff_mscc_decoder,
    &ff_msmpeg4v1_decoder,
    &ff_msmpeg4v2_decoder,
    &ff_msmpeg4v3_decoder,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_msp2_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_msrle_decoder,
    &ff_mss1_decoder,
    &ff_mss2_decoder,
    &ff_msvideo1_decoder,
    &ff_mszh_decoder,
    &ff_mts2_decoder,
    &ff_mv30_decoder,
    &ff_mvc1_decoder,
    &ff_mvc2_decoder,
    &ff_mvdv_decoder,
    &ff_mvha_decoder,
    &ff_mwsc_decoder,
    &ff_mxpeg_decoder,
    &ff_notchlc_decoder,
    &ff_nuv_decoder,
    &ff_paf_video_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_IMAGES)
    &ff_pam_decoder,
    &ff_pbm_decoder,
    &ff_pcx_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_pdv_decoder,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_pfm_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_IMAGES)
    &ff_pgm_decoder,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_pgmyuv_decoder,
    &ff_pgx_decoder,
    &ff_phm_decoder,
    &ff_photocd_decoder,
    &ff_pictor_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_pixlet_decoder,
    &ff_png_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_IMAGES)
    &ff_ppm_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_prores_decoder,
    &ff_prores_raw_decoder,
    &ff_prosumer_decoder,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_psd_decoder,
    &ff_ptx_decoder,
    &ff_qdraw_decoder,
    &ff_qoi_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_qpeg_decoder,
    &ff_qtrle_decoder,
    &ff_r10k_decoder,
    &ff_r210_decoder,
    &ff_rasc_decoder,
    &ff_rawvideo_decoder,
    &ff_rka_decoder,
    &ff_rl2_decoder,
    &ff_roq_decoder,
    &ff_rpza_decoder,
    &ff_rscc_decoder,
    &ff_rtv1_decoder,
    &ff_rv10_decoder,
    &ff_rv20_decoder,
    &ff_rv30_decoder,
    &ff_rv40_decoder,
    &ff_rv60_decoder,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_rw2_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_s302m_decoder,
    &ff_sanm_decoder,
    &ff_scpr_decoder,
    &ff_screenpresso_decoder,
    &ff_sga_decoder,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_sgi_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_sgirle_decoder,
    &ff_sheervideo_decoder,
    &ff_simbiosis_imx_decoder,
    &ff_smacker_decoder,
    &ff_smc_decoder,
    &ff_smvjpeg_decoder,
    &ff_snow_decoder,
    &ff_sp5x_decoder,
    &ff_speedhq_decoder,
    &ff_speex_decoder,
    &ff_srgc_decoder,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_sunrast_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_svq1_decoder,
    &ff_svq3_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_IMAGES)
    &ff_targa_decoder,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_targa_y216_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_tdsc_decoder,
#endif
#if HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_theora_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_thp_decoder,
    &ff_tiertexseqvideo_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_IMAGES)
    &ff_tiff_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_tmv_decoder,
    &ff_truemotion1_decoder,
    &ff_truemotion2_decoder,
    &ff_truemotion2rt_decoder,
    &ff_tscc_decoder,
    &ff_tscc2_decoder,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_txd_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_ulti_decoder,
    &ff_utvideo_decoder,
    &ff_v210_decoder,
    &ff_v210x_decoder,
    &ff_vb_decoder,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_vbn_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_vble_decoder,
    &ff_vc1_decoder,
    &ff_vc1image_decoder,
    &ff_vcr1_decoder,
    &ff_vmdvideo_decoder,
    &ff_vmix_decoder,
    &ff_vmnc_decoder,
    &ff_vp3_decoder,
    &ff_vp4_decoder,
    &ff_vp5_decoder,
    &ff_vp6_decoder,
    &ff_vp6a_decoder,
    &ff_vp6f_decoder,
    &ff_vp7_decoder,
#endif
#if HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_vp8_decoder,
    &ff_vp9_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_vqa_decoder,
    &ff_vqc_decoder,
    &ff_vvc_decoder,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_wbmp_decoder,
    &ff_webp_anim_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_IMAGES)
    &ff_webp_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_wcmv_decoder,
    &ff_wrapped_avframe_decoder,
    &ff_wmv1_decoder,
    &ff_wmv2_decoder,
    &ff_wmv3_decoder,
    &ff_wmv3image_decoder,
    &ff_wnv1_decoder,
    &ff_xan_wc3_decoder,
    &ff_xan_wc4_decoder,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_xbm_decoder,
    &ff_xface_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_xl_decoder,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_xpm_decoder,
    &ff_xwd_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_y41p_decoder,
    &ff_ylc_decoder,
    &ff_yop_decoder,
    &ff_yuv4_decoder,
    &ff_zero12v_decoder,
    &ff_zerocodec_decoder,
    &ff_zlib_decoder,
    &ff_zmbv_decoder,
#endif
#if HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_aac_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_aac_fixed_decoder,
    &ff_aac_latm_decoder,
    &ff_ac3_decoder,
    &ff_ac3_fixed_decoder,
    &ff_acelp_kelvin_decoder,
    &ff_alac_decoder,
    &ff_als_decoder,
    &ff_amrnb_decoder,
    &ff_amrwb_decoder,
    &ff_apac_decoder,
    &ff_ape_decoder,
    &ff_aptx_decoder,
    &ff_aptx_hd_decoder,
    &ff_atrac1_decoder,
    &ff_atrac3_decoder,
    &ff_atrac3al_decoder,
    &ff_atrac3p_decoder,
    &ff_atrac3pal_decoder,
    &ff_atrac9_decoder,
    &ff_binkaudio_dct_decoder,
    &ff_binkaudio_rdft_decoder,
    &ff_bmv_audio_decoder,
    &ff_bonk_decoder,
    &ff_cook_decoder,
    &ff_dca_decoder,
    &ff_dfpwm_decoder,
    &ff_dolby_e_decoder,
    &ff_dsd_lsbf_decoder,
    &ff_dsd_msbf_decoder,
    &ff_dsd_lsbf_planar_decoder,
    &ff_dsd_msbf_planar_decoder,
    &ff_dsicinaudio_decoder,
    &ff_dss_sp_decoder,
    &ff_dst_decoder,
    &ff_eac3_decoder,
    &ff_evrc_decoder,
    &ff_fastaudio_decoder,
    &ff_ffwavesynth_decoder,
#endif
#if HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_flac_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_ftr_decoder,
    &ff_g723_1_decoder,
    &ff_g728_decoder,
    &ff_g729_decoder,
    &ff_gsm_decoder,
    &ff_gsm_ms_decoder,
    &ff_hca_decoder,
    &ff_hcom_decoder,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_hdr_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_iac_decoder,
    &ff_ilbc_decoder,
    &ff_imc_decoder,
    &ff_interplay_acm_decoder,
    &ff_mace3_decoder,
    &ff_mace6_decoder,
    &ff_metasound_decoder,
    &ff_misc4_decoder,
    &ff_mlp_decoder,
    &ff_mp1_decoder,
    &ff_mp1float_decoder,
    &ff_mp2_decoder,
    &ff_mp2float_decoder,
#endif
#if HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_mp3float_decoder,
    &ff_mp3_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_mp3adufloat_decoder,
    &ff_mp3adu_decoder,
    &ff_mp3on4float_decoder,
    &ff_mp3on4_decoder,
    &ff_mpc7_decoder,
    &ff_mpc8_decoder,
    &ff_msnsiren_decoder,
    &ff_nellymoser_decoder,
    &ff_on2avc_decoder,
#endif
#if HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_opus_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_osq_decoder,
    &ff_paf_audio_decoder,
    &ff_qcelp_decoder,
    &ff_qdm2_decoder,
    &ff_qdmc_decoder,
    &ff_qoa_decoder,
    &ff_ra_144_decoder,
    &ff_ra_288_decoder,
    &ff_ralf_decoder,
    &ff_sbc_decoder,
    &ff_shorten_decoder,
    &ff_sipr_decoder,
    &ff_siren_decoder,
    &ff_smackaud_decoder,
    &ff_tak_decoder,
    &ff_truehd_decoder,
    &ff_truespeech_decoder,
    &ff_tta_decoder,
    &ff_twinvq_decoder,
    &ff_vmdaudio_decoder,
#endif
#if HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_vorbis_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_wavarc_decoder,
    &ff_wavpack_decoder,
    &ff_wmalossless_decoder,
    &ff_wmapro_decoder,
    &ff_wmav1_decoder,
    &ff_wmav2_decoder,
    &ff_wmavoice_decoder,
    &ff_ws_snd1_decoder,
    &ff_xma1_decoder,
    &ff_xma2_decoder,
    &ff_pcm_alaw_decoder,
    &ff_pcm_bluray_decoder,
    &ff_pcm_dvd_decoder,
    &ff_pcm_dvda_decoder,
    &ff_pcm_f16le_decoder,
    &ff_pcm_f24le_decoder,
    &ff_pcm_f32be_decoder,
#endif
#if HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_pcm_f32le_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_pcm_f64be_decoder,
    &ff_pcm_f64le_decoder,
    &ff_pcm_lxf_decoder,
    &ff_pcm_mulaw_decoder,
    &ff_pcm_s8_decoder,
    &ff_pcm_s8_planar_decoder,
#endif
#if HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_pcm_s16be_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_pcm_s16be_planar_decoder,
#endif
#if HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_pcm_s16le_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_pcm_s16le_planar_decoder,
    &ff_pcm_s24be_decoder,
    &ff_pcm_s24daud_decoder,
#endif
#if HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_pcm_s24le_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_pcm_s24le_planar_decoder,
    &ff_pcm_s32be_decoder,
    &ff_pcm_s32le_decoder,
    &ff_pcm_s32le_planar_decoder,
    &ff_pcm_s64be_decoder,
    &ff_pcm_s64le_decoder,
    &ff_pcm_sga_decoder,
    &ff_pcm_u8_decoder,
    &ff_pcm_u16be_decoder,
    &ff_pcm_u16le_decoder,
    &ff_pcm_u24be_decoder,
    &ff_pcm_u24le_decoder,
    &ff_pcm_u32be_decoder,
    &ff_pcm_u32le_decoder,
    &ff_pcm_vidc_decoder,
    &ff_cbd2_dpcm_decoder,
    &ff_derf_dpcm_decoder,
    &ff_gremlin_dpcm_decoder,
    &ff_interplay_dpcm_decoder,
    &ff_roq_dpcm_decoder,
    &ff_sdx2_dpcm_decoder,
    &ff_sol_dpcm_decoder,
    &ff_xan_dpcm_decoder,
    &ff_wady_dpcm_decoder,
    &ff_adpcm_4xm_decoder,
    &ff_adpcm_adx_decoder,
    &ff_adpcm_afc_decoder,
    &ff_adpcm_agm_decoder,
    &ff_adpcm_aica_decoder,
    &ff_adpcm_argo_decoder,
    &ff_adpcm_ct_decoder,
    &ff_adpcm_dtk_decoder,
    &ff_adpcm_ea_decoder,
    &ff_adpcm_ea_maxis_xa_decoder,
    &ff_adpcm_ea_r1_decoder,
    &ff_adpcm_ea_r2_decoder,
    &ff_adpcm_ea_r3_decoder,
    &ff_adpcm_ea_xas_decoder,
    &ff_adpcm_g722_decoder,
    &ff_adpcm_g726_decoder,
    &ff_adpcm_g726le_decoder,
    &ff_adpcm_ima_acorn_decoder,
    &ff_adpcm_ima_amv_decoder,
    &ff_adpcm_ima_alp_decoder,
    &ff_adpcm_ima_apc_decoder,
    &ff_adpcm_ima_apm_decoder,
    &ff_adpcm_ima_citrix_decoder,
    &ff_adpcm_ima_cunning_decoder,
    &ff_adpcm_ima_dat4_decoder,
    &ff_adpcm_ima_dk3_decoder,
    &ff_adpcm_ima_dk4_decoder,
    &ff_adpcm_ima_ea_eacs_decoder,
    &ff_adpcm_ima_ea_sead_decoder,
    &ff_adpcm_ima_iss_decoder,
    &ff_adpcm_ima_moflex_decoder,
    &ff_adpcm_ima_mtf_decoder,
    &ff_adpcm_ima_oki_decoder,
    &ff_adpcm_ima_qt_decoder,
    &ff_adpcm_ima_rad_decoder,
    &ff_adpcm_ima_ssi_decoder,
    &ff_adpcm_ima_smjpeg_decoder,
    &ff_adpcm_ima_wav_decoder,
    &ff_adpcm_ima_ws_decoder,
    &ff_adpcm_ima_xbox_decoder,
    &ff_adpcm_ms_decoder,
    &ff_adpcm_mtaf_decoder,
    &ff_adpcm_psx_decoder,
    &ff_adpcm_rhetorex_decoder,
    &ff_adpcm_sanyo_decoder,
    &ff_adpcm_sbpro_2_decoder,
    &ff_adpcm_sbpro_3_decoder,
    &ff_adpcm_sbpro_4_decoder,
    &ff_adpcm_swf_decoder,
    &ff_adpcm_thp_decoder,
    &ff_adpcm_thp_le_decoder,
    &ff_adpcm_vima_decoder,
    &ff_adpcm_xa_decoder,
    &ff_adpcm_xmd_decoder,
    &ff_adpcm_yamaha_decoder,
    &ff_adpcm_zork_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_SUBTITLES)
    &ff_ssa_decoder,
    &ff_ass_decoder,
    &ff_ccaption_decoder,
    &ff_dvbsub_decoder,
    &ff_dvdsub_decoder,
    &ff_jacosub_decoder,
    &ff_microdvd_decoder,
    &ff_movtext_decoder,
    &ff_mpl2_decoder,
    &ff_pgssub_decoder,
    &ff_pjs_decoder,
    &ff_realtext_decoder,
    &ff_sami_decoder,
    &ff_srt_decoder,
    &ff_stl_decoder,
    &ff_subrip_decoder,
    &ff_subviewer_decoder,
    &ff_subviewer1_decoder,
    &ff_text_decoder,
    &ff_vplayer_decoder,
    &ff_webvtt_decoder,
    &ff_xsub_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_bintext_decoder,
    &ff_xbin_decoder,
    &ff_idf_decoder,
#endif
#if HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_av1_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_vnull_decoder,
    &ff_anull_decoder,
#endif
#if HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_libdav1d_decoder,
#endif
#if defined(__ANDROID__)
#if HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_h264_mediacodec_decoder,
    &ff_hevc_mediacodec_decoder,
    &ff_av1_mediacodec_decoder,
    &ff_vp8_mediacodec_decoder,
    &ff_vp9_mediacodec_decoder,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_mpeg2_mediacodec_decoder,
    &ff_mpeg4_mediacodec_decoder,
#endif
#endif
/* Encoders, for hxffmpeg's Recorder (HXFFMPEG_ENCODE) */
#if CONFIG_LIBOPENH264_ENCODER
    &ff_libopenh264_encoder,
#endif
#if CONFIG_LIBKVAZAAR_ENCODER
    &ff_libkvazaar_encoder,
#endif
#if CONFIG_AAC_ENCODER
    &ff_aac_encoder,
#endif
#if CONFIG_FLAC_ENCODER
    &ff_flac_encoder,
#endif
#if CONFIG_PCM_S16LE_ENCODER
    &ff_pcm_s16le_encoder,
#endif
#if CONFIG_MJPEG_ENCODER
    &ff_mjpeg_encoder,
#endif
#if CONFIG_PNG_ENCODER
    &ff_png_encoder,
#endif
#if CONFIG_APNG_ENCODER
    &ff_apng_encoder,
#endif
#if CONFIG_GIF_ENCODER
    &ff_gif_encoder,
#endif
#if CONFIG_FFV1_ENCODER
    &ff_ffv1_encoder,
#endif
#if CONFIG_PRORES_KS_ENCODER
    &ff_prores_ks_encoder,
#endif
#if CONFIG_H264_NVENC_ENCODER
    &ff_h264_nvenc_encoder,
#endif
#if CONFIG_H264_VAAPI_ENCODER
    &ff_h264_vaapi_encoder,
#endif
#if CONFIG_H264_VULKAN_ENCODER
    &ff_h264_vulkan_encoder,
#endif
#if CONFIG_H264_MF_ENCODER
    &ff_h264_mf_encoder,
#endif
#if CONFIG_H264_MEDIACODEC_ENCODER
    &ff_h264_mediacodec_encoder,
#endif
#if CONFIG_HEVC_NVENC_ENCODER
    &ff_hevc_nvenc_encoder,
#endif
#if CONFIG_HEVC_VAAPI_ENCODER
    &ff_hevc_vaapi_encoder,
#endif
#if CONFIG_HEVC_VULKAN_ENCODER
    &ff_hevc_vulkan_encoder,
#endif
#if CONFIG_HEVC_MF_ENCODER
    &ff_hevc_mf_encoder,
#endif
#if CONFIG_HEVC_MEDIACODEC_ENCODER
    &ff_hevc_mediacodec_encoder,
#endif
#if CONFIG_AV1_NVENC_ENCODER
    &ff_av1_nvenc_encoder,
#endif
#if CONFIG_AV1_VAAPI_ENCODER
    &ff_av1_vaapi_encoder,
#endif
#if CONFIG_AV1_VULKAN_ENCODER
    &ff_av1_vulkan_encoder,
#endif
#if CONFIG_AV1_MF_ENCODER
    &ff_av1_mf_encoder,
#endif
#if CONFIG_AV1_MEDIACODEC_ENCODER
    &ff_av1_mediacodec_encoder,
#endif
#if CONFIG_VP8_MEDIACODEC_ENCODER
    &ff_vp8_mediacodec_encoder,
#endif
#if CONFIG_VP9_MEDIACODEC_ENCODER
    &ff_vp9_mediacodec_encoder,
#endif
#if CONFIG_H264_VIDEOTOOLBOX_ENCODER
    &ff_h264_videotoolbox_encoder,
#endif
#if CONFIG_HEVC_VIDEOTOOLBOX_ENCODER
    &ff_hevc_videotoolbox_encoder,
#endif
#if CONFIG_PRORES_VIDEOTOOLBOX_ENCODER
    &ff_prores_videotoolbox_encoder,
#endif
#if CONFIG_H264_AMF_ENCODER
    &ff_h264_amf_encoder,
#endif
#if CONFIG_HEVC_AMF_ENCODER
    &ff_hevc_amf_encoder,
#endif
#if CONFIG_AV1_AMF_ENCODER
    &ff_av1_amf_encoder,
#endif
#if CONFIG_H264_QSV_ENCODER
    &ff_h264_qsv_encoder,
#endif
#if CONFIG_HEVC_QSV_ENCODER
    &ff_hevc_qsv_encoder,
#endif
#if CONFIG_AV1_QSV_ENCODER
    &ff_av1_qsv_encoder,
#endif
#if CONFIG_VP9_QSV_ENCODER
    &ff_vp9_qsv_encoder,
#endif
#if CONFIG_H264_D3D12VA_ENCODER
    &ff_h264_d3d12va_encoder,
#endif
#if CONFIG_HEVC_D3D12VA_ENCODER
    &ff_hevc_d3d12va_encoder,
#endif
#if CONFIG_AV1_D3D12VA_ENCODER
    &ff_av1_d3d12va_encoder,
#endif
#if CONFIG_LIBVPX_VP8_ENCODER
    &ff_libvpx_vp8_encoder,
#endif
#if CONFIG_LIBVPX_VP9_ENCODER
    &ff_libvpx_vp9_encoder,
#endif
#if CONFIG_LIBSVTAV1_ENCODER
    &ff_libsvtav1_encoder,
#endif
#if CONFIG_LIBOPUS_ENCODER
    &ff_libopus_encoder,
#endif
#if CONFIG_LIBMP3LAME_ENCODER
    &ff_libmp3lame_encoder,
#endif
#if CONFIG_AAC_AT_ENCODER
    &ff_aac_at_encoder,
#endif
#if CONFIG_ALAC_AT_ENCODER
    &ff_alac_at_encoder,
#endif
#if CONFIG_UTVIDEO_ENCODER
    &ff_utvideo_encoder,
#endif
#if CONFIG_MAGICYUV_ENCODER
    &ff_magicyuv_encoder,
#endif
#if CONFIG_HUFFYUV_ENCODER
    &ff_huffyuv_encoder,
#endif
#if CONFIG_FFVHUFF_ENCODER
    &ff_ffvhuff_encoder,
#endif
#if CONFIG_DNXHD_ENCODER
    &ff_dnxhd_encoder,
#endif
#if CONFIG_CFHD_ENCODER
    &ff_cfhd_encoder,
#endif
#if CONFIG_QOI_ENCODER
    &ff_qoi_encoder,
#endif
#if CONFIG_RAWVIDEO_ENCODER
    &ff_rawvideo_encoder,
#endif
#if CONFIG_HAP_ENCODER
    &ff_hap_encoder,
#endif
#if CONFIG_H263_ENCODER
    &ff_h263_encoder,
#endif
#if CONFIG_MPEG4_ENCODER
    &ff_mpeg4_encoder,
#endif
#if CONFIG_MPEG2VIDEO_ENCODER
    &ff_mpeg2video_encoder,
#endif
#if CONFIG_LIBOPENJPEG_ENCODER
    &ff_libopenjpeg_encoder,
#endif
#if CONFIG_LIBVVENC_ENCODER
    &ff_libvvenc_encoder,
#endif
#if CONFIG_LIBWEBP_ANIM_ENCODER
    &ff_libwebp_anim_encoder,
#endif
#if CONFIG_LIBWEBP_ENCODER
    &ff_libwebp_encoder,
#endif
#if CONFIG_ALAC_ENCODER
    &ff_alac_encoder,
#endif
#if CONFIG_MP2_ENCODER
    &ff_mp2_encoder,
#endif
#if CONFIG_AC3_ENCODER
    &ff_ac3_encoder,
#endif
#if CONFIG_EAC3_ENCODER
    &ff_eac3_encoder,
#endif
#if CONFIG_LIBVORBIS_ENCODER
    &ff_libvorbis_encoder,
#endif
    NULL };
