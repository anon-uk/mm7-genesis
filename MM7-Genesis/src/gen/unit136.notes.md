# unit136 notes (CODE_C29C39 .. CODE_C29E9D)

- CODE_C29C41: `STZ $2132 / $2133 / $2134 / $2131` (fixed color, screen settings,
  a write to read-only MPYL, color-math select) are direct PPU writes from game
  code. Trapped at `$C29C4B`. The rest of the routine is translated after the
  trap as `CODE_C29C41_hw` so the integrator can replace the trap with a jump/handler
  and fall through to it. This routine did run in the reference playthrough, so
  it will halt the port until handled.
- CODE_C29C96 / CODE_C29CE5: rely on `CODE_C2A01E` (unit137) returning SNES Z as
  68k Z (zero-flag return convention).
- CODE_C29D5F: `JSR (DATA_C29D8F,x)` uses a 68k table `DATA_C29D8F_68k` (6 entries,
  last one `CODE_C29EA1` lives in unit137).
- CODE_C29CEF: the `BNE` after `REP #$20` uses Z from `TAX` (8-bit); kept as the
  byte `move.b d0,d1`.
- CODE_C29E66: `SEP #$30` moved ahead of the CLC/ADC/CMP so the BCS flags come
  from the compare (no RAM effect).
- All 16-bit direct-page accesses are byte-wise because D is the object pointer
  (alignment unknown). `$1E37`/`$1E39` are odd, written byte-wise.
- CODE_C29E54 path (`STZ $1D / $1E`, not run) translated as byte stores (A8).
