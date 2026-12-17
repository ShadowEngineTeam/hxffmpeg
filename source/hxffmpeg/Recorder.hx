package hxffmpeg;

#if !cpp
#error 'hxffmpeg supports only C++ target platforms.'
#end

#if !HXFFMPEG_ENCODE
#error 'hxffmpeg.Recorder needs -D HXFFMPEG_ENCODE.'
#end

import haxe.io.Bytes;

/** How a `Recorder` encodes; every field is optional. */
typedef RecorderOptions =
{
	/**
	 * The video encoder: `h264` (also `libx264`, `x264`, `avc`), `hevc` (also `libx265`, `x265`, `h265`), `av1`,
	 * `vp8`, `vp9`, `vvc` (also `h266`), `evc`, `webp`, `jpeg2000`, `prores`, `ffv1`, `mjpeg`, `png`, `gif`, or any FFmpeg
	 * encoder's name. The aliases try the device's hardware encoders first, then OpenH264, Kvazaar, SVT-AV1 or
	 * libvpx. Defaults by the file's extension.
	 */
	?videoCodec:String,

	/** Video bits per second; `0` picks one from the size and frame rate. */
	?videoBitrate:Int,

	/** Whether the aliases may use hardware encoders; `true` by default. */
	?hardware:Bool,

	/**
	 * The audio encoder: `aac`, `opus`, `vorbis`, `mp3`, `flac`, `alac`, `ac3`, `lc3`, `codec2`, `speex`, `ilbc`,
	 * `gsm`, `pcm_s16le`, `none`, or any FFmpeg encoder's name. Defaults by the file's extension.
	 */
	?audioCodec:String,

	/** Audio bits per second; `0` for the encoder's default. */
	?audioBitrate:Int,

	/** The sample rate of the audio given to `addAudio`; `44100` by default. */
	?sampleRate:Int,

	/** The channels of the audio given to `addAudio`, 1 or 2; `2` by default. */
	?channels:Int,

	/** FFmpeg options for the video encoder, such as `preset=p4:rc=vbr`. */
	?videoOptions:String,

	/** Whether frames are given bottom row first, as OpenGL reads them. */
	?flipY:Bool,

	/**
	 * Whether `addVideo` drops a frame rather than wait when the encoder falls behind; for recording while
	 * playing. Rendering a song offline wants every frame: leave it `false`.
	 */
	?realtime:Bool,

	/**
	 * An FFmpeg `-vf` graph for the frames, such as `scale=1280:-2,fps=30`; the encoder takes its size and rate.
	 * Needs `-D HXFFMPEG_FILTERS`. With `filterDevice`, hardware filters work too: `format=nv12,hwupload,scale_vaapi=1280:720`
	 * hands the frames to `h264_vaapi` on the device.
	 */
	?videoFilter:String,

	/** An FFmpeg `-af` graph for the audio, such as `loudnorm`. Needs `-D HXFFMPEG_FILTERS`. */
	?audioFilter:String,

	/** A device for hardware filters, `type` or `type:device`, as `-filter_hw_device`: `vaapi`, `vulkan`, `cuda`... */
	?filterDevice:String,

	/**
	 * The container, as FFmpeg's `-f`, when the extension does not say it. With `-D HXFFMPEG_DEVICES` also an output
	 * device, the path then naming what it opens: `pulse`, `alsa`, `v4l2`, `fbdev`, `oss`, `audiotoolbox`.
	 */
	?format:String,
}

/**
 * Encodes frames and audio to a file, on a thread of its own: MP4, MOV, MKV, WebM, AVI, FLV, MPEG-TS, IVF, GIF,
 * APNG, WebP, an image sequence (`frame%04d.png`), or audio alone to WAV, MP3, Ogg, Opus, FLAC or AAC, by the
 * file's extension. An `srt://` or `rist://` address streams MPEG-TS.
 *
 * Only free encoders are built: OpenH264, Kvazaar, SVT-AV1, VVenC, libvpx, libwebp, OpenJPEG, Opus, Vorbis, LAME,
 * FFmpeg's own and the system's hardware encoders (NVENC, Quick Sync, AMF, VA-API, Vulkan, Media Foundation, D3D12,
 * VideoToolbox, AudioToolbox, MediaCodec).
 */
