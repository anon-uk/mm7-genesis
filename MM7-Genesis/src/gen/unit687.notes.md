# unit687 notes

- **CODE_C35A68**: `TAX` with A8/X16 copies the full d0.w (hidden B too); SEP #$10 right after clears the high byte, so only A8 matters. C35A9D is reached with X16 (BEQ) and X8 (fall-through): `SEP #$10` there emits andi.
- **CODE_C35920 / C35935 loop**: `DEY / DEY / BPL` on an 8-bit Y: loop ends when Y wraps to $FE (N set); d2 stays in the byte range.
- **CODE_C35D72 / C35D0F / C35DFE**: call CODE_C35EBC/C35ED8/C35EFF/C35F10/C35F2E/C35EC7 (translated in unit688).
