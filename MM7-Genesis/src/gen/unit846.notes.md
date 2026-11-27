# unit846 notes (Weapon Get / Dr. Light's Lab cutscene bodies)
- All six dispatch targets of CODE_D8E7B1 (E7C3, E81B, E94A, E9C4, EA49, EAAC) plus every table target they use (E7D3/E809/E816, E831/E86F/E89C/E904, E8A7/E8D2/E8ED, E90F/E91F/E93B, E95C/E98F, E9D6/EA09) are defined here. Tables are `_68k` dc.l tables built from the disassembly (DATA_D8E7CD, E829, E8A1, E909, E958, E9D2).
- `PLA/PLA` unwinding (D8E86F, D8E93B, D8E98F, D8EA09): the SNES drops one JSR return address (2 bytes) so that the following RTS returns from the *dispatcher's caller*, skipping the dispatcher's `JSL C03A99 / C03C9E`. On the 68k: `addq.l #4,sp` then rts (after the JSL C108EF where the original calls it first). D8EA75 (EA49 path) has no PLA and returns normally.
- `BIT.w $0BE8/$0BE9/$0BEA/$0BEB` (A8) -> V = bit 6 of that byte (btst #6,(W+..)); `TRB` with A=$40/$80 -> andi.b #$BF/#$7F.
- CODE_D8E8D2: `INC.b $03` twice while A is 16-bit is a 16-bit INC ($03/$04). Done as addq.b #2 with carry into $04. `LDA $08 / BMI`: N of the 16-bit value.
- CODE_D8E831: `BMI CODE_D8E89C` after `LDA.w $0BE8` falls into the same dispatcher as the table entry; E88D is reached with A = 1 (stored to $0BE8) and from E8ED likewise.
- `LDX #n / JSL C008F4`: d1 carries X; the palette/gfx loader is a plain jsr.
- No ADC/SBC in this unit.
