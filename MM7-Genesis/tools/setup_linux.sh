#!/bin/sh
# Build the Linux versions of the tools in tools/bin (which are macOS arm64 builds)
# into tools/bin-linux, with the same file names, so build.sh and the test scripts
# work unchanged on Linux.
#
#   tools/setup_linux.sh [workdir]     (default workdir: ../../toolchain)
#
# Sources: upstream at the commits the macOS builds were made from, plus the
# project's patches in tools/patches (RAM watch / PC history / profiling in GPGX,
# MM7_COVERAGE in Snes9x). Needs git, gcc, g++, make, cmake, zlib headers.
set -e
P="$(cd "$(dirname "$0")/.." && pwd)"
W="${1:-$P/../../toolchain}"
OUT="$P/tools/bin-linux"
GPGX_REV=9672f32      # libretro/Genesis-Plus-GX, 2026-11-09
SNES_REV=1bcc369      # snes9xgit/snes9x, 2026-09-24
CA_REV=14d3121        # Clownacy/clownassembler, 2026-11-06
J=$(nproc 2>/dev/null || echo 4)
mkdir -p "$W" "$OUT"
cd "$W"

fetch() { # dir url rev
	[ -d "$1/.git" ] || git clone -q "$2" "$1"
	(cd "$1" && git fetch -q origin "$3" 2>/dev/null || true; git checkout -q -f "$3")
}

fetch gpgx https://github.com/libretro/Genesis-Plus-GX $GPGX_REV
cp "$P/tools/patches/gpgx/core/m68k/m68kcpu.c" gpgx/core/m68k/
cp "$P/tools/patches/gpgx/libretro/libretro.c" gpgx/libretro/
(cd gpgx && make -s -f Makefile.libretro -j$J)
cp gpgx/genesis_plus_gx_libretro.so "$OUT/genesis_plus_gx_libretro.dylib"

fetch snes9x https://github.com/snes9xgit/snes9x $SNES_REV
cp "$P/tools/patches/snes9x/libretro/libretro.cpp" snes9x/libretro/
cp "$P/tools/patches/snes9x/cpuexec.cpp" snes9x/
cp "$P/tools/patches/snes9x/cpuaddr.h" snes9x/       # MM7_IDXLOG audit hook (tools/audit_idx.py)
touch snes9x/cpuops.cpp snes9x/cpuexec.cpp           # the libretro Makefile does not track headers
(cd snes9x/libretro && make -s -j$J)
cp snes9x/libretro/snes9x_libretro.so "$OUT/snes9x_libretro.dylib"

fetch clownassembler https://github.com/Clownacy/clownassembler $CA_REV
(cd clownassembler && git submodule update -q --init --depth 1 source/clowncommon source/hash/clownmd5 &&
	cmake -S . -B build -DCMAKE_BUILD_TYPE=Release >/dev/null && cmake --build build -j$J >/dev/null)
cp clownassembler/build/clownassembler_asm68k "$OUT/"

# mdrun includes "src/gpgx/libretro/libretro-common/include/libretro.h"
mkdir -p inc/src && ln -sfn "$W/gpgx" inc/src/gpgx
gcc -O2 -o "$OUT/mdrun" "$P/tools/mdrun.c" -I"$W/inc" -ldl -lz -lm
ls -l "$OUT"
