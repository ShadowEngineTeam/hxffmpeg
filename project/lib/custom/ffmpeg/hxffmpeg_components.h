#ifndef HXFFMPEG_COMPONENTS_H
#define HXFFMPEG_COMPONENTS_H

#ifndef HXFFMPEG_HXVLC
#define HXFFMPEG_HXVLC 0
#endif
#ifndef HXFFMPEG_MINIMAL
#define HXFFMPEG_MINIMAL 0
#endif

/* Whether a component is listed: in hxvlc's set, the minimal set or the default video set, or added by its feature.
   No ?: here, MSVC's #if rejects it */
#define HXFFMPEG_WITH(hxvlc, minimal, video, feature) \
	((feature) || (HXFFMPEG_HXVLC && (hxvlc)) || (!HXFFMPEG_HXVLC && HXFFMPEG_MINIMAL && (minimal)) || (!HXFFMPEG_HXVLC && !HXFFMPEG_MINIMAL && (video)))

#endif
