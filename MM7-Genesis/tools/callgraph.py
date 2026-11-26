#!/usr/bin/env python3
"""Static control-flow analysis of the MM7 disassembly.

Splits Routine_Macros_MM7.asm into labelled blocks, follows JSR/JSL/JMP/JML/
branches/fallthrough and jump tables (JMP (DATA,x) / JSR (DATA,x) with dw lists),
and reports what is reachable from given roots.

callgraph.py reach ROOT [ROOT...]     -> counts + list of reachable CODE_ labels
callgraph.py block LABEL             -> print one block
"""
import re, sys, os, json

SRC = os.path.join(os.path.dirname(__file__), "../../MM7-Disasm/MM7/Routine_Macros_MM7.asm")

def parse():
    lines = open(SRC).read().split("\n")
    blocks = {}       # label -> list of (lineno, text)
    order = []
    cur = None
    for i, ln in enumerate(lines):
        m = re.match(r"^((?:CODE|DATA)_[0-9A-F]{6}):", ln)
        if m:
            cur = m.group(1); blocks[cur] = []; order.append(cur); continue
        if re.match(r"^\S", ln) and not ln.startswith(";"):
            cur = None          # macro lines, other labels
            continue
        if cur: blocks[cur].append((i + 1, ln))
    return blocks, order

def instrs(block):
    out = []
    for n, ln in block:
        code = ln.split(";")[0].strip()
        if code: out.append((n, code))
    return out

def table_targets(blocks, label):
    tg = []
    for _, code in instrs(blocks.get(label, [])):
        for t in re.findall(r"\b(CODE_[0-9A-F]{6})\b", code):
            tg.append(t)
        if not code.startswith("dw") and not code.startswith("dl") and not code.startswith("db"): break
    return tg

def succ(blocks, order, label):
    """Successor code blocks of a block (calls, jumps, branches, fallthrough)."""
    s = []; falls = True
    for _, code in instrs(blocks[label]):
        op = code.split()[0].upper().split(".")[0]
        refs = re.findall(r"\b(CODE_[0-9A-F]{6})\b", code)
        s += refs
        m = re.search(r"\((DATA_[0-9A-F]{6})(?:\+\$[0-9A-F]+)?,x\)", code)
        if m and op in ("JMP", "JSR"): s += table_targets(blocks, m.group(1))
        # data tables loaded then jumped through indirectly (LDA DATA,x / PHA / RTS style): include
        for d in re.findall(r"\b(DATA_[0-9A-F]{6})\b", code):
            if d in blocks:      # any table touched by reachable code: its code pointers
                for _, dc in instrs(blocks[d]):
                    s += re.findall(r"\b(CODE_[0-9A-F]{6})\b", dc)
        m3 = re.match(r"(LDA|LDX|LDY|PEA)\.?\w?\s+#?\$([0-9A-F]{4})$", code)
        if m3 and int(m3.group(2), 16) >= 0x100:   # 16-bit immediates naming bank-C0 code (task entries)
            s.append("CODE_C0" + m3.group(2))
        if op in ("JMP", "JML", "BRA", "BRL", "RTS", "RTL", "RTI"): falls = False
        else: falls = True
    if falls:
        i = order.index(label)
        if i + 1 < len(order) and order[i + 1].startswith("CODE_"): s.append(order[i + 1])
    return [x for x in s if x in blocks]

def reach(roots):
    blocks, order = parse()
    seen, stack = set(), list(roots)
    while stack:
        b = stack.pop()
        if b in seen or b not in blocks: continue
        seen.add(b); stack += succ(blocks, order, b)
    n_ins = sum(len(instrs(blocks[b])) for b in seen)
    return seen, n_ins, blocks

if __name__ == "__main__":
    if sys.argv[1] == "reach":
        seen, n, blocks = reach(sys.argv[2:])
        banks = {}
        for b in seen: banks[b[5:7]] = banks.get(b[5:7], 0) + len(instrs(blocks[b]))
        print(f"reachable blocks: {len(seen)}  instructions: {n}")
        print("by bank:", dict(sorted(banks.items())))
        json.dump(sorted(seen), open(os.environ.get("OUT", "/dev/null"), "w"))
    elif sys.argv[1] == "block":
        blocks, _ = parse()
        for n, ln in blocks[sys.argv[2]]: print(n, ln)
