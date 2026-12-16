/* hxffmpeg: HarfBuzz's single-file build, after asm labels for what hxffmpeg_rename.h cannot rename with a #define */

#include "hb.hh"

#if defined(__GNUC__)
#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wredundant-decls"
extern "C"
{
uint8_t (hb_color_get_alpha)(hb_color_t color) HXFFMPEG_LABEL(hb_color_get_alpha);
uint8_t (hb_color_get_red)(hb_color_t color) HXFFMPEG_LABEL(hb_color_get_red);
uint8_t (hb_color_get_green)(hb_color_t color) HXFFMPEG_LABEL(hb_color_get_green);
uint8_t (hb_color_get_blue)(hb_color_t color) HXFFMPEG_LABEL(hb_color_get_blue);
hb_glyph_flags_t (hb_glyph_info_get_glyph_flags)(const hb_glyph_info_t *info) HXFFMPEG_LABEL(hb_glyph_info_get_glyph_flags);
}
#pragma GCC diagnostic pop
#endif

#if defined(__GNUC__)
/* FreeType's own declaration of FT_MulFix repeats the one above, which hb-ft.cc's header would make an error */
#pragma GCC diagnostic ignored "-Wredundant-decls"
#endif

#include "../../harfbuzz/src/harfbuzz.cc"
