/* hxffmpeg: libvmaf's x86/cpuid.asm in C, so that it builds without NASM */
#include <stdint.h>

typedef struct {
	uint32_t eax, ebx, ecx, edx;
} CpuidRegisters;

#if defined(_MSC_VER)
#include <intrin.h>
#include <immintrin.h>
#else
#include <cpuid.h>
#endif

void vmaf_cpu_cpuid(CpuidRegisters *regs, unsigned leaf, unsigned subleaf)
{
#if defined(_MSC_VER)
	int r[4];
	__cpuidex(r, (int)leaf, (int)subleaf);
	regs->eax = (uint32_t)r[0];
	regs->ebx = (uint32_t)r[1];
	regs->ecx = (uint32_t)r[2];
	regs->edx = (uint32_t)r[3];
#else
	unsigned a, b, c, d;
	__cpuid_count(leaf, subleaf, a, b, c, d);
	regs->eax = a;
	regs->ebx = b;
	regs->ecx = c;
	regs->edx = d;
#endif
}

uint64_t vmaf_cpu_xgetbv(unsigned xcr)
{
#if defined(_MSC_VER)
	return _xgetbv(xcr);
#else
	uint32_t lo, hi;
	__asm__ volatile (".byte 0x0f, 0x01, 0xd0" : "=a"(lo), "=d"(hi) : "c"(xcr));
	return ((uint64_t)hi << 32) | lo;
#endif
}
