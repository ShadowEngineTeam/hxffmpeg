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
/* also gdigrab's frames */
#if HXFFMPEG_WITH(1, 0, 1, HXFFMPEG_IMAGES)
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
    &ff_ahx_decoder,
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
    &ff_adpcm_circus_decoder,
    &ff_adpcm_ima_escape_decoder,
    &ff_adpcm_ima_hvqm2_decoder,
    &ff_adpcm_ima_hvqm4_decoder,
    &ff_adpcm_ima_magix_decoder,
    &ff_adpcm_ima_pda_decoder,
    &ff_adpcm_n64_decoder,
    &ff_adpcm_psxc_decoder,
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
#if CONFIG_LIBARIBB24_DECODER
    &ff_libaribb24_decoder,
#endif
#if CONFIG_LIBARIBCAPTION_DECODER
    &ff_libaribcaption_decoder,
#endif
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
#if CONFIG_LIBSVTJPEGXS_DECODER
    &ff_libsvtjpegxs_decoder,
#endif
#if CONFIG_LIBJXL_DECODER && HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_libjxl_decoder,
    &ff_libjxl_anim_decoder,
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
/* Hardware and system decoders, after the software ones so a lookup by codec finds those first */
#if CONFIG_AV1_CUVID_DECODER && HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_av1_cuvid_decoder,
#endif
#if CONFIG_H264_CUVID_DECODER && HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_h264_cuvid_decoder,
#endif
#if CONFIG_HEVC_CUVID_DECODER && HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_hevc_cuvid_decoder,
#endif
#if CONFIG_MJPEG_CUVID_DECODER && HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_mjpeg_cuvid_decoder,
#endif
#if CONFIG_MPEG1_CUVID_DECODER && HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_mpeg1_cuvid_decoder,
#endif
#if CONFIG_MPEG2_CUVID_DECODER && HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_mpeg2_cuvid_decoder,
#endif
#if CONFIG_MPEG4_CUVID_DECODER && HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_mpeg4_cuvid_decoder,
#endif
#if CONFIG_VC1_CUVID_DECODER && HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_vc1_cuvid_decoder,
#endif
#if CONFIG_VP8_CUVID_DECODER && HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_vp8_cuvid_decoder,
#endif
#if CONFIG_VP9_CUVID_DECODER && HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_vp9_cuvid_decoder,
#endif
#if CONFIG_AV1_QSV_DECODER && HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_av1_qsv_decoder,
#endif
#if CONFIG_H264_QSV_DECODER && HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_h264_qsv_decoder,
#endif
#if CONFIG_HEVC_QSV_DECODER && HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_hevc_qsv_decoder,
#endif
#if CONFIG_MJPEG_QSV_DECODER && HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_mjpeg_qsv_decoder,
#endif
#if CONFIG_MPEG2_QSV_DECODER && HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_mpeg2_qsv_decoder,
#endif
#if CONFIG_VC1_QSV_DECODER && HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_vc1_qsv_decoder,
#endif
#if CONFIG_VP8_QSV_DECODER && HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_vp8_qsv_decoder,
#endif
#if CONFIG_VP9_QSV_DECODER && HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_vp9_qsv_decoder,
#endif
#if CONFIG_VVC_QSV_DECODER && HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_vvc_qsv_decoder,
#endif
#if CONFIG_AV1_AMF_DECODER && HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_av1_amf_decoder,
#endif
#if CONFIG_H264_AMF_DECODER && HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_h264_amf_decoder,
#endif
#if CONFIG_HEVC_AMF_DECODER && HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_hevc_amf_decoder,
#endif
#if CONFIG_VP9_AMF_DECODER && HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_vp9_amf_decoder,
#endif
#if CONFIG_H263_V4L2M2M_DECODER && HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_h263_v4l2m2m_decoder,
#endif
#if CONFIG_H264_V4L2M2M_DECODER && HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_h264_v4l2m2m_decoder,
#endif
#if CONFIG_HEVC_V4L2M2M_DECODER && HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_hevc_v4l2m2m_decoder,
#endif
#if CONFIG_MPEG1_V4L2M2M_DECODER && HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_mpeg1_v4l2m2m_decoder,
#endif
#if CONFIG_MPEG2_V4L2M2M_DECODER && HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_mpeg2_v4l2m2m_decoder,
#endif
#if CONFIG_MPEG4_V4L2M2M_DECODER && HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_mpeg4_v4l2m2m_decoder,
#endif
#if CONFIG_VC1_V4L2M2M_DECODER && HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_vc1_v4l2m2m_decoder,
#endif
#if CONFIG_VP8_V4L2M2M_DECODER && HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_vp8_v4l2m2m_decoder,
#endif
#if CONFIG_VP9_V4L2M2M_DECODER && HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_vp9_v4l2m2m_decoder,
#endif
#if CONFIG_AAC_MEDIACODEC_DECODER && HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_aac_mediacodec_decoder,
#endif
#if CONFIG_AMRNB_MEDIACODEC_DECODER && HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_amrnb_mediacodec_decoder,
#endif
#if CONFIG_AMRWB_MEDIACODEC_DECODER && HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_amrwb_mediacodec_decoder,
#endif
#if CONFIG_MP3_MEDIACODEC_DECODER && HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_mp3_mediacodec_decoder,
#endif
#if CONFIG_H264_RKMPP_DECODER && HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_h264_rkmpp_decoder,
#endif
#if CONFIG_HEVC_RKMPP_DECODER && HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_hevc_rkmpp_decoder,
#endif
#if CONFIG_VP8_RKMPP_DECODER && HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_vp8_rkmpp_decoder,
#endif
#if CONFIG_VP9_RKMPP_DECODER && HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_vp9_rkmpp_decoder,
#endif
#if CONFIG_H264_MMAL_DECODER && HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_h264_mmal_decoder,
#endif
#if CONFIG_MPEG2_MMAL_DECODER && HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_mpeg2_mmal_decoder,
#endif
#if CONFIG_MPEG4_MMAL_DECODER && HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_mpeg4_mmal_decoder,
#endif
#if CONFIG_VC1_MMAL_DECODER && HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_vc1_mmal_decoder,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_liblc3_decoder,
#if CONFIG_LIBCODEC2_DECODER
    &ff_libcodec2_decoder,
