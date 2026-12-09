#include "hxffmpeg.h"
#include "player.h"

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#ifdef _WIN32
#include "compat/w32pthreads.h"
#else
#include <pthread.h>
#endif

#include <libavcodec/avcodec.h>
#include <libavformat/avformat.h>
#include <libavutil/audio_fifo.h>
#include <libavutil/avstring.h>
#include <libavutil/cpu.h>
#include <libavutil/imgutils.h>
#include <libavutil/time.h>
#include <libswresample/swresample.h>
#include <libswscale/swscale.h>

/* How far ahead the worker reads: as long as either is below its mark */
#define READ_AHEAD_VIDEO_US 1500000
#define READ_AHEAD_AUDIO_US 1000000
#define READ_AHEAD_MAX_PACKETS 2048

/* Audio given to the output ahead of the clock, about what the output holds */
#define AUDIO_LEAD_US 100000
/* Audio this far behind the clock is dropped, not played late */
#define AUDIO_LATE_US 200000

/* Chunks plus frames WebCodecs may hold */
#define WEB_PENDING_MAX 8

/* Decoded frames the software path keeps ready, the one on screen included */
#define FRAME_SLOTS 4

#define EVENT_QUEUE_SIZE 64
#define MAX_TRACKS 32
#define AVIO_BUFFER_SIZE 65536

enum
{
	STATE_IDLE,
	STATE_OPENING,
	STATE_READY,
	STATE_ERROR
};

enum
{
	SOURCE_NONE,
	SOURCE_FILE,
	SOURCE_MEMORY
};

typedef struct Packet
{
	AVPacket *packet;
	int serial;
	/* In microseconds, with the loop offset added */
	int64_t pts;
	int64_t duration;
} Packet;

typedef struct FrameSlot
{
	uint8_t *pixels;
	int64_t pts;
	int serial;
	/* 0 free, 1 decoded */
	int ready;
} FrameSlot;

typedef struct Cue
{
	int64_t start;
	int64_t end;
	char *text;
} Cue;

struct HxFFmpegPlayer
{
	pthread_mutex_t lock;
	pthread_cond_t cond;

	/* Settings */
	int repeat;
	char audio_language[64];
	char subtitle_language[64];

	/* Source, owned by the worker once it runs */
	int source;
	char *path;
	uint8_t *data;
	size_t size;
	size_t position;
	FILE *file;

	/* Worker */
	pthread_t worker;
	int worker_running;
	int quit;
	int seek_request;
	int64_t seek_target;
	int track_request;
	int eof;
	int serial;
	int repeats_left;
	int64_t loop_offset;
	int64_t last_end;

	AVFormatContext *format;
	AVIOContext *avio;

	int audio_streams[MAX_TRACKS];
	int audio_stream_count;
	int subtitle_streams[MAX_TRACKS];
	int subtitle_stream_count;
	int video_stream;
	int audio_track;
	int subtitle_track;

	AVCodecContext *audio_codec;
	SwrContext *resampler;
	AVAudioFifo *audio_fifo;
	/* Microseconds of the fifo's first sample, -1 when empty */
	int64_t audio_fifo_pts;
	AVFrame *audio_frame;

	AVCodecContext *subtitle_codec;
	Cue *cues;
	int cue_count;
	int cue_capacity;
	char *subtitle_shown;

	/* Video packets, for WebCodecs or the software decoder */
	Packet *packets;
	int packet_capacity;
	int packet_head;
	int packet_count;
	int64_t packet_duration;

	/* Software video */
	pthread_t video_worker;
	int video_worker_running;
	AVCodecContext *video_codec;
	struct SwsContext *scaler;
	FrameSlot slots[FRAME_SLOTS];
	int shown_slot;
	int video_serial;

	/* Format, set by the worker */
	int state;
	int width;
	int height;
	int audio_rate;
	int audio_channels;
	int64_t length;
	int seekable;
	char web_codec[128];
	uint8_t *web_description;
	int web_description_size;

	/* Main thread */
	int backend;
	int web_configured;
	int web_flushed;
	int want_play;
	int playing;
	int started;
	int ended;
	int main_serial;
	int64_t clock_media;
	int64_t clock_wall;
	float rate;
	int64_t not_before;
	int frame_changed;

	int events[EVENT_QUEUE_SIZE];
	int event_head;
	int event_count;
	char error[256];
};

const char *hxffmpeg_version(void)
{
	return av_version_info();
}

const char *hxffmpeg_configuration(void)
{
	return avformat_configuration();
}

static int copy_string(const char *value, char *buffer, int size)
{
	if (!value)
		return -1;

	const int length = (int)strlen(value);

	if (buffer && size > 0)
		av_strlcpy(buffer, value, (size_t)size);

	return length;
}

static void push_event(HxFFmpegPlayer *player, int event)
{
	if (player->event_count == EVENT_QUEUE_SIZE)
		return;

	player->events[(player->event_head + player->event_count) % EVENT_QUEUE_SIZE] = event;
	player->event_count++;
}

/* With the lock held */
static void fail(HxFFmpegPlayer *player, const char *message, int code)
{
	if (code < 0)
	{
		char reason[AV_ERROR_MAX_STRING_SIZE];
		av_strerror(code, reason, sizeof(reason));
		snprintf(player->error, sizeof(player->error), "%s: %s", message, reason);
	}
	else
		av_strlcpy(player->error, message, sizeof(player->error));

	player->state = STATE_ERROR;
	push_event(player, HXFFMPEG_EVENT_ERROR);
}

static void timed_wait(HxFFmpegPlayer *player, int64_t microseconds)
{
	struct timespec until;
	clock_gettime(CLOCK_REALTIME, &until);
	until.tv_nsec += (long)((microseconds % 1000000) * 1000);
	until.tv_sec += (time_t)(microseconds / 1000000) + until.tv_nsec / 1000000000;
	until.tv_nsec %= 1000000000;
	pthread_cond_timedwait(&player->cond, &player->lock, &until);
}

/* Sources */

static int file_read(void *opaque, uint8_t *buffer, int size)
{
	HxFFmpegPlayer *player = (HxFFmpegPlayer *)opaque;
	const size_t read = fread(buffer, 1, (size_t)size, player->file);
	return read > 0 ? (int)read : AVERROR_EOF;
}

static int64_t file_seek(void *opaque, int64_t offset, int whence)
{
	HxFFmpegPlayer *player = (HxFFmpegPlayer *)opaque;

	if (whence & AVSEEK_SIZE)
	{
		const int64_t position = ftello(player->file);
		fseeko(player->file, 0, SEEK_END);
		const int64_t size = ftello(player->file);
		fseeko(player->file, position, SEEK_SET);
		return size;
	}

	if (fseeko(player->file, (off_t)offset, whence & ~AVSEEK_FORCE) != 0)
		return AVERROR(EIO);

	return ftello(player->file);
}

static int memory_read(void *opaque, uint8_t *buffer, int size)
{
	HxFFmpegPlayer *player = (HxFFmpegPlayer *)opaque;
	const size_t left = player->size - player->position;

	if (left == 0)
		return AVERROR_EOF;

	const size_t count = (size_t)size < left ? (size_t)size : left;
	memcpy(buffer, player->data + player->position, count);
	player->position += count;
	return (int)count;
}

static int64_t memory_seek(void *opaque, int64_t offset, int whence)
{
	HxFFmpegPlayer *player = (HxFFmpegPlayer *)opaque;
	int64_t position;

	switch (whence & ~AVSEEK_FORCE)
	{
		case AVSEEK_SIZE:
			return (int64_t)player->size;
		case SEEK_SET:
			position = offset;
			break;
		case SEEK_CUR:
			position = (int64_t)player->position + offset;
			break;
		case SEEK_END:
			position = (int64_t)player->size + offset;
			break;
		default:
			return AVERROR(EINVAL);
	}

	if (position < 0 || position > (int64_t)player->size)
		return AVERROR(EINVAL);

	player->position = (size_t)position;
	return position;
}

