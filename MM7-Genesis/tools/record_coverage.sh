#!/bin/sh
# Record Milestone 1 reference coverage in Snes9x: boot + intro cutscene, intro
# stage played to the end (health held full), boss fight, and moves/deaths.
# Output: ref/cov_m1.bin (executed flags + widths, then DB/D context per ROM offset)
set -e
cd "$(dirname "$0")/../ref"
export MM7_COVERAGE=cov_m1.bin
rm -f cov_m1.bin
../tools/snes.sh -f 4000 >/dev/null
../tools/snes.sh -load st_title.bin -f 24000 -i in_intro.txt -poke 600-24000:C2E:1C -save m1/end.state >/dev/null
../tools/snes.sh -load m1/end.state -f 30000 -i in_boss.txt -poke 0-30000:C2E:1C >/dev/null
../tools/snes.sh -load st_title.bin -f 16000 -i in_moves.txt >/dev/null
python3 -c "c=open('cov_m1.bin','rb').read(); print('covered instruction addresses:', sum(1 for b in c[:0x400000] if b & 1))"
