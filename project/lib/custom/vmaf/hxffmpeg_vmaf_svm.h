/* libsvm's own global swap is ambiguous with libc++'s inside std::vector; the standard headers come first, then its swap gets a name of its own */
#ifndef HXFFMPEG_VMAF_SVM_H
#define HXFFMPEG_VMAF_SVM_H
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <ctype.h>
#include <float.h>
#include <string.h>
#include <stdarg.h>
#include <limits.h>
#include <locale.h>
#include <thread>
#include <fstream>
#include <sstream>
#include <vector>
#define swap hxffmpeg_svm_swap
#endif
