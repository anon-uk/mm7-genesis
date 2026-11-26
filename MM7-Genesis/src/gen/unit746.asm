; ---------------------------------------------------------------------------
; unit746: Bank $C3 object routines (CODE_C389FD..CODE_C38B8A).
; DB = $80, D = object slot (a5), A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C389FD:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C38A02_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C38A02_68k:
	dc.l	CODE_C38A08
	dc.l	CODE_C38A65
	dc.l	CODE_C38B37

CODE_C38A08:
	addq.b	#2, $01(a5)
	move.b	#$3C, $12(a5)
	moveq	#$49, d1
	move.b	(WRAM7E+$7D49).l, $15(a5)	; $7EFD00,x (x=$49)
	move.b	(WRAM7E+$7E49).l, d0		; $7EFE00,x (x=$49)
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	#$08, $0F(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	$0B(a5), d0
	andi.b	#$0F, d0
	lsl.b	#2, d0
	moveq	#0, d1
	move.b	d0, d1
	; REP #$20
	lea	(DATA_80C96F).l, a0
	move.b	(a0,d1.w), $05(a5)
	move.b	1(a0,d1.w), $06(a5)
	move.b	2(a0,d1.w), d0
	move.b	3(a0,d1.w), d3
	lsl.w	#8, d3
	move.b	d0, d3
	move.b	#$5D, $23(a5)			; #DATA_80C95D
	move.b	#$C9, $24(a5)
	addi.w	#$FFFE, d3			; LDA $08 : CLC : ADC #$FFFE : STA $08
	move.b	d3, $08(a5)
	ror.w	#8, d3
	move.b	d3, $09(a5)
	; SEP #$20
	move.b	$0B(a5), d0
	andi.b	#$0F, d0
	moveq	#0, d1
	move.b	d0, d1
	lea	(DATA_80C9C3).l, a0
	move.b	(a0,d1.w), $18(a5)
	move.b	d1, d0
	addq.b	#1, d0
	move.b	d0, $1D(a5)
	move.b	#$01, $19(a5)
	clr.b	$1B(a5)
	move.b	#$00, d0
	bsr.w	CODE_C38B4A
CODE_C38A65:
	subq.b	#1, $19(a5)
	bne.s	CODE_C38ABF
	addq.b	#2, $18(a5)
CODE_C38A6F:
	moveq	#0, d1
	move.b	$0B(a5), d0
	add.b	d0, d0
	move.b	d0, d1
	; REP #$20
	lea	(DATA_80C9A7).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STW	d0, (W+$0000).w
	moveq	#0, d3
	move.b	$18(a5), d3
	add.w	d0, d3				; REP #$10 : TAX (16-bit unsigned offset)
	moveq	#0, d1
	move.w	d3, d1
	lea	(DATA_80C9A7).l, a0
	adda.l	d1, a0
	move.b	1(a0), d0			; A16 load: high byte in B for XBA at C38A94!
	lsl.w	#8, d0
	move.b	(a0), d0
	; SEP #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	tst.b	d0
	bne.s	CODE_C38A94
	clr.b	$18(a5)
	bra.s	CODE_C38A6F

CODE_C38A94:
	move.b	d0, $19(a5)
	ror.w	#8, d0				; XBA
	move.b	d0, $1A(a5)
	lsr.b	#2, d0
	andi.b	#$03, d0
	bne.s	CODE_C38AA3
	moveq	#0, d2
	move.b	$1B(a5), d2
	bne.s	CODE_C38AA7
CODE_C38AA3:
	jsr	CODE_C03C3C
CODE_C38AA7:
	move.b	$1A(a5), d0
	andi.b	#$03, d0
	cmpi.b	#$01, d0
	beq.s	CODE_C38AB9
	cmpi.b	#$03, d0
	bne.s	CODE_C38ABF
	andi.b	#$BF, $14(a5)
	bra.s	CODE_C38ABF

CODE_C38AB9:
	ori.b	#$40, $14(a5)
CODE_C38ABF:
	move.b	$1A(a5), d0
	andi.b	#$03, d0
	lsl.b	#2, d0
	moveq	#0, d1
	move.b	d0, d1
	; REP #$20
	lea	(DATA_80CABE).l, a0
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	move.b	1(a0,d1.w), d3
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	add.w	d3, d0
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	move.b	$09(a5), d0
	lsl.w	#8, d0
	move.b	$08(a5), d0
	move.b	3(a0,d1.w), d3
	lsl.w	#8, d3
	move.b	2(a0,d1.w), d3
	add.w	d3, d0
	move.b	d0, $08(a5)
	ror.w	#8, d0
	move.b	d0, $09(a5)
	; SEP #$20
	btst	#7, $1A(a5)
	beq.s	CODE_C38B10
	bsr.s	CODE_C38B3C
	jsr	CODE_C10A4A
	bcc.s	CODE_C38B10
	btst	#1, (W+$0C26).w
	beq.s	CODE_C38B10
	tst.b	$1B(a5)
	bne.s	CODE_C38B2E
	; REP #$20
	move.b	#$66, $23(a5)			; #DATA_80C966
	move.b	#$C9, $24(a5)
	; SEP #$20
	addq.b	#1, $1B(a5)
	addq.b	#1, (W+$0BE8).w
	move.b	#$5C, d0
	jsr	CODE_C031DA
	move.b	#$05, d0
	jsr	CODE_C03C3C
	bra.s	CODE_C38B2E

CODE_C38B10:
	tst.b	$1B(a5)
	beq.s	CODE_C38B2E
	btst	#7, $1A(a5)
	beq.s	CODE_C38B29
	; REP #$20
	move.b	#$5D, $23(a5)			; #DATA_80C95D
	move.b	#$C9, $24(a5)
	; SEP #$20
	move.b	#$06, d0
	jsr	CODE_C03C3C
CODE_C38B29:
	subq.b	#1, $1B(a5)
	subq.b	#1, (W+$0BE8).w
CODE_C38B2E:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

CODE_C38B37:
	jsr	CODE_C108EF
	rts

CODE_C38B3C:
	subq.b	#1, $1D(a5)
	bne.s	CODE_C38B49
	move.b	#$10, $1D(a5)
	move.b	#$02, d0
	bsr.s	CODE_C38B4A
CODE_C38B49:
	rts

CODE_C38B4A:
	; REP #$10
	move.b	d0, (W+$0000).w
	jsr	CODE_C1083B			; returns A8 X16
	bne.s	CODE_C38B8A
	lea	(W).w, a0
	clr.b	1(a0,d1.w)
	addq.b	#1, (a0,d1.w)
	move.b	#$2C, $0A(a0,d1.w)
	move.b	(W+$0000).w, d0
	move.b	d0, $0B(a0,d1.w)
	cmpi.b	#$02, d0
	; REP #$20
	bhs.s	CODE_C38B78
	move.b	$05(a5), 5(a0,d1.w)
	move.b	$06(a5), 6(a0,d1.w)
	move.b	$08(a5), 8(a0,d1.w)
	move.b	$09(a5), 9(a0,d1.w)
	bra.s	CODE_C38B86

CODE_C38B78:
	move.b	$05(a5), 5(a0,d1.w)
	move.b	$06(a5), 6(a0,d1.w)
	move.b	$09(a5), d0
	lsl.w	#8, d0
	move.b	$08(a5), d0
	addi.w	#$000D, d0
	move.b	d0, 8(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 9(a0,d1.w)
CODE_C38B86:
	move.w	a5, d0
	subi.w	#$8000, d0			; TDC
	move.b	d0, 2(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 3(a0,d1.w)
CODE_C38B8A:
	; SEP #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts
