; ---------------------------------------------------------------------------
; unit524: bank $C2 boss/enemy routines CODE_C269B3 .. CODE_C26C35
; D = current object (a5), DB = $80. Widths from shard annotations.
; ---------------------------------------------------------------------------

CODE_C269B3:
	move.b	$32(a5), d0
	or.b	d0, $14(a5)
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C26A00_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	$02(a5), d0
	beq	CODE_C269E4
	jsr	CODE_C3054F
	jsr	CODE_C30450
	jsr	CODE_C15DB5
	bvs	CODE_C269EE
	beq	CODE_C269E4
	bcs	CODE_C269E4
	bpl	CODE_C269E0
	jsr	CODE_C10165
	move.b	#$04, d0
	jsr	CODE_C107BF
	bra	CODE_C269EE

CODE_C269E0:
	move.b	#$0E, d0
	move.b	d0, d3
	not.b	d3
	and.b	d3, $14(a5)

CODE_C269E4:
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcc	CODE_C269FF

CODE_C269EE:
	LDW	$36(a5), d1
	beq	CODE_C269F9
	move.b	#$01, d0
	lea	(W+$0038).w, a0
	move.b	d0, (a0,d1.w)

CODE_C269F9:
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	jsr	CODE_C108DE

CODE_C269FF:
	rts

CODE_C26A10:
	moveq	#$20, d1
	jsr	CODE_C301B4
	bcc	CODE_C26A3A
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	clr.b	$30(a5)
	move.b	(WRAM7E+$7E41).l, d0
	move.b	d0, $32(a5)
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	#$71, d0
	move.b	d0, $23(a5)
	move.b	#$AE, d0
	move.b	d0, $24(a5)

CODE_C26A3A:
	rts

CODE_C26A3B:
	move.b	$1A(a5), d0
	or.b	$1B(a5), d0
	cmpi.b	#$04, d0
	beq	CODE_C26A47
	jsr	CODE_C102A9

