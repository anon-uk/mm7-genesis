; unit474: CODE_C17C9F (last stub, hand-translated 2026-11-27)
; If $13 == 5 and $34 == 6 then $05 += 2 (object X, CLC first). A8, called by JSR from CODE_C173FB / C1741C.
CODE_C17C9F:
	move.b	$13(a5), d0
	cmpi.b	#$05, d0			; CMP.b #$05 : BNE
	bne	CODE_C17CB2_rts
	move.b	$34(a5), d0
	cmpi.b	#$06, d0			; CMP.b #$06 : BNE
	bne	CODE_C17CB2_rts
	move.b	$05(a5), d0			; CLC : LDA.b $05
	addi.b	#$02, d0			; ADC.b #$02
	move.b	d0, $05(a5)			; STA.b $05
CODE_C17CB2_rts:
	rts