/* Packet queue, with the lock held */

static void queue_clear(HxFFmpegPlayer *player)
{
	while (player->packet_count > 0)
	{
		Packet *packet = &player->packets[player->packet_head];
		av_packet_free(&packet->packet);
		player->packet_head = (player->packet_head + 1) % player->packet_capacity;
		player->packet_count--;
	}

	player->packet_head = 0;
	player->packet_duration = 0;
}

static int queue_push(HxFFmpegPlayer *player, AVPacket *source, int64_t pts, int64_t duration)
{
	if (player->packet_count == player->packet_capacity)
	{
		const int capacity = player->packet_capacity ? player->packet_capacity * 2 : 256;
		Packet *packets = (Packet *)av_malloc_array((size_t)capacity, sizeof(Packet));

		if (!packets)
			return AVERROR(ENOMEM);

		for (int i = 0; i < player->packet_count; i++)
			packets[i] = player->packets[(player->packet_head + i) % player->packet_capacity];

		av_free(player->packets);
		player->packets = packets;
		player->packet_capacity = capacity;
		player->packet_head = 0;
	}

	AVPacket *packet = av_packet_clone(source);

	if (!packet)
		return AVERROR(ENOMEM);

	Packet *slot = &player->packets[(player->packet_head + player->packet_count) % player->packet_capacity];
	slot->packet = packet;
	slot->serial = player->serial;
	slot->pts = pts;
	slot->duration = duration;
	player->packet_count++;
	player->packet_duration += duration;
	return 0;
}

static int queue_pop(HxFFmpegPlayer *player, Packet *out)
{
	if (player->packet_count == 0)
		return 0;

	*out = player->packets[player->packet_head];
	player->packet_head = (player->packet_head + 1) % player->packet_capacity;
	player->packet_count--;
	player->packet_duration -= out->duration;
	return 1;
}

/* Codec strings for WebCodecs */

static void h264_codec(const AVCodecParameters *parameters, char *out, size_t size)
{
	if (parameters->extradata_size >= 4 && parameters->extradata[0] == 1)
		snprintf(out, size, "avc1.%02X%02X%02X", parameters->extradata[1], parameters->extradata[2], parameters->extradata[3]);
	else
	{
		const int profile = parameters->profile >= 0 ? (parameters->profile & 0xFF) : 66;
		const int constraints = (parameters->profile >= 0 && (parameters->profile & AV_PROFILE_H264_CONSTRAINED)) ? 0x40 : 0;
		const int level = parameters->level > 0 ? parameters->level : 31;
		snprintf(out, size, "avc1.%02X%02X%02X", profile, constraints, level);
	}
}

static int hevc_codec(const AVCodecParameters *parameters, char *out, size_t size)
{
	/* hvcC: profile space, tier and profile; compatibility flags; constraint flags; level */
	if (parameters->extradata_size < 13 || parameters->extradata[0] != 1)
		return 0;

	const uint8_t *hvcc = parameters->extradata;
	const int space = hvcc[1] >> 6;
	const int tier = (hvcc[1] >> 5) & 1;
	const int profile = hvcc[1] & 0x1F;
	uint32_t compatibility = ((uint32_t)hvcc[2] << 24) | ((uint32_t)hvcc[3] << 16) | ((uint32_t)hvcc[4] << 8) | hvcc[5];
	uint32_t reversed = 0;

	for (int i = 0; i < 32; i++)
		reversed |= ((compatibility >> i) & 1) << (31 - i);

	int written = snprintf(out, size, "hvc1.%s%d.%X.%c%d", space == 0 ? "" : (space == 1 ? "A" : (space == 2 ? "B" : "C")), profile,
		reversed, tier ? 'H' : 'L', hvcc[12]);

	int last = 11;

	while (last >= 6 && hvcc[last] == 0)
		last--;

	for (int i = 6; i <= last && written > 0 && (size_t)written < size; i++)
		written += snprintf(out + written, size - (size_t)written, ".%X", hvcc[i]);

	return 1;
}

static void vp9_codec(const AVCodecParameters *parameters, char *out, size_t size)
{
	const AVPixFmtDescriptor *descriptor = av_pix_fmt_desc_get((enum AVPixelFormat)parameters->format);
	const int depth = descriptor ? descriptor->comp[0].depth : 8;
	const int profile = parameters->profile >= 0 ? parameters->profile : 0;
	const int level = parameters->level > 0 ? parameters->level : (parameters->width * parameters->height > 1920 * 1088 ? 51 : 41);
	snprintf(out, size, "vp09.%02d.%02d.%02d", profile, level, depth);
}

static int av1_codec(const AVCodecParameters *parameters, char *out, size_t size)
{
	/* av1C: marker and version; profile and level; tier and bit depth */
	if (parameters->extradata_size < 4 || (parameters->extradata[0] & 0x80) == 0)
		return 0;

	const uint8_t *av1c = parameters->extradata;
	const int profile = av1c[1] >> 5;
	const int level = av1c[1] & 0x1F;
	const int tier = av1c[2] >> 7;
	const int high = (av1c[2] >> 6) & 1;
	const int twelve = (av1c[2] >> 5) & 1;
	snprintf(out, size, "av01.%d.%02d%c.%02d", profile, level, tier ? 'H' : 'M', high ? (twelve ? 12 : 10) : 8);
	return 1;
}

/* With the lock held; the codec string stays empty when WebCodecs can not take the stream */
static void web_codec_for(HxFFmpegPlayer *player, const AVCodecParameters *parameters)
{
	player->web_codec[0] = '\0';
	av_freep(&player->web_description);
	player->web_description_size = 0;

	int description = 0;

	switch (parameters->codec_id)
	{
		case AV_CODEC_ID_H264:
			h264_codec(parameters, player->web_codec, sizeof(player->web_codec));
			description = parameters->extradata_size > 0 && parameters->extradata[0] == 1;
			break;
		case AV_CODEC_ID_HEVC:
			description = hevc_codec(parameters, player->web_codec, sizeof(player->web_codec));
			break;
		case AV_CODEC_ID_VP8:
			av_strlcpy(player->web_codec, "vp8", sizeof(player->web_codec));
			break;
		case AV_CODEC_ID_VP9:
			vp9_codec(parameters, player->web_codec, sizeof(player->web_codec));
			break;
		case AV_CODEC_ID_AV1:
			av1_codec(parameters, player->web_codec, sizeof(player->web_codec));
			break;
		default:
			break;
	}

	if (description && parameters->extradata_size > 0)
	{
		player->web_description = (uint8_t *)av_memdup(parameters->extradata, (size_t)parameters->extradata_size);
		player->web_description_size = player->web_description ? parameters->extradata_size : 0;
	}
}

/* Streams */

static int language_matches(AVStream *stream, const char *language)
{
	if (!language || !language[0])
		return 0;

	const AVDictionaryEntry *entry = av_dict_get(stream->metadata, "language", NULL, 0);

	if (entry && (av_strcasecmp(entry->value, language) == 0 || av_strncasecmp(entry->value, language, 2) == 0))
		return 1;

	entry = av_dict_get(stream->metadata, "title", NULL, 0);
	return entry && av_stristr(entry->value, language) != NULL;
}

/* The track to take for a language preference: -1 for "none", else a match, else the default one, else the first */
static int pick_track(AVFormatContext *format, const int *streams, int count, const char *language, int fallback)
{
	if (count == 0 || (language && av_strcasecmp(language, "none") == 0))
		return -1;

	for (int i = 0; i < count; i++)
	{
		if (language_matches(format->streams[streams[i]], language))
			return i;
	}

	for (int i = 0; i < count; i++)
	{
		if (format->streams[streams[i]]->disposition & AV_DISPOSITION_DEFAULT)
			return i;
	}

	return fallback;
}

