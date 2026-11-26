# unit164 notes

- `CODE_C331B3` / `CODE_C364B3`: `BIT $13` in A16 mode tests bit 14 of the 16-bit LE word at `$13/$14`, which is bit 6 of `$14(a5)` (`btst #6, $14(a5)`).
- `CODE_C364B3`: `ADC.w #DATA_80C76E` adds the 16-bit SNES address (`DATA_80C76E & $FFFF`) rather than the 68k ROM address, matching SNES RAM layout in `$23/$24(a5)`.
- `CODE_C364B3` / `CODE_C3A18B`: `LDA.l $7EFD4F` maps to `(WRAM7E+$7D4F).l`.
- `CODE_C330F9`, `CODE_C364B3`, `CODE_C3A1B1`: return with A16 (or A16/X16) matching the SNES disassembly; callers/dispatcher restore SEP #$30 as needed.
- Jump tables `DATA_C330F3`, `DATA_C331AD`, `DATA_C33239`, `DATA_C33277`, `DATA_C33293`, `DATA_C364A9` populated directly from `../MM7-Disasm/MM7/Routine_Macros_MM7.asm`.
