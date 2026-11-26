# Translating MM7 65816 code to 68000

You are translating Mega Man 7 (SNES) routines into 68000 assembly for the
Genesis port, **by hand, instruction-faithfully**: the translated code must have
exactly the same effect on SNES RAM as the original (RAM layout is identical,
so a RAM dump of the port is diffed against the real game). Read
`../PORTING.md` first. Assembler: clownassembler, asm68k syntax.

## Input
`build/work/unitNNN.txt`: the original routines, each instruction annotated:

```
	LDA.w $0B73                ; $C00DA0 A8 X8 DB=80 D=0000
```
* `$C00DA0`: SNES address. `A8`/`A16`: accumulator width when it ran;
  `X8`/`X16`: index width. `A8/16` means both were seen (width depends on
  caller) — read the code to see why and handle both.
* `DB=..` data bank and `D=....` direct page, shown when they change. `??`
  means it varied between runs (e.g. D = current object): use the register.
* `not run`: never executed in the reference playthrough. Translate it anyway
  with the width that follows from the code (REP/SEP) — it may run later.
* A few blocks (listed in `build/work/WARNINGS.txt`) have unreliable addresses;
  for those, treat widths as hints.

## Output
`src/gen/unitNNN.asm` — translate **every** label in your unit, keeping the
label name (`CODE_C00DA0:`). Skip any label listed in
`build/work/already_ported.txt` (already hand-written; you may call it). Also
write `src/gen/unitNNN.notes.md`: anything uncertain, hardware access you
stubbed, patterns you weren't sure about (one bullet each, with the label).

Check your file compiles: `tools/check_unit.sh src/gen/unitNNN.asm`
(it assembles the ROM with only your unit; unknown labels become stubs).
Fix every error it reports. Do not edit any other file.

