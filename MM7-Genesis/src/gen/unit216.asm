; ---------------------------------------------------------------------------
; unit216: Bank $C3 object routines (CODE_C39F79..CODE_C3B59D).
; DB = $80, D = object slot (a5), A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C39F79:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$06, d0
	move.b	d0, $0F(a5)
	clr.b	$15(a5)
	move.b	#$26, d0
	move.b	d0, $14(a5)
	move.b	#$09, d0
	move.b	d0, $12(a5)
	move.b	#$11, d0
	jsr	CODE_C03C3C
	move.b	#$18, d0
	move.b	d0, $0C(a5)
	move.b	(W+$00D2).w, d0
	andi.b	#$01, d0
	beq.s	CODE_C39FA0
	move.b	#$40, d0
	ori.b	#$40, $14(a5)			; TSB $14
CODE_C39FA0:
	clr.b	$18(a5)				; REP #$20 : STZ $18
	clr.b	$19(a5)
	clr.b	$1A(a5)				; STZ $1A : SEP #$20
	clr.b	$1B(a5)
	move.b	#$01, d0
	move.b	d0, $1C(a5)
	rts

CODE_C39FAD:
	subq.b	#1, $0C(a5)			; DEC $0C
	bne.s	CODE_C39FB6
	jsr	CODE_C108EF
	rts

CODE_C39FB6:
	jsr	CODE_C102BD
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

CODE_C39FC3:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C39FC8_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C39FC8_68k:
	dc.l	CODE_C39FCC
	dc.l	CODE_C3A003

CODE_C39FCC:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D4C).l, d0		; LDA.l $7EFD4C
	move.b	d0, $15(a5)
	move.b	#$40, d0
	moveq	#0, d1
	move.b	$14(a5), d1			; LDX $14
	bne.s	CODE_C39FE2
	move.b	#$00, d0
CODE_C39FE2:
	move.b	d0, (W+$0000).w
	move.b	(WRAM7E+$7E4C).l, d0		; LDA.l $7EFE4C
	andi.b	#$F1, d0
	andi.b	#$BF, d0
	ori.b	#$28, d0
	or.b	(W+$0000).w, d0
	move.b	d0, $14(a5)
	move.b	#$46, d0
	move.b	d0, $12(a5)
	move.b	$0C(a5), d0
	jsr	CODE_C03C3C
	move.b	#$08, d0
	move.b	d0, $0D(a5)
	rts

CODE_C3A003:
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 : STA $0000
	STW	d0, (W+$0000).w
	LDWB	$08(a5), $09(a5), d0		; LDA $08 : STA $0002 : SEP #$20
	STW	d0, (W+$0002).w
	move.b	$0D(a5), d0
	beq.s	CODE_C3A019
	subq.b	#1, $0D(a5)
	bra.s	CODE_C3A021

CODE_C3A019:
	jsr	CODE_C106C4
	tst.b	d0				; CMP #$00 : BNE
	bne.s	CODE_C3A034
CODE_C3A021:
	jsr	CODE_C1028F
	jsr	CODE_C03C17
	jsr	CODE_C100F0
	bcs.s	CODE_C3A034
	jsr	CODE_C03C9E
	rts

CODE_C3A034:
	jsr	CODE_C108EF
	rts

CODE_C3A039:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3A03E_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3A03E_68k:
	dc.l	CODE_C3A042
	dc.l	CODE_C3A07C

CODE_C3A042:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D4C).l, d0		; LDA.l $7EFD4C
	move.b	d0, $15(a5)
	move.b	$14(a5), d0
	andi.b	#$40, d0
	move.b	d0, (W+$0000).w
	move.b	(WRAM7E+$7E4C).l, d0		; LDA.l $7EFE4C
	andi.b	#$F1, d0
	ori.b	#$28, d0
	or.b	(W+$0000).w, d0
	move.b	d0, $14(a5)
	move.b	#$46, d0
	move.b	d0, $12(a5)
	move.b	#$0F, d0
	moveq	#$05, d2			; LDY #$05
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDX $0B
	cmpi.b	#$0A, d1			; CPX #$0A : BEQ
	beq.s	CODE_C3A076
	move.b	#$0D, d0
	moveq	#$05, d2
CODE_C3A076:
	move.b	d2, $18(a5)			; STY $18
	jsr	CODE_C03C3C
