#pragma once

#define APP_VERSION "0.2.10"

#ifdef MW_GIT_INFO
#include "gitinfo.h"
#endif

#ifndef GIT_COMMIT
#define GIT_BRANCH "unknown"
#define GIT_COMMIT "unknown"
#define GIT_COMMIT_DATE "unknown"
#define GIT_DIRTY -1
#endif
