# unit839 notes
- Table targets for the D8B194 / D8B3xx state dispatchers; each returns A (d0.b) = animation id for CODE_D8B9C1.
- CODE_D8B1C6/D8B1EF: `SEP #$21` sets C on return (translated as `ori #$11,ccr`); the caller (`JSR` then `JMP CODE_D8B9C1`) should not depend on it. X stays 16-bit on this path (C10893 returns X16).
- CODE_D8B1C6: `REP #$21` clears carry before `ADC #$0020` -> plain add.
- CODE_D8B201: `INC.w $00F2` while A16 is a 16-bit increment: done as byte inc + carry into $00F3. `STZ.w $00BE`/`$00BF` are 16-bit stores (clear BE,BF,BF,C0). `JSL C031DA` / `D88B00` called with A16 X16.
- CODE_D8B26A: `DEC.w $0BF0` (A16) done as LE byte dec with borrow; the BCC after `CMP.w $0BF0` taken => carry clear into the `ADC #$0004` at CODE_D8B28B (plain add); BCC not taken before `SBC #$005A` => carry set (plain sub).
- CODE_D8B2CD/B31C: `$7FC0xx` byte writes into SRAM7F (byte access on 16-bit SRAM assumed fine; same as other units).
- CODE_D8B31C: `SBC.w $0BE8` after SEC; SNES BCS (no borrow) -> `bcc` after `sub.b`. `ADC` preceded by CLC; BCC -> `bcc`.
- CODE_D8B378: the `BNE` after `DEC.w $00C0` uses Z of the last decrement only.
- Any JSL with `Y` argument (C00791, C0076F) gets d2 = Y.
