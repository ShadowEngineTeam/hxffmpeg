/* hxffmpeg: librockchip_mpp.so.1, librockchip_mpp.so.0, librockchip_mpp.so, opened at run time; a call fails as the library would when it is missing */
#include <dlfcn.h>
#include <stddef.h>
#include "hxffmpeg_hwload.h"
#include <rockchip/rk_mpi.h>
#include <rockchip/mpp_buffer.h>
#include <rockchip/mpp_frame.h>
#include <rockchip/mpp_packet.h>
#include <rockchip/mpp_meta.h>
#include <rockchip/mpp_task.h>

static void *symbol(const char *name)
{
	static void *libraries[3];
	static const char *const names[3] = {"librockchip_mpp.so.1", "librockchip_mpp.so.0", "librockchip_mpp.so"};

	for (int i = 0; i < 3; i++)
	{
		if (!libraries[i])
			libraries[i] = dlopen(names[i], RTLD_NOW | RTLD_LOCAL);

		void *found = libraries[i] ? dlsym(libraries[i], name) : NULL;

		if (found)
			return found;
	}

	return NULL;
}

int hxffmpeg_mpp_buffer_get_fd_with_caller(MppBuffer buffer, const char *caller)
{
	static int (*function)(MppBuffer, const char *);

	if (!function && !(function = (int (*)(MppBuffer, const char *))symbol("mpp_buffer_get_fd_with_caller")))
		return -1;

	return function(buffer, caller);
}

void *hxffmpeg_mpp_buffer_get_ptr_with_caller(MppBuffer buffer, const char *caller)
{
	static void * (*function)(MppBuffer, const char *);

	if (!function && !(function = (void * (*)(MppBuffer, const char *))symbol("mpp_buffer_get_ptr_with_caller")))
		return NULL;

	return function(buffer, caller);
}

size_t hxffmpeg_mpp_buffer_get_size_with_caller(MppBuffer buffer, const char *caller)
{
	static size_t (*function)(MppBuffer, const char *);

	if (!function && !(function = (size_t (*)(MppBuffer, const char *))symbol("mpp_buffer_get_size_with_caller")))
		return 0;

	return function(buffer, caller);
}

MPP_RET hxffmpeg_mpp_buffer_get_with_tag(MppBufferGroup group, MppBuffer *buffer, size_t size, const char *tag, const char *caller)
{
	static MPP_RET (*function)(MppBufferGroup, MppBuffer *, size_t, const char *, const char *);

	if (!function && !(function = (MPP_RET (*)(MppBufferGroup, MppBuffer *, size_t, const char *, const char *))symbol("mpp_buffer_get_with_tag")))
		return MPP_NOK;

	return function(group, buffer, size, tag, caller);
}

MPP_RET hxffmpeg_mpp_buffer_group_get(MppBufferGroup *group, MppBufferType type, MppBufferMode mode, const char *tag, const char *caller)
{
	static MPP_RET (*function)(MppBufferGroup *, MppBufferType, MppBufferMode, const char *, const char *);

	if (!function && !(function = (MPP_RET (*)(MppBufferGroup *, MppBufferType, MppBufferMode, const char *, const char *))symbol("mpp_buffer_group_get")))
		return MPP_NOK;

	return function(group, type, mode, tag, caller);
}

MPP_RET hxffmpeg_mpp_buffer_group_limit_config(MppBufferGroup group, size_t size, RK_S32 count)
{
	static MPP_RET (*function)(MppBufferGroup, size_t, RK_S32);

	if (!function && !(function = (MPP_RET (*)(MppBufferGroup, size_t, RK_S32))symbol("mpp_buffer_group_limit_config")))
		return MPP_NOK;

	return function(group, size, count);
}

MPP_RET hxffmpeg_mpp_buffer_group_put(MppBufferGroup group)
{
	static MPP_RET (*function)(MppBufferGroup);

	if (!function && !(function = (MPP_RET (*)(MppBufferGroup))symbol("mpp_buffer_group_put")))
		return MPP_NOK;

	return function(group);
}

