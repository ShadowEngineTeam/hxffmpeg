#ifndef HXFFMPEG_H
#define HXFFMPEG_H

/*
 * hxffmpeg: the C API the Haxe classes call. FFmpeg's own headers stay out of it, so it can be included from the
 * C++ that hxcpp generates.
 *
 * A player reads its media on a thread of its own and decodes on it, or in the browser's decoder (WebCodecs). The
 * functions marked "main thread" must be called from the thread that renders, once per frame: they move decoded
 * frames to the screen, and on the web drive WebCodecs, which lives there.
 *
 * Times are in milliseconds. Strings come back through a caller's buffer: the functions that fill one return the
 * length the whole string needs in bytes, without the terminator, or -1 when there is no string.
 */

#include <stddef.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

/* Events, as hxffmpeg_player_poll_event returns them. */
#define HXFFMPEG_EVENT_NONE 0
/* A media started opening. */
#define HXFFMPEG_EVENT_OPENING 1
/* The video's size is known (hxffmpeg_player_get_video_width and _height): make its texture now. */
#define HXFFMPEG_EVENT_VIDEO_FORMAT 2
/* The audio's format is known (hxffmpeg_player_get_audio_rate and _channels): set up its output now. */
#define HXFFMPEG_EVENT_AUDIO_FORMAT 3
#define HXFFMPEG_EVENT_PLAYING 4
#define HXFFMPEG_EVENT_PAUSED 5
#define HXFFMPEG_EVENT_STOPPED 6
#define HXFFMPEG_EVENT_END_REACHED 7
/* hxffmpeg_player_get_error says what happened. */
#define HXFFMPEG_EVENT_ERROR 8
#define HXFFMPEG_EVENT_LENGTH_CHANGED 9
/* The subtitle on screen changed (hxffmpeg_player_get_subtitle). */
#define HXFFMPEG_EVENT_SUBTITLE_CHANGED 10

/* Where the video is decoded, as hxffmpeg_player_get_video_backend returns it. */
#define HXFFMPEG_BACKEND_NONE 0
/* WebCodecs, on the device's hardware decoder. */
#define HXFFMPEG_BACKEND_WEBCODECS_HARDWARE 1
/* WebCodecs, on the browser's own software decoder. */
#define HXFFMPEG_BACKEND_WEBCODECS 2
/* FFmpeg's decoder, on the player's threads. */
#define HXFFMPEG_BACKEND_SOFTWARE 3

/* What hxffmpeg_player_upload copies frames into. */
#define HXFFMPEG_RENDERER_NONE 0
/* A WebGPU texture, its handle as Emscripten's WebGPU bindings give it (bgfx::getInternalTexture). */
#define HXFFMPEG_RENDERER_WEBGPU 1
/* A WebGL 2 texture, its GL name (bgfx::getInternalTexture). */
#define HXFFMPEG_RENDERER_WEBGL 2

typedef struct HxFFmpegPlayer HxFFmpegPlayer;

/* FFmpeg's version string, such as "9.1". */
const char *hxffmpeg_version(void);

/* The FFmpeg configure line hxffmpeg was configured with for this target. */
const char *hxffmpeg_configuration(void);

/* Lifetime */
HxFFmpegPlayer *hxffmpeg_player_create(void);
/* Stops the player's threads and frees everything it holds. */
void hxffmpeg_player_destroy(HxFFmpegPlayer *player);

/*
 * Settings a media takes when it opens; set them before hxffmpeg_player_open_*.
 * repeat: how many more times the media plays after the first, -1 for ever (VLC's input-repeat).
 * Languages are matched against the tracks' language tags ("eng", "English"...); "none" turns that track kind off,
 * NULL or "" takes the default track.
 */
void hxffmpeg_player_set_repeat(HxFFmpegPlayer *player, int repeat);
void hxffmpeg_player_set_audio_language(HxFFmpegPlayer *player, const char *language);
void hxffmpeg_player_set_subtitle_language(HxFFmpegPlayer *player, const char *language);

/*
 * Sources. Each closes the media before it and opens its own on the player's thread; HXFFMPEG_EVENT_OPENING, then
 * the format events or HXFFMPEG_EVENT_ERROR, follow. Return 0, or a negative number when the source can not be used.
 */
/* A file, opened with fopen (the Emscripten file system on the web). */
int hxffmpeg_player_open_file(HxFFmpegPlayer *player, const char *path);
/* Media in memory, copied before the call returns. */
int hxffmpeg_player_open_memory(HxFFmpegPlayer *player, const uint8_t *data, size_t size);
/*
 * A URL, streamed with HTTP Range requests, relative ones from the page (the web only, for now). Servers that do not
 * take ranges send the whole media, which then plays from memory; a cross-origin server must allow Range and
 * expose Content-Range for seeking past what was read.
 */
