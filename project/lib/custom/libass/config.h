#ifndef HXFFMPEG_LIBASS_CONFIG_H
#define HXFFMPEG_LIBASS_CONFIG_H
/*
 * libass's configuration for hxffmpeg, the same file for every target, written by hand from its meson.build: whatever
 * differs between targets is decided here from the compiler's own macros.
 */

/* x86 uses its NASM assembly where libass-files.xml assembles it (not with HXFFMPEG_NO_NASM, nor on 32-bit x86 but
   Windows), AArch64 its GNU as assembly, so not on Windows */
#if (defined(__x86_64__) || defined(_M_X64) || defined(__i386__) || defined(_M_IX86)) && !defined(_M_ARM64EC)
#if !defined(HXFFMPEG_NO_NASM) && (defined(__x86_64__) || defined(_M_X64) || defined(_WIN32))
#define CONFIG_ASM 1
#define ARCH_X86 1
#if defined(__x86_64__) || defined(_M_X64)
#define ARCH_X86_64 1
#endif
#endif
#elif defined(__aarch64__) && !defined(_WIN32)
#define CONFIG_ASM 1
#define ARCH_AARCH64 1
#endif

/* System fonts through Core Text on Apple and DirectWrite on Windows; elsewhere the fonts the player gives libass */
#if defined(__APPLE__)
#define CONFIG_CORETEXT 1
#elif defined(_WIN32)
#define CONFIG_DIRECTWRITE 1
#endif

#define CONFIG_LARGE_TILES 0
#define CONFIG_SOURCEVERSION "hxffmpeg"

#if !defined(_WIN32)
#define HAVE_STRDUP 1
#define HAVE_STRNDUP 1
#endif

#endif
