# unit178 notes

- Jump tables populated from `../MM7-Disasm/MM7/Routine_Macros_MM7.asm`:
  - `DATA_C208FB_68k`: `CODE_C20905`, `CODE_C2091A`, `CODE_C2095B`, `CODE_C2099E`, `CODE_C209B1`.
  - `DATA_C209C9_68k`: `CODE_C209D1`, `CODE_C20A59`, `CODE_C20AB5`, `CODE_C20F14`.
  - `DATA_C209D6_68k`: `CODE_C209DC`, `CODE_C209F9`, `CODE_C20A02`.
- `CODE_C207F7`, `CODE_C2091A`, `CODE_C2095B`: `BIT $14` followed by `BVC`/`BVS` across loads/shifts translated with `btst #6, $14(a5)` right before each branch.
- `CODE_C20A02`: `LDA #DATA_81C318` / `DATA_81C318>>8` writes low/high bytes `$18`/`$C3` into `$2C`/`$2D`.
