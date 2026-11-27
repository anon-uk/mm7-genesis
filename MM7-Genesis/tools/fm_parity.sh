#!/bin/sh
# fm_parity.sh [FRAMES [PLAY_SCRIPT]]: Freeze Man stage parity (port vs the SNES original), same inputs on both.
# Boots, starts a new game, forces the stage number ($0B73) to 1 (Freeze Man) and holds health full
# ($0C2E) on both sides, then plays a game-tick timed script (SNES buttons) from the moment the stage starts.
#   build/run/in_fm_play_pass.txt       start, walk, jump, shoot, climb the first ladder (2,158 frames)  -> no divergence
#   build/run/in_fm_play_ladder_up.txt  same, then walk left, jump and climb the ladder that scrolls the
#                                       screen up (default)                                              -> DIVERGES at frame ~2079 (open bug)
# Prints SNES frames with no exact match and the most common differing addresses (HIST).
# Expect ~6 isolated unmatched frames in the stage load. Options: SHOW=a-b FROM=n (see syncdiff.py).
cd "$(dirname "$0")/.."
HIST=1 OC=400 TRIGGER=DF:6,AD:F PLAY="${2:-build/run/in_fm_play_ladder_up.txt}" TICKS=D1 \
  POKES="0-99999:B73:01,0-99999:C2E:1C" python3 tools/syncdiff.py "${1:-3000}" build/run/in_fm_boot.txt
