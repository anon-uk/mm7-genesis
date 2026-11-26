# unit174 notes

- `CODE_C16899`: Uses `DATA_C168A3_68k` jump table (5 entries: `CODE_C168AD`, `CODE_C168E4`, `CODE_C16924`, `CODE_C169C8`, `CODE_C169F0`).
- `CODE_C16998` and `CODE_C169E6`: `PLA / PLA` drops the 65816 return address to `CODE_C16899`; translated as `addq.l #4,sp`.
- `CODE_C16A3C`: Uses `DATA_C16A42_68k` jump table (3 entries: `CODE_C16A48`, `CODE_C16B19`, `CODE_C16C6C`).
- `CODE_C16A48`: `$7EFE6D` and `$7EFD6D` mapped to `WRAM7E+$7E6D` and `WRAM7E+$7D6D` (rotated bank `$7E`).
- No direct SNES hardware register accesses in this unit.
