#!/bin/sh
# Run the reference MM7 SNES ROM headlessly: snes.sh [mdrun options]
D="$(cd "$(dirname "$0")" && pwd)"
B="$D/bin"; [ "$(uname -s)" = Linux ] && B="$D/bin-linux"
exec "$B/mdrun" "$B/snes9x_libretro.dylib" "$D/../../MM7-Disasm/MM7/AsarScripts/MM7.sfc" "$@"
