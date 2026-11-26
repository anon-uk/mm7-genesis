# unit159 notes

- `CODE_C03285` (`$C03300`): direct PPU write `STA.w !REGISTER_BG2AddressAndSize` (`$2108` = `$5A`, setting BG2 tilemap size to 32x64 for Stage Select) is skipped on Genesis (no `GEN_BG2SC` shadow exists; `d0` still receives `#$5A`). Paired with the `$59` restore in `unit160` (`CODE_C03552` / `CODE_C03730`).
- `CODE_C013BA` / `CODE_C014B5`: `$7EE000,x` is indexed with `d1.w` off `WRAM7E+$6000` (valid while `$CD < $8000`, matching `unit102`/`unit103`). `INC.b $78` at `$C013F7` runs in A16 and increments the 16-bit LE pointer at `$78/$79`.
- `DATA_C03275_68k`: 8-entry jump table copied from `../MM7-Disasm/MM7/Routine_Macros_MM7.asm` (`CODE_C03285`, `CODE_C0339A`, `CODE_C03403`, `CODE_C034CC`, `CODE_C034F6`, `CODE_C03526`, `CODE_C035B0`, `CODE_C0374B`).
