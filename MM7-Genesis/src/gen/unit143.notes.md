# unit143 notes

- CODE_C393FB / CODE_C3942E: `TDC : ROL x4` uses the carry that `CODE_C102A9` restores with PLP, which is the caller's carry from the dispatcher and can't be known statically. Only bit 0 of the rotated value (D bit 5) decides the branch, so control flow is exact. The 68k uses X from `subi.w #$8000` (always 0 for object D), so the leftover A in the BCC→RTS path could differ in one bit (A bit 2) if the SNES carry-in was 1. Callers are not expected to read it.
- CODE_C393FB: the `C106C4` result is compared with `cmpi.w` after the call, because the flags from that routine's PLP aren't reliable on the 68k. `X` is clobbered by C106C4 here just as it is on the SNES.
- CODE_C398B3 / CODE_C3A1D7 / CODE_C3A25C: jump tables are rebuilt as `DATA_xxx_68k` dc.l tables. Most entries (C398BE, C398D4, C3A40B..C3A730, C3A364..C3A3D3) are outside this unit, so they become stubs until they are ported.
- CODE_C3A2A1 / CODE_C3A2C5 / CODE_C3A303: rely on `CODE_C1083B` / `CODE_C10831` (unit118) returning 68k Z = free slot found, with d1.w = the X16 slot address and a5 unchanged. `SEP #$30` afterwards masks d1/d2.
- CODE_C3A303: `INC.w $0BE8` runs in A16 mode, so it is a 16-bit increment (LDW/addq.w/STW).
- CODE_C3A241: this path was not run. It is translated with the widths implied by the code.
- Assumes the callees (C03C9E, C03C3C, C03C17, C108EF, C10270, C30EA6, C03205, C02D96) preserve a5 (D), as on the SNES.
