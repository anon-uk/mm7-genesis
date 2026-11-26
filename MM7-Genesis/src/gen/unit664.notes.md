# unit664 notes (`CODE_C31339..CODE_C315A6`)

- Continuation of multi-segment enemy/mid-boss AI (`CODE_C31339..CODE_C315A6`).
- `CODE_C314C6` reads 16-bit little-endian velocity vectors from ROM tables `DATA_80E893` and `DATA_80E813` byte-wise.
- `CODE_C31573` jump table `DATA_C3157B_68k` dispatches to `CODE_C31581` (this unit) and `CODE_C315A7`/`CODE_C315D2` (`unit665`).
