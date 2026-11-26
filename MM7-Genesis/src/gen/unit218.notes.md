# unit218 notes

- No hardware register accesses.
- `CODE_C3C6A8`: `REP #$21` clears C; `EOR #$FFFF / INC / AND #$03FF` leave C=0 on 65816, so `ADC #$FE7C` adds without carry.
- `CODE_C3C8C6`: trailing `BRA CODE_C3C8F5` jumps into `unit219`.