static void close_audio(HxFFmpegPlayer *player)
{
	avcodec_free_context(&player->audio_codec);
	swr_free(&player->resampler);
}

static int open_audio(HxFFmpegPlayer *player)
{
	close_audio(player);

	if (player->audio_track < 0)
		return 0;

	AVStream *stream = player->format->streams[player->audio_streams[player->audio_track]];
	const AVCodec *codec = avcodec_find_decoder(stream->codecpar->codec_id);

	if (!codec)
		return AVERROR_DECODER_NOT_FOUND;

	player->audio_codec = avcodec_alloc_context3(codec);

	if (!player->audio_codec)
		return AVERROR(ENOMEM);

	int result = avcodec_parameters_to_context(player->audio_codec, stream->codecpar);

	if (result < 0 || (result = avcodec_open2(player->audio_codec, codec, NULL)) < 0)
		return result;

	/* Mono stays mono; everything else is mixed to stereo */
	const int channels = player->audio_codec->ch_layout.nb_channels == 1 ? 1 : 2;
	AVChannelLayout layout;
	av_channel_layout_default(&layout, channels);

	result = swr_alloc_set_opts2(&player->resampler, &layout, AV_SAMPLE_FMT_S16, player->audio_codec->sample_rate,
		&player->audio_codec->ch_layout, player->audio_codec->sample_fmt, player->audio_codec->sample_rate, 0, NULL);

	if (result < 0 || (result = swr_init(player->resampler)) < 0)
		return result;

	pthread_mutex_lock(&player->lock);

	const int changed = player->audio_rate != player->audio_codec->sample_rate || player->audio_channels != channels;
	player->audio_rate = player->audio_codec->sample_rate;
	player->audio_channels = channels;

	if (player->audio_fifo)
		av_audio_fifo_free(player->audio_fifo);

	player->audio_fifo = av_audio_fifo_alloc(AV_SAMPLE_FMT_S16, channels, player->audio_rate);
	player->audio_fifo_pts = -1;

	if (changed)
		push_event(player, HXFFMPEG_EVENT_AUDIO_FORMAT);

	pthread_mutex_unlock(&player->lock);
	return 0;
}

static void close_subtitles(HxFFmpegPlayer *player)
{
	avcodec_free_context(&player->subtitle_codec);
}

static void clear_cues(HxFFmpegPlayer *player)
{
	for (int i = 0; i < player->cue_count; i++)
		av_free(player->cues[i].text);

	player->cue_count = 0;
}

static int open_subtitles(HxFFmpegPlayer *player)
{
	close_subtitles(player);

	if (player->subtitle_track < 0)
		return 0;

	AVStream *stream = player->format->streams[player->subtitle_streams[player->subtitle_track]];
	const AVCodec *codec = avcodec_find_decoder(stream->codecpar->codec_id);

	if (!codec)
		return AVERROR_DECODER_NOT_FOUND;

	player->subtitle_codec = avcodec_alloc_context3(codec);

	if (!player->subtitle_codec)
		return AVERROR(ENOMEM);

	int result = avcodec_parameters_to_context(player->subtitle_codec, stream->codecpar);

	if (result < 0 || (result = avcodec_open2(player->subtitle_codec, codec, NULL)) < 0)
		return result;

	return 0;
}

/* ASS dialogue as plain text: the text after the eighth comma, {override tags} removed, \N as a new line */
static char *ass_to_text(const char *ass)
{
	const char *text = ass;

	for (int commas = 0; commas < 8 && text; commas++)
	{
		text = strchr(text, ',');

		if (text)
			text++;
	}

	if (!text)
		text = ass;

	char *out = (char *)av_malloc(strlen(text) + 1);

	if (!out)
		return NULL;

	char *write = out;
	int tag = 0;

	for (const char *read = text; *read; read++)
	{
		if (*read == '{')
			tag = 1;
		else if (*read == '}')
			tag = 0;
		else if (!tag)
		{
			if (read[0] == '\\' && (read[1] == 'N' || read[1] == 'n'))
			{
				*write++ = '\n';
				read++;
			}
			else if (read[0] == '\\' && read[1] == 'h')
			{
				*write++ = ' ';
				read++;
			}
			else if (*read != '\r')
				*write++ = *read;
		}
	}

	while (write > out && (write[-1] == '\n' || write[-1] == ' '))
		write--;

	*write = '\0';
	return out;
}

static void add_cue(HxFFmpegPlayer *player, int64_t start, int64_t end, char *text)
{
	if (player->cue_count == player->cue_capacity)
	{
		const int capacity = player->cue_capacity ? player->cue_capacity * 2 : 64;
		Cue *cues = (Cue *)av_realloc_array(player->cues, (size_t)capacity, sizeof(Cue));

		if (!cues)
		{
			av_free(text);
			return;
		}

		player->cues = cues;
		player->cue_capacity = capacity;
	}

	player->cues[player->cue_count].start = start;
	player->cues[player->cue_count].end = end;
	player->cues[player->cue_count].text = text;
	player->cue_count++;
}

/* Worker: decoding audio and subtitles */

static void decode_audio(HxFFmpegPlayer *player, AVPacket *packet, int64_t offset)
{
	if (avcodec_send_packet(player->audio_codec, packet) < 0)
		return;

	while (avcodec_receive_frame(player->audio_codec, player->audio_frame) >= 0)
	{
		AVFrame *frame = player->audio_frame;
		const int capacity = swr_get_out_samples(player->resampler, frame->nb_samples);
		uint8_t *samples = NULL;

		if (capacity <= 0 || av_samples_alloc(&samples, NULL, player->audio_channels, capacity, AV_SAMPLE_FMT_S16, 0) < 0)
		{
			av_frame_unref(frame);
			continue;
		}

		const int converted = swr_convert(player->resampler, &samples, capacity, (const uint8_t **)frame->extended_data, frame->nb_samples);
		const AVRational base = player->format->streams[player->audio_streams[player->audio_track]]->time_base;
		const int64_t pts = frame->best_effort_timestamp != AV_NOPTS_VALUE ? av_rescale_q(frame->best_effort_timestamp, base, AV_TIME_BASE_Q) + offset : -1;

		pthread_mutex_lock(&player->lock);

		if (converted > 0 && player->audio_fifo && !player->seek_request)
		{
			if (av_audio_fifo_size(player->audio_fifo) == 0)
				player->audio_fifo_pts = pts >= 0 ? pts : 0;

			av_audio_fifo_write(player->audio_fifo, (void **)&samples, converted);
		}

		pthread_mutex_unlock(&player->lock);

		av_freep(&samples);
		av_frame_unref(frame);
	}
}

static void decode_subtitle(HxFFmpegPlayer *player, AVPacket *packet, int64_t pts, int64_t duration)
{
	AVSubtitle subtitle;
	int got = 0;

	if (avcodec_decode_subtitle2(player->subtitle_codec, &subtitle, &got, packet) < 0 || !got)
		return;

	const int64_t start = pts + (int64_t)subtitle.start_display_time * 1000;
	const int64_t end = subtitle.end_display_time > subtitle.start_display_time && subtitle.end_display_time != UINT32_MAX
		? pts + (int64_t)subtitle.end_display_time * 1000
		: pts + (duration > 0 ? duration : 5000000);

	for (unsigned i = 0; i < subtitle.num_rects; i++)
	{
		const AVSubtitleRect *rect = subtitle.rects[i];
		char *text = NULL;

		if (rect->type == SUBTITLE_ASS && rect->ass)
			text = ass_to_text(rect->ass);
		else if (rect->type == SUBTITLE_TEXT && rect->text)
			text = av_strdup(rect->text);

		if (text)
		{
			pthread_mutex_lock(&player->lock);
			add_cue(player, start, end, text);
			pthread_mutex_unlock(&player->lock);
		}
	}

	avsubtitle_free(&subtitle);
}

/* Worker: opening */

