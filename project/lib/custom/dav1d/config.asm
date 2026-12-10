; dav1d's assembler configuration for hxffmpeg, written by hand from its meson.build: the object format NASM was given
; (-f, see dav1d-files.xml) says which x86 it is
%define private_prefix dav1d
%ifidn __OUTPUT_FORMAT__,elf32
    %define ARCH_X86_32 1
%elifidn __OUTPUT_FORMAT__,win32
    %define ARCH_X86_32 1
%elifidn __OUTPUT_FORMAT__,macho32
    %define ARCH_X86_32 1
%else
    %define ARCH_X86_32 0
%endif
%define ARCH_X86_64 (1 - ARCH_X86_32)
%define PIC 1