MPP_RET hxffmpeg_mpp_buffer_import_with_tag(MppBufferGroup group, MppBufferInfo *info, MppBuffer *buffer, const char *tag, const char *caller)
{
	static MPP_RET (*function)(MppBufferGroup, MppBufferInfo *, MppBuffer *, const char *, const char *);

	if (!function && !(function = (MPP_RET (*)(MppBufferGroup, MppBufferInfo *, MppBuffer *, const char *, const char *))symbol("mpp_buffer_import_with_tag")))
		return MPP_NOK;

	return function(group, info, buffer, tag, caller);
}

MPP_RET hxffmpeg_mpp_buffer_put_with_caller(MppBuffer buffer, const char *caller)
{
	static MPP_RET (*function)(MppBuffer, const char *);

	if (!function && !(function = (MPP_RET (*)(MppBuffer, const char *))symbol("mpp_buffer_put_with_caller")))
		return MPP_NOK;

	return function(buffer, caller);
}

MPP_RET hxffmpeg_mpp_buffer_sync_begin_f(MppBuffer buffer, RK_S32 ro, const char *caller)
{
	static MPP_RET (*function)(MppBuffer, RK_S32, const char *);

	if (!function && !(function = (MPP_RET (*)(MppBuffer, RK_S32, const char *))symbol("mpp_buffer_sync_begin_f")))
		return MPP_NOK;

	return function(buffer, ro, caller);
}

MPP_RET hxffmpeg_mpp_buffer_sync_end_f(MppBuffer buffer, RK_S32 ro, const char *caller)
{
	static MPP_RET (*function)(MppBuffer, RK_S32, const char *);

	if (!function && !(function = (MPP_RET (*)(MppBuffer, RK_S32, const char *))symbol("mpp_buffer_sync_end_f")))
		return MPP_NOK;

	return function(buffer, ro, caller);
}

MPP_RET hxffmpeg_mpp_check_support_format(MppCtxType type, MppCodingType coding)
{
	static MPP_RET (*function)(MppCtxType, MppCodingType);

	if (!function && !(function = (MPP_RET (*)(MppCtxType, MppCodingType))symbol("mpp_check_support_format")))
		return MPP_NOK;

	return function(type, coding);
}

MPP_RET hxffmpeg_mpp_create(MppCtx *ctx, MppApi **mpi)
{
	static MPP_RET (*function)(MppCtx *, MppApi **);

	if (!function && !(function = (MPP_RET (*)(MppCtx *, MppApi **))symbol("mpp_create")))
		return MPP_NOK;

	return function(ctx, mpi);
}

MPP_RET hxffmpeg_mpp_destroy(MppCtx ctx)
{
	static MPP_RET (*function)(MppCtx);

	if (!function && !(function = (MPP_RET (*)(MppCtx))symbol("mpp_destroy")))
		return MPP_NOK;

	return function(ctx);
}

MPP_RET hxffmpeg_mpp_enc_cfg_deinit(MppEncCfg cfg)
{
	static MPP_RET (*function)(MppEncCfg);

	if (!function && !(function = (MPP_RET (*)(MppEncCfg))symbol("mpp_enc_cfg_deinit")))
		return MPP_NOK;

	return function(cfg);
}

MPP_RET hxffmpeg_mpp_enc_cfg_init(MppEncCfg *cfg)
{
	static MPP_RET (*function)(MppEncCfg *);

	if (!function && !(function = (MPP_RET (*)(MppEncCfg *))symbol("mpp_enc_cfg_init")))
		return MPP_NOK;

	return function(cfg);
}

MPP_RET hxffmpeg_mpp_enc_cfg_set_s32(MppEncCfg cfg, const char *name, RK_S32 val)
{
	static MPP_RET (*function)(MppEncCfg, const char *, RK_S32);

	if (!function && !(function = (MPP_RET (*)(MppEncCfg, const char *, RK_S32))symbol("mpp_enc_cfg_set_s32")))
		return MPP_NOK;

	return function(cfg, name, val);
}

MPP_RET hxffmpeg_mpp_enc_cfg_set_u32(MppEncCfg cfg, const char *name, RK_U32 val)
{
	static MPP_RET (*function)(MppEncCfg, const char *, RK_U32);

	if (!function && !(function = (MPP_RET (*)(MppEncCfg, const char *, RK_U32))symbol("mpp_enc_cfg_set_u32")))
		return MPP_NOK;

	return function(cfg, name, val);
}

