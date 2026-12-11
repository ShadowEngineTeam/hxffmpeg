#ifndef HXFFMPEG_COMPONENTS_H
#define HXFFMPEG_COMPONENTS_H

/* Whether a component is listed: in hxvlc's set, the minimal set or the default video set, or added by its feature */
#define HXFFMPEG_WITH(hxvlc, minimal, video, feature) \
	((feature) || (HXFFMPEG_HXVLC ? (hxvlc) : HXFFMPEG_MINIMAL ? (minimal) : (video)))

#endif
