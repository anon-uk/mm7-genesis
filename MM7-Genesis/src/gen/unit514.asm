; ---------------------------------------------------------------------------
; unit514: bank $C2 boss/enemy routines CODE_C23AE9 .. CODE_C23D3A
; D = current object (a5), DB = $80. Widths from shard annotations.
; ---------------------------------------------------------------------------

CODE_C23AE9:
	subq.b	#1, $32(a5)
	bne	CODE_C23AF3
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)

CODE_C23AF3:
	jsr	CODE_C102BD
	rts

CODE_C23AF8:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C23AFD_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C23B01:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
	move.b	#$01, d0
	move.b	d0, $32(a5)

CODE_C23B0F:
	subq.b	#1, $32(a5)
	bne	CODE_C23B2C
	jsr	CODE_C30000
	lsl.b	#1, d0
	lsl.b	#1, d0
	move.b	d0, d1
	lea	(DATA_80E813).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	STW	d0, $18(a5)
	lea	(DATA_80E813+$02).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	STW	d0, $1A(a5)
	move.b	#$18, d0
	move.b	d0, $32(a5)

CODE_C23B2C:
	jsr	CODE_C102CD
	rts

CODE_C23B31:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C23B36_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C23B3E:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$04, d0
	jsr	CODE_C03C3C
	move.w	#$0300, d0
	STW	d0, $1A(a5)

CODE_C23B51:
	jsr	CODE_C10270
	move.b	#$02, d0
	move.b	d0, $27(a5)
	move.b	#$00, d0
	move.b	d0, $28(a5)
	jsr	CODE_C106AD
	cmpi.b	#$00, d0
	bne	CODE_C23B79
	move.b	#$FE, d0
	move.b	d0, $27(a5)
	move.b	#$00, d0
	move.b	d0, $28(a5)
	jsr	CODE_C106AD
	cmpi.b	#$00, d0
	bne	CODE_C23B79
	move.b	#$04, d0
	move.b	d0, $03(a5)

CODE_C23B79:
	rts

CODE_C23B7A:
	jsr	CODE_C10270
	jsr	CODE_C10301
	move.b	$25(a5), d0
	andi.b	#$01, d0
	beq	CODE_C23BA1
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	move.b	#$20, d0
	move.b	d0, $32(a5)
	move.w	#$AC23, d0
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	clr.b	$35(a5)

CODE_C23BA1:
	rts

CODE_C23BA2:
	subq.b	#1, $32(a5)
	bne	CODE_C23BAF
	clr.b	$02(a5)
	move.b	#$80, d0
	move.b	d0, $32(a5)
	jmp	CODE_C23A7E

CODE_C23BAF:
	rts

CODE_C23BB0:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C23BE9_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	$02(a5), d0
	cmpi.b	#$0E, d0
	beq	CODE_C23BE4
	cmpi.b	#$0A, d0
	bpl	CODE_C23BE8
	move.b	$2E(a5), d0
	bmi	CODE_C23BE4
	subq.b	#1, d0
	bmi	CODE_C23BDA
	jsr	CODE_C10301
	jsr	CODE_C3054F
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcc	CODE_C23BE8
	bra	CODE_C23BE4

CODE_C23BDA:
	jsr	CODE_C10165
	move.b	#$03, d0
	jsr	CODE_C107BF

CODE_C23BE4:
	jsr	CODE_C108DE

CODE_C23BE8:
	rts

CODE_C23BED:
	jsr	CODE_C3024A
	move.b	(WRAM7E+$7E32).l, d0
	move.b	d0, $38(a5)
	clr.b	$34(a5)
	clr.b	$39(a5)
	move.b	#$02, d0
	move.b	d0, $30(a5)
	move.b	#$40, d0
	move.b	d0, $2E(a5)
	move.b	d0, $32(a5)
	move.b	#$0A, d0
	jsr	CODE_C03C3C
	move.w	#$AC4A, d0
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	clr.w	$02(a5)
	rts

CODE_C23C17:
	move.b	$38(a5), d0
	or.b	d0, $14(a5)
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C23C22_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C23C32:
	rts

CODE_C23C33:
	jsr	CODE_C30450
	bne	CODE_C23C7B
	moveq	#$60, d1
	jsr	CODE_C301B4
	bcs	CODE_C23C7B
	moveq	#0, d1
	move.b	#$80, d1
	jsr	CODE_C301B4
	bcc	CODE_C23C85
	move.b	$03(a5), d0
	beq	CODE_C23C62
	subq.b	#1, d0
	beq	CODE_C23C57
	subq.b	#1, $39(a5)
	bne	CODE_C23C85
	clr.b	$03(a5)
	rts

