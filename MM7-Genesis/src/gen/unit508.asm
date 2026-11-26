; ---------------------------------------------------------------------------
; unit508: bank $C2 boss/enemy routines CODE_C22C64 .. CODE_C22F4C
; D = current object (a5), DB = $80. Widths from shard annotations.
; ---------------------------------------------------------------------------

CODE_C22C64:
	move.b	#$0E, d0
	move.b	d0, d3
	not.b	d3
	and.b	d3, $14(a5)

CODE_C22C68:
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcc	CODE_C22C76

CODE_C22C72:
	jsr	CODE_C108DE

CODE_C22C76:
	move.b	$18(a5), d0
	lsl.w	#8, d0
	move.b	$17(a5), d0
	tst.w	d0
	andi.w	#$003F, d0
	addi.w	#$AAA2, d0
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	rts

CODE_C22C89:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	move.b	(WRAM7E+$7D2B).l, d0
	move.b	d0, $15(a5)
	move.b	(WRAM7E+$7E2B).l, d0
	move.b	d0, $33(a5)
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	#$06, d0
	move.b	d0, $0F(a5)
	move.b	#$02, d0
	move.b	d0, $30(a5)
	clr.b	$2F(a5)
	move.b	#$06, d0
	move.b	d0, $2E(a5)
	move.b	#$01, d0
	move.b	d0, $31(a5)
	move.b	#$1D, d0
	move.b	d0, $12(a5)
	move.b	#$02, d0
	move.b	d0, $32(a5)
	jsr	CODE_C03C3C
	bsr	CODE_C22D51
	clr.w	$18(a5)
	clr.b	$1D(a5)
	clr.b	$1E(a5)
	clr.w	$1A(a5)
	bra	CODE_C22C76

CODE_C22CCC:
	move.b	$25(a5), d0
	move.b	d0, d3
	andi.b	#$02, d3
	beq	CODE_C22CDF
	move.b	#$04, d0
	move.b	d0, $01(a5)
	clr.b	$29(a5)
	move.b	#$4E, d0
	jsr	CODE_C031DA
	rts

CODE_C22CDF:
	move.b	d0, d3
	andi.b	#$0C, d3
	beq	CODE_C22CF5
	LDW	$18(a5), d0
	eori.w	#$FFFF, d0
	addq.w	#1, d0
	STW	d0, $18(a5)
	move.b	$14(a5), d0
	eori.b	#$40, d0
	move.b	d0, $14(a5)

CODE_C22CF5:
	jsr	CODE_C102A9
	LDW	$1A(a5), d6
	btst	#15, d6
	beq	CODE_C22D08
	move.w	#$FA00, d0
	LDW	$1A(a5), d3
	cmp.w	d3, d0
	bcs	CODE_C22D08
	STW	d0, $1A(a5)

CODE_C22D08:
	move.b	#$01, d0
	move.b	d0, $29(a5)
	move.b	$1B(a5), d6
	btst	#7, d6
	beq	CODE_C22D13
	addq.b	#1, d0

CODE_C22D13:
	cmp.b	$32(a5), d0
	beq	CODE_C22D1D
	move.b	d0, $32(a5)
	jsr	CODE_C03C3C

CODE_C22D1D:
	rts

CODE_C22D1E:
	move.b	$17(a5), d6
	btst	#6, d6
	beq	CODE_C22D27
	bsr	CODE_C22D51
	bra	CODE_C22D4D

CODE_C22D27:
	btst	#7, d6
	beq	CODE_C22D4D
	move.b	$16(a5), d0
	cmpi.b	#$01, d0
	bne	CODE_C22D4D
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.w	#$0600, d0
	STW	d0, $1A(a5)
	move.w	#$0155, d0
	move.b	$14(a5), d6
	lsl.w	#8, d6
	move.b	$13(a5), d6
	btst	#14, d6
	bne	CODE_C22D45
	eori.w	#$FFFF, d0
	addq.w	#1, d0

CODE_C22D45:
	STW	d0, $18(a5)
	move.b	#$01, d0
	bra	CODE_C22D13

CODE_C22D4D:
	move.b	#$03, d0
	bra	CODE_C22D13

CODE_C22D51:
	move.w	#$0040, d0
	LDW	$14(a5), d4
	move.w	d0, d3
	not.w	d3
	and.w	d3, d4
	STW	d4, $14(a5)
	move.b	(W+$0C06).w, d0
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	tst.w	d0
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	sub.w	d3, d0
	bmi	CODE_C22D66
	move.w	#$0040, d0
	LDW	$14(a5), d4
	or.w	d0, d4
	STW	d4, $14(a5)

CODE_C22D66:
	rts

