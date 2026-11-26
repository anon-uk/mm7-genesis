; ---------------------------------------------------------------------------
; unit217: Bank $C3 object routines (CODE_C3B619..CODE_C3BC98).
; DB = $80, D = object slot (a5), A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C3B619:
	andi.b	#$03, d0
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(DATA_80AE2A).l, a0
	move.b	(a0,d1.w), d0
CODE_C3B61F:
	move.b	d0, $1B(a5)
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	tst.b	$0B(a5)				; BIT $0B : BPL
	bpl.s	CODE_C3B62D
	move.b	#$02, d0
	move.b	d0, $02(a5)
CODE_C3B62D:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3B65A_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C100F0
	bcc.s	CODE_C3B63D
	jsr	CODE_C108EF
	rts

CODE_C3B63D:
	jsr	CODE_C1028F
	tst.b	$0B(a5)				; BIT $0B : BPL
	bpl.s	CODE_C3B648
	bsr	CODE_C3B88A
CODE_C3B648:
	bsr	CODE_C3B8B1
	bsr	CODE_C3B8C7
	move.b	(W+$00D2).w, d0
	andi.b	#$01, d0
	beq.s	CODE_C3B659
	jsr	CODE_C03C9E
CODE_C3B659:
	rts

DATA_C3B65A_68k:
	dc.l	CODE_C3B65E
	dc.l	CODE_C3B687

CODE_C3B65E:
	LDWB	$08(a5), $09(a5), d0		; REP #$21 : LDA $08 : ADC #$0004
	addq.w	#4, d0
	STW	d0, (W+$0002).w			; STA $0002
	LDWB	$05(a5), $06(a5), d0		; LDA $05 : STA $0000 : SEP #$20
	STW	d0, (W+$0000).w
	jsr	CODE_C106C4
	tst.b	d0				; CMP #$00 : BEQ
	beq.s	CODE_C3B687
	move.b	#$02, d0
	move.b	d0, $02(a5)
	LDWB	$1B(a5), $1C(a5), d0		; REP #$20 : LDA $1B : EOR #$FFFF : INC : STA $1B : SEP #$20
	neg.w	d0
	STWB	d0, $1B(a5), $1C(a5)
CODE_C3B687:
	rts

CODE_C3B688:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3B68D_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3B68D_68k:
	dc.l	CODE_C3B691
	dc.l	CODE_C3B6B3

CODE_C3B691:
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
	move.b	#$09, d0
	jsr	CODE_C03C3C
CODE_C3B6B3:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3B6B8_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3B6B8_68k:
	dc.l	CODE_C3B6BC
	dc.l	CODE_C3B6D1

CODE_C3B6BC:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$40, d0
	andi.b	#$BF, $14(a5)			; TRB $14
	move.b	(W+$0C14).w, d0
	andi.b	#$40, d0
	or.b	d0, $14(a5)			; TSB $14
	move.b	#$6A, d0
	jsr	CODE_C031DA
CODE_C3B6D1:
	LDWB	(W+$0C05).w, (W+$0C06).w, d0	; REP #$20 : LDA $0C05 (odd)
	STWB	d0, $05(a5), $06(a5)
	LDW	(W+$0C08).w, d0			; LDA $0C08
	STWB	d0, $08(a5), $09(a5)		; SEP #$20
	move.b	(W+$0C02).w, d0
	cmpi.b	#$3A, d0
	beq.s	CODE_C3B6FC
	move.b	#$03, d0
	move.b	d0, $0C(a5)
CODE_C3B6EA:
	bsr	CODE_C3B85D
	subq.b	#1, $0C(a5)
	bne.s	CODE_C3B6EA
	move.b	#$37, d0
	jsr	CODE_C031DA
	jsr	CODE_C108EF
	rts

CODE_C3B6FC:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

CODE_C3B705:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3B70A_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3B70A_68k:
	dc.l	CODE_C3B70E
	dc.l	CODE_C3B73A

