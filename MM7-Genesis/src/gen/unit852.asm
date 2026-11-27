; ---------------------------------------------------------------------------
; unit852: Bank $C3 object states CODE_C31CF6 and CODE_C31D52
;          (entries 7 and 8 of DATA_C31B21, dispatcher CODE_C31B06 in unit669).
; D = object (a5), A8 X8. JSR/JSL callees -> jsr, return by RTS.
; ---------------------------------------------------------------------------
CODE_C31CF6:
	tst.b	$03(a5)				; LDA.b $03 : BNE
	bne	CODE_C31D2D
	move.b	#$08, d0
	jsr	CODE_C31FF6
	move.w	#$0100, d0			; REP #$20
	STW	d0, $18(a5)
	move.w	#$0200, d0
	STW	d0, $1A(a5)
	move.b	#$31, d0			; SEP #$20
	jsr	CODE_C031DA
	move.b	#$30, d0
	moveq	#4, d1				; LDX.b #$04
	jsr	CODE_C0266F
	move.b	#$02, d0
	move.b	d0, $31(a5)
	move.b	d0, $30(a5)
	addq.b	#1, $29(a5)
	move.b	#$1F, d0
	move.b	d0, $37(a5)
	move.b	#$20, d0
	move.b	d0, $1C(a5)
	addq.b	#1, $03(a5)
CODE_C31D2D:
	jsr	CODE_C102A9
	tst.b	$17(a5)				; LDA.b $17 : BMI
	bmi	CODE_C31D39
	jsr	CODE_C03C17
CODE_C31D39:
	jsr	CODE_C10301
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_C31D4B
	move.b	#$10, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	clr.b	$29(a5)
CODE_C31D4B:
	subq.b	#1, $37(a5)			; DEC.b $37 : BMI
	bmi	CODE_C31D51
	move.b	$37(a5), d0
CODE_C31D51:
	rts

CODE_C31D52:
	tst.b	$03(a5)				; LDA.b $03 : BNE
	bne	CODE_C31D71
	move.w	#$02C0, d0			; REP #$20
	STW	d0, $18(a5)
	move.w	#$0300, d0
	STW	d0, $1A(a5)
	move.b	#$40, d0			; SEP #$20
	move.b	d0, $32(a5)
	move.b	#$13, d0
	jsr	CODE_C31FF6
	addq.b	#1, $29(a5)
	addq.b	#1, $03(a5)
CODE_C31D71:
	move.b	$32(a5), d0			; LDA.b $32 : BEQ
	beq	CODE_C31D81
	subq.b	#1, $32(a5)
	tst.b	$17(a5)				; LDA.b $17 : BMI
	bmi	CODE_C31DB4
	jsr	CODE_C03C17
	bra	CODE_C31DB4

CODE_C31D81:
	jsr	CODE_C102A9
	tst.b	$17(a5)				; LDA.b $17 : BMI
	bmi	CODE_C31D8D
	jsr	CODE_C03C17
CODE_C31D8D:
	jsr	CODE_C10301
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_C31DB4
	move.b	#$09, d0
	jsr	CODE_C31FF6
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	clr.b	$18(a5)
	clr.b	$19(a5)
	clr.b	$29(a5)
	move.b	#$20, d0
	moveq	#2, d1				; LDX.b #$02
	jsr	CODE_C0265B
	move.b	#$12, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C31DB4:
	rts
