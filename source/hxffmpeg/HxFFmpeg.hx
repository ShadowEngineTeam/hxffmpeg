package hxffmpeg;

#if !cpp
#error 'hxffmpeg supports only C++ target platforms.'
#end

/** The player of the C API, used through `cpp.Star<HxFFmpegPlayer>`. */
@:include('hxffmpeg.h')
@:native('HxFFmpegPlayer')
@:unreflective
extern class HxFFmpegPlayer {}

/**
 * The hxffmpeg C API (`project/include/hxffmpeg.h`). Functions and constants drop their `hxffmpeg_player_`,
 * `hxffmpeg_` and `HXFFMPEG_` prefixes; see the header for each one.
 */
@:buildXml('<include name="${haxelib:hxffmpeg}/project/Build.xml" />')
@:include('hxffmpeg.h')
@:unreflective
extern class HxFFmpeg
{
	static inline final EVENT_NONE:Int = 0;
	static inline final EVENT_OPENING:Int = 1;
	static inline final EVENT_VIDEO_FORMAT:Int = 2;
	static inline final EVENT_AUDIO_FORMAT:Int = 3;
	static inline final EVENT_PLAYING:Int = 4;
	static inline final EVENT_PAUSED:Int = 5;
	static inline final EVENT_STOPPED:Int = 6;
	static inline final EVENT_END_REACHED:Int = 7;
	static inline final EVENT_ERROR:Int = 8;
	static inline final EVENT_LENGTH_CHANGED:Int = 9;
	static inline final EVENT_SUBTITLE_CHANGED:Int = 10;

	static inline final BACKEND_NONE:Int = 0;
	static inline final BACKEND_WEBCODECS_HARDWARE:Int = 1;
	static inline final BACKEND_WEBCODECS:Int = 2;
	static inline final BACKEND_SOFTWARE:Int = 3;

	static inline final RENDERER_NONE:Int = 0;
	static inline final RENDERER_WEBGPU:Int = 1;
	static inline final RENDERER_WEBGL:Int = 2;

	static inline final TRACK_AUDIO:Int = 0;
	static inline final TRACK_SUBTITLE:Int = 1;

	@:native('hxffmpeg_version')
	static function version():cpp.ConstCharStar;

	@:native('hxffmpeg_configuration')
	static function configuration():cpp.ConstCharStar;

	@:native('hxffmpeg_player_create')
	static function create():cpp.Star<HxFFmpegPlayer>;

	@:native('hxffmpeg_player_destroy')
	static function destroy(player:cpp.Star<HxFFmpegPlayer>):Void;

	@:native('hxffmpeg_player_set_repeat')
	static function set_repeat(player:cpp.Star<HxFFmpegPlayer>, repeat:Int):Void;

	@:native('hxffmpeg_player_set_audio_language')
	static function set_audio_language(player:cpp.Star<HxFFmpegPlayer>, language:cpp.ConstCharStar):Void;

	@:native('hxffmpeg_player_set_subtitle_language')
	static function set_subtitle_language(player:cpp.Star<HxFFmpegPlayer>, language:cpp.ConstCharStar):Void;

	@:native('hxffmpeg_player_open_file')
	static function open_file(player:cpp.Star<HxFFmpegPlayer>, path:cpp.ConstCharStar):Int;

	@:native('hxffmpeg_player_open_url')
	static function open_url(player:cpp.Star<HxFFmpegPlayer>, url:cpp.ConstCharStar):Int;

	@:native('hxffmpeg_player_open_memory')
	static function open_memory(player:cpp.Star<HxFFmpegPlayer>, data:cpp.RawConstPointer<cpp.UInt8>, size:cpp.SizeT):Int;

	@:native('hxffmpeg_player_play')
	static function play(player:cpp.Star<HxFFmpegPlayer>):Void;

	@:native('hxffmpeg_player_pause')
	static function pause(player:cpp.Star<HxFFmpegPlayer>):Void;

	@:native('hxffmpeg_player_resume')
	static function resume(player:cpp.Star<HxFFmpegPlayer>):Void;

	@:native('hxffmpeg_player_stop')
	static function stop(player:cpp.Star<HxFFmpegPlayer>):Void;

	@:native('hxffmpeg_player_is_playing')
	static function is_playing(player:cpp.Star<HxFFmpegPlayer>):Int;

	@:native('hxffmpeg_player_get_time')
	static function get_time(player:cpp.Star<HxFFmpegPlayer>):cpp.Int64;

	@:native('hxffmpeg_player_set_time')
	static function set_time(player:cpp.Star<HxFFmpegPlayer>, time:cpp.Int64):Void;

	@:native('hxffmpeg_player_get_length')
	static function get_length(player:cpp.Star<HxFFmpegPlayer>):cpp.Int64;

	@:native('hxffmpeg_player_is_seekable')
	static function is_seekable(player:cpp.Star<HxFFmpegPlayer>):Int;

	@:native('hxffmpeg_player_get_rate')
	static function get_rate(player:cpp.Star<HxFFmpegPlayer>):cpp.Float32;

	@:native('hxffmpeg_player_set_rate')
	static function set_rate(player:cpp.Star<HxFFmpegPlayer>, rate:cpp.Float32):Void;

	@:native('hxffmpeg_player_poll_event')
	static function poll_event(player:cpp.Star<HxFFmpegPlayer>):Int;

	@:native('hxffmpeg_player_get_error')
	static function get_error(player:cpp.Star<HxFFmpegPlayer>, buffer:cpp.RawPointer<cpp.Char>, size:Int):Int;

	@:native('hxffmpeg_player_get_video_width')
	static function get_video_width(player:cpp.Star<HxFFmpegPlayer>):Int;

	@:native('hxffmpeg_player_get_video_height')
	static function get_video_height(player:cpp.Star<HxFFmpegPlayer>):Int;

	@:native('hxffmpeg_player_get_audio_rate')
	static function get_audio_rate(player:cpp.Star<HxFFmpegPlayer>):Int;

	@:native('hxffmpeg_player_get_audio_channels')
	static function get_audio_channels(player:cpp.Star<HxFFmpegPlayer>):Int;

	@:native('hxffmpeg_player_get_video_backend')
	static function get_video_backend(player:cpp.Star<HxFFmpegPlayer>):Int;

	@:native('hxffmpeg_player_get_audio_track_count')
	static function get_audio_track_count(player:cpp.Star<HxFFmpegPlayer>):Int;

	@:native('hxffmpeg_player_get_audio_track')
	static function get_audio_track(player:cpp.Star<HxFFmpegPlayer>):Int;

	@:native('hxffmpeg_player_set_audio_track')
	static function set_audio_track(player:cpp.Star<HxFFmpegPlayer>, track:Int):Void;

	@:native('hxffmpeg_player_get_subtitle_track_count')
	static function get_subtitle_track_count(player:cpp.Star<HxFFmpegPlayer>):Int;

	@:native('hxffmpeg_player_get_subtitle_track')
	static function get_subtitle_track(player:cpp.Star<HxFFmpegPlayer>):Int;

	@:native('hxffmpeg_player_set_subtitle_track')
	static function set_subtitle_track(player:cpp.Star<HxFFmpegPlayer>, track:Int):Void;

	@:native('hxffmpeg_player_get_track_name')
	static function get_track_name(player:cpp.Star<HxFFmpegPlayer>, kind:Int, track:Int, buffer:cpp.RawPointer<cpp.Char>, size:Int):Int;

	@:native('hxffmpeg_player_get_subtitle')
	static function get_subtitle(player:cpp.Star<HxFFmpegPlayer>, buffer:cpp.RawPointer<cpp.Char>, size:Int):Int;

	@:native('hxffmpeg_player_update')
	static function update(player:cpp.Star<HxFFmpegPlayer>):Int;

	@:native('hxffmpeg_player_upload')
	static function upload(player:cpp.Star<HxFFmpegPlayer>, renderer:Int, texture:Float):Int;

	@:native('hxffmpeg_player_get_frame_pixels')
	static function get_frame_pixels(player:cpp.Star<HxFFmpegPlayer>):cpp.RawConstPointer<cpp.UInt8>;

	@:native('hxffmpeg_player_read_audio')
	static function read_audio(player:cpp.Star<HxFFmpegPlayer>, out:cpp.RawPointer<cpp.Int16>, maxFrames:Int):Int;
}
