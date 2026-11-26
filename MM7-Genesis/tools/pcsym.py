#!/usr/bin/env python3
"""pcsym.py [pchist.txt] [N]: show the last N label transitions in a GPGX PC
history (MM7_PCHIST), using build/mm7.lst for addresses."""
import bisect, os, re, sys
P = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
hist = sys.argv[1] if len(sys.argv) > 1 else os.path.join(P, "build/run/pchist.txt")
N = int(sys.argv[2]) if len(sys.argv) > 2 else 40
labs = []
for ln in open(os.path.join(P, "build/mm7.lst"), errors="replace"):
    m = re.match(r"^([0-9A-F]{8})\s.{0,40}?\s([A-Za-z_][A-Za-z0-9_]*):", ln)
    if m: labs.append((int(m.group(1), 16), m.group(2)))
labs.sort(); addrs = [a for a, _ in labs]
def name(pc):
    i = bisect.bisect_right(addrs, pc) - 1
    return f"{labs[i][1]}+${pc - labs[i][0]:X}" if i >= 0 else f"${pc:06X}"
pcs = [int(x, 16) for x in open(hist) if x.strip()]
out, last = [], None
for pc in pcs:
    i = bisect.bisect_right(addrs, pc) - 1
    lab = labs[i][1] if i >= 0 else "?"
    if lab != last: out.append(name(pc)); last = lab
print("\n".join(out[-N:]))
