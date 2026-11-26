# unit830 notes (CODE_D8A7E2..CODE_D8B020)

- Object code, D = a5, A8 X8 unless REP.
- Jump-table targets left unported (stubs): DATA_D8A7F3 (CODE_D8A801..A91A), DATA_D8A953 (A957, A976), DATA_D8A9AD (A9B3, A9F3, AA28), DATA_D8ADD6 (ADE0, ADFE, ADF0, AE03, AE18), DATA_D8AE3B (AE45, AE50, AE69, AE6C, AE75), DATA_D8B02D (B035, B0AC, B11A). Helper calls left as jsr: D8AB12, D8AB31, D8AAC7(not used), D8B974, D8BA3F, D8BA6B, D8B9C1, D8B8F6, D8B913, D8B9DE.
- CODE_D8AA80 / D8AA61 / D8AAB3: `REP #$10` before `LDX.b $34` -> 16-bit word in d1; SEP #$10 -> `andi.w #$00FF,d1/d2`. In AAB3 the andi is done before `tst.b d0` because andi clobbers Z.
- CODE_D8AA80 `TDC` -> a5-$8000 (D value), `XBA` = `ror.w #8`.
- CODE_D8ACF1: `STX.w $0BE8` is 8-bit (X8); `STZ.b $1D` in A16 is two byte clears (odd address). The D8AD7D loop does PHD/TCD per slot: `a5 = W + X`.
- CODE_D8AEE4: `JSL C1023D` does PHP/PLP, so the caller's N flag (from CMP / LDX) must survive: wrapped with `move sr,-(sp)` / `move (sp)+,ccr`. The existing port of C1023D (unit117) does NOT preserve flags itself.
- No ADC/SBC without CLC/SEC except: CODE_D8ACF1 uses CLC/ADC (explicit). 
