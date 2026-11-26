# unit126 notes

- All routines assume D = $0C00 (a5 = W+$0C00) and DB = $80, as annotated.
- CODE_C12D50 / CODE_C12D76 / CODE_C12DF7: not in any unit (never run) but they are
  entries of the DATA_C12D46 jump table used by CODE_C12D39, so I translated them
  from the disassembly. DATA_C12D46_68k holds the 68k table (order: C12ED7, C12E41,
  C12DF7, C12D76, C12D50).
- CODE_C12C9B and CODE_C13040 are not in any unit; called with `jsr` (stubs until ported).
  CODE_C13040 drops its own return address (`PLA : PLA`) on success, so CODE_C12F41's
  `JSR C13040 : RTS` sequences rely on the C13040 port doing `addq.l #4,sp` there.
- CODE_C12F41: the early `RTS` (when $0BFF is negative) returns the caller's carry
  unchanged; I save/restore CCR around the `LDA $0BFF` so C/X survive. CODE_C1307B
  likewise keeps the carry from CODE_C130CD across `LDA #$0E : STA $75` before
  calling C12F41 (SNES `BCS` afterwards may see that carry).
- CODE_C12EF7 returns N from the 16-bit `SBC` in the 68k N flag (callers `BMI`); the
  callers that do `STZ $76` between the call and `BMI` (C12D7D, C12DF7) save CCR.
- CODE_C12DDE: `CMP #$BC : STZ $5F : BCC` — CCR saved around the `clr`.
- Carry returns follow the convention: C12FFE (`SEP #$31`) sets C+X, C12FFC (`CLC`) clears them.
  CODE_C108AC is assumed to return Z (68k Z = SNES Z) and d1.w = object address (X16).
- CODE_C1277B (unit124) is assumed to return in X8 with clean d1/d2 high bytes.
- 16-bit loads/stores through indexes ($0B82,y / DATA_80A072,y / $0005,x etc.) use byte moves.
- No hardware register access, no decimal mode.

## Review
- Went through every instruction in unit126.txt and the three jump-table targets (C12D50,
  C12D76, C12DF7) against the disassembly. No real bugs found; no code changes.
- Checked: every CMP/CPX → bhs/blo sense; the N flag from C12EF7 kept across `STZ $76`
  (C12D7D, C12DF7); the C flag kept across `STZ $5F` (C12DDE); `LDA $46 : LSR : LDA #imm : BCS/BCC`
  → `btst #0` with the right sense (C12E8E/C12DC5 use bne, C12E10 uses beq); the jump table
  (dw index ×2 → dc.l); little-endian 16-bit byte moves at $0B82,y / DATA_80A072 / $05,$08(D);
  SEP #$30 high-byte clears at C12FCF and C12FFE; the B accumulator kept by `move.b #$80,d0` after
  the 16-bit store.
- Checked the dependencies against existing ports: C108AC (unit118) returns Z=1 with d1.w = slot,
  and C=X=1 when no slot is free. C12A59 (unit125) returns Z from `move.b` of A. C1277B (unit124)
  clears the high bytes of d1/d2 on its X16 path.
- Still open (not this unit): the C13040 port must `addq.l #4,sp` on success and return C=X=0
  (C13001's carry). C12F41's early-RTS carry pass-through depends on the carry C130CD (unit127)
  returns.
