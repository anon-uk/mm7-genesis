# unit785 notes (`CODE_C3CE89..CODE_C3D0AC`, `CODE_C3D218..CODE_C3D240`)

- Skips `CODE_C3D0B5..CODE_C3D217` (already ported in `unit146`/`unit219`).
- `CODE_C3D038`: `PLA / PLA` drops the `JSR (DATA_C3CF8C,x)` return address (translated as `addq.l #4, sp`).
- `CODE_C3CE89` / `CODE_C3CEFE` / `CODE_C3CFEE` / `CODE_C3D019`: writes colour-math RAM mirrors `$00BC-$00C0`.
