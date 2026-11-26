# unit153 translation notes

- `CODE_C046A7` (`$C046A9`-`$C046AC`): disassembly bug in `MM7-Disasm` where `CPX.w #$B008 / PHP` (`E0 08 B0 08`) was disassembled in X16 instead of X8 mode. In X8 mode those bytes are `CPX.b #$08` (`E0 08`) followed by `BCS +$08` (`B0 08` -> `$C046B5`, `LDX.b $2B`). Translated as `cmpi.b #$08, d1 / bhs.s CODE_C046A7_check_b`, matching the outward search loop in `CODE_C0468E`.
- `CODE_C04A00` (`$C04A09`): `LDY.b #$9E` uses `moveq #0, d2 / move.b #$9E, d2` (not `moveq #$9E, d2` which would sign-extend to `$FFFFFF9E`) to keep the X8 zero-high-byte invariant.
- `CODE_C049A0`: `MVN $00, $7F` restores `$0200` bytes from `$7F:A100-$A2FF` (`SRAM7F+$A100`) back to `$00:0300-$04FF` (CGRAM buffer).
- `CODE_C04A39`: direct PPU/DMA hardware access (`$2115`, `$2116`, `$213A`, `$4300-$4306`, `$420B`) copying `$2000` bytes from SNES VRAM word address `$5000` into `$7F:8100-$A0FF` when opening the pause menu (paired with `CODE_C04A6C` on pause close). Stubbed with `TRAP_ADDR = $00C04A3B` + `jmp Trap` for integrator handling.
