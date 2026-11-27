# unit842 notes
- D8D983/989/98F/9A0/9B1: `CMP #n / RTS` returning flags. The only caller seen (unit833, `JSR (DATA_D8D965,x)` then `bcs`) uses carry; ported as SNES carry (A >= n) in 68k C/X (bhs -> ori #$11,ccr). Z/N are not returned; if another caller needs Z (equality) it must be re-checked.
- D8D995/9A8/9B7 `BIT.w $0BA4`: and.b into d3, Z only. D8D99E (SEC; RTS) defined here as the shared target.
- D8D9DC returns Y in d2 (unit833 uses `move.b d2,d0`); X in d1 as well.
- D8D9FC: `LDY.w $0000` with X16 (after C1083B) is a 16-bit read of $0000/$0001; $0001 was cleared, so a byte read equals it. LE word read of DATA_80C04E+1,y done bytewise; store to $001A,x bytewise (address parity unknown).
- Tables DATA_D8DB7A/DBF3/DC85/DD42 rebuilt as `_68k` dc.l tables (index = $03 value, dw -> 4 byte entries via x*2).
- D8DB80..D8DD6B: all targets of the tables are defined here (not just stub labels) because the tables jump to them. Fall-throughs kept: DBFF->DC1C, DC91->DCAA, DD48->DD58.
- D8DBB0: `CMP #$00` -> cmpi.b #0 then bne. `REP #$21` clears carry before ADC #$0080; `SEC / SBC #$0030` plain sub. D8DC1C: `REP #$21`, plain add.
- D8DCE1: after SBC the BPL uses 68k N from subq; the later BNE uses Z of the value in A (stores do not alter 65816 flags), done with tst.b d0.
- D8DCFF: A16 `LDA.w DATA_80C176,x / AND #$00FF` -> zero-extended byte read; ADC after CLC.
