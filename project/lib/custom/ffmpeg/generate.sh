#!/usr/bin/env bash
#
# Generates the FFmpeg configuration for one target into custom/ffmpeg/<target>/:
# config.h, config_components.h, libavutil/avconfig.h, libavutil/ffversion.h, the component lists
# (libavcodec/*_list.c, libavformat/*_list.c), files.txt, the sources FFmpeg's own build compiles
# for it, and defines.txt, the defines it compiles them with. Then run update-files-xml.py to rebuild ffmpeg-files.xml from every target's files.txt.
#
# Usage: generate.sh <target>
# Targets: emscripten, linux-x86_64
#
# It runs FFmpeg's configure with that target's compiler, so it needs the toolchain on PATH
# (emcc for emscripten). Nothing here is used by the build itself; the build only reads the output.

set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LIB="$(cd "$HERE/../.." && pwd)"
FFMPEG="$LIB/ffmpeg"
ZLIB="$LIB/zlib"

TARGET="${1:-}"

# The components, the same on every target. Hardware decoders (hwaccels) are added per target below.
DEMUXERS="matroska,mov,ogg,mpegts,avi,flv,ass,srt,webvtt"
DECODERS="h264,hevc,vp8,vp9,mpeg4,theora,aac,mp3float,mp3,opus,vorbis,flac,ac3,eac3,pcm_s16le,pcm_s24le,pcm_f32le,ass,ssa,subrip,srt,webvtt,mov_text,text"
PARSERS="h264,hevc,vp8,vp9,av1,mpeg4video,aac,mpegaudio,opus,vorbis,flac,ac3"
BSFS="extract_extradata,vp9_superframe_split,h264_mp4toannexb,hevc_mp4toannexb"

# Native targets read URLs with FFmpeg's own protocols (the web fetches them itself)
NETWORK="--enable-network --enable-protocol=http,https,tcp,tls,httpproxy"

# TLS where the system has none FFmpeg can use (Linux, Android): hxcpp's bundled mbedTLS, which is Apache 2.0, so
# FFmpeg is LGPL v3+ there. Windows uses Schannel and Apple platforms SecureTransport.
MBEDTLS="--enable-mbedtls --enable-version3"
HXCPP="${HXCPP:-}"
TLS=

COMMON=(
	--disable-everything --disable-programs --disable-doc --disable-autodetect
	--disable-debug --disable-stripping --disable-avdevice --disable-avfilter --disable-iconv
	--enable-zlib --enable-swscale --enable-swresample
	--enable-demuxer="$DEMUXERS" --enable-decoder="$DECODERS" --enable-parser="$PARSERS" --enable-bsf="$BSFS"
)

case "$TARGET" in
	emscripten)
		CC=emcc
		AR=emar
		CONFIGURE=(emconfigure "$FFMPEG/configure")
		TARGET_FLAGS=(
			--target-os=none --arch=x86_32 --enable-cross-compile --cc=emcc --cxx=em++ --ar=emar --ranlib=emranlib --nm=emnm
			--disable-asm --disable-x86asm --disable-inline-asm --disable-runtime-cpudetect
			--enable-pthreads --disable-network
		)
		CFLAGS="-pthread"
		;;
	linux-x86_64)
		CC=gcc
		AR=ar
		CONFIGURE=("$FFMPEG/configure")
		# x86 SIMD in .asm files needs nasm in the hxcpp build, which comes later; inline asm stays on
		TARGET_FLAGS=(
			--target-os=linux --arch=x86_64 --cc=gcc --cxx=g++
			--disable-x86asm --enable-pic --enable-pthreads
			$NETWORK $MBEDTLS
		)
		CFLAGS="-pthread"
		TLS=mbedtls
		;;
	*)
		echo "Usage: generate.sh <target>, where target is one of: emscripten, linux-x86_64" >&2
		exit 1
		;;
esac

WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

# configure only checks that zlib links. The build uses hxcpp's zlib-ng, or the vendored zlib with HXCPP_LINK_NO_ZLIB.
mkdir -p "$WORK/zlib"
for f in adler32 compress crc32 deflate infback inffast inflate inftrees trees uncompr zutil; do
	"$CC" -O2 $CFLAGS -I"$ZLIB" -c "$ZLIB/$f.c" -o "$WORK/zlib/$f.o"
