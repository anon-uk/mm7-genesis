; ---------------------------------------------------------------------------
; unit521: bank $C2 boss/enemy routines CODE_C2626C .. CODE_C264E2
; D = current object (a5), DB = $80. Widths from shard annotations.
; ---------------------------------------------------------------------------

CODE_C2626C:
	LDW	$18(a5), d0
	eori.w	#$FFFF, d0
	addq.w	#1, d0
	STW	d0, $18(a5)
	move.b	#$06, d0
	move.b	d0, $02(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	rts

CODE_C26283:
	move.b	$17(a5), d0
	bpl	CODE_C2628F
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne	CODE_C2628F
	clr.b	$02(a5)
	rts

CODE_C2628F:
	move.b	$13(a5), d0
	cmpi.b	#$02, d0
	bne	CODE_C262A0
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne	CODE_C262A0
	move.b	$14(a5), d0
	eori.b	#$40, d0
	move.b	d0, $14(a5)

CODE_C262A0:
	jsr	CODE_C03C17
	rts

CODE_C262A5:
	move.b	$03(a5), d0
	bne	CODE_C262B1
	move.b	#$03, d0
	jsr	CODE_C03C3C
	addq.b	#1, $03(a5)

CODE_C262B1:
	LDW	$36(a5), d1
	lea	(W+$0001).w, a0
	move.b	(a0,d1.w), d0
	cmpi.b	#$04, d0
	beq	CODE_C262EB
	bsr	CODE_C2639E
	move.w	#$AE44, d0
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	lea	(W+$0013).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	andi.w	#$000F, d0
	cmpi.w	#$0002, d0
	bne	CODE_C262D6
	move.w	#$AE48, d0
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0

CODE_C262D6:
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	clr.b	$30(a5)
	jsr	CODE_C3054F
	jsr	CODE_C30450
	jsr	CODE_C03C17
	jsr	CODE_C03C72
	rts

CODE_C262EB:
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	jsr	CODE_C108EF
	rts

CODE_C262F2:
	LDW	$36(a5), d1
	lea	(W+$0001).w, a0
	move.b	(a0,d1.w), d0
	cmpi.b	#$04, d0
	beq	CODE_C2633B
	lea	(W+$0002).w, a0
	move.b	(a0,d1.w), d0
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	cmpi.b	#$06, d0
	beq	CODE_C26312
	cmp.b	$03(a5), d0
	beq	CODE_C26329
	move.b	d0, $03(a5)
	cmpi.b	#$04, d0
	bmi	CODE_C26319
	bra	CODE_C26315

CODE_C26312:
	move.b	d0, $03(a5)
	rts

CODE_C26315:
	move.b	#$02, d0
	bra	CODE_C26325

CODE_C26319:
	move.b	$03(a5), d0
	bne	CODE_C26323
	move.b	#$27, d0
	jsr	CODE_C03205

CODE_C26323:
	move.b	#$01, d0

CODE_C26325:
	jsr	CODE_C03C3C

CODE_C26329:
	LDW	$36(a5), d1
	bsr	CODE_C2639E
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	jsr	CODE_C03C17
	jsr	CODE_C03C72
	rts

CODE_C2633B:
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	jsr	CODE_C108EF
	rts

CODE_C26342:
	jsr	CODE_C10889
	bne	CODE_C2639B
	move.b	#$08, d0
	lea	(W+$0002).w, a0
	move.b	d0, (a0,d1.w)
	lea	(W+$0003).w, a0
	clr.b	(a0,d1.w)
	bra	CODE_C26364

CODE_C26354:
	jsr	CODE_C10889
	bne	CODE_C2639B
	move.b	#$0A, d0
	lea	(W+$0002).w, a0
	move.b	d0, (a0,d1.w)
	lea	(W+$0003).w, a0
	move.b	d0, (a0,d1.w)

CODE_C26364:
	move.b	#$02, d0
	lea	(W+$0001).w, a0
	move.b	d0, (a0,d1.w)
	lea	(W+$0000).w, a0
	addq.b	#1, (a0,d1.w)
	move.b	$0A(a5), d0
	lea	(W+$000A).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$06, d0
	lea	(W+$000F).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$03, d0
	lea	(W+$0031).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$08, d0
	lea	(W+$002E).w, a0
	move.b	d0, (a0,d1.w)
	move.b	$12(a5), d0
	lea	(W+$0012).w, a0
	move.b	d0, (a0,d1.w)
	move.b	$15(a5), d0
	lea	(W+$0015).w, a0
	move.b	d0, (a0,d1.w)
	move.b	$14(a5), d0
	lea	(W+$0014).w, a0
	move.b	d0, (a0,d1.w)
	move.w	#$AE4C, d0
	lea	(W+$0023).w, a0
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

CODE_C2639B:
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts

CODE_C2639E:
	lea	(W+$0005).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	lea	(W+$0008).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	STW	d0, $08(a5)
	LDW	(W+$00D2).w, d0
	andi.w	#$0001, d0
	beq	CODE_C263B6
	LDW	$08(a5), d3
	subq.w	#1, d3
	STW	d3, $08(a5)
	bra	CODE_C263B8

CODE_C263B6:
	LDW	$08(a5), d3
	addq.w	#1, d3
	STW	d3, $08(a5)

CODE_C263B8:
	lea	(W+$0014).w, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $14(a5)
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts

CODE_C263C2:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C263D8_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	$01(a5), d0
	beq	CODE_C263D3
	jsr	CODE_C03A99
	jsr	CODE_C03C9E

CODE_C263D3:
	move.b	(W+$0C65).w, d3
	ori	#$10, ccr
	roxl.b	#1, d3
	move	sr, d4
	move.b	d3, (W+$0C65).w
	move	d4, ccr	; carry out of ROL is live at RTS
	rts

CODE_C263E2:
	moveq	#0, d1
	move.b	$02(a5), d1
	bne	CODE_C26409
	move.b	(W+$0C80).w, d0
	beq	CODE_C263F2
	move.b	(W+$0C8A).w, d0
	cmpi.b	#$02, d0
	bne	CODE_C26408

CODE_C263F2:
	addq.b	#1, $02(a5)
	move.b	(W+$0C0A).w, d0
	bne	CODE_C26408
	jsr	CODE_C04BA3
	clr.b	(W+$0BC7).w
	jsr	CODE_C12C9B
	jsr	CODE_C12D08

CODE_C26408:
	rts

CODE_C26409:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	move.b	#$59, d0
	move.b	d0, $12(a5)
	move.b	#$20, d0
	move.b	d0, $15(a5)
	move.b	#$02, d0
	move.b	d0, $0F(a5)
	move.b	#$04, d0
	or.b	d0, $14(a5)
	move.b	#$7C, d0
	moveq	#$20, d1
	jsr	CODE_C008F4
	move.b	#$40, d0
	move.b	d0, d3
	not.b	d3
	and.b	d3, $14(a5)
	move.w	#$C2EF, d0
	STW	d0, $2C(a5)
	move.w	#$0000, d1
	move.w	#$0040, d2
	move.b	(W+$1DC6).w, d0
	lsl.w	#8, d0
	move.b	(W+$1DC5).w, d0
	tst.w	d0
	addi.w	#$0080, d0
	move.b	(W+$0C06).w, d3
	lsl.w	#8, d3
	move.b	(W+$0C05).w, d3
	cmp.w	d3, d0
	bcc	CODE_C26449
	move.w	#$0100, d1
	move.w	#$0000, d2

CODE_C26449:
	move.w	d2, d0
	LDW	$14(a5), d4
	or.w	d0, d4
	STW	d4, $14(a5)
	move.w	d1, d0
	move.b	(W+$1DC6).w, d3
	lsl.w	#8, d3
	move.b	(W+$1DC5).w, d3
	add.w	d3, d0
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	LDW	(W+$1DC8).w, d0
	subi.w	#$0010, d0
	STW	d0, $08(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	rts

CODE_C26465:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2646A_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C2646C:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C26471_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C26479:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$44, d0
	jsr	CODE_C03205
	move.w	#$FD00, d1
	move.b	$14(a5), d6
	lsl.w	#8, d6
	move.b	$13(a5), d6
	btst	#14, d6
	beq	CODE_C2648F
	move.w	#$0300, d1

CODE_C2648F:
	STW	d1, $18(a5)
	move.w	#$F200, d0
	STW	d0, $1A(a5)
	move.b	#$C0, d0
	move.b	d0, $1C(a5)
	clr.b	$33(a5)

CODE_C2649E:
	jsr	CODE_C03C17
	jsr	CODE_C26690
	jsr	CODE_C102BD
	move.b	$1B(a5), d0
	bmi	CODE_C264C6
	move.b	$33(a5), d0
	bne	CODE_C264B9
	addq.b	#1, $33(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C

CODE_C264B9:
	move.b	$1B(a5), d0
	cmpi.b	#$03, d0
	bcs	CODE_C264C3
	move.b	#$04, d0
	move.b	d0, $03(a5)

CODE_C264C3:
	bsr	CODE_C264C7

CODE_C264C6:
	rts

CODE_C264C7:
	LDW	$18(a5), d0
	cmpi.w	#$0010, d0
	bne.s	U521_s1
	jmp	CODE_C264F7
U521_s1:
	cmpi.w	#$FFF0, d0
	bne.s	U521_s2
	jmp	CODE_C264F7
U521_s2:
	bmi.s	U521_s3
	jmp	CODE_C264E7
U521_s3:
	addi.w	#$0022, d0
	bpl	CODE_C264E2
	cmpi.w	#$FFF0, d0
	bcc.s	U521_s4
	jmp	CODE_C264F5
U521_s4:

CODE_C264E2:
	move.w	#$FFF0, d0
	jmp	CODE_C264F5

DATA_C263D8_68k:
	dc.l	CODE_C263E2
	dc.l	CODE_C26465
	dc.l	CODE_C26544
	dc.l	CODE_C265C5
	dc.l	CODE_C26654

DATA_C2646A_68k:
	dc.l	CODE_C2646C

DATA_C26471_68k:
	dc.l	CODE_C26479
	dc.l	CODE_C2649E
	dc.l	CODE_C264FA
	dc.l	CODE_C2652A
