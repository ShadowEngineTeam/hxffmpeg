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

x86 builds need [NASM](https://www.nasm.us) on the `PATH`, or `-D HXFFMPEG_NO_NASM` to build without it.

### Usage Example

Check out the [Examples Folder](examples/) for examples on how to use this library with OpenFL.

### Licensing

**hxffmpeg** is made available under the **MIT License**. Check [LICENSE](./LICENSE) for more information.

**FFmpeg** is made available under the **LGPL version 2.1 or later**. Check [FFmpeg's license](https://github.com/FFmpeg/FFmpeg/blob/74e4393595cf2b5857f0da925c4e0dd74ea306e5/LICENSE.md) for more information.

**zlib** is made available under the **zlib License**. Check [zlib's license](https://github.com/madler/zlib/blob/99623ef7097352da7993ba614161fd6a311e046e/LICENSE) for more information.

**dav1d** is made available under the **BSD 2-Clause License**. Check [dav1d's license](https://code.videolan.org/videolan/dav1d/-/blob/6c7bee685677fd997a431302be4fea8ea4017606/COPYING) for more information.
