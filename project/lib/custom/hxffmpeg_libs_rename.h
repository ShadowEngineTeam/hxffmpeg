/* The renamed names of the libraries FFmpeg's wrappers call */
#ifndef HXFFMPEG_LIBS_RENAME_H
#define HXFFMPEG_LIBS_RENAME_H
/* Leaves out the Windows pthread shims, which librist and kvazaar both have and FFmpeg doesn't call */
#define HXFFMPEG_NO_PTHREAD_RENAME
#include "ogg/hxffmpeg_vorbis_rename.h"
#include "theora/hxffmpeg_theora_rename.h"
#include "opus/hxffmpeg_opus_rename.h"
#include "webp/hxffmpeg_webp_rename.h"
#include "lame/hxffmpeg_lame_rename.h"
#include "openjpeg/hxffmpeg_openjpeg_rename.h"
#include "librist/hxffmpeg_rist_rename.h"
#include "soxr/hxffmpeg_soxr_rename.h"
#include "kvazaar/hxffmpeg_kvazaar_rename.h"
#include "libvpx/hxffmpeg_vpx_rename.h"
#include "svtav1/hxffmpeg_svtav1_rename.h"
#include "libjxl/hxffmpeg_jxl_rename.h"
#include "snappy/hxffmpeg_snappy_rename.h"
#include "srt/hxffmpeg_srt_rename.h"
#include "rabbitmq/hxffmpeg_rabbitmq_rename.h"
#include "vvenc/hxffmpeg_vvenc_rename.h"
#include "openh264/hxffmpeg_openh264_rename.h"
#include "libvpl/hxffmpeg_vpl_rename.h"
#include "zimg/hxffmpeg_zimg_rename.h"
#include "mbedtls/hxffmpeg_mbedtls_rename.h"
#include "lcms2/hxffmpeg_lcms2_rename.h"
#include "xz/hxffmpeg_xz_rename.h"
#include "bzip2/hxffmpeg_bzip2_rename.h"
#endif
