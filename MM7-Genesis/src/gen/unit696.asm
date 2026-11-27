; ---------------------------------------------------------------------------
; unit696: Bank $C3 boss state tables (shard c3a), jump-table targets of
;   DATA_C34026/C34121 tail (CODE_C34230..C3427C), DATA_C3428E
;   (CODE_C3429C..C3431E), DATA_C343xx (CODE_C34330..C3434D) and
;   DATA_C343C0 (CODE_C343C4, CODE_C343DC).
; D = current object (a5), DB = $80, A8 X8.
; ---------------------------------------------------------------------------

CODE_C34230:
	jsr	CODE_C3453E
	bcs	CODE_C34250
	move.b	#$06, d0
	jsr	CODE_C03C3C
	LDW	$34(a5), d1			; REP #$10 : LDX.b $34
	lea	(W).w, a0
	clr.b	$32(a0,d1.w)			; STZ.w $0032,x
	move.b	#$04, d0
	move.b	d0, $02(a0,d1.w)
	move.b	d0, $03(a0,d1.w)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	#$12, d0
	move.b	d0, $03(a5)
CODE_C34250:
	rts

CODE_C34251:
	move.b	$13(a5), d0
	cmpi.b	#$1D, d0
	bne	CODE_C3425B
	clr.b	$39(a5)
	clr.b	$3B(a5)
CODE_C3425B:
	jsr	CODE_C3453E
	bcs	CODE_C3427B
	LDW	$34(a5), d1			; REP #$10 : LDX.b $34
	lea	(W).w, a0
	clr.b	$3B(a0,d1.w)
	move.b	#$02, d0
	move.b	d0, $02(a0,d1.w)
	clr.b	$03(a0,d1.w)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	#$0C, d0
	jsr	CODE_C03C3C
	move.b	#$14, d0
	move.b	d0, $03(a5)
CODE_C3427B:
	rts

CODE_C3427C:
	move.b	#$04, d0
	move.b	d0, $32(a5)
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	rts

CODE_C3429C:
	LDW	$34(a5), d1			; REP #$10 : LDX.b $34
	lea	(W).w, a0
	move.b	$39(a0,d1.w), d0		; LDA.w $0039,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	tst.b	d0				; Z from the LDA
	bne	CODE_C342D5
	LDW	$34(a5), d1			; REP #$30 : LDX.b $34 (16)
	move.w	#$0750, d0
	STW	d0, $1A(a5)
	LDWB	$05(a0,d1.w), $06(a0,d1.w), d0	; LDA.w $0005,x
	LDWB	$05(a5), $06(a5), d3		; SEC : SBC.b $05
	sub.w	d3, d0
	lsl.w	#2, d0				; ASL : ASL
	STW	d0, $18(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	tst.w	d0				; N = bit 15 of the ASL result (STA/SEP leave N)
	bpl	CODE_C342C6
	move.b	$14(a5), d0
	andi.b	#$BF, d0
	move.b	d0, $14(a5)
	bra	CODE_C342CA
CODE_C342C6:
	move.b	#$40, d0
	or.b	d0, $14(a5)			; TSB.b $14
CODE_C342CA:
	move.b	#$03, d0
	jsr	CODE_C03C3C
	move.b	#$0A, d0
	move.b	d0, $03(a5)
	rts

CODE_C342D5:
	btst	#6, $14(a5)			; BIT.b $14 : V = bit 6
	bne	CODE_C342D5_v			; BVS
	move.w	#$FE80, d0
	bra	CODE_C342E1
CODE_C342D5_v:
	move.w	#$0180, d0
CODE_C342E1:
	STW	d0, $18(a5)
	move.w	#$0600, d0
	STW	d0, $1A(a5)
	move.b	#$03, d0			; SEP #$20
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $03(a5)
	rts

CODE_C342F5:
	jmp	CODE_C34163

CODE_C342F8:
	jsr	CODE_C34177
	move.b	$25(a5), d0
	move.b	d0, d3
	andi.b	#$0C, d3			; BIT.b #$0C
	beq	CODE_C3431D
	move.b	#$2D, d0
	jsr	CODE_C031DA
	move.b	$14(a5), d0
	eori.b	#$40, d0
	move.b	d0, $14(a5)
	btst	#6, $14(a5)			; BIT.b $14
	bne	CODE_C342F8_v			; BVS
	move.w	#$FE80, d0
	bra	CODE_C34319
CODE_C342F8_v:
	move.w	#$0180, d0
CODE_C34319:
	STW	d0, $18(a5)
CODE_C3431D:
	rts

CODE_C3431E:
	clr.b	$36(a5)
	jsr	CODE_C3408D
	move.b	$36(a5), d0
	beq	CODE_C3432F
	move.b	#$04, d0
	move.b	d0, $32(a5)
	move.b	#$08, d0
	move.b	d0, $03(a5)
CODE_C3432F:
	rts

CODE_C34330:
	subq.b	#1, $32(a5)
	bne	CODE_C34336
	clr.b	$03(a5)
CODE_C34336:
	rts

CODE_C34337:
	jsr	CODE_C3453E
	bcs	CODE_C3434C
	move.b	#$0C, d0
	move.b	d0, $03(a5)
	move.b	#$80, d0
	move.b	d0, $3B(a5)
	move.b	#$04, d0
	move.b	d0, $3F(a5)
	clr.b	$3D(a5)
	clr.b	$3C(a5)
CODE_C3434C:
	rts

CODE_C3434D:
	move.b	#$04, d0
	move.b	d0, $02(a5)
	move.b	d0, $03(a5)
	jsr	CODE_C34177
	rts

CODE_C343C4:
	move.b	$14(a5), d0
	andi.b	#$0E, d0
	move.b	d0, $3A(a5)
	addq.b	#1, $3B(a5)
	move.b	#$02, d0
	move.b	d0, $03(a5)
	addq.b	#1, $32(a5)
	move.w	#$BCBC, d0			; LDA.w #DATA_80BCBC
	STWB	d0, $23(a5), $24(a5)		; STA.b $23 (odd address)
	rts

CODE_C343DC:
	move.b	$32(a5), d0
	bne	CODE_C343E8
	clr.b	$3B(a5)
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C343E8:
	rts
