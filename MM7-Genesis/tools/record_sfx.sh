#!/bin/sh
# Record every MM7 sound effect ($01-$7F) from the SNES game in Snes9x: load the
# quiet title-screen state, push the ID into MM7's sound queue ($0B52, write
# index $0B50), record 4 seconds. Output: ref/sfx/raw_XX.wav (input to sfxbuild.py)
cd "$(dirname "$0")/../ref"
mkdir -p sfx
for i in $(seq 1 127); do
  h=$(printf %02X $i)
  ../tools/snes.sh -load st_title.bin -f 260 -poke 20-20:B52:$h -poke 20-20:B53:00 \
    -poke 20-20:B51:00 -poke 20-20:B50:02 -wavfrom 20 -wav sfx/raw_$h.wav >/dev/null 2>&1
done
echo "recorded $(ls sfx/raw_*.wav | wc -l) effects"
