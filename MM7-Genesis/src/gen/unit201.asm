; ---------------------------------------------------------------------------
; unit201: Bank $C2 boss/enemy AI routines (CODE_C2970C..CODE_C2ACBE).
; D = ???? / $1A00 (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C2970C:
	rts

CODE_C2970D:
	bsr.s	CODE_C29721
	bne.s	CODE_C29714
	moveq	#$06, d1
CODE_C29714:
	move.b	d1, $0F(a5)
	rts

CODE_C29717:
	bsr.s	CODE_C29721
	beq.s	CODE_C2971E
	moveq	#$06, d1
CODE_C2971E:
	move.b	d1, $0F(a5)
	rts

CODE_C29721:
	moveq	#$04, d1
	LDW	$36(a5), d0			; REP #$21 : LDA $36 : ADC #$0080 : AND #$0100
	addi.w	#$0080, d0
	andi.w	#$0100, d0
	rts

CODE_C29730:
	LDW	$36(a5), d0			; REP #$21 : LDA $36 : ADC #$0080 : AND #$01FF
	addi.w	#$0080, d0
	andi.w	#$01FF, d0
	STW	d0, (W+$0000).w
	move.w	#$0100, d0			; SEC : LDA #$0100 : SBC $0000
	LDW	(W+$0000).w, d3
	sub.w	d3, d0
	bpl.s	CODE_C29751
	neg.w	d0				; EOR #$FFFF : INC
	lsl.w	#1, d0				; ASL
	neg.w	d0				; EOR #$FFFF : INC
	bra.s	CODE_C29752

CODE_C29751:
	lsl.w	#1, d0
CODE_C29752:
	LDW	(W+$0000).w, d3			; CLC : ADC $0000
	add.w	d3, d0
	andi.w	#$01FF, d0
	subi.w	#$0080, d0			; SEC : SBC #$0080
	andi.w	#$01FF, d0
	STW	d0, $36(a5)
	LDW	$3A(a5), d0
	neg.w	d0				; EOR #$FFFF : INC
	STW	d0, $3A(a5)
	rts

CODE_C2976D:
	LDW	$18(a5), d0			; REP #$20 : SEC : LDA $18 : SBC $1D : STA $18
	LDWB	$1D(a5), $1E(a5), d3
	sub.w	d3, d0
	STW	d0, $18(a5)
	ror.w	#8, d0				; XBA
	add.b	$38(a5), d0			; SEP #$20 : CLC : ADC $38
	move.b	d0, $38(a5)
	rts

CODE_C2977F:
	moveq	#0, d1
	move.b	$3D(a5), d1
	lea	(DATA_80B274).l, a0
	move.b	(a0,d1.w), d0
	LDW	$0C(a5), d1			; REP #$10 : LDX $0C
	lea	(W).w, a0
	cmp.b	$3F(a0,d1.w), d0		; CMP $003F,x
	bhs.s	CODE_C297A4			; BCS
	move.b	$3F(a0,d1.w), d0
	andi.w	#$00FF, d2			; SEP #$10 : TAX
	moveq	#0, d1
	move.b	d0, d1
	cmp.b	$2E(a5), d0
	beq.s	CODE_C2979B
	move.b	#$40, d0
	move.b	d0, $34(a5)
CODE_C2979B:
	move.b	d1, $2E(a5)
	move.b	$34(a5), d0
	beq.s	CODE_C297A3
	subq.b	#1, $34(a5)
CODE_C297A3:
	rts

CODE_C297A4:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	#$04, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	rts

CODE_C297AD:
	jsr	CODE_C1083B
	bne.s	CODE_C297DA
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)
	move.b	#$14, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$10, d0
	move.b	d0, $0B(a0,d1.w)
	move.b	$19(a5), d0
	lsr.b	#1, d0
	eori.b	#$40, d0
	move.b	d0, $14(a0,d1.w)
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 : STA $0005,x
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)
	LDW	$08(a5), d0			; LDA $08 : STA $0008,x
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)
	move.w	a5, d0				; TDC : STA $000C,x
	subi.w	#$8000, d0
	STWB	d0, $0C(a0,d1.w), $0D(a0,d1.w)
