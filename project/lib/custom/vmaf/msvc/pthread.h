/* hxffmpeg: the pthread calls libvmaf makes, on Windows' own threads, for MSVC */
#ifndef HXFFMPEG_VMAF_PTHREAD_H
#define HXFFMPEG_VMAF_PTHREAD_H

#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <process.h>
#include <stdlib.h>
#include <errno.h>

typedef HANDLE pthread_t;
typedef SRWLOCK pthread_mutex_t;
typedef CONDITION_VARIABLE pthread_cond_t;

typedef struct
{
	void *(*fn)(void *);
	void *arg;
} hxffmpeg_vmaf_thread_start;

static unsigned __stdcall hxffmpeg_vmaf_thread_main(void *p)
{
	hxffmpeg_vmaf_thread_start start = *(hxffmpeg_vmaf_thread_start *)p;
	free(p);
	start.fn(start.arg);
	return 0;
}

static __inline int pthread_create(pthread_t *thread, const void *attr, void *(*fn)(void *), void *arg)
{
	hxffmpeg_vmaf_thread_start *start = (hxffmpeg_vmaf_thread_start *)malloc(sizeof(*start));
	(void)attr;
	if (!start)
		return ENOMEM;
	start->fn = fn;
	start->arg = arg;
	*thread = (HANDLE)_beginthreadex(NULL, 0, hxffmpeg_vmaf_thread_main, start, 0, NULL);
	if (!*thread)
	{
		free(start);
		return EAGAIN;
	}
	return 0;
}

static __inline int pthread_detach(pthread_t thread)
{
	CloseHandle(thread);
	return 0;
}

static __inline int pthread_join(pthread_t thread, void **ret)
{
	(void)ret;
	WaitForSingleObject(thread, INFINITE);
	CloseHandle(thread);
	return 0;
}

static __inline int pthread_mutex_init(pthread_mutex_t *m, const void *attr) { (void)attr; InitializeSRWLock(m); return 0; }
static __inline int pthread_mutex_destroy(pthread_mutex_t *m) { (void)m; return 0; }
static __inline int pthread_mutex_lock(pthread_mutex_t *m) { AcquireSRWLockExclusive(m); return 0; }
static __inline int pthread_mutex_unlock(pthread_mutex_t *m) { ReleaseSRWLockExclusive(m); return 0; }

static __inline int pthread_cond_init(pthread_cond_t *c, const void *attr) { (void)attr; InitializeConditionVariable(c); return 0; }
static __inline int pthread_cond_destroy(pthread_cond_t *c) { (void)c; return 0; }
static __inline int pthread_cond_signal(pthread_cond_t *c) { WakeConditionVariable(c); return 0; }
static __inline int pthread_cond_broadcast(pthread_cond_t *c) { WakeAllConditionVariable(c); return 0; }
static __inline int pthread_cond_wait(pthread_cond_t *c, pthread_mutex_t *m) { SleepConditionVariableSRW(c, m, INFINITE, 0); return 0; }

#endif
