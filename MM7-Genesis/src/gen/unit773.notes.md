# unit773 notes
- CODE_C3E565/C3E598: carry clear on exit (CLC before the last EOR/STA); emitted `andi #$EE,ccr` before rts.
- CODE_C3E5B7 (not in stub list, local helper, translated): `ADC.w #$0888` without CLC; carry is from the 4th ASL of a value < $1000, so 0.
- CODE_C3E5DE: returns Z (set on spawn, clear if no slot); flags kept across the final SEP #$10 with move sr/ccr. DATA_80DC69 read as SNESROM+$00DC69.
- CODE_C3E25E/C3E292: no hardware access; CODE_C02CB5 args in $0000/$0002/$0004.
