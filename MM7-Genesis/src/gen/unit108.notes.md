# unit108 notes

- **CODE_C02B47 / C02C20 / C02B6F**: pointers `($10)`, `($18)`, `($1C)`, `($20)` are 16-bit with DB=$7E. Mapped through local helper `CODE_C02B47_map` (`$FF0000 + (ptr ^ $8000)`), so both halves of bank $7E work. `ptr+Y` wraps at 16 bits; on the SNES a carry would go into bank $7F (not expected: `$20`/`$10` are low-RAM tables).
- **CODE_C02B47**: `[$E7],y` is resolved once per iteration with `GenSnesPtr` (24-bit pointer + Y as a long) and the four words are read at +0/+2/+4/+6. Y is left as y+6 to match the INYs.
- **CODE_C02B47 / C02C20**: the `ADC` without `CLC` after `ASL`/`LSR` use the 68k X flag (`addx`). In the closing `ADC $CD`, `$CD` is loaded before the shift, because building an odd-address word with `lsl` would destroy X.
- **CODE_C02B47 / C02C20**: 16-bit stores through the pointers are done byte by byte, because `$CD` (and so `$18`/`$1C`) can be odd.
- **CODE_C02D96 / C02DA6**: these are JSL entries with `PHP ... PLP`, and the traced callers use both X8 and X16. On exit I always clear the high bytes of d1 and d2 to keep the X8 invariant. An X16 caller gets X/Y that `CODE_C02F29` has already clobbered, so masking is probably harmless, but it is not certain.
- **CODE_C02DAE**: `DATA_81ADBA+x` is indexed with a zero-extended X (long add) to avoid `d1.w` sign extension.
- **CODE_C02DED**: the carry from `LSR` crosses `STA $04`, so it is kept with `move sr,d7` / `move d7,ccr`.
- **CODE_C02E19**: the "not run" path (BCC fall-through) is translated by its widths. Conditional exits to `CODE_C02E46` / `CODE_C02E54` (unit109) are inverted branches plus `jmp`; `CODE_C02E91` and `CODE_C02F29` are `jsr` (unit109).
- **CODE_C02B0A**: `PHD` pushes a5 even when it may be entered with D=0 (a5 undefined). It is restored unchanged, so this is harmless.

## Review
- Checked every instruction against unit108.txt. No real bugs found; no code changes made.
- Carry chains (C02B47 `ASL/ADC/ADC`, closing `ASL x3/ADC $CD/ADC #8`; C02C20 `ASL/ADC`, `LSR/ADC/ADC`, `ASL x5/ADC`): between each shift and its `addx` there are only `move`/`moveq`/`ror` (LDW) and `andi`, none of which change the 68k X flag. Correct.
- C02DED: `move sr,d7` / `move d7,ccr` around `STW` (whose `move`/`ror` would clear C) keeps the LSR carry for `BCS CODE_C02E54`. Correct.
- C02E19: `SBC $04` with 68k borrow; SNES `BCS` (no borrow) = 68k `bcc` -> `bcs.s` skip + `jmp CODE_C02E46`. Correct. The not-run path reads `$0E` as 16 bits (`$0F` is 0 from `STZ $0E`), as the SNES does.
- C02D96 / C02DA6 `PLP` masking of d1/d2: the only X16 caller (C3A2EA, unit143) does `REP #$20 ... SEP #$30` without reading X/Y, and C3DE97 (unit147) is X8, so the unconditional mask matches both traced callers.
- C02C20 leaves d1 alone (unit107 relies on X = $04 surviving the call). Correct.
- Stack: C02B0A pushes a5 (4 bytes) for PHD+PHB and pops it at C02B41; C02D96 pushes a5 for PHP+PHD+PEA/PLB and pops it before RTL. `PHA/PLA` in the loops are word pushes. Balanced.
- Pointer helpers keep a1/a2 (GenSnesPtr clobbers a0 and only restores d1), so the `[$E7],y` base in a1 survives the four `_stw`/`_inc` calls.