CODE_C22E0E:
	LDW	$34(a5), d3
	subq.w	#1, d3
	STW	d3, $34(a5)
	bne	CODE_C22E61
	move.w	#$0038, d0
	jsr	CODE_C031DA
	move.w	#$0008, d2
	move.w	#$FFE8, d0
	STW	d0, (W+$0000).w

CODE_C22E24:
	jsr	CODE_C1083B
	bne	CODE_C22E5D
	lea	(W+$0000).w, a0
	addq.b	#1, (a0,d1.w)
	move.b	#$06, d0
	lea	(W+$000A).w, a0
	move.b	d0, (a0,d1.w)
	lea	(W+$001C).w, a0
	clr.b	(a0,d1.w)
	jsr	CODE_C1023D
	andi.b	#$01, d0
	addi.b	#$2A, d0
	lea	(W+$000B).w, a0
	move.b	d0, (a0,d1.w)
	LDW	$08(a5), d0
	lea	(W+$0008).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	LDW	(W+$0000).w, d0
	move.w	d0, -(sp)
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	add.w	d3, d0
	lea	(W+$0005).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	move.w	(sp)+, d0
	addi.w	#$0006, d0
	STW	d0, (W+$0000).w
	subq.w	#1, d2
	bne	CODE_C22E24

CODE_C22E5D:
	jsr	CODE_C108EF

CODE_C22E61:
	rts

CODE_C22E62:
	jsr	CODE_C3054F
	move.b	$34(a5), d0
	andi.b	#$0F, d0
	bne	CODE_C22E72
	move.b	#$51, d0
	jsr	CODE_C031DA

CODE_C22E72:
	LDW	$34(a5), d3
	subq.w	#1, d3
	STW	d3, $34(a5)
	bne	CODE_C22E92
	move.b	(W+$0BE9).w, d0
	cmpi.b	#$01, d0
	beq	CODE_C22E88
	move.b	$14(a5), d0
	subi.b	#$02, d0
	move.b	d0, $14(a5)

CODE_C22E88:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C

CODE_C22E92:
	rts

CODE_C22E93:
	move.b	$34(a5), d0
	or.b	d0, $14(a5)
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C22ECA_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C9E
	move.b	#$02, d0
	move.b	d0, $30(a5)
	jsr	CODE_C30450
	beq	CODE_C22EC5
	bpl	CODE_C22EC1
	move.b	#$5E, d0
	jsr	CODE_C031DA
	jsr	CODE_C10165
	move.b	#$01, d0
	jsr	CODE_C107BF
	jsr	CODE_C108DE
	rts

CODE_C22EC1:
	move.b	#$0E, d0
	move.b	d0, d3
	not.b	d3
	and.b	d3, $14(a5)

CODE_C22EC5:
	jsr	CODE_C3054F
	rts

CODE_C22ECE:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$06, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D2C).l, d0
	move.b	d0, $15(a5)
	move.b	(WRAM7E+$7E2C).l, d0
	move.b	d0, $34(a5)
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	#$1E, d0
	move.b	d0, $12(a5)
	move.b	#$10, d0
	move.b	d0, $2E(a5)
	move.b	#$02, d0
	move.b	d0, $31(a5)
	jsr	CODE_C30163
	move.w	#$AAC3, d0
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	move.b	#$01, d0
	jsr	CODE_C03C3C
	clr.b	$35(a5)
	move.b	#$FF, d0
	move.b	d0, $36(a5)
	clr.b	$2F(a5)
	rts

CODE_C22F0E:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C22F28_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	jsr	CODE_C100F0
	bcc	CODE_C22F27
	move.b	#$5E, d0
	jsr	CODE_C031DA
	jsr	CODE_C108DE

CODE_C22F27:
	rts

CODE_C22F2E:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$02, d0
	move.b	d0, $37(a5)

CODE_C22F36:
	moveq	#0, d1
	move.b	$37(a5), d1
	lea	(DATA_80AAC6).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, d1
	jsr	CODE_C301B4
	bcs	CODE_C22F46
	subq.b	#1, $37(a5)
	bne	CODE_C22F36

CODE_C22F46:
	jsr	CODE_C1023D
	andi.b	#$0F, d0

CODE_C22F4C:
	subq.b	#1, $37(a5)
	bpl.s	U508_s1
	jmp	CODE_C22F55
U508_s1:
	addi.b	#$10, d0
	bra	CODE_C22F4C

DATA_C22ECA_68k:
	dc.l	CODE_C22ECE
	dc.l	CODE_C22F0E

DATA_C22F28_68k:
	dc.l	CODE_C22F2E
	dc.l	CODE_C22F82
	dc.l	CODE_C22FC7