## Labels, calls, branches
* Local labels: use `CODE_C00DA0_name` style (globally unique). Do NOT use
  `.local` labels (the assembler's scoping misbehaves) or `@` labels.
* Calls/jumps to labels **inside your unit**: `bsr`/`bra`/`bxx` are fine
  (use `bra`/`beq` without `.s` unless you know it is short).
* Calls/jumps to anything **outside your unit**: `jsr`/`jmp` (absolute). The
  ROM is large; `bsr` can't reach.
* `JSR`/`JSL` → `jsr`; `RTS`/`RTL` → `rts`; `JMP`/`JML`/`BRA`/`BRL` → `jmp`/`bra`.
* Conditional branch to a label outside your unit: invert and skip:
  `bne.s .no / jmp FAR / .no:` (with unique label names).

## Registers
| 65816 | 68000 |
|---|---|
| A (low byte = A, high byte = B) | `d0.b` / `d0.w` |
| X | `d1` (`.b` in X8, `.w` in X16) |
| Y | `d2` |
| D (direct page) | `a5` = Genesis address of SNES `$00:D` = `$FFFF8000 + D` |
| scratch | `d3-d7`, `a0-a4` (never assume they survive a call) |

Callers rely on A/X/Y exactly as on the SNES. 8-bit operations must leave the
upper byte untouched (`.b` ops do) — the hidden B accumulator matters for
`XBA`, `TAX`/`TAY` in X16 with A8 (copies all 16 bits of d0), and 16-bit
`REP #$20` that follows. **`SEP #$10` (index to 8-bit) clears the high bytes
of X and Y**: emit `andi.w #$00FF,d1` and `andi.w #$00FF,d2` there (skip if
they are provably already clear). REP/SEP otherwise produce no code.

## Memory
RAM is the SNES byte layout, little-endian. Mapping:
* Direct page `$xx` with D=0000: `(W+$xx).w`. With D≠0 or `D=????`:
  `$xx(a5)`. `TCD` → `lea (W).w,a5 / adda.w d0,a5` (d0 16-bit, zero-extend
  first: `andi.l #$FFFF,...` via a temp). `PHD`/`PLD` → push/pop a5.
* Absolute `$xxxx` (`.w`): meaning depends on **DB**:
  * `$xxxx < $2000` with DB in `$00-$3F`/`$80-$BF`, or any `$xxxx < $8000`
    with DB=`$7E`: `(W+$xxxx).w`.
  * DB=`$7E`, `$xxxx ≥ $8000`: `(WRAM7E+($xxxx-$8000)).l`.
  * DB=`$7F`: `(SRAM7F+$xxxx).l`.
  * DB=`$80`-`$BF`/`$C0`-`$FF`, `$xxxx ≥ $8000`: ROM:
    `(SNESROM+((DB&$3F)<<16)+$xxxx).l`. If the operand is a `DATA_` label,
    just use the label: `(DATA_80E993).l` / `lea DATA_80E993,a0` (every
    `DATA_xxxxxx` is an equate pointing into the embedded SNES ROM).
  * `$2100-$21FF`, `$4200-$43FF`: hardware registers — see below.
* Long `$7Exxxx`: as DB=`$7E`. `$7Fxxxx`: `(SRAM7F+$xxxx).l`.
  Long ROM `$C4xxxx` etc.: `(SNESROM+$04xxxx).l` or the DATA_ label.
* Indexed `$xxxx,x`: base address register + `d1` index:
  `lea (W+$0500).w,a0 / move.b (a0,d1.w),d0`. Keep the index width (`.w`).
  For short-addressable bases you may use `$0500+W` only via a base register
  (68000 has no abs+index mode). Byte index offset may be up to 8 bits signed
  in `d8(an,xn)`, so fold constants: `move.b 1(a0,d1.w),...`.
* Indirect `($10)`, `($10),y`, `[$10]`, `[$10],y`: build the SNES pointer from
  RAM (little-endian bytes) and convert: `jsr GenSnesPtr` takes the 24-bit
  SNES address in `d0.l` and returns the Genesis address in `a0` (keeps d0 —
  but you need d0 for A, so save/restore it around the call). For `($10)` the
  bank is DB; for `[$10]` the bank is the third byte. If the pointer is
  known to always point into one place (e.g. bank `$80` ROM tables), you may
  compute directly: `SNESROM + addr` (bank `$80`).
* **16-bit loads/stores are little-endian.** Even address: `LDW`/`STW`
  macros (move + `ror.w #8`). Odd or unknown alignment (indexed): two byte
  moves (`move.b 1(a0),d0 / lsl.w #8,d0 / move.b (a0),d0`, and the reverse
  for stores with a temp). A 68000 word access at an odd address crashes —
  if alignment isn't certain, use byte moves.
* ROM tables of 16-bit words are little-endian too (bytes straight from the
  SNES ROM): read them byte-wise the same way.

## Flags — the dangerous part
* **68000 `move` (to registers AND memory), `clr`, `moveq`, `ext`, `swap`
  set N/Z and clear V/C.** 65816 `STA/STX/STY/STZ`, `PHA/PLx` (PL* sets N,Z),
  transfers (set N,Z), `INC/DEC/INX` (set N,Z only), `REP/SEP`, `BRA` do NOT
  touch carry. If the SNES code keeps a flag across such an instruction (e.g.
  `CMP / STA / BCC`, `LSR / STA / BCS`, `ADC / INX / BCC`), you must preserve
  it: test first and branch later via a scratch register, reorder the
  store after the branch decision, or save CCR with `move sr,d7` /
  `move d7,ccr`. Scan every branch: which instruction set its flag on the SNES?
* **Carry after compare/subtract is inverted.** SNES `CMP`/`SBC`: C=1 means
  no borrow (A ≥ M). 68000 `cmp`/`sub`: C=1 means borrow (A < M).
  So after `CMP`: `BCS` → `bhs`, `BCC` → `blo`. After a subtraction, SNES carry
  out = NOT 68k carry.
* `SEC / SBC #n` (the common case) → `sub` (no borrow in). `CLC / ADC #n` →
  `add`. Carry chains: `CLC/ADC/…/ADC` (multi-byte) → `add` then `addx`
  (68k X flag = carry for add). For `SBC` with a live carry from code you
  can't simplify, compute explicitly (the 68k X flag after `sub` is borrow =
  inverse of SNES carry; `subx` uses X as borrow, which matches).
