@echo off
if not "%OS%"=="Windows_NT" goto plain
setlocal
set PATH=c:\watcom19\binnt;%PATH%
set INCLUDE=c:\watcom19\h
set WATCOM=c:\watcom19
set EDPATH=c:\watcom19\eddat
set WIPFC=c:\watcom19\wipfc
set LIBDOS=c:\watcom19\lib286\dos;c:\watcom19\lib286
where python >nul 2>nul
if errorlevel 1 goto plain
python gitinfo.py > ..\..\src\gitinfo.h
if errorlevel 1 exit /b 1
wmake.exe %1 gitinfo=-DMW_GIT_INFO MicroWeb.exe
exit /b %errorlevel%
:plain
wmake.exe %1 MicroWeb.exe
