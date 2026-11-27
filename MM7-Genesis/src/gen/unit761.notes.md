# unit761 notes (shard c3b, C3FD05-C3FF66)
- CODE_C3FD05: `TRB.w $0BC6` with A=$00FF clears only the low byte -> `clr.b (W+$0BC6).w`.
- CODE_C3FD8F: after JSL C10893 X is 16-bit; `TAY` therefore copies the full 16-bit A. B is 0 (slot found because 16-bit LDA was 0), so `andi.w #$00FF / move.w d0,d2`. Fail path (BNE) keeps Y unchanged then SEP #$30 clears d1/d2 high bytes.
- CODE_C3FD8F `INC.w $0000,x` is a 16-bit increment (REP #$30 precedes it).
- CODE_C3FE77: `LDA.l $7F8000,x` read from SRAM7F+$8000 word; TAY is 16-bit.
- CODE_C3FEE4: `JMP (DATA_C3FEED,x)` table DATA_C3FEED_68k (3 entries; targets stubs), entered A16 X8.
- All ADC have explicit CLC. No hardware register writes.
