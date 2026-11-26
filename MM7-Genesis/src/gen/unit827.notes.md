# unit827 notes
- Jump table targets (D8CFC6.., D8D543.., D8D637.., D8DB15.., D8E15C.., D8E7C3.. (Weapon Get/Dr. Light cutscene), D8EDB1.., D8EEC1..) not translated; they become stubs.
- CODE_D8E7B1 itself is only a dispatcher (state $01), nothing risky.
- CODE_D8D514: `BNE CODE_D8D4F9` done as inverted branch + jmp.
- CODE_D8D421: `SEP #$10` mask emitted only on the spawn path (X8 otherwise).
- CODE_D8DA66 / D8E09B rely on CODE_C30450 returning N/Z/C; D8E09B `BCC / JMP` keeps N intact for the following BPL.
- CODE_D8E082 calls CODE_D8E086 (unported, becomes stub).
- TSB/TRB with constant A done as `or.b d0` / `andi.b #~mask`.
