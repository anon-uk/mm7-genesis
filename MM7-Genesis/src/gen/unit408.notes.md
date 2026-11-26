# unit408 notes
- CODE_C058DB / C0595D: `PLA PLA RTS` drops the caller's return address (the JSR from CODE_C054AF) -> `addq.l #4,sp / rts`.
- CODE_C057C6: `TRB.b $14` with A16=$0040 -> andi.b #$BF,$14(a5) (only low byte affected). LDA #DATA_81B89B stores SNES value $B89B.
- CODE_C0581C: three 16-bit LE increments; Z from INC.w $00B0.
- CODE_C05838/C058DE: object table init at $1A00.. (X16, step $40); writes done as byte stores (alignment unknown/odd at +$0B, +$01).
- CODE_C05981/C05734/C0576D/C05838: D=0 via PHD/PEA $0000/PLD; PLD restored before final stores.
- CODE_C059EB..C05B2D: NOT defined here (defined in unit425 by another worker); this unit ends at C05981.
