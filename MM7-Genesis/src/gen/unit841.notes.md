# unit841 notes
- D8D063..D8D139 pairs: check/set routines on flag bytes $0BA4/$0BA3/$0B97/$0B99; the `rts` labels (D8D06D, 080, 091, 0AB, 0BE, 0D1, 0E7, 0FD, 113, 127, 138) are defined here. The first half of the scaffold (repetitive pairs) was generated from a template and then read against the source; every pair was checked (mask: 063/06E=$20, 076/081=$80, 0A1/0AC=$10, 0B4/0BF=$40, 0C7/0D2=$01, 0DD/0E8=$02, 0F3/0FE=$04, 109/114=$08; the last four also `JSR D8D1D0`).
- Defines helpers D8D1C9, D8D1D0, D8D1DF, D8D1E7 (not stubs but called/jumped to; checked unique).
- CODE_D8D1DF: `PLA x4` drops two SNES JSR return addresses (2 bytes each) -> `addq.l #8,sp` (two 68k JSR levels: D8CF8A -> D8D002 -> table target), then JML C108EF. CODE_D8D1C9: `PLA PLA` drops one JSR level -> `addq.l #4,sp` before the RTS. Valid only if the 68k call depth matches the SNES (D8CF8A `jsr (a0)` -> D8D002 `jsr (a0)` -> target), as in unit827/832.
- CODE_D8D17D: `BIT.w $0C14` only for V (bit 6): taken after the data load; `REP #$21` clears C so both `CLC/ADC`s are plain adds; DATA_80BF96 words read byte-wise (LE).
- CODE_D8D155: JSL C03205/C30EE7/C309DC called with A8; C0C63 bit 6 test via btst on d0.
