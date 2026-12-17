/* hxffmpeg: the C11 atomics libvmaf uses, on Windows' Interlocked calls, for MSVC.
   In place of libvmaf's own compat/msvc/stdatomic.h, which includes a header libvmaf no longer has */
#ifndef HXFFMPEG_VMAF_STDATOMIC_H
#define HXFFMPEG_VMAF_STDATOMIC_H
#if defined(__clang__)
#include_next <stdatomic.h>
#elif !defined(__cplusplus)
#include <windows.h>

typedef volatile LONG __declspec(align(32)) atomic_int;
typedef volatile ULONG __declspec(align(32)) atomic_uint;

typedef enum
{
	memory_order_relaxed,
	memory_order_acquire
} msvc_atomic_memory_order;

#define atomic_init(p_a, v) do { *(p_a) = (v); } while (0)
#define atomic_store(p_a, v) InterlockedExchange((LONG *)(p_a), (v))
#define atomic_load(p_a) InterlockedCompareExchange((LONG *)(p_a), 0, 0)
#define atomic_load_explicit(p_a, mo) atomic_load(p_a)
#define atomic_fetch_add(p_a, inc) InterlockedExchangeAdd((LONG *)(p_a), (inc))
#define atomic_fetch_sub(p_a, dec) InterlockedExchangeAdd((LONG *)(p_a), -(dec))
#endif
#endif