MPP_RET hxffmpeg_mpp_frame_deinit(MppFrame *frame)
{
	static MPP_RET (*function)(MppFrame *);

	if (!function && !(function = (MPP_RET (*)(MppFrame *))symbol("mpp_frame_deinit")))
		return MPP_NOK;

	return function(frame);
}

MppBuffer hxffmpeg_mpp_frame_get_buffer(const MppFrame frame)
{
	static MppBuffer (*function)(const MppFrame);

	if (!function && !(function = (MppBuffer (*)(const MppFrame))symbol("mpp_frame_get_buffer")))
		return 0;

	return function(frame);
}

MppFrameColorPrimaries hxffmpeg_mpp_frame_get_color_primaries(const MppFrame frame)
{
	static MppFrameColorPrimaries (*function)(const MppFrame);

	if (!function && !(function = (MppFrameColorPrimaries (*)(const MppFrame))symbol("mpp_frame_get_color_primaries")))
		return 0;

	return function(frame);
}

MppFrameColorRange hxffmpeg_mpp_frame_get_color_range(const MppFrame frame)
{
	static MppFrameColorRange (*function)(const MppFrame);

	if (!function && !(function = (MppFrameColorRange (*)(const MppFrame))symbol("mpp_frame_get_color_range")))
		return 0;

	return function(frame);
}

MppFrameColorTransferCharacteristic hxffmpeg_mpp_frame_get_color_trc(const MppFrame frame)
{
	static MppFrameColorTransferCharacteristic (*function)(const MppFrame);

	if (!function && !(function = (MppFrameColorTransferCharacteristic (*)(const MppFrame))symbol("mpp_frame_get_color_trc")))
		return 0;

	return function(frame);
}

MppFrameColorSpace hxffmpeg_mpp_frame_get_colorspace(const MppFrame frame)
{
	static MppFrameColorSpace (*function)(const MppFrame);

	if (!function && !(function = (MppFrameColorSpace (*)(const MppFrame))symbol("mpp_frame_get_colorspace")))
		return 0;

	return function(frame);
}

RK_U32 hxffmpeg_mpp_frame_get_discard(const MppFrame frame)
{
	static RK_U32 (*function)(const MppFrame);

	if (!function && !(function = (RK_U32 (*)(const MppFrame))symbol("mpp_frame_get_discard")))
		return 0;

	return function(frame);
}

RK_U32 hxffmpeg_mpp_frame_get_eos(const MppFrame frame)
{
	static RK_U32 (*function)(const MppFrame);

	if (!function && !(function = (RK_U32 (*)(const MppFrame))symbol("mpp_frame_get_eos")))
		return 0;

	return function(frame);
}

RK_U32 hxffmpeg_mpp_frame_get_errinfo(const MppFrame frame)
{
	static RK_U32 (*function)(const MppFrame);

	if (!function && !(function = (RK_U32 (*)(const MppFrame))symbol("mpp_frame_get_errinfo")))
		return 0;

	return function(frame);
}

MppFrameFormat hxffmpeg_mpp_frame_get_fmt(MppFrame frame)
{
	static MppFrameFormat (*function)(MppFrame);

	if (!function && !(function = (MppFrameFormat (*)(MppFrame))symbol("mpp_frame_get_fmt")))
		return 0;

	return function(frame);
}

RK_U32 hxffmpeg_mpp_frame_get_height(const MppFrame frame)
{
	static RK_U32 (*function)(const MppFrame);

	if (!function && !(function = (RK_U32 (*)(const MppFrame))symbol("mpp_frame_get_height")))
		return 0;

	return function(frame);
}

RK_U32 hxffmpeg_mpp_frame_get_hor_stride(const MppFrame frame)
{
	static RK_U32 (*function)(const MppFrame);

	if (!function && !(function = (RK_U32 (*)(const MppFrame))symbol("mpp_frame_get_hor_stride")))
		return 0;

	return function(frame);
}

RK_U32 hxffmpeg_mpp_frame_get_info_change(const MppFrame frame)
{
	static RK_U32 (*function)(const MppFrame);

	if (!function && !(function = (RK_U32 (*)(const MppFrame))symbol("mpp_frame_get_info_change")))
		return 0;

	return function(frame);
}

