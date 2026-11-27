# unit677 notes
- **C33577, C3361D**: `PLA : PLA` (A8) drops the JSR return address -> `addq.l #4,sp`, then `jmp CODE_C108EF` (JML). C3361D: REP #$21 clears carry before `SBC.w #$001F` -> folded as `subi.w #$0020`.
- **C3350E**: `SEP #$30` after CODE_C10893 (returns X16): clears d1/d2 high bytes (added by hand; the draft omitted it).
- **C335FE**: `REP #$21`: carry clear for `ADC.w $1DC8`; plain add.
- **C32F77**: `JSR C32F7B / RTL`: ported as jsr + rts.
- **C333EA**: `JMP (DATA_C333EF,x)` dispatcher, table copied as DATA_C333EF_68k.
- **C333A0, C335C6**: `LDA.w #DATA_80BBxx / STA.b $23` stores the 16-bit address ($BB24 / $BB28), bank 80 pointer.
- **C334C5**: `LDA.w DATA_80BB34+$01,x / BPL`: N from the byte load (move.b sets N).