CODE_C3B70E:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D5B).l, d0		; LDA.l $7EFD5B
	move.b	d0, $15(a5)
	move.b	$14(a5), d0
	andi.b	#$40, d0
	move.b	d0, (W+$0000).w
	move.b	(WRAM7E+$7E5B).l, d0		; LDA.l $7EFE5B
	andi.b	#$B1, d0
	ori.b	#$2A, d0
	or.b	(W+$0000).w, d0
	move.b	d0, $14(a5)
	move.b	#$56, d0
	move.b	d0, $12(a5)
	move.b	#$05, d0
	jsr	CODE_C03C3C
CODE_C3B73A:
	move.b	$02(a5), d0
	bne.s	CODE_C3B746
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$0C, d0
	move.b	d0, $0C(a5)
CODE_C3B746:
	subq.b	#1, $0C(a5)
	bne.s	CODE_C3B74F
	jsr	CODE_C108EF
	rts

CODE_C3B74F:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

CODE_C3B758:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3B75D_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3B75D_68k:
	dc.l	CODE_C3B761
	dc.l	CODE_C3B787

CODE_C3B761:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$00, d0
	moveq	#0, d1
	move.b	$14(a5), d1			; LDX $14
	beq.s	CODE_C3B76D
	move.b	#$40, d0
CODE_C3B76D:
	move.b	d0, $14(a5)
	LDW	(W+$1E00).w, d0			; REP #$21 : LDA $1E00 : ADC #$0020
	addi.w	#$0020, d0
	STWB	d0, $08(a5), $09(a5)
	move.w	#$0100, d0			; BIT $13 (A16: V = bit 6 of $14) : BVS
	btst	#6, $14(a5)
	bne.s	CODE_C3B783
	move.w	#$FF00, d0
CODE_C3B783:
	STWB	d0, $18(a5), $19(a5)		; STA $18 : SEP #$20
CODE_C3B787:
	jsr	CODE_C10257
	move.b	#$07, d0
	move.b	d0, $0C(a5)
CODE_C3B78F:
	subq.b	#1, $0C(a5)			; DEC $0C : BMI
	bmi.s	CODE_C3B7BD
	moveq	#0, d1
	move.b	$0C(a5), d1			; LDX $0C
	move.b	$05(a5), d0
	lea	(DATA_80D049).l, a0
	cmp.b	(a0,d1.w), d0
	bne.s	CODE_C3B78F
	jsr	CODE_C10893			; returns X16, Z flag
	bne.s	CODE_C3B7BB
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)			; STA $0000,x
	move.b	#$4A, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	clr.b	$0B(a0,d1.w)			; STZ $000B,x
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05
	move.b	d0, 5(a0,d1.w)			; STA $0005,x
	ror.w	#8, d0
	move.b	d0, 6(a0,d1.w)
	ror.w	#8, d0
	LDWB	$08(a5), $09(a5), d0		; LDA $08
	move.b	d0, 8(a0,d1.w)			; STA $0008,x
	ror.w	#8, d0
	move.b	d0, 9(a0,d1.w)
	ror.w	#8, d0
CODE_C3B7BB:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
CODE_C3B7BD:
	LDW	(W+$1DFC).w, d0			; REP #$21 : LDA $1DFC : ADC #$00F0
	addi.w	#$00F0, d0
	LDWB	$05(a5), $06(a5), d3		; SEC : SBC $05
	sub.w	d3, d0
	cmpi.w	#$00E0, d0			; CMP #$00E0 : SEP #$20 : BCC
	blo.s	CODE_C3B7D3
	jsr	CODE_C108EF
CODE_C3B7D3:
	rts

CODE_C3B859:
	bsr.s	CODE_C3B85D
	rts					; RTL

