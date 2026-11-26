# unit411 notes
- CODE_C07701: `LSR.b $0B` + BCC: carry saved with move sr,d7 across the store.
- CODE_C078A5: `CMP / LDA #2 / BCC / LDA #$FFFE`: carry preserved by branching before the loads.
- CODE_C07902: `JSL CODE_C10893` returns A8 X16 (X = new object address) and Z; after it the code (INC.w $0000,x, LDA.b #$04) is A8 even though the annotation says A16. `LDA #0/XBA/LDA $0F/TAY` -> ror.w #8 trick so d2 high byte = 0.
- CODE_C07902/C0783B/C077E3: odd-address 16-bit stores to $1DC5/$1E39/$0C05 via STWB.
- CODE_C0783B/C0799F: CODE_C0397E called with D = object (a5), unlike other callers that set D=0 first.
- CODE_C0799F: LDX $0F is X8.
- CODE_C07A5E: TSB.w $0BA5 -> or.b d0,mem.
