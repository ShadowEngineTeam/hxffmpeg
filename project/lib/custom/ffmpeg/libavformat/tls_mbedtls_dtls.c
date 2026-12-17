/* hxffmpeg: Apple's TLS is SecureTransport, which has no DTLS, so mbedTLS gives the dtls protocol and WHIP's
   keys there; its tls protocol is renamed out of SecureTransport's way and goes unused */
#define ff_tls_protocol hxffmpeg_mbedtls_tls_protocol
#include "libavformat/tls_mbedtls.c"
