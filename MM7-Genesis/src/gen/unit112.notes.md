# unit112 notes

- Stack contract with CODE_C04106 (unit113): on `$DC` overflow it does `PLA : PLA : PLB : RTS` to abort the whole object. The walkers here (CODE_C03F36, CODE_C03FA4) push nothing (PHB/PLB produce no code, the `$12` DB push is dropped), so unit113 must translate that exit as `addq.l #4,sp / rts` (drop one 68k return address, no DB pop). It then returns to the `PHX`/`PLX` loops in CODE_C03E18/C03E7C or to CODE_C03E03, which is the SNES behaviour.
- DB inside the map walkers = byte `$12` (set by `LDA $12 : PHA : PLB`). `($10)` / `($10),y` are resolved with the local helper `CODE_C03F36_p10` (GenSnesPtr on `$12:$11:$10`), called again after each change of `$10/$11`. CODE_C04106 also reads `($10),y` with this DB: it should build the address from `$10-$12` the same way. Seen banks: $CA.
- CODE_C03F36 / C03FA4: the `$10` pointer increment is 16-bit with no bank carry (INC $10 / INC $11), as on the SNES; `($10),y` offsets 1 and 3 are added linearly to the Genesis address (24-bit carry, matches the SNES for ROM data).
- CODE_C03EE0: `LDA ($28),y` uses DB=$C7 statically (`SNESROM+$070000 + ptr + Y`, 24-bit add). `JMP (DATA_C03F2E,x)` uses the 68k table `DATA_C03F2E_68k` (entries CODE_C04018 / CODE_C0408C are in unit113).
- CODE_C03EE0: ASL/ROL/ROL/ROL on the flip bits uses `lsl.b` then `roxl.b` (X = SNES carry after lsl).
- CODE_C03F36 / C03FA4: carry from `LSR` across `STA $1B` kept with `move sr,d7` / `move d7,ccr`. `CLC : ADC #$04 : STA $10 : BCC` is done as add, branch, then store in both paths.
- CODE_C03FA4: `SBC $1B` is a 16-bit read of `$1B/$1C` (odd address, byte moves); `$1C` is whatever is in RAM, as on the SNES.
- CODE_C03E03: `PLP` after the call only restores widths; X/Y high bytes cleared (X8). Flags after PLP are not reproduced (callers don't test them as far as seen).
- No hardware registers, APU access or decimal mode in this unit.

## Review
- Checked every instruction against unit112.txt; no faithfulness bugs found, no code changes made.
- Stack contract with unit113 verified: CODE_C0414B does `addq.l #4,sp / rts` and the walkers push nothing while CODE_C04106 runs, so the abort returns into CODE_C03E03 / the C03E18 / C03E7C loops, as it does on the SNES (on the SNES the abort leaves A8 X8 set, which matches the PLX-as-byte / X8 state after the bsr).
- Flip dispatch: ASL/ROL/ROL/ROL of `ab000000` gives `00000ab0` (0/2/4/6). `lsl.b` then `roxl.b` x3 gives the same, and `andi.w` (SEP #$10) runs before the shifts, so X is not disturbed. Table offsets 0/4/8/12 are correct.
- REP #$31 clears C, so `ADC $00` -> `add.w` is right in both walkers; the CMP/BCS -> `bhs` senses are right.
- Minor, outside this unit: on abort the SNES A is the high byte of C04106's return address, $3F when called from C03F36 ($C03F90) and $40 from C03FA4 ($C04004). unit113 always sets $40. A is reloaded before anyone uses it (C03E03 returns to C03DB6, which calls C03E7C, and that loads A first), so RAM is unaffected.
- CODE_C04106 (unit113) resolves `($10),y` through `$10-$12` with its own helper, which is consistent with the dynamic DB here.
