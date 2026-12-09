#!/usr/bin/env bash
#
# Generates the FFmpeg configuration for one target into custom/ffmpeg/<target>/:
# config.h, config_components.h, libavutil/avconfig.h, libavutil/ffversion.h, the component lists
# (libavcodec/*_list.c, libavformat/*_list.c) and files.txt, the sources FFmpeg's own build compiles
# for it. Then run update-files-xml.py to rebuild ffmpeg-files.xml from every target's files.txt.
#
# Usage: generate.sh <target>
# Targets: emscripten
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

COMMON=(
	--disable-everything --disable-programs --disable-doc --disable-network --disable-autodetect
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
			--enable-pthreads
		)
		CFLAGS="-pthread"
		;;
	*)
		echo "Usage: generate.sh <target>, where target is one of: emscripten" >&2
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

mkdir -p "$WORK/build"
(
	cd "$WORK/build"
	"${CONFIGURE[@]}" "${TARGET_FLAGS[@]}" "${COMMON[@]}" \
		--extra-cflags="$CFLAGS -I$ZLIB" --extra-ldflags="$CFLAGS -L$WORK/zlib" > configure.log 2>&1 \
		|| { tail -40 configure.log; tail -40 ffbuild/config.log; exit 1; }
	sh "$FFMPEG/ffbuild/version.sh" "$FFMPEG" libavutil/ffversion.h
	make -n > make.log 2>/dev/null || true
)

OUT="$HERE/$TARGET"
rm -rf "$OUT"
mkdir -p "$OUT/libavutil" "$OUT/libavcodec" "$OUT/libavformat"

# The configure line names this machine's temporary folders; keep the line without them
sed -e "s#-I$ZLIB##g" -e "s#-L$WORK/zlib##g" -e "s#$WORK##g" -e "s#$LIB#<lib>#g" "$WORK/build/config.h" > "$OUT/config.h"
cp "$WORK/build/config_components.h" "$OUT/"
cp "$WORK/build/libavutil/avconfig.h" "$WORK/build/libavutil/ffversion.h" "$OUT/libavutil/"
cp "$WORK"/build/libavcodec/*_list.c "$OUT/libavcodec/"
cp "$WORK"/build/libavformat/*_list.c "$OUT/libavformat/"

# The sources make would compile, relative to the FFmpeg folder
grep -oE " -c -o [^ ]+\.o [^ ]+\.(c|S)" "$WORK/build/make.log" | awk '{print $NF}' \
	| sed -e "s#^$FFMPEG/##" -e "s#^src/##" | sort -u > "$OUT/files.txt"

if grep -rq "$WORK\|/home/\|/Users/" "$OUT"; then
	echo "warning: a path from this machine is still in $OUT" >&2
fi

echo "$TARGET: $(wc -l < "$OUT/files.txt") sources, written to $OUT"
