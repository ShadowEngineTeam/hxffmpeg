#pragma once

#include <stdint.h>

/* WebCodecs: decoders for the player keyed by its address, on the main thread */
#define WEB_VIDEO_PENDING 0
#define WEB_VIDEO_HARDWARE 1
#define WEB_VIDEO_SOFTWARE 2
#define WEB_VIDEO_UNSUPPORTED 3
#define WEB_VIDEO_ERROR 4

extern "C"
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