CODE_C3A07C:
	LDWB	$0C(a5), $0D(a5), d1		; REP #$30 : LDX $0C
	lea	(W).w, a0
	move.b	6(a0,d1.w), d0			; LDA $0005,x
	lsl.w	#8, d0
	move.b	5(a0,d1.w), d0
	STWB	d0, $05(a5), $06(a5)		; STA $05
	move.b	9(a0,d1.w), d0			; LDA $0008,x
	lsl.w	#8, d0
	move.b	8(a0,d1.w), d0
	STWB	d0, $08(a5), $09(a5)		; STA $08
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	subq.b	#1, $18(a5)			; DEC $18
	bne.s	CODE_C3A095
	jsr	CODE_C108EF
	rts

CODE_C3A095:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

CODE_C3A11F:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3A124_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3A124_68k:
	dc.l	CODE_C3A128
	dc.l	CODE_C3A154

CODE_C3A128:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$02, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D4C).l, d0		; LDA.l $7EFD4C
	move.b	d0, $15(a5)
	move.b	$14(a5), d0
	andi.b	#$40, d0
	move.b	d0, (W+$0000).w
	move.b	(WRAM7E+$7E4C).l, d0		; LDA.l $7EFE4C
	andi.b	#$B1, d0
	ori.b	#$2E, d0
	or.b	(W+$0000).w, d0
	move.b	d0, $14(a5)
	move.b	#$46, d0
	move.b	d0, $12(a5)
	move.b	#$0C, d0
	jsr	CODE_C03C3C
CODE_C3A154:
	LDWB	$0C(a5), $0D(a5), d1		; BIT $14 : REP #$31 : LDX $0C
	move.w	#$0018, d0			; LDA #$0018 : BVC
	btst	#6, $14(a5)
	beq.s	CODE_C3A162
	move.w	#$FFE8, d0
CODE_C3A162:
	lea	(W).w, a0
	move.b	6(a0,d1.w), d3			; ADC $0005,x (C=0 from REP #$31)
	lsl.w	#8, d3
	move.b	5(a0,d1.w), d3
	add.w	d3, d0
	STWB	d0, $05(a5), $06(a5)		; STA $05
	move.b	9(a0,d1.w), d0			; CLC : LDA $0008,x : ADC #$0008
	lsl.w	#8, d0
	move.b	8(a0,d1.w), d0
	addq.w	#8, d0
	STWB	d0, $08(a5), $09(a5)		; STA $08 : SEP #$20
	move.b	2(a0,d1.w), d0			; LDA $0002,x
	cmpi.b	#$08, d0			; CMP #$08 : BNE
	bne.s	CODE_C3A180
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	jsr	CODE_C108EF
	rts

CODE_C3A180:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

CODE_C3B337:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3B33C_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3B33C_68k:
	dc.l	CODE_C3B342
	dc.l	CODE_C3B381
	dc.l	CODE_C3B399

CODE_C3B342:
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDX $0B
	moveq	#0, d0				; LDA #$00 : XBA (clears high byte of A)
	lea	(DATA_80D018).l, a0		; REP #$10 : LDY DATA_80D018,x
	moveq	#0, d2
	move.b	1(a0,d1.w), d2
	lsl.w	#8, d2
	move.b	(a0,d1.w), d2
	lea	(SNESROM).l, a1			; Y is bank $80 ROM address ($D022..$D036)
	adda.l	d2, a1				; d2 upper word is 0
	move.b	(a1), d0			; LDA $0000,y
	move.w	d0, d1				; TAX (X16, upper byte of d0 is 0)
	lea	(WRAM7E+$7E00).l, a0		; $7EFE00
	move.b	(a0,d1.w), d0			; LDA.l $7EFE00,x
	ori.b	#$20, d0
	or.b	$14(a5), d0
	move.b	d0, $14(a5)
	lea	(WRAM7E+$7D00).l, a0		; $7EFD00
	move.b	(a0,d1.w), d0			; LDA.l $7EFD00,x
	move.b	d0, $15(a5)
	move.b	1(a1), d0			; LDA $0001,y
	move.b	d0, $12(a5)
	move.b	2(a1), d0			; LDA $0002,y
	move.b	d0, $0F(a5)
	move.b	4(a1), d0			; LDA $0004,y
	move.b	d0, $0C(a5)
	move.b	3(a1), d0			; LDA $0003,y
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	jsr	CODE_C03C3C
	jsr	CODE_C03C9E
	move.b	#$02, d0
	move.b	d0, $01(a5)
	rts

CODE_C3B381:
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	bpl.s	CODE_C3B394
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.s	CODE_C3B394
	move.b	$0C(a5), d0
	beq.s	CODE_C3B399
	subq.b	#1, $0C(a5)
CODE_C3B394:
	jsr	CODE_C03C9E
	rts

CODE_C3B399:
	jsr	CODE_C108EF
	rts

CODE_C3B528:
	move.b	$0B(a5), d0
	andi.b	#$7F, d0
	moveq	#0, d1
	move.b	d0, d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3B530_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3B530_68k:
	dc.l	CODE_C3B53E
	dc.l	CODE_C3B594
	dc.l	CODE_C3B688
	dc.l	CODE_C3B594
	dc.l	CODE_C3B705
	dc.l	CODE_C3B758
	dc.l	CODE_C3B7D4

CODE_C3B53E:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3B543_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3B543_68k:
	dc.l	CODE_C3B547
	dc.l	CODE_C3B582

CODE_C3B547:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D5B).l, d0		; LDA.l $7EFD5B
	move.b	d0, $15(a5)
	move.b	(WRAM7E+$7E5B).l, d0		; LDA.l $7EFE5B
	andi.b	#$F1, d0
	ori.b	#$2A, d0
	move.b	d0, $14(a5)
	move.b	#$56, d0
	move.b	d0, $12(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	move.b	$0C(a5), d0
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(DATA_80D03B).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, d1				; TAX
	lea	(DATA_80E913).l, a0		; REP #$20 : LDA DATA_80E913,x
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STWB	d0, $18(a5), $19(a5)
	move.b	3(a0,d1.w), d0			; LDA DATA_80E913+2,x
	lsl.w	#8, d0
	move.b	2(a0,d1.w), d0
	STWB	d0, $1A(a5), $1B(a5)		; SEP #$20
	move.b	#$08, d0
	move.b	d0, $0D(a5)
CODE_C3B582:
	subq.b	#1, $0D(a5)
	bne.s	CODE_C3B58B
	jsr	CODE_C108EF
	rts

CODE_C3B58B:
	jsr	CODE_C102CD
	jsr	CODE_C03C9E
	rts

CODE_C3B594:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3B599_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3B599_68k:
	dc.l	CODE_C3B59D
	dc.l	CODE_C3B62D

CODE_C3B59D:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D5B).l, d0		; LDA.l $7EFD5B
	move.b	d0, $15(a5)
	moveq	#0, d1				; LDX #$00
	move.b	$14(a5), d0
	andi.b	#$01, d0
	beq.s	CODE_C3B5B5
	moveq	#$40, d1			; LDX #$40
