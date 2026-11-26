# unit133 notes

- CODE_C2169E / CODE_C2167A: `JSL CODE_C30450` is followed directly by BEQ/BPL, so the port assumes the translated C30450 returns SNES N/Z in the 68k N/Z flags. `CODE_C15DB5` (PHP ... PLP; SEP/REP #$40) is assumed to return the SNES N/Z (from the caller's flags, i.e. C30450's result) and V in the 68k N/Z/V. Whoever ports unit130 (C15DB5) and unit138 (C30450) must keep that convention, or these branches break.
- CODE_C2167A: `CMP #$00 : BCS` is always taken; translated literally (`cmpi.b #0 / bhs`, also always taken), so the not-run C30450/BEQ/BPL path stays dead.
- CODE_C216B3: relies on CODE_C10889 (unit118) returning X16 in d1.w and Z set when a slot is found. TDC is `a5 - $8000`. 16-bit stores at `$3E(a5)` and `$3E,x` use byte moves (alignment unknown).
- CODE_C216D3: SEP #$10 (andi on d1/d2) comes between the LDA and the BNE, so the Z flag is retested with `tst.b d0` after the andi.
- CODE_C25436: `ADC #DATA_80ADB0` uses the SNES 16-bit value `$ADB0` literally (the DATA_ equate is a Genesis address).
- Jump tables DATA_C253FB, DATA_C254A6, DATA_C2551A are mirrored as `_68k` dc.l tables. Targets CODE_C25648, CODE_C25678, CODE_C254E9, CODE_C255C5 are not in any unit (never run in the reference playthrough), so they will be stubs. The same goes for CODE_C256F6 (jsr from not-run code).
- CODE_C25774 is assumed to return its result in carry (68k C = SNES C, convention); callers use bcc/bcs directly.
- CODE_C25574 loop: `CMP $0B83,x : BPL` uses the N flag of the 8-bit difference; 68k `cmp.b` N matches.
- CODE_C25607: `BCC CODE_C25645` goes out of the unit (unit134) as an inverted `bcs.s` + `jmp`.
- No hardware register access, no decimal mode.
