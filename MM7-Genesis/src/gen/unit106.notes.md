# unit106 notes

- Dispatch tables: `DATA_C02480` / `DATA_C02468` are copied as `CODE_C0249A_tbl` / `CODE_C025C2_tbl` (not `DATA_xxxx_68k`) because unit105 (CODE_C0243A) already defines `DATA_C02468_68k` / `DATA_C02480_68k`; identical contents, either may be used.
- D = $1E10 routines (CODE_C02498, C024D4, C02530, C0260E): a5 = W+$1E10 is even, so odd dp fields ($05, $1F, $21, $27, $29, $2B, $2D, $33) use byte moves; even ones ($08) use LDW/STW.
- CODE_C02530: X16 index from $33 is used as `(W,d1.w)` (low RAM, DB=$80). Fine as long as X < $8000 (it is an object address).
- CODE_C02594: ADC $0B7F uses the carry from the second ASL (kept in the 68k X flag via addx.b).
- CODE_C0267D: `($14),y` with DB=$7E and `[$10]` are resolved per access through GenSnesPtr (local helpers `CODE_C0267D_p10` / `CODE_C0267D_p14y`); slow (512 calls in the clear loop) but faithful, including 24-bit wrap of pointer+Y. The `PHB/LDA #$7E/PLB` leaves $7E in A's low byte, overwritten right after (dead).
- CODE_C026D0: `ADC #DATA_CA5600` is written as `addi.w #$5600` (low 16 bits of $CA5600); bank byte `ADC #$CA` takes the carry via addx.b (STW's ror/move preserve X). `ADC $02` after `ASL` takes the ASL carry (addx.w).
- CODE_C026D0 (risk): `STA $7E2800,x` uses `(W+$2800)(d1.w)`; correct while X < $5800 (stays below $7E:8000). Larger X would wrap wrongly on the 68k; not expected for map sizes.
- CODE_C026D0: `INC $12` (A16, not run) is a 16-bit increment of $12/$13.
- No hardware registers, APU access or decimal mode in this unit.

## Review
- Re-checked every instruction against unit106.txt; no bugs found, no code changes.
- Dispatch tables match DATA_C02468 / DATA_C02480 in the disassembly (12 entries each); dc.l indexing via X*2 is correct for the even SNES byte offsets.
- Carry chains verified: CODE_C02594 `ASL/ASL/ADC $0B7F` (lsl.b sets X, move.b keeps it, addx.b); CODE_C026D0 `ADC #$5600` -> STW (ror/move keep X) -> `ADC #$CA` (addx.b), and `ASL/ADC $02` (addx.w after LDW).
- Branch flags verified: CODE_C0260E/C02631 `SBC/BEQ/BMI` and `CMP/BMI`/`CMP/BPL` use N/Z of the 16-bit result on both CPUs; DEX/DEY/DEC loops use subq/tst on the right width.
- Widths: SEP #$10/#$30 high-byte clears present (C02530, C025C2, C02655, C0265B, C0267D, C026D0); B accumulator preserved across the A8 loads (C02594, C026D0, C026B8).
- Odd dp fields at D=$1E10 all use byte moves; LDW/STW only on even addresses ($08, $1DC8, $00, $02, $04, $10, $12, $14, $18).
- Dead `LDA #$7E` (PHB/PHA/PLB) omitted in C0267D/C026D0; A is reloaded before any use.
