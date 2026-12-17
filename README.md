# hxffmpeg

![](https://img.shields.io/github/repo-size/ShadowEngineTeam/hxffmpeg) ![](https://badgen.net/github/open-issues/ShadowEngineTeam/hxffmpeg) ![](https://badgen.net/badge/license/MIT/green)

A Haxe/[OpenFL](https://www.openfl.org) library for video playback and recording using [FFmpeg](https://ffmpeg.org).

### Installation

You can install it through `Git`
```bash
haxelib git hxffmpeg https://github.com/ShadowEngineTeam/hxffmpeg.git
```

Then add it to your **project.xml** file
```xml
<haxelib name="hxffmpeg" />
```

Then build its libraries for your target, with the same `HXFFMPEG_*` defines as your project
```bash
haxelib run lime rebuild hxffmpeg windows
```

x86 builds need [NASM](https://www.nasm.us) on the `PATH`, or `-DHXFFMPEG_NO_NASM` to build without it.

The bundled libraries are built under names of their own (`hxffmpeg_`), so they link next to other copies of them, such as lime's Ogg, Vorbis, Opus, FreeType and WebP.

Only video formats are built by default. `-D HXFFMPEG_AUDIO`, `HXFFMPEG_SUBTITLES`, `HXFFMPEG_IMAGES`, `HXFFMPEG_DASH` and `HXFFMPEG_BLURAY` add audio-only formats (tracker modules and game music too, with libopenmpt, Game_Music_Emu and libmodplug, and LC3 and Codec 2), subtitles (text ones drawn by libass, PGS, DVD and DVB pictures too), images, DASH and Blu-ray (`bluray:` with a disc folder or ISO; encrypted discs need libaacs installed); `-D HXFFMPEG_FULL` adds them all. `-D HXFFMPEG_MINIMAL` builds only the common formats (MP4, MKV/WebM, Ogg), `-D HXFFMPEG_HXVLC` only what hxvlc plays.

`-D HXFFMPEG_ENCODE` adds `hxffmpeg.Recorder`, which writes MP4, MOV, MKV, WebM, AVI, FLV, MPEG-TS, IVF, GIF, APNG, WebP, image sequences, WAV, MP3, Ogg, Opus, FLAC or AAC, or streams over SRT or RIST. Only free encoders are built: OpenH264 (`h264`, `libx264`, `x264`), Kvazaar (`hevc`, `libx265`, `x265`), SVT-AV1 (`av1`), SVT-JPEG-XS (`jpegxs`), libjxl (`jpegxl`), VVenC (`vvc`), xeve (`evc`), libvpx (`vp8`, `vp9`), libwebp, OpenJPEG, Opus, Vorbis, LAME, liblc3 (`lc3`), Codec 2 (`codec2`, not with MSVC), libilbc (`ilbc`), libgsm (`gsm`), Speex (`speex`), FFmpeg's own and the system's hardware encoders (NVENC, Quick Sync, AMF, VA-API, Vulkan, Media Foundation, D3D12, VideoToolbox, AudioToolbox, MediaCodec), which those names try first.

`-D HXFFMPEG_FILTERS` adds FFmpeg's filters, hardware ones too (VA-API, Vulkan, OpenCL, CUDA, Quick Sync, AMF, D3D11, D3D12, VideoToolbox): `player.setVideoFilter("hflip,scale=640:-2")` and `setAudioFilter("atempo=1.5")` take `-vf` and `-af` graphs, as do the `vf=` and `af=` options of `Video.load` and the `videoFilter` and `audioFilter` options of `Recorder`. `setFilterDevice("vulkan")` gives hardware filters a device when the video is decoded without one, as `-filter_hw_device`. `drawtext` needs a `fontfile=`, and `subtitles` and `ass` a `fontsdir=` with `force_style='FontName=...'`, as no system fonts are looked up. `zscale` (zimg) converts size, colorspace and bit depth, `iccgen` and `iccdetect` (Little-CMS) write and read ICC profiles, `libvmaf` scores quality against a reference with its built-in models, and `qrencode` (libqrencode) draws QR codes and `quirc` reads them. On macOS, `tools/metal.sh` adds `yadif_videotoolbox`.

`-D HXFFMPEG_DEVICES` adds FFmpeg's capture and output devices: `Video.load("v4l2:///dev/video0")` or `player.openUrl("x11grab://:0.0")` opens one (`kmsgrab`, `pulse`, `alsa`, `jack`, `oss`, `fbdev`, `dshow`, `gdigrab`, `vfwcap`, `avfoundation`, `android_camera`), with `setDeviceOptions("video_size=1280x720:framerate=30")` or the `device-options=` option; the `format` option of `Recorder` writes to `pulse`, `alsa`, `v4l2`, `fbdev`, `oss` or `audiotoolbox`. On Linux the system's ALSA, PulseAudio, JACK and xcb are opened at run time.

### Usage Example

Check out the [Examples Folder](examples/) for examples on how to use this library with OpenFL.

### Licensing

**hxffmpeg** is made available under the **MIT License**. Check [LICENSE](./LICENSE) for more information.

**FFmpeg** is made available under the **LGPL version 3 or later**. Check [FFmpeg's license](https://github.com/FFmpeg/FFmpeg/blob/74e4393595cf2b5857f0da925c4e0dd74ea306e5/LICENSE.md) for more information.

**zlib** is made available under the **zlib License**. Check [zlib's license](https://github.com/madler/zlib/blob/99623ef7097352da7993ba614161fd6a311e046e/LICENSE) for more information.

**dav1d** is made available under the **BSD 2-Clause License**. Check [dav1d's license](https://code.videolan.org/videolan/dav1d/-/blob/6c7bee685677fd997a431302be4fea8ea4017606/COPYING) for more information.

**SVT-JPEG-XS** is made available under the **BSD 2-Clause Plus Patent License**. Check [SVT-JPEG-XS's license](https://github.com/OpenVisualCloud/SVT-JPEG-XS/blob/01bc7cc7123d2e4a3e330632fabec873f3cee62b/LICENSE.md) for more information.

**libjxl** is made available under the **BSD 3-Clause License**. Check [libjxl's license](https://github.com/libjxl/libjxl/blob/5a7da83447212fe4900fc29ce97430b881caa67e/LICENSE) for more information.

**Highway** is made available under the **Apache License 2.0** or the **BSD 3-Clause License**. Check [Highway's license](https://github.com/google/highway/blob/457c891775a7397bdb0376bb1031e6e027af1c48/LICENSE) for more information.

**Brotli** is made available under the **MIT License**. Check [Brotli's license](https://github.com/google/brotli/blob/db24a98aed38a16de78cc05ca15cdd8dc2a0d92d/LICENSE) for more information.

**skcms** is made available under the **BSD 3-Clause License**. Check [skcms's license](https://github.com/google/skcms/blob/96d9171c94b937a1b5f0293de7309ac16311b722/LICENSE) for more information.

**libass** is made available under the **ISC License**. Check [libass's license](https://github.com/libass/libass/blob/4a05d8127f525943ebf45fdc6497c9e665947f0d/COPYING) for more information.

**FreeType** is made available under the **FreeType License**. Check [FreeType's license](https://github.com/freetype/freetype/blob/37515cf56ba3349656049edbed89ffc6f6466f2d/LICENSE.TXT) for more information.

**HarfBuzz** is made available under the **Old MIT License**. Check [HarfBuzz's license](https://github.com/harfbuzz/harfbuzz/blob/ed51d202cfd0c29372d3ee056eb0dc715688a410/COPYING) for more information.

**FriBidi** is made available under the **LGPL version 2.1 or later**. Check [FriBidi's license](https://github.com/fribidi/fribidi/blob/15393e4937aa95bcf865d92143735746aeb654fa/COPYING) for more information.

**libxml2** is made available under the **MIT License**. Check [libxml2's license](https://github.com/GNOME/libxml2/blob/96498992efa48d52b0e8b83058bd88dbdaf153c1/Copyright) for more information.

**Vulkan-Headers** are made available under the **Apache License 2.0** or the **MIT License**. Check [Vulkan-Headers' license](https://github.com/KhronosGroup/Vulkan-Headers/blob/d277a0a3cda9c682708c93279f0c72cd6b0ae3f3/LICENSE.md) for more information.

**DirectX-Headers** are made available under the **MIT License**. Check [DirectX-Headers' license](https://github.com/microsoft/DirectX-Headers/blob/4f308ef5a88aa602c512e5a1bf47801db851d79c/LICENSE) for more information.

**nv-codec-headers** are made available under the **MIT License**. Check [nv-codec-headers' license](https://github.com/FFmpeg/nv-codec-headers/blob/0a6fba9a2820628b8103464f4c8753ee05838baa/include/ffnvcodec/dynlink_loader.h) for more information.

**libva** is made available under the **MIT License**. Check [libva's license](https://github.com/intel/libva/blob/710eb465c6277ee2cac3e6948767b01eebe7e77a/COPYING) for more information.

**OpenCL-Headers** are made available under the **Apache License 2.0**. Check [OpenCL-Headers' license](project/lib/opencl/LICENSE) for more information.

**OpenH264** is made available under the **BSD 2-Clause License**. Check [OpenH264's license](https://github.com/cisco/openh264/blob/1bca62311e447fd9c39fc93de2c4b96cd5ce971c/LICENSE) for more information.

**Kvazaar** is made available under the **BSD 3-Clause License**. Check [Kvazaar's license](https://github.com/ultravideo/kvazaar/blob/6040962bed5cc68c5ad01234c38c08b8b2822068/LICENSE) for more information.

**SVT-AV1** is made available under the **BSD 3-Clause Clear License**. Check [SVT-AV1's license](https://gitlab.com/AOMediaCodec/SVT-AV1/-/blob/e3d63405f9ba8219913a7276c2c47d10e5d022fe/LICENSE.md) for more information.

**libvpx** is made available under the **BSD 3-Clause License**. Check [libvpx's license](https://github.com/webmproject/libvpx/blob/6df3ec34557879fff673706f4a1d9fbd0f3a6f0e/LICENSE) for more information.

**Opus** is made available under the **BSD 3-Clause License**. Check [Opus's license](https://github.com/xiph/opus/blob/22244de5a79bd1d6d623c32e72bf1954b56235be/COPYING) for more information.

**LAME** is made available under the **LGPL version 2 or later**. Check [LAME's license](project/lib/lame/COPYING) for more information.

**libvpl** is made available under the **MIT License**. Check [libvpl's license](https://github.com/intel/libvpl/blob/d77f9195cf495b937631607333288fd917ae8939/LICENSE) for more information.

**AMF** headers are made available under the **MIT License**. Check [AMF's license](project/lib/amf/LICENSE.txt) for more information.

**ALSA** headers are made available under the **LGPL version 2.1 or later**. Check [ALSA's license](project/lib/alsa/COPYING) for more information.

**PulseAudio** headers are made available under the **LGPL version 2.1 or later**. Check [PulseAudio's license](project/lib/pulseaudio/COPYING) for more information.

**JACK** headers are made available under the **LGPL version 2.1 or later**. Check [JACK's license](project/lib/jack/COPYING) for more information.

**xcb** headers are made available under the **MIT License**. Check [xcb's license](project/lib/xcb/COPYING) for more information.

**libdrm** headers are made available under the **MIT License**. Check [libdrm's license](project/lib/libdrm/COPYING) for more information.

**libwebp** is made available under the **BSD 3-Clause License**. Check [libwebp's license](https://github.com/webmproject/libwebp/blob/4fa21912338357f89e4fd51cf2368325b59e9bd9/COPYING) for more information.

**Ogg** is made available under the **BSD 3-Clause License**. Check [Ogg's license](https://github.com/xiph/ogg/blob/be05b13e98b048f0b5a0f5fa8ce514d56db5f822/COPYING) for more information.

**Vorbis** is made available under the **BSD 3-Clause License**. Check [Vorbis's license](https://github.com/xiph/vorbis/blob/0657aee69dec8508a0011f47f3b69d7538e9d262/COPYING) for more information.

**SoX Resampler** is made available under the **LGPL version 2.1 or later**. Check [SoX Resampler's license](project/lib/soxr/LICENCE) for more information.

**Snappy** is made available under the **BSD 3-Clause License**. Check [Snappy's license](https://github.com/google/snappy/blob/9c28114a38866f6deeaa826db918293bc28ae410/COPYING) for more information.

**OpenJPEG** is made available under the **BSD 2-Clause License**. Check [OpenJPEG's license](https://github.com/uclouvain/openjpeg/blob/6c4a29b00211eb0430fa0e5e890f1ce5c80f409f/LICENSE) for more information.

**VVenC** is made available under the **BSD 3-Clause Clear License**. Check [VVenC's license](https://github.com/fraunhoferhhi/vvenc/blob/9428ea8636ae7f443ecde89999d16b2dfc421524/LICENSE.txt) for more information.

**SRT** is made available under the **Mozilla Public License 2.0**. Check [SRT's license](https://github.com/Haivision/srt/blob/899348d8318eb9a3c5a5b6ec43c4a1114288773a/LICENSE) for more information.

**librist** is made available under the **BSD 2-Clause License**. Check [librist's license](https://code.videolan.org/rist/librist/-/blob/6318ea2dfea22b0fa12bd6dc6d20baec6a7ad8be/COPYING) for more information.
