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

if [[ $1 != clean ]]; then
    header=../../src/BuildInfo.h
    version=$(sed -n 's/^set APP_VERSION=//p' buildinfo.bat | tr -d '\r')
    [[ -n $version ]] || { echo "Missing APP_VERSION in buildinfo.bat" >&2; exit 1; }
    branch=$(git rev-parse --abbrev-ref HEAD)
    commit=$(git rev-parse --short=10 HEAD)
    date=$(git show -s --format=%ci HEAD)
    dirty=0
    git diff --quiet HEAD -- ../.. || dirty=1
    tmp=$(mktemp "$header.XXXXXX")
    trap 'rm -f "$tmp"' EXIT
    cat > "$tmp" <<HEADER
/* Auto-generated. Do not edit. */
#ifndef BUILD_INFO_H
#define BUILD_INFO_H
#define APP_VERSION "$version"
#define GIT_BRANCH "${branch//\"/\\\"}"
#define GIT_COMMIT "$commit"
#define GIT_COMMIT_DATE "$date"
#define GIT_DIRTY $dirty
#endif
HEADER
    if ! cmp -s "$tmp" "$header"; then
        mv "$tmp" "$header"
        # The DOS Makefile has no header dependencies.
        rm -f MicroWeb.obj
    fi
fi

wine "$WINEPATH\WMAKE.EXE" -f Makefile "$@"
if [[ $1 == MicroWeb.exe || $1 == -a ]]; then
    file MicroWeb.exe
    if [[ -n ${MW_OUTPUT_DIR:-} ]]; then
        cp -f MicroWeb.exe "$MW_OUTPUT_DIR/"
    fi
fi
