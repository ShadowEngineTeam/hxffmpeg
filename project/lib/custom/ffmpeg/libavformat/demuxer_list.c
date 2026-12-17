#include "hxffmpeg_components.h"

static const FFInputFormat * const demuxer_list[] = {
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_aa_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_AUDIO)
    &ff_aac_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_aax_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_AUDIO)
    &ff_ac3_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_ac4_demuxer,
    &ff_ace_demuxer,
    &ff_acm_demuxer,
    &ff_act_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_adf_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_adp_demuxer,
    &ff_ads_demuxer,
    &ff_adx_demuxer,
    &ff_aea_demuxer,
    &ff_afc_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_AUDIO)
    &ff_aiff_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_aix_demuxer,
    &ff_alp_demuxer,
    &ff_amr_demuxer,
    &ff_amrnb_demuxer,
    &ff_amrwb_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_anm_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_apac_demuxer,
    &ff_apc_demuxer,
    &ff_ape_demuxer,
    &ff_apm_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_apng_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_aptx_demuxer,
    &ff_aptx_hd_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_apv_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_SUBTITLES)
    &ff_aqtitle_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_argo_asf_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_argo_brp_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_argo_cvg_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_asf_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_SUBTITLES)
    &ff_ass_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_ast_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_astc_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_AUDIO)
    &ff_au_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_av1_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_avi_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_avr_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_avs_demuxer,
    &ff_avs2_demuxer,
    &ff_avs3_demuxer,
    &ff_bethsoftvid_demuxer,
    &ff_bfi_demuxer,
    &ff_bintext_demuxer,
    &ff_bink_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_binka_demuxer,
    &ff_bit_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_bitpacked_demuxer,
    &ff_bmv_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_bfstm_demuxer,
    &ff_brstm_demuxer,
    &ff_boa_demuxer,
    &ff_bonk_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_c93_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_AUDIO)
    &ff_caf_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_cavsvideo_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_cdg_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_cdxl_demuxer,
    &ff_cine_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_codec2_demuxer,
    &ff_codec2raw_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_concat_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_DASH)
    &ff_dash_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_data_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_daud_demuxer,
    &ff_dcstr_demuxer,
    &ff_derf_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_dfa_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_dfpwm_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_dhav_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_dirac_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_dnxhd_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_dsf_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_dsicin_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_dss_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_AUDIO)
    &ff_dts_demuxer,
    &ff_dtshd_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_dv_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_SUBTITLES)
    &ff_dvbsub_demuxer,
    &ff_dvbtxt_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_dxa_demuxer,
    &ff_ea_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_ea_cdata_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_AUDIO)
    &ff_eac3_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_epaf_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_evc_demuxer,
    &ff_ffmetadata_demuxer,
    &ff_filmstrip_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_fits_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_AUDIO)
    &ff_flac_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_flic_demuxer,
    &ff_flv_demuxer,
    &ff_live_flv_demuxer,
    &ff_fourxm_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_frm_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_fsb_demuxer,
    &ff_fwse_demuxer,
    &ff_g722_demuxer,
    &ff_g723_1_demuxer,
    &ff_g726_demuxer,
    &ff_g726le_demuxer,
    &ff_g728_demuxer,
    &ff_g729_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_gdv_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_genh_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_gif_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_gsm_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_gxf_demuxer,
    &ff_h261_demuxer,
    &ff_h263_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_h264_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_hca_demuxer,
    &ff_hcom_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_hevc_demuxer,
    &ff_hls_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_hnm_demuxer,
    &ff_hxvs_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_iamf_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_ico_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_idcin_demuxer,
    &ff_idf_demuxer,
    &ff_iff_demuxer,
    &ff_ifv_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_ilbc_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_IMAGES)
    &ff_image2_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_image2pipe_demuxer,
    &ff_image2_alias_pix_demuxer,
    &ff_image2_brender_pix_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_FULL)
    &ff_imf_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_ingenient_demuxer,
    &ff_ipmovie_demuxer,
    &ff_ipu_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_ircam_demuxer,
    &ff_iss_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_iv8_demuxer,
    &ff_ivf_demuxer,
    &ff_ivr_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_SUBTITLES)
    &ff_jacosub_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_jv_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_jpeg_mpf_demuxer,
    &ff_jpegxl_anim_demuxer,
    &ff_ktx_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_kux_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_kvag_demuxer,
    &ff_laf_demuxer,
    &ff_lc3_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_lmlm4_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_AUDIO)
    &ff_loas_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_luodat_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_SUBTITLES)
    &ff_lrc_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_lvf_demuxer,
    &ff_lxf_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_m4v_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_mca_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_SUBTITLES)
    &ff_mcc_demuxer,
#endif
#if HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_matroska_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_mgsts_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_SUBTITLES)
    &ff_microdvd_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_mjpeg_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_mjpeg_2000_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_AUDIO)
    &ff_mlp_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_mlv_demuxer,
    &ff_mm_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_mmf_demuxer,
    &ff_mods_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_moflex_demuxer,
#endif
#if HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_mov_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_AUDIO)
    &ff_mp3_demuxer,
    &ff_mpc_demuxer,
    &ff_mpc8_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_mpegps_demuxer,
    &ff_mpegts_demuxer,
    &ff_mpegtsraw_demuxer,
    &ff_mpegvideo_demuxer,
    &ff_mpjpeg_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_SUBTITLES)
    &ff_mpl2_demuxer,
    &ff_mpsub_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_msf_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_msnwc_tcp_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_msp_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_mtaf_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_mtv_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_musx_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_mv_demuxer,
    &ff_mvi_demuxer,
    &ff_mvr_demuxer,
    &ff_mxf_demuxer,
    &ff_mxg_demuxer,
    &ff_nc_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_nistsphere_demuxer,
    &ff_nsp_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_nsv_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_nut_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_nuv_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_obu_demuxer,
