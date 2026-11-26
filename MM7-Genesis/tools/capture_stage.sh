#!/bin/sh
# capture_stage.sh: VRAM + RAM snapshots every 300 frames of the intro-stage
# reference playthrough (for tools/planner.py). Output: ref/plan0/fNNNNN.{vram,ram}
cd "$(dirname "$0")/../ref"
mkdir -p plan0
f=600
while [ $f -le 23700 ]; do
  ../tools/snes.sh -load st_title.bin -f $f -i in_intro.txt -poke 600-24000:C2E:1C \
     -v plan0/f$f.vram -r plan0/f$f.ram >/dev/null 2>&1 &
  f=$((f + 300))
  [ $((f % 2400)) -eq 0 ] && wait
done
wait
echo "$(ls plan0/*.vram | wc -l) snapshots"
