#!/bin/sh
# Build the MM7 Genesis port: build/mm7.bin
set -e
cd "$(dirname "$0")"
mkdir -p build
BIN=tools/bin; [ "$(uname -s)" = Linux ] && BIN=tools/bin-linux   # tools/setup_linux.sh builds it
[ -f build/gfx/gfx.asm ] && [ build/gfx/gfx.asm -nt tools/gfxconv.py ] || python3 tools/gfxconv.py build/gfx
[ -f build/mm7_patched.sfc ] && [ build/mm7_patched.sfc -nt tools/gfxconv.py ] || python3 tools/gfxconv.py build --patch-rom build/mm7_patched.sfc
[ -f build/sfx/sfx.bin ] && [ build/sfx/sfx.bin -nt tools/sfxbuild.py ] || python3 tools/sfxbuild.py ref/sfx build/sfx
[ -f build/snes2gen_pal.bin ] || echo "missing build/snes2gen_pal.bin"
# intro & first-wave Robot Master palette plans from dense Snes9x snapshots (record them with:
#   tools/snes.sh -load ref/st_title.bin -f 24000 -i ref/in_intro.txt -poke 600-24000:C2E:1C -every 60 ref/plan0d)
[ -f build/plans/plan3_sec.asm ] && [ build/plans/plan3.asm -nt tools/tileplan.py ] || python3 tools/tileplan.py ref/plan0d 0 3 build/plans   # ~1 min
[ -f build/plans/plan4_sec.asm ] && [ build/plans/plan4.asm -nt tools/tileplan.py ] || python3 tools/tileplan.py ref/plan_freeze 1 4 build/plans
[ -f build/plans/plan5_sec.asm ] && [ build/plans/plan5.asm -nt tools/tileplan.py ] || python3 tools/tileplan.py ref/plan_cloud  2 5 build/plans
[ -f build/plans/plan6_sec.asm ] && [ build/plans/plan6.asm -nt tools/tileplan.py ] || python3 tools/tileplan.py ref/plan_junk   3 6 build/plans
[ -f build/plans/plan7_sec.asm ] && [ build/plans/plan7.asm -nt tools/tileplan.py ] || python3 tools/tileplan.py ref/plan_burst  7 7 build/plans
python3 tools/gfxconv.py build/gfx --variants > /dev/null
# translated units that passed integration (src/gen/accepted.txt, one unitNNN per line)
# unit001..226 go before SNESROM ($100000); unit227+ (unit400..899) go in units_w2.asm ($316000+)
touch src/gen/accepted.txt
: > src/gen/units.asm
: > src/gen/units_w2.asm
while read u; do
  [ -n "$u" ] || continue
  n=$(printf '%s' "$u" | sed 's/^unit0*//')
  if [ "${n:-0}" -ge 227 ]; then
    printf '\tinclude\t"gen/%s.asm"\n' "$u" >> src/gen/units_w2.asm
  else
    printf '\tinclude\t"gen/%s.asm"\n' "$u" >> src/gen/units.asm
  fi
done < src/gen/accepted.txt
python3 tools/gen_stubs.py src build
# MM7_DEBUG=1 ./build.sh builds build/mm7_debug.bin (cheats, see GenDebugCheat) instead
OUT=mm7; [ "${MM7_DEBUG:-0}" = 1 ] && OUT=mm7_debug
printf 'DEBUG\tequ\t%s\n' "${MM7_DEBUG:-0}" > build/debug.inc
cd src
../$BIN/clownassembler_asm68k /p main.asm, ../build/$OUT.bin, ../build/$OUT.sym, ../build/$OUT.lst
cd ..
ls -l build/$OUT.bin | awk '{print "ROM:", $5, "bytes"}'
