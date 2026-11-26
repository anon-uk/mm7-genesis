; ---------------------------------------------------------------------------
; unit543: Bank $C2 enemy/boss routines (CODE_C24BCB..CODE_C24DEB).
; D = current object (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C24BCB ------------------------------------------------------------
CODE_C24BCB:
	jsr	CODE_C03C17
	btst	#6, $17(a5)			; BIT $17 : BVC
	beq.s	CODE_C24BF2
	move.b	$16(a5), d0
	andi.b	#$01, d0
	bne.s	CODE_C24BF2
	move.b	$17(a5), d0
	andi.b	#$0F, d0
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(DATA_80AD21).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, (W+$0000).w
	clr.b	(W+$0001).w
	move.b	#$28, d0
	move.b	d0, (W+$0002).w
	clr.b	(W+$0003).w
	bsr.s	CODE_C24C3F
CODE_C24BF2:
	; SEP #$20
	move.b	$13(a5), d0
	cmpi.b	#$32, d0
	bne.s	CODE_C24C09
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.s	CODE_C24C09
	tst.b	$0E(a5)
	beq.s	CODE_C24C09
	move.b	#$4D, d0
	jsr	CODE_C031DA
CODE_C24C09:
	move.b	#$09, d0
	bra.w	CODE_C24D07

; -- CODE_C24C0E ------------------------------------------------------------
CODE_C24C0E:
	; REP #$10
	LDW	$32(a5), d1			; LDX $32
	lea	(W).w, a0
	move.b	#$0F, d0
	tst.b	$1B(a0,d1.w)			; BIT $001B,x : BPL
	bpl.s	CODE_C24C1B
	move.b	#$10, d0
CODE_C24C1B:
	bsr.w	CODE_C24D07
	jsr	CODE_C03C17
	rts

; -- CODE_C24C23 ------------------------------------------------------------
CODE_C24C23:
	; REP #$10
	LDW	$32(a5), d1			; LDX $32
	lea	(W).w, a0
	move.b	#$12, d0
	tst.b	$1B(a0,d1.w)			; BIT $001B,x : BPL
	bpl.s	CODE_C24C30
	move.b	#$13, d0
CODE_C24C30:
	bsr.w	CODE_C24D07
	jsr	CODE_C03C17
	rts

; -- CODE_C24C38 / CODE_C24C3F: spawn dust/effect object --------------------
CODE_C24C38:
	move.b	#$FF, d0
	move.b	d0, (W+$0004).w
	bra.s	CODE_C24C42

CODE_C24C3F:
	clr.b	(W+$0004).w
CODE_C24C42:
	jsr	CODE_C1083B			; returns A8 X16, Z=1 on success
	bne.s	CODE_C24C7C
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	#$10, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	move.b	#$F1, d0
	move.b	d0, $0B(a0,d1.w)		; STA $000B,x
	clr.b	$01(a0,d1.w)			; STZ $0001,x
	clr.b	$14(a0,d1.w)			; STZ $0014,x
	; REP #$30 (A16 X16)
	LDW	$08(a5), d0
	LDW	(W+$0002).w, d3
	add.w	d3, d0				; CLC : ADC $0002
	move.b	d0, $08(a0,d1.w)		; STA $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	LDW	(W+$0000).w, d0
	tst.b	(W+$0005).w			; A16 BIT $0004 : BMI (bit 7 of $0005)
	bmi.s	CODE_C24C76
	btst	#6, $14(a5)			; A16 BIT $13 : BVC (bit 6 of $14)
	beq.s	CODE_C24C76
	neg.w	d0				; EOR #$FFFF : INC
CODE_C24C76:
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; CLC : ADC $05
	move.b	d0, $05(a0,d1.w)		; STA $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
CODE_C24C7C:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C24C85 ------------------------------------------------------------
CODE_C24C85:
	move.b	#$DE, d0
	move.b	d0, $28(a5)
	move.b	#$BA, d0
	jsr	CODE_C106AD
	tst.b	d0
	beq.s	CODE_C24CA3
	clr.b	$28(a5)
	move.b	#$BA, d0
	jsr	CODE_C106AD
	tst.b	d0
	bne.s	CODE_C24CA3
	move.b	#$02, d0
	move.b	d0, $02(a5)
CODE_C24CA3:
	move.b	#$07, d0
	rts

; -- CODE_C24CA6 ------------------------------------------------------------
CODE_C24CA6:
	tst.b	$17(a5)				; BIT $17 : BPL
	bpl.s	CODE_C24CCA
	move.b	#$DE, d0
	move.b	d0, $28(a5)
	move.b	#$DE, d0
	jsr	CODE_C106AD
	tst.b	d0
	bne.s	CODE_C24CCA
	move.b	#$DE, d0
	move.b	d0, $28(a5)
	move.b	#$00, d0
	jsr	CODE_C106AD
	tst.b	d0
	bne.s	CODE_C24CCA
	move.b	#$04, d0
	move.b	d0, $02(a5)
CODE_C24CCA:
	move.b	#$0A, d0
	rts

; -- CODE_C24CCD ------------------------------------------------------------
CODE_C24CCD:
	tst.b	$17(a5)				; BIT $17 : BPL
	bpl.s	CODE_C24CD3
	clr.b	$02(a5)
CODE_C24CD3:
	move.b	#$0B, d0
	rts

; -- CODE_C24CD6 ------------------------------------------------------------
CODE_C24CD6:
	tst.b	$0E(a5)
	beq.s	CODE_C24CE0
	move.b	#$31, d0
	jsr	CODE_C031DA
CODE_C24CE0:
	move.b	#$04, d0
	move.b	d0, $01(a5)
	move.b	#$0E, d0
	bsr.s	CODE_C24D07
	; REP #$10
	LDW	$32(a5), d1			; LDX $32
	lea	(W).w, a0
	move.b	#$02, d0
	move.b	d0, $01(a0,d1.w)		; STA $0001,x
	LDW	$34(a5), d1			; LDX $34
	move.b	d0, $01(a0,d1.w)		; STA $0001,x
	; REP #$20
	clr.b	$37(a5)				; STZ $37 (A16, odd)
	clr.b	$38(a5)
	clr.b	$39(a5)				; STZ $39 (A16, odd)
	clr.b	$3A(a5)
	LDW	$08(a5), d0
	addi.w	#$0016, d0			; CLC : ADC #$0016
	STW	d0, $08(a5)
	bra.s	CODE_C24D69

; -- CODE_C24D07 ------------------------------------------------------------
CODE_C24D07:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	cmp.b	$2E(a5), d0
	beq.s	CODE_C24D13
	move.b	d0, $2E(a5)
	jsr	CODE_C03C3C
CODE_C24D13:
	rts

; -- CODE_C24D14 ------------------------------------------------------------
CODE_C24D14:
	move.b	$25(a5), d0
	andi.b	#$0C, d0
	beq.s	CODE_C24D30
	eori.b	#$40, $14(a5)			; LDA $14 : EOR #$40 : STA $14
	; REP #$20
	move.w	#$0200, d0
	btst	#6, $14(a5)			; A16 BIT $13 : BVS (bit 6 of $14)
	bne.s	CODE_C24D2C
	move.w	#$FE00, d0
CODE_C24D2C:
	STW	d0, $18(a5)
	; SEP #$20
CODE_C24D30:
	rts

; -- CODE_C24D31 ------------------------------------------------------------
CODE_C24D31:
	; PHP
	jsr	CODE_C102A9
	tst.b	$1B(a5)				; BIT $1B : BPL
	bpl.s	CODE_C24D45
	; REP #$20
	move.w	#$FA00, d0
	LDW	$1A(a5), d3
	cmp.w	d3, d0				; CMP $1A
	blo.s	CODE_C24D45			; BCC
	STW	d0, $1A(a5)
CODE_C24D45:
	; PLP
	rts

; -- CODE_C24D47 ------------------------------------------------------------
CODE_C24D47:
	; REP #$20
	moveq	#0, d0
	move.b	$36(a5), d0			; LDA $36 : AND #$003F
	andi.w	#$003F, d0
	subq.w	#1, d0				; DEC
	neg.w	d0				; EOR #$FFFF : INC
	LDW	$08(a5), d3
	add.w	d3, d0				; CLC : ADC $08
	STW	d0, $08(a5)
	; SEP #$20
	rts

; -- CODE_C24D5B ------------------------------------------------------------
CODE_C24D5B:
	; PHP : REP #$30
	move.w	#$ACED, d0			; LDA #DATA_80ACED
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	jsr	CODE_C10301
	; PLP (restores X8)
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts

; -- CODE_C24D69 ------------------------------------------------------------
CODE_C24D69:
	; PHP : REP #$30
	move.w	#$ACF6, d0			; LDA #DATA_80ACF6
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	jsr	CODE_C10A7E			; returns carry in C & X
	move	sr, d7				; ROL : PLP : ROR preserves carry
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move	d7, ccr
	rts

; -- CODE_C24D79 ------------------------------------------------------------
CODE_C24D79:
	clr.b	$04(a5)
	clr.b	$07(a5)
	move.b	$0B(a5), d0
	lsl.b	#1, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX
	clr.b	$2F(a5)
	clr.b	$30(a5)
	clr.b	$31(a5)
	move.b	#$30, d0
	move.b	d0, $1C(a5)
	clr.b	$1D(a5)
	clr.b	$18(a5)
	clr.b	$19(a5)
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	lea	(DATA_80ACFF).l, a0
	move.b	3(a0,d1.w), d0			; LDA DATA_80ACFF+$03,x
	move.b	d0, $01(a5)
	move.b	(WRAM7E+($FD38-$8000)).l, d0	; LDA $7EFD38
	move.b	d0, $15(a5)
	move.b	(WRAM7E+($FE38-$8000)).l, d0	; LDA $7EFE38
	or.b	(a0,d1.w), d0			; ORA DATA_80ACFF,x
	move.b	d0, $14(a5)
	move.b	1(a0,d1.w), d0			; LDA DATA_80ACFF+$01,x
	move.b	d0, $0F(a5)
	move.b	#$2B, d0
	move.b	d0, $12(a5)
	move.b	2(a0,d1.w), d0			; LDA DATA_80ACFF+$02,x
	move.b	d0, $2E(a5)
	jsr	CODE_C03C3C
	moveq	#$34, d1			; LDX #$34
CODE_C24DBD:
	clr.b	(a5,d1.w)			; STZ $00,x
	addq.w	#1, d1				; INX
	cmpi.w	#$40, d1			; CPX #$40 : BCC
	blo.s	CODE_C24DBD
	rts

; -- CODE_C24DC5 ------------------------------------------------------------
CODE_C24DC5:
	; REP #$30 (A16 X16)
	LDW	$32(a5), d1			; LDX $32
	lea	(W).w, a0
	move.b	$05(a0,d1.w), $05(a5)		; LDA $0005,x : STA $05
	move.b	$06(a0,d1.w), $06(a5)
	moveq	#0, d0
	move.b	$01(a5), d0			; LDA $01 : AND #$00FF
	cmpi.w	#$0004, d0
	bne.s	CODE_C24DE6
	moveq	#0, d0
	move.b	$36(a0,d1.w), d0		; LDA $0036,x : AND #$003F
	andi.w	#$003F, d0
	move.b	$09(a0,d1.w), d3		; ADC $0008,x (16-bit LE)
	lsl.w	#8, d3
	move.b	$08(a0,d1.w), d3
	add.w	d3, d0
	STW	d0, $08(a5)
	bra.s	CODE_C24DEB

CODE_C24DE6:
	move.b	$08(a0,d1.w), $08(a5)		; LDA $0008,x : STA $08
	move.b	$09(a0,d1.w), $09(a5)
CODE_C24DEB:
	; SEP #$20 (X16 remains)
	move.b	$14(a0,d1.w), d0		; LDA $0014,x
	move.b	d0, $14(a5)
	rts
