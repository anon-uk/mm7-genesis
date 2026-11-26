# unit407 notes
- Direct-page ops (".b") under A16 are 16-bit: INC.b $02 in CODE_C05615 (A16), DEC.b $34 in C0564F, STZ.w $00BE in C0552F done as 16-bit LE.
- CODE_C0526B: loop never returns (BRA C05275). Calls CODE_C20000 / C30740 / C03D7B / C00114 each frame; D=$19C0.
- CODE_C052C1/C0552F/C05615: object init writes at X=$10C0/$11A0/$11C0 use swapped constants directly on (W+$10C0..).w (equivalent to 16-bit LE stores); d1 left = last X, d0 = last A as on SNES.
- CODE_C05615 / C0564F return in A16 (and X16 for C05615 d1=$10C0) exactly like the SNES (state leaks into C054B6 caller); d1 kept as 16-bit value.
- CODE_C0552F: `LDA #DATA_81C77F` stores SNES value $C77F (not the Genesis address).
- CODE_C054E9: STA.w $0002 scratch then `JSL C03C3C` with A = that byte.
- SRAM7F writes ($7FC000+): byte stores (a0 = SRAM7F+$C000); 16-bit LE words at odd offsets stored as two bytes.
- CODE_C054AF..: jump table DATA_C054C3 has 18 entries (twelve+ ... as in disasm).
