; ---------------------------------------------------------------------------
; unit853: Bank $C3 object states CODE_C31DB5 and CODE_C31DC3
;          (entries 9 and 10 of DATA_C31B21, dispatcher CODE_C31B06 in unit669).
; D = object (a5), A8 X8. JSR/JSL callees -> jsr, return by RTS.
; ---------------------------------------------------------------------------
CODE_C31DB5:
	tst.b	$17(a5)				; LDA.b $17 : BMI
	bmi	CODE_C31DBF
	jsr	CODE_C03C17
	bra	CODE_C31DC2

CODE_C31DBF:
	jsr	CODE_C31EE7
CODE_C31DC2:
	rts

CODE_C31DC3:
	tst.b	$03(a5)				; LDA.b $03 : BNE
	bne	CODE_C31DDD
	move.b	#$15, d0
	jsr	CODE_C31FF6
	move.b	#$10, d0
	move.b	d0, $32(a5)
	move.w	#$0150, d0			; REP #$20
	STW	d0, $18(a5)
	clr.w	$1A(a5)				; STZ.b $1A (16-bit)
	addq.b	#1, $03(a5)			; SEP #$20 : INC.b $03
CODE_C31DDD:
	jsr	CODE_C03C17
	btst	#6, $17(a5)			; BIT.b $17 : BVC
	beq	CODE_C31DE9
	jsr	CODE_C102CD
CODE_C31DE9:
	jsr	CODE_C10301
	move.b	$25(a5), d0
	andi.b	#$08, d0
	beq	CODE_C31DF9
	clr.b	$32(a5)
	move.b	#$80, d0
	move.b	d0, $37(a5)
CODE_C31DF9:
	move.b	$32(a5), d0			; LDA.b $32 : BNE
	bne	CODE_C31E0A
	move.b	$17(a5), d0
	or.b	$16(a5), d0
	andi.b	#$7F, d0
	cmpi.b	#$01, d0
	bne	CODE_C31E0A
	jsr	CODE_C31EE7
CODE_C31E0A:
	rts
