/* hxffmpeg: libxcb.so.1, libxcb-shm.so.0, libxcb-xfixes.so.0, libxcb-shape.so.0, opened at run time; a call fails as the library would when it is missing */
#include <dlfcn.h>
#include <errno.h>
#include <stddef.h>
#include <stdarg.h>
#include "hxffmpeg_devload.h"
#include <xcb/xcb.h>
#include <xcb/shm.h>
#include <xcb/xfixes.h>
#include <xcb/shape.h>

static void *symbol(const char *name)
{
	static void *libraries[4];
	static const char *const names[4] = {"libxcb.so.1", "libxcb-shm.so.0", "libxcb-xfixes.so.0", "libxcb-shape.so.0"};

	for (int i = 0; i < 4; i++)
	{
		if (!libraries[i])
			libraries[i] = dlopen(names[i], RTLD_NOW | RTLD_LOCAL);

		void *found = libraries[i] ? dlsym(libraries[i], name) : NULL;

		if (found)
			return found;
	}

	return NULL;
}

xcb_void_cookie_t hxffmpeg_xcb_close_font(xcb_connection_t *c, xcb_font_t font)
{
	static xcb_void_cookie_t (*function)(xcb_connection_t *, xcb_font_t);

	if (!function && !(function = (xcb_void_cookie_t (*)(xcb_connection_t *, xcb_font_t))symbol("xcb_close_font")))
		{ xcb_void_cookie_t none = {0}; return none; }

	return function(c, font);
}

xcb_void_cookie_t hxffmpeg_xcb_configure_window(xcb_connection_t *c, xcb_window_t window, uint16_t value_mask, const void *value_list)
{
	static xcb_void_cookie_t (*function)(xcb_connection_t *, xcb_window_t, uint16_t, const void *);

	if (!function && !(function = (xcb_void_cookie_t (*)(xcb_connection_t *, xcb_window_t, uint16_t, const void *))symbol("xcb_configure_window")))
		{ xcb_void_cookie_t none = {0}; return none; }

	return function(c, window, value_mask, value_list);
}

xcb_connection_t *hxffmpeg_xcb_connect(const char *displayname, int *screenp)
{
	static xcb_connection_t * (*function)(const char *, int *);

	if (!function && !(function = (xcb_connection_t * (*)(const char *, int *))symbol("xcb_connect")))
		return NULL;

	return function(displayname, screenp);
}

int hxffmpeg_xcb_connection_has_error(xcb_connection_t *c)
{
	static int (*function)(xcb_connection_t *);

	if (!function && !(function = (int (*)(xcb_connection_t *))symbol("xcb_connection_has_error")))
		return 1;

	return function(c);
}

xcb_void_cookie_t hxffmpeg_xcb_create_gc(xcb_connection_t *c, xcb_gcontext_t cid, xcb_drawable_t drawable, uint32_t value_mask, const void *value_list)
{
	static xcb_void_cookie_t (*function)(xcb_connection_t *, xcb_gcontext_t, xcb_drawable_t, uint32_t, const void *);

	if (!function && !(function = (xcb_void_cookie_t (*)(xcb_connection_t *, xcb_gcontext_t, xcb_drawable_t, uint32_t, const void *))symbol("xcb_create_gc")))
		{ xcb_void_cookie_t none = {0}; return none; }

	return function(c, cid, drawable, value_mask, value_list);
}

xcb_void_cookie_t hxffmpeg_xcb_create_glyph_cursor(xcb_connection_t *c, xcb_cursor_t cid, xcb_font_t source_font, xcb_font_t mask_font, uint16_t source_char, uint16_t mask_char, uint16_t fore_red, uint16_t fore_green, uint16_t fore_blue, uint16_t back_red, uint16_t back_green, uint16_t back_blue)
{
	static xcb_void_cookie_t (*function)(xcb_connection_t *, xcb_cursor_t, xcb_font_t, xcb_font_t, uint16_t, uint16_t, uint16_t, uint16_t, uint16_t, uint16_t, uint16_t, uint16_t);

	if (!function && !(function = (xcb_void_cookie_t (*)(xcb_connection_t *, xcb_cursor_t, xcb_font_t, xcb_font_t, uint16_t, uint16_t, uint16_t, uint16_t, uint16_t, uint16_t, uint16_t, uint16_t))symbol("xcb_create_glyph_cursor")))
		{ xcb_void_cookie_t none = {0}; return none; }

	return function(c, cid, source_font, mask_font, source_char, mask_char, fore_red, fore_green, fore_blue, back_red, back_green, back_blue);
}

