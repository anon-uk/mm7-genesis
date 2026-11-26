# unit217 notes

- No hardware register accesses.
- `CODE_C3BC98`: `LDA.w #DATA_80D07C` stores the 16-bit SNES offset `$D07C` into `$23(a5)..$24(a5)` in little-endian order.
- `CODE_C3B8B1`: `CMP $1A / BMI` compares signed-style via bit 15 of `(d0 - d3)` (`cmp.w d3, d0 / bmi.s`), matching 65816 `CMP / BMI`.
