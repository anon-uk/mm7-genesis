# unit220 notes

- No hardware register accesses.
- `CODE_C3DD23`: `LDY DATA_80DB2B,x` loads a 16-bit bank `$80` ROM pointer (`DATA_80DB3B`..`DATA_80DC0D`), indexed directly via `SNESROM + d3.l`.
- `CODE_C3DD9A`: `REP #$02` clears Z flag so caller's `BNE CODE_C3DD55` is taken; translated as `andi #$FB, ccr`.
- `CODE_C3DEF3`: writes parallax HDMA table in SRAM `$7FC000-$7FC051` and sets `$0920 = 1`. Note `CODE_C3DEF3` returns with X16 on SNES (with `d1 = $0000` or `$0020`, upper byte already 0).
- `CODE_C3ED92`: branches to `CODE_C3EDAF` jump into `unit221`.
