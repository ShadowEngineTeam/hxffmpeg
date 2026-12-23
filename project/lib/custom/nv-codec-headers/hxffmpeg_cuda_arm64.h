/* dynlink_cuda.h knows 64-bit ARM only by GCC's macro, and gives MSVC a CUdeviceptr of 32 bits */
#if defined(_M_ARM64) && !defined(__aarch64__)
#define __aarch64__ 1
#include "../../nv-codec-headers/include/ffnvcodec/dynlink_cuda.h"
#undef __aarch64__
#endif