xcb_void_cookie_t hxffmpeg_xcb_create_window(xcb_connection_t *c, uint8_t depth, xcb_window_t wid, xcb_window_t parent, int16_t x, int16_t y, uint16_t width, uint16_t height, uint16_t border_width, uint16_t _class, xcb_visualid_t visual, uint32_t value_mask, const void *value_list)
{
	static xcb_void_cookie_t (*function)(xcb_connection_t *, uint8_t, xcb_window_t, xcb_window_t, int16_t, int16_t, uint16_t, uint16_t, uint16_t, uint16_t, xcb_visualid_t, uint32_t, const void *);

	if (!function && !(function = (xcb_void_cookie_t (*)(xcb_connection_t *, uint8_t, xcb_window_t, xcb_window_t, int16_t, int16_t, uint16_t, uint16_t, uint16_t, uint16_t, xcb_visualid_t, uint32_t, const void *))symbol("xcb_create_window")))
		{ xcb_void_cookie_t none = {0}; return none; }

	return function(c, depth, wid, parent, x, y, width, height, border_width, _class, visual, value_mask, value_list);
}

void hxffmpeg_xcb_disconnect(xcb_connection_t *c)
{
	static void (*function)(xcb_connection_t *);

	if (!function && !(function = (void (*)(xcb_connection_t *))symbol("xcb_disconnect")))
		return;

	function(c);
}

int hxffmpeg_xcb_flush(xcb_connection_t *c)
{
	static int (*function)(xcb_connection_t *);

	if (!function && !(function = (int (*)(xcb_connection_t *))symbol("xcb_flush")))
		return -1;

	return function(c);
}

xcb_void_cookie_t hxffmpeg_xcb_free_cursor(xcb_connection_t *c, xcb_cursor_t cursor)
{
	static xcb_void_cookie_t (*function)(xcb_connection_t *, xcb_cursor_t);

	if (!function && !(function = (xcb_void_cookie_t (*)(xcb_connection_t *, xcb_cursor_t))symbol("xcb_free_cursor")))
		{ xcb_void_cookie_t none = {0}; return none; }

	return function(c, cursor);
}

xcb_void_cookie_t hxffmpeg_xcb_free_gc(xcb_connection_t *c, xcb_gcontext_t gc)
{
	static xcb_void_cookie_t (*function)(xcb_connection_t *, xcb_gcontext_t);

	if (!function && !(function = (xcb_void_cookie_t (*)(xcb_connection_t *, xcb_gcontext_t))symbol("xcb_free_gc")))
		{ xcb_void_cookie_t none = {0}; return none; }

	return function(c, gc);
}

uint32_t hxffmpeg_xcb_generate_id(xcb_connection_t *c)
{
	static uint32_t (*function)(xcb_connection_t *);

	if (!function && !(function = (uint32_t (*)(xcb_connection_t *))symbol("xcb_generate_id")))
		return 0;

	return function(c);
}

xcb_get_geometry_cookie_t hxffmpeg_xcb_get_geometry(xcb_connection_t *c, xcb_drawable_t drawable)
{
	static xcb_get_geometry_cookie_t (*function)(xcb_connection_t *, xcb_drawable_t);

	if (!function && !(function = (xcb_get_geometry_cookie_t (*)(xcb_connection_t *, xcb_drawable_t))symbol("xcb_get_geometry")))
		{ xcb_get_geometry_cookie_t none = {0}; return none; }

	return function(c, drawable);
}

