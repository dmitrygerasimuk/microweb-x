#!/usr/bin/env bash
# macOS: install Open Watcom 1.9 in the Wine prefix under C:\WATCOM19.
# Run "bash project/DOS/build-wine.sh rebuild" from a Git checkout.
set -euo pipefail

cd "$(dirname "$0")"
export WINEPREFIX="${WINEPREFIX:-$HOME/.wine-watcom}"
export WINEDEBUG="${WINEDEBUG:--all}"
export WATCOM='C:\WATCOM19'
export WINEPATH="$WATCOM\BINNT"
export INCLUDE="$WATCOM\H"
export EDPATH="$WATCOM\EDDAT"
export WIPFC="$WATCOM\WIPFC"
export LIBDOS="$WATCOM\LIB286\DOS;$WATCOM\LIB286"

case "${1:-build}" in
    build)   set -- MicroWeb.exe ;;
    rebuild) set -- -a MicroWeb.exe ;;
    clean)   set -- clean ;;
    disasm)  set -- disasm ;;
    *) echo "Usage: $0 [build|rebuild|clean|disasm]" >&2; exit 2 ;;
esac
command -v wine >/dev/null || { echo "Wine not found" >&2; exit 1; }
[[ -f "$WINEPREFIX/drive_c/WATCOM19/binnt/wmake.exe" ]] || {
    echo "Missing Open Watcom 1.9 in $WINEPREFIX/drive_c/WATCOM19" >&2
    exit 1
}

if [[ $1 != clean ]] && command -v python3 >/dev/null; then
    python3 gitinfo.py > ../../src/gitinfo.h
    set -- "$@" gitinfo=-DMW_GIT_INFO
fi

wine "$WINEPATH\WMAKE.EXE" -f Makefile "$@"
if [[ $1 == MicroWeb.exe || $1 == -a ]]; then
    file MicroWeb.exe
    if [[ -n ${MW_OUTPUT_DIR:-} ]]; then
        cp -f MicroWeb.exe "$MW_OUTPUT_DIR/"
    fi
fi
