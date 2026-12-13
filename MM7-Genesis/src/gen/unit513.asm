; ---------------------------------------------------------------------------
; unit513: bank $C2 boss/enemy routines CODE_C2387A .. CODE_C23AE4
; D = current object (a5), DB = $80. Widths from shard annotations.
; ---------------------------------------------------------------------------

CODE_C2387A:
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move.b	#$04, d0
	move.b	d0, $01(a5)
	move.b	#$FF, d0
	move.b	d0, $3A(a5)
	rts

CODE_C2388A:
	LDW	$0A(a5), d0
	andi.w	#$00FF, d0
	jsr	CODE_C1005F
	move.w	d1, d0
	beq	CODE_C238B4
	lsr.w	#1, d0
	STW	d0, (W+$0004).w
	move.w	#$0000, d1

CODE_C238A0:
	lea	(SRAM7F+$8000).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	move.w	d0, d2
	lea	(W+$000B).w, a0
	move.b	1(a0,d2.w), d0
	lsl.w	#8, d0
	move.b	(a0,d2.w), d0
	tst.w	d0
	move.w	d0, d3
	andi.w	#$0080, d3
	bne	CODE_C238B7
	addq.w	#1, d1
	addq.w	#1, d1
	LDW	(W+$0004).w, d3
	subq.w	#1, d3
	STW	d3, (W+$0004).w
	bne	CODE_C238A0

CODE_C238B4:
	andi	#$EE, ccr
	rts

CODE_C238B7:
	ori	#$11, ccr
	rts

CODE_C238BA:
	move.b	#$B4, d0
	move.b	d0, $3D(a5)
	move.b	#$80, d0
	or.b	d0, $0B(a5)
	move.b	(W+$0C06).w, d0
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	tst.w	d0
	move.b	(W+$1DC6).w, d3
	lsl.w	#8, d3
	move.b	(W+$1DC5).w, d3
	sub.w	d3, d0
	cmpi.w	#$0080, d0
	bpl	CODE_C238D8
	move.w	#$0110, d0
	bra	CODE_C238DB

CODE_C238D8:
	move.w	#$FFF0, d0

CODE_C238DB:
	move.b	(W+$1DC6).w, d3
	lsl.w	#8, d3
	move.b	(W+$1DC5).w, d3
	add.w	d3, d0
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	LDW	(W+$0C08).w, d0
	STW	d0, $08(a5)
	rts

