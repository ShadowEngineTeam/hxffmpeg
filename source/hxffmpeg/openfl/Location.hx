package hxffmpeg.openfl;

#if openfl
/** A media: a path, an asset, a URL, or the media's bytes. */
typedef Location = hxffmpeg.util.typeLimit.OneOfTwo<String, haxe.io.Bytes>;
#end
