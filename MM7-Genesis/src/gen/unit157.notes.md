# unit157 notes

- `CODE_C143C7`: `REP #$21` clears carry before `SBC #$0017` at `$C14424`, so it subtracts `#$0018`; similarly `CODE_C14557` has `REP #$21` before `SBC #$00FF`, so it subtracts `#$0100`.
- `CODE_C144CF`: `CODE_C1454F` sets 68k C=X to SNES carry (`A >= $0030`) so `ROL $0006` translates via `roxl.w #1, d3` (preserving X across the `LDW` macro? Wait: `LDW` uses `move.w` + `ror.w #8` — `move.w` preserves X, and `ror.w` does NOT touch X! Double-checked: 68000 `ROR` leaves X unchanged!).
- `DATA_81B89B` (`$B89B`) and `DATA_81C176` (`$C176`) are written as 16-bit SNES addresses into `$2C/$2D(a5)`.