xcb_get_geometry_reply_t *hxffmpeg_xcb_get_geometry_reply(xcb_connection_t *c, xcb_get_geometry_cookie_t cookie, xcb_generic_error_t **e)
{
	static xcb_get_geometry_reply_t * (*function)(xcb_connection_t *, xcb_get_geometry_cookie_t, xcb_generic_error_t **);

	if (!function && !(function = (xcb_get_geometry_reply_t * (*)(xcb_connection_t *, xcb_get_geometry_cookie_t, xcb_generic_error_t **))symbol("xcb_get_geometry_reply")))
		return NULL;

	return function(c, cookie, e);
}

xcb_get_image_cookie_t hxffmpeg_xcb_get_image(xcb_connection_t *c, uint8_t format, xcb_drawable_t drawable, int16_t x, int16_t y, uint16_t width, uint16_t height, uint32_t plane_mask)
{
	static xcb_get_image_cookie_t (*function)(xcb_connection_t *, uint8_t, xcb_drawable_t, int16_t, int16_t, uint16_t, uint16_t, uint32_t);

	if (!function && !(function = (xcb_get_image_cookie_t (*)(xcb_connection_t *, uint8_t, xcb_drawable_t, int16_t, int16_t, uint16_t, uint16_t, uint32_t))symbol("xcb_get_image")))
		{ xcb_get_image_cookie_t none = {0}; return none; }

	return function(c, format, drawable, x, y, width, height, plane_mask);
}

uint8_t *hxffmpeg_xcb_get_image_data(const xcb_get_image_reply_t *R)
{
	static uint8_t * (*function)(const xcb_get_image_reply_t *);

	if (!function && !(function = (uint8_t * (*)(const xcb_get_image_reply_t *))symbol("xcb_get_image_data")))
		return NULL;

	return function(R);
}

int hxffmpeg_xcb_get_image_data_length(const xcb_get_image_reply_t *R)
{
	static int (*function)(const xcb_get_image_reply_t *);

	if (!function && !(function = (int (*)(const xcb_get_image_reply_t *))symbol("xcb_get_image_data_length")))
		return -1;

	return function(R);
}

xcb_get_image_reply_t *hxffmpeg_xcb_get_image_reply(xcb_connection_t *c, xcb_get_image_cookie_t cookie, xcb_generic_error_t **e)
{
	static xcb_get_image_reply_t * (*function)(xcb_connection_t *, xcb_get_image_cookie_t, xcb_generic_error_t **);

	if (!function && !(function = (xcb_get_image_reply_t * (*)(xcb_connection_t *, xcb_get_image_cookie_t, xcb_generic_error_t **))symbol("xcb_get_image_reply")))
		return NULL;

	return function(c, cookie, e);
}

const struct xcb_setup_t *hxffmpeg_xcb_get_setup(xcb_connection_t *c)
{
	static const struct xcb_setup_t * (*function)(xcb_connection_t *);

	if (!function && !(function = (const struct xcb_setup_t * (*)(xcb_connection_t *))symbol("xcb_get_setup")))
		return NULL;

	return function(c);
}

xcb_grab_pointer_cookie_t hxffmpeg_xcb_grab_pointer(xcb_connection_t *c, uint8_t owner_events, xcb_window_t grab_window, uint16_t event_mask, uint8_t pointer_mode, uint8_t keyboard_mode, xcb_window_t confine_to, xcb_cursor_t cursor, xcb_timestamp_t time)
{
	static xcb_grab_pointer_cookie_t (*function)(xcb_connection_t *, uint8_t, xcb_window_t, uint16_t, uint8_t, uint8_t, xcb_window_t, xcb_cursor_t, xcb_timestamp_t);

	if (!function && !(function = (xcb_grab_pointer_cookie_t (*)(xcb_connection_t *, uint8_t, xcb_window_t, uint16_t, uint8_t, uint8_t, xcb_window_t, xcb_cursor_t, xcb_timestamp_t))symbol("xcb_grab_pointer")))
		{ xcb_grab_pointer_cookie_t none = {0}; return none; }

	return function(c, owner_events, grab_window, event_mask, pointer_mode, keyboard_mode, confine_to, cursor, time);
}

