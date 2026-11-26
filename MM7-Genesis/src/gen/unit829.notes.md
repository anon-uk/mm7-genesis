# unit829 notes (CODE_D8A0AF..CODE_D8A564)

- Object code, D = object slot (a5). Widths inferred: all A8 X8 unless REP in code.
- CODE_D8A0AF `STZ.b $18` in A16 -> `clr.w $18(a5)` (a5 is even so word access is safe).
- CODE_D8A202 / `PLA PLA RTL` -> `addq.l #4,sp / rts` (drops the caller's JSR return).
- CODE_D8A202 `LDA.b #DATA_80BC2F` / `#DATA_80BC2F>>8`: low/high byte of the 16-bit address stored at $23/$24.
- CODE_D8A2D3: `BIT $1A` in A16 -> `btst #7,$1B(a5)` (N = bit 15).
- CODE_D8A303 `STA.b $36` stores whatever C3024A leaves in A (d0.b).
- Jump-table targets left unported (they become stubs): DATA_D8A323 targets CODE_D8A331/A37E/A3A5/A3B9/A3D3/A3E3/A3E1, DATA_D8A40B targets CODE_D8A413/A480/A500/A54B, DATA_D8A58E targets CODE_D8A59E ... CODE_D8A7A3. Also CODE_D8AAD2, CODE_D8AB12 called via jsr.
- Defined extra: CODE_D8A103, A121, A134, A146, A156, A163, A16E, A172, A175, A247, A255, A26B, A27F, A289, A2A4, A2A5, A2CC, A2CE, A2E6, A57B, A57D.
- ADC/SBC without CLC/SEC: none.