#if (dce == "no")
@:buildXml('<include name="${haxelib:hxffmpeg}/project/Link.xml" />')
#else
@:buildXml('<set name="HXFFMPEG_DCE" value="1" /><include name="${haxelib:hxffmpeg}/project/Link.xml" />')
#end
@:headerCode('struct HxFFmpegRecorder;')
@:cppFileCode("
#include <stdint.h>
#include <stdlib.h>
#include <string.h>
#include <condition_variable>
#include <deque>
#include <mutex>
#include <thread>

extern \"C\"
{
#include <libavcodec/avcodec.h>
#include <libavformat/avformat.h>
#include <libavutil/audio_fifo.h>
#include <libavutil/avstring.h>
#include <libavutil/hwcontext.h>
#include <libavutil/opt.h>
#include <libavutil/pixdesc.h>
#include <libswresample/swresample.h>
#include <libswscale/swscale.h>
#ifdef HXFFMPEG_DEVICES
#include <libavdevice/avdevice.h>
#endif
#ifdef HXFFMPEG_FILTERS
#include <libavfilter/avfilter.h>
#include <libavfilter/buffersink.h>
#include <libavfilter/buffersrc.h>
#endif
}

struct HxFFmpegRecorderItem
{
	uint8_t *data;
	int frames; // audio frames, or -1 for a video frame
	int64_t pts;
};

struct HxFFmpegRecorder
{
	AVFormatContext *format;
	AVPacket *packet;

	AVCodecContext *video;
	AVStream *video_stream;
	SwsContext *sws;
	AVFrame *video_frame;
	AVFrame *hw_frame;
	AVBufferRef *hw_device;
	AVBufferRef *hw_frames;
	int in_width;
	int in_height;
	int width;
	int height;
	AVRational encode_rate;
	int encode_width;
	int encode_height;
	int fps;
	int flip;
	int realtime;
	int64_t video_pts;
	int64_t last_pts;
	int dropped;

	AVCodecContext *audio;
	AVStream *audio_stream;
	SwrContext *swr;
	AVAudioFifo *fifo;
	AVFrame *audio_frame;
	int in_rate;
	int in_channels;
	int64_t audio_pts;
	AVSampleFormat src_sample_fmt;
	int src_rate;
	AVChannelLayout src_layout;

	char video_filter[1024];
	char audio_filter[1024];
	char filter_device[256];
#ifdef HXFFMPEG_FILTERS
	AVFilterGraph *video_graph;
	AVFilterContext *video_source;
	AVFilterContext *video_sink;
	AVFilterGraph *audio_graph;
	AVFilterContext *audio_source;
	AVFilterContext *audio_sink;
	AVBufferRef *filter_device_ref;
	AVFrame *filtered;
	int64_t in_audio_pts;
	int64_t encoded_pts;
#endif

	std::thread worker;
	std::mutex lock;
	std::condition_variable cond;
	std::deque<HxFFmpegRecorderItem> queue;
	int queued_video;
	int closing;
	int started;
	int failed;

	char error[512];
	char video_name[64];
	char audio_name[64];
};

static void hxffmpeg_recorder_fail(HxFFmpegRecorder *rec, const char *what, int code)
{
	char text[AV_ERROR_MAX_STRING_SIZE] = {0};
	if (code < 0)
		av_strerror(code, text, sizeof(text));
	const size_t used = strlen(rec->error);
	snprintf(rec->error + used, sizeof(rec->error) - used, \"%s%s%s%s\", used ? \"; \" : \"\", what, code < 0 ? \": \" : \"\", text);
}

/* The aliases: hardware encoders first, the free software one last */
static const char *const hxffmpeg_h264_encoders[] = {\"h264_nvenc\", \"h264_qsv\", \"h264_amf\", \"h264_videotoolbox\", \"h264_mediacodec\", \"h264_mf\", \"h264_d3d12va\", \"h264_vaapi\", \"h264_vulkan\", \"h264_rkmpp\", \"h264_v4l2m2m\", \"libopenh264\", NULL};
static const char *const hxffmpeg_hevc_encoders[] = {\"hevc_nvenc\", \"hevc_qsv\", \"hevc_amf\", \"hevc_videotoolbox\", \"hevc_mediacodec\", \"hevc_mf\", \"hevc_d3d12va\", \"hevc_vaapi\", \"hevc_vulkan\", \"hevc_rkmpp\", \"hevc_v4l2m2m\", \"libkvazaar\", NULL};
static const char *const hxffmpeg_av1_encoders[] = {\"av1_nvenc\", \"av1_qsv\", \"av1_amf\", \"av1_mediacodec\", \"av1_mf\", \"av1_d3d12va\", \"av1_vaapi\", \"av1_vulkan\", \"libsvtav1\", NULL};
static const char *const hxffmpeg_prores_encoders[] = {\"prores_videotoolbox\", \"prores_ks\", NULL};
static const char *const hxffmpeg_vp8_encoders[] = {\"vp8_mediacodec\", \"vp8_vaapi\", \"vp8_v4l2m2m\", \"libvpx\", NULL};
static const char *const hxffmpeg_vp9_encoders[] = {\"vp9_qsv\", \"vp9_mediacodec\", \"vp9_vaapi\", \"libvpx-vp9\", NULL};
static const char *const hxffmpeg_aac_encoders[] = {\"aac_at\", \"aac\", NULL};
static const char *const hxffmpeg_opus_encoders[] = {\"libopus\", NULL};
static const char *const hxffmpeg_mp3_encoders[] = {\"libmp3lame\", NULL};
static const char *const hxffmpeg_vorbis_encoders[] = {\"libvorbis\", NULL};
static const char *const hxffmpeg_lc3_encoders[] = {\"liblc3\", NULL};
static const char *const hxffmpeg_codec2_encoders[] = {\"libcodec2\", NULL};
static const char *const hxffmpeg_speex_encoders[] = {\"libspeex\", NULL};
static const char *const hxffmpeg_gsm_encoders[] = {\"libgsm\", NULL};
static const char *const hxffmpeg_ilbc_encoders[] = {\"ilbc_at\", \"libilbc\", NULL};
static const char *const hxffmpeg_webp_encoders[] = {\"libwebp_anim\", \"libwebp\", NULL};
static const char *const hxffmpeg_vvc_encoders[] = {\"libvvenc\", NULL};
static const char *const hxffmpeg_evc_encoders[] = {\"libxeve\", NULL};
static const char *const hxffmpeg_jpeg2000_encoders[] = {\"libopenjpeg\", NULL};
static const char *const hxffmpeg_jpegxs_encoders[] = {\"libsvtjpegxs\", NULL};
static const char *const hxffmpeg_jpegxl_encoders[] = {\"libjxl\", NULL};

static const char *const *hxffmpeg_recorder_aliases(const char *name)
{
	static const char *const h264[] = {\"h264\", \"avc\", \"libx264\", \"x264\", NULL};
	static const char *const hevc[] = {\"hevc\", \"h265\", \"libx265\", \"x265\", NULL};
	for (int i = 0; h264[i]; i++)
		if (!av_strcasecmp(name, h264[i]))
			return hxffmpeg_h264_encoders;
	for (int i = 0; hevc[i]; i++)
		if (!av_strcasecmp(name, hevc[i]))
			return hxffmpeg_hevc_encoders;
	if (!av_strcasecmp(name, \"av1\"))
		return hxffmpeg_av1_encoders;
	if (!av_strcasecmp(name, \"prores\"))
		return hxffmpeg_prores_encoders;
	if (!av_strcasecmp(name, \"vp8\"))
		return hxffmpeg_vp8_encoders;
	if (!av_strcasecmp(name, \"vp9\"))
		return hxffmpeg_vp9_encoders;
	if (!av_strcasecmp(name, \"aac\"))
		return hxffmpeg_aac_encoders;
	if (!av_strcasecmp(name, \"opus\"))
		return hxffmpeg_opus_encoders;
	if (!av_strcasecmp(name, \"mp3\") || !av_strcasecmp(name, \"lame\"))
		return hxffmpeg_mp3_encoders;
	if (!av_strcasecmp(name, \"vorbis\"))
		return hxffmpeg_vorbis_encoders;
	if (!av_strcasecmp(name, \"lc3\"))
		return hxffmpeg_lc3_encoders;
	if (!av_strcasecmp(name, \"codec2\"))
		return hxffmpeg_codec2_encoders;
	if (!av_strcasecmp(name, \"speex\"))
		return hxffmpeg_speex_encoders;
	if (!av_strcasecmp(name, \"ilbc\"))
		return hxffmpeg_ilbc_encoders;
	if (!av_strcasecmp(name, \"gsm\"))
		return hxffmpeg_gsm_encoders;
	if (!av_strcasecmp(name, \"webp\"))
		return hxffmpeg_webp_encoders;
	if (!av_strcasecmp(name, \"vvc\") || !av_strcasecmp(name, \"h266\"))
		return hxffmpeg_vvc_encoders;
	if (!av_strcasecmp(name, \"evc\"))
		return hxffmpeg_evc_encoders;
	if (!av_strcasecmp(name, \"jpeg2000\") || !av_strcasecmp(name, \"j2k\"))
		return hxffmpeg_jpeg2000_encoders;
	if (!av_strcasecmp(name, \"jpegxs\"))
		return hxffmpeg_jpegxs_encoders;
	if (!av_strcasecmp(name, \"jpegxl\") || !av_strcasecmp(name, \"jxl\"))
		return hxffmpeg_jpegxl_encoders;
	return NULL;
}

static int hxffmpeg_recorder_is_hardware(const char *name)
{
	return strchr(name, '_') && strcmp(name, \"prores_ks\") && strncmp(name, \"pcm_\", 4) && strncmp(name, \"lib\", 3);
}

static AVHWDeviceType hxffmpeg_recorder_device_type(AVPixelFormat format)
{
	switch (format)
	{
	case AV_PIX_FMT_VAAPI:
		return AV_HWDEVICE_TYPE_VAAPI;
	case AV_PIX_FMT_VULKAN:
		return AV_HWDEVICE_TYPE_VULKAN;
	case AV_PIX_FMT_D3D12:
		return AV_HWDEVICE_TYPE_D3D12VA;
	default:
		return AV_HWDEVICE_TYPE_NONE;
	}
}

/* Opens one video encoder; frees what it made when it cannot */
static int hxffmpeg_recorder_open_video(HxFFmpegRecorder *rec, const AVCodec *codec, int64_t bitrate, const char *options)
{
	AVCodecContext *ctx = avcodec_alloc_context3(codec);
	if (!ctx)
		return AVERROR(ENOMEM);

	/* Kvazaar takes sizes in multiples of 8, the 4:2:0 encoders even ones: the frames are scaled to fit */
	const int consumer = codec->id == AV_CODEC_ID_H264 || codec->id == AV_CODEC_ID_HEVC || codec->id == AV_CODEC_ID_AV1 || codec->id == AV_CODEC_ID_VP8 || codec->id == AV_CODEC_ID_VP9;
	const int align = !strcmp(codec->name, \"libkvazaar\") ? 8 : consumer ? 2 : 1;
	rec->encode_width = FFALIGN(rec->width, align);
	rec->encode_height = FFALIGN(rec->height, align);
	ctx->width = rec->encode_width;
	ctx->height = rec->encode_height;
	ctx->time_base = av_inv_q(rec->encode_rate);
	ctx->framerate = rec->encode_rate;
	ctx->gop_size = FFMAX(1, (int)(av_q2d(rec->encode_rate) * 2 + 0.5));
	ctx->max_b_frames = 0;
	if (bitrate > 0)
		ctx->bit_rate = bitrate;
	if (rec->format->oformat->flags & AVFMT_GLOBALHEADER)
		ctx->flags |= AV_CODEC_FLAG_GLOBAL_HEADER;

	const AVPixelFormat *formats = NULL;
	int count = 0;
	avcodec_get_supported_config(ctx, codec, AV_CODEC_CONFIG_PIX_FORMAT, 0, (const void **)&formats, &count);

	/* Software frames where the encoder takes them, 4:2:0 for the codecs players expect it of */
	AVPixelFormat software[64];
	int software_count = 0;
	AVPixelFormat hardware = AV_PIX_FMT_NONE;
	for (int i = 0; formats && i < count && software_count < 63; i++)
	{
		const AVPixFmtDescriptor *desc = av_pix_fmt_desc_get(formats[i]);
		if (desc && (desc->flags & AV_PIX_FMT_FLAG_HWACCEL))
		{
			if (hardware == AV_PIX_FMT_NONE && hxffmpeg_recorder_device_type(formats[i]) != AV_HWDEVICE_TYPE_NONE)
				hardware = formats[i];
		}
		else
			software[software_count++] = formats[i];
	}
	software[software_count] = AV_PIX_FMT_NONE;

	AVPixelFormat chosen = AV_PIX_FMT_NONE;
	for (int i = 0; consumer && i < software_count && chosen == AV_PIX_FMT_NONE; i++)
		if (software[i] == AV_PIX_FMT_NV12 || software[i] == AV_PIX_FMT_YUV420P)
			chosen = software[i];
	if (chosen == AV_PIX_FMT_NONE && software_count > 0)
		chosen = avcodec_find_best_pix_fmt_of_list(software, AV_PIX_FMT_RGBA, 1, NULL);
	if (chosen == AV_PIX_FMT_NONE && !formats)
		chosen = AV_PIX_FMT_YUV420P;

	/* Frames a filter left on a device go to an encoder that takes them as they are */
	AVBufferRef *filter_frames = NULL;
#ifdef HXFFMPEG_FILTERS
	if (rec->video_sink)
		filter_frames = av_buffersink_get_hw_frames_ctx(rec->video_sink);
#endif
	AVPixelFormat direct = AV_PIX_FMT_NONE;
	for (int i = 0; filter_frames && formats && i < count; i++)
		if (formats[i] == ((AVHWFramesContext *)filter_frames->data)->format)
			direct = formats[i];

	int ret = 0;
	if (direct != AV_PIX_FMT_NONE)
	{
		ctx->pix_fmt = direct;
		ctx->hw_frames_ctx = av_buffer_ref(filter_frames);
		ctx->width = rec->encode_width = ((AVHWFramesContext *)filter_frames->data)->width;
		ctx->height = rec->encode_height = ((AVHWFramesContext *)filter_frames->data)->height;
	}
	else if (chosen != AV_PIX_FMT_NONE)
		ctx->pix_fmt = chosen;
	else if (hardware != AV_PIX_FMT_NONE)
	{
		/* VA-API, Vulkan and D3D12 take frames on the device: the worker uploads to them */
		ret = av_hwdevice_ctx_create(&rec->hw_device, hxffmpeg_recorder_device_type(hardware), NULL, NULL, 0);
		if (ret >= 0)
		{
			rec->hw_frames = av_hwframe_ctx_alloc(rec->hw_device);
			if (!rec->hw_frames)
				ret = AVERROR(ENOMEM);
		}
		if (ret >= 0)
		{
			AVHWFramesContext *frames = (AVHWFramesContext *)rec->hw_frames->data;
			frames->format = hardware;
			frames->sw_format = AV_PIX_FMT_NV12;
			frames->width = rec->encode_width;
			frames->height = rec->encode_height;
			frames->initial_pool_size = 16;
			ret = av_hwframe_ctx_init(rec->hw_frames);
		}
		if (ret >= 0)
		{
			ctx->pix_fmt = hardware;
			ctx->hw_frames_ctx = av_buffer_ref(rec->hw_frames);
		}
	}
	else
		ret = AVERROR(ENOSYS);

	AVDictionary *dict = NULL;
	if (ret >= 0 && options && options[0])
		av_dict_parse_string(&dict, options, \"=\", \":\", 0);
	if (ret >= 0)
		ret = avcodec_open2(ctx, codec, &dict);
	av_dict_free(&dict);

	if (ret < 0)
	{
		avcodec_free_context(&ctx);
		av_buffer_unref(&rec->hw_frames);
		av_buffer_unref(&rec->hw_device);
		return ret;
	}

	rec->video = ctx;
	return 0;
}

static int hxffmpeg_recorder_open_audio(HxFFmpegRecorder *rec, const AVCodec *codec, int64_t bitrate)
{
	AVCodecContext *ctx = avcodec_alloc_context3(codec);
	if (!ctx)
		return AVERROR(ENOMEM);

	const AVSampleFormat *formats = NULL;
	const int *rates = NULL;
	const AVChannelLayout *layouts = NULL;
	int count = 0, rate_count = 0, layout_count = 0;
	avcodec_get_supported_config(ctx, codec, AV_CODEC_CONFIG_SAMPLE_FORMAT, 0, (const void **)&formats, &count);
	avcodec_get_supported_config(ctx, codec, AV_CODEC_CONFIG_SAMPLE_RATE, 0, (const void **)&rates, &rate_count);
	avcodec_get_supported_config(ctx, codec, AV_CODEC_CONFIG_CHANNEL_LAYOUT, 0, (const void **)&layouts, &layout_count);

	ctx->sample_fmt = formats && count > 0 ? formats[0] : AV_SAMPLE_FMT_S16;
	ctx->sample_rate = rec->src_rate;
	if (rates && rate_count > 0)
	{
		/* The source's rate, else the nearest, rather above than below */
		int best = rates[0];
		for (int i = 1; i < rate_count; i++)
		{
			const int64_t d = (int64_t)rates[i] - rec->src_rate, b = (int64_t)best - rec->src_rate;
			if ((d >= 0) != (b >= 0) ? d >= 0 : llabs(d) < llabs(b))
				best = rates[i];
		}
		ctx->sample_rate = best;
	}
	av_channel_layout_copy(&ctx->ch_layout, &rec->src_layout);
	if (layouts && layout_count > 0)
	{
		/* The source's layout, else the one with the nearest channel count */
		int best = -1;
		for (int i = 0; i < layout_count && best < 0; i++)
			if (!av_channel_layout_compare(&layouts[i], &rec->src_layout))
				best = i;
		for (int i = 0; i < layout_count && best < 0; i++)
			if (layouts[i].nb_channels == rec->src_layout.nb_channels)
				best = i;
		if (best < 0)
		{
			best = 0;
			for (int i = 1; i < layout_count; i++)
				if (abs(layouts[i].nb_channels - rec->src_layout.nb_channels) < abs(layouts[best].nb_channels - rec->src_layout.nb_channels))
					best = i;
		}
		av_channel_layout_uninit(&ctx->ch_layout);
		av_channel_layout_copy(&ctx->ch_layout, &layouts[best]);
	}
	if ((codec->id == AV_CODEC_ID_ILBC || codec->id == AV_CODEC_ID_GSM || codec->id == AV_CODEC_ID_GSM_MS) && !rates)
	{
		/* libilbc and libgsm take only 8 kHz mono, without listing it */
		ctx->sample_rate = 8000;
		av_channel_layout_uninit(&ctx->ch_layout);
		ctx->ch_layout = (AVChannelLayout)AV_CHANNEL_LAYOUT_MONO;
	}
	ctx->time_base = av_make_q(1, ctx->sample_rate);
	if (bitrate > 0)
		ctx->bit_rate = bitrate;
	if (rec->format->oformat->flags & AVFMT_GLOBALHEADER)
		ctx->flags |= AV_CODEC_FLAG_GLOBAL_HEADER;

	int ret = avcodec_open2(ctx, codec, NULL);
	if (ret < 0)
	{
		avcodec_free_context(&ctx);
		return ret;
	}

	ret = swr_alloc_set_opts2(&rec->swr, &ctx->ch_layout, ctx->sample_fmt, ctx->sample_rate, &rec->src_layout, rec->src_sample_fmt, rec->src_rate, 0, NULL);
	if (ret >= 0 && av_opt_set(rec->swr, \"resampler\", \"soxr\", 0) >= 0 && swr_init(rec->swr) < 0)
		av_opt_set(rec->swr, \"resampler\", \"swr\", 0);
	if (ret >= 0 && !swr_is_initialized(rec->swr))
		ret = swr_init(rec->swr);
	rec->fifo = ret >= 0 ? av_audio_fifo_alloc(ctx->sample_fmt, ctx->ch_layout.nb_channels, 4096) : NULL;
	rec->audio_frame = av_frame_alloc();
	if (ret >= 0 && (!rec->fifo || !rec->audio_frame))
		ret = AVERROR(ENOMEM);
	if (ret < 0)
	{
		avcodec_free_context(&ctx);
		swr_free(&rec->swr);
		if (rec->fifo)
			av_audio_fifo_free(rec->fifo);
		rec->fifo = NULL;
		av_frame_free(&rec->audio_frame);
		return ret;
	}

	rec->audio = ctx;
	return 0;
}

static int hxffmpeg_recorder_drain(HxFFmpegRecorder *rec, AVCodecContext *ctx, AVStream *stream, AVFrame *frame)
{
	int ret = avcodec_send_frame(ctx, frame);
	if (ret < 0 && ret != AVERROR_EOF)
		return ret;
	for (;;)
	{
		ret = avcodec_receive_packet(ctx, rec->packet);
		if (ret == AVERROR(EAGAIN) || ret == AVERROR_EOF)
			return 0;
		if (ret < 0)
			return ret;
		av_packet_rescale_ts(rec->packet, ctx->time_base, stream->time_base);
		rec->packet->stream_index = stream->index;
		ret = av_interleaved_write_frame(rec->format, rec->packet);
		if (ret < 0)
			return ret;
	}
}

static int hxffmpeg_recorder_send_video(HxFFmpegRecorder *rec, int64_t pts);

static int hxffmpeg_recorder_encode_video(HxFFmpegRecorder *rec, const uint8_t *pixels, int64_t pts)
{
	int ret = av_frame_make_writable(rec->video_frame);
	if (ret < 0)
		return ret;

	const int stride = rec->width * 4;
	const uint8_t *src[4] = {rec->flip ? pixels + (size_t)stride * (rec->height - 1) : pixels, NULL, NULL, NULL};
	const int src_stride[4] = {rec->flip ? -stride : stride, 0, 0, 0};
	sws_scale(rec->sws, src, src_stride, 0, rec->height, rec->video_frame->data, rec->video_frame->linesize);
	return hxffmpeg_recorder_send_video(rec, pts);
}

/* Sends video_frame, uploaded to the encoder's device if it takes frames there */
static int hxffmpeg_recorder_send_video(HxFFmpegRecorder *rec, int64_t pts)
{
	int ret = 0;
	rec->video_frame->pts = pts;

	AVFrame *frame = rec->video_frame;
	if (rec->hw_frames)
	{
		av_frame_unref(rec->hw_frame);
		ret = av_hwframe_get_buffer(rec->hw_frames, rec->hw_frame, 0);
		if (ret >= 0)
			ret = av_hwframe_transfer_data(rec->hw_frame, rec->video_frame, 0);
		if (ret < 0)
			return ret;
		rec->hw_frame->pts = pts;
		frame = rec->hw_frame;
	}
	return hxffmpeg_recorder_drain(rec, rec->video, rec->video_stream, frame);
}

static int hxffmpeg_recorder_flush_fifo(HxFFmpegRecorder *rec, int last)
{
	int size = rec->audio->frame_size;
	if (size <= 0)
		size = 1024;
	while (av_audio_fifo_size(rec->fifo) >= size || (last && av_audio_fifo_size(rec->fifo) > 0))
	{
		const int frames = FFMIN(size, av_audio_fifo_size(rec->fifo));
		AVFrame *frame = rec->audio_frame;
		av_frame_unref(frame);
		frame->nb_samples = frames;
		frame->format = rec->audio->sample_fmt;
		frame->sample_rate = rec->audio->sample_rate;
		av_channel_layout_copy(&frame->ch_layout, &rec->audio->ch_layout);
		int ret = av_frame_get_buffer(frame, 0);
		if (ret < 0)
			return ret;
		av_audio_fifo_read(rec->fifo, (void **)frame->data, frames);
		frame->pts = rec->audio_pts;
		rec->audio_pts += frames;
		ret = hxffmpeg_recorder_drain(rec, rec->audio, rec->audio_stream, frame);
		if (ret < 0)
			return ret;
	}
	return 0;
}

/* Resamples to the encoder's format into the FIFO */
static int hxffmpeg_recorder_convert_audio(HxFFmpegRecorder *rec, const uint8_t **in, int frames)
{
	const int out_count = swr_get_out_samples(rec->swr, frames);
	uint8_t **out = NULL;
	int ret = av_samples_alloc_array_and_samples(&out, NULL, rec->audio->ch_layout.nb_channels, out_count, rec->audio->sample_fmt, 0);
	if (ret < 0)
		return ret;
	const int converted = swr_convert(rec->swr, out, out_count, in, frames);
	ret = converted < 0 ? converted : av_audio_fifo_write(rec->fifo, (void **)out, converted);
	av_freep(&out[0]);
	av_freep(&out);
	return ret < 0 ? ret : hxffmpeg_recorder_flush_fifo(rec, 0);
}

static int hxffmpeg_recorder_encode_audio(HxFFmpegRecorder *rec, const uint8_t *samples, int frames)
{
	const uint8_t *in[1] = {samples};
	return hxffmpeg_recorder_convert_audio(rec, in, frames);
}

#ifdef HXFFMPEG_FILTERS
/* One input and one output, built as ffmpeg builds -vf and -af: filters get the device before they are set up */
static int hxffmpeg_recorder_graph(AVFilterGraph **graph, AVFilterContext **source, AVFilterContext **sink, const char *description, int audio,
	const char *args, AVBufferRef *device)
{
	*source = *sink = NULL;
	if (!(*graph = avfilter_graph_alloc()))
		return AVERROR(ENOMEM);

	AVFilterGraphSegment *segment = NULL;
	AVFilterInOut *inputs = NULL, *outputs = NULL;
	int ret = avfilter_graph_create_filter(source, avfilter_get_by_name(audio ? \"abuffer\" : \"buffer\"), \"in\", args, NULL, *graph);
	if (ret >= 0)
		ret = avfilter_graph_create_filter(sink, avfilter_get_by_name(audio ? \"abuffersink\" : \"buffersink\"), \"out\", NULL, NULL, *graph);
	if (ret >= 0)
		ret = avfilter_graph_segment_parse(*graph, description, 0, &segment);
	if (ret >= 0)
		ret = avfilter_graph_segment_create_filters(segment, 0);
	for (unsigned i = 0; ret >= 0 && device && i < (*graph)->nb_filters; i++)
	{
		AVFilterContext *filter = (*graph)->filters[i];
		if (!filter->hw_device_ctx && filter != *source && filter != *sink)
			filter->hw_device_ctx = av_buffer_ref(device);
	}
	if (ret >= 0)
		ret = avfilter_graph_segment_apply_opts(segment, 0);
	if (ret >= 0)
		ret = avfilter_graph_segment_init(segment, 0);
	if (ret >= 0)
		ret = avfilter_graph_segment_link(segment, 0, &inputs, &outputs);
	if (ret >= 0 && (!inputs || inputs->next || !outputs || outputs->next))
	{
		av_log(NULL, AV_LOG_ERROR, \"hxffmpeg: a filtergraph takes one input and gives one output\\n\");
		ret = AVERROR(EINVAL);
	}
	if (ret >= 0)
		ret = avfilter_link(*source, 0, inputs->filter_ctx, (unsigned)inputs->pad_idx);
	if (ret >= 0)
		ret = avfilter_link(outputs->filter_ctx, (unsigned)outputs->pad_idx, *sink, 0);
	if (ret >= 0)
		ret = avfilter_graph_config(*graph, NULL);

	avfilter_graph_segment_free(&segment);
	avfilter_inout_free(&inputs);
	avfilter_inout_free(&outputs);
	if (ret < 0)
	{
		avfilter_graph_free(graph);
		*source = *sink = NULL;
	}
	return ret;
}

/* Encodes what the video graph gives, in the encoder's format */
static int hxffmpeg_recorder_pull_video(HxFFmpegRecorder *rec)
{
	for (;;)
	{
		av_frame_unref(rec->filtered);
		int ret = av_buffersink_get_frame(rec->video_sink, rec->filtered);
		if (ret == AVERROR(EAGAIN) || ret == AVERROR_EOF)
			return 0;
		if (ret < 0)
			return ret;

		AVFrame *out = rec->filtered;
		const int64_t pts = out->pts == AV_NOPTS_VALUE ? rec->encoded_pts + 1 : av_rescale_q(out->pts, av_buffersink_get_time_base(rec->video_sink), rec->video->time_base);
		if (pts <= rec->encoded_pts)
			continue;
		rec->encoded_pts = pts;

		if (out->hw_frames_ctx && rec->video->hw_frames_ctx && out->format == rec->video->pix_fmt)
		{
			out->pts = pts;
			ret = hxffmpeg_recorder_drain(rec, rec->video, rec->video_stream, out);
		}
		else
		{
			AVFrame *downloaded = NULL;
			if (out->hw_frames_ctx)
			{
				if (!(downloaded = av_frame_alloc()))
					return AVERROR(ENOMEM);
				ret = av_hwframe_transfer_data(downloaded, out, 0);
				out = downloaded;
			}
			if (ret >= 0)
				ret = av_frame_make_writable(rec->video_frame);
			if (ret >= 0)
			{
				rec->sws = sws_getCachedContext(rec->sws, out->width, out->height, (AVPixelFormat)out->format, rec->encode_width, rec->encode_height,
					(AVPixelFormat)rec->video_frame->format, SWS_BILINEAR, NULL, NULL, NULL);
				ret = rec->sws ? 0 : AVERROR(EINVAL);
			}
			if (ret >= 0)
			{
				sws_scale(rec->sws, out->data, out->linesize, 0, out->height, rec->video_frame->data, rec->video_frame->linesize);
				ret = hxffmpeg_recorder_send_video(rec, pts);
			}
			av_frame_free(&downloaded);
		}
		if (ret < 0)
			return ret;
	}
}

static int hxffmpeg_recorder_filter_video(HxFFmpegRecorder *rec, const uint8_t *pixels, int64_t pts)
{
	AVFrame *in = av_frame_alloc();
	if (!in)
		return AVERROR(ENOMEM);
	in->format = AV_PIX_FMT_RGBA;
	in->width = rec->in_width;
	in->height = rec->in_height;
	int ret = av_frame_get_buffer(in, 0);
	if (ret >= 0)
	{
		const int stride = rec->in_width * 4;
		for (int y = 0; y < rec->in_height; y++)
			memcpy(in->data[0] + (size_t)in->linesize[0] * y, pixels + (size_t)stride * (rec->flip ? rec->in_height - 1 - y : y), stride);
		in->pts = pts;
		ret = av_buffersrc_add_frame(rec->video_source, in);
	}
	av_frame_free(&in);
	return ret < 0 ? ret : hxffmpeg_recorder_pull_video(rec);
}

static int hxffmpeg_recorder_pull_audio(HxFFmpegRecorder *rec)
{
	for (;;)
	{
		av_frame_unref(rec->filtered);
		int ret = av_buffersink_get_frame(rec->audio_sink, rec->filtered);
		if (ret == AVERROR(EAGAIN) || ret == AVERROR_EOF)
			return 0;
		if (ret < 0)
			return ret;
		ret = hxffmpeg_recorder_convert_audio(rec, (const uint8_t **)rec->filtered->extended_data, rec->filtered->nb_samples);
		if (ret < 0)
			return ret;
	}
}

static int hxffmpeg_recorder_filter_audio(HxFFmpegRecorder *rec, const uint8_t *samples, int frames)
{
	AVFrame *in = av_frame_alloc();
	if (!in)
		return AVERROR(ENOMEM);
	in->format = AV_SAMPLE_FMT_S16;
	in->sample_rate = rec->in_rate;
	in->nb_samples = frames;
	av_channel_layout_default(&in->ch_layout, rec->in_channels);
	int ret = av_frame_get_buffer(in, 0);
	if (ret >= 0)
	{
		memcpy(in->data[0], samples, (size_t)frames * rec->in_channels * 2);
		in->pts = rec->in_audio_pts;
		rec->in_audio_pts += frames;
		ret = av_buffersrc_add_frame(rec->audio_source, in);
	}
	av_frame_free(&in);
	return ret < 0 ? ret : hxffmpeg_recorder_pull_audio(rec);
}
#endif


static void hxffmpeg_recorder_run(HxFFmpegRecorder *rec)
{
	for (;;)
	{
		HxFFmpegRecorderItem item;
		{
			std::unique_lock<std::mutex> guard(rec->lock);
			rec->cond.wait(guard, [rec] { return !rec->queue.empty() || rec->closing; });
			if (rec->queue.empty())
				break;
			item = rec->queue.front();
			rec->queue.pop_front();
			if (item.frames < 0)
				rec->queued_video--;
		}
		rec->cond.notify_all();

		int ret = 0;
		if (!rec->failed)
		{
#ifdef HXFFMPEG_FILTERS
			if (item.frames < 0 && rec->video_graph)
				ret = hxffmpeg_recorder_filter_video(rec, item.data, item.pts);
			else if (item.frames >= 0 && rec->audio_graph)
				ret = hxffmpeg_recorder_filter_audio(rec, item.data, item.frames);
			else
#endif
			ret = item.frames < 0 ? hxffmpeg_recorder_encode_video(rec, item.data, item.pts) : hxffmpeg_recorder_encode_audio(rec, item.data, item.frames);
			if (ret < 0)
			{
				std::lock_guard<std::mutex> guard(rec->lock);
				hxffmpeg_recorder_fail(rec, item.frames < 0 ? \"video\" : \"audio\", ret);
				rec->failed = 1;
			}
		}
		av_free(item.data);
	}

	if (!rec->failed)
	{
		int ret = 0;
#ifdef HXFFMPEG_FILTERS
		if (rec->audio_graph && (ret = av_buffersrc_add_frame(rec->audio_source, NULL)) >= 0)
			ret = hxffmpeg_recorder_pull_audio(rec);
		if (ret >= 0 && rec->video_graph && (ret = av_buffersrc_add_frame(rec->video_source, NULL)) >= 0)
			ret = hxffmpeg_recorder_pull_video(rec);
#endif
		if (ret >= 0 && rec->audio)
		{
			ret = hxffmpeg_recorder_flush_fifo(rec, 1);
			if (ret >= 0)
				ret = hxffmpeg_recorder_drain(rec, rec->audio, rec->audio_stream, NULL);
		}
		if (ret >= 0 && rec->video)
			ret = hxffmpeg_recorder_drain(rec, rec->video, rec->video_stream, NULL);
		if (ret < 0)
		{
			hxffmpeg_recorder_fail(rec, \"flush\", ret);
			rec->failed = 1;
		}
	}
}

extern \"C\"
{
HxFFmpegRecorder *hxffmpeg_recorder_create(void)
{
	HxFFmpegRecorder *rec = new HxFFmpegRecorder();
	rec->format = NULL;
	rec->packet = NULL;
	rec->video = rec->audio = NULL;
	rec->video_stream = rec->audio_stream = NULL;
	rec->sws = NULL;
	rec->swr = NULL;
	rec->video_frame = rec->hw_frame = rec->audio_frame = NULL;
	rec->hw_device = rec->hw_frames = NULL;
	rec->fifo = NULL;
	rec->width = rec->height = rec->encode_width = rec->encode_height = rec->fps = rec->flip = rec->realtime = 0;
	rec->video_pts = 0;
	rec->last_pts = -1;
	rec->audio_pts = 0;
	rec->dropped = rec->queued_video = rec->closing = rec->started = rec->failed = 0;
	rec->in_rate = 44100;
	rec->in_channels = 2;
	rec->in_width = rec->in_height = 0;
	rec->encode_rate = av_make_q(1, 1);
	rec->src_sample_fmt = AV_SAMPLE_FMT_S16;
	rec->src_rate = 44100;
	memset(&rec->src_layout, 0, sizeof(rec->src_layout));
	rec->error[0] = rec->video_name[0] = rec->audio_name[0] = 0;
	rec->video_filter[0] = rec->audio_filter[0] = rec->filter_device[0] = 0;
#ifdef HXFFMPEG_FILTERS
	rec->video_graph = rec->audio_graph = NULL;
	rec->video_source = rec->video_sink = rec->audio_source = rec->audio_sink = NULL;
	rec->filter_device_ref = NULL;
	rec->filtered = NULL;
	rec->in_audio_pts = 0;
	rec->encoded_pts = -1;
#endif
	return rec;
}

static void hxffmpeg_recorder_free(HxFFmpegRecorder *rec)
{
	avcodec_free_context(&rec->video);
	avcodec_free_context(&rec->audio);
	sws_freeContext(rec->sws);
	rec->sws = NULL;
	swr_free(&rec->swr);
	if (rec->fifo)
		av_audio_fifo_free(rec->fifo);
	rec->fifo = NULL;
	av_frame_free(&rec->video_frame);
	av_frame_free(&rec->hw_frame);
	av_frame_free(&rec->audio_frame);
	av_buffer_unref(&rec->hw_frames);
	av_buffer_unref(&rec->hw_device);
	av_packet_free(&rec->packet);
	av_channel_layout_uninit(&rec->src_layout);
#ifdef HXFFMPEG_FILTERS
	avfilter_graph_free(&rec->video_graph);
	avfilter_graph_free(&rec->audio_graph);
	rec->video_source = rec->video_sink = rec->audio_source = rec->audio_sink = NULL;
	av_buffer_unref(&rec->filter_device_ref);
	av_frame_free(&rec->filtered);
	rec->in_audio_pts = 0;
	rec->encoded_pts = -1;
#endif
	if (rec->format)
	{
		if (!(rec->format->oformat->flags & AVFMT_NOFILE))
			avio_closep(&rec->format->pb);
		avformat_free_context(rec->format);
		rec->format = NULL;
	}
}

int hxffmpeg_recorder_start(HxFFmpegRecorder *rec, const char *path, int width, int height, int fps, const char *video_codec, double video_bitrate, int hardware, const char *video_options, const char *audio_codec, double audio_bitrate, int sample_rate, int channels, int flip, int realtime, const char *video_filter, const char *audio_filter, const char *filter_device, const char *format)
{
	if (rec->started || width <= 0 || height <= 0 || fps <= 0)
	{
		hxffmpeg_recorder_fail(rec, \"bad arguments\", 0);
		return 0;
	}

#ifdef HXFFMPEG_DEVICES
	static std::once_flag devices;
	std::call_once(devices, avdevice_register_all);
#endif
	const int forced = format && format[0];
	int ret = avformat_alloc_output_context2(&rec->format, NULL, forced ? format : NULL, path);
	if (ret < 0 && !forced && strstr(path, \"://\"))
		ret = avformat_alloc_output_context2(&rec->format, NULL, \"mpegts\", path);
	if (ret < 0 || !rec->format)
	{
		hxffmpeg_recorder_fail(rec, \"no muxer for this file\", ret);
		return 0;
	}
	const char *muxer = rec->format->oformat->name;
	const int wav = !strcmp(muxer, \"wav\");
	const int mp3 = !strcmp(muxer, \"mp3\");
	const int ogg = !strcmp(muxer, \"ogg\") || !strcmp(muxer, \"opus\");
	const int flac = !strcmp(muxer, \"flac\");
	const int adts = !strcmp(muxer, \"adts\") || !strcmp(muxer, \"latm\");
	const int audio_only = (rec->format->oformat->video_codec == AV_CODEC_ID_NONE && rec->format->oformat->audio_codec != AV_CODEC_ID_NONE) || !strcmp(muxer, \"aiff\");
	const int image2 = !strcmp(muxer, \"image2\");
	const int image = !strcmp(muxer, \"gif\") || !strcmp(muxer, \"apng\") || !strcmp(muxer, \"webp\") || image2;

	rec->in_width = rec->width = width;
	rec->in_height = rec->height = height;
	rec->fps = fps;
	rec->encode_rate = av_make_q(fps, 1);
	av_strlcpy(rec->video_filter, video_filter ? video_filter : \"\", sizeof(rec->video_filter));
	av_strlcpy(rec->audio_filter, audio_filter ? audio_filter : \"\", sizeof(rec->audio_filter));
	av_strlcpy(rec->filter_device, filter_device ? filter_device : \"\", sizeof(rec->filter_device));
	rec->flip = flip;
	rec->realtime = realtime;
	rec->in_rate = sample_rate > 0 ? sample_rate : 44100;
	rec->in_channels = channels == 1 ? 1 : 2;
	rec->packet = av_packet_alloc();
	rec->src_sample_fmt = AV_SAMPLE_FMT_S16;
	rec->src_rate = rec->in_rate;
	av_channel_layout_uninit(&rec->src_layout);
	av_channel_layout_default(&rec->src_layout, rec->in_channels);

#ifdef HXFFMPEG_FILTERS
	/* The filters come first: the encoders take what they give */
	rec->filtered = av_frame_alloc();
	if (rec->filter_device[0])
	{
		char type[64];
		const char *colon = strchr(rec->filter_device, ':');
		av_strlcpy(type, rec->filter_device, colon ? FFMIN(sizeof(type), (size_t)(colon - rec->filter_device + 1)) : sizeof(type));
		ret = av_hwdevice_ctx_create(&rec->filter_device_ref, av_hwdevice_find_type_by_name(type), colon ? colon + 1 : NULL, NULL, 0);
		if (ret < 0)
		{
			hxffmpeg_recorder_fail(rec, \"filter device\", ret);
			hxffmpeg_recorder_free(rec);
			return 0;
		}
	}
	if (rec->video_filter[0])
	{
		char args[256];
		snprintf(args, sizeof(args), \"video_size=%dx%d:pix_fmt=%d:time_base=1/%d:frame_rate=%d/1:pixel_aspect=1/1\", width, height, (int)AV_PIX_FMT_RGBA, fps, fps);
		ret = hxffmpeg_recorder_graph(&rec->video_graph, &rec->video_source, &rec->video_sink, rec->video_filter, 0, args, rec->filter_device_ref);
		if (ret < 0)
		{
			hxffmpeg_recorder_fail(rec, \"video filter\", ret);
			hxffmpeg_recorder_free(rec);
			return 0;
		}
		rec->width = av_buffersink_get_w(rec->video_sink);
		rec->height = av_buffersink_get_h(rec->video_sink);
		const AVRational rate = av_buffersink_get_frame_rate(rec->video_sink);
		if (rate.num > 0 && rate.den > 0)
			rec->encode_rate = rate;
	}
	if (rec->audio_filter[0])
	{
		char layout[64] = \"stereo\";
		av_channel_layout_describe(&rec->src_layout, layout, sizeof(layout));
		char args[256];
		snprintf(args, sizeof(args), \"sample_rate=%d:sample_fmt=s16:channel_layout=%s:time_base=1/%d\", rec->in_rate, layout, rec->in_rate);
		ret = hxffmpeg_recorder_graph(&rec->audio_graph, &rec->audio_source, &rec->audio_sink, rec->audio_filter, 1, args, NULL);
		if (ret < 0)
		{
			hxffmpeg_recorder_fail(rec, \"audio filter\", ret);
			hxffmpeg_recorder_free(rec);
			return 0;
		}
		rec->src_sample_fmt = (AVSampleFormat)av_buffersink_get_format(rec->audio_sink);
		rec->src_rate = av_buffersink_get_sample_rate(rec->audio_sink);
		av_channel_layout_uninit(&rec->src_layout);
		av_buffersink_get_ch_layout(rec->audio_sink, &rec->src_layout);
	}
#else
	if (rec->video_filter[0] || rec->audio_filter[0])
		av_log(NULL, AV_LOG_WARNING, \"hxffmpeg: built without HXFFMPEG_FILTERS, the filters are left out\\n\");
#endif

	/* Video */
	if (!wav && !mp3 && !ogg && !flac && !adts && !audio_only)
	{
		const AVCodec *guessed = image2 ? avcodec_find_encoder(av_guess_codec(rec->format->oformat, NULL, path, NULL, AVMEDIA_TYPE_VIDEO)) : NULL;
		const char *name = video_codec && video_codec[0] ? video_codec : guessed ? guessed->name : image2 ? \"png\" : !strcmp(muxer, \"gif\") ? \"gif\" : !strcmp(muxer, \"apng\") ? \"apng\" : !strcmp(muxer, \"webp\") ? \"webp\" : !strcmp(muxer, \"webm\") || !strcmp(muxer, \"ivf\") ? \"av1\" : !strcmp(muxer, \"avi\") ? \"mpeg4\" : \"h264\";
		const char *const single[] = {name, NULL};
		const char *const *list = hxffmpeg_recorder_aliases(name);
		if (!list)
			list = single;
		const int64_t bitrate = video_bitrate > 0 ? (int64_t)video_bitrate : image ? 0 : (int64_t)width * height * fps / 8 + 500000;

		for (int i = 0; list[i] && !rec->video; i++)
		{
			if (!hardware && list != single && hxffmpeg_recorder_is_hardware(list[i]))
				continue;
			const AVCodec *codec = avcodec_find_encoder_by_name(list[i]);
			if (!codec)
				continue;
			/* JPEG XS works at several bits a pixel; with no bitrate given, its encoder picks one */
			ret = hxffmpeg_recorder_open_video(rec, codec, codec->id == AV_CODEC_ID_JPEGXS && video_bitrate <= 0 ? 0 : bitrate, video_options);
			if (ret < 0)
				hxffmpeg_recorder_fail(rec, list[i], ret);
			else
				av_strlcpy(rec->video_name, list[i], sizeof(rec->video_name));
		}
		if (!rec->video)
		{
			hxffmpeg_recorder_fail(rec, \"no video encoder could open\", 0);
			hxffmpeg_recorder_free(rec);
			return 0;
		}
		rec->error[0] = 0;

		rec->video_stream = avformat_new_stream(rec->format, NULL);
		rec->video_frame = av_frame_alloc();
		rec->hw_frame = av_frame_alloc();
		const AVPixelFormat sw_format = rec->hw_frames ? ((AVHWFramesContext *)rec->hw_frames->data)->sw_format : rec->video->pix_fmt;
		/* A graph's frames are converted as they come; frames it leaves on the encoder's device are not */
		int filtered = 0;
#ifdef HXFFMPEG_FILTERS
		filtered = rec->video_graph != NULL;
#endif
		const int direct = filtered && rec->video->hw_frames_ctx && !rec->hw_frames;
		if (!filtered)
			rec->sws = sws_getContext(width, height, AV_PIX_FMT_RGBA, rec->encode_width, rec->encode_height, sw_format, SWS_BILINEAR, NULL, NULL, NULL);
		ret = rec->video_stream && rec->video_frame && rec->hw_frame && (filtered || rec->sws) ? 0 : AVERROR(ENOMEM);
		if (ret >= 0 && !direct)
		{
			rec->video_frame->format = sw_format;
			rec->video_frame->width = rec->encode_width;
			rec->video_frame->height = rec->encode_height;
			ret = av_frame_get_buffer(rec->video_frame, 0);
		}
		if (ret >= 0)
		{
			ret = avcodec_parameters_from_context(rec->video_stream->codecpar, rec->video);
			rec->video_stream->time_base = rec->video->time_base;
			rec->video_stream->avg_frame_rate = rec->video->framerate;
		}
		if (ret < 0)
		{
			hxffmpeg_recorder_fail(rec, \"video\", ret);
			hxffmpeg_recorder_free(rec);
			return 0;
		}
	}

	/* Audio */
	const char *audio_name = audio_codec && audio_codec[0] ? audio_codec : wav ? \"pcm_s16le\" : mp3 || !strcmp(muxer, \"avi\") ? \"mp3\" : flac ? \"flac\" : image || !strcmp(muxer, \"ivf\") ? \"none\" : ogg || !strcmp(muxer, \"webm\") ? \"opus\" : audio_only ? avcodec_get_name(rec->format->oformat->audio_codec) : \"aac\";
	if (strcmp(audio_name, \"none\"))
	{
		const char *const single[] = {audio_name, NULL};
		const char *const *list = hxffmpeg_recorder_aliases(audio_name);
		if (!list)
			list = single;
		ret = AVERROR_ENCODER_NOT_FOUND;
		for (int i = 0; list[i] && !rec->audio; i++)
		{
			const AVCodec *codec = avcodec_find_encoder_by_name(list[i]);
			if (codec && (ret = hxffmpeg_recorder_open_audio(rec, codec, (int64_t)audio_bitrate)) >= 0)
				audio_name = list[i];
		}
		if (ret >= 0)
		{
			rec->audio_stream = avformat_new_stream(rec->format, NULL);
			ret = rec->audio_stream ? avcodec_parameters_from_context(rec->audio_stream->codecpar, rec->audio) : AVERROR(ENOMEM);
			if (ret >= 0)
				rec->audio_stream->time_base = rec->audio->time_base;
		}
		if (ret < 0)
		{
			hxffmpeg_recorder_fail(rec, audio_name, ret);
			hxffmpeg_recorder_free(rec);
			return 0;
		}
		av_strlcpy(rec->audio_name, audio_name, sizeof(rec->audio_name));
	}

	if (!(rec->format->oformat->flags & AVFMT_NOFILE))
		ret = avio_open(&rec->format->pb, path, AVIO_FLAG_WRITE);
	if (ret >= 0)
		ret = avformat_write_header(rec->format, NULL);
	if (ret < 0)
	{
		hxffmpeg_recorder_fail(rec, path, ret);
		hxffmpeg_recorder_free(rec);
		return 0;
	}

	rec->started = 1;
	rec->worker = std::thread(hxffmpeg_recorder_run, rec);
	return 1;
}

int hxffmpeg_recorder_add_video(HxFFmpegRecorder *rec, const uint8_t *pixels, int size, double time)
{
	if (!rec->started || rec->closing || !rec->video || size < rec->in_width * rec->in_height * 4)
		return 0;

	int64_t pts = time >= 0 ? (int64_t)(time * rec->fps / 1000.0 + 0.5) : rec->video_pts;
	if (pts <= rec->last_pts)
		return 0;

	std::unique_lock<std::mutex> guard(rec->lock);
	if (rec->failed)
		return 0;
	if (rec->queued_video >= 8)
	{
		if (rec->realtime)
		{
			rec->dropped++;
			return 0;
		}
		rec->cond.wait(guard, [rec] { return rec->queued_video < 8 || rec->failed; });
	}

	const size_t bytes = (size_t)rec->in_width * rec->in_height * 4;
	uint8_t *copy = (uint8_t *)av_malloc(bytes);
	if (!copy)
		return 0;
	memcpy(copy, pixels, bytes);
	rec->queue.push_back(HxFFmpegRecorderItem{copy, -1, pts});
	rec->queued_video++;
	rec->last_pts = pts;
	rec->video_pts = pts + 1;
	guard.unlock();
	rec->cond.notify_all();
	return 1;
}

int hxffmpeg_recorder_add_audio(HxFFmpegRecorder *rec, const uint8_t *samples, int size, int frames)
{
	if (frames < 0 || frames > size / (rec->in_channels * 2))
		frames = size / (rec->in_channels * 2);
	if (!rec->started || rec->closing || !rec->audio || frames <= 0)
		return 0;

	const size_t bytes = (size_t)frames * rec->in_channels * 2;
	uint8_t *copy = (uint8_t *)av_malloc(bytes);
	if (!copy)
		return 0;
	memcpy(copy, samples, bytes);
	{
		std::lock_guard<std::mutex> guard(rec->lock);
		rec->queue.push_back(HxFFmpegRecorderItem{copy, frames, 0});
	}
	rec->cond.notify_all();
	return 1;
}

int hxffmpeg_recorder_finish(HxFFmpegRecorder *rec)
{
	if (!rec->started)
		return 0;
	{
		std::lock_guard<std::mutex> guard(rec->lock);
		rec->closing = 1;
	}
	rec->cond.notify_all();
	if (rec->worker.joinable())
		rec->worker.join();

	int ok = !rec->failed;
	const int ret = av_write_trailer(rec->format);
	if (ret < 0)
	{
		hxffmpeg_recorder_fail(rec, \"trailer\", ret);
		ok = 0;
	}
	hxffmpeg_recorder_free(rec);
	rec->started = 0;
	return ok;
}

int hxffmpeg_recorder_dropped(HxFFmpegRecorder *rec)
{
	return rec->dropped;
}

int hxffmpeg_recorder_text(HxFFmpegRecorder *rec, int which, char *out, int size)
{
	std::lock_guard<std::mutex> guard(rec->lock);
	const char *text = which == 0 ? rec->error : which == 1 ? rec->video_name : rec->audio_name;
	if (!text[0])
		return 0;
	av_strlcpy(out, text, size);
	return 1;
}

void hxffmpeg_recorder_destroy(HxFFmpegRecorder *rec)
{
	if (rec->started)
		hxffmpeg_recorder_finish(rec);
	delete rec;
}
}
")
class Recorder
{
	/** Why the recorder failed, or which encoders could not open before one did. */
	public var error(get, never):Null<String>;

	/** The video encoder in use, such as `h264_nvenc` or `libopenh264`. */
	public var videoCodec(get, never):Null<String>;

	/** The audio encoder in use. */
	public var audioCodec(get, never):Null<String>;

	/** Frames dropped in realtime mode because the encoder fell behind. */
	public var droppedFrames(get, never):Int;

	@:noCompletion
	private var handle:Null<cpp.Star<NativeRecorder>>;

	@:noCompletion
	private var text:Bytes = Bytes.alloc(512);

	/** Initializes a Recorder object. */
	public function new():Void
	{
		handle = NativeRecorderApi.create();
	}

	/**
	 * Opens the file and its encoders.
	 *
	 * @param path The file; its extension picks the container.
	 * @param width The frames' width.
	 * @param height The frames' height.
	 * @param fps Frames per second.
	 * @param options How to encode.
	 * @return Whether it started; see `error` if not.
	 */
	public function start(path:String, width:Int, height:Int, fps:Int, ?options:RecorderOptions):Bool
	{
		if (handle == null)
			return false;

		final o:RecorderOptions = options != null ? options : {};
		final videoCodec:String = o.videoCodec != null ? o.videoCodec : '';
		final videoOptions:String = o.videoOptions != null ? o.videoOptions : '';
		final audioCodec:String = o.audioCodec != null ? o.audioCodec : '';
		final videoBitrate:Float = o.videoBitrate != null ? o.videoBitrate : 0;
		final audioBitrate:Float = o.audioBitrate != null ? o.audioBitrate : 0;
		final sampleRate:Int = o.sampleRate != null ? o.sampleRate : 44100;
		final channels:Int = o.channels != null ? o.channels : 2;
		final videoFilter:String = o.videoFilter != null ? o.videoFilter : '';
		final audioFilter:String = o.audioFilter != null ? o.audioFilter : '';
		final filterDevice:String = o.filterDevice != null ? o.filterDevice : '';
		final format:String = o.format != null ? o.format : '';

		return NativeRecorderApi.start(handle, path, width, height, fps, videoCodec, videoBitrate, o.hardware != false ? 1 : 0, videoOptions, audioCodec,
			audioBitrate, sampleRate, channels, o.flipY == true ? 1 : 0, o.realtime == true ? 1 : 0, videoFilter, audioFilter, filterDevice,
			format) != 0;
	}

	/**
	 * Adds a frame of RGBA pixels, `width * height * 4` bytes.
	 *
	 * @param pixels The frame.
	 * @param time When it shows, in milliseconds; leave it out for the next frame.
	 * @return Whether it was taken.
	 */
	public function addVideo(pixels:Bytes, time:Float = -1):Bool
	{
		if (handle == null)
			return false;

		return NativeRecorderApi.addVideo(handle, cast cpp.NativeArray.address(pixels.getData(), 0).raw, pixels.length, time) != 0;
	}

	/**
	 * Adds interleaved signed 16 bit samples at the rate and channels given to `start`.
	 *
	 * @param samples The audio.
	 * @param frames How many frames of it; all of `samples` by default.
	 * @return Whether it was taken.
	 */
	public function addAudio(samples:Bytes, frames:Int = -1):Bool
	{
		if (handle == null)
			return false;

		return NativeRecorderApi.addAudio(handle, cast cpp.NativeArray.address(samples.getData(), 0).raw, samples.length, frames) != 0;
	}

	/**
	 * Encodes what is left and closes the file. Waits for the encoder.
	 *
	 * @return Whether the whole file was written.
	 */
	public function finish():Bool
	{
		return handle != null && NativeRecorderApi.finish(handle) != 0;
	}

	/** Closes the file if open and frees the recorder; the object does nothing after. */
	public function dispose():Void
	{
		if (handle != null)
		{
			NativeRecorderApi.destroy(handle);

			handle = null;
		}
	}

	@:noCompletion
	private function readText(which:Int):Null<String>
	{
		if (handle == null || NativeRecorderApi.text(handle, which, cast cpp.NativeArray.address(text.getData(), 0).raw, text.length) == 0)
			return null;

		var end:Int = 0;

		while (end < text.length && text.get(end) != 0)
			end++;

		return text.getString(0, end);
	}

	@:noCompletion
	private function get_error():Null<String>
	{
		return readText(0);
	}

	@:noCompletion
	private function get_videoCodec():Null<String>
	{
		return readText(1);
	}

	@:noCompletion
	private function get_audioCodec():Null<String>
	{
		return readText(2);
	}

	@:noCompletion
	private function get_droppedFrames():Int
	{
		return handle != null ? NativeRecorderApi.dropped(handle) : 0;
	}
}

@:native('HxFFmpegRecorder')
private extern class NativeRecorder {}

@:unreflective
private extern class NativeRecorderApi
{
	@:native('hxffmpeg_recorder_create')
	static function create():cpp.Star<NativeRecorder>;

	@:native('hxffmpeg_recorder_start')
	static function start(rec:cpp.Star<NativeRecorder>, path:cpp.ConstCharStar, width:Int, height:Int, fps:Int, videoCodec:cpp.ConstCharStar,
		videoBitrate:Float, hardware:Int, videoOptions:cpp.ConstCharStar, audioCodec:cpp.ConstCharStar, audioBitrate:Float, sampleRate:Int, channels:Int,
		flip:Int, realtime:Int, videoFilter:cpp.ConstCharStar, audioFilter:cpp.ConstCharStar, filterDevice:cpp.ConstCharStar,
		format:cpp.ConstCharStar):Int;

	@:native('hxffmpeg_recorder_add_video')
	static function addVideo(rec:cpp.Star<NativeRecorder>, pixels:cpp.RawPointer<cpp.UInt8>, size:Int, time:Float):Int;

	@:native('hxffmpeg_recorder_add_audio')
	static function addAudio(rec:cpp.Star<NativeRecorder>, samples:cpp.RawPointer<cpp.UInt8>, size:Int, frames:Int):Int;

	@:native('hxffmpeg_recorder_finish')
	static function finish(rec:cpp.Star<NativeRecorder>):Int;

	@:native('hxffmpeg_recorder_dropped')
	static function dropped(rec:cpp.Star<NativeRecorder>):Int;

	@:native('hxffmpeg_recorder_text')
	static function text(rec:cpp.Star<NativeRecorder>, which:Int, out:cpp.RawPointer<cpp.Char>, size:Int):Int;

	@:native('hxffmpeg_recorder_destroy')
	static function destroy(rec:cpp.Star<NativeRecorder>):Void;
}