CODE_C23C57:
	move.b	$17(a5), d0
	bpl	CODE_C23C5D
	addq.b	#1, $03(a5)

CODE_C23C5D:
	jsr	CODE_C03C17
	rts

CODE_C23C62:
	jsr	CODE_C1023D
	andi.b	#$0F, d0
	move.b	d0, d1
	lea	(DATA_80AC8C).l, a0
	move.b	(a0,d1.w), d0
	bne	CODE_C23C7B
	addq.b	#1, $03(a5)
	move.b	#$78, d0
	move.b	d0, $39(a5)
	move.b	#$0A, d0
	jsr	CODE_C03C3C
	rts

CODE_C23C7B:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C

CODE_C23C85:
	rts

CODE_C23C86:
	move.b	$17(a5), d0
	bpl	CODE_C23CBC
	move.b	#$04, d0
	move.b	d0, $02(a5)
	jsr	CODE_C30163
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$04, d0
	move.b	d0, $2E(a5)
	move.b	#$38, d0
	move.b	d0, $23(a5)
	move.b	#$AC, d0
	move.b	d0, $24(a5)
	clr.b	$33(a5)
	clr.b	$34(a5)
	jsr	CODE_C23EF2
	jsr	CODE_C23EF2
	jsr	CODE_C23EF2
	jsr	CODE_C23EF2
	move.b	#$61, d0
	jsr	CODE_C03205
	bra	CODE_C23CCF

CODE_C23CBC:
	move.b	#$20, d0
	move.b	d0, $2E(a5)
	move.b	$13(a5), d0
	cmpi.b	#$0D, d0
	bmi	CODE_C23CCF
	cmp.b	$32(a5), d0
	beq	CODE_C23CCF
	move.b	d0, $32(a5)
	jsr	CODE_C23E9D

CODE_C23CCF:
	jsr	CODE_C30450
	jsr	CODE_C03C17
	rts

CODE_C23CD8:
	move.b	$17(a5), d0
	bpl	CODE_C23D01
	move.b	#$06, d0
	move.b	d0, $02(a5)
	move.b	$14(a5), d0
	move.b	d0, d3
	andi.b	#$40, d3
	bne	CODE_C23CED
	move.w	#$FE00, d0
	bra	CODE_C23CF0

CODE_C23CED:
	move.w	#$0200, d0

CODE_C23CF0:
	STW	d0, $18(a5)
	STW	d0, $36(a5)
	move.w	#$AC41, d0
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	move.b	#$01, d0
	jsr	CODE_C03C3C

CODE_C23D01:
	jmp	CODE_C23DAE

CODE_C23D04:
	move.b	$25(a5), d0
	move.b	d0, d3
	andi.b	#$02, d3
	bne.s	U514_s1
	jmp	CODE_C23D52
U514_s1:
	move.b	d0, d3
	andi.b	#$0C, d3
	beq	CODE_C23D22
	move.b	$14(a5), d0
	eori.b	#$40, d0
	move.b	d0, $14(a5)
	LDW	$18(a5), d0
	eori.w	#$FFFF, d0
	addq.w	#1, d0
	STW	d0, $18(a5)
	STW	d0, $36(a5)

CODE_C23D22:
	move.b	$14(a5), d0
	move.b	d0, $35(a5)
	jsr	CODE_C30163
	move.b	$14(a5), d0
	move.b	$35(a5), d3
	eor.b	d3, d0
	andi.b	#$40, d0
	beq	CODE_C23D3A
	move.b	$35(a5), d0
	move.b	d0, $14(a5)
	jmp	CODE_C23D4B

CODE_C23D3A:
	moveq	#$28, d1
	jsr	CODE_C301B4
	bcs.s	U514_s2
	jmp	CODE_C23D4B
U514_s2:
	jsr	CODE_C23E7E
	jsr	CODE_C102A9
	jmp	CODE_C23D4F

DATA_C23AFD_68k:
	dc.l	CODE_C23B01
	dc.l	CODE_C23B0F

DATA_C23B36_68k:
	dc.l	CODE_C23B3E
	dc.l	CODE_C23B51
	dc.l	CODE_C23B7A
	dc.l	CODE_C23BA2

DATA_C23BE9_68k:
	dc.l	CODE_C23BED
	dc.l	CODE_C23C17

DATA_C23C22_68k:
	dc.l	CODE_C23C33
	dc.l	CODE_C23C86
	dc.l	CODE_C23CD8
	dc.l	CODE_C23D04
	dc.l	CODE_C23D6D
	dc.l	CODE_C23DC9
	dc.l	CODE_C23E20
	dc.l	CODE_C23C32
