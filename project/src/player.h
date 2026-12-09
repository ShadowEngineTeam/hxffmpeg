#ifndef HXFFMPEG_PLAYER_H
#define HXFFMPEG_PLAYER_H

/*
 * What player.c and the web glue (web.c) share. The web glue drives WebCodecs on the main thread; where there is
 * none (every target but Emscripten, for now) its functions say so and the player decodes with FFmpeg.
 */

#include <stdint.h>

/*
 * Does nothing; calling it keeps web.c in the link. Its EM_JS functions define no symbol of their own, so a linker
 * taking objects from a static library would otherwise leave web.c out.
 */
void web_link(void);

/* web_video_state */
#define WEB_VIDEO_PENDING 0
#define WEB_VIDEO_HARDWARE 1
#define WEB_VIDEO_SOFTWARE 2
#define WEB_VIDEO_UNSUPPORTED 3
#define WEB_VIDEO_ERROR 4

/* 1 when this build has WebCodecs glue and the page has VideoDecoder. */
int web_video_available(void);

/*
 * Starts checking, then configuring, a decoder for the player's key: prefer-hardware first, then no-preference.
 * description may be NULL. Asynchronous: poll web_video_state.
 */
void web_video_configure(uintptr_t key, const char *codec, const uint8_t *description, int description_size, int width, int height);
int web_video_state(uintptr_t key);
/* Chunks in the decoder plus frames it has output and are not shown yet. */
int web_video_pending(uintptr_t key);
void web_video_decode(uintptr_t key, const uint8_t *data, int size, double timestamp, int keyframe);
/* Drops every chunk and frame, after a seek; the decoder keeps its configuration. */
void web_video_reset(uintptr_t key);
/* Asks for every frame of the chunks given so far, at the end of the media. */
void web_video_flush(uintptr_t key);
/* The timestamp of the earliest frame not shown yet, in microseconds, or -1. */
double web_video_first_timestamp(uintptr_t key);
/*
 * Shows the newest frame at or before clock (microseconds), closing the ones before it; frames before
 * not_before are dropped unseen. Returns 1 when the frame to show changed.
 */
int web_video_select(uintptr_t key, double clock, double not_before);
/* 1 when a frame is shown. */
int web_video_has_frame(uintptr_t key);
/* Copies the shown frame into a texture; see hxffmpeg_player_upload. */
int web_video_upload(uintptr_t key, int renderer, double texture, int width, int height);
void web_video_dispose(uintptr_t key);

/* Audio: the same states as video, from AudioDecoder; decoded audio comes out as planar floats. */
int web_audio_available(void);
void web_audio_configure(uintptr_t key, const char *codec, const uint8_t *description, int description_size, int rate, int channels);
int web_audio_state(uintptr_t key);
/* Chunks in the decoder plus decoded audio not taken yet. */
int web_audio_pending(uintptr_t key);
void web_audio_decode(uintptr_t key, const uint8_t *data, int size, double timestamp);
void web_audio_reset(uintptr_t key);
void web_audio_flush(uintptr_t key);
/* 1 when decoded audio waits, with its size, format and timestamp (microseconds). */
int web_audio_peek(uintptr_t key, int *frames, int *channels, int *rate, double *timestamp);
/* Copies the waiting audio as planar floats, frames * channels of them (NULL drops it), and closes it. */
void web_audio_take(uintptr_t key, float *out);
void web_audio_dispose(uintptr_t key);

#endif
