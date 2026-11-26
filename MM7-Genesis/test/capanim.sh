#!/bin/sh
# capanim.sh <name> : capture 120 frames, one every 4 vblanks from vblank 60
t=$1; SH=""; i=0
while [ $i -lt 120 ]; do
  f=$((60 + i * 4)); n=$(printf %03d $i)
  SH="$SH -shot $f:anim/$t.$n.png"; i=$((i + 1))
done
../tools/bin/mdrun ../tools/bin/genesis_plus_gx_libretro.dylib build/rom_$t.bin -f 541 $SH >/dev/null
