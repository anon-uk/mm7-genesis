# unit109 notes

- Extra labels translated from the disasm (in no unit, never run): `CODE_C02EC2`/`CODE_C02EE2` (column copy, called by C02E54/C02E81) and `CODE_C02FEF`/`CODE_C02FFB`/`CODE_C03008` (vertical-run branch of C02FE1).
- `CODE_C02E91_st` (local helper): `STA.l $7E2800,x` uses the general $7E mapping (`WRAM7E + (($2800+X+$8000)&$FFFF)`), since $2800+X may pass $8000. Assumes $2800+X stays below $10000 (no spill into bank $7F).
- `CODE_C02EF7`: `LDA [$10],y` computes the 24-bit pointer + Y and calls `GenSnesPtr` (works for ROM or RAM layouts). Only the low byte is used (AND #$00FF).
- `DATA_81ADBA` indexed reads use `(a4,dN.w)`: assumes X/Y index < $8000 (sign extension).
- `CODE_C02F77`: LSR carry kept across `STA $04` by testing bit 0 of the pre-shift value.
- `CODE_C03015`..`CODE_C030A7`: SPC700 IPL upload. All APU port writes dropped; every wait loop (`C0303E`, `C03047` CMP #$BBAA, `C03067`, `C03077`, `C030A7`) treated as satisfied. The data walk is kept so X/Y/A, $00, $10-$12, $0B50/$0B51 and $7EFFFE match. `BVS` (V from `CPX #1 / LDA #0 / ROL / ADC #$7F`) became `tst.w d1 / bne`. `ADC #$03` after a satisfied CMP (C=1) became `addq.b #4`. Data pointer [$10] assumed to be ROM (bank $C5+), indexed linearly from one `GenSnesPtr` base.
- No decimal mode, no PPU/DMA register writes.

## Review
- **Fixed (CODE_C03015):** `ADC.b #DATA_C50000>>16` was translated as `addi.b #DATA_C50000>>16`. In the port `DATA_C50000` is the Genesis equate `SNESROM+$050000`, so `>>16` gave `$15` instead of the SNES bank `$C5`. That made $12 wrong in RAM and sent the [$10] upload pointer through GenSnesPtr to the wrong place. Now `addi.b #$C5`.
- Checked and fine: the CMP/SBC carry sense everywhere (C02E54, C02F77, C02F95, C02FAF, C02FC8, C02FE1, C02FFB); the C02F77 LSR carry kept across STA; the 16-bit DEC loops (tst after STW); the C02EF7 ADC carry-ins (always 0 after LSR/ASL of masked values); the [$10],y 24-bit add; the $7E2800,x mapping; the C02EC2/C02EE2/C02FEF..C03008 disasm translations (TXA/ADC #$20/TAX leaves A = new X, as on the SNES); the C03080 XBA/TAX byte order (X = little-endian size, B = byte3 at exit); `CPX #1/ROL/ADC #$7F` giving V = (X != 0); `ADC #$03` with C=1 after a satisfied CMP giving +4 (and again +4 after wrapping to 0); the SEP #$30 high-byte clears at exit.
- Remaining assumption (C0305A..C03080): Y is kept in `d2.w` and indexed as `(a1,d2.l)`. If one upload walk passes 64 KB, Y would wrap on the SNES too, but [$10],y would carry into the next bank, which the translation doesn't model. It isn't reachable with real data sizes.
