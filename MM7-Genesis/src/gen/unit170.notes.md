# unit170 notes

- `CODE_C07695`: Indirect `LDA ($0E),y` with `DB = $80` reads from bank-$80 ROM (`SNESROM + ($0E) + Y`).
- `CODE_C10A4A`: Annotated `A8 X8/16` on entry with `PHP / REP #$30 ... PLP / SEC|CLC / RTL`. Because callers may be either X8 or X16 and `LDX #$0C00` sets X's low byte to `$00`, `d1` is left as `$0C00` (if an X8 caller ever indexes with X after `CODE_C10A4A`, it would expect `$0000` — check callers if X is live).
- `CODE_C10C0C`: Preserved compare carry across `LDA $0010` before `BCS CODE_C10C21`.
- No direct SNES hardware register accesses in this unit.
