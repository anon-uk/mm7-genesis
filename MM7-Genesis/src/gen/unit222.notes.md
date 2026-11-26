# unit222 notes

- `CODE_C3F647` (`$C3F695`): skipped direct SNES PPU write `STA.w !REGISTER_BG3AddressAndSize` (`$2109`, value `$08`).
- `CODE_C3F90F` (`$C3F923`): skipped direct SNES PPU write `STA.w !REGISTER_BG3AddressAndSize` (`$2109`, value `$08`).
- `CODE_C3F650` (`$C3F66C`): `PLA / RTS` in A16 mode drops the 2-byte SNES `JSR` return address to `CODE_C3F60D`; translated as `addq.l #4, sp / rts`.
- `CODE_C3F612`: returns with X16 on SNES (high byte of `d1`/`d2` already clear).
