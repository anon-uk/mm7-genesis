# unit468 notes (shard c1, round 2)
Labels: C17B1F, C17B39 (+C17B50), C17B5D, C17B87 (+C17BB0), C17BB7 (+C17BCF), C17BD0 (+C17BD4 C17BEC C17BF8), C17BF9 (+C17C10), C17C11 (+C17C24), C17C31, C17C3A (+C17C3E), C17C43 (+C17C56), C17C57 (+C17C7D), C17C80 (+C17C9C), C17CEB, C17D2F, C17D32, C17D3A, C17D79 (+C17D92), C17DA0, C17DB0 (+C17DC7), C17DD6 (+C17DF2), C17DFE (+C17E02 C17E14), C17E15 (+C17E29 C17E2D), C17E2E (+C17E3F), C17E6C (+C17E80), C17E8A, C17EA2 (+C17EBD C17EC8 C17EE3 C17F01 C17F09 C17F1F C17F45). Tables DATA_C17B51 / C17C36 / C17D38 / C17DA6 _68k.
- **C17B87 ADC.w #$00B0 without CLC**: carry-in is whatever the previous frame / JSL C031DA left (not derivable). Treated as 0 (plain add). Only affects a 1-pixel boundary in the compare vs $08. Never run in the reference playthrough.
- **C17F01 `BIT.b $13` under A16**: V = bit 14 of the word at $13/$14 = bit 6 of $14, so `btst #6,$14(a5)` (not $13).
- **C17D79 / C17DB0 / C17E15 / C17EBD**: `BIT.b $14` (A8) then BVS/BVC -> `btst #6,$14(a5)`; moves of the immediate happen before the btst so Z is not clobbered.
- **C17F2D-C17F3E**: `CMP.b $39 / STA.b $39 / BEQ` -> old value loaded into d3, store, `cmp.b d3,d0`.
- C17C57 / C17C80 / C17E8A / C17EA2 treat C1083B's X as 16-bit (d1.w), pointer bytes at odd offsets via byte moves; each ends with the equivalent of SEP #$10/#$30 (andi d1/d2).
- C17C9F (between C17C80 and C17CB3) not in the stub list, not ported here.
- ROM table reads (DATA_80C435, C581, C587, C58C, C591, C5B6) are done through (a0,d1.w) with byte moves.