#endif
#endif
/* Encoders, for hxffmpeg's Recorder (HXFFMPEG_ENCODE) */
#if CONFIG_LIBOPENH264_ENCODER
    &ff_libopenh264_encoder,
#endif
#if CONFIG_LIBKVAZAAR_ENCODER
    &ff_libkvazaar_encoder,
#endif
#if CONFIG_LIBXEVE_ENCODER
    &ff_libxeve_encoder,
#endif
#if CONFIG_LIBOAPV_ENCODER
    &ff_liboapv_encoder,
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
#if CONFIG_APV_VULKAN_ENCODER
    &ff_apv_vulkan_encoder,
#endif
#if CONFIG_FFV1_VULKAN_ENCODER
    &ff_ffv1_vulkan_encoder,
#endif
#if CONFIG_PRORES_KS_VULKAN_ENCODER
    &ff_prores_ks_vulkan_encoder,
#endif
#if CONFIG_H264_RKMPP_ENCODER
    &ff_h264_rkmpp_encoder,
#endif
#if CONFIG_HEVC_RKMPP_ENCODER
    &ff_hevc_rkmpp_encoder,
#endif
#if CONFIG_H263_V4L2M2M_ENCODER
    &ff_h263_v4l2m2m_encoder,
#endif
#if CONFIG_H264_V4L2M2M_ENCODER
    &ff_h264_v4l2m2m_encoder,
#endif
#if CONFIG_HEVC_V4L2M2M_ENCODER
    &ff_hevc_v4l2m2m_encoder,
#endif
#if CONFIG_MPEG4_V4L2M2M_ENCODER
    &ff_mpeg4_v4l2m2m_encoder,
#endif
#if CONFIG_VP8_V4L2M2M_ENCODER
    &ff_vp8_v4l2m2m_encoder,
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
#if CONFIG_LIBSVTJPEGXS_ENCODER
    &ff_libsvtjpegxs_encoder,
#endif
#if CONFIG_LIBJXL_ENCODER
    &ff_libjxl_encoder,
    &ff_libjxl_anim_encoder,
