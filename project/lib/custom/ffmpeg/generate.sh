#!/usr/bin/env bash
#
# Generates the FFmpeg configuration for one target into custom/ffmpeg/<target>/:
# config.h, config_components.h, libavutil/avconfig.h, libavutil/ffversion.h, the component lists
# (libavcodec/*_list.c, libavformat/*_list.c), and what FFmpeg's own build would do with them:
# files.txt, the sources it compiles; flags.txt, the defines and C flags it compiles them with;
# libs.txt, the system libraries it links. Then run update-files-xml.py to rebuild ffmpeg-files.xml
# from every target's output.
#
# Usage: generate.sh <target>
#
# Targets, and what each needs:
#   emscripten                                     emcc on PATH
#   linux-x86 linux-x86_64 linux-arm64 linux-armv7 clang ($LINUX_CC, default clang) and the target's libc, as
#                                                  the gcc-12 cross packages give it; hxcpp ($HXCPP) for mbedTLS
#   android-arm64 android-armv7 android-x86 android-x86_64
#                                                  the NDK ($ANDROID_NDK_HOME); hxcpp ($HXCPP) for mbedTLS
#   windows-x86 windows-x86_64 windows-arm64       MSYS2 bash with make, inside the MSVC environment for that
#                                                  architecture (vcvarsall), with MSYS2_PATH_TYPE=inherit
#   macos-x86_64 macos-arm64 ios-arm64 iossim-arm64 iossim-x86_64
#                                                  Xcode
#
# It runs FFmpeg's configure with that target's compiler. Nothing here is used by the build itself: the build only
# reads the output, which is committed. The CI workflow (.github/workflows/generate.yml) runs it for every target.

set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LIBDIR="$(cd "$HERE/../.." && pwd)"
FFMPEG="$LIBDIR/ffmpeg"
ZLIB="$LIBDIR/zlib"

TARGET="${1:-}"

# Minimum OS versions, the same as the apps hxffmpeg goes in
ANDROID_API=26
MACOS_MIN=12.0
IOS_MIN=15.0

# The components, the same on every target. Hardware decoders (hwaccels) are added per target below.
DEMUXERS="matroska,mov,ogg,mpegts,avi,flv,ass,srt,webvtt"
DECODERS="h264,hevc,vp8,vp9,mpeg4,theora,aac,mp3float,mp3,opus,vorbis,flac,ac3,eac3,pcm_s16le,pcm_s24le,pcm_f32le,ass,ssa,subrip,srt,webvtt,mov_text,text"
PARSERS="h264,hevc,vp8,vp9,av1,mpeg4video,aac,mpegaudio,opus,vorbis,flac,ac3"
BSFS="extract_extradata,vp9_superframe_split,h264_mp4toannexb,hevc_mp4toannexb"

# Native targets read URLs with FFmpeg's own protocols (the web fetches them itself)
NETWORK=(--enable-network --enable-protocol=http,https,tcp,tls,httpproxy)

# TLS: Windows has Schannel and Apple platforms SecureTransport. Linux and Android have none FFmpeg can use, so they
# get hxcpp's bundled mbedTLS, which is Apache 2.0: FFmpeg is LGPL v3+ there.
MBEDTLS=(--enable-mbedtls --enable-version3)
HXCPP="${HXCPP:-}"
TLS=

COMMON=(
	--disable-everything --disable-programs --disable-doc --disable-autodetect
	--disable-debug --disable-stripping --disable-unstable --disable-avdevice --disable-avfilter --disable-iconv
	--enable-zlib --enable-swscale --enable-swresample --enable-cross-compile
	--enable-demuxer="$DEMUXERS" --enable-decoder="$DECODERS" --enable-parser="$PARSERS" --enable-bsf="$BSFS"
)

# gnu: a gcc-style compiler and ar. msvc: cl and lib.
KIND=gnu
CC=
AR=
CFLAGS=
CONFIGURE=("$FFMPEG/configure")
TARGET_FLAGS=()

