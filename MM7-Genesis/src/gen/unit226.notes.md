# unit226 notes (Ladders)

- Ported all 45 blocks from `ref/cov_ladder.bin` (`build/work_ladder/unit226.txt` + `unit227.txt`):
  - `CODE_C11597`: Player state `$10` (climbing on ladder, shooting buster/weapons, jumping off, reaching top/bottom).
  - `CODE_C116BD` (`DATA_C116C2_68k`): Player state `$12` (climbing off top of ladder).
  - `CODE_C11724` (`DATA_C11729_68k`): Player state `$14` (climbing onto top of ladder going down).
  - `CODE_C126F4` / `CODE_C1273F` / `CODE_C12741` / `CODE_C12779`: Special weapon handling on ladder (carry-flag returns).
  - `CODE_C132EC`: Transition to player state `$12`.
- Alignment: `$05(a5)` and `$21(a5)` are odd offsets (`$0C05`, `$0C21`) and use `LDWB`/`STWB`; `$08(a5)`, `$4C(a5)`, `$58(a5)` are even.
- All callees are already ported; 0 new stubs introduced.
