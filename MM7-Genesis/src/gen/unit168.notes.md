# unit168 notes

- `CODE_C04FEC`: Uses `DATA_C04FF7_68k` jump table (4 entries: `CODE_C04FFF`, `CODE_C05174`, `CODE_C050F4`, `CODE_C05199`).
- `CODE_C04FFF`: Skipped direct PPU write to `$2107` (`!REGISTER_BG1AddressAndSize`, value `#$52`).
- `CODE_C050F4`: Skipped direct PPU write to `$2107` (`!REGISTER_BG1AddressAndSize`, value `#$50`).
- `CODE_C05199`: Skipped direct PPU writes to `$2107` (`!REGISTER_BG1AddressAndSize`, value `#$51`) and `$2108` (`!REGISTER_BG2AddressAndSize`, value `#$59`).