RK_U32 hxffmpeg_mpp_frame_get_mode(const MppFrame frame)
{
	static RK_U32 (*function)(const MppFrame);

	if (!function && !(function = (RK_U32 (*)(const MppFrame))symbol("mpp_frame_get_mode")))
		return 0;

	return function(frame);
}

RK_S64 hxffmpeg_mpp_frame_get_pts(const MppFrame frame)
{
	static RK_S64 (*function)(const MppFrame);

	if (!function && !(function = (RK_S64 (*)(const MppFrame))symbol("mpp_frame_get_pts")))
		return 0;

	return function(frame);
}

RK_U32 hxffmpeg_mpp_frame_get_ver_stride(const MppFrame frame)
{
	static RK_U32 (*function)(const MppFrame);

	if (!function && !(function = (RK_U32 (*)(const MppFrame))symbol("mpp_frame_get_ver_stride")))
		return 0;

	return function(frame);
}

RK_U32 hxffmpeg_mpp_frame_get_width(const MppFrame frame)
{
	static RK_U32 (*function)(const MppFrame);

	if (!function && !(function = (RK_U32 (*)(const MppFrame))symbol("mpp_frame_get_width")))
		return 0;

	return function(frame);
}

MPP_RET hxffmpeg_mpp_frame_init(MppFrame *frame)
{
	static MPP_RET (*function)(MppFrame *);

	if (!function && !(function = (MPP_RET (*)(MppFrame *))symbol("mpp_frame_init")))
		return MPP_NOK;

	return function(frame);
}

void hxffmpeg_mpp_frame_set_buffer(MppFrame frame, MppBuffer buffer)
{
	static void (*function)(MppFrame, MppBuffer);

	if (!function && !(function = (void (*)(MppFrame, MppBuffer))symbol("mpp_frame_set_buffer")))
		return;

	function(frame, buffer);
}

void hxffmpeg_mpp_frame_set_eos(MppFrame frame, RK_U32 eos)
{
	static void (*function)(MppFrame, RK_U32);

	if (!function && !(function = (void (*)(MppFrame, RK_U32))symbol("mpp_frame_set_eos")))
		return;

	function(frame, eos);
}

void hxffmpeg_mpp_frame_set_fmt(MppFrame frame, MppFrameFormat fmt)
{
	static void (*function)(MppFrame, MppFrameFormat);

	if (!function && !(function = (void (*)(MppFrame, MppFrameFormat))symbol("mpp_frame_set_fmt")))
		return;

	function(frame, fmt);
}

void hxffmpeg_mpp_frame_set_height(MppFrame frame, RK_U32 height)
{
	static void (*function)(MppFrame, RK_U32);

	if (!function && !(function = (void (*)(MppFrame, RK_U32))symbol("mpp_frame_set_height")))
		return;

	function(frame, height);
}

void hxffmpeg_mpp_frame_set_hor_stride(MppFrame frame, RK_U32 hor_stride)
{
	static void (*function)(MppFrame, RK_U32);

	if (!function && !(function = (void (*)(MppFrame, RK_U32))symbol("mpp_frame_set_hor_stride")))
		return;

	function(frame, hor_stride);
}

void hxffmpeg_mpp_frame_set_pts(MppFrame frame, RK_S64 pts)
{
	static void (*function)(MppFrame, RK_S64);

	if (!function && !(function = (void (*)(MppFrame, RK_S64))symbol("mpp_frame_set_pts")))
		return;

	function(frame, pts);
}

void hxffmpeg_mpp_frame_set_ver_stride(MppFrame frame, RK_U32 ver_stride)
{
	static void (*function)(MppFrame, RK_U32);

	if (!function && !(function = (void (*)(MppFrame, RK_U32))symbol("mpp_frame_set_ver_stride")))
		return;

	function(frame, ver_stride);
}

void hxffmpeg_mpp_frame_set_width(MppFrame frame, RK_U32 width)
{
	static void (*function)(MppFrame, RK_U32);

	if (!function && !(function = (void (*)(MppFrame, RK_U32))symbol("mpp_frame_set_width")))
		return;

	function(frame, width);
}