#endif
#if HXFFMPEG_WITH(1, 1, 1, 0)
    &ff_ogg_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_oma_demuxer,
    &ff_osq_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_paf_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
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
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_pdv_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_SUBTITLES)
    &ff_pjs_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_pmp_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_pp_bnk_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_pva_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_pvf_demuxer,
    &ff_qcp_demuxer,
    &ff_qoa_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_r3d_demuxer,
    &ff_rawvideo_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_SUBTITLES)
    &ff_rcwt_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_SUBTITLES)
    &ff_realtext_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_redspark_demuxer,
    &ff_rka_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_rl2_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_rm_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_roq_demuxer,
    &ff_rpl_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_rsd_demuxer,
    &ff_rso_demuxer,
    &ff_s337m_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_SUBTITLES)
    &ff_sami_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_sbc_demuxer,
    &ff_sbg_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_SUBTITLES)
    &ff_scc_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_scd_demuxer,
    &ff_sdns_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_sdr2_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_sds_demuxer,
    &ff_sdx_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_segafilm_demuxer,
    &ff_ser_demuxer,
    &ff_sga_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_shorten_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_siff_demuxer,
    &ff_simbiosis_imx_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_sln_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_smacker_demuxer,
    &ff_smjpeg_demuxer,
    &ff_smush_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_sol_demuxer,
    &ff_sox_demuxer,
    &ff_spdif_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_SUBTITLES)
    &ff_srt_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_str_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_SUBTITLES)
    &ff_stl_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_SUBTITLES)
    &ff_subviewer1_demuxer,
    &ff_subviewer_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_SUBTITLES)
    &ff_sup_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_svag_demuxer,
    &ff_svs_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_swf_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_tak_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_SUBTITLES)
    &ff_tedcaptions_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_thp_demuxer,
    &ff_threedostr_demuxer,
    &ff_tiertexseq_demuxer,
    &ff_tmv_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_AUDIO)
    &ff_truehd_demuxer,
    &ff_tta_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_txd_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_tty_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_ty_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_usm_demuxer,
    &ff_v210_demuxer,
    &ff_v210x_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_vag_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_vc1_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_vc1t_demuxer,
    &ff_vividas_demuxer,
    &ff_vivo_demuxer,
    &ff_vmd_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_SUBTITLES)
    &ff_vobsub_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_AUDIO)
    &ff_voc_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_vpk_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_SUBTITLES)
    &ff_vplayer_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_vqf_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_vvc_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_w64_demuxer,
    &ff_wady_demuxer,
    &ff_wavarc_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_AUDIO)
    &ff_wav_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_wc3_demuxer,
    &ff_webm_dash_manifest_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_webp_anim_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_SUBTITLES)
    &ff_webvtt_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_wsaud_demuxer,
    &ff_wsd_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_wsvqa_demuxer,
    &ff_wtv_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_wve_demuxer,
    &ff_wv_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_AUDIO)
    &ff_xa_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_xbin_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_xmd_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_xmv_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_AUDIO)
    &ff_xvag_demuxer,
    &ff_xwma_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 1, 0)
    &ff_yop_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_yuv4mpegpipe_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_IMAGES)
    &ff_image_bmp_pipe_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_image_cri_pipe_demuxer,
    &ff_image_dds_pipe_demuxer,
    &ff_image_dpx_pipe_demuxer,
    &ff_image_exr_pipe_demuxer,
    &ff_image_gem_pipe_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_IMAGES)
    &ff_image_gif_pipe_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_image_hdr_pipe_demuxer,
    &ff_image_j2k_pipe_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_IMAGES)
    &ff_image_jpeg_pipe_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_image_jpegls_pipe_demuxer,
    &ff_image_jpegxl_pipe_demuxer,
    &ff_image_jpegxs_pipe_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_IMAGES)
    &ff_image_pam_pipe_demuxer,
    &ff_image_pbm_pipe_demuxer,
    &ff_image_pcx_pipe_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_image_pfm_pipe_demuxer,
    &ff_image_pgmyuv_pipe_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_IMAGES)
    &ff_image_pgm_pipe_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_image_pgx_pipe_demuxer,
    &ff_image_phm_pipe_demuxer,
    &ff_image_photocd_pipe_demuxer,
    &ff_image_pictor_pipe_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_IMAGES)
    &ff_image_png_pipe_demuxer,
    &ff_image_ppm_pipe_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_image_psd_pipe_demuxer,
    &ff_image_qdraw_pipe_demuxer,
    &ff_image_qoi_pipe_demuxer,
    &ff_image_rw2_pipe_demuxer,
    &ff_image_sgi_pipe_demuxer,
    &ff_image_svg_pipe_demuxer,
    &ff_image_sunrast_pipe_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_IMAGES)
    &ff_image_tiff_pipe_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_image_vbn_pipe_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_IMAGES)
    &ff_image_webp_pipe_demuxer,
#endif
#if HXFFMPEG_WITH(0, 0, 0, HXFFMPEG_IMAGES)
    &ff_image_xbm_pipe_demuxer,
    &ff_image_xpm_pipe_demuxer,
    &ff_image_xwd_pipe_demuxer,
#endif
#if HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_AUDIO)
    &ff_libgme_demuxer,
    &ff_libopenmpt_demuxer,
    &ff_libmodplug_demuxer,
#endif
#if !defined(__EMSCRIPTEN__) && HXFFMPEG_WITH(1, 0, 1, 0)
    &ff_rtp_demuxer,
    &ff_rtsp_demuxer,
    &ff_sap_demuxer,
    &ff_sdp_demuxer,
#endif
    NULL };
