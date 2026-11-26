# unit750 notes (shard c3b, C3E606..C3F526)
- CODE_C3E9D4 : `STA.w !REGISTER_BGWindowLogicSettings` ($212A) at $C3EA27 is a PPU write by game code: trapped (`move.l #$00C3EA27,(TRAP_ADDR).l / jmp Trap`). Code after the trap in the same block is dead until the integrator handles it.
- CODE_C3EA6E..C3EC1F (wipe/iris HDMA table builder): `PHB/PHD/PEA 0/PLD/LDA #$7F/PHA/PLB` translated as push a5 / `lea (W).w,a5` (D=0) ... pop a5. PHA/PLB pair emits no code (DB only matters for the explicit $7Fxxxx absolute addresses, which are written as (SRAM7F+..).l). All 16-bit accesses to $7F:C0xx/C1xx are bytewise (odd offsets).
- CODE_C3EB1E: `LSR / STA.l / ADC.w #$0000` relies on LSR carry still live; carry kept in X (stores via move.b/ror/lea keep X) and used with addx.
- CODE_C3EBD4 and CODE_C3EBE6 `JSR CODE_C3EC20` (not ported here): returns A (16-bit); flags unused afterwards.
- Entry from CODE_C3E9D4 `JMP CODE_C3EA6E` with X16 vs fall-through are the same state (REP #$30 right at the label).
- Jump tables as in unit747.
- Unit is "not run"; widths come from static inference.