static int open_input(HxFFmpegPlayer *player)
{
	player->format = avformat_alloc_context();

	if (!player->format)
		return AVERROR(ENOMEM);

	uint8_t *buffer = (uint8_t *)av_malloc(AVIO_BUFFER_SIZE);

	if (!buffer)
		return AVERROR(ENOMEM);

	if (player->source == SOURCE_FILE)
	{
		player->file = fopen(player->path, "rb");

		if (!player->file)
		{
			av_free(buffer);
			return AVERROR(ENOENT);
		}

		player->avio = avio_alloc_context(buffer, AVIO_BUFFER_SIZE, 0, player, file_read, NULL, file_seek);
	}
	else
		player->avio = avio_alloc_context(buffer, AVIO_BUFFER_SIZE, 0, player, memory_read, NULL, memory_seek);

	if (!player->avio)
	{
		av_free(buffer);
		return AVERROR(ENOMEM);
	}

	player->format->pb = player->avio;
	player->format->flags |= AVFMT_FLAG_CUSTOM_IO;

	int result = avformat_open_input(&player->format, player->source == SOURCE_FILE ? player->path : "", NULL, NULL);

	if (result < 0)
		return result;

	if ((result = avformat_find_stream_info(player->format, NULL)) < 0)
		return result;

	player->video_stream = av_find_best_stream(player->format, AVMEDIA_TYPE_VIDEO, -1, -1, NULL, 0);

	for (unsigned i = 0; i < player->format->nb_streams; i++)
	{
		AVStream *stream = player->format->streams[i];
		stream->discard = (int)i == player->video_stream ? AVDISCARD_DEFAULT : AVDISCARD_ALL;

		if (stream->codecpar->codec_type == AVMEDIA_TYPE_AUDIO && player->audio_stream_count < MAX_TRACKS)
			player->audio_streams[player->audio_stream_count++] = (int)i;
		else if (stream->codecpar->codec_type == AVMEDIA_TYPE_SUBTITLE && player->subtitle_stream_count < MAX_TRACKS)
			player->subtitle_streams[player->subtitle_stream_count++] = (int)i;
	}

	pthread_mutex_lock(&player->lock);
	player->audio_track = pick_track(player->format, player->audio_streams, player->audio_stream_count, player->audio_language, 0);
	player->subtitle_track = pick_track(player->format, player->subtitle_streams, player->subtitle_stream_count, player->subtitle_language, -1);
	player->length = player->format->duration != AV_NOPTS_VALUE ? player->format->duration / 1000 : -1;
	player->seekable = (player->avio->seekable & AVIO_SEEKABLE_NORMAL) != 0;
	pthread_mutex_unlock(&player->lock);

	if (player->audio_track >= 0)
		player->format->streams[player->audio_streams[player->audio_track]]->discard = AVDISCARD_DEFAULT;

	if (player->subtitle_track >= 0)
		player->format->streams[player->subtitle_streams[player->subtitle_track]]->discard = AVDISCARD_DEFAULT;

	if (player->audio_track >= 0 && (result = open_audio(player)) < 0)
	{
		/* Plays without sound rather than not at all */
		av_log(NULL, AV_LOG_WARNING, "hxffmpeg: no audio: %s\n", av_err2str(result));
		player->audio_track = -1;
	}

	if (player->subtitle_track >= 0 && open_subtitles(player) < 0)
		player->subtitle_track = -1;

	pthread_mutex_lock(&player->lock);

	if (player->video_stream >= 0)
	{
		const AVCodecParameters *parameters = player->format->streams[player->video_stream]->codecpar;
		player->width = parameters->width;
		player->height = parameters->height;
		web_codec_for(player, parameters);
		push_event(player, HXFFMPEG_EVENT_VIDEO_FORMAT);
	}

	if (player->length >= 0)
		push_event(player, HXFFMPEG_EVENT_LENGTH_CHANGED);

	player->state = STATE_READY;
	pthread_cond_broadcast(&player->cond);
	pthread_mutex_unlock(&player->lock);
	return 0;
}

/* Worker: the main loop, with the lock held between steps */

static void handle_seek(HxFFmpegPlayer *player)
{
	const int64_t target = player->seek_target;
	player->seek_request = 0;
	player->eof = 0;
	player->loop_offset = 0;
	player->last_end = 0;
	queue_clear(player);

	if (player->audio_fifo)
		av_audio_fifo_reset(player->audio_fifo);

	player->audio_fifo_pts = -1;
	clear_cues(player);

	pthread_mutex_unlock(&player->lock);

	avformat_seek_file(player->format, -1, INT64_MIN, target, target, 0);

	if (player->audio_codec)
		avcodec_flush_buffers(player->audio_codec);

	if (player->subtitle_codec)
		avcodec_flush_buffers(player->subtitle_codec);

	pthread_mutex_lock(&player->lock);
}

static void handle_track_change(HxFFmpegPlayer *player)
{
	player->track_request = 0;

	const int audio = player->audio_track;
	const int subtitle = player->subtitle_track;

	pthread_mutex_unlock(&player->lock);

	for (int i = 0; i < player->audio_stream_count; i++)
		player->format->streams[player->audio_streams[i]]->discard = i == audio ? AVDISCARD_DEFAULT : AVDISCARD_ALL;

	for (int i = 0; i < player->subtitle_stream_count; i++)
		player->format->streams[player->subtitle_streams[i]]->discard = i == subtitle ? AVDISCARD_DEFAULT : AVDISCARD_ALL;

	if (open_audio(player) < 0)
		close_audio(player);

	if (open_subtitles(player) < 0)
		close_subtitles(player);

	pthread_mutex_lock(&player->lock);
	clear_cues(player);
}

static int needs_data(HxFFmpegPlayer *player)
{
	if (player->eof)
		return 0;

	if (player->packet_count >= READ_AHEAD_MAX_PACKETS)
		return 0;

	if (player->video_stream >= 0 && player->packet_duration < READ_AHEAD_VIDEO_US)
		return 1;

	if (player->audio_codec && player->audio_fifo && player->audio_rate > 0)
	{
		const int64_t buffered = (int64_t)av_audio_fifo_size(player->audio_fifo) * 1000000 / player->audio_rate;

		if (buffered < READ_AHEAD_AUDIO_US)
			return 1;
	}

	return 0;
}

static void read_one(HxFFmpegPlayer *player, AVPacket *packet)
{
	const int64_t offset = player->loop_offset;

	pthread_mutex_unlock(&player->lock);
	const int result = av_read_frame(player->format, packet);
	pthread_mutex_lock(&player->lock);

	if (player->seek_request || player->quit)
	{
		av_packet_unref(packet);
		return;
	}

	if (result < 0)
	{
		if (result != AVERROR_EOF && !avio_feof(player->format->pb))
		{
			fail(player, "Can not read the media", result);
			player->eof = 1;
			return;
		}

		if (player->repeats_left != 0 && player->seekable)
		{
			/* Plays again from the start, the times going on from the end */
			if (player->repeats_left > 0)
				player->repeats_left--;

			player->loop_offset = player->last_end > 0 ? player->last_end : (player->length > 0 ? player->length * 1000 : 0);
			pthread_mutex_unlock(&player->lock);
			avformat_seek_file(player->format, -1, INT64_MIN, 0, 0, 0);
			pthread_mutex_lock(&player->lock);
		}
		else
			player->eof = 1;

		pthread_cond_broadcast(&player->cond);
		return;
	}

	AVStream *stream = player->format->streams[packet->stream_index];
	const int64_t pts = packet->pts != AV_NOPTS_VALUE ? av_rescale_q(packet->pts, stream->time_base, AV_TIME_BASE_Q) + offset
		: (packet->dts != AV_NOPTS_VALUE ? av_rescale_q(packet->dts, stream->time_base, AV_TIME_BASE_Q) + offset : offset);
	const int64_t duration = packet->duration > 0 ? av_rescale_q(packet->duration, stream->time_base, AV_TIME_BASE_Q) : 0;

	if (pts + duration > player->last_end)
		player->last_end = pts + duration;

	if (packet->stream_index == player->video_stream)
	{
		queue_push(player, packet, pts, duration > 0 ? duration : 33333);
		pthread_cond_broadcast(&player->cond);
	}
	else if (player->audio_track >= 0 && packet->stream_index == player->audio_streams[player->audio_track] && player->audio_codec)
	{
		pthread_mutex_unlock(&player->lock);
		decode_audio(player, packet, offset);
		pthread_mutex_lock(&player->lock);
	}
	else if (player->subtitle_track >= 0 && packet->stream_index == player->subtitle_streams[player->subtitle_track] && player->subtitle_codec)
	{
		pthread_mutex_unlock(&player->lock);
		decode_subtitle(player, packet, pts, duration);
		pthread_mutex_lock(&player->lock);
	}

	av_packet_unref(packet);
}