xcb_grab_pointer_reply_t *hxffmpeg_xcb_grab_pointer_reply(xcb_connection_t *c, xcb_grab_pointer_cookie_t cookie, xcb_generic_error_t **e)
{
	static xcb_grab_pointer_reply_t * (*function)(xcb_connection_t *, xcb_grab_pointer_cookie_t, xcb_generic_error_t **);

	if (!function && !(function = (xcb_grab_pointer_reply_t * (*)(xcb_connection_t *, xcb_grab_pointer_cookie_t, xcb_generic_error_t **))symbol("xcb_grab_pointer_reply")))
		return NULL;

	return function(c, cookie, e);
}

xcb_void_cookie_t hxffmpeg_xcb_grab_server(xcb_connection_t *c)
{
	static xcb_void_cookie_t (*function)(xcb_connection_t *);

	if (!function && !(function = (xcb_void_cookie_t (*)(xcb_connection_t *))symbol("xcb_grab_server")))
		{ xcb_void_cookie_t none = {0}; return none; }

	return function(c);
}

xcb_void_cookie_t hxffmpeg_xcb_map_window(xcb_connection_t *c, xcb_window_t window)
{
	static xcb_void_cookie_t (*function)(xcb_connection_t *, xcb_window_t);

	if (!function && !(function = (xcb_void_cookie_t (*)(xcb_connection_t *, xcb_window_t))symbol("xcb_map_window")))
		{ xcb_void_cookie_t none = {0}; return none; }

	return function(c, window);
}

xcb_void_cookie_t hxffmpeg_xcb_open_font(xcb_connection_t *c, xcb_font_t fid, uint16_t name_len, const char *name)
{
	static xcb_void_cookie_t (*function)(xcb_connection_t *, xcb_font_t, uint16_t, const char *);

	if (!function && !(function = (xcb_void_cookie_t (*)(xcb_connection_t *, xcb_font_t, uint16_t, const char *))symbol("xcb_open_font")))
		{ xcb_void_cookie_t none = {0}; return none; }

	return function(c, fid, name_len, name);
}

xcb_void_cookie_t hxffmpeg_xcb_poly_rectangle(xcb_connection_t *c, xcb_drawable_t drawable, xcb_gcontext_t gc, uint32_t rectangles_len, const xcb_rectangle_t *rectangles)
{
	static xcb_void_cookie_t (*function)(xcb_connection_t *, xcb_drawable_t, xcb_gcontext_t, uint32_t, const xcb_rectangle_t *);

	if (!function && !(function = (xcb_void_cookie_t (*)(xcb_connection_t *, xcb_drawable_t, xcb_gcontext_t, uint32_t, const xcb_rectangle_t *))symbol("xcb_poly_rectangle")))
		{ xcb_void_cookie_t none = {0}; return none; }

	return function(c, drawable, gc, rectangles_len, rectangles);
}

xcb_query_pointer_cookie_t hxffmpeg_xcb_query_pointer(xcb_connection_t *c, xcb_window_t window)
{
	static xcb_query_pointer_cookie_t (*function)(xcb_connection_t *, xcb_window_t);

	if (!function && !(function = (xcb_query_pointer_cookie_t (*)(xcb_connection_t *, xcb_window_t))symbol("xcb_query_pointer")))
		{ xcb_query_pointer_cookie_t none = {0}; return none; }

	return function(c, window);
}

xcb_query_pointer_reply_t *hxffmpeg_xcb_query_pointer_reply(xcb_connection_t *c, xcb_query_pointer_cookie_t cookie, xcb_generic_error_t **e)
{
	static xcb_query_pointer_reply_t * (*function)(xcb_connection_t *, xcb_query_pointer_cookie_t, xcb_generic_error_t **);

	if (!function && !(function = (xcb_query_pointer_reply_t * (*)(xcb_connection_t *, xcb_query_pointer_cookie_t, xcb_generic_error_t **))symbol("xcb_query_pointer_reply")))
		return NULL;

	return function(c, cookie, e);
}

