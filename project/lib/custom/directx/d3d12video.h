/* hxffmpeg: MinGW only. Microsoft's header makes the GOP pointers const, which MSVC's C allows writes through and
   GCC doesn't; FFmpeg writes them, as mingw-w64's own header lets it. Its dependencies come first, with their const. */
#include <d3d12.h>
#include <winapifamily.h>
#define const
#include "../../directx-headers/include/directx/d3d12video.h"
#undef const
