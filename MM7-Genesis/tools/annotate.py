#!/usr/bin/env python3
"""Map Snes9x coverage (ref/cov_m1.bin) onto the disassembly.

Computes each instruction's SNES address from the operand-size suffixes
(.b/.w/.l), checks the result against every label's own address, and writes:
  build/work/units.json   translation units (covered routines grouped into chunks)
  build/work/unitNNN.txt  annotated source per unit: address, executed?, A/X widths
annotate.py [coverage.bin] [out dir] [first unit number]
"""
import json, os, re, sys
sys.path.insert(0, os.path.dirname(__file__))
import callgraph as cg

ROOT = os.path.dirname(os.path.abspath(__file__))
COV = sys.argv[1] if len(sys.argv) > 1 else os.path.join(ROOT, "../ref/cov_m1.bin")
OUT = sys.argv[2] if len(sys.argv) > 2 else os.path.join(ROOT, "../build/work")
BASE = int(sys.argv[3]) if len(sys.argv) > 3 else 100   # first unit number

def ilen(code):
    op = code.split()[0]
    mn = op.split(".")[0].upper()
    if mn in ("MVN", "MVP"): return 3
    if mn in ("DB", "DW", "DL", "INCBIN") or mn.startswith("%"): return None
    m = re.match(r"^[A-Za-z]+\.(b|w|l)$", op)
    if m: return 1 + {"b": 1, "w": 2, "l": 3}[m.group(1)]
    rest = code[len(op):].strip()
    if rest in ("", "A"): return 1          # implied / accumulator
    m = re.match(r"^#?\$([0-9A-Fa-f]+)", rest)   # no suffix: size from the literal
    if m: return 1 + (len(m.group(1)) + 1) // 2
    return 1

def off_of(label):
    a = int(label[5:], 16); bank, addr = a >> 16, a & 0xFFFF
    return ((bank & 0x3F) << 16) | addr

