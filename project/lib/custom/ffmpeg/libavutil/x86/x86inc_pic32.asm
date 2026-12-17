; hxffmpeg: generated for x86inc.asm's 32-bit position-independent mode from
; FFmpeg's x86 assembly. Do not edit by hand.

; The names FFmpeg's x86 assembly gives its own read-only data. A name that is
; already a macro (a cextern, a const or an argument) is left alone.
%macro pic32_define_all 0
    %ifndef ARG_VAR_SHUFFE
        %define ARG_VAR_SHUFFE (pic32_reg + $ARG_VAR_SHUFFE - hxffmpeg_pic32_anchor)
        %define pic32_on_ARG_VAR_SHUFFE
    %endif
    %ifndef CLASSIFY_SHUFFE
        %define CLASSIFY_SHUFFE (pic32_reg + $CLASSIFY_SHUFFE - hxffmpeg_pic32_anchor)
        %define pic32_on_CLASSIFY_SHUFFE
    %endif
    %ifndef bilinear_filter_vb_m
        %define bilinear_filter_vb_m (pic32_reg + $bilinear_filter_vb_m - hxffmpeg_pic32_anchor)
        %define pic32_on_bilinear_filter_vb_m
    %endif
    %ifndef bilinear_filter_vw_m
        %define bilinear_filter_vw_m (pic32_reg + $bilinear_filter_vw_m - hxffmpeg_pic32_anchor)
        %define pic32_on_bilinear_filter_vw_m
    %endif
    %ifndef clip_10bit
        %define clip_10bit (pic32_reg + $clip_10bit - hxffmpeg_pic32_anchor)
        %define pic32_on_clip_10bit
    %endif
    %ifndef coeff16_0
        %define coeff16_0 (pic32_reg + $coeff16_0 - hxffmpeg_pic32_anchor)
        %define pic32_on_coeff16_0
    %endif
    %ifndef coeff16_1
        %define coeff16_1 (pic32_reg + $coeff16_1 - hxffmpeg_pic32_anchor)
        %define pic32_on_coeff16_1
    %endif
    %ifndef coeff8_0
        %define coeff8_0 (pic32_reg + $coeff8_0 - hxffmpeg_pic32_anchor)
        %define pic32_on_coeff8_0
    %endif
    %ifndef coeff8_1
        %define coeff8_1 (pic32_reg + $coeff8_1 - hxffmpeg_pic32_anchor)
        %define pic32_on_coeff8_1
    %endif
    %ifndef coeff8_2
        %define coeff8_2 (pic32_reg + $coeff8_2 - hxffmpeg_pic32_anchor)
        %define pic32_on_coeff8_2
    %endif
    %ifndef coeff8_3
        %define coeff8_3 (pic32_reg + $coeff8_3 - hxffmpeg_pic32_anchor)
        %define pic32_on_coeff8_3
    %endif
    %ifndef col_16x16
        %define col_16x16 (pic32_reg + $col_16x16 - hxffmpeg_pic32_anchor)
        %define pic32_on_col_16x16
    %endif
    %ifndef col_8x8
        %define col_8x8 (pic32_reg + $col_8x8 - hxffmpeg_pic32_anchor)
        %define pic32_on_col_8x8
    %endif
    %ifndef convert_to_unsigned_10bit
        %define convert_to_unsigned_10bit (pic32_reg + $convert_to_unsigned_10bit - hxffmpeg_pic32_anchor)
        %define pic32_on_convert_to_unsigned_10bit
    %endif
    %ifndef costabs
        %define costabs (pic32_reg + $costabs - hxffmpeg_pic32_anchor)
        %define pic32_on_costabs
    %endif
    %ifndef d40000
        %define d40000 (pic32_reg + $d40000 - hxffmpeg_pic32_anchor)
        %define pic32_on_d40000
    %endif
    %ifndef d8_mult_odd
        %define d8_mult_odd (pic32_reg + $d8_mult_odd - hxffmpeg_pic32_anchor)
        %define pic32_on_d8_mult_odd
    %endif
    %ifndef dd15
        %define dd15 (pic32_reg + $dd15 - hxffmpeg_pic32_anchor)
        %define pic32_on_dd15
    %endif
    %ifndef dd448
        %define dd448 (pic32_reg + $dd448 - hxffmpeg_pic32_anchor)
        %define pic32_on_dd448
    %endif
    %ifndef default_16x16
        %define default_16x16 (pic32_reg + $default_16x16 - hxffmpeg_pic32_anchor)
        %define pic32_on_default_16x16
    %endif
    %ifndef default_32x32
        %define default_32x32 (pic32_reg + $default_32x32 - hxffmpeg_pic32_anchor)
        %define pic32_on_default_32x32
    %endif
    %ifndef default_8x8
        %define default_8x8 (pic32_reg + $default_8x8 - hxffmpeg_pic32_anchor)
        %define pic32_on_default_8x8
    %endif
    %ifndef depad
        %define depad (pic32_reg + $depad - hxffmpeg_pic32_anchor)
        %define pic32_on_depad
    %endif
    %ifndef depad2
        %define depad2 (pic32_reg + $depad2 - hxffmpeg_pic32_anchor)
        %define pic32_on_depad2
    %endif
    %ifndef dw1
        %define dw1 (pic32_reg + $dw1 - hxffmpeg_pic32_anchor)
        %define pic32_on_dw1
    %endif
    %ifndef dw3
        %define dw3 (pic32_reg + $dw3 - hxffmpeg_pic32_anchor)
        %define pic32_on_dw3
    %endif
    %ifndef dw5
        %define dw5 (pic32_reg + $dw5 - hxffmpeg_pic32_anchor)
        %define pic32_on_dw5
    %endif
    %ifndef factor_p11_n4
        %define factor_p11_n4 (pic32_reg + $factor_p11_n4 - hxffmpeg_pic32_anchor)
        %define pic32_on_factor_p11_n4
    %endif
    %ifndef factor_p1_n1
        %define factor_p1_n1 (pic32_reg + $factor_p1_n1 - hxffmpeg_pic32_anchor)
        %define pic32_on_factor_p1_n1
    %endif
    %ifndef factor_p5_p4
        %define factor_p5_p4 (pic32_reg + $factor_p5_p4 - hxffmpeg_pic32_anchor)
        %define pic32_on_factor_p5_p4
    %endif
    %ifndef filter4_h4_shuf
        %define filter4_h4_shuf (pic32_reg + $filter4_h4_shuf - hxffmpeg_pic32_anchor)
        %define pic32_on_filter4_h4_shuf
    %endif
    %ifndef filter4_h6_shuf
        %define filter4_h6_shuf (pic32_reg + $filter4_h6_shuf - hxffmpeg_pic32_anchor)
        %define pic32_on_filter4_h6_shuf
    %endif
    %ifndef filter4_h_perm0
        %define filter4_h_perm0 (pic32_reg + $filter4_h_perm0 - hxffmpeg_pic32_anchor)
        %define pic32_on_filter4_h_perm0
    %endif
    %ifndef filter4_h_perm1
        %define filter4_h_perm1 (pic32_reg + $filter4_h_perm1 - hxffmpeg_pic32_anchor)
        %define pic32_on_filter4_h_perm1
    %endif
    %ifndef filter_h2_shuf
        %define filter_h2_shuf (pic32_reg + $filter_h2_shuf - hxffmpeg_pic32_anchor)
        %define pic32_on_filter_h2_shuf
    %endif
    %ifndef filter_h4_shuf1
        %define filter_h4_shuf1 (pic32_reg + $filter_h4_shuf1 - hxffmpeg_pic32_anchor)
        %define pic32_on_filter_h4_shuf1
    %endif
    %ifndef filter_h4_shuf2
        %define filter_h4_shuf2 (pic32_reg + $filter_h4_shuf2 - hxffmpeg_pic32_anchor)
        %define pic32_on_filter_h4_shuf2
    %endif
    %ifndef filter_h6_shuf1
        %define filter_h6_shuf1 (pic32_reg + $filter_h6_shuf1 - hxffmpeg_pic32_anchor)
        %define pic32_on_filter_h6_shuf1
    %endif
    %ifndef filter_h6_shuf2
        %define filter_h6_shuf2 (pic32_reg + $filter_h6_shuf2 - hxffmpeg_pic32_anchor)
        %define pic32_on_filter_h6_shuf2
    %endif
    %ifndef filter_h6_shuf3
        %define filter_h6_shuf3 (pic32_reg + $filter_h6_shuf3 - hxffmpeg_pic32_anchor)
        %define pic32_on_filter_h6_shuf3
    %endif
    %ifndef flt2p15
        %define flt2p15 (pic32_reg + $flt2p15 - hxffmpeg_pic32_anchor)
        %define pic32_on_flt2p15
    %endif
    %ifndef flt2p31
        %define flt2p31 (pic32_reg + $flt2p31 - hxffmpeg_pic32_anchor)
        %define pic32_on_flt2p31
    %endif
    %ifndef flt2pm31
        %define flt2pm31 (pic32_reg + $flt2pm31 - hxffmpeg_pic32_anchor)
        %define pic32_on_flt2pm31
    %endif
    %ifndef four
        %define four (pic32_reg + $four - hxffmpeg_pic32_anchor)
        %define pic32_on_four
    %endif
    %ifndef fourtap_filter4_b_m
        %define fourtap_filter4_b_m (pic32_reg + $fourtap_filter4_b_m - hxffmpeg_pic32_anchor)
        %define pic32_on_fourtap_filter4_b_m
    %endif
    %ifndef fourtap_filter_b_m
        %define fourtap_filter_b_m (pic32_reg + $fourtap_filter_b_m - hxffmpeg_pic32_anchor)
        %define pic32_on_fourtap_filter_b_m
    %endif
    %ifndef fourtap_filter_v_m
        %define fourtap_filter_v_m (pic32_reg + $fourtap_filter_v_m - hxffmpeg_pic32_anchor)
        %define pic32_on_fourtap_filter_v_m
    %endif
    %ifndef gbrp_shuf
        %define gbrp_shuf (pic32_reg + $gbrp_shuf - hxffmpeg_pic32_anchor)
        %define pic32_on_gbrp_shuf
    %endif
    %ifndef hevc_epel_filters_avx2_10
        %define hevc_epel_filters_avx2_10 (pic32_reg + $hevc_epel_filters_avx2_10 - hxffmpeg_pic32_anchor)
        %define pic32_on_hevc_epel_filters_avx2_10
    %endif
    %ifndef hevc_epel_filters_avx2_8
        %define hevc_epel_filters_avx2_8 (pic32_reg + $hevc_epel_filters_avx2_8 - hxffmpeg_pic32_anchor)
        %define pic32_on_hevc_epel_filters_avx2_8
    %endif
    %ifndef hevc_epel_filters_sse4_10
        %define hevc_epel_filters_sse4_10 (pic32_reg + $hevc_epel_filters_sse4_10 - hxffmpeg_pic32_anchor)
        %define pic32_on_hevc_epel_filters_sse4_10
    %endif
    %ifndef hevc_epel_filters_sse4_12
        %define hevc_epel_filters_sse4_12 (pic32_reg + $hevc_epel_filters_sse4_12 - hxffmpeg_pic32_anchor)
        %define pic32_on_hevc_epel_filters_sse4_12
    %endif
    %ifndef hevc_epel_filters_sse4_8
        %define hevc_epel_filters_sse4_8 (pic32_reg + $hevc_epel_filters_sse4_8 - hxffmpeg_pic32_anchor)
        %define pic32_on_hevc_epel_filters_sse4_8
    %endif
    %ifndef hevc_qpel_filters_avx2_10
        %define hevc_qpel_filters_avx2_10 (pic32_reg + $hevc_qpel_filters_avx2_10 - hxffmpeg_pic32_anchor)
        %define pic32_on_hevc_qpel_filters_avx2_10
    %endif
    %ifndef hevc_qpel_filters_avx2_8
        %define hevc_qpel_filters_avx2_8 (pic32_reg + $hevc_qpel_filters_avx2_8 - hxffmpeg_pic32_anchor)
        %define pic32_on_hevc_qpel_filters_avx2_8
    %endif
    %ifndef hevc_qpel_filters_avx512icl_h_16
        %define hevc_qpel_filters_avx512icl_h_16 (pic32_reg + $hevc_qpel_filters_avx512icl_h_16 - hxffmpeg_pic32_anchor)
        %define pic32_on_hevc_qpel_filters_avx512icl_h_16
    %endif
    %ifndef hevc_qpel_filters_avx512icl_h_32
        %define hevc_qpel_filters_avx512icl_h_32 (pic32_reg + $hevc_qpel_filters_avx512icl_h_32 - hxffmpeg_pic32_anchor)
        %define pic32_on_hevc_qpel_filters_avx512icl_h_32
    %endif
    %ifndef hevc_qpel_filters_avx512icl_h_4
        %define hevc_qpel_filters_avx512icl_h_4 (pic32_reg + $hevc_qpel_filters_avx512icl_h_4 - hxffmpeg_pic32_anchor)
        %define pic32_on_hevc_qpel_filters_avx512icl_h_4
    %endif
    %ifndef hevc_qpel_filters_avx512icl_h_64
        %define hevc_qpel_filters_avx512icl_h_64 (pic32_reg + $hevc_qpel_filters_avx512icl_h_64 - hxffmpeg_pic32_anchor)
        %define pic32_on_hevc_qpel_filters_avx512icl_h_64
    %endif
    %ifndef hevc_qpel_filters_avx512icl_h_8
        %define hevc_qpel_filters_avx512icl_h_8 (pic32_reg + $hevc_qpel_filters_avx512icl_h_8 - hxffmpeg_pic32_anchor)
        %define pic32_on_hevc_qpel_filters_avx512icl_h_8
    %endif
    %ifndef hevc_qpel_filters_avx512icl_v_8
        %define hevc_qpel_filters_avx512icl_v_8 (pic32_reg + $hevc_qpel_filters_avx512icl_v_8 - hxffmpeg_pic32_anchor)
        %define pic32_on_hevc_qpel_filters_avx512icl_v_8
    %endif
    %ifndef hevc_qpel_filters_sse4_10
        %define hevc_qpel_filters_sse4_10 (pic32_reg + $hevc_qpel_filters_sse4_10 - hxffmpeg_pic32_anchor)
        %define pic32_on_hevc_qpel_filters_sse4_10
    %endif
    %ifndef hevc_qpel_filters_sse4_12
        %define hevc_qpel_filters_sse4_12 (pic32_reg + $hevc_qpel_filters_sse4_12 - hxffmpeg_pic32_anchor)
        %define pic32_on_hevc_qpel_filters_sse4_12
    %endif
    %ifndef hevc_qpel_filters_sse4_8
        %define hevc_qpel_filters_sse4_8 (pic32_reg + $hevc_qpel_filters_sse4_8 - hxffmpeg_pic32_anchor)
        %define pic32_on_hevc_qpel_filters_sse4_8
    %endif
    %ifndef iTab1
        %define iTab1 (pic32_reg + $iTab1 - hxffmpeg_pic32_anchor)
        %define pic32_on_iTab1
    %endif
    %ifndef iTab2
        %define iTab2 (pic32_reg + $iTab2 - hxffmpeg_pic32_anchor)
        %define pic32_on_iTab2
    %endif
    %ifndef iTab3
        %define iTab3 (pic32_reg + $iTab3 - hxffmpeg_pic32_anchor)
        %define pic32_on_iTab3
    %endif
    %ifndef iTab4
        %define iTab4 (pic32_reg + $iTab4 - hxffmpeg_pic32_anchor)
        %define pic32_on_iTab4
    %endif
    %ifndef idct_coeffs
        %define idct_coeffs (pic32_reg + $idct_coeffs - hxffmpeg_pic32_anchor)
        %define pic32_on_idct_coeffs
    %endif
    %ifndef input_mask_avx512icl
        %define input_mask_avx512icl (pic32_reg + $input_mask_avx512icl - hxffmpeg_pic32_anchor)
        %define pic32_on_input_mask_avx512icl
    %endif
    %ifndef kmask
        %define kmask (pic32_reg + $kmask - hxffmpeg_pic32_anchor)
        %define pic32_on_kmask
    %endif
    %ifndef mask_dw036
        %define mask_dw036 (pic32_reg + $mask_dw036 - hxffmpeg_pic32_anchor)
        %define pic32_on_mask_dw036
    %endif
    %ifndef mask_dw147
        %define mask_dw147 (pic32_reg + $mask_dw147 - hxffmpeg_pic32_anchor)
        %define pic32_on_mask_dw147
    %endif
    %ifndef mask_dw25
        %define mask_dw25 (pic32_reg + $mask_dw25 - hxffmpeg_pic32_anchor)
        %define pic32_on_mask_dw25
    %endif
    %ifndef mask_mix
        %define mask_mix (pic32_reg + $mask_mix - hxffmpeg_pic32_anchor)
        %define pic32_on_mask_mix
    %endif
    %ifndef mask_mix48
        %define mask_mix48 (pic32_reg + $mask_mix48 - hxffmpeg_pic32_anchor)
        %define pic32_on_mask_mix48
    %endif
    %ifndef mask_mmmmpppm
        %define mask_mmmmpppm (pic32_reg + $mask_mmmmpppm - hxffmpeg_pic32_anchor)
        %define pic32_on_mask_mmmmpppm
    %endif
    %ifndef mask_mmppmmmm
        %define mask_mmppmmmm (pic32_reg + $mask_mmppmmmm - hxffmpeg_pic32_anchor)
        %define pic32_on_mask_mmppmmmm
    %endif
    %ifndef mask_mpmppmpm
        %define mask_mpmppmpm (pic32_reg + $mask_mpmppmpm - hxffmpeg_pic32_anchor)
        %define pic32_on_mask_mpmppmpm
    %endif
    %ifndef mask_mppmmpmp
        %define mask_mppmmpmp (pic32_reg + $mask_mppmmpmp - hxffmpeg_pic32_anchor)
        %define pic32_on_mask_mppmmpmp
    %endif
    %ifndef mask_pmmppmmp
        %define mask_pmmppmmp (pic32_reg + $mask_pmmppmmp - hxffmpeg_pic32_anchor)
        %define pic32_on_mask_pmmppmmp
    %endif
    %ifndef mask_pmpmpmpm
        %define mask_pmpmpmpm (pic32_reg + $mask_pmpmpmpm - hxffmpeg_pic32_anchor)
        %define pic32_on_mask_pmpmpmpm
    %endif
    %ifndef mask_ppmpmmpm
        %define mask_ppmpmmpm (pic32_reg + $mask_ppmpmmpm - hxffmpeg_pic32_anchor)
        %define pic32_on_mask_ppmpmmpm
    %endif
    %ifndef max_19bit_int
        %define max_19bit_int (pic32_reg + $max_19bit_int - hxffmpeg_pic32_anchor)
        %define pic32_on_max_19bit_int
    %endif
    %ifndef max_pixels_12
        %define max_pixels_12 (pic32_reg + $max_pixels_12 - hxffmpeg_pic32_anchor)
        %define pic32_on_max_pixels_12
    %endif
    %ifndef minshort
        %define minshort (pic32_reg + $minshort - hxffmpeg_pic32_anchor)
        %define pic32_on_minshort
    %endif
    %ifndef pack19
        %define pack19 (pic32_reg + $pack19 - hxffmpeg_pic32_anchor)
        %define pic32_on_pack19
    %endif
    %ifndef pad10
        %define pad10 (pic32_reg + $pad10 - hxffmpeg_pic32_anchor)
        %define pic32_on_pad10
    %endif
    %ifndef pad20
        %define pad20 (pic32_reg + $pad20 - hxffmpeg_pic32_anchor)
        %define pic32_on_pad20
    %endif
    %ifndef pad30
        %define pad30 (pic32_reg + $pad30 - hxffmpeg_pic32_anchor)
        %define pic32_on_pad30
    %endif
    %ifndef param_shuffe_0
        %define param_shuffe_0 (pic32_reg + $param_shuffe_0 - hxffmpeg_pic32_anchor)
        %define pic32_on_param_shuffe_0
    %endif
    %ifndef param_shuffe_1
        %define param_shuffe_1 (pic32_reg + $param_shuffe_1 - hxffmpeg_pic32_anchor)
        %define pic32_on_param_shuffe_1
    %endif
    %ifndef param_shuffe_2
        %define param_shuffe_2 (pic32_reg + $param_shuffe_2 - hxffmpeg_pic32_anchor)
        %define pic32_on_param_shuffe_2
    %endif
    %ifndef param_shuffe_3
        %define param_shuffe_3 (pic32_reg + $param_shuffe_3 - hxffmpeg_pic32_anchor)
        %define pic32_on_param_shuffe_3
    %endif
    %ifndef partial_bytes_shuf_tab
        %define partial_bytes_shuf_tab (pic32_reg + $partial_bytes_shuf_tab - hxffmpeg_pic32_anchor)
        %define pic32_on_partial_bytes_shuf_tab
    %endif
    %ifndef pb_02468ACE_13579BDF
        %define pb_02468ACE_13579BDF (pic32_reg + $pb_02468ACE_13579BDF - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_02468ACE_13579BDF
    %endif
    %ifndef pb_03
        %define pb_03 (pic32_reg + $pb_03 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_03
    %endif
    %ifndef pb_07
        %define pb_07 (pic32_reg + $pb_07 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_07
    %endif
    %ifndef pb_0to2_5x3
        %define pb_0to2_5x3 (pic32_reg + $pb_0to2_5x3 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_0to2_5x3
    %endif
    %ifndef pb_0to5_2x7
        %define pb_0to5_2x7 (pic32_reg + $pb_0to5_2x7 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_0to5_2x7
    %endif
    %ifndef pb_0to6_9x7
        %define pb_0to6_9x7 (pic32_reg + $pb_0to6_9x7 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_0to6_9x7
    %endif
    %ifndef pb_0to7_67x4
        %define pb_0to7_67x4 (pic32_reg + $pb_0to7_67x4 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_0to7_67x4
    %endif
    %ifndef pb_10
        %define pb_10 (pic32_reg + $pb_10 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_10
    %endif
    %ifndef pb_13456_3xm1
        %define pb_13456_3xm1 (pic32_reg + $pb_13456_3xm1 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_13456_3xm1
    %endif
    %ifndef pb_15x0_1xm1
        %define pb_15x0_1xm1 (pic32_reg + $pb_15x0_1xm1 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_15x0_1xm1
    %endif
    %ifndef pb_18_63
        %define pb_18_63 (pic32_reg + $pb_18_63 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_18_63
    %endif
    %ifndef pb_18_m4
        %define pb_18_m4 (pic32_reg + $pb_18_m4 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_18_m4
    %endif
    %ifndef pb_1to6_10x7
        %define pb_1to6_10x7 (pic32_reg + $pb_1to6_10x7 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_1to6_10x7
    %endif
    %ifndef pb_1toE_2xF
        %define pb_1toE_2xF (pic32_reg + $pb_1toE_2xF - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_1toE_2xF
    %endif
    %ifndef pb_27_63
        %define pb_27_63 (pic32_reg + $pb_27_63 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_27_63
    %endif
    %ifndef pb_2to15_14_15
        %define pb_2to15_14_15 (pic32_reg + $pb_2to15_14_15 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_2to15_14_15
    %endif
    %ifndef pb_2to6_11x7
        %define pb_2to6_11x7 (pic32_reg + $pb_2to6_11x7 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_2to6_11x7
    %endif
    %ifndef pb_2to6_3x7
        %define pb_2to6_3x7 (pic32_reg + $pb_2to6_3x7 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_2to6_3x7
    %endif
    %ifndef pb_2toE_3xF
        %define pb_2toE_3xF (pic32_reg + $pb_2toE_3xF - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_2toE_3xF
    %endif
    %ifndef pb_36_m4
        %define pb_36_m4 (pic32_reg + $pb_36_m4 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_36_m4
    %endif
    %ifndef pb_3_1
        %define pb_3_1 (pic32_reg + $pb_3_1 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_3_1
    %endif
    %ifndef pb_4
        %define pb_4 (pic32_reg + $pb_4 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_4
    %endif
    %ifndef pb_40
        %define pb_40 (pic32_reg + $pb_40 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_40
    %endif
    %ifndef pb_4_5_8to13_8x0
        %define pb_4_5_8to13_8x0 (pic32_reg + $pb_4_5_8to13_8x0 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_4_5_8to13_8x0
    %endif
    %ifndef pb_4x3_4x2_4x1_4x0
        %define pb_4x3_4x2_4x1_4x0 (pic32_reg + $pb_4x3_4x2_4x1_4x0 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_4x3_4x2_4x1_4x0
    %endif
    %ifndef pb_53_m3
        %define pb_53_m3 (pic32_reg + $pb_53_m3 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_53_m3
    %endif
    %ifndef pb_6012_4xm1
        %define pb_6012_4xm1 (pic32_reg + $pb_6012_4xm1 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_6012_4xm1
    %endif
    %ifndef pb_6x0_2xm1
        %define pb_6x0_2xm1 (pic32_reg + $pb_6x0_2xm1 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_6x0_2xm1
    %endif
    %ifndef pb_6xm1_246_8toE
        %define pb_6xm1_246_8toE (pic32_reg + $pb_6xm1_246_8toE - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_6xm1_246_8toE
    %endif
    %ifndef pb_6xm1_2x0
        %define pb_6xm1_2x0 (pic32_reg + $pb_6xm1_2x0 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_6xm1_2x0
    %endif
    %ifndef pb_6xm1_BDF_0to6
        %define pb_6xm1_BDF_0to6 (pic32_reg + $pb_6xm1_BDF_0to6 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_6xm1_BDF_0to6
    %endif
    %ifndef pb_82
        %define pb_82 (pic32_reg + $pb_82 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_82
    %endif
    %ifndef pb_8x1_8x0
        %define pb_8x1_8x0 (pic32_reg + $pb_8x1_8x0 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_8x1_8x0
    %endif
    %ifndef pb_8x3_8x2
        %define pb_8x3_8x2 (pic32_reg + $pb_8x3_8x2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_8x3_8x2
    %endif
    %ifndef pb_9_63
        %define pb_9_63 (pic32_reg + $pb_9_63 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_9_63
    %endif
    %ifndef pb_A1
        %define pb_A1 (pic32_reg + $pb_A1 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_A1
    %endif
    %ifndef pb_F8
        %define pb_F8 (pic32_reg + $pb_F8 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_F8
    %endif
    %ifndef pb_FC
        %define pb_FC (pic32_reg + $pb_FC - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_FC
    %endif
    %ifndef pb_FE
        %define pb_FE (pic32_reg + $pb_FE - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_FE
    %endif
    %ifndef pb_bcastw0
        %define pb_bcastw0 (pic32_reg + $pb_bcastw0 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_bcastw0
    %endif
    %ifndef pb_bswap32
        %define pb_bswap32 (pic32_reg + $pb_bswap32 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_bswap32
    %endif
    %ifndef pb_e0
        %define pb_e0 (pic32_reg + $pb_e0 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_e0
    %endif
    %ifndef pb_edge_shuffle
        %define pb_edge_shuffle (pic32_reg + $pb_edge_shuffle - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_edge_shuffle
    %endif
    %ifndef pb_ef
        %define pb_ef (pic32_reg + $pb_ef - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_ef
    %endif
    %ifndef pb_eo
        %define pb_eo (pic32_reg + $pb_eo - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_eo
    %endif
    %ifndef pb_f8
        %define pb_f8 (pic32_reg + $pb_f8 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_f8
    %endif
    %ifndef pb_fe
        %define pb_fe (pic32_reg + $pb_fe - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_fe
    %endif
    %ifndef pb_ff
        %define pb_ff (pic32_reg + $pb_ff - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_ff
    %endif
    %ifndef pb_left01
        %define pb_left01 (pic32_reg + $pb_left01 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_left01
    %endif
    %ifndef pb_left23
        %define pb_left23 (pic32_reg + $pb_left23 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_left23
    %endif
    %ifndef pb_m3_18
        %define pb_m3_18 (pic32_reg + $pb_m3_18 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_m3_18
    %endif
    %ifndef pb_m3_53
        %define pb_m3_53 (pic32_reg + $pb_m3_53 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_m3_53
    %endif
    %ifndef pb_m4_18
        %define pb_m4_18 (pic32_reg + $pb_m4_18 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_m4_18
    %endif
    %ifndef pb_m4_36
        %define pb_m4_36 (pic32_reg + $pb_m4_36 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_m4_36
    %endif
    %ifndef pb_m4_53
        %define pb_m4_53 (pic32_reg + $pb_m4_53 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_m4_53
    %endif
    %ifndef pb_pack_shuffle16be
        %define pb_pack_shuffle16be (pic32_reg + $pb_pack_shuffle16be - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_pack_shuffle16be
    %endif
    %ifndef pb_pack_shuffle16le
        %define pb_pack_shuffle16le (pic32_reg + $pb_pack_shuffle16le - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_pack_shuffle16le
    %endif
    %ifndef pb_pack_shuffle8
        %define pb_pack_shuffle8 (pic32_reg + $pb_pack_shuffle8 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_pack_shuffle8
    %endif
    %ifndef pb_qpel_shuffle_index
        %define pb_qpel_shuffle_index (pic32_reg + $pb_qpel_shuffle_index - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_qpel_shuffle_index
    %endif
    %ifndef pb_shuffle
        %define pb_shuffle (pic32_reg + $pb_shuffle - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_shuffle
    %endif
    %ifndef pb_shuffle0321
        %define pb_shuffle0321 (pic32_reg + $pb_shuffle0321 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_shuffle0321
    %endif
    %ifndef pb_shuffle1203
        %define pb_shuffle1203 (pic32_reg + $pb_shuffle1203 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_shuffle1203
    %endif
    %ifndef pb_shuffle1230
        %define pb_shuffle1230 (pic32_reg + $pb_shuffle1230 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_shuffle1230
    %endif
    %ifndef pb_shuffle16be
        %define pb_shuffle16be (pic32_reg + $pb_shuffle16be - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_shuffle16be
    %endif
    %ifndef pb_shuffle2013
        %define pb_shuffle2013 (pic32_reg + $pb_shuffle2013 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_shuffle2013
    %endif
    %ifndef pb_shuffle2103
        %define pb_shuffle2103 (pic32_reg + $pb_shuffle2103 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_shuffle2103
    %endif
    %ifndef pb_shuffle2130
        %define pb_shuffle2130 (pic32_reg + $pb_shuffle2130 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_shuffle2130
    %endif
    %ifndef pb_shuffle3012
        %define pb_shuffle3012 (pic32_reg + $pb_shuffle3012 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_shuffle3012
    %endif
    %ifndef pb_shuffle3102
        %define pb_shuffle3102 (pic32_reg + $pb_shuffle3102 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_shuffle3102
    %endif
    %ifndef pb_shuffle3210
        %define pb_shuffle3210 (pic32_reg + $pb_shuffle3210 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_shuffle3210
    %endif
    %ifndef pb_shuffle32be
        %define pb_shuffle32be (pic32_reg + $pb_shuffle32be - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_shuffle32be
    %endif
    %ifndef pb_top4dup
        %define pb_top4dup (pic32_reg + $pb_top4dup - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_top4dup
    %endif
    %ifndef pb_unpack1
        %define pb_unpack1 (pic32_reg + $pb_unpack1 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_unpack1
    %endif
    %ifndef pb_unpack2
        %define pb_unpack2 (pic32_reg + $pb_unpack2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_unpack2
    %endif
    %ifndef pb_widen
        %define pb_widen (pic32_reg + $pb_widen - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_widen
    %endif
    %ifndef pb_zz11zz55zz99zzdd
        %define pb_zz11zz55zz99zzdd (pic32_reg + $pb_zz11zz55zz99zzdd - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_zz11zz55zz99zzdd
    %endif
    %ifndef pb_zzzz2323zzzzabab
        %define pb_zzzz2323zzzzabab (pic32_reg + $pb_zzzz2323zzzzabab - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_zzzz2323zzzzabab
    %endif
    %ifndef pb_zzzz3333zzzzbbbb
        %define pb_zzzz3333zzzzbbbb (pic32_reg + $pb_zzzz3333zzzzbbbb - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_zzzz3333zzzzbbbb
    %endif
    %ifndef pb_zzzzzzzz67676767
        %define pb_zzzzzzzz67676767 (pic32_reg + $pb_zzzzzzzz67676767 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_zzzzzzzz67676767
    %endif
    %ifndef pb_zzzzzzzz77777777
        %define pb_zzzzzzzz77777777 (pic32_reg + $pb_zzzzzzzz77777777 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_zzzzzzzz77777777
    %endif
    %ifndef pd_0x4000
        %define pd_0x4000 (pic32_reg + $pd_0x4000 - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_0x4000
    %endif
    %ifndef pd_1
        %define pd_1 (pic32_reg + $pd_1 - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_1
    %endif
    %ifndef pd_1224
        %define pd_1224 (pic32_reg + $pd_1224 - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_1224
    %endif
    %ifndef pd_128
        %define pd_128 (pic32_reg + $pd_128 - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_128
    %endif
    %ifndef pd_15
        %define pd_15 (pic32_reg + $pd_15 - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_15
    %endif
    %ifndef pd_151
        %define pd_151 (pic32_reg + $pd_151 - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_151
    %endif
    %ifndef pd_17
        %define pd_17 (pic32_reg + $pd_17 - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_17
    %endif
    %ifndef pd_2
        %define pd_2 (pic32_reg + $pd_2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_2
    %endif
    %ifndef pd_2048
        %define pd_2048 (pic32_reg + $pd_2048 - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_2048
    %endif
    %ifndef pd_255
        %define pd_255 (pic32_reg + $pd_255 - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_255
    %endif
    %ifndef pd_3fff
        %define pd_3fff (pic32_reg + $pd_3fff - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_3fff
    %endif
    %ifndef pd_4
        %define pd_4 (pic32_reg + $pd_4 - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_4
    %endif
    %ifndef pd_4min0x40000
        %define pd_4min0x40000 (pic32_reg + $pd_4min0x40000 - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_4min0x40000
    %endif
    %ifndef pd_512
        %define pd_512 (pic32_reg + $pd_512 - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_512
    %endif
    %ifndef pd_65535_invf
        %define pd_65535_invf (pic32_reg + $pd_65535_invf - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_65535_invf
    %endif
    %ifndef pd_65535f
        %define pd_65535f (pic32_reg + $pd_65535f - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_65535f
    %endif
    %ifndef pd_8
        %define pd_8 (pic32_reg + $pd_8 - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_8
    %endif
    %ifndef pd_m15
        %define pd_m15 (pic32_reg + $pd_m15 - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_m15
    %endif
    %ifndef pd_n0113
        %define pd_n0113 (pic32_reg + $pd_n0113 - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_n0113
    %endif
    %ifndef pd_perm_w16
        %define pd_perm_w16 (pic32_reg + $pd_perm_w16 - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_perm_w16
    %endif
    %ifndef pd_reverse
        %define pd_reverse (pic32_reg + $pd_reverse - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_reverse
    %endif
    %ifndef pd_yuv2gbrp16_a_offset
        %define pd_yuv2gbrp16_a_offset (pic32_reg + $pd_yuv2gbrp16_a_offset - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_yuv2gbrp16_a_offset
    %endif
    %ifndef pd_yuv2gbrp16_offset
        %define pd_yuv2gbrp16_offset (pic32_reg + $pd_yuv2gbrp16_offset - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_yuv2gbrp16_offset
    %endif
    %ifndef pd_yuv2gbrp16_round13
        %define pd_yuv2gbrp16_round13 (pic32_reg + $pd_yuv2gbrp16_round13 - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_yuv2gbrp16_round13
    %endif
    %ifndef pd_yuv2gbrp16_start
        %define pd_yuv2gbrp16_start (pic32_reg + $pd_yuv2gbrp16_start - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_yuv2gbrp16_start
    %endif
    %ifndef pd_yuv2gbrp16_upper16
        %define pd_yuv2gbrp16_upper16 (pic32_reg + $pd_yuv2gbrp16_upper16 - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_yuv2gbrp16_upper16
    %endif
    %ifndef pd_yuv2gbrp16_upper27
        %define pd_yuv2gbrp16_upper27 (pic32_reg + $pd_yuv2gbrp16_upper27 - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_yuv2gbrp16_upper27
    %endif
    %ifndef pd_yuv2gbrp16_upper30
        %define pd_yuv2gbrp16_upper30 (pic32_reg + $pd_yuv2gbrp16_upper30 - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_yuv2gbrp16_upper30
    %endif
    %ifndef pd_yuv2gbrp16_upperC
        %define pd_yuv2gbrp16_upperC (pic32_reg + $pd_yuv2gbrp16_upperC - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_yuv2gbrp16_upperC
    %endif
    %ifndef pd_yuv2gbrp_a_start
        %define pd_yuv2gbrp_a_start (pic32_reg + $pd_yuv2gbrp_a_start - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_yuv2gbrp_a_start
    %endif
    %ifndef pd_yuv2gbrp_debias
        %define pd_yuv2gbrp_debias (pic32_reg + $pd_yuv2gbrp_debias - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_yuv2gbrp_debias
    %endif
    %ifndef pd_yuv2gbrp_uv_start
        %define pd_yuv2gbrp_uv_start (pic32_reg + $pd_yuv2gbrp_uv_start - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_yuv2gbrp_uv_start
    %endif
    %ifndef pd_yuv2gbrp_y_start
        %define pd_yuv2gbrp_y_start (pic32_reg + $pd_yuv2gbrp_y_start - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_yuv2gbrp_y_start
    %endif
    %ifndef pdbl_1
        %define pdbl_1 (pic32_reg + $pdbl_1 - hxffmpeg_pic32_anchor)
        %define pic32_on_pdbl_1
    %endif
    %ifndef pdw_80000000
        %define pdw_80000000 (pic32_reg + $pdw_80000000 - hxffmpeg_pic32_anchor)
        %define pic32_on_pdw_80000000
    %endif
    %ifndef perm_uv
        %define perm_uv (pic32_reg + $perm_uv - hxffmpeg_pic32_anchor)
        %define pic32_on_perm_uv
    %endif
    %ifndef perm_y
        %define perm_y (pic32_reg + $perm_y - hxffmpeg_pic32_anchor)
        %define pic32_on_perm_y
    %endif
    %ifndef pf_1
        %define pf_1 (pic32_reg + $pf_1 - hxffmpeg_pic32_anchor)
        %define pic32_on_pf_1
    %endif
    %ifndef pf_1_24
        %define pf_1_24 (pic32_reg + $pf_1_24 - hxffmpeg_pic32_anchor)
        %define pic32_on_pf_1_24
    %endif
    %ifndef pf_ict0
        %define pf_ict0 (pic32_reg + $pf_ict0 - hxffmpeg_pic32_anchor)
        %define pic32_on_pf_ict0
    %endif
    %ifndef pf_ict1
        %define pf_ict1 (pic32_reg + $pf_ict1 - hxffmpeg_pic32_anchor)
        %define pic32_on_pf_ict1
    %endif
    %ifndef pf_ict2
        %define pf_ict2 (pic32_reg + $pf_ict2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pf_ict2
    %endif
    %ifndef pf_ict3
        %define pf_ict3 (pic32_reg + $pf_ict3 - hxffmpeg_pic32_anchor)
        %define pic32_on_pf_ict3
    %endif
    %ifndef plane8_shuf
        %define plane8_shuf (pic32_reg + $plane8_shuf - hxffmpeg_pic32_anchor)
        %define pic32_on_plane8_shuf
    %endif
    %ifndef plane_shuf
        %define plane_shuf (pic32_reg + $plane_shuf - hxffmpeg_pic32_anchor)
        %define pic32_on_plane_shuf
    %endif
    %ifndef ps_cos_vec
        %define ps_cos_vec (pic32_reg + $ps_cos_vec - hxffmpeg_pic32_anchor)
        %define pic32_on_ps_cos_vec
    %endif
    %ifndef ps_cosh
        %define ps_cosh (pic32_reg + $ps_cosh - hxffmpeg_pic32_anchor)
        %define pic32_on_ps_cosh
    %endif
    %ifndef ps_cosh_sse3
        %define ps_cosh_sse3 (pic32_reg + $ps_cosh_sse3 - hxffmpeg_pic32_anchor)
        %define pic32_on_ps_cosh_sse3
    %endif
    %ifndef ps_mask
        %define ps_mask (pic32_reg + $ps_mask - hxffmpeg_pic32_anchor)
        %define pic32_on_ps_mask
    %endif
    %ifndef ps_mask2
        %define ps_mask2 (pic32_reg + $ps_mask2 - hxffmpeg_pic32_anchor)
        %define pic32_on_ps_mask2
    %endif
    %ifndef ps_mask3
        %define ps_mask3 (pic32_reg + $ps_mask3 - hxffmpeg_pic32_anchor)
        %define pic32_on_ps_mask3
    %endif
    %ifndef ps_mask4
        %define ps_mask4 (pic32_reg + $ps_mask4 - hxffmpeg_pic32_anchor)
        %define pic32_on_ps_mask4
    %endif
    %ifndef ps_noise0
        %define ps_noise0 (pic32_reg + $ps_noise0 - hxffmpeg_pic32_anchor)
        %define pic32_on_ps_noise0
    %endif
    %ifndef ps_noise13
        %define ps_noise13 (pic32_reg + $ps_noise13 - hxffmpeg_pic32_anchor)
        %define pic32_on_ps_noise13
    %endif
    %ifndef ps_noise2
        %define ps_noise2 (pic32_reg + $ps_noise2 - hxffmpeg_pic32_anchor)
        %define pic32_on_ps_noise2
    %endif
    %ifndef ps_p1m1p1m1
        %define ps_p1m1p1m1 (pic32_reg + $ps_p1m1p1m1 - hxffmpeg_pic32_anchor)
        %define pic32_on_ps_p1m1p1m1
    %endif
    %ifndef ps_p1p1m1m1
        %define ps_p1p1m1m1 (pic32_reg + $ps_p1p1m1m1 - hxffmpeg_pic32_anchor)
        %define pic32_on_ps_p1p1m1m1
    %endif
    %ifndef ps_val1
        %define ps_val1 (pic32_reg + $ps_val1 - hxffmpeg_pic32_anchor)
        %define pic32_on_ps_val1
    %endif
    %ifndef ps_val2
        %define ps_val2 (pic32_reg + $ps_val2 - hxffmpeg_pic32_anchor)
        %define pic32_on_ps_val2
    %endif
    %ifndef ps_val3
        %define ps_val3 (pic32_reg + $ps_val3 - hxffmpeg_pic32_anchor)
        %define pic32_on_ps_val3
    %endif
    %ifndef ps_val4
        %define ps_val4 (pic32_reg + $ps_val4 - hxffmpeg_pic32_anchor)
        %define pic32_on_ps_val4
    %endif
    %ifndef ps_val5
        %define ps_val5 (pic32_reg + $ps_val5 - hxffmpeg_pic32_anchor)
        %define pic32_on_ps_val5
    %endif
    %ifndef ps_val6
        %define ps_val6 (pic32_reg + $ps_val6 - hxffmpeg_pic32_anchor)
        %define pic32_on_ps_val6
    %endif
    %ifndef ps_val7
        %define ps_val7 (pic32_reg + $ps_val7 - hxffmpeg_pic32_anchor)
        %define pic32_on_ps_val7
    %endif
    %ifndef pw_0
        %define pw_0 (pic32_reg + $pw_0 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_0
    %endif
    %ifndef pw_00ff
        %define pw_00ff (pic32_reg + $pw_00ff - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_00ff
    %endif
    %ifndef pw_0_74
        %define pw_0_74 (pic32_reg + $pw_0_74 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_0_74
    %endif
    %ifndef pw_0to7
        %define pw_0to7 (pic32_reg + $pw_0to7 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_0to7
    %endif
    %ifndef pw_1
        %define pw_1 (pic32_reg + $pw_1 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_1
    %endif
    %ifndef pw_1023
        %define pw_1023 (pic32_reg + $pw_1023 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_1023
    %endif
    %ifndef pw_1024
        %define pw_1024 (pic32_reg + $pw_1024 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_1024
    %endif
    %ifndef pw_12
        %define pw_12 (pic32_reg + $pw_12 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_12
    %endif
    %ifndef pw_12140x2
        %define pw_12140x2 (pic32_reg + $pw_12140x2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_12140x2
    %endif
    %ifndef pw_12665x2
        %define pw_12665x2 (pic32_reg + $pw_12665x2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_12665x2
    %endif
    %ifndef pw_12_m12
        %define pw_12_m12 (pic32_reg + $pw_12_m12 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_12_m12
    %endif
    %ifndef pw_13
        %define pw_13 (pic32_reg + $pw_13 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_13
    %endif
    %ifndef pw_13160x2
        %define pw_13160x2 (pic32_reg + $pw_13160x2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_13160x2
    %endif
    %ifndef pw_13623x2
        %define pw_13623x2 (pic32_reg + $pw_13623x2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_13623x2
    %endif
    %ifndef pw_14053x2
        %define pw_14053x2 (pic32_reg + $pw_14053x2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_14053x2
    %endif
    %ifndef pw_14449x2
        %define pw_14449x2 (pic32_reg + $pw_14449x2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_14449x2
    %endif
    %ifndef pw_14811x2
        %define pw_14811x2 (pic32_reg + $pw_14811x2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_14811x2
    %endif
    %ifndef pw_15
        %define pw_15 (pic32_reg + $pw_15 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_15
    %endif
    %ifndef pw_15137x2
        %define pw_15137x2 (pic32_reg + $pw_15137x2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_15137x2
    %endif
    %ifndef pw_15426x2
        %define pw_15426x2 (pic32_reg + $pw_15426x2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_15426x2
    %endif
    %ifndef pw_15679x2
        %define pw_15679x2 (pic32_reg + $pw_15679x2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_15679x2
    %endif
    %ifndef pw_15893x2
        %define pw_15893x2 (pic32_reg + $pw_15893x2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_15893x2
    %endif
    %ifndef pw_15_4
        %define pw_15_4 (pic32_reg + $pw_15_4 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_15_4
    %endif
    %ifndef pw_15_m16
        %define pw_15_m16 (pic32_reg + $pw_15_m16 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_15_m16
    %endif
    %ifndef pw_16
        %define pw_16 (pic32_reg + $pw_16 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_16
    %endif
    %ifndef pw_16069x2
        %define pw_16069x2 (pic32_reg + $pw_16069x2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_16069x2
    %endif
    %ifndef pw_1606x2
        %define pw_1606x2 (pic32_reg + $pw_1606x2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_1606x2
    %endif
    %ifndef pw_16207x2
        %define pw_16207x2 (pic32_reg + $pw_16207x2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_16207x2
    %endif
    %ifndef pw_16305x2
        %define pw_16305x2 (pic32_reg + $pw_16305x2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_16305x2
    %endif
    %ifndef pw_16364x2
        %define pw_16364x2 (pic32_reg + $pw_16364x2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_16364x2
    %endif
    %ifndef pw_16384
        %define pw_16384 (pic32_reg + $pw_16384 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_16384
    %endif
    %ifndef pw_16_6
        %define pw_16_6 (pic32_reg + $pw_16_6 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_16_6
    %endif
    %ifndef pw_16_9
        %define pw_16_9 (pic32_reg + $pw_16_9 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_16_9
    %endif
    %ifndef pw_17
        %define pw_17 (pic32_reg + $pw_17 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_17
    %endif
    %ifndef pw_17734
        %define pw_17734 (pic32_reg + $pw_17734 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_17734
    %endif
    %ifndef pw_17_m17
        %define pw_17_m17 (pic32_reg + $pw_17_m17 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_17_m17
    %endif
    %ifndef pw_18_75
        %define pw_18_75 (pic32_reg + $pw_18_75 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_18_75
    %endif
    %ifndef pw_18_m50
        %define pw_18_m50 (pic32_reg + $pw_18_m50 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_18_m50
    %endif
    %ifndef pw_1991
        %define pw_1991 (pic32_reg + $pw_1991 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_1991
    %endif
    %ifndef pw_1to8
        %define pw_1to8 (pic32_reg + $pw_1to8 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_1to8
    %endif
    %ifndef pw_20
        %define pw_20 (pic32_reg + $pw_20 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_20
    %endif
    %ifndef pw_20091
        %define pw_20091 (pic32_reg + $pw_20091 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_20091
    %endif
    %ifndef pw_2047
        %define pw_2047 (pic32_reg + $pw_2047 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_2047
    %endif
    %ifndef pw_22_10
        %define pw_22_10 (pic32_reg + $pw_22_10 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_22_10
    %endif
    %ifndef pw_27
        %define pw_27 (pic32_reg + $pw_27 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_27
    %endif
    %ifndef pw_28
        %define pw_28 (pic32_reg + $pw_28 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_28
    %endif
    %ifndef pw_29_84
        %define pw_29_84 (pic32_reg + $pw_29_84 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_29_84
    %endif
    %ifndef pw_3196x2
        %define pw_3196x2 (pic32_reg + $pw_3196x2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_3196x2
    %endif
    %ifndef pw_32
        %define pw_32 (pic32_reg + $pw_32 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_32
    %endif
    %ifndef pw_36_m83
        %define pw_36_m83 (pic32_reg + $pw_36_m83 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_36_m83
    %endif
    %ifndef pw_3981x2
        %define pw_3981x2 (pic32_reg + $pw_3981x2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_3981x2
    %endif
    %ifndef pw_3_3_0_0
        %define pw_3_3_0_0 (pic32_reg + $pw_3_3_0_0 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_3_3_0_0
    %endif
    %ifndef pw_4095
        %define pw_4095 (pic32_reg + $pw_4095 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_4095
    %endif
    %ifndef pw_4096
        %define pw_4096 (pic32_reg + $pw_4096 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_4096
    %endif
    %ifndef pw_42
        %define pw_42 (pic32_reg + $pw_42 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_42
    %endif
    %ifndef pw_4_15
        %define pw_4_15 (pic32_reg + $pw_4_15 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_4_15
    %endif
    %ifndef pw_50_18
        %define pw_50_18 (pic32_reg + $pw_50_18 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_50_18
    %endif
    %ifndef pw_50_m89
        %define pw_50_m89 (pic32_reg + $pw_50_m89 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_50_m89
    %endif
    %ifndef pw_511
        %define pw_511 (pic32_reg + $pw_511 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_511
    %endif
    %ifndef pw_512
        %define pw_512 (pic32_reg + $pw_512 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_512
    %endif
    %ifndef pw_55_m29
        %define pw_55_m29 (pic32_reg + $pw_55_m29 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_55_m29
    %endif
    %ifndef pw_6270x2
        %define pw_6270x2 (pic32_reg + $pw_6270x2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_6270x2
    %endif
    %ifndef pw_63
        %define pw_63 (pic32_reg + $pw_63 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_63
    %endif
    %ifndef pw_64_m64
        %define pw_64_m64 (pic32_reg + $pw_64_m64 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_64_m64
    %endif
    %ifndef pw_6_m16
        %define pw_6_m16 (pic32_reg + $pw_6_m16 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_6_m16
    %endif
    %ifndef pw_7
        %define pw_7 (pic32_reg + $pw_7 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_7
    %endif
    %ifndef pw_7005x2
        %define pw_7005x2 (pic32_reg + $pw_7005x2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_7005x2
    %endif
    %ifndef pw_74_55
        %define pw_74_55 (pic32_reg + $pw_74_55 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_74_55
    %endif
    %ifndef pw_74_m74
        %define pw_74_m74 (pic32_reg + $pw_74_m74 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_74_m74
    %endif
    %ifndef pw_74_m84
        %define pw_74_m84 (pic32_reg + $pw_74_m84 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_74_m84
    %endif
    %ifndef pw_75_m18
        %define pw_75_m18 (pic32_reg + $pw_75_m18 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_75_m18
    %endif
    %ifndef pw_75_m89
        %define pw_75_m89 (pic32_reg + $pw_75_m89 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_75_m89
    %endif
    %ifndef pw_7723x2
        %define pw_7723x2 (pic32_reg + $pw_7723x2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_7723x2
    %endif
    %ifndef pw_804x2
        %define pw_804x2 (pic32_reg + $pw_804x2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_804x2
    %endif
    %ifndef pw_83_36
        %define pw_83_36 (pic32_reg + $pw_83_36 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_83_36
    %endif
    %ifndef pw_84_55
        %define pw_84_55 (pic32_reg + $pw_84_55 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_84_55
    %endif
    %ifndef pw_89_75
        %define pw_89_75 (pic32_reg + $pw_89_75 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_89_75
    %endif
    %ifndef pw_96
        %define pw_96 (pic32_reg + $pw_96 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_96
    %endif
    %ifndef pw_9760x2
        %define pw_9760x2 (pic32_reg + $pw_9760x2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_9760x2
    %endif
    %ifndef pw_9929_m5283
        %define pw_9929_m5283 (pic32_reg + $pw_9929_m5283 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_9929_m5283
    %endif
    %ifndef pw_9_4
        %define pw_9_4 (pic32_reg + $pw_9_4 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_9_4
    %endif
    %ifndef pw_asc
        %define pw_asc (pic32_reg + $pw_asc - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_asc
    %endif
    %ifndef pw_bap_mul1
        %define pw_bap_mul1 (pic32_reg + $pw_bap_mul1 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_bap_mul1
    %endif
    %ifndef pw_bap_mul2
        %define pw_bap_mul2 (pic32_reg + $pw_bap_mul2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_bap_mul2
    %endif
    %ifndef pw_bi_8
        %define pw_bi_8 (pic32_reg + $pw_bi_8 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_bi_8
    %endif
    %ifndef pw_col_coeffs
        %define pw_col_coeffs (pic32_reg + $pw_col_coeffs - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_col_coeffs
    %endif
    %ifndef pw_desc
        %define pw_desc (pic32_reg + $pw_desc - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_desc
    %endif
    %ifndef pw_ff00
        %define pw_ff00 (pic32_reg + $pw_ff00 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_ff00
    %endif
    %ifndef pw_m10394x2
        %define pw_m10394x2 (pic32_reg + $pw_m10394x2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_m10394x2
    %endif
    %ifndef pw_m10_22
        %define pw_m10_22 (pic32_reg + $pw_m10_22 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_m10_22
    %endif
    %ifndef pw_m11003x2
        %define pw_m11003x2 (pic32_reg + $pw_m11003x2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_m11003x2
    %endif
    %ifndef pw_m16_15
        %define pw_m16_15 (pic32_reg + $pw_m16_15 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_m16_15
    %endif
    %ifndef pw_m2
        %define pw_m2 (pic32_reg + $pw_m2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_m2
    %endif
    %ifndef pw_m2048
        %define pw_m2048 (pic32_reg + $pw_m2048 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_m2048
    %endif
    %ifndef pw_m2404x2
        %define pw_m2404x2 (pic32_reg + $pw_m2404x2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_m2404x2
    %endif
    %ifndef pw_m255
        %define pw_m255 (pic32_reg + $pw_m255 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_m255
    %endif
    %ifndef pw_m256
        %define pw_m256 (pic32_reg + $pw_m256 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_m256
    %endif
    %ifndef pw_m3
        %define pw_m3 (pic32_reg + $pw_m3 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_m3
    %endif
    %ifndef pw_m32101234
        %define pw_m32101234 (pic32_reg + $pw_m32101234 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_m32101234
    %endif
    %ifndef pw_m4756x2
        %define pw_m4756x2 (pic32_reg + $pw_m4756x2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_m4756x2
    %endif
    %ifndef pw_m4_m9
        %define pw_m4_m9 (pic32_reg + $pw_m4_m9 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_m4_m9
    %endif
    %ifndef pw_m4to4
        %define pw_m4to4 (pic32_reg + $pw_m4to4 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_m4to4
    %endif
    %ifndef pw_m512
        %define pw_m512 (pic32_reg + $pw_m512 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_m512
    %endif
    %ifndef pw_m5520x2
        %define pw_m5520x2 (pic32_reg + $pw_m5520x2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_m5520x2
    %endif
    %ifndef pw_m74_m29
        %define pw_m74_m29 (pic32_reg + $pw_m74_m29 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_m74_m29
    %endif
    %ifndef pw_m8423x2
        %define pw_m8423x2 (pic32_reg + $pw_m8423x2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_m8423x2
    %endif
    %ifndef pw_m89_m50
        %define pw_m89_m50 (pic32_reg + $pw_m89_m50 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_m89_m50
    %endif
    %ifndef pw_m8tom1
        %define pw_m8tom1 (pic32_reg + $pw_m8tom1 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_m8tom1
    %endif
    %ifndef pw_m9102x2
        %define pw_m9102x2 (pic32_reg + $pw_m9102x2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_m9102x2
    %endif
    %ifndef pw_m9_m16
        %define pw_m9_m16 (pic32_reg + $pw_m9_m16 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_m9_m16
    %endif
    %ifndef pw_mask10
        %define pw_mask10 (pic32_reg + $pw_mask10 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_mask10
    %endif
    %ifndef pw_mask12
        %define pw_mask12 (pic32_reg + $pw_mask12 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_mask12
    %endif
    %ifndef pw_pixel_max_12
        %define pw_pixel_max_12 (pic32_reg + $pw_pixel_max_12 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_pixel_max_12
    %endif
    %ifndef pw_planar4_a
        %define pw_planar4_a (pic32_reg + $pw_planar4_a - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_planar4_a
    %endif
    %ifndef pw_planar4_b
        %define pw_planar4_b (pic32_reg + $pw_planar4_b - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_planar4_b
    %endif
    %ifndef pw_planar4_vy0
        %define pw_planar4_vy0 (pic32_reg + $pw_planar4_vy0 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_planar4_vy0
    %endif
    %ifndef pw_planar4_vy1
        %define pw_planar4_vy1 (pic32_reg + $pw_planar4_vy1 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_planar4_vy1
    %endif
    %ifndef pw_planar4_yb0
        %define pw_planar4_yb0 (pic32_reg + $pw_planar4_yb0 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_planar4_yb0
    %endif
    %ifndef pw_planar4_yb1
        %define pw_planar4_yb1 (pic32_reg + $pw_planar4_yb1 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_planar4_yb1
    %endif
    %ifndef pw_qmf_coeffs
        %define pw_qmf_coeffs (pic32_reg + $pw_qmf_coeffs - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_qmf_coeffs
    %endif
    %ifndef pw_qmf_coeffs2
        %define pw_qmf_coeffs2 (pic32_reg + $pw_qmf_coeffs2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_qmf_coeffs2
    %endif
    %ifndef pw_qmf_coeffs3
        %define pw_qmf_coeffs3 (pic32_reg + $pw_qmf_coeffs3 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_qmf_coeffs3
    %endif
    %ifndef pw_qmf_coeffs4
        %define pw_qmf_coeffs4 (pic32_reg + $pw_qmf_coeffs4 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_qmf_coeffs4
    %endif
    %ifndef reverse_shuffle
        %define reverse_shuffle (pic32_reg + $reverse_shuffle - hxffmpeg_pic32_anchor)
        %define pic32_on_reverse_shuffle
    %endif
    %ifndef rgb24_shuf1
        %define rgb24_shuf1 (pic32_reg + $rgb24_shuf1 - hxffmpeg_pic32_anchor)
        %define pic32_on_rgb24_shuf1
    %endif
    %ifndef rgb24_shuf2
        %define rgb24_shuf2 (pic32_reg + $rgb24_shuf2 - hxffmpeg_pic32_anchor)
        %define pic32_on_rgb24_shuf2
    %endif
    %ifndef rgb24_shuf3
        %define rgb24_shuf3 (pic32_reg + $rgb24_shuf3 - hxffmpeg_pic32_anchor)
        %define pic32_on_rgb24_shuf3
    %endif
    %ifndef rgb_UVrnd
        %define rgb_UVrnd (pic32_reg + $rgb_UVrnd - hxffmpeg_pic32_anchor)
        %define pic32_on_rgb_UVrnd
    %endif
    %ifndef rgb_Yrnd
        %define rgb_Yrnd (pic32_reg + $rgb_Yrnd - hxffmpeg_pic32_anchor)
        %define pic32_on_rgb_Yrnd
    %endif
    %ifndef row_16x16
        %define row_16x16 (pic32_reg + $row_16x16 - hxffmpeg_pic32_anchor)
        %define pic32_on_row_16x16
    %endif
    %ifndef row_8x8
        %define row_8x8 (pic32_reg + $row_8x8 - hxffmpeg_pic32_anchor)
        %define pic32_on_row_8x8
    %endif
    %ifndef s15_perm
        %define s15_perm (pic32_reg + $s15_perm - hxffmpeg_pic32_anchor)
        %define pic32_on_s15_perm
    %endif
    %ifndef s16_mult_even
        %define s16_mult_even (pic32_reg + $s16_mult_even - hxffmpeg_pic32_anchor)
        %define pic32_on_s16_mult_even
    %endif
    %ifndef s16_mult_odd1
        %define s16_mult_odd1 (pic32_reg + $s16_mult_odd1 - hxffmpeg_pic32_anchor)
        %define pic32_on_s16_mult_odd1
    %endif
    %ifndef s16_mult_odd2
        %define s16_mult_odd2 (pic32_reg + $s16_mult_odd2 - hxffmpeg_pic32_anchor)
        %define pic32_on_s16_mult_odd2
    %endif
    %ifndef s16_perm
        %define s16_perm (pic32_reg + $s16_perm - hxffmpeg_pic32_anchor)
        %define pic32_on_s16_perm
    %endif
    %ifndef s8_mult_odd
        %define s8_mult_odd (pic32_reg + $s8_mult_odd - hxffmpeg_pic32_anchor)
        %define pic32_on_s8_mult_odd
    %endif
    %ifndef s8_perm_even
        %define s8_perm_even (pic32_reg + $s8_perm_even - hxffmpeg_pic32_anchor)
        %define pic32_on_s8_perm_even
    %endif
    %ifndef s8_perm_odd1
        %define s8_perm_odd1 (pic32_reg + $s8_perm_odd1 - hxffmpeg_pic32_anchor)
        %define pic32_on_s8_perm_odd1
    %endif
    %ifndef s8_perm_odd2
        %define s8_perm_odd2 (pic32_reg + $s8_perm_odd2 - hxffmpeg_pic32_anchor)
        %define pic32_on_s8_perm_odd2
    %endif
    %ifndef scan8_mem
        %define scan8_mem (pic32_reg + $scan8_mem - hxffmpeg_pic32_anchor)
        %define pic32_on_scan8_mem
    %endif
    %ifndef shift3_10
        %define shift3_10 (pic32_reg + $shift3_10 - hxffmpeg_pic32_anchor)
        %define pic32_on_shift3_10
    %endif
    %ifndef shift3_12
        %define shift3_12 (pic32_reg + $shift3_12 - hxffmpeg_pic32_anchor)
        %define pic32_on_shift3_12
    %endif
    %ifndef shift3_8
        %define shift3_8 (pic32_reg + $shift3_8 - hxffmpeg_pic32_anchor)
        %define pic32_on_shift3_8
    %endif
    %ifndef shift_12
        %define shift_12 (pic32_reg + $shift_12 - hxffmpeg_pic32_anchor)
        %define pic32_on_shift_12
    %endif
    %ifndef shuf_packus_avx2
        %define shuf_packus_avx2 (pic32_reg + $shuf_packus_avx2 - hxffmpeg_pic32_anchor)
        %define pic32_on_shuf_packus_avx2
    %endif
    %ifndef shuf_rgb_12x4
        %define shuf_rgb_12x4 (pic32_reg + $shuf_rgb_12x4 - hxffmpeg_pic32_anchor)
        %define pic32_on_shuf_rgb_12x4
    %endif
    %ifndef shuf_rgb_3x56
        %define shuf_rgb_3x56 (pic32_reg + $shuf_rgb_3x56 - hxffmpeg_pic32_anchor)
        %define pic32_on_shuf_rgb_3x56
    %endif
    %ifndef shuffle
        %define shuffle (pic32_reg + $shuffle - hxffmpeg_pic32_anchor)
        %define pic32_on_shuffle
    %endif
    %ifndef shuffle_mask16_0
        %define shuffle_mask16_0 (pic32_reg + $shuffle_mask16_0 - hxffmpeg_pic32_anchor)
        %define pic32_on_shuffle_mask16_0
    %endif
    %ifndef shuffle_mask16_1
        %define shuffle_mask16_1 (pic32_reg + $shuffle_mask16_1 - hxffmpeg_pic32_anchor)
        %define pic32_on_shuffle_mask16_1
    %endif
    %ifndef shuffle_mask16_2
        %define shuffle_mask16_2 (pic32_reg + $shuffle_mask16_2 - hxffmpeg_pic32_anchor)
        %define pic32_on_shuffle_mask16_2
    %endif
    %ifndef shuffle_mask8
        %define shuffle_mask8 (pic32_reg + $shuffle_mask8 - hxffmpeg_pic32_anchor)
        %define pic32_on_shuffle_mask8
    %endif
    %ifndef sixtap_filter4_hb_m
        %define sixtap_filter4_hb_m (pic32_reg + $sixtap_filter4_hb_m - hxffmpeg_pic32_anchor)
        %define pic32_on_sixtap_filter4_hb_m
    %endif
    %ifndef sixtap_filter_b_m
        %define sixtap_filter_b_m (pic32_reg + $sixtap_filter_b_m - hxffmpeg_pic32_anchor)
        %define pic32_on_sixtap_filter_b_m
    %endif
    %ifndef sixtap_filter_hb_m
        %define sixtap_filter_hb_m (pic32_reg + $sixtap_filter_hb_m - hxffmpeg_pic32_anchor)
        %define pic32_on_sixtap_filter_hb_m
    %endif
    %ifndef sixtap_filter_v_m
        %define sixtap_filter_v_m (pic32_reg + $sixtap_filter_v_m - hxffmpeg_pic32_anchor)
        %define pic32_on_sixtap_filter_v_m
    %endif
    %ifndef sq_1
        %define sq_1 (pic32_reg + $sq_1 - hxffmpeg_pic32_anchor)
        %define pic32_on_sq_1
    %endif
    %ifndef sqrt2
        %define sqrt2 (pic32_reg + $sqrt2 - hxffmpeg_pic32_anchor)
        %define pic32_on_sqrt2
    %endif
    %ifndef swizzle
        %define swizzle (pic32_reg + $swizzle - hxffmpeg_pic32_anchor)
        %define pic32_on_swizzle
    %endif
    %ifndef tail_mask_avx512icl
        %define tail_mask_avx512icl (pic32_reg + $tail_mask_avx512icl - hxffmpeg_pic32_anchor)
        %define pic32_on_tail_mask_avx512icl
    %endif
    %ifndef tan1
        %define tan1 (pic32_reg + $tan1 - hxffmpeg_pic32_anchor)
        %define pic32_on_tan1
    %endif
    %ifndef tan2
        %define tan2 (pic32_reg + $tan2 - hxffmpeg_pic32_anchor)
        %define pic32_on_tan2
    %endif
    %ifndef tan3
        %define tan3 (pic32_reg + $tan3 - hxffmpeg_pic32_anchor)
        %define pic32_on_tan3
    %endif
    %ifndef tap1
        %define tap1 (pic32_reg + $tap1 - hxffmpeg_pic32_anchor)
        %define pic32_on_tap1
    %endif
    %ifndef tap2
        %define tap2 (pic32_reg + $tap2 - hxffmpeg_pic32_anchor)
        %define pic32_on_tap2
    %endif
    %ifndef tap3
        %define tap3 (pic32_reg + $tap3 - hxffmpeg_pic32_anchor)
        %define pic32_on_tap3
    %endif
    %ifndef tm_shuf
        %define tm_shuf (pic32_reg + $tm_shuf - hxffmpeg_pic32_anchor)
        %define pic32_on_tm_shuf
    %endif
    %ifndef trans_coeff32
        %define trans_coeff32 (pic32_reg + $trans_coeff32 - hxffmpeg_pic32_anchor)
        %define pic32_on_trans_coeff32
    %endif
    %ifndef trans_coeffs16
        %define trans_coeffs16 (pic32_reg + $trans_coeffs16 - hxffmpeg_pic32_anchor)
        %define pic32_on_trans_coeffs16
    %endif
    %ifndef u_shuf
        %define u_shuf (pic32_reg + $u_shuf - hxffmpeg_pic32_anchor)
        %define pic32_on_u_shuf
    %endif
    %ifndef u_shuf_avx512icl
        %define u_shuf_avx512icl (pic32_reg + $u_shuf_avx512icl - hxffmpeg_pic32_anchor)
        %define pic32_on_u_shuf_avx512icl
    %endif
    %ifndef u_shuf_ymm
        %define u_shuf_ymm (pic32_reg + $u_shuf_ymm - hxffmpeg_pic32_anchor)
        %define pic32_on_u_shuf_ymm
    %endif
    %ifndef unicoeff
        %define unicoeff (pic32_reg + $unicoeff - hxffmpeg_pic32_anchor)
        %define pic32_on_unicoeff
    %endif
    %ifndef unpack_mult
        %define unpack_mult (pic32_reg + $unpack_mult - hxffmpeg_pic32_anchor)
        %define pic32_on_unpack_mult
    %endif
    %ifndef unpack_shuf
        %define unpack_shuf (pic32_reg + $unpack_shuf - hxffmpeg_pic32_anchor)
        %define pic32_on_unpack_shuf
    %endif
    %ifndef unpack_shuf_avx2
        %define unpack_shuf_avx2 (pic32_reg + $unpack_shuf_avx2 - hxffmpeg_pic32_anchor)
        %define pic32_on_unpack_shuf_avx2
    %endif
    %ifndef unpack_shuf_avx512icl
        %define unpack_shuf_avx512icl (pic32_reg + $unpack_shuf_avx512icl - hxffmpeg_pic32_anchor)
        %define pic32_on_unpack_shuf_avx512icl
    %endif
    %ifndef unpad
        %define unpad (pic32_reg + $unpad - hxffmpeg_pic32_anchor)
        %define pic32_on_unpad
    %endif
    %ifndef v210_chroma_shuf
        %define v210_chroma_shuf (pic32_reg + $v210_chroma_shuf - hxffmpeg_pic32_anchor)
        %define pic32_on_v210_chroma_shuf
    %endif
    %ifndef v210_chroma_shuf2
        %define v210_chroma_shuf2 (pic32_reg + $v210_chroma_shuf2 - hxffmpeg_pic32_anchor)
        %define pic32_on_v210_chroma_shuf2
    %endif
    %ifndef v210_chroma_shuf_avx2
        %define v210_chroma_shuf_avx2 (pic32_reg + $v210_chroma_shuf_avx2 - hxffmpeg_pic32_anchor)
        %define pic32_on_v210_chroma_shuf_avx2
    %endif
    %ifndef v210_luma_permute
        %define v210_luma_permute (pic32_reg + $v210_luma_permute - hxffmpeg_pic32_anchor)
        %define pic32_on_v210_luma_permute
    %endif
    %ifndef v210_luma_shuf
        %define v210_luma_shuf (pic32_reg + $v210_luma_shuf - hxffmpeg_pic32_anchor)
        %define pic32_on_v210_luma_shuf
    %endif
    %ifndef v210_luma_shuf_avx2
        %define v210_luma_shuf_avx2 (pic32_reg + $v210_luma_shuf_avx2 - hxffmpeg_pic32_anchor)
        %define pic32_on_v210_luma_shuf_avx2
    %endif
    %ifndef v210_mult
        %define v210_mult (pic32_reg + $v210_mult - hxffmpeg_pic32_anchor)
        %define pic32_on_v210_mult
    %endif
    %ifndef v210_shift
        %define v210_shift (pic32_reg + $v210_shift - hxffmpeg_pic32_anchor)
        %define pic32_on_v210_shift
    %endif
    %ifndef v_shuf
        %define v_shuf (pic32_reg + $v_shuf - hxffmpeg_pic32_anchor)
        %define pic32_on_v_shuf
    %endif
    %ifndef v_shuf_avx512icl
        %define v_shuf_avx512icl (pic32_reg + $v_shuf_avx512icl - hxffmpeg_pic32_anchor)
        %define pic32_on_v_shuf_avx512icl
    %endif
    %ifndef v_shuf_ymm
        %define v_shuf_ymm (pic32_reg + $v_shuf_ymm - hxffmpeg_pic32_anchor)
        %define pic32_on_v_shuf_ymm
    %endif
    %ifndef vector
        %define vector (pic32_reg + $vector - hxffmpeg_pic32_anchor)
        %define pic32_on_vector
    %endif
    %ifndef vp3_idct_data
        %define vp3_idct_data (pic32_reg + $vp3_idct_data - hxffmpeg_pic32_anchor)
        %define pic32_on_vp3_idct_data
    %endif
    %ifndef w1
        %define w1 (pic32_reg + $w1 - hxffmpeg_pic32_anchor)
        %define pic32_on_w1
    %endif
    %ifndef walkenIdctRounders
        %define walkenIdctRounders (pic32_reg + $walkenIdctRounders - hxffmpeg_pic32_anchor)
        %define pic32_on_walkenIdctRounders
    %endif
    %ifndef wm1010
        %define wm1010 (pic32_reg + $wm1010 - hxffmpeg_pic32_anchor)
        %define pic32_on_wm1010
    %endif
    %ifndef word_unpack_shuf
        %define word_unpack_shuf (pic32_reg + $word_unpack_shuf - hxffmpeg_pic32_anchor)
        %define pic32_on_word_unpack_shuf
    %endif
    %ifndef y_shuf
        %define y_shuf (pic32_reg + $y_shuf - hxffmpeg_pic32_anchor)
        %define pic32_on_y_shuf
    %endif
    %ifndef y_shuf_avx512icl
        %define y_shuf_avx512icl (pic32_reg + $y_shuf_avx512icl - hxffmpeg_pic32_anchor)
        %define pic32_on_y_shuf_avx512icl
    %endif
    %ifndef yuv2nv12_permute_mask
        %define yuv2nv12_permute_mask (pic32_reg + $yuv2nv12_permute_mask - hxffmpeg_pic32_anchor)
        %define pic32_on_yuv2nv12_permute_mask
    %endif
    %ifndef yuv2nv12_shuffle_mask
        %define yuv2nv12_shuffle_mask (pic32_reg + $yuv2nv12_shuffle_mask - hxffmpeg_pic32_anchor)
        %define pic32_on_yuv2nv12_shuffle_mask
    %endif
    %ifndef yuv2nv21_shuffle_mask
        %define yuv2nv21_shuffle_mask (pic32_reg + $yuv2nv21_shuffle_mask - hxffmpeg_pic32_anchor)
        %define pic32_on_yuv2nv21_shuffle_mask
    %endif
    %ifndef yuv2yuvX_10_start
        %define yuv2yuvX_10_start (pic32_reg + $yuv2yuvX_10_start - hxffmpeg_pic32_anchor)
        %define pic32_on_yuv2yuvX_10_start
    %endif
    %ifndef yuv2yuvX_10_upper
        %define yuv2yuvX_10_upper (pic32_reg + $yuv2yuvX_10_upper - hxffmpeg_pic32_anchor)
        %define pic32_on_yuv2yuvX_10_upper
    %endif
    %ifndef yuv2yuvX_16_start
        %define yuv2yuvX_16_start (pic32_reg + $yuv2yuvX_16_start - hxffmpeg_pic32_anchor)
        %define pic32_on_yuv2yuvX_16_start
    %endif
    %ifndef yuv2yuvX_9_start
        %define yuv2yuvX_9_start (pic32_reg + $yuv2yuvX_9_start - hxffmpeg_pic32_anchor)
        %define pic32_on_yuv2yuvX_9_start
    %endif
    %ifndef yuv2yuvX_9_upper
        %define yuv2yuvX_9_upper (pic32_reg + $yuv2yuvX_9_upper - hxffmpeg_pic32_anchor)
        %define pic32_on_yuv2yuvX_9_upper
    %endif
    %ifndef abs_mask
        %define abs_mask (pic32_reg + $abs_mask - hxffmpeg_pic32_anchor)
        %define pic32_on_abs_mask
    %endif
    %ifndef data_n1
        %define data_n1 (pic32_reg + $data_n1 - hxffmpeg_pic32_anchor)
        %define pic32_on_data_n1
    %endif
    %ifndef data_n2
        %define data_n2 (pic32_reg + $data_n2 - hxffmpeg_pic32_anchor)
        %define pic32_on_data_n2
    %endif
    %ifndef data_p1
        %define data_p1 (pic32_reg + $data_p1 - hxffmpeg_pic32_anchor)
        %define pic32_on_data_p1
    %endif
    %ifndef data_p2
        %define data_p2 (pic32_reg + $data_p2 - hxffmpeg_pic32_anchor)
        %define pic32_on_data_p2
    %endif
    %ifndef half
        %define half (pic32_reg + $half - hxffmpeg_pic32_anchor)
        %define pic32_on_half
    %endif
    %ifndef pb_1
        %define pb_1 (pic32_reg + $pb_1 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_1
    %endif
    %ifndef pb_127
        %define pb_127 (pic32_reg + $pb_127 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_127
    %endif
    %ifndef pb_128
        %define pb_128 (pic32_reg + $pb_128 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_128
    %endif
    %ifndef pb_255
        %define pb_255 (pic32_reg + $pb_255 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_255
    %endif
    %ifndef pb_flip_byte
        %define pb_flip_byte (pic32_reg + $pb_flip_byte - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_flip_byte
    %endif
    %ifndef pb_flip_short
        %define pb_flip_short (pic32_reg + $pb_flip_short - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_flip_short
    %endif
    %ifndef pb_hi_pack_shuffle16
        %define pb_hi_pack_shuffle16 (pic32_reg + $pb_hi_pack_shuffle16 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_hi_pack_shuffle16
    %endif
    %ifndef pb_lo_pack_shuffle16
        %define pb_lo_pack_shuffle16 (pic32_reg + $pb_lo_pack_shuffle16 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_lo_pack_shuffle16
    %endif
    %ifndef pb_mask
        %define pb_mask (pic32_reg + $pb_mask - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_mask
    %endif
    %ifndef pb_shuffle16
        %define pb_shuffle16 (pic32_reg + $pb_shuffle16 - hxffmpeg_pic32_anchor)
        %define pic32_on_pb_shuffle16
    %endif
    %ifndef pd_131072
        %define pd_131072 (pic32_reg + $pd_131072 - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_131072
    %endif
    %ifndef pd_1_256
        %define pd_1_256 (pic32_reg + $pd_1_256 - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_1_256
    %endif
    %ifndef pd_1f
        %define pd_1f (pic32_reg + $pd_1f - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_1f
    %endif
    %ifndef pd_32768
        %define pd_32768 (pic32_reg + $pd_32768 - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_32768
    %endif
    %ifndef pd_3f
        %define pd_3f (pic32_reg + $pd_3f - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_3f
    %endif
    %ifndef pd_65535
        %define pd_65535 (pic32_reg + $pd_65535 - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_65535
    %endif
    %ifndef pd_8000
        %define pd_8000 (pic32_reg + $pd_8000 - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_8000
    %endif
    %ifndef pd_8192
        %define pd_8192 (pic32_reg + $pd_8192 - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_8192
    %endif
    %ifndef pd_int32_max
        %define pd_int32_max (pic32_reg + $pd_int32_max - hxffmpeg_pic32_anchor)
        %define pic32_on_pd_int32_max
    %endif
    %ifndef pq_128
        %define pq_128 (pic32_reg + $pq_128 - hxffmpeg_pic32_anchor)
        %define pic32_on_pq_128
    %endif
    %ifndef ps_255
        %define ps_255 (pic32_reg + $ps_255 - hxffmpeg_pic32_anchor)
        %define pic32_on_ps_255
    %endif
    %ifndef pw_127
        %define pw_127 (pic32_reg + $pw_127 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_127
    %endif
    %ifndef pw_128
        %define pw_128 (pic32_reg + $pw_128 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_128
    %endif
    %ifndef pw_2
        %define pw_2 (pic32_reg + $pw_2 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_2
    %endif
    %ifndef pw_2048
        %define pw_2048 (pic32_reg + $pw_2048 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_2048
    %endif
    %ifndef pw_255
        %define pw_255 (pic32_reg + $pw_255 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_255
    %endif
    %ifndef pw_256
        %define pw_256 (pic32_reg + $pw_256 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_256
    %endif
    %ifndef pw_257
        %define pw_257 (pic32_reg + $pw_257 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_257
    %endif
    %ifndef pw_32897
        %define pw_32897 (pic32_reg + $pw_32897 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_32897
    %endif
    %ifndef pw_4
        %define pw_4 (pic32_reg + $pw_4 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_4
    %endif
    %ifndef pw_64
        %define pw_64 (pic32_reg + $pw_64 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_64
    %endif
    %ifndef pw_7f
        %define pw_7f (pic32_reg + $pw_7f - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_7f
    %endif
    %ifndef pw_8
        %define pw_8 (pic32_reg + $pw_8 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_8
    %endif
    %ifndef pw_8000
        %define pw_8000 (pic32_reg + $pw_8000 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_8000
    %endif
    %ifndef pw_8192
        %define pw_8192 (pic32_reg + $pw_8192 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_8192
    %endif
    %ifndef pw_coefhf
        %define pw_coefhf (pic32_reg + $pw_coefhf - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_coefhf
    %endif
    %ifndef pw_coefhf1
        %define pw_coefhf1 (pic32_reg + $pw_coefhf1 - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_coefhf1
    %endif
    %ifndef pw_coefsp
        %define pw_coefsp (pic32_reg + $pw_coefsp - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_coefsp
    %endif
    %ifndef pw_ff
        %define pw_ff (pic32_reg + $pw_ff - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_ff
    %endif
    %ifndef pw_splfdif
        %define pw_splfdif (pic32_reg + $pw_splfdif - hxffmpeg_pic32_anchor)
        %define pic32_on_pw_splfdif
    %endif
    %ifndef sobel_mulA
        %define sobel_mulA (pic32_reg + $sobel_mulA - hxffmpeg_pic32_anchor)
        %define pic32_on_sobel_mulA
    %endif
    %ifndef sobel_mulB
        %define sobel_mulB (pic32_reg + $sobel_mulB - hxffmpeg_pic32_anchor)
        %define pic32_on_sobel_mulB
    %endif
    %ifndef sobel_perm
        %define sobel_perm (pic32_reg + $sobel_perm - hxffmpeg_pic32_anchor)
        %define pic32_on_sobel_perm
    %endif
    %ifndef ssim_c1
        %define ssim_c1 (pic32_reg + $ssim_c1 - hxffmpeg_pic32_anchor)
        %define pic32_on_ssim_c1
    %endif
    %ifndef ssim_c2
        %define ssim_c2 (pic32_reg + $ssim_c2 - hxffmpeg_pic32_anchor)
        %define pic32_on_ssim_c2
    %endif
%endmacro

%macro pic32_undef_all 0
    %ifdef pic32_on_ARG_VAR_SHUFFE
        %undef ARG_VAR_SHUFFE
        %undef pic32_on_ARG_VAR_SHUFFE
    %endif
    %ifdef pic32_on_CLASSIFY_SHUFFE
        %undef CLASSIFY_SHUFFE
        %undef pic32_on_CLASSIFY_SHUFFE
    %endif
    %ifdef pic32_on_bilinear_filter_vb_m
        %undef bilinear_filter_vb_m
        %undef pic32_on_bilinear_filter_vb_m
    %endif
    %ifdef pic32_on_bilinear_filter_vw_m
        %undef bilinear_filter_vw_m
        %undef pic32_on_bilinear_filter_vw_m
    %endif
    %ifdef pic32_on_clip_10bit
        %undef clip_10bit
        %undef pic32_on_clip_10bit
    %endif
    %ifdef pic32_on_coeff16_0
        %undef coeff16_0
        %undef pic32_on_coeff16_0
    %endif
    %ifdef pic32_on_coeff16_1
        %undef coeff16_1
        %undef pic32_on_coeff16_1
    %endif
    %ifdef pic32_on_coeff8_0
        %undef coeff8_0
        %undef pic32_on_coeff8_0
    %endif
    %ifdef pic32_on_coeff8_1
        %undef coeff8_1
        %undef pic32_on_coeff8_1
    %endif
    %ifdef pic32_on_coeff8_2
        %undef coeff8_2
        %undef pic32_on_coeff8_2
    %endif
    %ifdef pic32_on_coeff8_3
        %undef coeff8_3
        %undef pic32_on_coeff8_3
    %endif
    %ifdef pic32_on_col_16x16
        %undef col_16x16
        %undef pic32_on_col_16x16
    %endif
    %ifdef pic32_on_col_8x8
        %undef col_8x8
        %undef pic32_on_col_8x8
    %endif
    %ifdef pic32_on_convert_to_unsigned_10bit
        %undef convert_to_unsigned_10bit
        %undef pic32_on_convert_to_unsigned_10bit
    %endif
    %ifdef pic32_on_costabs
        %undef costabs
        %undef pic32_on_costabs
    %endif
    %ifdef pic32_on_d40000
        %undef d40000
        %undef pic32_on_d40000
    %endif
    %ifdef pic32_on_d8_mult_odd
        %undef d8_mult_odd
        %undef pic32_on_d8_mult_odd
    %endif
    %ifdef pic32_on_dd15
        %undef dd15
        %undef pic32_on_dd15
    %endif
    %ifdef pic32_on_dd448
        %undef dd448
        %undef pic32_on_dd448
    %endif
    %ifdef pic32_on_default_16x16
        %undef default_16x16
        %undef pic32_on_default_16x16
    %endif
    %ifdef pic32_on_default_32x32
        %undef default_32x32
        %undef pic32_on_default_32x32
    %endif
    %ifdef pic32_on_default_8x8
        %undef default_8x8
        %undef pic32_on_default_8x8
    %endif
    %ifdef pic32_on_depad
        %undef depad
        %undef pic32_on_depad
    %endif
    %ifdef pic32_on_depad2
        %undef depad2
        %undef pic32_on_depad2
    %endif
    %ifdef pic32_on_dw1
        %undef dw1
        %undef pic32_on_dw1
    %endif
    %ifdef pic32_on_dw3
        %undef dw3
        %undef pic32_on_dw3
    %endif
    %ifdef pic32_on_dw5
        %undef dw5
        %undef pic32_on_dw5
    %endif
    %ifdef pic32_on_factor_p11_n4
        %undef factor_p11_n4
        %undef pic32_on_factor_p11_n4
    %endif
    %ifdef pic32_on_factor_p1_n1
        %undef factor_p1_n1
        %undef pic32_on_factor_p1_n1
    %endif
    %ifdef pic32_on_factor_p5_p4
        %undef factor_p5_p4
        %undef pic32_on_factor_p5_p4
    %endif
    %ifdef pic32_on_filter4_h4_shuf
        %undef filter4_h4_shuf
        %undef pic32_on_filter4_h4_shuf
    %endif
    %ifdef pic32_on_filter4_h6_shuf
        %undef filter4_h6_shuf
        %undef pic32_on_filter4_h6_shuf
    %endif
    %ifdef pic32_on_filter4_h_perm0
        %undef filter4_h_perm0
        %undef pic32_on_filter4_h_perm0
    %endif
    %ifdef pic32_on_filter4_h_perm1
        %undef filter4_h_perm1
        %undef pic32_on_filter4_h_perm1
    %endif
    %ifdef pic32_on_filter_h2_shuf
        %undef filter_h2_shuf
        %undef pic32_on_filter_h2_shuf
    %endif
    %ifdef pic32_on_filter_h4_shuf1
        %undef filter_h4_shuf1
        %undef pic32_on_filter_h4_shuf1
    %endif
    %ifdef pic32_on_filter_h4_shuf2
        %undef filter_h4_shuf2
        %undef pic32_on_filter_h4_shuf2
    %endif
    %ifdef pic32_on_filter_h6_shuf1
        %undef filter_h6_shuf1
        %undef pic32_on_filter_h6_shuf1
    %endif
    %ifdef pic32_on_filter_h6_shuf2
        %undef filter_h6_shuf2
        %undef pic32_on_filter_h6_shuf2
    %endif
    %ifdef pic32_on_filter_h6_shuf3
        %undef filter_h6_shuf3
        %undef pic32_on_filter_h6_shuf3
    %endif
    %ifdef pic32_on_flt2p15
        %undef flt2p15
        %undef pic32_on_flt2p15
    %endif
    %ifdef pic32_on_flt2p31
        %undef flt2p31
        %undef pic32_on_flt2p31
    %endif
    %ifdef pic32_on_flt2pm31
        %undef flt2pm31
        %undef pic32_on_flt2pm31
    %endif
    %ifdef pic32_on_four
        %undef four
        %undef pic32_on_four
    %endif
    %ifdef pic32_on_fourtap_filter4_b_m
        %undef fourtap_filter4_b_m
        %undef pic32_on_fourtap_filter4_b_m
    %endif
    %ifdef pic32_on_fourtap_filter_b_m
        %undef fourtap_filter_b_m
        %undef pic32_on_fourtap_filter_b_m
    %endif
    %ifdef pic32_on_fourtap_filter_v_m
        %undef fourtap_filter_v_m
        %undef pic32_on_fourtap_filter_v_m
    %endif
    %ifdef pic32_on_gbrp_shuf
        %undef gbrp_shuf
        %undef pic32_on_gbrp_shuf
    %endif
    %ifdef pic32_on_hevc_epel_filters_avx2_10
        %undef hevc_epel_filters_avx2_10
        %undef pic32_on_hevc_epel_filters_avx2_10
    %endif
    %ifdef pic32_on_hevc_epel_filters_avx2_8
        %undef hevc_epel_filters_avx2_8
        %undef pic32_on_hevc_epel_filters_avx2_8
    %endif
    %ifdef pic32_on_hevc_epel_filters_sse4_10
        %undef hevc_epel_filters_sse4_10
        %undef pic32_on_hevc_epel_filters_sse4_10
    %endif
    %ifdef pic32_on_hevc_epel_filters_sse4_12
        %undef hevc_epel_filters_sse4_12
        %undef pic32_on_hevc_epel_filters_sse4_12
    %endif
    %ifdef pic32_on_hevc_epel_filters_sse4_8
        %undef hevc_epel_filters_sse4_8
        %undef pic32_on_hevc_epel_filters_sse4_8
    %endif
    %ifdef pic32_on_hevc_qpel_filters_avx2_10
        %undef hevc_qpel_filters_avx2_10
        %undef pic32_on_hevc_qpel_filters_avx2_10
    %endif
    %ifdef pic32_on_hevc_qpel_filters_avx2_8
        %undef hevc_qpel_filters_avx2_8
        %undef pic32_on_hevc_qpel_filters_avx2_8
    %endif
    %ifdef pic32_on_hevc_qpel_filters_avx512icl_h_16
        %undef hevc_qpel_filters_avx512icl_h_16
        %undef pic32_on_hevc_qpel_filters_avx512icl_h_16
    %endif
    %ifdef pic32_on_hevc_qpel_filters_avx512icl_h_32
        %undef hevc_qpel_filters_avx512icl_h_32
        %undef pic32_on_hevc_qpel_filters_avx512icl_h_32
    %endif
    %ifdef pic32_on_hevc_qpel_filters_avx512icl_h_4
        %undef hevc_qpel_filters_avx512icl_h_4
        %undef pic32_on_hevc_qpel_filters_avx512icl_h_4
    %endif
    %ifdef pic32_on_hevc_qpel_filters_avx512icl_h_64
        %undef hevc_qpel_filters_avx512icl_h_64
        %undef pic32_on_hevc_qpel_filters_avx512icl_h_64
    %endif
    %ifdef pic32_on_hevc_qpel_filters_avx512icl_h_8
        %undef hevc_qpel_filters_avx512icl_h_8
        %undef pic32_on_hevc_qpel_filters_avx512icl_h_8
    %endif
    %ifdef pic32_on_hevc_qpel_filters_avx512icl_v_8
        %undef hevc_qpel_filters_avx512icl_v_8
        %undef pic32_on_hevc_qpel_filters_avx512icl_v_8
    %endif
    %ifdef pic32_on_hevc_qpel_filters_sse4_10
        %undef hevc_qpel_filters_sse4_10
        %undef pic32_on_hevc_qpel_filters_sse4_10
    %endif
    %ifdef pic32_on_hevc_qpel_filters_sse4_12
        %undef hevc_qpel_filters_sse4_12
        %undef pic32_on_hevc_qpel_filters_sse4_12
    %endif
    %ifdef pic32_on_hevc_qpel_filters_sse4_8
        %undef hevc_qpel_filters_sse4_8
        %undef pic32_on_hevc_qpel_filters_sse4_8
    %endif
    %ifdef pic32_on_iTab1
        %undef iTab1
        %undef pic32_on_iTab1
    %endif
    %ifdef pic32_on_iTab2
        %undef iTab2
        %undef pic32_on_iTab2
    %endif
    %ifdef pic32_on_iTab3
        %undef iTab3
        %undef pic32_on_iTab3
    %endif
    %ifdef pic32_on_iTab4
        %undef iTab4
        %undef pic32_on_iTab4
    %endif
    %ifdef pic32_on_idct_coeffs
        %undef idct_coeffs
        %undef pic32_on_idct_coeffs
    %endif
    %ifdef pic32_on_input_mask_avx512icl
        %undef input_mask_avx512icl
        %undef pic32_on_input_mask_avx512icl
    %endif
    %ifdef pic32_on_kmask
        %undef kmask
        %undef pic32_on_kmask
    %endif
    %ifdef pic32_on_mask_dw036
        %undef mask_dw036
        %undef pic32_on_mask_dw036
    %endif
    %ifdef pic32_on_mask_dw147
        %undef mask_dw147
        %undef pic32_on_mask_dw147
    %endif
    %ifdef pic32_on_mask_dw25
        %undef mask_dw25
        %undef pic32_on_mask_dw25
    %endif
    %ifdef pic32_on_mask_mix
        %undef mask_mix
        %undef pic32_on_mask_mix
    %endif
    %ifdef pic32_on_mask_mix48
        %undef mask_mix48
        %undef pic32_on_mask_mix48
    %endif
    %ifdef pic32_on_mask_mmmmpppm
        %undef mask_mmmmpppm
        %undef pic32_on_mask_mmmmpppm
    %endif
    %ifdef pic32_on_mask_mmppmmmm
        %undef mask_mmppmmmm
        %undef pic32_on_mask_mmppmmmm
    %endif
    %ifdef pic32_on_mask_mpmppmpm
        %undef mask_mpmppmpm
        %undef pic32_on_mask_mpmppmpm
    %endif
    %ifdef pic32_on_mask_mppmmpmp
        %undef mask_mppmmpmp
        %undef pic32_on_mask_mppmmpmp
    %endif
    %ifdef pic32_on_mask_pmmppmmp
        %undef mask_pmmppmmp
        %undef pic32_on_mask_pmmppmmp
    %endif
    %ifdef pic32_on_mask_pmpmpmpm
        %undef mask_pmpmpmpm
        %undef pic32_on_mask_pmpmpmpm
    %endif
    %ifdef pic32_on_mask_ppmpmmpm
        %undef mask_ppmpmmpm
        %undef pic32_on_mask_ppmpmmpm
    %endif
    %ifdef pic32_on_max_19bit_int
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
    %endif
    %ifdef pic32_on_max_pixels_12
        %undef max_pixels_12
        %undef pic32_on_max_pixels_12
    %endif
    %ifdef pic32_on_minshort
        %undef minshort
        %undef pic32_on_minshort
    %endif
    %ifdef pic32_on_pack19
        %undef pack19
        %undef pic32_on_pack19
    %endif
    %ifdef pic32_on_pad10
        %undef pad10
        %undef pic32_on_pad10
    %endif
    %ifdef pic32_on_pad20
        %undef pad20
        %undef pic32_on_pad20
    %endif
    %ifdef pic32_on_pad30
        %undef pad30
        %undef pic32_on_pad30
    %endif
    %ifdef pic32_on_param_shuffe_0
        %undef param_shuffe_0
        %undef pic32_on_param_shuffe_0
    %endif
    %ifdef pic32_on_param_shuffe_1
        %undef param_shuffe_1
        %undef pic32_on_param_shuffe_1
    %endif
    %ifdef pic32_on_param_shuffe_2
        %undef param_shuffe_2
        %undef pic32_on_param_shuffe_2
    %endif
    %ifdef pic32_on_param_shuffe_3
        %undef param_shuffe_3
        %undef pic32_on_param_shuffe_3
    %endif
    %ifdef pic32_on_partial_bytes_shuf_tab
        %undef partial_bytes_shuf_tab
        %undef pic32_on_partial_bytes_shuf_tab
    %endif
    %ifdef pic32_on_pb_02468ACE_13579BDF
        %undef pb_02468ACE_13579BDF
        %undef pic32_on_pb_02468ACE_13579BDF
    %endif
    %ifdef pic32_on_pb_03
        %undef pb_03
        %undef pic32_on_pb_03
    %endif
    %ifdef pic32_on_pb_07
        %undef pb_07
        %undef pic32_on_pb_07
    %endif
    %ifdef pic32_on_pb_0to2_5x3
        %undef pb_0to2_5x3
        %undef pic32_on_pb_0to2_5x3
    %endif
    %ifdef pic32_on_pb_0to5_2x7
        %undef pb_0to5_2x7
        %undef pic32_on_pb_0to5_2x7
    %endif
    %ifdef pic32_on_pb_0to6_9x7
        %undef pb_0to6_9x7
        %undef pic32_on_pb_0to6_9x7
    %endif
    %ifdef pic32_on_pb_0to7_67x4
        %undef pb_0to7_67x4
        %undef pic32_on_pb_0to7_67x4
    %endif
    %ifdef pic32_on_pb_10
        %undef pb_10
        %undef pic32_on_pb_10
    %endif
    %ifdef pic32_on_pb_13456_3xm1
        %undef pb_13456_3xm1
        %undef pic32_on_pb_13456_3xm1
    %endif
    %ifdef pic32_on_pb_15x0_1xm1
        %undef pb_15x0_1xm1
        %undef pic32_on_pb_15x0_1xm1
    %endif
    %ifdef pic32_on_pb_18_63
        %undef pb_18_63
        %undef pic32_on_pb_18_63
    %endif
    %ifdef pic32_on_pb_18_m4
        %undef pb_18_m4
        %undef pic32_on_pb_18_m4
    %endif
    %ifdef pic32_on_pb_1to6_10x7
        %undef pb_1to6_10x7
        %undef pic32_on_pb_1to6_10x7
    %endif
    %ifdef pic32_on_pb_1toE_2xF
        %undef pb_1toE_2xF
        %undef pic32_on_pb_1toE_2xF
    %endif
    %ifdef pic32_on_pb_27_63
        %undef pb_27_63
        %undef pic32_on_pb_27_63
    %endif
    %ifdef pic32_on_pb_2to15_14_15
        %undef pb_2to15_14_15
        %undef pic32_on_pb_2to15_14_15
    %endif
    %ifdef pic32_on_pb_2to6_11x7
        %undef pb_2to6_11x7
        %undef pic32_on_pb_2to6_11x7
    %endif
    %ifdef pic32_on_pb_2to6_3x7
        %undef pb_2to6_3x7
        %undef pic32_on_pb_2to6_3x7
    %endif
    %ifdef pic32_on_pb_2toE_3xF
        %undef pb_2toE_3xF
        %undef pic32_on_pb_2toE_3xF
    %endif
    %ifdef pic32_on_pb_36_m4
        %undef pb_36_m4
        %undef pic32_on_pb_36_m4
    %endif
    %ifdef pic32_on_pb_3_1
        %undef pb_3_1
        %undef pic32_on_pb_3_1
    %endif
    %ifdef pic32_on_pb_4
        %undef pb_4
        %undef pic32_on_pb_4
    %endif
    %ifdef pic32_on_pb_40
        %undef pb_40
        %undef pic32_on_pb_40
    %endif
    %ifdef pic32_on_pb_4_5_8to13_8x0
        %undef pb_4_5_8to13_8x0
        %undef pic32_on_pb_4_5_8to13_8x0
    %endif
    %ifdef pic32_on_pb_4x3_4x2_4x1_4x0
        %undef pb_4x3_4x2_4x1_4x0
        %undef pic32_on_pb_4x3_4x2_4x1_4x0
    %endif
    %ifdef pic32_on_pb_53_m3
        %undef pb_53_m3
        %undef pic32_on_pb_53_m3
    %endif
    %ifdef pic32_on_pb_6012_4xm1
        %undef pb_6012_4xm1
        %undef pic32_on_pb_6012_4xm1
    %endif
    %ifdef pic32_on_pb_6x0_2xm1
        %undef pb_6x0_2xm1
        %undef pic32_on_pb_6x0_2xm1
    %endif
    %ifdef pic32_on_pb_6xm1_246_8toE
        %undef pb_6xm1_246_8toE
        %undef pic32_on_pb_6xm1_246_8toE
    %endif
    %ifdef pic32_on_pb_6xm1_2x0
        %undef pb_6xm1_2x0
        %undef pic32_on_pb_6xm1_2x0
    %endif
    %ifdef pic32_on_pb_6xm1_BDF_0to6
        %undef pb_6xm1_BDF_0to6
        %undef pic32_on_pb_6xm1_BDF_0to6
    %endif
    %ifdef pic32_on_pb_82
        %undef pb_82
        %undef pic32_on_pb_82
    %endif
    %ifdef pic32_on_pb_8x1_8x0
        %undef pb_8x1_8x0
        %undef pic32_on_pb_8x1_8x0
    %endif
    %ifdef pic32_on_pb_8x3_8x2
        %undef pb_8x3_8x2
        %undef pic32_on_pb_8x3_8x2
    %endif
    %ifdef pic32_on_pb_9_63
        %undef pb_9_63
        %undef pic32_on_pb_9_63
    %endif
    %ifdef pic32_on_pb_A1
        %undef pb_A1
        %undef pic32_on_pb_A1
    %endif
    %ifdef pic32_on_pb_F8
        %undef pb_F8
        %undef pic32_on_pb_F8
    %endif
    %ifdef pic32_on_pb_FC
        %undef pb_FC
        %undef pic32_on_pb_FC
    %endif
    %ifdef pic32_on_pb_FE
        %undef pb_FE
        %undef pic32_on_pb_FE
    %endif
    %ifdef pic32_on_pb_bcastw0
        %undef pb_bcastw0
        %undef pic32_on_pb_bcastw0
    %endif
    %ifdef pic32_on_pb_bswap32
        %undef pb_bswap32
        %undef pic32_on_pb_bswap32
    %endif
    %ifdef pic32_on_pb_e0
        %undef pb_e0
        %undef pic32_on_pb_e0
    %endif
    %ifdef pic32_on_pb_edge_shuffle
        %undef pb_edge_shuffle
        %undef pic32_on_pb_edge_shuffle
    %endif
    %ifdef pic32_on_pb_ef
        %undef pb_ef
        %undef pic32_on_pb_ef
    %endif
    %ifdef pic32_on_pb_eo
        %undef pb_eo
        %undef pic32_on_pb_eo
    %endif
    %ifdef pic32_on_pb_f8
        %undef pb_f8
        %undef pic32_on_pb_f8
    %endif
    %ifdef pic32_on_pb_fe
        %undef pb_fe
        %undef pic32_on_pb_fe
    %endif
    %ifdef pic32_on_pb_ff
        %undef pb_ff
        %undef pic32_on_pb_ff
    %endif
    %ifdef pic32_on_pb_left01
        %undef pb_left01
        %undef pic32_on_pb_left01
    %endif
    %ifdef pic32_on_pb_left23
        %undef pb_left23
        %undef pic32_on_pb_left23
    %endif
    %ifdef pic32_on_pb_m3_18
        %undef pb_m3_18
        %undef pic32_on_pb_m3_18
    %endif
    %ifdef pic32_on_pb_m3_53
        %undef pb_m3_53
        %undef pic32_on_pb_m3_53
    %endif
    %ifdef pic32_on_pb_m4_18
        %undef pb_m4_18
        %undef pic32_on_pb_m4_18
    %endif
    %ifdef pic32_on_pb_m4_36
        %undef pb_m4_36
        %undef pic32_on_pb_m4_36
    %endif
    %ifdef pic32_on_pb_m4_53
        %undef pb_m4_53
        %undef pic32_on_pb_m4_53
    %endif
    %ifdef pic32_on_pb_pack_shuffle16be
        %undef pb_pack_shuffle16be
        %undef pic32_on_pb_pack_shuffle16be
    %endif
    %ifdef pic32_on_pb_pack_shuffle16le
        %undef pb_pack_shuffle16le
        %undef pic32_on_pb_pack_shuffle16le
    %endif
    %ifdef pic32_on_pb_pack_shuffle8
        %undef pb_pack_shuffle8
        %undef pic32_on_pb_pack_shuffle8
    %endif
    %ifdef pic32_on_pb_qpel_shuffle_index
        %undef pb_qpel_shuffle_index
        %undef pic32_on_pb_qpel_shuffle_index
    %endif
    %ifdef pic32_on_pb_shuffle
        %undef pb_shuffle
        %undef pic32_on_pb_shuffle
    %endif
    %ifdef pic32_on_pb_shuffle0321
        %undef pb_shuffle0321
        %undef pic32_on_pb_shuffle0321
    %endif
    %ifdef pic32_on_pb_shuffle1203
        %undef pb_shuffle1203
        %undef pic32_on_pb_shuffle1203
    %endif
    %ifdef pic32_on_pb_shuffle1230
        %undef pb_shuffle1230
        %undef pic32_on_pb_shuffle1230
    %endif
    %ifdef pic32_on_pb_shuffle16be
        %undef pb_shuffle16be
        %undef pic32_on_pb_shuffle16be
    %endif
    %ifdef pic32_on_pb_shuffle2013
        %undef pb_shuffle2013
        %undef pic32_on_pb_shuffle2013
    %endif
    %ifdef pic32_on_pb_shuffle2103
        %undef pb_shuffle2103
        %undef pic32_on_pb_shuffle2103
    %endif
    %ifdef pic32_on_pb_shuffle2130
        %undef pb_shuffle2130
        %undef pic32_on_pb_shuffle2130
    %endif
    %ifdef pic32_on_pb_shuffle3012
        %undef pb_shuffle3012
        %undef pic32_on_pb_shuffle3012
    %endif
    %ifdef pic32_on_pb_shuffle3102
        %undef pb_shuffle3102
        %undef pic32_on_pb_shuffle3102
    %endif
    %ifdef pic32_on_pb_shuffle3210
        %undef pb_shuffle3210
        %undef pic32_on_pb_shuffle3210
    %endif
    %ifdef pic32_on_pb_shuffle32be
        %undef pb_shuffle32be
        %undef pic32_on_pb_shuffle32be
    %endif
    %ifdef pic32_on_pb_top4dup
        %undef pb_top4dup
        %undef pic32_on_pb_top4dup
    %endif
    %ifdef pic32_on_pb_unpack1
        %undef pb_unpack1
        %undef pic32_on_pb_unpack1
    %endif
    %ifdef pic32_on_pb_unpack2
        %undef pb_unpack2
        %undef pic32_on_pb_unpack2
    %endif
    %ifdef pic32_on_pb_widen
        %undef pb_widen
        %undef pic32_on_pb_widen
    %endif
    %ifdef pic32_on_pb_zz11zz55zz99zzdd
        %undef pb_zz11zz55zz99zzdd
        %undef pic32_on_pb_zz11zz55zz99zzdd
    %endif
    %ifdef pic32_on_pb_zzzz2323zzzzabab
        %undef pb_zzzz2323zzzzabab
        %undef pic32_on_pb_zzzz2323zzzzabab
    %endif
    %ifdef pic32_on_pb_zzzz3333zzzzbbbb
        %undef pb_zzzz3333zzzzbbbb
        %undef pic32_on_pb_zzzz3333zzzzbbbb
    %endif
    %ifdef pic32_on_pb_zzzzzzzz67676767
        %undef pb_zzzzzzzz67676767
        %undef pic32_on_pb_zzzzzzzz67676767
    %endif
    %ifdef pic32_on_pb_zzzzzzzz77777777
        %undef pb_zzzzzzzz77777777
        %undef pic32_on_pb_zzzzzzzz77777777
    %endif
    %ifdef pic32_on_pd_0x4000
        %undef pd_0x4000
        %undef pic32_on_pd_0x4000
    %endif
    %ifdef pic32_on_pd_1
        %undef pd_1
        %undef pic32_on_pd_1
    %endif
    %ifdef pic32_on_pd_1224
        %undef pd_1224
        %undef pic32_on_pd_1224
    %endif
    %ifdef pic32_on_pd_128
        %undef pd_128
        %undef pic32_on_pd_128
    %endif
    %ifdef pic32_on_pd_15
        %undef pd_15
        %undef pic32_on_pd_15
    %endif
    %ifdef pic32_on_pd_151
        %undef pd_151
        %undef pic32_on_pd_151
    %endif
    %ifdef pic32_on_pd_17
        %undef pd_17
        %undef pic32_on_pd_17
    %endif
    %ifdef pic32_on_pd_2
        %undef pd_2
        %undef pic32_on_pd_2
    %endif
    %ifdef pic32_on_pd_2048
        %undef pd_2048
        %undef pic32_on_pd_2048
    %endif
    %ifdef pic32_on_pd_255
        %undef pd_255
        %undef pic32_on_pd_255
    %endif
    %ifdef pic32_on_pd_3fff
        %undef pd_3fff
        %undef pic32_on_pd_3fff
    %endif
    %ifdef pic32_on_pd_4
        %undef pd_4
        %undef pic32_on_pd_4
    %endif
    %ifdef pic32_on_pd_4min0x40000
        %undef pd_4min0x40000
        %undef pic32_on_pd_4min0x40000
    %endif
    %ifdef pic32_on_pd_512
        %undef pd_512
        %undef pic32_on_pd_512
    %endif
    %ifdef pic32_on_pd_65535_invf
        %undef pd_65535_invf
        %undef pic32_on_pd_65535_invf
    %endif
    %ifdef pic32_on_pd_65535f
        %undef pd_65535f
        %undef pic32_on_pd_65535f
    %endif
    %ifdef pic32_on_pd_8
        %undef pd_8
        %undef pic32_on_pd_8
    %endif
    %ifdef pic32_on_pd_m15
        %undef pd_m15
        %undef pic32_on_pd_m15
    %endif
    %ifdef pic32_on_pd_n0113
        %undef pd_n0113
        %undef pic32_on_pd_n0113
    %endif
    %ifdef pic32_on_pd_perm_w16
        %undef pd_perm_w16
        %undef pic32_on_pd_perm_w16
    %endif
    %ifdef pic32_on_pd_reverse
        %undef pd_reverse
        %undef pic32_on_pd_reverse
    %endif
    %ifdef pic32_on_pd_yuv2gbrp16_a_offset
        %undef pd_yuv2gbrp16_a_offset
        %undef pic32_on_pd_yuv2gbrp16_a_offset
    %endif
    %ifdef pic32_on_pd_yuv2gbrp16_offset
        %undef pd_yuv2gbrp16_offset
        %undef pic32_on_pd_yuv2gbrp16_offset
    %endif
    %ifdef pic32_on_pd_yuv2gbrp16_round13
        %undef pd_yuv2gbrp16_round13
        %undef pic32_on_pd_yuv2gbrp16_round13
    %endif
    %ifdef pic32_on_pd_yuv2gbrp16_start
        %undef pd_yuv2gbrp16_start
        %undef pic32_on_pd_yuv2gbrp16_start
    %endif
    %ifdef pic32_on_pd_yuv2gbrp16_upper16
        %undef pd_yuv2gbrp16_upper16
        %undef pic32_on_pd_yuv2gbrp16_upper16
    %endif
    %ifdef pic32_on_pd_yuv2gbrp16_upper27
        %undef pd_yuv2gbrp16_upper27
        %undef pic32_on_pd_yuv2gbrp16_upper27
    %endif
    %ifdef pic32_on_pd_yuv2gbrp16_upper30
        %undef pd_yuv2gbrp16_upper30
        %undef pic32_on_pd_yuv2gbrp16_upper30
    %endif
    %ifdef pic32_on_pd_yuv2gbrp16_upperC
        %undef pd_yuv2gbrp16_upperC
        %undef pic32_on_pd_yuv2gbrp16_upperC
    %endif
    %ifdef pic32_on_pd_yuv2gbrp_a_start
        %undef pd_yuv2gbrp_a_start
        %undef pic32_on_pd_yuv2gbrp_a_start
    %endif
    %ifdef pic32_on_pd_yuv2gbrp_debias
        %undef pd_yuv2gbrp_debias
        %undef pic32_on_pd_yuv2gbrp_debias
    %endif
    %ifdef pic32_on_pd_yuv2gbrp_uv_start
        %undef pd_yuv2gbrp_uv_start
        %undef pic32_on_pd_yuv2gbrp_uv_start
    %endif
    %ifdef pic32_on_pd_yuv2gbrp_y_start
        %undef pd_yuv2gbrp_y_start
        %undef pic32_on_pd_yuv2gbrp_y_start
    %endif
    %ifdef pic32_on_pdbl_1
        %undef pdbl_1
        %undef pic32_on_pdbl_1
    %endif
    %ifdef pic32_on_pdw_80000000
        %undef pdw_80000000
        %undef pic32_on_pdw_80000000
    %endif
    %ifdef pic32_on_perm_uv
        %undef perm_uv
        %undef pic32_on_perm_uv
    %endif
    %ifdef pic32_on_perm_y
        %undef perm_y
        %undef pic32_on_perm_y
    %endif
    %ifdef pic32_on_pf_1
        %undef pf_1
        %undef pic32_on_pf_1
    %endif
    %ifdef pic32_on_pf_1_24
        %undef pf_1_24
        %undef pic32_on_pf_1_24
    %endif
    %ifdef pic32_on_pf_ict0
        %undef pf_ict0
        %undef pic32_on_pf_ict0
    %endif
    %ifdef pic32_on_pf_ict1
        %undef pf_ict1
        %undef pic32_on_pf_ict1
    %endif
    %ifdef pic32_on_pf_ict2
        %undef pf_ict2
        %undef pic32_on_pf_ict2
    %endif
    %ifdef pic32_on_pf_ict3
        %undef pf_ict3
        %undef pic32_on_pf_ict3
    %endif
    %ifdef pic32_on_plane8_shuf
        %undef plane8_shuf
        %undef pic32_on_plane8_shuf
    %endif
    %ifdef pic32_on_plane_shuf
        %undef plane_shuf
        %undef pic32_on_plane_shuf
    %endif
    %ifdef pic32_on_ps_cos_vec
        %undef ps_cos_vec
        %undef pic32_on_ps_cos_vec
    %endif
    %ifdef pic32_on_ps_cosh
        %undef ps_cosh
        %undef pic32_on_ps_cosh
    %endif
    %ifdef pic32_on_ps_cosh_sse3
        %undef ps_cosh_sse3
        %undef pic32_on_ps_cosh_sse3
    %endif
    %ifdef pic32_on_ps_mask
        %undef ps_mask
        %undef pic32_on_ps_mask
    %endif
    %ifdef pic32_on_ps_mask2
        %undef ps_mask2
        %undef pic32_on_ps_mask2
    %endif
    %ifdef pic32_on_ps_mask3
        %undef ps_mask3
        %undef pic32_on_ps_mask3
    %endif
    %ifdef pic32_on_ps_mask4
        %undef ps_mask4
        %undef pic32_on_ps_mask4
    %endif
    %ifdef pic32_on_ps_noise0
        %undef ps_noise0
        %undef pic32_on_ps_noise0
    %endif
    %ifdef pic32_on_ps_noise13
        %undef ps_noise13
        %undef pic32_on_ps_noise13
    %endif
    %ifdef pic32_on_ps_noise2
        %undef ps_noise2
        %undef pic32_on_ps_noise2
    %endif
    %ifdef pic32_on_ps_p1m1p1m1
        %undef ps_p1m1p1m1
        %undef pic32_on_ps_p1m1p1m1
    %endif
    %ifdef pic32_on_ps_p1p1m1m1
        %undef ps_p1p1m1m1
        %undef pic32_on_ps_p1p1m1m1
    %endif
    %ifdef pic32_on_ps_val1
        %undef ps_val1
        %undef pic32_on_ps_val1
    %endif
    %ifdef pic32_on_ps_val2
        %undef ps_val2
        %undef pic32_on_ps_val2
    %endif
    %ifdef pic32_on_ps_val3
        %undef ps_val3
        %undef pic32_on_ps_val3
    %endif
    %ifdef pic32_on_ps_val4
        %undef ps_val4
        %undef pic32_on_ps_val4
    %endif
    %ifdef pic32_on_ps_val5
        %undef ps_val5
        %undef pic32_on_ps_val5
    %endif
    %ifdef pic32_on_ps_val6
        %undef ps_val6
        %undef pic32_on_ps_val6
    %endif
    %ifdef pic32_on_ps_val7
        %undef ps_val7
        %undef pic32_on_ps_val7
    %endif
    %ifdef pic32_on_pw_0
        %undef pw_0
        %undef pic32_on_pw_0
    %endif
    %ifdef pic32_on_pw_00ff
        %undef pw_00ff
        %undef pic32_on_pw_00ff
    %endif
    %ifdef pic32_on_pw_0_74
        %undef pw_0_74
        %undef pic32_on_pw_0_74
    %endif
    %ifdef pic32_on_pw_0to7
        %undef pw_0to7
        %undef pic32_on_pw_0to7
    %endif
    %ifdef pic32_on_pw_1
        %undef pw_1
        %undef pic32_on_pw_1
    %endif
    %ifdef pic32_on_pw_1023
        %undef pw_1023
        %undef pic32_on_pw_1023
    %endif
    %ifdef pic32_on_pw_1024
        %undef pw_1024
        %undef pic32_on_pw_1024
    %endif
    %ifdef pic32_on_pw_12
        %undef pw_12
        %undef pic32_on_pw_12
    %endif
    %ifdef pic32_on_pw_12140x2
        %undef pw_12140x2
        %undef pic32_on_pw_12140x2
    %endif
    %ifdef pic32_on_pw_12665x2
        %undef pw_12665x2
        %undef pic32_on_pw_12665x2
    %endif
    %ifdef pic32_on_pw_12_m12
        %undef pw_12_m12
        %undef pic32_on_pw_12_m12
    %endif
    %ifdef pic32_on_pw_13
        %undef pw_13
        %undef pic32_on_pw_13
    %endif
    %ifdef pic32_on_pw_13160x2
        %undef pw_13160x2
        %undef pic32_on_pw_13160x2
    %endif
    %ifdef pic32_on_pw_13623x2
        %undef pw_13623x2
        %undef pic32_on_pw_13623x2
    %endif
    %ifdef pic32_on_pw_14053x2
        %undef pw_14053x2
        %undef pic32_on_pw_14053x2
    %endif
    %ifdef pic32_on_pw_14449x2
        %undef pw_14449x2
        %undef pic32_on_pw_14449x2
    %endif
    %ifdef pic32_on_pw_14811x2
        %undef pw_14811x2
        %undef pic32_on_pw_14811x2
    %endif
    %ifdef pic32_on_pw_15
        %undef pw_15
        %undef pic32_on_pw_15
    %endif
    %ifdef pic32_on_pw_15137x2
        %undef pw_15137x2
        %undef pic32_on_pw_15137x2
    %endif
    %ifdef pic32_on_pw_15426x2
        %undef pw_15426x2
        %undef pic32_on_pw_15426x2
    %endif
    %ifdef pic32_on_pw_15679x2
        %undef pw_15679x2
        %undef pic32_on_pw_15679x2
    %endif
    %ifdef pic32_on_pw_15893x2
        %undef pw_15893x2
        %undef pic32_on_pw_15893x2
    %endif
    %ifdef pic32_on_pw_15_4
        %undef pw_15_4
        %undef pic32_on_pw_15_4
    %endif
    %ifdef pic32_on_pw_15_m16
        %undef pw_15_m16
        %undef pic32_on_pw_15_m16
    %endif
    %ifdef pic32_on_pw_16
        %undef pw_16
        %undef pic32_on_pw_16
    %endif
    %ifdef pic32_on_pw_16069x2
        %undef pw_16069x2
        %undef pic32_on_pw_16069x2
    %endif
    %ifdef pic32_on_pw_1606x2
        %undef pw_1606x2
        %undef pic32_on_pw_1606x2
    %endif
    %ifdef pic32_on_pw_16207x2
        %undef pw_16207x2
        %undef pic32_on_pw_16207x2
    %endif
    %ifdef pic32_on_pw_16305x2
        %undef pw_16305x2
        %undef pic32_on_pw_16305x2
    %endif
    %ifdef pic32_on_pw_16364x2
        %undef pw_16364x2
        %undef pic32_on_pw_16364x2
    %endif
    %ifdef pic32_on_pw_16384
        %undef pw_16384
        %undef pic32_on_pw_16384
    %endif
    %ifdef pic32_on_pw_16_6
        %undef pw_16_6
        %undef pic32_on_pw_16_6
    %endif
    %ifdef pic32_on_pw_16_9
        %undef pw_16_9
        %undef pic32_on_pw_16_9
    %endif
    %ifdef pic32_on_pw_17
        %undef pw_17
        %undef pic32_on_pw_17
    %endif
    %ifdef pic32_on_pw_17734
        %undef pw_17734
        %undef pic32_on_pw_17734
    %endif
    %ifdef pic32_on_pw_17_m17
        %undef pw_17_m17
        %undef pic32_on_pw_17_m17
    %endif
    %ifdef pic32_on_pw_18_75
        %undef pw_18_75
        %undef pic32_on_pw_18_75
    %endif
    %ifdef pic32_on_pw_18_m50
        %undef pw_18_m50
        %undef pic32_on_pw_18_m50
    %endif
    %ifdef pic32_on_pw_1991
        %undef pw_1991
        %undef pic32_on_pw_1991
    %endif
    %ifdef pic32_on_pw_1to8
        %undef pw_1to8
        %undef pic32_on_pw_1to8
    %endif
    %ifdef pic32_on_pw_20
        %undef pw_20
        %undef pic32_on_pw_20
    %endif
    %ifdef pic32_on_pw_20091
        %undef pw_20091
        %undef pic32_on_pw_20091
    %endif
    %ifdef pic32_on_pw_2047
        %undef pw_2047
        %undef pic32_on_pw_2047
    %endif
    %ifdef pic32_on_pw_22_10
        %undef pw_22_10
        %undef pic32_on_pw_22_10
    %endif
    %ifdef pic32_on_pw_27
        %undef pw_27
        %undef pic32_on_pw_27
    %endif
    %ifdef pic32_on_pw_28
        %undef pw_28
        %undef pic32_on_pw_28
    %endif
    %ifdef pic32_on_pw_29_84
        %undef pw_29_84
        %undef pic32_on_pw_29_84
    %endif
    %ifdef pic32_on_pw_3196x2
        %undef pw_3196x2
        %undef pic32_on_pw_3196x2
    %endif
    %ifdef pic32_on_pw_32
        %undef pw_32
        %undef pic32_on_pw_32
    %endif
    %ifdef pic32_on_pw_36_m83
        %undef pw_36_m83
        %undef pic32_on_pw_36_m83
    %endif
    %ifdef pic32_on_pw_3981x2
        %undef pw_3981x2
        %undef pic32_on_pw_3981x2
    %endif
    %ifdef pic32_on_pw_3_3_0_0
        %undef pw_3_3_0_0
        %undef pic32_on_pw_3_3_0_0
    %endif
    %ifdef pic32_on_pw_4095
        %undef pw_4095
        %undef pic32_on_pw_4095
    %endif
    %ifdef pic32_on_pw_4096
        %undef pw_4096
        %undef pic32_on_pw_4096
    %endif
    %ifdef pic32_on_pw_42
        %undef pw_42
        %undef pic32_on_pw_42
    %endif
    %ifdef pic32_on_pw_4_15
        %undef pw_4_15
        %undef pic32_on_pw_4_15
    %endif
    %ifdef pic32_on_pw_50_18
        %undef pw_50_18
        %undef pic32_on_pw_50_18
    %endif
    %ifdef pic32_on_pw_50_m89
        %undef pw_50_m89
        %undef pic32_on_pw_50_m89
    %endif
    %ifdef pic32_on_pw_511
        %undef pw_511
        %undef pic32_on_pw_511
    %endif
    %ifdef pic32_on_pw_512
        %undef pw_512
        %undef pic32_on_pw_512
    %endif
    %ifdef pic32_on_pw_55_m29
        %undef pw_55_m29
        %undef pic32_on_pw_55_m29
    %endif
    %ifdef pic32_on_pw_6270x2
        %undef pw_6270x2
        %undef pic32_on_pw_6270x2
    %endif
    %ifdef pic32_on_pw_63
        %undef pw_63
        %undef pic32_on_pw_63
    %endif
    %ifdef pic32_on_pw_64_m64
        %undef pw_64_m64
        %undef pic32_on_pw_64_m64
    %endif
    %ifdef pic32_on_pw_6_m16
        %undef pw_6_m16
        %undef pic32_on_pw_6_m16
    %endif
    %ifdef pic32_on_pw_7
        %undef pw_7
        %undef pic32_on_pw_7
    %endif
    %ifdef pic32_on_pw_7005x2
        %undef pw_7005x2
        %undef pic32_on_pw_7005x2
    %endif
    %ifdef pic32_on_pw_74_55
        %undef pw_74_55
        %undef pic32_on_pw_74_55
    %endif
    %ifdef pic32_on_pw_74_m74
        %undef pw_74_m74
        %undef pic32_on_pw_74_m74
    %endif
    %ifdef pic32_on_pw_74_m84
        %undef pw_74_m84
        %undef pic32_on_pw_74_m84
    %endif
    %ifdef pic32_on_pw_75_m18
        %undef pw_75_m18
        %undef pic32_on_pw_75_m18
    %endif
    %ifdef pic32_on_pw_75_m89
        %undef pw_75_m89
        %undef pic32_on_pw_75_m89
    %endif
    %ifdef pic32_on_pw_7723x2
        %undef pw_7723x2
        %undef pic32_on_pw_7723x2
    %endif
    %ifdef pic32_on_pw_804x2
        %undef pw_804x2
        %undef pic32_on_pw_804x2
    %endif
    %ifdef pic32_on_pw_83_36
        %undef pw_83_36
        %undef pic32_on_pw_83_36
    %endif
    %ifdef pic32_on_pw_84_55
        %undef pw_84_55
        %undef pic32_on_pw_84_55
    %endif
    %ifdef pic32_on_pw_89_75
        %undef pw_89_75
        %undef pic32_on_pw_89_75
    %endif
    %ifdef pic32_on_pw_96
        %undef pw_96
        %undef pic32_on_pw_96
    %endif
    %ifdef pic32_on_pw_9760x2
        %undef pw_9760x2
        %undef pic32_on_pw_9760x2
    %endif
    %ifdef pic32_on_pw_9929_m5283
        %undef pw_9929_m5283
        %undef pic32_on_pw_9929_m5283
    %endif
    %ifdef pic32_on_pw_9_4
        %undef pw_9_4
        %undef pic32_on_pw_9_4
    %endif
    %ifdef pic32_on_pw_asc
        %undef pw_asc
        %undef pic32_on_pw_asc
    %endif
    %ifdef pic32_on_pw_bap_mul1
        %undef pw_bap_mul1
        %undef pic32_on_pw_bap_mul1
    %endif
    %ifdef pic32_on_pw_bap_mul2
        %undef pw_bap_mul2
        %undef pic32_on_pw_bap_mul2
    %endif
    %ifdef pic32_on_pw_bi_8
        %undef pw_bi_8
        %undef pic32_on_pw_bi_8
    %endif
    %ifdef pic32_on_pw_col_coeffs
        %undef pw_col_coeffs
        %undef pic32_on_pw_col_coeffs
    %endif
    %ifdef pic32_on_pw_desc
        %undef pw_desc
        %undef pic32_on_pw_desc
    %endif
    %ifdef pic32_on_pw_ff00
        %undef pw_ff00
        %undef pic32_on_pw_ff00
    %endif
    %ifdef pic32_on_pw_m10394x2
        %undef pw_m10394x2
        %undef pic32_on_pw_m10394x2
    %endif
    %ifdef pic32_on_pw_m10_22
        %undef pw_m10_22
        %undef pic32_on_pw_m10_22
    %endif
    %ifdef pic32_on_pw_m11003x2
        %undef pw_m11003x2
        %undef pic32_on_pw_m11003x2
    %endif
    %ifdef pic32_on_pw_m16_15
        %undef pw_m16_15
        %undef pic32_on_pw_m16_15
    %endif
    %ifdef pic32_on_pw_m2
        %undef pw_m2
        %undef pic32_on_pw_m2
    %endif
    %ifdef pic32_on_pw_m2048
        %undef pw_m2048
        %undef pic32_on_pw_m2048
    %endif
    %ifdef pic32_on_pw_m2404x2
        %undef pw_m2404x2
        %undef pic32_on_pw_m2404x2
    %endif
    %ifdef pic32_on_pw_m255
        %undef pw_m255
        %undef pic32_on_pw_m255
    %endif
    %ifdef pic32_on_pw_m256
        %undef pw_m256
        %undef pic32_on_pw_m256
    %endif
    %ifdef pic32_on_pw_m3
        %undef pw_m3
        %undef pic32_on_pw_m3
    %endif
    %ifdef pic32_on_pw_m32101234
        %undef pw_m32101234
        %undef pic32_on_pw_m32101234
    %endif
    %ifdef pic32_on_pw_m4756x2
        %undef pw_m4756x2
        %undef pic32_on_pw_m4756x2
    %endif
    %ifdef pic32_on_pw_m4_m9
        %undef pw_m4_m9
        %undef pic32_on_pw_m4_m9
    %endif
    %ifdef pic32_on_pw_m4to4
        %undef pw_m4to4
        %undef pic32_on_pw_m4to4
    %endif
    %ifdef pic32_on_pw_m512
        %undef pw_m512
        %undef pic32_on_pw_m512
    %endif
    %ifdef pic32_on_pw_m5520x2
        %undef pw_m5520x2
        %undef pic32_on_pw_m5520x2
    %endif
    %ifdef pic32_on_pw_m74_m29
        %undef pw_m74_m29
        %undef pic32_on_pw_m74_m29
    %endif
    %ifdef pic32_on_pw_m8423x2
        %undef pw_m8423x2
        %undef pic32_on_pw_m8423x2
    %endif
    %ifdef pic32_on_pw_m89_m50
        %undef pw_m89_m50
        %undef pic32_on_pw_m89_m50
    %endif
    %ifdef pic32_on_pw_m8tom1
        %undef pw_m8tom1
        %undef pic32_on_pw_m8tom1
    %endif
    %ifdef pic32_on_pw_m9102x2
        %undef pw_m9102x2
        %undef pic32_on_pw_m9102x2
    %endif
    %ifdef pic32_on_pw_m9_m16
        %undef pw_m9_m16
        %undef pic32_on_pw_m9_m16
    %endif
    %ifdef pic32_on_pw_mask10
        %undef pw_mask10
        %undef pic32_on_pw_mask10
    %endif
    %ifdef pic32_on_pw_mask12
        %undef pw_mask12
        %undef pic32_on_pw_mask12
    %endif
    %ifdef pic32_on_pw_pixel_max_12
        %undef pw_pixel_max_12
        %undef pic32_on_pw_pixel_max_12
    %endif
    %ifdef pic32_on_pw_planar4_a
        %undef pw_planar4_a
        %undef pic32_on_pw_planar4_a
    %endif
    %ifdef pic32_on_pw_planar4_b
        %undef pw_planar4_b
        %undef pic32_on_pw_planar4_b
    %endif
    %ifdef pic32_on_pw_planar4_vy0
        %undef pw_planar4_vy0
        %undef pic32_on_pw_planar4_vy0
    %endif
    %ifdef pic32_on_pw_planar4_vy1
        %undef pw_planar4_vy1
        %undef pic32_on_pw_planar4_vy1
    %endif
    %ifdef pic32_on_pw_planar4_yb0
        %undef pw_planar4_yb0
        %undef pic32_on_pw_planar4_yb0
    %endif
    %ifdef pic32_on_pw_planar4_yb1
        %undef pw_planar4_yb1
        %undef pic32_on_pw_planar4_yb1
    %endif
    %ifdef pic32_on_pw_qmf_coeffs
        %undef pw_qmf_coeffs
        %undef pic32_on_pw_qmf_coeffs
    %endif
    %ifdef pic32_on_pw_qmf_coeffs2
        %undef pw_qmf_coeffs2
        %undef pic32_on_pw_qmf_coeffs2
    %endif
    %ifdef pic32_on_pw_qmf_coeffs3
        %undef pw_qmf_coeffs3
        %undef pic32_on_pw_qmf_coeffs3
    %endif
    %ifdef pic32_on_pw_qmf_coeffs4
        %undef pw_qmf_coeffs4
        %undef pic32_on_pw_qmf_coeffs4
    %endif
    %ifdef pic32_on_reverse_shuffle
        %undef reverse_shuffle
        %undef pic32_on_reverse_shuffle
    %endif
    %ifdef pic32_on_rgb24_shuf1
        %undef rgb24_shuf1
        %undef pic32_on_rgb24_shuf1
    %endif
    %ifdef pic32_on_rgb24_shuf2
        %undef rgb24_shuf2
        %undef pic32_on_rgb24_shuf2
    %endif
    %ifdef pic32_on_rgb24_shuf3
        %undef rgb24_shuf3
        %undef pic32_on_rgb24_shuf3
    %endif
    %ifdef pic32_on_rgb_UVrnd
        %undef rgb_UVrnd
        %undef pic32_on_rgb_UVrnd
    %endif
    %ifdef pic32_on_rgb_Yrnd
        %undef rgb_Yrnd
        %undef pic32_on_rgb_Yrnd
    %endif
    %ifdef pic32_on_row_16x16
        %undef row_16x16
        %undef pic32_on_row_16x16
    %endif
    %ifdef pic32_on_row_8x8
        %undef row_8x8
        %undef pic32_on_row_8x8
    %endif
    %ifdef pic32_on_s15_perm
        %undef s15_perm
        %undef pic32_on_s15_perm
    %endif
    %ifdef pic32_on_s16_mult_even
        %undef s16_mult_even
        %undef pic32_on_s16_mult_even
    %endif
    %ifdef pic32_on_s16_mult_odd1
        %undef s16_mult_odd1
        %undef pic32_on_s16_mult_odd1
    %endif
    %ifdef pic32_on_s16_mult_odd2
        %undef s16_mult_odd2
        %undef pic32_on_s16_mult_odd2
    %endif
    %ifdef pic32_on_s16_perm
        %undef s16_perm
        %undef pic32_on_s16_perm
    %endif
    %ifdef pic32_on_s8_mult_odd
        %undef s8_mult_odd
        %undef pic32_on_s8_mult_odd
    %endif
    %ifdef pic32_on_s8_perm_even
        %undef s8_perm_even
        %undef pic32_on_s8_perm_even
    %endif
    %ifdef pic32_on_s8_perm_odd1
        %undef s8_perm_odd1
        %undef pic32_on_s8_perm_odd1
    %endif
    %ifdef pic32_on_s8_perm_odd2
        %undef s8_perm_odd2
        %undef pic32_on_s8_perm_odd2
    %endif
    %ifdef pic32_on_scan8_mem
        %undef scan8_mem
        %undef pic32_on_scan8_mem
    %endif
    %ifdef pic32_on_shift3_10
        %undef shift3_10
        %undef pic32_on_shift3_10
    %endif
    %ifdef pic32_on_shift3_12
        %undef shift3_12
        %undef pic32_on_shift3_12
    %endif
    %ifdef pic32_on_shift3_8
        %undef shift3_8
        %undef pic32_on_shift3_8
    %endif
    %ifdef pic32_on_shift_12
        %undef shift_12
        %undef pic32_on_shift_12
    %endif
    %ifdef pic32_on_shuf_packus_avx2
        %undef shuf_packus_avx2
        %undef pic32_on_shuf_packus_avx2
    %endif
    %ifdef pic32_on_shuf_rgb_12x4
        %undef shuf_rgb_12x4
        %undef pic32_on_shuf_rgb_12x4
    %endif
    %ifdef pic32_on_shuf_rgb_3x56
        %undef shuf_rgb_3x56
        %undef pic32_on_shuf_rgb_3x56
    %endif
    %ifdef pic32_on_shuffle
        %undef shuffle
        %undef pic32_on_shuffle
    %endif
    %ifdef pic32_on_shuffle_mask16_0
        %undef shuffle_mask16_0
        %undef pic32_on_shuffle_mask16_0
    %endif
    %ifdef pic32_on_shuffle_mask16_1
        %undef shuffle_mask16_1
        %undef pic32_on_shuffle_mask16_1
    %endif
    %ifdef pic32_on_shuffle_mask16_2
        %undef shuffle_mask16_2
        %undef pic32_on_shuffle_mask16_2
    %endif
    %ifdef pic32_on_shuffle_mask8
        %undef shuffle_mask8
        %undef pic32_on_shuffle_mask8
    %endif
    %ifdef pic32_on_sixtap_filter4_hb_m
        %undef sixtap_filter4_hb_m
        %undef pic32_on_sixtap_filter4_hb_m
    %endif
    %ifdef pic32_on_sixtap_filter_b_m
        %undef sixtap_filter_b_m
        %undef pic32_on_sixtap_filter_b_m
    %endif
    %ifdef pic32_on_sixtap_filter_hb_m
        %undef sixtap_filter_hb_m
        %undef pic32_on_sixtap_filter_hb_m
    %endif
    %ifdef pic32_on_sixtap_filter_v_m
        %undef sixtap_filter_v_m
        %undef pic32_on_sixtap_filter_v_m
    %endif
    %ifdef pic32_on_sq_1
        %undef sq_1
        %undef pic32_on_sq_1
    %endif
    %ifdef pic32_on_sqrt2
        %undef sqrt2
        %undef pic32_on_sqrt2
    %endif
    %ifdef pic32_on_swizzle
        %undef swizzle
        %undef pic32_on_swizzle
    %endif
    %ifdef pic32_on_tail_mask_avx512icl
        %undef tail_mask_avx512icl
        %undef pic32_on_tail_mask_avx512icl
    %endif
    %ifdef pic32_on_tan1
        %undef tan1
        %undef pic32_on_tan1
    %endif
    %ifdef pic32_on_tan2
        %undef tan2
        %undef pic32_on_tan2
    %endif
    %ifdef pic32_on_tan3
        %undef tan3
        %undef pic32_on_tan3
    %endif
    %ifdef pic32_on_tap1
        %undef tap1
        %undef pic32_on_tap1
    %endif
    %ifdef pic32_on_tap2
        %undef tap2
        %undef pic32_on_tap2
    %endif
    %ifdef pic32_on_tap3
        %undef tap3
        %undef pic32_on_tap3
    %endif
    %ifdef pic32_on_tm_shuf
        %undef tm_shuf
        %undef pic32_on_tm_shuf
    %endif
    %ifdef pic32_on_trans_coeff32
        %undef trans_coeff32
        %undef pic32_on_trans_coeff32
    %endif
    %ifdef pic32_on_trans_coeffs16
        %undef trans_coeffs16
        %undef pic32_on_trans_coeffs16
    %endif
    %ifdef pic32_on_u_shuf
        %undef u_shuf
        %undef pic32_on_u_shuf
    %endif
    %ifdef pic32_on_u_shuf_avx512icl
        %undef u_shuf_avx512icl
        %undef pic32_on_u_shuf_avx512icl
    %endif
    %ifdef pic32_on_u_shuf_ymm
        %undef u_shuf_ymm
        %undef pic32_on_u_shuf_ymm
    %endif
    %ifdef pic32_on_unicoeff
        %undef unicoeff
        %undef pic32_on_unicoeff
    %endif
    %ifdef pic32_on_unpack_mult
        %undef unpack_mult
        %undef pic32_on_unpack_mult
    %endif
    %ifdef pic32_on_unpack_shuf
        %undef unpack_shuf
        %undef pic32_on_unpack_shuf
    %endif
    %ifdef pic32_on_unpack_shuf_avx2
        %undef unpack_shuf_avx2
        %undef pic32_on_unpack_shuf_avx2
    %endif
    %ifdef pic32_on_unpack_shuf_avx512icl
        %undef unpack_shuf_avx512icl
        %undef pic32_on_unpack_shuf_avx512icl
    %endif
    %ifdef pic32_on_unpad
        %undef unpad
        %undef pic32_on_unpad
    %endif
    %ifdef pic32_on_v210_chroma_shuf
        %undef v210_chroma_shuf
        %undef pic32_on_v210_chroma_shuf
    %endif
    %ifdef pic32_on_v210_chroma_shuf2
        %undef v210_chroma_shuf2
        %undef pic32_on_v210_chroma_shuf2
    %endif
    %ifdef pic32_on_v210_chroma_shuf_avx2
        %undef v210_chroma_shuf_avx2
        %undef pic32_on_v210_chroma_shuf_avx2
    %endif
    %ifdef pic32_on_v210_luma_permute
        %undef v210_luma_permute
        %undef pic32_on_v210_luma_permute
    %endif
    %ifdef pic32_on_v210_luma_shuf
        %undef v210_luma_shuf
        %undef pic32_on_v210_luma_shuf
    %endif
    %ifdef pic32_on_v210_luma_shuf_avx2
        %undef v210_luma_shuf_avx2
        %undef pic32_on_v210_luma_shuf_avx2
    %endif
    %ifdef pic32_on_v210_mult
        %undef v210_mult
        %undef pic32_on_v210_mult
    %endif
    %ifdef pic32_on_v210_shift
        %undef v210_shift
        %undef pic32_on_v210_shift
    %endif
    %ifdef pic32_on_v_shuf
        %undef v_shuf
        %undef pic32_on_v_shuf
    %endif
    %ifdef pic32_on_v_shuf_avx512icl
        %undef v_shuf_avx512icl
        %undef pic32_on_v_shuf_avx512icl
    %endif
    %ifdef pic32_on_v_shuf_ymm
        %undef v_shuf_ymm
        %undef pic32_on_v_shuf_ymm
    %endif
    %ifdef pic32_on_vector
        %undef vector
        %undef pic32_on_vector
    %endif
    %ifdef pic32_on_vp3_idct_data
        %undef vp3_idct_data
        %undef pic32_on_vp3_idct_data
    %endif
    %ifdef pic32_on_w1
        %undef w1
        %undef pic32_on_w1
    %endif
    %ifdef pic32_on_walkenIdctRounders
        %undef walkenIdctRounders
        %undef pic32_on_walkenIdctRounders
    %endif
    %ifdef pic32_on_wm1010
        %undef wm1010
        %undef pic32_on_wm1010
    %endif
    %ifdef pic32_on_word_unpack_shuf
        %undef word_unpack_shuf
        %undef pic32_on_word_unpack_shuf
    %endif
    %ifdef pic32_on_y_shuf
        %undef y_shuf
        %undef pic32_on_y_shuf
    %endif
    %ifdef pic32_on_y_shuf_avx512icl
        %undef y_shuf_avx512icl
        %undef pic32_on_y_shuf_avx512icl
    %endif
    %ifdef pic32_on_yuv2nv12_permute_mask
        %undef yuv2nv12_permute_mask
        %undef pic32_on_yuv2nv12_permute_mask
    %endif
    %ifdef pic32_on_yuv2nv12_shuffle_mask
        %undef yuv2nv12_shuffle_mask
        %undef pic32_on_yuv2nv12_shuffle_mask
    %endif
    %ifdef pic32_on_yuv2nv21_shuffle_mask
        %undef yuv2nv21_shuffle_mask
        %undef pic32_on_yuv2nv21_shuffle_mask
    %endif
    %ifdef pic32_on_yuv2yuvX_10_start
        %undef yuv2yuvX_10_start
        %undef pic32_on_yuv2yuvX_10_start
    %endif
    %ifdef pic32_on_yuv2yuvX_10_upper
        %undef yuv2yuvX_10_upper
        %undef pic32_on_yuv2yuvX_10_upper
    %endif
    %ifdef pic32_on_yuv2yuvX_16_start
        %undef yuv2yuvX_16_start
        %undef pic32_on_yuv2yuvX_16_start
    %endif
    %ifdef pic32_on_yuv2yuvX_9_start
        %undef yuv2yuvX_9_start
        %undef pic32_on_yuv2yuvX_9_start
    %endif
    %ifdef pic32_on_yuv2yuvX_9_upper
        %undef yuv2yuvX_9_upper
        %undef pic32_on_yuv2yuvX_9_upper
    %endif
    %ifdef pic32_on_abs_mask
        %undef abs_mask
        %undef pic32_on_abs_mask
    %endif
    %ifdef pic32_on_data_n1
        %undef data_n1
        %undef pic32_on_data_n1
    %endif
    %ifdef pic32_on_data_n2
        %undef data_n2
        %undef pic32_on_data_n2
    %endif
    %ifdef pic32_on_data_p1
        %undef data_p1
        %undef pic32_on_data_p1
    %endif
    %ifdef pic32_on_data_p2
        %undef data_p2
        %undef pic32_on_data_p2
    %endif
    %ifdef pic32_on_half
        %undef half
        %undef pic32_on_half
    %endif
    %ifdef pic32_on_pb_1
        %undef pb_1
        %undef pic32_on_pb_1
    %endif
    %ifdef pic32_on_pb_127
        %undef pb_127
        %undef pic32_on_pb_127
    %endif
    %ifdef pic32_on_pb_128
        %undef pb_128
        %undef pic32_on_pb_128
    %endif
    %ifdef pic32_on_pb_255
        %undef pb_255
        %undef pic32_on_pb_255
    %endif
    %ifdef pic32_on_pb_flip_byte
        %undef pb_flip_byte
        %undef pic32_on_pb_flip_byte
    %endif
    %ifdef pic32_on_pb_flip_short
        %undef pb_flip_short
        %undef pic32_on_pb_flip_short
    %endif
    %ifdef pic32_on_pb_hi_pack_shuffle16
        %undef pb_hi_pack_shuffle16
        %undef pic32_on_pb_hi_pack_shuffle16
    %endif
    %ifdef pic32_on_pb_lo_pack_shuffle16
        %undef pb_lo_pack_shuffle16
        %undef pic32_on_pb_lo_pack_shuffle16
    %endif
    %ifdef pic32_on_pb_mask
        %undef pb_mask
        %undef pic32_on_pb_mask
    %endif
    %ifdef pic32_on_pb_shuffle16
        %undef pb_shuffle16
        %undef pic32_on_pb_shuffle16
    %endif
    %ifdef pic32_on_pd_131072
        %undef pd_131072
        %undef pic32_on_pd_131072
    %endif
    %ifdef pic32_on_pd_1_256
        %undef pd_1_256
        %undef pic32_on_pd_1_256
    %endif
    %ifdef pic32_on_pd_1f
        %undef pd_1f
        %undef pic32_on_pd_1f
    %endif
    %ifdef pic32_on_pd_32768
        %undef pd_32768
        %undef pic32_on_pd_32768
    %endif
    %ifdef pic32_on_pd_3f
        %undef pd_3f
        %undef pic32_on_pd_3f
    %endif
    %ifdef pic32_on_pd_65535
        %undef pd_65535
        %undef pic32_on_pd_65535
    %endif
    %ifdef pic32_on_pd_8000
        %undef pd_8000
        %undef pic32_on_pd_8000
    %endif
    %ifdef pic32_on_pd_8192
        %undef pd_8192
        %undef pic32_on_pd_8192
    %endif
    %ifdef pic32_on_pd_int32_max
        %undef pd_int32_max
        %undef pic32_on_pd_int32_max
    %endif
    %ifdef pic32_on_pq_128
        %undef pq_128
        %undef pic32_on_pq_128
    %endif
    %ifdef pic32_on_ps_255
        %undef ps_255
        %undef pic32_on_ps_255
    %endif
    %ifdef pic32_on_pw_127
        %undef pw_127
        %undef pic32_on_pw_127
    %endif
    %ifdef pic32_on_pw_128
        %undef pw_128
        %undef pic32_on_pw_128
    %endif
    %ifdef pic32_on_pw_2
        %undef pw_2
        %undef pic32_on_pw_2
    %endif
    %ifdef pic32_on_pw_2048
        %undef pw_2048
        %undef pic32_on_pw_2048
    %endif
    %ifdef pic32_on_pw_255
        %undef pw_255
        %undef pic32_on_pw_255
    %endif
    %ifdef pic32_on_pw_256
        %undef pw_256
        %undef pic32_on_pw_256
    %endif
    %ifdef pic32_on_pw_257
        %undef pw_257
        %undef pic32_on_pw_257
    %endif
    %ifdef pic32_on_pw_32897
        %undef pw_32897
        %undef pic32_on_pw_32897
    %endif
    %ifdef pic32_on_pw_4
        %undef pw_4
        %undef pic32_on_pw_4
    %endif
    %ifdef pic32_on_pw_64
        %undef pw_64
        %undef pic32_on_pw_64
    %endif
    %ifdef pic32_on_pw_7f
        %undef pw_7f
        %undef pic32_on_pw_7f
    %endif
    %ifdef pic32_on_pw_8
        %undef pw_8
        %undef pic32_on_pw_8
    %endif
    %ifdef pic32_on_pw_8000
        %undef pw_8000
        %undef pic32_on_pw_8000
    %endif
    %ifdef pic32_on_pw_8192
        %undef pw_8192
        %undef pic32_on_pw_8192
    %endif
    %ifdef pic32_on_pw_coefhf
        %undef pw_coefhf
        %undef pic32_on_pw_coefhf
    %endif
    %ifdef pic32_on_pw_coefhf1
        %undef pw_coefhf1
        %undef pic32_on_pw_coefhf1
    %endif
    %ifdef pic32_on_pw_coefsp
        %undef pw_coefsp
        %undef pic32_on_pw_coefsp
    %endif
    %ifdef pic32_on_pw_ff
        %undef pw_ff
        %undef pic32_on_pw_ff
    %endif
    %ifdef pic32_on_pw_splfdif
        %undef pw_splfdif
        %undef pic32_on_pw_splfdif
    %endif
    %ifdef pic32_on_sobel_mulA
        %undef sobel_mulA
        %undef pic32_on_sobel_mulA
    %endif
    %ifdef pic32_on_sobel_mulB
        %undef sobel_mulB
        %undef pic32_on_sobel_mulB
    %endif
    %ifdef pic32_on_sobel_perm
        %undef sobel_perm
        %undef pic32_on_sobel_perm
    %endif
    %ifdef pic32_on_ssim_c1
        %undef ssim_c1
        %undef pic32_on_ssim_c1
    %endif
    %ifdef pic32_on_ssim_c2
        %undef ssim_c2
        %undef pic32_on_ssim_c2
    %endif
%endmacro

; Functions that use all seven registers have no base register: their prologue
; copies the constants they use into their stack frame. pic32_stk_<function> 1
; copies them and points their names there, pic32_stk_<function> 0 undoes it.
; pic32_stksize_<function> is the space they take.

%define pic32_stksize_ff_cfhd_horiz_filter_sse2 48
%macro pic32_stk_ff_cfhd_horiz_filter_sse2 1
    %if %1
        %assign pic32_sb_ff_cfhd_horiz_filter_sse2 pic32_stk_base
        %assign pic32_so_ff_cfhd_horiz_filter_sse2 pic32_so
        PIC32_COPY $pd_4, 16, 0
        %define pd_4 (rsp + pic32_sb_ff_cfhd_horiz_filter_sse2 + 0 + stack_offset - pic32_so_ff_cfhd_horiz_filter_sse2 + pic32_depth * gprsize)
        PIC32_COPY $factor_p1_n1, 16, 16
        %define factor_p1_n1 (rsp + pic32_sb_ff_cfhd_horiz_filter_sse2 + 16 + stack_offset - pic32_so_ff_cfhd_horiz_filter_sse2 + pic32_depth * gprsize)
        PIC32_COPY $pw_1, 16, 32
        %define pw_1 (rsp + pic32_sb_ff_cfhd_horiz_filter_sse2 + 32 + stack_offset - pic32_so_ff_cfhd_horiz_filter_sse2 + pic32_depth * gprsize)
    %else
        %undef pd_4
        %undef pic32_on_pd_4
        %undef factor_p1_n1
        %undef pic32_on_factor_p1_n1
        %undef pw_1
        %undef pic32_on_pw_1
        %undef pic32_sb_ff_cfhd_horiz_filter_sse2
        %undef pic32_so_ff_cfhd_horiz_filter_sse2
    %endif
%endmacro

%define pic32_stksize_ff_cfhd_vert_filter_sse2 80
%macro pic32_stk_ff_cfhd_vert_filter_sse2 1
    %if %1
        %assign pic32_sb_ff_cfhd_vert_filter_sse2 pic32_stk_base
        %assign pic32_so_ff_cfhd_vert_filter_sse2 pic32_so
        PIC32_COPY $factor_p11_n4, 16, 0
        %define factor_p11_n4 (rsp + pic32_sb_ff_cfhd_vert_filter_sse2 + 0 + stack_offset - pic32_so_ff_cfhd_vert_filter_sse2 + pic32_depth * gprsize)
        PIC32_COPY $pd_4, 16, 16
        %define pd_4 (rsp + pic32_sb_ff_cfhd_vert_filter_sse2 + 16 + stack_offset - pic32_so_ff_cfhd_vert_filter_sse2 + pic32_depth * gprsize)
        PIC32_COPY $factor_p5_p4, 16, 32
        %define factor_p5_p4 (rsp + pic32_sb_ff_cfhd_vert_filter_sse2 + 32 + stack_offset - pic32_so_ff_cfhd_vert_filter_sse2 + pic32_depth * gprsize)
        PIC32_COPY $factor_p1_n1, 16, 48
        %define factor_p1_n1 (rsp + pic32_sb_ff_cfhd_vert_filter_sse2 + 48 + stack_offset - pic32_so_ff_cfhd_vert_filter_sse2 + pic32_depth * gprsize)
        PIC32_COPY $pw_1, 16, 64
        %define pw_1 (rsp + pic32_sb_ff_cfhd_vert_filter_sse2 + 64 + stack_offset - pic32_so_ff_cfhd_vert_filter_sse2 + pic32_depth * gprsize)
    %else
        %undef factor_p11_n4
        %undef pic32_on_factor_p11_n4
        %undef pd_4
        %undef pic32_on_pd_4
        %undef factor_p5_p4
        %undef pic32_on_factor_p5_p4
        %undef factor_p1_n1
        %undef pic32_on_factor_p1_n1
        %undef pw_1
        %undef pic32_on_pw_1
        %undef pic32_sb_ff_cfhd_vert_filter_sse2
        %undef pic32_so_ff_cfhd_vert_filter_sse2
    %endif
%endmacro

%define pic32_stksize_ff_put_signed_rect_clamped_sse2 32
%macro pic32_stk_ff_put_signed_rect_clamped_sse2 1
    %if %1
        %assign pic32_sb_ff_put_signed_rect_clamped_sse2 pic32_stk_base
        %assign pic32_so_ff_put_signed_rect_clamped_sse2 pic32_so
        PIC32_COPY ff_pb_80, 32, 0
        %define pb_80 (rsp + pic32_sb_ff_put_signed_rect_clamped_sse2 + 0 + stack_offset - pic32_so_ff_put_signed_rect_clamped_sse2 + pic32_depth * gprsize)
    %else
        %define pb_80 (pic32_reg + ff_pb_80 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_put_signed_rect_clamped_sse2
        %undef pic32_so_ff_put_signed_rect_clamped_sse2
    %endif
%endmacro

%define pic32_stksize_ff_add_rect_clamped_sse2 16
%macro pic32_stk_ff_add_rect_clamped_sse2 1
    %if %1
        %assign pic32_sb_ff_add_rect_clamped_sse2 pic32_stk_base
        %assign pic32_so_ff_add_rect_clamped_sse2 pic32_so
        PIC32_COPY ff_pw_32, 16, 0
        %define pw_32 (rsp + pic32_sb_ff_add_rect_clamped_sse2 + 0 + stack_offset - pic32_so_ff_add_rect_clamped_sse2 + pic32_depth * gprsize)
    %else
        %define pw_32 (pic32_reg + ff_pw_32 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_add_rect_clamped_sse2
        %undef pic32_so_ff_add_rect_clamped_sse2
    %endif
%endmacro

%define pic32_stksize_ff_put_signed_rect_clamped_10_sse4 32
%macro pic32_stk_ff_put_signed_rect_clamped_10_sse4 1
    %if %1
        %assign pic32_sb_ff_put_signed_rect_clamped_10_sse4 pic32_stk_base
        %assign pic32_so_ff_put_signed_rect_clamped_10_sse4 pic32_so
        PIC32_COPY $clip_10bit, 16, 0
        %define clip_10bit (rsp + pic32_sb_ff_put_signed_rect_clamped_10_sse4 + 0 + stack_offset - pic32_so_ff_put_signed_rect_clamped_10_sse4 + pic32_depth * gprsize)
        PIC32_COPY $convert_to_unsigned_10bit, 16, 16
        %define convert_to_unsigned_10bit (rsp + pic32_sb_ff_put_signed_rect_clamped_10_sse4 + 16 + stack_offset - pic32_so_ff_put_signed_rect_clamped_10_sse4 + pic32_depth * gprsize)
    %else
        %undef clip_10bit
        %undef pic32_on_clip_10bit
        %undef convert_to_unsigned_10bit
        %undef pic32_on_convert_to_unsigned_10bit
        %undef pic32_sb_ff_put_signed_rect_clamped_10_sse4
        %undef pic32_so_ff_put_signed_rect_clamped_10_sse4
    %endif
%endmacro

%define pic32_stksize_ff_put_h264_chroma_mc2_sse2 16
%macro pic32_stk_ff_put_h264_chroma_mc2_sse2 1
    %if %1
        %assign pic32_sb_ff_put_h264_chroma_mc2_sse2 pic32_stk_base
        %assign pic32_so_ff_put_h264_chroma_mc2_sse2 pic32_so
        PIC32_COPY ff_pw_32, 16, 0
        %define pw_32 (rsp + pic32_sb_ff_put_h264_chroma_mc2_sse2 + 0 + stack_offset - pic32_so_ff_put_h264_chroma_mc2_sse2 + pic32_depth * gprsize)
    %else
        %define pw_32 (pic32_reg + ff_pw_32 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_put_h264_chroma_mc2_sse2
        %undef pic32_so_ff_put_h264_chroma_mc2_sse2
    %endif
%endmacro

%define pic32_stksize_ff_avg_h264_chroma_mc2_sse2 16
%macro pic32_stk_ff_avg_h264_chroma_mc2_sse2 1
    %if %1
        %assign pic32_sb_ff_avg_h264_chroma_mc2_sse2 pic32_stk_base
        %assign pic32_so_ff_avg_h264_chroma_mc2_sse2 pic32_so
        PIC32_COPY ff_pw_32, 16, 0
        %define pw_32 (rsp + pic32_sb_ff_avg_h264_chroma_mc2_sse2 + 0 + stack_offset - pic32_so_ff_avg_h264_chroma_mc2_sse2 + pic32_depth * gprsize)
    %else
        %define pw_32 (pic32_reg + ff_pw_32 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_avg_h264_chroma_mc2_sse2
        %undef pic32_so_ff_avg_h264_chroma_mc2_sse2
    %endif
%endmacro

%define pic32_stksize_ff_put_h264_chroma_mc8_rnd_ssse3 48
%macro pic32_stk_ff_put_h264_chroma_mc8_rnd_ssse3 1
    %if %1
        %assign pic32_sb_ff_put_h264_chroma_mc8_rnd_ssse3 pic32_stk_base
        %assign pic32_so_ff_put_h264_chroma_mc8_rnd_ssse3 pic32_so
        PIC32_COPY ff_pw_32, 16, 0
        %define pw_32 (rsp + pic32_sb_ff_put_h264_chroma_mc8_rnd_ssse3 + 0 + stack_offset - pic32_so_ff_put_h264_chroma_mc8_rnd_ssse3 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_4, 32, 16
        %define pw_4 (rsp + pic32_sb_ff_put_h264_chroma_mc8_rnd_ssse3 + 16 + stack_offset - pic32_so_ff_put_h264_chroma_mc8_rnd_ssse3 + pic32_depth * gprsize)
    %else
        %define pw_32 (pic32_reg + ff_pw_32 - hxffmpeg_pic32_anchor)
        %define pw_4 (pic32_reg + ff_pw_4 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_put_h264_chroma_mc8_rnd_ssse3
        %undef pic32_so_ff_put_h264_chroma_mc8_rnd_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_put_vc1_chroma_mc8_nornd_ssse3 32
%macro pic32_stk_ff_put_vc1_chroma_mc8_nornd_ssse3 1
    %if %1
        %assign pic32_sb_ff_put_vc1_chroma_mc8_nornd_ssse3 pic32_stk_base
        %assign pic32_so_ff_put_vc1_chroma_mc8_nornd_ssse3 pic32_so
        PIC32_COPY $pw_28, 16, 0
        %define pw_28 (rsp + pic32_sb_ff_put_vc1_chroma_mc8_nornd_ssse3 + 0 + stack_offset - pic32_so_ff_put_vc1_chroma_mc8_nornd_ssse3 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_3, 16, 16
        %define pw_3 (rsp + pic32_sb_ff_put_vc1_chroma_mc8_nornd_ssse3 + 16 + stack_offset - pic32_so_ff_put_vc1_chroma_mc8_nornd_ssse3 + pic32_depth * gprsize)
    %else
        %undef pw_28
        %undef pic32_on_pw_28
        %define pw_3 (pic32_reg + ff_pw_3 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_put_vc1_chroma_mc8_nornd_ssse3
        %undef pic32_so_ff_put_vc1_chroma_mc8_nornd_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_rv40_put_chroma_mc8_ssse3 64
%macro pic32_stk_ff_rv40_put_chroma_mc8_ssse3 1
    %if %1
        %assign pic32_sb_ff_rv40_put_chroma_mc8_ssse3 pic32_stk_base
        %assign pic32_so_ff_rv40_put_chroma_mc8_ssse3 pic32_so
        PIC32_COPY ff_rv40_bias, 64, 0
        %define rv40_bias (rsp + pic32_sb_ff_rv40_put_chroma_mc8_ssse3 + 0 + stack_offset - pic32_so_ff_rv40_put_chroma_mc8_ssse3 + pic32_depth * gprsize)
    %else
        %define rv40_bias (pic32_reg + ff_rv40_bias - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_rv40_put_chroma_mc8_ssse3
        %undef pic32_so_ff_rv40_put_chroma_mc8_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_put_h264_chroma_mc4_ssse3 16
%macro pic32_stk_ff_put_h264_chroma_mc4_ssse3 1
    %if %1
        %assign pic32_sb_ff_put_h264_chroma_mc4_ssse3 pic32_stk_base
        %assign pic32_so_ff_put_h264_chroma_mc4_ssse3 pic32_so
        PIC32_COPY ff_pw_32, 16, 0
        %define pw_32 (rsp + pic32_sb_ff_put_h264_chroma_mc4_ssse3 + 0 + stack_offset - pic32_so_ff_put_h264_chroma_mc4_ssse3 + pic32_depth * gprsize)
    %else
        %define pw_32 (pic32_reg + ff_pw_32 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_put_h264_chroma_mc4_ssse3
        %undef pic32_so_ff_put_h264_chroma_mc4_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_rv40_put_chroma_mc4_ssse3 64
%macro pic32_stk_ff_rv40_put_chroma_mc4_ssse3 1
    %if %1
        %assign pic32_sb_ff_rv40_put_chroma_mc4_ssse3 pic32_stk_base
        %assign pic32_so_ff_rv40_put_chroma_mc4_ssse3 pic32_so
        PIC32_COPY ff_rv40_bias, 64, 0
        %define rv40_bias (rsp + pic32_sb_ff_rv40_put_chroma_mc4_ssse3 + 0 + stack_offset - pic32_so_ff_rv40_put_chroma_mc4_ssse3 + pic32_depth * gprsize)
    %else
        %define rv40_bias (pic32_reg + ff_rv40_bias - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_rv40_put_chroma_mc4_ssse3
        %undef pic32_so_ff_rv40_put_chroma_mc4_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_avg_h264_chroma_mc8_rnd_ssse3 48
%macro pic32_stk_ff_avg_h264_chroma_mc8_rnd_ssse3 1
    %if %1
        %assign pic32_sb_ff_avg_h264_chroma_mc8_rnd_ssse3 pic32_stk_base
        %assign pic32_so_ff_avg_h264_chroma_mc8_rnd_ssse3 pic32_so
        PIC32_COPY ff_pw_32, 16, 0
        %define pw_32 (rsp + pic32_sb_ff_avg_h264_chroma_mc8_rnd_ssse3 + 0 + stack_offset - pic32_so_ff_avg_h264_chroma_mc8_rnd_ssse3 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_4, 32, 16
        %define pw_4 (rsp + pic32_sb_ff_avg_h264_chroma_mc8_rnd_ssse3 + 16 + stack_offset - pic32_so_ff_avg_h264_chroma_mc8_rnd_ssse3 + pic32_depth * gprsize)
    %else
        %define pw_32 (pic32_reg + ff_pw_32 - hxffmpeg_pic32_anchor)
        %define pw_4 (pic32_reg + ff_pw_4 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_avg_h264_chroma_mc8_rnd_ssse3
        %undef pic32_so_ff_avg_h264_chroma_mc8_rnd_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_avg_vc1_chroma_mc8_nornd_ssse3 32
%macro pic32_stk_ff_avg_vc1_chroma_mc8_nornd_ssse3 1
    %if %1
        %assign pic32_sb_ff_avg_vc1_chroma_mc8_nornd_ssse3 pic32_stk_base
        %assign pic32_so_ff_avg_vc1_chroma_mc8_nornd_ssse3 pic32_so
        PIC32_COPY $pw_28, 16, 0
        %define pw_28 (rsp + pic32_sb_ff_avg_vc1_chroma_mc8_nornd_ssse3 + 0 + stack_offset - pic32_so_ff_avg_vc1_chroma_mc8_nornd_ssse3 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_3, 16, 16
        %define pw_3 (rsp + pic32_sb_ff_avg_vc1_chroma_mc8_nornd_ssse3 + 16 + stack_offset - pic32_so_ff_avg_vc1_chroma_mc8_nornd_ssse3 + pic32_depth * gprsize)
    %else
        %undef pw_28
        %undef pic32_on_pw_28
        %define pw_3 (pic32_reg + ff_pw_3 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_avg_vc1_chroma_mc8_nornd_ssse3
        %undef pic32_so_ff_avg_vc1_chroma_mc8_nornd_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_rv40_avg_chroma_mc8_ssse3 64
%macro pic32_stk_ff_rv40_avg_chroma_mc8_ssse3 1
    %if %1
        %assign pic32_sb_ff_rv40_avg_chroma_mc8_ssse3 pic32_stk_base
        %assign pic32_so_ff_rv40_avg_chroma_mc8_ssse3 pic32_so
        PIC32_COPY ff_rv40_bias, 64, 0
        %define rv40_bias (rsp + pic32_sb_ff_rv40_avg_chroma_mc8_ssse3 + 0 + stack_offset - pic32_so_ff_rv40_avg_chroma_mc8_ssse3 + pic32_depth * gprsize)
    %else
        %define rv40_bias (pic32_reg + ff_rv40_bias - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_rv40_avg_chroma_mc8_ssse3
        %undef pic32_so_ff_rv40_avg_chroma_mc8_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_avg_h264_chroma_mc4_ssse3 16
%macro pic32_stk_ff_avg_h264_chroma_mc4_ssse3 1
    %if %1
        %assign pic32_sb_ff_avg_h264_chroma_mc4_ssse3 pic32_stk_base
        %assign pic32_so_ff_avg_h264_chroma_mc4_ssse3 pic32_so
        PIC32_COPY ff_pw_32, 16, 0
        %define pw_32 (rsp + pic32_sb_ff_avg_h264_chroma_mc4_ssse3 + 0 + stack_offset - pic32_so_ff_avg_h264_chroma_mc4_ssse3 + pic32_depth * gprsize)
    %else
        %define pw_32 (pic32_reg + ff_pw_32 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_avg_h264_chroma_mc4_ssse3
        %undef pic32_so_ff_avg_h264_chroma_mc4_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_rv40_avg_chroma_mc4_ssse3 64
%macro pic32_stk_ff_rv40_avg_chroma_mc4_ssse3 1
    %if %1
        %assign pic32_sb_ff_rv40_avg_chroma_mc4_ssse3 pic32_stk_base
        %assign pic32_so_ff_rv40_avg_chroma_mc4_ssse3 pic32_so
        PIC32_COPY ff_rv40_bias, 64, 0
        %define rv40_bias (rsp + pic32_sb_ff_rv40_avg_chroma_mc4_ssse3 + 0 + stack_offset - pic32_so_ff_rv40_avg_chroma_mc4_ssse3 + pic32_depth * gprsize)
    %else
        %define rv40_bias (pic32_reg + ff_rv40_bias - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_rv40_avg_chroma_mc4_ssse3
        %undef pic32_so_ff_rv40_avg_chroma_mc4_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_put_h264_chroma_mc8_10_avx 80
%macro pic32_stk_ff_put_h264_chroma_mc8_10_avx 1
    %if %1
        %assign pic32_sb_ff_put_h264_chroma_mc8_10_avx pic32_stk_base
        %assign pic32_so_ff_put_h264_chroma_mc8_10_avx pic32_so
        PIC32_COPY ff_pw_8, 16, 0
        %define pw_8 (rsp + pic32_sb_ff_put_h264_chroma_mc8_10_avx + 0 + stack_offset - pic32_so_ff_put_h264_chroma_mc8_10_avx + pic32_depth * gprsize)
        PIC32_COPY ff_pw_4, 32, 16
        %define pw_4 (rsp + pic32_sb_ff_put_h264_chroma_mc8_10_avx + 16 + stack_offset - pic32_so_ff_put_h264_chroma_mc8_10_avx + pic32_depth * gprsize)
        PIC32_COPY ff_pw_64, 16, 48
        %define pw_64 (rsp + pic32_sb_ff_put_h264_chroma_mc8_10_avx + 48 + stack_offset - pic32_so_ff_put_h264_chroma_mc8_10_avx + pic32_depth * gprsize)
        PIC32_COPY ff_pw_32, 16, 64
        %define pw_32 (rsp + pic32_sb_ff_put_h264_chroma_mc8_10_avx + 64 + stack_offset - pic32_so_ff_put_h264_chroma_mc8_10_avx + pic32_depth * gprsize)
    %else
        %define pw_8 (pic32_reg + ff_pw_8 - hxffmpeg_pic32_anchor)
        %define pw_4 (pic32_reg + ff_pw_4 - hxffmpeg_pic32_anchor)
        %define pw_64 (pic32_reg + ff_pw_64 - hxffmpeg_pic32_anchor)
        %define pw_32 (pic32_reg + ff_pw_32 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_put_h264_chroma_mc8_10_avx
        %undef pic32_so_ff_put_h264_chroma_mc8_10_avx
    %endif
%endmacro

%define pic32_stksize_ff_put_h264_chroma_mc8_10_sse2 80
%macro pic32_stk_ff_put_h264_chroma_mc8_10_sse2 1
    %if %1
        %assign pic32_sb_ff_put_h264_chroma_mc8_10_sse2 pic32_stk_base
        %assign pic32_so_ff_put_h264_chroma_mc8_10_sse2 pic32_so
        PIC32_COPY ff_pw_8, 16, 0
        %define pw_8 (rsp + pic32_sb_ff_put_h264_chroma_mc8_10_sse2 + 0 + stack_offset - pic32_so_ff_put_h264_chroma_mc8_10_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_4, 32, 16
        %define pw_4 (rsp + pic32_sb_ff_put_h264_chroma_mc8_10_sse2 + 16 + stack_offset - pic32_so_ff_put_h264_chroma_mc8_10_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_64, 16, 48
        %define pw_64 (rsp + pic32_sb_ff_put_h264_chroma_mc8_10_sse2 + 48 + stack_offset - pic32_so_ff_put_h264_chroma_mc8_10_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_32, 16, 64
        %define pw_32 (rsp + pic32_sb_ff_put_h264_chroma_mc8_10_sse2 + 64 + stack_offset - pic32_so_ff_put_h264_chroma_mc8_10_sse2 + pic32_depth * gprsize)
    %else
        %define pw_8 (pic32_reg + ff_pw_8 - hxffmpeg_pic32_anchor)
        %define pw_4 (pic32_reg + ff_pw_4 - hxffmpeg_pic32_anchor)
        %define pw_64 (pic32_reg + ff_pw_64 - hxffmpeg_pic32_anchor)
        %define pw_32 (pic32_reg + ff_pw_32 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_put_h264_chroma_mc8_10_sse2
        %undef pic32_so_ff_put_h264_chroma_mc8_10_sse2
    %endif
%endmacro

%define pic32_stksize_ff_put_h264_chroma_mc2_10_sse2 16
%macro pic32_stk_ff_put_h264_chroma_mc2_10_sse2 1
    %if %1
        %assign pic32_sb_ff_put_h264_chroma_mc2_10_sse2 pic32_stk_base
        %assign pic32_so_ff_put_h264_chroma_mc2_10_sse2 pic32_so
        PIC32_COPY ff_pw_32, 16, 0
        %define pw_32 (rsp + pic32_sb_ff_put_h264_chroma_mc2_10_sse2 + 0 + stack_offset - pic32_so_ff_put_h264_chroma_mc2_10_sse2 + pic32_depth * gprsize)
    %else
        %define pw_32 (pic32_reg + ff_pw_32 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_put_h264_chroma_mc2_10_sse2
        %undef pic32_so_ff_put_h264_chroma_mc2_10_sse2
    %endif
%endmacro

%define pic32_stksize_ff_avg_h264_chroma_mc8_10_avx 80
%macro pic32_stk_ff_avg_h264_chroma_mc8_10_avx 1
    %if %1
        %assign pic32_sb_ff_avg_h264_chroma_mc8_10_avx pic32_stk_base
        %assign pic32_so_ff_avg_h264_chroma_mc8_10_avx pic32_so
        PIC32_COPY ff_pw_8, 16, 0
        %define pw_8 (rsp + pic32_sb_ff_avg_h264_chroma_mc8_10_avx + 0 + stack_offset - pic32_so_ff_avg_h264_chroma_mc8_10_avx + pic32_depth * gprsize)
        PIC32_COPY ff_pw_4, 32, 16
        %define pw_4 (rsp + pic32_sb_ff_avg_h264_chroma_mc8_10_avx + 16 + stack_offset - pic32_so_ff_avg_h264_chroma_mc8_10_avx + pic32_depth * gprsize)
        PIC32_COPY ff_pw_64, 16, 48
        %define pw_64 (rsp + pic32_sb_ff_avg_h264_chroma_mc8_10_avx + 48 + stack_offset - pic32_so_ff_avg_h264_chroma_mc8_10_avx + pic32_depth * gprsize)
        PIC32_COPY ff_pw_32, 16, 64
        %define pw_32 (rsp + pic32_sb_ff_avg_h264_chroma_mc8_10_avx + 64 + stack_offset - pic32_so_ff_avg_h264_chroma_mc8_10_avx + pic32_depth * gprsize)
    %else
        %define pw_8 (pic32_reg + ff_pw_8 - hxffmpeg_pic32_anchor)
        %define pw_4 (pic32_reg + ff_pw_4 - hxffmpeg_pic32_anchor)
        %define pw_64 (pic32_reg + ff_pw_64 - hxffmpeg_pic32_anchor)
        %define pw_32 (pic32_reg + ff_pw_32 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_avg_h264_chroma_mc8_10_avx
        %undef pic32_so_ff_avg_h264_chroma_mc8_10_avx
    %endif
%endmacro

%define pic32_stksize_ff_avg_h264_chroma_mc8_10_sse2 80
%macro pic32_stk_ff_avg_h264_chroma_mc8_10_sse2 1
    %if %1
        %assign pic32_sb_ff_avg_h264_chroma_mc8_10_sse2 pic32_stk_base
        %assign pic32_so_ff_avg_h264_chroma_mc8_10_sse2 pic32_so
        PIC32_COPY ff_pw_8, 16, 0
        %define pw_8 (rsp + pic32_sb_ff_avg_h264_chroma_mc8_10_sse2 + 0 + stack_offset - pic32_so_ff_avg_h264_chroma_mc8_10_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_4, 32, 16
        %define pw_4 (rsp + pic32_sb_ff_avg_h264_chroma_mc8_10_sse2 + 16 + stack_offset - pic32_so_ff_avg_h264_chroma_mc8_10_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_64, 16, 48
        %define pw_64 (rsp + pic32_sb_ff_avg_h264_chroma_mc8_10_sse2 + 48 + stack_offset - pic32_so_ff_avg_h264_chroma_mc8_10_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_32, 16, 64
        %define pw_32 (rsp + pic32_sb_ff_avg_h264_chroma_mc8_10_sse2 + 64 + stack_offset - pic32_so_ff_avg_h264_chroma_mc8_10_sse2 + pic32_depth * gprsize)
    %else
        %define pw_8 (pic32_reg + ff_pw_8 - hxffmpeg_pic32_anchor)
        %define pw_4 (pic32_reg + ff_pw_4 - hxffmpeg_pic32_anchor)
        %define pw_64 (pic32_reg + ff_pw_64 - hxffmpeg_pic32_anchor)
        %define pw_32 (pic32_reg + ff_pw_32 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_avg_h264_chroma_mc8_10_sse2
        %undef pic32_so_ff_avg_h264_chroma_mc8_10_sse2
    %endif
%endmacro

%define pic32_stksize_ff_avg_h264_chroma_mc2_10_sse2 16
%macro pic32_stk_ff_avg_h264_chroma_mc2_10_sse2 1
    %if %1
        %assign pic32_sb_ff_avg_h264_chroma_mc2_10_sse2 pic32_stk_base
        %assign pic32_so_ff_avg_h264_chroma_mc2_10_sse2 pic32_so
        PIC32_COPY ff_pw_32, 16, 0
        %define pw_32 (rsp + pic32_sb_ff_avg_h264_chroma_mc2_10_sse2 + 0 + stack_offset - pic32_so_ff_avg_h264_chroma_mc2_10_sse2 + pic32_depth * gprsize)
    %else
        %define pw_32 (pic32_reg + ff_pw_32 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_avg_h264_chroma_mc2_10_sse2
        %undef pic32_so_ff_avg_h264_chroma_mc2_10_sse2
    %endif
%endmacro

%define pic32_stksize_ff_deblock_h_chroma_8_sse2 80
%macro pic32_stk_ff_deblock_h_chroma_8_sse2 1
    %if %1
        %assign pic32_sb_ff_deblock_h_chroma_8_sse2 pic32_stk_base
        %assign pic32_so_ff_deblock_h_chroma_8_sse2 pic32_so
        PIC32_COPY ff_pb_1, 32, 0
        %define pb_1 (rsp + pic32_sb_ff_deblock_h_chroma_8_sse2 + 0 + stack_offset - pic32_so_ff_deblock_h_chroma_8_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pb_3, 32, 32
        %define pb_3 (rsp + pic32_sb_ff_deblock_h_chroma_8_sse2 + 32 + stack_offset - pic32_so_ff_deblock_h_chroma_8_sse2 + pic32_depth * gprsize)
        PIC32_COPY $pb_A1, 16, 64
        %define pb_A1 (rsp + pic32_sb_ff_deblock_h_chroma_8_sse2 + 64 + stack_offset - pic32_so_ff_deblock_h_chroma_8_sse2 + pic32_depth * gprsize)
    %else
        %define pb_1 (pic32_reg + ff_pb_1 - hxffmpeg_pic32_anchor)
        %define pb_3 (pic32_reg + ff_pb_3 - hxffmpeg_pic32_anchor)
        %undef pb_A1
        %undef pic32_on_pb_A1
        %undef pic32_sb_ff_deblock_h_chroma_8_sse2
        %undef pic32_so_ff_deblock_h_chroma_8_sse2
    %endif
%endmacro

%define pic32_stksize_ff_deblock_h_chroma422_8_sse2 80
%macro pic32_stk_ff_deblock_h_chroma422_8_sse2 1
    %if %1
        %assign pic32_sb_ff_deblock_h_chroma422_8_sse2 pic32_stk_base
        %assign pic32_so_ff_deblock_h_chroma422_8_sse2 pic32_so
        PIC32_COPY ff_pb_1, 32, 0
        %define pb_1 (rsp + pic32_sb_ff_deblock_h_chroma422_8_sse2 + 0 + stack_offset - pic32_so_ff_deblock_h_chroma422_8_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pb_3, 32, 32
        %define pb_3 (rsp + pic32_sb_ff_deblock_h_chroma422_8_sse2 + 32 + stack_offset - pic32_so_ff_deblock_h_chroma422_8_sse2 + pic32_depth * gprsize)
        PIC32_COPY $pb_A1, 16, 64
        %define pb_A1 (rsp + pic32_sb_ff_deblock_h_chroma422_8_sse2 + 64 + stack_offset - pic32_so_ff_deblock_h_chroma422_8_sse2 + pic32_depth * gprsize)
    %else
        %define pb_1 (pic32_reg + ff_pb_1 - hxffmpeg_pic32_anchor)
        %define pb_3 (pic32_reg + ff_pb_3 - hxffmpeg_pic32_anchor)
        %undef pb_A1
        %undef pic32_on_pb_A1
        %undef pic32_sb_ff_deblock_h_chroma422_8_sse2
        %undef pic32_so_ff_deblock_h_chroma422_8_sse2
    %endif
%endmacro

%define pic32_stksize_ff_deblock_h_chroma_8_avx 80
%macro pic32_stk_ff_deblock_h_chroma_8_avx 1
    %if %1
        %assign pic32_sb_ff_deblock_h_chroma_8_avx pic32_stk_base
        %assign pic32_so_ff_deblock_h_chroma_8_avx pic32_so
        PIC32_COPY ff_pb_1, 32, 0
        %define pb_1 (rsp + pic32_sb_ff_deblock_h_chroma_8_avx + 0 + stack_offset - pic32_so_ff_deblock_h_chroma_8_avx + pic32_depth * gprsize)
        PIC32_COPY ff_pb_3, 32, 32
        %define pb_3 (rsp + pic32_sb_ff_deblock_h_chroma_8_avx + 32 + stack_offset - pic32_so_ff_deblock_h_chroma_8_avx + pic32_depth * gprsize)
        PIC32_COPY $pb_A1, 16, 64
        %define pb_A1 (rsp + pic32_sb_ff_deblock_h_chroma_8_avx + 64 + stack_offset - pic32_so_ff_deblock_h_chroma_8_avx + pic32_depth * gprsize)
    %else
        %define pb_1 (pic32_reg + ff_pb_1 - hxffmpeg_pic32_anchor)
        %define pb_3 (pic32_reg + ff_pb_3 - hxffmpeg_pic32_anchor)
        %undef pb_A1
        %undef pic32_on_pb_A1
        %undef pic32_sb_ff_deblock_h_chroma_8_avx
        %undef pic32_so_ff_deblock_h_chroma_8_avx
    %endif
%endmacro

%define pic32_stksize_ff_deblock_h_chroma422_8_avx 80
%macro pic32_stk_ff_deblock_h_chroma422_8_avx 1
    %if %1
        %assign pic32_sb_ff_deblock_h_chroma422_8_avx pic32_stk_base
        %assign pic32_so_ff_deblock_h_chroma422_8_avx pic32_so
        PIC32_COPY ff_pb_1, 32, 0
        %define pb_1 (rsp + pic32_sb_ff_deblock_h_chroma422_8_avx + 0 + stack_offset - pic32_so_ff_deblock_h_chroma422_8_avx + pic32_depth * gprsize)
        PIC32_COPY ff_pb_3, 32, 32
        %define pb_3 (rsp + pic32_sb_ff_deblock_h_chroma422_8_avx + 32 + stack_offset - pic32_so_ff_deblock_h_chroma422_8_avx + pic32_depth * gprsize)
        PIC32_COPY $pb_A1, 16, 64
        %define pb_A1 (rsp + pic32_sb_ff_deblock_h_chroma422_8_avx + 64 + stack_offset - pic32_so_ff_deblock_h_chroma422_8_avx + pic32_depth * gprsize)
    %else
        %define pb_1 (pic32_reg + ff_pb_1 - hxffmpeg_pic32_anchor)
        %define pb_3 (pic32_reg + ff_pb_3 - hxffmpeg_pic32_anchor)
        %undef pb_A1
        %undef pic32_on_pb_A1
        %undef pic32_sb_ff_deblock_h_chroma422_8_avx
        %undef pic32_so_ff_deblock_h_chroma422_8_avx
    %endif
%endmacro

%define pic32_stksize_ff_h264_loop_filter_strength_mmxext 80
%macro pic32_stk_ff_h264_loop_filter_strength_mmxext 1
    %if %1
        %assign pic32_sb_ff_h264_loop_filter_strength_mmxext pic32_stk_base
        %assign pic32_so_ff_h264_loop_filter_strength_mmxext pic32_so
        PIC32_COPY ff_pb_1, 32, 0
        %define pb_1 (rsp + pic32_sb_ff_h264_loop_filter_strength_mmxext + 0 + stack_offset - pic32_so_ff_h264_loop_filter_strength_mmxext + pic32_depth * gprsize)
        PIC32_COPY ff_pb_3, 32, 32
        %define pb_3 (rsp + pic32_sb_ff_h264_loop_filter_strength_mmxext + 32 + stack_offset - pic32_so_ff_h264_loop_filter_strength_mmxext + pic32_depth * gprsize)
        PIC32_COPY $pb_3_1, 8, 64
        %define pb_3_1 (rsp + pic32_sb_ff_h264_loop_filter_strength_mmxext + 64 + stack_offset - pic32_so_ff_h264_loop_filter_strength_mmxext + pic32_depth * gprsize)
    %else
        %define pb_1 (pic32_reg + ff_pb_1 - hxffmpeg_pic32_anchor)
        %define pb_3 (pic32_reg + ff_pb_3 - hxffmpeg_pic32_anchor)
        %undef pb_3_1
        %undef pic32_on_pb_3_1
        %undef pic32_sb_ff_h264_loop_filter_strength_mmxext
        %undef pic32_so_ff_h264_loop_filter_strength_mmxext
    %endif
%endmacro

%define pic32_stksize_ff_deblock_v_luma_intra_10_sse2 32
%macro pic32_stk_ff_deblock_v_luma_intra_10_sse2 1
    %if %1
        %assign pic32_sb_ff_deblock_v_luma_intra_10_sse2 pic32_stk_base
        %assign pic32_so_ff_deblock_v_luma_intra_10_sse2 pic32_so
        PIC32_COPY ff_pw_2, 32, 0
        %define pw_2 (rsp + pic32_sb_ff_deblock_v_luma_intra_10_sse2 + 0 + stack_offset - pic32_so_ff_deblock_v_luma_intra_10_sse2 + pic32_depth * gprsize)
    %else
        %define pw_2 (pic32_reg + ff_pw_2 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_deblock_v_luma_intra_10_sse2
        %undef pic32_so_ff_deblock_v_luma_intra_10_sse2
    %endif
%endmacro

%define pic32_stksize_ff_deblock_h_luma_intra_10_sse2 32
%macro pic32_stk_ff_deblock_h_luma_intra_10_sse2 1
    %if %1
        %assign pic32_sb_ff_deblock_h_luma_intra_10_sse2 pic32_stk_base
        %assign pic32_so_ff_deblock_h_luma_intra_10_sse2 pic32_so
        PIC32_COPY ff_pw_2, 32, 0
        %define pw_2 (rsp + pic32_sb_ff_deblock_h_luma_intra_10_sse2 + 0 + stack_offset - pic32_so_ff_deblock_h_luma_intra_10_sse2 + pic32_depth * gprsize)
    %else
        %define pw_2 (pic32_reg + ff_pw_2 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_deblock_h_luma_intra_10_sse2
        %undef pic32_so_ff_deblock_h_luma_intra_10_sse2
    %endif
%endmacro

%define pic32_stksize_ff_deblock_v_luma_intra_10_avx 32
%macro pic32_stk_ff_deblock_v_luma_intra_10_avx 1
    %if %1
        %assign pic32_sb_ff_deblock_v_luma_intra_10_avx pic32_stk_base
        %assign pic32_so_ff_deblock_v_luma_intra_10_avx pic32_so
        PIC32_COPY ff_pw_2, 32, 0
        %define pw_2 (rsp + pic32_sb_ff_deblock_v_luma_intra_10_avx + 0 + stack_offset - pic32_so_ff_deblock_v_luma_intra_10_avx + pic32_depth * gprsize)
    %else
        %define pw_2 (pic32_reg + ff_pw_2 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_deblock_v_luma_intra_10_avx
        %undef pic32_so_ff_deblock_v_luma_intra_10_avx
    %endif
%endmacro

%define pic32_stksize_ff_deblock_h_luma_intra_10_avx 32
%macro pic32_stk_ff_deblock_h_luma_intra_10_avx 1
    %if %1
        %assign pic32_sb_ff_deblock_h_luma_intra_10_avx pic32_stk_base
        %assign pic32_so_ff_deblock_h_luma_intra_10_avx pic32_so
        PIC32_COPY ff_pw_2, 32, 0
        %define pw_2 (rsp + pic32_sb_ff_deblock_h_luma_intra_10_avx + 0 + stack_offset - pic32_so_ff_deblock_h_luma_intra_10_avx + pic32_depth * gprsize)
    %else
        %define pw_2 (pic32_reg + ff_pw_2 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_deblock_h_luma_intra_10_avx
        %undef pic32_so_ff_deblock_h_luma_intra_10_avx
    %endif
%endmacro

%define pic32_stksize_ff_deblock_h_chroma_10_sse2 80
%macro pic32_stk_ff_deblock_h_chroma_10_sse2 1
    %if %1
        %assign pic32_sb_ff_deblock_h_chroma_10_sse2 pic32_stk_base
        %assign pic32_so_ff_deblock_h_chroma_10_sse2 pic32_so
        PIC32_COPY ff_pw_3, 16, 0
        %define pw_3 (rsp + pic32_sb_ff_deblock_h_chroma_10_sse2 + 0 + stack_offset - pic32_so_ff_deblock_h_chroma_10_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_4, 32, 16
        %define pw_4 (rsp + pic32_sb_ff_deblock_h_chroma_10_sse2 + 16 + stack_offset - pic32_so_ff_deblock_h_chroma_10_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_1023, 32, 48
        %define pw_1023 (rsp + pic32_sb_ff_deblock_h_chroma_10_sse2 + 48 + stack_offset - pic32_so_ff_deblock_h_chroma_10_sse2 + pic32_depth * gprsize)
    %else
        %define pw_3 (pic32_reg + ff_pw_3 - hxffmpeg_pic32_anchor)
        %define pw_4 (pic32_reg + ff_pw_4 - hxffmpeg_pic32_anchor)
        %define pw_1023 (pic32_reg + ff_pw_1023 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_deblock_h_chroma_10_sse2
        %undef pic32_so_ff_deblock_h_chroma_10_sse2
    %endif
%endmacro

%define pic32_stksize_ff_deblock_h_chroma422_10_sse2 80
%macro pic32_stk_ff_deblock_h_chroma422_10_sse2 1
    %if %1
        %assign pic32_sb_ff_deblock_h_chroma422_10_sse2 pic32_stk_base
        %assign pic32_so_ff_deblock_h_chroma422_10_sse2 pic32_so
        PIC32_COPY ff_pw_3, 16, 0
        %define pw_3 (rsp + pic32_sb_ff_deblock_h_chroma422_10_sse2 + 0 + stack_offset - pic32_so_ff_deblock_h_chroma422_10_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_4, 32, 16
        %define pw_4 (rsp + pic32_sb_ff_deblock_h_chroma422_10_sse2 + 16 + stack_offset - pic32_so_ff_deblock_h_chroma422_10_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_1023, 32, 48
        %define pw_1023 (rsp + pic32_sb_ff_deblock_h_chroma422_10_sse2 + 48 + stack_offset - pic32_so_ff_deblock_h_chroma422_10_sse2 + pic32_depth * gprsize)
    %else
        %define pw_3 (pic32_reg + ff_pw_3 - hxffmpeg_pic32_anchor)
        %define pw_4 (pic32_reg + ff_pw_4 - hxffmpeg_pic32_anchor)
        %define pw_1023 (pic32_reg + ff_pw_1023 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_deblock_h_chroma422_10_sse2
        %undef pic32_so_ff_deblock_h_chroma422_10_sse2
    %endif
%endmacro

%define pic32_stksize_ff_deblock_h_chroma_10_avx 80
%macro pic32_stk_ff_deblock_h_chroma_10_avx 1
    %if %1
        %assign pic32_sb_ff_deblock_h_chroma_10_avx pic32_stk_base
        %assign pic32_so_ff_deblock_h_chroma_10_avx pic32_so
        PIC32_COPY ff_pw_3, 16, 0
        %define pw_3 (rsp + pic32_sb_ff_deblock_h_chroma_10_avx + 0 + stack_offset - pic32_so_ff_deblock_h_chroma_10_avx + pic32_depth * gprsize)
        PIC32_COPY ff_pw_4, 32, 16
        %define pw_4 (rsp + pic32_sb_ff_deblock_h_chroma_10_avx + 16 + stack_offset - pic32_so_ff_deblock_h_chroma_10_avx + pic32_depth * gprsize)
        PIC32_COPY ff_pw_1023, 32, 48
        %define pw_1023 (rsp + pic32_sb_ff_deblock_h_chroma_10_avx + 48 + stack_offset - pic32_so_ff_deblock_h_chroma_10_avx + pic32_depth * gprsize)
    %else
        %define pw_3 (pic32_reg + ff_pw_3 - hxffmpeg_pic32_anchor)
        %define pw_4 (pic32_reg + ff_pw_4 - hxffmpeg_pic32_anchor)
        %define pw_1023 (pic32_reg + ff_pw_1023 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_deblock_h_chroma_10_avx
        %undef pic32_so_ff_deblock_h_chroma_10_avx
    %endif
%endmacro

%define pic32_stksize_ff_deblock_h_chroma422_10_avx 80
%macro pic32_stk_ff_deblock_h_chroma422_10_avx 1
    %if %1
        %assign pic32_sb_ff_deblock_h_chroma422_10_avx pic32_stk_base
        %assign pic32_so_ff_deblock_h_chroma422_10_avx pic32_so
        PIC32_COPY ff_pw_3, 16, 0
        %define pw_3 (rsp + pic32_sb_ff_deblock_h_chroma422_10_avx + 0 + stack_offset - pic32_so_ff_deblock_h_chroma422_10_avx + pic32_depth * gprsize)
        PIC32_COPY ff_pw_4, 32, 16
        %define pw_4 (rsp + pic32_sb_ff_deblock_h_chroma422_10_avx + 16 + stack_offset - pic32_so_ff_deblock_h_chroma422_10_avx + pic32_depth * gprsize)
        PIC32_COPY ff_pw_1023, 32, 48
        %define pw_1023 (rsp + pic32_sb_ff_deblock_h_chroma422_10_avx + 48 + stack_offset - pic32_so_ff_deblock_h_chroma422_10_avx + pic32_depth * gprsize)
    %else
        %define pw_3 (pic32_reg + ff_pw_3 - hxffmpeg_pic32_anchor)
        %define pw_4 (pic32_reg + ff_pw_4 - hxffmpeg_pic32_anchor)
        %define pw_1023 (pic32_reg + ff_pw_1023 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_deblock_h_chroma422_10_avx
        %undef pic32_so_ff_deblock_h_chroma422_10_avx
    %endif
%endmacro

%define pic32_stksize_ff_h264_idct8_add4_8_sse2 64
%macro pic32_stk_ff_h264_idct8_add4_8_sse2 1
    %if %1
        %assign pic32_sb_ff_h264_idct8_add4_8_sse2 pic32_stk_base
        %assign pic32_so_ff_h264_idct8_add4_8_sse2 pic32_so
        PIC32_COPY $scan8_mem, 48, 0
        %define scan8_mem (rsp + pic32_sb_ff_h264_idct8_add4_8_sse2 + 0 + stack_offset - pic32_so_ff_h264_idct8_add4_8_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_32, 16, 48
        %define pw_32 (rsp + pic32_sb_ff_h264_idct8_add4_8_sse2 + 48 + stack_offset - pic32_so_ff_h264_idct8_add4_8_sse2 + pic32_depth * gprsize)
    %else
        %undef scan8_mem
        %undef pic32_on_scan8_mem
        %define pw_32 (pic32_reg + ff_pw_32 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_h264_idct8_add4_8_sse2
        %undef pic32_so_ff_h264_idct8_add4_8_sse2
    %endif
%endmacro

%define pic32_stksize_ff_h264_idct_add8_422_8_mmx 64
%macro pic32_stk_ff_h264_idct_add8_422_8_mmx 1
    %if %1
        %assign pic32_sb_ff_h264_idct_add8_422_8_mmx pic32_stk_base
        %assign pic32_so_ff_h264_idct_add8_422_8_mmx pic32_so
        PIC32_COPY $scan8_mem, 48, 0
        %define scan8_mem (rsp + pic32_sb_ff_h264_idct_add8_422_8_mmx + 0 + stack_offset - pic32_so_ff_h264_idct_add8_422_8_mmx + pic32_depth * gprsize)
        PIC32_COPY ff_pw_32, 16, 48
        %define pw_32 (rsp + pic32_sb_ff_h264_idct_add8_422_8_mmx + 48 + stack_offset - pic32_so_ff_h264_idct_add8_422_8_mmx + pic32_depth * gprsize)
    %else
        %undef scan8_mem
        %undef pic32_on_scan8_mem
        %define pw_32 (pic32_reg + ff_pw_32 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_h264_idct_add8_422_8_mmx
        %undef pic32_so_ff_h264_idct_add8_422_8_mmx
    %endif
%endmacro

%define pic32_stksize_ff_pred16x16_plane_h264_8_sse2 48
%macro pic32_stk_ff_pred16x16_plane_h264_8_sse2 1
    %if %1
        %assign pic32_sb_ff_pred16x16_plane_h264_8_sse2 pic32_stk_base
        %assign pic32_so_ff_pred16x16_plane_h264_8_sse2 pic32_so
        PIC32_COPY $pw_m8tom1, 16, 0
        %define pw_m8tom1 (rsp + pic32_sb_ff_pred16x16_plane_h264_8_sse2 + 0 + stack_offset - pic32_so_ff_pred16x16_plane_h264_8_sse2 + pic32_depth * gprsize)
        PIC32_COPY $pw_1to8, 16, 16
        %define pw_1to8 (rsp + pic32_sb_ff_pred16x16_plane_h264_8_sse2 + 16 + stack_offset - pic32_so_ff_pred16x16_plane_h264_8_sse2 + pic32_depth * gprsize)
        PIC32_COPY $pw_0to7, 16, 32
        %define pw_0to7 (rsp + pic32_sb_ff_pred16x16_plane_h264_8_sse2 + 32 + stack_offset - pic32_so_ff_pred16x16_plane_h264_8_sse2 + pic32_depth * gprsize)
    %else
        %undef pw_m8tom1
        %undef pic32_on_pw_m8tom1
        %undef pw_1to8
        %undef pic32_on_pw_1to8
        %undef pw_0to7
        %undef pic32_on_pw_0to7
        %undef pic32_sb_ff_pred16x16_plane_h264_8_sse2
        %undef pic32_so_ff_pred16x16_plane_h264_8_sse2
    %endif
%endmacro

%define pic32_stksize_ff_pred16x16_plane_rv40_8_sse2 48
%macro pic32_stk_ff_pred16x16_plane_rv40_8_sse2 1
    %if %1
        %assign pic32_sb_ff_pred16x16_plane_rv40_8_sse2 pic32_stk_base
        %assign pic32_so_ff_pred16x16_plane_rv40_8_sse2 pic32_so
        PIC32_COPY $pw_m8tom1, 16, 0
        %define pw_m8tom1 (rsp + pic32_sb_ff_pred16x16_plane_rv40_8_sse2 + 0 + stack_offset - pic32_so_ff_pred16x16_plane_rv40_8_sse2 + pic32_depth * gprsize)
        PIC32_COPY $pw_1to8, 16, 16
        %define pw_1to8 (rsp + pic32_sb_ff_pred16x16_plane_rv40_8_sse2 + 16 + stack_offset - pic32_so_ff_pred16x16_plane_rv40_8_sse2 + pic32_depth * gprsize)
        PIC32_COPY $pw_0to7, 16, 32
        %define pw_0to7 (rsp + pic32_sb_ff_pred16x16_plane_rv40_8_sse2 + 32 + stack_offset - pic32_so_ff_pred16x16_plane_rv40_8_sse2 + pic32_depth * gprsize)
    %else
        %undef pw_m8tom1
        %undef pic32_on_pw_m8tom1
        %undef pw_1to8
        %undef pic32_on_pw_1to8
        %undef pw_0to7
        %undef pic32_on_pw_0to7
        %undef pic32_sb_ff_pred16x16_plane_rv40_8_sse2
        %undef pic32_so_ff_pred16x16_plane_rv40_8_sse2
    %endif
%endmacro

%define pic32_stksize_ff_pred16x16_plane_svq3_8_sse2 48
%macro pic32_stk_ff_pred16x16_plane_svq3_8_sse2 1
    %if %1
        %assign pic32_sb_ff_pred16x16_plane_svq3_8_sse2 pic32_stk_base
        %assign pic32_so_ff_pred16x16_plane_svq3_8_sse2 pic32_so
        PIC32_COPY $pw_m8tom1, 16, 0
        %define pw_m8tom1 (rsp + pic32_sb_ff_pred16x16_plane_svq3_8_sse2 + 0 + stack_offset - pic32_so_ff_pred16x16_plane_svq3_8_sse2 + pic32_depth * gprsize)
        PIC32_COPY $pw_1to8, 16, 16
        %define pw_1to8 (rsp + pic32_sb_ff_pred16x16_plane_svq3_8_sse2 + 16 + stack_offset - pic32_so_ff_pred16x16_plane_svq3_8_sse2 + pic32_depth * gprsize)
        PIC32_COPY $pw_0to7, 16, 32
        %define pw_0to7 (rsp + pic32_sb_ff_pred16x16_plane_svq3_8_sse2 + 32 + stack_offset - pic32_so_ff_pred16x16_plane_svq3_8_sse2 + pic32_depth * gprsize)
    %else
        %undef pw_m8tom1
        %undef pic32_on_pw_m8tom1
        %undef pw_1to8
        %undef pic32_on_pw_1to8
        %undef pw_0to7
        %undef pic32_on_pw_0to7
        %undef pic32_sb_ff_pred16x16_plane_svq3_8_sse2
        %undef pic32_so_ff_pred16x16_plane_svq3_8_sse2
    %endif
%endmacro

%define pic32_stksize_ff_pred16x16_plane_h264_8_ssse3 32
%macro pic32_stk_ff_pred16x16_plane_h264_8_ssse3 1
    %if %1
        %assign pic32_sb_ff_pred16x16_plane_h264_8_ssse3 pic32_stk_base
        %assign pic32_so_ff_pred16x16_plane_h264_8_ssse3 pic32_so
        PIC32_COPY $plane_shuf, 16, 0
        %define plane_shuf (rsp + pic32_sb_ff_pred16x16_plane_h264_8_ssse3 + 0 + stack_offset - pic32_so_ff_pred16x16_plane_h264_8_ssse3 + pic32_depth * gprsize)
        PIC32_COPY $pw_0to7, 16, 16
        %define pw_0to7 (rsp + pic32_sb_ff_pred16x16_plane_h264_8_ssse3 + 16 + stack_offset - pic32_so_ff_pred16x16_plane_h264_8_ssse3 + pic32_depth * gprsize)
    %else
        %undef plane_shuf
        %undef pic32_on_plane_shuf
        %undef pw_0to7
        %undef pic32_on_pw_0to7
        %undef pic32_sb_ff_pred16x16_plane_h264_8_ssse3
        %undef pic32_so_ff_pred16x16_plane_h264_8_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_pred16x16_plane_rv40_8_ssse3 32
%macro pic32_stk_ff_pred16x16_plane_rv40_8_ssse3 1
    %if %1
        %assign pic32_sb_ff_pred16x16_plane_rv40_8_ssse3 pic32_stk_base
        %assign pic32_so_ff_pred16x16_plane_rv40_8_ssse3 pic32_so
        PIC32_COPY $plane_shuf, 16, 0
        %define plane_shuf (rsp + pic32_sb_ff_pred16x16_plane_rv40_8_ssse3 + 0 + stack_offset - pic32_so_ff_pred16x16_plane_rv40_8_ssse3 + pic32_depth * gprsize)
        PIC32_COPY $pw_0to7, 16, 16
        %define pw_0to7 (rsp + pic32_sb_ff_pred16x16_plane_rv40_8_ssse3 + 16 + stack_offset - pic32_so_ff_pred16x16_plane_rv40_8_ssse3 + pic32_depth * gprsize)
    %else
        %undef plane_shuf
        %undef pic32_on_plane_shuf
        %undef pw_0to7
        %undef pic32_on_pw_0to7
        %undef pic32_sb_ff_pred16x16_plane_rv40_8_ssse3
        %undef pic32_so_ff_pred16x16_plane_rv40_8_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_pred16x16_plane_svq3_8_ssse3 32
%macro pic32_stk_ff_pred16x16_plane_svq3_8_ssse3 1
    %if %1
        %assign pic32_sb_ff_pred16x16_plane_svq3_8_ssse3 pic32_stk_base
        %assign pic32_so_ff_pred16x16_plane_svq3_8_ssse3 pic32_so
        PIC32_COPY $plane_shuf, 16, 0
        %define plane_shuf (rsp + pic32_sb_ff_pred16x16_plane_svq3_8_ssse3 + 0 + stack_offset - pic32_so_ff_pred16x16_plane_svq3_8_ssse3 + pic32_depth * gprsize)
        PIC32_COPY $pw_0to7, 16, 16
        %define pw_0to7 (rsp + pic32_sb_ff_pred16x16_plane_svq3_8_ssse3 + 16 + stack_offset - pic32_so_ff_pred16x16_plane_svq3_8_ssse3 + pic32_depth * gprsize)
    %else
        %undef plane_shuf
        %undef pic32_on_plane_shuf
        %undef pw_0to7
        %undef pic32_on_pw_0to7
        %undef pic32_sb_ff_pred16x16_plane_svq3_8_ssse3
        %undef pic32_so_ff_pred16x16_plane_svq3_8_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_pred8x8_plane_8_sse2 32
%macro pic32_stk_ff_pred8x8_plane_8_sse2 1
    %if %1
        %assign pic32_sb_ff_pred8x8_plane_8_sse2 pic32_stk_base
        %assign pic32_so_ff_pred8x8_plane_8_sse2 pic32_so
        PIC32_COPY $pw_m4to4, 16, 0
        %define pw_m4to4 (rsp + pic32_sb_ff_pred8x8_plane_8_sse2 + 0 + stack_offset - pic32_so_ff_pred8x8_plane_8_sse2 + pic32_depth * gprsize)
        PIC32_COPY $pw_0to7, 16, 16
        %define pw_0to7 (rsp + pic32_sb_ff_pred8x8_plane_8_sse2 + 16 + stack_offset - pic32_so_ff_pred8x8_plane_8_sse2 + pic32_depth * gprsize)
    %else
        %undef pw_m4to4
        %undef pic32_on_pw_m4to4
        %undef pw_0to7
        %undef pic32_on_pw_0to7
        %undef pic32_sb_ff_pred8x8_plane_8_sse2
        %undef pic32_so_ff_pred8x8_plane_8_sse2
    %endif
%endmacro

%define pic32_stksize_ff_pred8x8_plane_8_ssse3 32
%macro pic32_stk_ff_pred8x8_plane_8_ssse3 1
    %if %1
        %assign pic32_sb_ff_pred8x8_plane_8_ssse3 pic32_stk_base
        %assign pic32_so_ff_pred8x8_plane_8_ssse3 pic32_so
        PIC32_COPY $plane8_shuf, 16, 0
        %define plane8_shuf (rsp + pic32_sb_ff_pred8x8_plane_8_ssse3 + 0 + stack_offset - pic32_so_ff_pred8x8_plane_8_ssse3 + pic32_depth * gprsize)
        PIC32_COPY $pw_0to7, 16, 16
        %define pw_0to7 (rsp + pic32_sb_ff_pred8x8_plane_8_ssse3 + 16 + stack_offset - pic32_so_ff_pred8x8_plane_8_ssse3 + pic32_depth * gprsize)
    %else
        %undef plane8_shuf
        %undef pic32_on_plane8_shuf
        %undef pw_0to7
        %undef pic32_on_pw_0to7
        %undef pic32_sb_ff_pred8x8_plane_8_ssse3
        %undef pic32_so_ff_pred8x8_plane_8_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_pred8x8_plane_10_sse2 128
%macro pic32_stk_ff_pred8x8_plane_10_sse2 1
    %if %1
        %assign pic32_sb_ff_pred8x8_plane_10_sse2 pic32_stk_base
        %assign pic32_so_ff_pred8x8_plane_10_sse2 pic32_so
        PIC32_COPY $pw_m32101234, 16, 0
        %define pw_m32101234 (rsp + pic32_sb_ff_pred8x8_plane_10_sse2 + 0 + stack_offset - pic32_so_ff_pred8x8_plane_10_sse2 + pic32_depth * gprsize)
        PIC32_COPY $pd_17, 16, 16
        %define pd_17 (rsp + pic32_sb_ff_pred8x8_plane_10_sse2 + 16 + stack_offset - pic32_so_ff_pred8x8_plane_10_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pd_16, 32, 32
        %define pd_16 (rsp + pic32_sb_ff_pred8x8_plane_10_sse2 + 32 + stack_offset - pic32_so_ff_pred8x8_plane_10_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_1023, 32, 64
        %define pw_1023 (rsp + pic32_sb_ff_pred8x8_plane_10_sse2 + 64 + stack_offset - pic32_so_ff_pred8x8_plane_10_sse2 + pic32_depth * gprsize)
        PIC32_COPY $pw_m3, 16, 96
        %define pw_m3 (rsp + pic32_sb_ff_pred8x8_plane_10_sse2 + 96 + stack_offset - pic32_so_ff_pred8x8_plane_10_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_16, 16, 112
        %define pw_16 (rsp + pic32_sb_ff_pred8x8_plane_10_sse2 + 112 + stack_offset - pic32_so_ff_pred8x8_plane_10_sse2 + pic32_depth * gprsize)
    %else
        %undef pw_m32101234
        %undef pic32_on_pw_m32101234
        %undef pd_17
        %undef pic32_on_pd_17
        %define pd_16 (pic32_reg + ff_pd_16 - hxffmpeg_pic32_anchor)
        %define pw_1023 (pic32_reg + ff_pw_1023 - hxffmpeg_pic32_anchor)
        %undef pw_m3
        %undef pic32_on_pw_m3
        %define pw_16 (pic32_reg + ff_pw_16 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_pred8x8_plane_10_sse2
        %undef pic32_so_ff_pred8x8_plane_10_sse2
    %endif
%endmacro

%define pic32_stksize_ff_h264_biweight_16_10_sse2 48
%macro pic32_stk_ff_h264_biweight_16_10_sse2 1
    %if %1
        %assign pic32_sb_ff_h264_biweight_16_10_sse2 pic32_stk_base
        %assign pic32_so_ff_h264_biweight_16_10_sse2 pic32_so
        PIC32_COPY $sq_1, 16, 0
        %define sq_1 (rsp + pic32_sb_ff_h264_biweight_16_10_sse2 + 0 + stack_offset - pic32_so_ff_h264_biweight_16_10_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_1023, 32, 16
        %define pw_1023 (rsp + pic32_sb_ff_h264_biweight_16_10_sse2 + 16 + stack_offset - pic32_so_ff_h264_biweight_16_10_sse2 + pic32_depth * gprsize)
    %else
        %undef sq_1
        %undef pic32_on_sq_1
        %define pw_1023 (pic32_reg + ff_pw_1023 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_h264_biweight_16_10_sse2
        %undef pic32_so_ff_h264_biweight_16_10_sse2
    %endif
%endmacro

%define pic32_stksize_ff_h264_biweight_16_10_sse4 48
%macro pic32_stk_ff_h264_biweight_16_10_sse4 1
    %if %1
        %assign pic32_sb_ff_h264_biweight_16_10_sse4 pic32_stk_base
        %assign pic32_so_ff_h264_biweight_16_10_sse4 pic32_so
        PIC32_COPY $sq_1, 16, 0
        %define sq_1 (rsp + pic32_sb_ff_h264_biweight_16_10_sse4 + 0 + stack_offset - pic32_so_ff_h264_biweight_16_10_sse4 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_1023, 32, 16
        %define pw_1023 (rsp + pic32_sb_ff_h264_biweight_16_10_sse4 + 16 + stack_offset - pic32_so_ff_h264_biweight_16_10_sse4 + pic32_depth * gprsize)
    %else
        %undef sq_1
        %undef pic32_on_sq_1
        %define pw_1023 (pic32_reg + ff_pw_1023 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_h264_biweight_16_10_sse4
        %undef pic32_so_ff_h264_biweight_16_10_sse4
    %endif
%endmacro

%define pic32_stksize_ff_h264_biweight_8_10_sse2 48
%macro pic32_stk_ff_h264_biweight_8_10_sse2 1
    %if %1
        %assign pic32_sb_ff_h264_biweight_8_10_sse2 pic32_stk_base
        %assign pic32_so_ff_h264_biweight_8_10_sse2 pic32_so
        PIC32_COPY $sq_1, 16, 0
        %define sq_1 (rsp + pic32_sb_ff_h264_biweight_8_10_sse2 + 0 + stack_offset - pic32_so_ff_h264_biweight_8_10_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_1023, 32, 16
        %define pw_1023 (rsp + pic32_sb_ff_h264_biweight_8_10_sse2 + 16 + stack_offset - pic32_so_ff_h264_biweight_8_10_sse2 + pic32_depth * gprsize)
    %else
        %undef sq_1
        %undef pic32_on_sq_1
        %define pw_1023 (pic32_reg + ff_pw_1023 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_h264_biweight_8_10_sse2
        %undef pic32_so_ff_h264_biweight_8_10_sse2
    %endif
%endmacro

%define pic32_stksize_ff_h264_biweight_8_10_sse4 48
%macro pic32_stk_ff_h264_biweight_8_10_sse4 1
    %if %1
        %assign pic32_sb_ff_h264_biweight_8_10_sse4 pic32_stk_base
        %assign pic32_so_ff_h264_biweight_8_10_sse4 pic32_so
        PIC32_COPY $sq_1, 16, 0
        %define sq_1 (rsp + pic32_sb_ff_h264_biweight_8_10_sse4 + 0 + stack_offset - pic32_so_ff_h264_biweight_8_10_sse4 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_1023, 32, 16
        %define pw_1023 (rsp + pic32_sb_ff_h264_biweight_8_10_sse4 + 16 + stack_offset - pic32_so_ff_h264_biweight_8_10_sse4 + pic32_depth * gprsize)
    %else
        %undef sq_1
        %undef pic32_on_sq_1
        %define pw_1023 (pic32_reg + ff_pw_1023 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_h264_biweight_8_10_sse4
        %undef pic32_so_ff_h264_biweight_8_10_sse4
    %endif
%endmacro

%define pic32_stksize_ff_h264_biweight_4_10_sse2 48
%macro pic32_stk_ff_h264_biweight_4_10_sse2 1
    %if %1
        %assign pic32_sb_ff_h264_biweight_4_10_sse2 pic32_stk_base
        %assign pic32_so_ff_h264_biweight_4_10_sse2 pic32_so
        PIC32_COPY $sq_1, 16, 0
        %define sq_1 (rsp + pic32_sb_ff_h264_biweight_4_10_sse2 + 0 + stack_offset - pic32_so_ff_h264_biweight_4_10_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_1023, 32, 16
        %define pw_1023 (rsp + pic32_sb_ff_h264_biweight_4_10_sse2 + 16 + stack_offset - pic32_so_ff_h264_biweight_4_10_sse2 + pic32_depth * gprsize)
    %else
        %undef sq_1
        %undef pic32_on_sq_1
        %define pw_1023 (pic32_reg + ff_pw_1023 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_h264_biweight_4_10_sse2
        %undef pic32_so_ff_h264_biweight_4_10_sse2
    %endif
%endmacro

%define pic32_stksize_ff_h264_biweight_4_10_sse4 48
%macro pic32_stk_ff_h264_biweight_4_10_sse4 1
    %if %1
        %assign pic32_sb_ff_h264_biweight_4_10_sse4 pic32_stk_base
        %assign pic32_so_ff_h264_biweight_4_10_sse4 pic32_so
        PIC32_COPY $sq_1, 16, 0
        %define sq_1 (rsp + pic32_sb_ff_h264_biweight_4_10_sse4 + 0 + stack_offset - pic32_so_ff_h264_biweight_4_10_sse4 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_1023, 32, 16
        %define pw_1023 (rsp + pic32_sb_ff_h264_biweight_4_10_sse4 + 16 + stack_offset - pic32_so_ff_h264_biweight_4_10_sse4 + pic32_depth * gprsize)
    %else
        %undef sq_1
        %undef pic32_on_sq_1
        %define pw_1023 (pic32_reg + ff_pw_1023 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_h264_biweight_4_10_sse4
        %undef pic32_so_ff_h264_biweight_4_10_sse4
    %endif
%endmacro

%define pic32_stksize_ff_hevc_sao_band_filter_16_10_avx2 32
%macro pic32_stk_ff_hevc_sao_band_filter_16_10_avx2 1
    %if %1
        %assign pic32_sb_ff_hevc_sao_band_filter_16_10_avx2 pic32_stk_base
        %assign pic32_so_ff_hevc_sao_band_filter_16_10_avx2 pic32_so
        PIC32_COPY $pw_mask10, 32, 0
        %define pw_mask10 (rsp + pic32_sb_ff_hevc_sao_band_filter_16_10_avx2 + 0 + stack_offset - pic32_so_ff_hevc_sao_band_filter_16_10_avx2 + pic32_depth * gprsize)
    %else
        %undef pw_mask10
        %undef pic32_on_pw_mask10
        %undef pic32_sb_ff_hevc_sao_band_filter_16_10_avx2
        %undef pic32_so_ff_hevc_sao_band_filter_16_10_avx2
    %endif
%endmacro

%define pic32_stksize_ff_hevc_sao_band_filter_32_10_avx2 32
%macro pic32_stk_ff_hevc_sao_band_filter_32_10_avx2 1
    %if %1
        %assign pic32_sb_ff_hevc_sao_band_filter_32_10_avx2 pic32_stk_base
        %assign pic32_so_ff_hevc_sao_band_filter_32_10_avx2 pic32_so
        PIC32_COPY $pw_mask10, 32, 0
        %define pw_mask10 (rsp + pic32_sb_ff_hevc_sao_band_filter_32_10_avx2 + 0 + stack_offset - pic32_so_ff_hevc_sao_band_filter_32_10_avx2 + pic32_depth * gprsize)
    %else
        %undef pw_mask10
        %undef pic32_on_pw_mask10
        %undef pic32_sb_ff_hevc_sao_band_filter_32_10_avx2
        %undef pic32_so_ff_hevc_sao_band_filter_32_10_avx2
    %endif
%endmacro

%define pic32_stksize_ff_hevc_sao_band_filter_48_10_avx2 32
%macro pic32_stk_ff_hevc_sao_band_filter_48_10_avx2 1
    %if %1
        %assign pic32_sb_ff_hevc_sao_band_filter_48_10_avx2 pic32_stk_base
        %assign pic32_so_ff_hevc_sao_band_filter_48_10_avx2 pic32_so
        PIC32_COPY $pw_mask10, 32, 0
        %define pw_mask10 (rsp + pic32_sb_ff_hevc_sao_band_filter_48_10_avx2 + 0 + stack_offset - pic32_so_ff_hevc_sao_band_filter_48_10_avx2 + pic32_depth * gprsize)
    %else
        %undef pw_mask10
        %undef pic32_on_pw_mask10
        %undef pic32_sb_ff_hevc_sao_band_filter_48_10_avx2
        %undef pic32_so_ff_hevc_sao_band_filter_48_10_avx2
    %endif
%endmacro

%define pic32_stksize_ff_hevc_sao_band_filter_64_10_avx2 32
%macro pic32_stk_ff_hevc_sao_band_filter_64_10_avx2 1
    %if %1
        %assign pic32_sb_ff_hevc_sao_band_filter_64_10_avx2 pic32_stk_base
        %assign pic32_so_ff_hevc_sao_band_filter_64_10_avx2 pic32_so
        PIC32_COPY $pw_mask10, 32, 0
        %define pw_mask10 (rsp + pic32_sb_ff_hevc_sao_band_filter_64_10_avx2 + 0 + stack_offset - pic32_so_ff_hevc_sao_band_filter_64_10_avx2 + pic32_depth * gprsize)
    %else
        %undef pw_mask10
        %undef pic32_on_pw_mask10
        %undef pic32_sb_ff_hevc_sao_band_filter_64_10_avx2
        %undef pic32_so_ff_hevc_sao_band_filter_64_10_avx2
    %endif
%endmacro

%define pic32_stksize_ff_hevc_sao_band_filter_16_12_avx2 32
%macro pic32_stk_ff_hevc_sao_band_filter_16_12_avx2 1
    %if %1
        %assign pic32_sb_ff_hevc_sao_band_filter_16_12_avx2 pic32_stk_base
        %assign pic32_so_ff_hevc_sao_band_filter_16_12_avx2 pic32_so
        PIC32_COPY $pw_mask12, 32, 0
        %define pw_mask12 (rsp + pic32_sb_ff_hevc_sao_band_filter_16_12_avx2 + 0 + stack_offset - pic32_so_ff_hevc_sao_band_filter_16_12_avx2 + pic32_depth * gprsize)
    %else
        %undef pw_mask12
        %undef pic32_on_pw_mask12
        %undef pic32_sb_ff_hevc_sao_band_filter_16_12_avx2
        %undef pic32_so_ff_hevc_sao_band_filter_16_12_avx2
    %endif
%endmacro

%define pic32_stksize_ff_hevc_sao_band_filter_32_12_avx2 32
%macro pic32_stk_ff_hevc_sao_band_filter_32_12_avx2 1
    %if %1
        %assign pic32_sb_ff_hevc_sao_band_filter_32_12_avx2 pic32_stk_base
        %assign pic32_so_ff_hevc_sao_band_filter_32_12_avx2 pic32_so
        PIC32_COPY $pw_mask12, 32, 0
        %define pw_mask12 (rsp + pic32_sb_ff_hevc_sao_band_filter_32_12_avx2 + 0 + stack_offset - pic32_so_ff_hevc_sao_band_filter_32_12_avx2 + pic32_depth * gprsize)
    %else
        %undef pw_mask12
        %undef pic32_on_pw_mask12
        %undef pic32_sb_ff_hevc_sao_band_filter_32_12_avx2
        %undef pic32_so_ff_hevc_sao_band_filter_32_12_avx2
    %endif
%endmacro

%define pic32_stksize_ff_hevc_sao_band_filter_48_12_avx2 32
%macro pic32_stk_ff_hevc_sao_band_filter_48_12_avx2 1
    %if %1
        %assign pic32_sb_ff_hevc_sao_band_filter_48_12_avx2 pic32_stk_base
        %assign pic32_so_ff_hevc_sao_band_filter_48_12_avx2 pic32_so
        PIC32_COPY $pw_mask12, 32, 0
        %define pw_mask12 (rsp + pic32_sb_ff_hevc_sao_band_filter_48_12_avx2 + 0 + stack_offset - pic32_so_ff_hevc_sao_band_filter_48_12_avx2 + pic32_depth * gprsize)
    %else
        %undef pw_mask12
        %undef pic32_on_pw_mask12
        %undef pic32_sb_ff_hevc_sao_band_filter_48_12_avx2
        %undef pic32_so_ff_hevc_sao_band_filter_48_12_avx2
    %endif
%endmacro

%define pic32_stksize_ff_hevc_sao_band_filter_64_12_avx2 32
%macro pic32_stk_ff_hevc_sao_band_filter_64_12_avx2 1
    %if %1
        %assign pic32_sb_ff_hevc_sao_band_filter_64_12_avx2 pic32_stk_base
        %assign pic32_so_ff_hevc_sao_band_filter_64_12_avx2 pic32_so
        PIC32_COPY $pw_mask12, 32, 0
        %define pw_mask12 (rsp + pic32_sb_ff_hevc_sao_band_filter_64_12_avx2 + 0 + stack_offset - pic32_so_ff_hevc_sao_band_filter_64_12_avx2 + pic32_depth * gprsize)
    %else
        %undef pw_mask12
        %undef pic32_on_pw_mask12
        %undef pic32_sb_ff_hevc_sao_band_filter_64_12_avx2
        %undef pic32_so_ff_hevc_sao_band_filter_64_12_avx2
    %endif
%endmacro

%define pic32_stksize_ff_hevc_sao_edge_filter_16_10_avx2 176
%macro pic32_stk_ff_hevc_sao_edge_filter_16_10_avx2 1
    %if %1
        %assign pic32_sb_ff_hevc_sao_edge_filter_16_10_avx2 pic32_stk_base
        %assign pic32_so_ff_hevc_sao_edge_filter_16_10_avx2 pic32_so
        PIC32_COPY $pb_eo, 16, 0
        %define pb_eo (rsp + pic32_sb_ff_hevc_sao_edge_filter_16_10_avx2 + 0 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_16_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_m2, 32, 16
        %define pw_m2 (rsp + pic32_sb_ff_hevc_sao_edge_filter_16_10_avx2 + 16 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_16_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_m1, 32, 48
        %define pw_m1 (rsp + pic32_sb_ff_hevc_sao_edge_filter_16_10_avx2 + 48 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_16_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_1, 32, 80
        %define pw_1 (rsp + pic32_sb_ff_hevc_sao_edge_filter_16_10_avx2 + 80 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_16_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_2, 32, 112
        %define pw_2 (rsp + pic32_sb_ff_hevc_sao_edge_filter_16_10_avx2 + 112 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_16_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_mask10, 32, 144
        %define pw_mask10 (rsp + pic32_sb_ff_hevc_sao_edge_filter_16_10_avx2 + 144 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_16_10_avx2 + pic32_depth * gprsize)
    %else
        %undef pb_eo
        %undef pic32_on_pb_eo
        %undef pw_m2
        %undef pic32_on_pw_m2
        %define pw_m1 (pic32_reg + ff_pw_m1 - hxffmpeg_pic32_anchor)
        %define pw_1 (pic32_reg + ff_pw_1 - hxffmpeg_pic32_anchor)
        %define pw_2 (pic32_reg + ff_pw_2 - hxffmpeg_pic32_anchor)
        %undef pw_mask10
        %undef pic32_on_pw_mask10
        %undef pic32_sb_ff_hevc_sao_edge_filter_16_10_avx2
        %undef pic32_so_ff_hevc_sao_edge_filter_16_10_avx2
    %endif
%endmacro

%define pic32_stksize_ff_hevc_sao_edge_filter_32_10_avx2 176
%macro pic32_stk_ff_hevc_sao_edge_filter_32_10_avx2 1
    %if %1
        %assign pic32_sb_ff_hevc_sao_edge_filter_32_10_avx2 pic32_stk_base
        %assign pic32_so_ff_hevc_sao_edge_filter_32_10_avx2 pic32_so
        PIC32_COPY $pb_eo, 16, 0
        %define pb_eo (rsp + pic32_sb_ff_hevc_sao_edge_filter_32_10_avx2 + 0 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_32_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_m2, 32, 16
        %define pw_m2 (rsp + pic32_sb_ff_hevc_sao_edge_filter_32_10_avx2 + 16 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_32_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_m1, 32, 48
        %define pw_m1 (rsp + pic32_sb_ff_hevc_sao_edge_filter_32_10_avx2 + 48 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_32_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_1, 32, 80
        %define pw_1 (rsp + pic32_sb_ff_hevc_sao_edge_filter_32_10_avx2 + 80 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_32_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_2, 32, 112
        %define pw_2 (rsp + pic32_sb_ff_hevc_sao_edge_filter_32_10_avx2 + 112 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_32_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_mask10, 32, 144
        %define pw_mask10 (rsp + pic32_sb_ff_hevc_sao_edge_filter_32_10_avx2 + 144 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_32_10_avx2 + pic32_depth * gprsize)
    %else
        %undef pb_eo
        %undef pic32_on_pb_eo
        %undef pw_m2
        %undef pic32_on_pw_m2
        %define pw_m1 (pic32_reg + ff_pw_m1 - hxffmpeg_pic32_anchor)
        %define pw_1 (pic32_reg + ff_pw_1 - hxffmpeg_pic32_anchor)
        %define pw_2 (pic32_reg + ff_pw_2 - hxffmpeg_pic32_anchor)
        %undef pw_mask10
        %undef pic32_on_pw_mask10
        %undef pic32_sb_ff_hevc_sao_edge_filter_32_10_avx2
        %undef pic32_so_ff_hevc_sao_edge_filter_32_10_avx2
    %endif
%endmacro

%define pic32_stksize_ff_hevc_sao_edge_filter_48_10_avx2 176
%macro pic32_stk_ff_hevc_sao_edge_filter_48_10_avx2 1
    %if %1
        %assign pic32_sb_ff_hevc_sao_edge_filter_48_10_avx2 pic32_stk_base
        %assign pic32_so_ff_hevc_sao_edge_filter_48_10_avx2 pic32_so
        PIC32_COPY $pb_eo, 16, 0
        %define pb_eo (rsp + pic32_sb_ff_hevc_sao_edge_filter_48_10_avx2 + 0 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_48_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_m2, 32, 16
        %define pw_m2 (rsp + pic32_sb_ff_hevc_sao_edge_filter_48_10_avx2 + 16 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_48_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_m1, 32, 48
        %define pw_m1 (rsp + pic32_sb_ff_hevc_sao_edge_filter_48_10_avx2 + 48 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_48_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_1, 32, 80
        %define pw_1 (rsp + pic32_sb_ff_hevc_sao_edge_filter_48_10_avx2 + 80 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_48_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_2, 32, 112
        %define pw_2 (rsp + pic32_sb_ff_hevc_sao_edge_filter_48_10_avx2 + 112 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_48_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_mask10, 32, 144
        %define pw_mask10 (rsp + pic32_sb_ff_hevc_sao_edge_filter_48_10_avx2 + 144 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_48_10_avx2 + pic32_depth * gprsize)
    %else
        %undef pb_eo
        %undef pic32_on_pb_eo
        %undef pw_m2
        %undef pic32_on_pw_m2
        %define pw_m1 (pic32_reg + ff_pw_m1 - hxffmpeg_pic32_anchor)
        %define pw_1 (pic32_reg + ff_pw_1 - hxffmpeg_pic32_anchor)
        %define pw_2 (pic32_reg + ff_pw_2 - hxffmpeg_pic32_anchor)
        %undef pw_mask10
        %undef pic32_on_pw_mask10
        %undef pic32_sb_ff_hevc_sao_edge_filter_48_10_avx2
        %undef pic32_so_ff_hevc_sao_edge_filter_48_10_avx2
    %endif
%endmacro

%define pic32_stksize_ff_hevc_sao_edge_filter_64_10_avx2 176
%macro pic32_stk_ff_hevc_sao_edge_filter_64_10_avx2 1
    %if %1
        %assign pic32_sb_ff_hevc_sao_edge_filter_64_10_avx2 pic32_stk_base
        %assign pic32_so_ff_hevc_sao_edge_filter_64_10_avx2 pic32_so
        PIC32_COPY $pb_eo, 16, 0
        %define pb_eo (rsp + pic32_sb_ff_hevc_sao_edge_filter_64_10_avx2 + 0 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_64_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_m2, 32, 16
        %define pw_m2 (rsp + pic32_sb_ff_hevc_sao_edge_filter_64_10_avx2 + 16 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_64_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_m1, 32, 48
        %define pw_m1 (rsp + pic32_sb_ff_hevc_sao_edge_filter_64_10_avx2 + 48 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_64_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_1, 32, 80
        %define pw_1 (rsp + pic32_sb_ff_hevc_sao_edge_filter_64_10_avx2 + 80 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_64_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_2, 32, 112
        %define pw_2 (rsp + pic32_sb_ff_hevc_sao_edge_filter_64_10_avx2 + 112 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_64_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_mask10, 32, 144
        %define pw_mask10 (rsp + pic32_sb_ff_hevc_sao_edge_filter_64_10_avx2 + 144 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_64_10_avx2 + pic32_depth * gprsize)
    %else
        %undef pb_eo
        %undef pic32_on_pb_eo
        %undef pw_m2
        %undef pic32_on_pw_m2
        %define pw_m1 (pic32_reg + ff_pw_m1 - hxffmpeg_pic32_anchor)
        %define pw_1 (pic32_reg + ff_pw_1 - hxffmpeg_pic32_anchor)
        %define pw_2 (pic32_reg + ff_pw_2 - hxffmpeg_pic32_anchor)
        %undef pw_mask10
        %undef pic32_on_pw_mask10
        %undef pic32_sb_ff_hevc_sao_edge_filter_64_10_avx2
        %undef pic32_so_ff_hevc_sao_edge_filter_64_10_avx2
    %endif
%endmacro

%define pic32_stksize_ff_hevc_sao_edge_filter_16_12_avx2 176
%macro pic32_stk_ff_hevc_sao_edge_filter_16_12_avx2 1
    %if %1
        %assign pic32_sb_ff_hevc_sao_edge_filter_16_12_avx2 pic32_stk_base
        %assign pic32_so_ff_hevc_sao_edge_filter_16_12_avx2 pic32_so
        PIC32_COPY $pb_eo, 16, 0
        %define pb_eo (rsp + pic32_sb_ff_hevc_sao_edge_filter_16_12_avx2 + 0 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_16_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_m2, 32, 16
        %define pw_m2 (rsp + pic32_sb_ff_hevc_sao_edge_filter_16_12_avx2 + 16 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_16_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_m1, 32, 48
        %define pw_m1 (rsp + pic32_sb_ff_hevc_sao_edge_filter_16_12_avx2 + 48 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_16_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_1, 32, 80
        %define pw_1 (rsp + pic32_sb_ff_hevc_sao_edge_filter_16_12_avx2 + 80 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_16_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_2, 32, 112
        %define pw_2 (rsp + pic32_sb_ff_hevc_sao_edge_filter_16_12_avx2 + 112 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_16_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_mask12, 32, 144
        %define pw_mask12 (rsp + pic32_sb_ff_hevc_sao_edge_filter_16_12_avx2 + 144 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_16_12_avx2 + pic32_depth * gprsize)
    %else
        %undef pb_eo
        %undef pic32_on_pb_eo
        %undef pw_m2
        %undef pic32_on_pw_m2
        %define pw_m1 (pic32_reg + ff_pw_m1 - hxffmpeg_pic32_anchor)
        %define pw_1 (pic32_reg + ff_pw_1 - hxffmpeg_pic32_anchor)
        %define pw_2 (pic32_reg + ff_pw_2 - hxffmpeg_pic32_anchor)
        %undef pw_mask12
        %undef pic32_on_pw_mask12
        %undef pic32_sb_ff_hevc_sao_edge_filter_16_12_avx2
        %undef pic32_so_ff_hevc_sao_edge_filter_16_12_avx2
    %endif
%endmacro

%define pic32_stksize_ff_hevc_sao_edge_filter_32_12_avx2 176
%macro pic32_stk_ff_hevc_sao_edge_filter_32_12_avx2 1
    %if %1
        %assign pic32_sb_ff_hevc_sao_edge_filter_32_12_avx2 pic32_stk_base
        %assign pic32_so_ff_hevc_sao_edge_filter_32_12_avx2 pic32_so
        PIC32_COPY $pb_eo, 16, 0
        %define pb_eo (rsp + pic32_sb_ff_hevc_sao_edge_filter_32_12_avx2 + 0 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_32_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_m2, 32, 16
        %define pw_m2 (rsp + pic32_sb_ff_hevc_sao_edge_filter_32_12_avx2 + 16 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_32_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_m1, 32, 48
        %define pw_m1 (rsp + pic32_sb_ff_hevc_sao_edge_filter_32_12_avx2 + 48 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_32_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_1, 32, 80
        %define pw_1 (rsp + pic32_sb_ff_hevc_sao_edge_filter_32_12_avx2 + 80 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_32_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_2, 32, 112
        %define pw_2 (rsp + pic32_sb_ff_hevc_sao_edge_filter_32_12_avx2 + 112 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_32_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_mask12, 32, 144
        %define pw_mask12 (rsp + pic32_sb_ff_hevc_sao_edge_filter_32_12_avx2 + 144 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_32_12_avx2 + pic32_depth * gprsize)
    %else
        %undef pb_eo
        %undef pic32_on_pb_eo
        %undef pw_m2
        %undef pic32_on_pw_m2
        %define pw_m1 (pic32_reg + ff_pw_m1 - hxffmpeg_pic32_anchor)
        %define pw_1 (pic32_reg + ff_pw_1 - hxffmpeg_pic32_anchor)
        %define pw_2 (pic32_reg + ff_pw_2 - hxffmpeg_pic32_anchor)
        %undef pw_mask12
        %undef pic32_on_pw_mask12
        %undef pic32_sb_ff_hevc_sao_edge_filter_32_12_avx2
        %undef pic32_so_ff_hevc_sao_edge_filter_32_12_avx2
    %endif
%endmacro

%define pic32_stksize_ff_hevc_sao_edge_filter_48_12_avx2 176
%macro pic32_stk_ff_hevc_sao_edge_filter_48_12_avx2 1
    %if %1
        %assign pic32_sb_ff_hevc_sao_edge_filter_48_12_avx2 pic32_stk_base
        %assign pic32_so_ff_hevc_sao_edge_filter_48_12_avx2 pic32_so
        PIC32_COPY $pb_eo, 16, 0
        %define pb_eo (rsp + pic32_sb_ff_hevc_sao_edge_filter_48_12_avx2 + 0 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_48_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_m2, 32, 16
        %define pw_m2 (rsp + pic32_sb_ff_hevc_sao_edge_filter_48_12_avx2 + 16 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_48_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_m1, 32, 48
        %define pw_m1 (rsp + pic32_sb_ff_hevc_sao_edge_filter_48_12_avx2 + 48 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_48_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_1, 32, 80
        %define pw_1 (rsp + pic32_sb_ff_hevc_sao_edge_filter_48_12_avx2 + 80 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_48_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_2, 32, 112
        %define pw_2 (rsp + pic32_sb_ff_hevc_sao_edge_filter_48_12_avx2 + 112 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_48_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_mask12, 32, 144
        %define pw_mask12 (rsp + pic32_sb_ff_hevc_sao_edge_filter_48_12_avx2 + 144 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_48_12_avx2 + pic32_depth * gprsize)
    %else
        %undef pb_eo
        %undef pic32_on_pb_eo
        %undef pw_m2
        %undef pic32_on_pw_m2
        %define pw_m1 (pic32_reg + ff_pw_m1 - hxffmpeg_pic32_anchor)
        %define pw_1 (pic32_reg + ff_pw_1 - hxffmpeg_pic32_anchor)
        %define pw_2 (pic32_reg + ff_pw_2 - hxffmpeg_pic32_anchor)
        %undef pw_mask12
        %undef pic32_on_pw_mask12
        %undef pic32_sb_ff_hevc_sao_edge_filter_48_12_avx2
        %undef pic32_so_ff_hevc_sao_edge_filter_48_12_avx2
    %endif
%endmacro

%define pic32_stksize_ff_hevc_sao_edge_filter_64_12_avx2 176
%macro pic32_stk_ff_hevc_sao_edge_filter_64_12_avx2 1
    %if %1
        %assign pic32_sb_ff_hevc_sao_edge_filter_64_12_avx2 pic32_stk_base
        %assign pic32_so_ff_hevc_sao_edge_filter_64_12_avx2 pic32_so
        PIC32_COPY $pb_eo, 16, 0
        %define pb_eo (rsp + pic32_sb_ff_hevc_sao_edge_filter_64_12_avx2 + 0 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_64_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_m2, 32, 16
        %define pw_m2 (rsp + pic32_sb_ff_hevc_sao_edge_filter_64_12_avx2 + 16 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_64_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_m1, 32, 48
        %define pw_m1 (rsp + pic32_sb_ff_hevc_sao_edge_filter_64_12_avx2 + 48 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_64_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_1, 32, 80
        %define pw_1 (rsp + pic32_sb_ff_hevc_sao_edge_filter_64_12_avx2 + 80 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_64_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_2, 32, 112
        %define pw_2 (rsp + pic32_sb_ff_hevc_sao_edge_filter_64_12_avx2 + 112 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_64_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_mask12, 32, 144
        %define pw_mask12 (rsp + pic32_sb_ff_hevc_sao_edge_filter_64_12_avx2 + 144 + stack_offset - pic32_so_ff_hevc_sao_edge_filter_64_12_avx2 + pic32_depth * gprsize)
    %else
        %undef pb_eo
        %undef pic32_on_pb_eo
        %undef pw_m2
        %undef pic32_on_pw_m2
        %define pw_m1 (pic32_reg + ff_pw_m1 - hxffmpeg_pic32_anchor)
        %define pw_1 (pic32_reg + ff_pw_1 - hxffmpeg_pic32_anchor)
        %define pw_2 (pic32_reg + ff_pw_2 - hxffmpeg_pic32_anchor)
        %undef pw_mask12
        %undef pic32_on_pw_mask12
        %undef pic32_sb_ff_hevc_sao_edge_filter_64_12_avx2
        %undef pic32_so_ff_hevc_sao_edge_filter_64_12_avx2
    %endif
%endmacro

%define pic32_stksize_ff_png_add_paeth_prediction_ssse3 32
%macro pic32_stk_ff_png_add_paeth_prediction_ssse3 1
    %if %1
        %assign pic32_sb_ff_png_add_paeth_prediction_ssse3 pic32_stk_base
        %assign pic32_so_ff_png_add_paeth_prediction_ssse3 pic32_so
        PIC32_COPY ff_pw_255, 32, 0
        %define pw_255 (rsp + pic32_sb_ff_png_add_paeth_prediction_ssse3 + 0 + stack_offset - pic32_so_ff_png_add_paeth_prediction_ssse3 + pic32_depth * gprsize)
    %else
        %define pw_255 (pic32_reg + ff_pw_255 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_png_add_paeth_prediction_ssse3
        %undef pic32_so_ff_png_add_paeth_prediction_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_rv40_weight_func_rnd_8_sse2 16
%macro pic32_stk_ff_rv40_weight_func_rnd_8_sse2 1
    %if %1
        %assign pic32_sb_ff_rv40_weight_func_rnd_8_sse2 pic32_stk_base
        %assign pic32_so_ff_rv40_weight_func_rnd_8_sse2 pic32_so
        PIC32_COPY ff_pw_16, 16, 0
        %define pw_16 (rsp + pic32_sb_ff_rv40_weight_func_rnd_8_sse2 + 0 + stack_offset - pic32_so_ff_rv40_weight_func_rnd_8_sse2 + pic32_depth * gprsize)
    %else
        %define pw_16 (pic32_reg + ff_pw_16 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_rv40_weight_func_rnd_8_sse2
        %undef pic32_so_ff_rv40_weight_func_rnd_8_sse2
    %endif
%endmacro

%define pic32_stksize_ff_rv40_weight_func_rnd_16_sse2 16
%macro pic32_stk_ff_rv40_weight_func_rnd_16_sse2 1
    %if %1
        %assign pic32_sb_ff_rv40_weight_func_rnd_16_sse2 pic32_stk_base
        %assign pic32_so_ff_rv40_weight_func_rnd_16_sse2 pic32_so
        PIC32_COPY ff_pw_16, 16, 0
        %define pw_16 (rsp + pic32_sb_ff_rv40_weight_func_rnd_16_sse2 + 0 + stack_offset - pic32_so_ff_rv40_weight_func_rnd_16_sse2 + pic32_depth * gprsize)
    %else
        %define pw_16 (pic32_reg + ff_pw_16 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_rv40_weight_func_rnd_16_sse2
        %undef pic32_so_ff_rv40_weight_func_rnd_16_sse2
    %endif
%endmacro

%define pic32_stksize_ff_rv40_weight_func_nornd_8_sse2 16
%macro pic32_stk_ff_rv40_weight_func_nornd_8_sse2 1
    %if %1
        %assign pic32_sb_ff_rv40_weight_func_nornd_8_sse2 pic32_stk_base
        %assign pic32_so_ff_rv40_weight_func_nornd_8_sse2 pic32_so
        PIC32_COPY ff_pw_16, 16, 0
        %define pw_16 (rsp + pic32_sb_ff_rv40_weight_func_nornd_8_sse2 + 0 + stack_offset - pic32_so_ff_rv40_weight_func_nornd_8_sse2 + pic32_depth * gprsize)
    %else
        %define pw_16 (pic32_reg + ff_pw_16 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_rv40_weight_func_nornd_8_sse2
        %undef pic32_so_ff_rv40_weight_func_nornd_8_sse2
    %endif
%endmacro

%define pic32_stksize_ff_rv40_weight_func_nornd_16_sse2 16
%macro pic32_stk_ff_rv40_weight_func_nornd_16_sse2 1
    %if %1
        %assign pic32_sb_ff_rv40_weight_func_nornd_16_sse2 pic32_stk_base
        %assign pic32_so_ff_rv40_weight_func_nornd_16_sse2 pic32_so
        PIC32_COPY ff_pw_16, 16, 0
        %define pw_16 (rsp + pic32_sb_ff_rv40_weight_func_nornd_16_sse2 + 0 + stack_offset - pic32_so_ff_rv40_weight_func_nornd_16_sse2 + pic32_depth * gprsize)
    %else
        %define pw_16 (pic32_reg + ff_pw_16 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_rv40_weight_func_nornd_16_sse2
        %undef pic32_so_ff_rv40_weight_func_nornd_16_sse2
    %endif
%endmacro

%define pic32_stksize_ff_rv40_weight_func_rnd_8_ssse3 16
%macro pic32_stk_ff_rv40_weight_func_rnd_8_ssse3 1
    %if %1
        %assign pic32_sb_ff_rv40_weight_func_rnd_8_ssse3 pic32_stk_base
        %assign pic32_so_ff_rv40_weight_func_rnd_8_ssse3 pic32_so
        PIC32_COPY $pw_1024, 16, 0
        %define pw_1024 (rsp + pic32_sb_ff_rv40_weight_func_rnd_8_ssse3 + 0 + stack_offset - pic32_so_ff_rv40_weight_func_rnd_8_ssse3 + pic32_depth * gprsize)
    %else
        %undef pw_1024
        %undef pic32_on_pw_1024
        %undef pic32_sb_ff_rv40_weight_func_rnd_8_ssse3
        %undef pic32_so_ff_rv40_weight_func_rnd_8_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_rv40_weight_func_rnd_16_ssse3 16
%macro pic32_stk_ff_rv40_weight_func_rnd_16_ssse3 1
    %if %1
        %assign pic32_sb_ff_rv40_weight_func_rnd_16_ssse3 pic32_stk_base
        %assign pic32_so_ff_rv40_weight_func_rnd_16_ssse3 pic32_so
        PIC32_COPY $pw_1024, 16, 0
        %define pw_1024 (rsp + pic32_sb_ff_rv40_weight_func_rnd_16_ssse3 + 0 + stack_offset - pic32_so_ff_rv40_weight_func_rnd_16_ssse3 + pic32_depth * gprsize)
    %else
        %undef pw_1024
        %undef pic32_on_pw_1024
        %undef pic32_sb_ff_rv40_weight_func_rnd_16_ssse3
        %undef pic32_so_ff_rv40_weight_func_rnd_16_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_rv40_weight_func_nornd_8_ssse3 16
%macro pic32_stk_ff_rv40_weight_func_nornd_8_ssse3 1
    %if %1
        %assign pic32_sb_ff_rv40_weight_func_nornd_8_ssse3 pic32_stk_base
        %assign pic32_so_ff_rv40_weight_func_nornd_8_ssse3 pic32_so
        PIC32_COPY $pw_1024, 16, 0
        %define pw_1024 (rsp + pic32_sb_ff_rv40_weight_func_nornd_8_ssse3 + 0 + stack_offset - pic32_so_ff_rv40_weight_func_nornd_8_ssse3 + pic32_depth * gprsize)
    %else
        %undef pw_1024
        %undef pic32_on_pw_1024
        %undef pic32_sb_ff_rv40_weight_func_nornd_8_ssse3
        %undef pic32_so_ff_rv40_weight_func_nornd_8_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_rv40_weight_func_nornd_16_ssse3 16
%macro pic32_stk_ff_rv40_weight_func_nornd_16_ssse3 1
    %if %1
        %assign pic32_sb_ff_rv40_weight_func_nornd_16_ssse3 pic32_stk_base
        %assign pic32_so_ff_rv40_weight_func_nornd_16_ssse3 pic32_so
        PIC32_COPY $pw_1024, 16, 0
        %define pw_1024 (rsp + pic32_sb_ff_rv40_weight_func_nornd_16_ssse3 + 0 + stack_offset - pic32_so_ff_rv40_weight_func_nornd_16_ssse3 + pic32_depth * gprsize)
    %else
        %undef pw_1024
        %undef pic32_on_pw_1024
        %undef pic32_sb_ff_rv40_weight_func_nornd_16_ssse3
        %undef pic32_so_ff_rv40_weight_func_nornd_16_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_restore_rgb_planes_sse2 32
%macro pic32_stk_ff_restore_rgb_planes_sse2 1
    %if %1
        %assign pic32_sb_ff_restore_rgb_planes_sse2 pic32_stk_base
        %assign pic32_so_ff_restore_rgb_planes_sse2 pic32_so
        PIC32_COPY ff_pb_80, 32, 0
        %define pb_80 (rsp + pic32_sb_ff_restore_rgb_planes_sse2 + 0 + stack_offset - pic32_so_ff_restore_rgb_planes_sse2 + pic32_depth * gprsize)
    %else
        %define pb_80 (pic32_reg + ff_pb_80 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_restore_rgb_planes_sse2
        %undef pic32_so_ff_restore_rgb_planes_sse2
    %endif
%endmacro

%define pic32_stksize_ff_restore_rgb_planes_avx2 32
%macro pic32_stk_ff_restore_rgb_planes_avx2 1
    %if %1
        %assign pic32_sb_ff_restore_rgb_planes_avx2 pic32_stk_base
        %assign pic32_so_ff_restore_rgb_planes_avx2 pic32_so
        PIC32_COPY ff_pb_80, 32, 0
        %define pb_80 (rsp + pic32_sb_ff_restore_rgb_planes_avx2 + 0 + stack_offset - pic32_so_ff_restore_rgb_planes_avx2 + pic32_depth * gprsize)
    %else
        %define pb_80 (pic32_reg + ff_pb_80 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_restore_rgb_planes_avx2
        %undef pic32_so_ff_restore_rgb_planes_avx2
    %endif
%endmacro

%define pic32_stksize_ff_restore_rgb_planes10_sse2 64
%macro pic32_stk_ff_restore_rgb_planes10_sse2 1
    %if %1
        %assign pic32_sb_ff_restore_rgb_planes10_sse2 pic32_stk_base
        %assign pic32_so_ff_restore_rgb_planes10_sse2 pic32_so
        PIC32_COPY ff_pw_512, 32, 0
        %define pw_512 (rsp + pic32_sb_ff_restore_rgb_planes10_sse2 + 0 + stack_offset - pic32_so_ff_restore_rgb_planes10_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_1023, 32, 32
        %define pw_1023 (rsp + pic32_sb_ff_restore_rgb_planes10_sse2 + 32 + stack_offset - pic32_so_ff_restore_rgb_planes10_sse2 + pic32_depth * gprsize)
    %else
        %define pw_512 (pic32_reg + ff_pw_512 - hxffmpeg_pic32_anchor)
        %define pw_1023 (pic32_reg + ff_pw_1023 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_restore_rgb_planes10_sse2
        %undef pic32_so_ff_restore_rgb_planes10_sse2
    %endif
%endmacro

%define pic32_stksize_ff_restore_rgb_planes10_avx2 64
%macro pic32_stk_ff_restore_rgb_planes10_avx2 1
    %if %1
        %assign pic32_sb_ff_restore_rgb_planes10_avx2 pic32_stk_base
        %assign pic32_so_ff_restore_rgb_planes10_avx2 pic32_so
        PIC32_COPY ff_pw_512, 32, 0
        %define pw_512 (rsp + pic32_sb_ff_restore_rgb_planes10_avx2 + 0 + stack_offset - pic32_so_ff_restore_rgb_planes10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_1023, 32, 32
        %define pw_1023 (rsp + pic32_sb_ff_restore_rgb_planes10_avx2 + 32 + stack_offset - pic32_so_ff_restore_rgb_planes10_avx2 + pic32_depth * gprsize)
    %else
        %define pw_512 (pic32_reg + ff_pw_512 - hxffmpeg_pic32_anchor)
        %define pw_1023 (pic32_reg + ff_pw_1023 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_restore_rgb_planes10_avx2
        %undef pic32_so_ff_restore_rgb_planes10_avx2
    %endif
%endmacro

%define pic32_stksize_ff_put_vp8_epel4_v4_ssse3 160
%macro pic32_stk_ff_put_vp8_epel4_v4_ssse3 1
    %if %1
        %assign pic32_sb_ff_put_vp8_epel4_v4_ssse3 pic32_stk_base
        %assign pic32_so_ff_put_vp8_epel4_v4_ssse3 pic32_so
        PIC32_COPY $fourtap_filter_b_m, 128, 0
        %define fourtap_filter_b_m (rsp + pic32_sb_ff_put_vp8_epel4_v4_ssse3 + 0 + stack_offset - pic32_so_ff_put_vp8_epel4_v4_ssse3 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_256, 32, 128
        %define pw_256 (rsp + pic32_sb_ff_put_vp8_epel4_v4_ssse3 + 128 + stack_offset - pic32_so_ff_put_vp8_epel4_v4_ssse3 + pic32_depth * gprsize)
    %else
        %undef fourtap_filter_b_m
        %undef pic32_on_fourtap_filter_b_m
        %define pw_256 (pic32_reg + ff_pw_256 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_put_vp8_epel4_v4_ssse3
        %undef pic32_so_ff_put_vp8_epel4_v4_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_put_vp8_epel4_v6_ssse3 176
%macro pic32_stk_ff_put_vp8_epel4_v6_ssse3 1
    %if %1
        %assign pic32_sb_ff_put_vp8_epel4_v6_ssse3 pic32_stk_base
        %assign pic32_so_ff_put_vp8_epel4_v6_ssse3 pic32_so
        PIC32_COPY $sixtap_filter_b_m, 144, 0
        %define sixtap_filter_b_m (rsp + pic32_sb_ff_put_vp8_epel4_v6_ssse3 + 0 + stack_offset - pic32_so_ff_put_vp8_epel4_v6_ssse3 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_256, 32, 144
        %define pw_256 (rsp + pic32_sb_ff_put_vp8_epel4_v6_ssse3 + 144 + stack_offset - pic32_so_ff_put_vp8_epel4_v6_ssse3 + pic32_depth * gprsize)
    %else
        %undef sixtap_filter_b_m
        %undef pic32_on_sixtap_filter_b_m
        %define pw_256 (pic32_reg + ff_pw_256 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_put_vp8_epel4_v6_ssse3
        %undef pic32_so_ff_put_vp8_epel4_v6_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_put_vp8_epel8_v4_ssse3 160
%macro pic32_stk_ff_put_vp8_epel8_v4_ssse3 1
    %if %1
        %assign pic32_sb_ff_put_vp8_epel8_v4_ssse3 pic32_stk_base
        %assign pic32_so_ff_put_vp8_epel8_v4_ssse3 pic32_so
        PIC32_COPY $fourtap_filter_b_m, 128, 0
        %define fourtap_filter_b_m (rsp + pic32_sb_ff_put_vp8_epel8_v4_ssse3 + 0 + stack_offset - pic32_so_ff_put_vp8_epel8_v4_ssse3 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_256, 32, 128
        %define pw_256 (rsp + pic32_sb_ff_put_vp8_epel8_v4_ssse3 + 128 + stack_offset - pic32_so_ff_put_vp8_epel8_v4_ssse3 + pic32_depth * gprsize)
    %else
        %undef fourtap_filter_b_m
        %undef pic32_on_fourtap_filter_b_m
        %define pw_256 (pic32_reg + ff_pw_256 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_put_vp8_epel8_v4_ssse3
        %undef pic32_so_ff_put_vp8_epel8_v4_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_put_vp8_epel8_v6_ssse3 176
%macro pic32_stk_ff_put_vp8_epel8_v6_ssse3 1
    %if %1
        %assign pic32_sb_ff_put_vp8_epel8_v6_ssse3 pic32_stk_base
        %assign pic32_so_ff_put_vp8_epel8_v6_ssse3 pic32_so
        PIC32_COPY $sixtap_filter_b_m, 144, 0
        %define sixtap_filter_b_m (rsp + pic32_sb_ff_put_vp8_epel8_v6_ssse3 + 0 + stack_offset - pic32_so_ff_put_vp8_epel8_v6_ssse3 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_256, 32, 144
        %define pw_256 (rsp + pic32_sb_ff_put_vp8_epel8_v6_ssse3 + 144 + stack_offset - pic32_so_ff_put_vp8_epel8_v6_ssse3 + pic32_depth * gprsize)
    %else
        %undef sixtap_filter_b_m
        %undef pic32_on_sixtap_filter_b_m
        %define pw_256 (pic32_reg + ff_pw_256 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_put_vp8_epel8_v6_ssse3
        %undef pic32_so_ff_put_vp8_epel8_v6_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_put_vp8_epel8_v4_sse2 272
%macro pic32_stk_ff_put_vp8_epel8_v4_sse2 1
    %if %1
        %assign pic32_sb_ff_put_vp8_epel8_v4_sse2 pic32_stk_base
        %assign pic32_so_ff_put_vp8_epel8_v4_sse2 pic32_so
        PIC32_COPY $fourtap_filter_v_m, 256, 0
        %define fourtap_filter_v_m (rsp + pic32_sb_ff_put_vp8_epel8_v4_sse2 + 0 + stack_offset - pic32_so_ff_put_vp8_epel8_v4_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_64, 16, 256
        %define pw_64 (rsp + pic32_sb_ff_put_vp8_epel8_v4_sse2 + 256 + stack_offset - pic32_so_ff_put_vp8_epel8_v4_sse2 + pic32_depth * gprsize)
    %else
        %undef fourtap_filter_v_m
        %undef pic32_on_fourtap_filter_v_m
        %define pw_64 (pic32_reg + ff_pw_64 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_put_vp8_epel8_v4_sse2
        %undef pic32_so_ff_put_vp8_epel8_v4_sse2
    %endif
%endmacro

%define pic32_stksize_ff_put_vp8_epel8_v6_sse2 304
%macro pic32_stk_ff_put_vp8_epel8_v6_sse2 1
    %if %1
        %assign pic32_sb_ff_put_vp8_epel8_v6_sse2 pic32_stk_base
        %assign pic32_so_ff_put_vp8_epel8_v6_sse2 pic32_so
        PIC32_COPY $sixtap_filter_v_m, 288, 0
        %define sixtap_filter_v_m (rsp + pic32_sb_ff_put_vp8_epel8_v6_sse2 + 0 + stack_offset - pic32_so_ff_put_vp8_epel8_v6_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_64, 16, 288
        %define pw_64 (rsp + pic32_sb_ff_put_vp8_epel8_v6_sse2 + 288 + stack_offset - pic32_so_ff_put_vp8_epel8_v6_sse2 + pic32_depth * gprsize)
    %else
        %undef sixtap_filter_v_m
        %undef pic32_on_sixtap_filter_v_m
        %define pw_64 (pic32_reg + ff_pw_64 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_put_vp8_epel8_v6_sse2
        %undef pic32_so_ff_put_vp8_epel8_v6_sse2
    %endif
%endmacro

%define pic32_stksize_ff_put_vp8_bilinear8_v_sse2 112
%macro pic32_stk_ff_put_vp8_bilinear8_v_sse2 1
    %if %1
        %assign pic32_sb_ff_put_vp8_bilinear8_v_sse2 pic32_stk_base
        %assign pic32_so_ff_put_vp8_bilinear8_v_sse2 pic32_so
        PIC32_COPY $bilinear_filter_vw_m, 112, 0
        %define bilinear_filter_vw_m (rsp + pic32_sb_ff_put_vp8_bilinear8_v_sse2 + 0 + stack_offset - pic32_so_ff_put_vp8_bilinear8_v_sse2 + pic32_depth * gprsize)
    %else
        %undef bilinear_filter_vw_m
        %undef pic32_on_bilinear_filter_vw_m
        %undef pic32_sb_ff_put_vp8_bilinear8_v_sse2
        %undef pic32_so_ff_put_vp8_bilinear8_v_sse2
    %endif
%endmacro

%define pic32_stksize_ff_put_vp8_bilinear4_v_ssse3 112
%macro pic32_stk_ff_put_vp8_bilinear4_v_ssse3 1
    %if %1
        %assign pic32_sb_ff_put_vp8_bilinear4_v_ssse3 pic32_stk_base
        %assign pic32_so_ff_put_vp8_bilinear4_v_ssse3 pic32_so
        PIC32_COPY $bilinear_filter_vb_m, 112, 0
        %define bilinear_filter_vb_m (rsp + pic32_sb_ff_put_vp8_bilinear4_v_ssse3 + 0 + stack_offset - pic32_so_ff_put_vp8_bilinear4_v_ssse3 + pic32_depth * gprsize)
    %else
        %undef bilinear_filter_vb_m
        %undef pic32_on_bilinear_filter_vb_m
        %undef pic32_sb_ff_put_vp8_bilinear4_v_ssse3
        %undef pic32_so_ff_put_vp8_bilinear4_v_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_put_vp8_bilinear8_v_ssse3 112
%macro pic32_stk_ff_put_vp8_bilinear8_v_ssse3 1
    %if %1
        %assign pic32_sb_ff_put_vp8_bilinear8_v_ssse3 pic32_stk_base
        %assign pic32_so_ff_put_vp8_bilinear8_v_ssse3 pic32_so
        PIC32_COPY $bilinear_filter_vb_m, 112, 0
        %define bilinear_filter_vb_m (rsp + pic32_sb_ff_put_vp8_bilinear8_v_ssse3 + 0 + stack_offset - pic32_so_ff_put_vp8_bilinear8_v_ssse3 + pic32_depth * gprsize)
    %else
        %undef bilinear_filter_vb_m
        %undef pic32_on_bilinear_filter_vb_m
        %undef pic32_sb_ff_put_vp8_bilinear8_v_ssse3
        %undef pic32_so_ff_put_vp8_bilinear8_v_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_vp9_ipred_hu_32x32_sse2 48
%macro pic32_stk_ff_vp9_ipred_hu_32x32_sse2 1
    %if %1
        %assign pic32_sb_ff_vp9_ipred_hu_32x32_sse2 pic32_stk_base
        %assign pic32_so_ff_vp9_ipred_hu_32x32_sse2 pic32_so
        PIC32_COPY ff_pb_1, 32, 0
        %define pb_1 (rsp + pic32_sb_ff_vp9_ipred_hu_32x32_sse2 + 0 + stack_offset - pic32_so_ff_vp9_ipred_hu_32x32_sse2 + pic32_depth * gprsize)
        PIC32_COPY $pb_15x0_1xm1, 16, 32
        %define pb_15x0_1xm1 (rsp + pic32_sb_ff_vp9_ipred_hu_32x32_sse2 + 32 + stack_offset - pic32_so_ff_vp9_ipred_hu_32x32_sse2 + pic32_depth * gprsize)
    %else
        %define pb_1 (pic32_reg + ff_pb_1 - hxffmpeg_pic32_anchor)
        %undef pb_15x0_1xm1
        %undef pic32_on_pb_15x0_1xm1
        %undef pic32_sb_ff_vp9_ipred_hu_32x32_sse2
        %undef pic32_so_ff_vp9_ipred_hu_32x32_sse2
    %endif
%endmacro

%define pic32_stksize_ff_vp9_ipred_hu_32x32_ssse3 80
%macro pic32_stk_ff_vp9_ipred_hu_32x32_ssse3 1
    %if %1
        %assign pic32_sb_ff_vp9_ipred_hu_32x32_ssse3 pic32_stk_base
        %assign pic32_so_ff_vp9_ipred_hu_32x32_ssse3 pic32_so
        PIC32_COPY ff_pb_1, 32, 0
        %define pb_1 (rsp + pic32_sb_ff_vp9_ipred_hu_32x32_ssse3 + 0 + stack_offset - pic32_so_ff_vp9_ipred_hu_32x32_ssse3 + pic32_depth * gprsize)
        PIC32_COPY $pb_2toE_3xF, 16, 32
        %define pb_2toE_3xF (rsp + pic32_sb_ff_vp9_ipred_hu_32x32_ssse3 + 32 + stack_offset - pic32_so_ff_vp9_ipred_hu_32x32_ssse3 + pic32_depth * gprsize)
        PIC32_COPY $pb_1toE_2xF, 16, 48
        %define pb_1toE_2xF (rsp + pic32_sb_ff_vp9_ipred_hu_32x32_ssse3 + 48 + stack_offset - pic32_so_ff_vp9_ipred_hu_32x32_ssse3 + pic32_depth * gprsize)
        PIC32_COPY ff_pb_15, 16, 64
        %define pb_15 (rsp + pic32_sb_ff_vp9_ipred_hu_32x32_ssse3 + 64 + stack_offset - pic32_so_ff_vp9_ipred_hu_32x32_ssse3 + pic32_depth * gprsize)
    %else
        %define pb_1 (pic32_reg + ff_pb_1 - hxffmpeg_pic32_anchor)
        %undef pb_2toE_3xF
        %undef pic32_on_pb_2toE_3xF
        %undef pb_1toE_2xF
        %undef pic32_on_pb_1toE_2xF
        %define pb_15 (pic32_reg + ff_pb_15 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_vp9_ipred_hu_32x32_ssse3
        %undef pic32_so_ff_vp9_ipred_hu_32x32_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_vp9_ipred_hu_32x32_avx 80
%macro pic32_stk_ff_vp9_ipred_hu_32x32_avx 1
    %if %1
        %assign pic32_sb_ff_vp9_ipred_hu_32x32_avx pic32_stk_base
        %assign pic32_so_ff_vp9_ipred_hu_32x32_avx pic32_so
        PIC32_COPY ff_pb_1, 32, 0
        %define pb_1 (rsp + pic32_sb_ff_vp9_ipred_hu_32x32_avx + 0 + stack_offset - pic32_so_ff_vp9_ipred_hu_32x32_avx + pic32_depth * gprsize)
        PIC32_COPY $pb_2toE_3xF, 16, 32
        %define pb_2toE_3xF (rsp + pic32_sb_ff_vp9_ipred_hu_32x32_avx + 32 + stack_offset - pic32_so_ff_vp9_ipred_hu_32x32_avx + pic32_depth * gprsize)
        PIC32_COPY $pb_1toE_2xF, 16, 48
        %define pb_1toE_2xF (rsp + pic32_sb_ff_vp9_ipred_hu_32x32_avx + 48 + stack_offset - pic32_so_ff_vp9_ipred_hu_32x32_avx + pic32_depth * gprsize)
        PIC32_COPY ff_pb_15, 16, 64
        %define pb_15 (rsp + pic32_sb_ff_vp9_ipred_hu_32x32_avx + 64 + stack_offset - pic32_so_ff_vp9_ipred_hu_32x32_avx + pic32_depth * gprsize)
    %else
        %define pb_1 (pic32_reg + ff_pb_1 - hxffmpeg_pic32_anchor)
        %undef pb_2toE_3xF
        %undef pic32_on_pb_2toE_3xF
        %undef pb_1toE_2xF
        %undef pic32_on_pb_1toE_2xF
        %define pb_15 (pic32_reg + ff_pb_15 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_vp9_ipred_hu_32x32_avx
        %undef pic32_so_ff_vp9_ipred_hu_32x32_avx
    %endif
%endmacro

%define pic32_stksize_ff_vp9_ipred_hu_32x32_16_ssse3 16
%macro pic32_stk_ff_vp9_ipred_hu_32x32_16_ssse3 1
    %if %1
        %assign pic32_sb_ff_vp9_ipred_hu_32x32_16_ssse3 pic32_stk_base
        %assign pic32_so_ff_vp9_ipred_hu_32x32_16_ssse3 pic32_so
        PIC32_COPY $pb_2to15_14_15, 16, 0
        %define pb_2to15_14_15 (rsp + pic32_sb_ff_vp9_ipred_hu_32x32_16_ssse3 + 0 + stack_offset - pic32_so_ff_vp9_ipred_hu_32x32_16_ssse3 + pic32_depth * gprsize)
    %else
        %undef pb_2to15_14_15
        %undef pic32_on_pb_2to15_14_15
        %undef pic32_sb_ff_vp9_ipred_hu_32x32_16_ssse3
        %undef pic32_so_ff_vp9_ipred_hu_32x32_16_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_vp9_ipred_hu_32x32_16_avx 16
%macro pic32_stk_ff_vp9_ipred_hu_32x32_16_avx 1
    %if %1
        %assign pic32_sb_ff_vp9_ipred_hu_32x32_16_avx pic32_stk_base
        %assign pic32_so_ff_vp9_ipred_hu_32x32_16_avx pic32_so
        PIC32_COPY $pb_2to15_14_15, 16, 0
        %define pb_2to15_14_15 (rsp + pic32_sb_ff_vp9_ipred_hu_32x32_16_avx + 0 + stack_offset - pic32_so_ff_vp9_ipred_hu_32x32_16_avx + pic32_depth * gprsize)
    %else
        %undef pb_2to15_14_15
        %undef pic32_on_pb_2to15_14_15
        %undef pic32_sb_ff_vp9_ipred_hu_32x32_16_avx
        %undef pic32_so_ff_vp9_ipred_hu_32x32_16_avx
    %endif
%endmacro

%define pic32_stksize_ff_vp9_put_8tap_1d_v_8_8_sse2 16
%macro pic32_stk_ff_vp9_put_8tap_1d_v_8_8_sse2 1
    %if %1
        %assign pic32_sb_ff_vp9_put_8tap_1d_v_8_8_sse2 pic32_stk_base
        %assign pic32_so_ff_vp9_put_8tap_1d_v_8_8_sse2 pic32_so
        PIC32_COPY ff_pw_64, 16, 0
        %define pw_64 (rsp + pic32_sb_ff_vp9_put_8tap_1d_v_8_8_sse2 + 0 + stack_offset - pic32_so_ff_vp9_put_8tap_1d_v_8_8_sse2 + pic32_depth * gprsize)
    %else
        %define pw_64 (pic32_reg + ff_pw_64 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_vp9_put_8tap_1d_v_8_8_sse2
        %undef pic32_so_ff_vp9_put_8tap_1d_v_8_8_sse2
    %endif
%endmacro

%define pic32_stksize_ff_vp9_avg_8tap_1d_v_8_8_sse2 16
%macro pic32_stk_ff_vp9_avg_8tap_1d_v_8_8_sse2 1
    %if %1
        %assign pic32_sb_ff_vp9_avg_8tap_1d_v_8_8_sse2 pic32_stk_base
        %assign pic32_so_ff_vp9_avg_8tap_1d_v_8_8_sse2 pic32_so
        PIC32_COPY ff_pw_64, 16, 0
        %define pw_64 (rsp + pic32_sb_ff_vp9_avg_8tap_1d_v_8_8_sse2 + 0 + stack_offset - pic32_so_ff_vp9_avg_8tap_1d_v_8_8_sse2 + pic32_depth * gprsize)
    %else
        %define pw_64 (pic32_reg + ff_pw_64 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_vp9_avg_8tap_1d_v_8_8_sse2
        %undef pic32_so_ff_vp9_avg_8tap_1d_v_8_8_sse2
    %endif
%endmacro

%define pic32_stksize_ff_vp9_put_8tap_1d_v_8_8_ssse3 32
%macro pic32_stk_ff_vp9_put_8tap_1d_v_8_8_ssse3 1
    %if %1
        %assign pic32_sb_ff_vp9_put_8tap_1d_v_8_8_ssse3 pic32_stk_base
        %assign pic32_so_ff_vp9_put_8tap_1d_v_8_8_ssse3 pic32_so
        PIC32_COPY ff_pw_256, 32, 0
        %define pw_256 (rsp + pic32_sb_ff_vp9_put_8tap_1d_v_8_8_ssse3 + 0 + stack_offset - pic32_so_ff_vp9_put_8tap_1d_v_8_8_ssse3 + pic32_depth * gprsize)
    %else
        %define pw_256 (pic32_reg + ff_pw_256 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_vp9_put_8tap_1d_v_8_8_ssse3
        %undef pic32_so_ff_vp9_put_8tap_1d_v_8_8_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_vp9_avg_8tap_1d_v_8_8_ssse3 32
%macro pic32_stk_ff_vp9_avg_8tap_1d_v_8_8_ssse3 1
    %if %1
        %assign pic32_sb_ff_vp9_avg_8tap_1d_v_8_8_ssse3 pic32_stk_base
        %assign pic32_so_ff_vp9_avg_8tap_1d_v_8_8_ssse3 pic32_so
        PIC32_COPY ff_pw_256, 32, 0
        %define pw_256 (rsp + pic32_sb_ff_vp9_avg_8tap_1d_v_8_8_ssse3 + 0 + stack_offset - pic32_so_ff_vp9_avg_8tap_1d_v_8_8_ssse3 + pic32_depth * gprsize)
    %else
        %define pw_256 (pic32_reg + ff_pw_256 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_vp9_avg_8tap_1d_v_8_8_ssse3
        %undef pic32_so_ff_vp9_avg_8tap_1d_v_8_8_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_vp9_put_8tap_1d_v_4_10_sse2 96
%macro pic32_stk_ff_vp9_put_8tap_1d_v_4_10_sse2 1
    %if %1
        %assign pic32_sb_ff_vp9_put_8tap_1d_v_4_10_sse2 pic32_stk_base
        %assign pic32_so_ff_vp9_put_8tap_1d_v_4_10_sse2 pic32_so
        PIC32_COPY ff_pw_1023, 32, 0
        %define pw_1023 (rsp + pic32_sb_ff_vp9_put_8tap_1d_v_4_10_sse2 + 0 + stack_offset - pic32_so_ff_vp9_put_8tap_1d_v_4_10_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pd_64, 32, 32
        %define pd_64 (rsp + pic32_sb_ff_vp9_put_8tap_1d_v_4_10_sse2 + 32 + stack_offset - pic32_so_ff_vp9_put_8tap_1d_v_4_10_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_4095, 32, 64
        %define pw_4095 (rsp + pic32_sb_ff_vp9_put_8tap_1d_v_4_10_sse2 + 64 + stack_offset - pic32_so_ff_vp9_put_8tap_1d_v_4_10_sse2 + pic32_depth * gprsize)
    %else
        %define pw_1023 (pic32_reg + ff_pw_1023 - hxffmpeg_pic32_anchor)
        %define pd_64 (pic32_reg + ff_pd_64 - hxffmpeg_pic32_anchor)
        %define pw_4095 (pic32_reg + ff_pw_4095 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_vp9_put_8tap_1d_v_4_10_sse2
        %undef pic32_so_ff_vp9_put_8tap_1d_v_4_10_sse2
    %endif
%endmacro

%define pic32_stksize_ff_vp9_put_8tap_1d_v_4_12_sse2 96
%macro pic32_stk_ff_vp9_put_8tap_1d_v_4_12_sse2 1
    %if %1
        %assign pic32_sb_ff_vp9_put_8tap_1d_v_4_12_sse2 pic32_stk_base
        %assign pic32_so_ff_vp9_put_8tap_1d_v_4_12_sse2 pic32_so
        PIC32_COPY ff_pw_1023, 32, 0
        %define pw_1023 (rsp + pic32_sb_ff_vp9_put_8tap_1d_v_4_12_sse2 + 0 + stack_offset - pic32_so_ff_vp9_put_8tap_1d_v_4_12_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pd_64, 32, 32
        %define pd_64 (rsp + pic32_sb_ff_vp9_put_8tap_1d_v_4_12_sse2 + 32 + stack_offset - pic32_so_ff_vp9_put_8tap_1d_v_4_12_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_4095, 32, 64
        %define pw_4095 (rsp + pic32_sb_ff_vp9_put_8tap_1d_v_4_12_sse2 + 64 + stack_offset - pic32_so_ff_vp9_put_8tap_1d_v_4_12_sse2 + pic32_depth * gprsize)
    %else
        %define pw_1023 (pic32_reg + ff_pw_1023 - hxffmpeg_pic32_anchor)
        %define pd_64 (pic32_reg + ff_pd_64 - hxffmpeg_pic32_anchor)
        %define pw_4095 (pic32_reg + ff_pw_4095 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_vp9_put_8tap_1d_v_4_12_sse2
        %undef pic32_so_ff_vp9_put_8tap_1d_v_4_12_sse2
    %endif
%endmacro

%define pic32_stksize_ff_vp9_avg_8tap_1d_v_4_10_sse2 96
%macro pic32_stk_ff_vp9_avg_8tap_1d_v_4_10_sse2 1
    %if %1
        %assign pic32_sb_ff_vp9_avg_8tap_1d_v_4_10_sse2 pic32_stk_base
        %assign pic32_so_ff_vp9_avg_8tap_1d_v_4_10_sse2 pic32_so
        PIC32_COPY ff_pw_1023, 32, 0
        %define pw_1023 (rsp + pic32_sb_ff_vp9_avg_8tap_1d_v_4_10_sse2 + 0 + stack_offset - pic32_so_ff_vp9_avg_8tap_1d_v_4_10_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pd_64, 32, 32
        %define pd_64 (rsp + pic32_sb_ff_vp9_avg_8tap_1d_v_4_10_sse2 + 32 + stack_offset - pic32_so_ff_vp9_avg_8tap_1d_v_4_10_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_4095, 32, 64
        %define pw_4095 (rsp + pic32_sb_ff_vp9_avg_8tap_1d_v_4_10_sse2 + 64 + stack_offset - pic32_so_ff_vp9_avg_8tap_1d_v_4_10_sse2 + pic32_depth * gprsize)
    %else
        %define pw_1023 (pic32_reg + ff_pw_1023 - hxffmpeg_pic32_anchor)
        %define pd_64 (pic32_reg + ff_pd_64 - hxffmpeg_pic32_anchor)
        %define pw_4095 (pic32_reg + ff_pw_4095 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_vp9_avg_8tap_1d_v_4_10_sse2
        %undef pic32_so_ff_vp9_avg_8tap_1d_v_4_10_sse2
    %endif
%endmacro

%define pic32_stksize_ff_vp9_avg_8tap_1d_v_4_12_sse2 96
%macro pic32_stk_ff_vp9_avg_8tap_1d_v_4_12_sse2 1
    %if %1
        %assign pic32_sb_ff_vp9_avg_8tap_1d_v_4_12_sse2 pic32_stk_base
        %assign pic32_so_ff_vp9_avg_8tap_1d_v_4_12_sse2 pic32_so
        PIC32_COPY ff_pw_1023, 32, 0
        %define pw_1023 (rsp + pic32_sb_ff_vp9_avg_8tap_1d_v_4_12_sse2 + 0 + stack_offset - pic32_so_ff_vp9_avg_8tap_1d_v_4_12_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pd_64, 32, 32
        %define pd_64 (rsp + pic32_sb_ff_vp9_avg_8tap_1d_v_4_12_sse2 + 32 + stack_offset - pic32_so_ff_vp9_avg_8tap_1d_v_4_12_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_4095, 32, 64
        %define pw_4095 (rsp + pic32_sb_ff_vp9_avg_8tap_1d_v_4_12_sse2 + 64 + stack_offset - pic32_so_ff_vp9_avg_8tap_1d_v_4_12_sse2 + pic32_depth * gprsize)
    %else
        %define pw_1023 (pic32_reg + ff_pw_1023 - hxffmpeg_pic32_anchor)
        %define pd_64 (pic32_reg + ff_pd_64 - hxffmpeg_pic32_anchor)
        %define pw_4095 (pic32_reg + ff_pw_4095 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_vp9_avg_8tap_1d_v_4_12_sse2
        %undef pic32_so_ff_vp9_avg_8tap_1d_v_4_12_sse2
    %endif
%endmacro

%define pic32_stksize_ff_vp9_put_8tap_1d_v_8_10_sse2 96
%macro pic32_stk_ff_vp9_put_8tap_1d_v_8_10_sse2 1
    %if %1
        %assign pic32_sb_ff_vp9_put_8tap_1d_v_8_10_sse2 pic32_stk_base
        %assign pic32_so_ff_vp9_put_8tap_1d_v_8_10_sse2 pic32_so
        PIC32_COPY ff_pw_1023, 32, 0
        %define pw_1023 (rsp + pic32_sb_ff_vp9_put_8tap_1d_v_8_10_sse2 + 0 + stack_offset - pic32_so_ff_vp9_put_8tap_1d_v_8_10_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pd_64, 32, 32
        %define pd_64 (rsp + pic32_sb_ff_vp9_put_8tap_1d_v_8_10_sse2 + 32 + stack_offset - pic32_so_ff_vp9_put_8tap_1d_v_8_10_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_4095, 32, 64
        %define pw_4095 (rsp + pic32_sb_ff_vp9_put_8tap_1d_v_8_10_sse2 + 64 + stack_offset - pic32_so_ff_vp9_put_8tap_1d_v_8_10_sse2 + pic32_depth * gprsize)
    %else
        %define pw_1023 (pic32_reg + ff_pw_1023 - hxffmpeg_pic32_anchor)
        %define pd_64 (pic32_reg + ff_pd_64 - hxffmpeg_pic32_anchor)
        %define pw_4095 (pic32_reg + ff_pw_4095 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_vp9_put_8tap_1d_v_8_10_sse2
        %undef pic32_so_ff_vp9_put_8tap_1d_v_8_10_sse2
    %endif
%endmacro

%define pic32_stksize_ff_vp9_put_8tap_1d_v_8_12_sse2 96
%macro pic32_stk_ff_vp9_put_8tap_1d_v_8_12_sse2 1
    %if %1
        %assign pic32_sb_ff_vp9_put_8tap_1d_v_8_12_sse2 pic32_stk_base
        %assign pic32_so_ff_vp9_put_8tap_1d_v_8_12_sse2 pic32_so
        PIC32_COPY ff_pw_1023, 32, 0
        %define pw_1023 (rsp + pic32_sb_ff_vp9_put_8tap_1d_v_8_12_sse2 + 0 + stack_offset - pic32_so_ff_vp9_put_8tap_1d_v_8_12_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pd_64, 32, 32
        %define pd_64 (rsp + pic32_sb_ff_vp9_put_8tap_1d_v_8_12_sse2 + 32 + stack_offset - pic32_so_ff_vp9_put_8tap_1d_v_8_12_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_4095, 32, 64
        %define pw_4095 (rsp + pic32_sb_ff_vp9_put_8tap_1d_v_8_12_sse2 + 64 + stack_offset - pic32_so_ff_vp9_put_8tap_1d_v_8_12_sse2 + pic32_depth * gprsize)
    %else
        %define pw_1023 (pic32_reg + ff_pw_1023 - hxffmpeg_pic32_anchor)
        %define pd_64 (pic32_reg + ff_pd_64 - hxffmpeg_pic32_anchor)
        %define pw_4095 (pic32_reg + ff_pw_4095 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_vp9_put_8tap_1d_v_8_12_sse2
        %undef pic32_so_ff_vp9_put_8tap_1d_v_8_12_sse2
    %endif
%endmacro

%define pic32_stksize_ff_vp9_avg_8tap_1d_v_8_10_sse2 96
%macro pic32_stk_ff_vp9_avg_8tap_1d_v_8_10_sse2 1
    %if %1
        %assign pic32_sb_ff_vp9_avg_8tap_1d_v_8_10_sse2 pic32_stk_base
        %assign pic32_so_ff_vp9_avg_8tap_1d_v_8_10_sse2 pic32_so
        PIC32_COPY ff_pw_1023, 32, 0
        %define pw_1023 (rsp + pic32_sb_ff_vp9_avg_8tap_1d_v_8_10_sse2 + 0 + stack_offset - pic32_so_ff_vp9_avg_8tap_1d_v_8_10_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pd_64, 32, 32
        %define pd_64 (rsp + pic32_sb_ff_vp9_avg_8tap_1d_v_8_10_sse2 + 32 + stack_offset - pic32_so_ff_vp9_avg_8tap_1d_v_8_10_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_4095, 32, 64
        %define pw_4095 (rsp + pic32_sb_ff_vp9_avg_8tap_1d_v_8_10_sse2 + 64 + stack_offset - pic32_so_ff_vp9_avg_8tap_1d_v_8_10_sse2 + pic32_depth * gprsize)
    %else
        %define pw_1023 (pic32_reg + ff_pw_1023 - hxffmpeg_pic32_anchor)
        %define pd_64 (pic32_reg + ff_pd_64 - hxffmpeg_pic32_anchor)
        %define pw_4095 (pic32_reg + ff_pw_4095 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_vp9_avg_8tap_1d_v_8_10_sse2
        %undef pic32_so_ff_vp9_avg_8tap_1d_v_8_10_sse2
    %endif
%endmacro

%define pic32_stksize_ff_vp9_avg_8tap_1d_v_8_12_sse2 96
%macro pic32_stk_ff_vp9_avg_8tap_1d_v_8_12_sse2 1
    %if %1
        %assign pic32_sb_ff_vp9_avg_8tap_1d_v_8_12_sse2 pic32_stk_base
        %assign pic32_so_ff_vp9_avg_8tap_1d_v_8_12_sse2 pic32_so
        PIC32_COPY ff_pw_1023, 32, 0
        %define pw_1023 (rsp + pic32_sb_ff_vp9_avg_8tap_1d_v_8_12_sse2 + 0 + stack_offset - pic32_so_ff_vp9_avg_8tap_1d_v_8_12_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pd_64, 32, 32
        %define pd_64 (rsp + pic32_sb_ff_vp9_avg_8tap_1d_v_8_12_sse2 + 32 + stack_offset - pic32_so_ff_vp9_avg_8tap_1d_v_8_12_sse2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_4095, 32, 64
        %define pw_4095 (rsp + pic32_sb_ff_vp9_avg_8tap_1d_v_8_12_sse2 + 64 + stack_offset - pic32_so_ff_vp9_avg_8tap_1d_v_8_12_sse2 + pic32_depth * gprsize)
    %else
        %define pw_1023 (pic32_reg + ff_pw_1023 - hxffmpeg_pic32_anchor)
        %define pd_64 (pic32_reg + ff_pd_64 - hxffmpeg_pic32_anchor)
        %define pw_4095 (pic32_reg + ff_pw_4095 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_vp9_avg_8tap_1d_v_8_12_sse2
        %undef pic32_so_ff_vp9_avg_8tap_1d_v_8_12_sse2
    %endif
%endmacro

%define pic32_stksize_ff_vp9_put_8tap_1d_v_16_10_avx2 96
%macro pic32_stk_ff_vp9_put_8tap_1d_v_16_10_avx2 1
    %if %1
        %assign pic32_sb_ff_vp9_put_8tap_1d_v_16_10_avx2 pic32_stk_base
        %assign pic32_so_ff_vp9_put_8tap_1d_v_16_10_avx2 pic32_so
        PIC32_COPY ff_pw_1023, 32, 0
        %define pw_1023 (rsp + pic32_sb_ff_vp9_put_8tap_1d_v_16_10_avx2 + 0 + stack_offset - pic32_so_ff_vp9_put_8tap_1d_v_16_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pd_64, 32, 32
        %define pd_64 (rsp + pic32_sb_ff_vp9_put_8tap_1d_v_16_10_avx2 + 32 + stack_offset - pic32_so_ff_vp9_put_8tap_1d_v_16_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_4095, 32, 64
        %define pw_4095 (rsp + pic32_sb_ff_vp9_put_8tap_1d_v_16_10_avx2 + 64 + stack_offset - pic32_so_ff_vp9_put_8tap_1d_v_16_10_avx2 + pic32_depth * gprsize)
    %else
        %define pw_1023 (pic32_reg + ff_pw_1023 - hxffmpeg_pic32_anchor)
        %define pd_64 (pic32_reg + ff_pd_64 - hxffmpeg_pic32_anchor)
        %define pw_4095 (pic32_reg + ff_pw_4095 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_vp9_put_8tap_1d_v_16_10_avx2
        %undef pic32_so_ff_vp9_put_8tap_1d_v_16_10_avx2
    %endif
%endmacro

%define pic32_stksize_ff_vp9_put_8tap_1d_v_16_12_avx2 96
%macro pic32_stk_ff_vp9_put_8tap_1d_v_16_12_avx2 1
    %if %1
        %assign pic32_sb_ff_vp9_put_8tap_1d_v_16_12_avx2 pic32_stk_base
        %assign pic32_so_ff_vp9_put_8tap_1d_v_16_12_avx2 pic32_so
        PIC32_COPY ff_pw_1023, 32, 0
        %define pw_1023 (rsp + pic32_sb_ff_vp9_put_8tap_1d_v_16_12_avx2 + 0 + stack_offset - pic32_so_ff_vp9_put_8tap_1d_v_16_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pd_64, 32, 32
        %define pd_64 (rsp + pic32_sb_ff_vp9_put_8tap_1d_v_16_12_avx2 + 32 + stack_offset - pic32_so_ff_vp9_put_8tap_1d_v_16_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_4095, 32, 64
        %define pw_4095 (rsp + pic32_sb_ff_vp9_put_8tap_1d_v_16_12_avx2 + 64 + stack_offset - pic32_so_ff_vp9_put_8tap_1d_v_16_12_avx2 + pic32_depth * gprsize)
    %else
        %define pw_1023 (pic32_reg + ff_pw_1023 - hxffmpeg_pic32_anchor)
        %define pd_64 (pic32_reg + ff_pd_64 - hxffmpeg_pic32_anchor)
        %define pw_4095 (pic32_reg + ff_pw_4095 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_vp9_put_8tap_1d_v_16_12_avx2
        %undef pic32_so_ff_vp9_put_8tap_1d_v_16_12_avx2
    %endif
%endmacro

%define pic32_stksize_ff_vp9_avg_8tap_1d_v_16_10_avx2 96
%macro pic32_stk_ff_vp9_avg_8tap_1d_v_16_10_avx2 1
    %if %1
        %assign pic32_sb_ff_vp9_avg_8tap_1d_v_16_10_avx2 pic32_stk_base
        %assign pic32_so_ff_vp9_avg_8tap_1d_v_16_10_avx2 pic32_so
        PIC32_COPY ff_pw_1023, 32, 0
        %define pw_1023 (rsp + pic32_sb_ff_vp9_avg_8tap_1d_v_16_10_avx2 + 0 + stack_offset - pic32_so_ff_vp9_avg_8tap_1d_v_16_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pd_64, 32, 32
        %define pd_64 (rsp + pic32_sb_ff_vp9_avg_8tap_1d_v_16_10_avx2 + 32 + stack_offset - pic32_so_ff_vp9_avg_8tap_1d_v_16_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_4095, 32, 64
        %define pw_4095 (rsp + pic32_sb_ff_vp9_avg_8tap_1d_v_16_10_avx2 + 64 + stack_offset - pic32_so_ff_vp9_avg_8tap_1d_v_16_10_avx2 + pic32_depth * gprsize)
    %else
        %define pw_1023 (pic32_reg + ff_pw_1023 - hxffmpeg_pic32_anchor)
        %define pd_64 (pic32_reg + ff_pd_64 - hxffmpeg_pic32_anchor)
        %define pw_4095 (pic32_reg + ff_pw_4095 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_vp9_avg_8tap_1d_v_16_10_avx2
        %undef pic32_so_ff_vp9_avg_8tap_1d_v_16_10_avx2
    %endif
%endmacro

%define pic32_stksize_ff_vp9_avg_8tap_1d_v_16_12_avx2 96
%macro pic32_stk_ff_vp9_avg_8tap_1d_v_16_12_avx2 1
    %if %1
        %assign pic32_sb_ff_vp9_avg_8tap_1d_v_16_12_avx2 pic32_stk_base
        %assign pic32_so_ff_vp9_avg_8tap_1d_v_16_12_avx2 pic32_so
        PIC32_COPY ff_pw_1023, 32, 0
        %define pw_1023 (rsp + pic32_sb_ff_vp9_avg_8tap_1d_v_16_12_avx2 + 0 + stack_offset - pic32_so_ff_vp9_avg_8tap_1d_v_16_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pd_64, 32, 32
        %define pd_64 (rsp + pic32_sb_ff_vp9_avg_8tap_1d_v_16_12_avx2 + 32 + stack_offset - pic32_so_ff_vp9_avg_8tap_1d_v_16_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_4095, 32, 64
        %define pw_4095 (rsp + pic32_sb_ff_vp9_avg_8tap_1d_v_16_12_avx2 + 64 + stack_offset - pic32_so_ff_vp9_avg_8tap_1d_v_16_12_avx2 + pic32_depth * gprsize)
    %else
        %define pw_1023 (pic32_reg + ff_pw_1023 - hxffmpeg_pic32_anchor)
        %define pd_64 (pic32_reg + ff_pd_64 - hxffmpeg_pic32_anchor)
        %define pw_4095 (pic32_reg + ff_pw_4095 - hxffmpeg_pic32_anchor)
        %undef pic32_sb_ff_vp9_avg_8tap_1d_v_16_12_avx2
        %undef pic32_so_ff_vp9_avg_8tap_1d_v_16_12_avx2
    %endif
%endmacro

%define pic32_stksize_ff_vvc_sao_band_filter_16_10_avx2 32
%macro pic32_stk_ff_vvc_sao_band_filter_16_10_avx2 1
    %if %1
        %assign pic32_sb_ff_vvc_sao_band_filter_16_10_avx2 pic32_stk_base
        %assign pic32_so_ff_vvc_sao_band_filter_16_10_avx2 pic32_so
        PIC32_COPY $pw_mask10, 32, 0
        %define pw_mask10 (rsp + pic32_sb_ff_vvc_sao_band_filter_16_10_avx2 + 0 + stack_offset - pic32_so_ff_vvc_sao_band_filter_16_10_avx2 + pic32_depth * gprsize)
    %else
        %undef pw_mask10
        %undef pic32_on_pw_mask10
        %undef pic32_sb_ff_vvc_sao_band_filter_16_10_avx2
        %undef pic32_so_ff_vvc_sao_band_filter_16_10_avx2
    %endif
%endmacro

%define pic32_stksize_ff_vvc_sao_band_filter_32_10_avx2 32
%macro pic32_stk_ff_vvc_sao_band_filter_32_10_avx2 1
    %if %1
        %assign pic32_sb_ff_vvc_sao_band_filter_32_10_avx2 pic32_stk_base
        %assign pic32_so_ff_vvc_sao_band_filter_32_10_avx2 pic32_so
        PIC32_COPY $pw_mask10, 32, 0
        %define pw_mask10 (rsp + pic32_sb_ff_vvc_sao_band_filter_32_10_avx2 + 0 + stack_offset - pic32_so_ff_vvc_sao_band_filter_32_10_avx2 + pic32_depth * gprsize)
    %else
        %undef pw_mask10
        %undef pic32_on_pw_mask10
        %undef pic32_sb_ff_vvc_sao_band_filter_32_10_avx2
        %undef pic32_so_ff_vvc_sao_band_filter_32_10_avx2
    %endif
%endmacro

%define pic32_stksize_ff_vvc_sao_band_filter_48_10_avx2 32
%macro pic32_stk_ff_vvc_sao_band_filter_48_10_avx2 1
    %if %1
        %assign pic32_sb_ff_vvc_sao_band_filter_48_10_avx2 pic32_stk_base
        %assign pic32_so_ff_vvc_sao_band_filter_48_10_avx2 pic32_so
        PIC32_COPY $pw_mask10, 32, 0
        %define pw_mask10 (rsp + pic32_sb_ff_vvc_sao_band_filter_48_10_avx2 + 0 + stack_offset - pic32_so_ff_vvc_sao_band_filter_48_10_avx2 + pic32_depth * gprsize)
    %else
        %undef pw_mask10
        %undef pic32_on_pw_mask10
        %undef pic32_sb_ff_vvc_sao_band_filter_48_10_avx2
        %undef pic32_so_ff_vvc_sao_band_filter_48_10_avx2
    %endif
%endmacro

%define pic32_stksize_ff_vvc_sao_band_filter_64_10_avx2 32
%macro pic32_stk_ff_vvc_sao_band_filter_64_10_avx2 1
    %if %1
        %assign pic32_sb_ff_vvc_sao_band_filter_64_10_avx2 pic32_stk_base
        %assign pic32_so_ff_vvc_sao_band_filter_64_10_avx2 pic32_so
        PIC32_COPY $pw_mask10, 32, 0
        %define pw_mask10 (rsp + pic32_sb_ff_vvc_sao_band_filter_64_10_avx2 + 0 + stack_offset - pic32_so_ff_vvc_sao_band_filter_64_10_avx2 + pic32_depth * gprsize)
    %else
        %undef pw_mask10
        %undef pic32_on_pw_mask10
        %undef pic32_sb_ff_vvc_sao_band_filter_64_10_avx2
        %undef pic32_so_ff_vvc_sao_band_filter_64_10_avx2
    %endif
%endmacro

%define pic32_stksize_ff_vvc_sao_band_filter_80_10_avx2 32
%macro pic32_stk_ff_vvc_sao_band_filter_80_10_avx2 1
    %if %1
        %assign pic32_sb_ff_vvc_sao_band_filter_80_10_avx2 pic32_stk_base
        %assign pic32_so_ff_vvc_sao_band_filter_80_10_avx2 pic32_so
        PIC32_COPY $pw_mask10, 32, 0
        %define pw_mask10 (rsp + pic32_sb_ff_vvc_sao_band_filter_80_10_avx2 + 0 + stack_offset - pic32_so_ff_vvc_sao_band_filter_80_10_avx2 + pic32_depth * gprsize)
    %else
        %undef pw_mask10
        %undef pic32_on_pw_mask10
        %undef pic32_sb_ff_vvc_sao_band_filter_80_10_avx2
        %undef pic32_so_ff_vvc_sao_band_filter_80_10_avx2
    %endif
%endmacro

%define pic32_stksize_ff_vvc_sao_band_filter_96_10_avx2 32
%macro pic32_stk_ff_vvc_sao_band_filter_96_10_avx2 1
    %if %1
        %assign pic32_sb_ff_vvc_sao_band_filter_96_10_avx2 pic32_stk_base
        %assign pic32_so_ff_vvc_sao_band_filter_96_10_avx2 pic32_so
        PIC32_COPY $pw_mask10, 32, 0
        %define pw_mask10 (rsp + pic32_sb_ff_vvc_sao_band_filter_96_10_avx2 + 0 + stack_offset - pic32_so_ff_vvc_sao_band_filter_96_10_avx2 + pic32_depth * gprsize)
    %else
        %undef pw_mask10
        %undef pic32_on_pw_mask10
        %undef pic32_sb_ff_vvc_sao_band_filter_96_10_avx2
        %undef pic32_so_ff_vvc_sao_band_filter_96_10_avx2
    %endif
%endmacro

%define pic32_stksize_ff_vvc_sao_band_filter_112_10_avx2 32
%macro pic32_stk_ff_vvc_sao_band_filter_112_10_avx2 1
    %if %1
        %assign pic32_sb_ff_vvc_sao_band_filter_112_10_avx2 pic32_stk_base
        %assign pic32_so_ff_vvc_sao_band_filter_112_10_avx2 pic32_so
        PIC32_COPY $pw_mask10, 32, 0
        %define pw_mask10 (rsp + pic32_sb_ff_vvc_sao_band_filter_112_10_avx2 + 0 + stack_offset - pic32_so_ff_vvc_sao_band_filter_112_10_avx2 + pic32_depth * gprsize)
    %else
        %undef pw_mask10
        %undef pic32_on_pw_mask10
        %undef pic32_sb_ff_vvc_sao_band_filter_112_10_avx2
        %undef pic32_so_ff_vvc_sao_band_filter_112_10_avx2
    %endif
%endmacro

%define pic32_stksize_ff_vvc_sao_band_filter_128_10_avx2 32
%macro pic32_stk_ff_vvc_sao_band_filter_128_10_avx2 1
    %if %1
        %assign pic32_sb_ff_vvc_sao_band_filter_128_10_avx2 pic32_stk_base
        %assign pic32_so_ff_vvc_sao_band_filter_128_10_avx2 pic32_so
        PIC32_COPY $pw_mask10, 32, 0
        %define pw_mask10 (rsp + pic32_sb_ff_vvc_sao_band_filter_128_10_avx2 + 0 + stack_offset - pic32_so_ff_vvc_sao_band_filter_128_10_avx2 + pic32_depth * gprsize)
    %else
        %undef pw_mask10
        %undef pic32_on_pw_mask10
        %undef pic32_sb_ff_vvc_sao_band_filter_128_10_avx2
        %undef pic32_so_ff_vvc_sao_band_filter_128_10_avx2
    %endif
%endmacro

%define pic32_stksize_ff_vvc_sao_band_filter_16_12_avx2 32
%macro pic32_stk_ff_vvc_sao_band_filter_16_12_avx2 1
    %if %1
        %assign pic32_sb_ff_vvc_sao_band_filter_16_12_avx2 pic32_stk_base
        %assign pic32_so_ff_vvc_sao_band_filter_16_12_avx2 pic32_so
        PIC32_COPY $pw_mask12, 32, 0
        %define pw_mask12 (rsp + pic32_sb_ff_vvc_sao_band_filter_16_12_avx2 + 0 + stack_offset - pic32_so_ff_vvc_sao_band_filter_16_12_avx2 + pic32_depth * gprsize)
    %else
        %undef pw_mask12
        %undef pic32_on_pw_mask12
        %undef pic32_sb_ff_vvc_sao_band_filter_16_12_avx2
        %undef pic32_so_ff_vvc_sao_band_filter_16_12_avx2
    %endif
%endmacro

%define pic32_stksize_ff_vvc_sao_band_filter_32_12_avx2 32
%macro pic32_stk_ff_vvc_sao_band_filter_32_12_avx2 1
    %if %1
        %assign pic32_sb_ff_vvc_sao_band_filter_32_12_avx2 pic32_stk_base
        %assign pic32_so_ff_vvc_sao_band_filter_32_12_avx2 pic32_so
        PIC32_COPY $pw_mask12, 32, 0
        %define pw_mask12 (rsp + pic32_sb_ff_vvc_sao_band_filter_32_12_avx2 + 0 + stack_offset - pic32_so_ff_vvc_sao_band_filter_32_12_avx2 + pic32_depth * gprsize)
    %else
        %undef pw_mask12
        %undef pic32_on_pw_mask12
        %undef pic32_sb_ff_vvc_sao_band_filter_32_12_avx2
        %undef pic32_so_ff_vvc_sao_band_filter_32_12_avx2
    %endif
%endmacro

%define pic32_stksize_ff_vvc_sao_band_filter_48_12_avx2 32
%macro pic32_stk_ff_vvc_sao_band_filter_48_12_avx2 1
    %if %1
        %assign pic32_sb_ff_vvc_sao_band_filter_48_12_avx2 pic32_stk_base
        %assign pic32_so_ff_vvc_sao_band_filter_48_12_avx2 pic32_so
        PIC32_COPY $pw_mask12, 32, 0
        %define pw_mask12 (rsp + pic32_sb_ff_vvc_sao_band_filter_48_12_avx2 + 0 + stack_offset - pic32_so_ff_vvc_sao_band_filter_48_12_avx2 + pic32_depth * gprsize)
    %else
        %undef pw_mask12
        %undef pic32_on_pw_mask12
        %undef pic32_sb_ff_vvc_sao_band_filter_48_12_avx2
        %undef pic32_so_ff_vvc_sao_band_filter_48_12_avx2
    %endif
%endmacro

%define pic32_stksize_ff_vvc_sao_band_filter_64_12_avx2 32
%macro pic32_stk_ff_vvc_sao_band_filter_64_12_avx2 1
    %if %1
        %assign pic32_sb_ff_vvc_sao_band_filter_64_12_avx2 pic32_stk_base
        %assign pic32_so_ff_vvc_sao_band_filter_64_12_avx2 pic32_so
        PIC32_COPY $pw_mask12, 32, 0
        %define pw_mask12 (rsp + pic32_sb_ff_vvc_sao_band_filter_64_12_avx2 + 0 + stack_offset - pic32_so_ff_vvc_sao_band_filter_64_12_avx2 + pic32_depth * gprsize)
    %else
        %undef pw_mask12
        %undef pic32_on_pw_mask12
        %undef pic32_sb_ff_vvc_sao_band_filter_64_12_avx2
        %undef pic32_so_ff_vvc_sao_band_filter_64_12_avx2
    %endif
%endmacro

%define pic32_stksize_ff_vvc_sao_band_filter_80_12_avx2 32
%macro pic32_stk_ff_vvc_sao_band_filter_80_12_avx2 1
    %if %1
        %assign pic32_sb_ff_vvc_sao_band_filter_80_12_avx2 pic32_stk_base
        %assign pic32_so_ff_vvc_sao_band_filter_80_12_avx2 pic32_so
        PIC32_COPY $pw_mask12, 32, 0
        %define pw_mask12 (rsp + pic32_sb_ff_vvc_sao_band_filter_80_12_avx2 + 0 + stack_offset - pic32_so_ff_vvc_sao_band_filter_80_12_avx2 + pic32_depth * gprsize)
    %else
        %undef pw_mask12
        %undef pic32_on_pw_mask12
        %undef pic32_sb_ff_vvc_sao_band_filter_80_12_avx2
        %undef pic32_so_ff_vvc_sao_band_filter_80_12_avx2
    %endif
%endmacro

%define pic32_stksize_ff_vvc_sao_band_filter_96_12_avx2 32
%macro pic32_stk_ff_vvc_sao_band_filter_96_12_avx2 1
    %if %1
        %assign pic32_sb_ff_vvc_sao_band_filter_96_12_avx2 pic32_stk_base
        %assign pic32_so_ff_vvc_sao_band_filter_96_12_avx2 pic32_so
        PIC32_COPY $pw_mask12, 32, 0
        %define pw_mask12 (rsp + pic32_sb_ff_vvc_sao_band_filter_96_12_avx2 + 0 + stack_offset - pic32_so_ff_vvc_sao_band_filter_96_12_avx2 + pic32_depth * gprsize)
    %else
        %undef pw_mask12
        %undef pic32_on_pw_mask12
        %undef pic32_sb_ff_vvc_sao_band_filter_96_12_avx2
        %undef pic32_so_ff_vvc_sao_band_filter_96_12_avx2
    %endif
%endmacro

%define pic32_stksize_ff_vvc_sao_band_filter_112_12_avx2 32
%macro pic32_stk_ff_vvc_sao_band_filter_112_12_avx2 1
    %if %1
        %assign pic32_sb_ff_vvc_sao_band_filter_112_12_avx2 pic32_stk_base
        %assign pic32_so_ff_vvc_sao_band_filter_112_12_avx2 pic32_so
        PIC32_COPY $pw_mask12, 32, 0
        %define pw_mask12 (rsp + pic32_sb_ff_vvc_sao_band_filter_112_12_avx2 + 0 + stack_offset - pic32_so_ff_vvc_sao_band_filter_112_12_avx2 + pic32_depth * gprsize)
    %else
        %undef pw_mask12
        %undef pic32_on_pw_mask12
        %undef pic32_sb_ff_vvc_sao_band_filter_112_12_avx2
        %undef pic32_so_ff_vvc_sao_band_filter_112_12_avx2
    %endif
%endmacro

%define pic32_stksize_ff_vvc_sao_band_filter_128_12_avx2 32
%macro pic32_stk_ff_vvc_sao_band_filter_128_12_avx2 1
    %if %1
        %assign pic32_sb_ff_vvc_sao_band_filter_128_12_avx2 pic32_stk_base
        %assign pic32_so_ff_vvc_sao_band_filter_128_12_avx2 pic32_so
        PIC32_COPY $pw_mask12, 32, 0
        %define pw_mask12 (rsp + pic32_sb_ff_vvc_sao_band_filter_128_12_avx2 + 0 + stack_offset - pic32_so_ff_vvc_sao_band_filter_128_12_avx2 + pic32_depth * gprsize)
    %else
        %undef pw_mask12
        %undef pic32_on_pw_mask12
        %undef pic32_sb_ff_vvc_sao_band_filter_128_12_avx2
        %undef pic32_so_ff_vvc_sao_band_filter_128_12_avx2
    %endif
%endmacro

%define pic32_stksize_ff_vvc_sao_edge_filter_16_10_avx2 176
%macro pic32_stk_ff_vvc_sao_edge_filter_16_10_avx2 1
    %if %1
        %assign pic32_sb_ff_vvc_sao_edge_filter_16_10_avx2 pic32_stk_base
        %assign pic32_so_ff_vvc_sao_edge_filter_16_10_avx2 pic32_so
        PIC32_COPY $pb_eo, 16, 0
        %define pb_eo (rsp + pic32_sb_ff_vvc_sao_edge_filter_16_10_avx2 + 0 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_16_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_m2, 32, 16
        %define pw_m2 (rsp + pic32_sb_ff_vvc_sao_edge_filter_16_10_avx2 + 16 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_16_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_m1, 32, 48
        %define pw_m1 (rsp + pic32_sb_ff_vvc_sao_edge_filter_16_10_avx2 + 48 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_16_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_1, 32, 80
        %define pw_1 (rsp + pic32_sb_ff_vvc_sao_edge_filter_16_10_avx2 + 80 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_16_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_2, 32, 112
        %define pw_2 (rsp + pic32_sb_ff_vvc_sao_edge_filter_16_10_avx2 + 112 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_16_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_mask10, 32, 144
        %define pw_mask10 (rsp + pic32_sb_ff_vvc_sao_edge_filter_16_10_avx2 + 144 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_16_10_avx2 + pic32_depth * gprsize)
    %else
        %undef pb_eo
        %undef pic32_on_pb_eo
        %undef pw_m2
        %undef pic32_on_pw_m2
        %define pw_m1 (pic32_reg + ff_pw_m1 - hxffmpeg_pic32_anchor)
        %define pw_1 (pic32_reg + ff_pw_1 - hxffmpeg_pic32_anchor)
        %define pw_2 (pic32_reg + ff_pw_2 - hxffmpeg_pic32_anchor)
        %undef pw_mask10
        %undef pic32_on_pw_mask10
        %undef pic32_sb_ff_vvc_sao_edge_filter_16_10_avx2
        %undef pic32_so_ff_vvc_sao_edge_filter_16_10_avx2
    %endif
%endmacro

%define pic32_stksize_ff_vvc_sao_edge_filter_32_10_avx2 176
%macro pic32_stk_ff_vvc_sao_edge_filter_32_10_avx2 1
    %if %1
        %assign pic32_sb_ff_vvc_sao_edge_filter_32_10_avx2 pic32_stk_base
        %assign pic32_so_ff_vvc_sao_edge_filter_32_10_avx2 pic32_so
        PIC32_COPY $pb_eo, 16, 0
        %define pb_eo (rsp + pic32_sb_ff_vvc_sao_edge_filter_32_10_avx2 + 0 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_32_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_m2, 32, 16
        %define pw_m2 (rsp + pic32_sb_ff_vvc_sao_edge_filter_32_10_avx2 + 16 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_32_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_m1, 32, 48
        %define pw_m1 (rsp + pic32_sb_ff_vvc_sao_edge_filter_32_10_avx2 + 48 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_32_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_1, 32, 80
        %define pw_1 (rsp + pic32_sb_ff_vvc_sao_edge_filter_32_10_avx2 + 80 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_32_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_2, 32, 112
        %define pw_2 (rsp + pic32_sb_ff_vvc_sao_edge_filter_32_10_avx2 + 112 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_32_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_mask10, 32, 144
        %define pw_mask10 (rsp + pic32_sb_ff_vvc_sao_edge_filter_32_10_avx2 + 144 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_32_10_avx2 + pic32_depth * gprsize)
    %else
        %undef pb_eo
        %undef pic32_on_pb_eo
        %undef pw_m2
        %undef pic32_on_pw_m2
        %define pw_m1 (pic32_reg + ff_pw_m1 - hxffmpeg_pic32_anchor)
        %define pw_1 (pic32_reg + ff_pw_1 - hxffmpeg_pic32_anchor)
        %define pw_2 (pic32_reg + ff_pw_2 - hxffmpeg_pic32_anchor)
        %undef pw_mask10
        %undef pic32_on_pw_mask10
        %undef pic32_sb_ff_vvc_sao_edge_filter_32_10_avx2
        %undef pic32_so_ff_vvc_sao_edge_filter_32_10_avx2
    %endif
%endmacro

%define pic32_stksize_ff_vvc_sao_edge_filter_48_10_avx2 176
%macro pic32_stk_ff_vvc_sao_edge_filter_48_10_avx2 1
    %if %1
        %assign pic32_sb_ff_vvc_sao_edge_filter_48_10_avx2 pic32_stk_base
        %assign pic32_so_ff_vvc_sao_edge_filter_48_10_avx2 pic32_so
        PIC32_COPY $pb_eo, 16, 0
        %define pb_eo (rsp + pic32_sb_ff_vvc_sao_edge_filter_48_10_avx2 + 0 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_48_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_m2, 32, 16
        %define pw_m2 (rsp + pic32_sb_ff_vvc_sao_edge_filter_48_10_avx2 + 16 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_48_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_m1, 32, 48
        %define pw_m1 (rsp + pic32_sb_ff_vvc_sao_edge_filter_48_10_avx2 + 48 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_48_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_1, 32, 80
        %define pw_1 (rsp + pic32_sb_ff_vvc_sao_edge_filter_48_10_avx2 + 80 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_48_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_2, 32, 112
        %define pw_2 (rsp + pic32_sb_ff_vvc_sao_edge_filter_48_10_avx2 + 112 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_48_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_mask10, 32, 144
        %define pw_mask10 (rsp + pic32_sb_ff_vvc_sao_edge_filter_48_10_avx2 + 144 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_48_10_avx2 + pic32_depth * gprsize)
    %else
        %undef pb_eo
        %undef pic32_on_pb_eo
        %undef pw_m2
        %undef pic32_on_pw_m2
        %define pw_m1 (pic32_reg + ff_pw_m1 - hxffmpeg_pic32_anchor)
        %define pw_1 (pic32_reg + ff_pw_1 - hxffmpeg_pic32_anchor)
        %define pw_2 (pic32_reg + ff_pw_2 - hxffmpeg_pic32_anchor)
        %undef pw_mask10
        %undef pic32_on_pw_mask10
        %undef pic32_sb_ff_vvc_sao_edge_filter_48_10_avx2
        %undef pic32_so_ff_vvc_sao_edge_filter_48_10_avx2
    %endif
%endmacro

%define pic32_stksize_ff_vvc_sao_edge_filter_64_10_avx2 176
%macro pic32_stk_ff_vvc_sao_edge_filter_64_10_avx2 1
    %if %1
        %assign pic32_sb_ff_vvc_sao_edge_filter_64_10_avx2 pic32_stk_base
        %assign pic32_so_ff_vvc_sao_edge_filter_64_10_avx2 pic32_so
        PIC32_COPY $pb_eo, 16, 0
        %define pb_eo (rsp + pic32_sb_ff_vvc_sao_edge_filter_64_10_avx2 + 0 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_64_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_m2, 32, 16
        %define pw_m2 (rsp + pic32_sb_ff_vvc_sao_edge_filter_64_10_avx2 + 16 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_64_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_m1, 32, 48
        %define pw_m1 (rsp + pic32_sb_ff_vvc_sao_edge_filter_64_10_avx2 + 48 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_64_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_1, 32, 80
        %define pw_1 (rsp + pic32_sb_ff_vvc_sao_edge_filter_64_10_avx2 + 80 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_64_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_2, 32, 112
        %define pw_2 (rsp + pic32_sb_ff_vvc_sao_edge_filter_64_10_avx2 + 112 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_64_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_mask10, 32, 144
        %define pw_mask10 (rsp + pic32_sb_ff_vvc_sao_edge_filter_64_10_avx2 + 144 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_64_10_avx2 + pic32_depth * gprsize)
    %else
        %undef pb_eo
        %undef pic32_on_pb_eo
        %undef pw_m2
        %undef pic32_on_pw_m2
        %define pw_m1 (pic32_reg + ff_pw_m1 - hxffmpeg_pic32_anchor)
        %define pw_1 (pic32_reg + ff_pw_1 - hxffmpeg_pic32_anchor)
        %define pw_2 (pic32_reg + ff_pw_2 - hxffmpeg_pic32_anchor)
        %undef pw_mask10
        %undef pic32_on_pw_mask10
        %undef pic32_sb_ff_vvc_sao_edge_filter_64_10_avx2
        %undef pic32_so_ff_vvc_sao_edge_filter_64_10_avx2
    %endif
%endmacro

%define pic32_stksize_ff_vvc_sao_edge_filter_80_10_avx2 176
%macro pic32_stk_ff_vvc_sao_edge_filter_80_10_avx2 1
    %if %1
        %assign pic32_sb_ff_vvc_sao_edge_filter_80_10_avx2 pic32_stk_base
        %assign pic32_so_ff_vvc_sao_edge_filter_80_10_avx2 pic32_so
        PIC32_COPY $pb_eo, 16, 0
        %define pb_eo (rsp + pic32_sb_ff_vvc_sao_edge_filter_80_10_avx2 + 0 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_80_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_m2, 32, 16
        %define pw_m2 (rsp + pic32_sb_ff_vvc_sao_edge_filter_80_10_avx2 + 16 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_80_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_m1, 32, 48
        %define pw_m1 (rsp + pic32_sb_ff_vvc_sao_edge_filter_80_10_avx2 + 48 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_80_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_1, 32, 80
        %define pw_1 (rsp + pic32_sb_ff_vvc_sao_edge_filter_80_10_avx2 + 80 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_80_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_2, 32, 112
        %define pw_2 (rsp + pic32_sb_ff_vvc_sao_edge_filter_80_10_avx2 + 112 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_80_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_mask10, 32, 144
        %define pw_mask10 (rsp + pic32_sb_ff_vvc_sao_edge_filter_80_10_avx2 + 144 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_80_10_avx2 + pic32_depth * gprsize)
    %else
        %undef pb_eo
        %undef pic32_on_pb_eo
        %undef pw_m2
        %undef pic32_on_pw_m2
        %define pw_m1 (pic32_reg + ff_pw_m1 - hxffmpeg_pic32_anchor)
        %define pw_1 (pic32_reg + ff_pw_1 - hxffmpeg_pic32_anchor)
        %define pw_2 (pic32_reg + ff_pw_2 - hxffmpeg_pic32_anchor)
        %undef pw_mask10
        %undef pic32_on_pw_mask10
        %undef pic32_sb_ff_vvc_sao_edge_filter_80_10_avx2
        %undef pic32_so_ff_vvc_sao_edge_filter_80_10_avx2
    %endif
%endmacro

%define pic32_stksize_ff_vvc_sao_edge_filter_96_10_avx2 176
%macro pic32_stk_ff_vvc_sao_edge_filter_96_10_avx2 1
    %if %1
        %assign pic32_sb_ff_vvc_sao_edge_filter_96_10_avx2 pic32_stk_base
        %assign pic32_so_ff_vvc_sao_edge_filter_96_10_avx2 pic32_so
        PIC32_COPY $pb_eo, 16, 0
        %define pb_eo (rsp + pic32_sb_ff_vvc_sao_edge_filter_96_10_avx2 + 0 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_96_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_m2, 32, 16
        %define pw_m2 (rsp + pic32_sb_ff_vvc_sao_edge_filter_96_10_avx2 + 16 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_96_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_m1, 32, 48
        %define pw_m1 (rsp + pic32_sb_ff_vvc_sao_edge_filter_96_10_avx2 + 48 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_96_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_1, 32, 80
        %define pw_1 (rsp + pic32_sb_ff_vvc_sao_edge_filter_96_10_avx2 + 80 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_96_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_2, 32, 112
        %define pw_2 (rsp + pic32_sb_ff_vvc_sao_edge_filter_96_10_avx2 + 112 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_96_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_mask10, 32, 144
        %define pw_mask10 (rsp + pic32_sb_ff_vvc_sao_edge_filter_96_10_avx2 + 144 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_96_10_avx2 + pic32_depth * gprsize)
    %else
        %undef pb_eo
        %undef pic32_on_pb_eo
        %undef pw_m2
        %undef pic32_on_pw_m2
        %define pw_m1 (pic32_reg + ff_pw_m1 - hxffmpeg_pic32_anchor)
        %define pw_1 (pic32_reg + ff_pw_1 - hxffmpeg_pic32_anchor)
        %define pw_2 (pic32_reg + ff_pw_2 - hxffmpeg_pic32_anchor)
        %undef pw_mask10
        %undef pic32_on_pw_mask10
        %undef pic32_sb_ff_vvc_sao_edge_filter_96_10_avx2
        %undef pic32_so_ff_vvc_sao_edge_filter_96_10_avx2
    %endif
%endmacro

%define pic32_stksize_ff_vvc_sao_edge_filter_112_10_avx2 176
%macro pic32_stk_ff_vvc_sao_edge_filter_112_10_avx2 1
    %if %1
        %assign pic32_sb_ff_vvc_sao_edge_filter_112_10_avx2 pic32_stk_base
        %assign pic32_so_ff_vvc_sao_edge_filter_112_10_avx2 pic32_so
        PIC32_COPY $pb_eo, 16, 0
        %define pb_eo (rsp + pic32_sb_ff_vvc_sao_edge_filter_112_10_avx2 + 0 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_112_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_m2, 32, 16
        %define pw_m2 (rsp + pic32_sb_ff_vvc_sao_edge_filter_112_10_avx2 + 16 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_112_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_m1, 32, 48
        %define pw_m1 (rsp + pic32_sb_ff_vvc_sao_edge_filter_112_10_avx2 + 48 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_112_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_1, 32, 80
        %define pw_1 (rsp + pic32_sb_ff_vvc_sao_edge_filter_112_10_avx2 + 80 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_112_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_2, 32, 112
        %define pw_2 (rsp + pic32_sb_ff_vvc_sao_edge_filter_112_10_avx2 + 112 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_112_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_mask10, 32, 144
        %define pw_mask10 (rsp + pic32_sb_ff_vvc_sao_edge_filter_112_10_avx2 + 144 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_112_10_avx2 + pic32_depth * gprsize)
    %else
        %undef pb_eo
        %undef pic32_on_pb_eo
        %undef pw_m2
        %undef pic32_on_pw_m2
        %define pw_m1 (pic32_reg + ff_pw_m1 - hxffmpeg_pic32_anchor)
        %define pw_1 (pic32_reg + ff_pw_1 - hxffmpeg_pic32_anchor)
        %define pw_2 (pic32_reg + ff_pw_2 - hxffmpeg_pic32_anchor)
        %undef pw_mask10
        %undef pic32_on_pw_mask10
        %undef pic32_sb_ff_vvc_sao_edge_filter_112_10_avx2
        %undef pic32_so_ff_vvc_sao_edge_filter_112_10_avx2
    %endif
%endmacro

%define pic32_stksize_ff_vvc_sao_edge_filter_128_10_avx2 176
%macro pic32_stk_ff_vvc_sao_edge_filter_128_10_avx2 1
    %if %1
        %assign pic32_sb_ff_vvc_sao_edge_filter_128_10_avx2 pic32_stk_base
        %assign pic32_so_ff_vvc_sao_edge_filter_128_10_avx2 pic32_so
        PIC32_COPY $pb_eo, 16, 0
        %define pb_eo (rsp + pic32_sb_ff_vvc_sao_edge_filter_128_10_avx2 + 0 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_128_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_m2, 32, 16
        %define pw_m2 (rsp + pic32_sb_ff_vvc_sao_edge_filter_128_10_avx2 + 16 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_128_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_m1, 32, 48
        %define pw_m1 (rsp + pic32_sb_ff_vvc_sao_edge_filter_128_10_avx2 + 48 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_128_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_1, 32, 80
        %define pw_1 (rsp + pic32_sb_ff_vvc_sao_edge_filter_128_10_avx2 + 80 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_128_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_2, 32, 112
        %define pw_2 (rsp + pic32_sb_ff_vvc_sao_edge_filter_128_10_avx2 + 112 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_128_10_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_mask10, 32, 144
        %define pw_mask10 (rsp + pic32_sb_ff_vvc_sao_edge_filter_128_10_avx2 + 144 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_128_10_avx2 + pic32_depth * gprsize)
    %else
        %undef pb_eo
        %undef pic32_on_pb_eo
        %undef pw_m2
        %undef pic32_on_pw_m2
        %define pw_m1 (pic32_reg + ff_pw_m1 - hxffmpeg_pic32_anchor)
        %define pw_1 (pic32_reg + ff_pw_1 - hxffmpeg_pic32_anchor)
        %define pw_2 (pic32_reg + ff_pw_2 - hxffmpeg_pic32_anchor)
        %undef pw_mask10
        %undef pic32_on_pw_mask10
        %undef pic32_sb_ff_vvc_sao_edge_filter_128_10_avx2
        %undef pic32_so_ff_vvc_sao_edge_filter_128_10_avx2
    %endif
%endmacro

%define pic32_stksize_ff_vvc_sao_edge_filter_16_12_avx2 176
%macro pic32_stk_ff_vvc_sao_edge_filter_16_12_avx2 1
    %if %1
        %assign pic32_sb_ff_vvc_sao_edge_filter_16_12_avx2 pic32_stk_base
        %assign pic32_so_ff_vvc_sao_edge_filter_16_12_avx2 pic32_so
        PIC32_COPY $pb_eo, 16, 0
        %define pb_eo (rsp + pic32_sb_ff_vvc_sao_edge_filter_16_12_avx2 + 0 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_16_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_m2, 32, 16
        %define pw_m2 (rsp + pic32_sb_ff_vvc_sao_edge_filter_16_12_avx2 + 16 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_16_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_m1, 32, 48
        %define pw_m1 (rsp + pic32_sb_ff_vvc_sao_edge_filter_16_12_avx2 + 48 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_16_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_1, 32, 80
        %define pw_1 (rsp + pic32_sb_ff_vvc_sao_edge_filter_16_12_avx2 + 80 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_16_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_2, 32, 112
        %define pw_2 (rsp + pic32_sb_ff_vvc_sao_edge_filter_16_12_avx2 + 112 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_16_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_mask12, 32, 144
        %define pw_mask12 (rsp + pic32_sb_ff_vvc_sao_edge_filter_16_12_avx2 + 144 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_16_12_avx2 + pic32_depth * gprsize)
    %else
        %undef pb_eo
        %undef pic32_on_pb_eo
        %undef pw_m2
        %undef pic32_on_pw_m2
        %define pw_m1 (pic32_reg + ff_pw_m1 - hxffmpeg_pic32_anchor)
        %define pw_1 (pic32_reg + ff_pw_1 - hxffmpeg_pic32_anchor)
        %define pw_2 (pic32_reg + ff_pw_2 - hxffmpeg_pic32_anchor)
        %undef pw_mask12
        %undef pic32_on_pw_mask12
        %undef pic32_sb_ff_vvc_sao_edge_filter_16_12_avx2
        %undef pic32_so_ff_vvc_sao_edge_filter_16_12_avx2
    %endif
%endmacro

%define pic32_stksize_ff_vvc_sao_edge_filter_32_12_avx2 176
%macro pic32_stk_ff_vvc_sao_edge_filter_32_12_avx2 1
    %if %1
        %assign pic32_sb_ff_vvc_sao_edge_filter_32_12_avx2 pic32_stk_base
        %assign pic32_so_ff_vvc_sao_edge_filter_32_12_avx2 pic32_so
        PIC32_COPY $pb_eo, 16, 0
        %define pb_eo (rsp + pic32_sb_ff_vvc_sao_edge_filter_32_12_avx2 + 0 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_32_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_m2, 32, 16
        %define pw_m2 (rsp + pic32_sb_ff_vvc_sao_edge_filter_32_12_avx2 + 16 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_32_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_m1, 32, 48
        %define pw_m1 (rsp + pic32_sb_ff_vvc_sao_edge_filter_32_12_avx2 + 48 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_32_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_1, 32, 80
        %define pw_1 (rsp + pic32_sb_ff_vvc_sao_edge_filter_32_12_avx2 + 80 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_32_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_2, 32, 112
        %define pw_2 (rsp + pic32_sb_ff_vvc_sao_edge_filter_32_12_avx2 + 112 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_32_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_mask12, 32, 144
        %define pw_mask12 (rsp + pic32_sb_ff_vvc_sao_edge_filter_32_12_avx2 + 144 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_32_12_avx2 + pic32_depth * gprsize)
    %else
        %undef pb_eo
        %undef pic32_on_pb_eo
        %undef pw_m2
        %undef pic32_on_pw_m2
        %define pw_m1 (pic32_reg + ff_pw_m1 - hxffmpeg_pic32_anchor)
        %define pw_1 (pic32_reg + ff_pw_1 - hxffmpeg_pic32_anchor)
        %define pw_2 (pic32_reg + ff_pw_2 - hxffmpeg_pic32_anchor)
        %undef pw_mask12
        %undef pic32_on_pw_mask12
        %undef pic32_sb_ff_vvc_sao_edge_filter_32_12_avx2
        %undef pic32_so_ff_vvc_sao_edge_filter_32_12_avx2
    %endif
%endmacro

%define pic32_stksize_ff_vvc_sao_edge_filter_48_12_avx2 176
%macro pic32_stk_ff_vvc_sao_edge_filter_48_12_avx2 1
    %if %1
        %assign pic32_sb_ff_vvc_sao_edge_filter_48_12_avx2 pic32_stk_base
        %assign pic32_so_ff_vvc_sao_edge_filter_48_12_avx2 pic32_so
        PIC32_COPY $pb_eo, 16, 0
        %define pb_eo (rsp + pic32_sb_ff_vvc_sao_edge_filter_48_12_avx2 + 0 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_48_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_m2, 32, 16
        %define pw_m2 (rsp + pic32_sb_ff_vvc_sao_edge_filter_48_12_avx2 + 16 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_48_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_m1, 32, 48
        %define pw_m1 (rsp + pic32_sb_ff_vvc_sao_edge_filter_48_12_avx2 + 48 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_48_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_1, 32, 80
        %define pw_1 (rsp + pic32_sb_ff_vvc_sao_edge_filter_48_12_avx2 + 80 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_48_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_2, 32, 112
        %define pw_2 (rsp + pic32_sb_ff_vvc_sao_edge_filter_48_12_avx2 + 112 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_48_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_mask12, 32, 144
        %define pw_mask12 (rsp + pic32_sb_ff_vvc_sao_edge_filter_48_12_avx2 + 144 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_48_12_avx2 + pic32_depth * gprsize)
    %else
        %undef pb_eo
        %undef pic32_on_pb_eo
        %undef pw_m2
        %undef pic32_on_pw_m2
        %define pw_m1 (pic32_reg + ff_pw_m1 - hxffmpeg_pic32_anchor)
        %define pw_1 (pic32_reg + ff_pw_1 - hxffmpeg_pic32_anchor)
        %define pw_2 (pic32_reg + ff_pw_2 - hxffmpeg_pic32_anchor)
        %undef pw_mask12
        %undef pic32_on_pw_mask12
        %undef pic32_sb_ff_vvc_sao_edge_filter_48_12_avx2
        %undef pic32_so_ff_vvc_sao_edge_filter_48_12_avx2
    %endif
%endmacro

%define pic32_stksize_ff_vvc_sao_edge_filter_64_12_avx2 176
%macro pic32_stk_ff_vvc_sao_edge_filter_64_12_avx2 1
    %if %1
        %assign pic32_sb_ff_vvc_sao_edge_filter_64_12_avx2 pic32_stk_base
        %assign pic32_so_ff_vvc_sao_edge_filter_64_12_avx2 pic32_so
        PIC32_COPY $pb_eo, 16, 0
        %define pb_eo (rsp + pic32_sb_ff_vvc_sao_edge_filter_64_12_avx2 + 0 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_64_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_m2, 32, 16
        %define pw_m2 (rsp + pic32_sb_ff_vvc_sao_edge_filter_64_12_avx2 + 16 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_64_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_m1, 32, 48
        %define pw_m1 (rsp + pic32_sb_ff_vvc_sao_edge_filter_64_12_avx2 + 48 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_64_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_1, 32, 80
        %define pw_1 (rsp + pic32_sb_ff_vvc_sao_edge_filter_64_12_avx2 + 80 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_64_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_2, 32, 112
        %define pw_2 (rsp + pic32_sb_ff_vvc_sao_edge_filter_64_12_avx2 + 112 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_64_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_mask12, 32, 144
        %define pw_mask12 (rsp + pic32_sb_ff_vvc_sao_edge_filter_64_12_avx2 + 144 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_64_12_avx2 + pic32_depth * gprsize)
    %else
        %undef pb_eo
        %undef pic32_on_pb_eo
        %undef pw_m2
        %undef pic32_on_pw_m2
        %define pw_m1 (pic32_reg + ff_pw_m1 - hxffmpeg_pic32_anchor)
        %define pw_1 (pic32_reg + ff_pw_1 - hxffmpeg_pic32_anchor)
        %define pw_2 (pic32_reg + ff_pw_2 - hxffmpeg_pic32_anchor)
        %undef pw_mask12
        %undef pic32_on_pw_mask12
        %undef pic32_sb_ff_vvc_sao_edge_filter_64_12_avx2
        %undef pic32_so_ff_vvc_sao_edge_filter_64_12_avx2
    %endif
%endmacro

%define pic32_stksize_ff_vvc_sao_edge_filter_80_12_avx2 176
%macro pic32_stk_ff_vvc_sao_edge_filter_80_12_avx2 1
    %if %1
        %assign pic32_sb_ff_vvc_sao_edge_filter_80_12_avx2 pic32_stk_base
        %assign pic32_so_ff_vvc_sao_edge_filter_80_12_avx2 pic32_so
        PIC32_COPY $pb_eo, 16, 0
        %define pb_eo (rsp + pic32_sb_ff_vvc_sao_edge_filter_80_12_avx2 + 0 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_80_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_m2, 32, 16
        %define pw_m2 (rsp + pic32_sb_ff_vvc_sao_edge_filter_80_12_avx2 + 16 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_80_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_m1, 32, 48
        %define pw_m1 (rsp + pic32_sb_ff_vvc_sao_edge_filter_80_12_avx2 + 48 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_80_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_1, 32, 80
        %define pw_1 (rsp + pic32_sb_ff_vvc_sao_edge_filter_80_12_avx2 + 80 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_80_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_2, 32, 112
        %define pw_2 (rsp + pic32_sb_ff_vvc_sao_edge_filter_80_12_avx2 + 112 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_80_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_mask12, 32, 144
        %define pw_mask12 (rsp + pic32_sb_ff_vvc_sao_edge_filter_80_12_avx2 + 144 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_80_12_avx2 + pic32_depth * gprsize)
    %else
        %undef pb_eo
        %undef pic32_on_pb_eo
        %undef pw_m2
        %undef pic32_on_pw_m2
        %define pw_m1 (pic32_reg + ff_pw_m1 - hxffmpeg_pic32_anchor)
        %define pw_1 (pic32_reg + ff_pw_1 - hxffmpeg_pic32_anchor)
        %define pw_2 (pic32_reg + ff_pw_2 - hxffmpeg_pic32_anchor)
        %undef pw_mask12
        %undef pic32_on_pw_mask12
        %undef pic32_sb_ff_vvc_sao_edge_filter_80_12_avx2
        %undef pic32_so_ff_vvc_sao_edge_filter_80_12_avx2
    %endif
%endmacro

%define pic32_stksize_ff_vvc_sao_edge_filter_96_12_avx2 176
%macro pic32_stk_ff_vvc_sao_edge_filter_96_12_avx2 1
    %if %1
        %assign pic32_sb_ff_vvc_sao_edge_filter_96_12_avx2 pic32_stk_base
        %assign pic32_so_ff_vvc_sao_edge_filter_96_12_avx2 pic32_so
        PIC32_COPY $pb_eo, 16, 0
        %define pb_eo (rsp + pic32_sb_ff_vvc_sao_edge_filter_96_12_avx2 + 0 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_96_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_m2, 32, 16
        %define pw_m2 (rsp + pic32_sb_ff_vvc_sao_edge_filter_96_12_avx2 + 16 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_96_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_m1, 32, 48
        %define pw_m1 (rsp + pic32_sb_ff_vvc_sao_edge_filter_96_12_avx2 + 48 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_96_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_1, 32, 80
        %define pw_1 (rsp + pic32_sb_ff_vvc_sao_edge_filter_96_12_avx2 + 80 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_96_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_2, 32, 112
        %define pw_2 (rsp + pic32_sb_ff_vvc_sao_edge_filter_96_12_avx2 + 112 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_96_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_mask12, 32, 144
        %define pw_mask12 (rsp + pic32_sb_ff_vvc_sao_edge_filter_96_12_avx2 + 144 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_96_12_avx2 + pic32_depth * gprsize)
    %else
        %undef pb_eo
        %undef pic32_on_pb_eo
        %undef pw_m2
        %undef pic32_on_pw_m2
        %define pw_m1 (pic32_reg + ff_pw_m1 - hxffmpeg_pic32_anchor)
        %define pw_1 (pic32_reg + ff_pw_1 - hxffmpeg_pic32_anchor)
        %define pw_2 (pic32_reg + ff_pw_2 - hxffmpeg_pic32_anchor)
        %undef pw_mask12
        %undef pic32_on_pw_mask12
        %undef pic32_sb_ff_vvc_sao_edge_filter_96_12_avx2
        %undef pic32_so_ff_vvc_sao_edge_filter_96_12_avx2
    %endif
%endmacro

%define pic32_stksize_ff_vvc_sao_edge_filter_112_12_avx2 176
%macro pic32_stk_ff_vvc_sao_edge_filter_112_12_avx2 1
    %if %1
        %assign pic32_sb_ff_vvc_sao_edge_filter_112_12_avx2 pic32_stk_base
        %assign pic32_so_ff_vvc_sao_edge_filter_112_12_avx2 pic32_so
        PIC32_COPY $pb_eo, 16, 0
        %define pb_eo (rsp + pic32_sb_ff_vvc_sao_edge_filter_112_12_avx2 + 0 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_112_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_m2, 32, 16
        %define pw_m2 (rsp + pic32_sb_ff_vvc_sao_edge_filter_112_12_avx2 + 16 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_112_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_m1, 32, 48
        %define pw_m1 (rsp + pic32_sb_ff_vvc_sao_edge_filter_112_12_avx2 + 48 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_112_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_1, 32, 80
        %define pw_1 (rsp + pic32_sb_ff_vvc_sao_edge_filter_112_12_avx2 + 80 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_112_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_2, 32, 112
        %define pw_2 (rsp + pic32_sb_ff_vvc_sao_edge_filter_112_12_avx2 + 112 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_112_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_mask12, 32, 144
        %define pw_mask12 (rsp + pic32_sb_ff_vvc_sao_edge_filter_112_12_avx2 + 144 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_112_12_avx2 + pic32_depth * gprsize)
    %else
        %undef pb_eo
        %undef pic32_on_pb_eo
        %undef pw_m2
        %undef pic32_on_pw_m2
        %define pw_m1 (pic32_reg + ff_pw_m1 - hxffmpeg_pic32_anchor)
        %define pw_1 (pic32_reg + ff_pw_1 - hxffmpeg_pic32_anchor)
        %define pw_2 (pic32_reg + ff_pw_2 - hxffmpeg_pic32_anchor)
        %undef pw_mask12
        %undef pic32_on_pw_mask12
        %undef pic32_sb_ff_vvc_sao_edge_filter_112_12_avx2
        %undef pic32_so_ff_vvc_sao_edge_filter_112_12_avx2
    %endif
%endmacro

%define pic32_stksize_ff_vvc_sao_edge_filter_128_12_avx2 176
%macro pic32_stk_ff_vvc_sao_edge_filter_128_12_avx2 1
    %if %1
        %assign pic32_sb_ff_vvc_sao_edge_filter_128_12_avx2 pic32_stk_base
        %assign pic32_so_ff_vvc_sao_edge_filter_128_12_avx2 pic32_so
        PIC32_COPY $pb_eo, 16, 0
        %define pb_eo (rsp + pic32_sb_ff_vvc_sao_edge_filter_128_12_avx2 + 0 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_128_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_m2, 32, 16
        %define pw_m2 (rsp + pic32_sb_ff_vvc_sao_edge_filter_128_12_avx2 + 16 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_128_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_m1, 32, 48
        %define pw_m1 (rsp + pic32_sb_ff_vvc_sao_edge_filter_128_12_avx2 + 48 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_128_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_1, 32, 80
        %define pw_1 (rsp + pic32_sb_ff_vvc_sao_edge_filter_128_12_avx2 + 80 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_128_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY ff_pw_2, 32, 112
        %define pw_2 (rsp + pic32_sb_ff_vvc_sao_edge_filter_128_12_avx2 + 112 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_128_12_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_mask12, 32, 144
        %define pw_mask12 (rsp + pic32_sb_ff_vvc_sao_edge_filter_128_12_avx2 + 144 + stack_offset - pic32_so_ff_vvc_sao_edge_filter_128_12_avx2 + pic32_depth * gprsize)
    %else
        %undef pb_eo
        %undef pic32_on_pb_eo
        %undef pw_m2
        %undef pic32_on_pw_m2
        %define pw_m1 (pic32_reg + ff_pw_m1 - hxffmpeg_pic32_anchor)
        %define pw_1 (pic32_reg + ff_pw_1 - hxffmpeg_pic32_anchor)
        %define pw_2 (pic32_reg + ff_pw_2 - hxffmpeg_pic32_anchor)
        %undef pw_mask12
        %undef pic32_on_pw_mask12
        %undef pic32_sb_ff_vvc_sao_edge_filter_128_12_avx2
        %undef pic32_so_ff_vvc_sao_edge_filter_128_12_avx2
    %endif
%endmacro

%define pic32_stksize_ff_pack_6ch_int32_to_float_u_sse2 32
%macro pic32_stk_ff_pack_6ch_int32_to_float_u_sse2 1
    %if %1
        %assign pic32_sb_ff_pack_6ch_int32_to_float_u_sse2 pic32_stk_base
        %assign pic32_so_ff_pack_6ch_int32_to_float_u_sse2 pic32_so
        PIC32_COPY $flt2pm31, 32, 0
        %define flt2pm31 (rsp + pic32_sb_ff_pack_6ch_int32_to_float_u_sse2 + 0 + stack_offset - pic32_so_ff_pack_6ch_int32_to_float_u_sse2 + pic32_depth * gprsize)
    %else
        %undef flt2pm31
        %undef pic32_on_flt2pm31
        %undef pic32_sb_ff_pack_6ch_int32_to_float_u_sse2
        %undef pic32_so_ff_pack_6ch_int32_to_float_u_sse2
    %endif
%endmacro

%define pic32_stksize_ff_pack_6ch_int32_to_float_a_sse2 32
%macro pic32_stk_ff_pack_6ch_int32_to_float_a_sse2 1
    %if %1
        %assign pic32_sb_ff_pack_6ch_int32_to_float_a_sse2 pic32_stk_base
        %assign pic32_so_ff_pack_6ch_int32_to_float_a_sse2 pic32_so
        PIC32_COPY $flt2pm31, 32, 0
        %define flt2pm31 (rsp + pic32_sb_ff_pack_6ch_int32_to_float_a_sse2 + 0 + stack_offset - pic32_so_ff_pack_6ch_int32_to_float_a_sse2 + pic32_depth * gprsize)
    %else
        %undef flt2pm31
        %undef pic32_on_flt2pm31
        %undef pic32_sb_ff_pack_6ch_int32_to_float_a_sse2
        %undef pic32_so_ff_pack_6ch_int32_to_float_a_sse2
    %endif
%endmacro

%define pic32_stksize_ff_pack_6ch_float_to_int32_u_sse2 32
%macro pic32_stk_ff_pack_6ch_float_to_int32_u_sse2 1
    %if %1
        %assign pic32_sb_ff_pack_6ch_float_to_int32_u_sse2 pic32_stk_base
        %assign pic32_so_ff_pack_6ch_float_to_int32_u_sse2 pic32_so
        PIC32_COPY $flt2p31, 32, 0
        %define flt2p31 (rsp + pic32_sb_ff_pack_6ch_float_to_int32_u_sse2 + 0 + stack_offset - pic32_so_ff_pack_6ch_float_to_int32_u_sse2 + pic32_depth * gprsize)
    %else
        %undef flt2p31
        %undef pic32_on_flt2p31
        %undef pic32_sb_ff_pack_6ch_float_to_int32_u_sse2
        %undef pic32_so_ff_pack_6ch_float_to_int32_u_sse2
    %endif
%endmacro

%define pic32_stksize_ff_pack_6ch_float_to_int32_a_sse2 32
%macro pic32_stk_ff_pack_6ch_float_to_int32_a_sse2 1
    %if %1
        %assign pic32_sb_ff_pack_6ch_float_to_int32_a_sse2 pic32_stk_base
        %assign pic32_so_ff_pack_6ch_float_to_int32_a_sse2 pic32_so
        PIC32_COPY $flt2p31, 32, 0
        %define flt2p31 (rsp + pic32_sb_ff_pack_6ch_float_to_int32_a_sse2 + 0 + stack_offset - pic32_so_ff_pack_6ch_float_to_int32_a_sse2 + pic32_depth * gprsize)
    %else
        %undef flt2p31
        %undef pic32_on_flt2p31
        %undef pic32_sb_ff_pack_6ch_float_to_int32_a_sse2
        %undef pic32_so_ff_pack_6ch_float_to_int32_a_sse2
    %endif
%endmacro

%define pic32_stksize_ff_unpack_6ch_int32_to_float_u_sse2 32
%macro pic32_stk_ff_unpack_6ch_int32_to_float_u_sse2 1
    %if %1
        %assign pic32_sb_ff_unpack_6ch_int32_to_float_u_sse2 pic32_stk_base
        %assign pic32_so_ff_unpack_6ch_int32_to_float_u_sse2 pic32_so
        PIC32_COPY $flt2pm31, 32, 0
        %define flt2pm31 (rsp + pic32_sb_ff_unpack_6ch_int32_to_float_u_sse2 + 0 + stack_offset - pic32_so_ff_unpack_6ch_int32_to_float_u_sse2 + pic32_depth * gprsize)
    %else
        %undef flt2pm31
        %undef pic32_on_flt2pm31
        %undef pic32_sb_ff_unpack_6ch_int32_to_float_u_sse2
        %undef pic32_so_ff_unpack_6ch_int32_to_float_u_sse2
    %endif
%endmacro

%define pic32_stksize_ff_unpack_6ch_int32_to_float_a_sse2 32
%macro pic32_stk_ff_unpack_6ch_int32_to_float_a_sse2 1
    %if %1
        %assign pic32_sb_ff_unpack_6ch_int32_to_float_a_sse2 pic32_stk_base
        %assign pic32_so_ff_unpack_6ch_int32_to_float_a_sse2 pic32_so
        PIC32_COPY $flt2pm31, 32, 0
        %define flt2pm31 (rsp + pic32_sb_ff_unpack_6ch_int32_to_float_a_sse2 + 0 + stack_offset - pic32_so_ff_unpack_6ch_int32_to_float_a_sse2 + pic32_depth * gprsize)
    %else
        %undef flt2pm31
        %undef pic32_on_flt2pm31
        %undef pic32_sb_ff_unpack_6ch_int32_to_float_a_sse2
        %undef pic32_so_ff_unpack_6ch_int32_to_float_a_sse2
    %endif
%endmacro

%define pic32_stksize_ff_unpack_6ch_float_to_int32_u_sse2 32
%macro pic32_stk_ff_unpack_6ch_float_to_int32_u_sse2 1
    %if %1
        %assign pic32_sb_ff_unpack_6ch_float_to_int32_u_sse2 pic32_stk_base
        %assign pic32_so_ff_unpack_6ch_float_to_int32_u_sse2 pic32_so
        PIC32_COPY $flt2p31, 32, 0
        %define flt2p31 (rsp + pic32_sb_ff_unpack_6ch_float_to_int32_u_sse2 + 0 + stack_offset - pic32_so_ff_unpack_6ch_float_to_int32_u_sse2 + pic32_depth * gprsize)
    %else
        %undef flt2p31
        %undef pic32_on_flt2p31
        %undef pic32_sb_ff_unpack_6ch_float_to_int32_u_sse2
        %undef pic32_so_ff_unpack_6ch_float_to_int32_u_sse2
    %endif
%endmacro

%define pic32_stksize_ff_unpack_6ch_float_to_int32_a_sse2 32
%macro pic32_stk_ff_unpack_6ch_float_to_int32_a_sse2 1
    %if %1
        %assign pic32_sb_ff_unpack_6ch_float_to_int32_a_sse2 pic32_stk_base
        %assign pic32_so_ff_unpack_6ch_float_to_int32_a_sse2 pic32_so
        PIC32_COPY $flt2p31, 32, 0
        %define flt2p31 (rsp + pic32_sb_ff_unpack_6ch_float_to_int32_a_sse2 + 0 + stack_offset - pic32_so_ff_unpack_6ch_float_to_int32_a_sse2 + pic32_depth * gprsize)
    %else
        %undef flt2p31
        %undef pic32_on_flt2p31
        %undef pic32_sb_ff_unpack_6ch_float_to_int32_a_sse2
        %undef pic32_so_ff_unpack_6ch_float_to_int32_a_sse2
    %endif
%endmacro

%define pic32_stksize_ff_pack_8ch_int32_to_float_u_sse2 32
%macro pic32_stk_ff_pack_8ch_int32_to_float_u_sse2 1
    %if %1
        %assign pic32_sb_ff_pack_8ch_int32_to_float_u_sse2 pic32_stk_base
        %assign pic32_so_ff_pack_8ch_int32_to_float_u_sse2 pic32_so
        PIC32_COPY $flt2pm31, 32, 0
        %define flt2pm31 (rsp + pic32_sb_ff_pack_8ch_int32_to_float_u_sse2 + 0 + stack_offset - pic32_so_ff_pack_8ch_int32_to_float_u_sse2 + pic32_depth * gprsize)
    %else
        %undef flt2pm31
        %undef pic32_on_flt2pm31
        %undef pic32_sb_ff_pack_8ch_int32_to_float_u_sse2
        %undef pic32_so_ff_pack_8ch_int32_to_float_u_sse2
    %endif
%endmacro

%define pic32_stksize_ff_pack_8ch_int32_to_float_a_sse2 32
%macro pic32_stk_ff_pack_8ch_int32_to_float_a_sse2 1
    %if %1
        %assign pic32_sb_ff_pack_8ch_int32_to_float_a_sse2 pic32_stk_base
        %assign pic32_so_ff_pack_8ch_int32_to_float_a_sse2 pic32_so
        PIC32_COPY $flt2pm31, 32, 0
        %define flt2pm31 (rsp + pic32_sb_ff_pack_8ch_int32_to_float_a_sse2 + 0 + stack_offset - pic32_so_ff_pack_8ch_int32_to_float_a_sse2 + pic32_depth * gprsize)
    %else
        %undef flt2pm31
        %undef pic32_on_flt2pm31
        %undef pic32_sb_ff_pack_8ch_int32_to_float_a_sse2
        %undef pic32_so_ff_pack_8ch_int32_to_float_a_sse2
    %endif
%endmacro

%define pic32_stksize_ff_pack_8ch_float_to_int32_u_sse2 32
%macro pic32_stk_ff_pack_8ch_float_to_int32_u_sse2 1
    %if %1
        %assign pic32_sb_ff_pack_8ch_float_to_int32_u_sse2 pic32_stk_base
        %assign pic32_so_ff_pack_8ch_float_to_int32_u_sse2 pic32_so
        PIC32_COPY $flt2p31, 32, 0
        %define flt2p31 (rsp + pic32_sb_ff_pack_8ch_float_to_int32_u_sse2 + 0 + stack_offset - pic32_so_ff_pack_8ch_float_to_int32_u_sse2 + pic32_depth * gprsize)
    %else
        %undef flt2p31
        %undef pic32_on_flt2p31
        %undef pic32_sb_ff_pack_8ch_float_to_int32_u_sse2
        %undef pic32_so_ff_pack_8ch_float_to_int32_u_sse2
    %endif
%endmacro

%define pic32_stksize_ff_pack_8ch_float_to_int32_a_sse2 32
%macro pic32_stk_ff_pack_8ch_float_to_int32_a_sse2 1
    %if %1
        %assign pic32_sb_ff_pack_8ch_float_to_int32_a_sse2 pic32_stk_base
        %assign pic32_so_ff_pack_8ch_float_to_int32_a_sse2 pic32_so
        PIC32_COPY $flt2p31, 32, 0
        %define flt2p31 (rsp + pic32_sb_ff_pack_8ch_float_to_int32_a_sse2 + 0 + stack_offset - pic32_so_ff_pack_8ch_float_to_int32_a_sse2 + pic32_depth * gprsize)
    %else
        %undef flt2p31
        %undef pic32_on_flt2p31
        %undef pic32_sb_ff_pack_8ch_float_to_int32_a_sse2
        %undef pic32_so_ff_pack_8ch_float_to_int32_a_sse2
    %endif
%endmacro

%define pic32_stksize_ff_pack_6ch_int32_to_float_u_avx 32
%macro pic32_stk_ff_pack_6ch_int32_to_float_u_avx 1
    %if %1
        %assign pic32_sb_ff_pack_6ch_int32_to_float_u_avx pic32_stk_base
        %assign pic32_so_ff_pack_6ch_int32_to_float_u_avx pic32_so
        PIC32_COPY $flt2pm31, 32, 0
        %define flt2pm31 (rsp + pic32_sb_ff_pack_6ch_int32_to_float_u_avx + 0 + stack_offset - pic32_so_ff_pack_6ch_int32_to_float_u_avx + pic32_depth * gprsize)
    %else
        %undef flt2pm31
        %undef pic32_on_flt2pm31
        %undef pic32_sb_ff_pack_6ch_int32_to_float_u_avx
        %undef pic32_so_ff_pack_6ch_int32_to_float_u_avx
    %endif
%endmacro

%define pic32_stksize_ff_pack_6ch_int32_to_float_a_avx 32
%macro pic32_stk_ff_pack_6ch_int32_to_float_a_avx 1
    %if %1
        %assign pic32_sb_ff_pack_6ch_int32_to_float_a_avx pic32_stk_base
        %assign pic32_so_ff_pack_6ch_int32_to_float_a_avx pic32_so
        PIC32_COPY $flt2pm31, 32, 0
        %define flt2pm31 (rsp + pic32_sb_ff_pack_6ch_int32_to_float_a_avx + 0 + stack_offset - pic32_so_ff_pack_6ch_int32_to_float_a_avx + pic32_depth * gprsize)
    %else
        %undef flt2pm31
        %undef pic32_on_flt2pm31
        %undef pic32_sb_ff_pack_6ch_int32_to_float_a_avx
        %undef pic32_so_ff_pack_6ch_int32_to_float_a_avx
    %endif
%endmacro

%define pic32_stksize_ff_pack_6ch_float_to_int32_u_avx 32
%macro pic32_stk_ff_pack_6ch_float_to_int32_u_avx 1
    %if %1
        %assign pic32_sb_ff_pack_6ch_float_to_int32_u_avx pic32_stk_base
        %assign pic32_so_ff_pack_6ch_float_to_int32_u_avx pic32_so
        PIC32_COPY $flt2p31, 32, 0
        %define flt2p31 (rsp + pic32_sb_ff_pack_6ch_float_to_int32_u_avx + 0 + stack_offset - pic32_so_ff_pack_6ch_float_to_int32_u_avx + pic32_depth * gprsize)
    %else
        %undef flt2p31
        %undef pic32_on_flt2p31
        %undef pic32_sb_ff_pack_6ch_float_to_int32_u_avx
        %undef pic32_so_ff_pack_6ch_float_to_int32_u_avx
    %endif
%endmacro

%define pic32_stksize_ff_pack_6ch_float_to_int32_a_avx 32
%macro pic32_stk_ff_pack_6ch_float_to_int32_a_avx 1
    %if %1
        %assign pic32_sb_ff_pack_6ch_float_to_int32_a_avx pic32_stk_base
        %assign pic32_so_ff_pack_6ch_float_to_int32_a_avx pic32_so
        PIC32_COPY $flt2p31, 32, 0
        %define flt2p31 (rsp + pic32_sb_ff_pack_6ch_float_to_int32_a_avx + 0 + stack_offset - pic32_so_ff_pack_6ch_float_to_int32_a_avx + pic32_depth * gprsize)
    %else
        %undef flt2p31
        %undef pic32_on_flt2p31
        %undef pic32_sb_ff_pack_6ch_float_to_int32_a_avx
        %undef pic32_so_ff_pack_6ch_float_to_int32_a_avx
    %endif
%endmacro

%define pic32_stksize_ff_unpack_6ch_int32_to_float_u_avx 32
%macro pic32_stk_ff_unpack_6ch_int32_to_float_u_avx 1
    %if %1
        %assign pic32_sb_ff_unpack_6ch_int32_to_float_u_avx pic32_stk_base
        %assign pic32_so_ff_unpack_6ch_int32_to_float_u_avx pic32_so
        PIC32_COPY $flt2pm31, 32, 0
        %define flt2pm31 (rsp + pic32_sb_ff_unpack_6ch_int32_to_float_u_avx + 0 + stack_offset - pic32_so_ff_unpack_6ch_int32_to_float_u_avx + pic32_depth * gprsize)
    %else
        %undef flt2pm31
        %undef pic32_on_flt2pm31
        %undef pic32_sb_ff_unpack_6ch_int32_to_float_u_avx
        %undef pic32_so_ff_unpack_6ch_int32_to_float_u_avx
    %endif
%endmacro

%define pic32_stksize_ff_unpack_6ch_int32_to_float_a_avx 32
%macro pic32_stk_ff_unpack_6ch_int32_to_float_a_avx 1
    %if %1
        %assign pic32_sb_ff_unpack_6ch_int32_to_float_a_avx pic32_stk_base
        %assign pic32_so_ff_unpack_6ch_int32_to_float_a_avx pic32_so
        PIC32_COPY $flt2pm31, 32, 0
        %define flt2pm31 (rsp + pic32_sb_ff_unpack_6ch_int32_to_float_a_avx + 0 + stack_offset - pic32_so_ff_unpack_6ch_int32_to_float_a_avx + pic32_depth * gprsize)
    %else
        %undef flt2pm31
        %undef pic32_on_flt2pm31
        %undef pic32_sb_ff_unpack_6ch_int32_to_float_a_avx
        %undef pic32_so_ff_unpack_6ch_int32_to_float_a_avx
    %endif
%endmacro

%define pic32_stksize_ff_unpack_6ch_float_to_int32_u_avx 32
%macro pic32_stk_ff_unpack_6ch_float_to_int32_u_avx 1
    %if %1
        %assign pic32_sb_ff_unpack_6ch_float_to_int32_u_avx pic32_stk_base
        %assign pic32_so_ff_unpack_6ch_float_to_int32_u_avx pic32_so
        PIC32_COPY $flt2p31, 32, 0
        %define flt2p31 (rsp + pic32_sb_ff_unpack_6ch_float_to_int32_u_avx + 0 + stack_offset - pic32_so_ff_unpack_6ch_float_to_int32_u_avx + pic32_depth * gprsize)
    %else
        %undef flt2p31
        %undef pic32_on_flt2p31
        %undef pic32_sb_ff_unpack_6ch_float_to_int32_u_avx
        %undef pic32_so_ff_unpack_6ch_float_to_int32_u_avx
    %endif
%endmacro

%define pic32_stksize_ff_unpack_6ch_float_to_int32_a_avx 32
%macro pic32_stk_ff_unpack_6ch_float_to_int32_a_avx 1
    %if %1
        %assign pic32_sb_ff_unpack_6ch_float_to_int32_a_avx pic32_stk_base
        %assign pic32_so_ff_unpack_6ch_float_to_int32_a_avx pic32_so
        PIC32_COPY $flt2p31, 32, 0
        %define flt2p31 (rsp + pic32_sb_ff_unpack_6ch_float_to_int32_a_avx + 0 + stack_offset - pic32_so_ff_unpack_6ch_float_to_int32_a_avx + pic32_depth * gprsize)
    %else
        %undef flt2p31
        %undef pic32_on_flt2p31
        %undef pic32_sb_ff_unpack_6ch_float_to_int32_a_avx
        %undef pic32_so_ff_unpack_6ch_float_to_int32_a_avx
    %endif
%endmacro

%define pic32_stksize_ff_pack_8ch_int32_to_float_u_avx 32
%macro pic32_stk_ff_pack_8ch_int32_to_float_u_avx 1
    %if %1
        %assign pic32_sb_ff_pack_8ch_int32_to_float_u_avx pic32_stk_base
        %assign pic32_so_ff_pack_8ch_int32_to_float_u_avx pic32_so
        PIC32_COPY $flt2pm31, 32, 0
        %define flt2pm31 (rsp + pic32_sb_ff_pack_8ch_int32_to_float_u_avx + 0 + stack_offset - pic32_so_ff_pack_8ch_int32_to_float_u_avx + pic32_depth * gprsize)
    %else
        %undef flt2pm31
        %undef pic32_on_flt2pm31
        %undef pic32_sb_ff_pack_8ch_int32_to_float_u_avx
        %undef pic32_so_ff_pack_8ch_int32_to_float_u_avx
    %endif
%endmacro

%define pic32_stksize_ff_pack_8ch_int32_to_float_a_avx 32
%macro pic32_stk_ff_pack_8ch_int32_to_float_a_avx 1
    %if %1
        %assign pic32_sb_ff_pack_8ch_int32_to_float_a_avx pic32_stk_base
        %assign pic32_so_ff_pack_8ch_int32_to_float_a_avx pic32_so
        PIC32_COPY $flt2pm31, 32, 0
        %define flt2pm31 (rsp + pic32_sb_ff_pack_8ch_int32_to_float_a_avx + 0 + stack_offset - pic32_so_ff_pack_8ch_int32_to_float_a_avx + pic32_depth * gprsize)
    %else
        %undef flt2pm31
        %undef pic32_on_flt2pm31
        %undef pic32_sb_ff_pack_8ch_int32_to_float_a_avx
        %undef pic32_so_ff_pack_8ch_int32_to_float_a_avx
    %endif
%endmacro

%define pic32_stksize_ff_pack_8ch_float_to_int32_u_avx 32
%macro pic32_stk_ff_pack_8ch_float_to_int32_u_avx 1
    %if %1
        %assign pic32_sb_ff_pack_8ch_float_to_int32_u_avx pic32_stk_base
        %assign pic32_so_ff_pack_8ch_float_to_int32_u_avx pic32_so
        PIC32_COPY $flt2p31, 32, 0
        %define flt2p31 (rsp + pic32_sb_ff_pack_8ch_float_to_int32_u_avx + 0 + stack_offset - pic32_so_ff_pack_8ch_float_to_int32_u_avx + pic32_depth * gprsize)
    %else
        %undef flt2p31
        %undef pic32_on_flt2p31
        %undef pic32_sb_ff_pack_8ch_float_to_int32_u_avx
        %undef pic32_so_ff_pack_8ch_float_to_int32_u_avx
    %endif
%endmacro

%define pic32_stksize_ff_pack_8ch_float_to_int32_a_avx 32
%macro pic32_stk_ff_pack_8ch_float_to_int32_a_avx 1
    %if %1
        %assign pic32_sb_ff_pack_8ch_float_to_int32_a_avx pic32_stk_base
        %assign pic32_so_ff_pack_8ch_float_to_int32_a_avx pic32_so
        PIC32_COPY $flt2p31, 32, 0
        %define flt2p31 (rsp + pic32_sb_ff_pack_8ch_float_to_int32_a_avx + 0 + stack_offset - pic32_so_ff_pack_8ch_float_to_int32_a_avx + pic32_depth * gprsize)
    %else
        %undef flt2p31
        %undef pic32_on_flt2p31
        %undef pic32_sb_ff_pack_8ch_float_to_int32_a_avx
        %undef pic32_so_ff_pack_8ch_float_to_int32_a_avx
    %endif
%endmacro

%define pic32_stksize_ff_mix_2_1_u_int16_sse2 32
%macro pic32_stk_ff_mix_2_1_u_int16_sse2 1
    %if %1
        %assign pic32_sb_ff_mix_2_1_u_int16_sse2 pic32_stk_base
        %assign pic32_so_ff_mix_2_1_u_int16_sse2 pic32_so
        PIC32_COPY $dw1, 32, 0
        %define dw1 (rsp + pic32_sb_ff_mix_2_1_u_int16_sse2 + 0 + stack_offset - pic32_so_ff_mix_2_1_u_int16_sse2 + pic32_depth * gprsize)
    %else
        %undef dw1
        %undef pic32_on_dw1
        %undef pic32_sb_ff_mix_2_1_u_int16_sse2
        %undef pic32_so_ff_mix_2_1_u_int16_sse2
    %endif
%endmacro

%define pic32_stksize_ff_mix_2_1_a_int16_sse2 32
%macro pic32_stk_ff_mix_2_1_a_int16_sse2 1
    %if %1
        %assign pic32_sb_ff_mix_2_1_a_int16_sse2 pic32_stk_base
        %assign pic32_so_ff_mix_2_1_a_int16_sse2 pic32_so
        PIC32_COPY $dw1, 32, 0
        %define dw1 (rsp + pic32_sb_ff_mix_2_1_a_int16_sse2 + 0 + stack_offset - pic32_so_ff_mix_2_1_a_int16_sse2 + pic32_depth * gprsize)
    %else
        %undef dw1
        %undef pic32_on_dw1
        %undef pic32_sb_ff_mix_2_1_a_int16_sse2
        %undef pic32_so_ff_mix_2_1_a_int16_sse2
    %endif
%endmacro

%define pic32_stksize_ff_resample_linear_float_sse 16
%macro pic32_stk_ff_resample_linear_float_sse 1
    %if %1
        %assign pic32_sb_ff_resample_linear_float_sse pic32_stk_base
        %assign pic32_so_ff_resample_linear_float_sse pic32_so
        PIC32_COPY $pf_1, 4, 0
        %define pf_1 (rsp + pic32_sb_ff_resample_linear_float_sse + 0 + stack_offset - pic32_so_ff_resample_linear_float_sse + pic32_depth * gprsize)
    %else
        %undef pf_1
        %undef pic32_on_pf_1
        %undef pic32_sb_ff_resample_linear_float_sse
        %undef pic32_so_ff_resample_linear_float_sse
    %endif
%endmacro

%define pic32_stksize_ff_resample_linear_float_avx 16
%macro pic32_stk_ff_resample_linear_float_avx 1
    %if %1
        %assign pic32_sb_ff_resample_linear_float_avx pic32_stk_base
        %assign pic32_so_ff_resample_linear_float_avx pic32_so
        PIC32_COPY $pf_1, 4, 0
        %define pf_1 (rsp + pic32_sb_ff_resample_linear_float_avx + 0 + stack_offset - pic32_so_ff_resample_linear_float_avx + pic32_depth * gprsize)
    %else
        %undef pf_1
        %undef pic32_on_pf_1
        %undef pic32_sb_ff_resample_linear_float_avx
        %undef pic32_so_ff_resample_linear_float_avx
    %endif
%endmacro

%define pic32_stksize_ff_resample_linear_float_fma3 16
%macro pic32_stk_ff_resample_linear_float_fma3 1
    %if %1
        %assign pic32_sb_ff_resample_linear_float_fma3 pic32_stk_base
        %assign pic32_so_ff_resample_linear_float_fma3 pic32_so
        PIC32_COPY $pf_1, 4, 0
        %define pf_1 (rsp + pic32_sb_ff_resample_linear_float_fma3 + 0 + stack_offset - pic32_so_ff_resample_linear_float_fma3 + pic32_depth * gprsize)
    %else
        %undef pf_1
        %undef pic32_on_pf_1
        %undef pic32_sb_ff_resample_linear_float_fma3
        %undef pic32_so_ff_resample_linear_float_fma3
    %endif
%endmacro

%define pic32_stksize_ff_resample_linear_float_fma4 16
%macro pic32_stk_ff_resample_linear_float_fma4 1
    %if %1
        %assign pic32_sb_ff_resample_linear_float_fma4 pic32_stk_base
        %assign pic32_so_ff_resample_linear_float_fma4 pic32_so
        PIC32_COPY $pf_1, 4, 0
        %define pf_1 (rsp + pic32_sb_ff_resample_linear_float_fma4 + 0 + stack_offset - pic32_so_ff_resample_linear_float_fma4 + pic32_depth * gprsize)
    %else
        %undef pf_1
        %undef pic32_on_pf_1
        %undef pic32_sb_ff_resample_linear_float_fma4
        %undef pic32_so_ff_resample_linear_float_fma4
    %endif
%endmacro

%define pic32_stksize_ff_resample_common_int16_sse2 16
%macro pic32_stk_ff_resample_common_int16_sse2 1
    %if %1
        %assign pic32_sb_ff_resample_common_int16_sse2 pic32_stk_base
        %assign pic32_so_ff_resample_common_int16_sse2 pic32_so
        PIC32_COPY $pd_0x4000, 4, 0
        %define pd_0x4000 (rsp + pic32_sb_ff_resample_common_int16_sse2 + 0 + stack_offset - pic32_so_ff_resample_common_int16_sse2 + pic32_depth * gprsize)
    %else
        %undef pd_0x4000
        %undef pic32_on_pd_0x4000
        %undef pic32_sb_ff_resample_common_int16_sse2
        %undef pic32_so_ff_resample_common_int16_sse2
    %endif
%endmacro

%define pic32_stksize_ff_resample_linear_int16_sse2 16
%macro pic32_stk_ff_resample_linear_int16_sse2 1
    %if %1
        %assign pic32_sb_ff_resample_linear_int16_sse2 pic32_stk_base
        %assign pic32_so_ff_resample_linear_int16_sse2 pic32_so
        PIC32_COPY $pd_0x4000, 4, 0
        %define pd_0x4000 (rsp + pic32_sb_ff_resample_linear_int16_sse2 + 0 + stack_offset - pic32_so_ff_resample_linear_int16_sse2 + pic32_depth * gprsize)
    %else
        %undef pd_0x4000
        %undef pic32_on_pd_0x4000
        %undef pic32_sb_ff_resample_linear_int16_sse2
        %undef pic32_so_ff_resample_linear_int16_sse2
    %endif
%endmacro

%define pic32_stksize_ff_resample_common_int16_xop 16
%macro pic32_stk_ff_resample_common_int16_xop 1
    %if %1
        %assign pic32_sb_ff_resample_common_int16_xop pic32_stk_base
        %assign pic32_so_ff_resample_common_int16_xop pic32_so
        PIC32_COPY $pd_0x4000, 4, 0
        %define pd_0x4000 (rsp + pic32_sb_ff_resample_common_int16_xop + 0 + stack_offset - pic32_so_ff_resample_common_int16_xop + pic32_depth * gprsize)
    %else
        %undef pd_0x4000
        %undef pic32_on_pd_0x4000
        %undef pic32_sb_ff_resample_common_int16_xop
        %undef pic32_so_ff_resample_common_int16_xop
    %endif
%endmacro

%define pic32_stksize_ff_resample_linear_int16_xop 16
%macro pic32_stk_ff_resample_linear_int16_xop 1
    %if %1
        %assign pic32_sb_ff_resample_linear_int16_xop pic32_stk_base
        %assign pic32_so_ff_resample_linear_int16_xop pic32_so
        PIC32_COPY $pd_0x4000, 4, 0
        %define pd_0x4000 (rsp + pic32_sb_ff_resample_linear_int16_xop + 0 + stack_offset - pic32_so_ff_resample_linear_int16_xop + pic32_depth * gprsize)
    %else
        %undef pd_0x4000
        %undef pic32_on_pd_0x4000
        %undef pic32_sb_ff_resample_linear_int16_xop
        %undef pic32_so_ff_resample_linear_int16_xop
    %endif
%endmacro

%define pic32_stksize_ff_resample_linear_double_sse2 16
%macro pic32_stk_ff_resample_linear_double_sse2 1
    %if %1
        %assign pic32_sb_ff_resample_linear_double_sse2 pic32_stk_base
        %assign pic32_so_ff_resample_linear_double_sse2 pic32_so
        PIC32_COPY $pdbl_1, 8, 0
        %define pdbl_1 (rsp + pic32_sb_ff_resample_linear_double_sse2 + 0 + stack_offset - pic32_so_ff_resample_linear_double_sse2 + pic32_depth * gprsize)
    %else
        %undef pdbl_1
        %undef pic32_on_pdbl_1
        %undef pic32_sb_ff_resample_linear_double_sse2
        %undef pic32_so_ff_resample_linear_double_sse2
    %endif
%endmacro

%define pic32_stksize_ff_resample_linear_double_avx 16
%macro pic32_stk_ff_resample_linear_double_avx 1
    %if %1
        %assign pic32_sb_ff_resample_linear_double_avx pic32_stk_base
        %assign pic32_so_ff_resample_linear_double_avx pic32_so
        PIC32_COPY $pdbl_1, 8, 0
        %define pdbl_1 (rsp + pic32_sb_ff_resample_linear_double_avx + 0 + stack_offset - pic32_so_ff_resample_linear_double_avx + pic32_depth * gprsize)
    %else
        %undef pdbl_1
        %undef pic32_on_pdbl_1
        %undef pic32_sb_ff_resample_linear_double_avx
        %undef pic32_so_ff_resample_linear_double_avx
    %endif
%endmacro

%define pic32_stksize_ff_resample_linear_double_fma3 16
%macro pic32_stk_ff_resample_linear_double_fma3 1
    %if %1
        %assign pic32_sb_ff_resample_linear_double_fma3 pic32_stk_base
        %assign pic32_so_ff_resample_linear_double_fma3 pic32_so
        PIC32_COPY $pdbl_1, 8, 0
        %define pdbl_1 (rsp + pic32_sb_ff_resample_linear_double_fma3 + 0 + stack_offset - pic32_so_ff_resample_linear_double_fma3 + pic32_depth * gprsize)
    %else
        %undef pdbl_1
        %undef pic32_on_pdbl_1
        %undef pic32_sb_ff_resample_linear_double_fma3
        %undef pic32_so_ff_resample_linear_double_fma3
    %endif
%endmacro

%define pic32_stksize_ff_rgb24ToUV_sse2 16
%macro pic32_stk_ff_rgb24ToUV_sse2 1
    %if %1
        %assign pic32_sb_ff_rgb24ToUV_sse2 pic32_stk_base
        %assign pic32_so_ff_rgb24ToUV_sse2 pic32_so
        PIC32_COPY $rgb_UVrnd, 16, 0
        %define rgb_UVrnd (rsp + pic32_sb_ff_rgb24ToUV_sse2 + 0 + stack_offset - pic32_so_ff_rgb24ToUV_sse2 + pic32_depth * gprsize)
    %else
        %undef rgb_UVrnd
        %undef pic32_on_rgb_UVrnd
        %undef pic32_sb_ff_rgb24ToUV_sse2
        %undef pic32_so_ff_rgb24ToUV_sse2
    %endif
%endmacro

%define pic32_stksize_ff_bgr24ToUV_sse2 16
%macro pic32_stk_ff_bgr24ToUV_sse2 1
    %if %1
        %assign pic32_sb_ff_bgr24ToUV_sse2 pic32_stk_base
        %assign pic32_so_ff_bgr24ToUV_sse2 pic32_so
        PIC32_COPY $rgb_UVrnd, 16, 0
        %define rgb_UVrnd (rsp + pic32_sb_ff_bgr24ToUV_sse2 + 0 + stack_offset - pic32_so_ff_bgr24ToUV_sse2 + pic32_depth * gprsize)
    %else
        %undef rgb_UVrnd
        %undef pic32_on_rgb_UVrnd
        %undef pic32_sb_ff_bgr24ToUV_sse2
        %undef pic32_so_ff_bgr24ToUV_sse2
    %endif
%endmacro

%define pic32_stksize_ff_rgb24ToUV_ssse3 80
%macro pic32_stk_ff_rgb24ToUV_ssse3 1
    %if %1
        %assign pic32_sb_ff_rgb24ToUV_ssse3 pic32_stk_base
        %assign pic32_so_ff_rgb24ToUV_ssse3 pic32_so
        PIC32_COPY $shuf_rgb_12x4, 32, 0
        %define shuf_rgb_12x4 (rsp + pic32_sb_ff_rgb24ToUV_ssse3 + 0 + stack_offset - pic32_so_ff_rgb24ToUV_ssse3 + pic32_depth * gprsize)
        PIC32_COPY $rgb_UVrnd, 16, 32
        %define rgb_UVrnd (rsp + pic32_sb_ff_rgb24ToUV_ssse3 + 32 + stack_offset - pic32_so_ff_rgb24ToUV_ssse3 + pic32_depth * gprsize)
        PIC32_COPY $shuf_rgb_3x56, 32, 48
        %define shuf_rgb_3x56 (rsp + pic32_sb_ff_rgb24ToUV_ssse3 + 48 + stack_offset - pic32_so_ff_rgb24ToUV_ssse3 + pic32_depth * gprsize)
    %else
        %undef shuf_rgb_12x4
        %undef pic32_on_shuf_rgb_12x4
        %undef rgb_UVrnd
        %undef pic32_on_rgb_UVrnd
        %undef shuf_rgb_3x56
        %undef pic32_on_shuf_rgb_3x56
        %undef pic32_sb_ff_rgb24ToUV_ssse3
        %undef pic32_so_ff_rgb24ToUV_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_bgr24ToUV_ssse3 80
%macro pic32_stk_ff_bgr24ToUV_ssse3 1
    %if %1
        %assign pic32_sb_ff_bgr24ToUV_ssse3 pic32_stk_base
        %assign pic32_so_ff_bgr24ToUV_ssse3 pic32_so
        PIC32_COPY $shuf_rgb_12x4, 32, 0
        %define shuf_rgb_12x4 (rsp + pic32_sb_ff_bgr24ToUV_ssse3 + 0 + stack_offset - pic32_so_ff_bgr24ToUV_ssse3 + pic32_depth * gprsize)
        PIC32_COPY $rgb_UVrnd, 16, 32
        %define rgb_UVrnd (rsp + pic32_sb_ff_bgr24ToUV_ssse3 + 32 + stack_offset - pic32_so_ff_bgr24ToUV_ssse3 + pic32_depth * gprsize)
        PIC32_COPY $shuf_rgb_3x56, 32, 48
        %define shuf_rgb_3x56 (rsp + pic32_sb_ff_bgr24ToUV_ssse3 + 48 + stack_offset - pic32_so_ff_bgr24ToUV_ssse3 + pic32_depth * gprsize)
    %else
        %undef shuf_rgb_12x4
        %undef pic32_on_shuf_rgb_12x4
        %undef rgb_UVrnd
        %undef pic32_on_rgb_UVrnd
        %undef shuf_rgb_3x56
        %undef pic32_on_shuf_rgb_3x56
        %undef pic32_sb_ff_bgr24ToUV_ssse3
        %undef pic32_so_ff_bgr24ToUV_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_rgb24ToUV_avx 80
%macro pic32_stk_ff_rgb24ToUV_avx 1
    %if %1
        %assign pic32_sb_ff_rgb24ToUV_avx pic32_stk_base
        %assign pic32_so_ff_rgb24ToUV_avx pic32_so
        PIC32_COPY $shuf_rgb_12x4, 32, 0
        %define shuf_rgb_12x4 (rsp + pic32_sb_ff_rgb24ToUV_avx + 0 + stack_offset - pic32_so_ff_rgb24ToUV_avx + pic32_depth * gprsize)
        PIC32_COPY $rgb_UVrnd, 16, 32
        %define rgb_UVrnd (rsp + pic32_sb_ff_rgb24ToUV_avx + 32 + stack_offset - pic32_so_ff_rgb24ToUV_avx + pic32_depth * gprsize)
        PIC32_COPY $shuf_rgb_3x56, 32, 48
        %define shuf_rgb_3x56 (rsp + pic32_sb_ff_rgb24ToUV_avx + 48 + stack_offset - pic32_so_ff_rgb24ToUV_avx + pic32_depth * gprsize)
    %else
        %undef shuf_rgb_12x4
        %undef pic32_on_shuf_rgb_12x4
        %undef rgb_UVrnd
        %undef pic32_on_rgb_UVrnd
        %undef shuf_rgb_3x56
        %undef pic32_on_shuf_rgb_3x56
        %undef pic32_sb_ff_rgb24ToUV_avx
        %undef pic32_so_ff_rgb24ToUV_avx
    %endif
%endmacro

%define pic32_stksize_ff_bgr24ToUV_avx 80
%macro pic32_stk_ff_bgr24ToUV_avx 1
    %if %1
        %assign pic32_sb_ff_bgr24ToUV_avx pic32_stk_base
        %assign pic32_so_ff_bgr24ToUV_avx pic32_so
        PIC32_COPY $shuf_rgb_12x4, 32, 0
        %define shuf_rgb_12x4 (rsp + pic32_sb_ff_bgr24ToUV_avx + 0 + stack_offset - pic32_so_ff_bgr24ToUV_avx + pic32_depth * gprsize)
        PIC32_COPY $rgb_UVrnd, 16, 32
        %define rgb_UVrnd (rsp + pic32_sb_ff_bgr24ToUV_avx + 32 + stack_offset - pic32_so_ff_bgr24ToUV_avx + pic32_depth * gprsize)
        PIC32_COPY $shuf_rgb_3x56, 32, 48
        %define shuf_rgb_3x56 (rsp + pic32_sb_ff_bgr24ToUV_avx + 48 + stack_offset - pic32_so_ff_bgr24ToUV_avx + pic32_depth * gprsize)
    %else
        %undef shuf_rgb_12x4
        %undef pic32_on_shuf_rgb_12x4
        %undef rgb_UVrnd
        %undef pic32_on_rgb_UVrnd
        %undef shuf_rgb_3x56
        %undef pic32_on_shuf_rgb_3x56
        %undef pic32_sb_ff_bgr24ToUV_avx
        %undef pic32_so_ff_bgr24ToUV_avx
    %endif
%endmacro

%define pic32_stksize_ff_rgbaToUV_sse2 16
%macro pic32_stk_ff_rgbaToUV_sse2 1
    %if %1
        %assign pic32_sb_ff_rgbaToUV_sse2 pic32_stk_base
        %assign pic32_so_ff_rgbaToUV_sse2 pic32_so
        PIC32_COPY $rgb_UVrnd, 16, 0
        %define rgb_UVrnd (rsp + pic32_sb_ff_rgbaToUV_sse2 + 0 + stack_offset - pic32_so_ff_rgbaToUV_sse2 + pic32_depth * gprsize)
    %else
        %undef rgb_UVrnd
        %undef pic32_on_rgb_UVrnd
        %undef pic32_sb_ff_rgbaToUV_sse2
        %undef pic32_so_ff_rgbaToUV_sse2
    %endif
%endmacro

%define pic32_stksize_ff_bgraToUV_sse2 16
%macro pic32_stk_ff_bgraToUV_sse2 1
    %if %1
        %assign pic32_sb_ff_bgraToUV_sse2 pic32_stk_base
        %assign pic32_so_ff_bgraToUV_sse2 pic32_so
        PIC32_COPY $rgb_UVrnd, 16, 0
        %define rgb_UVrnd (rsp + pic32_sb_ff_bgraToUV_sse2 + 0 + stack_offset - pic32_so_ff_bgraToUV_sse2 + pic32_depth * gprsize)
    %else
        %undef rgb_UVrnd
        %undef pic32_on_rgb_UVrnd
        %undef pic32_sb_ff_bgraToUV_sse2
        %undef pic32_so_ff_bgraToUV_sse2
    %endif
%endmacro

%define pic32_stksize_ff_argbToUV_sse2 16
%macro pic32_stk_ff_argbToUV_sse2 1
    %if %1
        %assign pic32_sb_ff_argbToUV_sse2 pic32_stk_base
        %assign pic32_so_ff_argbToUV_sse2 pic32_so
        PIC32_COPY $rgb_UVrnd, 16, 0
        %define rgb_UVrnd (rsp + pic32_sb_ff_argbToUV_sse2 + 0 + stack_offset - pic32_so_ff_argbToUV_sse2 + pic32_depth * gprsize)
    %else
        %undef rgb_UVrnd
        %undef pic32_on_rgb_UVrnd
        %undef pic32_sb_ff_argbToUV_sse2
        %undef pic32_so_ff_argbToUV_sse2
    %endif
%endmacro

%define pic32_stksize_ff_abgrToUV_sse2 16
%macro pic32_stk_ff_abgrToUV_sse2 1
    %if %1
        %assign pic32_sb_ff_abgrToUV_sse2 pic32_stk_base
        %assign pic32_so_ff_abgrToUV_sse2 pic32_so
        PIC32_COPY $rgb_UVrnd, 16, 0
        %define rgb_UVrnd (rsp + pic32_sb_ff_abgrToUV_sse2 + 0 + stack_offset - pic32_so_ff_abgrToUV_sse2 + pic32_depth * gprsize)
    %else
        %undef rgb_UVrnd
        %undef pic32_on_rgb_UVrnd
        %undef pic32_sb_ff_abgrToUV_sse2
        %undef pic32_so_ff_abgrToUV_sse2
    %endif
%endmacro

%define pic32_stksize_ff_rgbaToUV_avx 16
%macro pic32_stk_ff_rgbaToUV_avx 1
    %if %1
        %assign pic32_sb_ff_rgbaToUV_avx pic32_stk_base
        %assign pic32_so_ff_rgbaToUV_avx pic32_so
        PIC32_COPY $rgb_UVrnd, 16, 0
        %define rgb_UVrnd (rsp + pic32_sb_ff_rgbaToUV_avx + 0 + stack_offset - pic32_so_ff_rgbaToUV_avx + pic32_depth * gprsize)
    %else
        %undef rgb_UVrnd
        %undef pic32_on_rgb_UVrnd
        %undef pic32_sb_ff_rgbaToUV_avx
        %undef pic32_so_ff_rgbaToUV_avx
    %endif
%endmacro

%define pic32_stksize_ff_bgraToUV_avx 16
%macro pic32_stk_ff_bgraToUV_avx 1
    %if %1
        %assign pic32_sb_ff_bgraToUV_avx pic32_stk_base
        %assign pic32_so_ff_bgraToUV_avx pic32_so
        PIC32_COPY $rgb_UVrnd, 16, 0
        %define rgb_UVrnd (rsp + pic32_sb_ff_bgraToUV_avx + 0 + stack_offset - pic32_so_ff_bgraToUV_avx + pic32_depth * gprsize)
    %else
        %undef rgb_UVrnd
        %undef pic32_on_rgb_UVrnd
        %undef pic32_sb_ff_bgraToUV_avx
        %undef pic32_so_ff_bgraToUV_avx
    %endif
%endmacro

%define pic32_stksize_ff_argbToUV_avx 16
%macro pic32_stk_ff_argbToUV_avx 1
    %if %1
        %assign pic32_sb_ff_argbToUV_avx pic32_stk_base
        %assign pic32_so_ff_argbToUV_avx pic32_so
        PIC32_COPY $rgb_UVrnd, 16, 0
        %define rgb_UVrnd (rsp + pic32_sb_ff_argbToUV_avx + 0 + stack_offset - pic32_so_ff_argbToUV_avx + pic32_depth * gprsize)
    %else
        %undef rgb_UVrnd
        %undef pic32_on_rgb_UVrnd
        %undef pic32_sb_ff_argbToUV_avx
        %undef pic32_so_ff_argbToUV_avx
    %endif
%endmacro

%define pic32_stksize_ff_abgrToUV_avx 16
%macro pic32_stk_ff_abgrToUV_avx 1
    %if %1
        %assign pic32_sb_ff_abgrToUV_avx pic32_stk_base
        %assign pic32_so_ff_abgrToUV_avx pic32_so
        PIC32_COPY $rgb_UVrnd, 16, 0
        %define rgb_UVrnd (rsp + pic32_sb_ff_abgrToUV_avx + 0 + stack_offset - pic32_so_ff_abgrToUV_avx + pic32_depth * gprsize)
    %else
        %undef rgb_UVrnd
        %undef pic32_on_rgb_UVrnd
        %undef pic32_sb_ff_abgrToUV_avx
        %undef pic32_so_ff_abgrToUV_avx
    %endif
%endmacro

%define pic32_stksize_ff_yuv2planeX_9_sse2 32
%macro pic32_stk_ff_yuv2planeX_9_sse2 1
    %if %1
        %assign pic32_sb_ff_yuv2planeX_9_sse2 pic32_stk_base
        %assign pic32_so_ff_yuv2planeX_9_sse2 pic32_so
        PIC32_COPY $yuv2yuvX_9_start, 16, 0
        %define yuv2yuvX_9_start (rsp + pic32_sb_ff_yuv2planeX_9_sse2 + 0 + stack_offset - pic32_so_ff_yuv2planeX_9_sse2 + pic32_depth * gprsize)
        PIC32_COPY $yuv2yuvX_9_upper, 16, 16
        %define yuv2yuvX_9_upper (rsp + pic32_sb_ff_yuv2planeX_9_sse2 + 16 + stack_offset - pic32_so_ff_yuv2planeX_9_sse2 + pic32_depth * gprsize)
    %else
        %undef yuv2yuvX_9_start
        %undef pic32_on_yuv2yuvX_9_start
        %undef yuv2yuvX_9_upper
        %undef pic32_on_yuv2yuvX_9_upper
        %undef pic32_sb_ff_yuv2planeX_9_sse2
        %undef pic32_so_ff_yuv2planeX_9_sse2
    %endif
%endmacro

%define pic32_stksize_ff_yuv2planeX_10_sse2 32
%macro pic32_stk_ff_yuv2planeX_10_sse2 1
    %if %1
        %assign pic32_sb_ff_yuv2planeX_10_sse2 pic32_stk_base
        %assign pic32_so_ff_yuv2planeX_10_sse2 pic32_so
        PIC32_COPY $yuv2yuvX_10_start, 16, 0
        %define yuv2yuvX_10_start (rsp + pic32_sb_ff_yuv2planeX_10_sse2 + 0 + stack_offset - pic32_so_ff_yuv2planeX_10_sse2 + pic32_depth * gprsize)
        PIC32_COPY $yuv2yuvX_10_upper, 16, 16
        %define yuv2yuvX_10_upper (rsp + pic32_sb_ff_yuv2planeX_10_sse2 + 16 + stack_offset - pic32_so_ff_yuv2planeX_10_sse2 + pic32_depth * gprsize)
    %else
        %undef yuv2yuvX_10_start
        %undef pic32_on_yuv2yuvX_10_start
        %undef yuv2yuvX_10_upper
        %undef pic32_on_yuv2yuvX_10_upper
        %undef pic32_sb_ff_yuv2planeX_10_sse2
        %undef pic32_so_ff_yuv2planeX_10_sse2
    %endif
%endmacro

%define pic32_stksize_ff_yuv2planeX_9_sse4 32
%macro pic32_stk_ff_yuv2planeX_9_sse4 1
    %if %1
        %assign pic32_sb_ff_yuv2planeX_9_sse4 pic32_stk_base
        %assign pic32_so_ff_yuv2planeX_9_sse4 pic32_so
        PIC32_COPY $yuv2yuvX_9_start, 16, 0
        %define yuv2yuvX_9_start (rsp + pic32_sb_ff_yuv2planeX_9_sse4 + 0 + stack_offset - pic32_so_ff_yuv2planeX_9_sse4 + pic32_depth * gprsize)
        PIC32_COPY $yuv2yuvX_9_upper, 16, 16
        %define yuv2yuvX_9_upper (rsp + pic32_sb_ff_yuv2planeX_9_sse4 + 16 + stack_offset - pic32_so_ff_yuv2planeX_9_sse4 + pic32_depth * gprsize)
    %else
        %undef yuv2yuvX_9_start
        %undef pic32_on_yuv2yuvX_9_start
        %undef yuv2yuvX_9_upper
        %undef pic32_on_yuv2yuvX_9_upper
        %undef pic32_sb_ff_yuv2planeX_9_sse4
        %undef pic32_so_ff_yuv2planeX_9_sse4
    %endif
%endmacro

%define pic32_stksize_ff_yuv2planeX_10_sse4 32
%macro pic32_stk_ff_yuv2planeX_10_sse4 1
    %if %1
        %assign pic32_sb_ff_yuv2planeX_10_sse4 pic32_stk_base
        %assign pic32_so_ff_yuv2planeX_10_sse4 pic32_so
        PIC32_COPY $yuv2yuvX_10_start, 16, 0
        %define yuv2yuvX_10_start (rsp + pic32_sb_ff_yuv2planeX_10_sse4 + 0 + stack_offset - pic32_so_ff_yuv2planeX_10_sse4 + pic32_depth * gprsize)
        PIC32_COPY $yuv2yuvX_10_upper, 16, 16
        %define yuv2yuvX_10_upper (rsp + pic32_sb_ff_yuv2planeX_10_sse4 + 16 + stack_offset - pic32_so_ff_yuv2planeX_10_sse4 + pic32_depth * gprsize)
    %else
        %undef yuv2yuvX_10_start
        %undef pic32_on_yuv2yuvX_10_start
        %undef yuv2yuvX_10_upper
        %undef pic32_on_yuv2yuvX_10_upper
        %undef pic32_sb_ff_yuv2planeX_10_sse4
        %undef pic32_so_ff_yuv2planeX_10_sse4
    %endif
%endmacro

%define pic32_stksize_ff_yuv2planeX_16_sse4 32
%macro pic32_stk_ff_yuv2planeX_16_sse4 1
    %if %1
        %assign pic32_sb_ff_yuv2planeX_16_sse4 pic32_stk_base
        %assign pic32_so_ff_yuv2planeX_16_sse4 pic32_so
        PIC32_COPY $yuv2yuvX_16_start, 16, 0
        %define yuv2yuvX_16_start (rsp + pic32_sb_ff_yuv2planeX_16_sse4 + 0 + stack_offset - pic32_so_ff_yuv2planeX_16_sse4 + pic32_depth * gprsize)
        PIC32_COPY $minshort, 16, 16
        %define minshort (rsp + pic32_sb_ff_yuv2planeX_16_sse4 + 16 + stack_offset - pic32_so_ff_yuv2planeX_16_sse4 + pic32_depth * gprsize)
    %else
        %undef yuv2yuvX_16_start
        %undef pic32_on_yuv2yuvX_16_start
        %undef minshort
        %undef pic32_on_minshort
        %undef pic32_sb_ff_yuv2planeX_16_sse4
        %undef pic32_so_ff_yuv2planeX_16_sse4
    %endif
%endmacro

%define pic32_stksize_ff_yuv2planeX_9_avx 32
%macro pic32_stk_ff_yuv2planeX_9_avx 1
    %if %1
        %assign pic32_sb_ff_yuv2planeX_9_avx pic32_stk_base
        %assign pic32_so_ff_yuv2planeX_9_avx pic32_so
        PIC32_COPY $yuv2yuvX_9_start, 16, 0
        %define yuv2yuvX_9_start (rsp + pic32_sb_ff_yuv2planeX_9_avx + 0 + stack_offset - pic32_so_ff_yuv2planeX_9_avx + pic32_depth * gprsize)
        PIC32_COPY $yuv2yuvX_9_upper, 16, 16
        %define yuv2yuvX_9_upper (rsp + pic32_sb_ff_yuv2planeX_9_avx + 16 + stack_offset - pic32_so_ff_yuv2planeX_9_avx + pic32_depth * gprsize)
    %else
        %undef yuv2yuvX_9_start
        %undef pic32_on_yuv2yuvX_9_start
        %undef yuv2yuvX_9_upper
        %undef pic32_on_yuv2yuvX_9_upper
        %undef pic32_sb_ff_yuv2planeX_9_avx
        %undef pic32_so_ff_yuv2planeX_9_avx
    %endif
%endmacro

%define pic32_stksize_ff_yuv2planeX_10_avx 32
%macro pic32_stk_ff_yuv2planeX_10_avx 1
    %if %1
        %assign pic32_sb_ff_yuv2planeX_10_avx pic32_stk_base
        %assign pic32_so_ff_yuv2planeX_10_avx pic32_so
        PIC32_COPY $yuv2yuvX_10_start, 16, 0
        %define yuv2yuvX_10_start (rsp + pic32_sb_ff_yuv2planeX_10_avx + 0 + stack_offset - pic32_so_ff_yuv2planeX_10_avx + pic32_depth * gprsize)
        PIC32_COPY $yuv2yuvX_10_upper, 16, 16
        %define yuv2yuvX_10_upper (rsp + pic32_sb_ff_yuv2planeX_10_avx + 16 + stack_offset - pic32_so_ff_yuv2planeX_10_avx + pic32_depth * gprsize)
    %else
        %undef yuv2yuvX_10_start
        %undef pic32_on_yuv2yuvX_10_start
        %undef yuv2yuvX_10_upper
        %undef pic32_on_yuv2yuvX_10_upper
        %undef pic32_sb_ff_yuv2planeX_10_avx
        %undef pic32_so_ff_yuv2planeX_10_avx
    %endif
%endmacro

%define pic32_stksize_ff_hscale16to15_4_sse2 32
%macro pic32_stk_ff_hscale16to15_4_sse2 1
    %if %1
        %assign pic32_sb_ff_hscale16to15_4_sse2 pic32_stk_base
        %assign pic32_so_ff_hscale16to15_4_sse2 pic32_so
        PIC32_COPY $minshort, 16, 0
        %define minshort (rsp + pic32_sb_ff_hscale16to15_4_sse2 + 0 + stack_offset - pic32_so_ff_hscale16to15_4_sse2 + pic32_depth * gprsize)
        PIC32_COPY $unicoeff, 16, 16
        %define unicoeff (rsp + pic32_sb_ff_hscale16to15_4_sse2 + 16 + stack_offset - pic32_so_ff_hscale16to15_4_sse2 + pic32_depth * gprsize)
    %else
        %undef minshort
        %undef pic32_on_minshort
        %undef unicoeff
        %undef pic32_on_unicoeff
        %undef pic32_sb_ff_hscale16to15_4_sse2
        %undef pic32_so_ff_hscale16to15_4_sse2
    %endif
%endmacro

%define pic32_stksize_ff_hscale16to15_8_sse2 32
%macro pic32_stk_ff_hscale16to15_8_sse2 1
    %if %1
        %assign pic32_sb_ff_hscale16to15_8_sse2 pic32_stk_base
        %assign pic32_so_ff_hscale16to15_8_sse2 pic32_so
        PIC32_COPY $minshort, 16, 0
        %define minshort (rsp + pic32_sb_ff_hscale16to15_8_sse2 + 0 + stack_offset - pic32_so_ff_hscale16to15_8_sse2 + pic32_depth * gprsize)
        PIC32_COPY $unicoeff, 16, 16
        %define unicoeff (rsp + pic32_sb_ff_hscale16to15_8_sse2 + 16 + stack_offset - pic32_so_ff_hscale16to15_8_sse2 + pic32_depth * gprsize)
    %else
        %undef minshort
        %undef pic32_on_minshort
        %undef unicoeff
        %undef pic32_on_unicoeff
        %undef pic32_sb_ff_hscale16to15_8_sse2
        %undef pic32_so_ff_hscale16to15_8_sse2
    %endif
%endmacro

%define pic32_stksize_ff_hscale16to15_X4_sse2 32
%macro pic32_stk_ff_hscale16to15_X4_sse2 1
    %if %1
        %assign pic32_sb_ff_hscale16to15_X4_sse2 pic32_stk_base
        %assign pic32_so_ff_hscale16to15_X4_sse2 pic32_so
        PIC32_COPY $minshort, 16, 0
        %define minshort (rsp + pic32_sb_ff_hscale16to15_X4_sse2 + 0 + stack_offset - pic32_so_ff_hscale16to15_X4_sse2 + pic32_depth * gprsize)
        PIC32_COPY $unicoeff, 16, 16
        %define unicoeff (rsp + pic32_sb_ff_hscale16to15_X4_sse2 + 16 + stack_offset - pic32_so_ff_hscale16to15_X4_sse2 + pic32_depth * gprsize)
    %else
        %undef minshort
        %undef pic32_on_minshort
        %undef unicoeff
        %undef pic32_on_unicoeff
        %undef pic32_sb_ff_hscale16to15_X4_sse2
        %undef pic32_so_ff_hscale16to15_X4_sse2
    %endif
%endmacro

%define pic32_stksize_ff_hscale16to15_X8_sse2 32
%macro pic32_stk_ff_hscale16to15_X8_sse2 1
    %if %1
        %assign pic32_sb_ff_hscale16to15_X8_sse2 pic32_stk_base
        %assign pic32_so_ff_hscale16to15_X8_sse2 pic32_so
        PIC32_COPY $minshort, 16, 0
        %define minshort (rsp + pic32_sb_ff_hscale16to15_X8_sse2 + 0 + stack_offset - pic32_so_ff_hscale16to15_X8_sse2 + pic32_depth * gprsize)
        PIC32_COPY $unicoeff, 16, 16
        %define unicoeff (rsp + pic32_sb_ff_hscale16to15_X8_sse2 + 16 + stack_offset - pic32_so_ff_hscale16to15_X8_sse2 + pic32_depth * gprsize)
    %else
        %undef minshort
        %undef pic32_on_minshort
        %undef unicoeff
        %undef pic32_on_unicoeff
        %undef pic32_sb_ff_hscale16to15_X8_sse2
        %undef pic32_so_ff_hscale16to15_X8_sse2
    %endif
%endmacro

%define pic32_stksize_ff_hscale8to19_4_sse2 16
%macro pic32_stk_ff_hscale8to19_4_sse2 1
    %if %1
        %assign pic32_sb_ff_hscale8to19_4_sse2 pic32_stk_base
        %assign pic32_so_ff_hscale8to19_4_sse2 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale8to19_4_sse2 + 0 + stack_offset - pic32_so_ff_hscale8to19_4_sse2 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale8to19_4_sse2
        %undef pic32_so_ff_hscale8to19_4_sse2
    %endif
%endmacro

%define pic32_stksize_ff_hscale8to19_8_sse2 16
%macro pic32_stk_ff_hscale8to19_8_sse2 1
    %if %1
        %assign pic32_sb_ff_hscale8to19_8_sse2 pic32_stk_base
        %assign pic32_so_ff_hscale8to19_8_sse2 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale8to19_8_sse2 + 0 + stack_offset - pic32_so_ff_hscale8to19_8_sse2 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale8to19_8_sse2
        %undef pic32_so_ff_hscale8to19_8_sse2
    %endif
%endmacro

%define pic32_stksize_ff_hscale8to19_X4_sse2 16
%macro pic32_stk_ff_hscale8to19_X4_sse2 1
    %if %1
        %assign pic32_sb_ff_hscale8to19_X4_sse2 pic32_stk_base
        %assign pic32_so_ff_hscale8to19_X4_sse2 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale8to19_X4_sse2 + 0 + stack_offset - pic32_so_ff_hscale8to19_X4_sse2 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale8to19_X4_sse2
        %undef pic32_so_ff_hscale8to19_X4_sse2
    %endif
%endmacro

%define pic32_stksize_ff_hscale8to19_X8_sse2 16
%macro pic32_stk_ff_hscale8to19_X8_sse2 1
    %if %1
        %assign pic32_sb_ff_hscale8to19_X8_sse2 pic32_stk_base
        %assign pic32_so_ff_hscale8to19_X8_sse2 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale8to19_X8_sse2 + 0 + stack_offset - pic32_so_ff_hscale8to19_X8_sse2 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale8to19_X8_sse2
        %undef pic32_so_ff_hscale8to19_X8_sse2
    %endif
%endmacro

%define pic32_stksize_ff_hscale9to19_4_sse2 16
%macro pic32_stk_ff_hscale9to19_4_sse2 1
    %if %1
        %assign pic32_sb_ff_hscale9to19_4_sse2 pic32_stk_base
        %assign pic32_so_ff_hscale9to19_4_sse2 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale9to19_4_sse2 + 0 + stack_offset - pic32_so_ff_hscale9to19_4_sse2 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale9to19_4_sse2
        %undef pic32_so_ff_hscale9to19_4_sse2
    %endif
%endmacro

%define pic32_stksize_ff_hscale9to19_8_sse2 16
%macro pic32_stk_ff_hscale9to19_8_sse2 1
    %if %1
        %assign pic32_sb_ff_hscale9to19_8_sse2 pic32_stk_base
        %assign pic32_so_ff_hscale9to19_8_sse2 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale9to19_8_sse2 + 0 + stack_offset - pic32_so_ff_hscale9to19_8_sse2 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale9to19_8_sse2
        %undef pic32_so_ff_hscale9to19_8_sse2
    %endif
%endmacro

%define pic32_stksize_ff_hscale9to19_X4_sse2 16
%macro pic32_stk_ff_hscale9to19_X4_sse2 1
    %if %1
        %assign pic32_sb_ff_hscale9to19_X4_sse2 pic32_stk_base
        %assign pic32_so_ff_hscale9to19_X4_sse2 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale9to19_X4_sse2 + 0 + stack_offset - pic32_so_ff_hscale9to19_X4_sse2 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale9to19_X4_sse2
        %undef pic32_so_ff_hscale9to19_X4_sse2
    %endif
%endmacro

%define pic32_stksize_ff_hscale9to19_X8_sse2 16
%macro pic32_stk_ff_hscale9to19_X8_sse2 1
    %if %1
        %assign pic32_sb_ff_hscale9to19_X8_sse2 pic32_stk_base
        %assign pic32_so_ff_hscale9to19_X8_sse2 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale9to19_X8_sse2 + 0 + stack_offset - pic32_so_ff_hscale9to19_X8_sse2 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale9to19_X8_sse2
        %undef pic32_so_ff_hscale9to19_X8_sse2
    %endif
%endmacro

%define pic32_stksize_ff_hscale10to19_4_sse2 16
%macro pic32_stk_ff_hscale10to19_4_sse2 1
    %if %1
        %assign pic32_sb_ff_hscale10to19_4_sse2 pic32_stk_base
        %assign pic32_so_ff_hscale10to19_4_sse2 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale10to19_4_sse2 + 0 + stack_offset - pic32_so_ff_hscale10to19_4_sse2 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale10to19_4_sse2
        %undef pic32_so_ff_hscale10to19_4_sse2
    %endif
%endmacro

%define pic32_stksize_ff_hscale10to19_8_sse2 16
%macro pic32_stk_ff_hscale10to19_8_sse2 1
    %if %1
        %assign pic32_sb_ff_hscale10to19_8_sse2 pic32_stk_base
        %assign pic32_so_ff_hscale10to19_8_sse2 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale10to19_8_sse2 + 0 + stack_offset - pic32_so_ff_hscale10to19_8_sse2 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale10to19_8_sse2
        %undef pic32_so_ff_hscale10to19_8_sse2
    %endif
%endmacro

%define pic32_stksize_ff_hscale10to19_X4_sse2 16
%macro pic32_stk_ff_hscale10to19_X4_sse2 1
    %if %1
        %assign pic32_sb_ff_hscale10to19_X4_sse2 pic32_stk_base
        %assign pic32_so_ff_hscale10to19_X4_sse2 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale10to19_X4_sse2 + 0 + stack_offset - pic32_so_ff_hscale10to19_X4_sse2 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale10to19_X4_sse2
        %undef pic32_so_ff_hscale10to19_X4_sse2
    %endif
%endmacro

%define pic32_stksize_ff_hscale10to19_X8_sse2 16
%macro pic32_stk_ff_hscale10to19_X8_sse2 1
    %if %1
        %assign pic32_sb_ff_hscale10to19_X8_sse2 pic32_stk_base
        %assign pic32_so_ff_hscale10to19_X8_sse2 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale10to19_X8_sse2 + 0 + stack_offset - pic32_so_ff_hscale10to19_X8_sse2 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale10to19_X8_sse2
        %undef pic32_so_ff_hscale10to19_X8_sse2
    %endif
%endmacro

%define pic32_stksize_ff_hscale12to19_4_sse2 16
%macro pic32_stk_ff_hscale12to19_4_sse2 1
    %if %1
        %assign pic32_sb_ff_hscale12to19_4_sse2 pic32_stk_base
        %assign pic32_so_ff_hscale12to19_4_sse2 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale12to19_4_sse2 + 0 + stack_offset - pic32_so_ff_hscale12to19_4_sse2 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale12to19_4_sse2
        %undef pic32_so_ff_hscale12to19_4_sse2
    %endif
%endmacro

%define pic32_stksize_ff_hscale12to19_8_sse2 16
%macro pic32_stk_ff_hscale12to19_8_sse2 1
    %if %1
        %assign pic32_sb_ff_hscale12to19_8_sse2 pic32_stk_base
        %assign pic32_so_ff_hscale12to19_8_sse2 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale12to19_8_sse2 + 0 + stack_offset - pic32_so_ff_hscale12to19_8_sse2 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale12to19_8_sse2
        %undef pic32_so_ff_hscale12to19_8_sse2
    %endif
%endmacro

%define pic32_stksize_ff_hscale12to19_X4_sse2 16
%macro pic32_stk_ff_hscale12to19_X4_sse2 1
    %if %1
        %assign pic32_sb_ff_hscale12to19_X4_sse2 pic32_stk_base
        %assign pic32_so_ff_hscale12to19_X4_sse2 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale12to19_X4_sse2 + 0 + stack_offset - pic32_so_ff_hscale12to19_X4_sse2 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale12to19_X4_sse2
        %undef pic32_so_ff_hscale12to19_X4_sse2
    %endif
%endmacro

%define pic32_stksize_ff_hscale12to19_X8_sse2 16
%macro pic32_stk_ff_hscale12to19_X8_sse2 1
    %if %1
        %assign pic32_sb_ff_hscale12to19_X8_sse2 pic32_stk_base
        %assign pic32_so_ff_hscale12to19_X8_sse2 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale12to19_X8_sse2 + 0 + stack_offset - pic32_so_ff_hscale12to19_X8_sse2 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale12to19_X8_sse2
        %undef pic32_so_ff_hscale12to19_X8_sse2
    %endif
%endmacro

%define pic32_stksize_ff_hscale14to19_4_sse2 16
%macro pic32_stk_ff_hscale14to19_4_sse2 1
    %if %1
        %assign pic32_sb_ff_hscale14to19_4_sse2 pic32_stk_base
        %assign pic32_so_ff_hscale14to19_4_sse2 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale14to19_4_sse2 + 0 + stack_offset - pic32_so_ff_hscale14to19_4_sse2 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale14to19_4_sse2
        %undef pic32_so_ff_hscale14to19_4_sse2
    %endif
%endmacro

%define pic32_stksize_ff_hscale14to19_8_sse2 16
%macro pic32_stk_ff_hscale14to19_8_sse2 1
    %if %1
        %assign pic32_sb_ff_hscale14to19_8_sse2 pic32_stk_base
        %assign pic32_so_ff_hscale14to19_8_sse2 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale14to19_8_sse2 + 0 + stack_offset - pic32_so_ff_hscale14to19_8_sse2 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale14to19_8_sse2
        %undef pic32_so_ff_hscale14to19_8_sse2
    %endif
%endmacro

%define pic32_stksize_ff_hscale14to19_X4_sse2 16
%macro pic32_stk_ff_hscale14to19_X4_sse2 1
    %if %1
        %assign pic32_sb_ff_hscale14to19_X4_sse2 pic32_stk_base
        %assign pic32_so_ff_hscale14to19_X4_sse2 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale14to19_X4_sse2 + 0 + stack_offset - pic32_so_ff_hscale14to19_X4_sse2 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale14to19_X4_sse2
        %undef pic32_so_ff_hscale14to19_X4_sse2
    %endif
%endmacro

%define pic32_stksize_ff_hscale14to19_X8_sse2 16
%macro pic32_stk_ff_hscale14to19_X8_sse2 1
    %if %1
        %assign pic32_sb_ff_hscale14to19_X8_sse2 pic32_stk_base
        %assign pic32_so_ff_hscale14to19_X8_sse2 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale14to19_X8_sse2 + 0 + stack_offset - pic32_so_ff_hscale14to19_X8_sse2 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale14to19_X8_sse2
        %undef pic32_so_ff_hscale14to19_X8_sse2
    %endif
%endmacro

%define pic32_stksize_ff_hscale16to19_4_sse2 48
%macro pic32_stk_ff_hscale16to19_4_sse2 1
    %if %1
        %assign pic32_sb_ff_hscale16to19_4_sse2 pic32_stk_base
        %assign pic32_so_ff_hscale16to19_4_sse2 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale16to19_4_sse2 + 0 + stack_offset - pic32_so_ff_hscale16to19_4_sse2 + pic32_depth * gprsize)
        PIC32_COPY $minshort, 16, 16
        %define minshort (rsp + pic32_sb_ff_hscale16to19_4_sse2 + 16 + stack_offset - pic32_so_ff_hscale16to19_4_sse2 + pic32_depth * gprsize)
        PIC32_COPY $unicoeff, 16, 32
        %define unicoeff (rsp + pic32_sb_ff_hscale16to19_4_sse2 + 32 + stack_offset - pic32_so_ff_hscale16to19_4_sse2 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef minshort
        %undef pic32_on_minshort
        %undef unicoeff
        %undef pic32_on_unicoeff
        %undef pic32_sb_ff_hscale16to19_4_sse2
        %undef pic32_so_ff_hscale16to19_4_sse2
    %endif
%endmacro

%define pic32_stksize_ff_hscale16to19_8_sse2 48
%macro pic32_stk_ff_hscale16to19_8_sse2 1
    %if %1
        %assign pic32_sb_ff_hscale16to19_8_sse2 pic32_stk_base
        %assign pic32_so_ff_hscale16to19_8_sse2 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale16to19_8_sse2 + 0 + stack_offset - pic32_so_ff_hscale16to19_8_sse2 + pic32_depth * gprsize)
        PIC32_COPY $minshort, 16, 16
        %define minshort (rsp + pic32_sb_ff_hscale16to19_8_sse2 + 16 + stack_offset - pic32_so_ff_hscale16to19_8_sse2 + pic32_depth * gprsize)
        PIC32_COPY $unicoeff, 16, 32
        %define unicoeff (rsp + pic32_sb_ff_hscale16to19_8_sse2 + 32 + stack_offset - pic32_so_ff_hscale16to19_8_sse2 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef minshort
        %undef pic32_on_minshort
        %undef unicoeff
        %undef pic32_on_unicoeff
        %undef pic32_sb_ff_hscale16to19_8_sse2
        %undef pic32_so_ff_hscale16to19_8_sse2
    %endif
%endmacro

%define pic32_stksize_ff_hscale16to19_X4_sse2 48
%macro pic32_stk_ff_hscale16to19_X4_sse2 1
    %if %1
        %assign pic32_sb_ff_hscale16to19_X4_sse2 pic32_stk_base
        %assign pic32_so_ff_hscale16to19_X4_sse2 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale16to19_X4_sse2 + 0 + stack_offset - pic32_so_ff_hscale16to19_X4_sse2 + pic32_depth * gprsize)
        PIC32_COPY $minshort, 16, 16
        %define minshort (rsp + pic32_sb_ff_hscale16to19_X4_sse2 + 16 + stack_offset - pic32_so_ff_hscale16to19_X4_sse2 + pic32_depth * gprsize)
        PIC32_COPY $unicoeff, 16, 32
        %define unicoeff (rsp + pic32_sb_ff_hscale16to19_X4_sse2 + 32 + stack_offset - pic32_so_ff_hscale16to19_X4_sse2 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef minshort
        %undef pic32_on_minshort
        %undef unicoeff
        %undef pic32_on_unicoeff
        %undef pic32_sb_ff_hscale16to19_X4_sse2
        %undef pic32_so_ff_hscale16to19_X4_sse2
    %endif
%endmacro

%define pic32_stksize_ff_hscale16to19_X8_sse2 48
%macro pic32_stk_ff_hscale16to19_X8_sse2 1
    %if %1
        %assign pic32_sb_ff_hscale16to19_X8_sse2 pic32_stk_base
        %assign pic32_so_ff_hscale16to19_X8_sse2 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale16to19_X8_sse2 + 0 + stack_offset - pic32_so_ff_hscale16to19_X8_sse2 + pic32_depth * gprsize)
        PIC32_COPY $minshort, 16, 16
        %define minshort (rsp + pic32_sb_ff_hscale16to19_X8_sse2 + 16 + stack_offset - pic32_so_ff_hscale16to19_X8_sse2 + pic32_depth * gprsize)
        PIC32_COPY $unicoeff, 16, 32
        %define unicoeff (rsp + pic32_sb_ff_hscale16to19_X8_sse2 + 32 + stack_offset - pic32_so_ff_hscale16to19_X8_sse2 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef minshort
        %undef pic32_on_minshort
        %undef unicoeff
        %undef pic32_on_unicoeff
        %undef pic32_sb_ff_hscale16to19_X8_sse2
        %undef pic32_so_ff_hscale16to19_X8_sse2
    %endif
%endmacro

%define pic32_stksize_ff_hscale16to15_4_ssse3 32
%macro pic32_stk_ff_hscale16to15_4_ssse3 1
    %if %1
        %assign pic32_sb_ff_hscale16to15_4_ssse3 pic32_stk_base
        %assign pic32_so_ff_hscale16to15_4_ssse3 pic32_so
        PIC32_COPY $minshort, 16, 0
        %define minshort (rsp + pic32_sb_ff_hscale16to15_4_ssse3 + 0 + stack_offset - pic32_so_ff_hscale16to15_4_ssse3 + pic32_depth * gprsize)
        PIC32_COPY $unicoeff, 16, 16
        %define unicoeff (rsp + pic32_sb_ff_hscale16to15_4_ssse3 + 16 + stack_offset - pic32_so_ff_hscale16to15_4_ssse3 + pic32_depth * gprsize)
    %else
        %undef minshort
        %undef pic32_on_minshort
        %undef unicoeff
        %undef pic32_on_unicoeff
        %undef pic32_sb_ff_hscale16to15_4_ssse3
        %undef pic32_so_ff_hscale16to15_4_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_hscale16to15_8_ssse3 32
%macro pic32_stk_ff_hscale16to15_8_ssse3 1
    %if %1
        %assign pic32_sb_ff_hscale16to15_8_ssse3 pic32_stk_base
        %assign pic32_so_ff_hscale16to15_8_ssse3 pic32_so
        PIC32_COPY $minshort, 16, 0
        %define minshort (rsp + pic32_sb_ff_hscale16to15_8_ssse3 + 0 + stack_offset - pic32_so_ff_hscale16to15_8_ssse3 + pic32_depth * gprsize)
        PIC32_COPY $unicoeff, 16, 16
        %define unicoeff (rsp + pic32_sb_ff_hscale16to15_8_ssse3 + 16 + stack_offset - pic32_so_ff_hscale16to15_8_ssse3 + pic32_depth * gprsize)
    %else
        %undef minshort
        %undef pic32_on_minshort
        %undef unicoeff
        %undef pic32_on_unicoeff
        %undef pic32_sb_ff_hscale16to15_8_ssse3
        %undef pic32_so_ff_hscale16to15_8_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_hscale16to15_X4_ssse3 32
%macro pic32_stk_ff_hscale16to15_X4_ssse3 1
    %if %1
        %assign pic32_sb_ff_hscale16to15_X4_ssse3 pic32_stk_base
        %assign pic32_so_ff_hscale16to15_X4_ssse3 pic32_so
        PIC32_COPY $minshort, 16, 0
        %define minshort (rsp + pic32_sb_ff_hscale16to15_X4_ssse3 + 0 + stack_offset - pic32_so_ff_hscale16to15_X4_ssse3 + pic32_depth * gprsize)
        PIC32_COPY $unicoeff, 16, 16
        %define unicoeff (rsp + pic32_sb_ff_hscale16to15_X4_ssse3 + 16 + stack_offset - pic32_so_ff_hscale16to15_X4_ssse3 + pic32_depth * gprsize)
    %else
        %undef minshort
        %undef pic32_on_minshort
        %undef unicoeff
        %undef pic32_on_unicoeff
        %undef pic32_sb_ff_hscale16to15_X4_ssse3
        %undef pic32_so_ff_hscale16to15_X4_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_hscale16to15_X8_ssse3 32
%macro pic32_stk_ff_hscale16to15_X8_ssse3 1
    %if %1
        %assign pic32_sb_ff_hscale16to15_X8_ssse3 pic32_stk_base
        %assign pic32_so_ff_hscale16to15_X8_ssse3 pic32_so
        PIC32_COPY $minshort, 16, 0
        %define minshort (rsp + pic32_sb_ff_hscale16to15_X8_ssse3 + 0 + stack_offset - pic32_so_ff_hscale16to15_X8_ssse3 + pic32_depth * gprsize)
        PIC32_COPY $unicoeff, 16, 16
        %define unicoeff (rsp + pic32_sb_ff_hscale16to15_X8_ssse3 + 16 + stack_offset - pic32_so_ff_hscale16to15_X8_ssse3 + pic32_depth * gprsize)
    %else
        %undef minshort
        %undef pic32_on_minshort
        %undef unicoeff
        %undef pic32_on_unicoeff
        %undef pic32_sb_ff_hscale16to15_X8_ssse3
        %undef pic32_so_ff_hscale16to15_X8_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_hscale8to19_4_ssse3 16
%macro pic32_stk_ff_hscale8to19_4_ssse3 1
    %if %1
        %assign pic32_sb_ff_hscale8to19_4_ssse3 pic32_stk_base
        %assign pic32_so_ff_hscale8to19_4_ssse3 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale8to19_4_ssse3 + 0 + stack_offset - pic32_so_ff_hscale8to19_4_ssse3 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale8to19_4_ssse3
        %undef pic32_so_ff_hscale8to19_4_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_hscale8to19_8_ssse3 16
%macro pic32_stk_ff_hscale8to19_8_ssse3 1
    %if %1
        %assign pic32_sb_ff_hscale8to19_8_ssse3 pic32_stk_base
        %assign pic32_so_ff_hscale8to19_8_ssse3 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale8to19_8_ssse3 + 0 + stack_offset - pic32_so_ff_hscale8to19_8_ssse3 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale8to19_8_ssse3
        %undef pic32_so_ff_hscale8to19_8_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_hscale8to19_X4_ssse3 16
%macro pic32_stk_ff_hscale8to19_X4_ssse3 1
    %if %1
        %assign pic32_sb_ff_hscale8to19_X4_ssse3 pic32_stk_base
        %assign pic32_so_ff_hscale8to19_X4_ssse3 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale8to19_X4_ssse3 + 0 + stack_offset - pic32_so_ff_hscale8to19_X4_ssse3 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale8to19_X4_ssse3
        %undef pic32_so_ff_hscale8to19_X4_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_hscale8to19_X8_ssse3 16
%macro pic32_stk_ff_hscale8to19_X8_ssse3 1
    %if %1
        %assign pic32_sb_ff_hscale8to19_X8_ssse3 pic32_stk_base
        %assign pic32_so_ff_hscale8to19_X8_ssse3 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale8to19_X8_ssse3 + 0 + stack_offset - pic32_so_ff_hscale8to19_X8_ssse3 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale8to19_X8_ssse3
        %undef pic32_so_ff_hscale8to19_X8_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_hscale9to19_4_ssse3 16
%macro pic32_stk_ff_hscale9to19_4_ssse3 1
    %if %1
        %assign pic32_sb_ff_hscale9to19_4_ssse3 pic32_stk_base
        %assign pic32_so_ff_hscale9to19_4_ssse3 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale9to19_4_ssse3 + 0 + stack_offset - pic32_so_ff_hscale9to19_4_ssse3 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale9to19_4_ssse3
        %undef pic32_so_ff_hscale9to19_4_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_hscale9to19_8_ssse3 16
%macro pic32_stk_ff_hscale9to19_8_ssse3 1
    %if %1
        %assign pic32_sb_ff_hscale9to19_8_ssse3 pic32_stk_base
        %assign pic32_so_ff_hscale9to19_8_ssse3 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale9to19_8_ssse3 + 0 + stack_offset - pic32_so_ff_hscale9to19_8_ssse3 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale9to19_8_ssse3
        %undef pic32_so_ff_hscale9to19_8_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_hscale9to19_X4_ssse3 16
%macro pic32_stk_ff_hscale9to19_X4_ssse3 1
    %if %1
        %assign pic32_sb_ff_hscale9to19_X4_ssse3 pic32_stk_base
        %assign pic32_so_ff_hscale9to19_X4_ssse3 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale9to19_X4_ssse3 + 0 + stack_offset - pic32_so_ff_hscale9to19_X4_ssse3 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale9to19_X4_ssse3
        %undef pic32_so_ff_hscale9to19_X4_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_hscale9to19_X8_ssse3 16
%macro pic32_stk_ff_hscale9to19_X8_ssse3 1
    %if %1
        %assign pic32_sb_ff_hscale9to19_X8_ssse3 pic32_stk_base
        %assign pic32_so_ff_hscale9to19_X8_ssse3 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale9to19_X8_ssse3 + 0 + stack_offset - pic32_so_ff_hscale9to19_X8_ssse3 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale9to19_X8_ssse3
        %undef pic32_so_ff_hscale9to19_X8_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_hscale10to19_4_ssse3 16
%macro pic32_stk_ff_hscale10to19_4_ssse3 1
    %if %1
        %assign pic32_sb_ff_hscale10to19_4_ssse3 pic32_stk_base
        %assign pic32_so_ff_hscale10to19_4_ssse3 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale10to19_4_ssse3 + 0 + stack_offset - pic32_so_ff_hscale10to19_4_ssse3 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale10to19_4_ssse3
        %undef pic32_so_ff_hscale10to19_4_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_hscale10to19_8_ssse3 16
%macro pic32_stk_ff_hscale10to19_8_ssse3 1
    %if %1
        %assign pic32_sb_ff_hscale10to19_8_ssse3 pic32_stk_base
        %assign pic32_so_ff_hscale10to19_8_ssse3 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale10to19_8_ssse3 + 0 + stack_offset - pic32_so_ff_hscale10to19_8_ssse3 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale10to19_8_ssse3
        %undef pic32_so_ff_hscale10to19_8_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_hscale10to19_X4_ssse3 16
%macro pic32_stk_ff_hscale10to19_X4_ssse3 1
    %if %1
        %assign pic32_sb_ff_hscale10to19_X4_ssse3 pic32_stk_base
        %assign pic32_so_ff_hscale10to19_X4_ssse3 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale10to19_X4_ssse3 + 0 + stack_offset - pic32_so_ff_hscale10to19_X4_ssse3 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale10to19_X4_ssse3
        %undef pic32_so_ff_hscale10to19_X4_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_hscale10to19_X8_ssse3 16
%macro pic32_stk_ff_hscale10to19_X8_ssse3 1
    %if %1
        %assign pic32_sb_ff_hscale10to19_X8_ssse3 pic32_stk_base
        %assign pic32_so_ff_hscale10to19_X8_ssse3 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale10to19_X8_ssse3 + 0 + stack_offset - pic32_so_ff_hscale10to19_X8_ssse3 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale10to19_X8_ssse3
        %undef pic32_so_ff_hscale10to19_X8_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_hscale12to19_4_ssse3 16
%macro pic32_stk_ff_hscale12to19_4_ssse3 1
    %if %1
        %assign pic32_sb_ff_hscale12to19_4_ssse3 pic32_stk_base
        %assign pic32_so_ff_hscale12to19_4_ssse3 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale12to19_4_ssse3 + 0 + stack_offset - pic32_so_ff_hscale12to19_4_ssse3 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale12to19_4_ssse3
        %undef pic32_so_ff_hscale12to19_4_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_hscale12to19_8_ssse3 16
%macro pic32_stk_ff_hscale12to19_8_ssse3 1
    %if %1
        %assign pic32_sb_ff_hscale12to19_8_ssse3 pic32_stk_base
        %assign pic32_so_ff_hscale12to19_8_ssse3 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale12to19_8_ssse3 + 0 + stack_offset - pic32_so_ff_hscale12to19_8_ssse3 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale12to19_8_ssse3
        %undef pic32_so_ff_hscale12to19_8_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_hscale12to19_X4_ssse3 16
%macro pic32_stk_ff_hscale12to19_X4_ssse3 1
    %if %1
        %assign pic32_sb_ff_hscale12to19_X4_ssse3 pic32_stk_base
        %assign pic32_so_ff_hscale12to19_X4_ssse3 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale12to19_X4_ssse3 + 0 + stack_offset - pic32_so_ff_hscale12to19_X4_ssse3 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale12to19_X4_ssse3
        %undef pic32_so_ff_hscale12to19_X4_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_hscale12to19_X8_ssse3 16
%macro pic32_stk_ff_hscale12to19_X8_ssse3 1
    %if %1
        %assign pic32_sb_ff_hscale12to19_X8_ssse3 pic32_stk_base
        %assign pic32_so_ff_hscale12to19_X8_ssse3 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale12to19_X8_ssse3 + 0 + stack_offset - pic32_so_ff_hscale12to19_X8_ssse3 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale12to19_X8_ssse3
        %undef pic32_so_ff_hscale12to19_X8_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_hscale14to19_4_ssse3 16
%macro pic32_stk_ff_hscale14to19_4_ssse3 1
    %if %1
        %assign pic32_sb_ff_hscale14to19_4_ssse3 pic32_stk_base
        %assign pic32_so_ff_hscale14to19_4_ssse3 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale14to19_4_ssse3 + 0 + stack_offset - pic32_so_ff_hscale14to19_4_ssse3 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale14to19_4_ssse3
        %undef pic32_so_ff_hscale14to19_4_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_hscale14to19_8_ssse3 16
%macro pic32_stk_ff_hscale14to19_8_ssse3 1
    %if %1
        %assign pic32_sb_ff_hscale14to19_8_ssse3 pic32_stk_base
        %assign pic32_so_ff_hscale14to19_8_ssse3 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale14to19_8_ssse3 + 0 + stack_offset - pic32_so_ff_hscale14to19_8_ssse3 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale14to19_8_ssse3
        %undef pic32_so_ff_hscale14to19_8_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_hscale14to19_X4_ssse3 16
%macro pic32_stk_ff_hscale14to19_X4_ssse3 1
    %if %1
        %assign pic32_sb_ff_hscale14to19_X4_ssse3 pic32_stk_base
        %assign pic32_so_ff_hscale14to19_X4_ssse3 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale14to19_X4_ssse3 + 0 + stack_offset - pic32_so_ff_hscale14to19_X4_ssse3 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale14to19_X4_ssse3
        %undef pic32_so_ff_hscale14to19_X4_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_hscale14to19_X8_ssse3 16
%macro pic32_stk_ff_hscale14to19_X8_ssse3 1
    %if %1
        %assign pic32_sb_ff_hscale14to19_X8_ssse3 pic32_stk_base
        %assign pic32_so_ff_hscale14to19_X8_ssse3 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale14to19_X8_ssse3 + 0 + stack_offset - pic32_so_ff_hscale14to19_X8_ssse3 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale14to19_X8_ssse3
        %undef pic32_so_ff_hscale14to19_X8_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_hscale16to19_4_ssse3 48
%macro pic32_stk_ff_hscale16to19_4_ssse3 1
    %if %1
        %assign pic32_sb_ff_hscale16to19_4_ssse3 pic32_stk_base
        %assign pic32_so_ff_hscale16to19_4_ssse3 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale16to19_4_ssse3 + 0 + stack_offset - pic32_so_ff_hscale16to19_4_ssse3 + pic32_depth * gprsize)
        PIC32_COPY $minshort, 16, 16
        %define minshort (rsp + pic32_sb_ff_hscale16to19_4_ssse3 + 16 + stack_offset - pic32_so_ff_hscale16to19_4_ssse3 + pic32_depth * gprsize)
        PIC32_COPY $unicoeff, 16, 32
        %define unicoeff (rsp + pic32_sb_ff_hscale16to19_4_ssse3 + 32 + stack_offset - pic32_so_ff_hscale16to19_4_ssse3 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef minshort
        %undef pic32_on_minshort
        %undef unicoeff
        %undef pic32_on_unicoeff
        %undef pic32_sb_ff_hscale16to19_4_ssse3
        %undef pic32_so_ff_hscale16to19_4_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_hscale16to19_8_ssse3 48
%macro pic32_stk_ff_hscale16to19_8_ssse3 1
    %if %1
        %assign pic32_sb_ff_hscale16to19_8_ssse3 pic32_stk_base
        %assign pic32_so_ff_hscale16to19_8_ssse3 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale16to19_8_ssse3 + 0 + stack_offset - pic32_so_ff_hscale16to19_8_ssse3 + pic32_depth * gprsize)
        PIC32_COPY $minshort, 16, 16
        %define minshort (rsp + pic32_sb_ff_hscale16to19_8_ssse3 + 16 + stack_offset - pic32_so_ff_hscale16to19_8_ssse3 + pic32_depth * gprsize)
        PIC32_COPY $unicoeff, 16, 32
        %define unicoeff (rsp + pic32_sb_ff_hscale16to19_8_ssse3 + 32 + stack_offset - pic32_so_ff_hscale16to19_8_ssse3 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef minshort
        %undef pic32_on_minshort
        %undef unicoeff
        %undef pic32_on_unicoeff
        %undef pic32_sb_ff_hscale16to19_8_ssse3
        %undef pic32_so_ff_hscale16to19_8_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_hscale16to19_X4_ssse3 48
%macro pic32_stk_ff_hscale16to19_X4_ssse3 1
    %if %1
        %assign pic32_sb_ff_hscale16to19_X4_ssse3 pic32_stk_base
        %assign pic32_so_ff_hscale16to19_X4_ssse3 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale16to19_X4_ssse3 + 0 + stack_offset - pic32_so_ff_hscale16to19_X4_ssse3 + pic32_depth * gprsize)
        PIC32_COPY $minshort, 16, 16
        %define minshort (rsp + pic32_sb_ff_hscale16to19_X4_ssse3 + 16 + stack_offset - pic32_so_ff_hscale16to19_X4_ssse3 + pic32_depth * gprsize)
        PIC32_COPY $unicoeff, 16, 32
        %define unicoeff (rsp + pic32_sb_ff_hscale16to19_X4_ssse3 + 32 + stack_offset - pic32_so_ff_hscale16to19_X4_ssse3 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef minshort
        %undef pic32_on_minshort
        %undef unicoeff
        %undef pic32_on_unicoeff
        %undef pic32_sb_ff_hscale16to19_X4_ssse3
        %undef pic32_so_ff_hscale16to19_X4_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_hscale16to19_X8_ssse3 48
%macro pic32_stk_ff_hscale16to19_X8_ssse3 1
    %if %1
        %assign pic32_sb_ff_hscale16to19_X8_ssse3 pic32_stk_base
        %assign pic32_so_ff_hscale16to19_X8_ssse3 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale16to19_X8_ssse3 + 0 + stack_offset - pic32_so_ff_hscale16to19_X8_ssse3 + pic32_depth * gprsize)
        PIC32_COPY $minshort, 16, 16
        %define minshort (rsp + pic32_sb_ff_hscale16to19_X8_ssse3 + 16 + stack_offset - pic32_so_ff_hscale16to19_X8_ssse3 + pic32_depth * gprsize)
        PIC32_COPY $unicoeff, 16, 32
        %define unicoeff (rsp + pic32_sb_ff_hscale16to19_X8_ssse3 + 32 + stack_offset - pic32_so_ff_hscale16to19_X8_ssse3 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef minshort
        %undef pic32_on_minshort
        %undef unicoeff
        %undef pic32_on_unicoeff
        %undef pic32_sb_ff_hscale16to19_X8_ssse3
        %undef pic32_so_ff_hscale16to19_X8_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_hscale8to19_4_sse4 16
%macro pic32_stk_ff_hscale8to19_4_sse4 1
    %if %1
        %assign pic32_sb_ff_hscale8to19_4_sse4 pic32_stk_base
        %assign pic32_so_ff_hscale8to19_4_sse4 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale8to19_4_sse4 + 0 + stack_offset - pic32_so_ff_hscale8to19_4_sse4 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale8to19_4_sse4
        %undef pic32_so_ff_hscale8to19_4_sse4
    %endif
%endmacro

%define pic32_stksize_ff_hscale8to19_8_sse4 16
%macro pic32_stk_ff_hscale8to19_8_sse4 1
    %if %1
        %assign pic32_sb_ff_hscale8to19_8_sse4 pic32_stk_base
        %assign pic32_so_ff_hscale8to19_8_sse4 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale8to19_8_sse4 + 0 + stack_offset - pic32_so_ff_hscale8to19_8_sse4 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale8to19_8_sse4
        %undef pic32_so_ff_hscale8to19_8_sse4
    %endif
%endmacro

%define pic32_stksize_ff_hscale8to19_X4_sse4 16
%macro pic32_stk_ff_hscale8to19_X4_sse4 1
    %if %1
        %assign pic32_sb_ff_hscale8to19_X4_sse4 pic32_stk_base
        %assign pic32_so_ff_hscale8to19_X4_sse4 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale8to19_X4_sse4 + 0 + stack_offset - pic32_so_ff_hscale8to19_X4_sse4 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale8to19_X4_sse4
        %undef pic32_so_ff_hscale8to19_X4_sse4
    %endif
%endmacro

%define pic32_stksize_ff_hscale8to19_X8_sse4 16
%macro pic32_stk_ff_hscale8to19_X8_sse4 1
    %if %1
        %assign pic32_sb_ff_hscale8to19_X8_sse4 pic32_stk_base
        %assign pic32_so_ff_hscale8to19_X8_sse4 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale8to19_X8_sse4 + 0 + stack_offset - pic32_so_ff_hscale8to19_X8_sse4 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale8to19_X8_sse4
        %undef pic32_so_ff_hscale8to19_X8_sse4
    %endif
%endmacro

%define pic32_stksize_ff_hscale9to19_4_sse4 16
%macro pic32_stk_ff_hscale9to19_4_sse4 1
    %if %1
        %assign pic32_sb_ff_hscale9to19_4_sse4 pic32_stk_base
        %assign pic32_so_ff_hscale9to19_4_sse4 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale9to19_4_sse4 + 0 + stack_offset - pic32_so_ff_hscale9to19_4_sse4 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale9to19_4_sse4
        %undef pic32_so_ff_hscale9to19_4_sse4
    %endif
%endmacro

%define pic32_stksize_ff_hscale9to19_8_sse4 16
%macro pic32_stk_ff_hscale9to19_8_sse4 1
    %if %1
        %assign pic32_sb_ff_hscale9to19_8_sse4 pic32_stk_base
        %assign pic32_so_ff_hscale9to19_8_sse4 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale9to19_8_sse4 + 0 + stack_offset - pic32_so_ff_hscale9to19_8_sse4 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale9to19_8_sse4
        %undef pic32_so_ff_hscale9to19_8_sse4
    %endif
%endmacro

%define pic32_stksize_ff_hscale9to19_X4_sse4 16
%macro pic32_stk_ff_hscale9to19_X4_sse4 1
    %if %1
        %assign pic32_sb_ff_hscale9to19_X4_sse4 pic32_stk_base
        %assign pic32_so_ff_hscale9to19_X4_sse4 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale9to19_X4_sse4 + 0 + stack_offset - pic32_so_ff_hscale9to19_X4_sse4 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale9to19_X4_sse4
        %undef pic32_so_ff_hscale9to19_X4_sse4
    %endif
%endmacro

%define pic32_stksize_ff_hscale9to19_X8_sse4 16
%macro pic32_stk_ff_hscale9to19_X8_sse4 1
    %if %1
        %assign pic32_sb_ff_hscale9to19_X8_sse4 pic32_stk_base
        %assign pic32_so_ff_hscale9to19_X8_sse4 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale9to19_X8_sse4 + 0 + stack_offset - pic32_so_ff_hscale9to19_X8_sse4 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale9to19_X8_sse4
        %undef pic32_so_ff_hscale9to19_X8_sse4
    %endif
%endmacro

%define pic32_stksize_ff_hscale10to19_4_sse4 16
%macro pic32_stk_ff_hscale10to19_4_sse4 1
    %if %1
        %assign pic32_sb_ff_hscale10to19_4_sse4 pic32_stk_base
        %assign pic32_so_ff_hscale10to19_4_sse4 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale10to19_4_sse4 + 0 + stack_offset - pic32_so_ff_hscale10to19_4_sse4 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale10to19_4_sse4
        %undef pic32_so_ff_hscale10to19_4_sse4
    %endif
%endmacro

%define pic32_stksize_ff_hscale10to19_8_sse4 16
%macro pic32_stk_ff_hscale10to19_8_sse4 1
    %if %1
        %assign pic32_sb_ff_hscale10to19_8_sse4 pic32_stk_base
        %assign pic32_so_ff_hscale10to19_8_sse4 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale10to19_8_sse4 + 0 + stack_offset - pic32_so_ff_hscale10to19_8_sse4 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale10to19_8_sse4
        %undef pic32_so_ff_hscale10to19_8_sse4
    %endif
%endmacro

%define pic32_stksize_ff_hscale10to19_X4_sse4 16
%macro pic32_stk_ff_hscale10to19_X4_sse4 1
    %if %1
        %assign pic32_sb_ff_hscale10to19_X4_sse4 pic32_stk_base
        %assign pic32_so_ff_hscale10to19_X4_sse4 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale10to19_X4_sse4 + 0 + stack_offset - pic32_so_ff_hscale10to19_X4_sse4 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale10to19_X4_sse4
        %undef pic32_so_ff_hscale10to19_X4_sse4
    %endif
%endmacro

%define pic32_stksize_ff_hscale10to19_X8_sse4 16
%macro pic32_stk_ff_hscale10to19_X8_sse4 1
    %if %1
        %assign pic32_sb_ff_hscale10to19_X8_sse4 pic32_stk_base
        %assign pic32_so_ff_hscale10to19_X8_sse4 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale10to19_X8_sse4 + 0 + stack_offset - pic32_so_ff_hscale10to19_X8_sse4 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale10to19_X8_sse4
        %undef pic32_so_ff_hscale10to19_X8_sse4
    %endif
%endmacro

%define pic32_stksize_ff_hscale12to19_4_sse4 16
%macro pic32_stk_ff_hscale12to19_4_sse4 1
    %if %1
        %assign pic32_sb_ff_hscale12to19_4_sse4 pic32_stk_base
        %assign pic32_so_ff_hscale12to19_4_sse4 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale12to19_4_sse4 + 0 + stack_offset - pic32_so_ff_hscale12to19_4_sse4 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale12to19_4_sse4
        %undef pic32_so_ff_hscale12to19_4_sse4
    %endif
%endmacro

%define pic32_stksize_ff_hscale12to19_8_sse4 16
%macro pic32_stk_ff_hscale12to19_8_sse4 1
    %if %1
        %assign pic32_sb_ff_hscale12to19_8_sse4 pic32_stk_base
        %assign pic32_so_ff_hscale12to19_8_sse4 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale12to19_8_sse4 + 0 + stack_offset - pic32_so_ff_hscale12to19_8_sse4 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale12to19_8_sse4
        %undef pic32_so_ff_hscale12to19_8_sse4
    %endif
%endmacro

%define pic32_stksize_ff_hscale12to19_X4_sse4 16
%macro pic32_stk_ff_hscale12to19_X4_sse4 1
    %if %1
        %assign pic32_sb_ff_hscale12to19_X4_sse4 pic32_stk_base
        %assign pic32_so_ff_hscale12to19_X4_sse4 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale12to19_X4_sse4 + 0 + stack_offset - pic32_so_ff_hscale12to19_X4_sse4 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale12to19_X4_sse4
        %undef pic32_so_ff_hscale12to19_X4_sse4
    %endif
%endmacro

%define pic32_stksize_ff_hscale12to19_X8_sse4 16
%macro pic32_stk_ff_hscale12to19_X8_sse4 1
    %if %1
        %assign pic32_sb_ff_hscale12to19_X8_sse4 pic32_stk_base
        %assign pic32_so_ff_hscale12to19_X8_sse4 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale12to19_X8_sse4 + 0 + stack_offset - pic32_so_ff_hscale12to19_X8_sse4 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale12to19_X8_sse4
        %undef pic32_so_ff_hscale12to19_X8_sse4
    %endif
%endmacro

%define pic32_stksize_ff_hscale14to19_4_sse4 16
%macro pic32_stk_ff_hscale14to19_4_sse4 1
    %if %1
        %assign pic32_sb_ff_hscale14to19_4_sse4 pic32_stk_base
        %assign pic32_so_ff_hscale14to19_4_sse4 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale14to19_4_sse4 + 0 + stack_offset - pic32_so_ff_hscale14to19_4_sse4 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale14to19_4_sse4
        %undef pic32_so_ff_hscale14to19_4_sse4
    %endif
%endmacro

%define pic32_stksize_ff_hscale14to19_8_sse4 16
%macro pic32_stk_ff_hscale14to19_8_sse4 1
    %if %1
        %assign pic32_sb_ff_hscale14to19_8_sse4 pic32_stk_base
        %assign pic32_so_ff_hscale14to19_8_sse4 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale14to19_8_sse4 + 0 + stack_offset - pic32_so_ff_hscale14to19_8_sse4 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale14to19_8_sse4
        %undef pic32_so_ff_hscale14to19_8_sse4
    %endif
%endmacro

%define pic32_stksize_ff_hscale14to19_X4_sse4 16
%macro pic32_stk_ff_hscale14to19_X4_sse4 1
    %if %1
        %assign pic32_sb_ff_hscale14to19_X4_sse4 pic32_stk_base
        %assign pic32_so_ff_hscale14to19_X4_sse4 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale14to19_X4_sse4 + 0 + stack_offset - pic32_so_ff_hscale14to19_X4_sse4 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale14to19_X4_sse4
        %undef pic32_so_ff_hscale14to19_X4_sse4
    %endif
%endmacro

%define pic32_stksize_ff_hscale14to19_X8_sse4 16
%macro pic32_stk_ff_hscale14to19_X8_sse4 1
    %if %1
        %assign pic32_sb_ff_hscale14to19_X8_sse4 pic32_stk_base
        %assign pic32_so_ff_hscale14to19_X8_sse4 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale14to19_X8_sse4 + 0 + stack_offset - pic32_so_ff_hscale14to19_X8_sse4 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef pic32_sb_ff_hscale14to19_X8_sse4
        %undef pic32_so_ff_hscale14to19_X8_sse4
    %endif
%endmacro

%define pic32_stksize_ff_hscale16to19_4_sse4 48
%macro pic32_stk_ff_hscale16to19_4_sse4 1
    %if %1
        %assign pic32_sb_ff_hscale16to19_4_sse4 pic32_stk_base
        %assign pic32_so_ff_hscale16to19_4_sse4 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale16to19_4_sse4 + 0 + stack_offset - pic32_so_ff_hscale16to19_4_sse4 + pic32_depth * gprsize)
        PIC32_COPY $minshort, 16, 16
        %define minshort (rsp + pic32_sb_ff_hscale16to19_4_sse4 + 16 + stack_offset - pic32_so_ff_hscale16to19_4_sse4 + pic32_depth * gprsize)
        PIC32_COPY $unicoeff, 16, 32
        %define unicoeff (rsp + pic32_sb_ff_hscale16to19_4_sse4 + 32 + stack_offset - pic32_so_ff_hscale16to19_4_sse4 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef minshort
        %undef pic32_on_minshort
        %undef unicoeff
        %undef pic32_on_unicoeff
        %undef pic32_sb_ff_hscale16to19_4_sse4
        %undef pic32_so_ff_hscale16to19_4_sse4
    %endif
%endmacro

%define pic32_stksize_ff_hscale16to19_8_sse4 48
%macro pic32_stk_ff_hscale16to19_8_sse4 1
    %if %1
        %assign pic32_sb_ff_hscale16to19_8_sse4 pic32_stk_base
        %assign pic32_so_ff_hscale16to19_8_sse4 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale16to19_8_sse4 + 0 + stack_offset - pic32_so_ff_hscale16to19_8_sse4 + pic32_depth * gprsize)
        PIC32_COPY $minshort, 16, 16
        %define minshort (rsp + pic32_sb_ff_hscale16to19_8_sse4 + 16 + stack_offset - pic32_so_ff_hscale16to19_8_sse4 + pic32_depth * gprsize)
        PIC32_COPY $unicoeff, 16, 32
        %define unicoeff (rsp + pic32_sb_ff_hscale16to19_8_sse4 + 32 + stack_offset - pic32_so_ff_hscale16to19_8_sse4 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef minshort
        %undef pic32_on_minshort
        %undef unicoeff
        %undef pic32_on_unicoeff
        %undef pic32_sb_ff_hscale16to19_8_sse4
        %undef pic32_so_ff_hscale16to19_8_sse4
    %endif
%endmacro

%define pic32_stksize_ff_hscale16to19_X4_sse4 48
%macro pic32_stk_ff_hscale16to19_X4_sse4 1
    %if %1
        %assign pic32_sb_ff_hscale16to19_X4_sse4 pic32_stk_base
        %assign pic32_so_ff_hscale16to19_X4_sse4 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale16to19_X4_sse4 + 0 + stack_offset - pic32_so_ff_hscale16to19_X4_sse4 + pic32_depth * gprsize)
        PIC32_COPY $minshort, 16, 16
        %define minshort (rsp + pic32_sb_ff_hscale16to19_X4_sse4 + 16 + stack_offset - pic32_so_ff_hscale16to19_X4_sse4 + pic32_depth * gprsize)
        PIC32_COPY $unicoeff, 16, 32
        %define unicoeff (rsp + pic32_sb_ff_hscale16to19_X4_sse4 + 32 + stack_offset - pic32_so_ff_hscale16to19_X4_sse4 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef minshort
        %undef pic32_on_minshort
        %undef unicoeff
        %undef pic32_on_unicoeff
        %undef pic32_sb_ff_hscale16to19_X4_sse4
        %undef pic32_so_ff_hscale16to19_X4_sse4
    %endif
%endmacro

%define pic32_stksize_ff_hscale16to19_X8_sse4 48
%macro pic32_stk_ff_hscale16to19_X8_sse4 1
    %if %1
        %assign pic32_sb_ff_hscale16to19_X8_sse4 pic32_stk_base
        %assign pic32_so_ff_hscale16to19_X8_sse4 pic32_so
        PIC32_COPY $max_19bit_int, 16, 0
        %define max_19bit_int (rsp + pic32_sb_ff_hscale16to19_X8_sse4 + 0 + stack_offset - pic32_so_ff_hscale16to19_X8_sse4 + pic32_depth * gprsize)
        PIC32_COPY $minshort, 16, 16
        %define minshort (rsp + pic32_sb_ff_hscale16to19_X8_sse4 + 16 + stack_offset - pic32_so_ff_hscale16to19_X8_sse4 + pic32_depth * gprsize)
        PIC32_COPY $unicoeff, 16, 32
        %define unicoeff (rsp + pic32_sb_ff_hscale16to19_X8_sse4 + 32 + stack_offset - pic32_so_ff_hscale16to19_X8_sse4 + pic32_depth * gprsize)
    %else
        %undef max_19bit_int
        %undef pic32_on_max_19bit_int
        %undef minshort
        %undef pic32_on_minshort
        %undef unicoeff
        %undef pic32_on_unicoeff
        %undef pic32_sb_ff_hscale16to19_X8_sse4
        %undef pic32_so_ff_hscale16to19_X8_sse4
    %endif
%endmacro

%define pic32_stksize_ff_yuva_420_rgb32_ssse3 16
%macro pic32_stk_ff_yuva_420_rgb32_ssse3 1
    %if %1
        %assign pic32_sb_ff_yuva_420_rgb32_ssse3 pic32_stk_base
        %assign pic32_so_ff_yuva_420_rgb32_ssse3 pic32_so
        PIC32_COPY $pw_00ff, 16, 0
        %define pw_00ff (rsp + pic32_sb_ff_yuva_420_rgb32_ssse3 + 0 + stack_offset - pic32_so_ff_yuva_420_rgb32_ssse3 + pic32_depth * gprsize)
    %else
        %undef pw_00ff
        %undef pic32_on_pw_00ff
        %undef pic32_sb_ff_yuva_420_rgb32_ssse3
        %undef pic32_so_ff_yuva_420_rgb32_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_yuva_420_bgr32_ssse3 16
%macro pic32_stk_ff_yuva_420_bgr32_ssse3 1
    %if %1
        %assign pic32_sb_ff_yuva_420_bgr32_ssse3 pic32_stk_base
        %assign pic32_so_ff_yuva_420_bgr32_ssse3 pic32_so
        PIC32_COPY $pw_00ff, 16, 0
        %define pw_00ff (rsp + pic32_sb_ff_yuva_420_bgr32_ssse3 + 0 + stack_offset - pic32_so_ff_yuva_420_bgr32_ssse3 + pic32_depth * gprsize)
    %else
        %undef pw_00ff
        %undef pic32_on_pw_00ff
        %undef pic32_sb_ff_yuva_420_bgr32_ssse3
        %undef pic32_so_ff_yuva_420_bgr32_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_scene_sad16_avx2 64
%macro pic32_stk_ff_scene_sad16_avx2 1
    %if %1
        %assign pic32_sb_ff_scene_sad16_avx2 pic32_stk_base
        %assign pic32_so_ff_scene_sad16_avx2 pic32_so
        PIC32_COPY $pw_1, 64, 0
        %define pw_1 (rsp + pic32_sb_ff_scene_sad16_avx2 + 0 + stack_offset - pic32_so_ff_scene_sad16_avx2 + pic32_depth * gprsize)
    %else
        %undef pw_1
        %undef pic32_on_pw_1
        %undef pic32_sb_ff_scene_sad16_avx2
        %undef pic32_so_ff_scene_sad16_avx2
    %endif
%endmacro

%define pic32_stksize_ff_scene_sad16_avx512 64
%macro pic32_stk_ff_scene_sad16_avx512 1
    %if %1
        %assign pic32_sb_ff_scene_sad16_avx512 pic32_stk_base
        %assign pic32_so_ff_scene_sad16_avx512 pic32_so
        PIC32_COPY $pw_1, 64, 0
        %define pw_1 (rsp + pic32_sb_ff_scene_sad16_avx512 + 0 + stack_offset - pic32_so_ff_scene_sad16_avx512 + pic32_depth * gprsize)
    %else
        %undef pw_1
        %undef pic32_on_pw_1
        %undef pic32_sb_ff_scene_sad16_avx512
        %undef pic32_so_ff_scene_sad16_avx512
    %endif
%endmacro

%define pic32_stksize_ff_blend_grainextract_sse2 16
%macro pic32_stk_ff_blend_grainextract_sse2 1
    %if %1
        %assign pic32_sb_ff_blend_grainextract_sse2 pic32_stk_base
        %assign pic32_so_ff_blend_grainextract_sse2 pic32_so
        PIC32_COPY $pw_128, 16, 0
        %define pw_128 (rsp + pic32_sb_ff_blend_grainextract_sse2 + 0 + stack_offset - pic32_so_ff_blend_grainextract_sse2 + pic32_depth * gprsize)
    %else
        %undef pw_128
        %undef pic32_on_pw_128
        %undef pic32_sb_ff_blend_grainextract_sse2
        %undef pic32_so_ff_blend_grainextract_sse2
    %endif
%endmacro

%define pic32_stksize_ff_blend_multiply_sse2 16
%macro pic32_stk_ff_blend_multiply_sse2 1
    %if %1
        %assign pic32_sb_ff_blend_multiply_sse2 pic32_stk_base
        %assign pic32_so_ff_blend_multiply_sse2 pic32_so
        PIC32_COPY $pw_1, 16, 0
        %define pw_1 (rsp + pic32_sb_ff_blend_multiply_sse2 + 0 + stack_offset - pic32_so_ff_blend_multiply_sse2 + pic32_depth * gprsize)
    %else
        %undef pw_1
        %undef pic32_on_pw_1
        %undef pic32_sb_ff_blend_multiply_sse2
        %undef pic32_so_ff_blend_multiply_sse2
    %endif
%endmacro

%define pic32_stksize_ff_blend_screen_sse2 32
%macro pic32_stk_ff_blend_screen_sse2 1
    %if %1
        %assign pic32_sb_ff_blend_screen_sse2 pic32_stk_base
        %assign pic32_so_ff_blend_screen_sse2 pic32_so
        PIC32_COPY $pw_1, 16, 0
        %define pw_1 (rsp + pic32_sb_ff_blend_screen_sse2 + 0 + stack_offset - pic32_so_ff_blend_screen_sse2 + pic32_depth * gprsize)
        PIC32_COPY $pw_255, 16, 16
        %define pw_255 (rsp + pic32_sb_ff_blend_screen_sse2 + 16 + stack_offset - pic32_so_ff_blend_screen_sse2 + pic32_depth * gprsize)
    %else
        %undef pw_1
        %undef pic32_on_pw_1
        %undef pw_255
        %undef pic32_on_pw_255
        %undef pic32_sb_ff_blend_screen_sse2
        %undef pic32_so_ff_blend_screen_sse2
    %endif
%endmacro

%define pic32_stksize_ff_blend_grainmerge_sse2 16
%macro pic32_stk_ff_blend_grainmerge_sse2 1
    %if %1
        %assign pic32_sb_ff_blend_grainmerge_sse2 pic32_stk_base
        %assign pic32_so_ff_blend_grainmerge_sse2 pic32_so
        PIC32_COPY $pw_128, 16, 0
        %define pw_128 (rsp + pic32_sb_ff_blend_grainmerge_sse2 + 0 + stack_offset - pic32_so_ff_blend_grainmerge_sse2 + pic32_depth * gprsize)
    %else
        %undef pw_128
        %undef pic32_on_pw_128
        %undef pic32_sb_ff_blend_grainmerge_sse2
        %undef pic32_so_ff_blend_grainmerge_sse2
    %endif
%endmacro

%define pic32_stksize_ff_blend_hardmix_sse2 48
%macro pic32_stk_ff_blend_hardmix_sse2 1
    %if %1
        %assign pic32_sb_ff_blend_hardmix_sse2 pic32_stk_base
        %assign pic32_so_ff_blend_hardmix_sse2 pic32_so
        PIC32_COPY $pb_255, 16, 0
        %define pb_255 (rsp + pic32_sb_ff_blend_hardmix_sse2 + 0 + stack_offset - pic32_so_ff_blend_hardmix_sse2 + pic32_depth * gprsize)
        PIC32_COPY $pb_128, 16, 16
        %define pb_128 (rsp + pic32_sb_ff_blend_hardmix_sse2 + 16 + stack_offset - pic32_so_ff_blend_hardmix_sse2 + pic32_depth * gprsize)
        PIC32_COPY $pb_127, 16, 32
        %define pb_127 (rsp + pic32_sb_ff_blend_hardmix_sse2 + 32 + stack_offset - pic32_so_ff_blend_hardmix_sse2 + pic32_depth * gprsize)
    %else
        %undef pb_255
        %undef pic32_on_pb_255
        %undef pb_128
        %undef pic32_on_pb_128
        %undef pb_127
        %undef pic32_on_pb_127
        %undef pic32_sb_ff_blend_hardmix_sse2
        %undef pic32_so_ff_blend_hardmix_sse2
    %endif
%endmacro

%define pic32_stksize_ff_blend_phoenix_sse2 16
%macro pic32_stk_ff_blend_phoenix_sse2 1
    %if %1
        %assign pic32_sb_ff_blend_phoenix_sse2 pic32_stk_base
        %assign pic32_so_ff_blend_phoenix_sse2 pic32_so
        PIC32_COPY $pb_255, 16, 0
        %define pb_255 (rsp + pic32_sb_ff_blend_phoenix_sse2 + 0 + stack_offset - pic32_so_ff_blend_phoenix_sse2 + pic32_depth * gprsize)
    %else
        %undef pb_255
        %undef pic32_on_pb_255
        %undef pic32_sb_ff_blend_phoenix_sse2
        %undef pic32_so_ff_blend_phoenix_sse2
    %endif
%endmacro

%define pic32_stksize_ff_blend_divide_sse2 16
%macro pic32_stk_ff_blend_divide_sse2 1
    %if %1
        %assign pic32_sb_ff_blend_divide_sse2 pic32_stk_base
        %assign pic32_so_ff_blend_divide_sse2 pic32_so
        PIC32_COPY $ps_255, 16, 0
        %define ps_255 (rsp + pic32_sb_ff_blend_divide_sse2 + 0 + stack_offset - pic32_so_ff_blend_divide_sse2 + pic32_depth * gprsize)
    %else
        %undef ps_255
        %undef pic32_on_ps_255
        %undef pic32_sb_ff_blend_divide_sse2
        %undef pic32_so_ff_blend_divide_sse2
    %endif
%endmacro

%define pic32_stksize_ff_blend_extremity_sse2 16
%macro pic32_stk_ff_blend_extremity_sse2 1
    %if %1
        %assign pic32_sb_ff_blend_extremity_sse2 pic32_stk_base
        %assign pic32_so_ff_blend_extremity_sse2 pic32_so
        PIC32_COPY $pw_255, 16, 0
        %define pw_255 (rsp + pic32_sb_ff_blend_extremity_sse2 + 0 + stack_offset - pic32_so_ff_blend_extremity_sse2 + pic32_depth * gprsize)
    %else
        %undef pw_255
        %undef pic32_on_pw_255
        %undef pic32_sb_ff_blend_extremity_sse2
        %undef pic32_so_ff_blend_extremity_sse2
    %endif
%endmacro

%define pic32_stksize_ff_blend_negation_sse2 16
%macro pic32_stk_ff_blend_negation_sse2 1
    %if %1
        %assign pic32_sb_ff_blend_negation_sse2 pic32_stk_base
        %assign pic32_so_ff_blend_negation_sse2 pic32_so
        PIC32_COPY $pw_255, 16, 0
        %define pw_255 (rsp + pic32_sb_ff_blend_negation_sse2 + 0 + stack_offset - pic32_so_ff_blend_negation_sse2 + pic32_depth * gprsize)
    %else
        %undef pw_255
        %undef pic32_on_pw_255
        %undef pic32_sb_ff_blend_negation_sse2
        %undef pic32_so_ff_blend_negation_sse2
    %endif
%endmacro

%define pic32_stksize_ff_blend_extremity_ssse3 16
%macro pic32_stk_ff_blend_extremity_ssse3 1
    %if %1
        %assign pic32_sb_ff_blend_extremity_ssse3 pic32_stk_base
        %assign pic32_so_ff_blend_extremity_ssse3 pic32_so
        PIC32_COPY $pw_255, 16, 0
        %define pw_255 (rsp + pic32_sb_ff_blend_extremity_ssse3 + 0 + stack_offset - pic32_so_ff_blend_extremity_ssse3 + pic32_depth * gprsize)
    %else
        %undef pw_255
        %undef pic32_on_pw_255
        %undef pic32_sb_ff_blend_extremity_ssse3
        %undef pic32_so_ff_blend_extremity_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_blend_negation_ssse3 16
%macro pic32_stk_ff_blend_negation_ssse3 1
    %if %1
        %assign pic32_sb_ff_blend_negation_ssse3 pic32_stk_base
        %assign pic32_so_ff_blend_negation_ssse3 pic32_so
        PIC32_COPY $pw_255, 16, 0
        %define pw_255 (rsp + pic32_sb_ff_blend_negation_ssse3 + 0 + stack_offset - pic32_so_ff_blend_negation_ssse3 + pic32_depth * gprsize)
    %else
        %undef pw_255
        %undef pic32_on_pw_255
        %undef pic32_sb_ff_blend_negation_ssse3
        %undef pic32_so_ff_blend_negation_ssse3
    %endif
%endmacro

%define pic32_stksize_ff_blend_grainextract_avx2 16
%macro pic32_stk_ff_blend_grainextract_avx2 1
    %if %1
        %assign pic32_sb_ff_blend_grainextract_avx2 pic32_stk_base
        %assign pic32_so_ff_blend_grainextract_avx2 pic32_so
        PIC32_COPY $pw_128, 16, 0
        %define pw_128 (rsp + pic32_sb_ff_blend_grainextract_avx2 + 0 + stack_offset - pic32_so_ff_blend_grainextract_avx2 + pic32_depth * gprsize)
    %else
        %undef pw_128
        %undef pic32_on_pw_128
        %undef pic32_sb_ff_blend_grainextract_avx2
        %undef pic32_so_ff_blend_grainextract_avx2
    %endif
%endmacro

%define pic32_stksize_ff_blend_multiply_avx2 16
%macro pic32_stk_ff_blend_multiply_avx2 1
    %if %1
        %assign pic32_sb_ff_blend_multiply_avx2 pic32_stk_base
        %assign pic32_so_ff_blend_multiply_avx2 pic32_so
        PIC32_COPY $pw_1, 16, 0
        %define pw_1 (rsp + pic32_sb_ff_blend_multiply_avx2 + 0 + stack_offset - pic32_so_ff_blend_multiply_avx2 + pic32_depth * gprsize)
    %else
        %undef pw_1
        %undef pic32_on_pw_1
        %undef pic32_sb_ff_blend_multiply_avx2
        %undef pic32_so_ff_blend_multiply_avx2
    %endif
%endmacro

%define pic32_stksize_ff_blend_screen_avx2 32
%macro pic32_stk_ff_blend_screen_avx2 1
    %if %1
        %assign pic32_sb_ff_blend_screen_avx2 pic32_stk_base
        %assign pic32_so_ff_blend_screen_avx2 pic32_so
        PIC32_COPY $pw_1, 16, 0
        %define pw_1 (rsp + pic32_sb_ff_blend_screen_avx2 + 0 + stack_offset - pic32_so_ff_blend_screen_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pw_255, 16, 16
        %define pw_255 (rsp + pic32_sb_ff_blend_screen_avx2 + 16 + stack_offset - pic32_so_ff_blend_screen_avx2 + pic32_depth * gprsize)
    %else
        %undef pw_1
        %undef pic32_on_pw_1
        %undef pw_255
        %undef pic32_on_pw_255
        %undef pic32_sb_ff_blend_screen_avx2
        %undef pic32_so_ff_blend_screen_avx2
    %endif
%endmacro

%define pic32_stksize_ff_blend_grainmerge_avx2 16
%macro pic32_stk_ff_blend_grainmerge_avx2 1
    %if %1
        %assign pic32_sb_ff_blend_grainmerge_avx2 pic32_stk_base
        %assign pic32_so_ff_blend_grainmerge_avx2 pic32_so
        PIC32_COPY $pw_128, 16, 0
        %define pw_128 (rsp + pic32_sb_ff_blend_grainmerge_avx2 + 0 + stack_offset - pic32_so_ff_blend_grainmerge_avx2 + pic32_depth * gprsize)
    %else
        %undef pw_128
        %undef pic32_on_pw_128
        %undef pic32_sb_ff_blend_grainmerge_avx2
        %undef pic32_so_ff_blend_grainmerge_avx2
    %endif
%endmacro

%define pic32_stksize_ff_blend_hardmix_avx2 48
%macro pic32_stk_ff_blend_hardmix_avx2 1
    %if %1
        %assign pic32_sb_ff_blend_hardmix_avx2 pic32_stk_base
        %assign pic32_so_ff_blend_hardmix_avx2 pic32_so
        PIC32_COPY $pb_255, 16, 0
        %define pb_255 (rsp + pic32_sb_ff_blend_hardmix_avx2 + 0 + stack_offset - pic32_so_ff_blend_hardmix_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pb_128, 16, 16
        %define pb_128 (rsp + pic32_sb_ff_blend_hardmix_avx2 + 16 + stack_offset - pic32_so_ff_blend_hardmix_avx2 + pic32_depth * gprsize)
        PIC32_COPY $pb_127, 16, 32
        %define pb_127 (rsp + pic32_sb_ff_blend_hardmix_avx2 + 32 + stack_offset - pic32_so_ff_blend_hardmix_avx2 + pic32_depth * gprsize)
    %else
        %undef pb_255
        %undef pic32_on_pb_255
        %undef pb_128
        %undef pic32_on_pb_128
        %undef pb_127
        %undef pic32_on_pb_127
        %undef pic32_sb_ff_blend_hardmix_avx2
        %undef pic32_so_ff_blend_hardmix_avx2
    %endif
%endmacro

%define pic32_stksize_ff_blend_phoenix_avx2 16
%macro pic32_stk_ff_blend_phoenix_avx2 1
    %if %1
        %assign pic32_sb_ff_blend_phoenix_avx2 pic32_stk_base
        %assign pic32_so_ff_blend_phoenix_avx2 pic32_so
        PIC32_COPY $pb_255, 16, 0
        %define pb_255 (rsp + pic32_sb_ff_blend_phoenix_avx2 + 0 + stack_offset - pic32_so_ff_blend_phoenix_avx2 + pic32_depth * gprsize)
    %else
        %undef pb_255
        %undef pic32_on_pb_255
        %undef pic32_sb_ff_blend_phoenix_avx2
        %undef pic32_so_ff_blend_phoenix_avx2
    %endif
%endmacro

%define pic32_stksize_ff_blend_extremity_avx2 16
%macro pic32_stk_ff_blend_extremity_avx2 1
    %if %1
        %assign pic32_sb_ff_blend_extremity_avx2 pic32_stk_base
        %assign pic32_so_ff_blend_extremity_avx2 pic32_so
        PIC32_COPY $pw_255, 16, 0
        %define pw_255 (rsp + pic32_sb_ff_blend_extremity_avx2 + 0 + stack_offset - pic32_so_ff_blend_extremity_avx2 + pic32_depth * gprsize)
    %else
        %undef pw_255
        %undef pic32_on_pw_255
        %undef pic32_sb_ff_blend_extremity_avx2
        %undef pic32_so_ff_blend_extremity_avx2
    %endif
%endmacro

%define pic32_stksize_ff_blend_negation_avx2 16
%macro pic32_stk_ff_blend_negation_avx2 1
    %if %1
        %assign pic32_sb_ff_blend_negation_avx2 pic32_stk_base
        %assign pic32_so_ff_blend_negation_avx2 pic32_so
        PIC32_COPY $pw_255, 16, 0
        %define pw_255 (rsp + pic32_sb_ff_blend_negation_avx2 + 0 + stack_offset - pic32_so_ff_blend_negation_avx2 + pic32_depth * gprsize)
    %else
        %undef pw_255
        %undef pic32_on_pw_255
        %undef pic32_sb_ff_blend_negation_avx2
        %undef pic32_so_ff_blend_negation_avx2
    %endif
%endmacro

%define pic32_stksize_ff_maskedmerge8_sse2 48
%macro pic32_stk_ff_maskedmerge8_sse2 1
    %if %1
        %assign pic32_sb_ff_maskedmerge8_sse2 pic32_stk_base
        %assign pic32_so_ff_maskedmerge8_sse2 pic32_so
        PIC32_COPY $pw_255, 16, 0
        %define pw_255 (rsp + pic32_sb_ff_maskedmerge8_sse2 + 0 + stack_offset - pic32_so_ff_maskedmerge8_sse2 + pic32_depth * gprsize)
        PIC32_COPY $pw_127, 16, 16
        %define pw_127 (rsp + pic32_sb_ff_maskedmerge8_sse2 + 16 + stack_offset - pic32_so_ff_maskedmerge8_sse2 + pic32_depth * gprsize)
        PIC32_COPY $pw_32897, 16, 32
        %define pw_32897 (rsp + pic32_sb_ff_maskedmerge8_sse2 + 32 + stack_offset - pic32_so_ff_maskedmerge8_sse2 + pic32_depth * gprsize)
    %else
        %undef pw_255
        %undef pic32_on_pw_255
        %undef pw_127
        %undef pic32_on_pw_127
        %undef pw_32897
        %undef pic32_on_pw_32897
        %undef pic32_sb_ff_maskedmerge8_sse2
        %undef pic32_so_ff_maskedmerge8_sse2
    %endif
%endmacro

%define pic32_stksize_ff_overlay_row_44_sse4 48
%macro pic32_stk_ff_overlay_row_44_sse4 1
    %if %1
        %assign pic32_sb_ff_overlay_row_44_sse4 pic32_stk_base
        %assign pic32_so_ff_overlay_row_44_sse4 pic32_so
        PIC32_COPY $pw_255, 16, 0
        %define pw_255 (rsp + pic32_sb_ff_overlay_row_44_sse4 + 0 + stack_offset - pic32_so_ff_overlay_row_44_sse4 + pic32_depth * gprsize)
        PIC32_COPY $pw_128, 16, 16
        %define pw_128 (rsp + pic32_sb_ff_overlay_row_44_sse4 + 16 + stack_offset - pic32_so_ff_overlay_row_44_sse4 + pic32_depth * gprsize)
        PIC32_COPY $pw_257, 16, 32
        %define pw_257 (rsp + pic32_sb_ff_overlay_row_44_sse4 + 32 + stack_offset - pic32_so_ff_overlay_row_44_sse4 + pic32_depth * gprsize)
    %else
        %undef pw_255
        %undef pic32_on_pw_255
        %undef pw_128
        %undef pic32_on_pw_128
        %undef pw_257
        %undef pic32_on_pw_257
        %undef pic32_sb_ff_overlay_row_44_sse4
        %undef pic32_so_ff_overlay_row_44_sse4
    %endif
%endmacro

%define pic32_stksize_ff_overlay_row_22_sse4 48
%macro pic32_stk_ff_overlay_row_22_sse4 1
    %if %1
        %assign pic32_sb_ff_overlay_row_22_sse4 pic32_stk_base
        %assign pic32_so_ff_overlay_row_22_sse4 pic32_so
        PIC32_COPY $pw_255, 16, 0
        %define pw_255 (rsp + pic32_sb_ff_overlay_row_22_sse4 + 0 + stack_offset - pic32_so_ff_overlay_row_22_sse4 + pic32_depth * gprsize)
        PIC32_COPY $pw_128, 16, 16
        %define pw_128 (rsp + pic32_sb_ff_overlay_row_22_sse4 + 16 + stack_offset - pic32_so_ff_overlay_row_22_sse4 + pic32_depth * gprsize)
        PIC32_COPY $pw_257, 16, 32
        %define pw_257 (rsp + pic32_sb_ff_overlay_row_22_sse4 + 32 + stack_offset - pic32_so_ff_overlay_row_22_sse4 + pic32_depth * gprsize)
    %else
        %undef pw_255
        %undef pic32_on_pw_255
        %undef pw_128
        %undef pic32_on_pw_128
        %undef pw_257
        %undef pic32_on_pw_257
        %undef pic32_sb_ff_overlay_row_22_sse4
        %undef pic32_so_ff_overlay_row_22_sse4
    %endif
%endmacro

%define pic32_stksize_ff_overlay_row_20_sse4 64
%macro pic32_stk_ff_overlay_row_20_sse4 1
    %if %1
        %assign pic32_sb_ff_overlay_row_20_sse4 pic32_stk_base
        %assign pic32_so_ff_overlay_row_20_sse4 pic32_so
        PIC32_COPY $pw_255, 16, 0
        %define pw_255 (rsp + pic32_sb_ff_overlay_row_20_sse4 + 0 + stack_offset - pic32_so_ff_overlay_row_20_sse4 + pic32_depth * gprsize)
        PIC32_COPY $pw_128, 16, 16
        %define pw_128 (rsp + pic32_sb_ff_overlay_row_20_sse4 + 16 + stack_offset - pic32_so_ff_overlay_row_20_sse4 + pic32_depth * gprsize)
        PIC32_COPY $pw_257, 16, 32
        %define pw_257 (rsp + pic32_sb_ff_overlay_row_20_sse4 + 32 + stack_offset - pic32_so_ff_overlay_row_20_sse4 + pic32_depth * gprsize)
        PIC32_COPY $pb_1, 16, 48
        %define pb_1 (rsp + pic32_sb_ff_overlay_row_20_sse4 + 48 + stack_offset - pic32_so_ff_overlay_row_20_sse4 + pic32_depth * gprsize)
    %else
        %undef pw_255
        %undef pic32_on_pw_255
        %undef pw_128
        %undef pic32_on_pw_128
        %undef pw_257
        %undef pic32_on_pw_257
        %undef pb_1
        %undef pic32_on_pb_1
        %undef pic32_sb_ff_overlay_row_20_sse4
        %undef pic32_so_ff_overlay_row_20_sse4
    %endif
%endmacro

%define pic32_stksize_ff_remap1_8bit_line_avx2 16
%macro pic32_stk_ff_remap1_8bit_line_avx2 1
    %if %1
        %assign pic32_sb_ff_remap1_8bit_line_avx2 pic32_stk_base
        %assign pic32_so_ff_remap1_8bit_line_avx2 pic32_so
        PIC32_COPY $pb_mask, 16, 0
        %define pb_mask (rsp + pic32_sb_ff_remap1_8bit_line_avx2 + 0 + stack_offset - pic32_so_ff_remap1_8bit_line_avx2 + pic32_depth * gprsize)
    %else
        %undef pb_mask
        %undef pic32_on_pb_mask
        %undef pic32_sb_ff_remap1_8bit_line_avx2
        %undef pic32_so_ff_remap1_8bit_line_avx2
    %endif
%endmacro

%define pic32_stksize_ff_remap1_16bit_line_avx2 16
%macro pic32_stk_ff_remap1_16bit_line_avx2 1
    %if %1
        %assign pic32_sb_ff_remap1_16bit_line_avx2 pic32_stk_base
        %assign pic32_so_ff_remap1_16bit_line_avx2 pic32_so
        PIC32_COPY $pw_mask, 16, 0
        %define pw_mask (rsp + pic32_sb_ff_remap1_16bit_line_avx2 + 0 + stack_offset - pic32_so_ff_remap1_16bit_line_avx2 + pic32_depth * gprsize)
    %else
        %undef pw_mask
        %undef pic32_on_pw_mask
        %undef pic32_sb_ff_remap1_16bit_line_avx2
        %undef pic32_so_ff_remap1_16bit_line_avx2
    %endif
%endmacro

%define pic32_stksize_ff_remap2_8bit_line_avx2 16
%macro pic32_stk_ff_remap2_8bit_line_avx2 1
    %if %1
        %assign pic32_sb_ff_remap2_8bit_line_avx2 pic32_stk_base
        %assign pic32_so_ff_remap2_8bit_line_avx2 pic32_so
        PIC32_COPY $pd_255, 16, 0
        %define pd_255 (rsp + pic32_sb_ff_remap2_8bit_line_avx2 + 0 + stack_offset - pic32_so_ff_remap2_8bit_line_avx2 + pic32_depth * gprsize)
    %else
        %undef pd_255
        %undef pic32_on_pd_255
        %undef pic32_sb_ff_remap2_8bit_line_avx2
        %undef pic32_so_ff_remap2_8bit_line_avx2
    %endif
%endmacro

%define pic32_stksize_ff_remap2_16bit_line_avx2 16
%macro pic32_stk_ff_remap2_16bit_line_avx2 1
    %if %1
        %assign pic32_sb_ff_remap2_16bit_line_avx2 pic32_stk_base
        %assign pic32_so_ff_remap2_16bit_line_avx2 pic32_so
        PIC32_COPY $pd_65535, 16, 0
        %define pd_65535 (rsp + pic32_sb_ff_remap2_16bit_line_avx2 + 0 + stack_offset - pic32_so_ff_remap2_16bit_line_avx2 + pic32_depth * gprsize)
    %else
        %undef pd_65535
        %undef pic32_on_pd_65535
        %undef pic32_sb_ff_remap2_16bit_line_avx2
        %undef pic32_so_ff_remap2_16bit_line_avx2
    %endif
%endmacro

; Functions that use no constant and call nothing: no base register
%macro pic32_nobase_ff_ps_add_squares_sse 0
%endmacro
%macro pic32_nobase_ff_ps_add_squares_sse3 0
%endmacro
%macro pic32_nobase_ff_ps_mul_pair_single_sse 0
%endmacro
%macro pic32_nobase_ff_ps_stereo_interpolate_sse3 0
%endmacro
%macro pic32_nobase_ff_ps_stereo_interpolate_ipdopd_sse3 0
%endmacro
%macro pic32_nobase_ff_ps_hybrid_analysis_ileave_sse 0
%endmacro
%macro pic32_nobase_ff_ps_hybrid_synthesis_deint_sse 0
%endmacro
%macro pic32_nobase_ff_ps_hybrid_synthesis_deint_sse4 0
%endmacro
%macro pic32_nobase_ff_ps_hybrid_analysis_fma3 0
%endmacro
%macro pic32_nobase_ff_ac3_exponent_min_sse2 0
%endmacro
%macro pic32_nobase_ff_ac3_downmix_3_to_1_sse 0
%endmacro
%macro pic32_nobase_ff_ac3_downmix_3_to_2_sse 0
%endmacro
%macro pic32_nobase_ff_ac3_downmix_3_to_1_avx 0
%endmacro
%macro pic32_nobase_ff_ac3_downmix_3_to_2_avx 0
%endmacro
%macro pic32_nobase_ff_ac3_downmix_3_to_1_fma3 0
%endmacro
%macro pic32_nobase_ff_ac3_downmix_3_to_2_fma3 0
%endmacro
%macro pic32_nobase_ff_ac3_downmix_4_to_1_sse 0
%endmacro
%macro pic32_nobase_ff_ac3_downmix_4_to_2_sse 0
%endmacro
%macro pic32_nobase_ff_ac3_downmix_4_to_1_avx 0
%endmacro
%macro pic32_nobase_ff_ac3_downmix_4_to_2_avx 0
%endmacro
%macro pic32_nobase_ff_ac3_downmix_4_to_1_fma3 0
%endmacro
%macro pic32_nobase_ff_ac3_downmix_4_to_2_fma3 0
%endmacro
%macro pic32_nobase_ff_ac3_downmix_5_to_1_sse 0
%endmacro
%macro pic32_nobase_ff_ac3_downmix_5_to_2_sse 0
%endmacro
%macro pic32_nobase_ff_ac3_downmix_5_to_1_avx 0
%endmacro
%macro pic32_nobase_ff_ac3_downmix_5_to_2_avx 0
%endmacro
%macro pic32_nobase_ff_ac3_downmix_5_to_1_fma3 0
%endmacro
%macro pic32_nobase_ff_ac3_downmix_5_to_2_fma3 0
%endmacro
%macro pic32_nobase_ff_ac3_downmix_6_to_1_sse 0
%endmacro
%macro pic32_nobase_ff_ac3_downmix_6_to_2_sse 0
%endmacro
%macro pic32_nobase_ff_ac3_downmix_6_to_1_avx 0
%endmacro
%macro pic32_nobase_ff_ac3_downmix_6_to_2_avx 0
%endmacro
%macro pic32_nobase_ff_ac3_downmix_6_to_1_fma3 0
%endmacro
%macro pic32_nobase_ff_ac3_downmix_6_to_2_fma3 0
%endmacro
%macro pic32_nobase_ff_alac_decorrelate_stereo_sse4 0
%endmacro
%macro pic32_nobase_ff_alac_append_extra_bits_stereo_sse2 0
%endmacro
%macro pic32_nobase_ff_alac_append_extra_bits_mono_sse2 0
%endmacro
%macro pic32_nobase_ff_scalarproduct_int16_sse2 0
%endmacro
%macro pic32_nobase_ff_scalarproduct_int16_avx2 0
%endmacro
%macro pic32_nobase_ff_vector_clip_int32_int_sse2 0
%endmacro
%macro pic32_nobase_ff_vector_clip_int32_sse2 0
%endmacro
%macro pic32_nobase_ff_vector_clip_int32_sse4 0
%endmacro
%macro pic32_nobase_ff_vector_clipf_sse 0
%endmacro
%macro pic32_nobase_ff_clear_block_sse 0
%endmacro
%macro pic32_nobase_ff_clear_block_avx 0
%endmacro
%macro pic32_nobase_ff_clear_blocks_sse 0
%endmacro
%macro pic32_nobase_ff_clear_blocks_avx 0
%endmacro
%macro pic32_nobase_ff_fill_block_tab_8_sse2 0
%endmacro
%macro pic32_nobase_ff_fill_block_tab_16_sse2 0
%endmacro
%macro pic32_nobase_ff_fill_block_tab_8_avx2 0
%endmacro
%macro pic32_nobase_ff_fill_block_tab_16_avx2 0
%endmacro
%macro pic32_nobase_ff_bswap32_buf_sse2 0
%endmacro
%macro pic32_nobase_ff_lfe_fir0_float_sse2 0
%endmacro
%macro pic32_nobase_ff_lfe_fir0_float_avx 0
%endmacro
%macro pic32_nobase_ff_lfe_fir0_float_fma3 0
%endmacro
%macro pic32_nobase_ff_lfe_fir1_float_sse3 0
%endmacro
%macro pic32_nobase_ff_lfe_fir1_float_avx 0
%endmacro
%macro pic32_nobase_ff_add_dirac_obmc32_sse2 0
%endmacro
%macro pic32_nobase_ff_add_dirac_obmc16_sse2 0
%endmacro
%macro pic32_nobase_ff_add_dirac_obmc8_sse2 0
%endmacro
%macro pic32_nobase_ff_dequant_subband_32_sse4 0
%endmacro
%macro pic32_nobase_ff_reorder_pixels_sse2 0
%endmacro
%macro pic32_nobase_ff_reorder_pixels_avx2 0
%endmacro
%macro pic32_nobase_ff_flac_lpc_16_sse4 0
%endmacro
%macro pic32_nobase_ff_flac_lpc_32_sse4 0
%endmacro
%macro pic32_nobase_ff_flac_lpc_32_xop 0
%endmacro
%macro pic32_nobase_ff_flac_wasted_32_sse2 0
%endmacro
%macro pic32_nobase_ff_flac_wasted_33_sse4 0
%endmacro
%macro pic32_nobase_ff_flac_decorrelate_ls_16_sse2 0
%endmacro
%macro pic32_nobase_ff_flac_decorrelate_rs_16_sse2 0
%endmacro
%macro pic32_nobase_ff_flac_decorrelate_ms_16_sse2 0
%endmacro
%macro pic32_nobase_ff_flac_decorrelate_ls_32_sse2 0
%endmacro
%macro pic32_nobase_ff_flac_decorrelate_rs_32_sse2 0
%endmacro
%macro pic32_nobase_ff_flac_decorrelate_ms_32_sse2 0
%endmacro
%macro pic32_nobase_ff_flac_decorrelate_indep2_32_ssse3 0
%endmacro
%macro pic32_nobase_ff_flac_decorrelate_indep4_16_ssse3 0
%endmacro
%macro pic32_nobase_ff_flac_decorrelate_indep4_32_ssse3 0
%endmacro
%macro pic32_nobase_ff_flac_decorrelate_indep6_16_ssse3 0
%endmacro
%macro pic32_nobase_ff_flac_decorrelate_indep6_32_ssse3 0
%endmacro
%macro pic32_nobase_ff_flac_decorrelate_indep4_32_avx 0
%endmacro
%macro pic32_nobase_ff_flac_decorrelate_indep6_32_avx 0
%endmacro
%macro pic32_nobase_ff_vc1_avg_mspel_mc00_8_sse2 0
%endmacro
%macro pic32_nobase_ff_avg_pixels8x8_sse2 0
%endmacro
%macro pic32_nobase_ff_avg_pixels8_sse2 0
%endmacro
%macro pic32_nobase_ff_vc1_put_mspel_mc00_8_sse2 0
%endmacro
%macro pic32_nobase_ff_put_pixels8x8_sse2 0
%endmacro
%macro pic32_nobase_ff_put_pixels8_sse2 0
%endmacro
%macro pic32_nobase_ff_vc1_put_mspel_mc00_16_sse2 0
%endmacro
%macro pic32_nobase_ff_put_pixels16x16_sse2 0
%endmacro
%macro pic32_nobase_ff_put_pixels16_sse2 0
%endmacro
%macro pic32_nobase_ff_vc1_avg_mspel_mc00_16_sse2 0
%endmacro
%macro pic32_nobase_ff_avg_pixels16x16_sse2 0
%endmacro
%macro pic32_nobase_ff_avg_pixels16_sse2 0
%endmacro
%macro pic32_nobase_ff_h264_idct8_dc_add_8_mmxext 0
%endmacro
%macro pic32_nobase_ff_h264_luma_dc_dequant_idct_sse2 0
%endmacro
%macro pic32_nobase_ff_h264_idct_dc_add_8_sse2 0
%endmacro
%macro pic32_nobase_ff_h264_idct_dc_add_8_avx 0
%endmacro
%macro pic32_nobase_ff_pred16x16_vertical_8_sse 0
%endmacro
%macro pic32_nobase_ff_pred16x16_horizontal_8_sse2 0
%endmacro
%macro pic32_nobase_ff_pred16x16_horizontal_8_avx2 0
%endmacro
%macro pic32_nobase_ff_pred16x16_dc_8_sse2 0
%endmacro
%macro pic32_nobase_ff_pred16x16_dc_8_ssse3 0
%endmacro
%macro pic32_nobase_ff_pred16x16_tm_vp8_8_sse2 0
%endmacro
%macro pic32_nobase_ff_pred16x16_tm_vp8_8_avx2 0
%endmacro
%macro pic32_nobase_ff_pred8x8_vertical_8_sse2 0
%endmacro
%macro pic32_nobase_ff_pred8x8_horizontal_8_sse2 0
%endmacro
%macro pic32_nobase_ff_pred8x8_horizontal_8_avx2 0
%endmacro
%macro pic32_nobase_ff_pred8x8_top_dc_8_sse2 0
%endmacro
%macro pic32_nobase_ff_pred8x8_dc_8_sse2 0
%endmacro
%macro pic32_nobase_ff_pred8x8_dc_rv40_8_sse2 0
%endmacro
%macro pic32_nobase_ff_pred8x8_tm_vp8_8_sse2 0
%endmacro
%macro pic32_nobase_ff_pred4x4_dc_8_sse2 0
%endmacro
%macro pic32_nobase_ff_pred4x4_tm_vp8_8_sse2 0
%endmacro
%macro pic32_nobase_ff_pred4x4_down_right_10_sse2 0
%endmacro
%macro pic32_nobase_ff_pred4x4_down_right_10_ssse3 0
%endmacro
%macro pic32_nobase_ff_pred4x4_down_right_10_avx 0
%endmacro
%macro pic32_nobase_ff_pred4x4_vertical_right_10_sse2 0
%endmacro
%macro pic32_nobase_ff_pred4x4_vertical_right_10_ssse3 0
%endmacro
%macro pic32_nobase_ff_pred4x4_vertical_right_10_avx 0
%endmacro
%macro pic32_nobase_ff_pred4x4_horizontal_down_10_sse2 0
%endmacro
%macro pic32_nobase_ff_pred4x4_horizontal_down_10_ssse3 0
%endmacro
%macro pic32_nobase_ff_pred4x4_horizontal_down_10_avx 0
%endmacro
%macro pic32_nobase_ff_pred4x4_dc_10_sse2 0
%endmacro
%macro pic32_nobase_ff_pred4x4_down_left_10_sse2 0
%endmacro
%macro pic32_nobase_ff_pred4x4_down_left_10_avx 0
%endmacro
%macro pic32_nobase_ff_pred4x4_vertical_left_10_sse2 0
%endmacro
%macro pic32_nobase_ff_pred4x4_vertical_left_10_avx 0
%endmacro
%macro pic32_nobase_ff_pred4x4_horizontal_up_10_sse2 0
%endmacro
%macro pic32_nobase_ff_pred8x8_vertical_10_sse2 0
%endmacro
%macro pic32_nobase_ff_pred8x8_horizontal_10_sse2 0
%endmacro
%macro pic32_nobase_ff_pred8x8_dc_10_sse2 0
%endmacro
%macro pic32_nobase_ff_pred8x8l_vertical_10_sse2 0
%endmacro
%macro pic32_nobase_ff_pred8x8l_vertical_10_avx 0
%endmacro
%macro pic32_nobase_ff_pred8x8l_horizontal_10_sse2 0
%endmacro
%macro pic32_nobase_ff_pred8x8l_horizontal_10_ssse3 0
%endmacro
%macro pic32_nobase_ff_pred8x8l_horizontal_10_avx 0
%endmacro
%macro pic32_nobase_ff_pred8x8l_down_left_10_sse2 0
%endmacro
%macro pic32_nobase_ff_pred8x8l_down_left_10_ssse3 0
%endmacro
%macro pic32_nobase_ff_pred8x8l_down_left_10_avx 0
%endmacro
%macro pic32_nobase_ff_pred8x8l_down_right_10_sse2 0
%endmacro
%macro pic32_nobase_ff_pred8x8l_down_right_10_ssse3 0
%endmacro
%macro pic32_nobase_ff_pred8x8l_down_right_10_avx 0
%endmacro
%macro pic32_nobase_ff_pred8x8l_vertical_right_10_sse2 0
%endmacro
%macro pic32_nobase_ff_pred8x8l_vertical_right_10_ssse3 0
%endmacro
%macro pic32_nobase_ff_pred8x8l_vertical_right_10_avx 0
%endmacro
%macro pic32_nobase_ff_pred8x8l_horizontal_up_10_sse2 0
%endmacro
%macro pic32_nobase_ff_pred8x8l_horizontal_up_10_ssse3 0
%endmacro
%macro pic32_nobase_ff_pred8x8l_horizontal_up_10_avx 0
%endmacro
%macro pic32_nobase_ff_pred16x16_vertical_10_sse2 0
%endmacro
%macro pic32_nobase_ff_pred16x16_horizontal_10_sse2 0
%endmacro
%macro pic32_nobase_ff_pred16x16_left_dc_10_sse2 0
%endmacro
%macro pic32_nobase_ff_put_h264_qpel8_mc00_10_sse2 0
%endmacro
%macro pic32_nobase_ff_put_h264_qpel16_mc00_10_sse2 0
%endmacro
%macro pic32_nobase_ff_avg_h264_qpel8_mc00_10_sse2 0
%endmacro
%macro pic32_nobase_ff_avg_h264_qpel16_mc00_10_sse2 0
%endmacro
%macro pic32_nobase_ff_avg_pixels4_mmxext 0
%endmacro
%macro pic32_nobase_ff_put_pixels4x4_l2_mmxext 0
%endmacro
%macro pic32_nobase_ff_avg_pixels4x4_l2_mmxext 0
%endmacro
%macro pic32_nobase_ff_put_h264_qpel4_hv_lowpass_h_mmxext 0
%endmacro
%macro pic32_nobase_ff_avg_h264_qpel4_hv_lowpass_h_mmxext 0
%endmacro
%macro pic32_nobase_ff_put_h264_qpel8_hv2_lowpass_sse2 0
%endmacro
%macro pic32_nobase_ff_put_h264_qpel16_hv2_lowpass_sse2 0
%endmacro
%macro pic32_nobase_ff_avg_h264_qpel8_hv2_lowpass_sse2 0
%endmacro
%macro pic32_nobase_ff_avg_h264_qpel16_hv2_lowpass_sse2 0
%endmacro
%macro pic32_nobase_ff_put_h264_qpel8_hv2_lowpass_ssse3 0
%endmacro
%macro pic32_nobase_ff_put_h264_qpel16_hv2_lowpass_ssse3 0
%endmacro
%macro pic32_nobase_ff_avg_h264_qpel8_hv2_lowpass_ssse3 0
%endmacro
%macro pic32_nobase_ff_avg_h264_qpel16_hv2_lowpass_ssse3 0
%endmacro
%macro pic32_nobase_ff_put_pixels4_l2_shift5_mmxext 0
%endmacro
%macro pic32_nobase_ff_avg_pixels4_l2_shift5_mmxext 0
%endmacro
%macro pic32_nobase_ff_put_pixels8_l2_shift5_sse2 0
%endmacro
%macro pic32_nobase_ff_avg_pixels8_l2_shift5_sse2 0
%endmacro
%macro pic32_nobase_ff_put_pixels16_l2_shift5_sse2 0
%endmacro
%macro pic32_nobase_ff_avg_pixels16_l2_shift5_sse2 0
%endmacro
%macro pic32_nobase_ff_h264_weight_16_sse2 0
%endmacro
%macro pic32_nobase_ff_h264_weight_4_sse2 0
%endmacro
%macro pic32_nobase_ff_h264_weight_8_sse2 0
%endmacro
%macro pic32_nobase_ff_h264_biweight_16_sse2 0
%endmacro
%macro pic32_nobase_ff_h264_biweight_4_sse2 0
%endmacro
%macro pic32_nobase_ff_h264_biweight_4_ssse3 0
%endmacro
%macro pic32_nobase_ff_h264_biweight_8_sse2 0
%endmacro
%macro pic32_nobase_ff_h264_biweight_16_ssse3 0
%endmacro
%macro pic32_nobase_ff_h264_biweight_8_ssse3 0
%endmacro
%macro pic32_nobase_ff_hevc_add_residual_4_8_sse2 0
%endmacro
%macro pic32_nobase_ff_hevc_add_residual_8_8_sse2 0
%endmacro
%macro pic32_nobase_ff_hevc_add_residual_16_8_sse2 0
%endmacro
%macro pic32_nobase_ff_hevc_add_residual_32_8_sse2 0
%endmacro
%macro pic32_nobase_ff_hevc_add_residual_32_8_avx2 0
%endmacro
%macro pic32_nobase_ff_hevc_dequant_8_ssse3 0
%endmacro
%macro pic32_nobase_ff_hevc_idct_4x4_dc_8_sse2 0
%endmacro
%macro pic32_nobase_ff_hevc_idct_8x8_dc_8_sse2 0
%endmacro
%macro pic32_nobase_ff_hevc_idct_16x16_dc_8_sse2 0
%endmacro
%macro pic32_nobase_ff_hevc_idct_32x32_dc_8_sse2 0
%endmacro
%macro pic32_nobase_ff_hevc_idct_16x16_dc_8_avx2 0
%endmacro
%macro pic32_nobase_ff_hevc_idct_32x32_dc_8_avx2 0
%endmacro
%macro pic32_nobase_ff_hevc_idct_4x4_dc_10_sse2 0
%endmacro
%macro pic32_nobase_ff_hevc_idct_8x8_dc_10_sse2 0
%endmacro
%macro pic32_nobase_ff_hevc_idct_16x16_dc_10_sse2 0
%endmacro
%macro pic32_nobase_ff_hevc_idct_32x32_dc_10_sse2 0
%endmacro
%macro pic32_nobase_ff_hevc_idct_16x16_dc_10_avx2 0
%endmacro
%macro pic32_nobase_ff_hevc_idct_32x32_dc_10_avx2 0
%endmacro
%macro pic32_nobase_ff_hevc_idct_4x4_dc_12_sse2 0
%endmacro
%macro pic32_nobase_ff_hevc_idct_8x8_dc_12_sse2 0
%endmacro
%macro pic32_nobase_ff_hevc_idct_16x16_dc_12_sse2 0
%endmacro
%macro pic32_nobase_ff_hevc_idct_32x32_dc_12_sse2 0
%endmacro
%macro pic32_nobase_ff_hevc_idct_16x16_dc_12_avx2 0
%endmacro
%macro pic32_nobase_ff_hevc_idct_32x32_dc_12_avx2 0
%endmacro
%macro pic32_nobase_ff_hevc_idct_transpose_8x8_sse2 0
%endmacro
%macro pic32_nobase_ff_hevc_idct_transpose_8x8_avx 0
%endmacro
%macro pic32_nobase_ff_hevc_sao_band_filter_8_8_sse2 0
%endmacro
%macro pic32_nobase_ff_hevc_sao_band_filter_16_8_sse2 0
%endmacro
%macro pic32_nobase_ff_hevc_sao_band_filter_32_8_sse2 0
%endmacro
%macro pic32_nobase_ff_hevc_sao_band_filter_48_8_sse2 0
%endmacro
%macro pic32_nobase_ff_hevc_sao_band_filter_64_8_sse2 0
%endmacro
%macro pic32_nobase_ff_hevc_sao_band_filter_8_8_avx 0
%endmacro
%macro pic32_nobase_ff_hevc_sao_band_filter_16_8_avx 0
%endmacro
%macro pic32_nobase_ff_hevc_sao_band_filter_32_8_avx 0
%endmacro
%macro pic32_nobase_ff_hevc_sao_band_filter_48_8_avx 0
%endmacro
%macro pic32_nobase_ff_hevc_sao_band_filter_64_8_avx 0
%endmacro
%macro pic32_nobase_ff_hevc_sao_band_filter_8_8_avx2 0
%endmacro
%macro pic32_nobase_ff_hevc_sao_band_filter_16_8_avx2 0
%endmacro
%macro pic32_nobase_ff_hevc_sao_band_filter_32_8_avx2 0
%endmacro
%macro pic32_nobase_ff_hevc_sao_band_filter_48_8_avx2 0
%endmacro
%macro pic32_nobase_ff_hevc_sao_band_filter_64_8_avx2 0
%endmacro
%macro pic32_nobase_ff_put_pixels8_x2_sse2 0
%endmacro
%macro pic32_nobase_ff_avg_pixels8_x2_sse2 0
%endmacro
%macro pic32_nobase_ff_put_pixels16_x2_sse2 0
%endmacro
%macro pic32_nobase_ff_avg_pixels16_x2_sse2 0
%endmacro
%macro pic32_nobase_ff_put_no_rnd_pixels8_x2_sse2 0
%endmacro
%macro pic32_nobase_ff_avg_no_rnd_pixels16_x2_sse2 0
%endmacro
%macro pic32_nobase_ff_put_no_rnd_pixels16_x2_sse2 0
%endmacro
%macro pic32_nobase_ff_put_pixels8_y2_sse2 0
%endmacro
%macro pic32_nobase_ff_avg_pixels8_y2_sse2 0
%endmacro
%macro pic32_nobase_ff_put_pixels16_y2_sse2 0
%endmacro
%macro pic32_nobase_ff_avg_pixels16_y2_sse2 0
%endmacro
%macro pic32_nobase_ff_put_no_rnd_pixels8_y2_sse2 0
%endmacro
%macro pic32_nobase_ff_avg_no_rnd_pixels16_y2_sse2 0
%endmacro
%macro pic32_nobase_ff_put_no_rnd_pixels16_y2_sse2 0
%endmacro
%macro pic32_nobase_ff_put_pixels16_xy2_sse2 0
%endmacro
%macro pic32_nobase_ff_avg_pixels16_xy2_sse2 0
%endmacro
%macro pic32_nobase_ff_put_no_rnd_pixels16_xy2_sse2 0
%endmacro
%macro pic32_nobase_ff_avg_no_rnd_pixels16_xy2_sse2 0
%endmacro
%macro pic32_nobase_ff_add_int16_sse2 0
%endmacro
%macro pic32_nobase_ff_add_int16_avx2 0
%endmacro
%macro pic32_nobase_ff_add_hfyu_left_pred_bgr32_sse2 0
%endmacro
%macro pic32_nobase_ff_add_hfyu_median_pred_int16_sse4 0
%endmacro
%macro pic32_nobase_ff_put_pixels_clamped_sse2 0
%endmacro
%macro pic32_nobase_ff_add_pixels_clamped_sse2 0
%endmacro
%macro pic32_nobase_ff_rct_int_sse2 0
%endmacro
%macro pic32_nobase_ff_rct_int_avx2 0
%endmacro
%macro pic32_nobase_ff_scalarproduct_and_madd_int16_sse2 0
%endmacro
%macro pic32_nobase_ff_scalarproduct_and_madd_int32_sse4 0
%endmacro
%macro pic32_nobase_ff_scalarproduct_and_madd_int16_ssse3 0
%endmacro
%macro pic32_nobase_ff_add_median_pred_sse2 0
%endmacro
%macro pic32_nobase_ff_add_bytes_sse2 0
%endmacro
%macro pic32_nobase_ff_add_bytes_avx2 0
%endmacro
%macro pic32_nobase_ff_sse8_sse2 0
%endmacro
%macro pic32_nobase_ff_sse16_sse2 0
%endmacro
%macro pic32_nobase_ff_sum_abs_dctelem_sse2 0
%endmacro
%macro pic32_nobase_ff_sum_abs_dctelem_ssse3 0
%endmacro
%macro pic32_nobase_ff_hf_noise16_ssse3 0
%endmacro
%macro pic32_nobase_ff_sad8_sse2 0
%endmacro
%macro pic32_nobase_ff_sad16_sse2 0
%endmacro
%macro pic32_nobase_ff_sad16u_sse2 0
%endmacro
%macro pic32_nobase_ff_sad8_x2_sse2 0
%endmacro
%macro pic32_nobase_ff_sad16_x2_sse2 0
%endmacro
%macro pic32_nobase_ff_sad8_y2_sse2 0
%endmacro
%macro pic32_nobase_ff_sad16_y2_sse2 0
%endmacro
%macro pic32_nobase_ff_vsad_intra8_sse2 0
%endmacro
%macro pic32_nobase_ff_vsad_intra16_sse2 0
%endmacro
%macro pic32_nobase_ff_vsad_intra16u_sse2 0
%endmacro
%macro pic32_nobase_ff_median_sad8_ssse3 0
%endmacro
%macro pic32_nobase_ff_add_8x8basis_ssse3 0
%endmacro
%macro pic32_nobase_ff_mpv_denoise_dct_sse2 0
%endmacro
%macro pic32_nobase_ff_pix_sum16_sse2 0
%endmacro
%macro pic32_nobase_ff_pix_sum16_xop 0
%endmacro
%macro pic32_nobase_ff_pix_norm1_sse2 0
%endmacro
%macro pic32_nobase_ff_opus_deemphasis_fma3 0
%endmacro
%macro pic32_nobase_ff_opus_postfilter_fma3 0
%endmacro
%macro pic32_nobase_ff_add_bytes_l2_sse2 0
%endmacro
%macro pic32_nobase_ff_put_pixels8x8_l2_sse2 0
%endmacro
%macro pic32_nobase_ff_avg_pixels8x8_l2_sse2 0
%endmacro
%macro pic32_nobase_ff_put_pixels16x16_l2_sse2 0
%endmacro
%macro pic32_nobase_ff_avg_pixels16x16_l2_sse2 0
%endmacro
%macro pic32_nobase_ff_put_no_rnd_pixels8x8_l2_sse2 0
%endmacro
%macro pic32_nobase_ff_put_no_rnd_pixels16x16_l2_sse2 0
%endmacro
%macro pic32_nobase_ff_rv34_idct_dc_noround_sse2 0
%endmacro
%macro pic32_nobase_ff_rv34_idct_dc_add_sse2 0
%endmacro
%macro pic32_nobase_ff_rv34_idct_dc_add_sse4 0
%endmacro
%macro pic32_nobase_ff_sbr_sum_square_sse 0
%endmacro
%macro pic32_nobase_ff_sbr_hf_g_filt_sse 0
%endmacro
%macro pic32_nobase_ff_sbr_sum64x5_sse 0
%endmacro
%macro pic32_nobase_ff_sbr_qmf_deint_bfly_sse2 0
%endmacro
%macro pic32_nobase_ff_synth_filter_inner_sse2 0
%endmacro
%macro pic32_nobase_ff_synth_filter_inner_avx 0
%endmacro
%macro pic32_nobase_ff_synth_filter_inner_fma3 0
%endmacro
%macro pic32_nobase_ff_tak_decorrelate_ls_sse2 0
%endmacro
%macro pic32_nobase_ff_tak_decorrelate_sr_sse2 0
%endmacro
%macro pic32_nobase_ff_tak_decorrelate_sm_sse2 0
%endmacro
%macro pic32_nobase_ff_tak_decorrelate_ls_avx2 0
%endmacro
%macro pic32_nobase_ff_tak_decorrelate_sr_avx2 0
%endmacro
%macro pic32_nobase_ff_tak_decorrelate_sm_avx2 0
%endmacro
%macro pic32_nobase_ff_vc1_inv_trans_4x4_dc_sse2 0
%endmacro
%macro pic32_nobase_ff_vc1_inv_trans_4x8_dc_sse2 0
%endmacro
%macro pic32_nobase_ff_vc1_inv_trans_8x4_dc_sse2 0
%endmacro
%macro pic32_nobase_ff_vc1_inv_trans_8x8_dc_sse2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_vvar_sse 0
%endmacro
%macro pic32_nobase_ff_emu_edge_hvar_sse2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_hvar_avx2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_vfix1_sse2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_vfix2_sse2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_vfix3_sse2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_vfix4_sse2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_vfix5_sse2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_vfix6_sse2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_vfix7_sse2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_vfix8_sse2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_vfix9_sse2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_vfix10_sse2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_vfix11_sse2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_vfix12_sse2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_vfix13_sse2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_vfix14_sse2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_vfix15_sse2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_vfix16_sse2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_vfix17_sse2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_vfix18_sse2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_vfix19_sse2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_vfix20_sse2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_vfix21_sse2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_vfix22_sse2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_hfix2_sse2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_hfix4_sse2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_hfix6_sse2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_hfix8_sse2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_hfix10_sse2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_hfix12_sse2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_hfix14_sse2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_hfix16_sse2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_hfix18_sse2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_hfix20_sse2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_hfix22_sse2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_hfix8_avx2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_hfix10_avx2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_hfix12_avx2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_hfix14_avx2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_hfix16_avx2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_hfix18_avx2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_hfix20_avx2 0
%endmacro
%macro pic32_nobase_ff_emu_edge_hfix22_avx2 0
%endmacro
%macro pic32_nobase_ff_prefetch_mmxext 0
%endmacro
%macro pic32_nobase_ff_vp3_put_no_rnd_pixels8_l2_sse2 0
%endmacro
%macro pic32_nobase_ff_vp3_idct_dc_add_sse2 0
%endmacro
%macro pic32_nobase_ff_put_vp8_pixels8_sse2 0
%endmacro
%macro pic32_nobase_ff_put_vp8_pixels16_sse 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_v_8x8_mmx 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_v_16x16_sse 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_v_32x32_sse 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_h_4x4_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_h_8x8_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_h_16x16_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_h_32x32_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_tm_8x8_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_tm_16x16_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_tm_32x32_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_v_4x4_16_mmx 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_v_8x8_16_sse 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_v_16x16_16_sse 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_v_32x32_16_sse 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_h_4x4_16_mmxext 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_h_8x8_16_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_h_16x16_16_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_h_32x32_16_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_dl_4x4_16_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_dl_8x8_16_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_dl_16x16_16_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_dl_32x32_16_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_dl_16x16_16_avx2 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_dl_32x32_16_avx2 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_dr_4x4_16_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_dr_8x8_16_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_dr_16x16_16_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_dr_32x32_16_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_dr_4x4_16_ssse3 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_dr_8x8_16_ssse3 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_dr_16x16_16_ssse3 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_dr_32x32_16_ssse3 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_dr_4x4_16_avx 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_dr_8x8_16_avx 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_dr_16x16_16_avx 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_dr_32x32_16_avx 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_dr_16x16_16_avx2 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_vl_16x16_16_avx2 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_hd_16x16_16_avx2 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_vl_4x4_16_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_vl_8x8_16_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_vl_16x16_16_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_vl_32x32_16_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_vl_4x4_16_ssse3 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_vl_4x4_16_avx 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_vr_4x4_16_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_vr_8x8_16_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_vr_8x8_16_ssse3 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_vr_8x8_16_avx 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_hu_4x4_16_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_hu_8x8_16_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_hu_16x16_16_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_hu_32x32_16_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_hd_4x4_16_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_hd_8x8_16_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_hd_16x16_16_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_hd_32x32_16_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_hd_4x4_16_ssse3 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_hd_8x8_16_ssse3 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_hd_16x16_16_ssse3 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_hd_32x32_16_ssse3 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_hd_4x4_16_avx 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_hd_8x8_16_avx 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_hd_16x16_16_avx 0
%endmacro
%macro pic32_nobase_ff_vp9_ipred_hd_32x32_16_avx 0
%endmacro
%macro pic32_nobase_ff_pw_m16364_804 0
%endmacro
%macro pic32_nobase_ff_pw_804_16364 0
%endmacro
%macro pic32_nobase_ff_pw_m16305_1606 0
%endmacro
%macro pic32_nobase_ff_pw_1606_16305 0
%endmacro
%macro pic32_nobase_ff_pw_m16069_3196 0
%endmacro
%macro pic32_nobase_ff_pw_3196_16069 0
%endmacro
%macro pic32_nobase_ff_pw_m3196_m16069 0
%endmacro
%macro pic32_nobase_ff_pw_m3196_16069 0
%endmacro
%macro pic32_nobase_ff_pw_16069_3196 0
%endmacro
%macro pic32_nobase_ff_pw_m15893_3981 0
%endmacro
%macro pic32_nobase_ff_pw_3981_15893 0
%endmacro
%macro pic32_nobase_ff_pw_m15137_6270 0
%endmacro
%macro pic32_nobase_ff_pw_6270_15137 0
%endmacro
%macro pic32_nobase_ff_pw_m6270_m15137 0
%endmacro
%macro pic32_nobase_ff_pw_m6270_15137 0
%endmacro
%macro pic32_nobase_ff_pw_15137_6270 0
%endmacro
%macro pic32_nobase_ff_pw_m14811_7005 0
%endmacro
%macro pic32_nobase_ff_pw_7005_14811 0
%endmacro
%macro pic32_nobase_ff_pw_m14449_7723 0
%endmacro
%macro pic32_nobase_ff_pw_7723_14449 0
%endmacro
%macro pic32_nobase_ff_pw_m13160_9760 0
%endmacro
%macro pic32_nobase_ff_pw_9760_13160 0
%endmacro
%macro pic32_nobase_ff_pw_m11585_11585 0
%endmacro
%macro pic32_nobase_ff_pw_11585_11585 0
%endmacro
%macro pic32_nobase_ff_pw_m11585_m11585 0
%endmacro
%macro pic32_nobase_ff_pw_11585x2 0
%endmacro
%macro pic32_nobase_ff_pw_m11003_12140 0
%endmacro
%macro pic32_nobase_ff_pw_12140_11003 0
%endmacro
%macro pic32_nobase_ff_pw_m10394_12665 0
%endmacro
%macro pic32_nobase_ff_pw_12665_10394 0
%endmacro
%macro pic32_nobase_ff_pw_m9102_13623 0
%endmacro
%macro pic32_nobase_ff_pw_13623_9102 0
%endmacro
%macro pic32_nobase_ff_pw_m13623_m9102 0
%endmacro
%macro pic32_nobase_ff_pw_m13623_9102 0
%endmacro
%macro pic32_nobase_ff_pw_9102_13623 0
%endmacro
%macro pic32_nobase_ff_pw_m8423_14053 0
%endmacro
%macro pic32_nobase_ff_pw_14053_8423 0
%endmacro
%macro pic32_nobase_ff_pw_m5520_15426 0
%endmacro
%macro pic32_nobase_ff_pw_15426_5520 0
%endmacro
%macro pic32_nobase_ff_pw_m4756_15679 0
%endmacro
%macro pic32_nobase_ff_pw_15679_4756 0
%endmacro
%macro pic32_nobase_ff_pw_m2404_16207 0
%endmacro
%macro pic32_nobase_ff_pw_16207_2404 0
%endmacro
%macro pic32_nobase_ff_pw_5283_13377 0
%endmacro
%macro pic32_nobase_ff_pw_9929_13377 0
%endmacro
%macro pic32_nobase_ff_pw_15212_m13377 0
%endmacro
%macro pic32_nobase_ff_pw_15212_9929 0
%endmacro
%macro pic32_nobase_ff_pw_m5283_m15212 0
%endmacro
%macro pic32_nobase_ff_pw_13377x2 0
%endmacro
%macro pic32_nobase_ff_pw_m13377_13377 0
%endmacro
%macro pic32_nobase_ff_pw_13377_0 0
%endmacro
%macro pic32_nobase_ff_vp9_iwht_iwht_4x4_add_mmx 0
%endmacro
%macro pic32_nobase_ff_filters_ssse3 0
%endmacro
%macro pic32_nobase_ff_filters_sse2 0
%endmacro
%macro pic32_nobase_ff_filters_16bpp 0
%endmacro
%macro pic32_nobase_ff_vp9_put4_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_put8_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_avg4_8_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_avg8_8_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_put16_sse 0
%endmacro
%macro pic32_nobase_ff_vp9_put32_sse 0
%endmacro
%macro pic32_nobase_ff_vp9_put64_sse 0
%endmacro
%macro pic32_nobase_ff_vp9_put128_sse 0
%endmacro
%macro pic32_nobase_ff_vp9_avg16_8_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_avg32_8_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_avg64_8_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_put32_avx 0
%endmacro
%macro pic32_nobase_ff_vp9_put64_avx 0
%endmacro
%macro pic32_nobase_ff_vp9_put128_avx 0
%endmacro
%macro pic32_nobase_ff_vp9_avg32_8_avx2 0
%endmacro
%macro pic32_nobase_ff_vp9_avg64_8_avx2 0
%endmacro
%macro pic32_nobase_ff_vp9_avg8_16_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_avg16_16_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_avg32_16_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_avg64_16_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_avg128_16_sse2 0
%endmacro
%macro pic32_nobase_ff_vp9_avg32_16_avx2 0
%endmacro
%macro pic32_nobase_ff_vp9_avg64_16_avx2 0
%endmacro
%macro pic32_nobase_ff_vp9_avg128_16_avx2 0
%endmacro
%macro pic32_nobase_ff_vvc_sao_band_filter_8_8_avx2 0
%endmacro
%macro pic32_nobase_ff_vvc_sao_band_filter_16_8_avx2 0
%endmacro
%macro pic32_nobase_ff_vvc_sao_band_filter_32_8_avx2 0
%endmacro
%macro pic32_nobase_ff_vvc_sao_band_filter_48_8_avx2 0
%endmacro
%macro pic32_nobase_ff_vvc_sao_band_filter_64_8_avx2 0
%endmacro
%macro pic32_nobase_ff_vvc_sao_band_filter_80_8_avx2 0
%endmacro
%macro pic32_nobase_ff_vvc_sao_band_filter_96_8_avx2 0
%endmacro
%macro pic32_nobase_ff_vvc_sao_band_filter_112_8_avx2 0
%endmacro
%macro pic32_nobase_ff_vvc_sao_band_filter_128_8_avx2 0
%endmacro
%macro pic32_nobase_ff_aes_encrypt_10_aesni 0
%endmacro
%macro pic32_nobase_ff_aes_encrypt_12_aesni 0
%endmacro
%macro pic32_nobase_ff_aes_encrypt_14_aesni 0
%endmacro
%macro pic32_nobase_ff_aes_decrypt_10_aesni 0
%endmacro
%macro pic32_nobase_ff_aes_decrypt_12_aesni 0
%endmacro
%macro pic32_nobase_ff_aes_decrypt_14_aesni 0
%endmacro
%macro pic32_nobase_ff_cpu_cpuid 0
%endmacro
%macro pic32_nobase_ff_cpu_xgetbv 0
%endmacro
%macro pic32_nobase_ff_cpu_cpuid_test 0
%endmacro
%macro pic32_nobase_ff_emms_asm 0
%endmacro
%macro pic32_nobase_ff_butterflies_fixed_sse2 0
%endmacro
%macro pic32_nobase_ff_vector_fmul_sse 0
%endmacro
%macro pic32_nobase_ff_vector_fmul_avx 0
%endmacro
%macro pic32_nobase_ff_vector_dmul_sse2 0
%endmacro
%macro pic32_nobase_ff_vector_dmul_avx 0
%endmacro
%macro pic32_nobase_ff_vector_fmac_scalar_sse 0
%endmacro
%macro pic32_nobase_ff_vector_fmac_scalar_avx 0
%endmacro
%macro pic32_nobase_ff_vector_fmac_scalar_fma3 0
%endmacro
%macro pic32_nobase_ff_vector_fmul_scalar_sse 0
%endmacro
%macro pic32_nobase_ff_vector_dmac_scalar_sse2 0
%endmacro
%macro pic32_nobase_ff_vector_dmac_scalar_avx 0
%endmacro
%macro pic32_nobase_ff_vector_dmac_scalar_fma3 0
%endmacro
%macro pic32_nobase_ff_vector_dmul_scalar_sse2 0
%endmacro
%macro pic32_nobase_ff_vector_dmul_scalar_avx 0
%endmacro
%macro pic32_nobase_ff_vector_fmul_window_sse 0
%endmacro
%macro pic32_nobase_ff_vector_fmul_add_sse 0
%endmacro
%macro pic32_nobase_ff_vector_fmul_add_avx 0
%endmacro
%macro pic32_nobase_ff_vector_fmul_add_fma3 0
%endmacro
%macro pic32_nobase_ff_vector_fmul_reverse_sse 0
%endmacro
%macro pic32_nobase_ff_vector_fmul_reverse_avx 0
%endmacro
%macro pic32_nobase_ff_scalarproduct_float_sse 0
%endmacro
%macro pic32_nobase_ff_scalarproduct_float_fma3 0
%endmacro
%macro pic32_nobase_ff_scalarproduct_double_sse2 0
%endmacro
%macro pic32_nobase_ff_scalarproduct_double_avx 0
%endmacro
%macro pic32_nobase_ff_butterflies_float_sse 0
%endmacro
%macro pic32_nobase_ff_image_copy_plane_uc_from_sse4 0
%endmacro
%macro pic32_nobase_ff_update_lls_sse2 0
%endmacro
%macro pic32_nobase_ff_update_lls_avx 0
%endmacro
%macro pic32_nobase_ff_update_lls_fma3 0
%endmacro
%macro pic32_nobase_ff_evaluate_lls_sse2 0
%endmacro
%macro pic32_nobase_ff_tx_fft2_asm_float_sse3 0
%endmacro
%macro pic32_nobase_ff_tx_fft2_float_sse3 0
%endmacro
%macro pic32_nobase_ff_tx_fft4_fwd_float_sse2 0
%endmacro
%macro pic32_nobase_ff_tx_fft4_fwd_asm_float_sse2 0
%endmacro
%macro pic32_nobase_ff_tx_fft4_inv_float_sse2 0
%endmacro
%macro pic32_nobase_ff_tx_fft4_inv_asm_float_sse2 0
%endmacro
%macro pic32_nobase_ff_pack_6ch_float_to_float_u_sse 0
%endmacro
%macro pic32_nobase_ff_pack_6ch_float_to_float_a_sse 0
%endmacro
%macro pic32_nobase_ff_unpack_6ch_float_to_float_u_sse 0
%endmacro
%macro pic32_nobase_ff_unpack_6ch_float_to_float_a_sse 0
%endmacro
%macro pic32_nobase_ff_int16_to_int32_u_sse2 0
%endmacro
%macro pic32_nobase_ff_int16_to_int32_a_sse2 0
%endmacro
%macro pic32_nobase_ff_int32_to_int16_u_sse2 0
%endmacro
%macro pic32_nobase_ff_int32_to_int16_a_sse2 0
%endmacro
%macro pic32_nobase_ff_pack_2ch_int16_to_int16_u_sse2 0
%endmacro
%macro pic32_nobase_ff_pack_2ch_int16_to_int16_a_sse2 0
%endmacro
%macro pic32_nobase_ff_pack_2ch_int32_to_int32_u_sse2 0
%endmacro
%macro pic32_nobase_ff_pack_2ch_int32_to_int32_a_sse2 0
%endmacro
%macro pic32_nobase_ff_pack_2ch_int16_to_int32_u_sse2 0
%endmacro
%macro pic32_nobase_ff_pack_2ch_int16_to_int32_a_sse2 0
%endmacro
%macro pic32_nobase_ff_pack_2ch_int32_to_int16_u_sse2 0
%endmacro
%macro pic32_nobase_ff_pack_2ch_int32_to_int16_a_sse2 0
%endmacro
%macro pic32_nobase_ff_pack_8ch_float_to_float_u_sse2 0
%endmacro
%macro pic32_nobase_ff_pack_8ch_float_to_float_a_sse2 0
%endmacro
%macro pic32_nobase_ff_pack_6ch_float_to_float_u_avx 0
%endmacro
%macro pic32_nobase_ff_pack_6ch_float_to_float_a_avx 0
%endmacro
%macro pic32_nobase_ff_unpack_6ch_float_to_float_u_avx 0
%endmacro
%macro pic32_nobase_ff_unpack_6ch_float_to_float_a_avx 0
%endmacro
%macro pic32_nobase_ff_pack_8ch_float_to_float_u_avx 0
%endmacro
%macro pic32_nobase_ff_pack_8ch_float_to_float_a_avx 0
%endmacro
%macro pic32_nobase_ff_mix_2_1_u_float_sse 0
%endmacro
%macro pic32_nobase_ff_mix_2_1_a_float_sse 0
%endmacro
%macro pic32_nobase_ff_mix_1_1_u_float_sse 0
%endmacro
%macro pic32_nobase_ff_mix_1_1_a_float_sse 0
%endmacro
%macro pic32_nobase_ff_mix_2_1_u_float_avx 0
%endmacro
%macro pic32_nobase_ff_mix_2_1_a_float_avx 0
%endmacro
%macro pic32_nobase_ff_mix_1_1_u_float_avx 0
%endmacro
%macro pic32_nobase_ff_mix_1_1_a_float_avx 0
%endmacro
%macro pic32_nobase_ff_resample_common_float_sse 0
%endmacro
%macro pic32_nobase_ff_resample_common_float_avx 0
%endmacro
%macro pic32_nobase_ff_resample_common_float_fma3 0
%endmacro
%macro pic32_nobase_ff_resample_common_float_fma4 0
%endmacro
%macro pic32_nobase_ff_resample_common_double_sse2 0
%endmacro
%macro pic32_nobase_ff_resample_common_double_avx 0
%endmacro
%macro pic32_nobase_ff_resample_common_double_fma3 0
%endmacro
%macro pic32_nobase_ff_yuyvToY_sse2 0
%endmacro
%macro pic32_nobase_ff_uyvyToY_sse2 0
%endmacro
%macro pic32_nobase_ff_yuyvToUV_sse2 0
%endmacro
%macro pic32_nobase_ff_uyvyToUV_sse2 0
%endmacro
%macro pic32_nobase_ff_nv12ToUV_sse2 0
%endmacro
%macro pic32_nobase_ff_nv21ToUV_sse2 0
%endmacro
%macro pic32_nobase_ff_yuyvToUV_avx 0
%endmacro
%macro pic32_nobase_ff_uyvyToUV_avx 0
%endmacro
%macro pic32_nobase_ff_nv12ToUV_avx 0
%endmacro
%macro pic32_nobase_ff_nv21ToUV_avx 0
%endmacro
%macro pic32_nobase_ff_yuv2planeX_8_sse2 0
%endmacro
%macro pic32_nobase_ff_yuv2planeX_8_sse4 0
%endmacro
%macro pic32_nobase_ff_yuv2planeX_8_avx 0
%endmacro
%macro pic32_nobase_ff_yuv2plane1_8_sse2 0
%endmacro
%macro pic32_nobase_ff_yuv2plane1_8_avx 0
%endmacro
%macro pic32_nobase_ff_lumRangeToJpeg8_sse2 0
%endmacro
%macro pic32_nobase_ff_chrRangeToJpeg8_sse2 0
%endmacro
%macro pic32_nobase_ff_lumRangeFromJpeg8_sse2 0
%endmacro
%macro pic32_nobase_ff_chrRangeFromJpeg8_sse2 0
%endmacro
%macro pic32_nobase_ff_lumRangeFromJpeg16_sse4 0
%endmacro
%macro pic32_nobase_ff_chrRangeFromJpeg16_sse4 0
%endmacro
%macro pic32_nobase_ff_lumRangeToJpeg8_avx2 0
%endmacro
%macro pic32_nobase_ff_chrRangeToJpeg8_avx2 0
%endmacro
%macro pic32_nobase_ff_lumRangeFromJpeg8_avx2 0
%endmacro
%macro pic32_nobase_ff_lumRangeFromJpeg16_avx2 0
%endmacro
%macro pic32_nobase_ff_chrRangeFromJpeg8_avx2 0
%endmacro
%macro pic32_nobase_ff_chrRangeFromJpeg16_avx2 0
%endmacro
%macro pic32_nobase_ff_hscale8to15_4_sse2 0
%endmacro
%macro pic32_nobase_ff_hscale8to15_8_sse2 0
%endmacro
%macro pic32_nobase_ff_hscale8to15_X4_sse2 0
%endmacro
%macro pic32_nobase_ff_hscale8to15_X8_sse2 0
%endmacro
%macro pic32_nobase_ff_hscale9to15_4_sse2 0
%endmacro
%macro pic32_nobase_ff_hscale9to15_8_sse2 0
%endmacro
%macro pic32_nobase_ff_hscale9to15_X4_sse2 0
%endmacro
%macro pic32_nobase_ff_hscale9to15_X8_sse2 0
%endmacro
%macro pic32_nobase_ff_hscale10to15_4_sse2 0
%endmacro
%macro pic32_nobase_ff_hscale10to15_8_sse2 0
%endmacro
%macro pic32_nobase_ff_hscale10to15_X4_sse2 0
%endmacro
%macro pic32_nobase_ff_hscale10to15_X8_sse2 0
%endmacro
%macro pic32_nobase_ff_hscale12to15_4_sse2 0
%endmacro
%macro pic32_nobase_ff_hscale12to15_8_sse2 0
%endmacro
%macro pic32_nobase_ff_hscale12to15_X4_sse2 0
%endmacro
%macro pic32_nobase_ff_hscale12to15_X8_sse2 0
%endmacro
%macro pic32_nobase_ff_hscale14to15_4_sse2 0
%endmacro
%macro pic32_nobase_ff_hscale14to15_8_sse2 0
%endmacro
%macro pic32_nobase_ff_hscale14to15_X4_sse2 0
%endmacro
%macro pic32_nobase_ff_hscale14to15_X8_sse2 0
%endmacro
%macro pic32_nobase_ff_hscale8to15_4_ssse3 0
%endmacro
%macro pic32_nobase_ff_hscale8to15_8_ssse3 0
%endmacro
%macro pic32_nobase_ff_hscale8to15_X4_ssse3 0
%endmacro
%macro pic32_nobase_ff_hscale8to15_X8_ssse3 0
%endmacro
%macro pic32_nobase_ff_hscale9to15_4_ssse3 0
%endmacro
%macro pic32_nobase_ff_hscale9to15_8_ssse3 0
%endmacro
%macro pic32_nobase_ff_hscale9to15_X4_ssse3 0
%endmacro
%macro pic32_nobase_ff_hscale9to15_X8_ssse3 0
%endmacro
%macro pic32_nobase_ff_hscale10to15_4_ssse3 0
%endmacro
%macro pic32_nobase_ff_hscale10to15_8_ssse3 0
%endmacro
%macro pic32_nobase_ff_hscale10to15_X4_ssse3 0
%endmacro
%macro pic32_nobase_ff_hscale10to15_X8_ssse3 0
%endmacro
%macro pic32_nobase_ff_hscale12to15_4_ssse3 0
%endmacro
%macro pic32_nobase_ff_hscale12to15_8_ssse3 0
%endmacro
%macro pic32_nobase_ff_hscale12to15_X4_ssse3 0
%endmacro
%macro pic32_nobase_ff_hscale12to15_X8_ssse3 0
%endmacro
%macro pic32_nobase_ff_hscale14to15_4_ssse3 0
%endmacro
%macro pic32_nobase_ff_hscale14to15_8_ssse3 0
%endmacro
%macro pic32_nobase_ff_hscale14to15_X4_ssse3 0
%endmacro
%macro pic32_nobase_ff_hscale14to15_X8_ssse3 0
%endmacro
%macro pic32_nobase_ff_yuv2yuvX_sse2 0
%endmacro
%macro pic32_nobase_ff_yuv2yuvX_sse3 0
%endmacro
%macro pic32_nobase_ff_yuv2yuvX_avx2 0
%endmacro
%macro pic32_nobase_ff_fcmul_add_sse3 0
%endmacro
%macro pic32_nobase_ff_fcmul_add_avx 0
%endmacro
%macro pic32_nobase_ff_fcmul_add_fma3 0
%endmacro
%macro pic32_nobase_ff_compute_distance_ssd_sse 0
%endmacro
%macro pic32_nobase_ff_showcqt_cqt_calc_sse 0
%endmacro
%macro pic32_nobase_ff_showcqt_cqt_calc_sse3 0
%endmacro
%macro pic32_nobase_ff_showcqt_cqt_calc_avx 0
%endmacro
%macro pic32_nobase_ff_showcqt_cqt_calc_fma3 0
%endmacro
%macro pic32_nobase_ff_showcqt_cqt_calc_fma4 0
%endmacro
%macro pic32_nobase_ff_scene_sad8_sse2 0
%endmacro
%macro pic32_nobase_ff_scene_sad8_avx2 0
%endmacro
%macro pic32_nobase_ff_scene_sad8_avx512 0
%endmacro
%macro pic32_nobase_ff_blackdetect_8_avx2 0
%endmacro
%macro pic32_nobase_ff_blackdetect_16_avx2 0
%endmacro
%macro pic32_nobase_ff_blend_xor_sse2 0
%endmacro
%macro pic32_nobase_ff_blend_or_sse2 0
%endmacro
%macro pic32_nobase_ff_blend_and_sse2 0
%endmacro
%macro pic32_nobase_ff_blend_addition_sse2 0
%endmacro
%macro pic32_nobase_ff_blend_subtract_sse2 0
%endmacro
%macro pic32_nobase_ff_blend_darken_sse2 0
%endmacro
%macro pic32_nobase_ff_blend_lighten_sse2 0
%endmacro
%macro pic32_nobase_ff_blend_average_sse2 0
%endmacro
%macro pic32_nobase_ff_blend_difference_sse2 0
%endmacro
%macro pic32_nobase_ff_blend_difference_ssse3 0
%endmacro
%macro pic32_nobase_ff_blend_xor_avx2 0
%endmacro
%macro pic32_nobase_ff_blend_or_avx2 0
%endmacro
%macro pic32_nobase_ff_blend_and_avx2 0
%endmacro
%macro pic32_nobase_ff_blend_addition_avx2 0
%endmacro
%macro pic32_nobase_ff_blend_subtract_avx2 0
%endmacro
%macro pic32_nobase_ff_blend_darken_avx2 0
%endmacro
%macro pic32_nobase_ff_blend_lighten_avx2 0
%endmacro
%macro pic32_nobase_ff_blend_average_avx2 0
%endmacro
%macro pic32_nobase_ff_blend_difference_avx2 0
%endmacro
%macro pic32_nobase_ff_detect_rangeb_avx2 0
%endmacro
%macro pic32_nobase_ff_detect_rangew_avx2 0
%endmacro
%macro pic32_nobase_ff_detect_alphab_full_avx2 0
%endmacro
%macro pic32_nobase_ff_detect_alphaw_full_avx2 0
%endmacro
%macro pic32_nobase_ff_detect_alphab_full_off_avx2 0
%endmacro
%macro pic32_nobase_ff_detect_alphaw_full_off_avx2 0
%endmacro
%macro pic32_nobase_ff_detect_alphab_limited_avx2 0
%endmacro
%macro pic32_nobase_ff_detect_alphaw_limited_avx2 0
%endmacro
%macro pic32_nobase_ff_blend_frames_ssse3 0
%endmacro
%macro pic32_nobase_ff_blend_frames16_sse4 0
%endmacro
%macro pic32_nobase_ff_blend_frames_avx2 0
%endmacro
%macro pic32_nobase_ff_blend_frames16_avx2 0
%endmacro
%macro pic32_nobase_ff_postscale_slice_sse 0
%endmacro
%macro pic32_nobase_ff_postscale_slice_avx2 0
%endmacro
%macro pic32_nobase_ff_postscale_slice_avx512 0
%endmacro
%macro pic32_nobase_ff_idet_filter_line_16bit_sse2 0
%endmacro
%macro pic32_nobase_ff_idet_filter_line_16bit_avx2 0
%endmacro
%macro pic32_nobase_ff_idet_filter_line_16bit_avx512icl 0
%endmacro
%macro pic32_nobase_ff_idet_filter_line_sse2 0
%endmacro
%macro pic32_nobase_ff_idet_filter_line_avx2 0
%endmacro
%macro pic32_nobase_ff_idet_filter_line_avx512icl 0
%endmacro
%macro pic32_nobase_ff_limiter_8bit_sse2 0
%endmacro
%macro pic32_nobase_ff_limiter_16bit_sse4 0
%endmacro
%macro pic32_nobase_ff_maskedclamp8_sse2 0
%endmacro
%macro pic32_nobase_ff_maskedclamp16_sse4 0
%endmacro
%macro pic32_nobase_ff_sse_line_8bit_sse2 0
%endmacro
%macro pic32_nobase_ff_sse_line_16bit_sse2 0
%endmacro
%macro pic32_nobase_ff_ssim_4x4_line_xop 0
%endmacro
%macro pic32_nobase_ff_threshold8_sse4 0
%endmacro
%macro pic32_nobase_ff_threshold16_sse4 0
%endmacro
%macro pic32_nobase_ff_threshold8_avx2 0
%endmacro
%macro pic32_nobase_ff_threshold16_avx2 0
%endmacro
%macro pic32_nobase_ff_transpose_8x8_8_sse2 0
%endmacro
%macro pic32_nobase_ff_transpose_8x8_16_sse2 0
%endmacro
%macro pic32_nobase_ff_w3fdif_scale_sse2 0
%endmacro
%macro pic32_nobase_ff_w3fdif_simple_low_sse2 0
%endmacro
%macro pic32_nobase_ff_w3fdif_complex_low_sse2 0
%endmacro
%macro pic32_nobase_ff_w3fdif_simple_high_sse2 0
%endmacro
