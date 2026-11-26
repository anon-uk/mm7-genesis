# unit454.notes.md (CODE_C11E73..CODE_C137A5)

- `CODE_C120D3`: `PLA / PLA` pops a 16-bit SNES `JSR` return address -> `addq.l #4, sp` on 68k.
- `CODE_C12F23`: Enters `CODE_C12FA9` / `CODE_C12FAC` with `d1.w = #$0C80` (X16).
- `CODE_C13728`: `DATA_C13738_68k` has 35 entries for Super Adapter player states.
- `CODE_C137A5`: `ADC #$0013` has no preceding `CLC` in SNES code; translated as `addi.w #$0013, d0` (carry clear from prior `CODE_C1119A`).
