/* hxffmpeg: GCC has __fp16 on 32-bit ARM only with -mfp16-format=ieee, which clang rejects.
   Without it, zimg's NEON takes half floats as uint16_t, as it does on MSVC ARM64,
   and the conversions are NEON's vcvt.f16 instructions */
#ifndef HXFFMPEG_ZIMG_FP16_H
#define HXFFMPEG_ZIMG_FP16_H
#if defined(__arm__) && defined(__GNUC__) && !defined(__clang__) && !defined(__ARM_FP16_FORMAT_IEEE)
#include <arm_neon.h>

static inline __attribute__((always_inline)) uint16x4_t hxffmpeg_vcvt_f16_f32(float32x4_t a)
{
	uint16x4_t r;
	__asm__("vcvt.f16.f32 %P0, %q1" : "=w"(r) : "w"(a));
	return r;
}

static inline __attribute__((always_inline)) float32x4_t hxffmpeg_vcvt_f32_f16(uint16x4_t a)
{
	float32x4_t r;
	__asm__("vcvt.f32.f16 %q0, %P1" : "=w"(r) : "w"(a));
	return r;
}

#define __fp16 uint16_t
#define float16x4_t uint16x4_t
#define float16x8_t uint16x8_t
#define vcvt_f16_f32 hxffmpeg_vcvt_f16_f32
#define vcvt_f32_f16 hxffmpeg_vcvt_f32_f16
#define vcombine_f16 vcombine_u16
#define vget_low_f16 vget_low_u16
#define vget_high_f16 vget_high_u16
#define vld1_f16 vld1_u16
#define vld1q_f16 vld1q_u16
#define vst1_f16 vst1_u16
#define vst1q_f16 vst1q_u16
#define vreinterpret_f16_u16(a) (a)
#define vreinterpret_u16_f16(a) (a)
#define vreinterpretq_u8_f16 vreinterpretq_u8_u16
#endif
#endif
