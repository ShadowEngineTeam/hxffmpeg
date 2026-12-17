#include "config.h"
#include "config_components.h"
#include "hxffmpeg_components.h"

static const URLProtocol * const url_protocols[] = {
#if !defined(__EMSCRIPTEN__) /* protocols.c does not include config.h */
    &ff_file_protocol,
    &ff_http_protocol,
    &ff_httpproxy_protocol,
    &ff_https_protocol,
    &ff_tcp_protocol,
    &ff_tls_protocol,
#endif
#if !defined(__EMSCRIPTEN__) && HXFFMPEG_WITH(1, 0, 0, HXFFMPEG_BLURAY)
    &ff_bluray_protocol,
#endif
#if defined(HXFFMPEG_ENCODE) && !defined(__EMSCRIPTEN__)
    &ff_libsrt_protocol,
    &ff_librist_protocol,
#endif
#if CONFIG_LIBAMQP_PROTOCOL
    &ff_libamqp_protocol,
#endif
#if !defined(__EMSCRIPTEN__) && HXFFMPEG_WITH(1, 0, 1, 0)
#if CONFIG_ANDROID_CONTENT_PROTOCOL
    &ff_android_content_protocol,
#endif
#if CONFIG_ASYNC_PROTOCOL
    &ff_async_protocol,
#endif
#if CONFIG_CACHE_PROTOCOL
    &ff_cache_protocol,
#endif
#if CONFIG_CONCAT_PROTOCOL
    &ff_concat_protocol,
#endif
#if CONFIG_CONCATF_PROTOCOL
    &ff_concatf_protocol,
#endif
#if CONFIG_CRYPTO_PROTOCOL
    &ff_crypto_protocol,
#endif
#if CONFIG_DATA_PROTOCOL
    &ff_data_protocol,
#endif
#if CONFIG_FD_PROTOCOL
    &ff_fd_protocol,
#endif
#if CONFIG_FFRTMPCRYPT_PROTOCOL
    &ff_ffrtmpcrypt_protocol,
#endif
#if CONFIG_FFRTMPHTTP_PROTOCOL
    &ff_ffrtmphttp_protocol,
#endif
#if CONFIG_FTP_PROTOCOL
    &ff_ftp_protocol,
#endif
#if CONFIG_GOPHER_PROTOCOL
    &ff_gopher_protocol,
#endif
#if CONFIG_GOPHERS_PROTOCOL
    &ff_gophers_protocol,
#endif
#if CONFIG_ICECAST_PROTOCOL
    &ff_icecast_protocol,
#endif
#if CONFIG_MMSH_PROTOCOL
    &ff_mmsh_protocol,
#endif
#if CONFIG_MMST_PROTOCOL
    &ff_mmst_protocol,
#endif
#if CONFIG_MD5_PROTOCOL
    &ff_md5_protocol,
#endif
#if CONFIG_PIPE_PROTOCOL
    &ff_pipe_protocol,
#endif
#if CONFIG_PROMPEG_PROTOCOL
    &ff_prompeg_protocol,
#endif
#if CONFIG_RTMP_PROTOCOL
    &ff_rtmp_protocol,
#endif
#if CONFIG_RTMPE_PROTOCOL
    &ff_rtmpe_protocol,
#endif
#if CONFIG_RTMPS_PROTOCOL
    &ff_rtmps_protocol,
#endif
#if CONFIG_RTMPT_PROTOCOL
    &ff_rtmpt_protocol,
#endif
#if CONFIG_RTMPTE_PROTOCOL
    &ff_rtmpte_protocol,
#endif
#if CONFIG_RTMPTS_PROTOCOL
    &ff_rtmpts_protocol,
#endif
#if CONFIG_RTP_PROTOCOL
    &ff_rtp_protocol,
#endif
#if CONFIG_SHARED_PROTOCOL
    &ff_shared_protocol,
#endif
#if CONFIG_SRTP_PROTOCOL
    &ff_srtp_protocol,
#endif
#if CONFIG_DTLS_PROTOCOL
    &ff_dtls_protocol,
#endif
#if CONFIG_SUBFILE_PROTOCOL
    &ff_subfile_protocol,
#endif
#if CONFIG_TEE_PROTOCOL
    &ff_tee_protocol,
#endif
#if CONFIG_UDP_PROTOCOL
    &ff_udp_protocol,
#endif
#if CONFIG_UDPLITE_PROTOCOL
    &ff_udplite_protocol,
#endif
#if CONFIG_UNIX_PROTOCOL
    &ff_unix_protocol,
#endif
#if CONFIG_IPFS_GATEWAY_PROTOCOL
    &ff_ipfs_gateway_protocol,
#endif
#if CONFIG_IPNS_GATEWAY_PROTOCOL
    &ff_ipns_gateway_protocol,
#endif
#if CONFIG_WINDOWS_HANDLE_PROTOCOL
    &ff_windows_handle_protocol,
#endif
#endif
    NULL };
