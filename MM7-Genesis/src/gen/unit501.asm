; ---------------------------------------------------------------------------
; unit501: Bank $C2 enemy routine (CODE_C21803..CODE_C21A6F).
; D = current object (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C21803:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C21808_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C21808_68k:
	dc.l	CODE_C2180E
	dc.l	CODE_C21841
	dc.l	CODE_C21B48

CODE_C2180E:
	jsr	CODE_C3024A
	move.b	$14(a5), d0
	andi.b	#$0E, d0
	move.b	d0, $32(a5)
	clr.b	$25(a5)
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	clr.b	$37(a5)
	; REP #$20
	move.w	#$A924, d0			; LDA #DATA_80A924
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	move.w	#$FF80, d0
	STW	d0, $18(a5)			; STA $18 (even)
	; SEP #$20
	jsr	CODE_C30163
	bcs	CODE_C2183A
	move.b	#$80, d0
	move.b	d0, $18(a5)
	clr.b	$19(a5)
CODE_C2183A:
	move.b	#$00, d0
	jsr	CODE_C03C3C
	rts

CODE_C21841:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2187F_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	$32(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	jsr	CODE_C30450
	jsr	CODE_C15DB5
	bvs	CODE_C2187A
	beq	CODE_C21868
	bpl	CODE_C21864
	jsr	CODE_C10165
	move.b	#$01, d0
	jsr	CODE_C107BF
	bra	CODE_C2187A

CODE_C21864:
	andi.b	#$F1, $14(a5)			; LDA #$0E : TRB $14
	move.b	#$0E, d0
CODE_C21868:
	jsr	CODE_C3054F
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcc	CODE_C2187E
CODE_C2187A:
	jsr	CODE_C108DE
CODE_C2187E:
	rts

DATA_C2187F_68k:
	dc.l	CODE_C21889
	dc.l	CODE_C2195B
	dc.l	CODE_C219DD
	dc.l	CODE_C21A65
	dc.l	CODE_C21A70

CODE_C21889:
	move.b	$0B(a5), d0
	beq	CODE_C2189E
	; REP #$20
	LDW	$18(a5), d0
	bpl	CODE_C21897
	neg.w	d0				; EOR #$FFFF : INC
CODE_C21897:
	cmpi.w	#$0380, d0			; CMP #$0380 : BCC
	blo	CODE_C2189E
	clr.b	$1D(a5)				; STZ $1D (A16, odd)
	clr.b	$1E(a5)
CODE_C2189E:
	; SEP #$20
	jsr	CODE_C21B6E
	move.b	$0B(a5), d0
	bne	CODE_C218AF
	move.b	$25(a5), d0
	move.b	d0, d3
	andi.b	#$0C, d3			; BIT #$0C : BEQ
	beq	CODE_C218BF
	bra	CODE_C21910

CODE_C218AF:
	clr.b	$28(a5)
	jsr	CODE_C21B51
	lea	(DATA_80A91B).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C106AD
	tst.b	d0				; CMP #$00 : BNE
	bne	CODE_C21910
CODE_C218BF:
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq	CODE_C218CF
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	move.b	$0B(a5), d0
	bne	CODE_C218E3
	bra	CODE_C218DA

CODE_C218CF:
	move.b	$0B(a5), d0
	beq	CODE_C218E2
	move.b	#$08, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	rts

CODE_C218DA:
	moveq	#0, d1
	move.b	#$C0, d1			; LDX #$C0
	jsr	CODE_C301B4
	bcs	CODE_C2193C
CODE_C218E2:
	rts

CODE_C218E3:
	move.b	$37(a5), d0
	beq	CODE_C218EB
	subq.b	#1, $37(a5)
	bra	CODE_C21958

CODE_C218EB:
	; REP #$20
	LDWB	$05(a5), $06(a5), d0		; LDA $05 (odd)
	LDWB	(W+$0C05).w, (W+$0C06).w, d3	; SBC $0C05 (odd)
	sub.w	d3, d0				; SEC : SBC $0C05
	scs	d4				; d4=$FF if borrow (SNES C=0), $00 if SNES C=1
	STWB	d0, $35(a5), $36(a5)		; STA $35 (odd)
	; SEP #$20 : BIT $14 : REP #$20 : BVC
	btst	#6, $14(a5)
	beq	CODE_C21903
	LDWB	$35(a5), $36(a5), d0
	tst.b	d4				; BCC CODE_C21958 (branch if SNES C=0)
	bne	CODE_C21958
	bra	CODE_C2190B

CODE_C21903:
	LDWB	$35(a5), $36(a5), d0
	tst.b	d4				; BCS CODE_C21958 (branch if SNES C=1)
	beq	CODE_C21958
	neg.w	d0				; EOR #$FFFF : INC
CODE_C2190B:
	moveq	#0, d1
	move.b	d0, d1				; TAX (X8)
	cmpi.b	#$50, d1			; CPX #$50 : BCC
	blo	CODE_C21958
CODE_C21910:
	; SEP #$20
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$06, d0
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDX $0B
	bne	CODE_C21920
	move.b	#$05, d0
CODE_C21920:
	jsr	CODE_C03C3C
	; BIT $14 : REP #$20 : LDA #$0000 : LDX $0B : BEQ +
	move.w	#$0000, d0
	moveq	#0, d1
	move.b	$0B(a5), d1
	beq	CODE_C21937
	move.w	#$0020, d0
	btst	#6, $14(a5)			; BVC
	beq	CODE_C21937
	move.w	#$FFE0, d0
CODE_C21937:
	STWB	d0, $1D(a5), $1E(a5)		; STA $1D (odd)
	; SEP #$20
	rts

CODE_C2193C:
	move.b	#$0F, d0
	move.b	d0, $28(a5)
	move.b	#$F0, d0
	jsr	CODE_C106AD
	tst.b	d0				; CMP #$00 : BEQ
	beq	CODE_C21958
	move.b	#$02, d0
	move.b	d0, $0B(a5)
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$03, d0
	move.b	d0, $34(a5)
	clr.b	$33(a5)
CODE_C21958:
	; SEP #$20
	rts

CODE_C2195B:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C21960_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C21960_68k:
	dc.l	CODE_C21964
	dc.l	CODE_C21989

CODE_C21964:
	move.b	$33(a5), d0
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lsr.b	#1, d0
	moveq	#0, d2
	move.b	d0, d2				; TAY
	; BIT $14 : REP #$20 : LDA DATA_80A92D,x
	lea	(DATA_80A92D).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	btst	#6, $14(a5)			; BVC
	beq	CODE_C21976
	neg.w	d0				; EOR #$FFFF : INC
CODE_C21976:
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; CLC : ADC $05
	STWB	d0, $05(a5), $06(a5)		; STA $05 (odd)
	; SEP #$20
	lea	(DATA_80A94D).l, a0
	move.b	(a0,d2.w), d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $03(a5)
	rts

CODE_C21989:
	move.b	$17(a5), d0
	bpl	CODE_C219DC
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne	CODE_C219DC
	clr.b	$03(a5)
	addq.b	#2, $33(a5)			; INC $33 : INC $33
	move.b	$33(a5), d0
	moveq	#0, d1
	move.b	$34(a5), d1			; LDX $34
	bne	CODE_C219AA
	cmpi.b	#$08, d0
	bne	CODE_C219DC
	eori.b	#$40, $14(a5)
	move.b	$14(a5), d0
	bra	CODE_C219C4

CODE_C219AA:
	cmpi.b	#$20, d0
	bne	CODE_C219DC
	subq.b	#1, $34(a5)
	bne	CODE_C219DA
	move.b	$14(a5), d0
	move.b	d0, $33(a5)
	jsr	CODE_C30163
	move.b	$33(a5), d0
	cmp.b	$14(a5), d0
	beq	CODE_C219C4
	move.b	d0, $14(a5)
	bra	CODE_C219DA

CODE_C219C4:
	move.b	#$80, d0
	move.b	d0, $1D(a5)
	move.b	#$00, d0
	btst	#6, $14(a5)			; BIT $14 : BVS
	bne	CODE_C219D0
	move.b	#$FF, d0
CODE_C219D0:
	move.b	d0, $1E(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	clr.b	$02(a5)
CODE_C219DA:
	clr.b	$33(a5)
CODE_C219DC:
	rts

CODE_C219DD:
	btst	#6, $14(a5)			; BIT $14 : BVC
	beq	CODE_C219E7
	move.b	$19(a5), d0
	bmi	CODE_C219FD
	bra	CODE_C219ED

CODE_C219E7:
	move.b	$19(a5), d0
	beq	CODE_C219ED
	bpl	CODE_C219FD
CODE_C219ED:
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq	CODE_C219F9
	clr.b	$1C(a5)
CODE_C219F9:
	jsr	CODE_C1028F
CODE_C219FD:
	jsr	CODE_C10301
	move.b	$25(a5), d0
	move.b	d0, d3
	andi.b	#$0C, d3			; BIT #$0C : BEQ
	beq	CODE_C21A0B
	clr.b	$18(a5)
	clr.b	$19(a5)
CODE_C21A0B:
	move.b	#$01, d0
	move.b	d0, $29(a5)
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq	CODE_C21A57
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	clr.b	$29(a5)
	move.b	$17(a5), d0
	bpl	CODE_C21A56
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne	CODE_C21A56
	clr.b	$18(a5)
	clr.b	$19(a5)
	move.b	#$06, d0
	move.b	d0, $02(a5)
	move.b	#$10, d0
	move.b	d0, $35(a5)
	eori.b	#$40, $14(a5)
	move.b	#$01, d0
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDX $0B
	bne	CODE_C21A42
	clr.b	$1D(a5)
	clr.b	$1E(a5)
	move.b	#$00, d0
CODE_C21A42:
	jsr	CODE_C03C3C
	; BIT $14 : REP #$20 : LDA #$0080 : BVS + : LDA #$FF80
	move.w	#$0080, d0
	btst	#6, $14(a5)
	bne	CODE_C21A52
	move.w	#$FF80, d0
CODE_C21A52:
	STW	d0, $18(a5)			; STA $18 (even)
	; SEP #$20
CODE_C21A56:
	rts

CODE_C21A57:
	move.b	$17(a5), d0
	bpl	CODE_C21A64
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne	CODE_C21A64
	clr.b	$18(a5)
	clr.b	$19(a5)
CODE_C21A64:
	rts

CODE_C21A65:
	subq.b	#1, $35(a5)
	bne	CODE_C21A6F
	clr.b	$02(a5)
	move.b	#$10, d0
	move.b	d0, $37(a5)
CODE_C21A6F:
	rts