* `ADC` without a preceding `CLC` uses whatever carry is live — find where it
  was set. (MM7 does this on purpose sometimes, e.g. after `ASL`.)
* Decimal mode (`SED`) — flag it in notes if you see it.
* `ASL/LSR/ROL/ROR` → `lsl/lsr/roxl/roxr`; for `ROL/ROR` the 68k uses the
  **X** flag as the bit shifted in, so make X equal the SNES carry first
  (after `lsr`/`lsl`/`add` X = C already; after `cmp` X is NOT changed!).
  Memory shifts (`ASL $10`) on bytes: `move.b`/shift/`move.b`, or `lsl.b`
  on the memory operand (68k memory shifts are word-only: use a register for bytes).
* `BIT $xx`: N = bit 7, V = bit 6 of memory, Z = (A & M) == 0. Translate by
  what the following branch uses (`btst #7`, `btst #6`, `and`-to-temp).
  `BIT #imm` only sets Z.
* `TSB $xx` / `TRB $xx`: `or.b d0,mem` / `not`+`and`; Z flag = (A & old M)==0
  if a branch follows.
* `INC`/`DEC` of A/memory: `addq`/`subq` (these DO change C and X on the 68k!
  watch for a live carry).
* `XBA`: `ror.w #8,d0` (N,Z from the new low byte: follow with `tst.b d0`
  if a branch uses them).

## Stack
* `PHA/PLA`, `PHX/PLX`, `PHY/PLY`: push/pop at the current width with
  `move.b`/`move.w` `-(sp)`/`(sp)+`. Note the 68000 keeps SP even: a byte
  push uses 2 bytes. That's fine unless the SNES code reads the stack with
  stack-relative addressing (`$01,S`) — translate those by computing the
  real 68k offset of the pushed value.
* `PHB/PLB`: data bank. Track DB statically (the annotations show it); emit
  no code unless DB is read back as data.
* `PHP/PLP` used to save/restore REP/SEP widths: no code. If flags (carry,
  zero) from before `PHP` are used after `PLP`, save CCR.
* `PHK`, `PEA`, `PER`, `PEI`: translate by meaning. `PEA $0000 / PLD` →
  `lea (W).w,a5`.
* Return-address tricks (`PLA/PLA` to drop the return address, `PEA addr-1 /
  RTS` to jump, `JSR`-then-pop to read inline data): translate by meaning.
  A 68k return address is 4 bytes (`addq.l #4,sp` drops one).
* **Yields.** `JSR CODE_C00114` (sleep 1 frame), `CODE_C00121` (sleep A
  frames), `CODE_C00109` (yield if frame over) may be called anywhere; they
  preserve X, Y and D (`d1`, `d2`, `a5`) but **not A** or scratch registers.

## Indirect code jumps
* `JMP (DATA_xxxx,x)` / `JSR (DATA_xxxx,x)` with a table of `dw CODE_...` in
  the disassembly: make a 68k table in your unit, `DATA_xxxx_68k: dc.l CODE_..`
  (one per entry, same order), then `move.w d1,d3 / add.w d3,d3 /
  lea DATA_xxxx_68k,a0 / movea.l (a0,d3.w),a0 / jmp (a0)` (or `jsr (a0)`).
  Leave the original DATA_ table alone (it still exists in ROM for data reads).
