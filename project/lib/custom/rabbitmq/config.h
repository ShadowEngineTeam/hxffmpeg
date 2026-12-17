/* hxffmpeg: what CMake writes into rabbitmq-c's config.h */
#ifndef CONFIG_H
#define CONFIG_H
#ifdef _WIN32
#define HAVE_SELECT
#define AMQ_PLATFORM "Windows"
#else
#define HAVE_POLL
#if defined(__APPLE__)
#define AMQ_PLATFORM "Darwin"
#elif defined(__ANDROID__)
#define AMQ_PLATFORM "Android"
#else
#define AMQ_PLATFORM "Linux"
#endif
#endif
#endif
