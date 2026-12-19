#pragma once

/* The functions hxffmpeg.impl.Player and hxffmpeg.Recorder call */

#include <stddef.h>
#include <stdint.h>

struct HxFFmpegPlayer;
struct HxFFmpegRecorder;

const char *hxffmpeg_version(void);
const char *hxffmpeg_configuration(void);
int hxffmpeg_get_hardware(void);
void hxffmpeg_set_hardware(int on);
const char *hxffmpeg_get_decoders(void);
void hxffmpeg_set_decoders(const char *names);
const char *hxffmpeg_get_devices(void);
void hxffmpeg_set_devices(const char *names);
void hxffmpeg_set_ca_file(const char *path);

void hxffmpeg_player_set_zero_copy(HxFFmpegPlayer *player, int on);
int hxffmpeg_player_present_hardware(HxFFmpegPlayer *player, int target);
int hxffmpeg_player_hardware_plane(HxFFmpegPlayer *player, int plane);
int hxffmpeg_player_hardware_layout(HxFFmpegPlayer *player);
double hxffmpeg_player_hardware_scale(HxFFmpegPlayer *player, int axis);
HxFFmpegPlayer *hxffmpeg_player_create(void);
void hxffmpeg_player_destroy(HxFFmpegPlayer *player);
void hxffmpeg_player_set_repeat(HxFFmpegPlayer *player, int repeat);
void hxffmpeg_player_set_audio_language(HxFFmpegPlayer *player, const char *language);
void hxffmpeg_player_set_subtitle_language(HxFFmpegPlayer *player, const char *language);
void hxffmpeg_player_set_subtitle_font(HxFFmpegPlayer *player, const char *path);
void hxffmpeg_player_set_video_filter(HxFFmpegPlayer *player, const char *filter);
void hxffmpeg_player_set_device_options(HxFFmpegPlayer *player, const char *options);
void hxffmpeg_player_set_filter_device(HxFFmpegPlayer *player, const char *device);
void hxffmpeg_player_set_audio_filter(HxFFmpegPlayer *player, const char *filter);
int hxffmpeg_player_open_file(HxFFmpegPlayer *player, const char *path);
int hxffmpeg_player_open_url(HxFFmpegPlayer *player, const char *url);
int hxffmpeg_player_open_memory(HxFFmpegPlayer *player, const uint8_t *data, size_t size);
void hxffmpeg_player_play(HxFFmpegPlayer *player);
void hxffmpeg_player_pause(HxFFmpegPlayer *player);
void hxffmpeg_player_resume(HxFFmpegPlayer *player);
void hxffmpeg_player_stop(HxFFmpegPlayer *player);
int hxffmpeg_player_is_playing(HxFFmpegPlayer *player);
int hxffmpeg_player_wants_playback(HxFFmpegPlayer *player);
int64_t hxffmpeg_player_get_time(HxFFmpegPlayer *player);
void hxffmpeg_player_set_time(HxFFmpegPlayer *player, int64_t time);
int64_t hxffmpeg_player_get_length(HxFFmpegPlayer *player);
int hxffmpeg_player_is_seekable(HxFFmpegPlayer *player);
float hxffmpeg_player_get_rate(HxFFmpegPlayer *player);
void hxffmpeg_player_set_rate(HxFFmpegPlayer *player, float rate);
int hxffmpeg_player_poll_event(HxFFmpegPlayer *player);
int hxffmpeg_player_get_error(HxFFmpegPlayer *player, char *buffer, int size);
int hxffmpeg_player_get_video_width(HxFFmpegPlayer *player);
int hxffmpeg_player_get_video_height(HxFFmpegPlayer *player);
int hxffmpeg_player_get_audio_rate(HxFFmpegPlayer *player);
int hxffmpeg_player_get_audio_channels(HxFFmpegPlayer *player);
int hxffmpeg_player_get_video_backend(HxFFmpegPlayer *player);
int hxffmpeg_player_get_audio_track_count(HxFFmpegPlayer *player);
int hxffmpeg_player_get_audio_track(HxFFmpegPlayer *player);
void hxffmpeg_player_set_audio_track(HxFFmpegPlayer *player, int track);
int hxffmpeg_player_get_subtitle_track_count(HxFFmpegPlayer *player);
int hxffmpeg_player_get_subtitle_track(HxFFmpegPlayer *player);
void hxffmpeg_player_set_subtitle_track(HxFFmpegPlayer *player, int track);
int hxffmpeg_player_get_track_name(HxFFmpegPlayer *player, int kind, int track, char *buffer, int size);
int hxffmpeg_player_get_subtitle(HxFFmpegPlayer *player, char *buffer, int size);
int hxffmpeg_player_gpu_codec(HxFFmpegPlayer *player);
void hxffmpeg_player_set_gpu_wanted(HxFFmpegPlayer *player, int wanted);
int hxffmpeg_player_gpu_init_size(HxFFmpegPlayer *player);
int hxffmpeg_player_gpu_fill_init(HxFFmpegPlayer *player, double memory);
void hxffmpeg_player_set_gpu(HxFFmpegPlayer *player, int on);
int hxffmpeg_player_gpu_prepare(HxFFmpegPlayer *player);
int hxffmpeg_player_gpu_fill_frame(HxFFmpegPlayer *player, double memory);
int hxffmpeg_player_gpu_tick_size(void);
int hxffmpeg_player_gpu_tick_due(HxFFmpegPlayer *player);
int hxffmpeg_player_gpu_fill_tick(HxFFmpegPlayer *player, double memory);
int hxffmpeg_player_gpu_submitted(HxFFmpegPlayer *player);
int hxffmpeg_player_update(HxFFmpegPlayer *player);
int hxffmpeg_player_upload(HxFFmpegPlayer *player, int renderer, double texture);
int hxffmpeg_player_frame_layout(HxFFmpegPlayer *player);
void hxffmpeg_player_set_planar(HxFFmpegPlayer *player, int on);
int hxffmpeg_player_copy_frame(HxFFmpegPlayer *player, uint8_t *pixels, int size);
int hxffmpeg_player_read_audio(HxFFmpegPlayer *player, int16_t *out, int max_frames);
int hxffmpeg_player_read_queued_audio(HxFFmpegPlayer *player, int16_t *out, int max_frames, int queued_frames);

HxFFmpegRecorder *hxffmpeg_recorder_create(void);
int hxffmpeg_recorder_start(HxFFmpegRecorder *rec, const char *path, int width, int height, int fps,
	const char *video_codec, double video_bitrate, int hardware, const char *video_options,
	const char *audio_codec, double audio_bitrate, int sample_rate, int channels,
	int flip, int realtime,
	const char *video_filter, const char *audio_filter, const char *filter_device, const char *format);
int hxffmpeg_recorder_add_video(HxFFmpegRecorder *rec, const uint8_t *pixels, int size, double time);
int hxffmpeg_recorder_add_audio(HxFFmpegRecorder *rec, const uint8_t *samples, int size, int frames);
int hxffmpeg_recorder_finish(HxFFmpegRecorder *rec);
int hxffmpeg_recorder_dropped(HxFFmpegRecorder *rec);
int hxffmpeg_recorder_text(HxFFmpegRecorder *rec, int which, char *out, int size);
void hxffmpeg_recorder_destroy(HxFFmpegRecorder *rec);
