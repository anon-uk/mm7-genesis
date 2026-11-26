; ---------------------------------------------------------------------------
; unit822: Bank $D8 Versus Mode fighter states 8..15 and helpers
;          (CODE_D8937B..CODE_D89657).
; DB = $80, D = $0C00 or $19C0 (a5), A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_D8937B:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D89380_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_D89380_68k:
	dc.l	CODE_D89388
	dc.l	CODE_D89395
	dc.l	CODE_D893A8
	dc.l	CODE_D893C5

CODE_D89388:
	addq.b	#2, $02(a5)			; INC $02 : INC $02
	move.b	#$0E, d0
	jsr	CODE_D89A5C
	move.b	#$20, d0
	move.b	d0, $3E(a5)
CODE_D89395:
	subq.b	#1, $3E(a5)
	bne.s	CODE_D893A7
	addq.b	#2, $02(a5)			; INC $02 : INC $02
	move.b	#$08, d0
	move.b	d0, $3E(a5)
	move.b	#$08, d0
	jsr	CODE_C12A91
CODE_D893A7:
	rts

CODE_D893A8:
	subq.b	#1, $3E(a5)
	bne.s	CODE_D893C4
	addq.b	#2, $02(a5)			; INC $02 : INC $02
	move.b	#$30, d0
	move.b	d0, $3E(a5)
	move.b	#$88, d0
	jsr	CODE_C12A91
	move.b	#$0D, d0
	jsr	CODE_C03205
	clr.b	$44(a5)
	addq.b	#1, $4B(a5)
CODE_D893C4:
	rts

CODE_D893C5:
	rts

CODE_D893C6:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02 : BNE
	bne.s	CODE_D893DC
	addq.b	#1, $02(a5)
	clr.b	$44(a5)
	clr.b	$42(a5)
	move.b	#$22, d0
	jsr	CODE_D89A5C
	move.b	#$B0, d0
	move.b	d0, $3E(a5)
	jsr	CODE_D897C2
CODE_D893DC:
	move.b	$40(a5), d0
	andi.b	#$03, d0
	bne.s	CODE_D893E8
	subq.b	#1, $61(a5)
	bpl.s	CODE_D893E8
	clr.b	$61(a5)
CODE_D893E8:
	bsr	CODE_D8953E
	add.b	$61(a5), d0			; CLC : ADC $61
	move.b	d0, $61(a5)
	cmpi.b	#$10, d0			; CMP #$10 : BCS
	bhs.s	CODE_D893F8
	subq.b	#1, $3E(a5)
	bne.s	CODE_D893FB
CODE_D893F8:
	jmp	CODE_D89A74

CODE_D893FB:
	rts

CODE_D893FC:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02 : BNE
	bne.s	CODE_D8940F
	addq.b	#1, $02(a5)
	move.b	#$FF, d0
	move.b	d0, $44(a5)
	move.b	#$20, d0
	jsr	CODE_D89A5C
	move.b	#$40, d0
	move.b	d0, $3E(a5)
CODE_D8940F:
	jsr	CODE_C03C17
	subq.b	#1, $3E(a5)
	bne.s	CODE_D89432
	move.b	#$20, d0
	move.b	d0, $44(a5)
	move.b	$42(a5), d0
	cmpi.b	#$11, d0			; CMP #$11 : BCC
	blo.s	CODE_D89424
	jmp	CODE_D89ABC

CODE_D89424:
	move.b	$42(a5), d0
	subi.b	#$05, d0			; SEC : SBC #$05 : BPL
	bpl.s	CODE_D8942D
	move.b	#$00, d0
CODE_D8942D:
	move.b	d0, $42(a5)
	jmp	CODE_D89A74

CODE_D89432:
	rts

CODE_D89433:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02 : BNE
	bne.s	CODE_D8943E
	addq.b	#1, $02(a5)
	move.b	#$24, d0
	jsr	CODE_D89A5C
CODE_D8943E:
	jsr	CODE_C03C17
	move.b	$4A(a5), d0
	btst	#2, d0				; BIT #$04 : BNE
	bne.s	CODE_D8944C
	move.b	$17(a5), d0
	bpl.s	CODE_D8944F
CODE_D8944C:
	jsr	CODE_D89A74
CODE_D8944F:
	move.b	#$01, d0
	move.b	d0, $44(a5)
	rts

CODE_D89454:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02 : BNE
	bne.s	CODE_D89475
	addq.b	#1, $02(a5)
	move.b	#$4B, d0
	jsr	CODE_C03C3C
	move.w	#$0380, d1			; REP #$10 : LDX #$0380
	btst	#6, $14(a5)			; BIT $14 : BVS
	bne.s	CODE_D8946C
	move.w	#$FC80, d1			; LDX #$FC80
