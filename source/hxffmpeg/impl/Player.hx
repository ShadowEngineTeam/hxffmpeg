package hxffmpeg.impl;

#if !cpp
#error 'hxffmpeg supports only C++ target platforms.'
#end

import haxe.Int64;
import haxe.io.Bytes;

/**
 * A media player. FFmpeg reads and demuxes the media on a thread of the player's own; the video is decoded by the
 * browser's decoder (WebCodecs) where it can, on the GPU where the device allows, else by FFmpeg on another thread.
 *
 * `update`, `upload`, `copyFrame` and `readAudio` must be called once a frame from the thread that renders: on the
 * web, WebCodecs and the GPU device live there.
 */
#if (dce == "no")
@:buildXml('<include name="${haxelib:hxffmpeg}/project/Link.xml" />')
#else
// Haxe's dead code elimination reaches the native code too: the linker drops what nothing reaches
@:buildXml('<set name="HXFFMPEG_DCE" value="1" /><include name="${haxelib:hxffmpeg}/project/Link.xml" />')
#end
@:headerCode('struct HxFFmpegPlayer;')
@:cppFileCode("
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#ifdef _WIN32
// 64-bit file offsets under MSVC's names
#define fseeko _fseeki64
#define ftello _ftelli64
#ifndef WIN32_LEAN_AND_MEAN
#define WIN32_LEAN_AND_MEAN
#endif
#ifndef NOMINMAX
#define NOMINMAX
#endif
#include <windows.h>
#include <process.h>
#include <errno.h>

/* The few pthread calls the player makes, on Windows' own locks, condition variables and threads */
typedef SRWLOCK hxffmpeg_mutex;
typedef CONDITION_VARIABLE hxffmpeg_cond;
typedef INIT_ONCE hxffmpeg_once_flag;
typedef HANDLE hxffmpeg_thread;

struct HxFFmpegThreadStart
{
	void *(*start)(void *);
	void *arg;
};

static unsigned __stdcall hxffmpeg_thread_main(void *opaque)
{
	const HxFFmpegThreadStart start = *(HxFFmpegThreadStart *)opaque;
	free(opaque);
	start.start(start.arg);
	return 0;
}

static int hxffmpeg_thread_create(hxffmpeg_thread *thread, const void *attributes, void *(*start)(void *), void *arg)
{
	(void)attributes;
	HxFFmpegThreadStart *data = (HxFFmpegThreadStart *)malloc(sizeof(HxFFmpegThreadStart));
	if (!data)
		return ENOMEM;
	data->start = start;
	data->arg = arg;
	*thread = (HANDLE)_beginthreadex(NULL, 0, hxffmpeg_thread_main, data, 0, NULL);
	if (!*thread)
	{
		free(data);
		return EAGAIN;
	}
	return 0;
}

static int hxffmpeg_thread_join(hxffmpeg_thread thread, void **result)
{
	(void)result;
	WaitForSingleObject(thread, INFINITE);
	CloseHandle(thread);
	return 0;
}

static int hxffmpeg_mutex_init(hxffmpeg_mutex *mutex, const void *attributes)
{
	(void)attributes;
	InitializeSRWLock(mutex);
	return 0;
}

static int hxffmpeg_mutex_destroy(hxffmpeg_mutex *mutex)
{
	(void)mutex;
	return 0;
}

static int hxffmpeg_mutex_lock(hxffmpeg_mutex *mutex)
{
	AcquireSRWLockExclusive(mutex);
	return 0;
}

static int hxffmpeg_mutex_unlock(hxffmpeg_mutex *mutex)
{
	ReleaseSRWLockExclusive(mutex);
	return 0;
}

static int hxffmpeg_cond_init(hxffmpeg_cond *cond, const void *attributes)
{
	(void)attributes;
	InitializeConditionVariable(cond);
	return 0;
}

static int hxffmpeg_cond_destroy(hxffmpeg_cond *cond)
{
	(void)cond;
	return 0;
}

static int hxffmpeg_cond_broadcast(hxffmpeg_cond *cond)
{
	WakeAllConditionVariable(cond);
	return 0;
}

static BOOL CALLBACK hxffmpeg_once_main(PINIT_ONCE once, PVOID routine, PVOID *context)
{
	(void)once;
	(void)context;
	((void (*)(void))routine)();
	return TRUE;
}

static int hxffmpeg_once(hxffmpeg_once_flag *once, void (*routine)(void))
{
	InitOnceExecuteOnce(once, hxffmpeg_once_main, (PVOID)routine, NULL);
	return 0;
}

#define pthread_mutex_t hxffmpeg_mutex
#define pthread_cond_t hxffmpeg_cond
#define pthread_once_t hxffmpeg_once_flag
#define pthread_t hxffmpeg_thread
#define PTHREAD_ONCE_INIT INIT_ONCE_STATIC_INIT
#define pthread_create hxffmpeg_thread_create
#define pthread_join hxffmpeg_thread_join
#define pthread_mutex_init hxffmpeg_mutex_init
#define pthread_mutex_destroy hxffmpeg_mutex_destroy
#define pthread_mutex_lock hxffmpeg_mutex_lock
#define pthread_mutex_unlock hxffmpeg_mutex_unlock
#define pthread_cond_init hxffmpeg_cond_init
#define pthread_cond_destroy hxffmpeg_cond_destroy
#define pthread_cond_broadcast hxffmpeg_cond_broadcast
#define pthread_once hxffmpeg_once
#else
#include <pthread.h>
#include <time.h>
#endif

#ifdef _WIN32
#include <d3d11_4.h>
#include <d3d12.h>
#include <d3d9.h>
#include <dxgi.h>
#elif defined(__linux__) && !defined(__ANDROID__)
#include <dlfcn.h>
#include <unistd.h>
#elif defined(__ANDROID__)
#include <dlfcn.h>
#include <unistd.h>
#include <android/hardware_buffer.h>
#include <media/NdkImageReader.h>
#elif defined(__APPLE__)
#include <TargetConditionals.h>
#include <dlfcn.h>
#include <CoreVideo/CoreVideo.h>
#if TARGET_OS_IPHONE
#include <objc/message.h>
#include <objc/runtime.h>
#endif
#endif

extern \"C\"
{
#include <libavcodec/avcodec.h>
#include <libavformat/avformat.h>
#include <libavutil/audio_fifo.h>
#include <libavutil/avstring.h>
#include <libavutil/cpu.h>
#include <libavutil/hwcontext.h>
#include <libavutil/imgutils.h>
#include <libavutil/pixdesc.h>
#include <libavutil/time.h>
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

#if defined(_WIN32) || (defined(__linux__) && !defined(__ANDROID__))
#include <ffnvcodec/dynlink_loader.h>
#include <libavutil/hwcontext_cuda.h>
#endif
#ifdef _WIN32
#include <libavutil/hwcontext_d3d11va.h>
#include <libavutil/hwcontext_d3d12va.h>
#include <libavutil/hwcontext_dxva2.h>
#include <libavutil/hwcontext_vaapi.h>
#include <va/va_win32.h>
#elif defined(__linux__) && !defined(__ANDROID__)
#include <libavutil/hwcontext_drm.h>
#include <libavutil/hwcontext_vdpau.h>
#elif defined(__ANDROID__)
#include <libavcodec/mediacodec.h>
#include <libavutil/hwcontext_mediacodec.h>
#endif

#include <hxffmpeg_rename.h>
#include <ass.h>
}

#ifndef HXFFMPEG_LIBASS
/* Built without subtitles: libass is not linked, and no stream is taken as subtitles */
#undef ass_library_init
#undef ass_library_done
#undef ass_set_message_cb
#undef ass_set_extract_fonts
#undef ass_add_font
#undef ass_renderer_init
#undef ass_renderer_done
#undef ass_set_fonts
#undef ass_new_track
#undef ass_free_track
#undef ass_process_codec_private
#undef ass_process_chunk
#undef ass_flush_events
#undef ass_set_frame_size
#undef ass_set_storage_size
#undef ass_render_frame
#define ass_library_init() ((ASS_Library *)NULL)
#define ass_library_done(library) ((void)0)
#define ass_set_message_cb(library, callback, data) ((void)0)
#define ass_set_extract_fonts(library, extract) ((void)0)
#define ass_add_font(library, name, data, size) ((void)0)
#define ass_renderer_init(library) ((ASS_Renderer *)NULL)
#define ass_renderer_done(renderer) ((void)0)
#define ass_set_fonts(renderer, font, family, provider, config, update) ((void)0)
#define ass_new_track(library) ((ASS_Track *)NULL)
#define ass_free_track(track) ((void)0)
#define ass_process_codec_private(track, data, size) ((void)0)
#define ass_process_chunk(track, data, size, start, duration) ((void)0)
#define ass_flush_events(track) ((void)0)
#define ass_set_frame_size(renderer, width, height) ((void)0)
#define ass_set_storage_size(renderer, width, height) ((void)0)
#define ass_render_frame(renderer, track, now, changed) ((ASS_Image *)NULL)
#endif

#ifdef __EMSCRIPTEN__
#include <emscripten.h>
#include <emscripten/fetch.h>
#endif

/* Events, as hxffmpeg_player_poll_event returns them; see hxffmpeg.impl.PlayerEvent */
#define HXFFMPEG_EVENT_NONE 0
#define HXFFMPEG_EVENT_OPENING 1
#define HXFFMPEG_EVENT_VIDEO_FORMAT 2
#define HXFFMPEG_EVENT_AUDIO_FORMAT 3
#define HXFFMPEG_EVENT_PLAYING 4
#define HXFFMPEG_EVENT_PAUSED 5
#define HXFFMPEG_EVENT_STOPPED 6
#define HXFFMPEG_EVENT_END_REACHED 7
#define HXFFMPEG_EVENT_ERROR 8
#define HXFFMPEG_EVENT_LENGTH_CHANGED 9
#define HXFFMPEG_EVENT_SUBTITLE_CHANGED 10

/* Where the video is decoded; see hxffmpeg.impl.VideoBackend */
#define HXFFMPEG_BACKEND_NONE 0
#define HXFFMPEG_BACKEND_WEBCODECS_HARDWARE 1
#define HXFFMPEG_BACKEND_WEBCODECS 2
#define HXFFMPEG_BACKEND_SOFTWARE 3
#define HXFFMPEG_BACKEND_HARDWARE 4
#define HXFFMPEG_BACKEND_GPU 5

/* WebCodecs, in hxffmpeg.impl.Web: decoders for the player keyed by its address, on the main thread */
#define WEB_VIDEO_PENDING 0
#define WEB_VIDEO_HARDWARE 1
#define WEB_VIDEO_SOFTWARE 2
#define WEB_VIDEO_UNSUPPORTED 3
#define WEB_VIDEO_ERROR 4

extern \"C\"
{
int web_video_available(void);
void web_video_configure(uintptr_t key, const char *codec, const uint8_t *description, int description_size, int width, int height);
int web_video_state(uintptr_t key);
int web_video_pending(uintptr_t key);
void web_video_decode(uintptr_t key, const uint8_t *data, int size, double timestamp, int keyframe);
void web_video_reset(uintptr_t key);
void web_video_flush(uintptr_t key);
double web_video_first_timestamp(uintptr_t key, double not_before);
int web_video_select(uintptr_t key, double clock, double not_before);
int web_video_has_frame(uintptr_t key);
int web_video_read(uintptr_t key, uint8_t *out, int width, int height);
int web_video_upload(uintptr_t key, int renderer, double texture, int width, int height);
void web_video_dispose(uintptr_t key);
int web_audio_available(void);
void web_audio_configure(uintptr_t key, const char *codec, const uint8_t *description, int description_size, int rate, int channels);
int web_audio_state(uintptr_t key);
int web_audio_pending(uintptr_t key);
void web_audio_decode(uintptr_t key, const uint8_t *data, int size, double timestamp);
void web_audio_reset(uintptr_t key);
void web_audio_flush(uintptr_t key);
int web_audio_peek(uintptr_t key, int *frames, int *channels, int *rate, double *timestamp);
void web_audio_take(uintptr_t key, float *out);
void web_audio_dispose(uintptr_t key);
}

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
/* Audio chunks WebCodecs may hold at once */
#define WEB_AUDIO_PENDING_MAX 16

/* Decoded frames the software path keeps ready, the one on screen included */
#define FRAME_SLOTS 4

#define EVENT_QUEUE_SIZE 64
#define MAX_TRACKS 32
#define AVIO_BUFFER_SIZE 65536
/* Bytes fetched by one ranged request when streaming a URL */
#define URL_BLOCK_SIZE (1 << 20)

enum
{
	STATE_IDLE,
	STATE_OPENING,
	STATE_READY,
	STATE_ERROR
};

/* Who decodes the audio */
enum
{
	/* WebCodecs is being asked; packets wait in the audio queue */
	AUDIO_MODE_PENDING,
	/* WebCodecs on the main thread */
	AUDIO_MODE_WEB,
	/* FFmpeg in the worker */
	AUDIO_MODE_SOFTWARE
};

enum
{
	SOURCE_NONE,
	SOURCE_FILE,
	SOURCE_MEMORY,
	SOURCE_URL,
	/* A capture device, through libavdevice */
	SOURCE_DEVICE
};

typedef struct Packet
{
	AVPacket *packet;
	int serial;
	/* In microseconds, with the loop offset added */
	int64_t pts;
	int64_t duration;
	/* The loop offset in pts */
	int64_t offset;
} Packet;

typedef struct PacketQueue
{
	Packet *items;
	int capacity;
	int head;
	int count;
	/* Microseconds of media queued */
	int64_t duration;
} PacketQueue;

typedef struct FrameSlot
{
	uint8_t *pixels;
	int64_t pts;
	int serial;
	/* 0 free, 1 decoded */
	int ready;
	/* FRAME_* */
	int layout;
	/* The decoder's own frame, kept on the GPU, for FRAME_HARDWARE */
	AVFrame *hw;
} FrameSlot;

/* RGBA, or NV12 with its matrix and range for the GPU to convert */
#define FRAME_RGBA 1
#define FRAME_NV12 2
#define FRAME_BT709 4
#define FRAME_BT2020 8
#define FRAME_FULL_RANGE 16
#define FRAME_HARDWARE 32
/* The chroma plane's U and V are its red and green, not luminance and alpha */
#define FRAME_CHROMA_RG 64
/* The planes are rectangle textures, sampled in pixels */
#define FRAME_RECT 128
/* One external texture (GL_TEXTURE_EXTERNAL_OES) the GL samples as RGB */
#define FRAME_EXTERNAL 256

typedef struct Cue
{
	int64_t start;
	int64_t end;
	char *text;
} Cue;

/* A PGS, DVD or DVB picture, RGBA, placed on a reference_width x reference_height canvas */
typedef struct Bitmap
{
	int64_t start;
	int64_t end;
	int x, y, w, h;
	int reference_width, reference_height;
	uint8_t *rgba;
} Bitmap;

struct HxFFmpegPlayer
{
	pthread_mutex_t lock;
	pthread_cond_t cond;

	/* A WebCodecs frame read back for when the GPU could not take it */
	uint8_t *web_pixels;
	int web_pixels_size;

	/* Settings */
	int repeat;
	char audio_language[64];
	char subtitle_language[64];
	/* Filtergraphs, in FFmpeg's -vf and -af syntax */
	char video_filter[1024];
	char audio_filter[1024];
	/* The device filters get when the decoder has none, as in FFmpeg's -filter_hw_device: a type, then :device */
	char filter_device[256];
	/* The capture device's options, key=value pairs split by : */
	char device_options[1024];

	/* Source, owned by the worker once it runs */
	int source;
	const AVInputFormat *device;
	char *path;
	uint8_t *data;
	size_t size;
	size_t position;
	FILE *file;
	/* Opened by FFmpeg's own protocols (native URLs), so closed by FFmpeg too */
	int avio_opened;
	/* URL: the block fetched last, and the whole size, -1 when the server does not say */
	uint8_t *url_block;
	int64_t url_block_start;
	int url_block_size;
	int64_t url_size;
	int64_t url_position;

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
	int planar;
	int zero_copy;
	/* Main thread: what draws hardware frames into the renderer's textures, and the colours of the last one */
	void *interop;
	/* A path's state beside it (CUDA, VDPAU, DXVA2, D3D12), and how it is freed */
	void *aux_interop;
	void (*aux_free)(void *);
	int hardware_layout;
	/* Android: the AImageReader the system's decoder draws into, and whether the open decoder does */
	void *reader;
	int video_surface;

	AVCodecContext *audio_codec;
	SwrContext *resampler;
	AVAudioFifo *audio_fifo;
	/* Microseconds of the fifo's first sample, -1 when empty */
	int64_t audio_fifo_pts;
	AVFrame *audio_frame;
	int audio_mode;
	/* Audio packets while WebCodecs decodes or is being asked */
	PacketQueue audio_queue;
	/* Bumped by every open_audio, so the main thread sets WebCodecs up again */
	int audio_config;
	char web_audio_codec[32];
	uint8_t *web_audio_description;
	int web_audio_description_size;
	int web_audio_rate;
	int web_audio_channels;

	AVCodecContext *subtitle_codec;
	/* libass: the library and renderer live with the media, the track with the subtitle stream. ass_lock guards them
	   between the worker, which adds events, and the main thread, which renders */
	pthread_mutex_t ass_lock;
	char subtitle_font[1024];
	ASS_Library *ass_library;
	ASS_Renderer *ass_renderer;
	ASS_Track *ass_track;
	/* Main thread: what libass rendered last, valid until it renders again */
	ASS_Image *ass_images;
	int ass_width;
	int ass_height;
	Cue *cues;
	int cue_count;
	int cue_capacity;
	char *subtitle_shown;
	/* Under ass_lock: added by the worker, shown and dropped by the main thread */
	Bitmap *bitmaps;
	int bitmap_count;
	int bitmap_capacity;
	int subtitle_bitmap;
	uint64_t bitmap_signature;
	int64_t bitmap_clock;
	int bitmaps_shown;

	/* Video packets, for WebCodecs or the software decoder */
	PacketQueue video_queue;

	/* Software video */
	pthread_t video_worker;
	int video_worker_running;
	AVCodecContext *video_codec;
	struct SwsContext *scaler;
	FrameSlot slots[FRAME_SLOTS];
	int shown_slot;
	enum AVPixelFormat hardware_format;
	int hardware_frames;
	int video_stage;
	int video_serial;
#ifdef HXFFMPEG_FILTERS
	/* The video graph and the frames it was set up for; cpu_filter when it only takes frames in memory */
	AVFilterGraph *video_graph;
	AVFilterContext *video_source;
	AVFilterContext *video_sink;
	int video_graph_width;
	int video_graph_height;
	int video_graph_format;
	int cpu_filter;
	int video_filter_failed;
	AVFrame *filtered;
	AVBufferRef *filter_device_ref;
	AVFilterGraph *audio_graph;
	AVFilterContext *audio_source;
	AVFilterContext *audio_sink;
	int audio_graph_rate;
	int audio_graph_format;
	AVChannelLayout audio_graph_layout;
	AVFrame *audio_filtered;
#endif

	/* Video for bgfx's decoder, which decodes into the texture itself: set by the worker, then used on the main thread */
	int gpu_codec;
	/* Bytes of each NAL unit's size before it, 0 when the stream has start codes already */
	int gpu_nal_length;
	uint8_t *gpu_params;
	int gpu_params_size;
	int gpu_wanted;
	int gpu_state;
	int gpu_reset;
	int gpu_serial;
	int64_t gpu_first;
	int64_t gpu_last;
	int gpu_submitted;
	int64_t gpu_tick_clock;
	int gpu_tick_submitted;
	uint8_t *gpu_bits;
	int gpu_bits_size;
	int gpu_bits_capacity;
	struct GpuAu *gpu_aus;
	int gpu_au_count;
	int gpu_au_capacity;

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
	int web_audio_configured;
	int web_audio_flushed;
	int audio_main_config;
	int audio_main_serial;
	SwrContext *web_resampler;
	int web_resampler_rate;
	int web_resampler_channels;
	float *web_audio_buffer;
	int web_audio_buffer_frames;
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
		snprintf(player->error, sizeof(player->error), \"%s: %s\", message, reason);
	}
	else
		av_strlcpy(player->error, message, sizeof(player->error));

	player->state = STATE_ERROR;
	push_event(player, HXFFMPEG_EVENT_ERROR);
}

static void timed_wait(HxFFmpegPlayer *player, int64_t microseconds)
{
#ifdef _WIN32
	SleepConditionVariableSRW(&player->cond, &player->lock, (DWORD)((microseconds + 999) / 1000), 0);
#else
	struct timespec until;
	clock_gettime(CLOCK_REALTIME, &until);
	until.tv_nsec += (long)((microseconds % 1000000) * 1000);
	until.tv_sec += (time_t)(microseconds / 1000000) + until.tv_nsec / 1000000000;
	until.tv_nsec %= 1000000000;
	pthread_cond_timedwait(&player->cond, &player->lock, &until);
#endif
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

	if (fseeko(player->file, offset, whence & ~AVSEEK_FORCE) != 0)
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

/* URLs, read in ranged blocks by the worker; Emscripten's fetch may block there, off the main thread */

#ifdef __EMSCRIPTEN__
/* Content-Range's total, or -1 */
static int64_t url_total(emscripten_fetch_t *fetch)
{
	const size_t length = emscripten_fetch_get_response_headers_length(fetch);

	if (length == 0)
		return -1;

	char *headers = (char *)av_malloc(length + 1);

	if (!headers)
		return -1;

	emscripten_fetch_get_response_headers(fetch, headers, length + 1);
	int64_t total = -1;
	const char *range = av_stristr(headers, \"content-range:\");

	if (range)
	{
		const char *slash = strchr(range, '/');

		if (slash && slash[1] != '*')
			total = strtoll(slash + 1, NULL, 10);
	}

	av_free(headers);
	return total;
}

static emscripten_fetch_t *url_get(const char *url, int64_t from, int64_t to)
{
	emscripten_fetch_attr_t attributes;
	emscripten_fetch_attr_init(&attributes);
	strcpy(attributes.requestMethod, \"GET\");
	attributes.attributes = EMSCRIPTEN_FETCH_LOAD_TO_MEMORY | EMSCRIPTEN_FETCH_SYNCHRONOUS;

	char range[64];
	const char *headers[] = {\"Range\", range, NULL};
	snprintf(range, sizeof(range), \"bytes=%lld-%lld\", (long long)from, (long long)to);
	attributes.requestHeaders = headers;
	return emscripten_fetch(&attributes, url);
}
#endif

/* Fetches the block at position; 0 when done, AVERROR_EOF past the end */
static int url_fetch(HxFFmpegPlayer *player, int64_t position)
{
#ifdef __EMSCRIPTEN__
	if (player->url_size >= 0 && position >= player->url_size)
		return AVERROR_EOF;

	emscripten_fetch_t *fetch = url_get(player->path, position, position + URL_BLOCK_SIZE - 1);

	if (!fetch)
		return AVERROR(EIO);

	int result = 0;

	if (fetch->status == 416)
		result = AVERROR_EOF;
	else if (fetch->status == 200 && position == 0)
	{
		/* No ranges: the server sent everything, which is then played from memory */
		player->data = (uint8_t *)av_memdup(fetch->data, (size_t)fetch->numBytes);
		player->size = player->data ? (size_t)fetch->numBytes : 0;
		player->position = 0;
		player->source = SOURCE_MEMORY;
		result = player->data ? 0 : AVERROR(ENOMEM);
	}
	else if (fetch->status == 404 || fetch->status == 410)
		result = AVERROR(ENOENT);
	else if (fetch->status == 401 || fetch->status == 403)
		result = AVERROR(EACCES);
	else if (fetch->status != 206)
		result = AVERROR(EIO);
	else
	{
		if (player->url_size < 0)
			player->url_size = url_total(fetch);

		av_freep(&player->url_block);
		player->url_block = (uint8_t *)av_memdup(fetch->data, (size_t)fetch->numBytes);
		player->url_block_size = player->url_block ? (int)fetch->numBytes : 0;
		player->url_block_start = position;

		if (!player->url_block)
			result = AVERROR(ENOMEM);
		else if (fetch->numBytes == 0)
			result = AVERROR_EOF;
	}

	emscripten_fetch_close(fetch);
	return result;
#else
	return AVERROR_PROTOCOL_NOT_FOUND;
#endif
}

static int memory_read(void *opaque, uint8_t *buffer, int size);
static int64_t memory_seek(void *opaque, int64_t offset, int whence);

static int url_read(void *opaque, uint8_t *buffer, int size)
{
	HxFFmpegPlayer *player = (HxFFmpegPlayer *)opaque;

	if (player->source == SOURCE_MEMORY)
		return memory_read(opaque, buffer, size);

	const int64_t position = player->url_position;

	if (!player->url_block || position < player->url_block_start || position >= player->url_block_start + player->url_block_size)
	{
		const int result = url_fetch(player, position);

		if (result < 0)
			return result;

		if (player->source == SOURCE_MEMORY)
			return memory_read(opaque, buffer, size);
	}

	const int offset = (int)(position - player->url_block_start);
	const int left = player->url_block_size - offset;
	const int count = size < left ? size : left;
	memcpy(buffer, player->url_block + offset, (size_t)count);
	player->url_position += count;
	return count;
}

static int64_t url_seek(void *opaque, int64_t offset, int whence)
{
	HxFFmpegPlayer *player = (HxFFmpegPlayer *)opaque;

	if (player->source == SOURCE_MEMORY)
		return memory_seek(opaque, offset, whence);

	int64_t position;

	switch (whence & ~AVSEEK_FORCE)
	{
		case AVSEEK_SIZE:
			return player->url_size >= 0 ? player->url_size : AVERROR(ENOSYS);
		case SEEK_SET:
			position = offset;
			break;
		case SEEK_CUR:
			position = player->url_position + offset;
			break;
		case SEEK_END:
			if (player->url_size < 0)
				return AVERROR(ENOSYS);

			position = player->url_size + offset;
			break;
		default:
			return AVERROR(EINVAL);
	}

	if (position < 0)
		return AVERROR(EINVAL);

	player->url_position = position;
	return position;
}

/* Packet queue, with the lock held */

static void queue_clear(PacketQueue *queue)
{
	while (queue->count > 0)
	{
		av_packet_free(&queue->items[queue->head].packet);
		queue->head = (queue->head + 1) % queue->capacity;
		queue->count--;
	}

	queue->head = 0;
	queue->duration = 0;
}

static void queue_free(PacketQueue *queue)
{
	queue_clear(queue);
	av_freep(&queue->items);
	queue->capacity = 0;
}

static int queue_push(PacketQueue *queue, int serial, AVPacket *source, int64_t pts, int64_t duration)
{
	if (queue->count == queue->capacity)
	{
		const int capacity = queue->capacity ? queue->capacity * 2 : 256;
		Packet *items = (Packet *)av_malloc_array((size_t)capacity, sizeof(Packet));

		if (!items)
			return AVERROR(ENOMEM);

		for (int i = 0; i < queue->count; i++)
			items[i] = queue->items[(queue->head + i) % queue->capacity];

		av_free(queue->items);
		queue->items = items;
		queue->capacity = capacity;
		queue->head = 0;
	}

	AVPacket *packet = av_packet_clone(source);

	if (!packet)
		return AVERROR(ENOMEM);

	Packet *slot = &queue->items[(queue->head + queue->count) % queue->capacity];
	slot->packet = packet;
	slot->serial = serial;
	slot->pts = pts;
	slot->duration = duration;
	slot->offset = 0;
	queue->count++;
	queue->duration += duration;
	return 0;
}

static int queue_pop(PacketQueue *queue, Packet *out)
{
	if (queue->count == 0)
		return 0;

	*out = queue->items[queue->head];
	queue->head = (queue->head + 1) % queue->capacity;
	queue->count--;
	queue->duration -= out->duration;
	return 1;
}

/* Codec strings for WebCodecs */

static void h264_codec(const AVCodecParameters *parameters, char *out, size_t size)
{
	if (parameters->extradata_size >= 4 && parameters->extradata[0] == 1)
		snprintf(out, size, \"avc1.%02X%02X%02X\", parameters->extradata[1], parameters->extradata[2], parameters->extradata[3]);
	else
	{
		const int profile = parameters->profile >= 0 ? (parameters->profile & 0xFF) : 66;
		const int constraints = (parameters->profile >= 0 && (parameters->profile & AV_PROFILE_H264_CONSTRAINED)) ? 0x40 : 0;
		const int level = parameters->level > 0 ? parameters->level : 31;
		snprintf(out, size, \"avc1.%02X%02X%02X\", profile, constraints, level);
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

	int written = snprintf(out, size, \"hvc1.%s%d.%X.%c%d\", space == 0 ? \"\" : (space == 1 ? \"A\" : (space == 2 ? \"B\" : \"C\")), profile,
		reversed, tier ? 'H' : 'L', hvcc[12]);

	int last = 11;

	while (last >= 6 && hvcc[last] == 0)
		last--;

	for (int i = 6; i <= last && written > 0 && (size_t)written < size; i++)
		written += snprintf(out + written, size - (size_t)written, \".%X\", hvcc[i]);

	return 1;
}

static void vp9_codec(const AVCodecParameters *parameters, char *out, size_t size)
{
	const AVPixFmtDescriptor *descriptor = av_pix_fmt_desc_get((enum AVPixelFormat)parameters->format);
	const int depth = descriptor ? descriptor->comp[0].depth : 8;
	const int profile = parameters->profile >= 0 ? parameters->profile : 0;
	const int level = parameters->level > 0 ? parameters->level : (parameters->width * parameters->height > 1920 * 1088 ? 51 : 41);
	snprintf(out, size, \"vp09.%02d.%02d.%02d\", profile, level, depth);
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
	snprintf(out, size, \"av01.%d.%02d%c.%02d\", profile, level, tier ? 'H' : 'M', high ? (twelve ? 12 : 10) : 8);
	return 1;
}

/* With the lock held; the codec string stays empty when WebCodecs can not take the stream */
static void web_codec_for(HxFFmpegPlayer *player, const AVCodecParameters *parameters)
{
	player->web_codec[0] = '\\0';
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
			av_strlcpy(player->web_codec, \"vp8\", sizeof(player->web_codec));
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

/* With the lock held; the codec string stays empty when WebCodecs can not take the stream */
static void web_audio_codec_for(HxFFmpegPlayer *player, const AVCodecParameters *parameters)
{
	player->web_audio_codec[0] = '\\0';
	av_freep(&player->web_audio_description);
	player->web_audio_description_size = 0;
	player->web_audio_rate = parameters->sample_rate;
	player->web_audio_channels = parameters->ch_layout.nb_channels;

	const uint8_t *extra = parameters->extradata;
	const int extra_size = parameters->extradata_size;
	uint8_t *description = NULL;
	int description_size = 0;

	switch (parameters->codec_id)
	{
		case AV_CODEC_ID_AAC:
		{
			/* Raw AAC needs its AudioSpecificConfig; ADTS (no extradata) is left to FFmpeg */
			if (extra_size < 2)
				break;

			int object = extra[0] >> 3;

			if (object == 31)
				object = 32 + (((extra[0] & 7) << 3) | (extra[1] >> 5));

			snprintf(player->web_audio_codec, sizeof(player->web_audio_codec), \"mp4a.40.%d\", object);
			description = (uint8_t *)av_memdup(extra, (size_t)extra_size);
			description_size = extra_size;
			break;
		}
		case AV_CODEC_ID_MP3:
			av_strlcpy(player->web_audio_codec, \"mp3\", sizeof(player->web_audio_codec));
			break;
		case AV_CODEC_ID_OPUS:
			av_strlcpy(player->web_audio_codec, \"opus\", sizeof(player->web_audio_codec));

			if (extra_size >= 19)
			{
				description = (uint8_t *)av_memdup(extra, (size_t)extra_size);
				description_size = extra_size;
			}
			break;
		case AV_CODEC_ID_VORBIS:
			/* The three headers, Xiph laced, as Matroska and Ogg give them */
			if (extra_size < 3 || extra[0] != 2)
				break;

			av_strlcpy(player->web_audio_codec, \"vorbis\", sizeof(player->web_audio_codec));
			description = (uint8_t *)av_memdup(extra, (size_t)extra_size);
			description_size = extra_size;
			break;
		case AV_CODEC_ID_FLAC:
			/* \"fLaC\" and the STREAMINFO block; FFmpeg keeps only STREAMINFO's 34 bytes */
			if (extra_size >= 4 && memcmp(extra, \"fLaC\", 4) == 0)
			{
				description = (uint8_t *)av_memdup(extra, (size_t)extra_size);
				description_size = extra_size;
			}
			else if (extra_size >= 34 && (description = (uint8_t *)av_malloc(8 + 34)))
			{
				memcpy(description, \"fLaC\\x80\\x00\\x00\\x22\", 8);
				memcpy(description + 8, extra, 34);
				description_size = 8 + 34;
			}

			if (description)
				av_strlcpy(player->web_audio_codec, \"flac\", sizeof(player->web_audio_codec));
			break;
		default:
			break;
	}

	player->web_audio_description = description;
	player->web_audio_description_size = description ? description_size : 0;
}

/* bgfx's video decoder takes H.264 and H.265 as Annex B, AV1 as OBUs; the layouts below are bgfx's own */

#define GPU_UNTRIED 0
#define GPU_ON 1
#define GPU_OFF 2

#define GPU_H264 0
#define GPU_H265 1
#define GPU_AV1 2

#define GPU_INIT_MAGIC 0x00494456u
#define GPU_FRAME_MAGIC 0x00464456u
#define GPU_FRAME_SET 0x01

/* Microseconds of video handed to the decoder ahead of the clock */
#define GPU_LEAD 500000
#define GPU_MAX_AUS 64

typedef struct GpuMemory
{
	uint8_t *data;
	uint32_t size;
} GpuMemory;

typedef struct GpuInit
{
	uint32_t magic;
	int32_t codec;
	const uint8_t *parameter_sets;
	uint32_t parameter_sets_size;
	uint32_t cached_au_bytes;
	uint8_t flags;
} GpuInit;

typedef struct GpuAu
{
	uint32_t size;
	int64_t pts;
} GpuAu;

typedef struct GpuFrame
{
	uint32_t magic;
	const uint8_t *bitstream;
	const GpuAu *aus;
	uint32_t num_aus;
	int64_t presentation_time;
	uint8_t flags;
} GpuFrame;

static int gpu_append(uint8_t **buffer, int *size, int *capacity, const uint8_t *data, int length, int start_code)
{
	const int needed = *size + length + (start_code ? 4 : 0);

	if (needed > *capacity)
	{
		const int grown = needed > *capacity * 2 ? needed : *capacity * 2;
		uint8_t *bigger = (uint8_t *)av_realloc(*buffer, (size_t)grown);

		if (!bigger)
			return 0;

		*buffer = bigger;
		*capacity = grown;
	}

	if (start_code)
	{
		static const uint8_t code[4] = {0, 0, 0, 1};
		memcpy(*buffer + *size, code, 4);
		*size += 4;
	}

	memcpy(*buffer + *size, data, (size_t)length);
	*size += length;
	return 1;
}

/* avcC or hvcC parameter sets as Annex B; 0 when the record is cut short */
static int gpu_params_from_record(HxFFmpegPlayer *player, const uint8_t *data, int size, int hevc)
{
	int capacity = 0;
	int at;
	int arrays;

	if (hevc)
	{
		if (size < 23)
			return 0;

		player->gpu_nal_length = (data[21] & 3) + 1;
		arrays = data[22];
		at = 23;
	}
	else
	{
		if (size < 7)
			return 0;

		player->gpu_nal_length = (data[4] & 3) + 1;
		arrays = 2;
		at = 5;
	}

	for (int array = 0; array < arrays; array++)
	{
		int count;

		if (hevc)
		{
			if (at + 3 > size)
				return 0;

			count = (data[at + 1] << 8) | data[at + 2];
			at += 3;
		}
		else
		{
			if (at + 1 > size)
				return 0;

			count = array == 0 ? data[at] & 31 : data[at];
			at++;
		}

		for (int i = 0; i < count; i++)
		{
			if (at + 2 > size)
				return 0;

			const int length = (data[at] << 8) | data[at + 1];
			at += 2;

			if (at + length > size || !gpu_append(&player->gpu_params, &player->gpu_params_size, &capacity, data + at, length, 1))
				return 0;

			at += length;
		}
	}

	return player->gpu_params_size > 0;
}

/* With the lock held, from the worker once the media is open */
static void gpu_codec_for(HxFFmpegPlayer *player, const AVCodecParameters *parameters)
{
	av_freep(&player->gpu_params);
	player->gpu_params_size = 0;
	player->gpu_nal_length = 0;
	player->gpu_codec = -1;

	const uint8_t *extra = parameters->extradata;
	const int extra_size = parameters->extradata_size;

	if (!extra || extra_size <= 0 || parameters->width <= 0 || parameters->height <= 0 || parameters->width > 65535 || parameters->height > 65535)
		return;

	int codec = -1;
	int done = 0;
	int capacity = 0;

	switch (parameters->codec_id)
	{
		case AV_CODEC_ID_H264:
		case AV_CODEC_ID_HEVC:
			codec = parameters->codec_id == AV_CODEC_ID_H264 ? GPU_H264 : GPU_H265;

			if (extra[0] == 1)
				done = gpu_params_from_record(player, extra, extra_size, codec == GPU_H265);
			else
				done = gpu_append(&player->gpu_params, &player->gpu_params_size, &capacity, extra, extra_size, 0);
			break;
		case AV_CODEC_ID_AV1:
		{
			codec = GPU_AV1;
			/* av1C: four bytes, then the sequence header OBU */
			const int record = extra_size >= 4 && (extra[0] & 0x80);
			const uint8_t *obus = record ? extra + 4 : extra;
			const int obus_size = record ? extra_size - 4 : extra_size;
			done = obus_size > 0 && gpu_append(&player->gpu_params, &player->gpu_params_size, &capacity, obus, obus_size, 0);
			break;
		}
		default:
			break;
	}

	if (done)
		player->gpu_codec = codec;
	else
	{
		av_freep(&player->gpu_params);
		player->gpu_params_size = 0;
		player->gpu_nal_length = 0;
	}
}

static void gpu_clear(HxFFmpegPlayer *player)
{
	player->gpu_bits_size = 0;
	player->gpu_au_count = 0;
}

static void gpu_free(HxFFmpegPlayer *player)
{
	av_freep(&player->gpu_params);
	av_freep(&player->gpu_bits);
	av_freep(&player->gpu_aus);
	player->gpu_params_size = 0;
	player->gpu_bits_capacity = 0;
	player->gpu_au_capacity = 0;
	player->gpu_codec = -1;
	player->gpu_state = GPU_UNTRIED;
	gpu_clear(player);
}

/* One packet as an access unit, start codes put in place of the sizes */
static int gpu_stage(HxFFmpegPlayer *player, const AVPacket *packet, int64_t pts)
{
	if (player->gpu_au_count >= player->gpu_au_capacity)
	{
		const int grown = player->gpu_au_capacity ? player->gpu_au_capacity * 2 : 16;
		GpuAu *bigger = (GpuAu *)av_realloc(player->gpu_aus, sizeof(GpuAu) * (size_t)grown);

		if (!bigger)
			return 0;

		player->gpu_aus = bigger;
		player->gpu_au_capacity = grown;
	}

	const int before = player->gpu_bits_size;
	const int length_size = player->gpu_nal_length;

	if (length_size == 0)
	{
		if (!gpu_append(&player->gpu_bits, &player->gpu_bits_size, &player->gpu_bits_capacity, packet->data, packet->size, 0))
			return 0;
	}
	else
	{
		int at = 0;

		while (at + length_size <= packet->size)
		{
			uint32_t length = 0;

			for (int i = 0; i < length_size; i++)
				length = (length << 8) | packet->data[at + i];

			at += length_size;

			if (length > (uint32_t)(packet->size - at))
				break;

			if (!gpu_append(&player->gpu_bits, &player->gpu_bits_size, &player->gpu_bits_capacity, packet->data + at, (int)length, 1))
			{
				player->gpu_bits_size = before;
				return 0;
			}

			at += (int)length;
		}
	}

	if (player->gpu_bits_size == before)
		return 0;

	player->gpu_aus[player->gpu_au_count].size = (uint32_t)(player->gpu_bits_size - before);
	player->gpu_aus[player->gpu_au_count].pts = pts;
	player->gpu_au_count++;
	return 1;
}

/* Streams */

static int language_matches(AVStream *stream, const char *language)
{
	if (!language || !language[0])
		return 0;

	const AVDictionaryEntry *entry = av_dict_get(stream->metadata, \"language\", NULL, 0);

	if (entry && (av_strcasecmp(entry->value, language) == 0 || av_strncasecmp(entry->value, language, 2) == 0))
		return 1;

	entry = av_dict_get(stream->metadata, \"title\", NULL, 0);
	return entry && av_stristr(entry->value, language) != NULL;
}

/* The track to take for a language preference: -1 for \"none\", else a match, else the default one, else the first */
static int pick_track(AVFormatContext *format, const int *streams, int count, const char *language, int fallback)
{
	if (count == 0 || (language && av_strcasecmp(language, \"none\") == 0))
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

#ifdef HXFFMPEG_FILTERS
/* source -> description -> sink, as FFmpeg's own tool builds it: filters that want a device get one before they start */
static int build_graph(AVFilterGraph **graph, AVFilterContext **source, AVFilterContext **sink, const char *description, int audio,
	const char *args, AVBufferRef *frames, AVBufferRef *device)
{
	avfilter_graph_free(graph);
	*source = *sink = NULL;

	if (!(*graph = avfilter_graph_alloc()))
		return AVERROR(ENOMEM);

	int result = AVERROR(ENOMEM);
	AVFilterGraphSegment *segment = NULL;
	AVFilterInOut *inputs = NULL, *outputs = NULL;
	*source = avfilter_graph_alloc_filter(*graph, avfilter_get_by_name(audio ? \"abuffer\" : \"buffer\"), \"in\");

	if (*source)
	{
		result = 0;

		if (frames)
		{
			AVBufferSrcParameters *parameters = av_buffersrc_parameters_alloc();

			if (!parameters)
				result = AVERROR(ENOMEM);
			else
			{
				parameters->format = AV_PIX_FMT_NONE;
				parameters->hw_frames_ctx = frames;
				result = av_buffersrc_parameters_set(*source, parameters);
				av_free(parameters);
			}
		}

		if (result >= 0)
			result = avfilter_init_str(*source, args);

		if (result >= 0)
			result = avfilter_graph_create_filter(sink, avfilter_get_by_name(audio ? \"abuffersink\" : \"buffersink\"), \"out\", NULL, NULL, *graph);

		if (result >= 0)
			result = avfilter_graph_segment_parse(*graph, description, 0, &segment);

		if (result >= 0)
			result = avfilter_graph_segment_create_filters(segment, 0);

		for (unsigned i = 0; result >= 0 && device && i < (*graph)->nb_filters; i++)
		{
			AVFilterContext *filter = (*graph)->filters[i];

			if (!filter->hw_device_ctx && filter != *source && filter != *sink)
				filter->hw_device_ctx = av_buffer_ref(device);
		}

		if (result >= 0)
			result = avfilter_graph_segment_apply_opts(segment, 0);

		if (result >= 0)
			result = avfilter_graph_segment_init(segment, 0);

		if (result >= 0)
			result = avfilter_graph_segment_link(segment, 0, &inputs, &outputs);

		/* One way in and one way out */
		if (result >= 0 && (!inputs || inputs->next || !outputs || outputs->next))
		{
			av_log(NULL, AV_LOG_ERROR, \"hxffmpeg: a filtergraph takes one input and gives one output\\n\");
			result = AVERROR(EINVAL);
		}

		if (result >= 0)
			result = avfilter_link(*source, 0, inputs->filter_ctx, (unsigned)inputs->pad_idx);

		if (result >= 0)
			result = avfilter_link(outputs->filter_ctx, (unsigned)outputs->pad_idx, *sink, 0);

		if (result >= 0)
			result = avfilter_graph_config(*graph, NULL);
	}

	avfilter_graph_segment_free(&segment);
	avfilter_inout_free(&inputs);
	avfilter_inout_free(&outputs);

	if (result < 0)
	{
		avfilter_graph_free(graph);
		*source = *sink = NULL;
	}

	return result;
}

static int build_video_graph(HxFFmpegPlayer *player, int width, int height, int format, AVRational aspect, AVBufferRef *frames)
{
	char args[256];
	snprintf(args, sizeof(args), \"video_size=%dx%d:pix_fmt=%d:time_base=1/%d:pixel_aspect=%d/%d\", width, height, format, AV_TIME_BASE,
		aspect.num > 0 && aspect.den > 0 ? aspect.num : 1, aspect.num > 0 && aspect.den > 0 ? aspect.den : 1);

	AVBufferRef *device = player->video_codec ? player->video_codec->hw_device_ctx : NULL;

	if (player->filter_device[0] && !player->filter_device_ref)
	{
		char type[64];
		const char *colon = strchr(player->filter_device, ':');
		av_strlcpy(type, player->filter_device, colon && colon - player->filter_device < (int)sizeof(type) ? (size_t)(colon - player->filter_device + 1) : sizeof(type));
		const enum AVHWDeviceType found = av_hwdevice_find_type_by_name(type);

		if (found == AV_HWDEVICE_TYPE_NONE || av_hwdevice_ctx_create(&player->filter_device_ref, found, colon && colon[1] ? colon + 1 : NULL, NULL, 0) < 0)
			av_log(NULL, AV_LOG_WARNING, \"hxffmpeg: can not open the filter device %s\\n\", player->filter_device);
	}

	if (player->filter_device_ref)
		device = player->filter_device_ref;

	const int result = build_graph(&player->video_graph, &player->video_source, &player->video_sink, player->video_filter, 0, args, frames, device);

	player->video_graph_width = width;
	player->video_graph_height = height;
	player->video_graph_format = result >= 0 ? format : AV_PIX_FMT_NONE;
	return result;
}

static void free_video_graph(HxFFmpegPlayer *player)
{
	avfilter_graph_free(&player->video_graph);
	player->video_source = player->video_sink = NULL;
	player->video_graph_format = AV_PIX_FMT_NONE;
	player->cpu_filter = 0;
}

static int build_audio_graph(HxFFmpegPlayer *player, const AVFrame *frame)
{
	const AVCodecContext *codec = player->audio_codec;
	const AVRational base = player->format->streams[player->audio_streams[player->audio_track]]->time_base;
	const int rate = frame ? frame->sample_rate : codec->sample_rate;
	const int format = frame ? frame->format : codec->sample_fmt;
	const AVChannelLayout *layout = frame ? &frame->ch_layout : &codec->ch_layout;
	char layout_name[128] = \"\";
	char args[384];

	if (layout->order == AV_CHANNEL_ORDER_UNSPEC)
	{
		AVChannelLayout fallback;
		av_channel_layout_default(&fallback, layout->nb_channels);
		av_channel_layout_describe(&fallback, layout_name, sizeof(layout_name));
	}
	else
		av_channel_layout_describe(layout, layout_name, sizeof(layout_name));

	snprintf(args, sizeof(args), \"time_base=%d/%d:sample_rate=%d:sample_fmt=%s:channel_layout=%s\", base.num, base.den, rate,
		av_get_sample_fmt_name((enum AVSampleFormat)format), layout_name);

	const int result = build_graph(&player->audio_graph, &player->audio_source, &player->audio_sink, player->audio_filter, 1, args, NULL, NULL);
	player->audio_graph_rate = rate;
	player->audio_graph_format = format;
	av_channel_layout_uninit(&player->audio_graph_layout);
	av_channel_layout_copy(&player->audio_graph_layout, layout);
	return result;
}

/* The resampler takes what the graph gives, at the rate the player already plays */
static int filter_resampler(HxFFmpegPlayer *player)
{
	AVChannelLayout in, out;
	memset(&in, 0, sizeof(in));
	av_buffersink_get_ch_layout(player->audio_sink, &in);
	av_channel_layout_default(&out, player->audio_channels);
	swr_free(&player->resampler);
	int result = swr_alloc_set_opts2(&player->resampler, &out, AV_SAMPLE_FMT_S16, player->audio_rate, &in,
		(enum AVSampleFormat)av_buffersink_get_format(player->audio_sink), av_buffersink_get_sample_rate(player->audio_sink), 0, NULL);
	av_channel_layout_uninit(&in);

	if (result >= 0)
		result = swr_init(player->resampler);

	return result;
}
#endif

static void close_audio(HxFFmpegPlayer *player)
{
	avcodec_free_context(&player->audio_codec);
	swr_free(&player->resampler);
#ifdef HXFFMPEG_FILTERS
	avfilter_graph_free(&player->audio_graph);
	player->audio_source = player->audio_sink = NULL;
#endif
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
	int channels = player->audio_codec->ch_layout.nb_channels == 1 ? 1 : 2;
	int rate = player->audio_codec->sample_rate;
	int filtered = 0;
#ifdef HXFFMPEG_FILTERS
	if (player->audio_filter[0])
	{
		if ((result = build_audio_graph(player, NULL)) < 0)
		{
			av_log(NULL, AV_LOG_ERROR, \"hxffmpeg: audio filter \\\"%s\\\" failed\\n\", player->audio_filter);
			return result;
		}

		channels = av_buffersink_get_channels(player->audio_sink) == 1 ? 1 : 2;
		rate = av_buffersink_get_sample_rate(player->audio_sink);
		filtered = 1;
	}
#endif

	pthread_mutex_lock(&player->lock);
	const int changed = player->audio_rate != rate || player->audio_channels != channels;
	player->audio_rate = rate;
	player->audio_channels = channels;
	pthread_mutex_unlock(&player->lock);

#ifdef HXFFMPEG_FILTERS
	if (filtered)
		result = filter_resampler(player);
	else
#endif
	{
		AVChannelLayout layout;
		av_channel_layout_default(&layout, channels);
		result = swr_alloc_set_opts2(&player->resampler, &layout, AV_SAMPLE_FMT_S16, rate, &player->audio_codec->ch_layout,
			player->audio_codec->sample_fmt, rate, 0, NULL);

		if (result >= 0)
			result = swr_init(player->resampler);
	}

	if (result < 0)
		return result;

	pthread_mutex_lock(&player->lock);

	if (player->audio_fifo)
		av_audio_fifo_free(player->audio_fifo);

	player->audio_fifo = av_audio_fifo_alloc(AV_SAMPLE_FMT_S16, channels, player->audio_rate);
	player->audio_fifo_pts = -1;

	/* WebCodecs is asked first; FFmpeg's decoder stays open for when it can not */
	queue_clear(&player->audio_queue);
	web_audio_codec_for(player, stream->codecpar);

	/* WebCodecs decodes past the graph */
	if (filtered)
		player->web_audio_codec[0] = '\\0';

	player->audio_mode = player->web_audio_codec[0] ? AUDIO_MODE_PENDING : AUDIO_MODE_SOFTWARE;
	player->audio_config++;

	if (changed)
		push_event(player, HXFFMPEG_EVENT_AUDIO_FORMAT);

	pthread_mutex_unlock(&player->lock);
	return 0;
}

static void close_subtitles(HxFFmpegPlayer *player)
{
	avcodec_free_context(&player->subtitle_codec);

	pthread_mutex_lock(&player->ass_lock);

	if (player->ass_track)
	{
		ass_free_track(player->ass_track);
		player->ass_track = NULL;
	}

	pthread_mutex_unlock(&player->ass_lock);
}

static void ass_message(int level, const char *format, va_list arguments, void *data)
{
	if (level <= 2)
		av_vlog(NULL, AV_LOG_WARNING, format, arguments);
}

/* A font to fall back on where libass has no system fonts to search */
static const char *default_font(HxFFmpegPlayer *player)
{
	if (player->subtitle_font[0])
		return player->subtitle_font;

#if defined(__ANDROID__)
	static const char *fonts[] = {\"/system/fonts/Roboto-Regular.ttf\", \"/system/fonts/DroidSans.ttf\"};
#elif defined(__linux__)
	static const char *fonts[] = {\"/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf\", \"/usr/share/fonts/TTF/DejaVuSans.ttf\",
		\"/usr/share/fonts/dejavu/DejaVuSans.ttf\", \"/usr/share/fonts/truetype/liberation/LiberationSans-Regular.ttf\",
		\"/usr/share/fonts/noto/NotoSans-Regular.ttf\", \"/usr/share/fonts/truetype/noto/NotoSans-Regular.ttf\"};
#else
	static const char *fonts[] = {NULL};
#endif

	for (size_t i = 0; i < sizeof(fonts) / sizeof(fonts[0]); i++)
	{
		FILE *file = fonts[i] ? fopen(fonts[i], \"rb\") : NULL;

		if (file)
		{
			fclose(file);
			return fonts[i];
		}
	}

	return NULL;
}

/* Worker: libass, with the fonts the media carries */
static void open_ass(HxFFmpegPlayer *player)
{
	ASS_Library *library = ass_library_init();

	if (!library)
		return;

	ass_set_message_cb(library, ass_message, NULL);
	ass_set_extract_fonts(library, 0);

	for (unsigned i = 0; i < player->format->nb_streams; i++)
	{
		const AVStream *stream = player->format->streams[i];
		const AVCodecParameters *parameters = stream->codecpar;

		if (parameters->codec_type != AVMEDIA_TYPE_ATTACHMENT || !parameters->extradata || parameters->extradata_size <= 0)
			continue;

		const AVDictionaryEntry *mime = av_dict_get(stream->metadata, \"mimetype\", NULL, 0);
		const int font = parameters->codec_id == AV_CODEC_ID_TTF || parameters->codec_id == AV_CODEC_ID_OTF
			|| (mime && (av_stristr(mime->value, \"font\") || av_stristr(mime->value, \"truetype\") || av_stristr(mime->value, \"opentype\")));

		if (font)
		{
			const AVDictionaryEntry *name = av_dict_get(stream->metadata, \"filename\", NULL, 0);
			ass_add_font(library, name ? name->value : \"attachment\", (const char *)parameters->extradata, parameters->extradata_size);
		}
	}

	ASS_Renderer *renderer = ass_renderer_init(library);

	if (!renderer)
	{
		ass_library_done(library);
		return;
	}

	ass_set_fonts(renderer, default_font(player), NULL, ASS_FONTPROVIDER_AUTODETECT, NULL, 1);

	pthread_mutex_lock(&player->ass_lock);
	player->ass_library = library;
	player->ass_renderer = renderer;
	player->ass_width = 0;
	player->ass_height = 0;
	pthread_mutex_unlock(&player->ass_lock);
}

static void close_ass(HxFFmpegPlayer *player)
{
	pthread_mutex_lock(&player->ass_lock);

	if (player->ass_track)
		ass_free_track(player->ass_track);

	if (player->ass_renderer)
		ass_renderer_done(player->ass_renderer);

	if (player->ass_library)
		ass_library_done(player->ass_library);

	player->ass_track = NULL;
	player->ass_renderer = NULL;
	player->ass_library = NULL;
	player->ass_images = NULL;
	pthread_mutex_unlock(&player->ass_lock);
}

/* Events from before a seek or a loop come again with the same read order, which libass would take as repeats */
static void flush_ass(HxFFmpegPlayer *player)
{
	pthread_mutex_lock(&player->ass_lock);

	if (player->ass_track)
		ass_flush_events(player->ass_track);

	pthread_mutex_unlock(&player->ass_lock);
}

static void clear_cues(HxFFmpegPlayer *player)
{
	for (int i = 0; i < player->cue_count; i++)
		av_free(player->cues[i].text);

	player->cue_count = 0;

	pthread_mutex_lock(&player->ass_lock);

	for (int i = 0; i < player->bitmap_count; i++)
		av_free(player->bitmaps[i].rgba);

	player->bitmap_count = 0;
	pthread_mutex_unlock(&player->ass_lock);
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

	/* Text subtitles: FFmpeg's decoders give them as ASS, which libass draws */
	const AVCodecDescriptor *descriptor = avcodec_descriptor_get(stream->codecpar->codec_id);
	player->subtitle_bitmap = descriptor && (descriptor->props & AV_CODEC_PROP_BITMAP_SUB);

	if (descriptor && (descriptor->props & AV_CODEC_PROP_TEXT_SUB))
	{
		pthread_mutex_lock(&player->ass_lock);

		if (player->ass_library && (player->ass_track = ass_new_track(player->ass_library)))
		{
			if (player->subtitle_codec->subtitle_header && player->subtitle_codec->subtitle_header_size > 0)
				ass_process_codec_private(player->ass_track, (char *)player->subtitle_codec->subtitle_header, player->subtitle_codec->subtitle_header_size);
		}

		pthread_mutex_unlock(&player->ass_lock);
	}

	return 0;
}

/* ASS dialogue as plain text: the text after the eighth comma, {override tags} removed, \\N as a new line */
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
			if (read[0] == '\\\\' && (read[1] == 'N' || read[1] == 'n'))
			{
				*write++ = '\\n';
				read++;
			}
			else if (read[0] == '\\\\' && read[1] == 'h')
			{
				*write++ = ' ';
				read++;
			}
			else if (*read != '\\r')
				*write++ = *read;
		}
	}

	while (write > out && (write[-1] == '\\n' || write[-1] == ' '))
		write--;

	*write = '\\0';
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

static void queue_audio(HxFFmpegPlayer *player, AVFrame *frame, AVRational base, int64_t offset)
{
	const int capacity = swr_get_out_samples(player->resampler, frame->nb_samples);
	uint8_t *samples = NULL;

	if (capacity <= 0 || av_samples_alloc(&samples, NULL, player->audio_channels, capacity, AV_SAMPLE_FMT_S16, 0) < 0)
	{
		av_frame_unref(frame);
		return;
	}

	const int converted = swr_convert(player->resampler, &samples, capacity, (const uint8_t **)frame->extended_data, frame->nb_samples);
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

static void decode_audio(HxFFmpegPlayer *player, AVPacket *packet, int64_t offset)
{
	if (avcodec_send_packet(player->audio_codec, packet) < 0)
		return;

	const AVRational base = player->format->streams[player->audio_streams[player->audio_track]]->time_base;

	while (avcodec_receive_frame(player->audio_codec, player->audio_frame) >= 0)
	{
		AVFrame *frame = player->audio_frame;
#ifdef HXFFMPEG_FILTERS
		if (player->audio_filter[0])
		{
			if (!player->audio_filtered && !(player->audio_filtered = av_frame_alloc()))
			{
				av_frame_unref(frame);
				continue;
			}

			/* A graph per input format; rebuilt too after a seek, so it starts afresh */
			if (!player->audio_graph || frame->sample_rate != player->audio_graph_rate || frame->format != player->audio_graph_format
				|| av_channel_layout_compare(&frame->ch_layout, &player->audio_graph_layout))
			{
				if (build_audio_graph(player, frame) < 0 || filter_resampler(player) < 0)
				{
					av_frame_unref(frame);
					continue;
				}
			}

			frame->pts = frame->best_effort_timestamp;

			if (av_buffersrc_add_frame(player->audio_source, frame) < 0)
				av_frame_unref(frame);

			const AVRational out = av_buffersink_get_time_base(player->audio_sink);

			while (av_buffersink_get_frame(player->audio_sink, player->audio_filtered) >= 0)
			{
				player->audio_filtered->best_effort_timestamp = player->audio_filtered->pts;
				queue_audio(player, player->audio_filtered, out, offset);
			}

			continue;
		}
#endif
		queue_audio(player, frame, base, offset);
	}
}

/* Worker: a palette picture as RGBA, kept until its end */
static void add_bitmap(HxFFmpegPlayer *player, const AVSubtitleRect *rect, int64_t start, int64_t end)
{
	if (rect->w <= 0 || rect->h <= 0 || !rect->data[0] || !rect->data[1] || rect->w > 16384 || rect->h > 16384)
		return;

	int reference_width = player->subtitle_codec->width, reference_height = player->subtitle_codec->height;

	if ((reference_width <= 0 || reference_height <= 0) && player->video_stream >= 0)
	{
		reference_width = player->format->streams[player->video_stream]->codecpar->width;
		reference_height = player->format->streams[player->video_stream]->codecpar->height;
	}

	if (reference_width <= 0 || reference_height <= 0)
	{
		reference_width = rect->x + rect->w;
		reference_height = rect->y + rect->h;
	}

	uint8_t *rgba = (uint8_t *)av_malloc((size_t)rect->w * rect->h * 4);

	if (!rgba)
		return;

	const uint32_t *palette = (const uint32_t *)rect->data[1];
	const int colors = rect->nb_colors > 0 && rect->nb_colors <= 256 ? rect->nb_colors : 256;
	int visible = 0;

	for (int y = 0; y < rect->h; y++)
	{
		const uint8_t *source = rect->data[0] + (size_t)y * rect->linesize[0];
		uint8_t *target = rgba + (size_t)y * rect->w * 4;

		for (int x = 0; x < rect->w; x++, target += 4)
		{
			const uint32_t color = source[x] < colors ? palette[source[x]] : 0;
			target[0] = (uint8_t)(color >> 16);
			target[1] = (uint8_t)(color >> 8);
			target[2] = (uint8_t)color;
			target[3] = (uint8_t)(color >> 24);
			visible |= target[3];
		}
	}

	pthread_mutex_lock(&player->ass_lock);

	if (visible && player->bitmap_count == player->bitmap_capacity)
	{
		const int capacity = player->bitmap_capacity ? player->bitmap_capacity * 2 : 8;
		Bitmap *bitmaps = (Bitmap *)av_realloc_array(player->bitmaps, (size_t)capacity, sizeof(Bitmap));

		if (bitmaps)
		{
			player->bitmaps = bitmaps;
			player->bitmap_capacity = capacity;
		}
	}

	if (visible && player->bitmap_count < player->bitmap_capacity)
	{
		Bitmap *bitmap = &player->bitmaps[player->bitmap_count++];
		bitmap->start = start;
		bitmap->end = end;
		bitmap->x = rect->x;
		bitmap->y = rect->y;
		bitmap->w = rect->w;
		bitmap->h = rect->h;
		bitmap->reference_width = reference_width;
		bitmap->reference_height = reference_height;
		bitmap->rgba = rgba;
		rgba = NULL;
	}

	pthread_mutex_unlock(&player->ass_lock);
	av_free(rgba);
}

static void decode_subtitle(HxFFmpegPlayer *player, AVPacket *packet, int64_t pts, int64_t duration)
{
	AVSubtitle subtitle;
	int got = 0;

	if (avcodec_decode_subtitle2(player->subtitle_codec, &subtitle, &got, packet) < 0 || !got)
		return;

	/* Pictures with no end (PGS) last until the next one */
	const int64_t start = pts + (int64_t)subtitle.start_display_time * 1000;
	const int64_t end = subtitle.end_display_time > subtitle.start_display_time && subtitle.end_display_time != UINT32_MAX
		? pts + (int64_t)subtitle.end_display_time * 1000
		: pts + (duration > 0 ? duration : player->subtitle_bitmap ? INT64_MAX / 2 : 5000000);

	if (player->subtitle_bitmap)
	{
		pthread_mutex_lock(&player->ass_lock);

		for (int i = 0; i < player->bitmap_count; i++)
		{
			if (player->bitmaps[i].start < start && player->bitmaps[i].end > start)
				player->bitmaps[i].end = start;
		}

		pthread_mutex_unlock(&player->ass_lock);
	}

	for (unsigned i = 0; i < subtitle.num_rects; i++)
	{
		const AVSubtitleRect *rect = subtitle.rects[i];
		char *text = NULL;

		if (rect->type == SUBTITLE_ASS && rect->ass)
		{
			text = ass_to_text(rect->ass);

			pthread_mutex_lock(&player->ass_lock);

			if (player->ass_track)
				ass_process_chunk(player->ass_track, rect->ass, (int)strlen(rect->ass), start / 1000, (end - start) / 1000);

			pthread_mutex_unlock(&player->ass_lock);
		}
		else if (rect->type == SUBTITLE_TEXT && rect->text)
			text = av_strdup(rect->text);
		else if (rect->type == SUBTITLE_BITMAP)
			add_bitmap(player, rect, start, end);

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

#ifndef __EMSCRIPTEN__
/*
 * FFmpeg checks no certificate unless told to. Schannel (Windows) and SecureTransport (Apple) check against the system's
 * store; mbedTLS (Linux) against the system's bundle, where there is one. Android keeps its authorities one file each,
 * which FFmpeg's mbedTLS code can not read, so it does not check there yet.
 */
/* A CA bundle for https to check servers against, where the system has none FFmpeg can read (Android) */
static char *ca_file = NULL;

static void set_tls_options(AVDictionary **options)
{
#if defined(_WIN32) || defined(__APPLE__)
	av_dict_set(options, \"tls_verify\", \"1\", 0);
#else
	if (ca_file)
	{
		av_dict_set(options, \"ca_file\", ca_file, 0);
		av_dict_set(options, \"tls_verify\", \"1\", 0);
		return;
	}
#endif
#if defined(__linux__) && !defined(__ANDROID__)
	static const char *const bundles[] = {
		\"/etc/ssl/certs/ca-certificates.crt\",
		\"/etc/pki/tls/certs/ca-bundle.crt\",
		\"/etc/ssl/ca-bundle.pem\",
		\"/etc/pki/tls/cacert.pem\",
		\"/etc/ssl/cert.pem\",
	};

	for (size_t i = 0; i < sizeof(bundles) / sizeof(bundles[0]); i++)
	{
		FILE *file = fopen(bundles[i], \"rb\");

		if (file)
		{
			fclose(file);
			av_dict_set(options, \"ca_file\", bundles[i], 0);
			av_dict_set(options, \"tls_verify\", \"1\", 0);
			return;
		}
	}
#endif
}

/* FFmpeg reads only http_proxy, so an https URL also takes https_proxy, as curl does. no_proxy still applies */
static void set_proxy_options(const char *url, AVDictionary **options)
{
	if (strncmp(url, \"https://\", 8) != 0)
		return;

	const char *proxy = getenv(\"https_proxy\");

	if (!proxy || !*proxy)
		proxy = getenv(\"HTTPS_PROXY\");

	if (proxy && strncmp(proxy, \"http://\", 7) == 0)
		av_dict_set(options, \"http_proxy\", proxy, 0);
}

/* What a playlist or manifest (HLS, DASH) opens, its segments, with the options the player opens URLs with: from a
   file (a path or a file: URL), files and the web; from anywhere else, only the web */
static int open_nested(AVFormatContext *format, AVIOContext **pb, const char *url, int flags, AVDictionary **options)
{
	HxFFmpegPlayer *player = (HxFFmpegPlayer *)format->opaque;
	AVDictionary *merged = NULL;

	if (options)
		av_dict_copy(&merged, *options, 0);

	const int local = player->source == SOURCE_FILE || (player->source == SOURCE_URL && av_strncasecmp(player->path, \"file:\", 5) == 0);
	av_dict_set(&merged, \"protocol_whitelist\", local ? \"file,http,https,tcp,tls\" : \"http,https,tcp,tls\", 0);
	av_dict_set(&merged, \"reconnect\", \"1\", AV_DICT_DONT_OVERWRITE);
	av_dict_set(&merged, \"reconnect_on_network_error\", \"1\", AV_DICT_DONT_OVERWRITE);
	av_dict_set(&merged, \"reconnect_delay_max\", \"5\", AV_DICT_DONT_OVERWRITE);
	av_dict_set(&merged, \"rw_timeout\", \"15000000\", AV_DICT_DONT_OVERWRITE);
	set_tls_options(&merged);
	set_proxy_options(url, &merged);

	const int result = avio_open2(pb, url, flags, &format->interrupt_callback, &merged);

	if (options)
	{
		av_dict_free(options);
		*options = merged;
	}
	else
		av_dict_free(&merged);

	return result;
}
#endif

/* Stops FFmpeg waiting on the network once the player is closing */
static int interrupted(void *opaque)
{
	return *(volatile int *)&((HxFFmpegPlayer *)opaque)->quit;
}

static int open_io(HxFFmpegPlayer *player);

static int open_input(HxFFmpegPlayer *player)
{
	player->format = avformat_alloc_context();

	if (!player->format)
		return AVERROR(ENOMEM);

	player->format->interrupt_callback.callback = interrupted;
	player->format->interrupt_callback.opaque = player;
#ifndef __EMSCRIPTEN__
	player->format->opaque = player;
	player->format->io_open = open_nested;
#endif

	int result;
#ifdef HXFFMPEG_DEVICES
	if (player->source == SOURCE_DEVICE)
	{
		AVDictionary *options = NULL;
		av_dict_parse_string(&options, player->device_options, \"=\", \":\", 0);
		result = avformat_open_input(&player->format, player->path, player->device, &options);
		av_dict_free(&options);
	}
	else
#endif
		result = open_io(player);

	if (result < 0)
		return result;

	if ((result = avformat_find_stream_info(player->format, NULL)) < 0)
		return result;

	/* A device stamps frames with the wall clock: its time starts at 0 */
	if (player->source == SOURCE_DEVICE && player->format->start_time != AV_NOPTS_VALUE)
		player->loop_offset = -player->format->start_time;

	player->video_stream = av_find_best_stream(player->format, AVMEDIA_TYPE_VIDEO, -1, -1, NULL, 0);

	for (unsigned i = 0; i < player->format->nb_streams; i++)
	{
		AVStream *stream = player->format->streams[i];
		stream->discard = (int)i == player->video_stream ? AVDISCARD_DEFAULT : AVDISCARD_ALL;

		if (stream->codecpar->codec_type == AVMEDIA_TYPE_AUDIO && player->audio_stream_count < MAX_TRACKS)
			player->audio_streams[player->audio_stream_count++] = (int)i;
#ifdef HXFFMPEG_LIBASS
		else if (stream->codecpar->codec_type == AVMEDIA_TYPE_SUBTITLE && player->subtitle_stream_count < MAX_TRACKS)
			player->subtitle_streams[player->subtitle_stream_count++] = (int)i;
#endif
	}

	pthread_mutex_lock(&player->lock);
	player->audio_track = pick_track(player->format, player->audio_streams, player->audio_stream_count, player->audio_language, 0);
	player->subtitle_track = pick_track(player->format, player->subtitle_streams, player->subtitle_stream_count, player->subtitle_language, -1);
	player->length = player->format->duration != AV_NOPTS_VALUE ? player->format->duration / 1000 : -1;
	player->seekable = player->avio && (player->avio->seekable & AVIO_SEEKABLE_NORMAL) != 0;
	pthread_mutex_unlock(&player->lock);

	if (player->audio_track >= 0)
		player->format->streams[player->audio_streams[player->audio_track]]->discard = AVDISCARD_DEFAULT;

	if (player->subtitle_track >= 0)
		player->format->streams[player->subtitle_streams[player->subtitle_track]]->discard = AVDISCARD_DEFAULT;

	if (player->audio_track >= 0 && (result = open_audio(player)) < 0)
	{
		/* Plays without sound rather than not at all */
		char reason[AV_ERROR_MAX_STRING_SIZE];
		av_strerror(result, reason, sizeof(reason));
		av_log(NULL, AV_LOG_WARNING, \"hxffmpeg: no audio: %s\\n\", reason);
		player->audio_track = -1;
	}

	if (player->subtitle_stream_count > 0)
		open_ass(player);

	if (player->subtitle_track >= 0 && open_subtitles(player) < 0)
		player->subtitle_track = -1;

	pthread_mutex_lock(&player->lock);

	if (player->video_stream >= 0)
	{
		const AVCodecParameters *parameters = player->format->streams[player->video_stream]->codecpar;
		player->width = parameters->width;
		player->height = parameters->height;
		web_codec_for(player, parameters);
		gpu_codec_for(player, parameters);

		if (player->video_filter[0])
		{
#ifdef HXFFMPEG_FILTERS
			/* Decoders outside FFmpeg skip the graph */
			player->web_codec[0] = '\\0';
			player->gpu_codec = -1;

			/* The size the graph gives frames in memory; a graph that wants hardware frames keeps the stream's */
			const int built = build_video_graph(player, parameters->width, parameters->height, parameters->format,
				player->format->streams[player->video_stream]->sample_aspect_ratio, NULL);

			if (built >= 0)
			{
				player->width = av_buffersink_get_w(player->video_sink);
				player->height = av_buffersink_get_h(player->video_sink);
			}

			free_video_graph(player);

			if (built == AVERROR_FILTER_NOT_FOUND)
			{
				av_log(NULL, AV_LOG_ERROR, \"hxffmpeg: video filter \\\"%s\\\" has a filter this build lacks\\n\", player->video_filter);
				pthread_mutex_unlock(&player->lock);
				return built;
			}
#else
			av_log(NULL, AV_LOG_WARNING, \"hxffmpeg: built without HXFFMPEG_FILTERS, the video filter is left out\\n\");
#endif
		}
		push_event(player, HXFFMPEG_EVENT_VIDEO_FORMAT);
	}

	if (player->length >= 0)
		push_event(player, HXFFMPEG_EVENT_LENGTH_CHANGED);

	player->state = STATE_READY;
	pthread_cond_broadcast(&player->cond);
	pthread_mutex_unlock(&player->lock);
	return 0;
}

/* A file, memory or a URL, through the player's own I/O */
static int open_io(HxFFmpegPlayer *player)
{
	uint8_t *buffer = (uint8_t *)av_malloc(AVIO_BUFFER_SIZE);

	if (!buffer)
		return AVERROR(ENOMEM);

	if (player->source == SOURCE_FILE)
	{
		player->file = fopen(player->path, \"rb\");

		if (!player->file)
		{
			av_free(buffer);
			return AVERROR(ENOENT);
		}

		player->avio = avio_alloc_context(buffer, AVIO_BUFFER_SIZE, 0, player, file_read, NULL, file_seek);
	}
	else if (player->source == SOURCE_URL)
	{
#ifdef __EMSCRIPTEN__
		/* The first block says whether the server takes ranges, and the size */
		const int result = url_fetch(player, 0);

		if (result < 0)
		{
			av_free(buffer);
			return result == AVERROR_EOF ? AVERROR_INVALIDDATA : result;
		}

		player->avio = avio_alloc_context(buffer, AVIO_BUFFER_SIZE, 0, player, url_read, NULL, url_seek);
#else
		/* FFmpeg's http protocol, which seeks with Range requests and reconnects when a connection drops */
		av_free(buffer);

		AVDictionary *options = NULL;
		av_dict_set(&options, \"reconnect\", \"1\", 0);
		av_dict_set(&options, \"reconnect_on_network_error\", \"1\", 0);
		av_dict_set(&options, \"reconnect_delay_max\", \"5\", 0);
		av_dict_set(&options, \"rw_timeout\", \"15000000\", 0);
		set_tls_options(&options);
		set_proxy_options(player->path, &options);

		const int result = avio_open2(&player->avio, player->path, AVIO_FLAG_READ, &player->format->interrupt_callback, &options);
		av_dict_free(&options);

		if (result < 0)
			return result;

		player->avio_opened = 1;
#endif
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

	/* The name only helps FFmpeg guess the format */
	return avformat_open_input(&player->format, player->path ? player->path : \"\", NULL, NULL);
}

/* Worker: the main loop, with the lock held between steps */

static void handle_seek(HxFFmpegPlayer *player)
{
	const int64_t target = player->seek_target;
	player->seek_request = 0;
	player->eof = 0;
	player->loop_offset = 0;
	player->last_end = 0;
	queue_clear(&player->video_queue);
	queue_clear(&player->audio_queue);

	if (player->audio_fifo)
		av_audio_fifo_reset(player->audio_fifo);

	player->audio_fifo_pts = -1;
	clear_cues(player);

	pthread_mutex_unlock(&player->lock);

	avformat_seek_file(player->format, -1, INT64_MIN, target, target, 0);

	if (player->audio_codec)
		avcodec_flush_buffers(player->audio_codec);

#ifdef HXFFMPEG_FILTERS
	avfilter_graph_free(&player->audio_graph);
#endif

	if (player->subtitle_codec)
		avcodec_flush_buffers(player->subtitle_codec);

	flush_ass(player);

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

	if (player->video_queue.count >= READ_AHEAD_MAX_PACKETS)
		return 0;

	if (player->video_stream >= 0 && player->video_queue.duration < READ_AHEAD_VIDEO_US)
		return 1;

	if (player->audio_codec && player->audio_fifo && player->audio_rate > 0)
	{
		const int64_t buffered = (int64_t)av_audio_fifo_size(player->audio_fifo) * 1000000 / player->audio_rate + player->audio_queue.duration;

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
			fail(player, \"Can not read the media\", result);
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

			if (player->subtitle_codec)
				avcodec_flush_buffers(player->subtitle_codec);

			flush_ass(player);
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
		queue_push(&player->video_queue, player->serial, packet, pts, duration > 0 ? duration : 33333);
		pthread_cond_broadcast(&player->cond);
	}
	else if (player->audio_track >= 0 && packet->stream_index == player->audio_streams[player->audio_track] && player->audio_codec)
	{
		if (player->audio_mode == AUDIO_MODE_SOFTWARE && player->audio_queue.count == 0)
		{
			pthread_mutex_unlock(&player->lock);
			decode_audio(player, packet, offset);
			pthread_mutex_lock(&player->lock);
		}
		else if (queue_push(&player->audio_queue, player->serial, packet, pts, duration > 0 ? duration : 20000) >= 0)
			player->audio_queue.items[(player->audio_queue.head + player->audio_queue.count - 1) % player->audio_queue.capacity].offset = offset;
	}
	else if (player->subtitle_track >= 0 && packet->stream_index == player->subtitle_streams[player->subtitle_track] && player->subtitle_codec)
	{
		pthread_mutex_unlock(&player->lock);
		decode_subtitle(player, packet, pts, duration);
		pthread_mutex_lock(&player->lock);
	}

	av_packet_unref(packet);
}

/* Audio packets queued for WebCodecs, decoded by FFmpeg after all, one at a time */
static void drain_audio_queue(HxFFmpegPlayer *player)
{
	Packet packet;

	if (!queue_pop(&player->audio_queue, &packet))
		return;

	if (packet.serial == player->serial && player->audio_codec)
	{
		pthread_mutex_unlock(&player->lock);
		decode_audio(player, packet.packet, packet.offset);
		pthread_mutex_lock(&player->lock);
	}

	av_packet_free(&packet.packet);
}

static void *worker_main(void *opaque)
{
	HxFFmpegPlayer *player = (HxFFmpegPlayer *)opaque;
	const int result = open_input(player);

	pthread_mutex_lock(&player->lock);

	if (result < 0)
	{
		fail(player, \"Can not open the media\", result);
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
		else if (player->audio_mode == AUDIO_MODE_SOFTWARE && player->audio_queue.count > 0)
			drain_audio_queue(player);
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

static int keeps_frame(const AVFrame *frame);
static void free_interop(HxFFmpegPlayer *player);

/* The matrix and range flags of a YUV frame */
static int colour_flags(const AVFrame *frame, int height, int squeezed)
{
	int flags = 0;

	if (frame->colorspace == AVCOL_SPC_BT709 || (frame->colorspace == AVCOL_SPC_UNSPECIFIED && height > 576))
		flags |= FRAME_BT709;
	else if (frame->colorspace == AVCOL_SPC_BT2020_NCL || frame->colorspace == AVCOL_SPC_BT2020_CL)
		flags |= FRAME_BT2020;

	if (frame->color_range == AVCOL_RANGE_JPEG && !squeezed)
		flags |= FRAME_FULL_RANGE;

	return flags;
}

int hxffmpeg_hardware = 1;

/* Decoders and devices to try before the defaults, as names separated by commas (Player.decoders, Player.hardwareDevices) */
char hxffmpeg_decoders[256];
char hxffmpeg_devices[256];

static const enum AVHWDeviceType hardware_types[] = {
#if defined(_WIN32)
	AV_HWDEVICE_TYPE_D3D11VA,
	AV_HWDEVICE_TYPE_D3D12VA,
	AV_HWDEVICE_TYPE_DXVA2,
	AV_HWDEVICE_TYPE_CUDA,
	AV_HWDEVICE_TYPE_VULKAN,
	/* Microsoft's VA-on-D3D12, when va.dll is installed */
	AV_HWDEVICE_TYPE_VAAPI,
#elif defined(__APPLE__)
	AV_HWDEVICE_TYPE_VIDEOTOOLBOX,
#elif defined(__ANDROID__)
	/* After MediaCodec, which stage 0 takes */
	AV_HWDEVICE_TYPE_VULKAN,
#elif !defined(__EMSCRIPTEN__)
	AV_HWDEVICE_TYPE_VAAPI,
	AV_HWDEVICE_TYPE_CUDA,
	AV_HWDEVICE_TYPE_VULKAN,
	AV_HWDEVICE_TYPE_VDPAU,
#endif
	AV_HWDEVICE_TYPE_NONE
};

/* Decoders are tried in stages: the ones asked for and the system's own (0), each hardware device, the wrappers
   of boards' decoders (V4L2, Rockchip, Raspberry Pi), then FFmpeg's in software */
#define MAX_DEVICES 8
#define STAGE_WRAPPER (MAX_DEVICES + 1)
#define STAGE_SOFTWARE (MAX_DEVICES + 2)
#define IS_DEVICE_STAGE(stage) ((stage) >= 1 && (stage) <= MAX_DEVICES)

/* The `index`th name in a list separated by commas, into `out` */
static int list_item(const char *list, int index, char *out, size_t size)
{
	while (list && *list)
	{
		const char *end = strchr(list, ',');
		const size_t length = end ? (size_t)(end - list) : strlen(list);

		if (index-- == 0)
		{
			if (length >= size)
				return 0;

			memcpy(out, list, length);
			out[length] = 0;
			return length > 0;
		}

		list = end ? end + 1 : NULL;
	}

	return 0;
}

/* The device of a device stage: the ones asked for, else the defaults */
static enum AVHWDeviceType stage_device(int index)
{
	const char *asked = getenv(\"HXFFMPEG_HWDEVICES\");
	char name[32];

	if (!asked || !*asked)
		asked = hxffmpeg_devices;

	if (*asked)
		return list_item(asked, index, name, sizeof(name)) ? av_hwdevice_find_type_by_name(name) : AV_HWDEVICE_TYPE_NONE;

	return index < (int)(sizeof(hardware_types) / sizeof(*hardware_types)) ? hardware_types[index] : AV_HWDEVICE_TYPE_NONE;
}

/* Packets since the last keyframe, sent again to the next decoder when one fails */
#define GOP_LIMIT (64 * 1024 * 1024)

typedef struct Gop
{
	AVPacket **packets;
	int count;
	int capacity;
	size_t bytes;
	int overflow;
} Gop;

static void gop_clear(Gop *gop)
{
	for (int i = 0; i < gop->count; i++)
		av_packet_free(&gop->packets[i]);

	gop->count = 0;
	gop->bytes = 0;
	gop->overflow = 0;
}

static void gop_add(Gop *gop, const AVPacket *packet)
{
	if (packet->flags & AV_PKT_FLAG_KEY)
		gop_clear(gop);

	if (gop->overflow)
		return;

	if (gop->bytes + (size_t)packet->size > GOP_LIMIT)
	{
		gop_clear(gop);
		gop->overflow = 1;
		return;
	}

	if (gop->count == gop->capacity)
	{
		const int capacity = gop->capacity ? gop->capacity * 2 : 64;
		AVPacket **packets = (AVPacket **)av_realloc_array(gop->packets, (size_t)capacity, sizeof(AVPacket *));

		if (!packets)
		{
			gop_clear(gop);
			gop->overflow = 1;
			return;
		}

		gop->packets = packets;
		gop->capacity = capacity;
	}

	AVPacket *copy = av_packet_clone(packet);

	if (!copy)
	{
		gop_clear(gop);
		gop->overflow = 1;
		return;
	}

	gop->packets[gop->count++] = copy;
	gop->bytes += (size_t)packet->size;
}

static enum AVPixelFormat pick_format(AVCodecContext *context, const enum AVPixelFormat *formats)
{
	const HxFFmpegPlayer *player = (const HxFFmpegPlayer *)context->opaque;

	for (const enum AVPixelFormat *format = formats; *format != AV_PIX_FMT_NONE; format++)
	{
		if (*format == player->hardware_format)
			return *format;
	}

	/* The device turned the stream down: these frames come out in software, and the player moves on */
	for (const enum AVPixelFormat *format = formats; *format != AV_PIX_FMT_NONE; format++)
	{
		if (!(av_pix_fmt_desc_get(*format)->flags & AV_PIX_FMT_FLAG_HWACCEL))
			return *format;
	}

	return AV_PIX_FMT_NONE;
}

/* A decoder of the system's own, such as MediaCodec */
/* A decoder for `id` that wraps `wrapper`, such as v4l2m2m */
static const AVCodec *wrapper_decoder(enum AVCodecID id, const char *wrapper)
{
	void *iterator = NULL;
	const AVCodec *codec;

	while ((codec = av_codec_iterate(&iterator)))
	{
		if (codec->id == id && codec->wrapper_name && !strcmp(codec->wrapper_name, wrapper) && av_codec_is_decoder(codec))
			return codec;
	}

	return NULL;
}

static const AVCodec *system_decoder(enum AVCodecID id)
{
	void *iterator = NULL;
	const AVCodec *codec;

	while ((codec = av_codec_iterate(&iterator)))
	{
		if (codec->id == id && codec->wrapper_name && !strcmp(codec->wrapper_name, \"mediacodec\") && av_codec_is_decoder(codec))
			return codec;
	}

	return NULL;
}

static int open_video(HxFFmpegPlayer *player, const AVCodec *codec, enum AVHWDeviceType type)
{
	const AVCodecHWConfig *config = NULL;

	if (type != AV_HWDEVICE_TYPE_NONE)
	{
		for (int i = 0; (config = avcodec_get_hw_config(codec, i)); i++)
		{
			if ((config->methods & AV_CODEC_HW_CONFIG_METHOD_HW_DEVICE_CTX) && config->device_type == type)
				break;
		}

		if (!config)
			return AVERROR(ENOSYS);
	}

	AVCodecContext *context = avcodec_alloc_context3(codec);

	if (!context)
		return AVERROR(ENOMEM);

	int result = avcodec_parameters_to_context(context, player->format->streams[player->video_stream]->codecpar);
	const int cpus = av_cpu_count();
	context->thread_count = cpus > 4 ? 4 : (cpus > 1 ? cpus : 1);
	context->thread_type = FF_THREAD_FRAME | FF_THREAD_SLICE;
	context->pkt_timebase = AV_TIME_BASE_Q;
	player->hardware_format = config ? config->pix_fmt : AV_PIX_FMT_NONE;

	if (result >= 0 && config)
	{
		result = av_hwdevice_ctx_create(&context->hw_device_ctx, type, NULL, NULL, 0);
		context->opaque = player;
		/* Frames kept in the slots are surfaces the decoder can not use meanwhile */
		context->extra_hw_frames = FRAME_SLOTS + 1;
		context->get_format = pick_format;
	}

	if (result >= 0)
		result = avcodec_open2(context, codec, NULL);

	if (result < 0)
	{
		avcodec_free_context(&context);
		return result;
	}

	player->video_codec = context;
	player->video_surface = 0;
	return 0;
}

#ifdef __ANDROID__
/* MediaCodec renders into an AImageReader's window; the reader's buffers are GPU images. Its API is 26's, looked up */
#define READER_FORMAT_PRIVATE 0x22
#define READER_USAGE_GPU_SAMPLED_IMAGE 0x100ULL

typedef struct ReaderApi
{
	media_status_t (*NewWithUsage)(int32_t, int32_t, int32_t, uint64_t, int32_t, AImageReader **);
	media_status_t (*GetWindow)(AImageReader *, ANativeWindow **);
	media_status_t (*AcquireLatestImage)(AImageReader *, AImage **);
	void (*Delete)(AImageReader *);
	void (*ImageDelete)(AImage *);
	media_status_t (*GetHardwareBuffer)(const AImage *, AHardwareBuffer **);
	media_status_t (*GetCropRect)(const AImage *, AImageCropRect *);
	media_status_t (*GetWidth)(const AImage *, int32_t *);
	media_status_t (*GetHeight)(const AImage *, int32_t *);
	int loaded;
} ReaderApi;

static ReaderApi reader_api;
static pthread_once_t reader_once = PTHREAD_ONCE_INIT;

static void load_reader_api(void)
{
	void *library = dlopen(\"libmediandk.so\", RTLD_NOW | RTLD_LOCAL);

	if (!library)
		return;

	*(void **)&reader_api.NewWithUsage = dlsym(library, \"AImageReader_newWithUsage\");
	*(void **)&reader_api.GetWindow = dlsym(library, \"AImageReader_getWindow\");
	*(void **)&reader_api.AcquireLatestImage = dlsym(library, \"AImageReader_acquireLatestImage\");
	*(void **)&reader_api.Delete = dlsym(library, \"AImageReader_delete\");
	*(void **)&reader_api.ImageDelete = dlsym(library, \"AImage_delete\");
	*(void **)&reader_api.GetHardwareBuffer = dlsym(library, \"AImage_getHardwareBuffer\");
	*(void **)&reader_api.GetCropRect = dlsym(library, \"AImage_getCropRect\");
	*(void **)&reader_api.GetWidth = dlsym(library, \"AImage_getWidth\");
	*(void **)&reader_api.GetHeight = dlsym(library, \"AImage_getHeight\");
	reader_api.loaded = reader_api.NewWithUsage && reader_api.GetWindow && reader_api.AcquireLatestImage && reader_api.Delete &&
		reader_api.ImageDelete && reader_api.GetHardwareBuffer && reader_api.GetCropRect && reader_api.GetWidth && reader_api.GetHeight;
}

/* The system's decoder, drawing into the reader's window: its frames are AV_PIX_FMT_MEDIACODEC */
static int open_video_surface(HxFFmpegPlayer *player, const AVCodec *codec)
{
	pthread_once(&reader_once, load_reader_api);

	if (!reader_api.loaded)
		return AVERROR(ENOSYS);

	const AVCodecParameters *parameters = player->format->streams[player->video_stream]->codecpar;

	/* One reader for the media: an image from it may still be on screen */
	if (!player->reader && reader_api.NewWithUsage(parameters->width, parameters->height, READER_FORMAT_PRIVATE,
								 READER_USAGE_GPU_SAMPLED_IMAGE, 4, (AImageReader **)&player->reader) != AMEDIA_OK)
	{
		player->reader = NULL;
		return AVERROR(ENOSYS);
	}

	ANativeWindow *window = NULL;

	if (reader_api.GetWindow((AImageReader *)player->reader, &window) != AMEDIA_OK || !window)
		return AVERROR(ENOSYS);

	AVBufferRef *device = av_hwdevice_ctx_alloc(AV_HWDEVICE_TYPE_MEDIACODEC);

	if (!device)
		return AVERROR(ENOMEM);

	((AVMediaCodecDeviceContext *)((AVHWDeviceContext *)device->data)->hwctx)->native_window = window;
	int result = av_hwdevice_ctx_init(device);
	AVCodecContext *context = result >= 0 ? avcodec_alloc_context3(codec) : NULL;

	if (!context)
	{
		av_buffer_unref(&device);
		return result < 0 ? result : AVERROR(ENOMEM);
	}

	result = avcodec_parameters_to_context(context, parameters);
	context->pkt_timebase = AV_TIME_BASE_Q;
	context->hw_device_ctx = device;
	context->opaque = player;
	context->get_format = pick_format;
	player->hardware_format = AV_PIX_FMT_MEDIACODEC;

	if (result >= 0)
		result = avcodec_open2(context, codec, NULL);

	if (result < 0)
	{
		avcodec_free_context(&context);
		return result;
	}

	player->video_codec = context;
	player->video_surface = 1;
	return 0;
}

static void free_reader(HxFFmpegPlayer *player)
{
	if (player->reader)
		reader_api.Delete((AImageReader *)player->reader);

	player->reader = NULL;
}
#endif

/* Opens the first decoder that opens, from `stage` on */
static int open_video_from(HxFFmpegPlayer *player, int stage)
{
	const enum AVCodecID id = player->format->streams[player->video_stream]->codecpar->codec_id;
	const AVCodec *codec = avcodec_find_decoder(id);
	int result = AVERROR_DECODER_NOT_FOUND;

	const int hardware = hxffmpeg_hardware && !getenv(\"HXFFMPEG_NO_HARDWARE\");

	for (; stage <= STAGE_SOFTWARE; stage++)
	{
		if (!hardware && stage > 0 && stage < STAGE_SOFTWARE)
			continue;

		if (stage == 0)
		{
			const char *asked = getenv(\"HXFFMPEG_DECODERS\");
			char name[64];

			if (!asked || !*asked)
				asked = hxffmpeg_decoders;

			for (int i = 0; result < 0 && list_item(asked, i, name, sizeof(name)); i++)
			{
				const AVCodec *named = avcodec_find_decoder_by_name(name);

				if (named && named->id == id)
					result = open_video(player, named, AV_HWDEVICE_TYPE_NONE);
			}

			const AVCodec *system = result < 0 && hardware ? system_decoder(id) : NULL;

			if (system)
			{
				result = AVERROR(ENOSYS);
#ifdef __ANDROID__
				if (player->zero_copy && !player->video_filter[0])
					result = open_video_surface(player, system);
#endif
				if (result < 0)
					result = open_video(player, system, AV_HWDEVICE_TYPE_NONE);
			}
		}
		else if (IS_DEVICE_STAGE(stage))
		{
			const enum AVHWDeviceType type = stage_device(stage - 1);

			if (!codec || type == AV_HWDEVICE_TYPE_NONE)
				continue;

			result = open_video(player, codec, type);
		}
		else if (stage == STAGE_WRAPPER)
		{
			static const char *const wrappers[] = {\"v4l2m2m\", \"rkmpp\", \"mmal\"};

			for (int i = 0; result < 0 && i < (int)(sizeof(wrappers) / sizeof(*wrappers)); i++)
			{
				const AVCodec *wrapper = wrapper_decoder(id, wrappers[i]);

				if (wrapper)
					result = open_video(player, wrapper, AV_HWDEVICE_TYPE_NONE);
			}
		}
		else
		{
			/* FFmpeg's own AV1 decoder only drives hardware */
			const AVCodec *software = id == AV_CODEC_ID_AV1 ? avcodec_find_decoder_by_name(\"libdav1d\") : NULL;

			if (!software && !(software = codec))
				continue;

			result = open_video(player, software, AV_HWDEVICE_TYPE_NONE);
		}

		if (result >= 0)
		{
			player->video_stage = stage;
			return 0;
		}
	}

	return result;
}

/* Video thread, without the lock: the decoder failed, so the next one takes over */
static int fall_back(HxFFmpegPlayer *player)
{
	pthread_mutex_lock(&player->lock);
	/* A decoder drawing into a window GL no longer takes opens again, giving pixels */
	const int again = player->video_surface && !player->zero_copy;
	pthread_mutex_unlock(&player->lock);

	if (!again && player->video_stage >= STAGE_SOFTWARE)
		return 0;

	avcodec_free_context(&player->video_codec);

	if (open_video_from(player, player->video_stage + (again ? 0 : 1)) < 0)
	{
		pthread_mutex_lock(&player->lock);
		fail(player, \"Can not decode the video\", AVERROR_DECODER_NOT_FOUND);
		pthread_mutex_unlock(&player->lock);
		return 0;
	}

	pthread_mutex_lock(&player->lock);
	player->hardware_frames = 0;
	pthread_mutex_unlock(&player->lock);
	return 1;
}

/* Video thread, without the lock: a frame into a free slot, kept on the GPU or converted. -1 when the decoder should give way */
static int deliver_video(HxFFmpegPlayer *player, AVFrame *frame, AVFrame *transfer, int serial, int64_t pts, int filtered)
{
		const AVFrame *source = frame;

		pthread_mutex_lock(&player->lock);
		/* Subtitles are drawn over RGBA, and a graph's frames go through memory */
		const int keep = !filtered && player->zero_copy && player->subtitle_track < 0 && keeps_frame(frame);
		pthread_mutex_unlock(&player->lock);

		/* Only a window takes these: it no longer does */
		if (frame->format == AV_PIX_FMT_MEDIACODEC && !keep)
		{
			av_frame_unref(frame);
			return -1;
		}

		if (frame->hw_frames_ctx && !keep)
		{
			if (av_hwframe_transfer_data(transfer, frame, 0) < 0)
			{
				av_frame_unref(frame);
				return -1;
			}

			source = transfer;
		}

		pthread_mutex_lock(&player->lock);

		if (player->video_stage < STAGE_SOFTWARE)
			player->hardware_frames = 1;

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
		const int planar = player->planar && player->subtitle_track < 0;
		pthread_mutex_unlock(&player->lock);

		if (!drop && keep)
		{
			FrameSlot *target = &player->slots[slot];
			av_frame_unref(target->hw);
			av_frame_move_ref(target->hw, frame);

			pthread_mutex_lock(&player->lock);
			target->pts = pts;
			target->serial = serial;
			target->layout = FRAME_HARDWARE;
			target->ready = 1;
			pthread_mutex_unlock(&player->lock);
		}
		else if (!drop)
		{
			FrameSlot *target = &player->slots[slot];
			av_frame_unref(target->hw);
			const int width = player->width, height = player->height;
			player->scaler = sws_getCachedContext(player->scaler, source->width, source->height, (enum AVPixelFormat)source->format,
				width, height, planar ? AV_PIX_FMT_NV12 : AV_PIX_FMT_RGBA, SWS_BILINEAR, NULL, NULL, NULL);

			if (player->scaler)
			{
				uint8_t *planes[4] = {target->pixels, planar ? target->pixels + width * height : NULL, NULL, NULL};
				int strides[4] = {planar ? width : width * 4, planar ? (width + 1) / 2 * 2 : 0, 0, 0};
				sws_scale(player->scaler, (const uint8_t *const *)source->data, source->linesize, 0, source->height, planes, strides);

				int layout = FRAME_RGBA;

				if (planar)
				{
					/* sws carries the range through, but squeezes the JPEG formats to limited */
					const enum AVPixelFormat format = (enum AVPixelFormat)source->format;
					const int squeezed = format == AV_PIX_FMT_YUVJ420P || format == AV_PIX_FMT_YUVJ422P || format == AV_PIX_FMT_YUVJ444P;
					layout = FRAME_NV12 | colour_flags(source, height, squeezed);
				}

				pthread_mutex_lock(&player->lock);
				target->pts = pts;
				target->serial = serial;
				target->layout = layout;
				target->ready = 1;
				pthread_mutex_unlock(&player->lock);
			}
		}

		av_frame_unref(transfer);
		av_frame_unref(frame);
	return 0;
}

#ifdef HXFFMPEG_FILTERS
/* Video thread: a decoded frame through the graph, each frame it gives delivered */
static int filter_video(HxFFmpegPlayer *player, AVFrame *frame, AVFrame *transfer, int serial)
{
	if (player->video_filter_failed || (!player->filtered && !(player->filtered = av_frame_alloc())))
	{
		av_frame_unref(frame);
		return 0;
	}

	/* A graph that does not take hardware frames gets them in memory, which the next graph remembers */
	if (frame->hw_frames_ctx && player->cpu_filter)
	{
		if (av_hwframe_transfer_data(transfer, frame, 0) < 0 || av_frame_copy_props(transfer, frame) < 0)
		{
			av_frame_unref(transfer);
			av_frame_unref(frame);
			return -1;
		}

		av_frame_unref(frame);
		av_frame_move_ref(frame, transfer);
	}

	if (!player->video_graph || frame->width != player->video_graph_width || frame->height != player->video_graph_height
		|| frame->format != player->video_graph_format)
	{
		int result = build_video_graph(player, frame->width, frame->height, frame->format, frame->sample_aspect_ratio, frame->hw_frames_ctx);

		if (result < 0 && frame->hw_frames_ctx)
		{
			player->cpu_filter = 1;
			return filter_video(player, frame, transfer, serial);
		}

		if (result < 0)
		{
			char reason[AV_ERROR_MAX_STRING_SIZE];
			av_strerror(result, reason, sizeof(reason));
			av_log(NULL, AV_LOG_ERROR, \"hxffmpeg: video filter \\\"%s\\\" failed: %s\\n\", player->video_filter, reason);
			pthread_mutex_lock(&player->lock);
			fail(player, \"Can not filter the video\", result);
			pthread_mutex_unlock(&player->lock);
			player->video_filter_failed = 1;
			av_frame_unref(frame);
			return 0;
		}
	}

	frame->pts = frame->best_effort_timestamp;

	if (av_buffersrc_add_frame(player->video_source, frame) < 0)
		av_frame_unref(frame);

	const AVRational base = av_buffersink_get_time_base(player->video_sink);

	while (av_buffersink_get_frame(player->video_sink, player->filtered) >= 0)
	{
		const int64_t pts = player->filtered->pts != AV_NOPTS_VALUE ? av_rescale_q(player->filtered->pts, base, AV_TIME_BASE_Q) : 0;

		if (deliver_video(player, player->filtered, transfer, serial, pts, 1) < 0)
			av_frame_unref(player->filtered);
	}

	return 0;
}
#endif

static void *video_worker_main(void *opaque)
{
	HxFFmpegPlayer *player = (HxFFmpegPlayer *)opaque;
	AVFrame *frame = av_frame_alloc();
	AVFrame *transfer = av_frame_alloc();
	Gop gop = {NULL, 0, 0, 0, 0};
	int serial = -1;
	int replay = -1;
	int wait_key = 0;
	int since_frame = 0;
	int64_t last_pts = AV_NOPTS_VALUE;
	int64_t skip_through = AV_NOPTS_VALUE;

	pthread_mutex_lock(&player->lock);

	while (!player->quit && player->video_codec)
	{
		Packet packet;
		int replayed = 0;

		if (replay >= 0 && replay < gop.count && serial == player->serial)
		{
			packet.packet = av_packet_clone(gop.packets[replay++]);
			packet.serial = serial;
			packet.pts = packet.packet ? packet.packet->pts : 0;
			replayed = 1;
		}
		else if (!queue_pop(&player->video_queue, &packet))
		{
			replay = -1;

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
		else
			replay = -1;

		if (packet.serial != serial)
		{
			serial = packet.serial;
			pthread_mutex_unlock(&player->lock);
			avcodec_flush_buffers(player->video_codec);
#ifdef HXFFMPEG_FILTERS
			free_video_graph(player);
#endif
			gop_clear(&gop);
			wait_key = 0;
			since_frame = 0;
			last_pts = AV_NOPTS_VALUE;
			skip_through = AV_NOPTS_VALUE;
			pthread_mutex_lock(&player->lock);
		}

		pthread_mutex_unlock(&player->lock);

		int failed = 0;

		if (packet.packet)
		{
			if (!replayed)
			{
				/* The packet's own times, so the decoder's best_effort_timestamp lines up with them */
				packet.packet->pts = packet.pts;
				packet.packet->dts = AV_NOPTS_VALUE;
				packet.packet->time_base = AV_TIME_BASE_Q;
				gop_add(&gop, packet.packet);
			}

			if (wait_key && (packet.packet->flags & AV_PKT_FLAG_KEY))
				wait_key = 0;

			if (!wait_key)
			{
				const int sent = avcodec_send_packet(player->video_codec, packet.packet);
				failed = sent < 0 && sent != AVERROR(EAGAIN) && sent != AVERROR_EOF;
				since_frame++;
			}

			av_packet_free(&packet.packet);
		}

		int received = AVERROR(EAGAIN);

		while (!failed && (received = avcodec_receive_frame(player->video_codec, frame)) >= 0)
		{
			const int64_t pts = frame->best_effort_timestamp != AV_NOPTS_VALUE ? frame->best_effort_timestamp : 0;
			since_frame = 0;

			/* A device that turned the stream down: the next decoder may take it */
			if (IS_DEVICE_STAGE(player->video_stage) && !frame->hw_frames_ctx)
			{
				av_frame_unref(frame);
				failed = 1;
				break;
			}

			/* Shown already, by the decoder that failed */
			if (skip_through != AV_NOPTS_VALUE && pts <= skip_through)
			{
				av_frame_unref(frame);
				continue;
			}

			last_pts = pts;
#ifdef HXFFMPEG_FILTERS
			if (player->video_filter[0])
			{
				if (filter_video(player, frame, transfer, serial) < 0)
				{
					failed = 1;
					break;
				}

				continue;
			}
#endif

			if (deliver_video(player, frame, transfer, serial, pts, 0) < 0)
			{
				failed = 1;
				break;
			}
		}

		if (!failed && received != AVERROR(EAGAIN) && received != AVERROR_EOF)
			failed = 1;

		/* A hardware decoder that takes packets and gives nothing back */
		if (player->video_stage < STAGE_SOFTWARE && since_frame > 64)
			failed = 1;

		if (failed && player->video_stage < STAGE_SOFTWARE)
		{
			if (fall_back(player))
			{
				skip_through = last_pts;
				since_frame = 0;
				replay = gop.overflow ? -1 : 0;
				wait_key = gop.overflow;
			}
		}

		pthread_mutex_lock(&player->lock);

		if (!packet.packet && replay < 0 && player->eof && player->video_codec)
		{
			/* Drained; waits for a seek or the end */
			while (!player->quit && player->eof && player->video_queue.count == 0 && serial == player->serial)
				timed_wait(player, 10000);
		}
	}

	pthread_mutex_unlock(&player->lock);
	gop_clear(&gop);
	av_freep(&gop.packets);
	av_frame_free(&transfer);
	av_frame_free(&frame);
	return NULL;
}

/* Main thread, with the lock held */
static int start_software_video(HxFFmpegPlayer *player)
{
	player->hardware_frames = 0;

	const int result = open_video_from(player, 0);

	if (result < 0)
		return result;

	const int size = av_image_get_buffer_size(AV_PIX_FMT_RGBA, player->width, player->height, 1);

	for (int i = 0; i < FRAME_SLOTS; i++)
	{
		player->slots[i].pixels = (uint8_t *)av_malloc((size_t)size);
		player->slots[i].hw = av_frame_alloc();
		player->slots[i].ready = 0;

		if (!player->slots[i].pixels || !player->slots[i].hw)
			return AVERROR(ENOMEM);
	}

	player->shown_slot = -1;

	if (pthread_create(&player->video_worker, NULL, video_worker_main, player) != 0)
		return AVERROR(EAGAIN);

	player->video_worker_running = 1;
	return 0;
}

/* Hardware frames into GL */

#ifdef _WIN32
/* WGL_NV_DX_interop2: D3D11 frames go through the video processor into a BGRA texture GL shares, then one GPU copy into the
   video's texture. opengl32 is the renderer's: its functions are looked up, not linked */
#define INTEROP_READ_FRAMEBUFFER 0x8CA8
#define INTEROP_READ_FRAMEBUFFER_BINDING 0x8CAA
#define INTEROP_TEXTURE_2D 0x0DE1
#define INTEROP_TEXTURE_BINDING_2D 0x8069
#define INTEROP_COLOR_ATTACHMENT0 0x8CE0
#define INTEROP_FRAMEBUFFER_COMPLETE 0x8CD5
#define INTEROP_ACCESS_READ_ONLY 0x0000

typedef struct D3DInterop
{
	ID3D11Device *device;
	/* A device of the player's own, on this adapter */
	int own;
	LUID luid;
	ID3D11VideoDevice *video_device;
	ID3D11VideoContext *video_context;
	ID3D11VideoContext1 *video_context1;
	ID3D11VideoProcessorEnumerator *enumerator;
	ID3D11VideoProcessor *processor;
	ID3D11Texture2D *texture;
	ID3D11VideoProcessorOutputView *output;
	int in_width, in_height, width, height;
	DXGI_FORMAT in_format;
	HANDLE gl_device, gl_object;
	unsigned int gl_texture, gl_framebuffer;

	void(WINAPI *GetIntegerv)(unsigned int, int *);
	void(WINAPI *BindTexture)(unsigned int, unsigned int);
	void(WINAPI *GenTextures)(int, unsigned int *);
	void(WINAPI *DeleteTextures)(int, const unsigned int *);
	void(WINAPI *CopyTexSubImage2D)(unsigned int, int, int, int, int, int, int, int);
	void(WINAPI *GenFramebuffers)(int, unsigned int *);
	void(WINAPI *DeleteFramebuffers)(int, const unsigned int *);
	void(WINAPI *BindFramebuffer)(unsigned int, unsigned int);
	void(WINAPI *FramebufferTexture2D)(unsigned int, unsigned int, unsigned int, unsigned int, int);
	unsigned int(WINAPI *CheckFramebufferStatus)(unsigned int);
	HANDLE(WINAPI *DXOpenDevice)(void *);
	BOOL(WINAPI *DXCloseDevice)(HANDLE);
	HANDLE(WINAPI *DXRegisterObject)(HANDLE, void *, unsigned int, unsigned int, unsigned int);
	BOOL(WINAPI *DXUnregisterObject)(HANDLE, HANDLE);
	BOOL(WINAPI *DXLockObjects)(HANDLE, int, HANDLE *);
	BOOL(WINAPI *DXUnlockObjects)(HANDLE, int, HANDLE *);
} D3DInterop;

#define INTEROP_RELEASE(object) \\
	do \\
	{ \\
		if (object) \\
		{ \\
			(object)->Release(); \\
			(object) = NULL; \\
		} \\
	} while (0)

static void *gl_function(const char *name)
{
	HMODULE module = GetModuleHandleA(\"opengl32.dll\");

	if (!module)
		return NULL;

	void *function = (void *)GetProcAddress(module, name);

	if (!function)
	{
		typedef PROC(WINAPI * GetProc)(LPCSTR);
		GetProc get = (GetProc)(void *)GetProcAddress(module, \"wglGetProcAddress\");
		function = get ? (void *)get(name) : NULL;
		const intptr_t value = (intptr_t)function;

		if (value >= -1 && value <= 3)
			function = NULL;
	}

	return function;
}

static void d3d_release_processor(D3DInterop *interop)
{
	if (interop->gl_object)
	{
		interop->DXUnregisterObject(interop->gl_device, interop->gl_object);
		interop->gl_object = NULL;
	}

	if (interop->gl_framebuffer)
		interop->DeleteFramebuffers(1, &interop->gl_framebuffer);

	if (interop->gl_texture)
		interop->DeleteTextures(1, &interop->gl_texture);

	interop->gl_framebuffer = 0;
	interop->gl_texture = 0;
	INTEROP_RELEASE(interop->output);
	INTEROP_RELEASE(interop->texture);
	INTEROP_RELEASE(interop->processor);
	INTEROP_RELEASE(interop->enumerator);
	interop->width = interop->height = 0;
}

/* Main thread, with the renderer's GL context current */
static void d3d_free(D3DInterop *interop)
{
	if (!interop)
		return;

	d3d_release_processor(interop);

	if (interop->gl_device)
		interop->DXCloseDevice(interop->gl_device);

	INTEROP_RELEASE(interop->video_context1);
	INTEROP_RELEASE(interop->video_context);
	INTEROP_RELEASE(interop->video_device);
	INTEROP_RELEASE(interop->device);
	av_free(interop);
}

#define INTEROP_LOAD(field, name) \\
	if (!(*(void **)&interop->field = gl_function(name))) \\
		goto fail;

static D3DInterop *d3d_create(ID3D11Device *device)
{
	typedef HGLRC(WINAPI * CurrentContext)(void);
	CurrentContext current = (CurrentContext)gl_function(\"wglGetCurrentContext\");

	/* No desktop GL here, as with ANGLE */
	if (!current || !current())
		return NULL;

	D3DInterop *interop = (D3DInterop *)av_mallocz(sizeof(D3DInterop));

	if (!interop)
		return NULL;

	INTEROP_LOAD(GetIntegerv, \"glGetIntegerv\");
	INTEROP_LOAD(BindTexture, \"glBindTexture\");
	INTEROP_LOAD(GenTextures, \"glGenTextures\");
	INTEROP_LOAD(DeleteTextures, \"glDeleteTextures\");
	INTEROP_LOAD(CopyTexSubImage2D, \"glCopyTexSubImage2D\");
	INTEROP_LOAD(GenFramebuffers, \"glGenFramebuffers\");
	INTEROP_LOAD(DeleteFramebuffers, \"glDeleteFramebuffers\");
	INTEROP_LOAD(BindFramebuffer, \"glBindFramebuffer\");
	INTEROP_LOAD(FramebufferTexture2D, \"glFramebufferTexture2D\");
	INTEROP_LOAD(CheckFramebufferStatus, \"glCheckFramebufferStatus\");
	INTEROP_LOAD(DXOpenDevice, \"wglDXOpenDeviceNV\");
	INTEROP_LOAD(DXCloseDevice, \"wglDXCloseDeviceNV\");
	INTEROP_LOAD(DXRegisterObject, \"wglDXRegisterObjectNV\");
	INTEROP_LOAD(DXUnregisterObject, \"wglDXUnregisterObjectNV\");
	INTEROP_LOAD(DXLockObjects, \"wglDXLockObjectsNV\");
	INTEROP_LOAD(DXUnlockObjects, \"wglDXUnlockObjectsNV\");

	interop->device = device;
	device->AddRef();

	if (FAILED(device->QueryInterface(__uuidof(ID3D11VideoDevice), (void **)&interop->video_device)))
		goto fail;

	{
		ID3D11DeviceContext *context = NULL;
		device->GetImmediateContext(&context);
		const HRESULT result = context->QueryInterface(__uuidof(ID3D11VideoContext), (void **)&interop->video_context);

		if (SUCCEEDED(result) && FAILED(context->QueryInterface(__uuidof(ID3D11VideoContext1), (void **)&interop->video_context1)))
			interop->video_context1 = NULL;

		context->Release();

		if (FAILED(result))
			goto fail;
	}

	if (!(interop->gl_device = interop->DXOpenDevice(device)))
		goto fail;

	return interop;

fail:
	d3d_free(interop);
	return NULL;
}

static int d3d_setup_processor(D3DInterop *interop, int in_width, int in_height, DXGI_FORMAT in_format, int width, int height)
{
	if (interop->processor && interop->in_width == in_width && interop->in_height == in_height && interop->in_format == in_format &&
		interop->width == width && interop->height == height)
		return 1;

	d3d_release_processor(interop);

	D3D11_VIDEO_PROCESSOR_CONTENT_DESC content;
	memset(&content, 0, sizeof(content));
	content.InputFrameFormat = D3D11_VIDEO_FRAME_FORMAT_PROGRESSIVE;
	content.InputWidth = in_width;
	content.InputHeight = in_height;
	content.OutputWidth = width;
	content.OutputHeight = height;
	content.Usage = D3D11_VIDEO_USAGE_PLAYBACK_NORMAL;

	if (FAILED(interop->video_device->CreateVideoProcessorEnumerator(&content, &interop->enumerator)))
		return 0;

	UINT support = 0;

	if (FAILED(interop->enumerator->CheckVideoProcessorFormat(in_format, &support)) || !(support & D3D11_VIDEO_PROCESSOR_FORMAT_SUPPORT_INPUT))
		return 0;

	if (FAILED(interop->enumerator->CheckVideoProcessorFormat(DXGI_FORMAT_B8G8R8A8_UNORM, &support)) ||
		!(support & D3D11_VIDEO_PROCESSOR_FORMAT_SUPPORT_OUTPUT))
		return 0;

	if (FAILED(interop->video_device->CreateVideoProcessor(interop->enumerator, 0, &interop->processor)))
		return 0;

	D3D11_TEXTURE2D_DESC texture;
	memset(&texture, 0, sizeof(texture));
	texture.Width = width;
	texture.Height = height;
	texture.MipLevels = 1;
	texture.ArraySize = 1;
	texture.Format = DXGI_FORMAT_B8G8R8A8_UNORM;
	texture.SampleDesc.Count = 1;
	texture.Usage = D3D11_USAGE_DEFAULT;
	texture.BindFlags = D3D11_BIND_RENDER_TARGET | D3D11_BIND_SHADER_RESOURCE;

	D3D11_VIDEO_PROCESSOR_OUTPUT_VIEW_DESC view;
	memset(&view, 0, sizeof(view));
	view.ViewDimension = D3D11_VPOV_DIMENSION_TEXTURE2D;

	interop->GenTextures(1, &interop->gl_texture);

	/* Some drivers only share textures made shareable */
	for (int attempt = 0; attempt < 2 && !interop->gl_object; attempt++)
	{
		texture.MiscFlags = attempt ? D3D11_RESOURCE_MISC_SHARED : 0;
		INTEROP_RELEASE(interop->texture);

		if (FAILED(interop->device->CreateTexture2D(&texture, NULL, &interop->texture)))
			continue;

		interop->gl_object = interop->DXRegisterObject(interop->gl_device, interop->texture, interop->gl_texture, INTEROP_TEXTURE_2D,
			INTEROP_ACCESS_READ_ONLY);
	}

	if (!interop->gl_object ||
		FAILED(interop->video_device->CreateVideoProcessorOutputView(interop->texture, interop->enumerator, &view, &interop->output)))
		return 0;

	int framebuffer = 0;
	interop->GetIntegerv(INTEROP_READ_FRAMEBUFFER_BINDING, &framebuffer);
	interop->GenFramebuffers(1, &interop->gl_framebuffer);
	interop->DXLockObjects(interop->gl_device, 1, &interop->gl_object);
	interop->BindFramebuffer(INTEROP_READ_FRAMEBUFFER, interop->gl_framebuffer);
	interop->FramebufferTexture2D(INTEROP_READ_FRAMEBUFFER, INTEROP_COLOR_ATTACHMENT0, INTEROP_TEXTURE_2D, interop->gl_texture, 0);
	const int complete = interop->CheckFramebufferStatus(INTEROP_READ_FRAMEBUFFER) == INTEROP_FRAMEBUFFER_COMPLETE;
	interop->BindFramebuffer(INTEROP_READ_FRAMEBUFFER, (unsigned int)framebuffer);
	interop->DXUnlockObjects(interop->gl_device, 1, &interop->gl_object);

	if (!complete)
		return 0;

	interop->in_width = in_width;
	interop->in_height = in_height;
	interop->in_format = in_format;
	interop->width = width;
	interop->height = height;
	return 1;
}

static DXGI_COLOR_SPACE_TYPE d3d_color_space(const AVFrame *frame, int height)
{
	const int full = frame->color_range == AVCOL_RANGE_JPEG;

	if (frame->colorspace == AVCOL_SPC_BT2020_NCL || frame->colorspace == AVCOL_SPC_BT2020_CL)
	{
		if (frame->color_trc == AVCOL_TRC_SMPTE2084)
			return DXGI_COLOR_SPACE_YCBCR_STUDIO_G2084_LEFT_P2020;

		return full ? DXGI_COLOR_SPACE_YCBCR_FULL_G22_LEFT_P2020 : DXGI_COLOR_SPACE_YCBCR_STUDIO_G22_LEFT_P2020;
	}

	if (frame->colorspace == AVCOL_SPC_BT709 || (frame->colorspace == AVCOL_SPC_UNSPECIFIED && height > 576))
		return full ? DXGI_COLOR_SPACE_YCBCR_FULL_G22_LEFT_P709 : DXGI_COLOR_SPACE_YCBCR_STUDIO_G22_LEFT_P709;

	return full ? DXGI_COLOR_SPACE_YCBCR_FULL_G22_LEFT_P601 : DXGI_COLOR_SPACE_YCBCR_STUDIO_G22_LEFT_P601;
}

/* `source`, a texture of the interop's device, through the video processor into `target`; `locked` is the device FFmpeg
   shares, locked while the processor runs */
static int d3d_process(HxFFmpegPlayer *player, D3DInterop *interop, ID3D11Texture2D *source, UINT slice, const AVFrame *frame,
	unsigned int target, AVD3D11VADeviceContext *locked)
{
	D3D11_TEXTURE2D_DESC source_desc;
	source->GetDesc(&source_desc);

	if (!d3d_setup_processor(interop, frame->width, frame->height, source_desc.Format, player->width, player->height))
		return 0;

	D3D11_VIDEO_PROCESSOR_INPUT_VIEW_DESC input_desc;
	memset(&input_desc, 0, sizeof(input_desc));
	input_desc.ViewDimension = D3D11_VPIV_DIMENSION_TEXTURE2D;
	input_desc.Texture2D.ArraySlice = slice;

	ID3D11VideoProcessorInputView *input = NULL;

	if (FAILED(interop->video_device->CreateVideoProcessorInputView(source, interop->enumerator, &input_desc, &input)))
		return 0;

	RECT source_rect = {0, 0, frame->width, frame->height};
	RECT target_rect = {0, 0, player->width, player->height};
	D3D11_VIDEO_PROCESSOR_STREAM stream;
	memset(&stream, 0, sizeof(stream));
	stream.Enable = TRUE;
	stream.pInputSurface = input;

	if (locked)
		locked->lock(locked->lock_ctx);

	if (interop->video_context1)
	{
		interop->video_context1->VideoProcessorSetStreamColorSpace1(interop->processor, 0, d3d_color_space(frame, player->height));
		interop->video_context1->VideoProcessorSetOutputColorSpace1(interop->processor, DXGI_COLOR_SPACE_RGB_FULL_G22_NONE_P709);
	}
	else
	{
		D3D11_VIDEO_PROCESSOR_COLOR_SPACE space;
		memset(&space, 0, sizeof(space));
		space.YCbCr_Matrix = frame->colorspace == AVCOL_SPC_BT709 || (frame->colorspace == AVCOL_SPC_UNSPECIFIED && player->height > 576);
		space.Nominal_Range = frame->color_range == AVCOL_RANGE_JPEG ? D3D11_VIDEO_PROCESSOR_NOMINAL_RANGE_0_255 : D3D11_VIDEO_PROCESSOR_NOMINAL_RANGE_16_235;
		interop->video_context->VideoProcessorSetStreamColorSpace(interop->processor, 0, &space);
		memset(&space, 0, sizeof(space));
		interop->video_context->VideoProcessorSetOutputColorSpace(interop->processor, &space);
	}

	interop->video_context->VideoProcessorSetStreamFrameFormat(interop->processor, 0, D3D11_VIDEO_FRAME_FORMAT_PROGRESSIVE);
	interop->video_context->VideoProcessorSetStreamSourceRect(interop->processor, 0, TRUE, &source_rect);
	interop->video_context->VideoProcessorSetStreamDestRect(interop->processor, 0, TRUE, &target_rect);
	interop->video_context->VideoProcessorSetOutputTargetRect(interop->processor, TRUE, &target_rect);
	const HRESULT result = interop->video_context->VideoProcessorBlt(interop->processor, interop->output, 0, 1, &stream);

	if (locked)
		locked->unlock(locked->lock_ctx);

	input->Release();

	if (FAILED(result) || !interop->DXLockObjects(interop->gl_device, 1, &interop->gl_object))
		return 0;

	int framebuffer = 0, texture = 0;
	interop->GetIntegerv(INTEROP_READ_FRAMEBUFFER_BINDING, &framebuffer);
	interop->GetIntegerv(INTEROP_TEXTURE_BINDING_2D, &texture);
	interop->BindFramebuffer(INTEROP_READ_FRAMEBUFFER, interop->gl_framebuffer);
	interop->BindTexture(INTEROP_TEXTURE_2D, target);
	interop->CopyTexSubImage2D(INTEROP_TEXTURE_2D, 0, 0, 0, 0, 0, player->width, player->height);
	interop->BindTexture(INTEROP_TEXTURE_2D, (unsigned int)texture);
	interop->BindFramebuffer(INTEROP_READ_FRAMEBUFFER, (unsigned int)framebuffer);
	interop->DXUnlockObjects(interop->gl_device, 1, &interop->gl_object);
	return 1;
}

static int d3d_present(HxFFmpegPlayer *player, const AVFrame *frame, unsigned int target)
{
	AVHWFramesContext *frames = (AVHWFramesContext *)frame->hw_frames_ctx->data;
	AVD3D11VADeviceContext *device = (AVD3D11VADeviceContext *)frames->device_ctx->hwctx;
	D3DInterop *interop = (D3DInterop *)player->interop;

	if (interop && interop->device != device->device)
	{
		d3d_free(interop);
		player->interop = interop = NULL;
	}

	if (!interop && !(player->interop = interop = d3d_create(device->device)))
		return 0;

	return d3d_process(player, interop, (ID3D11Texture2D *)frame->data[0], (UINT)(intptr_t)frame->data[1], frame, target, device);
}
#endif


#if defined(__linux__) && !defined(__ANDROID__)
/* Frames that map to DRM PRIME are dma-bufs, imported plane by plane as EGL images under two GL textures the renderer draws
   from. Needs the renderer's context to be EGL's (Wayland, or SDL made to use EGL); libEGL is the renderer's, looked up */
#define INTEROP_EGL_EXTENSIONS 0x3055
#define INTEROP_EGL_HEIGHT 0x3056
#define INTEROP_EGL_WIDTH 0x3057
#define INTEROP_EGL_NONE 0x3038
#define INTEROP_EGL_LINUX_DMA_BUF 0x3270
#define INTEROP_EGL_LINUX_DRM_FOURCC 0x3271
#define INTEROP_EGL_DMA_BUF_PLANE0_FD 0x3272
#define INTEROP_EGL_DMA_BUF_PLANE0_OFFSET 0x3273
#define INTEROP_EGL_DMA_BUF_PLANE0_PITCH 0x3274
#define INTEROP_EGL_DMA_BUF_PLANE0_MODIFIER_LO 0x3443
#define INTEROP_EGL_DMA_BUF_PLANE0_MODIFIER_HI 0x3444
#define INTEROP_DRM_FORMAT_MOD_INVALID 0x00ffffffffffffffULL
#define INTEROP_TEXTURE_2D 0x0DE1
#define INTEROP_TEXTURE_BINDING_2D 0x8069
#define INTEROP_TEXTURE_MAG_FILTER 0x2800
#define INTEROP_TEXTURE_MIN_FILTER 0x2801
#define INTEROP_TEXTURE_WRAP_S 0x2802
#define INTEROP_TEXTURE_WRAP_T 0x2803
#define INTEROP_LINEAR 0x2601
#define INTEROP_CLAMP_TO_EDGE 0x812F

typedef struct VaInterop
{
	void *library;
	void *display;
	int modifiers;
	unsigned int textures[2];
	void *images[2];

	void *(*GetProcAddress)(const char *);
	void *(*GetCurrentDisplay)(void);
	void *(*GetCurrentContext)(void);
	const char *(*QueryString)(void *, int);
	void *(*CreateImage)(void *, void *, unsigned int, void *, const int32_t *);
	unsigned int (*DestroyImage)(void *, void *);
	void (*ImageTargetTexture2D)(unsigned int, void *);
	void (*GetIntegerv)(unsigned int, int *);
	void (*GenTextures)(int, unsigned int *);
	void (*DeleteTextures)(int, const unsigned int *);
	void (*BindTexture)(unsigned int, unsigned int);
	void (*TexParameteri)(unsigned int, unsigned int, int);
} VaInterop;

static void va_release_images(VaInterop *interop)
{
	for (int i = 0; i < 2; i++)
	{
		if (interop->images[i])
			interop->DestroyImage(interop->display, interop->images[i]);

		interop->images[i] = NULL;
	}
}

/* Main thread, with the renderer's GL context current */
static void va_free(VaInterop *interop)
{
	if (!interop)
		return;

	if (interop->DestroyImage)
		va_release_images(interop);

	if (interop->textures[0])
		interop->DeleteTextures(2, interop->textures);

	if (interop->library)
		dlclose(interop->library);

	av_free(interop);
}

static void *va_function(VaInterop *interop, const char *name)
{
	void *function = dlsym(interop->library, name);
	return function ? function : interop->GetProcAddress(name);
}

#define INTEROP_LOAD(field, name) \\
	if (!(*(void **)&interop->field = va_function(interop, name))) \\
		goto fail;

static VaInterop *va_create(void)
{
	/* Only an EGL the renderer loaded already */
	void *library = dlopen(\"libEGL.so.1\", RTLD_NOW | RTLD_NOLOAD);

	if (!library)
		return NULL;

	VaInterop *interop = (VaInterop *)av_mallocz(sizeof(VaInterop));

	if (!interop)
	{
		dlclose(library);
		return NULL;
	}

	interop->library = library;

	if (!(*(void **)&interop->GetProcAddress = dlsym(library, \"eglGetProcAddress\")))
		goto fail;

	INTEROP_LOAD(GetCurrentDisplay, \"eglGetCurrentDisplay\");
	INTEROP_LOAD(GetCurrentContext, \"eglGetCurrentContext\");
	INTEROP_LOAD(QueryString, \"eglQueryString\");

	if (!interop->GetCurrentContext() || !(interop->display = interop->GetCurrentDisplay()))
		goto fail;

	{
		const char *extensions = interop->QueryString(interop->display, INTEROP_EGL_EXTENSIONS);

		if (!extensions || !strstr(extensions, \"EGL_EXT_image_dma_buf_import\"))
			goto fail;

		interop->modifiers = strstr(extensions, \"EGL_EXT_image_dma_buf_import_modifiers\") != NULL;
	}

	INTEROP_LOAD(CreateImage, \"eglCreateImageKHR\");
	INTEROP_LOAD(DestroyImage, \"eglDestroyImageKHR\");
	INTEROP_LOAD(ImageTargetTexture2D, \"glEGLImageTargetTexture2DOES\");
	INTEROP_LOAD(GetIntegerv, \"glGetIntegerv\");
	INTEROP_LOAD(GenTextures, \"glGenTextures\");
	INTEROP_LOAD(DeleteTextures, \"glDeleteTextures\");
	INTEROP_LOAD(BindTexture, \"glBindTexture\");
	INTEROP_LOAD(TexParameteri, \"glTexParameteri\");

	{
		int bound = 0;
		interop->GetIntegerv(INTEROP_TEXTURE_BINDING_2D, &bound);
		interop->GenTextures(2, interop->textures);

		for (int i = 0; i < 2; i++)
		{
			interop->BindTexture(INTEROP_TEXTURE_2D, interop->textures[i]);
			interop->TexParameteri(INTEROP_TEXTURE_2D, INTEROP_TEXTURE_MIN_FILTER, INTEROP_LINEAR);
			interop->TexParameteri(INTEROP_TEXTURE_2D, INTEROP_TEXTURE_MAG_FILTER, INTEROP_LINEAR);
			interop->TexParameteri(INTEROP_TEXTURE_2D, INTEROP_TEXTURE_WRAP_S, INTEROP_CLAMP_TO_EDGE);
			interop->TexParameteri(INTEROP_TEXTURE_2D, INTEROP_TEXTURE_WRAP_T, INTEROP_CLAMP_TO_EDGE);
		}

		interop->BindTexture(INTEROP_TEXTURE_2D, (unsigned int)bound);
	}

	return interop;

fail:
	va_free(interop);
	return NULL;
}

#define INTEROP_FOURCC(a, b, c, d) ((uint32_t)(a) | ((uint32_t)(b) << 8) | ((uint32_t)(c) << 16) | ((uint32_t)(d) << 24))

typedef struct DrmPlane
{
	int fd;
	uint32_t format, offset, pitch;
	uint64_t modifier;
} DrmPlane;

/* The two planes, Y and UV, of a frame's dma-bufs, whether the layers hold one plane each or the whole format */
static int drm_planes(const AVDRMFrameDescriptor *descriptor, DrmPlane *planes)
{
	int count = 0;

	for (int i = 0; i < descriptor->nb_layers; i++)
	{
		const AVDRMLayerDescriptor *layer = &descriptor->layers[i];

		for (int j = 0; j < layer->nb_planes && count < 3; j++, count++)
		{
			const AVDRMPlaneDescriptor *plane = &layer->planes[j];
			uint32_t format = layer->format;

			if (layer->nb_planes > 1)
			{
				const int deep = format != INTEROP_FOURCC('N', 'V', '1', '2');

				if (format != INTEROP_FOURCC('N', 'V', '1', '2') && format != INTEROP_FOURCC('P', '0', '1', '0')
					&& format != INTEROP_FOURCC('P', '0', '1', '2') && format != INTEROP_FOURCC('P', '0', '1', '6'))
					return 0;

				format = j ? (deep ? INTEROP_FOURCC('G', 'R', '3', '2') : INTEROP_FOURCC('G', 'R', '8', '8'))
					: (deep ? INTEROP_FOURCC('R', '1', '6', ' ') : INTEROP_FOURCC('R', '8', ' ', ' '));
			}

			planes[count].fd = descriptor->objects[plane->object_index].fd;
			planes[count].format = format;
			planes[count].offset = (uint32_t)plane->offset;
			planes[count].pitch = (uint32_t)plane->pitch;
			planes[count].modifier = descriptor->objects[plane->object_index].format_modifier;
		}
	}

	return count == 2;
}

/* VA-API, Vulkan, Quick Sync, V4L2 and Rockchip frames as dma-bufs, each plane imported under a GL texture */
static int va_present(HxFFmpegPlayer *player, const AVFrame *frame)
{
	VaInterop *interop = (VaInterop *)player->interop;

	if (!interop && !(player->interop = interop = va_create()))
		return 0;

	AVFrame *mapped = NULL;
	const AVDRMFrameDescriptor *descriptor = (const AVDRMFrameDescriptor *)frame->data[0];

	if (frame->format != AV_PIX_FMT_DRM_PRIME)
	{
		if (!(mapped = av_frame_alloc()))
			return 0;

		mapped->format = AV_PIX_FMT_DRM_PRIME;

		if (av_hwframe_map(mapped, frame, AV_HWFRAME_MAP_READ) < 0)
		{
			av_frame_free(&mapped);
			return 0;
		}

		descriptor = (const AVDRMFrameDescriptor *)mapped->data[0];
	}

	DrmPlane planes[3];
	int imported = drm_planes(descriptor, planes);
	va_release_images(interop);

	int bound = 0;
	interop->GetIntegerv(INTEROP_TEXTURE_BINDING_2D, &bound);

	for (int i = 0; imported && i < 2; i++)
	{
		int32_t attributes[20];
		int count = 0;

		attributes[count++] = INTEROP_EGL_WIDTH;
		attributes[count++] = i ? (frame->width + 1) / 2 : frame->width;
		attributes[count++] = INTEROP_EGL_HEIGHT;
		attributes[count++] = i ? (frame->height + 1) / 2 : frame->height;
		attributes[count++] = INTEROP_EGL_LINUX_DRM_FOURCC;
		attributes[count++] = (int32_t)planes[i].format;
		attributes[count++] = INTEROP_EGL_DMA_BUF_PLANE0_FD;
		attributes[count++] = planes[i].fd;
		attributes[count++] = INTEROP_EGL_DMA_BUF_PLANE0_OFFSET;
		attributes[count++] = (int32_t)planes[i].offset;
		attributes[count++] = INTEROP_EGL_DMA_BUF_PLANE0_PITCH;
		attributes[count++] = (int32_t)planes[i].pitch;

		if (interop->modifiers && planes[i].modifier != INTEROP_DRM_FORMAT_MOD_INVALID)
		{
			attributes[count++] = INTEROP_EGL_DMA_BUF_PLANE0_MODIFIER_LO;
			attributes[count++] = (int32_t)(planes[i].modifier & 0xffffffff);
			attributes[count++] = INTEROP_EGL_DMA_BUF_PLANE0_MODIFIER_HI;
			attributes[count++] = (int32_t)(planes[i].modifier >> 32);
		}

		attributes[count] = INTEROP_EGL_NONE;
		interop->images[i] = interop->CreateImage(interop->display, NULL, INTEROP_EGL_LINUX_DMA_BUF, NULL, attributes);

		if (!interop->images[i])
		{
			imported = 0;
			break;
		}

		interop->BindTexture(INTEROP_TEXTURE_2D, interop->textures[i]);
		interop->ImageTargetTexture2D(INTEROP_TEXTURE_2D, interop->images[i]);
	}

	interop->BindTexture(INTEROP_TEXTURE_2D, (unsigned int)bound);

	/* The images hold the buffers now */
	av_frame_free(&mapped);
	return imported ? 3 : 0;
}
#endif

#ifdef __APPLE__
/* VideoToolbox frames are IOSurfaces: each plane goes under a GL texture without a copy. GL is the renderer's, looked up */
#define INTEROP_TEXTURE_2D 0x0DE1
#define INTEROP_TEXTURE_BINDING_2D 0x8069
#define INTEROP_TEXTURE_RECTANGLE 0x84F5
#define INTEROP_TEXTURE_BINDING_RECTANGLE 0x84F6
#define INTEROP_TEXTURE_MAG_FILTER 0x2800
#define INTEROP_TEXTURE_MIN_FILTER 0x2801
#define INTEROP_TEXTURE_WRAP_S 0x2802
#define INTEROP_TEXTURE_WRAP_T 0x2803
#define INTEROP_LINEAR 0x2601
#define INTEROP_CLAMP_TO_EDGE 0x812F
#define INTEROP_UNSIGNED_BYTE 0x1401
#define INTEROP_UNSIGNED_SHORT 0x1403
#define INTEROP_RED 0x1903
#define INTEROP_RG 0x8227
#define INTEROP_R8 0x8229
#define INTEROP_RG8 0x822B
#define INTEROP_R16 0x822A
#define INTEROP_RG16 0x822C
#define INTEROP_LUMINANCE 0x1909
#define INTEROP_LUMINANCE_ALPHA 0x190A

typedef struct AppleInterop
{
	unsigned int textures[2];
	/* FRAME_* flags for how the planes are sampled */
	int sampling;
#if TARGET_OS_IPHONE
	CVOpenGLESTextureCacheRef cache;
	CVOpenGLESTextureRef planes[2];
#else
	int luminance;
	void *(*CurrentContext)(void);
	int (*TexImageIOSurface2D)(void *, unsigned int, unsigned int, int, int, unsigned int, unsigned int, IOSurfaceRef, unsigned int);
	void (*GenTextures)(int, unsigned int *);
	void (*DeleteTextures)(int, const unsigned int *);
#endif
	void (*GetIntegerv)(unsigned int, int *);
	void (*BindTexture)(unsigned int, unsigned int);
	void (*TexParameteri)(unsigned int, unsigned int, int);
} AppleInterop;

#define INTEROP_LOAD(field, name) \\
	if (!(*(void **)&interop->field = dlsym(RTLD_DEFAULT, name))) \\
		goto fail;

static void apple_release_planes(AppleInterop *interop)
{
#if TARGET_OS_IPHONE
	for (int i = 0; i < 2; i++)
	{
		if (interop->planes[i])
			CFRelease(interop->planes[i]);

		interop->planes[i] = NULL;
		interop->textures[i] = 0;
	}
#else
	(void)interop;
#endif
}

/* Main thread, with the renderer's GL context current */
static void apple_free(AppleInterop *interop)
{
	if (!interop)
		return;

	apple_release_planes(interop);
#if TARGET_OS_IPHONE
	if (interop->cache)
		CFRelease(interop->cache);
#else
	if (interop->textures[0])
		interop->DeleteTextures(2, interop->textures);
#endif
	av_free(interop);
}

static void apple_parameters(AppleInterop *interop, unsigned int target, unsigned int texture)
{
	interop->BindTexture(target, texture);
	interop->TexParameteri(target, INTEROP_TEXTURE_MIN_FILTER, INTEROP_LINEAR);
	interop->TexParameteri(target, INTEROP_TEXTURE_MAG_FILTER, INTEROP_LINEAR);
	interop->TexParameteri(target, INTEROP_TEXTURE_WRAP_S, INTEROP_CLAMP_TO_EDGE);
	interop->TexParameteri(target, INTEROP_TEXTURE_WRAP_T, INTEROP_CLAMP_TO_EDGE);
}

static AppleInterop *apple_create(void)
{
	AppleInterop *interop = (AppleInterop *)av_mallocz(sizeof(AppleInterop));

	if (!interop)
		return NULL;

	INTEROP_LOAD(GetIntegerv, \"glGetIntegerv\");
	INTEROP_LOAD(BindTexture, \"glBindTexture\");
	INTEROP_LOAD(TexParameteri, \"glTexParameteri\");

#if TARGET_OS_IPHONE
	{
		/* [EAGLContext currentContext] */
		Class type = objc_getClass(\"EAGLContext\");
		id context = type ? ((id(*)(Class, SEL))objc_msgSend)(type, sel_registerName(\"currentContext\")) : nil;

		if (!context || CVOpenGLESTextureCacheCreate(kCFAllocatorDefault, NULL, (CVEAGLContext)context, NULL, &interop->cache) != kCVReturnSuccess)
			goto fail;
	}
#else
	INTEROP_LOAD(CurrentContext, \"CGLGetCurrentContext\");
	INTEROP_LOAD(TexImageIOSurface2D, \"CGLTexImageIOSurface2D\");
	INTEROP_LOAD(GenTextures, \"glGenTextures\");
	INTEROP_LOAD(DeleteTextures, \"glDeleteTextures\");

	if (!interop->CurrentContext())
		goto fail;

	{
		int bound = 0;
		interop->GetIntegerv(INTEROP_TEXTURE_BINDING_RECTANGLE, &bound);
		interop->GenTextures(2, interop->textures);
		apple_parameters(interop, INTEROP_TEXTURE_RECTANGLE, interop->textures[0]);
		apple_parameters(interop, INTEROP_TEXTURE_RECTANGLE, interop->textures[1]);
		interop->BindTexture(INTEROP_TEXTURE_RECTANGLE, (unsigned int)bound);
	}
#endif

	return interop;

fail:
	apple_free(interop);
	return NULL;
}

static int apple_present(HxFFmpegPlayer *player, const AVFrame *frame)
{
	CVPixelBufferRef buffer = (CVPixelBufferRef)frame->data[3];
	AppleInterop *interop = (AppleInterop *)player->interop;

	if (!buffer || CVPixelBufferGetPlaneCount(buffer) != 2)
		return 0;

	if (!interop && !(player->interop = interop = apple_create()))
		return 0;

	const OSType format = CVPixelBufferGetPixelFormatType(buffer);
	const int deep = format == kCVPixelFormatType_420YpCbCr10BiPlanarVideoRange || format == kCVPixelFormatType_420YpCbCr10BiPlanarFullRange;

	apple_release_planes(interop);

#if TARGET_OS_IPHONE
	/* Half floats and 16 bit normalised formats are not for GLES 2: 8 bit only */
	if (deep)
		return 0;

	for (int i = 0; i < 2; i++)
	{
		if (CVOpenGLESTextureCacheCreateTextureFromImage(kCFAllocatorDefault, interop->cache, buffer, NULL, INTEROP_TEXTURE_2D,
				i ? INTEROP_RG : INTEROP_RED, (int)CVPixelBufferGetWidthOfPlane(buffer, i), (int)CVPixelBufferGetHeightOfPlane(buffer, i),
				i ? INTEROP_RG : INTEROP_RED, INTEROP_UNSIGNED_BYTE, i, &interop->planes[i]) != kCVReturnSuccess)
		{
			apple_release_planes(interop);
			return 0;
		}

		interop->textures[i] = CVOpenGLESTextureGetName(interop->planes[i]);
	}

	int bound = 0;
	interop->GetIntegerv(INTEROP_TEXTURE_BINDING_2D, &bound);
	apple_parameters(interop, CVOpenGLESTextureGetTarget(interop->planes[0]), interop->textures[0]);
	apple_parameters(interop, CVOpenGLESTextureGetTarget(interop->planes[1]), interop->textures[1]);
	interop->BindTexture(INTEROP_TEXTURE_2D, (unsigned int)bound);
	CVOpenGLESTextureCacheFlush(interop->cache, 0);
	interop->sampling = FRAME_CHROMA_RG;
	return 3;
#else
	IOSurfaceRef surface = CVPixelBufferGetIOSurface(buffer);

	if (!surface)
		return 0;

	void *context = interop->CurrentContext();
	int bound = 0;
	interop->GetIntegerv(INTEROP_TEXTURE_BINDING_RECTANGLE, &bound);
	int failed = 0;

	for (int i = 0; i < 2 && !failed; i++)
	{
		const int width = (int)CVPixelBufferGetWidthOfPlane(buffer, i), height = (int)CVPixelBufferGetHeightOfPlane(buffer, i);
		interop->BindTexture(INTEROP_TEXTURE_RECTANGLE, interop->textures[i]);

		/* Red and red-green where the context has them, else luminance and luminance-alpha */
		if (!interop->luminance && interop->TexImageIOSurface2D(context, INTEROP_TEXTURE_RECTANGLE, deep ? (i ? INTEROP_RG16 : INTEROP_R16) : (i ? INTEROP_RG8 : INTEROP_R8),
										width, height, i ? INTEROP_RG : INTEROP_RED, deep ? INTEROP_UNSIGNED_SHORT : INTEROP_UNSIGNED_BYTE, surface, i) == 0)
			continue;

		if (deep || i)
		{
			if (interop->luminance)
				failed = interop->TexImageIOSurface2D(context, INTEROP_TEXTURE_RECTANGLE, INTEROP_LUMINANCE_ALPHA, width, height, INTEROP_LUMINANCE_ALPHA,
					INTEROP_UNSIGNED_BYTE, surface, i) != 0;
			else
				failed = 1;
		}
		else
		{
			interop->luminance = 1;
			failed = interop->TexImageIOSurface2D(context, INTEROP_TEXTURE_RECTANGLE, INTEROP_LUMINANCE, width, height, INTEROP_LUMINANCE,
				INTEROP_UNSIGNED_BYTE, surface, i) != 0;
		}
	}

	interop->BindTexture(INTEROP_TEXTURE_RECTANGLE, (unsigned int)bound);
	interop->sampling = FRAME_RECT | (interop->luminance ? 0 : FRAME_CHROMA_RG);
	return failed ? 0 : 3;
#endif
}
#endif

#ifdef __ANDROID__
/* Each shown frame is rendered into the reader, and the image's hardware buffer goes under an external GL texture */
#define INTEROP_EGL_NONE 0x3038
#define INTEROP_EGL_NATIVE_BUFFER_ANDROID 0x3140
#define INTEROP_EGL_IMAGE_PRESERVED 0x30D2
#define INTEROP_TEXTURE_EXTERNAL 0x8D65
#define INTEROP_TEXTURE_BINDING_EXTERNAL 0x8D67
#define INTEROP_TEXTURE_MAG_FILTER 0x2800
#define INTEROP_TEXTURE_MIN_FILTER 0x2801
#define INTEROP_TEXTURE_WRAP_S 0x2802
#define INTEROP_TEXTURE_WRAP_T 0x2803
#define INTEROP_LINEAR 0x2601
#define INTEROP_CLAMP_TO_EDGE 0x812F

typedef struct AndroidInterop
{
	void *library;
	void *display;
	unsigned int texture;
	void *image;
	AImage *held;
	/* A frame rendered into the reader whose image has not come yet */
	int pending;
	double scale[2];

	void *(*GetProcAddress)(const char *);
	void *(*GetCurrentDisplay)(void);
	void *(*GetCurrentContext)(void);
	void *(*CreateImage)(void *, void *, unsigned int, void *, const int32_t *);
	unsigned int (*DestroyImage)(void *, void *);
	void *(*GetNativeClientBuffer)(const AHardwareBuffer *);
	void (*ImageTargetTexture2D)(unsigned int, void *);
	void (*GetIntegerv)(unsigned int, int *);
	void (*GenTextures)(int, unsigned int *);
	void (*DeleteTextures)(int, const unsigned int *);
	void (*BindTexture)(unsigned int, unsigned int);
	void (*TexParameteri)(unsigned int, unsigned int, int);
} AndroidInterop;

static void android_release_image(AndroidInterop *interop)
{
	if (interop->image)
		interop->DestroyImage(interop->display, interop->image);

	if (interop->held)
		reader_api.ImageDelete(interop->held);

	interop->image = NULL;
	interop->held = NULL;
}

/* Main thread, with the renderer's GL context current */
static void android_free(AndroidInterop *interop)
{
	if (!interop)
		return;

	if (interop->DestroyImage)
		android_release_image(interop);

	if (interop->texture)
		interop->DeleteTextures(1, &interop->texture);

	if (interop->library)
		dlclose(interop->library);

	av_free(interop);
}

static void *android_function(AndroidInterop *interop, const char *name)
{
	void *function = dlsym(interop->library, name);
	return function ? function : interop->GetProcAddress(name);
}

#define INTEROP_LOAD(field, name) \\
	if (!(*(void **)&interop->field = android_function(interop, name))) \\
		goto fail;

static AndroidInterop *android_create(void)
{
	void *library = dlopen(\"libEGL.so\", RTLD_NOW | RTLD_NOLOAD);

	if (!library)
		return NULL;

	AndroidInterop *interop = (AndroidInterop *)av_mallocz(sizeof(AndroidInterop));

	if (!interop)
	{
		dlclose(library);
		return NULL;
	}

	interop->library = library;

	if (!(*(void **)&interop->GetProcAddress = dlsym(library, \"eglGetProcAddress\")))
		goto fail;

	INTEROP_LOAD(GetCurrentDisplay, \"eglGetCurrentDisplay\");
	INTEROP_LOAD(GetCurrentContext, \"eglGetCurrentContext\");
	INTEROP_LOAD(CreateImage, \"eglCreateImageKHR\");
	INTEROP_LOAD(DestroyImage, \"eglDestroyImageKHR\");
	INTEROP_LOAD(GetNativeClientBuffer, \"eglGetNativeClientBufferANDROID\");
	INTEROP_LOAD(ImageTargetTexture2D, \"glEGLImageTargetTexture2DOES\");
	INTEROP_LOAD(GetIntegerv, \"glGetIntegerv\");
	INTEROP_LOAD(GenTextures, \"glGenTextures\");
	INTEROP_LOAD(DeleteTextures, \"glDeleteTextures\");
	INTEROP_LOAD(BindTexture, \"glBindTexture\");
	INTEROP_LOAD(TexParameteri, \"glTexParameteri\");

	if (!interop->GetCurrentContext() || !(interop->display = interop->GetCurrentDisplay()))
		goto fail;

	{
		int bound = 0;
		interop->GetIntegerv(INTEROP_TEXTURE_BINDING_EXTERNAL, &bound);
		interop->GenTextures(1, &interop->texture);
		interop->BindTexture(INTEROP_TEXTURE_EXTERNAL, interop->texture);
		interop->TexParameteri(INTEROP_TEXTURE_EXTERNAL, INTEROP_TEXTURE_MIN_FILTER, INTEROP_LINEAR);
		interop->TexParameteri(INTEROP_TEXTURE_EXTERNAL, INTEROP_TEXTURE_MAG_FILTER, INTEROP_LINEAR);
		interop->TexParameteri(INTEROP_TEXTURE_EXTERNAL, INTEROP_TEXTURE_WRAP_S, INTEROP_CLAMP_TO_EDGE);
		interop->TexParameteri(INTEROP_TEXTURE_EXTERNAL, INTEROP_TEXTURE_WRAP_T, INTEROP_CLAMP_TO_EDGE);
		interop->BindTexture(INTEROP_TEXTURE_EXTERNAL, (unsigned int)bound);
	}

	return interop;

fail:
	android_free(interop);
	return NULL;
}

static int android_present(HxFFmpegPlayer *player, const AVFrame *frame, int changed)
{
	AndroidInterop *interop = (AndroidInterop *)player->interop;

	if (!player->reader || (!interop && !(player->interop = interop = android_create())))
		return 0;

	if (changed)
	{
		/* The codec's buffer goes to the reader's window; the frame keeps nothing after */
		if (av_mediacodec_release_buffer((AVMediaCodecBuffer *)frame->data[3], 1) < 0)
			return 2;

		interop->pending = 1;
	}

	AImage *image = NULL;

	/* The image comes a moment after the render */
	for (int waited = 0; waited < 30 && reader_api.AcquireLatestImage((AImageReader *)player->reader, &image) != AMEDIA_OK; waited++)
	{
		image = NULL;
		usleep(1000);
	}

	if (!image)
		return 2;

	interop->pending = 0;
	AHardwareBuffer *buffer = NULL;
	void *client = reader_api.GetHardwareBuffer(image, &buffer) == AMEDIA_OK && buffer ? interop->GetNativeClientBuffer(buffer) : NULL;
	const int32_t attributes[] = {INTEROP_EGL_IMAGE_PRESERVED, 1, INTEROP_EGL_NONE};
	void *egl_image = client ? interop->CreateImage(interop->display, NULL, INTEROP_EGL_NATIVE_BUFFER_ANDROID, client, attributes) : NULL;

	if (!egl_image)
	{
		reader_api.ImageDelete(image);
		return 0;
	}

	int bound = 0;
	interop->GetIntegerv(INTEROP_TEXTURE_BINDING_EXTERNAL, &bound);
	interop->BindTexture(INTEROP_TEXTURE_EXTERNAL, interop->texture);
	interop->ImageTargetTexture2D(INTEROP_TEXTURE_EXTERNAL, egl_image);
	interop->BindTexture(INTEROP_TEXTURE_EXTERNAL, (unsigned int)bound);

	/* The texture holds the buffer now; the previous image goes */
	android_release_image(interop);
	interop->image = egl_image;
	interop->held = image;

	/* Buffers are aligned past the picture */
	AImageCropRect crop;
	int32_t width = 0, height = 0;

	if (reader_api.GetCropRect(image, &crop) == AMEDIA_OK && reader_api.GetWidth(image, &width) == AMEDIA_OK &&
		reader_api.GetHeight(image, &height) == AMEDIA_OK && width > 0 && height > 0 && crop.right > 0 && crop.bottom > 0)
	{
		interop->scale[0] = (double)crop.right / width;
		interop->scale[1] = (double)crop.bottom / height;
	}
	else
		interop->scale[0] = interop->scale[1] = 1;

	return 3;
}
#endif

#if defined(_WIN32) || (defined(__linux__) && !defined(__ANDROID__))
/* GL as the renderer loaded it: desktop GL or GLES, through WGL, EGL or GLX */
static void *zc_gl_function(const char *name)
{
#ifdef _WIN32
	return gl_function(name);
#else
	static const char *const libraries[] = {\"libGL.so.1\", \"libOpenGL.so.0\", \"libGLESv2.so.2\", \"libEGL.so.1\"};

	for (int i = 0; i < 4; i++)
	{
		void *library = dlopen(libraries[i], RTLD_NOW | RTLD_NOLOAD);

		if (!library)
			continue;

		void *function = dlsym(library, name);

		if (!function)
		{
			typedef void *(*GetProc)(const char *);
			GetProc get = (GetProc)dlsym(library, i == 3 ? \"eglGetProcAddress\" : \"glXGetProcAddressARB\");
			function = get ? get(name) : NULL;
		}

		dlclose(library);

		if (function)
			return function;
	}

	return NULL;
#endif
}

#ifdef _WIN32
#define ZC_API WINAPI
#else
#define ZC_API
#endif

#define ZC_TEXTURE_2D 0x0DE1
#define ZC_TEXTURE_BINDING_2D 0x8069
#define ZC_TEXTURE_MAG_FILTER 0x2800
#define ZC_TEXTURE_MIN_FILTER 0x2801
#define ZC_TEXTURE_WRAP_S 0x2802
#define ZC_TEXTURE_WRAP_T 0x2803
#define ZC_LINEAR 0x2601
#define ZC_CLAMP_TO_EDGE 0x812F
#define ZC_RGBA8 0x8058
#define ZC_RGBA 0x1908
#define ZC_UNSIGNED_BYTE 0x1401
#define ZC_UNSIGNED_SHORT 0x1403
#define ZC_RED 0x1903
#define ZC_RG 0x8227
#define ZC_R8 0x8229
#define ZC_RG8 0x822B
#define ZC_R16 0x822A
#define ZC_RG16 0x822C
#define ZC_READ_FRAMEBUFFER 0x8CA8
#define ZC_READ_FRAMEBUFFER_BINDING 0x8CAA
#define ZC_COLOR_ATTACHMENT0 0x8CE0
#define ZC_FRAMEBUFFER_COMPLETE 0x8CD5

/* The GL a path draws with: textures, and a framebuffer that copies one into the caller's texture */
typedef struct ZcGl
{
	void(ZC_API *GetIntegerv)(unsigned int, int *);
	void(ZC_API *GenTextures)(int, unsigned int *);
	void(ZC_API *DeleteTextures)(int, const unsigned int *);
	void(ZC_API *BindTexture)(unsigned int, unsigned int);
	void(ZC_API *TexParameteri)(unsigned int, unsigned int, int);
	void(ZC_API *TexImage2D)(unsigned int, int, int, int, int, int, unsigned int, unsigned int, const void *);
	void(ZC_API *CopyTexSubImage2D)(unsigned int, int, int, int, int, int, int, int);
	void(ZC_API *GenFramebuffers)(int, unsigned int *);
	void(ZC_API *DeleteFramebuffers)(int, const unsigned int *);
	void(ZC_API *BindFramebuffer)(unsigned int, unsigned int);
	void(ZC_API *FramebufferTexture2D)(unsigned int, unsigned int, unsigned int, unsigned int, int);
	unsigned int(ZC_API *CheckFramebufferStatus)(unsigned int);
} ZcGl;

static int zc_gl_load(ZcGl *gl)
{
#define ZC_LOAD(field, name) \\
	if (!(*(void **)&gl->field = zc_gl_function(name))) \\
		return 0;

	ZC_LOAD(GetIntegerv, \"glGetIntegerv\");
	ZC_LOAD(GenTextures, \"glGenTextures\");
	ZC_LOAD(DeleteTextures, \"glDeleteTextures\");
	ZC_LOAD(BindTexture, \"glBindTexture\");
	ZC_LOAD(TexParameteri, \"glTexParameteri\");
	ZC_LOAD(TexImage2D, \"glTexImage2D\");
	ZC_LOAD(CopyTexSubImage2D, \"glCopyTexSubImage2D\");
	ZC_LOAD(GenFramebuffers, \"glGenFramebuffers\");
	ZC_LOAD(DeleteFramebuffers, \"glDeleteFramebuffers\");
	ZC_LOAD(BindFramebuffer, \"glBindFramebuffer\");
	ZC_LOAD(FramebufferTexture2D, \"glFramebufferTexture2D\");
	ZC_LOAD(CheckFramebufferStatus, \"glCheckFramebufferStatus\");
#undef ZC_LOAD
	return 1;
}

/* Textures sampled linearly, clamped, with storage when `format` is given */
static void zc_gl_textures(ZcGl *gl, int count, unsigned int *textures, const int *formats, const int *widths, const int *heights)
{
	int bound = 0;
	gl->GetIntegerv(ZC_TEXTURE_BINDING_2D, &bound);
	gl->GenTextures(count, textures);

	for (int i = 0; i < count; i++)
	{
		gl->BindTexture(ZC_TEXTURE_2D, textures[i]);
		gl->TexParameteri(ZC_TEXTURE_2D, ZC_TEXTURE_MIN_FILTER, ZC_LINEAR);
		gl->TexParameteri(ZC_TEXTURE_2D, ZC_TEXTURE_MAG_FILTER, ZC_LINEAR);
		gl->TexParameteri(ZC_TEXTURE_2D, ZC_TEXTURE_WRAP_S, ZC_CLAMP_TO_EDGE);
		gl->TexParameteri(ZC_TEXTURE_2D, ZC_TEXTURE_WRAP_T, ZC_CLAMP_TO_EDGE);

		if (formats)
		{
			const int format = formats[i];
			const unsigned int layout = format == ZC_R8 || format == ZC_R16 ? ZC_RED : format == ZC_RGBA8 ? ZC_RGBA : ZC_RG;
			const unsigned int type = format == ZC_R16 || format == ZC_RG16 ? ZC_UNSIGNED_SHORT : ZC_UNSIGNED_BYTE;
			gl->TexImage2D(ZC_TEXTURE_2D, 0, format, widths[i], heights[i], 0, layout, type, NULL);
		}
	}

	gl->BindTexture(ZC_TEXTURE_2D, (unsigned int)bound);
}

/* `source` copied into `target` through a framebuffer */
static int zc_gl_copy(ZcGl *gl, unsigned int *framebuffer, unsigned int source, unsigned int target, int width, int height)
{
	int read = 0, texture = 0;
	gl->GetIntegerv(ZC_READ_FRAMEBUFFER_BINDING, &read);
	gl->GetIntegerv(ZC_TEXTURE_BINDING_2D, &texture);

	if (!*framebuffer)
		gl->GenFramebuffers(1, framebuffer);

	gl->BindFramebuffer(ZC_READ_FRAMEBUFFER, *framebuffer);
	gl->FramebufferTexture2D(ZC_READ_FRAMEBUFFER, ZC_COLOR_ATTACHMENT0, ZC_TEXTURE_2D, source, 0);
	const int complete = gl->CheckFramebufferStatus(ZC_READ_FRAMEBUFFER) == ZC_FRAMEBUFFER_COMPLETE;

	if (complete)
	{
		gl->BindTexture(ZC_TEXTURE_2D, target);
		gl->CopyTexSubImage2D(ZC_TEXTURE_2D, 0, 0, 0, 0, 0, width, height);
	}

	gl->BindTexture(ZC_TEXTURE_2D, (unsigned int)texture);
	gl->BindFramebuffer(ZC_READ_FRAMEBUFFER, (unsigned int)read);
	return complete;
}

/* A path's own state, beside the platform's interop */
static void free_aux(HxFFmpegPlayer *player)
{
	if (player->aux_interop && player->aux_free)
		player->aux_free(player->aux_interop);

	player->aux_interop = NULL;
	player->aux_free = NULL;
}

static void *aux_get(HxFFmpegPlayer *player, void (*release)(void *))
{
	if (player->aux_interop && player->aux_free != release)
		free_aux(player);

	return player->aux_interop;
}

/* CUDA (NVDEC, CUVID): each plane copied on the GPU into a GL texture registered with CUDA */
typedef struct CudaInterop
{
	ZcGl gl;
	CudaFunctions *cu;
	CUcontext context;
	int width, height, deep;
	unsigned int textures[2];
	CUgraphicsResource resources[2];
} CudaInterop;

static void cuda_free(void *opaque)
{
	CudaInterop *interop = (CudaInterop *)opaque;
	CUcontext dummy;

	if (interop->cu && interop->cu->cuCtxPushCurrent(interop->context) == CUDA_SUCCESS)
	{
		for (int i = 0; i < 2; i++)
		{
			if (interop->resources[i])
				interop->cu->cuGraphicsUnregisterResource(interop->resources[i]);
		}

		interop->cu->cuCtxPopCurrent(&dummy);
	}

	if (interop->textures[0])
		interop->gl.DeleteTextures(2, interop->textures);

	av_free(interop);
}

static int cuda_present(HxFFmpegPlayer *player, const AVFrame *frame)
{
	AVHWFramesContext *frames = (AVHWFramesContext *)frame->hw_frames_ctx->data;
	AVCUDADeviceContext *device = (AVCUDADeviceContext *)frames->device_ctx->hwctx;
	const int deep = frames->sw_format == AV_PIX_FMT_P010 || frames->sw_format == AV_PIX_FMT_P016;

	if (!deep && frames->sw_format != AV_PIX_FMT_NV12)
		return 0;

	/* libcuda, loaded once more for the GL calls */
	static CudaFunctions *cu;

	if (!cu && cuda_load_functions(&cu, NULL) < 0)
		cu = NULL;

	if (!cu)
		return 0;

	CudaInterop *interop = (CudaInterop *)aux_get(player, cuda_free);

	if (interop && (interop->context != device->cuda_ctx || interop->width != frame->width || interop->height != frame->height || interop->deep != deep))
	{
		free_aux(player);
		interop = NULL;
	}

	CUcontext dummy;

	if (cu->cuCtxPushCurrent(device->cuda_ctx) != CUDA_SUCCESS)
		return 0;

	if (!interop)
	{
		if (!(interop = (CudaInterop *)av_mallocz(sizeof(CudaInterop))) || !zc_gl_load(&interop->gl))
		{
			av_free(interop);
			cu->cuCtxPopCurrent(&dummy);
			return 0;
		}

		interop->cu = cu;
		interop->context = device->cuda_ctx;
		interop->width = frame->width;
		interop->height = frame->height;
		interop->deep = deep;
		player->aux_interop = interop;
		player->aux_free = cuda_free;

		const int formats[2] = {deep ? ZC_R16 : ZC_R8, deep ? ZC_RG16 : ZC_RG8};
		const int widths[2] = {frame->width, (frame->width + 1) / 2};
		const int heights[2] = {frame->height, (frame->height + 1) / 2};
		zc_gl_textures(&interop->gl, 2, interop->textures, formats, widths, heights);

		for (int i = 0; i < 2; i++)
		{
			if (cu->cuGraphicsGLRegisterImage(&interop->resources[i], interop->textures[i], ZC_TEXTURE_2D, CU_GRAPHICS_REGISTER_FLAGS_WRITE_DISCARD) != CUDA_SUCCESS)
			{
				interop->resources[i] = NULL;
				cu->cuCtxPopCurrent(&dummy);
				return 0;
			}
		}
	}

	int copied = cu->cuGraphicsMapResources(2, interop->resources, device->stream) == CUDA_SUCCESS;

	for (int i = 0; copied && i < 2; i++)
	{
		CUarray array;
		CUDA_MEMCPY2D copy;
		memset(&copy, 0, sizeof(copy));

		if (cu->cuGraphicsSubResourceGetMappedArray(&array, interop->resources[i], 0, 0) != CUDA_SUCCESS)
		{
			copied = 0;
			break;
		}

		copy.srcMemoryType = CU_MEMORYTYPE_DEVICE;
		copy.srcDevice = (CUdeviceptr)frame->data[i];
		copy.srcPitch = (size_t)frame->linesize[i];
		copy.dstMemoryType = CU_MEMORYTYPE_ARRAY;
		copy.dstArray = array;
		copy.WidthInBytes = (size_t)(i ? (frame->width + 1) / 2 * 2 : frame->width) << deep;
		copy.Height = (size_t)(i ? (frame->height + 1) / 2 : frame->height);
		copied = cu->cuMemcpy2DAsync(&copy, device->stream) == CUDA_SUCCESS;
	}

	if (copied || interop->resources[0])
		cu->cuGraphicsUnmapResources(2, interop->resources, device->stream);

	cu->cuCtxPopCurrent(&dummy);
	return copied ? 3 : 0;
}
#endif

#if defined(__linux__) && !defined(__ANDROID__)
/* VDPAU: the video mixer draws the surface into an output surface GL reads through NV_vdpau_interop */
#define ZC_READ_ONLY 0x88B8
#define ZC_VDP_LOAD(field, id) \\
	if (device->get_proc_address(device->device, id, (void **)&interop->field) != VDP_STATUS_OK) \\
		return 0;

typedef intptr_t ZcVdpauSurface;

typedef struct VdpauInterop
{
	ZcGl gl;
	VdpDevice device;
	VdpVideoMixer mixer;
	VdpOutputSurface output;
	VdpChromaType chroma;
	int in_width, in_height, width, height;
	int initialized;
	ZcVdpauSurface surface;
	unsigned int texture, framebuffer;

	VdpVideoMixerCreate *MixerCreate;
	VdpVideoMixerDestroy *MixerDestroy;
	VdpVideoMixerRender *MixerRender;
	VdpVideoMixerSetAttributeValues *MixerSetAttributeValues;
	VdpGenerateCSCMatrix *GenerateCSCMatrix;
	VdpOutputSurfaceCreate *OutputSurfaceCreate;
	VdpOutputSurfaceDestroy *OutputSurfaceDestroy;
	VdpVideoSurfaceGetParameters *SurfaceGetParameters;

	void (*Init)(const void *, const void *);
	void (*Fini)(void);
	ZcVdpauSurface (*RegisterOutputSurface)(const void *, unsigned int, int, const unsigned int *);
	void (*UnregisterSurface)(ZcVdpauSurface);
	void (*SurfaceAccess)(ZcVdpauSurface, unsigned int);
	void (*MapSurfaces)(int, const ZcVdpauSurface *);
	void (*UnmapSurfaces)(int, const ZcVdpauSurface *);
} VdpauInterop;

static void vdpau_release(VdpauInterop *interop)
{
	if (interop->surface)
		interop->UnregisterSurface(interop->surface);

	if (interop->output != VDP_INVALID_HANDLE)
		interop->OutputSurfaceDestroy(interop->output);

	if (interop->mixer != VDP_INVALID_HANDLE)
		interop->MixerDestroy(interop->mixer);

	if (interop->texture)
		interop->gl.DeleteTextures(1, &interop->texture);

	interop->surface = 0;
	interop->output = VDP_INVALID_HANDLE;
	interop->mixer = VDP_INVALID_HANDLE;
	interop->texture = 0;
}

static void vdpau_free(void *opaque)
{
	VdpauInterop *interop = (VdpauInterop *)opaque;
	vdpau_release(interop);

	if (interop->framebuffer)
		interop->gl.DeleteFramebuffers(1, &interop->framebuffer);

	if (interop->initialized)
		interop->Fini();

	av_free(interop);
}

static int vdpau_present(HxFFmpegPlayer *player, const AVFrame *frame, unsigned int target)
{
	AVHWFramesContext *frames = (AVHWFramesContext *)frame->hw_frames_ctx->data;
	AVVDPAUDeviceContext *device = (AVVDPAUDeviceContext *)frames->device_ctx->hwctx;
	const VdpVideoSurface surface = (VdpVideoSurface)(uintptr_t)frame->data[3];
	VdpauInterop *interop = (VdpauInterop *)aux_get(player, vdpau_free);

	if (interop && interop->device != device->device)
	{
		free_aux(player);
		interop = NULL;
	}

	if (!interop)
	{
		if (!(interop = (VdpauInterop *)av_mallocz(sizeof(VdpauInterop))))
			return 0;

		interop->mixer = VDP_INVALID_HANDLE;
		interop->output = VDP_INVALID_HANDLE;
		interop->device = device->device;
		player->aux_interop = interop;
		player->aux_free = vdpau_free;

		if (!zc_gl_load(&interop->gl))
			return 0;

		ZC_VDP_LOAD(MixerCreate, VDP_FUNC_ID_VIDEO_MIXER_CREATE);
		ZC_VDP_LOAD(MixerDestroy, VDP_FUNC_ID_VIDEO_MIXER_DESTROY);
		ZC_VDP_LOAD(MixerRender, VDP_FUNC_ID_VIDEO_MIXER_RENDER);
		ZC_VDP_LOAD(MixerSetAttributeValues, VDP_FUNC_ID_VIDEO_MIXER_SET_ATTRIBUTE_VALUES);
		ZC_VDP_LOAD(GenerateCSCMatrix, VDP_FUNC_ID_GENERATE_CSC_MATRIX);
		ZC_VDP_LOAD(OutputSurfaceCreate, VDP_FUNC_ID_OUTPUT_SURFACE_CREATE);
		ZC_VDP_LOAD(OutputSurfaceDestroy, VDP_FUNC_ID_OUTPUT_SURFACE_DESTROY);
		ZC_VDP_LOAD(SurfaceGetParameters, VDP_FUNC_ID_VIDEO_SURFACE_GET_PARAMETERS);

		if (!(*(void **)&interop->Init = zc_gl_function(\"glVDPAUInitNV\")) || !(*(void **)&interop->Fini = zc_gl_function(\"glVDPAUFiniNV\"))
			|| !(*(void **)&interop->RegisterOutputSurface = zc_gl_function(\"glVDPAURegisterOutputSurfaceNV\"))
			|| !(*(void **)&interop->UnregisterSurface = zc_gl_function(\"glVDPAUUnregisterSurfaceNV\"))
			|| !(*(void **)&interop->SurfaceAccess = zc_gl_function(\"glVDPAUSurfaceAccessNV\"))
			|| !(*(void **)&interop->MapSurfaces = zc_gl_function(\"glVDPAUMapSurfacesNV\"))
			|| !(*(void **)&interop->UnmapSurfaces = zc_gl_function(\"glVDPAUUnmapSurfacesNV\")))
			return 0;

		interop->Init((const void *)(uintptr_t)device->device, (const void *)device->get_proc_address);
		interop->initialized = 1;
	}

	VdpChromaType chroma;
	uint32_t in_width, in_height;

	if (interop->SurfaceGetParameters(surface, &chroma, &in_width, &in_height) != VDP_STATUS_OK)
		return 0;

	if (interop->mixer == VDP_INVALID_HANDLE || interop->chroma != chroma || interop->in_width != (int)in_width || interop->in_height != (int)in_height
		|| interop->width != player->width || interop->height != player->height)
	{
		vdpau_release(interop);

		const VdpVideoMixerParameter parameters[] = {VDP_VIDEO_MIXER_PARAMETER_VIDEO_SURFACE_WIDTH,
			VDP_VIDEO_MIXER_PARAMETER_VIDEO_SURFACE_HEIGHT, VDP_VIDEO_MIXER_PARAMETER_CHROMA_TYPE};
		const void *values[] = {&in_width, &in_height, &chroma};

		if (interop->MixerCreate(interop->device, 0, NULL, 3, parameters, values, &interop->mixer) != VDP_STATUS_OK)
		{
			interop->mixer = VDP_INVALID_HANDLE;
			return 0;
		}

		if (interop->OutputSurfaceCreate(interop->device, VDP_RGBA_FORMAT_B8G8R8A8, (uint32_t)player->width, (uint32_t)player->height,
				&interop->output) != VDP_STATUS_OK)
		{
			interop->output = VDP_INVALID_HANDLE;
			return 0;
		}

		zc_gl_textures(&interop->gl, 1, &interop->texture, NULL, NULL, NULL);

		if (!(interop->surface = interop->RegisterOutputSurface((const void *)(uintptr_t)interop->output, ZC_TEXTURE_2D, 1, &interop->texture)))
			return 0;

		interop->SurfaceAccess(interop->surface, ZC_READ_ONLY);
		interop->chroma = chroma;
		interop->in_width = (int)in_width;
		interop->in_height = (int)in_height;
		interop->width = player->width;
		interop->height = player->height;
	}

	VdpCSCMatrix matrix;
	const int bt709 = frame->colorspace == AVCOL_SPC_BT709 || (frame->colorspace == AVCOL_SPC_UNSPECIFIED && player->height > 576);

	if (interop->GenerateCSCMatrix(NULL, bt709 ? VDP_COLOR_STANDARD_ITUR_BT_709 : VDP_COLOR_STANDARD_ITUR_BT_601, &matrix) == VDP_STATUS_OK)
	{
		const VdpVideoMixerAttribute attribute = VDP_VIDEO_MIXER_ATTRIBUTE_CSC_MATRIX;
		const void *value = &matrix;
		interop->MixerSetAttributeValues(interop->mixer, 1, &attribute, &value);
	}

	VdpRect source = {0, 0, (uint32_t)frame->width, (uint32_t)frame->height};

	if (interop->MixerRender(interop->mixer, VDP_INVALID_HANDLE, NULL, VDP_VIDEO_MIXER_PICTURE_STRUCTURE_FRAME, 0, NULL, surface, 0, NULL,
			&source, interop->output, NULL, NULL, 0, NULL) != VDP_STATUS_OK)
		return 0;

	interop->MapSurfaces(1, &interop->surface);
	const int copied = zc_gl_copy(&interop->gl, &interop->framebuffer, interop->texture, target, player->width, player->height);
	interop->UnmapSurfaces(1, &interop->surface);
	return copied;
}
#endif

#ifdef _WIN32
/* A D3D11 device of the player's own on the adapter `luid`, or the first hardware one, for frames shared into it */
static D3DInterop *d3d_own(HxFFmpegPlayer *player, const LUID *luid)
{
	D3DInterop *interop = (D3DInterop *)player->interop;

	if (interop && interop->own && (!luid || (interop->luid.LowPart == luid->LowPart && interop->luid.HighPart == luid->HighPart)))
		return interop;

	d3d_free(interop);
	player->interop = NULL;

	typedef HRESULT(WINAPI * CreateFactory)(REFIID, void **);
	typedef HRESULT(WINAPI * CreateDevice)(IDXGIAdapter *, D3D_DRIVER_TYPE, HMODULE, UINT, const D3D_FEATURE_LEVEL *, UINT, UINT, ID3D11Device **,
		D3D_FEATURE_LEVEL *, ID3D11DeviceContext **);
	HMODULE dxgi = LoadLibraryA(\"dxgi.dll\"), d3d11 = LoadLibraryA(\"d3d11.dll\");
	CreateFactory create_factory = dxgi ? (CreateFactory)(void *)GetProcAddress(dxgi, \"CreateDXGIFactory1\") : NULL;
	CreateDevice create_device = d3d11 ? (CreateDevice)(void *)GetProcAddress(d3d11, \"D3D11CreateDevice\") : NULL;
	IDXGIFactory1 *factory = NULL;

	if (!create_factory || !create_device || FAILED(create_factory(__uuidof(IDXGIFactory1), (void **)&factory)))
		return NULL;

	IDXGIAdapter1 *adapter = NULL, *found = NULL;
	DXGI_ADAPTER_DESC1 desc;

	for (UINT i = 0; !found && factory->EnumAdapters1(i, &adapter) != DXGI_ERROR_NOT_FOUND; i++)
	{
		adapter->GetDesc1(&desc);

		if (luid ? desc.AdapterLuid.LowPart == luid->LowPart && desc.AdapterLuid.HighPart == luid->HighPart : !(desc.Flags & DXGI_ADAPTER_FLAG_SOFTWARE))
			found = adapter;
		else
			adapter->Release();
	}

	factory->Release();

	if (!found)
		return NULL;

	ID3D11Device *device = NULL;
	const D3D_FEATURE_LEVEL levels[] = {D3D_FEATURE_LEVEL_11_1};
	const HRESULT result = create_device(found, D3D_DRIVER_TYPE_UNKNOWN, NULL, D3D11_CREATE_DEVICE_VIDEO_SUPPORT | D3D11_CREATE_DEVICE_BGRA_SUPPORT, levels, 1,
		D3D11_SDK_VERSION, &device, NULL, NULL);
	found->Release();

	if (FAILED(result))
		return NULL;

	interop = d3d_create(device);
	device->Release();

	if (!interop)
		return NULL;

	interop->own = 1;
	interop->luid = desc.AdapterLuid;
	player->interop = interop;
	return interop;
}

/* D3D12 (D3D12VA, and VA-API on D3D12): the frame copied on the GPU into a texture shared with the D3D11 device */
typedef struct D3D12Interop
{
	ID3D12Device *device;
	ID3D12CommandQueue *queue;
	ID3D12CommandAllocator *allocator;
	ID3D12GraphicsCommandList *list;
	ID3D12Resource *shared;
	ID3D12Fence *fence;
	HANDLE event;
	UINT64 value;
	ID3D11Device *device11;
	ID3D11Texture2D *texture;
	ID3D11Fence *fence11;
	UINT64 width;
	UINT height;
	DXGI_FORMAT format;
} D3D12Interop;

static void d3d12_free(void *opaque)
{
	D3D12Interop *interop = (D3D12Interop *)opaque;

	/* The last copy finishes before its objects go */
	if (interop->fence && interop->event && interop->fence->GetCompletedValue() < interop->value &&
		SUCCEEDED(interop->fence->SetEventOnCompletion(interop->value, interop->event)))
		WaitForSingleObject(interop->event, 1000);

	INTEROP_RELEASE(interop->fence11);
	INTEROP_RELEASE(interop->texture);
	INTEROP_RELEASE(interop->fence);
	INTEROP_RELEASE(interop->shared);
	INTEROP_RELEASE(interop->list);
	INTEROP_RELEASE(interop->allocator);
	INTEROP_RELEASE(interop->queue);
	INTEROP_RELEASE(interop->device);

	if (interop->event)
		CloseHandle(interop->event);

	av_free(interop);
}

static int d3d12_setup(D3D12Interop *interop, ID3D12Device *device, D3DInterop *d3d, const D3D12_RESOURCE_DESC *source)
{
	interop->device = device;
	device->AddRef();
	interop->device11 = d3d->device;
	interop->width = source->Width;
	interop->height = source->Height;
	interop->format = source->Format;

	D3D12_COMMAND_QUEUE_DESC queue_desc;
	memset(&queue_desc, 0, sizeof(queue_desc));
	queue_desc.Type = D3D12_COMMAND_LIST_TYPE_DIRECT;

	if (FAILED(device->CreateCommandQueue(&queue_desc, __uuidof(ID3D12CommandQueue), (void **)&interop->queue)) ||
		FAILED(device->CreateCommandAllocator(D3D12_COMMAND_LIST_TYPE_DIRECT, __uuidof(ID3D12CommandAllocator), (void **)&interop->allocator)) ||
		FAILED(device->CreateCommandList(0, D3D12_COMMAND_LIST_TYPE_DIRECT, interop->allocator, NULL, __uuidof(ID3D12GraphicsCommandList),
			(void **)&interop->list)) ||
		FAILED(interop->list->Close()))
		return 0;

	D3D12_HEAP_PROPERTIES heap;
	memset(&heap, 0, sizeof(heap));
	heap.Type = D3D12_HEAP_TYPE_DEFAULT;

	D3D12_RESOURCE_DESC desc;
	memset(&desc, 0, sizeof(desc));
	desc.Dimension = D3D12_RESOURCE_DIMENSION_TEXTURE2D;
	desc.Width = source->Width;
	desc.Height = source->Height;
	desc.DepthOrArraySize = 1;
	desc.MipLevels = 1;
	desc.Format = source->Format;
	desc.SampleDesc.Count = 1;

	if (FAILED(device->CreateCommittedResource(&heap, D3D12_HEAP_FLAG_SHARED, &desc, D3D12_RESOURCE_STATE_COMMON, NULL, __uuidof(ID3D12Resource),
			(void **)&interop->shared)) ||
		FAILED(device->CreateFence(0, D3D12_FENCE_FLAG_SHARED, __uuidof(ID3D12Fence), (void **)&interop->fence)) ||
		!(interop->event = CreateEventA(NULL, FALSE, FALSE, NULL)))
		return 0;

	ID3D11Device1 *device1 = NULL;
	ID3D11Device5 *device5 = NULL;
	HANDLE texture = NULL, fence = NULL;
	int opened = SUCCEEDED(device->CreateSharedHandle(interop->shared, NULL, GENERIC_ALL, NULL, &texture)) &&
		SUCCEEDED(device->CreateSharedHandle(interop->fence, NULL, GENERIC_ALL, NULL, &fence)) &&
		SUCCEEDED(d3d->device->QueryInterface(__uuidof(ID3D11Device1), (void **)&device1)) &&
		SUCCEEDED(d3d->device->QueryInterface(__uuidof(ID3D11Device5), (void **)&device5)) &&
		SUCCEEDED(device1->OpenSharedResource1(texture, __uuidof(ID3D11Texture2D), (void **)&interop->texture)) &&
		SUCCEEDED(device5->OpenSharedFence(fence, __uuidof(ID3D11Fence), (void **)&interop->fence11));

	if (texture)
		CloseHandle(texture);

	if (fence)
		CloseHandle(fence);

	INTEROP_RELEASE(device5);
	INTEROP_RELEASE(device1);
	return opened;
}

/* `source`'s subresource `index` (its planes after) once `wait` reaches `value`, copied and drawn into `target` */
static int d3d12_copy(HxFFmpegPlayer *player, const AVFrame *frame, unsigned int target, ID3D12Resource *source, UINT index, ID3D12Fence *wait,
	UINT64 value)
{
	ID3D12Device *device = NULL;

	if (FAILED(source->GetDevice(__uuidof(ID3D12Device), (void **)&device)))
		return 0;

	LUID luid;
	D3D12_RESOURCE_DESC desc;
#ifdef _MSC_VER
	luid = device->GetAdapterLuid();
	desc = source->GetDesc();
#else
	/* MinGW's headers return structures through a pointer */
	device->GetAdapterLuid(&luid);
	source->GetDesc(&desc);
#endif
	D3DInterop *d3d = d3d_own(player, &luid);
	D3D12Interop *interop = (D3D12Interop *)aux_get(player, d3d12_free);

	if (interop && (!d3d || interop->device != device || interop->device11 != d3d->device || interop->width != desc.Width ||
			interop->height != desc.Height || interop->format != desc.Format))
	{
		free_aux(player);
		interop = NULL;
	}

	if (d3d && !interop && (interop = (D3D12Interop *)av_mallocz(sizeof(D3D12Interop))))
	{
		player->aux_interop = interop;
		player->aux_free = d3d12_free;

		if (!d3d12_setup(interop, device, d3d, &desc))
			interop = NULL;
	}

	device->Release();

	if (!d3d || !interop)
		return 0;

	/* The allocator is used again once the last copy is done */
	if (interop->fence->GetCompletedValue() < interop->value)
	{
		if (FAILED(interop->fence->SetEventOnCompletion(interop->value, interop->event)) || WaitForSingleObject(interop->event, 1000) != WAIT_OBJECT_0)
			return 0;
	}

	if (wait && FAILED(interop->queue->Wait(wait, value)))
		return 0;

	if (FAILED(interop->allocator->Reset()) || FAILED(interop->list->Reset(interop->allocator, NULL)))
		return 0;

	D3D12_RESOURCE_BARRIER barrier;
	memset(&barrier, 0, sizeof(barrier));
	barrier.Type = D3D12_RESOURCE_BARRIER_TYPE_TRANSITION;
	barrier.Transition.pResource = interop->shared;
	barrier.Transition.Subresource = D3D12_RESOURCE_BARRIER_ALL_SUBRESOURCES;
	barrier.Transition.StateBefore = D3D12_RESOURCE_STATE_COMMON;
	barrier.Transition.StateAfter = D3D12_RESOURCE_STATE_COPY_DEST;
	interop->list->ResourceBarrier(1, &barrier);

	for (UINT plane = 0; plane < 2; plane++)
	{
		D3D12_TEXTURE_COPY_LOCATION to, from;
		memset(&to, 0, sizeof(to));
		memset(&from, 0, sizeof(from));
		to.pResource = interop->shared;
		to.Type = D3D12_TEXTURE_COPY_TYPE_SUBRESOURCE_INDEX;
		to.SubresourceIndex = plane;
		from.pResource = source;
		from.Type = D3D12_TEXTURE_COPY_TYPE_SUBRESOURCE_INDEX;
		from.SubresourceIndex = index * desc.MipLevels + plane * desc.MipLevels * desc.DepthOrArraySize;
		interop->list->CopyTextureRegion(&to, 0, 0, 0, &from, NULL);
	}

	barrier.Transition.StateBefore = D3D12_RESOURCE_STATE_COPY_DEST;
	barrier.Transition.StateAfter = D3D12_RESOURCE_STATE_COMMON;
	interop->list->ResourceBarrier(1, &barrier);

	if (FAILED(interop->list->Close()))
		return 0;

	ID3D12CommandList *lists[] = {interop->list};
	interop->queue->ExecuteCommandLists(1, lists);

	if (FAILED(interop->queue->Signal(interop->fence, ++interop->value)))
		return 0;

	ID3D11DeviceContext *context = NULL;
	ID3D11DeviceContext4 *context4 = NULL;
	d3d->device->GetImmediateContext(&context);
	const int waited = SUCCEEDED(context->QueryInterface(__uuidof(ID3D11DeviceContext4), (void **)&context4)) &&
		SUCCEEDED(context4->Wait(interop->fence11, interop->value));
	INTEROP_RELEASE(context4);
	INTEROP_RELEASE(context);

	return waited ? d3d_process(player, d3d, interop->texture, 0, frame, target, NULL) : 0;
}

static int d3d12_present(HxFFmpegPlayer *player, const AVFrame *frame, unsigned int target)
{
	const AVD3D12VAFrame *source = (const AVD3D12VAFrame *)frame->data[0];
	return d3d12_copy(player, frame, target, source->texture, (UINT)source->subresource_index, source->sync_ctx.fence, source->sync_ctx.fence_value);
}

/* VA-API on Windows: Microsoft's driver hands out the surface's D3D12 resource */
static int vaapi_present(HxFFmpegPlayer *player, const AVFrame *frame, unsigned int target)
{
	AVHWFramesContext *frames = (AVHWFramesContext *)frame->hw_frames_ctx->data;
	AVVAAPIDeviceContext *device = (AVVAAPIDeviceContext *)frames->device_ctx->hwctx;
	const VASurfaceID surface = (VASurfaceID)(uintptr_t)frame->data[3];
	ID3D12Resource *resource = NULL;

	if (vaSyncSurface(device->display, surface) != VA_STATUS_SUCCESS ||
		vaExportSurfaceHandle(device->display, surface, VA_SURFACE_ATTRIB_MEM_TYPE_D3D12_RESOURCE, VA_EXPORT_SURFACE_READ_ONLY, &resource) !=
			VA_STATUS_SUCCESS ||
		!resource)
		return 0;

	return d3d12_copy(player, frame, target, resource, 0, NULL, 0);
}

/* DXVA2: StretchRect converts the surface into a D3D9 render target GL reads through WGL_NV_DX_interop */
typedef struct Dxva2Interop
{
	ZcGl gl;
	IDirect3DDeviceManager9 *manager;
	IDirect3DDevice9 *device;
	IDirect3DTexture9 *texture;
	IDirect3DSurface9 *surface;
	HANDLE gl_device, gl_object;
	unsigned int gl_texture, framebuffer;
	int width, height;

	HANDLE(WINAPI *DXOpenDevice)(void *);
	BOOL(WINAPI *DXCloseDevice)(HANDLE);
	BOOL(WINAPI *DXSetResourceShareHandle)(void *, HANDLE);
	HANDLE(WINAPI *DXRegisterObject)(HANDLE, void *, unsigned int, unsigned int, unsigned int);
	BOOL(WINAPI *DXUnregisterObject)(HANDLE, HANDLE);
	BOOL(WINAPI *DXLockObjects)(HANDLE, int, HANDLE *);
	BOOL(WINAPI *DXUnlockObjects)(HANDLE, int, HANDLE *);
} Dxva2Interop;

static void dxva2_release(Dxva2Interop *interop)
{
	if (interop->gl_object)
		interop->DXUnregisterObject(interop->gl_device, interop->gl_object);

	if (interop->gl_texture)
		interop->gl.DeleteTextures(1, &interop->gl_texture);

	interop->gl_object = NULL;
	interop->gl_texture = 0;
	INTEROP_RELEASE(interop->surface);
	INTEROP_RELEASE(interop->texture);
}

static void dxva2_free(void *opaque)
{
	Dxva2Interop *interop = (Dxva2Interop *)opaque;
	dxva2_release(interop);

	if (interop->framebuffer)
		interop->gl.DeleteFramebuffers(1, &interop->framebuffer);

	if (interop->gl_device)
		interop->DXCloseDevice(interop->gl_device);

	INTEROP_RELEASE(interop->device);
	av_free(interop);
}

static int dxva2_present(HxFFmpegPlayer *player, const AVFrame *frame, unsigned int target)
{
	AVHWFramesContext *frames = (AVHWFramesContext *)frame->hw_frames_ctx->data;
	AVDXVA2DeviceContext *device = (AVDXVA2DeviceContext *)frames->device_ctx->hwctx;
	Dxva2Interop *interop = (Dxva2Interop *)aux_get(player, dxva2_free);

	if (interop && interop->manager != device->devmgr)
	{
		free_aux(player);
		interop = NULL;
	}

	if (!interop)
	{
		if (!(interop = (Dxva2Interop *)av_mallocz(sizeof(Dxva2Interop))))
			return 0;

		interop->manager = device->devmgr;
		player->aux_interop = interop;
		player->aux_free = dxva2_free;

		if (!zc_gl_load(&interop->gl) || !(*(void **)&interop->DXOpenDevice = gl_function(\"wglDXOpenDeviceNV\")) ||
			!(*(void **)&interop->DXCloseDevice = gl_function(\"wglDXCloseDeviceNV\")) ||
			!(*(void **)&interop->DXSetResourceShareHandle = gl_function(\"wglDXSetResourceShareHandleNV\")) ||
			!(*(void **)&interop->DXRegisterObject = gl_function(\"wglDXRegisterObjectNV\")) ||
			!(*(void **)&interop->DXUnregisterObject = gl_function(\"wglDXUnregisterObjectNV\")) ||
			!(*(void **)&interop->DXLockObjects = gl_function(\"wglDXLockObjectsNV\")) ||
			!(*(void **)&interop->DXUnlockObjects = gl_function(\"wglDXUnlockObjectsNV\")))
			return 0;

		HANDLE handle = NULL;

		if (FAILED(device->devmgr->OpenDeviceHandle(&handle)))
			return 0;

		const HRESULT locked = device->devmgr->LockDevice(handle, &interop->device, TRUE);

		if (SUCCEEDED(locked))
			device->devmgr->UnlockDevice(handle, FALSE);

		device->devmgr->CloseDeviceHandle(handle);

		if (FAILED(locked) || !(interop->gl_device = interop->DXOpenDevice(interop->device)))
			return 0;
	}

	if (!interop->gl_object || interop->width != player->width || interop->height != player->height)
	{
		dxva2_release(interop);
		HANDLE share = NULL;

		if (FAILED(interop->device->CreateTexture((UINT)player->width, (UINT)player->height, 1, D3DUSAGE_RENDERTARGET, D3DFMT_X8R8G8B8,
				D3DPOOL_DEFAULT, &interop->texture, &share)) ||
			FAILED(interop->texture->GetSurfaceLevel(0, &interop->surface)))
			return 0;

		interop->DXSetResourceShareHandle(interop->texture, share);
		zc_gl_textures(&interop->gl, 1, &interop->gl_texture, NULL, NULL, NULL);

		if (!(interop->gl_object = interop->DXRegisterObject(interop->gl_device, interop->texture, interop->gl_texture, ZC_TEXTURE_2D, 0)))
			return 0;

		interop->width = player->width;
		interop->height = player->height;
	}

	RECT source = {0, 0, frame->width, frame->height};

	if (FAILED(interop->device->StretchRect((IDirect3DSurface9 *)frame->data[3], &source, interop->surface, NULL, D3DTEXF_LINEAR)) ||
		!interop->DXLockObjects(interop->gl_device, 1, &interop->gl_object))
		return 0;

	const int copied = zc_gl_copy(&interop->gl, &interop->framebuffer, interop->gl_texture, target, player->width, player->height);
	interop->DXUnlockObjects(interop->gl_device, 1, &interop->gl_object);
	return copied;
}

/* Quick Sync: its surfaces are D3D11 (or DXVA2) ones underneath */
static int qsv_present(HxFFmpegPlayer *player, const AVFrame *frame, unsigned int target)
{
	AVFrame *mapped = av_frame_alloc();
	int result = 0;

	if (!mapped)
		return 0;

	mapped->format = AV_PIX_FMT_D3D11;

	if (av_hwframe_map(mapped, frame, AV_HWFRAME_MAP_READ) >= 0)
		result = d3d_present(player, mapped, target);
	else
	{
		av_frame_unref(mapped);
		mapped->format = AV_PIX_FMT_DXVA2_VLD;

		if (av_hwframe_map(mapped, frame, AV_HWFRAME_MAP_READ) >= 0)
			result = dxva2_present(player, mapped, target);
	}

	av_frame_free(&mapped);
	return result;
}
#endif

static int keeps_frame(const AVFrame *frame)
{
#ifdef _WIN32
	return frame->format == AV_PIX_FMT_D3D11 || frame->format == AV_PIX_FMT_D3D12 || frame->format == AV_PIX_FMT_DXVA2_VLD ||
		frame->format == AV_PIX_FMT_QSV || frame->format == AV_PIX_FMT_CUDA || frame->format == AV_PIX_FMT_VAAPI;
#elif defined(__linux__) && !defined(__ANDROID__)
	return frame->format == AV_PIX_FMT_VAAPI || frame->format == AV_PIX_FMT_DRM_PRIME || frame->format == AV_PIX_FMT_VULKAN
		|| frame->format == AV_PIX_FMT_QSV || frame->format == AV_PIX_FMT_CUDA || frame->format == AV_PIX_FMT_VDPAU;
#elif defined(__APPLE__)
	return frame->format == AV_PIX_FMT_VIDEOTOOLBOX;
#elif defined(__ANDROID__)
	return frame->format == AV_PIX_FMT_MEDIACODEC;
#else
	(void)frame;
	return 0;
#endif
}

static void free_interop(HxFFmpegPlayer *player)
{
#if defined(_WIN32) || (defined(__linux__) && !defined(__ANDROID__))
	free_aux(player);
#endif
#ifdef _WIN32
	d3d_free((D3DInterop *)player->interop);
#elif defined(__linux__) && !defined(__ANDROID__)
	va_free((VaInterop *)player->interop);
#elif defined(__APPLE__)
	apple_free((AppleInterop *)player->interop);
#elif defined(__ANDROID__)
	android_free((AndroidInterop *)player->interop);
#endif
	player->interop = NULL;
}

/* Main thread: with the renderer's GL context current, hardware frames are kept on the GPU and drawn into its textures */
void hxffmpeg_player_set_zero_copy(HxFFmpegPlayer *player, int on)
{
	pthread_mutex_lock(&player->lock);
	player->zero_copy = on;
	pthread_mutex_unlock(&player->lock);

	if (!on)
		free_interop(player);
}

/* Main thread: 1 drawn into `target` (a GL texture name), 2 nothing new, 3 the planes are in hxffmpeg_player_hardware_plane's
   textures, as hxffmpeg_player_hardware_layout says, 0 failed, and hardware frames come as pixels from now on */
int hxffmpeg_player_present_hardware(HxFFmpegPlayer *player, int target)
{
	pthread_mutex_lock(&player->lock);
	const int slot = player->backend == HXFFMPEG_BACKEND_SOFTWARE ? player->shown_slot : -1;
	const AVFrame *frame = slot >= 0 && (player->slots[slot].layout & FRAME_HARDWARE) ? player->slots[slot].hw : NULL;
	const int changed = player->frame_changed;
	player->frame_changed = 0;
	pthread_mutex_unlock(&player->lock);

	if (!frame || !frame->buf[0])
		return 0;

#ifdef __ANDROID__
	/* A frame rendered earlier whose image had not come */
	const int pending = player->interop && ((AndroidInterop *)player->interop)->pending;
#else
	const int pending = 0;
#endif

	if (!changed && !pending)
		return 2;

	int result = 0;
#ifdef _WIN32
	switch (frame->format)
	{
	case AV_PIX_FMT_D3D11: result = d3d_present(player, frame, (unsigned int)target); break;
	case AV_PIX_FMT_D3D12: result = d3d12_present(player, frame, (unsigned int)target); break;
	case AV_PIX_FMT_DXVA2_VLD: result = dxva2_present(player, frame, (unsigned int)target); break;
	case AV_PIX_FMT_QSV: result = qsv_present(player, frame, (unsigned int)target); break;
	case AV_PIX_FMT_VAAPI: result = vaapi_present(player, frame, (unsigned int)target); break;
	case AV_PIX_FMT_CUDA: result = cuda_present(player, frame); break;
	default: break;
	}
#elif defined(__linux__) && !defined(__ANDROID__)
	if (frame->format == AV_PIX_FMT_CUDA)
		result = cuda_present(player, frame);
	else if (frame->format == AV_PIX_FMT_VDPAU)
		result = vdpau_present(player, frame, (unsigned int)target);
	else
		result = va_present(player, frame);
#elif defined(__APPLE__)
	result = apple_present(player, frame);
	(void)target;
#elif defined(__ANDROID__)
	result = android_present(player, frame, changed);
	(void)target;

	if (result == 2)
		return 2;
#else
	(void)target;
#endif

	if (result)
	{
		int sampling = 0;
#if defined(_WIN32) || (defined(__linux__) && !defined(__ANDROID__))
		sampling = FRAME_CHROMA_RG;
#elif defined(__APPLE__)
		sampling = ((AppleInterop *)player->interop)->sampling;
#endif
		player->hardware_layout = FRAME_NV12 | colour_flags(frame, player->height, 0) | (result == 3 ? sampling : 0);
#ifdef __ANDROID__
		player->hardware_layout = FRAME_EXTERNAL;
#endif
		return result;
	}

	hxffmpeg_player_set_zero_copy(player, 0);
	return 0;
}

/* Main thread: the GL texture of plane 0 (Y) or 1 (UV) of the frame present_hardware gave 3 for */
int hxffmpeg_player_hardware_plane(HxFFmpegPlayer *player, int plane)
{
#if defined(_WIN32) || (defined(__linux__) && !defined(__ANDROID__))
	if (player->aux_interop && player->aux_free == cuda_free)
		return plane >= 0 && plane < 2 ? (int)((const CudaInterop *)player->aux_interop)->textures[plane] : 0;
#endif
#if defined(__linux__) && !defined(__ANDROID__)
	const VaInterop *interop = (const VaInterop *)player->interop;
	return interop && plane >= 0 && plane < 2 ? (int)interop->textures[plane] : 0;
#elif defined(__APPLE__)
	const AppleInterop *interop = (const AppleInterop *)player->interop;
	return interop && plane >= 0 && plane < 2 ? (int)interop->textures[plane] : 0;
#elif defined(__ANDROID__)
	const AndroidInterop *interop = (const AndroidInterop *)player->interop;
	return interop && plane == 0 ? (int)interop->texture : 0;
#else
	(void)player;
	(void)plane;
	return 0;
#endif
}

int hxffmpeg_player_hardware_layout(HxFFmpegPlayer *player)
{
	return player->hardware_layout;
}

/* Main thread: the share of the planes' width (axis 0) or height (1) that is picture */
double hxffmpeg_player_hardware_scale(HxFFmpegPlayer *player, int axis)
{
#ifdef __ANDROID__
	const AndroidInterop *interop = (const AndroidInterop *)player->interop;
	return interop && axis >= 0 && axis < 2 ? interop->scale[axis] : 1;
#else
	(void)player;
	(void)axis;
	return 1;
#endif
}

/* Lifetime */

static pthread_once_t log_once = PTHREAD_ONCE_INIT;

/* FFmpeg's warnings (protocol hints, skipped samples) are noise for a game; errors still reach the log */
static void init_log(void)
{
	av_log_set_level(AV_LOG_ERROR);
#ifndef __EMSCRIPTEN__
	avformat_network_init();
#endif
#ifdef HXFFMPEG_DEVICES
	avdevice_register_all();
#endif
}

HxFFmpegPlayer *hxffmpeg_player_create(void)
{
	pthread_once(&log_once, init_log);

	HxFFmpegPlayer *player = (HxFFmpegPlayer *)av_mallocz(sizeof(HxFFmpegPlayer));

	if (!player)
		return NULL;

	pthread_mutex_init(&player->lock, NULL);
	pthread_mutex_init(&player->ass_lock, NULL);
	pthread_cond_init(&player->cond, NULL);
	player->video_stream = -1;
	player->audio_track = -1;
	player->subtitle_track = -1;
	player->shown_slot = -1;
	player->length = -1;
	player->audio_fifo_pts = -1;
	player->url_size = -1;
	player->audio_mode = AUDIO_MODE_SOFTWARE;
	player->audio_main_serial = -1;
	player->rate = 1.0f;
	player->gpu_codec = -1;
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
#ifdef HXFFMPEG_FILTERS
	free_video_graph(player);
	av_frame_free(&player->filtered);
	av_frame_free(&player->audio_filtered);
	av_buffer_unref(&player->filter_device_ref);
	player->video_filter_failed = 0;
	av_channel_layout_uninit(&player->audio_graph_layout);
#endif
	sws_freeContext(player->scaler);
	player->scaler = NULL;

	for (int i = 0; i < FRAME_SLOTS; i++)
	{
		av_freep(&player->slots[i].pixels);
		av_frame_free(&player->slots[i].hw);
		player->slots[i].ready = 0;
	}

#ifdef __ANDROID__
	/* The image on screen is the reader's */
	if (player->interop)
		android_release_image((AndroidInterop *)player->interop);

	free_reader(player);
#endif

	close_audio(player);
	close_subtitles(player);
	close_ass(player);

	if (player->format)
	{
		AVIOContext *avio = player->avio;
		avformat_close_input(&player->format);

		if (avio && player->avio_opened)
			avio_closep(&avio);
		else if (avio)
		{
			av_freep(&avio->buffer);
			avio_context_free(&avio);
		}

		player->avio = NULL;
		player->avio_opened = 0;
	}

	if (player->file)
	{
		fclose(player->file);
		player->file = NULL;
	}

	queue_free(&player->video_queue);
	queue_free(&player->audio_queue);

	if (player->web_audio_configured)
	{
		web_audio_dispose((uintptr_t)player);
		player->web_audio_configured = 0;
	}

	swr_free(&player->web_resampler);
	av_freep(&player->web_audio_buffer);
	player->web_audio_buffer_frames = 0;
	player->web_resampler_rate = 0;
	player->web_resampler_channels = 0;
	av_freep(&player->web_audio_description);
	player->web_audio_description_size = 0;
	player->web_audio_codec[0] = '\\0';
	player->audio_mode = AUDIO_MODE_SOFTWARE;
	player->audio_config = 0;
	player->audio_main_config = 0;
	player->audio_main_serial = -1;
	player->web_audio_flushed = 0;

	if (player->audio_fifo)
	{
		av_audio_fifo_free(player->audio_fifo);
		player->audio_fifo = NULL;
	}

	clear_cues(player);
	av_freep(&player->cues);
	player->cue_capacity = 0;
	av_freep(&player->bitmaps);
	player->bitmap_capacity = 0;
	player->bitmaps_shown = 0;
	player->bitmap_signature = 0;
	av_freep(&player->subtitle_shown);
	av_freep(&player->path);
	av_freep(&player->data);
	av_freep(&player->url_block);
	player->url_block_start = 0;
	player->url_block_size = 0;
	player->url_size = -1;
	player->url_position = 0;
	av_freep(&player->web_description);
	player->web_description_size = 0;
	player->web_codec[0] = '\\0';
	gpu_free(player);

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
	free_interop(player);
	pthread_cond_destroy(&player->cond);
	pthread_mutex_destroy(&player->ass_lock);
	pthread_mutex_destroy(&player->lock);
	av_free(player->web_pixels);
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
	av_strlcpy(player->audio_language, language ? language : \"\", sizeof(player->audio_language));
}

void hxffmpeg_player_set_subtitle_language(HxFFmpegPlayer *player, const char *language)
{
	av_strlcpy(player->subtitle_language, language ? language : \"\", sizeof(player->subtitle_language));
}

void hxffmpeg_player_set_subtitle_font(HxFFmpegPlayer *player, const char *path)
{
	av_strlcpy(player->subtitle_font, path ? path : \"\", sizeof(player->subtitle_font));
}

void hxffmpeg_player_set_video_filter(HxFFmpegPlayer *player, const char *filter)
{
	av_strlcpy(player->video_filter, filter ? filter : \"\", sizeof(player->video_filter));
}

void hxffmpeg_player_set_device_options(HxFFmpegPlayer *player, const char *options)
{
	av_strlcpy(player->device_options, options ? options : \"\", sizeof(player->device_options));
}

void hxffmpeg_player_set_filter_device(HxFFmpegPlayer *player, const char *device)
{
	av_strlcpy(player->filter_device, device ? device : \"\", sizeof(player->filter_device));
}

void hxffmpeg_player_set_audio_filter(HxFFmpegPlayer *player, const char *filter)
{
	av_strlcpy(player->audio_filter, filter ? filter : \"\", sizeof(player->audio_filter));
#ifndef HXFFMPEG_FILTERS
	if (filter && *filter)
		av_log(NULL, AV_LOG_WARNING, \"hxffmpeg: built without HXFFMPEG_FILTERS, the audio filter is left out\\n\");
#endif
}

/* Sources */

static int start_worker(HxFFmpegPlayer *player)
{
	player->state = STATE_OPENING;
	player->repeats_left = player->repeat;
	push_event(player, HXFFMPEG_EVENT_OPENING);

	if (pthread_create(&player->worker, NULL, worker_main, player) != 0)
	{
		fail(player, \"Can not start the player's thread\", AVERROR(EAGAIN));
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

#ifdef __EMSCRIPTEN__
EM_JS_DEPS(hxffmpeg_player, \"$stringToNewUTF8\");

/* Relative to the page, as the worker would read it relative to its own script */
EM_JS(char *, hxffmpeg_resolve_url, (const char *url), {
	var text = UTF8ToString(url);
	try
	{
		text = new URL(text, typeof document != \"undefined\" ? document.baseURI : location.href).href;
	}
	catch (error) {}
	return stringToNewUTF8(text);
});
#endif

void hxffmpeg_set_ca_file(const char *path)
{
#ifndef __EMSCRIPTEN__
	av_freep(&ca_file);
	if (path && path[0])
		ca_file = av_strdup(path);
#else
	(void)path;
#endif
}

int hxffmpeg_player_open_url(HxFFmpegPlayer *player, const char *url)
{
	close_media(player);

	if (!url || !url[0])
		return AVERROR(EINVAL);

#ifdef __EMSCRIPTEN__
	char *resolved = hxffmpeg_resolve_url(url);
	player->path = av_strdup(resolved);
	free(resolved);
	player->url_size = -1;
	player->source = SOURCE_URL;
	return start_worker(player);
#else
#ifdef HXFFMPEG_DEVICES
	/* <device>://<what it opens>: v4l2:///dev/video0, x11grab://:0.0, dshow://video=Camera, avfoundation://0:0... */
	const char *rest = strstr(url, \"://\");
	char name[32];

	if (rest && rest - url < (int)sizeof(name))
	{
		av_strlcpy(name, url, rest - url + 1);

		const AVInputFormat *device = NULL;

		while ((device = av_input_video_device_next(device)) && !av_match_name(name, device->name)) {}

		if (!device)
			while ((device = av_input_audio_device_next(device)) && !av_match_name(name, device->name)) {}

		if (device)
		{
			player->path = av_strdup(rest + 3);
			player->device = device;
			player->source = SOURCE_DEVICE;
			return start_worker(player);
		}
	}
#endif
	player->path = av_strdup(url);
	player->source = SOURCE_URL;
	return start_worker(player);
#endif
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
	queue_clear(&player->video_queue);
	queue_clear(&player->audio_queue);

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
	else if (!player->want_play && !player->started && player->state != STATE_IDLE && player->state != STATE_ERROR)
	{
		/* Loaded but never played: resuming starts it, as with VLC */
		player->want_play = 1;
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

/* A seek to where the clock is, the loops left as they are */
static void reread(HxFFmpegPlayer *player)
{
	int64_t clock = clock_now(player);

	if (player->length > 0 && player->repeat != 0)
		clock %= player->length * 1000;
	const int repeats = player->repeats_left;
	const int wanted = player->want_play;
	request_seek(player, clock < 0 ? 0 : clock);
	player->repeats_left = repeats;
	player->playing = 0;
	player->want_play = wanted;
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
	pthread_mutex_lock(&player->lock);
	const int backend = player->backend == HXFFMPEG_BACKEND_SOFTWARE && player->hardware_frames ? HXFFMPEG_BACKEND_HARDWARE : player->backend;
	pthread_mutex_unlock(&player->lock);
	return backend;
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

		/* Reads again from here, so the cue on screen now shows too */
		if (track >= 0 && player->seekable && !player->ended)
			reread(player);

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
		const AVDictionaryEntry *entry = av_dict_get(stream->metadata, \"title\", NULL, 0);

		if (!entry)
			entry = av_dict_get(stream->metadata, \"language\", NULL, 0);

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

/* Draws the subtitles due at clock; 1 when they look different from before */
static int render_ass(HxFFmpegPlayer *player, int64_t clock)
{
	int changed = 0;

	pthread_mutex_lock(&player->ass_lock);

	if (player->ass_renderer && player->ass_track && player->width > 0 && player->height > 0)
	{
		if (player->ass_width != player->width || player->ass_height != player->height)
		{
			ass_set_frame_size(player->ass_renderer, player->width, player->height);
			ass_set_storage_size(player->ass_renderer, player->width, player->height);
			player->ass_width = player->width;
			player->ass_height = player->height;
		}

		player->ass_images = ass_render_frame(player->ass_renderer, player->ass_track, clock / 1000, &changed);
	}
	else if (player->ass_images)
	{
		player->ass_images = NULL;
		changed = 1;
	}

	pthread_mutex_unlock(&player->ass_lock);
	return changed != 0;
}

/* The subtitles over an RGBA frame */
static void blend_ass(HxFFmpegPlayer *player, uint8_t *pixels, int width, int height)
{
	for (const ASS_Image *image = player->ass_images; image; image = image->next)
	{
		const unsigned opacity = 255 - (image->color & 0xFF);
		const unsigned red = image->color >> 24, green = (image->color >> 16) & 0xFF, blue = (image->color >> 8) & 0xFF;
		const int w = image->dst_x + image->w <= width ? image->w : width - image->dst_x;
		const int h = image->dst_y + image->h <= height ? image->h : height - image->dst_y;

		if (opacity == 0 || image->dst_x < 0 || image->dst_y < 0)
			continue;

		for (int y = 0; y < h; y++)
		{
			const uint8_t *source = image->bitmap + (size_t)y * image->stride;
			uint8_t *target = pixels + ((size_t)(image->dst_y + y) * width + image->dst_x) * 4;

			for (int x = 0; x < w; x++, target += 4)
			{
				const unsigned k = (source[x] * opacity + 127) / 255;

				if (k == 0)
					continue;

				target[0] = (uint8_t)((red * k + target[0] * (255 - k) + 127) / 255);
				target[1] = (uint8_t)((green * k + target[1] * (255 - k) + 127) / 255);
				target[2] = (uint8_t)((blue * k + target[2] * (255 - k) + 127) / 255);
				target[3] = (uint8_t)(k + (target[3] * (255 - k) + 127) / 255);
			}
		}
	}
}

/* Main thread: which pictures show at the clock, the ones long past dropped */
static int render_bitmaps(HxFFmpegPlayer *player, int64_t clock)
{
	uint64_t signature = 1469598103934665603ULL;
	int shown = 0, kept = 0;

	pthread_mutex_lock(&player->ass_lock);

	for (int i = 0; i < player->bitmap_count; i++)
	{
		Bitmap *bitmap = &player->bitmaps[i];

		if (bitmap->end + 1000000 < clock)
		{
			av_free(bitmap->rgba);
			continue;
		}

		if (bitmap->start <= clock && clock < bitmap->end)
		{
			signature = (signature ^ (uint64_t)(uintptr_t)bitmap->rgba) * 1099511628211ULL;
			shown++;
		}

		player->bitmaps[kept++] = *bitmap;
	}

	player->bitmap_count = kept;
	player->bitmap_clock = clock;
	player->bitmaps_shown = shown;
	pthread_mutex_unlock(&player->ass_lock);

	const int changed = signature != player->bitmap_signature;
	player->bitmap_signature = signature;
	return changed;
}

/* The pictures over an RGBA frame, scaled from their canvas to it */
static void blend_bitmaps(HxFFmpegPlayer *player, uint8_t *pixels, int width, int height)
{
	pthread_mutex_lock(&player->ass_lock);

	for (int i = 0; i < player->bitmap_count && player->bitmaps_shown > 0; i++)
	{
		const Bitmap *bitmap = &player->bitmaps[i];

		if (bitmap->start > player->bitmap_clock || player->bitmap_clock >= bitmap->end)
			continue;

		const int64_t left = (int64_t)bitmap->x * width / bitmap->reference_width;
		const int64_t top = (int64_t)bitmap->y * height / bitmap->reference_height;
		const int64_t right = (int64_t)(bitmap->x + bitmap->w) * width / bitmap->reference_width;
		const int64_t bottom = (int64_t)(bitmap->y + bitmap->h) * height / bitmap->reference_height;

		if (right <= left || bottom <= top)
			continue;

		for (int64_t y = top < 0 ? 0 : top; y < bottom && y < height; y++)
		{
			const int sy = (int)((y - top) * bitmap->h / (bottom - top));
			const uint8_t *row = bitmap->rgba + (size_t)sy * bitmap->w * 4;
			uint8_t *target = pixels + ((size_t)y * width + (left < 0 ? 0 : left)) * 4;

			for (int64_t x = left < 0 ? 0 : left; x < right && x < width; x++, target += 4)
			{
				const uint8_t *source = row + (size_t)((x - left) * bitmap->w / (right - left)) * 4;
				const unsigned k = source[3];

				if (k == 0)
					continue;

				target[0] = (uint8_t)((source[0] * k + target[0] * (255 - k) + 127) / 255);
				target[1] = (uint8_t)((source[1] * k + target[1] * (255 - k) + 127) / 255);
				target[2] = (uint8_t)((source[2] * k + target[2] * (255 - k) + 127) / 255);
				target[3] = (uint8_t)(k + (target[3] * (255 - k) + 127) / 255);
			}
		}
	}

	pthread_mutex_unlock(&player->ass_lock);
}

static void choose_backend(HxFFmpegPlayer *player)
{
	const uintptr_t key = (uintptr_t)player;

	/* The Haxe side is yet to offer bgfx's decoder a texture */
	if (player->gpu_wanted && player->gpu_state == GPU_UNTRIED)
		return;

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
		fail(player, \"Can not decode the video\", result);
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

		if (!queue_pop(&player->video_queue, &packet))
			break;

		if (packet.serial == player->serial)
		{
			web_video_decode(key, packet.packet->data, packet.packet->size, (double)packet.pts, (packet.packet->flags & AV_PKT_FLAG_KEY) != 0);
			fed = 1;
		}

		av_packet_free(&packet.packet);
	}

	/* At the end the decoder is asked for the frames it still holds back, once */
	if (player->eof && player->video_queue.count == 0 && !player->web_flushed)
	{
		web_video_flush(key);
		player->web_flushed = 1;
	}

	return fed;
}

/* Audio through WebCodecs, on the main thread with the lock held */

/* Decoded audio, as planar floats at any rate, into the fifo as the player's format */
static void web_audio_store(HxFFmpegPlayer *player, int frames, int channels, int rate, int64_t pts)
{
	if (!player->audio_fifo || channels <= 0 || rate <= 0)
		return;

	if (!player->web_resampler || player->web_resampler_rate != rate || player->web_resampler_channels != channels)
	{
		swr_free(&player->web_resampler);

		AVChannelLayout in, out;
		av_channel_layout_default(&in, channels);
		av_channel_layout_default(&out, player->audio_channels);

		if (swr_alloc_set_opts2(&player->web_resampler, &out, AV_SAMPLE_FMT_S16, player->audio_rate, &in, AV_SAMPLE_FMT_FLTP, rate, 0, NULL) < 0
			|| swr_init(player->web_resampler) < 0)
		{
			swr_free(&player->web_resampler);
			return;
		}

		player->web_resampler_rate = rate;
		player->web_resampler_channels = channels;
	}

	const uint8_t *planes[16];

	for (int c = 0; c < channels && c < 16; c++)
		planes[c] = (const uint8_t *)(player->web_audio_buffer + (size_t)c * frames);

	const int capacity = swr_get_out_samples(player->web_resampler, frames);
	uint8_t *samples = NULL;

	if (capacity <= 0 || av_samples_alloc(&samples, NULL, player->audio_channels, capacity, AV_SAMPLE_FMT_S16, 0) < 0)
		return;

	const int converted = swr_convert(player->web_resampler, &samples, capacity, planes, frames);

	if (converted > 0)
	{
		if (av_audio_fifo_size(player->audio_fifo) == 0)
			player->audio_fifo_pts = pts >= 0 ? pts : 0;

		av_audio_fifo_write(player->audio_fifo, (void **)&samples, converted);
	}

	av_freep(&samples);
}

/* Gives up on WebCodecs for the audio; the worker decodes what is queued and what comes */
static void web_audio_give_up(HxFFmpegPlayer *player)
{
	if (player->web_audio_configured)
	{
		web_audio_dispose((uintptr_t)player);
		player->web_audio_configured = 0;
	}

	player->audio_mode = AUDIO_MODE_SOFTWARE;
	pthread_cond_broadcast(&player->cond);
}

static void update_web_audio(HxFFmpegPlayer *player)
{
	const uintptr_t key = (uintptr_t)player;

	if (player->audio_main_config != player->audio_config)
	{
		if (player->web_audio_configured)
		{
			web_audio_dispose(key);
			player->web_audio_configured = 0;
		}

		swr_free(&player->web_resampler);
		player->audio_main_config = player->audio_config;
		player->audio_main_serial = -1;
	}

	if (player->audio_mode == AUDIO_MODE_PENDING)
	{
		if (!player->web_audio_configured)
		{
			if (!web_audio_available())
			{
				web_audio_give_up(player);
				return;
			}

			web_audio_configure(key, player->web_audio_codec, player->web_audio_description, player->web_audio_description_size,
				player->web_audio_rate, player->web_audio_channels);
			player->web_audio_configured = 1;
		}

		switch (web_audio_state(key))
		{
			case WEB_VIDEO_PENDING:
				return;
			case WEB_VIDEO_HARDWARE:
			case WEB_VIDEO_SOFTWARE:
				player->audio_mode = AUDIO_MODE_WEB;
				break;
			default:
				web_audio_give_up(player);
				return;
		}
	}

	if (player->audio_mode != AUDIO_MODE_WEB)
		return;

	if (web_audio_state(key) == WEB_VIDEO_ERROR)
	{
		web_audio_give_up(player);
		return;
	}

	if (player->audio_main_serial != player->serial)
	{
		web_audio_reset(key);
		player->audio_main_serial = player->serial;
		player->web_audio_flushed = 0;
	}

	while (web_audio_pending(key) < WEB_AUDIO_PENDING_MAX)
	{
		Packet packet;

		if (!queue_pop(&player->audio_queue, &packet))
			break;

		if (packet.serial == player->serial)
			web_audio_decode(key, packet.packet->data, packet.packet->size, (double)packet.pts);

		av_packet_free(&packet.packet);
		pthread_cond_broadcast(&player->cond);
	}

	if (player->eof && player->audio_queue.count == 0 && !player->web_audio_flushed)
	{
		web_audio_flush(key);
		player->web_audio_flushed = 1;
	}

	int frames, channels, rate;
	double timestamp;

	while (web_audio_peek(key, &frames, &channels, &rate, &timestamp))
	{
		if (frames * channels > player->web_audio_buffer_frames)
		{
			av_freep(&player->web_audio_buffer);
			player->web_audio_buffer = (float *)av_malloc_array((size_t)frames * channels, sizeof(float));
			player->web_audio_buffer_frames = player->web_audio_buffer ? frames * channels : 0;
		}

		if (!player->web_audio_buffer)
		{
			web_audio_take(key, NULL);
			continue;
		}

		web_audio_take(key, player->web_audio_buffer);
		web_audio_store(player, frames, channels, rate, (int64_t)timestamp);
	}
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

/* bgfx's decoder, on the main thread. The texture lives on the Haxe side: these fill the memory bgfx gives it */

int hxffmpeg_player_gpu_codec(HxFFmpegPlayer *player)
{
	pthread_mutex_lock(&player->lock);
	int codec = -1;

	if (player->state == STATE_READY && player->video_stream >= 0 && player->backend == HXFFMPEG_BACKEND_NONE && player->gpu_state == GPU_UNTRIED)
	{
		/* Subtitles are drawn on the CPU, over a frame this decoder never hands out */
		if (player->gpu_wanted && player->gpu_codec >= 0 && hxffmpeg_hardware && !getenv(\"HXFFMPEG_NO_HARDWARE\") && player->subtitle_track < 0)
			codec = player->gpu_codec;
		else
			player->gpu_state = GPU_OFF;
	}

	pthread_mutex_unlock(&player->lock);
	return codec;
}

void hxffmpeg_player_set_gpu_wanted(HxFFmpegPlayer *player, int wanted)
{
	pthread_mutex_lock(&player->lock);
	player->gpu_wanted = wanted;
	pthread_mutex_unlock(&player->lock);
}

int hxffmpeg_player_gpu_init_size(HxFFmpegPlayer *player)
{
	return (int)sizeof(GpuInit) + player->gpu_params_size;
}

int hxffmpeg_player_gpu_fill_init(HxFFmpegPlayer *player, double memory)
{
	GpuMemory *target = (GpuMemory *)(uintptr_t)memory;

	if (!target || player->gpu_codec < 0 || target->size < sizeof(GpuInit) + (uint32_t)player->gpu_params_size)
		return 0;

	GpuInit init;
	memset(&init, 0, sizeof(init));
	init.magic = GPU_INIT_MAGIC;
	init.codec = player->gpu_codec;
	init.parameter_sets = target->data + sizeof(GpuInit);
	init.parameter_sets_size = (uint32_t)player->gpu_params_size;
	memcpy(target->data, &init, sizeof(init));
	memcpy(target->data + sizeof(GpuInit), player->gpu_params, (size_t)player->gpu_params_size);
	return 1;
}

/* Whether the texture took the stream. Turned off later, FFmpeg decodes again from where the clock is */
void hxffmpeg_player_set_gpu(HxFFmpegPlayer *player, int on)
{
	pthread_mutex_lock(&player->lock);

	if (on && player->gpu_state == GPU_UNTRIED)
	{
		player->gpu_state = GPU_ON;
		player->backend = HXFFMPEG_BACKEND_GPU;
		player->gpu_reset = 1;
		player->gpu_serial = player->serial;
		player->gpu_first = -1;
		player->gpu_last = -1;
		player->gpu_submitted = 0;
		player->gpu_tick_clock = -1;
		player->gpu_tick_submitted = 0;
		gpu_clear(player);
	}
	else if (!on)
	{
		player->gpu_state = GPU_OFF;
		gpu_clear(player);

		if (player->backend == HXFFMPEG_BACKEND_GPU)
		{
			player->backend = HXFFMPEG_BACKEND_NONE;
			request_seek(player, player->started ? clock_now(player) : player->not_before);
		}
	}

	pthread_mutex_unlock(&player->lock);
}

/* Takes the packets due soon as access units; returns the memory they need, 0 for none */
int hxffmpeg_player_gpu_prepare(HxFFmpegPlayer *player)
{
	pthread_mutex_lock(&player->lock);

	if (player->backend != HXFFMPEG_BACKEND_GPU)
	{
		pthread_mutex_unlock(&player->lock);
		return 0;
	}

	if (player->gpu_serial != player->serial)
	{
		gpu_clear(player);
		player->gpu_serial = player->serial;
		player->gpu_reset = 1;
		player->gpu_first = -1;
		player->gpu_last = -1;
	}

	while (player->gpu_au_count < GPU_MAX_AUS && player->video_queue.count > 0)
	{
		const Packet *next = &player->video_queue.items[player->video_queue.head];
		const int64_t base = player->started ? clock_now(player) : player->gpu_first;

		if (next->serial == player->serial && player->gpu_first >= 0 && next->pts > base + GPU_LEAD)
			break;

		Packet packet;
		queue_pop(&player->video_queue, &packet);

		/* After a reset the decoder starts at a key frame */
		const int usable = packet.serial == player->serial && (!player->gpu_reset || player->gpu_au_count > 0 || (packet.packet->flags & AV_PKT_FLAG_KEY));

		if (usable && gpu_stage(player, packet.packet, packet.pts))
		{
			if (player->gpu_first < 0 || packet.pts < player->gpu_first)
				player->gpu_first = packet.pts;

			player->gpu_last = packet.pts;
		}

		av_packet_free(&packet.packet);
	}

	pthread_cond_broadcast(&player->cond);

	const int size = player->gpu_au_count > 0 ? (int)(sizeof(GpuFrame) + sizeof(GpuAu) * (size_t)player->gpu_au_count) + player->gpu_bits_size : 0;
	pthread_mutex_unlock(&player->lock);
	return size;
}

int hxffmpeg_player_gpu_fill_frame(HxFFmpegPlayer *player, double memory)
{
	GpuMemory *target = (GpuMemory *)(uintptr_t)memory;

	pthread_mutex_lock(&player->lock);

	const size_t aus = sizeof(GpuAu) * (size_t)player->gpu_au_count;

	if (!target || player->gpu_au_count == 0 || target->size < sizeof(GpuFrame) + aus + (size_t)player->gpu_bits_size)
	{
		pthread_mutex_unlock(&player->lock);
		return 0;
	}

	GpuFrame frame;
	memset(&frame, 0, sizeof(frame));
	frame.magic = GPU_FRAME_MAGIC;
	frame.aus = (const GpuAu *)(target->data + sizeof(GpuFrame));
	frame.bitstream = target->data + sizeof(GpuFrame) + aus;
	frame.num_aus = (uint32_t)player->gpu_au_count;
	frame.presentation_time = player->started ? clock_now(player) : player->not_before;
	frame.flags = player->gpu_reset ? GPU_FRAME_SET : 0;
	memcpy(target->data, &frame, sizeof(frame));
	memcpy(target->data + sizeof(GpuFrame), player->gpu_aus, aus);
	memcpy(target->data + sizeof(GpuFrame) + aus, player->gpu_bits, (size_t)player->gpu_bits_size);

	player->gpu_submitted += player->gpu_au_count;
	player->gpu_reset = 0;
	gpu_clear(player);
	pthread_mutex_unlock(&player->lock);
	return 1;
}

int hxffmpeg_player_gpu_tick_size(void)
{
	return (int)sizeof(GpuFrame);
}

/* Whether the picture to show may have changed since the last tick */
int hxffmpeg_player_gpu_tick_due(HxFFmpegPlayer *player)
{
	pthread_mutex_lock(&player->lock);
	const int due = player->backend == HXFFMPEG_BACKEND_GPU && player->started
		&& (clock_now(player) != player->gpu_tick_clock || player->gpu_submitted != player->gpu_tick_submitted);
	pthread_mutex_unlock(&player->lock);
	return due;
}

/* The time to show: the decoder writes the picture due by then into the texture */
int hxffmpeg_player_gpu_fill_tick(HxFFmpegPlayer *player, double memory)
{
	GpuMemory *target = (GpuMemory *)(uintptr_t)memory;

	pthread_mutex_lock(&player->lock);

	if (!target || target->size < sizeof(GpuFrame) || player->backend != HXFFMPEG_BACKEND_GPU || !player->started)
	{
		pthread_mutex_unlock(&player->lock);
		return 0;
	}

	GpuFrame frame;
	memset(&frame, 0, sizeof(frame));
	frame.magic = GPU_FRAME_MAGIC;
	frame.presentation_time = clock_now(player);
	memcpy(target->data, &frame, sizeof(frame));
	player->gpu_tick_clock = frame.presentation_time;
	player->gpu_tick_submitted = player->gpu_submitted;
	pthread_mutex_unlock(&player->lock);
	return 1;
}

int hxffmpeg_player_gpu_submitted(HxFFmpegPlayer *player)
{
	pthread_mutex_lock(&player->lock);
	const int submitted = player->gpu_submitted;
	pthread_mutex_unlock(&player->lock);
	return submitted;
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

	if (player->audio_mode != AUDIO_MODE_SOFTWARE)
		update_web_audio(player);

	/* Starts the clock at the first frame, once asked to play */
	if (player->want_play && !player->started)
	{
		int64_t first = -1;

		if (player->video_stream < 0)
			first = player->audio_fifo_pts;
		else if (web)
		{
			const double timestamp = web_video_first_timestamp(key, (double)player->not_before);

			if (timestamp >= 0)
				first = (int64_t)timestamp;
		}
		else if (player->backend == HXFFMPEG_BACKEND_SOFTWARE)
		{
			const int slot = first_slot(player);

			if (slot >= 0)
				first = player->slots[slot].pts;
		}
		else if (player->backend == HXFFMPEG_BACKEND_GPU && player->gpu_submitted > 0)
			first = player->gpu_first;

		if (first >= 0 || (player->eof && player->video_queue.count == 0))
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

		if (render_ass(player, clock) | render_bitmaps(player, clock))
			player->frame_changed = 1;
	}

	/* The end: nothing left to read, decode or show */
	if (player->playing && player->eof && player->video_queue.count == 0 && !player->ended)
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

		if (player->audio_queue.count > 0 || (player->audio_mode == AUDIO_MODE_WEB && web_audio_pending((uintptr_t)player) > 0))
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

	/* Subtitles are drawn over the frame on the CPU */
	if (backend == HXFFMPEG_BACKEND_SOFTWARE || player->ass_images || player->bitmaps_shown)
		return -1;

	if (!changed)
		return 0;

	/* 2: copied, but an older frame than the one to show, so frame_changed stays */
	const int result = web_video_upload((uintptr_t)player, renderer, texture, player->width, player->height);

	if (result == 1)
	{
		pthread_mutex_lock(&player->lock);
		player->frame_changed = 0;
		pthread_mutex_unlock(&player->lock);
	}

	return result;
}

static const uint8_t *get_frame_pixels(HxFFmpegPlayer *player)
{
	pthread_mutex_lock(&player->lock);
	const int backend = player->backend;
	const uint8_t *pixels = backend == HXFFMPEG_BACKEND_SOFTWARE && player->shown_slot >= 0 ? player->slots[player->shown_slot].pixels : NULL;
	player->frame_changed = 0;
	pthread_mutex_unlock(&player->lock);

	if (backend == HXFFMPEG_BACKEND_SOFTWARE || backend == HXFFMPEG_BACKEND_NONE || player->width <= 0 || player->height <= 0)
		return pixels;

	/* WebCodecs, and the GPU could not take the frame: read it back instead */
	const int size = player->width * player->height * 4;

	if (player->web_pixels_size != size)
	{
		av_freep(&player->web_pixels);
		player->web_pixels = (uint8_t *)av_malloc(size);
		player->web_pixels_size = player->web_pixels ? size : 0;
	}

	if (!player->web_pixels || !web_video_read((uintptr_t)player, player->web_pixels, player->width, player->height))
		return NULL;

	return player->web_pixels;
}

/* Main thread: FRAME_* of the frame copy_frame gives next */
int hxffmpeg_player_frame_layout(HxFFmpegPlayer *player)
{
	pthread_mutex_lock(&player->lock);
	const int layout = player->backend == HXFFMPEG_BACKEND_SOFTWARE && player->shown_slot >= 0 ? player->slots[player->shown_slot].layout : FRAME_RGBA;
	pthread_mutex_unlock(&player->lock);
	return layout;
}

void hxffmpeg_player_set_planar(HxFFmpegPlayer *player, int on)
{
	pthread_mutex_lock(&player->lock);
	player->planar = on;
	pthread_mutex_unlock(&player->lock);
}

int hxffmpeg_player_copy_frame(HxFFmpegPlayer *player, uint8_t *pixels, int size)
{
	const int layout = hxffmpeg_player_frame_layout(player);
	const uint8_t *source = get_frame_pixels(player);
	const int width = player->width, height = player->height;
	const int needed = layout & FRAME_NV12 ? width * height + (width + 1) / 2 * 2 * ((height + 1) / 2) : width * height * 4;

	if (!source || size < needed || (layout & FRAME_HARDWARE))
		return 0;

	memcpy(pixels, source, (size_t)needed);

	if (layout & FRAME_RGBA)
	{
		blend_ass(player, pixels, width, height);
		blend_bitmaps(player, pixels, width, height);
	}

	return 1;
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
")
class Player
{
	/** FFmpeg's version, such as `9.1`. */
	public static var version(get, never):String;

	/** The options FFmpeg was configured with. */
	public static var configuration(get, never):String;

	/** Indicates whether players opened from now on may decode on the device's hardware. */
	public static var hardware(get, set):Bool;

	/**
	 * FFmpeg decoders to try first, by name and separated by commas, such as `h264_cuvid,hevc_qsv,av1_amf`.
	 * Each is used for the streams of its codec. The `HXFFMPEG_DECODERS` environment variable wins over it.
	 */
	public static var decoders(get, set):String;

	/**
	 * The hardware devices to decode on, in order and separated by commas, in place of the platform's own list,
	 * such as `cuda,vulkan,d3d12va`. The `HXFFMPEG_HWDEVICES` environment variable wins over it.
	 */
	public static var hardwareDevices(get, set):String;

	/** Indicates whether the media is playing. */
	public var isPlaying(get, never):Bool;

	/** The time in the media, in milliseconds. */
	public var time(get, set):Int64;

	/** The length of the media in milliseconds, `-1` when it is not known. */
	public var length(get, never):Int64;

	/** Indicates whether the media can seek. */
	public var isSeekable(get, never):Bool;

	/** The playback rate. */
	public var rate(get, set):Float;

	/** Why the media could not be played, after `PlayerEvent.ERROR`. */
	public var error(get, never):Null<String>;

	/** The video's width, `0` without video. */
	public var videoWidth(get, never):Int;

	/** The video's height, `0` without video. */
	public var videoHeight(get, never):Int;

	/** The audio's sample rate, `0` without audio. */
	public var audioRate(get, never):Int;

	/** The audio's channels, 1 or 2, `0` without audio. */
	public var audioChannels(get, never):Int;

	/** Who decodes the video. */
	public var videoBackend(get, never):VideoBackend;

	/** Number of audio tracks. */
	public var audioTrackCount(get, never):Int;

	/** The selected audio track, `-1` for none. */
	public var audioTrack(get, set):Int;

	/** Number of subtitle tracks. */
	public var subtitleTrackCount(get, never):Int;

	/** The selected subtitle track, `-1` for none. */
	public var subtitleTrack(get, set):Int;

	/** The subtitle on screen as plain text, lines separated by `\n`, or `null`. */
	public var subtitle(get, never):Null<String>;

	@:noCompletion
	private var handle:Null<cpp.Star<NativePlayer>>;

	@:noCompletion
	private var text:Bytes = Bytes.alloc(4096);

	/** Initializes a Player object. */
	public function new():Void
	{
		Web.init();

		handle = Native.create();
	}

	/**
	 * How many times the media plays again after its end: `0` once, `-1` forever.
	 * Set it before opening a media.
	 */
	public function setRepeat(repeat:Int):Void
	{
		if (handle != null)
			Native.setRepeat(handle, repeat);
	}

	/**
	 * The audio track to take: matched against the tracks' language tags and titles; `none` for no audio.
	 * Set it before opening a media.
	 */
	public function setAudioLanguage(language:String):Void
	{
		if (handle != null)
			Native.setAudioLanguage(handle, language);
	}

	/**
	 * The subtitle track to take: matched against the tracks' language tags and titles; `none` for no subtitles.
	 * Set it before opening a media.
	 */
	public function setSubtitleLanguage(language:String):Void
	{
		if (handle != null)
			Native.setSubtitleLanguage(handle, language);
	}

	/**
	 * The font file subtitles fall back on when the media brings none for a style and the system has no font for it.
	 * Set it before opening a media.
	 */
	public function setSubtitleFont(path:String):Void
	{
		if (handle != null)
			Native.setSubtitleFont(handle, path);
	}

	/**
	 * A filtergraph the video goes through, in FFmpeg's `-vf` syntax, e.g. `hflip,scale=640:-2`.
	 * Needs `-D HXFFMPEG_FILTERS`. Set it before opening a media.
	 */
	public function setVideoFilter(filter:String):Void
	{
		if (handle != null)
			Native.setVideoFilter(handle, filter);
	}

	/**
	 * The hardware device filters get when the video is decoded without one, as FFmpeg's `-filter_hw_device`:
	 * a type (`vulkan`, `vaapi`, `cuda`, `qsv`, `d3d11va`, `opencl`, ...), then `:` and the device, e.g. `vaapi:/dev/dri/renderD128`.
	 * Set it before opening a media.
	 */
	public function setFilterDevice(device:String):Void
	{
		if (handle != null)
			Native.setFilterDevice(handle, device);
	}

	/**
	 * Options for the capture device `openUrl` opens, `key=value` pairs split by `:`, e.g. `video_size=1280x720:framerate=30`.
	 * Needs `-D HXFFMPEG_DEVICES`. Set it before opening.
	 */
	public function setDeviceOptions(options:String):Void
	{
		if (handle != null)
			Native.setDeviceOptions(handle, options);
	}

	/**
	 * A filtergraph the audio goes through, in FFmpeg's `-af` syntax, e.g. `atempo=1.5`.
	 * Needs `-D HXFFMPEG_FILTERS`. Set it before opening a media.
	 */
	public function setAudioFilter(filter:String):Void
	{
		if (handle != null)
			Native.setAudioFilter(handle, filter);
	}

	/** Opens a file. Returns `false` when it can not be read. */
	public function openFile(path:String):Bool
	{
		return handle != null && Native.openFile(handle, path) >= 0;
	}

	/**
	 * Opens a URL, streamed with HTTP Range requests. On the web a relative one is resolved against the page.
	 * With `-D HXFFMPEG_DEVICES`, `<device>://` opens a capture device: `v4l2:///dev/video0`, `x11grab://:0.0`, `kmsgrab://`,
	 * `pulse://default`, `alsa://hw:0`, `dshow://video=Camera`, `gdigrab://desktop`, `avfoundation://0:0`, `android_camera://0`...
	 */
	public function openUrl(url:String):Bool
	{
		#if android
		writeCertificates();
		#end

		return handle != null && Native.openUrl(handle, url) >= 0;
	}

	#if android
	static var certificatesWritten:Bool = false;

	/**
	 * Android keeps one file per trusted certificate, and FFmpeg's TLS reads a single bundle: write the system's into
	 * one, once a run, for https to check servers against. Without it https still works, unchecked.
	 */
	static function writeCertificates():Void
	{
		if (certificatesWritten)
			return;

		certificatesWritten = true;

		try
		{
			// Android 14 updates them in the Conscrypt module
			var folder:String = '/apex/com.android.conscrypt/cacerts';

			if (!sys.FileSystem.exists(folder))
				folder = '/system/etc/security/cacerts';

			final bundle:StringBuf = new StringBuf();
			final pem:EReg = ~/-----BEGIN CERTIFICATE-----[^-]+-----END CERTIFICATE-----/;

			for (name in sys.FileSystem.readDirectory(folder))
			{
				final text:String = sys.io.File.getContent('$folder/$name');

				if (pem.match(text))
				{
					bundle.add(pem.matched(0));
					bundle.add('\n');
				}
			}

			if (bundle.length == 0)
				return;

			final path:String = haxe.io.Path.join([lime.system.System.applicationStorageDirectory, 'hxffmpeg-certificates.pem']);
			sys.io.File.saveContent(path, bundle.toString());
			Native.setCaFile(path);
		}
		catch (e:Dynamic)
		{
			trace('hxffmpeg: could not read the system certificates, https will not check servers: $e');
		}
	}
	#end

	/** Opens a media from its bytes, which are copied. */
	public function openBytes(bytes:Bytes):Bool
	{
		if (handle == null || bytes.length == 0)
			return false;

		return Native.openMemory(handle, cast cpp.NativeArray.address(bytes.getData(), 0).constRaw, bytes.length) >= 0;
	}

	/** Starts playing, or plays again from the start after `stop` or the end. */
	public function play():Void
	{
		if (handle != null)
			Native.play(handle);
	}

	/** Pauses playback. */
	public function pause():Void
	{
		if (handle != null)
			Native.pause(handle);
	}

	/** Resumes playback; starts a media that was opened and never played. */
	public function resume():Void
	{
		if (handle != null)
			Native.resume(handle);
	}

	/** Stops playback and goes back to the start. */
	public function stop():Void
	{
		if (handle != null)
			Native.stop(handle);
	}

	/** The next event, `PlayerEvent.NONE` when there is none. */
	public function pollEvent():PlayerEvent
	{
		return handle != null ? Native.pollEvent(handle) : NONE;
	}

	/** The title or language of an audio track, or `null`. */
	public function getAudioTrackName(track:Int):Null<String>
	{
		return handle != null ? readText(Native.getTrackName(handle, 0, track, rawText(), text.length)) : null;
	}

	/** The title or language of a subtitle track, or `null`. */
	public function getSubtitleTrackName(track:Int):Null<String>
	{
		return handle != null ? readText(Native.getTrackName(handle, 1, track, rawText(), text.length)) : null;
	}

	/**
	 * Advances the clock, feeds the decoders and picks the frame to show. Once a frame, before `upload`.
	 *
	 * @return `true` when the frame to show changed.
	 */
	public function update():Bool
	{
		return handle != null && Native.update(handle) != 0;
	}

	/**
	 * Copies the frame to show into a texture of the video's size, on the GPU, when WebCodecs decoded it.
	 *
	 * @param renderer What the texture belongs to.
	 * @param texture The texture's handle, as `bgfx.getInternalTexture` gives it.
	 * @return `1` when copied, `2` when an earlier frame was copied while this one is still being prepared, `0` when there was
	 *         nothing new to copy, `-1` when the frame can only be read with `copyFrame` (as while subtitles are on screen).
	 */
	public function upload(renderer:Renderer, texture:Float):Int
	{
		return handle != null ? Native.upload(handle, renderer, texture) : -1;
	}

	/**
	 * Lets bgfx's video decoder take the video, which `Video` does where lime has bgfx. Until it is offered a texture
	 * with `gpuCodec`, the player waits instead of decoding with FFmpeg.
	 */
	public function setGpuWanted(wanted:Bool):Void
	{
		if (handle != null)
			Native.setGpuWanted(handle, wanted ? 1 : 0);
	}

	/**
	 * The codec for bgfx's decoder, `-1` when the video is not for it: H.264 `0`, H.265 `1`, AV1 `2` (bgfx's `VideoCodec`).
	 * After `-1` the player does not ask again for this media.
	 */
	public function gpuCodec():Int
	{
		return handle != null ? Native.gpuCodec(handle) : -1;
	}

	/** The bytes of the memory `gpuFillInit` fills. */
	public function gpuInitSize():Int
	{
		return handle != null ? Native.gpuInitSize(handle) : 0;
	}

	/**
	 * Fills memory from `bgfx.alloc`, for `createTexture2D`, with what bgfx's decoder needs to start.
	 *
	 * @param memory The memory's native pointer, as `CFFIPointer.get` gives it.
	 */
	public function gpuFillInit(memory:Float):Bool
	{
		return handle != null && Native.gpuFillInit(handle, memory) != 0;
	}

	/**
	 * Whether bgfx's decoder took the video. Turned off after it did, FFmpeg decodes again from the time shown.
	 */
	public function setGpu(on:Bool):Void
	{
		if (handle != null)
			Native.setGpu(handle, on ? 1 : 0);
	}

	/** Takes the video due soon for bgfx's decoder; returns the bytes `gpuFillFrame` needs, `0` for nothing. */
	public function gpuPrepare():Int
	{
		return handle != null ? Native.gpuPrepare(handle) : 0;
	}

	/** Fills memory from `bgfx.alloc`, for `updateTexture2D`, with what `gpuPrepare` took. */
	public function gpuFillFrame(memory:Float):Bool
	{
		return handle != null && Native.gpuFillFrame(handle, memory) != 0;
	}

	/** The bytes of the memory `gpuFillTick` fills. */
	public static function gpuTickSize():Int
	{
		return Native.gpuTickSize();
	}

	/** Whether `gpuFillTick` has a new time to show. */
	public function gpuTickDue():Bool
	{
		return handle != null && Native.gpuTickDue(handle) != 0;
	}

	/** Fills memory from `bgfx.alloc`, for `updateTexture2D`, with the time to show; `false` before playback starts. */
	public function gpuFillTick(memory:Float):Bool
	{
		return handle != null && Native.gpuFillTick(handle, memory) != 0;
	}

	/** Access units handed to bgfx's decoder since it took the video. */
	public function gpuSubmitted():Int
	{
		return handle != null ? Native.gpuSubmitted(handle) : 0;
	}

	/**
	 * Lets FFmpeg's frames come as NV12 (a full size Y plane, then interleaved half size UV) for the GPU to convert,
	 * except while subtitles are on. `frameLayout` says which the next `copyFrame` gives.
	 */
	public function setPlanar(on:Bool):Void
	{
		if (handle != null)
			Native.setPlanar(handle, on ? 1 : 0);
	}

	/**
	 * Keeps hardware frames on the GPU for `presentHardware`, where the platform can: on Windows D3D11, D3D12, DXVA2, Quick Sync,
	 * VA-API and CUDA into desktop GL; on Linux VA-API, Vulkan, Quick Sync, V4L2 and Rockchip through EGL dma-bufs, CUDA and VDPAU;
	 * VideoToolbox on Apple; MediaCodec on Android.
	 * Call from the thread that renders.
	 */
	public function setZeroCopy(on:Bool):Void
	{
		if (handle != null)
			Native.setZeroCopy(handle, on ? 1 : 0);
	}

	/**
	 * Draws a `FrameLayout.HARDWARE` frame into a GL texture of the video's size, with the renderer's context current.
	 *
	 * @return `1` drawn, `2` nothing new, `3` the frame's planes are in `hardwarePlane`'s textures for the caller to draw,
	 *         `0` failed: the frame is lost and frames come as pixels from then on.
	 */
	public function presentHardware(glTexture:Int):Int
	{
		return handle != null ? Native.presentHardware(handle, glTexture) : 0;
	}

	/** The GL texture of plane `0` (Y) or `1` (UV) of the frame `presentHardware` gave `3` for. */
	public function hardwarePlane(plane:Int):Int
	{
		return handle != null ? Native.hardwarePlane(handle, plane) : 0;
	}

	/** The share of the planes' width (`0`) or height (`1`) that is picture, for `presentHardware`'s `3`. */
	public function hardwareScale(axis:Int):Float
	{
		return handle != null ? Native.hardwareScale(handle, axis) : 1;
	}

	/** `FrameLayout` flags of the planes `presentHardware` gave `3` for. */
	public function hardwareLayout():Int
	{
		return handle != null ? Native.hardwareLayout(handle) : 0;
	}

	/** `FrameLayout` flags of the frame `copyFrame` gives next. */
	public function frameLayout():Int
	{
		return handle != null ? Native.frameLayout(handle) : FrameLayout.RGBA;
	}

	/**
	 * Copies the frame to show: RGBA with the subtitles drawn over it, or NV12 (see `setPlanar`).
	 *
	 * @param pixels At least `videoWidth * videoHeight * 4` bytes.
	 * @return `false` when there is no such frame.
	 */
	public function copyFrame(pixels:Bytes):Bool
	{
		if (handle == null || pixels.length < videoWidth * videoHeight * 4)
			return false;

		return Native.copyFrame(handle, cast cpp.NativeArray.address(pixels.getData(), 0).raw, pixels.length) != 0;
	}

	/**
	 * Takes the audio due by now plus the output's lead, as interleaved signed 16 bit samples.
	 *
	 * @param samples Where the audio goes.
	 * @return The frames written.
	 */
	public function readAudio(samples:Bytes):Int
	{
		final channels:Int = audioChannels;

		if (handle == null || channels <= 0)
			return 0;

		return Native.readAudio(handle, cast cpp.NativeArray.address(samples.getData(), 0).raw, Std.int(samples.length / (2 * channels)));
	}

	/** Stops the player and frees it; the object does nothing after. */
	public function dispose():Void
	{
		if (handle != null)
		{
			Native.destroy(handle);

			handle = null;
		}
	}

	@:noCompletion
	private inline function rawText():cpp.RawPointer<cpp.Char>
	{
		return cast cpp.NativeArray.address(text.getData(), 0).raw;
	}

	@:noCompletion
	private function readText(size:Int):Null<String>
	{
		if (size < 0)
			return null;

		return text.getString(0, size < text.length ? size : text.length - 1);
	}

	@:noCompletion
	private static function get_version():String
	{
		return Native.version().toString();
	}

	@:noCompletion
	private static function get_configuration():String
	{
		return Native.configuration().toString();
	}

	@:noCompletion
	private static function get_hardware():Bool
	{
		return untyped __cpp__('hxffmpeg_hardware != 0');
	}

	@:noCompletion
	private static function set_hardware(value:Bool):Bool
	{
		untyped __cpp__('hxffmpeg_hardware = {0} ? 1 : 0', value);
		return value;
	}

	@:noCompletion
	private static function get_decoders():String
	{
		return untyped __cpp__('::String(hxffmpeg_decoders)');
	}

	@:noCompletion
	private static function set_decoders(value:String):String
	{
		untyped __cpp__('av_strlcpy(hxffmpeg_decoders, ({0}).utf8_str(), sizeof(hxffmpeg_decoders))', value != null ? value : '');
		return value;
	}

	@:noCompletion
	private static function get_hardwareDevices():String
	{
		return untyped __cpp__('::String(hxffmpeg_devices)');
	}

	@:noCompletion
	private static function set_hardwareDevices(value:String):String
	{
		untyped __cpp__('av_strlcpy(hxffmpeg_devices, ({0}).utf8_str(), sizeof(hxffmpeg_devices))', value != null ? value : '');
		return value;
	}

	@:noCompletion
	private function get_isPlaying():Bool
	{
		return handle != null && Native.isPlaying(handle) != 0;
	}

	@:noCompletion
	private function get_time():Int64
	{
		return handle != null ? Native.getTime(handle) : 0;
	}

	@:noCompletion
	private function set_time(value:Int64):Int64
	{
		if (handle != null)
			Native.setTime(handle, value);

		return value;
	}

	@:noCompletion
	private function get_length():Int64
	{
		return handle != null ? Native.getLength(handle) : -1;
	}

	@:noCompletion
	private function get_isSeekable():Bool
	{
		return handle != null && Native.isSeekable(handle) != 0;
	}

	@:noCompletion
	private function get_rate():Float
	{
		return handle != null ? Native.getRate(handle) : 1;
	}

	@:noCompletion
	private function set_rate(value:Float):Float
	{
		if (handle != null)
			Native.setRate(handle, value);

		return value;
	}

	@:noCompletion
	private function get_error():Null<String>
	{
		return handle != null ? readText(Native.getError(handle, rawText(), text.length)) : null;
	}

	@:noCompletion
	private function get_videoWidth():Int
	{
		return handle != null ? Native.getVideoWidth(handle) : 0;
	}

	@:noCompletion
	private function get_videoHeight():Int
	{
		return handle != null ? Native.getVideoHeight(handle) : 0;
	}

	@:noCompletion
	private function get_audioRate():Int
	{
		return handle != null ? Native.getAudioRate(handle) : 0;
	}

	@:noCompletion
	private function get_audioChannels():Int
	{
		return handle != null ? Native.getAudioChannels(handle) : 0;
	}

	@:noCompletion
	private function get_videoBackend():VideoBackend
	{
		return handle != null ? Native.getVideoBackend(handle) : NONE;
	}

	@:noCompletion
	private function get_audioTrackCount():Int
	{
		return handle != null ? Native.getAudioTrackCount(handle) : 0;
	}

	@:noCompletion
	private function get_audioTrack():Int
	{
		return handle != null ? Native.getAudioTrack(handle) : -1;
	}

	@:noCompletion
	private function set_audioTrack(value:Int):Int
	{
		if (handle != null)
			Native.setAudioTrack(handle, value);

		return value;
	}

	@:noCompletion
	private function get_subtitleTrackCount():Int
	{
		return handle != null ? Native.getSubtitleTrackCount(handle) : 0;
	}

	@:noCompletion
	private function get_subtitleTrack():Int
	{
		return handle != null ? Native.getSubtitleTrack(handle) : -1;
	}

	@:noCompletion
	private function set_subtitleTrack(value:Int):Int
	{
		if (handle != null)
			Native.setSubtitleTrack(handle, value);

		return value;
	}

	@:noCompletion
	private function get_subtitle():Null<String>
	{
		return handle != null ? readText(Native.getSubtitle(handle, rawText(), text.length)) : null;
	}
}

@:native('HxFFmpegPlayer')
@:unreflective
private extern class NativePlayer {}

/** The player's C++ functions, defined above in this file. */
@:unreflective
private extern class Native
{
	@:native('hxffmpeg_version')
	static function version():cpp.ConstCharStar;

	@:native('hxffmpeg_configuration')
	static function configuration():cpp.ConstCharStar;

	@:native('hxffmpeg_player_create')
	static function create():cpp.Star<NativePlayer>;

	@:native('hxffmpeg_player_destroy')
	static function destroy(player:cpp.Star<NativePlayer>):Void;

	@:native('hxffmpeg_player_set_repeat')
	static function setRepeat(player:cpp.Star<NativePlayer>, repeat:Int):Void;

	@:native('hxffmpeg_player_set_audio_language')
	static function setAudioLanguage(player:cpp.Star<NativePlayer>, language:cpp.ConstCharStar):Void;

	@:native('hxffmpeg_player_set_subtitle_language')
	static function setSubtitleLanguage(player:cpp.Star<NativePlayer>, language:cpp.ConstCharStar):Void;

	@:native('hxffmpeg_player_set_subtitle_font')
	static function setSubtitleFont(player:cpp.Star<NativePlayer>, path:cpp.ConstCharStar):Void;

	@:native('hxffmpeg_player_set_video_filter')
	static function setVideoFilter(player:cpp.Star<NativePlayer>, filter:cpp.ConstCharStar):Void;

	@:native('hxffmpeg_player_set_device_options')
	static function setDeviceOptions(player:cpp.Star<NativePlayer>, options:cpp.ConstCharStar):Void;

	@:native('hxffmpeg_player_set_filter_device')
	static function setFilterDevice(player:cpp.Star<NativePlayer>, device:cpp.ConstCharStar):Void;

	@:native('hxffmpeg_player_set_audio_filter')
	static function setAudioFilter(player:cpp.Star<NativePlayer>, filter:cpp.ConstCharStar):Void;

	@:native('hxffmpeg_player_open_file')
	static function openFile(player:cpp.Star<NativePlayer>, path:cpp.ConstCharStar):Int;

	@:native('hxffmpeg_set_ca_file')
	static function setCaFile(path:cpp.ConstCharStar):Void;

	@:native('hxffmpeg_player_open_url')
	static function openUrl(player:cpp.Star<NativePlayer>, url:cpp.ConstCharStar):Int;

	@:native('hxffmpeg_player_open_memory')
	static function openMemory(player:cpp.Star<NativePlayer>, data:cpp.RawConstPointer<cpp.UInt8>, size:cpp.SizeT):Int;

	@:native('hxffmpeg_player_play')
	static function play(player:cpp.Star<NativePlayer>):Void;

	@:native('hxffmpeg_player_pause')
	static function pause(player:cpp.Star<NativePlayer>):Void;

	@:native('hxffmpeg_player_resume')
	static function resume(player:cpp.Star<NativePlayer>):Void;

	@:native('hxffmpeg_player_stop')
	static function stop(player:cpp.Star<NativePlayer>):Void;

	@:native('hxffmpeg_player_is_playing')
	static function isPlaying(player:cpp.Star<NativePlayer>):Int;

	@:native('hxffmpeg_player_get_time')
	static function getTime(player:cpp.Star<NativePlayer>):cpp.Int64;

	@:native('hxffmpeg_player_set_time')
	static function setTime(player:cpp.Star<NativePlayer>, time:cpp.Int64):Void;

	@:native('hxffmpeg_player_get_length')
	static function getLength(player:cpp.Star<NativePlayer>):cpp.Int64;

	@:native('hxffmpeg_player_is_seekable')
	static function isSeekable(player:cpp.Star<NativePlayer>):Int;

	@:native('hxffmpeg_player_get_rate')
	static function getRate(player:cpp.Star<NativePlayer>):cpp.Float32;

	@:native('hxffmpeg_player_set_rate')
	static function setRate(player:cpp.Star<NativePlayer>, rate:cpp.Float32):Void;

	@:native('hxffmpeg_player_poll_event')
	static function pollEvent(player:cpp.Star<NativePlayer>):PlayerEvent;

	@:native('hxffmpeg_player_get_error')
	static function getError(player:cpp.Star<NativePlayer>, buffer:cpp.RawPointer<cpp.Char>, size:Int):Int;

	@:native('hxffmpeg_player_get_video_width')
	static function getVideoWidth(player:cpp.Star<NativePlayer>):Int;

	@:native('hxffmpeg_player_get_video_height')
	static function getVideoHeight(player:cpp.Star<NativePlayer>):Int;

	@:native('hxffmpeg_player_get_audio_rate')
	static function getAudioRate(player:cpp.Star<NativePlayer>):Int;

	@:native('hxffmpeg_player_get_audio_channels')
	static function getAudioChannels(player:cpp.Star<NativePlayer>):Int;

	@:native('hxffmpeg_player_get_video_backend')
	static function getVideoBackend(player:cpp.Star<NativePlayer>):VideoBackend;

	@:native('hxffmpeg_player_get_audio_track_count')
	static function getAudioTrackCount(player:cpp.Star<NativePlayer>):Int;

	@:native('hxffmpeg_player_get_audio_track')
	static function getAudioTrack(player:cpp.Star<NativePlayer>):Int;

	@:native('hxffmpeg_player_set_audio_track')
	static function setAudioTrack(player:cpp.Star<NativePlayer>, track:Int):Void;

	@:native('hxffmpeg_player_get_subtitle_track_count')
	static function getSubtitleTrackCount(player:cpp.Star<NativePlayer>):Int;

	@:native('hxffmpeg_player_get_subtitle_track')
	static function getSubtitleTrack(player:cpp.Star<NativePlayer>):Int;

	@:native('hxffmpeg_player_set_subtitle_track')
	static function setSubtitleTrack(player:cpp.Star<NativePlayer>, track:Int):Void;

	@:native('hxffmpeg_player_get_track_name')
	static function getTrackName(player:cpp.Star<NativePlayer>, kind:Int, track:Int, buffer:cpp.RawPointer<cpp.Char>, size:Int):Int;

	@:native('hxffmpeg_player_get_subtitle')
	static function getSubtitle(player:cpp.Star<NativePlayer>, buffer:cpp.RawPointer<cpp.Char>, size:Int):Int;

	@:native('hxffmpeg_player_update')
	static function update(player:cpp.Star<NativePlayer>):Int;

	@:native('hxffmpeg_player_upload')
	static function upload(player:cpp.Star<NativePlayer>, renderer:Renderer, texture:Float):Int;

	@:native('hxffmpeg_player_set_gpu_wanted')
	static function setGpuWanted(player:cpp.Star<NativePlayer>, wanted:Int):Void;

	@:native('hxffmpeg_player_gpu_codec')
	static function gpuCodec(player:cpp.Star<NativePlayer>):Int;

	@:native('hxffmpeg_player_gpu_init_size')
	static function gpuInitSize(player:cpp.Star<NativePlayer>):Int;

	@:native('hxffmpeg_player_gpu_fill_init')
	static function gpuFillInit(player:cpp.Star<NativePlayer>, memory:Float):Int;

	@:native('hxffmpeg_player_set_gpu')
	static function setGpu(player:cpp.Star<NativePlayer>, on:Int):Void;

	@:native('hxffmpeg_player_gpu_prepare')
	static function gpuPrepare(player:cpp.Star<NativePlayer>):Int;

	@:native('hxffmpeg_player_gpu_fill_frame')
	static function gpuFillFrame(player:cpp.Star<NativePlayer>, memory:Float):Int;

	@:native('hxffmpeg_player_gpu_tick_size')
	static function gpuTickSize():Int;

	@:native('hxffmpeg_player_gpu_tick_due')
	static function gpuTickDue(player:cpp.Star<NativePlayer>):Int;

	@:native('hxffmpeg_player_gpu_fill_tick')
	static function gpuFillTick(player:cpp.Star<NativePlayer>, memory:Float):Int;

	@:native('hxffmpeg_player_gpu_submitted')
	static function gpuSubmitted(player:cpp.Star<NativePlayer>):Int;

	@:native('hxffmpeg_player_set_zero_copy')
	static function setZeroCopy(player:cpp.Star<NativePlayer>, on:Int):Void;

	@:native('hxffmpeg_player_present_hardware')
	static function presentHardware(player:cpp.Star<NativePlayer>, glTexture:Int):Int;

	@:native('hxffmpeg_player_hardware_plane')
	static function hardwarePlane(player:cpp.Star<NativePlayer>, plane:Int):Int;

	@:native('hxffmpeg_player_hardware_scale')
	static function hardwareScale(player:cpp.Star<NativePlayer>, axis:Int):Float;

	@:native('hxffmpeg_player_hardware_layout')
	static function hardwareLayout(player:cpp.Star<NativePlayer>):Int;

	@:native('hxffmpeg_player_set_planar')
	static function setPlanar(player:cpp.Star<NativePlayer>, on:Int):Void;

	@:native('hxffmpeg_player_frame_layout')
	static function frameLayout(player:cpp.Star<NativePlayer>):Int;

	@:native('hxffmpeg_player_copy_frame')
	static function copyFrame(player:cpp.Star<NativePlayer>, pixels:cpp.RawPointer<cpp.UInt8>, size:Int):Int;

	@:native('hxffmpeg_player_read_audio')
	static function readAudio(player:cpp.Star<NativePlayer>, out:cpp.RawPointer<cpp.Int16>, maxFrames:Int):Int;
}
