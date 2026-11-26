# unit118 notes

- **CODE_C10818 / CODE_C1081A / CODE_C1081D**: not in any unit (never run); translated from the disassembly because they are the first `DATA_C10810` jump-table target. Searches $16C0-$19BF in steps of $30.
- **Slot finders (C1081A, C10831, C1083B/D, C10854, C1086D/F, C10889, C10893/5, C108AC, C108C5)**: they return in X16 with `d1.w` = slot. Found (`CODE_C10886`, SEP #$22): Z=1 and C=0 (68k C = SNES C convention), A = 0. Not found: A.b = 1, Z=0 and C=1 (`ori #$11,ccr`). The SNES `ADC` in the loops always runs with carry clear (REP #$31 / CLC / taken BCC), so it is translated as `add`. C1086F is only reached through the jump table (carry clear).
- **C10840 / C10898** (shared by C10831/C10889, where X = D+$20 / D+$40): slot words are read byte by byte in case D is odd. The other loops start at even constants and use `move.w` only to test for zero. Either way A = 0 when a slot is found.
- **CODE_C108DE**: `PLP` restores the caller's index width. Most callers are X8, but $C3D8D4 calls it in X16 (and then only RTSes). The port always clears the high byte of `d1` (correct for X8). If the caller is X16, X is left as the low byte of $0C instead of the full word.
- **CODE_C108DE / C109CF / C10A0A** `STA.l $7E0000,x` with a negative X: done as `(W).w` base + signed `d1.w` index. That reaches SNES $7E:8000-FFFF at $FF0000+ (24-bit wrap), which matches the memory map.
- **CODE_C107BC** (PLP : CLC : RTL, failure tail of CODE_C1077E in another unit): its only caller ($C2033D) is X8, so it clears the d1/d2 high bytes and returns C=X=0.
- **CODE_C107BF**: the flags on return (Z=1, C=1 on the SNES) are not reproduced. Callers checked in the disassembly don't use them. It relies on CODE_C1023D (unit117) returning the random value in d0 and keeping d1/d2.
- **CODE_C107DC**: CODE_C10893 is called with `bsr`, and its Z result drives the BNE.
- **CODE_C10CA5**: `DATA_C10D21` is dispatched through `DATA_C10D21_68k`. C10E8F, C10D2B and C1100E are in no unit, so they become stubs for now. The three words pushed with PHA are 68k `move.w` pushes, and nothing reads them stack-relative.
- No hardware registers, APU access or decimal mode in this unit.
