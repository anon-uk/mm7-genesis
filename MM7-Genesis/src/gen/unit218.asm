; ---------------------------------------------------------------------------
; unit218: Bank $C3 object routines (CODE_C3BCCC..CODE_C3C8C6).
; DB = $80, D = object slot (a5), A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C3BCCC:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3BCD6_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C9E
	rts

DATA_C3BCD6_68k:
	dc.l	CODE_C3BCDA
	dc.l	CODE_C3BD12

CODE_C3BCDA:
	move.b	$03(a5), d0
	bne.s	CODE_C3BCF6
	LDWB	(W+$0C05).w, (W+$0C06).w, d0	; REP #$20 : LDA $0C05 (odd)
	cmpi.w	#$1A40, d0			; CMP #$1A40 : SEP #$20 : BCC
	blo.s	CODE_C3BD11
	move.b	#$04, d0
	jsr	CODE_C02D96
	move.b	#$40, d0
	move.b	d0, $0C(a5)
	addq.b	#1, $03(a5)
CODE_C3BCF6:
	subq.b	#1, $0C(a5)
	bne.s	CODE_C3BD02
	move.b	#$30, d0
	move.b	d0, $1C(a5)
	move.b	#$02, d0
	move.b	d0, $02(a5)
CODE_C3BD02:
	LDWB	$08(a5), $09(a5), d0		; REP #$20 : LDA $08 : EOR #$0001 : STA $08
	eori.w	#$0001, d0
	STWB	d0, $08(a5), $09(a5)
	clr.b	$1A(a5)				; STZ $1A
	clr.b	$1B(a5)
	clr.b	$18(a5)				; STZ $18 : SEP #$20
	clr.b	$19(a5)
CODE_C3BD11:
	rts

CODE_C3BD12:
	jsr	CODE_C102A9
	jsr	CODE_C100F0
	bcc.s	CODE_C3BD20
	move.b	#$04, d0
	move.b	d0, $01(a5)
CODE_C3BD20:
	rts

CODE_C3BD21:
	jsr	CODE_C108EF
	rts

CODE_C3C2D1:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3C2D6_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3C2D6_68k:
	dc.l	CODE_C3C2EC
	dc.l	CODE_C3C31F
	dc.l	CODE_C3C387
	dc.l	CODE_C3C388
	dc.l	CODE_C3C3E6
	dc.l	CODE_C3C411
	dc.l	CODE_C3C4D4
	dc.l	CODE_C3C50A
	dc.l	CODE_C3C53C
	dc.l	CODE_C3C5F9
	dc.l	CODE_C3C66F

CODE_C3C2EC:
	moveq	#0, d1
	move.b	$02(a5), d1
	bne.s	CODE_C3C30E
	move.b	(W+$0BE8).w, d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq.s	CODE_C3C31E
	bsr	CODE_C3C6C1
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.w	#$0080, d0			; REP #$20 : LDA #$0080 : STA $05
	STWB	d0, $05(a5), $06(a5)
	move.w	#$007A, d0			; LDA #$007A : STA $08 : SEP #$20
	STWB	d0, $08(a5), $09(a5)
CODE_C3C30E:
	jsr	CODE_C03C17
	jsr	CODE_C03CC4
	move.b	$17(a5), d0
	bpl.s	CODE_C3C31E
	jsr	CODE_C108EF
CODE_C3C31E:
	rts

CODE_C3C31F:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3C329_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03CC4
	rts

DATA_C3C329_68k:
	dc.l	CODE_C3C331
	dc.l	CODE_C3C342
	dc.l	CODE_C3C355
	dc.l	CODE_C3C37D

