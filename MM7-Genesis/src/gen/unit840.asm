; ---------------------------------------------------------------------------
; unit840: Bank $D8 object code CODE_D8B8E8..CODE_D8BAB2 (round-2 stubs)
; D = object slot (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_D8B8E8:
	moveq	#$08, d1			; LDX #$08
	move.b	(W+$00D2).w, d0
	andi.b	#$01, d0
	bne	CODE_D8B8F3
	moveq	#$0C, d1			; LDX #$0C
CODE_D8B8F3:
	move.b	d1, $33(a5)			; STX $33
	rts

CODE_D8B8F6:
	addq.b	#1, (W+$0BE9).w
	move.b	(W+$0BE9).w, d0
	cmpi.b	#$1E, d0
	bne	CODE_D8B907
	clr.b	$33(a5)
	jsr	CODE_C33060
	rts
CODE_D8B907:
	cmpi.b	#$20, d0
	bne	CODE_D8B912
	clr.b	(W+$0BE9).w
	move.b	#$08, d0
	move.b	d0, $33(a5)
CODE_D8B912:
	rts

CODE_D8B913:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	(W+$00D2).w, d0
	andi.b	#$07, d0
	bne	CODE_D8B953
	jsr	CODE_C1083B			; slot in d1 (X16), Z flag
	bne	CODE_D8B953
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x
	clr.b	$01(a0,d1.w)
	clr.b	$14(a0,d1.w)
	move.b	#$10, d0
	move.b	d0, $0A(a0,d1.w)
	jsr	CODE_C1023D
	andi.b	#$07, d0
	ori.b	#$E0, d0
	lea	(W).w, a0
	move.b	d0, $0B(a0,d1.w)
	LDW	$08(a5), d0			; REP #$20 : LDA $08 : STA.w $0008,x
	STW	d0, $08(a0,d1.w)
	jsr	CODE_C1023D
	andi.w	#$000F, d0
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; CLC : ADC $05
	subi.w	#$0007, d0			; SEC : SBC #$0007
	lea	(W).w, a0
	move.b	d0, $05(a0,d1.w)		; STA.w $0005,x (odd)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
CODE_D8B953:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_D8B956:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	(W+$00D2).w, d0
	andi.b	#$03, d0
	bne	CODE_D8B971
	move.b	#$1F, d0
	move.b	d0, (W+$000C).w
	clr.b	(W+$000D).w
	move.b	d0, (W+$000E).w
	clr.b	(W+$000F).w
	jsr	CODE_C10111
CODE_D8B971:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_D8B974:
	; PHP/PLP only save/restore register widths: no code
	move.b	$36(a5), d0			; REP #$20 : LDA $36 : AND #$00FF : BNE
	bne	CODE_D8B9BF
	LDW	$08(a5), d0			; LDA $08
	LDW	(W+$0C08).w, d3
	sub.w	d3, d0				; SEC : SBC.w $0C08
	addi.w	#$0020, d0			; CLC : ADC #$0020
	cmpi.w	#$0040, d0
	bhs	CODE_D8B9BF			; BCS
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$01, d0
	move.b	d0, $3A(a5)
	move.b	#$1A, d0
	move.b	d0, $35(a5)
	jsr	CODE_C1023D
	andi.b	#$1F, d0
	addi.b	#$24, d0			; CLC : ADC #$24
	move.b	d0, $36(a5)
	move.b	$0B(a5), d0
	moveq	#0, d1
	move.b	(W+$0BEA).w, d1			; LDX.w $0BEA : BEQ
	beq	CODE_D8B9AA
	addq.b	#1, d0				; INC A
CODE_D8B9AA:
	moveq	#0, d1				; TAX
	move.b	d0, d1
	lea	DATA_80BD0F, a0
	move.b	(a0,d1.w), d0
	moveq	#0, d2
	move.b	$29(a5), d2			; LDY $29 : BNE
	bne	CODE_D8B9B5
	lea	DATA_80BD12, a0
	move.b	(a0,d1.w), d0
CODE_D8B9B5:
	move.b	d0, $34(a5)
	jsr	CODE_C03C3C
	jsr	CODE_C30163
CODE_D8B9BF:
	rts

CODE_D8B9C1:
	cmp.b	$34(a5), d0			; CMP $34
	beq	CODE_D8B9CB
	move.b	d0, $34(a5)
	jsr	CODE_C03C3C
CODE_D8B9CB:
	rts

CODE_D8BA3F:
	; PHP/PLP: widths only
	move.b	$25(a5), d0
	andi.b	#$0C, d0
	beq	CODE_D8BA5D
	move.b	#$40, d0
	andi.b	#$BF, $14(a5)			; TRB $14
	LDW	$18(a5), d0			; REP #$20 : LDA $18 : EOR #$FFFF : INC
	neg.w	d0
	STW	d0, $18(a5)
	tst.w	d0				; BMI (N from the INC result)
	bmi	CODE_D8BA5D
	move.w	#$0040, d0			; LDA #$0040 : TSB $14 (16-bit; only $14 bit 6)
	or.b	d0, $14(a5)
CODE_D8BA5D:
	move.b	$25(a5), d0			; SEP #$20
	andi.b	#$01, d0
	beq	CODE_D8BA69
	clr.b	$1A(a5)
	clr.b	$1B(a5)
CODE_D8BA69:
	rts

CODE_D8BA6B:
	jsr	CODE_D8B8E8
	move.b	(W+$00D2).w, d0
	andi.b	#$01, d0
	bne	CODE_D8BAB0
	jsr	CODE_C1083B			; slot in d1 (X16), Z flag
	bne	CODE_D8BAB0
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x
	move.b	#$31, d0
	move.b	d0, $0A(a0,d1.w)
	clr.b	$0B(a0,d1.w)
	clr.b	$01(a0,d1.w)
	move.b	#$30, d0
	move.b	d0, $14(a0,d1.w)
	move.b	(W+$0BE9).w, d0
	cmpi.b	#$06, d0
	bne	CODE_D8BA98
	addq.b	#1, $0B(a0,d1.w)
CODE_D8BA98:
	LDW	$08(a5), d0			; REP #$20 : LDA $08 : STA.w $0008,x
	STW	d0, $08(a0,d1.w)
	jsr	CODE_C1023D
	andi.w	#$001F, d0
	subi.w	#$000F, d0			; SEC : SBC #$000F
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; CLC : ADC $05
	lea	(W).w, a0
	move.b	d0, $05(a0,d1.w)		; STA.w $0005,x (odd)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
CODE_D8BAB0:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts
