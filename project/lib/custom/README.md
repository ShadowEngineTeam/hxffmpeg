# Custom files

Configurations, generated sources and wrapper headers for the libraries in `project/lib`.

- `*_rename.h` files give a library's symbols the `hxffmpeg_` prefix, so that it links next to other copies of itself.
- `hwload`, `devload` and the `*loader.c` files open system libraries at run time.
- Shaders, CUDA kernels and VMAF models are the upstream files, compiled or converted; the first line of each names its source.

## Modified files

These are changed copies of upstream files, under their original licenses.

| File | Upstream | Change |
| --- | --- | --- |
| `ffmpeg/libavutil/x86/x86inc.asm` | FFmpeg | Position-independent mode for 32-bit ELF, with `x86inc_pic32.asm` |
| `ffmpeg/libavcodec/x86/h264_idct.asm`, `h264_idct_10bit.asm`, `h264_qpel_10bit.asm` | FFmpeg | Subroutines marked for that mode |
| `ffmpeg/libavcodec/x86/rv40dsp.asm` | FFmpeg | `LOAD` adds the table's address with `lea` |
| `ffmpeg/libavcodec/x86/simple_idct.asm` | FFmpeg | `coeffs` table renamed `idct_coeffs` |
| `ffmpeg/libavcodec/x86/snowdsp.asm` | FFmpeg | C function it jumps to declared as code |
| `ffmpeg/libavcodec/x86/v210.asm` | FFmpeg | `shift` constant renamed `v210_shift` |
| `ffmpeg/libavcodec/x86/vc1dsp_mc.asm` | FFmpeg | No alignment check on constants in position-independent code |
| `ffmpeg/libavcodec/x86/vp9intrapred.asm` | FFmpeg | `LOWPASS` defined before the externs |
| `ffmpeg/libswresample/x86/resample.asm` | FFmpeg | `1.0` constants named inside `RESAMPLE_FNS` |
| `ffmpeg/libswscale/x86/hscale_fast_bilinear_simd.c` | FFmpeg | Code fragments found from the program counter on 32-bit |
| `vmaf/src/adm_avx2.c`, `integer_vif.c`, `libvmaf.c`, `predict.c`, `read_json_model.c` | libvmaf | No vector subscripts and casts, `void *` arithmetic or variable-length arrays, for MSVC |
