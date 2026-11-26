# unit749 notes (shard c3b, C3DA84..C3E34A)
- CODE_C3DA84 (DOWN/RIGHT scroll): `ADC #$0180 / STA / BCC` - CCR saved after the add and restored before the branch (STW/ror clobbers C). `LDA.w $0C07` / `INC.w $0C09` are odd-address 16-bit accesses: byte moves. `INC.b $02` is 16-bit (A16), as in the original.
- CODE_C3E015: the disassembly shows `AND.w #$181F / ADC.b #$18` in A8 code; the bytes are `29 1F 18 69 18` = `AND #$1F / CLC / ADC #$18`. Translated that way.
- CODE_C3DE39: `LDA #$03 / BIT.w $00D2 / BNE` emulated as `move.b mem,d3 / and.b d0,d3 / bne`.
- CODE_C3DC66/C3DC6A: C3DC66 does `LDA #0 / BRA CODE_C3DC6C`; both share CODE_C3DC6C (defined here, also falls through C3DC6A).
- CODE_C3DD22/C3DCA1/C3DCA2 are bare RTS stubs.
- CODE_C3E307: A16 `STA $01` writes $01 and $02 (both bytes), done bytewise.
- Callers of CODE_C3DD23/C3DD56/C3DD59/C3DDBD are plain `jsr`; those labels are defined elsewhere (unit220 etc.) or are stubs.
- Unit is "not run"; widths come from static inference.
