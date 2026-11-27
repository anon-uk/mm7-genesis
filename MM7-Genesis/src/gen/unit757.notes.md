# unit757 notes (shard c3b, C3BDE6-C3D5F2)
- CODE_C3BE14 / C3BE9A: `JMP (DATA_xxxx,x)` tables DATA_C3BE19_68k / DATA_C3BE9F_68k (2 entries each); targets (C3BE1D, C3BE86, C3BEA3, C3BEC5) are not in this unit and stay stubs.
- CODE_C3D504 loop (C3D560): JSL C1083B returns A8, X16; the following REP #$20 makes the loop-back iteration run with A8 again (callee sets SEP #$20). Y (loop counter) is used with `subq.b`; high byte of d2 is 0 (LDY #$07 in X8).
- CODE_C3D5CC: `BIT.b $1B / BMI` only uses N; translated as `tst.b $1B(a5)`.
- CODE_C3D59C: runs A16/X16 and returns in that state (original does the same, no SEP before RTS).
- CODE_C3D275: `CMP.w #$0060 / SEP / BMI` uses N of the 16-bit compare; `cmpi.w` gives the same N.
- CODE_C3D3E7/C3D437: after JSL C1083B the new slot index is in d1 (X16); SEP #$30 at C3D410/C3D462 clears d1/d2 high bytes.
- All ADC/SBC in this unit have an explicit CLC/SEC. No hardware register writes.
