# unit138 notes

- CODE_C304B5: the disassembly decodes $C304BB-$C304BF in X8 (`CPX.b #$80` / `TSB.w $04D0`), but this code runs in X16. There the bytes are `CPX #$0C80` / `BNE CODE_C304C4` (E0 80 0C / D0 04), then `LDA #$0B` / `BRA CODE_C304C7`. I translated that X16 decode. The trace backs it up: CODE_C304C4 ran, and the "not run" marks are just misaligned addresses.
- CODE_C302A5: the SNES `PHP` is popped by the `PLP` in CODE_C30278 (unit137). Neither one produces code. C30278's RTL then returns in X8, so its translator has to clear the high bytes of d1/d2 there.
- CODE_C30371: the Y/X pointers loaded from `$23,x` / `$23` (hitbox data) are resolved through the local helper `CODE_C30371_dbptr`: below $8000 means low RAM, and $8000 or above means bank $80 ROM. Only carry is returned (C = X = SNES carry). The Z flag from the final PLX is not kept, and no caller uses it.
- CODE_C30371: `BIT.b $05` / `BIT.b $06` run in 16-bit mode, so V/N are bits 6/7 of the HIGH byte ($06 / $07, the copied `$14` flip bytes). I translated them as `btst #6` / `tst.b` on $06 / $07.
- CODE_C304A9, C30581, C3050B (PHP/PLP path): `SEP #$30` clears the high bytes of d1/d2 while keeping the CCR, using `move sr,d7` / `move d7,ccr`.
- CODE_C3058C/C30596: the SNES carry from `SBC $31` is still live across `LDA #$00` / `STA` / `LDA #$0C`. It is kept in d3 (`scc`).
- CODE_C30565: `BNE CODE_C305B0` (an RTL in unit139) is written as a local `rts`. `BCC CODE_C305AD` is `jmp` into unit139.
- CODE_C304E4 relies on CODE_C031DA keeping a5 (D) and d1. a4 is reloaded after the call.