CODE_C26A47:
	jsr	CODE_C10301
	move.b	$25(a5), d0
	move.b	d0, d3
	andi.b	#$02, d3
	beq	CODE_C26A65
	move.b	#$04, d0
	move.b	d0, $02(a5)
	move.b	#$1E, d0
	move.b	d0, $3A(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	move.b	#$4E, d0
	jsr	CODE_C03205

CODE_C26A65:
	jsr	CODE_C03C17
	rts

CODE_C26A6A:
	move.b	$17(a5), d0
	bmi	CODE_C26A72
	jsr	CODE_C03C17

CODE_C26A72:
	subq.b	#1, $3A(a5)
	bne	CODE_C26A84
	move.b	#$06, d0
	move.b	d0, $02(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
	jsr	CODE_C03C17

CODE_C26A84:
	rts

CODE_C26A85:
	bsr	CODE_C26BC8
	bsr	CODE_C26BBE
	bne	CODE_C26A9D
	move.b	#$08, d0
	move.b	d0, $02(a5)
	jsr	CODE_C30163
	move.b	#$04, d0
	jsr	CODE_C03C3C
	bra	CODE_C26AA7

CODE_C26A9D:
	move.b	$13(a5), d0
	cmpi.b	#$0C, d0
	bne	CODE_C26AA7
	move.b	#$02, d0
	move.b	d0, $30(a5)

CODE_C26AA7:
	jsr	CODE_C03C17
	rts

CODE_C26AAC:
	bsr	CODE_C26BBE
	bne	CODE_C26ABD
	move.b	#$0A, d0
	move.b	d0, $02(a5)
	move.b	#$05, d0
	jsr	CODE_C03C3C
	bra	CODE_C26ACA

CODE_C26ABD:
	move.b	$13(a5), d0
	cmpi.b	#$13, d0
	bne	CODE_C26ACA
	move.b	$34(a5), d0
	beq	CODE_C26ACA
	bsr	CODE_C26BF8

CODE_C26ACA:
	jsr	CODE_C03C17
	rts

CODE_C26ACF:
	move.b	$34(a5), d0
	beq	CODE_C26AE5
	move.b	#$06, d0
	jsr	CODE_C03C3C
	move.b	#$0C, d0
	move.b	d0, $02(a5)
	move.b	#$1E, d0
	move.b	d0, $3A(a5)
	clr.b	$36(a5)
	clr.b	$37(a5)

CODE_C26AE5:
	jsr	CODE_C03C17
	rts

CODE_C26AEA:
	jsr	CODE_C30163
	subq.b	#1, $3A(a5)
	bne	CODE_C26B29
	move.b	#$07, d0
	jsr	CODE_C03C3C
	move.b	#$0E, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	$3B(a5), d0
	eori.b	#$80, d0
	move.b	d0, $3B(a5)
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	move.w	#$0200, d1
	move.b	$14(a5), d0
	ori.b	#$40, d0
	move.b	d0, $14(a5)
	move.b	$3B(a5), d0
	andi.b	#$80, d0
	bne	CODE_C26B20
	move.b	#$40, d0
	move.b	d0, d3
	not.b	d3
	and.b	d3, $14(a5)
	move.w	#$FE00, d1

CODE_C26B20:
	STW	d1, $18(a5)
	move.w	#$04C0, d1
	STW	d1, $1A(a5)
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2

CODE_C26B29:
	rts

CODE_C26B2A:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C26B34_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	rts

CODE_C26B3C:
	move.b	$13(a5), d0
	cmpi.b	#$0C, d0
	bne	CODE_C26B50
	move.b	#$08, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$01, d0
	move.b	d0, $29(a5)

CODE_C26B50:
	rts

CODE_C26B51:
	jsr	CODE_C102A9
	jsr	CODE_C10301
	move.b	$1B(a5), d0
	bmi	CODE_C26B67
	move.b	$25(a5), d0
	move.b	d0, d3
	andi.b	#$01, d3
	beq	CODE_C26B71
	clr.b	$1A(a5)
	clr.b	$1B(a5)

CODE_C26B67:
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$09, d0
	jsr	CODE_C03C3C

CODE_C26B71:
	bra	CODE_C26BB3

CODE_C26B74:
	jsr	CODE_C102A9
	jsr	CODE_C10301
	move.b	$25(a5), d0
	move.b	d0, d3
	andi.b	#$02, d3
	beq	CODE_C26B71
	move.b	#$06, d0
	move.b	d0, $03(a5)
	clr.b	$29(a5)
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	clr.b	$18(a5)
	clr.b	$19(a5)
	move.b	#$0A, d0
	jsr	CODE_C03C3C
	move.b	#$4E, d0
	jsr	CODE_C03205
	rts

CODE_C26B9D:
	bsr	CODE_C26BBE
	bne	CODE_C26BB2
	move.b	#$08, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	jsr	CODE_C30163
	move.b	#$04, d0
	jsr	CODE_C03C3C

CODE_C26BB2:
	rts

CODE_C26BB3:
	move.b	$25(a5), d0
	move.b	d0, d3
	andi.b	#$0C, d3
	beq	CODE_C26BBD
	clr.b	$18(a5)
	clr.b	$19(a5)

CODE_C26BBD:
	rts

CODE_C26BBE:
	move.b	$17(a5), d0
	bpl	CODE_C26BC6
	move.b	$16(a5), d0
	subq.b	#1, d0
	rts

CODE_C26BC6:
	addq.b	#1, d0
	rts

CODE_C26BC8:
	move.b	$13(a5), d0
	cmpi.b	#$0C, d0
	beq	CODE_C26BE5
	cmpi.b	#$0D, d0
	beq	CODE_C26BE5
	move.b	$3B(a5), d0
	move.b	d0, d3
	andi.b	#$01, d3
	beq	CODE_C26BF7
	andi.b	#$FE, d0
	move.b	d0, $3B(a5)
	move.b	#$71, d0
	move.b	d0, $23(a5)
	move.b	#$AE, d0
	move.b	d0, $24(a5)
	rts

CODE_C26BE5:
	move.b	$3B(a5), d0
	move.b	d0, d3
	andi.b	#$01, d3
	bne	CODE_C26BF7
	ori.b	#$01, d0
	move.b	d0, $3B(a5)
	move.b	#$7A, d0
	move.b	d0, $23(a5)
	move.b	#$AE, d0
	move.b	d0, $24(a5)

CODE_C26BF7:
	rts

CODE_C26BF8:
	jsr	CODE_C108C5
	bne	CODE_C26C35
	clr.b	$34(a5)
	lea	(W+$0038).w, a0
	clr.b	(a0,d1.w)
	move.b	#$01, d0
	lea	(W+$0000).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$07, d0
	lea	(W+$000A).w, a0
	move.b	d0, (a0,d1.w)
	move.b	$14(a5), d0
	lea	(W+$0014).w, a0
	move.b	d0, (a0,d1.w)
	move.b	$15(a5), d0
	lea	(W+$0015).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$06, d0
	lea	(W+$000F).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$33, d0
	lea	(W+$0012).w, a0
	move.b	d0, (a0,d1.w)
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	tst.w	d0
	lea	(W+$0005).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0
	lea	(W+$0008).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	move.w	a5, d0
	subi.w	#$8000, d0
	lea	(W+$0036).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	STW	d1, $36(a5)

CODE_C26C35:
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts

DATA_C26A00_68k:
	dc.l	CODE_C26A10
	dc.l	CODE_C26A3B
	dc.l	CODE_C26A6A
	dc.l	CODE_C26A85
	dc.l	CODE_C26AAC
	dc.l	CODE_C26ACF
	dc.l	CODE_C26AEA
	dc.l	CODE_C26B2A

DATA_C26B34_68k:
	dc.l	CODE_C26B3C
	dc.l	CODE_C26B51
	dc.l	CODE_C26B74
	dc.l	CODE_C26B9D
