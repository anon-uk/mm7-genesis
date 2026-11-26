# unit175 notes

- `CODE_C16C01`: Preserved carry returned by `CODE_C30371` across `SEP #$10` (`andi.w #$00FF,d1/d2`) via `move sr,d7` / `move d7,ccr` before `bcc.s CODE_C16C43`.
- `CODE_C16CAB`: Emitted `SEP #$10` (`andi.w #$00FF,d1/d2`) before `move.b #$01,d0` so `Z=0` is preserved for caller `CODE_C16ABF` (`BNE CODE_C16ACB`).
- No direct SNES hardware register accesses in this unit.
