#!/usr/bin/env python3
"""profile.py [prof.bin] [N]: per-routine master-clock totals from MM7_PROFILE."""
import array, bisect, os, re, sys
P = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
f = sys.argv[1] if len(sys.argv) > 1 else os.path.join(P, "build/run/prof.bin")
N = int(sys.argv[2]) if len(sys.argv) > 2 else 25
p = array.array("I"); p.frombytes(open(f, "rb").read())
labs = []
for ln in open(os.path.join(P, "build/mm7.lst"), errors="replace"):
    m = re.match(r"^([0-9A-F]{8})\s.{0,40}?\s([A-Za-z_][A-Za-z0-9_]*):", ln)
    if m: labs.append((int(m.group(1), 16), m.group(2)))
labs.sort(); A = [a for a, _ in labs]
tot = {}
for i, c in enumerate(p):
    if c:
        k = bisect.bisect_right(A, i * 2) - 1; n = labs[k][1] if k >= 0 else "?"
        if not n.startswith("CODE_") and not (os.environ.get("FULL") and n.startswith(os.environ["FULL"])): n = n.split("_")[0]
        tot[n] = tot.get(n, 0) + c
T = sum(tot.values()); print("total master clocks", T)
for n, c in sorted(tot.items(), key=lambda t: -t[1])[:N]: print(f"{100 * c / T:5.1f}% {c:10d} {n}")
