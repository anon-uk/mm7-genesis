# unit861 notes (`CODE_D8BD50..CODE_D8C052`)

- Object-slot routines (`D` in `a5`, `DB = $80`, `A8 X8` unless switched by `REP`/`SEP`).
- `CODE_D8BDC2`: `$0BDF` is odd, loaded with `LDWB`. `CODE_C108C5` returns A8 X16 in `d1` with Z=1 when a slot is allocated.
- `CODE_D8BFCD`: `CODE_C30450` returns Z, N, and C directly; `beq` / `bpl` / `bcs` chain preserves flags cleanly.
- No direct hardware register accesses.
