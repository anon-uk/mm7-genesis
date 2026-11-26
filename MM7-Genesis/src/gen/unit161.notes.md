# unit161 notes

- `CODE_C03F63` / `CODE_C03F80` / `CODE_C03FD4` / `CODE_C03FF4`: internal labels of the sprite map walkers `CODE_C03F36` / `CODE_C03FA4` (already inlined in `src/gen/unit112.asm` and superseded by `GenMetaWalk` in `src/fastmeta.asm`). Translated faithfully here with `GenSnesPtr` for `($10)` and jumping to `CODE_C03F91` / `CODE_C04005` in `unit112.asm`.
- `CODE_C11019`: `LDA #DATA_81B89B` / `LDA #DATA_81B89B>>8` store the literal SNES low/high bytes (`$9B`, `$B8`) into `$2C/$2D(a5)`.
- `CODE_C120A5`: `CODE_C10893` (`unit118`) returns X16 in `d1.w` with Z=1 on success and Z=0 on failure.
- `DATA_C11013_68k`, `DATA_C12012_68k`, `DATA_C32B98_68k`: jump tables copied from `../MM7-Disasm/MM7/Routine_Macros_MM7.asm`.
- `CODE_C32AD6`: `CODE_C30450` (`unit138`) returns Z, C (SNES return-value carry), and N; inverted branches (`bne.s`/`bcc.s`/`bmi.s`) preserve CCR across the far jumps to `CODE_C32B23` and `CODE_C32AFF` (`unit162`).
