# unit696 notes
- CODE_C3429C: BPL after SEP #$30 uses N of the second ASL result (STA/SEP do not change N): emitted `tst.w d0` just before the branch.
- CODE_C3429C: TSB.b $14 with A=$40 -> `or.b`; Z not used.
- CODE_C342D5/C342F8: BIT.b $14 -> `btst #6`; V set = bit 6 set.
- CODE_C343C4: stores #DATA_80BCBC = $BCBC to $23/$24 (odd address).
- CODE_C3434D: `jsr CODE_C34177 / rts` kept as written.
