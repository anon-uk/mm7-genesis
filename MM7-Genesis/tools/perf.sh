#!/bin/sh
# perf.sh: profile 300 video frames of intro-stage gameplay after frame 900.
set -eu
cd "$(dirname "$0")/.."
B=tools/bin; [ "$(uname -s)" = Linux ] && B=tools/bin-linux
work=$(mktemp -d)
[ -n "${KEEP:-}" ] || trap 'rm -rf "$work"' EXIT
start=900
end=1200
run_profile() {
  profile=$1
  shift
  MM7_PROFILE="$work/$profile.bin" "$B/mdrun" "$B/genesis_plus_gx_libretro.dylib" build/mm7.bin \
    -i build/run/in_start.txt -trigger DF:6,AD:F -i2 build/run/in_play.txt "$@"
}
run_profile start -f "$start"
run_profile end -f "$end" -ramlog "$work/frames.ramlog"
python3 - "$work" "$start" "$end" <<'PY'
from array import array
from pathlib import Path
import sys

work = Path(sys.argv[1])
start, end = map(int, sys.argv[2:])
before = array("I", (work / "start.bin").read_bytes())
after = array("I", (work / "end.bin").read_bytes())
if len(before) != 0x200000 or len(after) != len(before):
    sys.exit("Emulator returned incomplete instruction profiles")

ram = (work / "frames.ramlog").read_bytes()
frame_size = 0x2000
if len(ram) != end * frame_size:
    sys.exit("Emulator returned an incomplete frame log")
ticks = ram[0xD1::frame_size]
# Log entries sample RAM after each frame. Include the transition out of frame 900.
count = sum(a != b for a, b in zip(ticks[start - 1:end - 1], ticks[start:end]))
print(f"game ticks in {end - start} video frames: {count} (target {end - start})")
delta = array("I", ((new - old) & 0xffffffff for old, new in zip(before, after)))
(work / "delta.bin").write_bytes(delta.tobytes())
PY
echo "profile dir: $work"
python3 tools/profile.py "$work/delta.bin" "${1:-20}"
