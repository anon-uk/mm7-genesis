# unit667 notes
- CODE_C35970: LDA.l $7EFE2E mapped to (WRAM7E+$7E2E).l. `LDX.b $34` read as 16-bit in the REP #$30 block, byte read of $0005,x done as two bytes (odd).
- CODE_C35970: TRB with A=$0E constant -> `andi.b #$F1,$14(a5)`.
- CODE_C35321/C35970: dispatch index X8 from byte $01; tables DATA_C35347/C3557A/C356BE/C3589B/C35A23/C35C66/C3509E _68k hold the contiguous dw run (length uncertain).
- CODE_C35ACC (called from C359E0) is not in this unit (stub).
- RTL routines (C35098, C35321, C35574, C356B4) end in plain rts.
