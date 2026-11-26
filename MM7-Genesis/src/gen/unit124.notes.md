# unit124 notes (CODE_C126BA .. CODE_C12972)

- All routines run with D = $0C00 (player object); direct page is `$xx(a5)`; 16-bit direct-page values are accessed with byte moves.
- CODE_C126BC: `JSR CODE_C12EF7 / BMI` relies on CODE_C12EF7 (unit126) returning the SNES N flag (sign of its final 16-bit `SBC`) in the 68k N flag at `rts`. If unit126 stores/moves after the subtract, this breaks. Also assumes CODE_C03C3C / CODE_C12F41 / CODE_C03C17 keep a5.
- CODE_C126BA / CODE_C126BC / CODE_C126F2: carry return (`ori #$11,ccr` / `andi #$EE,ccr`).
- CODE_C1277B: CODE_C10854 (unit118) assumed to return Z = found (SEP #$22) and the new object in d1.w (X16), keeping a5. Object fields written with byte moves via a0 = W; a0 is reloaded after the CODE_C1023D calls. `BIT $14 / BVC` → `btst #6,$14(a5)`. Exit `SEP #$30` clears high bytes of d1/d2 on both the found and not-found paths.
- CODE_C128EC: not in any unit and never run in the reference; translated here from the disassembly (called by C128E3/C1296B). Same CODE_C1083B return assumptions as unit122.
- CODE_C12892 / CODE_C1291C: `PLA : PLA` (A8) drops the 2-byte JSR return → `addq.l #4,sp`, so the following `rts` returns to the caller's caller. Callers must have reached them with `jsr`/`bsr` (one 4-byte return address). CODE_C106D4 assumed to return the tile in d0.b and keep a5.
- CODE_C127E7: the `LDX $59` leaves X = $59 on return (faithful). `STA $58 : BEQ` → stores then `tst.w d0` (Z from the last LDA/SBC/ADC equals the stored value).
- CODE_C12972: only the first part is in this unit; `BNE CODE_C1298F`, `BRA CODE_C129A4`, `BNE CODE_C129BC` jump into unit125 with `jmp`. CODE_C129BD (unit125) assumed to return SNES Z in 68k Z. CODE_C30D9E is in no unit (will be a stub).
- No hardware register accesses in this unit.

## Review
- Checked every instruction against unit124.txt and the disassembly (CODE_C128EC). No bugs found; no code changes.
- C12EF7 (unit126) does end with `sub.w d3,d0 / rts`, so the `bmi` in C126BC sees the SNES N flag. C10854/C1083B (unit118) return Z through C10886 with d1.w = slot. C129BD (unit125) returns Z = SNES Z. C1023D only touches d0/d3, so d1 survives.
- PLA : PLA in C128D0/C1295A leaves the SNES A = high byte of the return address, while the 68k leaves d0 = $08/$42. The early return lands in the caller of the player state handler (the state dispatcher), which is assumed not to read A or N/Z. Left as is; if a RAM diff appears right after a $3A/$34 tile hit, check this first.
- Callers of C12892/C1291C in unit119/unit120 use `jsr` (one 4-byte return address), as `addq.l #4,sp` requires.
