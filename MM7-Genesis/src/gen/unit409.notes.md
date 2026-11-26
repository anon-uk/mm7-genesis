# unit409 notes
- CODE_C06E7E: `SEC/SBC #0/CMP.w $0C08/SEP/LDA #imm/BCS`: carry from CMP must survive LDA #imm -> split into two paths (bhs).
- CODE_C06DD6/C06E33: JSL C30312 / C302D0 return carry; used with same-sense bcs/bcc.
- CODE_C06F95: XBA after JSL C1023D: uses ror.w #8 on d0 (hidden B = d0 high byte returned by CODE_C1023D must be meaningful).
- CODE_C07048: `JSR CODE_C074C6` returns X16 in d1 and Z; TDC -> move.w a5,d0 / subi.w #$8000.
- CODE_C06FAF/C06FD1: 16-bit SBC.w $1DC5 (odd address) via LDWB.
- CODE_C06E62: LDA.w $0C05 odd address -> LDWB/STWB.
- Table DATA_C06DD0 entries (C06DD6,C06DFB,C06E33) dispatch lives in CODE_C06DC6 (not in stub list, not translated).