# x86 SIMD in .asm files needs nasm in the hxcpp build, which hxcpp does not require; inline asm stays on.
# 32-bit ARM gets no asm at all: hxcpp's own -mfpu flags differ per toolchain, and NEON code needs them to agree.

linux_target()
{
	CC="${LINUX_CC:-clang}"
	AR="${LINUX_AR:-ar}"
	CFLAGS="--target=$1 -pthread"
	TARGET_FLAGS=(--target-os=linux --arch="$2" --cc="$CC" --enable-pic --enable-pthreads "${NETWORK[@]}" "${MBEDTLS[@]}" "${@:3}")
	TLS=mbedtls
}

android_target()
{
	local ndk="${ANDROID_NDK_HOME:-${ANDROID_NDK_ROOT:-}}"
	local bin
	bin="$(ls -d "$ndk"/toolchains/llvm/prebuilt/*/bin 2>/dev/null | head -1)"
	if [ -z "$bin" ]; then
		echo "$TARGET needs the Android NDK: set ANDROID_NDK_HOME" >&2
		exit 1
	fi
	CC="$bin/$1$ANDROID_API-clang"
	AR="$bin/llvm-ar"
	CFLAGS=
	TARGET_FLAGS=(
		--target-os=android --arch="$2" --cc="$CC" --ar="$AR" --nm="$bin/llvm-nm" --ranlib="$bin/llvm-ranlib"
		--strip="$bin/llvm-strip" --enable-pic --enable-pthreads "${NETWORK[@]}" "${MBEDTLS[@]}" "${@:3}"
	)
	TLS=mbedtls
}

windows_target()
{
	KIND=msvc
	CC=cl
	AR=lib
	CFLAGS=
	TARGET_FLAGS=(
		--toolchain=msvc --target-os=win32 --arch="$1" --enable-w32threads --enable-schannel
		"${NETWORK[@]}" "${@:2}"
	)
}

apple_target()
{
	CC="xcrun -sdk $1 clang"
	AR="xcrun -sdk $1 ar"
	CFLAGS="-arch $2 $3"
	TARGET_FLAGS=(
		--target-os=darwin --arch="$2" --cc="$CC" --ar="$AR" --nm="xcrun -sdk $1 nm" --ranlib="xcrun -sdk $1 ranlib"
		--enable-pthreads --enable-securetransport "${NETWORK[@]}" "${@:4}"
	)
}

case "$TARGET" in
	emscripten)
		CC=emcc
		AR=emar
		CFLAGS="-pthread"
		CONFIGURE=(emconfigure "$FFMPEG/configure")
		TARGET_FLAGS=(
			--target-os=none --arch=x86_32 --cc=emcc --cxx=em++ --ar=emar --ranlib=emranlib --nm=emnm
			--disable-asm --disable-x86asm --disable-inline-asm --disable-runtime-cpudetect
			--enable-pthreads --disable-network
		)
		;;
	linux-x86) linux_target i686-linux-gnu x86_32 --disable-x86asm ;;
	linux-x86_64) linux_target x86_64-linux-gnu x86_64 --disable-x86asm ;;
	linux-arm64) linux_target aarch64-linux-gnu aarch64 ;;
	linux-armv7) linux_target arm-linux-gnueabihf arm --cpu=armv7-a --disable-asm ;;
	android-arm64) android_target aarch64-linux-android aarch64 ;;
	android-armv7) android_target armv7a-linux-androideabi arm --cpu=armv7-a --disable-asm ;;
	android-x86) android_target i686-linux-android x86_32 --disable-x86asm ;;
	android-x86_64) android_target x86_64-linux-android x86_64 --disable-x86asm ;;
	# MSVC takes no GNU inline asm, and its ARM assembler needs gas-preprocessor: Windows has no asm
	windows-x86) windows_target x86 --disable-asm ;;
	windows-x86_64) windows_target x86_64 --disable-asm ;;
	windows-arm64) windows_target aarch64 --disable-asm ;;
	macos-x86_64) apple_target macosx x86_64 "-mmacosx-version-min=$MACOS_MIN" --disable-x86asm ;;
	macos-arm64) apple_target macosx arm64 "-mmacosx-version-min=$MACOS_MIN" ;;
	ios-arm64) apple_target iphoneos arm64 "-miphoneos-version-min=$IOS_MIN" ;;
	iossim-arm64) apple_target iphonesimulator arm64 "-mios-simulator-version-min=$IOS_MIN" ;;
	iossim-x86_64) apple_target iphonesimulator x86_64 "-mios-simulator-version-min=$IOS_MIN" --disable-x86asm ;;
	*)
		echo "Usage: generate.sh <target>; the targets are listed at the top of this script" >&2
		exit 1
		;;
