# unit183 notes

- Jump tables populated from `../MM7-Disasm/MM7/Routine_Macros_MM7.asm`:
  - `DATA_C21CF5_68k`: `CODE_C21CFF`, `CODE_C21D2B`, `CODE_C21D47`, `CODE_C21D92`, `CODE_C21D57`.
  - `DATA_C2280A_68k`: `CODE_C22812`, `CODE_C22967`, `CODE_C22A54`, `CODE_C22A5B`.
- `CODE_C21D92`: `PLA / PLA` drops the 16-bit return address of `JSR (DATA_C21CF5,x)` from `CODE_C21CB8`; translated as `addq.l #4, sp` (68k 32-bit return address).
- `CODE_C22864`: branches to `CODE_C228A0` and `CODE_C228B2` in `unit184` via `jmp`.
- Immediate 16-bit ROM offsets: `#DATA_80A849` (`$A849`), `#DATA_80A975` (`$A975`), `#DATA_80A990` (`$90`/`$A9`), `#DATA_80AA52` (`$AA52`), `#DATA_80AA56` (`$AA56`).
