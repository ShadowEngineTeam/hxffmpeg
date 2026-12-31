/* Snappy under names of their own, so that they link next to other copies. Generated from the objects' symbols. */
#ifndef HXFFMPEG_SNAPPY_RENAME_H
#define HXFFMPEG_SNAPPY_RENAME_H
#ifdef __cplusplus
/* FFmpeg, which is C, calls the hxffmpeg_snappy_compress of hxffmpeg_snappy_simd.cc */
#define snappy_compress hxffmpeg_snappy_compress_base
#else
#define snappy_compress hxffmpeg_snappy_compress
#endif
#define snappy_compress_with_level hxffmpeg_snappy_compress_with_level
#define snappy_max_compressed_length hxffmpeg_snappy_max_compressed_length
#define snappy_uncompress hxffmpeg_snappy_uncompress
#define snappy_uncompressed_length hxffmpeg_snappy_uncompressed_length
#define snappy_validate_compressed_buffer hxffmpeg_snappy_validate_compressed_buffer
#ifdef __cplusplus
#define snappy hxffmpeg_snappy
#endif
#endif