esac

# A path as the compiler takes it: MSVC wants Windows paths
native_path()
{
	if [ "$KIND" = msvc ]; then cygpath -m "$1"; else echo "$1"; fi
}

# compile <source> <object> <flags...>
compile()
{
	if [ "$KIND" = msvc ]; then
		# The paths are Windows' already, which MSYS2 must not convert again. cl prints its errors on stdout, with the
		# file's name: keep only lines that say more
		MSYS2_ARG_CONV_EXCL='*' cl -nologo -O2 "${@:3}" -c "$(native_path "$1")" -Fo"$(native_path "$2")" | { grep -v "^$(basename "$1")\s*$" || true; }
	else
		$CC -O2 $CFLAGS "${@:3}" -c "$1" -o "$2"
	fi
}

# archive <name> <objects...>: lib<name>.a, or <name>.lib with MSVC, in $WORK/libs
archive()
{
	if [ "$KIND" = msvc ]; then
		local objects=()
		for object in "${@:2}"; do
			objects+=("$(native_path "$object")")
		done
		MSYS2_ARG_CONV_EXCL='*' lib -nologo -out:"$(native_path "$WORK/libs/$1.lib")" "${objects[@]}"
	else
		$AR rcs "$WORK/libs/lib$1.a" "${@:2}"
	fi
}

WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
mkdir -p "$WORK/libs" "$WORK/zlib"

# configure only checks that zlib links. The build uses hxcpp's zlib-ng, or the vendored zlib with HXCPP_LINK_NO_ZLIB.
for f in adler32 compress crc32 deflate infback inffast inflate inftrees trees uncompr zutil; do
	compile "$ZLIB/$f.c" "$WORK/zlib/$f.o" -I"$(native_path "$ZLIB")"
