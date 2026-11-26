# unit410 notes
- CODE_C072C8: PHP/PLP saves flags returned by CODE_C30450 (N,Z,C) -> move sr,d7 / move d7,ccr (d7 not preserved across calls but none occur in between).
- CODE_C0717B/C071B7: carry from CODE_C30371 preserved across `SEP #$10` (andi would clear C) using move sr,d7/move d7,ccr.
- CODE_C07456: Mode-7 multiply: $211B written twice via Hw211B, $211C via Hw211C, products read from HW_2134+2/+1. Reads/writes: $211B/$211C/$2135/$2136 (handled via helpers, no trap). `BCC` after SBC.w -> blo (borrow).
- CODE_C074D7: loop `DEX DEX BMI` executes once (as on SNES; X=$03FE -> $03FC positive).
- CODE_C074EA: `LDA#0/XBA/LDA/AND/EOR/XBA/TAX` leaves X = value<<8 (replicated). Carry chain `SBC #$2D / SBC.w $1DC8` via subi.b + subx.b. DB=$7F section (PHB/PLB) -> SRAM7F+$C000 base a0; D=0 inside via PHD/lea.
- CODE_C0736F: `LDA.w $1DC5/AND #$0F/BNE` has no effect (both paths join) -> omitted.
- CODE_C07281: LDA.w $0005,x/$0008,x with possibly odd X -> byte moves.
- CODE_C07338: relies on CODE_C10889 returning X16 + Z. CODE_C074C6 returns A=0/Z=1 on success.
- CODE_C07225: DATA_80E913 table read as 16-bit LE, ASL (add.w).