CODE_D8946C:
	STW	d1, $18(a5)			; STX $18
	andi.w	#$00FF, d1			; SEP #$10
	move.b	#$1C, d0
	jsr	CODE_D89909
CODE_D89475:
	move.b	#$02, d0
	ori.b	#$02, $5F(a5)			; TSB $5F
	move.b	$17(a5), d0
	bpl.s	CODE_D89480
	jmp	CODE_D89A74

CODE_D89480:
	andi.b	#$7F, d0
	bne.s	CODE_D89488
	jsr	CODE_C10257
CODE_D89488:
	jsr	CODE_C03C17
	jmp	CODE_D899CA

CODE_D8948F:
	move.b	$02(a5), d0
	bne.s	CODE_D894A2
	addq.b	#1, $02(a5)
	move.b	#$28, d0
	jsr	CODE_C03C3C
	move.b	#$19, d0
	jsr	CODE_D89909
	addq.b	#1, $33(a5)
CODE_D894A2:
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	bpl.s	CODE_D894AD
	jmp	CODE_D89A74

CODE_D894AD:
	rts

CODE_D894AE:
	move.b	#$01, d0
	ori.b	#$01, $5F(a5)			; TSB $5F
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02 : BNE
	bne.s	CODE_D894C7
	addq.b	#1, $02(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	move.b	#$20, d0
	move.b	d0, $3E(a5)
	move.b	#$1D, d0
	jsr	CODE_D89909
CODE_D894C7:
	move.b	#$02, d0
	ori.b	#$02, $5F(a5)			; TSB $5F
	jsr	CODE_C03C17
	move.w	#$0300, d0			; REP #$20 : LDA #$0300
	btst	#6, $14(a5)			; BIT $13 (A16: V = bit 6 of $14) : BVS
	bne.s	CODE_D894DB
	move.w	#$FD00, d0			; LDA #$FD00
CODE_D894DB:
	STW	d0, $18(a5)			; STA $18 : SEP #$20
	jsr	CODE_C10257
	subq.b	#1, $3E(a5)
	bne.s	CODE_D894EE
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	jmp	CODE_D89A8F

CODE_D894EE:
	rts

CODE_D894EF:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02 : BNE
	bne.s	CODE_D89509
	addq.b	#1, $02(a5)
	move.b	#$30, d0
	jsr	CODE_C03C3C
	move.w	#$0300, d0			; REP #$20 : LDA #$0300 : STA $1A : SEP #$20
	STW	d0, $1A(a5)
	move.b	#$1E, d0
	jsr	CODE_D89909
CODE_D89509:
	move.b	#$02, d0
	ori.b	#$02, $5F(a5)			; TSB $5F
	jsr	CODE_C03C17
	LDW	$1A(a5), d0			; BIT $14 : REP #$20 : LDA $1A : BVS
	btst	#6, $14(a5)
	bne.s	CODE_D8951D
	neg.w	d0				; EOR #$FFFF : INC
CODE_D8951D:
	STW	d0, $18(a5)			; STA $18 : SEP #$20
	jsr	CODE_C10257
	jsr	CODE_C10270
	LDW	$1A(a5), d0			; REP #$21 (C=0!) : LDA $1A : SBC #$001F
	subi.w	#$0020, d0			; A - $001F - 1 = A - $0020
	STW	d0, $1A(a5)			; STA $1A : SEP #$20
	tst.w	d0				; BPL (16-bit N)
	bpl.s	CODE_D8953D
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	jmp	CODE_D89A8F

CODE_D8953D:
	rts

CODE_D8953E:
	move.b	$46(a5), d0
	move.b	$48(a5), d3
	eor.b	d3, d0				; EOR $48 : BEQ
	beq.s	CODE_D89557
	andi.b	#$0F, d0
	beq.s	CODE_D89551
	move.b	$46(a5), d0
	andi.b	#$0F, d0
	bne.s	CODE_D89551
	move.b	#$02, d0
	rts

CODE_D89551:
	move.b	$4A(a5), d0
	beq.s	CODE_D89557
	move.b	#$01, d0
CODE_D89557:
	rts

CODE_D89558:
	move.b	$4D(a5), d0
	beq.s	CODE_D89582
	move.b	$60(a5), d0
	bne.s	CODE_D89582
	move.b	$01(a5), d0
	cmpi.b	#$04, d0
	beq.s	CODE_D89576
	cmpi.b	#$06, d0
	beq.s	CODE_D89576
	cmpi.b	#$08, d0
	beq.s	CODE_D89576
	cmpi.b	#$0A, d0
	beq.s	CODE_D89576
	cmpi.b	#$0C, d0
	bne.s	CODE_D89582