static void *worker_main(void *opaque)
{
	HxFFmpegPlayer *player = (HxFFmpegPlayer *)opaque;
	const int result = open_input(player);

	pthread_mutex_lock(&player->lock);

	if (result < 0)
	{
		fail(player, "Can not open the media", result);
		pthread_mutex_unlock(&player->lock);
		return NULL;
	}

	AVPacket *packet = av_packet_alloc();
	player->audio_frame = av_frame_alloc();

	while (!player->quit)
	{
		if (player->seek_request)
			handle_seek(player);
		else if (player->track_request)
			handle_track_change(player);
		else if (needs_data(player))
			read_one(player, packet);
		else
			timed_wait(player, 10000);
	}

	pthread_mutex_unlock(&player->lock);

	av_packet_free(&packet);
	av_frame_free(&player->audio_frame);
	return NULL;
}

/* Software video */

static void *video_worker_main(void *opaque)
{
	HxFFmpegPlayer *player = (HxFFmpegPlayer *)opaque;
	AVFrame *frame = av_frame_alloc();
	int serial = -1;

	pthread_mutex_lock(&player->lock);

	while (!player->quit)
	{
		Packet packet;

		if (!queue_pop(player, &packet))
		{
			if (player->eof && serial == player->serial)
			{
				/* Drains the decoder once at the end */
				pthread_mutex_unlock(&player->lock);
				avcodec_send_packet(player->video_codec, NULL);
				pthread_mutex_lock(&player->lock);
				packet.packet = NULL;
				packet.serial = serial;
				packet.pts = 0;
			}
			else
			{
				timed_wait(player, 10000);
				continue;
			}
		}

		if (packet.serial != serial)
		{
			serial = packet.serial;
			pthread_mutex_unlock(&player->lock);
			avcodec_flush_buffers(player->video_codec);
			pthread_mutex_lock(&player->lock);
		}

		pthread_mutex_unlock(&player->lock);

		if (packet.packet)
		{
			/* The packet's own times, so the decoder's best_effort_timestamp lines up with them */
			packet.packet->pts = packet.pts;
			packet.packet->dts = AV_NOPTS_VALUE;
			packet.packet->time_base = AV_TIME_BASE_Q;
			avcodec_send_packet(player->video_codec, packet.packet);
			av_packet_free(&packet.packet);
		}

		while (avcodec_receive_frame(player->video_codec, frame) >= 0)
		{
			const int64_t pts = frame->best_effort_timestamp != AV_NOPTS_VALUE ? frame->best_effort_timestamp : 0;

			pthread_mutex_lock(&player->lock);

			int slot = -1;

			while (!player->quit && serial == player->serial)
			{
				for (int i = 0; i < FRAME_SLOTS && slot < 0; i++)
				{
					if (!player->slots[i].ready && i != player->shown_slot)
						slot = i;
				}

				if (slot >= 0)
					break;

				timed_wait(player, 5000);
			}

			const int drop = slot < 0 || pts < player->not_before;
			pthread_mutex_unlock(&player->lock);

			if (!drop)
			{
				FrameSlot *target = &player->slots[slot];
				player->scaler = sws_getCachedContext(player->scaler, frame->width, frame->height, (enum AVPixelFormat)frame->format,
					player->width, player->height, AV_PIX_FMT_RGBA, SWS_BILINEAR, NULL, NULL, NULL);

				if (player->scaler)
				{
					uint8_t *planes[4] = {target->pixels, NULL, NULL, NULL};
					int strides[4] = {player->width * 4, 0, 0, 0};
					sws_scale(player->scaler, (const uint8_t *const *)frame->data, frame->linesize, 0, frame->height, planes, strides);

					pthread_mutex_lock(&player->lock);
					target->pts = pts;
					target->serial = serial;
					target->ready = 1;
					pthread_mutex_unlock(&player->lock);
				}
			}

			av_frame_unref(frame);
		}

		pthread_mutex_lock(&player->lock);

		if (!packet.packet && player->eof)
		{
			/* Drained; waits for a seek or the end */
			while (!player->quit && player->eof && player->packet_count == 0 && serial == player->serial)
				timed_wait(player, 10000);
		}
	}

	pthread_mutex_unlock(&player->lock);
	av_frame_free(&frame);
	return NULL;
}

/* Main thread, with the lock held */
static int start_software_video(HxFFmpegPlayer *player)
{
	const AVCodecParameters *parameters = player->format->streams[player->video_stream]->codecpar;
	const AVCodec *codec = avcodec_find_decoder(parameters->codec_id);

	if (!codec)
		return AVERROR_DECODER_NOT_FOUND;

	player->video_codec = avcodec_alloc_context3(codec);

	if (!player->video_codec)
		return AVERROR(ENOMEM);

	int result = avcodec_parameters_to_context(player->video_codec, parameters);

	if (result < 0)
		return result;

	const int cpus = av_cpu_count();
	player->video_codec->thread_count = cpus > 4 ? 4 : (cpus > 1 ? cpus : 1);
	player->video_codec->thread_type = FF_THREAD_FRAME | FF_THREAD_SLICE;
	player->video_codec->pkt_timebase = AV_TIME_BASE_Q;

	if ((result = avcodec_open2(player->video_codec, codec, NULL)) < 0)
		return result;

	const int size = av_image_get_buffer_size(AV_PIX_FMT_RGBA, player->width, player->height, 1);

	for (int i = 0; i < FRAME_SLOTS; i++)
	{
		player->slots[i].pixels = (uint8_t *)av_malloc((size_t)size);
		player->slots[i].ready = 0;

		if (!player->slots[i].pixels)
			return AVERROR(ENOMEM);
	}

	player->shown_slot = -1;

	if (pthread_create(&player->video_worker, NULL, video_worker_main, player) != 0)
		return AVERROR(EAGAIN);

	player->video_worker_running = 1;
	return 0;
}

/* Lifetime */

static pthread_once_t log_once = PTHREAD_ONCE_INIT;

/* FFmpeg's warnings (protocol hints, skipped samples) are noise for a game; errors still reach the log */
static void init_log(void)
{
	av_log_set_level(AV_LOG_ERROR);
}

HxFFmpegPlayer *hxffmpeg_player_create(void)
{
	pthread_once(&log_once, init_log);

	HxFFmpegPlayer *player = (HxFFmpegPlayer *)av_mallocz(sizeof(HxFFmpegPlayer));

	if (!player)
		return NULL;

	pthread_mutex_init(&player->lock, NULL);
	pthread_cond_init(&player->cond, NULL);
	player->video_stream = -1;
	player->audio_track = -1;
	player->subtitle_track = -1;
	player->shown_slot = -1;
	player->length = -1;
	player->audio_fifo_pts = -1;
	player->rate = 1.0f;
	return player;
}

