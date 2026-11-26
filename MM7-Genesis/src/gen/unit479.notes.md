# unit479 notes (`CODE_C160E0..CODE_C16383`)

- `CODE_C1624C..CODE_C162B2`: skipped (already ported in `unit151.asm`).
- `CODE_C160E0`, `CODE_C161A6`: jump tables `DATA_C160F5_68k` and `DATA_C161AB_68k` added.
- `CODE_C162B9`: `REP #$20` keeps X/Y in 8-bit mode, so `TAY`/`TAX` copy low byte with high byte 0; `CMP #$00B4` carry is tested before `STZ $0F` / `LDA #$08` via branch.
