#!/bin/sh
# fm_parity.sh [FRAMES]: Freeze Man stage parity (port vs the SNES original), same inputs on both.
# Boots, starts a new game, forces the stage number ($0B73) to 1 (Freeze Man) and holds health full
# ($0C2E) on both sides, then plays build/run/in_fm_play.txt (game-tick timed, SNES buttons) from the
# moment the stage starts. Extend in_fm_play.txt to cover more of the stage.
# Prints SNES frames with no exact match and the most common differing addresses (HIST).
# Expect: ~6 isolated unmatched frames in the stage load, then "no divergence".
cd "$(dirname "$0")/.."
HIST=1 OC=400 TRIGGER=DF:6,AD:F PLAY=build/run/in_fm_play.txt TICKS=D1 \
  POKES="0-99999:B73:01,0-99999:C2E:1C" python3 tools/syncdiff.py "${1:-3000}" build/run/in_fm_boot.txt
