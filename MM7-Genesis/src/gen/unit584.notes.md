# unit584 notes (`CODE_C2A38E..CODE_C2A698`)

- Odd 16-bit accesses (`$0C05`, `$1E37`, `$1E39`, `$1E43`, `$05`, `$1F`, `$21`, `$35`) translated with `LDWB`/`STWB`.
- `CODE_C2A67D` returns Z flag (`LDA #$01` / `LDA #$00`) tested by callers (`BEQ`); preserved via `move.b #$01, d0` / `moveq #0, d0`.
