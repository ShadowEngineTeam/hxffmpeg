#include "hxffmpeg.h"

#include <libavcodec/avcodec.h>
#include <libavformat/avformat.h>
#include <libavutil/avutil.h>

const char *hxffmpeg_version(void)
{
	return av_version_info();
}

const char *hxffmpeg_configuration(void)
{
	return avformat_configuration();
}
