# unit450.notes.md (CODE_C10000..CODE_C10A45)

- `CODE_C100A0` / `CODE_C100AF` / `CODE_C100E1`: `PLP` at `CODE_C100E1` restores X8 (`andi.w #$00FF,d1`/`d2`), matching `CODE_C1000F` in `unit170.asm`.
- `CODE_C10155`: Branches to `CODE_C10179` in `unit117.asm`, which returns X16 (`d1.w` = new object slot) + carry in C/X, matching `CODE_C10148`'s X16 caller expectation.
- `CODE_C101BC` / `CODE_C101F3`: Call `CODE_C10185` (`unit117.asm`) then clear high bytes of `d1`/`d2` while preserving C/X carry so X8 callers keep the X8 invariant.
- `CODE_C108FC` / `CODE_C1091D` / `CODE_C1093E` / `CODE_C1095F` / `CODE_C10980`: Pool clear loops operate on even base/step addresses (`$19C0/$40`, `$16C0/$30`, `$10C0/$20`, `$1E60/$10`, `$0CC0/$40`); `a5` is left untouched (equivalent to `PHD`/`PLD`) and `d1`/`d2` high bytes are cleared at exit (`PLP` to X8).
