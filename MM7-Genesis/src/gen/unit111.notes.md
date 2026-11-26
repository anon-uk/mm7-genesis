# unit111 notes

- **CODE_C03BEC** (and C03BF1/C03BF8/C03C00/C03C05): writes VRAM through `$2118`
  directly. Translated up to the store, then traps at `$C03C05`. Only reachable
  from CODE_C03BDC, which is hand-written in `src/c0_misc.asm` and doesn't use
  it, so the trap should never fire. The loop tail after the trap
  (`CODE_C03C05_tail`) is kept for reference and can't be reached.
- **CODE_C03D7B**: sets the WRAM port address `$2181-$2183` to `$7E0760`.
  The `$2180` data writes are in CODE_C03E18/C03E03/C03E7C (unit112), which
  build the OAM buffer through that port. The WRAM port isn't emulated, so this
  traps at `$C03D9B`. **This is the per-frame OAM builder, so the trap fires on
  the first frame that draws sprites.** The rest of the routine is translated
  after the trap at `CODE_C03D7B_wram`. The integrator should remove the trap,
  keep the WRAM port address (`$7E0700 + $60`) somewhere that unit112's `$2180`
  translation can read, and fall through. `d0.b` at that point is `$7E` (from
  `LDA #$7E`).
- **CODE_C03C17**: `DEC $16` is `subq.b`, which also changes 68k C/X, while the
  SNES DEC leaves carry alone. No caller I checked uses carry after the call.
- **CODE_C03C1E / C03C3C / C03C5B**: `($10)` and `($10),y` with DB=`$C4` are
  turned into `SNESROM+$040000+ptr` by the local helper `CODE_C03C1E_ptr`.
  `($10),y` crossing into bank `$C5` carries naturally, which matches the SNES.
  `LDX #$C4 : PHX : PLB` leaves X = `$C4` (d1), and then `TAX` overwrites it.
- **CODE_C03C72 / C03C9E / C03CC4 / C03CBF / C03D64**: return carry by the
  convention. Off-screen (`STZ $0E`) returns C=1, and registered (`CLC`) returns
  C=0. `$1DC5` is odd, so it's read with byte moves. Object fields at
  `$05/$08(a5)` are also read with byte moves, because D alignment is unknown.
- **CODE_C03CE5**: `JMP (DATA_C03CEE,x)` uses a 68k table `DATA_C03CEE_68k`
  (6 entries). X = `$0F`, which must be even and below `$0C`, as on the SNES.
- **CODE_C03CFA..C03D54**: `TDC` is `a5.w - $8000`. Stores are byte-wise.
- **CODE_C03D68**: `$0BB3` is odd, so the clear uses byte stores. The exit
  registers are set to their SNES values: X=`$EE` (`$13EE` after `SEP #$30`),
  Y=0.

## Review

- Checked every instruction against `unit111.txt`: widths, odd addresses (`$1DC5`, `$0BB3`, object fields via
  byte moves), compare-carry inversions, the SEP #$10/#$30 high-byte clears, the jump table (matches
  `DATA_C03CEE` order), TDC (`a5 - $8000`), the `$0BB3` clear count and exit registers, and the OAM
  tail (`$0700/$0900` loops). No RAM-effect bugs found.
- **Fixed (CODE_C03C17):** the entry `andi.w` (SEP #$30) and `subq.b` (DEC $16) clobbered 68k C/X,
  while the SNES returns the caller's carry when `$16` doesn't reach 0. Eleven callers end with
  `JSL CODE_C03C17 / RTS`, so the carry can reach their callers. The routine now saves SR at
  entry and returns N/Z from the DEC with the entry C/X/V.
- **Fixed (CODE_C03C5B return flags):** the SNES returns C = carry of the last ADC (`ADC #3`, or
  `ADC $10` on the relative-pointer path; 0 on the C03C3C path, from the 16-bit ASL), N = 1, and
  Z = (old `$11` bit 7 clear), from TSB. The 68k `or.b` always returned C=0, Z=0. The carry is now
  tracked in `d4.b` and the CCR is rebuilt before `rts`. No current caller reads these flags right
  after the call. This is only for faithfulness.
- Left as is: the `$2118` trap (`$C03C05`, unreachable) and the WRAM-port trap (`$C03D9B`). Both
  follow the guide's hardware rule. The `$C03D9B` trap blocks sprites until the integrator
  emulates `$2180-$2183` together with unit112.
- CODE_C03D7B ends with PHP/PLP, so the SNES returns the caller's flags and the 68k returns
  different ones. None of its four callers reads flags after the call.
