; ---------------------------------------------------------------------------
; unit743: Bank $C3 object routines (CODE_C38214..CODE_C38519).
; DB = $80, D = object slot (a5), A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C38214:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C38219_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C38219_68k:
	dc.l	CODE_C38221
	dc.l	CODE_C3829A
	dc.l	CODE_C383D0
	dc.l	CODE_C38400

CODE_C38221:
	move.b	#$5E, $12(a5)
	move.b	#$81, $00(a5)
	move.b	(WRAM7E+$7E5F).l, d0		; $7EFE5F
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	(WRAM7E+$7D5F).l, $15(a5)	; $7EFD5F
	move.b	#$0A, $0F(a5)
	tst.b	$0B(a5)
	bne.s	CODE_C3826B
	; REP #$20 : LDA #DATA_80C8E1 : STA $23
	move.b	#$E1, $23(a5)
	move.b	#$C8, $24(a5)
	; SEP #$20
	clr.b	$29(a5)
	clr.b	$2A(a5)
	move.b	#$02, $01(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	addq.b	#1, $0B(a5)
	bsr.w	CODE_C384F9
	addq.b	#1, $0B(a5)
	bsr.w	CODE_C384F9
	clr.b	$2C(a5)
	jsr	CODE_C10A7E
	jsr	CODE_C03C9E
	rts

CODE_C3826B:
	; REP #$30
	move.b	#$EA, $23(a5)			; #DATA_80C8EA
	move.b	#$C8, $24(a5)
	moveq	#0, d0
	move.b	$0B(a5), d0
	andi.w	#$0003, d0
	subq.w	#1, d0
	lsl.w	#2, d0
	move.w	d0, d1
	lea	(DATA_80C8F3).l, a0
	move.b	(a0,d1.w), $05(a5)
	move.b	1(a0,d1.w), $06(a5)
	move.b	2(a0,d1.w), $08(a5)
	move.b	3(a0,d1.w), $09(a5)
	; SEP #$30
	andi.w	#$00FF, d1
	move.b	#$06, $01(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	jsr	CODE_C10A7E
	jsr	CODE_C03C9E
	rts

CODE_C3829A:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C382A8_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10A7E
	jsr	CODE_C03C9E
	rts

DATA_C382A8_68k:
	dc.l	CODE_C382B4
	dc.l	CODE_C382ED
	dc.l	CODE_C3831E
	dc.l	CODE_C38384
	dc.l	CODE_C38384
	dc.l	CODE_C383A7

CODE_C382B4:
	tst.b	$03(a5)
	bne.s	CODE_C382D0
	; REP #$20
	move.b	(W+$0C06).w, d0			; LDA.w $0C05 (odd)
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	cmpi.w	#$0E70, d0
	; SEP #$20
	blo.s	CODE_C382EC
	move.b	#$40, $27(a5)
	move.b	#$F0, d0
	jsr	CODE_C30EB0
	addq.b	#1, $03(a5)
CODE_C382D0:
	subq.b	#1, $27(a5)
	bne.s	CODE_C382EC
	move.b	#$15, (W+$00BA).w
	move.b	#$02, (W+$00BB).w
	move.b	#$02, (W+$00BC).w
	move.b	#$20, (W+$00BD).w
	move.b	#$02, $02(a5)
	clr.b	$03(a5)
CODE_C382EC:
	rts

CODE_C382ED:
	tst.b	$03(a5)
	bne.s	CODE_C382FF
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$C0, $27(a5)
	subq.b	#1, $2C(a5)
	addq.b	#1, $03(a5)
CODE_C382FF:
	btst	#7, $17(a5)
	beq.s	CODE_C38307
	jsr	CODE_C03C17
CODE_C38307:
	subq.b	#1, $27(a5)
	bne.s	CODE_C38315
	jsr	CODE_C30EE7
	move.b	#$04, $02(a5)
	clr.b	$03(a5)
CODE_C38315:
	move.b	#$02, d0
	moveq	#$01, d1
	jsr	CODE_C0265B
	rts

