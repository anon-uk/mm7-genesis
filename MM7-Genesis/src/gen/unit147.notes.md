# unit147 notes

- **CODE_C3D861_db80** (local helper): turns a DB=$80 16-bit operand (`LDA $0000,x`, `LDA ($0E)`) into a Genesis address: below $8000 is low RAM (W+x), $8000+ is bank $80 ROM. Used by CODE_C3D895, CODE_C3DE6E and CODE_C3DE91. The pointers come from DATA_80DC1E, so they are probably always ROM.
- **CODE_C3D861**: D is a varying object page, so direct page goes through a5 with byte moves (alignment unknown). `INC.b $02` runs in A16, so it is a 16-bit increment of $02/$03. `LDA $1DC5` is at an odd address, so it is read byte-wise. The `SBC #$0180` / `DEC $0C06` path never ran.
- **CODE_C3D861 / C3D8D4**: this path calls CODE_C108DE in X16, and then RTS leaves X16 to the caller. The port of C108DE clears the high byte of d1 (see unit118 notes), so X differs from the SNES only in its high byte.
- **CODE_C3DE6E**: returns in A8/X16 with d1.w = the DATA_80DC1E pointer, as on the SNES.
- **CODE_C3DE65 / CODE_D8EB0E**: jump tables become `DATA_C3DE6A_68k` / `DATA_D8EB14_68k`. CODE_D8EBE0, D8EC02, D8EC37 and D8ECBD are in other units (D8EBE0 is in unit148).
- **CODE_D8EB20 / D8EB66 / D8EBA6**: `LDA #DATA_81xxxx` stores the SNES low word ($C176, $D181, $B89B) in $2C/$2D as a literal, not the Genesis equate.
- **CODE_C3FF6B**: the `ADC $0000` after `ASL` gets carry 0 because the value is at most $FF. DATA_80FB04 offsets are small, so `(a0,d1.w)` sign extension is safe.
- **CODE_D88B00** (not run): DB is assumed to be $80, and every target is below $2000 or long $7F. 16-bit SRAM stores at odd offsets are written as byte pairs, keeping the SNES order (overlapping $0D/$10 writes stay in order). `PLP` is assumed to return to an X8 caller, so d1/d2 high bytes are cleared. CODE_D88BAF is external.
