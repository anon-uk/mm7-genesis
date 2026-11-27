# unit772 notes
- CODE_C39882: `BIT.w $0003` with A16 reads the word $0003/$0004; N = bit 7, V = bit 6 of the byte at $0004 (low byte of the A stored there). Emitted as btst on (W+$0004). Return flags (N/Z after INC or BIT) not reproduced; callers (unit763) ignore them. X8 assumed for TAX/LDX.
- CODE_C3B01D: PHP/PLP -> andi d1/d2 on both exits; carry set/clear by `ori/andi ccr`. CODE_C10050 returns count in d1 (<$100).
- CODE_C3B01D: `CMP/BEQ/BCS` pairs: equal falls through, greater goes to C3B09C.
- CODE_C38D16: CODE_C10893 returns X16; BMI after SBC and `CMP #$18 / BCS` translated as bmi/bhs.
- CODE_C3BA3B: LDX.b $0B in X8 (moveq then move.b).