void hxffmpeg_xcb_screen_next(xcb_screen_iterator_t *i)
{
	static void (*function)(xcb_screen_iterator_t *);

	if (!function && !(function = (void (*)(xcb_screen_iterator_t *))symbol("xcb_screen_next")))
		return;

	function(i);
}

xcb_format_t *hxffmpeg_xcb_setup_pixmap_formats(const xcb_setup_t *R)
{
	static xcb_format_t * (*function)(const xcb_setup_t *);

	if (!function && !(function = (xcb_format_t * (*)(const xcb_setup_t *))symbol("xcb_setup_pixmap_formats")))
		return NULL;

	return function(R);
}

int hxffmpeg_xcb_setup_pixmap_formats_length(const xcb_setup_t *R)
{
	static int (*function)(const xcb_setup_t *);

	if (!function && !(function = (int (*)(const xcb_setup_t *))symbol("xcb_setup_pixmap_formats_length")))
		return -1;

	return function(R);
}

xcb_screen_iterator_t hxffmpeg_xcb_setup_roots_iterator(const xcb_setup_t *R)
{
	static xcb_screen_iterator_t (*function)(const xcb_setup_t *);

	if (!function && !(function = (xcb_screen_iterator_t (*)(const xcb_setup_t *))symbol("xcb_setup_roots_iterator")))
		{ xcb_screen_iterator_t none = {0}; return none; }

	return function(R);
}

xcb_void_cookie_t hxffmpeg_xcb_shape_rectangles(xcb_connection_t *c, xcb_shape_op_t operation, xcb_shape_kind_t destination_kind, uint8_t ordering, xcb_window_t destination_window, int16_t x_offset, int16_t y_offset, uint32_t rectangles_len, const xcb_rectangle_t *rectangles)
{
	static xcb_void_cookie_t (*function)(xcb_connection_t *, xcb_shape_op_t, xcb_shape_kind_t, uint8_t, xcb_window_t, int16_t, int16_t, uint32_t, const xcb_rectangle_t *);

	if (!function && !(function = (xcb_void_cookie_t (*)(xcb_connection_t *, xcb_shape_op_t, xcb_shape_kind_t, uint8_t, xcb_window_t, int16_t, int16_t, uint32_t, const xcb_rectangle_t *))symbol("xcb_shape_rectangles")))
		{ xcb_void_cookie_t none = {0}; return none; }

	return function(c, operation, destination_kind, ordering, destination_window, x_offset, y_offset, rectangles_len, rectangles);
}

xcb_void_cookie_t hxffmpeg_xcb_shm_attach(xcb_connection_t *c, xcb_shm_seg_t shmseg, uint32_t shmid, uint8_t read_only)
{
	static xcb_void_cookie_t (*function)(xcb_connection_t *, xcb_shm_seg_t, uint32_t, uint8_t);

	if (!function && !(function = (xcb_void_cookie_t (*)(xcb_connection_t *, xcb_shm_seg_t, uint32_t, uint8_t))symbol("xcb_shm_attach")))
		{ xcb_void_cookie_t none = {0}; return none; }

	return function(c, shmseg, shmid, read_only);
}

xcb_shm_get_image_cookie_t hxffmpeg_xcb_shm_get_image(xcb_connection_t *c, xcb_drawable_t drawable, int16_t x, int16_t y, uint16_t width, uint16_t height, uint32_t plane_mask, uint8_t format, xcb_shm_seg_t shmseg, uint32_t offset)
{
	static xcb_shm_get_image_cookie_t (*function)(xcb_connection_t *, xcb_drawable_t, int16_t, int16_t, uint16_t, uint16_t, uint32_t, uint8_t, xcb_shm_seg_t, uint32_t);

	if (!function && !(function = (xcb_shm_get_image_cookie_t (*)(xcb_connection_t *, xcb_drawable_t, int16_t, int16_t, uint16_t, uint16_t, uint32_t, uint8_t, xcb_shm_seg_t, uint32_t))symbol("xcb_shm_get_image")))
		{ xcb_shm_get_image_cookie_t none = {0}; return none; }

	return function(c, drawable, x, y, width, height, plane_mask, format, shmseg, offset);
}

