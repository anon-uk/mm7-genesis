# unit540 notes (`CODE_C24145..CODE_C24700`)

- Skipped already-ported labels in range (`CODE_C2415B..CODE_C2425E`, `CODE_C242BB..CODE_C243DB`, `CODE_C24473..CODE_C2447F`, `CODE_C244B2..CODE_C245E3`).
- `CODE_C243DE`: `LDA #DATA_80ACAE / STA $23` translated as immediate 16-bit SNES address `$ACAE` stored little-endian to odd DP offset `$23`.
- No direct hardware register accesses in this unit.
