@echo off

rem --- version руками ---
set APP_VERSION=0.1.0

rem --- git branch ---
for /f "delims=" %%i in ('git rev-parse --abbrev-ref HEAD 2^>nul') do set GIT_BRANCH=%%i

rem --- git commit short hash ---
git rev-parse --short=10 HEAD > git_commit.tmp 2>nul
for /f "usebackq delims=" %%i in ("git_commit.tmp") do set GIT_COMMIT=%%i
del git_commit.tmp

rem --- commit date ---
for /f "delims=" %%i in ('git show -s --format^=%%ci HEAD 2^>nul') do set GIT_COMMIT_DATE=%%i

rem --- dirty flag ---
git diff --quiet 2>nul
if errorlevel 1 (
    set GIT_DIRTY=1
) else (
    git diff --cached --quiet 2>nul
    if errorlevel 1 (
        set GIT_DIRTY=1
    ) else (
        set GIT_DIRTY=0
    )
)

rem --- fallback, если git недоступен ---
if "%GIT_BRANCH%"=="" set GIT_BRANCH=unknown
if "%GIT_COMMIT%"=="" set GIT_COMMIT=unknown
if "%GIT_COMMIT_DATE%"=="" set GIT_COMMIT_DATE=unknown
if "%GIT_DIRTY%"=="" set GIT_DIRTY=1


rem --- generate header ---
echo /* Auto-generated. Do not edit. */ > ../../src/BuildInfo.h
echo #ifndef BUILD_INFO_H >> ../../src/BuildInfo.h
echo #define BUILD_INFO_H >> ../../src/BuildInfo.h
echo. >> ../../src/BuildInfo.h
echo #define APP_VERSION "%APP_VERSION%" >> ../../src/BuildInfo.h
echo #define GIT_BRANCH "%GIT_BRANCH%" >> ../../src/BuildInfo.h
echo #define GIT_COMMIT "%GIT_COMMIT%" >> ../../src/BuildInfo.h
echo #define GIT_COMMIT_DATE "%GIT_COMMIT_DATE%" >> ../../src/BuildInfo.h
echo #define GIT_DIRTY %GIT_DIRTY% >> ../../src/BuildInfo.h
echo. >> ../../src/BuildInfo.h
echo #endif >> ../../src/BuildInfo.h