#endif
#if CONFIG_LIBOPUS_ENCODER
    &ff_libopus_encoder,
#endif
#if CONFIG_LIBMP3LAME_ENCODER
    &ff_libmp3lame_encoder,
#endif
#if CONFIG_LIBSHINE_ENCODER
    &ff_libshine_encoder,
#endif
#if CONFIG_LIBTWOLAME_ENCODER
    &ff_libtwolame_encoder,
#endif
#if CONFIG_LIBLC3_ENCODER
    &ff_liblc3_encoder,
#endif
#if CONFIG_LIBCODEC2_ENCODER
    &ff_libcodec2_encoder,
#endif
#if CONFIG_LIBILBC_ENCODER
    &ff_libilbc_encoder,
#endif
#if CONFIG_LIBGSM_ENCODER
    &ff_libgsm_encoder,
    &ff_libgsm_ms_encoder,
#endif
#if CONFIG_LIBSPEEX_ENCODER
    &ff_libspeex_encoder,
#endif
#if CONFIG_LIBOPENCORE_AMRNB_ENCODER
    &ff_libopencore_amrnb_encoder,
#endif
#if CONFIG_LIBVO_AMRWBENC_ENCODER
    &ff_libvo_amrwbenc_encoder,
#endif
/* After FFmpeg's own decoders, which stay the first pick */
#if CONFIG_AAC_AT_DECODER
    &ff_aac_at_decoder,
#endif
#if CONFIG_AC3_AT_DECODER
    &ff_ac3_at_decoder,
#endif
#if CONFIG_ADPCM_IMA_QT_AT_DECODER
    &ff_adpcm_ima_qt_at_decoder,
#endif
#if CONFIG_ALAC_AT_DECODER
    &ff_alac_at_decoder,
#endif
#if CONFIG_AMR_NB_AT_DECODER
    &ff_amr_nb_at_decoder,
#endif
#if CONFIG_EAC3_AT_DECODER
    &ff_eac3_at_decoder,
#endif
#if CONFIG_GSM_MS_AT_DECODER
    &ff_gsm_ms_at_decoder,
#endif
#if CONFIG_ILBC_AT_DECODER
    &ff_ilbc_at_decoder,
#endif
#if CONFIG_MP1_AT_DECODER
    &ff_mp1_at_decoder,
#endif
#if CONFIG_MP2_AT_DECODER
    &ff_mp2_at_decoder,
#endif
#if CONFIG_MP3_AT_DECODER
    &ff_mp3_at_decoder,
#endif
#if CONFIG_PCM_ALAW_AT_DECODER
    &ff_pcm_alaw_at_decoder,
#endif
#if CONFIG_PCM_MULAW_AT_DECODER
    &ff_pcm_mulaw_at_decoder,
#endif
#if CONFIG_QDMC_AT_DECODER
    &ff_qdmc_at_decoder,
#endif
#if CONFIG_QDM2_AT_DECODER
    &ff_qdm2_at_decoder,
#endif
#if CONFIG_LIBOPUS_DECODER
    &ff_libopus_decoder,
#endif
#if CONFIG_LIBVORBIS_DECODER
    &ff_libvorbis_decoder,
#endif
#if CONFIG_LIBSPEEX_DECODER
    &ff_libspeex_decoder,
#endif
#if CONFIG_LIBGSM_DECODER
    &ff_libgsm_decoder,
#endif
#if CONFIG_LIBOPENCORE_AMRNB_DECODER
    &ff_libopencore_amrnb_decoder,
#endif
#if CONFIG_LIBOPENCORE_AMRWB_DECODER
    &ff_libopencore_amrwb_decoder,
#endif
#if CONFIG_LIBGSM_MS_DECODER
    &ff_libgsm_ms_decoder,
#endif
#if CONFIG_LIBILBC_DECODER
    &ff_libilbc_decoder,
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
#if CONFIG_LIBTHEORA_ENCODER
    &ff_libtheora_encoder,
#endif
#if CONFIG_A64MULTI_ENCODER
    &ff_a64multi_encoder,
#endif
#if CONFIG_A64MULTI5_ENCODER
    &ff_a64multi5_encoder,
#endif
#if CONFIG_ALIAS_PIX_ENCODER
    &ff_alias_pix_encoder,
