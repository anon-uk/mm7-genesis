# unit158 notes

- `CODE_C1494D`: after `JSL CODE_C30B49` (which preserves P via `PHP`/`PLP`), `SBC #$01FF` assumes C=0 from `CODE_C03C3C`, subtracting `#$0200` (2 bars of Rush Coil energy) from `$0B9A`.
- `CODE_C14E6D`: `PLA : PLA` drops the SNES 16-bit return address, translated as `addq.l #4, sp`.
- `CODE_C14E53` / `CODE_C14E6D`: `SEP #$20` does not alter Z, so `tst.w d0` tests the full 16-bit return value of `CODE_C144CF`.
