#pragma once

#ifdef _WIN32
// 64-bit file offsets under MSVC's names
#define fseeko _fseeki64
#define ftello _ftelli64
#ifndef WIN32_LEAN_AND_MEAN
#define WIN32_LEAN_AND_MEAN
#endif
#ifndef NOMINMAX
#define NOMINMAX
#endif
#include <windows.h>
#include <process.h>
#include <errno.h>

/* The few pthread calls the player makes, on Windows' own locks, condition variables and threads */
typedef SRWLOCK hxffmpeg_mutex;
typedef CONDITION_VARIABLE hxffmpeg_cond;
typedef INIT_ONCE hxffmpeg_once_flag;
typedef HANDLE hxffmpeg_thread;

struct HxFFmpegThreadStart
{
	void *(*start)(void *);
	void *arg;
};

static unsigned __stdcall hxffmpeg_thread_main(void *opaque)
{
	const HxFFmpegThreadStart start = *(HxFFmpegThreadStart *)opaque;
	free(opaque);
	start.start(start.arg);
	return 0;
}

static int hxffmpeg_thread_create(hxffmpeg_thread *thread, const void *attributes, void *(*start)(void *), void *arg)
{
	(void)attributes;
	HxFFmpegThreadStart *data = (HxFFmpegThreadStart *)malloc(sizeof(HxFFmpegThreadStart));
	if (!data)
		return ENOMEM;
	data->start = start;
	data->arg = arg;
	*thread = (HANDLE)_beginthreadex(NULL, 0, hxffmpeg_thread_main, data, 0, NULL);
	if (!*thread)
	{
		free(data);
		return EAGAIN;
	}
	return 0;
}

static int hxffmpeg_thread_join(hxffmpeg_thread thread, void **result)
{
	(void)result;
	WaitForSingleObject(thread, INFINITE);
	CloseHandle(thread);
	return 0;
}

static int hxffmpeg_mutex_init(hxffmpeg_mutex *mutex, const void *attributes)
{
	(void)attributes;
	InitializeSRWLock(mutex);
	return 0;
}

static int hxffmpeg_mutex_destroy(hxffmpeg_mutex *mutex)
{
	(void)mutex;
	return 0;
}

static int hxffmpeg_mutex_lock(hxffmpeg_mutex *mutex)
{
	AcquireSRWLockExclusive(mutex);
	return 0;
}

static int hxffmpeg_mutex_unlock(hxffmpeg_mutex *mutex)
{
	ReleaseSRWLockExclusive(mutex);
	return 0;
}

static int hxffmpeg_cond_init(hxffmpeg_cond *cond, const void *attributes)
{
	(void)attributes;
	InitializeConditionVariable(cond);
	return 0;
}

static int hxffmpeg_cond_destroy(hxffmpeg_cond *cond)
{
	(void)cond;
	return 0;
}

static int hxffmpeg_cond_broadcast(hxffmpeg_cond *cond)
{
	WakeAllConditionVariable(cond);
	return 0;
}

static BOOL CALLBACK hxffmpeg_once_main(PINIT_ONCE once, PVOID routine, PVOID *context)
{
	(void)once;
	(void)context;
	((void (*)(void))routine)();
	return TRUE;
}

static int hxffmpeg_once(hxffmpeg_once_flag *once, void (*routine)(void))
{
	InitOnceExecuteOnce(once, hxffmpeg_once_main, (PVOID)routine, NULL);
	return 0;
}

#define pthread_mutex_t hxffmpeg_mutex
#define pthread_cond_t hxffmpeg_cond
#define pthread_once_t hxffmpeg_once_flag
#define pthread_t hxffmpeg_thread
#define PTHREAD_ONCE_INIT INIT_ONCE_STATIC_INIT
#define pthread_create hxffmpeg_thread_create
#define pthread_join hxffmpeg_thread_join
#define pthread_mutex_init hxffmpeg_mutex_init
#define pthread_mutex_destroy hxffmpeg_mutex_destroy
#define pthread_mutex_lock hxffmpeg_mutex_lock
#define pthread_mutex_unlock hxffmpeg_mutex_unlock
#define pthread_cond_init hxffmpeg_cond_init
#define pthread_cond_destroy hxffmpeg_cond_destroy
#define pthread_cond_broadcast hxffmpeg_cond_broadcast
#define pthread_once hxffmpeg_once
#else
#include <pthread.h>
#include <time.h>
#endif
