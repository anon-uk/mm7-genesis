; ---------------------------------------------------------------------------
; unit209: Player push/status helpers (CODE_C30C39..CODE_C30DE1) and
; floating enemy object (CODE_C33C28..CODE_C33D8D). DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C30C39:
	andi.w	#$00FF, d1			; PHP : SEP #$30
	andi.w	#$00FF, d2
	move.b	(W+$0C02).w, d0
	cmpi.b	#$2A, d0
	beq.s	CODE_C30C57
	cmpi.b	#$38, d0
	beq.s	CODE_C30C57
	move.b	(W+$0C63).w, d0
	btst	#4, d0				; BIT #$10 : BNE
	bne.s	CODE_C30C57
CODE_C30C4E:
	move.b	(W+$0C5E).w, d0
	moveq	#$10, d1
	jsr	CODE_C008F4
CODE_C30C57:
	rts

CODE_C30D14:
	andi.w	#$00FF, d1			; PHP : SEP #$30
	andi.w	#$00FF, d2
	move.b	d1, (W+$0C5B).w
	move.b	d2, (W+$0C5C).w
	rts

CODE_C30D3E:
	andi.w	#$00FF, d1			; PHP : SEP #$30
	andi.w	#$00FF, d2
	move.b	#$0D, d0
	jsr	CODE_C30FBA
	bcs.s	CODE_C30D9C
	move.b	(W+$0C5A).w, d0
	move.b	d0, d3
	andi.b	#$0C, d3			; BIT #$0C : BEQ
	beq.s	CODE_C30D9C
	btst	#2, d0				; BIT #$04 : BEQ
	beq.s	CODE_C30D71
	move.b	(W+$0B73).w, d0
	cmpi.b	#$07, d0
	bne.s	CODE_C30D69
	LDW	(W+$1DC8).w, d0			; REP #$21 : LDA $1DC8
	addi.w	#$0080, d0
	LDW	(W+$0C08).w, d3
	cmp.w	d3, d0				; CMP $0C08 : SEP #$20 : BCC
	blo.s	CODE_C30D9C
CODE_C30D69:
	move.b	d1, (W+$0C58).w
	move.b	d2, (W+$0C59).w
	bra.s	CODE_C30D7F

CODE_C30D71:
	move.b	d2, d0				; TYA : XBA : TXA
	lsl.w	#8, d0
	move.b	d1, d0
	neg.w	d0				; REP #$20 : EOR #$FFFF : INC
	STW	d0, (W+$0C58).w			; STA $0C58 : SEP #$20
CODE_C30D7F:
	moveq	#$08, d1
	move.b	(W+$0C41).w, d0
	btst	#7, d0				; BIT #$80 : BEQ
	beq.s	CODE_C30D8C
	moveq	#$06, d1
	bra.s	CODE_C30D93

CODE_C30D8C:
	move.b	(W+$0C5A).w, d0
	btst	#1, d0				; BIT #$02 : BNE
	bne.s	CODE_C30D9C
CODE_C30D93:
	move.b	d1, (W+$0C02).w
	clr.b	(W+$0C03).w
	move.b	d0, (W+$0C29).w
CODE_C30D9C:
	rts

CODE_C30D9E:
	andi.w	#$00FF, d1			; PHP : SEP #$30
	andi.w	#$00FF, d2
	move.b	#$0D, d0
	jsr	CODE_C30FBA
	bcs.s	CODE_C30DAE
	move.b	d1, (W+$0C58).w
	move.b	d2, (W+$0C59).w
CODE_C30DAE:
	rts

CODE_C30DB7:
	move.b	#$0F, d0			; PHP : SEP #$20 : LDA #$0F
CODE_C30DBC:
	jsr	CODE_C30FBA
	bcs.s	CODE_C30DDF
	LDW	(W+$0000).w, d0			; REP #$21 : LDA $0000
	LDW	(W+$0C04).w, d3
	add.w	d3, d0				; ADC $0C04 (sets X = carry out)
	STW	d0, (W+$0C04).w			; preserves X
	move.b	#$00, d0			; SEP #$20 : LDA #$00 (preserves X)
	tst.b	(W+$0001).w			; BIT $0001 : BPL (preserves X)
	bpl.s	CODE_C30DD6
	move.b	#$FF, d0			; DEC (0 -> $FF without touching X)
CODE_C30DD6:
	move.b	(W+$0C06).w, d3
	addx.b	d3, d0				; ADC $0C06 (uses X from 16-bit add)
	move.b	d0, (W+$0C06).w
	andi	#$EE, ccr			; PLP : CLC
	rts

CODE_C30DDF:
	ori	#$11, ccr			; PLP : SEC
	rts

CODE_C33C28:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C33C2E_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts

DATA_C33C2E_68k:
	dc.l	CODE_C33C32
	dc.l	CODE_C33C72

CODE_C33C32:
	jsr	CODE_C3024A
	move.b	(WRAM7E+$7E85).l, d0		; LDA.l $7EFE85
	move.b	d0, $32(a5)
	jsr	CODE_C30163
	clr.b	$35(a5)
	move.b	$14(a5), d0
	btst	#6, d0				; BIT #$40 : REP #$20 : BEQ
	beq.s	CODE_C33C51
	move.w	#$00C0, d0
	STW	d0, $18(a5)
	bra.s	CODE_C33C56

CODE_C33C51:
	move.w	#$FF40, d0
	STW	d0, $18(a5)
