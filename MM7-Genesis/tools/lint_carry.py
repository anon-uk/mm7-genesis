#!/usr/bin/env python3
"""lint_carry.py: find return paths that destroy a carry result the caller tests.
For every routine called as `jsr/bsr X` followed by a carry branch (bcc/bcs/bhs/blo/addx...),
walk X along its control flow; report an rts reached right after an instruction that
incidentally clears the 68k carry (move/clr/tst/and/or/...) when the carry was set or
unknown before it (SNES LDA/STA/SEP/TSB etc. keep C). Run from MM7-Genesis/.
Known false positive: paths that drop the caller's return address (PLA:PLA) and jump on."""
import re,glob,collections
def code(x): return x.split(';')[0].strip()
files={p:open(p,errors='replace').read().split('\n') for p in sorted(glob.glob('src/gen/unit*.asm'))+sorted(glob.glob('src/*.asm'))}
lab={}
for p,L in files.items():
    for i,l in enumerate(L):
        m=re.match(r'^([A-Za-z_.][\w.]*):',l)
        if m: lab[m.group(1)]=(p,i)
CB=r'(bcc|bcs|bhs|blo|scs|scc)(\.[sw])?\b|(addx|subx|roxl|roxr|negx)\b'
cons=collections.defaultdict(list)
for p,L in files.items():
    for i,l in enumerate(L):
        m=re.match(r'(jsr|bsr)(\.[wsb])?\s+([A-Za-z_]\w*)\s*$',code(l))
        if m:
            n=i+1
            while n<len(L) and (not code(L[n]) or re.match(r'^[A-Za-z_.][\w.]*:\s*$',code(L[n]))): n+=1
            if n<len(L) and re.match(CB,code(L[n])): cons[m.group(3)].append(f"{p}:{i+1}")
NOC=r'(movea|lea|pea|exg|nop|btst|bset|bclr|bchg|s(cc|cs|eq|ne|mi|pl|hi|ls|ge|lt|gt|le|vc|vs|t|f)\s|addq(\.[wl])?\s+#\d+,\s*a\d|subq(\.[wl])?\s+#\d+,\s*a\d|adda|suba|cmpa|link|unlk|movem|LDWB|STWB)'
INC=r'(move(\.[bwl])?\s|moveq|clr|tst|ext|swap|and(i)?(\.[bwl])?\s|or(i)?(\.[bwl])?\s|eor(i)?(\.[bwl])?\s|not|mulu|muls|STW|LDW)'
def kind(c):
    if re.match(r'(andi|ori|eori)(\.[bw])?\s+#.*,\s*ccr',c):
        m=re.match(r'(andi|ori|eori)(\.[bw])?\s+#\$?([0-9A-Fa-f]+),',c)
        v=int(m.group(3),16) if m and '$' in c else (int(m.group(3)) if m else 0)
        if m and m.group(1)=='andi' and not (v&1): return 0
        if m and m.group(1)=='ori' and (v&1): return 1
        return None  # unchanged
    if re.match(r'move(\.w)?\s+.*,\s*(ccr|sr)$',c): return 'u'
    if re.match(r'(cmp|sub|add|neg|lsl|lsr|asl|asr|rol|ror|roxl|roxr|subx|addx|divu|divs|abcd|sbcd|negx)',c): return 'u'
    if re.match(NOC,c): return None
    if re.match(INC,c): return 'c'
    return None
bugs=set()
def walk(start):
    seen=set(); stack=[(start,'u',None)]
    while stack:
        lb,st,why=stack.pop()
        if lb not in lab: continue
        p,i=lab[lb]; L=files[p]; j=i+1; steps=0
        while j<len(L) and steps<500:
            steps+=1
            c=code(L[j]); key=(p,j,st)
            if key in seen: break
            seen.add(key)
            if not c or re.match(r'^[A-Za-z_.][\w.]*:',L[j]): j+=1; continue
            m=re.match(r'(jsr|bsr)(\.[wsb])?\s+([A-Za-z_]\w*)',c)
            if m: st='u'; why=None; j+=1; continue
            if re.match(r'(jsr|bsr)',c): st='u'; j+=1; continue
            if re.match(r'(rts|rtr)\b',c):
                if st=='c': bugs.add((start,why))
                break
            m=re.match(r'(jmp|bra)(\.[wsb])?\s+([A-Za-z_.][\w.]*)\s*$',c)
            if m: stack.append((m.group(3),st,why)); break
            if re.match(r'(jmp|bra)',c): break
            m=re.match(r'(b[a-z][a-z]|dbf|dbra|db[a-z][a-z])(\.[sw])?\s+(?:d\d,\s*)?([A-Za-z_.][\w.]*)\s*$',c)
            if m: stack.append((m.group(3),st,why)); j+=1; continue
            k=kind(c)
            if k=='c':
                if st in ('u',1): st='c'; why=f"{p}:{j+1}: {c}"
            elif k is not None: st=k; why=None
            j+=1
for lb in cons: walk(lb)
by=collections.defaultdict(list)
for s,w in bugs: by[s].append(w)
for s in sorted(by): 
    print(s,'callers',len(cons[s]))
    for w in sorted(by[s]): print('   ',w)
