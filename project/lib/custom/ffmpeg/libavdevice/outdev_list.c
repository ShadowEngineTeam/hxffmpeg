#include "config_components.h"

static const FFOutputFormat * const outdev_list[] = {
#if CONFIG_ALSA_OUTDEV
    &ff_alsa_muxer,
#endif
#if CONFIG_AUDIOTOOLBOX_OUTDEV
    &ff_audiotoolbox_muxer,
#endif
#if CONFIG_FBDEV_OUTDEV
    &ff_fbdev_muxer,
#endif
#if CONFIG_OSS_OUTDEV
    &ff_oss_muxer,
#endif
#if CONFIG_PULSE_OUTDEV
    &ff_pulse_muxer,
#endif
#if CONFIG_V4L2_OUTDEV
    &ff_v4l2_muxer,
#endif
    NULL };
