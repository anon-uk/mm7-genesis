#!/bin/sh
# Run the reference MM7 SNES ROM headlessly: snes.sh [mdrun options]
D="$(cd "$(dirname "$0")" && pwd)"
exec "$D/bin/mdrun" "$D/bin/snes9x_libretro.dylib" "$D/../../MM7-Disasm/MM7/AsarScripts/MM7.sfc" "$@"
