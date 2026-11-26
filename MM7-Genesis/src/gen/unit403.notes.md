# unit403 notes (`CODE_C01B1E..CODE_C01D13`)

- `CODE_C01CF3`: Original SNES debug viewer has `BIT.b $80` (direct-page `$80(a5)`, likely a typo for `BIT #$0080` in Capcom's debug tool). Translated faithfully as `LDW $80(a5), d3 / and.w d0, d3`.
- `CODE_C01BE7` & `CODE_C01C53`: Preserved Z flag across `SEP #$30` high-byte clears on `d1`/`d2`.
