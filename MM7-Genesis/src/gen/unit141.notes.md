# unit141 notes

- CODE_C33AB2: `LDA ($0C),y` uses bank DB=$80 + 16-bit pointer at $0C + Y, resolved via GenSnesPtr (pointer is the parent object, expected in low RAM).
- CODE_C33920 / CODE_C3394D: the identical SNES tails (from `REP #$20 : LDA $05` to `STA $000C,x`) are shared through the local label `CODE_C3394D_common`; C33920's own failure path keeps its `CODE_C3394A` label. RAM effects are the same.
- CODE_C33820: `LDA #DATA_81D0B2` stores the low 16 bits ($D0B2) into the object's $2C/$2D as a SNES address (object code pointer, left as SNES data).
- CODE_C337F7: entered with D=???? (called from table in C3384C with D=1A00 and from C33B00 with D=1A80); it only uses absolute addresses and X from CODE_C1083B, so a5 is not needed.
- CODE_C33B23: table targets CODE_C33B5B .. CODE_C33BFA belong to unit142 (stubs until that unit is integrated).
- DATA_C33871 / DATA_C339CE: 64-entry tables indexed by `$F2*2` (8-bit ASL); copied as 68k `dc.l` tables in the same order.
- No hardware register access in this unit.