CODE_D89576:
	move.b	#$16, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	move.b	d0, $29(a5)
	move.b	#$78, d0
	move.b	d0, $60(a5)
CODE_D89582:
	subq.b	#1, $60(a5)
	bpl.s	CODE_D89588
	clr.b	$60(a5)
CODE_D89588:
	rts

CODE_D89589:
	move.b	$13(a5), d0
	cmpi.b	#$29, d0
	beq.s	CODE_D8959F
	cmpi.b	#$2A, d0
	beq.s	CODE_D8959F
	cmpi.b	#$3F, d0
	beq.s	CODE_D8959F
	cmpi.b	#$40, d0
	beq.s	CODE_D8959F
	cmpi.b	#$41, d0
	bne.s	CODE_D895A9
CODE_D8959F:
	move.w	#$A1B3, d0			; REP #$20 : LDA #DATA_80A1B3 : STA $23 : SEP #$20
	STWB	d0, $23(a5), $24(a5)
	rts

CODE_D895A9:
	move.w	#$A1AA, d0			; REP #$20 : LDA #DATA_80A1AA : STA $23 : SEP #$20
	STWB	d0, $23(a5), $24(a5)
	rts

CODE_D895B3:
	move.b	$13(a5), d0
	cmpi.b	#$06, d0
	beq.s	CODE_D895C1
	cmpi.b	#$07, d0
	beq.s	CODE_D895C1
	cmpi.b	#$08, d0
	bne.s	CODE_D895CB
CODE_D895C1:
	move.w	#$A1C5, d0			; REP #$20 : LDA #DATA_80A1C5 : STA $23 : SEP #$20
	STWB	d0, $23(a5), $24(a5)
	rts

CODE_D895CB:
	move.w	#$A1BC, d0			; REP #$20 : LDA #DATA_80A1BC : STA $23 : SEP #$20
	STWB	d0, $23(a5), $24(a5)
	rts

CODE_D895D5:
	move.b	$3F(a5), d0
	cmpi.b	#$DA, d0			; CMP #$DA : BCS
	bhs.s	CODE_D895F6
	moveq	#0, d2
	move.b	$36(a5), d2			; LDY $36
	move.b	$5F(a5), d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq.s	CODE_D895EF
	move.b	$13(a5), d0
	cmpi.b	#$06, d0
	beq.s	CODE_D895EF
	cmpi.b	#$4E, d0
	beq.s	CODE_D895EF
	move.b	$41(a5), d2			; LDY $41
CODE_D895EF:
	move.b	d2, d0				; TYA
	moveq	#0, d1
	move.b	$38(a5), d1			; LDX $38
	jsr	CODE_C008F4
CODE_D895F6:
	rts

CODE_D895F7:
	move.b	#$40, d0
	andi.b	#$BF, $2F(a5)			; TRB $2F
	move.b	$5F(a5), d0
	btst	#0, d0				; BIT #$01 : BEQ
	beq.s	CODE_D89605
	move.b	#$40, d0
	ori.b	#$40, $2F(a5)			; TSB $2F
CODE_D89605:
	move.b	#$01, d0
	move.b	d0, $4C(a5)
	move.b	$5F(a5), d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq.s	CODE_D89611
	clr.b	$4C(a5)
CODE_D89611:
	rts

CODE_D89612:
	move.b	$57(a5), d0
	beq.s	CODE_D89636
	move.b	$4A(a5), d0
	btst	#6, d0				; BIT #$40 : BEQ
	beq.s	CODE_D89636
	move.b	$01(a5), d0
	cmpi.b	#$04, d0
	beq.s	CODE_D8962E
	cmpi.b	#$06, d0
	beq.s	CODE_D8962E
	cmpi.b	#$0C, d0
	beq.s	CODE_D8962E
	cmpi.b	#$08, d0
	bne.s	CODE_D89636
CODE_D8962E:
	move.b	#$1E, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	clr.b	$29(a5)
CODE_D89636:
	rts

CODE_D89637:
	move.b	$52(a5), d0
	beq.s	CODE_D89657
	move.b	$4A(a5), d0
	btst	#6, d0				; BIT #$40 : BEQ
	beq.s	CODE_D89657
	move.b	$01(a5), d0
	cmpi.b	#$08, d0
	beq.s	CODE_D8964F
	cmpi.b	#$0A, d0
	beq.s	CODE_D8964F
	cmpi.b	#$0C, d0
	bne.s	CODE_D89657
CODE_D8964F:
	move.b	#$1C, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	move.b	d0, $29(a5)
CODE_D89657:
	rts