CODE_C3831E:
	bsr.w	CODE_C38519
	tst.b	$03(a5)
	bne.s	CODE_C38339
	move.b	#$01, d0
	jsr	CODE_C03C3C
	; REP #$20
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	clr.b	$18(a5)
	clr.b	$19(a5)
	; SEP #$20
	move.b	#$04, $1C(a5)
	addq.b	#1, $03(a5)
CODE_C38339:
	tst.b	(W+$0BC2).w
	bne.s	CODE_C38349
	jsr	CODE_C03C17
	jsr	CODE_C102BD
	bsr.w	CODE_C3847E
CODE_C38349:
	; REP #$20
	move.b	$09(a5), d0
	lsl.w	#8, d0
	move.b	$08(a5), d0
	subi.w	#$00CF, d0
	STW	d0, (W+$1E00).w
	STW	d0, (W+$1DFE).w
	move.b	$1B(a5), d0
	lsl.w	#8, d0
	move.b	$1A(a5), d0
	cmpi.w	#$0100, d0
	; SEP #$20
	bne.s	CODE_C38362
	clr.b	$1C(a5)
CODE_C38362:
	moveq	#0, d1
	move.b	$29(a5), d0
	add.b	d0, d0
	move.b	d0, d1
	; REP #$20
	lea	(DATA_80C903).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	move.b	$09(a5), d3
	lsl.w	#8, d3
	move.b	$08(a5), d3
	cmp.w	d3, d0
	; SEP #$20
	blo.s	CODE_C38383
	addq.b	#1, $29(a5)
	move.b	#$08, $02(a5)
	clr.b	$03(a5)
	move.b	$29(a5), d0
	cmpi.b	#$03, d0
	bne.s	CODE_C38383
	move.b	#$0A, $02(a5)
CODE_C38383:
	rts

CODE_C38384:
	tst.b	$03(a5)
	bne.s	CODE_C38394
	move.b	#$40, $27(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	addq.b	#1, $03(a5)
CODE_C38394:
	bsr.w	CODE_C3847E
	tst.b	(W+$0BEE).w
	bne.s	CODE_C383A6
	subq.b	#1, $27(a5)
	bne.s	CODE_C383A6
	move.b	#$04, $02(a5)
	clr.b	$03(a5)
CODE_C383A6:
	rts

CODE_C383A7:
	tst.b	$03(a5)
	bne.s	CODE_C383B7
	move.b	#$40, $27(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	addq.b	#1, $03(a5)
CODE_C383B7:
	subq.b	#1, $27(a5)
	bne.s	CODE_C383CF
	; REP #$20
	move.w	#$0500, d0
	STW	d0, (W+$1E00).w
	STW	d0, (W+$1DFE).w
	; SEP #$20
	move.b	#$04, $01(a5)
	clr.b	$02(a5)
	rts

CODE_C383CF:
	rts

CODE_C383D0:
	tst.b	$02(a5)
	bne.s	CODE_C383FB
	jsr	CODE_C10A7E
	jsr	CODE_C03C9E
	; REP #$20
	move.b	(W+$1DC6).w, d0			; LDA.w $1DC5 (odd)
	lsl.w	#8, d0
	move.b	(W+$1DC5).w, d0
	cmpi.w	#$0F00, d0
	; SEP #$20
	blo.s	CODE_C383FA
	move.b	#$17, (W+$00BA).w
	clr.b	(W+$00BB).w
	clr.b	(W+$00BD).w
	clr.b	(W+$00BC).w
	jsr	CODE_C108EF
CODE_C383FA:
	rts

CODE_C383FB:
	jsr	CODE_C108EF
	rts

CODE_C38400:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3840E_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10A7E
	jsr	CODE_C03C9E
	rts

DATA_C3840E_68k:
	dc.l	CODE_C38412
	dc.l	CODE_C38444

CODE_C38412:
	tst.b	$03(a5)
	bne.s	CODE_C3841C
	move.b	#$80, $27(a5)
	addq.b	#1, $03(a5)
CODE_C3841C:
	; REP #$10
	move.b	$0B(a5), d0
	cmpi.b	#$03, d0
	blo.s	CODE_C3842A
	subq.b	#1, $27(a5)
	bne.s	CODE_C38441
	bra.s	CODE_C38431