xcb_shm_get_image_reply_t *hxffmpeg_xcb_shm_get_image_reply(xcb_connection_t *c, xcb_shm_get_image_cookie_t cookie, xcb_generic_error_t **e)
{
	static xcb_shm_get_image_reply_t * (*function)(xcb_connection_t *, xcb_shm_get_image_cookie_t, xcb_generic_error_t **);

	if (!function && !(function = (xcb_shm_get_image_reply_t * (*)(xcb_connection_t *, xcb_shm_get_image_cookie_t, xcb_generic_error_t **))symbol("xcb_shm_get_image_reply")))
		return NULL;

	return function(c, cookie, e);
}

xcb_shm_query_version_cookie_t hxffmpeg_xcb_shm_query_version(xcb_connection_t *c)
{
	static xcb_shm_query_version_cookie_t (*function)(xcb_connection_t *);

	if (!function && !(function = (xcb_shm_query_version_cookie_t (*)(xcb_connection_t *))symbol("xcb_shm_query_version")))
		{ xcb_shm_query_version_cookie_t none = {0}; return none; }

	return function(c);
}

xcb_shm_query_version_reply_t *hxffmpeg_xcb_shm_query_version_reply(xcb_connection_t *c, xcb_shm_query_version_cookie_t cookie, xcb_generic_error_t **e)
{
	static xcb_shm_query_version_reply_t * (*function)(xcb_connection_t *, xcb_shm_query_version_cookie_t, xcb_generic_error_t **);

	if (!function && !(function = (xcb_shm_query_version_reply_t * (*)(xcb_connection_t *, xcb_shm_query_version_cookie_t, xcb_generic_error_t **))symbol("xcb_shm_query_version_reply")))
		return NULL;

	return function(c, cookie, e);
}

xcb_translate_coordinates_cookie_t hxffmpeg_xcb_translate_coordinates(xcb_connection_t *c, xcb_window_t src_window, xcb_window_t dst_window, int16_t src_x, int16_t src_y)
{
	static xcb_translate_coordinates_cookie_t (*function)(xcb_connection_t *, xcb_window_t, xcb_window_t, int16_t, int16_t);

	if (!function && !(function = (xcb_translate_coordinates_cookie_t (*)(xcb_connection_t *, xcb_window_t, xcb_window_t, int16_t, int16_t))symbol("xcb_translate_coordinates")))
		{ xcb_translate_coordinates_cookie_t none = {0}; return none; }

	return function(c, src_window, dst_window, src_x, src_y);
}

xcb_translate_coordinates_reply_t *hxffmpeg_xcb_translate_coordinates_reply(xcb_connection_t *c, xcb_translate_coordinates_cookie_t cookie, xcb_generic_error_t **e)
{
	static xcb_translate_coordinates_reply_t * (*function)(xcb_connection_t *, xcb_translate_coordinates_cookie_t, xcb_generic_error_t **);

	if (!function && !(function = (xcb_translate_coordinates_reply_t * (*)(xcb_connection_t *, xcb_translate_coordinates_cookie_t, xcb_generic_error_t **))symbol("xcb_translate_coordinates_reply")))
		return NULL;

	return function(c, cookie, e);
}

xcb_void_cookie_t hxffmpeg_xcb_ungrab_pointer(xcb_connection_t *c, xcb_timestamp_t time)
{
	static xcb_void_cookie_t (*function)(xcb_connection_t *, xcb_timestamp_t);

	if (!function && !(function = (xcb_void_cookie_t (*)(xcb_connection_t *, xcb_timestamp_t))symbol("xcb_ungrab_pointer")))
		{ xcb_void_cookie_t none = {0}; return none; }

	return function(c, time);
}