static void close_media(HxFFmpegPlayer *player)
{
	pthread_mutex_lock(&player->lock);
	player->quit = 1;
	pthread_cond_broadcast(&player->cond);
	pthread_mutex_unlock(&player->lock);

	if (player->video_worker_running)
	{
		pthread_join(player->video_worker, NULL);
		player->video_worker_running = 0;
	}

	if (player->worker_running)
	{
		pthread_join(player->worker, NULL);
		player->worker_running = 0;
	}

	if (player->web_configured)
	{
		web_video_dispose((uintptr_t)player);
		player->web_configured = 0;
	}

	avcodec_free_context(&player->video_codec);
	sws_freeContext(player->scaler);
	player->scaler = NULL;

	for (int i = 0; i < FRAME_SLOTS; i++)
	{
		av_freep(&player->slots[i].pixels);
		player->slots[i].ready = 0;
	}

	close_audio(player);
	close_subtitles(player);

	if (player->format)
	{
		AVIOContext *avio = player->avio;
		avformat_close_input(&player->format);

		if (avio)
		{
			av_freep(&avio->buffer);
			avio_context_free(&avio);
		}

		player->avio = NULL;
	}

	if (player->file)
	{
		fclose(player->file);
		player->file = NULL;
	}

	queue_clear(player);
	av_freep(&player->packets);
	player->packet_capacity = 0;

	if (player->audio_fifo)
	{
		av_audio_fifo_free(player->audio_fifo);
		player->audio_fifo = NULL;
	}

	clear_cues(player);
	av_freep(&player->cues);
	player->cue_capacity = 0;
	av_freep(&player->subtitle_shown);
	av_freep(&player->path);
	av_freep(&player->data);
	av_freep(&player->web_description);
	player->web_description_size = 0;
	player->web_codec[0] = '\0';

	player->source = SOURCE_NONE;
	player->size = 0;
	player->position = 0;
	player->quit = 0;
	player->seek_request = 0;
	player->track_request = 0;
	player->eof = 0;
	player->serial = 0;
	player->main_serial = 0;
	player->video_serial = 0;
	player->loop_offset = 0;
	player->last_end = 0;
	player->audio_stream_count = 0;
	player->subtitle_stream_count = 0;
	player->video_stream = -1;
	player->audio_track = -1;
	player->subtitle_track = -1;
	player->shown_slot = -1;
	player->state = STATE_IDLE;
	player->width = 0;
	player->height = 0;
	player->audio_rate = 0;
	player->audio_channels = 0;
	player->length = -1;
	player->seekable = 0;
	player->backend = HXFFMPEG_BACKEND_NONE;
	player->web_flushed = 0;
	player->want_play = 0;
	player->playing = 0;
	player->started = 0;
	player->ended = 0;
	player->not_before = 0;
	player->frame_changed = 0;
	player->audio_fifo_pts = -1;
}

void hxffmpeg_player_destroy(HxFFmpegPlayer *player)
{
	if (!player)
		return;

	close_media(player);
	pthread_cond_destroy(&player->cond);
	pthread_mutex_destroy(&player->lock);
	av_free(player);
}

/* Settings */

void hxffmpeg_player_set_repeat(HxFFmpegPlayer *player, int repeat)
{
	pthread_mutex_lock(&player->lock);
	player->repeat = repeat;
	player->repeats_left = repeat;
	pthread_mutex_unlock(&player->lock);
}

void hxffmpeg_player_set_audio_language(HxFFmpegPlayer *player, const char *language)
{
	av_strlcpy(player->audio_language, language ? language : "", sizeof(player->audio_language));
}

void hxffmpeg_player_set_subtitle_language(HxFFmpegPlayer *player, const char *language)
{
	av_strlcpy(player->subtitle_language, language ? language : "", sizeof(player->subtitle_language));
}

/* Sources */

static int start_worker(HxFFmpegPlayer *player)
{
	player->state = STATE_OPENING;
	player->repeats_left = player->repeat;
	push_event(player, HXFFMPEG_EVENT_OPENING);

	if (pthread_create(&player->worker, NULL, worker_main, player) != 0)
	{
		fail(player, "Can not start the player's thread", AVERROR(EAGAIN));
		return AVERROR(EAGAIN);
	}

	player->worker_running = 1;
	return 0;
}

int hxffmpeg_player_open_file(HxFFmpegPlayer *player, const char *path)
{
	close_media(player);

	if (!path || !path[0])
		return AVERROR(EINVAL);

	player->path = av_strdup(path);
	player->source = SOURCE_FILE;
	return start_worker(player);
}

int hxffmpeg_player_open_memory(HxFFmpegPlayer *player, const uint8_t *data, size_t size)
{
	close_media(player);

	if (!data || size == 0)
		return AVERROR(EINVAL);

	player->data = (uint8_t *)av_memdup(data, size);

	if (!player->data)
		return AVERROR(ENOMEM);

	player->size = size;
	player->source = SOURCE_MEMORY;
	return start_worker(player);
}

/* Clock, with the lock held */

static int64_t clock_now(HxFFmpegPlayer *player)
{
	if (!player->playing)
		return player->clock_media;

	return player->clock_media + (int64_t)((double)(av_gettime_relative() - player->clock_wall) * player->rate);
}

static void clock_set(HxFFmpegPlayer *player, int64_t media)
{
	player->clock_media = media;
	player->clock_wall = av_gettime_relative();
}

/* Seeks, with the lock held */
static void request_seek(HxFFmpegPlayer *player, int64_t target)
{
	player->seek_request = 1;
	player->seek_target = target;
	player->serial++;
	player->repeats_left = player->repeat;
	player->not_before = target;
	player->started = 0;
	player->ended = 0;
	queue_clear(player);

	if (player->audio_fifo)
		av_audio_fifo_reset(player->audio_fifo);

	player->audio_fifo_pts = -1;

	for (int i = 0; i < FRAME_SLOTS; i++)
		player->slots[i].ready = 0;

	player->shown_slot = -1;
	clock_set(player, target);
	pthread_cond_broadcast(&player->cond);
}

/* Playback */

void hxffmpeg_player_play(HxFFmpegPlayer *player)
{
	pthread_mutex_lock(&player->lock);

	if (player->ended && player->seekable)
		request_seek(player, 0);

	player->want_play = 1;
	pthread_mutex_unlock(&player->lock);
}

void hxffmpeg_player_pause(HxFFmpegPlayer *player)
{
	pthread_mutex_lock(&player->lock);

	if (player->want_play)
	{
		if (player->playing)
			clock_set(player, clock_now(player));

		player->playing = 0;
		player->want_play = 0;
		push_event(player, HXFFMPEG_EVENT_PAUSED);
	}

	pthread_mutex_unlock(&player->lock);
}

void hxffmpeg_player_resume(HxFFmpegPlayer *player)
{
	pthread_mutex_lock(&player->lock);

	if (!player->want_play && player->started && !player->ended)
	{
		player->want_play = 1;
		player->playing = 1;
		clock_set(player, player->clock_media);
		push_event(player, HXFFMPEG_EVENT_PLAYING);
	}

	pthread_mutex_unlock(&player->lock);
}

void hxffmpeg_player_stop(HxFFmpegPlayer *player)
{
	pthread_mutex_lock(&player->lock);

	if (player->state == STATE_READY)
	{
		player->want_play = 0;
		player->playing = 0;

		if (player->seekable)
			request_seek(player, 0);

		player->ended = 1;
		push_event(player, HXFFMPEG_EVENT_STOPPED);
	}

	pthread_mutex_unlock(&player->lock);
}

int hxffmpeg_player_is_playing(HxFFmpegPlayer *player)
{
	pthread_mutex_lock(&player->lock);
	const int playing = player->playing;
	pthread_mutex_unlock(&player->lock);
	return playing;
}

/* Time */

int64_t hxffmpeg_player_get_time(HxFFmpegPlayer *player)
{
	pthread_mutex_lock(&player->lock);
	int64_t time = clock_now(player) / 1000;

	/* After the last repeat the clock is past every loop; the time is then the end, not the start of another loop */
	if (player->length > 0 && player->repeat != 0)
		time = player->ended && time >= player->length ? player->length : time % player->length;

	pthread_mutex_unlock(&player->lock);
	return time < 0 ? 0 : time;
}

