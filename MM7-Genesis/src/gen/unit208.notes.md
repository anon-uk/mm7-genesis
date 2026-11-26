# unit208 notes

- `CODE_C2FF33`: Effect object spawner (D = caller object in `a5`, DB = `$80`).
- `CODE_C30000` / `CODE_C30020`: 32-direction angle calculation (atan2 via `DATA_809449`). Preserves `a5` (D) on stack; `SEP #$11` sets X8 and carry=1 for initial `SBC $00`.
- `CODE_C301CB`, `CODE_C301E2`, `CODE_C302D0`, `CODE_C302EB`, `CODE_C30353`: Return SNES carry in both 68k C and X flags (`ori #$11,ccr` / `andi #$EE,ccr`).
- `CODE_C309EC`, `CODE_C30A11`, `CODE_C30A4A`, `CODE_C30AD3`, `CODE_C30BEC`: Player status/hazard helpers calling `CODE_C30FBA` (carry return).
- No direct hardware register accesses in this unit.