#endif
#if CONFIG_AMV_ENCODER
    &ff_amv_encoder,
#endif
#if CONFIG_ASV1_ENCODER
    &ff_asv1_encoder,
#endif
#if CONFIG_ASV2_ENCODER
    &ff_asv2_encoder,
#endif
#if CONFIG_AVRP_ENCODER
    &ff_avrp_encoder,
#endif
#if CONFIG_AVUI_ENCODER
    &ff_avui_encoder,
#endif
#if CONFIG_BITPACKED_ENCODER
    &ff_bitpacked_encoder,
#endif
#if CONFIG_BMP_ENCODER
    &ff_bmp_encoder,
#endif
#if CONFIG_CINEPAK_ENCODER
    &ff_cinepak_encoder,
#endif
#if CONFIG_CLJR_ENCODER
    &ff_cljr_encoder,
#endif
#if CONFIG_COMFORTNOISE_ENCODER
    &ff_comfortnoise_encoder,
#endif
#if CONFIG_DPX_ENCODER
    &ff_dpx_encoder,
#endif
#if CONFIG_DVVIDEO_ENCODER
    &ff_dvvideo_encoder,
#endif
#if CONFIG_DXV_ENCODER
    &ff_dxv_encoder,
#endif
#if CONFIG_EXR_ENCODER
    &ff_exr_encoder,
#endif
#if CONFIG_FITS_ENCODER
    &ff_fits_encoder,
#endif
#if CONFIG_FLASHSV_ENCODER
    &ff_flashsv_encoder,
#endif
#if CONFIG_FLASHSV2_ENCODER
    &ff_flashsv2_encoder,
#endif
#if CONFIG_FLV_ENCODER
    &ff_flv_encoder,
#endif
#if CONFIG_H261_ENCODER
    &ff_h261_encoder,
#endif
#if CONFIG_H263P_ENCODER
    &ff_h263p_encoder,
#endif
#if CONFIG_JPEG2000_ENCODER
    &ff_jpeg2000_encoder,
#endif
#if CONFIG_JPEGLS_ENCODER
    &ff_jpegls_encoder,
#endif
#if CONFIG_LJPEG_ENCODER
    &ff_ljpeg_encoder,
#endif
#if CONFIG_MPEG1VIDEO_ENCODER
    &ff_mpeg1video_encoder,
#endif
#if CONFIG_MSMPEG4V2_ENCODER
    &ff_msmpeg4v2_encoder,
#endif
#if CONFIG_MSMPEG4V3_ENCODER
    &ff_msmpeg4v3_encoder,
#endif
#if CONFIG_MSRLE_ENCODER
    &ff_msrle_encoder,
#endif
#if CONFIG_MSVIDEO1_ENCODER
    &ff_msvideo1_encoder,
#endif
#if CONFIG_PAM_ENCODER
    &ff_pam_encoder,
#endif
#if CONFIG_PBM_ENCODER
    &ff_pbm_encoder,
#endif
#if CONFIG_PCX_ENCODER
    &ff_pcx_encoder,
#endif
#if CONFIG_PDV_ENCODER
    &ff_pdv_encoder,
#endif
#if CONFIG_PFM_ENCODER
    &ff_pfm_encoder,
#endif
#if CONFIG_PGM_ENCODER
    &ff_pgm_encoder,
#endif
#if CONFIG_PGMYUV_ENCODER
    &ff_pgmyuv_encoder,
#endif
#if CONFIG_PHM_ENCODER
    &ff_phm_encoder,
#endif
#if CONFIG_PPM_ENCODER
    &ff_ppm_encoder,
#endif
#if CONFIG_PRORES_ENCODER
    &ff_prores_encoder,
#endif
#if CONFIG_PRORES_AW_ENCODER
    &ff_prores_aw_encoder,
#endif
#if CONFIG_QTRLE_ENCODER
    &ff_qtrle_encoder,
#endif
#if CONFIG_R10K_ENCODER
    &ff_r10k_encoder,
#endif
#if CONFIG_R210_ENCODER
    &ff_r210_encoder,
#endif
#if CONFIG_ROQ_ENCODER
    &ff_roq_encoder,
#endif
#if CONFIG_RPZA_ENCODER
    &ff_rpza_encoder,
