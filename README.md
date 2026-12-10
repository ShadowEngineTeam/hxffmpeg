# hxffmpeg

![](https://img.shields.io/github/repo-size/ShadowEngineTeam/hxffmpeg) ![](https://badgen.net/github/open-issues/ShadowEngineTeam/hxffmpeg) ![](https://badgen.net/badge/license/MIT/green)

A Haxe/[OpenFL](https://www.openfl.org) library for video playback using [FFmpeg](https://ffmpeg.org).

### Installation

You can install it through `Git`
```bash
haxelib git hxffmpeg https://github.com/ShadowEngineTeam/hxffmpeg.git
```

Then add it to your **project.xml** file
```xml
<haxelib name="hxffmpeg" />
```

x86_64 builds need [NASM](https://www.nasm.us) on the `PATH`, or `-D HXFFMPEG_NO_NASM` to build without it.

### Usage Example

Check out the [Examples Folder](examples/) for examples on how to use this library with OpenFL.

### Licensing

**hxffmpeg** is made available under the **MIT License**. Check [LICENSE](./LICENSE) for more information.

**FFmpeg** is made available under the **LGPL version 2.1 or later**. Check [FFmpeg's license](./project/lib/ffmpeg/LICENSE.md) for more information.
On Linux and Android it is built with **mbedTLS** (from hxcpp, under the **Apache License 2.0**), which makes it **LGPL version 3 or later** there.

**zlib** is made available under the **zlib License**. Check [zlib's license](./project/lib/zlib/LICENSE) for more information.
