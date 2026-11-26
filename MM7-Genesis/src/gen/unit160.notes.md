# unit160 notes

- `CODE_C03552` (`$C03565`) and `CODE_C03730` (`$C03742`): direct PPU writes `STA.w !REGISTER_BG2AddressAndSize` (`$2108` = `$59`, restoring BG2 tilemap size on Stage Select exit) are skipped on Genesis (no `GEN_BG2SC` shadow exists; `d0` still receives `#$59`). Paired with `$C03300` in `unit159`.
- `DATA_C035BE_68k`: 6-entry jump table copied from `../MM7-Disasm/MM7/Routine_Macros_MM7.asm` (`CODE_C035CA`, `CODE_C03631`, `CODE_C03696`, `CODE_C036ED`, `CODE_C03717`, `CODE_C03730`).
- `CODE_C036A9`: `CODE_C1083B` (`unit118`) returns X16 in `d1.w` with Z=1 on success and Z=0 on failure.