xcb_void_cookie_t hxffmpeg_xcb_ungrab_server(xcb_connection_t *c)
{
	static xcb_void_cookie_t (*function)(xcb_connection_t *);

	if (!function && !(function = (xcb_void_cookie_t (*)(xcb_connection_t *))symbol("xcb_ungrab_server")))
		{ xcb_void_cookie_t none = {0}; return none; }

	return function(c);
}

xcb_generic_event_t *hxffmpeg_xcb_wait_for_event(xcb_connection_t *c)
{
	static xcb_generic_event_t * (*function)(xcb_connection_t *);

	if (!function && !(function = (xcb_generic_event_t * (*)(xcb_connection_t *))symbol("xcb_wait_for_event")))
		return NULL;

	return function(c);
}

xcb_xfixes_get_cursor_image_cookie_t hxffmpeg_xcb_xfixes_get_cursor_image(xcb_connection_t *c)
{
	static xcb_xfixes_get_cursor_image_cookie_t (*function)(xcb_connection_t *);

	if (!function && !(function = (xcb_xfixes_get_cursor_image_cookie_t (*)(xcb_connection_t *))symbol("xcb_xfixes_get_cursor_image")))
		{ xcb_xfixes_get_cursor_image_cookie_t none = {0}; return none; }

	return function(c);
}

uint32_t *hxffmpeg_xcb_xfixes_get_cursor_image_cursor_image(const xcb_xfixes_get_cursor_image_reply_t *R)
{
	static uint32_t * (*function)(const xcb_xfixes_get_cursor_image_reply_t *);

	if (!function && !(function = (uint32_t * (*)(const xcb_xfixes_get_cursor_image_reply_t *))symbol("xcb_xfixes_get_cursor_image_cursor_image")))
		return NULL;

	return function(R);
}

xcb_xfixes_get_cursor_image_reply_t *hxffmpeg_xcb_xfixes_get_cursor_image_reply(xcb_connection_t *c, xcb_xfixes_get_cursor_image_cookie_t cookie, xcb_generic_error_t **e)
{
	static xcb_xfixes_get_cursor_image_reply_t * (*function)(xcb_connection_t *, xcb_xfixes_get_cursor_image_cookie_t, xcb_generic_error_t **);

	if (!function && !(function = (xcb_xfixes_get_cursor_image_reply_t * (*)(xcb_connection_t *, xcb_xfixes_get_cursor_image_cookie_t, xcb_generic_error_t **))symbol("xcb_xfixes_get_cursor_image_reply")))
		return NULL;

	return function(c, cookie, e);
}

xcb_xfixes_query_version_cookie_t hxffmpeg_xcb_xfixes_query_version(xcb_connection_t *c, uint32_t client_major_version, uint32_t client_minor_version)
{
	static xcb_xfixes_query_version_cookie_t (*function)(xcb_connection_t *, uint32_t, uint32_t);

	if (!function && !(function = (xcb_xfixes_query_version_cookie_t (*)(xcb_connection_t *, uint32_t, uint32_t))symbol("xcb_xfixes_query_version")))
		{ xcb_xfixes_query_version_cookie_t none = {0}; return none; }

	return function(c, client_major_version, client_minor_version);
}

xcb_xfixes_query_version_reply_t *hxffmpeg_xcb_xfixes_query_version_reply(xcb_connection_t *c, xcb_xfixes_query_version_cookie_t cookie, xcb_generic_error_t **e)
{
	static xcb_xfixes_query_version_reply_t * (*function)(xcb_connection_t *, xcb_xfixes_query_version_cookie_t, xcb_generic_error_t **);

	if (!function && !(function = (xcb_xfixes_query_version_reply_t * (*)(xcb_connection_t *, xcb_xfixes_query_version_cookie_t, xcb_generic_error_t **))symbol("xcb_xfixes_query_version_reply")))
		return NULL;

	return function(c, cookie, e);
}
