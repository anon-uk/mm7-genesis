#!/bin/sh
# check_unit.sh <path/to/unitNNN.asm> [more units...]
# Assembles the ROM with only the given translated unit(s) in a private temp tree
# (safe to run in parallel). Prints assembler errors; exit 0 if it assembles.
set -e
P="$(cd "$(dirname "$0")/.." && pwd)"
BIN="$P/tools/bin"; [ "$(uname -s)" = Linux ] && BIN="$P/tools/bin-linux"
T="$(mktemp -d "${TMPDIR:-/tmp}/mm7chk.XXXXXX")"
mkdir -p "$T/MM7-Genesis/src/gen" "$T/MM7-Genesis/build"
cp "$P"/src/*.asm "$T/MM7-Genesis/src/"
ln -s "$P/build/gfx" "$T/MM7-Genesis/build/gfx"
ln -s "$P/build/mm7_patched.sfc" "$T/MM7-Genesis/build/mm7_patched.sfc"
ln -s "$P/build/plans" "$T/MM7-Genesis/build/plans"
ln -s "$P/build/sfx" "$T/MM7-Genesis/build/sfx"
cp "$P/build/snes2gen_pal.bin" "$T/MM7-Genesis/build/" 2>/dev/null || true
ln -s "$P/../MM7-Disasm" "$T/MM7-Disasm"
: > "$T/MM7-Genesis/src/gen/units.asm"
: > "$T/MM7-Genesis/src/gen/units_w2.asm"
for u in "$@"; do
  b=$(basename "$u")
  cp "$u" "$T/MM7-Genesis/src/gen/$b"
  printf '\tinclude\t"gen/%s"\n' "$b" >> "$T/MM7-Genesis/src/gen/units_w2.asm"
done
python3 "$P/tools/gen_stubs.py" "$T/MM7-Genesis/src" "$T/MM7-Genesis/build" >/dev/null
cd "$T/MM7-Genesis/src"
if "$BIN/clownassembler_asm68k" /p main.asm, ../build/mm7.bin > "$T/log.txt" 2>&1; then
  echo "OK: assembles"; rm -rf "$T"; exit 0
else
  grep -a -A4 '^Error' "$T/log.txt" | head -60; rm -rf "$T"; exit 1
fi
