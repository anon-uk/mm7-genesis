# unit001 notes

- **Skipped (already_ported.txt):** CODE_C003DC, C003DD, C00403, C0040A, C0041D, C00435, C0044E (NMI tail), CODE_C0045F, C0048D (IRQ), CODE_C004B5, CODE_C004F0 (boot task start).
- **CODE_C00510 entry:** the SNES block `$C0050A` (`REP #$20 / LDX.b #$1E / LDY.b #$00`) is the tail of CODE_C004F0, which is hand-ported and currently ends in a trap at `$C0050B`. To hook this unit in, replace that trap with `move.w #$001E,d1 / move.w #$0000,d2 / bra CODE_C00510` (d1/d2 high bytes must be 0: the loops index with `d1.w`).
- **CODE_C00510 / CODE_C00525:** 16-bit CMP + STA + BEQ. The old word is read first, the store happens before the compare, only Z is used. Word accesses are safe because X is always even (`$1E` down to 0). `$7F:FFC0` maps to SRAM at `$20FFC0`, which assumes SRAM is mapped (done at reset) and accepts word writes.
- **CODE_C00548 / CODE_C00553:** never ran in the reference playthrough (save-RAM signature `$F8` path). Translated from the code.
- **CODE_C005E6:** `JSR C0062B / PLX / BCS`. PLX would clear the 68k carry, so the branch tests carry first and each path pops X on its own (`CODE_C005E6_pressed`).
- **CODE_C0062B carry convention:** it returns 68k C = SNES C (`ori.b #$11,ccr` sets C and X, `andi.b #$EE,ccr` clears them). The `BEQ CODE_C00640` target (`CLC : RTS`, belonging to another unit) is inlined as `CODE_C0062B_none`, so this path doesn't hit a stub. When CODE_C00640 is ported, it must use the same convention (carry in the 68k C flag).
- **CODE_C0062B** pressed path (`JSL C008E8 / JSR C031AB`) never ran in the reference playthrough.
- **CODE_C00615:** `LDA.w DATA_808082,x` (16-bit, X=0) is read byte by byte and stored to `$2C` with STW. The scheduler (CODE_C00140) turns it into the next task entry.
- A8 immediates loaded into d0 use `move.b`, not `moveq`, so the hidden B byte stays as it was. CODE_C03015, C031B1, C030C5, C031C3 and C031AB are external and currently stubs.
- There is no hardware register access and no decimal mode in this unit.

## Review

Every instruction from $C00510 to $C0063F checked against the 68k (widths, flags feeding each branch, RAM mapping, endianness, stack balance). No functional bugs found:
- C00510/C00525: CMP.l + STA.l + BEQ: compare uses the old value read before the store, only Z is consumed; X even so word access is aligned; `$7E:FFC0` -> `WRAM7E+$7FC0`, `$7F:FFC0` -> `SRAM7F+$FFC0`, header title -> `SNESROM+$00FFC0` all correct. DEX/DEX/BPL on `.b` gives the right N.
- C00548 `CMP #$08 / BCS` -> `bhs` correct; C00553 DEY/BMI correct; C005FA `CPX #$07 / BCC` -> `blo` correct.
- C005E6 JSR/PLX/BCS: carry tested before the pop, both paths pop once: stack balanced.
- C0062B: returns SNES carry in 68k C; inlined C00640 (`CLC/RTS`, verified in the disassembly).
- C00615: 16-bit LE table read byte-wise, STW to even `$2C`, d0 restored by the macro.
- **Hardening (C005E6):** PHX/PLX changed from `move.b` to `move.w`. In X8 a SNES PLX always leaves XH = 0; a byte pop kept whatever high byte the callees (C008E8, C0062B -> C031AB) left in d1, and the next iteration indexes with `d1.w`. The word pop restores the zero high byte.
- Tooling: `tools/check_unit.sh` currently fails for every unit (`main.asm` incbins `../build/mm7_patched.sfc`, which the script doesn't link into its temp tree). Verified with a scratch copy of the script that adds that symlink: "OK: assembles".
