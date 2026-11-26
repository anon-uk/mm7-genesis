# unit500 notes
- Covers unported thunks in `CODE_C2010C..CODE_C201C0` plus `CODE_C20369..CODE_C20482`, `CODE_C20572..CODE_C205B1`, `CODE_C205D8..CODE_C205F9`, `CODE_C20EB8..CODE_C20F34`, `CODE_C21031`, `CODE_C2108C..CODE_C21090`, `CODE_C215E4..CODE_C215EA`.
- `CODE_C205A6`: `BRA CODE_C205CD` translated as `jmp CODE_C205CD` since `CODE_C205CD` is already ported in an earlier unit.
- `CODE_C21031`: entered in X16 mode via `DATA_C20F87` dispatch from `CODE_C20F58`; reads odd address `$0BDF` via `LDWB` and restores X8 invariant (`andi.w #$00FF, d1/d2`) at `SEP #$30`.
- `CODE_C21090`: boss defeat explosion spawner (`TDC` = `a5 - $8000`). No hardware register pokes in this unit.
