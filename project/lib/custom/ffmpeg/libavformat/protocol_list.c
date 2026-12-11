static const URLProtocol * const url_protocols[] = {
#if !defined(__EMSCRIPTEN__) /* protocols.c does not include config.h */
    &ff_file_protocol,
    &ff_http_protocol,
    &ff_httpproxy_protocol,
    &ff_https_protocol,
    &ff_tcp_protocol,
    &ff_tls_protocol,
#endif
#if defined(HXFFMPEG_ENCODE) && !defined(__EMSCRIPTEN__)
    &ff_libsrt_protocol,
    &ff_librist_protocol,
#endif
    NULL };