CODE_C3842A:
	moveq	#0, d1
	move.b	$2D(a5), d1
	lsl.w	#8, d1
	move.b	$2C(a5), d1
	lea	(W).w, a0
	tst.b	$2C(a0,d1.w)
	bpl.s	CODE_C38441
CODE_C38431:
	move.b	#$02, $02(a5)
	clr.b	$03(a5)
	move.b	#$2B, d0
	jsr	CODE_C031DA
	move.b	#$40, $27(a5)
CODE_C38441:
	; SEP #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts

CODE_C38444:
	tst.b	$03(a5)
	bne.s	CODE_C3846F
	subq.b	#1, $27(a5)
	bne.s	CODE_C38463
	move.b	#$30, $1C(a5)
	; REP #$20
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	clr.b	$18(a5)
	clr.b	$19(a5)
	; SEP #$20
	addq.b	#1, $03(a5)
	move.b	#$2C, d0
	jsr	CODE_C031DA
CODE_C38463:
	; REP #$20 : LDA $08 : EOR #$0001 : STA $08 : SEP #$20
	eori.b	#$01, $08(a5)
	rts

CODE_C3846F:
	jsr	CODE_C102A9
	jsr	CODE_C100F0
	bcc.s	CODE_C3847D
	move.b	#$04, $01(a5)
CODE_C3847D:
	rts

CODE_C3847E:
	; REP #$30
	clr.w	(W+$000C).w
	move.w	#$1980, d1
	lea	(W).w, a0
CODE_C38486:
	; REP #$21 : TXA : ADC #$0040 : TAX
	addi.w	#$0040, d1
	cmpi.w	#$1DC0, d1
	bhs.w	CODE_C384F3
	tst.b	(a0,d1.w)
	beq.s	CODE_C38486
	cmpi.b	#$36, $0A(a0,d1.w)
	bne.s	CODE_C38486
	LDW	(W+$000C).w, d0
	addq.w	#1, d0
	STW	d0, (W+$000C).w
	move.b	6(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	5(a0,d1.w), d0
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	sub.w	d3, d0
	bpl.s	CODE_C384B4
	neg.w	d0
CODE_C384B4:
	STW	d0, (W+$0000).w
	cmpi.w	#$0050, d0
	bhs.s	CODE_C38486
	move.b	9(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	8(a0,d1.w), d0
	move.b	$09(a5), d3
	lsl.w	#8, d3
	move.b	$08(a5), d3
	sub.w	d3, d0
	bhs.s	CODE_C38486			; SEC : SBC $08 : BCS
	neg.w	d0
	STW	d0, (W+$0002).w
	cmpi.w	#$002A, d0
	bhs.s	CODE_C38486
	cmpi.w	#$0028, d0
	bhs.s	CODE_C384DE
	move.b	$09(a5), d0
	lsl.w	#8, d0
	move.b	$08(a5), d0
	subi.w	#$0028, d0
	move.b	d0, 8(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 9(a0,d1.w)
CODE_C384DE:
	clr.b	$1A(a0,d1.w)
	clr.b	$1B(a0,d1.w)
	; SEP #$20
	clr.b	7(a0,d1.w)
	ori.b	#$02, $26(a0,d1.w)
	clr.b	$29(a0,d1.w)
	bra.w	CODE_C38486

CODE_C384F3:
	; SEP #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move.b	(W+$000C).w, d0
	rts

CODE_C384F9:
	; REP #$10
	jsr	CODE_C10818
	bne.s	CODE_C38516
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)
	move.b	#$04, $0A(a0,d1.w)
	move.b	$0B(a5), $0B(a0,d1.w)
	; REP #$20 : TDC : STA $002C,x
	move.w	a5, d0
	subi.w	#$8000, d0
	move.b	d0, $2C(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $2D(a0,d1.w)
	; SEP #$20
CODE_C38516:
	; SEP #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts

CODE_C38519:
	move.b	#$08, d0
	moveq	#$02, d1
	jsr	CODE_C0265B
	rts
