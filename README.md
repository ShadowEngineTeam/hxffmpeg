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

Then build its libraries for your target
```bash
haxelib run lime rebuild hxffmpeg windows
```

The rebuild produces all standard playback profiles and, on supported targets, recording libraries in the same pass. Enable recording in your project with `HXFFMPEG_ENCODE`. For a custom playback profile, pass its format [defines](#defines) to the rebuild as well.

x86 targets need [NASM](https://www.nasm.us) in the `PATH`, or `-DHXFFMPEG_NO_NASM` to build without its optimizations.

### Usage

In HaxeFlixel
```haxe
final video:FlxVideoSprite = new FlxVideoSprite();
video.bitmap.onEndReached.add(video.destroy);
add(video);

if (video.load('assets/video.mp4'))
	FlxTimer.wait(0.001, () -> video.play());
```

In OpenFL
```haxe
final video:Video = new Video();
addChild(video);

if (video.load('assets/video.mp4'))
	video.play();
```

The [examples](examples/) also cover audio, subtitles, filters, capture devices and recording. The classes of `hxvlc`, `hxcodec` and `vlc` are provided under their own names, for projects written for those libraries.

### Defines

Only video formats are built in by default. Add the rest in your **project.xml**, such as `<define name="HXFFMPEG_AUDIO" />`.

| Define | Effect |
| --- | --- |
| `HXFFMPEG_AUDIO` | Adds audio-only formats, tracker modules and game music |
| `HXFFMPEG_SUBTITLES` | Adds text, PGS, DVD, DVB and ARIB subtitles |
| `HXFFMPEG_IMAGES` | Adds image formats |
| `HXFFMPEG_DASH` | Adds DASH streaming |
| `HXFFMPEG_BLURAY` | Adds Blu-ray folders and ISOs |
| `HXFFMPEG_FULL` | Adds all of the above |
| `HXFFMPEG_MINIMAL` | Keeps only MP4, MKV, WebM and Ogg |
| `HXFFMPEG_HXVLC` | Keeps only the formats hxvlc plays |
| `HXFFMPEG_ENCODE` | Adds `hxffmpeg.Recorder`, with free and hardware encoders. Not available on the web |
| `HXFFMPEG_FILTERS` | Adds FFmpeg's filters, through the `:vf=` and `:af=` options of `load` |
| `HXFFMPEG_DEVICES` | Adds capture devices, such as `video.load('v4l2:///dev/video0')` |

### Licensing

**hxffmpeg** is made available under the **MIT License**. Check [LICENSE](./LICENSE) for more information.

**FFmpeg** is made available under the **LGPL version 3 or later**. Check [FFmpeg's license](https://github.com/FFmpeg/FFmpeg/blob/74e4393595cf2b5857f0da925c4e0dd74ea306e5/LICENSE.md) for more information.

The other libraries are listed in [THIRD_PARTY.md](./THIRD_PARTY.md).