#endif
#if CONFIG_RV10_ENCODER
    &ff_rv10_encoder,
#endif
#if CONFIG_RV20_ENCODER
    &ff_rv20_encoder,
#endif
#if CONFIG_S302M_ENCODER
    &ff_s302m_encoder,
#endif
#if CONFIG_SGI_ENCODER
    &ff_sgi_encoder,
#endif
#if CONFIG_SMC_ENCODER
    &ff_smc_encoder,
#endif
#if CONFIG_SNOW_ENCODER
    &ff_snow_encoder,
#endif
#if CONFIG_SPEEDHQ_ENCODER
    &ff_speedhq_encoder,
#endif
#if CONFIG_SUNRAST_ENCODER
    &ff_sunrast_encoder,
#endif
#if CONFIG_SVQ1_ENCODER
    &ff_svq1_encoder,
#endif
#if CONFIG_TARGA_ENCODER
    &ff_targa_encoder,
#endif
#if CONFIG_TIFF_ENCODER
    &ff_tiff_encoder,
#endif
#if CONFIG_V210_ENCODER
    &ff_v210_encoder,
#endif
#if CONFIG_VBN_ENCODER
    &ff_vbn_encoder,
#endif
#if CONFIG_VC2_ENCODER
    &ff_vc2_encoder,
#endif
#if CONFIG_WBMP_ENCODER
    &ff_wbmp_encoder,
#endif
#if CONFIG_WRAPPED_AVFRAME_ENCODER
    &ff_wrapped_avframe_encoder,
#endif
#if CONFIG_WMV1_ENCODER
    &ff_wmv1_encoder,
#endif
#if CONFIG_WMV2_ENCODER
    &ff_wmv2_encoder,
#endif
#if CONFIG_XBM_ENCODER
    &ff_xbm_encoder,
#endif
#if CONFIG_XFACE_ENCODER
    &ff_xface_encoder,
#endif
#if CONFIG_XWD_ENCODER
    &ff_xwd_encoder,
#endif
#if CONFIG_Y41P_ENCODER
    &ff_y41p_encoder,
#endif
#if CONFIG_YUV4_ENCODER
    &ff_yuv4_encoder,
#endif
#if CONFIG_ZLIB_ENCODER
    &ff_zlib_encoder,
#endif
#if CONFIG_ZMBV_ENCODER
    &ff_zmbv_encoder,
#endif
#if CONFIG_AC3_FIXED_ENCODER
    &ff_ac3_fixed_encoder,
#endif
#if CONFIG_APTX_ENCODER
    &ff_aptx_encoder,
#endif
#if CONFIG_APTX_HD_ENCODER
    &ff_aptx_hd_encoder,
#endif
#if CONFIG_DCA_ENCODER
    &ff_dca_encoder,
#endif
#if CONFIG_DFPWM_ENCODER
    &ff_dfpwm_encoder,
#endif
#if CONFIG_DSD_MSBF_ENCODER
    &ff_dsd_msbf_encoder,
#endif
#if CONFIG_G723_1_ENCODER
    &ff_g723_1_encoder,
#endif
#if CONFIG_HDR_ENCODER
    &ff_hdr_encoder,
#endif
#if CONFIG_MLP_ENCODER
    &ff_mlp_encoder,
#endif
#if CONFIG_MP2FIXED_ENCODER
    &ff_mp2fixed_encoder,
#endif
#if CONFIG_NELLYMOSER_ENCODER
    &ff_nellymoser_encoder,
#endif
#if CONFIG_OPUS_ENCODER
    &ff_opus_encoder,
#endif
#if CONFIG_RA_144_ENCODER
    &ff_ra_144_encoder,
#endif
#if CONFIG_SBC_ENCODER
    &ff_sbc_encoder,
#endif
#if CONFIG_TRUEHD_ENCODER
    &ff_truehd_encoder,
#endif
#if CONFIG_TTA_ENCODER
    &ff_tta_encoder,
#endif
#if CONFIG_VORBIS_ENCODER
    &ff_vorbis_encoder,
#endif
#if CONFIG_WAVPACK_ENCODER
    &ff_wavpack_encoder,
#endif
#if CONFIG_WMAV1_ENCODER
    &ff_wmav1_encoder,
