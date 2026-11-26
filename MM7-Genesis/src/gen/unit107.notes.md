# unit107 notes (CODE_C0274D .. CODE_C02AA7)

- Added a local helper, `CODE_C0274D_p7e`. It maps a 16-bit SNES pointer in bank $7E to Genesis (`$FF0000 + (p ^ $8000)`). The pointer-indirect stores `STA ($18)` / `STA ($1C)` and the load `LDA ($20),y` (DB=$7E) use it. `($20),y` adds Y as a 16-bit sum, so a carry into bank $7F is dropped. This is assumed never to happen.
- CODE_C02A7F: `ADC.w #$7EE000` assembles to `#$E000` (16-bit A). The `ADC #$0004` and `ADC $18` carry chain after `ASL : ASL` rides in the 68k X flag (`lsl.w #2` then `addx.w`). The last `ASL x3 : ADC $CD : ADC #$0008` works the same way. `$CD` is loaded before the shift so that its byte-wise load cannot clobber X.
- CODE_C02A7F: all stores through `($18)` / `($1C)` are byte-wise, because `INC $18` makes the pointer odd. Each `INC` updates the pointer in RAM, the same as on the SNES.
- CODE_C02A7F: `[$E7],y` is resolved once per block with `GenSnesPtr` (the bank in $E9 comes from DATA_8091CD+2). The four words are then read at +0/+2/+4/+6 from that one pointer, so they are assumed contiguous (true for HiROM banks $C0+ and for low RAM). d2 ends as Y+6, like the SNES.
- CODE_C02A7F: `JSR CODE_C02C20` (unit108) runs with X = $04. The loop then relies on X still being $04. The port does not save d1 around the call, so the C02C20 translation must preserve d1 the way the SNES routine preserves X.
- CODE_C02A42: `PHB / LDA #$7E / PHA / PLB` emits only `move.b #$7E,d0`, because DB is tracked statically. PHD/PLD become a push and pop of a5.
- CODE_C027B6 / C028BC / C028EC / C029DC / C02A0C / C02A38: D=???? ($1DC0 or $1E10). Every D-relative 16-bit access goes through a5 and uses byte moves.
- CODE_C02800: D=$1DC0 is fixed, so even offsets use LDW/STW on a5. On exit, PLP to X8 clears the high bytes of d1/d2.
- CODE_C027B6: `BEQ / BMI` after a 16-bit `CMP` tests the N flag of the difference, not a signed compare. The 68k `cmp.w` gives the same N.

## Review
- I checked every instruction against unit107.txt and found no bugs, so the .asm file is unchanged.
- The carry chains in C02A7F are correct. `lsl.w #2` / `lsl.w #3` leave the last bit shifted out (bit 14 / bit 13) in X, which matches the carry after the second / third SNES ASL. Nothing between the shift and `addx` changes X: `moveq`, LDW (`move` + `ror`) and the byte `move`s leave it alone.
- `CODE_C0274D_p7e` maps $E000 to $FF6000 and $0100 to $FF8100. Both match the memory map (WRAM7E = $FF0000, W = $FFFF8000).
- `[$E7],y`: the pointers in DATA_8091CD are ROM (banks $CB/$CC). SNESROM is linear, so the +0..+7 reads are contiguous even across a bank boundary.
- CODE_C02C20 (unit108) never writes d1, so X = $04 survives the call.
- CODE_C0267D (unit106) sets its own d1/d2 before it uses them, so the A8/X8 entry state in C0274D is enough.
- BEQ/BMI in C027B6 use N/Z of a 16-bit `cmp.w`, the same as on the SNES. C02A4E's `CMP / BCS` becomes `bhs`, which is correct. The PLP and SEP #$30 exits clear the high bytes of d1/d2.
