# unit207 notes

- `CODE_C2EB9A`..`CODE_C2ED4B`: Boss projectile/effect helpers (D = `$19C0`, DB = `$80`).
- `CODE_C2EBB4`: `TDC` translated as `move.l a5, d0 / subi.w #$8000, d0` to recover the 16-bit SNES direct page offset.
- `CODE_C2FDD5`..`CODE_C2FF32`: Falling/breakable block object (D = object slot in `a5`, DB = `$80`).
- Added 68k jump tables `DATA_C2FDDA_68k`, `DATA_C2FE1B_68k`, `DATA_C2FE26_68k`, `DATA_C2FE5E_68k` from `Routine_Macros_MM7.asm`.
- `CODE_C2FDDE`: `LDA.w #DATA_80BC26` stored as 16-bit SNES offset `#$BC26` into `$23(a5)` (hitbox pointer in bank `$80`).
- No direct hardware register accesses in this unit.