MPP_RET hxffmpeg_mpp_init(MppCtx ctx, MppCtxType type, MppCodingType coding)
{
	static MPP_RET (*function)(MppCtx, MppCtxType, MppCodingType);

	if (!function && !(function = (MPP_RET (*)(MppCtx, MppCtxType, MppCodingType))symbol("mpp_init")))
		return MPP_NOK;

	return function(ctx, type, coding);
}

MPP_RET hxffmpeg_mpp_meta_get_s32(MppMeta meta, MppMetaKey key, RK_S32 *val)
{
	static MPP_RET (*function)(MppMeta, MppMetaKey, RK_S32 *);

	if (!function && !(function = (MPP_RET (*)(MppMeta, MppMetaKey, RK_S32 *))symbol("mpp_meta_get_s32")))
		return MPP_NOK;

	return function(meta, key, val);
}

MPP_RET hxffmpeg_mpp_packet_deinit(MppPacket *packet)
{
	static MPP_RET (*function)(MppPacket *);

	if (!function && !(function = (MPP_RET (*)(MppPacket *))symbol("mpp_packet_deinit")))
		return MPP_NOK;

	return function(packet);
}

RK_S64 hxffmpeg_mpp_packet_get_dts(const MppPacket packet)
{
	static RK_S64 (*function)(const MppPacket);

	if (!function && !(function = (RK_S64 (*)(const MppPacket))symbol("mpp_packet_get_dts")))
		return 0;

	return function(packet);
}

RK_U32 hxffmpeg_mpp_packet_get_eos(MppPacket packet)
{
	static RK_U32 (*function)(MppPacket);

	if (!function && !(function = (RK_U32 (*)(MppPacket))symbol("mpp_packet_get_eos")))
		return 0;

	return function(packet);
}

size_t hxffmpeg_mpp_packet_get_length(const MppPacket packet)
{
	static size_t (*function)(const MppPacket);

	if (!function && !(function = (size_t (*)(const MppPacket))symbol("mpp_packet_get_length")))
		return 0;

	return function(packet);
}

MppMeta hxffmpeg_mpp_packet_get_meta(const MppPacket packet)
{
	static MppMeta (*function)(const MppPacket);

	if (!function && !(function = (MppMeta (*)(const MppPacket))symbol("mpp_packet_get_meta")))
		return 0;

	return function(packet);
}

void *hxffmpeg_mpp_packet_get_pos(const MppPacket packet)
{
	static void * (*function)(const MppPacket);

	if (!function && !(function = (void * (*)(const MppPacket))symbol("mpp_packet_get_pos")))
		return NULL;

	return function(packet);
}

RK_S64 hxffmpeg_mpp_packet_get_pts(const MppPacket packet)
{
	static RK_S64 (*function)(const MppPacket);

	if (!function && !(function = (RK_S64 (*)(const MppPacket))symbol("mpp_packet_get_pts")))
		return 0;

	return function(packet);
}

MPP_RET hxffmpeg_mpp_packet_init(MppPacket *packet, void *data, size_t size)
{
	static MPP_RET (*function)(MppPacket *, void *, size_t);

	if (!function && !(function = (MPP_RET (*)(MppPacket *, void *, size_t))symbol("mpp_packet_init")))
		return MPP_NOK;

	return function(packet, data, size);
}

MPP_RET hxffmpeg_mpp_packet_set_eos(MppPacket packet)
{
	static MPP_RET (*function)(MppPacket);

	if (!function && !(function = (MPP_RET (*)(MppPacket))symbol("mpp_packet_set_eos")))
		return MPP_NOK;

	return function(packet);
}

void hxffmpeg_mpp_packet_set_length(MppPacket packet, size_t size)
{
	static void (*function)(MppPacket, size_t);

	if (!function && !(function = (void (*)(MppPacket, size_t))symbol("mpp_packet_set_length")))
		return;

	function(packet, size);
}

void hxffmpeg_mpp_packet_set_pts(MppPacket packet, RK_S64 pts)
{
	static void (*function)(MppPacket, RK_S64);

	if (!function && !(function = (void (*)(MppPacket, RK_S64))symbol("mpp_packet_set_pts")))
		return;

	function(packet, pts);
}
