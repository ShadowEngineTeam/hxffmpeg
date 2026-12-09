# hxffmpeg

![](https://img.shields.io/github/repo-size/ShadowEngineTeam/hxffmpeg) ![](https://badgen.net/github/open-issues/ShadowEngineTeam/hxffmpeg) ![](https://badgen.net/badge/license/MIT/green)

A Haxe/[OpenFL](https://www.openfl.org) library for video playback with [FFmpeg](https://ffmpeg.org), hardware accelerated where the
platform can be, with the same classes as [hxvlc](https://github.com/ShadowEngineTeam/hxvlc).

FFmpeg is built from source by hxcpp together with the project: there are no prebuilt libraries to ship.

> Work in progress. The web (Emscripten) target comes first; the other platforms follow.

### Installation

You can install it through `Git`
```bash
haxelib git hxffmpeg https://github.com/ShadowEngineTeam/hxffmpeg.git
```

### Building

- FFmpeg n9.1 is vendored in `project/lib/ffmpeg` and built through `project/lib/ffmpeg-files.xml` with the
  configuration in `project/lib/custom/ffmpeg/<target>`. See `project/lib/custom/VENDORED_FROM.txt` for how those are made.
- zlib: FFmpeg uses hxcpp's zlib-ng, which hxffmpeg makes hxcpp build even when DCE removes `haxe.zip`.
  With `-D HXCPP_LINK_NO_ZLIB` hxcpp leaves it out, and hxffmpeg builds its vendored zlib (`project/lib/zlib`) instead.

### Examples

`examples/openfl` plays `examples/assets/video.mp4` (Big Buck Bunny). Build it for the web with
`lime build webassembly` and serve `export/webassembly/bin` over HTTPS or from localhost. The page shows the
renderer, the video decoder in use, the time and the subtitles:

- `?renderer=webgpu` or `?renderer=webgl` picks lime's renderer, as in any lime web build.
- `?video=name.mkv` plays another file from the page's `assets` folder.
- Tap the middle to pause or resume, the left or right third to seek 5 seconds.

Media streams with HTTP Range requests; a server that ignores them sends the whole file, which then plays from memory.

### Licensing

**hxffmpeg** is made available under the **MIT License**. Check [LICENSE](./LICENSE) for more information.

**FFmpeg** is built under the **LGPL version 2.1 or later**, without GPL or nonfree parts. Check
[FFmpeg's license](./project/lib/ffmpeg/LICENSE.md) for more information.

**zlib** is made available under the **zlib License**. Check [zlib's license](./project/lib/zlib/LICENSE) for more information.
