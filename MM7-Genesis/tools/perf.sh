#!/bin/sh
# perf.sh: profile 300 video frames of intro-stage gameplay (frames 900-1200)
cd "$(dirname "$0")/.."
B=tools/bin; [ "$(uname -s)" = Linux ] && B=tools/bin-linux
for n in a b; do f=900; [ $n = b ] && f=1200
  MM7_PROFILE=build/run/prof_$n.bin $B/mdrun $B/genesis_plus_gx_libretro.dylib build/mm7.bin -f $f \
    -i build/run/in_start.txt -trigger DF:6,AD:F -i2 build/run/in_play.txt -ramlog build/run/g.ramlog >/dev/null 2>&1
done
python3 - <<'PY'
import array
a=array.array('I'); a.frombytes(open('build/run/prof_a.bin','rb').read())
b=array.array('I'); b.frombytes(open('build/run/prof_b.bin','rb').read())
open('build/run/prof_d.bin','wb').write(array.array('I',[(y-x)&0xffffffff for x,y in zip(a,b)]).tobytes())
G=open('build/run/g.ramlog','rb').read(); fr=[G[i:i+0x2000] for i in range(0,len(G),0x2000)]
print('game ticks in 300 video frames:', sum(1 for x,y in zip(fr[900:1199],fr[901:1200]) if x[0xD1]!=y[0xD1]), '(target 300)')
PY
python3 tools/profile.py build/run/prof_d.bin ${1:-20}