* Code addresses stored in RAM or read from ROM data (`JMP ($0010)`, `JML [$10]`,
  `PHA/PHA/RTS` dispatch, task entries in `$2C`): use `jsr GenCodePtr`
  (`d0.l` = 24-bit SNES code address → `a0`), then `jmp (a0)`. For a 16-bit
  pointer the bank is the current program bank (your routine's bank, e.g. `$C2`).
  `PHA/RTS` dispatch pushes address-1: add 1 first.
* Task entries are written to `$2C` as SNES addresses — keep doing that
  (the scheduler resolves them).

## Hardware registers
* **Multiply/divide**: `STA $4202` → `move.b d0,(HW_4202).l`;
  `STA $4203` → `jsr HwMul` (A = multiplier); `STA $4204/$4205` (16-bit
  dividend, little-endian halves) → write `HW_4204` (big-endian word: low byte
  to `HW_4204+1`, high to `HW_4204`); `STA $4206` → `jsr HwDiv`. Reads:
  `$4214/$4215` → `HW_4214` (big-endian word: `$4214` low = `HW_4214+1`),
  `$4216/$4217` → `HW_4216`. Mode 7 multiply: `STA $211B` (twice) →
  `jsr Hw211B` each; `STA $211C` → `jsr Hw211C`; reads `$2134-$2136` →
  `HW_2134` (long, big-endian: `$2134` = `HW_2134+3`, `$2135` = `+2`, `$2136` = `+1`).
  The SNES needs delay instructions before reading results; drop them.
* **APU ports `$2140-$2143`** (sound): writes → drop. Reads in a wait loop →
  treat the wait as satisfied. Note it in your notes file.
* **PPU/DMA registers written directly by game code** (outside the NMI):
  don't emulate them; call `jsr GenUnsupportedHw` is NOT available — instead
  write `move.l #$00XXXXXX,(TRAP_ADDR).l / jmp Trap` with the instruction's
  SNES address, and list it in your notes. The integrator handles these.
* `$4210`/`$4211`/`$4212` status reads, `$420x` enables in game code: note them.
* `WAI` → loop on `tst.b (W+$D4).w`; `STP` → trap.

## Style
* One 68k block per SNES block, same order, label first. Keep the SNES
  instruction as a short trailing comment only when the mapping is
  non-obvious (`; CMP $10 / BCC`).
* No optimisation that changes RAM effects. Removing dead flag/stack
  bookkeeping is fine. Don't add Genesis-specific behaviour.
* Correctness over speed; this pass is about faithfulness.

## Lessons from the pilot (follow these too)
* **Index registers in X8:** always push/pop X and Y as words (`move.w d1,-(sp)` /
  `move.w (sp)+,d1`), never bytes, so the zero high byte that X8 guarantees is
  restored (later code indexes with `d1.w`). Invariant at every routine entry
  and exit: in X8 mode the high bytes of `d1`/`d2` are 0.
* **The 68k X flag is your friend for carries.** `move`, `clr`, `tst`, `btst`,
  `ror`/`rol`, `lsl`/`lsr` by register… — `move`/`clr`/`tst`/`btst`/`ext`/`swap`
  leave X untouched, while `add`/`sub`/`addq`/`subq`/`neg`/shifts set it.
  So carry that must survive a store/load/DEC can ride in X (e.g. `add.w` …
  `move.b d0,mem` … `addx.b`). Write `DEC` of a known 0 as `move.b #$FF,..`
  when a carry is live.
* `move sr,dN` / `move dN,ccr` are fine on the 68000 (we run in supervisor
  mode) — use them to keep flags across a `PHP … PLP` or similar.
* **Carry / zero as a return value** (`SEC`/`CLC` then `RTS`, caller does
  `BCS`/`BCC`): on return the 68k **C and X both equal the SNES carry**
  (`ori #$11,ccr` = SEC, `andi #$EE,ccr` = CLC), so the caller translates
  `BCS` → `bcs`, `BCC` → `bcc` (same sense — it's not a compare result).
  Zero-flag returns likewise: 68k Z = SNES Z. Use this convention in every unit.
* **Branch targets outside your unit:** if a label isn't in your unit, check
  `grep -l LABEL build/work/unit*.txt` and `build/work/already_ported.txt`.
  If it is in neither and it's a small local block (branch target near your
  code), translate it yourself from `../MM7-Disasm/MM7/Routine_Macros_MM7.asm`
  (it was simply never executed in the reference run). Otherwise `jmp`/`jsr` it
  and it becomes a trap stub until someone ports it.
* Hand-written routines and their register effects: `CODE_C00114`/`C00121`/
  `C00109` (yields: keep d1, d2, a5; clobber d0, d3-d7, a0-a4);
  `GenSnesPtr` (clobbers a0 only); `GenCodePtr` (a0 + flags); `HwMul`/`HwDiv`
  (keep all data regs); palette loader `CODE_C008E8/F4/DC` and others in
  `src/c0_misc.asm` (keep d1, d2).