CODE_C3B5B5:
	move.b	d1, (W+$0000).w			; STX $0000
	jsr	CODE_C1023D
	andi.b	#$80, d0
	or.b	d0, (W+$0000).w			; TSB $0000
	move.b	(WRAM7E+$7E5B).l, d0		; LDA.l $7EFE5B
	andi.b	#$F1, d0
	ori.b	#$2A, d0
	or.b	(W+$0000).w, d0
	move.b	d0, $14(a5)
	move.b	#$56, d0
	move.b	d0, $12(a5)
	move.b	#$06, d0
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDX $0B
	cmpi.b	#$06, d1			; CPX #$06 : BEQ
	beq.s	CODE_C3B5E2
	jsr	CODE_C1023D
	andi.b	#$01, d0
	ori.b	#$06, d0
CODE_C3B5E2:
	jsr	CODE_C03C3C
	jsr	CODE_C1023D
	andi.b	#$03, d0
	lsl.b	#1, d0
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(DATA_80D041).l, a0		; REP #$20 : LDA DATA_80D041,x
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	btst	#6, $14(a5)			; BIT $13 (A16: V = bit 14 = bit 6 of $14) : BVS
	bne.s	CODE_C3B5FB
	neg.w	d0				; EOR #$FFFF : INC
CODE_C3B5FB:
	STWB	d0, $18(a5), $19(a5)		; STA $18
	move.w	#$FFFA, d0			; BIT $13 (A16) : LDA #$FFFA : BVS
	btst	#6, $14(a5)
	bne.s	CODE_C3B607
	move.w	#$0006, d0
CODE_C3B607:
	STWB	d0, $1D(a5), $1E(a5)		; STA $1D : SEP #$20
	jsr	CODE_C1023D
	move.b	d0, $1A(a5)
	tst.b	$0B(a5)				; BIT $0B : BPL CODE_C3B619
	bmi.s	CODE_C3B59D_neg
	jmp	CODE_C3B619
CODE_C3B59D_neg:
	move.b	#$01, d0
	jmp	CODE_C3B61F
