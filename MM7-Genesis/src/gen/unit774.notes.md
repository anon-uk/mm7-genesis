# unit774 notes
- CODE_C3F38D/C3F3BD/C3F1E2 are local helpers (not in stub list) translated here. ADC after ASL: carry out of the shifts is 0 (small values).
- CODE_C3F185/C3F1BD: carry clear on exit (CLC); `andi #$EE,ccr`. DATA_80DE10/DE18 read as SNESROM+$00DE10/$00DE18.
- CODE_C3F3DC: `LDA #$00 / XBA` -> `ror.w #8` (clears B); Z/N preserved across final SEP #$10 (Z=1 on spawn, from LDA #0; N set on early BMI exit).
- CODE_C3F370/C3F361: SEP #$30 emitted as andi on d1/d2 before the CODE_C02CB5 call.
