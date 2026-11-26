# unit663 notes (`CODE_C31069..CODE_C31322`)

- `CODE_C31069` (`CODE_C310C3`, `CODE_C3114F`): Preserves exact carry shifted out of `ASL` into `ADC #$000A` / `ADC $0A` using `addx.w`. Uses `STWB` for odd-address `STA $1F` and byte-safe read for `LDA.l $7FE000,x : AND #$00FF`.
- `CODE_C311CF`..`CODE_C31322`: Multi-segment enemy/mid-boss AI; uses `WRAM7E+$6EFD` for `$7FEEFD` and `WRAM7E+$7E1F` for `$7EFE1F`. `DATA_C31329_68k` jump table references states in `unit664` and `unit665`.
