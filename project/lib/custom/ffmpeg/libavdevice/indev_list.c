#include "config_components.h"

static const FFInputFormat * const indev_list[] = {
#if CONFIG_ALSA_INDEV
    &ff_alsa_demuxer,
#endif
#if CONFIG_ANDROID_CAMERA_INDEV
    &ff_android_camera_demuxer,
#endif
#if CONFIG_AVFOUNDATION_INDEV
    &ff_avfoundation_demuxer,
#endif
#if CONFIG_DSHOW_INDEV
    &ff_dshow_demuxer,
#endif
#if CONFIG_FBDEV_INDEV
    &ff_fbdev_demuxer,
#endif
#if CONFIG_GDIGRAB_INDEV
    &ff_gdigrab_demuxer,
#endif
#if CONFIG_LAVFI_INDEV
    &ff_lavfi_demuxer,
#endif
#if CONFIG_JACK_INDEV
    &ff_jack_demuxer,
#endif
#if CONFIG_KMSGRAB_INDEV
    &ff_kmsgrab_demuxer,
#endif
#if CONFIG_OSS_INDEV
    &ff_oss_demuxer,
#endif
#if CONFIG_PULSE_INDEV
    &ff_pulse_demuxer,
#endif
#if CONFIG_V4L2_INDEV
    &ff_v4l2_demuxer,
#endif
#if CONFIG_VFWCAP_INDEV
    &ff_vfwcap_demuxer,
#endif
#if CONFIG_XCBGRAB_INDEV
    &ff_xcbgrab_demuxer,
#endif
    NULL };
