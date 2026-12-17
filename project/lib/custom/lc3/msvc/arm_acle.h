/* hxffmpeg: MSVC has no arm_acle.h; lc3 only takes from it what __ARM_FEATURE_SAT and __ARM_FEATURE_SIMD32 guard, which MSVC leaves undefined */
#include <intrin.h>
