# unit825 notes
- All jump-table targets (DATA_*_68k dc.l) not ported yet become stubs; I did not translate them (D89CFF, D89D6B, D89EEE.., D8A0AF.., D8A1A1.., D8A202.., D8A303.., D8ACF1..D8B842). Tables built from the ROM `dw` lists in the disassembly.
- CODE_D89D8B / CODE_D89DB9: no width annotation; assumed X16 (LDX.b $0C is an object pointer, `LDY.w #`, caller does REP #$10 before JSR D89DB9).
- CODE_D89DD4: D is set to $0C00/$19C0 then $0000 (a5 loaded accordingly); returns with a5 = W (D=0) like the SNES. $0C05/$19C5 words are odd-aligned: byte moves; INC/DEC x2 folded to +-2 (no flags used).
- CODE_D8ABB7: `LDA #DATA_80B2E6/BD15/B2EF` stored as literal SNES low words $B2E6/$BD15/$B2EF into $23/$24. Relies on CODE_C30450 returning N/Z/C in 68k flags. `BIT $17 : BVC` -> btst #6. TRB $14 with A=$0E -> andi.b #$F1.
- CODE_D8ABB7: after dispatch `SEP #$30` masks d1/d2, then LDX $29 clobbers d1 (as SNES).
- `INC.w/DEC.w abs` in A8 mode are byte ops (e.g. $0BCA, $0BE8).
