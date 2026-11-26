# unit194 notes (`CODE_C2831A`..`CODE_C28622`)

- `CODE_C283E2`: `BIT.b $13` runs in A16 mode, so `BVS` tests bit 14 of `$13..$14` (bit 6 of `$14(a5)`). `LSR.b $3C` translated via register load/lsr/store.
- `CODE_C284D0` / `CODE_C28503` / `CODE_C28563`: these SNES routines only execute `SEP #$20` (not `SEP #$30`) after `JSL CODE_C1083B`/`CODE_C10893`, leaving X16 intact on exit.
- `CODE_C28592`: `ADC.w #$00B0` and `ADC.w #$00B8` have no preceding `CLC`; translated with `addx.w` using the live carry in X.
- `CODE_C28563`: `TDC` translated as `move.w a5, d0 / subi.w #$8000, d0`.
