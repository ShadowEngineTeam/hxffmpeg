// A second build of snappy's compressor for SSE4.2 and BMI2 on x86, or the CRC32 instructions on ARM64, and the
// snappy_compress that picks it if the CPU has them.
//
// This file must not be compiled with flags for them: the linker could then pick its copies of shared inline functions for
// the whole program, which would crash on older CPUs. Only snappy's own code is built for them, in a namespace.

#include "snappy.h"
#include "snappy-c.h"

#if (defined(__x86_64__) || defined(__i386__) || defined(_M_X64) || defined(_M_IX86)) && !defined(_M_ARM64EC)
#define HXFFMPEG_SNAPPY_X86 1
#elif defined(__aarch64__) && defined(__linux__) && !defined(__ARM_FEATURE_CRC32)
#define HXFFMPEG_SNAPPY_CRC 1
#endif

#if defined(HXFFMPEG_SNAPPY_X86) || defined(HXFFMPEG_SNAPPY_CRC)

// Everything snappy includes, so that it stays outside of the namespace and the target below.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstddef>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <limits>
#include <memory>
#include <string>
#include <utility>
#include <vector>
#ifndef _WIN32
#include <sys/mman.h>
#include <sys/uio.h>
#include <unistd.h>
#endif

#ifdef HXFFMPEG_SNAPPY_X86
#include <immintrin.h>
#ifdef _MSC_VER
#include <intrin.h>
#else
#include <cpuid.h>
#endif
#else
#include <arm_acle.h>
#include <arm_neon.h>
#include <sys/auxv.h>
#endif

static bool hasSimd()
{
#ifdef HXFFMPEG_SNAPPY_CRC
	return (getauxval(AT_HWCAP) & (1 << 7)) != 0; // HWCAP_CRC32
#else
	unsigned ecx1 = 0, ebx7 = 0;
#ifdef _MSC_VER
	int regs[4];
	__cpuid(regs, 0);
	if (regs[0] < 7)
		return false;
	__cpuid(regs, 1);
	ecx1 = (unsigned)regs[2];
	__cpuidex(regs, 7, 0);
	ebx7 = (unsigned)regs[1];
#else
	unsigned eax, ebx, ecx, edx;
	if (__get_cpuid_max(0, nullptr) < 7)
		return false;
	__cpuid(1, eax, ebx, ecx1, edx);
	__cpuid_count(7, 0, eax, ebx7, ecx, edx);
#endif
	const unsigned sse42 = (1u << 9) | (1u << 20); // SSSE3, SSE4.2
	return (ecx1 & sse42) == sse42 && (ebx7 & (1u << 8)) != 0; // BMI2
#endif
}

// Built here, without the instructions, as GCC would leave a shared copy with them.
template class std::vector<char *>;

// The same headers again, for the other namespace.
#undef THIRD_PARTY_SNAPPY_SNAPPY_H__
#undef THIRD_PARTY_SNAPPY_OPENSOURCE_SNAPPY_STUBS_PUBLIC_H_
#undef snappy
#define snappy hxffmpeg_snappy_simd

#include "config.h"
#ifdef HXFFMPEG_SNAPPY_X86
#undef SNAPPY_HAVE_SSSE3
#undef SNAPPY_HAVE_X86_CRC32
#undef SNAPPY_HAVE_BMI2
#define SNAPPY_HAVE_SSSE3 1
#define SNAPPY_HAVE_X86_CRC32 1
#define SNAPPY_HAVE_BMI2 1
#define HXFFMPEG_SNAPPY_TARGET "ssse3,sse4.2,bmi2"
#else
#undef SNAPPY_HAVE_NEON_CRC32
#define SNAPPY_HAVE_NEON_CRC32 1
#define HXFFMPEG_SNAPPY_TARGET "crc"
#endif

#if defined(__clang__)
#pragma clang attribute push(__attribute__((target(HXFFMPEG_SNAPPY_TARGET))), apply_to = function)
#elif defined(__GNUC__) && defined(HXFFMPEG_SNAPPY_X86)
#pragma GCC push_options
#pragma GCC target("ssse3,sse4.2,bmi2")
#elif defined(__GNUC__)
#pragma GCC push_options
#pragma GCC target("+crc")
#endif

#include "snappy-stubs-internal.cc"
#include "snappy-sinksource.cc"
#include "snappy.cc"

#if defined(__clang__)
#pragma clang attribute pop
#elif defined(__GNUC__)
#pragma GCC pop_options
#endif

#undef snappy
#define snappy hxffmpeg_snappy

#endif

// snappy-c.cc's own, which hxffmpeg_snappy_rename.h renames in C++ files.
extern "C" snappy_status hxffmpeg_snappy_compress(const char *input, size_t input_length, char *compressed, size_t *compressed_length)
{
#if defined(HXFFMPEG_SNAPPY_X86) || defined(HXFFMPEG_SNAPPY_CRC)
	static const bool simd = hasSimd();
	if (simd && *compressed_length >= hxffmpeg_snappy_simd::MaxCompressedLength(input_length))
	{
		hxffmpeg_snappy_simd::RawCompress(input, input_length, compressed, compressed_length);
		return *compressed_length == 0 ? SNAPPY_INVALID_INPUT : SNAPPY_OK;
	}
#endif
	return snappy_compress(input, input_length, compressed, compressed_length);
}