CODE_C238E8:
	jsr	CODE_C1083B
	bne	CODE_C23907
	move.w	a5, d0				; PHD : PLA (A = D, the slot's SNES address;
	subi.w	#W&$FFFF, d0			; was move.l/move.w: left 2 bytes on the stack)
	lea	(W+$001C).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	move.w	#$0001, d0
	lea	(W+$0000).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	move.w	#$000A, d0
	lea	(W+$000A).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	andi	#$EE, ccr
	rts

CODE_C23907:
	ori	#$11, ccr
	rts

CODE_C2390A:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C23912_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts

CODE_C23916:
	move.b	$33(a5), d0
	or.b	d0, $14(a5)
	jsr	CODE_C102CD
	LDW	$1A(a5), d0
	LDW	$1C(a5), d3
	add.w	d3, d0
	STW	d0, $1A(a5)
	subq.b	#1, $3B(a5)
	bne	CODE_C2395D
	move.b	#$40, d0
	move.b	d0, $3B(a5)
	move.b	$3C(a5), d0
	addq.b	#1, d0
	andi.b	#$03, d0
	move.b	d0, $3C(a5)
	move.b	d0, d1
	lea	(DATA_C239CA).l, a0
	move.b	(a0,d1.w), d0
	cmp.b	$32(a5), d0
	beq	CODE_C23947
	move.b	d0, $32(a5)
	jsr	CODE_C03C3C

CODE_C23947:
	LDW	$3C(a5), d0
	andi.w	#$00FF, d0
	lsl.w	#1, d0
	lsl.w	#1, d0
	move.b	d0, d1
	lea	(DATA_C239BA).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	STW	d0, $1A(a5)
	lea	(DATA_C239BA+$02).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	STW	d0, $1C(a5)

CODE_C2395D:
	jsr	CODE_C03C17
	jsr	CODE_C30450
	beq	CODE_C2397F
	bcs	CODE_C2397F
	bpl	CODE_C2397B
	clr.b	$0E(a5)
	jsr	CODE_C10165
	move.b	#$00, d0
	jsr	CODE_C107BF
	bra	CODE_C2398D

CODE_C2397B:
	move.b	#$0E, d0
	move.b	d0, d3
	not.b	d3
	and.b	d3, $14(a5)

CODE_C2397F:
	jsr	CODE_C3054F
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcc	CODE_C239A1

CODE_C2398D:
	move.b	$0B(a5), d0
	andi.b	#$7F, d0
	bne	CODE_C23999
	move.b	#$04, d0
	move.b	d0, $01(a5)
	bra	CODE_C2399D

CODE_C23999:
	addq.b	#1, $02(a5)
	addq.b	#1, $02(a5)

CODE_C2399D:
	move.b	#$FF, d0
	move.b	d0, $3A(a5)

CODE_C239A1:
	rts

CODE_C239A2:
	subq.b	#1, $3D(a5)
	bne	CODE_C239AD
	clr.b	$01(a5)
	clr.b	$02(a5)
	bsr	CODE_C238BA

CODE_C239AD:
	rts

CODE_C239AE:
	addq.b	#1, $01(a5)
	addq.b	#1, $01(a5)
	clr.b	$02(a5)
	rts

CODE_C239B5:
	jsr	CODE_C108DE
	rts

CODE_C239CE:
	move.b	$34(a5), d0
	or.b	d0, $14(a5)
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C23A1B_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C9E
	move.b	#$02, d0
	move.b	d0, $30(a5)
	move.b	$35(a5), d0
	bne	CODE_C239E5
	clr.b	$30(a5)

CODE_C239E5:
	jsr	CODE_C30450
	jsr	CODE_C15DB5
	bvs	CODE_C239FF
	beq	CODE_C23A08
	bcs	CODE_C23A08
	bpl	CODE_C23A04
	jsr	CODE_C10165
	move.b	#$01, d0
	jsr	CODE_C107BF

CODE_C239FF:
	jsr	CODE_C108DE
	rts

CODE_C23A04:
	move.b	#$0E, d0
	move.b	d0, d3
	not.b	d3
	and.b	d3, $14(a5)

CODE_C23A08:
	jsr	CODE_C3054F
	beq	CODE_C23A1A
	move.b	$02(a5), d0
	cmpi.b	#$04, d0
	bne	CODE_C23A1A
	move.b	#$06, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)

CODE_C23A1A:
	rts

CODE_C23A1F:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$06, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D31).l, d0
	move.b	d0, $15(a5)
	move.b	(WRAM7E+$7E31).l, d0
	move.b	d0, $34(a5)
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	#$23, d0
	move.b	d0, $12(a5)
	move.b	#$04, d0
	move.b	d0, $2E(a5)
	move.b	#$02, d0
	move.b	d0, $31(a5)
	move.w	#$AC23, d0
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	move.b	#$00, d0
	jsr	CODE_C03C3C
	clr.b	$2F(a5)
	clr.b	$35(a5)
	rts

CODE_C23A57:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C23A6B_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	jsr	CODE_C100F0
	bcc	CODE_C23A6A
	jsr	CODE_C108DE

CODE_C23A6A:
	rts

CODE_C23A73:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C23A78_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C23A7C:
	clr.b	$32(a5)

CODE_C23A7E:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	rts

CODE_C23A89:
	move.b	$32(a5), d0
	beq	CODE_C23A91
	subq.b	#1, $32(a5)
	bra	CODE_C23AA3

CODE_C23A91:
	moveq	#0, d1
	move.b	$0B(a5), d1
	lea	(DATA_80AC35).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, d1
	jsr	CODE_C301B4
	bcc	CODE_C23AA3
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)

CODE_C23AA3:
	rts

CODE_C23AA4:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C23AA9_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C23AAF:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	clr.w	$1A(a5)
	clr.w	$18(a5)
	move.b	#$14, d0
	move.b	d0, $1C(a5)
	move.b	#$17, d0
	move.b	d0, $32(a5)

CODE_C23AC9:
	subq.b	#1, $32(a5)
	bne	CODE_C23AE4
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$13, d0
	move.b	d0, $32(a5)
	move.b	#$30, d0
	move.b	d0, $1C(a5)
	addq.b	#1, $35(a5)
	move.w	#$AC2C, d0
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0

CODE_C23AE4:
	jsr	CODE_C102A9
	rts

DATA_C23912_68k:
	dc.l	CODE_C23916
	dc.l	CODE_C239A2

DATA_C23A1B_68k:
	dc.l	CODE_C23A1F
	dc.l	CODE_C23A57

DATA_C23A6B_68k:
	dc.l	CODE_C23A73
	dc.l	CODE_C23AA4
	dc.l	CODE_C23AF8
	dc.l	CODE_C23B31

DATA_C23A78_68k:
	dc.l	CODE_C23A7C
	dc.l	CODE_C23A89

DATA_C23AA9_68k:
	dc.l	CODE_C23AAF
	dc.l	CODE_C23AC9
	dc.l	CODE_C23AE9
