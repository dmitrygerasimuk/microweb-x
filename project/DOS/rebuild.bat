set PATH=c:\watcom19\binnt;%PATH%
set INCLUDE=c:\watcom19\h
set WATCOM=c:\watcom19
set EDPATH=c:\watcom19\eddat
set WIPFC=c:\watcom19\wipfc
set LIBDOS=c:\watcom19\lib286\dos;c:\watcom19\lib286
call buildinfo.bat
wmake.exe clean
wmake.exe
rem wmake -f hp95lx.mak clean
rem wmake -f hp95lx.mak
