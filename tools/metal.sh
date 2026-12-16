#!/bin/sh
# Makes yadif_videotoolbox's Metal library, as FFmpeg's build does; run on macOS with Xcode before rebuilding for mac
set -e
cd "$(dirname "$0")/../project/lib"
T=$(mktemp -d)
xcrun -sdk macosx metal ffmpeg/libavfilter/metal/vf_yadif_videotoolbox.metal -o "$T/yadif.air"
xcrun -sdk macosx metallib --split-module-without-linking "$T/yadif.air" -o "$T/yadif.metallib"
cc ffmpeg/ffbuild/bin2c.c -o "$T/bin2c"
"$T/bin2c" "$T/yadif.metallib" custom/ffmpeg/libavfilter/metal/vf_yadif_videotoolbox.metallib.c vf_yadif_videotoolbox_metallib
rm -rf "$T"