void hxffmpeg_player_set_time(HxFFmpegPlayer *player, int64_t time)
{
	pthread_mutex_lock(&player->lock);

	if (player->state == STATE_READY && player->seekable)
	{
		const int wanted = player->want_play;
		request_seek(player, time < 0 ? 0 : time * 1000);
		player->playing = 0;
		player->want_play = wanted;
	}

	pthread_mutex_unlock(&player->lock);
}

int64_t hxffmpeg_player_get_length(HxFFmpegPlayer *player)
{
	pthread_mutex_lock(&player->lock);
	const int64_t length = player->length;
	pthread_mutex_unlock(&player->lock);
	return length;
}

int hxffmpeg_player_is_seekable(HxFFmpegPlayer *player)
{
	pthread_mutex_lock(&player->lock);
	const int seekable = player->seekable;
	pthread_mutex_unlock(&player->lock);
	return seekable;
}

float hxffmpeg_player_get_rate(HxFFmpegPlayer *player)
{
	return player->rate;
}

void hxffmpeg_player_set_rate(HxFFmpegPlayer *player, float rate)
{
	if (rate <= 0.0f)
		return;

	pthread_mutex_lock(&player->lock);
	clock_set(player, clock_now(player));
	player->rate = rate;
	pthread_mutex_unlock(&player->lock);
}

/* Events and format */

int hxffmpeg_player_poll_event(HxFFmpegPlayer *player)
{
	pthread_mutex_lock(&player->lock);
	int event = HXFFMPEG_EVENT_NONE;

	if (player->event_count > 0)
	{
		event = player->events[player->event_head];
		player->event_head = (player->event_head + 1) % EVENT_QUEUE_SIZE;
		player->event_count--;
	}

	pthread_mutex_unlock(&player->lock);
	return event;
}

int hxffmpeg_player_get_error(HxFFmpegPlayer *player, char *buffer, int size)
{
	pthread_mutex_lock(&player->lock);
	const int length = player->error[0] ? copy_string(player->error, buffer, size) : -1;
	pthread_mutex_unlock(&player->lock);
	return length;
}

int hxffmpeg_player_get_video_width(HxFFmpegPlayer *player)
{
	return player->width;
}

int hxffmpeg_player_get_video_height(HxFFmpegPlayer *player)
{
	return player->height;
}

int hxffmpeg_player_get_audio_rate(HxFFmpegPlayer *player)
{
	return player->audio_rate;
}

int hxffmpeg_player_get_audio_channels(HxFFmpegPlayer *player)
{
	return player->audio_channels;
}

int hxffmpeg_player_get_video_backend(HxFFmpegPlayer *player)
{
	return player->backend;
}

/* Tracks */

int hxffmpeg_player_get_audio_track_count(HxFFmpegPlayer *player)
{
	return player->audio_stream_count;
}

int hxffmpeg_player_get_audio_track(HxFFmpegPlayer *player)
{
	return player->audio_track;
}

void hxffmpeg_player_set_audio_track(HxFFmpegPlayer *player, int track)
{
	pthread_mutex_lock(&player->lock);

	if (player->state == STATE_READY && track >= -1 && track < player->audio_stream_count && track != player->audio_track)
	{
		player->audio_track = track;
		player->track_request = 1;

		if (player->audio_fifo)
			av_audio_fifo_reset(player->audio_fifo);

		player->audio_fifo_pts = -1;
		pthread_cond_broadcast(&player->cond);
	}

	pthread_mutex_unlock(&player->lock);
}

int hxffmpeg_player_get_subtitle_track_count(HxFFmpegPlayer *player)
{
	return player->subtitle_stream_count;
}

int hxffmpeg_player_get_subtitle_track(HxFFmpegPlayer *player)
{
	return player->subtitle_track;
}

void hxffmpeg_player_set_subtitle_track(HxFFmpegPlayer *player, int track)
{
	pthread_mutex_lock(&player->lock);

	if (player->state == STATE_READY && track >= -1 && track < player->subtitle_stream_count && track != player->subtitle_track)
	{
		player->subtitle_track = track;
		player->track_request = 1;
		pthread_cond_broadcast(&player->cond);
	}

	pthread_mutex_unlock(&player->lock);
}

int hxffmpeg_player_get_track_name(HxFFmpegPlayer *player, int kind, int track, char *buffer, int size)
{
	pthread_mutex_lock(&player->lock);

	const int *streams = kind == 0 ? player->audio_streams : player->subtitle_streams;
	const int count = kind == 0 ? player->audio_stream_count : player->subtitle_stream_count;
	int length = -1;

	if (player->format && track >= 0 && track < count)
	{
		AVStream *stream = player->format->streams[streams[track]];
		const AVDictionaryEntry *entry = av_dict_get(stream->metadata, "title", NULL, 0);

		if (!entry)
			entry = av_dict_get(stream->metadata, "language", NULL, 0);

		if (entry)
			length = copy_string(entry->value, buffer, size);
	}

	pthread_mutex_unlock(&player->lock);
	return length;
}

int hxffmpeg_player_get_subtitle(HxFFmpegPlayer *player, char *buffer, int size)
{
	pthread_mutex_lock(&player->lock);
	const int length = copy_string(player->subtitle_shown, buffer, size);
	pthread_mutex_unlock(&player->lock);
	return length;
}

/* Main thread */

static void update_subtitle(HxFFmpegPlayer *player, int64_t clock)
{
	const char *text = NULL;

	for (int i = 0; i < player->cue_count; i++)
	{
		if (player->cues[i].start <= clock && clock < player->cues[i].end)
			text = player->cues[i].text;
	}

	const char *shown = player->subtitle_shown;

	if ((text == NULL) != (shown == NULL) || (text && strcmp(text, shown) != 0))
	{
		av_freep(&player->subtitle_shown);

		if (text)
			player->subtitle_shown = av_strdup(text);

		push_event(player, HXFFMPEG_EVENT_SUBTITLE_CHANGED);
	}

	/* Cues that ended a while ago are not needed any more */
	int kept = 0;

	for (int i = 0; i < player->cue_count; i++)
	{
		if (player->cues[i].end + 1000000 < clock)
			av_free(player->cues[i].text);
		else
			player->cues[kept++] = player->cues[i];
	}

	player->cue_count = kept;
}

static void choose_backend(HxFFmpegPlayer *player)
{
	const uintptr_t key = (uintptr_t)player;

	if (!player->web_configured && player->web_codec[0] && web_video_available())
	{
		web_video_configure(key, player->web_codec, player->web_description, player->web_description_size, player->width, player->height);
		player->web_configured = 1;
	}

	if (player->web_configured)
	{
		switch (web_video_state(key))
		{
			case WEB_VIDEO_PENDING:
				return;
			case WEB_VIDEO_HARDWARE:
				player->backend = HXFFMPEG_BACKEND_WEBCODECS_HARDWARE;
				return;
			case WEB_VIDEO_SOFTWARE:
				player->backend = HXFFMPEG_BACKEND_WEBCODECS;
				return;
			default:
				web_video_dispose(key);
				player->web_configured = 0;
				break;
		}
	}

	const int result = start_software_video(player);

	if (result < 0)
		fail(player, "Can not decode the video", result);
	else
		player->backend = HXFFMPEG_BACKEND_SOFTWARE;
}

