; ---------------------------------------------------------------------------
; unit695: Bank $C3 boss state tables (shard c3a), jump-table targets of
;   DATA_C34026 (CODE_C34034..C340EE) and DATA_C34121 (CODE_C34137..C34216).
; D = current object (a5), DB = $80, A8 X8.
; ---------------------------------------------------------------------------

CODE_C34034:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	d0, $29(a5)
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	addq.b	#1, $3B(a5)
	rts

CODE_C34041:
	jsr	CODE_C102A9
	LDW	$1A(a5), d0			; REP #$21 : LDA $1A
	cmpi.w	#$0500, d0
	move	sr, d4				; carry of the CMP is live into the ADC
	bmi	CODE_C34053			; BMI: N of the 16-bit result
	move.w	#$0500, d0
	STW	d0, $1A(a5)
CODE_C34053:
	andi.w	#$0001, d4			; 68k C = borrow
	eori.w	#$0001, d4			; d4 = SNES carry after CMP
	LDW	(W+$1DC8).w, d0
	add.w	d4, d0				; ADC.w #$0050 with the CMP carry
	addi.w	#$0050, d0
	LDW	$08(a5), d3
	cmp.w	d3, d0				; CMP.b $08
	bhs	CODE_C3408C			; BCS: A >= M
	jsr	CODE_C10301
	move.b	$25(a5), d0
	btst	#1, d0				; BIT.b #$02
	beq	CODE_C3408C
	move.b	#$2D, d0
	jsr	CODE_C031DA
	clr.b	$29(a5)
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	move.b	#$20, d0
	moveq	#4, d1				; LDX.b #$04
	jsr	CODE_C0265B
	clr.b	$3B(a5)
	jsr	CODE_C345C8
	move.b	#$02, d0
	jsr	CODE_C03C3C
	move.b	#$04, d0
	move.b	d0, $03(a5)
CODE_C3408C:
	rts

CODE_C3408D:
	jsr	CODE_C3453E
	bcs	CODE_C340A2
	move.b	#$07, d0
	jsr	CODE_C03C3C
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	d0, $36(a5)
	move.b	#$20, d0
	move.b	d0, $32(a5)
CODE_C340A2:
	rts

CODE_C340A3:
	subq.b	#1, $32(a5)
	bne	CODE_C340BB
	move.b	#$08, d0
	jsr	CODE_C03C3C
	move.b	#$08, d0
	move.b	d0, $03(a5)
	move.b	d0, $36(a5)
	move.b	$02(a5), d0
	bne	CODE_C340BB
	jsr	CODE_C302C0
CODE_C340BB:
	rts

CODE_C340BC:
	move.b	$03(a5), d0
	cmpi.b	#$0A, d0
	beq	CODE_C340CD
	jsr	CODE_C3454B
	bne	CODE_C340ED
	move.b	#$0A, d0
	move.b	d0, $03(a5)
	move.b	d0, $36(a5)
CODE_C340CD:
	LDW	$34(a5), d1			; REP #$10 : LDX.b $34
	lea	(W).w, a0
	move.b	$3D(a0,d1.w), d0		; LDA.w $003D,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	tst.b	d0				; Z from the LDA
	bne	CODE_C340ED
	move.b	#$09, d0
	jsr	CODE_C03C3C
	move.b	#$0C, d0
	move.b	d0, $03(a5)
	move.b	d0, $36(a5)
	LDW	$34(a5), d1			; REP #$10 : LDX.b $34
	lea	(W).w, a0
	clr.b	$32(a0,d1.w)			; STZ.w $0032,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
CODE_C340ED:
	rts

CODE_C340EE:
	jsr	CODE_C302D0
	bcc	CODE_C34104			; carry-return convention
	move.b	#$0C, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$20, d0
	move.b	d0, $32(a5)
CODE_C34104:
	rts

