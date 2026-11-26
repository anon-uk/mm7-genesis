# unit502 notes
- Covers `CODE_C21A70..CODE_C21CB7`.
- `CODE_C21C28`: `REP #$30` + `LDA $0C05 / SEC / SBC $05 / SEP #$30 / BMI`: tests 16-bit N flag (`tst.w d0 / bmi`) after clearing X8 high bytes so `andi.w` doesn't clobber N.
- `CODE_C21C84`: `PHP / REP #$31 / LDX $0000 / LDA $0008,x / SBC #$0007`: `REP #$31` clears Carry (C=0), so `SBC #$0007` subtracts 8 (`subi.w #$0008, d0`).
- No hardware register pokes in this unit.
