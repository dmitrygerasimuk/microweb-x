set PATH=c:\watcom19\binnt;%PATH%
set INCLUDE=c:\watcom19\h
set WATCOM=c:\watcom19
set EDPATH=c:\watcom19\eddat
set WIPFC=c:\watcom19\wipfc
set LIBDOS=c:\watcom19\lib286\dos;c:\watcom19\lib286
wmake.exe -f hp95lx.mak -a
del *.obj