CODE_C34137:
	jsr	CODE_C30163
	LDWB	(W+$0C05).w, (W+$0C06).w, d0	; REP #$20 : LDA.w $0C05
	LDWB	$05(a5), $06(a5), d3		; SEC : SBC.b $05
	sub.w	d3, d0
	lsl.w	#2, d0				; ASL : ASL
	STW	d0, $18(a5)
	LDWB	$33(a5), $34(a5), d0		; LDA.b $33 (16 bit: $33/$34, odd address)
	lsl.w	#1, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX (X8: low byte only)
	lea	(SNESROM+$00BD09), a1		; DATA_80BD09
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0			; LDA.w DATA_80BD09,x
	STW	d0, $1A(a5)
	move.b	#$01, d0			; SEP #$20
	move.b	d0, $29(a5)
	clr.b	$36(a5)
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	rts

CODE_C34163:
	jsr	CODE_C3453E
	bcs	CODE_C34176
	move.b	#$04, d0
	move.b	d0, $03(a5)
	addq.b	#1, $3B(a5)
	move.b	#$04, d0
	move.b	d0, $3F(a5)
	clr.b	$3D(a5)
	clr.b	$3C(a5)
CODE_C34176:
	rts

CODE_C34177:
	jsr	CODE_C102A9
	jsr	CODE_C10301
	move.b	$25(a5), d0
	btst	#1, d0				; BIT.b #$02
	bne	CODE_C3418A
	move.b	d0, d3
	andi.b	#$0C, d3			; BIT.b #$0C
	bne	CODE_C341C7
	rts
CODE_C3418A:
	move.b	#$2D, d0
	jsr	CODE_C031DA
	clr.b	$29(a5)
	move.b	#$20, d0
	moveq	#4, d1
	jsr	CODE_C0265B
	move.b	#$02, d0
	jsr	CODE_C03C3C
	move.b	#$06, d0
	move.b	d0, $03(a5)
	clr.b	$3B(a5)
	move.b	$39(a5), d0
	bne	CODE_C341C7
	LDW	$34(a5), d1			; REP #$10 : LDX.b $34
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, $3B(a0,d1.w)
	move.b	d0, $32(a0,d1.w)
	move.b	$3F(a5), d0
	move.b	d0, $3F(a0,d1.w)
	move.b	$3D(a5), d0
	move.b	d0, $3D(a0,d1.w)
	move.b	$3C(a5), d0
	move.b	d0, $3C(a0,d1.w)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
CODE_C341C7:
	clr.b	$18(a5)
	clr.b	$19(a5)
	rts

CODE_C341CC:
	jsr	CODE_C3408D
	move.b	$36(a5), d0
	beq	CODE_C341E5
	clr.b	$36(a5)
	move.b	#$08, d0
	moveq	#0, d1
	move.b	$39(a5), d1			; LDX.b $39
	beq	CODE_C341E3
	move.b	#$05, d0
	jsr	CODE_C03C3C
	move.b	#$10, d0
CODE_C341E3:
	move.b	d0, $03(a5)
CODE_C341E5:
	rts

CODE_C341E6:
	jsr	CODE_C340A3
	move.b	$36(a5), d0
	beq	CODE_C341F3
	clr.b	$36(a5)
	move.b	#$0A, d0
	move.b	d0, $03(a5)
CODE_C341F3:
	rts

CODE_C341F4:
	jsr	CODE_C340BC
	move.b	$36(a5), d0
	beq	CODE_C34207
	move.b	#$1D, d0
	jsr	CODE_C031DA
	clr.b	$36(a5)
	move.b	#$0C, d0
	move.b	d0, $03(a5)
CODE_C34207:
	rts

CODE_C34208:
	jsr	CODE_C340BC
	move.b	$36(a5), d0
	beq	CODE_C34215
	clr.b	$36(a5)
	move.b	#$0E, d0
	move.b	d0, $03(a5)
CODE_C34215:
	rts

CODE_C34216:
	jsr	CODE_C3453E
	bcs	CODE_C3422F
	jsr	CODE_C30163
	move.b	#$0C, d0
	jsr	CODE_C03C3C
	move.b	#$04, d0
	move.b	d0, $32(a5)
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C3422F:
	rts
