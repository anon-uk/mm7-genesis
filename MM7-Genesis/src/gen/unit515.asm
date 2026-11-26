; ---------------------------------------------------------------------------
; unit515: bank $C2 boss/enemy routines CODE_C23D4B .. CODE_C252EE
; D = current object (a5), DB = $80. Widths from shard annotations.
; ---------------------------------------------------------------------------

CODE_C23D4B:
	jsr	CODE_C10257

CODE_C23D4F:
	bra	CODE_C23DAE

CODE_C23D52:
	move.w	#$0040, d0
	STW	d0, $1C(a5)
	clr.w	$1A(a5)
	clr.w	$18(a5)
	addq.b	#1, $29(a5)
	clr.b	$33(a5)
	move.b	#$08, d0
	move.b	d0, $02(a5)
	jsr	CODE_C102A9
	bra	CODE_C23D4F

CODE_C23D6D:
	move.b	$33(a5), d0
	beq	CODE_C23D75
	subq.b	#1, $33(a5)
	bne	CODE_C23D75

CODE_C23D75:
	move.b	$25(a5), d0
	move.b	d0, d3
	andi.b	#$02, d3
	beq	CODE_C23DAA
	move.b	$14(a5), d0
	move.b	d0, d3
	andi.b	#$40, d3
	beq	CODE_C23D88
	move.w	#$0006, d0
	bra	CODE_C23D8B

CODE_C23D88:
	move.w	#$FFFA, d0

CODE_C23D8B:
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	add.w	d3, d0
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	clr.w	$1A(a5)
	clr.w	$1C(a5)
	LDW	$18(a5), d0
	bne	CODE_C23D9C
	LDW	$36(a5), d0
	STW	d0, $18(a5)