CODE_C3C331:
	bsr	CODE_C3C6C1
	move.b	#$23, d0
	move.b	d0, $14(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	move.b	#$78, d0
	move.b	d0, $18(a5)
CODE_C3C342:
	move.b	(W+$0BE8).w, d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq.s	CODE_C3C351
	subq.b	#1, $18(a5)
	bne.s	CODE_C3C351
	move.b	#$04, d0
	move.b	d0, $02(a5)
CODE_C3C351:
	bsr	CODE_C3C6A8
	rts

CODE_C3C355:
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	bpl.s	CODE_C3C365
	move.b	#$06, d0
	move.b	d0, $02(a5)
	move.b	#$40, d0
	move.b	d0, $18(a5)
CODE_C3C365:
	move.b	$17(a5), d0
	andi.b	#$01, d0
	beq.s	CODE_C3C371
	move.b	#$75, d0
	jsr	CODE_C03205
CODE_C3C371:
	btst	#6, $17(a5)			; BIT $17 : BVC
	beq.s	CODE_C3C37A
	move.b	#$04, d0
	ori.b	#$04, (W+$0BE8).w		; TSB $0BE8
CODE_C3C37A:
	bra	CODE_C3C6A8

CODE_C3C3D3:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$86, d0
	move.b	d0, $12(a5)
	move.b	#$02, d0
	move.b	d0, $0F(a5)
	clr.b	$15(a5)
	move.b	#$2D, d0
	move.b	d0, $14(a5)
	rts

CODE_C3C411:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3C41B_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C9E
	rts

DATA_C3C41B_68k:
	dc.l	CODE_C3C427
	dc.l	CODE_C3C445
	dc.l	CODE_C3C44E
	dc.l	CODE_C3C494
	dc.l	CODE_C3C4B4
	dc.l	CODE_C3C4D4

CODE_C3C427:
	move.w	#$00CF, d0			; REP #$20 : LDA #$00CF : STA $05
	STWB	d0, $05(a5), $06(a5)
	move.w	#$0090, d0			; LDA #$0090 : STA $08 : SEP #$20
	STWB	d0, $08(a5), $09(a5)
CODE_C3C435:
	bsr.s	CODE_C3C3D3
	move.b	#$30, d0
	andi.b	#$CF, $14(a5)			; TRB $14
	move.b	#$30, d0
	move.b	d0, $18(a5)
	clr.b	$1C(a5)
	bra	CODE_C3C69E

CODE_C3C445:
	subq.b	#1, $18(a5)
	bne.s	CODE_C3C44D
	moveq	#$04, d1
	move.b	d1, $02(a5)
CODE_C3C44D:
	rts

CODE_C3C44E:
	jsr	CODE_C04D9D
	move.b	(W+$0002).w, d0
CODE_C3C455:
	andi.b	#$0F, d0
	cmp.b	$1C(a5), d0
	beq.s	CODE_C3C493
	sub.b	$1C(a5), d0			; SEC : SBC $1C
	bpl.s	CODE_C3C473
	neg.b	d0				; EOR #$FF : INC
	moveq	#$06, d1
	addq.b	#1, $1C(a5)
	cmpi.b	#$05, d0			; CMP #$05 : BCS
	bhs.s	CODE_C3C481
	moveq	#$08, d1
	subq.b	#2, $1C(a5)			; DEC $1C : DEC $1C
	bra.s	CODE_C3C481

CODE_C3C473:
	moveq	#$08, d1
	subq.b	#1, $1C(a5)
	cmpi.b	#$05, d0			; CMP #$05 : BCS
	bhs.s	CODE_C3C481
	moveq	#$06, d1
	addq.b	#2, $1C(a5)			; INC $1C : INC $1C
CODE_C3C481:
	move.b	d1, $02(a5)
	move.b	$1C(a5), d0
	bpl.s	CODE_C3C48D
	move.b	#$09, d0
	move.b	d0, $1C(a5)
	bra.s	CODE_C3C493

CODE_C3C48D:
	cmpi.b	#$0A, d0			; CMP #$0A : BCC
	blo.s	CODE_C3C493
	clr.b	$1C(a5)
CODE_C3C493:
	rts

CODE_C3C4D4:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3C4DE_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C9E
	rts

DATA_C3C4DE_68k:
	dc.l	CODE_C3C4EA
	dc.l	CODE_C3C445
	dc.l	CODE_C3C4FB
	dc.l	CODE_C3C494
	dc.l	CODE_C3C4B4
	dc.l	CODE_C3C509

CODE_C3C4EA:
	move.w	#$00C5, d0
	STWB	d0, $05(a5), $06(a5)
	move.w	#$0090, d0
	STWB	d0, $08(a5), $09(a5)
	bra	CODE_C3C435

CODE_C3C4FB:
	jsr	CODE_C04D9D
	move.b	(W+$0002).w, d0
	lsr.b	#4, d0				; LSR x4
	bra	CODE_C3C455

CODE_C3C50A:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3C514_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C9E
	rts

DATA_C3C514_68k:
	dc.l	CODE_C3C520
	dc.l	CODE_C3C445
	dc.l	CODE_C3C531
	dc.l	CODE_C3C494
	dc.l	CODE_C3C4B4
	dc.l	CODE_C3C53B

CODE_C3C520:
	move.w	#$00BB, d0
	STWB	d0, $05(a5), $06(a5)
	move.w	#$0090, d0
	STWB	d0, $08(a5), $09(a5)
	bra	CODE_C3C435

CODE_C3C531:
	jsr	CODE_C04D9D
	move.b	(W+$0003).w, d0
	bra	CODE_C3C455

CODE_C3C66F:
	moveq	#0, d1
	move.b	$02(a5), d1
	bne.s	CODE_C3C695
	addq.b	#1, $02(a5)
	move.b	#$57, d0
	move.b	d0, $12(a5)
	move.b	#$E0, d0
	move.b	d0, $15(a5)
	move.b	#$63, d0
	move.b	d0, $14(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.w	#$001C, d0
	STWB	d0, $05(a5), $06(a5)
	move.w	#$00A7, d0
	STWB	d0, $08(a5), $09(a5)
CODE_C3C695:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

CODE_C3C69E:
	move.b	$1C(a5), d0
	addi.b	#$1C, d0
	jsr	CODE_C03C3C
	rts

CODE_C3C6A8:
	move.w	#$0080, d0			; REP #$21 : LDA #$0080 : STA $05
	STWB	d0, $05(a5), $06(a5)
	LDW	(W+$00B4).w, d0			; LDA $00B4 : EOR #$FFFF : INC
	neg.w	d0
	andi.w	#$03FF, d0
	addi.w	#$FE7C, d0			; ADC #$FE7C (C=0 from REP #$21)
	STWB	d0, $08(a5), $09(a5)		; STA $08 : SEP #$20
	rts

CODE_C3C6C1:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$85, d0
	move.b	d0, $12(a5)
	move.b	#$33, d0
	move.b	d0, $14(a5)
	move.b	#$00, d0
	move.b	d0, $0F(a5)
	rts

CODE_C3C8B8:
	moveq	#0, d1
	move.b	(W+$1E03).w, d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3C8BE_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3C8BE_68k:
	dc.l	CODE_C3C8E0
	dc.l	CODE_C3C8C6
	dc.l	CODE_C3C8D8
	dc.l	CODE_C3C8FF

CODE_C3C8C6:
	move.b	(W+$1E04).w, d0
	move.b	d0, $18(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$00, d0
	move.b	d0, (W+$1E03).w
	jmp	CODE_C3C8F5
