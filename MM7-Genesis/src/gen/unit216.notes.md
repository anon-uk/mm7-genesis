# unit216 notes

- No hardware register accesses.
- `CODE_C3B342`: `LDY DATA_80D018,x` loads a 16-bit bank `$80` ROM pointer (`DATA_80D022`..`DATA_80D036`), indexed directly via `SNESROM + d2.l`.
- `CODE_C3B59D`: `BIT $13` in A16 mode tests V = bit 14 of `$13..$14`, which is bit 6 of `$14(a5)`. Trailing branches to `CODE_C3B619` and `CODE_C3B61F` jump into `unit217`.
