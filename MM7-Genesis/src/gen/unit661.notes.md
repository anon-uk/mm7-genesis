# unit661 notes (`CODE_C30931..CODE_C30C7F`)

- Clean hand-port of Mega Man state transition and damage helper routines (`CODE_C30931..CODE_C30C7F`).
- `CODE_C30C59` falls through to `CODE_C30C7F`, so both are kept together in `unit661`; `CODE_C30C7F` tail-jumps to already-ported `CODE_C30C4E`, and `BNE CODE_C30C57` returns directly (`CODE_C30C57` is `PLP/RTL`).
- No hardware accesses or caveats.