CODE_C297DA:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_C2AA48:
	move.b	$32(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	btst	#7, $0B(a5)			; BIT $0B : BPL
	beq.s	CODE_C2AA53
	bra	CODE_C2AA90

CODE_C2AA53:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2AB03_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10301
	jsr	CODE_C30450
	beq.s	CODE_C2AA74
	bpl.s	CODE_C2AA70
	jsr	CODE_C10165
	move.b	#$03, d0
	jsr	CODE_C107BF
	bra.s	CODE_C2AA82

CODE_C2AA70:
	andi.b	#$F1, $14(a5)			; LDA #$0E : TRB $14
CODE_C2AA74:
	jsr	CODE_C3054F
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcc.s	CODE_C2AA8A
CODE_C2AA82:
	btst	#6, $0B(a5)			; BIT $0B : BVS
	bne.s	CODE_C2AA8B
	jsr	CODE_C108DE
CODE_C2AA8A:
	rts

CODE_C2AA8B:
	jsr	CODE_C108EF
	rts

DATA_C2AB03_68k:
	dc.l	CODE_C2AC09
	dc.l	CODE_C2ACCC
	dc.l	CODE_C2ACFF
	dc.l	CODE_C2AD90
	dc.l	CODE_C2AEBD
	dc.l	CODE_C2B0D6
	dc.l	CODE_C2AC04
	dc.l	CODE_C2AE15
	dc.l	CODE_C2AE49
	dc.l	CODE_C2AE5A

CODE_C2AA90:
	move.b	$01(a5), d0
	beq.s	CODE_C2AAC1
	move.b	$39(a5), d0
	beq.s	CODE_C2AAC1
	subq.b	#1, $38(a5)
	bne.s	CODE_C2AAA2
	move.b	#$80, d0
	move.b	d0, $39(a5)
	bra	CODE_C2AAFA

CODE_C2AAA2:
	move.b	$38(a5), d0
	andi.b	#$03, d0
	bne.s	CODE_C2AAB8
	move.w	#$001F, d0			; REP #$20 : LDA #$001F : STA $000C : STA $000E
	STW	d0, (W+$000C).w
	STW	d0, (W+$000E).w
	jsr	CODE_C2ABC3
CODE_C2AAB8:
	move.b	(W+$00D2).w, d0
	andi.b	#$01, d0
	beq.s	CODE_C2AAF0
	bra.s	CODE_C2AAF4

CODE_C2AAC1:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2AAFF_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C30450
	beq.s	CODE_C2AAF0
	bpl.s	CODE_C2AAEC
	jsr	CODE_C1023D
	andi.b	#$01, d0
	jsr	CODE_C2AB54
	move.b	#$38, d0
	jsr	CODE_C031DA
	move.b	#$1E, d0
	move.b	d0, $38(a5)
	move.b	#$01, d0
	move.b	d0, $39(a5)
	move.b	#$01, d0
	jsr	CODE_C107BF
	rts

CODE_C2AAEC:
	andi.b	#$F1, $14(a5)			; LDA #$0E : TRB $14
CODE_C2AAF0:
	jsr	CODE_C03C9E
CODE_C2AAF4:
	jsr	CODE_C100F0
	bcc.s	CODE_C2AAFE
CODE_C2AAFA:
	jsr	CODE_C108DE
CODE_C2AAFE:
	rts

DATA_C2AAFF_68k:
	dc.l	CODE_C2AB17
	dc.l	CODE_C2AB41

CODE_C2AC09:
	jsr	CODE_C3024A
	clr.b	$3B(a5)
	move.b	$14(a5), d0
	move.b	d0, $32(a5)
	move.b	$0B(a5), d0
	btst	#6, d0				; BIT #$40 : BNE
	bne.s	CODE_C2AC25
	andi.b	#$03, d0
	moveq	#0, d1
	move.b	d0, d1
	lea	(DATA_80B53D).l, a0
	move.b	(a0,d1.w), d0
	or.b	d0, $14(a5)			; TSB $14
	jsr	CODE_C2B143
	rts

CODE_C2AC25:
	btst	#5, d0				; BIT #$20 : BNE
	bne.s	CODE_C2AC49
	move.w	#$B56D, d0			; REP #$20 : LDA #DATA_80B56D
	STWB	d0, $23(a5), $24(a5)
	move.b	#$0E, d0			; SEP #$20
	move.b	d0, $01(a5)
	move.b	#$0B, d0
	jsr	CODE_C03C3C
	andi.b	#$3F, $14(a5)			; LDA #$C0 : TRB $14
	move.b	#$14, d0
	move.b	d0, $33(a5)
	andi.b	#$FC, $0B(a5)			; LDA #$03 : TRB $0B
	rts

CODE_C2AC49:
	move.b	d0, -(sp)			; PHA
	move.b	#$01, d0
	move.b	d0, $29(a5)
	move.w	#$B55B, d0			; REP #$20 : LDA #DATA_80B55B
	STWB	d0, $23(a5), $24(a5)
	LDW	$08(a5), d0			; LDA $08 : CLC : ADC #$0016 : STA $08
	addi.w	#$0016, d0
	STW	d0, $08(a5)
	move.b	(sp)+, d0			; SEP #$20 : PLA
	btst	#1, d0				; BIT #$02 : BNE
	bne.s	CODE_C2AC9A
	move.b	#$10, d0
	move.b	d0, $01(a5)
	move.b	#$04, d0
	jsr	CODE_C03C3C
	andi.b	#$3F, $14(a5)			; LDA #$C0 : TRB $14
	move.w	#$0428, d0			; REP #$20
	STW	d0, $1A(a5)
	move.w	#$FF00, d0
	STW	d0, $18(a5)
	LDWB	$0B(a5), $0C(a5), d0		; LDA $0B : AND #$0001 : BEQ
	andi.w	#$0001, d0
	beq.s	CODE_C2AC8F
	move.w	#$0100, d0
	STW	d0, $18(a5)
	ori.b	#$40, $14(a5)			; LDA #$0040 : TSB $14
CODE_C2AC8F:
	move.b	#$40, d0			; SEP #$20
	move.b	d0, $1C(a5)
	andi.b	#$FC, $0B(a5)			; LDA #$03 : TRB $0B
	rts

CODE_C2AC9A:
	move.b	#$12, d0
	move.b	d0, $01(a5)
	move.b	#$04, d0
	jsr	CODE_C03C3C
	move.b	#$20, d0
	move.b	d0, $33(a5)
	move.w	#$00B4, d0			; REP #$20
	STW	d0, $1A(a5)
	LDWB	$0B(a5), $0C(a5), d0		; LDA $0B : AND #$0001 : BNE
	andi.w	#$0001, d0
	beq.s	CODE_C2AC9A_not1
	jmp	CODE_C2ACC0
CODE_C2AC9A_not1:
	ori.b	#$40, $14(a5)			; LDA #$0040 : TSB $14
	move.w	#$00B4, d0
	jmp	CODE_C2ACC3
