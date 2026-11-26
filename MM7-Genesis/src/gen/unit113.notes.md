# unit113 notes

- **CODE_C04106 (WRAM port $2180)**: the four `STA.l $2180` writes are translated as
  byte stores to `W+$0700 + 4*$DC` (a1), taken from `$DC` at entry. This relies on an
  invariant from the disassembly: CODE_C03D7B sets the WRAM address to `$7E:0700 + 4*$DC`
  (with `$DC = $18`), and C04106 is the only code that writes the port during the OAM
  build (4 bytes, then `INC $DC`). No Genesis-only RAM is used. **Integrator:** unit111
  (CODE_C03D7B) should treat its `$2181-$2183` writes as no-ops under this convention; if
  another unit instead keeps a port pointer in RAM, it and this unit must agree.
- **CODE_C0414B**: `PLA : PLA : PLB : RTS` drops C04106's return address and returns
  from the calling piece-list routine (`addq.l #4,sp : rts`). The caller must not push
  anything on the 68k stack between its entry and the `bsr/jsr CODE_C04106` (C04018 /
  C0408C don't; unit112's C03F36 / C03FA4 must not either). A is set to `$40` (high byte
  of the SNES return address); from C03F36 the SNES would leave `$3F`. A is dead after
  (the caller chain reloads it), so this shouldn't matter.
- **CODE_C04018 / C0408C**: the `($10)` pointer (bank = DB = `$12`) is rebuilt with
  GenSnesPtr through a local helper `CODE_C04018_ptr` (keeps d0). C04106 also rebuilds
  it from `$10-$12`, which is equivalent since DB is `$12` for all callers.
- **C04018 / C0408C**: the 16-bit `SBC.b $1B` reads `$1B/$1C` (C03D7B clears `$1C`);
  read byte-wise (odd address). `BIT #$0080 / BEQ / ORA #$FF00` on a byte = `ext.w`.
- **CODE_C041D3, CODE_C0420B, CODE_C0424E, CODE_C0427D**: in no unit input (never run in
  the reference playthrough); translated from Routine_Macros_MM7.asm since they are
  targets of this unit's jump tables / branches. C041C3 and C0423C are also "not run".
- **CODE_C0423C / C0427D**: `LDA $002E,x` with X16 = `$0BD4` uses `(a0,d1.w)` with
  `a0 = W` (signed index); correct for X < `$8000` (it is an object address in low RAM).
- **CODE_C042CA**: `BCC CODE_C04312` jumps to unit114 (`jmp`), with X, Y = 2, A = `$00`.

## Review
- Checked every instruction against unit113.txt and, for the not-run blocks (C041D3/C041F0/C0420B/C0424E/C0426B/C0427D) and the three jump tables, against Routine_Macros_MM7.asm. Table order and entries match; offsets (x*2 into dc.l tables) are right. No faithfulness bugs found; no code changes.
- Carry handling verified: `LSR / STA $1B / BCC` and `ADC #4 / STA $10 / BCC` branch on the 68k C from `lsr`/`addq` before the store, and both paths store. `LSR $05 / ROR $15` and `LSR $1A / ROR $15` keep the carry in X across the byte moves. REP #$31 clears C, so `ADC $00` is a plain `add.w`; `CMP / BCS` -> `bhs` is right.
- `BIT #$0080 / BEQ / ORA #$FF00` after `AND #$00FF` (and after `EOR #$00FF`) is exactly `ext.w` of the (inverted) byte.
- WRAM port: in the whole disassembly `$2180` is written only by C04106 (four writes) and one unrelated `STZ` elsewhere; unit112 has no `$2180` writes, so the `W+$0700 + 4*$DC` convention holds. After the `$DC = $80` abort, a further C04106 call writes `$0900+` and aborts again, the same as the SNES port, since the offset is computed unsigned. **Integrator:** unit111's C03D7B still traps at `$C03D9B`; under this convention the trap can simply be removed (fall through to `CODE_C03D7B_wram`) with no port state to keep.
- C0414B stack contract agrees with unit112's notes (walkers push nothing). A = `$40` is wrong only for the C03F36 caller (`$3F`), and A is reloaded before use (as unit112's review confirms).
- a1 (port pointer) survives the `CODE_C04018_ptr` call because GenSnesPtr clobbers only a0.
