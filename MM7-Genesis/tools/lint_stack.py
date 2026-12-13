#!/usr/bin/env python3
"""lint_stack.py: report return paths whose stack depth differs from the routine entry.
Walks each CODE_/Gen label's control flow (branches, bra/jmp to labels; calls are
assumed balanced) tracking pushes/pops: move/pea to -(sp), move (sp)+, addq/subq/lea on sp,
movem. An rts at depth != 0 is reported, except -4 (drops the caller's return address,
the SNES PLA:PLA idiom) which is listed separately. Run from MM7-Genesis/."""
import re,glob,collections
def code(x): return x.split(';')[0].strip()
files={p:open(p,errors='replace').read().split('\n') for p in sorted(glob.glob('src/gen/unit*.asm'))+sorted(glob.glob('src/*.asm'))}
lab={}
for p,L in files.items():
    for i,l in enumerate(L):
        m=re.match(r'^([A-Za-z_.][\w.]*):',l)
        if m: lab[m.group(1)]=(p,i)
SZ={'b':2,'w':2,'l':4,None:2}
def delta(c):
    m=re.match(r'(move|movea)(\.([bwl]))?\s+.*,\s*-\(sp\)$',c)
    if m: return -SZ[m.group(3)]
    if re.match(r'pea\b',c): return -4
    m=re.match(r'(move|movea)(\.([bwl]))?\s+\(sp\)\+,',c)
    if m: return SZ[m.group(3)]
    m=re.match(r'(addq|adda|addi|add)(\.[wl])?\s+#(\$?[0-9A-Fa-f]+),\s*sp$',c)
    if m: v=m.group(3); return int(v[1:],16) if v.startswith('$') else int(v)
    m=re.match(r'(subq|suba|subi|sub)(\.[wl])?\s+#(\$?[0-9A-Fa-f]+),\s*sp$',c)
    if m: v=m.group(3); return -(int(v[1:],16) if v.startswith('$') else int(v))
    m=re.match(r'lea\s+(-?\$?[0-9A-Fa-f]+)\(sp\),\s*sp$',c)
    if m: v=m.group(1); neg=v.startswith('-'); v=v.lstrip('-'); n=int(v[1:],16) if v.startswith('$') else int(v); return -n if neg else n
    m=re.match(r'movem\.([wl])\s+(.*),\s*-\(sp\)$',c)
    if m: return -nregs(m.group(2))*(4 if m.group(1)=='l' else 2)
    m=re.match(r'movem\.([wl])\s+\(sp\)\+,\s*(.*)$',c)
    if m: return nregs(m.group(2))*(4 if m.group(1)=='l' else 2)
    if re.search(r'\bsp\b',c) and not re.match(r'(move(\.l)?\s+sp,|lea\s|movea(\.l)?\s+.*,\s*a\d|cmpa)',c): return None
    return 0
def nregs(s):
    n=0
    for part in s.split('/'):
        m=re.match(r'([da])(\d)-([da])(\d)',part.strip())
        if m: n+=(int(m.group(4))+(8 if m.group(3)=='a' else 0))-(int(m.group(2))+(8 if m.group(1)=='a' else 0))+1
        else: n+=1
    return n
out=collections.defaultdict(set); drops=set(); unk=set()
def walk(start):
    seen=set(); stack=[(start,0)]
    while stack:
        lb,d=stack.pop()
        if lb not in lab: continue
        p,i=lab[lb]; L=files[p]; j=i+1; steps=0
        if len(seen)>20000: break
        while j<len(L) and steps<800:
            steps+=1
            c=code(L[j]); key=(p,j)
            if (key,d) in seen: break
            seen.add((key,d))
            if not c or re.match(r'^[A-Za-z_.][\w.]*:',L[j]) or c.startswith(('dc.','even','if','endif','else')): 
                if c.startswith('dc.'): break
                j+=1; continue
            if re.match(r'(rts|rte|rtr)\b',c):
                if d==-4: drops.add(f"{p}:{j+1}")
                elif d!=0: out[start].add((f"{p}:{j+1}",d))
                break
            if re.match(r'(jsr|bsr)',c): j+=1; continue
            m=re.match(r'(jmp|bra)(\.[wsb])?\s+([A-Za-z_.][\w.]*)\s*$',c)
            if m: stack.append((m.group(3),d)); break
            if re.match(r'(jmp|bra)\b',c): break
            m=re.match(r'(b[a-z][a-z]|db[a-z]+)(\.[sw])?\s+(?:d\d,\s*)?([A-Za-z_.][\w.]*)\s*$',c)
            if m: stack.append((m.group(3),d)); j+=1; continue
            x=delta(c)
            if x is None: unk.add(f"{p}:{j+1}: {c}"); break
            d+=x; j+=1
            if abs(d)>128: unk.add(f"{p}:{j}: depth runaway"); break
entries=set()
tabmode={}
for p,L in files.items():
    for i,l in enumerate(L):
        c=code(l)
        m=re.match(r'lea\s+\(?([A-Za-z_]\w*)(\)\.l)?,\s*(a\d)',c)
        if m:
            for k in range(i+1,min(i+6,len(L))):
                d=code(L[k])
                if re.match(r'jsr\s+\(',d): tabmode.setdefault(m.group(1),'jsr'); break
                if re.match(r'jmp\s+\(',d): tabmode[m.group(1)]='jmp'; break
for p,L in files.items():
    cur=None
    for l in L:
        c=code(l)
        mm=re.match(r'^([A-Za-z_]\w*):',l)
        if mm: cur=mm.group(1)
        m=re.match(r'(jsr|bsr)(\.[wsb])?\s+([A-Za-z_]\w*)\s*$',c)
        if m: entries.add(m.group(3))
        if c.startswith('dc.l') and tabmode.get(cur)=='jsr':
            for t in re.findall(r'\b(CODE_[0-9A-F]{6}\w*)',c): entries.add(t)
for lb in sorted(entries): walk(lb)
for s in sorted(out):
    for w,d in sorted(out[s]): print(f"{s}: rts at {w} with stack {d:+d}")
print(f"# {len(drops)} returns drop exactly the caller's return address (-4, PLA:PLA idiom)")