CODE_C33C56:
	move.w	#$FE80, d0
	STW	d0, $1A(a5)
	move.w	#$000C, d0
	STW	d0, $1C(a5)
	LDWB	$05(a5), $06(a5), d0		; LDA $05 (odd)
	STW	d0, $36(a5)
	move.w	#$BC22, d0			; LDA #DATA_80BC22
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd) : SEP #$20
	move.b	#$00, d0
	jsr	CODE_C03C3C
	rts

CODE_C33C72:
	move.b	$32(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C33CB2_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	$35(a5), d0
	bmi.s	CODE_C33C97
	jsr	CODE_C3054F
	jsr	CODE_C30450
	jsr	CODE_C15DB5
	bvs.s	CODE_C33CAD
	beq.s	CODE_C33CA1
	bpl.s	CODE_C33C9D
	move.b	#$04, d0
	jsr	CODE_C107BF
CODE_C33C97:
	jsr	CODE_C10165
	bra.s	CODE_C33CAD

CODE_C33C9D:
	andi.b	#$F1, $14(a5)			; LDA #$0E : TRB $14
CODE_C33CA1:
	jsr	CODE_C03C17
	jsr	CODE_C03CC4
	move.b	$0E(a5), d0
	bne.s	CODE_C33CB1
CODE_C33CAD:
	jsr	CODE_C108DE
CODE_C33CB1:
	rts

DATA_C33CB2_68k:
	dc.l	CODE_C33CBA
	dc.l	CODE_C33D41
	dc.l	CODE_C33D8E
	dc.l	CODE_C33DA9

CODE_C33CBA:
	LDW	$1A(a5), d0			; REP #$20 : LDA $1A
	LDW	$1C(a5), d3
	add.w	d3, d0
	STW	d0, $1A(a5)
	cmpi.w	#$0180, d0
	beq.s	CODE_C33CCD
	cmpi.w	#$FE80, d0
	bne.s	CODE_C33CD5
CODE_C33CCD:
	LDW	$1C(a5), d0
	neg.w	d0				; EOR #$FFFF : INC
	STW	d0, $1C(a5)
CODE_C33CD5:
	LDW	$36(a5), d0
	subi.w	#$0100, d0			; SEC : SBC #$0100
	LDWB	$05(a5), $06(a5), d3		; CMP $05 (odd) : BPL
	cmp.w	d3, d0
	bpl.s	CODE_C33CE7
	addi.w	#$0200, d0			; CLC : ADC #$0200
	cmp.w	d3, d0				; CMP $05 : BPL
	bpl.s	CODE_C33CF7
CODE_C33CE7:
	LDW	$18(a5), d0
	neg.w	d0
	STW	d0, $18(a5)
	move.b	$14(a5), d0			; SEP #$20
	eori.b	#$40, d0
	move.b	d0, $14(a5)
CODE_C33CF7:
	jsr	CODE_C102CD			; SEP #$20
	move.b	(W+$0BE6).w, d0
	btst	#0, d0				; BIT #$01 : BEQ
	beq.s	CODE_C33D40
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	$0B(a5), d0
	beq.s	CODE_C33D21
	clr.w	$18(a5)				; REP #$20 : STZ $18
	clr.w	$1A(a5)				; STZ $1A : SEP #$20
	move.b	#$80, d0
	or.b	d0, $14(a5)			; TSB $14
	move.b	#$10, d0
	move.b	d0, $1D(a5)
	move.b	#$06, d0
	move.b	d0, $02(a5)
	rts

CODE_C33D21:
	move.b	$19(a5), d0
	bmi.s	CODE_C33D29
	move.b	#$40, d0
	or.b	d0, $14(a5)			; TSB $14
CODE_C33D29:
	move.w	#$FFF0, d0			; REP #$20 : LDA #$FFF0
	STWB	d0, $1D(a5), $1E(a5)		; STA $1D (odd)
	LDW	$18(a5), d0
	lsl.w	#1, d0				; ASL
	bcs.s	CODE_C33D29_cs			; save carry before STW
	STW	d0, $18(a5)
	bra.s	CODE_C33D3C
CODE_C33D29_cs:
	STW	d0, $18(a5)
	move.w	#$0010, d0
	STWB	d0, $1D(a5), $1E(a5)		; STA $1D (odd)
CODE_C33D3C:
	clr.w	$1A(a5)				; STZ $1A : SEP #$20
CODE_C33D40:
	rts

CODE_C33D41:
	LDW	$18(a5), d0			; REP #$20 : LDA $18
	LDWB	$1D(a5), $1E(a5), d3		; CLC : ADC $1D (odd)
	add.w	d3, d0
	STW	d0, $18(a5)
	cmpi.w	#$0180, d0
	beq.s	CODE_C33D54
	cmpi.w	#$FE80, d0
	bne.s	CODE_C33D66
CODE_C33D54:
	move.b	$14(a5), d0			; SEP #$20
	eori.b	#$40, d0
	move.b	d0, $14(a5)
	LDWB	$1D(a5), $1E(a5), d0		; REP #$20 : LDA $1D (odd)
	neg.w	d0
	STWB	d0, $1D(a5), $1E(a5)
CODE_C33D66:
	LDW	$1A(a5), d0
	cmpi.w	#$FC00, d0			; CMP #$FC00 : BCS
	bhs.s	CODE_C33D73
	addi.w	#$0010, d0
	STW	d0, $1A(a5)
CODE_C33D73:
	jsr	CODE_C102CD			; SEP #$20
	jsr	CODE_C33DC7
	beq.s	CODE_C33D8D
	move.b	#$04, d0
	move.b	d0, $02(a5)
	move.b	#$58, d0
	move.b	d0, $33(a5)
	move.b	#$02, d0
	move.b	d0, $34(a5)
	jsr	CODE_C33DDA
CODE_C33D8D:
	rts