#endif
#if CONFIG_WMAV2_ENCODER
    &ff_wmav2_encoder,
#endif
#if CONFIG_PCM_ALAW_ENCODER
    &ff_pcm_alaw_encoder,
#endif
#if CONFIG_PCM_BLURAY_ENCODER
    &ff_pcm_bluray_encoder,
#endif
#if CONFIG_PCM_DVD_ENCODER
    &ff_pcm_dvd_encoder,
#endif
#if CONFIG_PCM_F32BE_ENCODER
    &ff_pcm_f32be_encoder,
#endif
#if CONFIG_PCM_F32LE_ENCODER
    &ff_pcm_f32le_encoder,
#endif
#if CONFIG_PCM_F64BE_ENCODER
    &ff_pcm_f64be_encoder,
#endif
#if CONFIG_PCM_F64LE_ENCODER
    &ff_pcm_f64le_encoder,
#endif
#if CONFIG_PCM_MULAW_ENCODER
    &ff_pcm_mulaw_encoder,
#endif
#if CONFIG_PCM_S8_ENCODER
    &ff_pcm_s8_encoder,
#endif
#if CONFIG_PCM_S8_PLANAR_ENCODER
    &ff_pcm_s8_planar_encoder,
#endif
#if CONFIG_PCM_S16BE_ENCODER
    &ff_pcm_s16be_encoder,
#endif
#if CONFIG_PCM_S16BE_PLANAR_ENCODER
    &ff_pcm_s16be_planar_encoder,
#endif
#if CONFIG_PCM_S16LE_PLANAR_ENCODER
    &ff_pcm_s16le_planar_encoder,
#endif
#if CONFIG_PCM_S24BE_ENCODER
    &ff_pcm_s24be_encoder,
#endif
#if CONFIG_PCM_S24DAUD_ENCODER
    &ff_pcm_s24daud_encoder,
#endif
#if CONFIG_PCM_S24LE_ENCODER
    &ff_pcm_s24le_encoder,
#endif
#if CONFIG_PCM_S24LE_PLANAR_ENCODER
    &ff_pcm_s24le_planar_encoder,
#endif
#if CONFIG_PCM_S32BE_ENCODER
    &ff_pcm_s32be_encoder,
#endif
#if CONFIG_PCM_S32LE_ENCODER
    &ff_pcm_s32le_encoder,
#endif
#if CONFIG_PCM_S32LE_PLANAR_ENCODER
    &ff_pcm_s32le_planar_encoder,
#endif
#if CONFIG_PCM_S64BE_ENCODER
    &ff_pcm_s64be_encoder,
#endif
#if CONFIG_PCM_S64LE_ENCODER
    &ff_pcm_s64le_encoder,
#endif
#if CONFIG_PCM_U8_ENCODER
    &ff_pcm_u8_encoder,
#endif
#if CONFIG_PCM_U16BE_ENCODER
    &ff_pcm_u16be_encoder,
#endif
#if CONFIG_PCM_U16LE_ENCODER
    &ff_pcm_u16le_encoder,
#endif
#if CONFIG_PCM_U24BE_ENCODER
    &ff_pcm_u24be_encoder,
#endif
#if CONFIG_PCM_U24LE_ENCODER
    &ff_pcm_u24le_encoder,
#endif
#if CONFIG_PCM_U32BE_ENCODER
    &ff_pcm_u32be_encoder,
#endif
#if CONFIG_PCM_U32LE_ENCODER
    &ff_pcm_u32le_encoder,
#endif
#if CONFIG_PCM_VIDC_ENCODER
    &ff_pcm_vidc_encoder,
#endif
#if CONFIG_ROQ_DPCM_ENCODER
    &ff_roq_dpcm_encoder,
#endif
#if CONFIG_ADPCM_ADX_ENCODER
    &ff_adpcm_adx_encoder,
#endif
#if CONFIG_ADPCM_ARGO_ENCODER
    &ff_adpcm_argo_encoder,
#endif
#if CONFIG_ADPCM_G722_ENCODER
    &ff_adpcm_g722_encoder,
#endif
#if CONFIG_ADPCM_G726_ENCODER
    &ff_adpcm_g726_encoder,
