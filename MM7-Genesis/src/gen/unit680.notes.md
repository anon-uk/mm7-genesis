# unit680 notes
- **C32001**: palette fade loop hand-reduced to per-channel arithmetic (the 16-bit ROR chain on scratch $0000/$0002/$0004 collapses to g=(m>>10)&1F, b=(m>>5)&1F, r=((m_lo+1)&1F, 0->1F); g,b decremented to min 0). Incoming/intermediate carry from ROR cannot reach any output bits (masked by AND #$1F). Scratch $0000-$0005 and $C9=$FF are written with the final values the original leaves. Loop does not process x=0 (BNE exits at x=0), same as original.
- **C31F7B/C31FD8**: `TDC` -> `move.w a5,d0 / subi.w #$8000,d0` (D value). Slot writes use byte moves (odd alignment).
- **C323C4**: `ADC.w #$0040` after plain `REP #$20` (no CLC). Carry at entry comes from the object-state dispatcher (JMP (table,x) after an index that was shifted left, so assumed C=0). Translated as plain add. Not verified (code never ran).
- **C32310/C32470 etc.**: `REP #$21` (carry clear) before ADC: plain add.
- **C324F8**: `TRB.b $14`/`TSB.b $14` with A=#$40 as and-not / or; Z not used. `BIT.b $37 / BMI` -> `tst.b $37(a5)`. `BIT.b $14 / BVC` -> `btst #6`.
- **C32538**: `CMP.b $08 / BMI` uses N of the 16-bit result; same on 68k (`cmp.w` + `bmi`).
- **C32562**: `CMP.w DATA_80B06D,x` is an 8-bit compare (A8); `bmi` = N of result.
- **C32418**: `LDX.b $39` in A16/X8 mode is an 8-bit load; d1 high byte stays 0.
- Calls to unported C3293B/C32951/C329CD etc. are plain `jsr`; carry-return from C3293B assumed `bcs` convention.
