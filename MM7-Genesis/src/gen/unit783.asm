; ---------------------------------------------------------------------------
; unit783: Bank $C3 upper routines (CODE_C3C8D8, CODE_C3C965..CODE_C3CBEB).
; Skips already-ported labels CODE_C3C8E0..CODE_C3C956 (unit145/146/219).
; DB = $80, D = object slot (a5), A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C3C8D8:
	move.b	#$00, d0
	jsr	CODE_C03C3C
	jmp	CODE_C3C8F5			; in unit219.asm

; CODE_C3C8E0..CODE_C3C956 already ported in unit145/146/219.

CODE_C3C965:
	moveq	#0, d1
	move.b	$0B(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3C96A_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3C96A_68k:
	dc.l	CODE_C3C974
	dc.l	CODE_C3C9C7
	dc.l	CODE_C3CA8F
	dc.l	CODE_C3CB7E
	dc.l	CODE_C3CC9A

CODE_C3C974:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3C979_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3C979_68k:
	dc.l	CODE_C3C97D
	dc.l	CODE_C3C9B5

CODE_C3C97D:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$84, d0
	move.b	d0, $12(a5)
	moveq	#0, d1
	move.b	$1F(a5), d1
	lea	(DATA_80D103).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D89).l, d0		; LDA.l $7EFD89
	move.b	d0, $15(a5)
	move.b	$14(a5), d0
	andi.b	#$40, d0
	move.b	d0, (W+$0000).w
	move.b	(WRAM7E+$7E89).l, d0		; LDA.l $7EFE89
	andi.b	#$B1, d0
	ori.b	#$20, d0
	or.b	(W+$0000).w, d0
	or.b	2(a0,d1.w), d0			; ORA DATA_80D103+$02,x
	move.b	d0, $14(a5)
	move.b	6(a0,d1.w), d0			; LDA DATA_80D103+$06,x
	move.b	d0, $0C(a5)
	move.b	4(a0,d1.w), d0			; LDA DATA_80D103+$04,x
	jsr	CODE_C03C3C
CODE_C3C9B5:
	subq.b	#1, $0C(a5)
	bne.s	CODE_C3C9BE
	jsr	CODE_C108EF
	rts

CODE_C3C9BE:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

CODE_C3C9C7:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3C9CC_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3C9CC_68k:
	dc.l	CODE_C3C9D0
	dc.l	CODE_C3CA3D

CODE_C3C9D0:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7DAF).l, d0		; LDA.l $7EFDAF
	move.b	d0, $15(a5)
	moveq	#0, d1
	move.b	$14(a5), d0
	andi.b	#$01, d0
	beq.s	CODE_C3C9E8
	moveq	#$40, d1
CODE_C3C9E8:
	move.b	d1, (W+$0000).w
	jsr	CODE_C1023D
	andi.b	#$80, d0
	or.b	d0, (W+$0000).w			; TSB $0000
	move.b	(WRAM7E+$7EAF).l, d0		; LDA.l $7EFEAF
	andi.b	#$F1, d0
	ori.b	#$2A, d0
	or.b	(W+$0000).w, d0
	move.b	d0, $14(a5)
	move.b	#$9C, d0
	move.b	d0, $12(a5)
	jsr	CODE_C1023D
	andi.b	#$01, d0
	addq.b	#1, d0				; CLC : ADC #$01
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
	btst	#6, $14(a5)			; A16 BIT $13 -> V = bit 14 = bit 6 of $14(a5)
	bne.s	CODE_C3CA27
	neg.w	d0				; EOR #$FFFF : INC
CODE_C3CA27:
	STWB	d0, $18(a5), $19(a5)
	jsr	CODE_C1023D			; SEP #$20
	move.b	d0, $1A(a5)
	andi.b	#$03, d0
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(DATA_80AE2A).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $1B(a5)
	move.b	#$40, d0
	move.b	d0, $1C(a5)
CODE_C3CA3D:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3CA61_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C100F0
	bcc.s	CODE_C3CA4D
	jsr	CODE_C108EF
	rts

CODE_C3CA4D:
	jsr	CODE_C102A9
	jsr	CODE_C3B8AD
	move.b	(W+$00D2).w, d0
	andi.b	#$01, d0
	beq.s	CODE_C3CA60
	jsr	CODE_C03C9E
CODE_C3CA60:
	rts

DATA_C3CA61_68k:
	dc.l	CODE_C3CA65
	dc.l	CODE_C3CA8E

CODE_C3CA65:
	LDWB	$08(a5), $09(a5), d0		; REP #$21 : LDA $08
	addq.w	#4, d0				; ADC #$0004 (C=0)
	STW	d0, (W+$0002).w
	LDWB	$05(a5), $06(a5), d0
	STW	d0, (W+$0000).w
	jsr	CODE_C106C4			; SEP #$20
	tst.b	d0				; CMP #$00 : BEQ
	beq.s	CODE_C3CA8E
	move.b	#$02, d0
	move.b	d0, $02(a5)
	LDWB	$1B(a5), $1C(a5), d0		; REP #$20 : LDA $1B (odd)
	neg.w	d0				; EOR #$FFFF : INC
	STWB	d0, $1B(a5), $1C(a5)
CODE_C3CA8E:
	rts

CODE_C3CA8F:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3CA94_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3CA94_68k:
	dc.l	CODE_C3CAAB
	dc.l	CODE_C3CAFF

CODE_C3CA98:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D98).l, d0		; LDA.l $7EFD98
	move.b	d0, $15(a5)
	move.b	#$8F, d0
	move.b	d0, $12(a5)
	rts

