# unit148 notes

- CODE_D8EC37 / CODE_D8ECBD: `JSR (DATA_xxxx,x)` dispatch on `$02` translated with 68k tables `DATA_D8EC45_68k` (4 entries) and `DATA_D8ECCB_68k` (5 entries), copied from the disassembly. If `$02` ever goes past the table end (e.g. `$08` set in CODE_D8ED23 is index 4 = CODE_D8ED43, OK), behaviour would differ from the SNES.
- CODE_D8ED7F: relies on CODE_C1083B (unit118) returning 68k Z = SNES Z and X16 in d1.w; the `SEP #$10` at CODE_D8ED90 clears the high bytes of d1/d2.
- CODE_D8ED7F callers assume CODE_C1083B keeps a5 (D); it does in unit118.
- CODE_D8ECEB: `TRB $14` done as `andi.b #$BF`; A is still set to $40 as on the SNES. No branch uses its Z flag.
- No hardware register access in this unit.
