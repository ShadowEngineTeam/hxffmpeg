package hxffmpeg;

#if !cpp
#error 'hxffmpeg supports only C++ target platforms.'
#end

/**
 * The hxffmpeg C API (`project/include/hxffmpeg.h`).
 * Functions drop their `hxffmpeg_` prefix; see the header for each one.
 */
@:buildXml('<include name="${haxelib:hxffmpeg}/project/Build.xml" />')
@:include('hxffmpeg.h')
@:unreflective
extern class HxFFmpeg
{
	@:native('hxffmpeg_version')
	static function version():cpp.ConstCharStar;

	@:native('hxffmpeg_configuration')
	static function configuration():cpp.ConstCharStar;
}