CODE_C3B85D:
	jsr	CODE_C1083B			; returns X16, Z flag
	bne.s	CODE_C3B883
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)			; STA $0000,x
	move.b	#$25, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	move.b	#$06, d0
	move.b	d0, $0B(a0,d1.w)		; STA $000B,x
	move.b	$0C(a5), d0
	move.b	d0, $14(a0,d1.w)		; STA $0014,x
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05
	move.b	d0, 5(a0,d1.w)			; STA $0005,x
	ror.w	#8, d0
	move.b	d0, 6(a0,d1.w)
	ror.w	#8, d0
	LDWB	$08(a5), $09(a5), d0		; LDA $08
	move.b	d0, 8(a0,d1.w)			; STA $0008,x
	ror.w	#8, d0
	move.b	d0, 9(a0,d1.w)
	ror.w	#8, d0
CODE_C3B883:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_C3B88A:
	LDW	(W+$1DFC).w, d0			; REP #$21 : LDA $1DFC : ADC #$00E8
	addi.w	#$00E8, d0
	LDWB	$05(a5), $06(a5), d3		; SEC : SBC $05
	sub.w	d3, d0
	cmpi.w	#$00D0, d0			; CMP #$00D0 : BCC
	blo.s	CODE_C3B8AA
	LDWB	$18(a5), $19(a5), d0		; LDA $18 : EOR #$FFFF : INC : STA $18
	neg.w	d0
	STWB	d0, $18(a5), $19(a5)
	LDWB	$1D(a5), $1E(a5), d0		; LDA $1D : EOR #$FFFF : INC : STA $1D
	neg.w	d0
	STWB	d0, $1D(a5), $1E(a5)
CODE_C3B8AA:
	rts

CODE_C3B8B1:
	move.w	#$FB00, d0			; REP #$20 : LDA #$FB00
	LDWB	$1A(a5), $1B(a5), d3
	cmp.w	d3, d0				; CMP $1A : BMI
	bmi.s	CODE_C3B8C0
	STWB	d0, $1A(a5), $1B(a5)		; STA $1A : SEP #$20
	clr.b	$1C(a5)				; STZ $1C
CODE_C3B8C0:
	rts

CODE_C3B8C7:
	LDWB	$1D(a5), $1E(a5), d0		; REP #$20 : LDA $1D
	tst.w	d0				; BMI
	bmi.s	CODE_C3B8D3
	LDWB	$18(a5), $19(a5), d0		; LDA $18
	tst.w	d0				; BMI
	bmi.s	CODE_C3B8DB
	bra.s	CODE_C3B8D7

CODE_C3B8D3:
	LDWB	$18(a5), $19(a5), d0		; LDA $18
	tst.w	d0				; BPL
	bpl.s	CODE_C3B8DB
CODE_C3B8D7:
	clr.b	$18(a5)				; STZ $18
	clr.b	$19(a5)
	clr.b	$1D(a5)				; STZ $1D
	clr.b	$1E(a5)
CODE_C3B8DB:
	rts

CODE_C3BC76:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3BC7B_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3BC7B_68k:
	dc.l	CODE_C3BC81
	dc.l	CODE_C3BCCC
	dc.l	CODE_C3BD21

CODE_C3BC81:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3BC86_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3BC86_68k:
	dc.l	CODE_C3BC8A
	dc.l	CODE_C3BC98

CODE_C3BC8A:
	move.b	#$81, d0
	move.b	d0, $00(a5)
	move.b	(W+$0050).w, d0
	bne.s	CODE_C3BC97
	move.b	#$02, d0
	move.b	d0, $02(a5)
CODE_C3BC97:
	rts

CODE_C3BC98:
	move.b	#$6F, d0
	move.b	d0, $12(a5)
	move.b	(WRAM7E+$7E6D).l, d0		; LDA.l $7EFE6D
	ori.b	#$2E, d0
	move.b	d0, $14(a5)
	move.b	(WRAM7E+$7D6D).l, d0		; LDA.l $7EFD6D
	move.b	d0, $15(a5)
	move.b	#$0A, d0
	move.b	d0, $0F(a5)
	move.b	#$02, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	move.w	#$D07C, d0			; REP #$20 : LDA #DATA_80D07C
	STWB	d0, $23(a5), $24(a5)		; STA $23 : SEP #$20
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$0E, d0
	jsr	CODE_C03C3C
	jsr	CODE_C03C9E
	rts