def main():
    raw = open(COV, "rb").read()
    cov = raw[:0x400000]
    import array
    ctx = array.array("I"); ctx.frombytes(raw[0x400000:0x400000 * 5])
    blocks, order = cg.parse()
    code_labels = [l for l in order if l.startswith("CODE_")]
    lines = {}          # label -> [(lineno, text, offset, covbyte)]
    mismatches = 0
    for i, lab in enumerate(order):
        if not lab.startswith("CODE_"): continue
        o = off_of(lab); out = []; ok = True
        for n, ln in blocks[lab]:
            code = ln.split(";")[0].strip()
            if not code: out.append((n, ln, None, 0)); continue
            L = ilen(code)
            if L is None: ok = False; out.append((n, ln, None, 0)); continue
            out.append((n, ln, o, cov[o] if o < len(cov) else 0)); o += L
        lines[lab] = out
        if ok and i + 1 < len(order) and order[i + 1].startswith(("CODE_", "DATA_")):
            nxt = order[i + 1]
            if off_of(nxt) != o and (off_of(nxt) >> 16) == (o >> 16): mismatches += 1
    import glob as _g
    done = set()
    for f in _g.glob(os.path.join(ROOT, "../src/*.asm")) + _g.glob(os.path.join(ROOT, "../src/gen/unit*.asm")):
        for ln in open(f):
            m = re.match(r"^(CODE_[0-9A-F]{6}):", ln)
            if m: done.add(m.group(1))
    exf = os.path.join(OUT, "already_ported.txt")
    if os.path.exists(exf): done |= {l.strip() for l in open(exf) if l.strip()}
    covered = [l for l in code_labels if any(c & 1 for (_, _, o, c) in lines[l] if o is not None)]
    # pull in branch / jump-table targets the trace never reached (not JSR/JSL targets)
    todo = list(covered); seen = set(covered)
    while todo:
        lab = todo.pop()
        for n, ln in blocks[lab]:
            code = ln.split(";")[0].strip()
            if not code: continue
            op = code.split()[0].split(".")[0].upper()
            tg = []
            if op.startswith("B") and op not in ("BIT",):   # local branches only
                tg += re.findall(r"\b(CODE_[0-9A-F]{6})\b", code)
            for t in tg:
                if t in lines and t not in seen:
                    seen.add(t); todo.append(t)
    covered = [l for l in code_labels if l in seen and l not in done]
    # routine grouping: a covered block pulls in neighbours it falls into / that fall into it
    def terminal(lab):
        for n, ln, o, c in reversed(lines[lab]):
            code = ln.split(";")[0].strip()
            if code: return code.split()[0].split(".")[0].upper() in ("RTS", "RTL", "RTI", "JMP", "JML", "BRA", "BRL")
        return False
    keep = set(covered)
    covset = set(covered)
    for lab in covered:   # extend backwards/forwards over fallthrough chains
        i = code_labels.index(lab)
        j = i
        while j > 0 and not terminal(code_labels[j - 1]) and off_of(code_labels[j - 1]) >> 16 == off_of(lab) >> 16:
            j -= 1
            if code_labels[j] not in done: keep.add(code_labels[j])
        j = i
        while not terminal(code_labels[j]) and j + 1 < len(code_labels):
            j += 1
            if code_labels[j] not in done: keep.add(code_labels[j])
    ordered = [l for l in code_labels if l in keep]
    # chunk into units of ~250 instructions, never splitting a fallthrough chain
    units, cur, cnt = [], [], 0
    for k, lab in enumerate(ordered):
        cur.append(lab); cnt += sum(1 for x in lines[lab] if x[2] is not None)
        nxt = ordered[k + 1] if k + 1 < len(ordered) else None
        chain = nxt and not terminal(lab) and code_labels.index(nxt) == code_labels.index(lab) + 1
        if cnt >= 250 and not chain:
            units.append(cur); cur, cnt = [], 0
    if cur: units.append(cur)
    os.makedirs(OUT, exist_ok=True)
    meta = []
    for u, labs in enumerate(units):
        txt = []
        for lab in labs:
            txt.append(f"{lab}:")
            last = None
            for n, ln, o, c in lines[lab]:
                code = ln.split(";")[0].rstrip()
                com = ln[len(code):].strip()
                if o is None: txt.append(f"{code}"); continue
                if not (c & 1): note = "not run"
                else:
                    a = "A8" if c & 2 and not c & 4 else "A16" if c & 4 and not c & 2 else "A8/16"
                    x = "X8" if c & 8 and not c & 16 else "X16" if c & 16 and not c & 8 else "X8/16"
                    note = f"{a} {x}"
                    cx = ctx[o]
                    if cx >> 24 & 1:
                        db = "DB=??" if cx >> 25 & 1 else f"DB={cx & 0xFF:02X}"
                        d = "D=????" if cx >> 26 & 1 else f"D={(cx >> 8) & 0xFFFF:04X}"
                        if (db, d) != last: note += f" {db} {d}"; last = (db, d)
                txt.append(f"{code:<44} ; ${0xC00000 | o:06X} {note}" + (f"  {com}" if com else ""))
        open(os.path.join(OUT, f"unit{u + BASE:03d}.txt"), "w").write("\n".join(txt) + "\n")
        n_ins = sum(1 for lab in labs for x in lines[lab] if x[2] is not None)
        meta.append({"unit": u + BASE, "labels": labs, "instructions": n_ins,
                     "covered_instructions": sum(1 for lab in labs for x in lines[lab] if x[2] is not None and x[3] & 1)})
    json.dump(meta, open(os.path.join(OUT, "units.json"), "w"), indent=1)
    tot = sum(m["instructions"] for m in meta)
    print(f"address check: {mismatches} label mismatches")
    print(f"covered blocks {len(covered)}, with routine context {len(ordered)} blocks, {tot} instructions, {len(units)} units")

if __name__ == "__main__":
    main()