done
archive z "$WORK"/zlib/*.o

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
		compile "$f" "$WORK/mbedtls/$(basename "$f" .c).o" $TLS_CFLAGS
	done
	archive mbedcrypto "$WORK"/mbedtls/*.o
	cp "$WORK/libs/libmbedcrypto.a" "$WORK/libs/libmbedx509.a"
	cp "$WORK/libs/libmbedcrypto.a" "$WORK/libs/libmbedtls.a"
fi

if [ "$KIND" = msvc ]; then
	# The linker finds z.lib through LIB: a -LIBPATH: option would go through MSYS2's path list conversion
	export LIB="$(cygpath -w "$WORK/libs");${LIB:-}"
	EXTRA_CFLAGS="-I$(native_path "$ZLIB")"
	EXTRA_LDFLAGS=
else
	EXTRA_CFLAGS="$CFLAGS -I$ZLIB $TLS_CFLAGS"
	EXTRA_LDFLAGS="$CFLAGS -L$WORK/libs"
fi

mkdir -p "$WORK/build"
(
	# Not git: the FFmpeg folder sits inside hxffmpeg's repository, whose commit is not FFmpeg's version
	export GIT_DIR=/nonexistent
	cd "$WORK/build"
	"${CONFIGURE[@]}" "${COMMON[@]}" "${TARGET_FLAGS[@]}" \
		--extra-cflags="$EXTRA_CFLAGS" --extra-ldflags="$EXTRA_LDFLAGS" > configure.log 2>&1 \
		|| { tail -40 configure.log; tail -60 ffbuild/config.log; exit 1; }
	sh "$FFMPEG/ffbuild/version.sh" "$FFMPEG" libavutil/ffversion.h
	make -n > make.log 2>/dev/null || true
)

OUT="$HERE/$TARGET"
rm -rf "$OUT"
mkdir -p "$OUT/libavutil" "$OUT/libavcodec" "$OUT/libavformat"

# The configure line names this machine's tools and temporary folders; keep it without them
sed -E \
	-e "/FFMPEG_CONFIGURATION/s# --(extra-cflags|extra-ldflags|cc|cxx|ar|nm|ranlib|strip)=('[^']*'|[^ \"]*)##g" \
	-e "s#$WORK##g" -e "s#$LIBDIR#<lib>#g" "$WORK/build/config.h" > "$OUT/config.h"
cp "$WORK/build/config_components.h" "$OUT/"
cp "$WORK/build/libavutil/avconfig.h" "$WORK/build/libavutil/ffversion.h" "$OUT/libavutil/"
cp "$WORK"/build/libavcodec/*_list.c "$OUT/libavcodec/"
cp "$WORK"/build/libavformat/*_list.c "$OUT/libavformat/"

MAK="$WORK/build/ffbuild/config.mak"
FFMPEG_NATIVE="$(native_path "$FFMPEG")"

# The flags configure gives every source on this target: its defines (-DPIC, the platform's feature macros), the C
# standard and code generation flags, and include folders inside FFmpeg (compat headers), written relative to it
grep -E "^(CPPFLAGS|CFLAGS)=" "$MAK" | sed -E "s/^[A-Z]+=//" | tr ' ' '\n' \
	| sed -E "s#^-I(src|$FFMPEG|$FFMPEG_NATIVE)/#-I<ffmpeg>/#" \
	| grep -E "^(-D|[-/]std[=:]|-utf-8$|-experimental:|-Zc:|-I<ffmpeg>/|-f)" \
	| grep -vE "^-f(PIC|pic|PIE|pie|diagnostics|stack|no-common$)" | awk '!seen[$0]++' > "$OUT/flags.txt" || true

# The system libraries FFmpeg links on this target, other than zlib and mbedTLS, which come from hxcpp. Written as
# -lname, which MSVC's config.mak has as name.lib
grep -E "^EXTRALIBS" "$MAK" | sed -E "s/^[A-Za-z_-]+=//" | sed -E "s/-Wl,-framework,/-framework /g" \
	| awk '{ for (i = 1; i <= NF; i++) { if ($i == "-framework") { print "-framework " $(i + 1); i++ } else print $i } }' \
	| sed -E "s/^([A-Za-z0-9_]+)\.lib$/-l\1/" \
	| grep -E "^(-l|-framework )" | grep -vE "^-l(z|zlib|mbed.*)$" | awk '!seen[$0]++' > "$OUT/libs.txt" || true

# The sources make would compile, relative to the FFmpeg folder: compile lines differ between gcc/clang and MSVC, but
# both name each source through the build's src link (or its full path)
grep -oE "(^| )(src|$FFMPEG|$FFMPEG_NATIVE)/[A-Za-z0-9_/.-]+\.(c|S|asm)" "$WORK/build/make.log" \
	| sed -E -e "s#^ ##" -e "s#^(src|$FFMPEG|$FFMPEG_NATIVE)/##" \
	| grep -vE "^(tests|tools|fftools|doc)/" | sort -u > "$OUT/files.txt"

if grep -rqE "$WORK|/home/|/Users/|[A-Z]:/" "$OUT"; then
	echo "warning: a path from this machine is still in $OUT:" >&2
	grep -rnE "$WORK|/home/|/Users/|[A-Z]:/" "$OUT" | head -5 >&2
fi

echo "$TARGET: $(wc -l < "$OUT/files.txt") sources, $(wc -l < "$OUT/flags.txt") flags, $(wc -l < "$OUT/libs.txt") libraries, written to $OUT"
