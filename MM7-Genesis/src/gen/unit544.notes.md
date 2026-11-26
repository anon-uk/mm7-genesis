# unit544 notes (`CODE_C24DF3..CODE_C25046`)

- Kept `CODE_C25043`/`CODE_C25046` with `CODE_C25031` to avoid splitting the routine.
- `CODE_C24E28`: `SEP #$30` clears X/Y high bytes before `BPL`; performed `moveq #0,d1` / `andi.w #$00FF,d2` before `cmp.w` so N flag is preserved.
- No direct hardware register accesses in this unit.
