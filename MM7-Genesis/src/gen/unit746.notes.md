# unit746 notes (CODE_C389FD..CODE_C38B8A)

- `CODE_C38A6F`: `LDA.w DATA_80C9A7,x` loads a 16-bit word in `A16` before `SEP #$30` and `XBA` at `CODE_C38A94`; both bytes are loaded into `d0.w` and `tst.b d0` preserves the high byte (`B`) for `ror.w #8, d0`.
- `CODE_C38A6F`: 16-bit index into `DATA_80C9A7` uses zero-extended `adda.l d1, a0` to avoid sign-extension.
- No direct hardware register pokes or traps in this unit.