#endif
#if CONFIG_ADPCM_G726LE_ENCODER
    &ff_adpcm_g726le_encoder,
#endif
#if CONFIG_ADPCM_IMA_AMV_ENCODER
    &ff_adpcm_ima_amv_encoder,
#endif
#if CONFIG_ADPCM_IMA_ALP_ENCODER
    &ff_adpcm_ima_alp_encoder,
#endif
#if CONFIG_ADPCM_IMA_APM_ENCODER
    &ff_adpcm_ima_apm_encoder,
#endif
#if CONFIG_ADPCM_IMA_QT_ENCODER
    &ff_adpcm_ima_qt_encoder,
#endif
#if CONFIG_ADPCM_IMA_SSI_ENCODER
    &ff_adpcm_ima_ssi_encoder,
#endif
#if CONFIG_ADPCM_IMA_WAV_ENCODER
    &ff_adpcm_ima_wav_encoder,
#endif
#if CONFIG_ADPCM_IMA_WS_ENCODER
    &ff_adpcm_ima_ws_encoder,
#endif
#if CONFIG_ADPCM_MS_ENCODER
    &ff_adpcm_ms_encoder,
#endif
#if CONFIG_ADPCM_SWF_ENCODER
    &ff_adpcm_swf_encoder,
#endif
#if CONFIG_ADPCM_YAMAHA_ENCODER
    &ff_adpcm_yamaha_encoder,
#endif
#if CONFIG_SSA_ENCODER
    &ff_ssa_encoder,
#endif
#if CONFIG_ASS_ENCODER
    &ff_ass_encoder,
#endif
#if CONFIG_DVBSUB_ENCODER
    &ff_dvbsub_encoder,
#endif
#if CONFIG_DVDSUB_ENCODER
    &ff_dvdsub_encoder,
#endif
#if CONFIG_MOVTEXT_ENCODER
    &ff_movtext_encoder,
#endif
#if CONFIG_SRT_ENCODER
    &ff_srt_encoder,
#endif
#if CONFIG_SUBRIP_ENCODER
    &ff_subrip_encoder,
#endif
#if CONFIG_TEXT_ENCODER
    &ff_text_encoder,
#endif
#if CONFIG_TTML_ENCODER
    &ff_ttml_encoder,
#endif
#if CONFIG_WEBVTT_ENCODER
    &ff_webvtt_encoder,
#endif
#if CONFIG_XSUB_ENCODER
    &ff_xsub_encoder,
#endif
#if CONFIG_ILBC_AT_ENCODER
    &ff_ilbc_at_encoder,
#endif
#if CONFIG_PCM_ALAW_AT_ENCODER
    &ff_pcm_alaw_at_encoder,
#endif
#if CONFIG_PCM_MULAW_AT_ENCODER
    &ff_pcm_mulaw_at_encoder,
#endif
#if CONFIG_AAC_MF_ENCODER
    &ff_aac_mf_encoder,
#endif
#if CONFIG_AC3_MF_ENCODER
    &ff_ac3_mf_encoder,
#endif
#if CONFIG_MJPEG_QSV_ENCODER
    &ff_mjpeg_qsv_encoder,
#endif
#if CONFIG_MJPEG_VAAPI_ENCODER
    &ff_mjpeg_vaapi_encoder,
#endif
#if CONFIG_MP3_MF_ENCODER
    &ff_mp3_mf_encoder,
#endif
#if CONFIG_MPEG2_QSV_ENCODER
    &ff_mpeg2_qsv_encoder,
#endif
#if CONFIG_MPEG2_VAAPI_ENCODER
    &ff_mpeg2_vaapi_encoder,
#endif
#if CONFIG_MPEG4_MEDIACODEC_ENCODER
    &ff_mpeg4_mediacodec_encoder,
#endif
#if CONFIG_VP8_VAAPI_ENCODER
    &ff_vp8_vaapi_encoder,
#endif
#if CONFIG_VP9_VAAPI_ENCODER
    &ff_vp9_vaapi_encoder,
#endif
#if CONFIG_VNULL_ENCODER
    &ff_vnull_encoder,
#endif
#if CONFIG_ANULL_ENCODER
    &ff_anull_encoder,
#endif
    NULL };
