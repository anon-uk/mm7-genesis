# unit747 notes (shard c3b, C38B8D..C3B18B)
- All indirect jumps `JSR/JMP (DATA_xxxx,x)` use `DATA_xxxx_68k` dc.l tables copied from the disassembly `dw` lists (entry count = consecutive `dw` lines); X already holds the byte offset, so index = 2*X.
- PHP/PLP wrappers (CODE_C38D5B, CODE_C38E06): no code; after PLP the entry widths (A8 X8) are assumed and d1/d2 high bytes are cleared.
- CODE_C3AEDF: SEC before `JSL CODE_C1023D` stays live because that routine ends in PLP (restores C). Hand-written: sub, `eori #$11,ccr` (borrow -> SNES carry in X), addx. Unit117's port of C1023D does not itself restore C; this code does not rely on it.
- CODE_C39703: `ADC #$03` after `LSR x5 / AND #1` uses the carry of the 5th LSR (no CLC). Carry rides in X (lsr sets X, andi leaves it); done with addx.
- TSB at CODE_C39107, CODE_C39A99, CODE_C3AF33 is `or.b d0,mem`; Z not emulated (not used by the following code).
- BIT.b at CODE_C3955D / CODE_C3AF57 only feed BPL: translated as `tst.b` of the sign byte.
- Whole unit is "not run" in the reference playthrough; widths come from static inference.
