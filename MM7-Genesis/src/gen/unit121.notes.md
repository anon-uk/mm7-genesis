# unit121 notes

- All routines assume D = $0C00 (annotation), so direct-page operands use `a5`; 16-bit DP accesses use LDWB/STWB byte moves.
- CODE_C117E8: entered A8 X16; X ($FF80/$FFC0) is stored as 16 bits to $18, then SEP #$10 clears the high bytes of d1/d2.
- CODE_C12188: `REP #$21 / LDA $50 / ADC #$20 / SBC $05`. The SBC has no SEC, so its borrow-in is NOT(carry out of the ADC). The translation subtracts 1 more when the add didn't carry. Only the result matters (CMP #$40 follows).
- CODE_C12188 / C121E2: the carry from `CPX $05` has to survive SEP/LDA/BIT, so it is saved with `scc d4` (d4 = $FF when SNES C = 1). The routine returns with Z from its final `LDA #$01` / `LDA #$00` (move.b sets Z); CODE_C11FC9 depends on that.
- CODE_C1216F: TRB $14 is moved before the CPX compare (no RAM-order difference). The carry from CPX is consumed straight away by `blo`.
- CODE_C12146: CODE_C12A76 (not ported, not in any unit) is expected to return the SNES carry in the 68k C flag (`bcs`). CODE_C12A76 and CODE_C1150F are currently stubs.
- CODE_C11888 / C11F8F / C11FA8 / C11FE1: `JMP (table,x)` uses 68k dc.l tables `DATA_*_68k`. Entries CODE_C11895, C118AA, C1200D, C120D6, C1210C, C12115 and C1211C are outside this unit.
- CODE_C11FDC: TSB $63's Z result isn't reproduced (it reaches the dispatcher's caller through RTS). It looks unused.
- CODE_C106AD is assumed to restore a5 (it does PHD/PLD on the SNES).

## Review
- I checked every instruction against unit121.txt and found no bugs, so nothing was changed. `check_unit.sh` still prints "OK: assembles".
- I compared all four 68k jump tables with the disassembly: the entry order matches and the index is X*2 (each SNES dw offset becomes a dc.l offset).
- CODE_C12188: the ADC carry-out feeding the borrow-in of `SBC $05` is right. CMP #$40/BCC becomes `blo`.
- CODE_C121E2: `scc d4` means SNES C=1 (X >= $05); the BCC/BCS tests through `tst.b d4` are right. The Z return from `move.b #$01/#$00,d0` is right. The other callers in the disassembly (CODE_C1203E) also use only BNE, and the CODE_C12030 path reaches it by JMP.
- CODE_C1216F: moving the TRB ahead of the compare is fine. The CPX compare's 68k borrow goes to `blo`, which is correct for BCC.
- Note for whoever ports CODE_C12A76: on the SNES it returns the carry of `CMP #$30` (C=1 when A >= $30). Its 68k port must turn that into the C=SNES-carry return convention (`ori #$11,ccr` / `andi #$EE,ccr`), not leave the raw 68k compare borrow in C. CODE_C12146 relies on that convention.