CODE_C3CAAB:
	bsr.s	CODE_C3CA98
	jsr	CODE_C1023D
	andi.b	#$C0, d0
	move.b	d0, (W+$0000).w
	move.b	(WRAM7E+$7E98).l, d0		; LDA.l $7EFE98
	andi.b	#$0F, d0
	ori.b	#$20, d0
	or.b	(W+$0000).w, d0
	move.b	d0, $14(a5)
	jsr	CODE_C1023D
	andi.b	#$0F, d0
	add.b	$1F(a5), d0			; CLC : ADC $1F
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(DATA_80D10B).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
	moveq	#0, d1
	move.b	$13(a5), d1
	lea	(DATA_80D13B).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $1C(a5)
	jsr	CODE_C1023D
	move.b	d0, (W+$0000).w
	clr.b	(W+$0001).w
	LDW	(W+$1DFC).w, d0			; REP #$21 : LDA $1DFC
	LDW	(W+$0000).w, d3
	add.w	d3, d0				; ADC $0000 (C=0)
	STWB	d0, $05(a5), $06(a5)
	LDW	(W+$1E00).w, d0			; SEC : LDA $1E00 : SBC #$0020
	subi.w	#$0020, d0
	STWB	d0, $08(a5), $09(a5)
	clr.b	$18(a5)				; STZ $18 (16-bit)
	clr.b	$19(a5)
	clr.b	$1A(a5)				; STZ $1A (16-bit)
	clr.b	$1B(a5)
CODE_C3CAFF:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3CB1C_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C100F0
	bcc.s	CODE_C3CB0F
	jsr	CODE_C108EF
	rts

CODE_C3CB0F:
	jsr	CODE_C102A9
	jsr	CODE_C17F46
	jsr	CODE_C03C9E
	rts

DATA_C3CB1C_68k:
	dc.l	CODE_C3CB20
	dc.l	CODE_C3CB7D

CODE_C3CB20:
	LDWB	$08(a5), $09(a5), d0		; REP #$21 : LDA $08 : ADC #$0004
	addq.w	#4, d0
	STW	d0, (W+$0002).w
	LDWB	$05(a5), $06(a5), d0
	STW	d0, (W+$0000).w
	jsr	CODE_C106C4			; SEP #$20
	tst.b	d0
	beq.s	CODE_C3CB7D
	move.b	#$02, d0
	move.b	d0, $02(a5)
	andi.b	#$3F, $14(a5)			; LDA #$C0 : TRB $14
	jsr	CODE_C1023D
	andi.b	#$C0, d0
	or.b	d0, $14(a5)			; TSB $14
	jsr	CODE_C1023D
	move.b	d0, $18(a5)
	LDWB	$18(a5), $19(a5), d0		; BIT $14 : REP #$20 : LDA $18
	btst	#6, $14(a5)			; BVC CODE_C3CB5B
	beq.s	CODE_C3CB5B
	neg.w	d0				; EOR #$FFFF : INC
CODE_C3CB5B:
	STWB	d0, $18(a5), $19(a5)
	LDWB	$1A(a5), $1B(a5), d0
	neg.w	d0				; EOR #$FFFF : INC
	lsr.w	#1, d0				; LSR
	STWB	d0, $1A(a5), $1B(a5)
	moveq	#0, d1				; SEP #$20 : LDA $13 : LDX $13
	move.b	$13(a5), d1
	lea	(DATA_80D13B).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $1C(a5)
	move.b	$13(a5), d0
	cmpi.b	#$04, d0			; CMP #$04 : BCS
	bhs.s	CODE_C3CB7D
	move.b	#$32, d0
	jsr	CODE_C031DA
CODE_C3CB7D:
	rts

CODE_C3CB7E:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3CB83_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3CB83_68k:
	dc.l	CODE_C3CB87
	dc.l	CODE_C3CBC8

CODE_C3CB87:
	bsr	CODE_C3CA98
	moveq	#0, d1
	move.b	$1F(a5), d1
	lea	(DATA_80D144).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7E98).l, d0		; LDA.l $7EFE98
	andi.b	#$BF, d0
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	$1F(a5), d0
	jsr	CODE_C03C3C
	moveq	#0, d1
	move.b	$1F(a5), d1
	lea	(DATA_80D14A).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $0C(a5)
	lea	(DATA_80D147).l, a0
	moveq	#0, d0				; LDA DATA_80D147,x : REP #$21 : AND #$00FF
	move.b	(a0,d1.w), d0
	LDW	(W+$1DFC).w, d3
	add.w	d3, d0				; ADC $1DFC (C=0)
	STWB	d0, $05(a5), $06(a5)
	LDW	(W+$1E00).w, d0			; SEC : LDA $1E00 : SBC #$0020
	subi.w	#$0020, d0
	STWB	d0, $08(a5), $09(a5)
	clr.b	$18(a5)				; STZ $18 (16-bit)
	clr.b	$19(a5)
	clr.b	$1A(a5)				; STZ $1A (16-bit)
	clr.b	$1B(a5)
	move.b	#$38, d0			; SEP #$20
	move.b	d0, $1C(a5)
CODE_C3CBC8:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3CBCD_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3CBCD_68k:
	dc.l	CODE_C3CBD9
	dc.l	CODE_C3CBEC
	dc.l	CODE_C3CC0B
	dc.l	CODE_C3CC4F
	dc.l	CODE_C3CC5C
	dc.l	CODE_C3CC82

CODE_C3CBD9:
	subq.b	#1, $0C(a5)
	bne.s	CODE_C3CBEB
	move.b	#$04, d0
	moveq	#0, d1
	move.b	$1F(a5), d1
	bne.s	CODE_C3CBE5
	move.b	#$02, d0
CODE_C3CBE5:
	move.b	d0, $02(a5)
	move.b	#$18, d0
	move.b	d0, $0C(a5)
CODE_C3CBEB:
	rts
