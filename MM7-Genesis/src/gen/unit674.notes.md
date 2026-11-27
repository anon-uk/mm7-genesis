# unit674 notes
- Draft from a mechanical translator, then every unit read against the shard source and fixed by hand.
- Entry widths: AI-state routines reached via tables assumed A8 X8. C318E2/C3191A leave X16 on return (A8 X16), as the SNES code does (no SEP #$10 before RTS).
- **C31C39..C31C4B**: branches to C31C49/C31C50 are in unit675 (`jmp`).
- No hardware register access. $7F:EE00/EF00/EEFE accessed as (SRAM7F+...).l.