done
"$AR" rcs "$WORK/zlib/libz.a" "$WORK"/zlib/*.o

# configure checks that mbedTLS links, against hxcpp's copy with hxcpp's configuration
TLS_CFLAGS=
if [ "$TLS" = mbedtls ]; then
	if [ -z "$HXCPP" ]; then
		HXCPP="$(haxelib libpath hxcpp 2>/dev/null | tail -1)"
	fi
	MBEDTLS_DIR="$(ls -d "$HXCPP"/project/thirdparty/mbedtls-* 2>/dev/null | grep -v '\.xml$' | head -1)"
	if [ -z "$HXCPP" ] || [ ! -d "$MBEDTLS_DIR" ]; then
		echo "$TARGET needs hxcpp's mbedTLS: set HXCPP to hxcpp's folder" >&2
		exit 1
	fi
	mkdir -p "$WORK/mbedtls"
	# hxcpp gives -DMBEDTLS_USER_CONFIG_FILE=<mbedtls_config.h>, which configure's quoting would not keep: a header says it
	echo "#define MBEDTLS_USER_CONFIG_FILE <mbedtls_config.h>" > "$WORK/mbedtls/user.h"
	TLS_CFLAGS="-I$MBEDTLS_DIR/include -I$HXCPP/project/thirdparty/config/mbedtls/include -include $WORK/mbedtls/user.h"
	for f in "$MBEDTLS_DIR"/library/*.c "$HXCPP"/project/thirdparty/config/mbedtls/memory_count.c; do
		"$CC" -O1 $CFLAGS $TLS_CFLAGS -c "$f" -o "$WORK/mbedtls/$(basename "$f" .c).o"
	done
	"$AR" rcs "$WORK/zlib/libmbedcrypto.a" "$WORK"/mbedtls/*.o
	cp "$WORK/zlib/libmbedcrypto.a" "$WORK/zlib/libmbedx509.a"
	cp "$WORK/zlib/libmbedcrypto.a" "$WORK/zlib/libmbedtls.a"
fi

mkdir -p "$WORK/build"
(
	# Not git: the FFmpeg folder sits inside hxffmpeg's repository, whose commit is not FFmpeg's version
	export GIT_DIR=/nonexistent
	cd "$WORK/build"
	"${CONFIGURE[@]}" "${COMMON[@]}" "${TARGET_FLAGS[@]}" \
		--extra-cflags="$CFLAGS -I$ZLIB $TLS_CFLAGS" --extra-ldflags="$CFLAGS -L$WORK/zlib" > configure.log 2>&1 \
		|| { tail -40 configure.log; tail -40 ffbuild/config.log; exit 1; }
	sh "$FFMPEG/ffbuild/version.sh" "$FFMPEG" libavutil/ffversion.h
	make -n > make.log 2>/dev/null || true
)

OUT="$HERE/$TARGET"
rm -rf "$OUT"
mkdir -p "$OUT/libavutil" "$OUT/libavcodec" "$OUT/libavformat"

# The configure line names this machine's temporary folders; keep the line without them
sed -e "s#-I$ZLIB##g" -e "s#-L$WORK/zlib##g" -e "s#${TLS_CFLAGS:-@@none@@}##g" -e "s#$WORK##g" -e "s#$LIB#<lib>#g" "$WORK/build/config.h" > "$OUT/config.h"
cp "$WORK/build/config_components.h" "$OUT/"
# The defines configure gives every source on this target (-DPIC, the platform's feature macros)
grep -E "^CPPFLAGS=" "$WORK/build/ffbuild/config.mak" | sed "s/^CPPFLAGS=//" | tr ' ' '\n' | grep -E "^-D" > "$OUT/defines.txt" || true
cp "$WORK/build/libavutil/avconfig.h" "$WORK/build/libavutil/ffversion.h" "$OUT/libavutil/"
cp "$WORK"/build/libavcodec/*_list.c "$OUT/libavcodec/"
cp "$WORK"/build/libavformat/*_list.c "$OUT/libavformat/"

# The sources make would compile, relative to the FFmpeg folder: compile lines differ between gcc/clang and MSVC, but
# both name each source through the build's src link (or its full path)
grep -oE "(^| )(src|$FFMPEG)/[A-Za-z0-9_/.-]+\.(c|S|asm)" "$WORK/build/make.log" | sed -e "s#^ ##" -e "s#^src/##" -e "s#^$FFMPEG/##" \
	| grep -v "^tests/\|^tools/\|^fftools/\|^doc/" | sort -u > "$OUT/files.txt"

if grep -rq "$WORK\|/home/\|/Users/" "$OUT"; then
	echo "warning: a path from this machine is still in $OUT" >&2
fi

echo "$TARGET: $(wc -l < "$OUT/files.txt") sources, written to $OUT"