CODE_C23D9C:
	clr.b	$29(a5)
	move.b	#$06, d0
	move.b	d0, $02(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C

CODE_C23DAA:
	jsr	CODE_C102A9

CODE_C23DAE:
	jsr	CODE_C30450
	jsr	CODE_C15DB5
	bvs	CODE_C23DC3
	beq	CODE_C23DBE
	move.b	#$0E, d0
	move.b	d0, d3
	not.b	d3
	and.b	d3, $14(a5)

CODE_C23DBE:
	jsr	CODE_C03C17
	rts

CODE_C23DC3:
	move.b	#$80, d0
	or.b	d0, $2E(a5)
	bra	CODE_C23DBE

CODE_C23DC9:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C23DCE_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C23DD2:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$08, d0
	move.b	d0, $33(a5)
	move.b	#$04, d0
	jsr	CODE_C03C3C
	LDW	$34(a5), d0
	andi.w	#$000F, d0
	lsl.w	#1, d0
	lsl.w	#1, d0
	move.w	d0, d1
	lea	(DATA_80AC5C).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	bsr	CODE_C23F06
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	add.w	d3, d0
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	lea	(DATA_80AC5C+$01).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	bsr	CODE_C23F06
	LDW	$08(a5), d3
	add.w	d3, d0
	STW	d0, $08(a5)
	lea	(DATA_80AC5C+$02).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	bsr	CODE_C23F06
	STW	d0, $18(a5)
	move.w	#$0080, d0
	STW	d0, $1A(a5)
	move.w	#$0040, d0
	STW	d0, $1C(a5)
	lea	(DATA_80AC5C+$03).l, a0
	move.b	(a0,d1.w), d0
	or.b	$14(a5), d0
	move.b	d0, $14(a5)
	clr.b	$34(a5)
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts

CODE_C23E20:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C23E25_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C23E29:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$08, d0
	move.b	d0, $33(a5)
	move.b	$34(a5), d0
	addi.b	#$05, d0
	jsr	CODE_C03C3C
	LDW	$34(a5), d0
	andi.w	#$000F, d0
	lsl.w	#1, d0
	lsl.w	#1, d0
	lsl.w	#1, d0
	move.w	d0, d1
	lea	(DATA_80AC6C).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	add.w	d3, d0
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	lea	(DATA_80AC6C+$02).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	LDW	$08(a5), d3
	add.w	d3, d0
	STW	d0, $08(a5)
	lea	(DATA_80AC6C+$04).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	STW	d0, $18(a5)
	lea	(DATA_80AC6C+$06).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	STW	d0, $1A(a5)
	move.w	#$0040, d0
	STW	d0, $1C(a5)
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	clr.b	$34(a5)
	rts

CODE_C23E69:
	jsr	CODE_C102A9
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcc	CODE_C23E7D
	move.b	#$0E, d0
	move.b	d0, $02(a5)

CODE_C23E7D:
	rts

CODE_C23E7E:
	move.w	#$0480, d0
	STW	d0, $1A(a5)
	move.w	#$0040, d0
	STW	d0, $1C(a5)
	move.b	#$08, d0
	move.b	d0, $02(a5)
	addq.b	#1, $29(a5)
	move.b	#$0A, d0
	move.b	d0, $33(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	rts

CODE_C23E9D:
	jsr	CODE_C10889
	bne	CODE_C23EEF
	move.b	#$0A, d0
	lea	(W+$0002).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$04, d0
	lea	(W+$000F).w, a0
	move.b	d0, (a0,d1.w)

CODE_C23EAF:
	move.b	#$02, d0
	lea	(W+$0001).w, a0
	move.b	d0, (a0,d1.w)
	lea	(W+$0000).w, a0
	addq.b	#1, (a0,d1.w)
	move.b	#$02, d0
	lea	(W+$002E).w, a0
	move.b	d0, (a0,d1.w)
	move.b	$0A(a5), d0
	lea	(W+$000A).w, a0
	move.b	d0, (a0,d1.w)
	move.b	$12(a5), d0
	lea	(W+$0012).w, a0
	move.b	d0, (a0,d1.w)
	move.b	$14(a5), d0
	lea	(W+$0014).w, a0
	move.b	d0, (a0,d1.w)
	lea	(W+$0038).w, a0
	clr.b	(a0,d1.w)
	lea	(W+$0031).w, a0
	clr.b	(a0,d1.w)
	move.b	$15(a5), d0
	lea	(W+$0015).w, a0
	move.b	d0, (a0,d1.w)
	move.b	$34(a5), d0
	lea	(W+$0034).w, a0
	move.b	d0, (a0,d1.w)
	addq.b	#1, $34(a5)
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
	move.w	#$AC53, d0
	lea	(W+$0023).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0

CODE_C23EEF:
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts

CODE_C23EF2:
	jsr	CODE_C10889
	bne	CODE_C23EEF
	move.b	#$0C, d0
	lea	(W+$0002).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$06, d0
	lea	(W+$000F).w, a0
	move.b	d0, (a0,d1.w)
	bra	CODE_C23EAF

CODE_C23F06:
	andi.w	#$00FF, d0
	move.w	d0, d3
	andi.w	#$0080, d3
	beq	CODE_C23F13
	ori.w	#$FF00, d0

CODE_C23F13:
	rts

CODE_C25278:
	rts

CODE_C25279:
	LDW	$1C(a5), d1
	lea	(W+$0034).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	andi.w	#$0001, d0
	beq	CODE_C25297
	bra	CODE_C25293

CODE_C25287:
	LDW	$1C(a5), d1
	lea	(W+$0034).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	andi.w	#$0001, d0
	bne	CODE_C25297

CODE_C25293:
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	subq.w	#1, d3
	move.b	d3, $05(a5)
	ror.w	#8, d3
	move.b	d3, $06(a5)
	ror.w	#8, d3
	bra	CODE_C25299

CODE_C25297:
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	addq.w	#1, d3
	move.b	d3, $05(a5)
	ror.w	#8, d3
	move.b	d3, $06(a5)
	ror.w	#8, d3

CODE_C25299:
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts

CODE_C2529C:
	LDW	$1C(a5), d1
	lea	(W+$0014).w, a0
	move.b	(a0,d1.w), d0
	or.b	$32(a5), d0
	move.b	d0, $14(a5)
	clr.b	$0E(a5)
	move.b	#$20, d0
	move.b	d0, $2E(a5)
	lea	(W+$0035).w, a0
	move.b	(a0,d1.w), d0
	bmi	CODE_C252BE
	lea	(W+$0002).w, a0
	move.b	(a0,d1.w), d0
	move.w	#$0000, d1
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move.b	d0, d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C252C5_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C252BE:
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	jsr	CODE_C108EF
	rts

CODE_C252D5:
	cmp.b	$35(a5), d0
	beq	CODE_C252EE
	move.b	d0, $35(a5)
	clr.b	$03(a5)
	move.b	#$07, d0
	jsr	CODE_C03C3C
	moveq	#$08, d2
	jsr	CODE_C25332
	move.b	#$32, d0
	move.b	d0, $33(a5)
	jmp	CODE_C25310

CODE_C252EE:
	move.b	$33(a5), d0
	bne.s	U515_s1
	jmp	CODE_C25302
U515_s1:
	subq.b	#1, $33(a5)
	move.b	$35(a5), d0
	bne.s	U515_s2
	jmp	CODE_C252FD
U515_s2:
	jsr	CODE_C25387
	jmp	CODE_C25310

DATA_C23DCE_68k:
	dc.l	CODE_C23DD2
	dc.l	CODE_C23E69

DATA_C23E25_68k:
	dc.l	CODE_C23E29
	dc.l	CODE_C23E69

DATA_C252C5_68k:
	dc.l	CODE_C252D5
	dc.l	CODE_C25331
	dc.l	CODE_C252D5
	dc.l	CODE_C25315
	dc.l	CODE_C25331
	dc.l	CODE_C25331
	dc.l	CODE_C25331
	dc.l	CODE_C25331
