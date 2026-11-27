# unit753 notes (shard c3b, C3979B..C3A11E)
- All "not run". Widths from REP/SEP flow; fixes by hand after a scaffold pass.
- CODE_C397E2: `PHA ... PLA` pairs around SEC/SBC/CLC/ADC kept the original A in d4 (no calls in between).
- CODE_C39833 / C39AEC: `BIT.b $17 / BVC` -> `btst #6,$17(a5) / beq` (V = bit 6). CODE_C39BB8 `BIT.b $17 / BPL` -> `tst.b` (N).
- CODE_C39B0C loop: `ASL.b $1A` / `LSR.b $1A` are 16-bit memory shifts (A16); done through d3. The carry tested by `BCC` comes from `LSR A` (d0) only.
- CODE_C39B9E, CODE_C3A108: `TRB` emitted as `not.b d3 / and.b d3,mem` (Z not used afterwards).
- CODE_C3999D/C39B1F etc: 16-bit loads at odd absolute/indexed addresses ($1E15, $0005,x) are byte-wise.
- CODE_C3994A: `INC.w $0000` in A8 is an 8-bit INC (addq.b).
- CODE_C39AEC: JMP to CODE_C39BA0 from A16/X16 state; C39BA0 clears X high bytes (SEP #$30). `JSL CODE_C1086D / CODE_C1083B` are called as plain jsr and branch on Z; X (slot index) is used as d1.w.
- Jump tables DATA_C39BD9_68k, DATA_C39C59_68k, DATA_C39CB9_68k are new; targets C39BDD/C39BE9/C39C5D/C39C9E/C39CBD/C39CF4 are outside this unit.