int hxffmpeg_player_open_url(HxFFmpegPlayer *player, const char *url);

/* Playback */
/* Starts playing, or plays again from the start after hxffmpeg_player_stop or the end. */
void hxffmpeg_player_play(HxFFmpegPlayer *player);
void hxffmpeg_player_pause(HxFFmpegPlayer *player);
/* Plays again after hxffmpeg_player_pause; does nothing otherwise. */
void hxffmpeg_player_resume(HxFFmpegPlayer *player);
/* Stops and rewinds. */
void hxffmpeg_player_stop(HxFFmpegPlayer *player);
/* 1 while playing (not paused, stopped or waiting to start). */
int hxffmpeg_player_is_playing(HxFFmpegPlayer *player);

/* Time */
int64_t hxffmpeg_player_get_time(HxFFmpegPlayer *player);
/* Seeks to a time, to the keyframe before it, then decodes up to it. */
void hxffmpeg_player_set_time(HxFFmpegPlayer *player, int64_t time);
/* -1 until known. */
int64_t hxffmpeg_player_get_length(HxFFmpegPlayer *player);
int hxffmpeg_player_is_seekable(HxFFmpegPlayer *player);
float hxffmpeg_player_get_rate(HxFFmpegPlayer *player);
void hxffmpeg_player_set_rate(HxFFmpegPlayer *player, float rate);

/* Events */
int hxffmpeg_player_poll_event(HxFFmpegPlayer *player);
int hxffmpeg_player_get_error(HxFFmpegPlayer *player, char *buffer, int size);

/* Format */
int hxffmpeg_player_get_video_width(HxFFmpegPlayer *player);
int hxffmpeg_player_get_video_height(HxFFmpegPlayer *player);
int hxffmpeg_player_get_audio_rate(HxFFmpegPlayer *player);
int hxffmpeg_player_get_audio_channels(HxFFmpegPlayer *player);
/* One of HXFFMPEG_BACKEND_*; can change once after HXFFMPEG_EVENT_VIDEO_FORMAT, when WebCodecs turns a codec down. */
int hxffmpeg_player_get_video_backend(HxFFmpegPlayer *player);

/* Tracks, numbered from 0 in the order the media lists them; -1 is none. */
int hxffmpeg_player_get_audio_track_count(HxFFmpegPlayer *player);
int hxffmpeg_player_get_audio_track(HxFFmpegPlayer *player);
void hxffmpeg_player_set_audio_track(HxFFmpegPlayer *player, int track);
int hxffmpeg_player_get_subtitle_track_count(HxFFmpegPlayer *player);
int hxffmpeg_player_get_subtitle_track(HxFFmpegPlayer *player);
void hxffmpeg_player_set_subtitle_track(HxFFmpegPlayer *player, int track);
/* The track's title or language, else -1. kind: 0 audio, 1 subtitle. */
int hxffmpeg_player_get_track_name(HxFFmpegPlayer *player, int kind, int track, char *buffer, int size);

/* The subtitle on screen as plain text, lines separated by "\n", or -1 when there is none. */
int hxffmpeg_player_get_subtitle(HxFFmpegPlayer *player, char *buffer, int size);

/*
 * Main thread, once per frame: advances the clock, feeds the decoders and picks the frame to show.
 * Returns 1 when the frame to show changed.
 */
int hxffmpeg_player_update(HxFFmpegPlayer *player);

/*
 * Main thread: copies the frame to show into a texture of the video's size, on the GPU when the frame came from
 * WebCodecs. Returns 1 when copied, 0 when there was nothing new, -1 when this frame can only be read with
 * hxffmpeg_player_get_frame_pixels.
 */
int hxffmpeg_player_upload(HxFFmpegPlayer *player, int renderer, double texture);

/*
 * Main thread: the frame to show as RGBA, video width * height * 4 bytes, when it was decoded by FFmpeg, else NULL.
 * Valid until the next hxffmpeg_player_update.
 */
const uint8_t *hxffmpeg_player_get_frame_pixels(HxFFmpegPlayer *player);

/*
 * Main thread: up to max_frames frames of audio, interleaved signed 16 bit at the audio's rate and channel count,
 * as far as the clock has come plus the output's latency. Returns the frames written.
 */
int hxffmpeg_player_read_audio(HxFFmpegPlayer *player, int16_t *out, int max_frames);

#ifdef __cplusplus
}
#endif

#endif