static int feed_web(HxFFmpegPlayer *player)
{
	const uintptr_t key = (uintptr_t)player;
	int fed = 0;

	if (player->main_serial != player->serial)
	{
		web_video_reset(key);
		player->main_serial = player->serial;
		player->web_flushed = 0;
	}

	while (web_video_pending(key) < WEB_PENDING_MAX)
	{
		Packet packet;

		if (!queue_pop(player, &packet))
			break;

		if (packet.serial == player->serial)
		{
			web_video_decode(key, packet.packet->data, packet.packet->size, (double)packet.pts, (packet.packet->flags & AV_PKT_FLAG_KEY) != 0);
			fed = 1;
		}

		av_packet_free(&packet.packet);
	}

	/* At the end the decoder is asked for the frames it still holds back, once */
	if (player->eof && player->packet_count == 0 && !player->web_flushed)
	{
		web_video_flush(key);
		player->web_flushed = 1;
	}

	return fed;
}

/* The earliest frame ready to show in the software path, or -1 */
static int first_slot(HxFFmpegPlayer *player)
{
	int best = -1;

	for (int i = 0; i < FRAME_SLOTS; i++)
	{
		if (player->slots[i].ready && player->slots[i].serial == player->serial && (best < 0 || player->slots[i].pts < player->slots[best].pts))
			best = i;
	}

	return best;
}

static int select_slot(HxFFmpegPlayer *player, int64_t clock)
{
	int best = -1;

	for (int i = 0; i < FRAME_SLOTS; i++)
	{
		FrameSlot *slot = &player->slots[i];

		if (!slot->ready)
			continue;

		if (slot->serial != player->serial)
		{
			slot->ready = 0;
			continue;
		}

		if (slot->pts <= clock && (best < 0 || slot->pts > player->slots[best].pts))
			best = i;
	}

	if (best < 0 || best == player->shown_slot)
		return 0;

	/* Frames before the one to show are not needed any more */
	for (int i = 0; i < FRAME_SLOTS; i++)
	{
		if (i != best && player->slots[i].ready && player->slots[i].pts < player->slots[best].pts)
			player->slots[i].ready = 0;
	}

	if (player->shown_slot >= 0 && player->shown_slot != best)
		player->slots[player->shown_slot].ready = 0;

	player->shown_slot = best;
	pthread_cond_broadcast(&player->cond);
	return 1;
}

int hxffmpeg_player_update(HxFFmpegPlayer *player)
{
	const uintptr_t key = (uintptr_t)player;

	pthread_mutex_lock(&player->lock);

	if (player->state != STATE_READY)
	{
		pthread_mutex_unlock(&player->lock);
		return 0;
	}

	if (player->video_stream >= 0 && player->backend == HXFFMPEG_BACKEND_NONE)
		choose_backend(player);

	const int web = player->backend == HXFFMPEG_BACKEND_WEBCODECS_HARDWARE || player->backend == HXFFMPEG_BACKEND_WEBCODECS;

	if (web)
		feed_web(player);

	/* Starts the clock at the first frame, once asked to play */
	if (player->want_play && !player->started)
	{
		int64_t first = -1;

		if (player->video_stream < 0)
			first = player->audio_fifo_pts;
		else if (web)
		{
			const double timestamp = web_video_first_timestamp(key);

			if (timestamp >= 0 && timestamp >= (double)player->not_before - 1000)
				first = (int64_t)timestamp;
		}
		else if (player->backend == HXFFMPEG_BACKEND_SOFTWARE)
		{
			const int slot = first_slot(player);

			if (slot >= 0)
				first = player->slots[slot].pts;
		}

		if (first >= 0 || (player->eof && player->packet_count == 0))
		{
			clock_set(player, first > player->not_before ? first : player->not_before);
			player->started = 1;
			player->playing = 1;
			push_event(player, HXFFMPEG_EVENT_PLAYING);
		}
	}

	int changed = 0;
	const int64_t clock = clock_now(player);

	if (player->started)
	{
		if (web)
			changed = web_video_select(key, (double)clock, (double)player->not_before);
		else if (player->backend == HXFFMPEG_BACKEND_SOFTWARE)
			changed = select_slot(player, clock);

		update_subtitle(player, clock);
	}

	/* The end: nothing left to read, decode or show */
	if (player->playing && player->eof && player->packet_count == 0 && !player->ended)
	{
		int done = 1;

		if (player->video_stream >= 0)
		{
			if (web)
				done = web_video_pending(key) == 0;
			else if (player->backend == HXFFMPEG_BACKEND_SOFTWARE)
			{
				for (int i = 0; i < FRAME_SLOTS; i++)
				{
					if (player->slots[i].ready && i != player->shown_slot)
						done = 0;
				}
			}

			if (player->last_end > 0 && clock < player->last_end - 50000)
				done = 0;
		}

		if (player->audio_fifo && av_audio_fifo_size(player->audio_fifo) > 0)
			done = 0;

		if (done)
		{
			player->playing = 0;
			player->want_play = 0;
			player->ended = 1;
			player->clock_media = clock;
			push_event(player, HXFFMPEG_EVENT_END_REACHED);
		}
	}

	if (changed)
		player->frame_changed = 1;

	pthread_mutex_unlock(&player->lock);
	return changed;
}

int hxffmpeg_player_upload(HxFFmpegPlayer *player, int renderer, double texture)
{
	pthread_mutex_lock(&player->lock);
	const int backend = player->backend;
	const int changed = player->frame_changed;
	pthread_mutex_unlock(&player->lock);

	if (backend == HXFFMPEG_BACKEND_SOFTWARE)
		return -1;

	if (!changed)
		return 0;

	const int result = web_video_upload((uintptr_t)player, renderer, texture, player->width, player->height);

	if (result > 0)
	{
		pthread_mutex_lock(&player->lock);
		player->frame_changed = 0;
		pthread_mutex_unlock(&player->lock);
	}

	return result;
}

const uint8_t *hxffmpeg_player_get_frame_pixels(HxFFmpegPlayer *player)
{
	pthread_mutex_lock(&player->lock);
	const uint8_t *pixels = player->backend == HXFFMPEG_BACKEND_SOFTWARE && player->shown_slot >= 0 ? player->slots[player->shown_slot].pixels : NULL;
	player->frame_changed = 0;
	pthread_mutex_unlock(&player->lock);
	return pixels;
}

int hxffmpeg_player_read_audio(HxFFmpegPlayer *player, int16_t *out, int max_frames)
{
	pthread_mutex_lock(&player->lock);

	if (!player->playing || !player->audio_fifo || player->audio_rate <= 0 || player->audio_fifo_pts < 0)
	{
		pthread_mutex_unlock(&player->lock);
		return 0;
	}

	const int64_t clock = clock_now(player);
	const int rate = player->audio_rate;

	/* Audio that should have played a while ago is dropped */
	if (player->audio_fifo_pts < clock - AUDIO_LATE_US)
	{
		const int64_t late = (clock - player->audio_fifo_pts) * rate / 1000000;
		const int size = av_audio_fifo_size(player->audio_fifo);
		const int drop = late < size ? (int)late : size;
		av_audio_fifo_drain(player->audio_fifo, drop);
		player->audio_fifo_pts += (int64_t)drop * 1000000 / rate;
	}

	/* Up to the clock plus the output's lead; nothing yet when the fifo starts in the future */
	const int64_t until = clock + AUDIO_LEAD_US;
	int frames = 0;

	if (player->audio_fifo_pts < until)
	{
		const int64_t wanted = (until - player->audio_fifo_pts) * rate / 1000000;
		const int size = av_audio_fifo_size(player->audio_fifo);
		frames = (int)(wanted < size ? wanted : size);

		if (frames > max_frames)
			frames = max_frames;

		if (frames > 0)
		{
			void *planes[1] = {out};
			frames = av_audio_fifo_read(player->audio_fifo, planes, frames);
			player->audio_fifo_pts += (int64_t)frames * 1000000 / rate;
		}
	}

	if (av_audio_fifo_size(player->audio_fifo) == 0)
		player->audio_fifo_pts = -1;

	pthread_cond_broadcast(&player->cond);
	pthread_mutex_unlock(&player->lock);
	return frames > 0 ? frames : 0;
}
