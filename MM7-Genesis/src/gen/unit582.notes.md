# unit582 notes (`CODE_C28428..CODE_C29634` unported islands)

- Covers all 8 unported islands between `CODE_C28428` and `CODE_C29634`:
  `CODE_C28428..CODE_C284CF`, `CODE_C286BB`, `CODE_C2895E`, `CODE_C28E55..CODE_C28F71`, `CODE_C29261..CODE_C2927A`, `CODE_C2945E..CODE_C29477`, `CODE_C295EC`, `CODE_C29634`.
- `CODE_C28438`, `CODE_C28E65`, `CODE_C28F04`, `CODE_C2927A`: 16-bit `$1D` accesses use byte-wise ops (`clr.b`/`LDWB`/`STWB`) because `$1D` is odd.
- `CODE_C28438`, `CODE_C28E88`: `TDC` translated as `move.w a5, d0 / subi.w #$8000, d0` (since `a5 = W + D`).
