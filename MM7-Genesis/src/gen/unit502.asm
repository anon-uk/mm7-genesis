; ---------------------------------------------------------------------------
; unit502: Bank $C2 enemy routines (CODE_C21A70..CODE_C21CB7).
; D = current object (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C21A70:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C21A75_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C21A75_68k:
	dc.l	CODE_C21A81
	dc.l	CODE_C21ABD
	dc.l	CODE_C21B10
	dc.l	CODE_C21ABD
	dc.l	CODE_C21B34
	dc.l	CODE_C21ABD

CODE_C21A81:
	; REP #$20
	LDW	$18(a5), d0
	bpl	CODE_C21A8B
	neg.w	d0				; EOR #$FFFF : INC
CODE_C21A8B:
	cmpi.w	#$0380, d0			; CMP #$0380 : BMI
	bmi	CODE_C21A92
	clr.b	$1D(a5)				; STZ $1D (A16, odd)
	clr.b	$1E(a5)
CODE_C21A92:
	; SEP #$20
	bsr	CODE_C21B6E
	move.b	$25(a5), d0
	move.b	d0, d3
	andi.b	#$0C, d3			; BIT #$0C : BEQ
	beq	CODE_C21AA6
	clr.b	$18(a5)
	clr.b	$19(a5)
	move.b	#$08, d0
	move.b	d0, $03(a5)
	rts

CODE_C21AA6:
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq	CODE_C21ABC
	move.b	#$02, d0
	move.b	d0, $03(a5)
	clr.b	$1A(a5)
	move.b	#$02, d0
	move.b	d0, $1B(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
CODE_C21ABC:
	rts

CODE_C21ABD:
	move.b	$17(a5), d0
	bpl	CODE_C21B0F
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne	CODE_C21B0F
	move.b	$03(a5), d0
	cmpi.b	#$06, d0
	bmi	CODE_C21B05
	cmpi.b	#$0A, d0
	bne	CODE_C21AE6
	eori.b	#$40, $14(a5)
	; BIT $14 : REP #$20 : LDA #$FF80 : BVC + : LDA #$0080
	move.w	#$FF80, d0
	btst	#6, $14(a5)
	beq	CODE_C21AE2
	move.w	#$0080, d0
CODE_C21AE2:
	STWB	d0, $1D(a5), $1E(a5)		; STA $1D (odd)
	; SEP #$20
CODE_C21AE6:
	clr.b	$02(a5)
	clr.b	$03(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	; REP #$10 (X16)
	LDW	$18(a5), d1			; LDX $18 (even)
	tst.w	d1
	bne	CODE_C21B02
	move.w	#$FF80, d1
	btst	#6, $14(a5)			; BIT $14 : BVC
	beq	CODE_C21B00
	move.w	#$0080, d1
CODE_C21B00:
	STWB	d1, $1D(a5), $1E(a5)		; STX $1D (odd)
CODE_C21B02:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

CODE_C21B05:
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$0D, d0
	jsr	CODE_C03C3C
CODE_C21B0F:
	rts

CODE_C21B10:
	bsr	CODE_C21B80
	move.b	$25(a5), d0
	move.b	d0, d3
	andi.b	#$0C, d3			; BIT #$0C : BEQ
	beq	CODE_C21B1F
	clr.b	$18(a5)
	clr.b	$19(a5)
	clr.b	$0B(a5)
CODE_C21B1F:
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq	CODE_C21B33
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	move.b	#$06, d0
	move.b	d0, $03(a5)
CODE_C21B33:
	rts

CODE_C21B34:
	bsr	CODE_C21B80
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq	CODE_C21B47
	move.b	#$05, d0
	jsr	CODE_C03C3C
	move.b	#$0A, d0
	move.b	d0, $03(a5)
CODE_C21B47:
	rts

CODE_C21B48:
	jsr	CODE_C10165
	jsr	CODE_C108DE
	rts

CODE_C21B51:
	; REP #$20 (A16 X8)
	moveq	#0, d1				; LDX #$00
	LDW	$18(a5), d0
	bpl	CODE_C21B5D
	neg.w	d0				; EOR #$FFFF : INC
CODE_C21B5D:
	lea	(DATA_80A909).l, a0
	move.b	1(a0,d1.w), d3
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	cmp.w	d3, d0				; CMP DATA_80A909,x : BCC
	blo	CODE_C21B68
	addq.b	#2, d1				; INX : INX
	cmpi.b	#$10, d1
	bne	CODE_C21B5D
CODE_C21B68:
	; SEP #$20
	move.b	d1, d0				; TXA
	lsr.b	#1, d0				; LSR
	move.b	d0, d1				; TAX (d1 high byte already 0)
	rts

CODE_C21B6E:
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq	CODE_C21B7A
	clr.b	$1C(a5)
CODE_C21B7A:
	jsr	CODE_C1028F
	bra	CODE_C21B90

CODE_C21B80:
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq	CODE_C21B8C
	clr.b	$1C(a5)
CODE_C21B8C:
	jsr	CODE_C102A9
CODE_C21B90:
	jsr	CODE_C10301
	clr.b	$29(a5)
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02 : BNE
	bne	CODE_C21BA0
	move.b	#$01, d0
	move.b	d0, $29(a5)
CODE_C21BA0:
	rts

; -- CODE_C21BA1..CODE_C21CB7 -----------------------------------------------
CODE_C21BA1:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C21BFF_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	; REP #$30 (A16 X16)
	move.w	#$A95D, d1			; LDX #DATA_80A95D
	moveq	#0, d2				; LDY #$0000
	LDWB	$17(a5), $18(a5), d0		; LDA $17 (odd)
	andi.w	#$0001, d0
	beq	CODE_C21BBF
	move.w	#$A966, d1			; LDX #DATA_80A966
	move.w	#$0002, d2			; LDY #$0002
CODE_C21BBF:
	STWB	d1, $23(a5), $24(a5)		; STX $23 (odd)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	d2, $30(a5)			; STY $30
	move.b	$32(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	jsr	CODE_C30450
	jsr	CODE_C15DB5
	bvs	CODE_C21BE3
	beq	CODE_C21BEC
	bcs	CODE_C21BEC
	bpl	CODE_C21BE8
	jsr	CODE_C10165
	move.b	#$01, d0
	jsr	CODE_C107BF
CODE_C21BE3:
	jsr	CODE_C108DE
	rts

CODE_C21BE8:
	andi.b	#$F1, $14(a5)			; LDA #$0E : TRB $14
	move.b	#$0E, d0
CODE_C21BEC:
	jsr	CODE_C3054F
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcc	CODE_C21BFE
	jsr	CODE_C108DE
CODE_C21BFE:
	rts

DATA_C21BFF_68k:
	dc.l	CODE_C21C05
	dc.l	CODE_C21C28
	dc.l	CODE_C21C57

CODE_C21C05:
	jsr	CODE_C3024A
	move.b	$14(a5), d0
	andi.b	#$0E, d0
	move.b	d0, $32(a5)
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	move.b	d0, $33(a5)
	move.b	#$60, d0
	move.b	d0, $34(a5)
	move.b	d0, $35(a5)
	move.b	#$04, d0
	move.b	d0, $01(a5)
	move.b	#$00, d0
	move.b	d0, $36(a5)
	jsr	CODE_C03C3C
	rts

CODE_C21C28:
	; REP #$30
	andi.b	#$BF, $14(a5)			; LDA #$0040 : TRB $14
	LDWB	(W+$0C05).w, (W+$0C06).w, d0	; LDA $0C05 (odd)
	LDWB	$05(a5), $06(a5), d3		; SBC $05 (odd)
	sub.w	d3, d0				; SEC : SBC $05
	; SEP #$30 (X/Y unchanged; test bit 15 of d0.w before A8)
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	tst.w	d0				; BMI from 16-bit SBC
	bmi	CODE_C21C3D
	move.b	#$40, d0
	or.b	d0, $14(a5)			; TSB $14
CODE_C21C3D:
	subq.b	#1, $34(a5)
	bne	CODE_C21C53
	move.b	#$60, d0
	move.b	d0, $34(a5)
	move.b	#$04, d0
	move.b	d0, $01(a5)
	move.b	#$00, d0
	move.b	d0, $1A(a5)
	move.b	#$06, d0
	move.b	d0, $1B(a5)
	clr.b	$35(a5)
CODE_C21C53:
	move.b	#$04, d0
	bra	CODE_C21CAD

CODE_C21C57:
	move.b	d1, $29(a5)			; STX $29
	jsr	CODE_C102A9
	jsr	CODE_C10301
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_C21C6B
	move.b	#$02, d0
	move.b	d0, $01(a5)
CODE_C21C6B:
	move.b	#$02, d0
	tst.b	$1B(a5)				; BIT $1B : BPL
	bpl	CODE_C21CAD
	move.b	$35(a5), d0
	bne	CODE_C21CAB
	addq.b	#1, $35(a5)
	move.b	#$04, d0
	btst	#6, $14(a5)			; BIT $14 : BVS
	bne	CODE_C21C7F
	move.b	#$14, d0
CODE_C21C7F:
	move.b	d0, (W+$0002).w
	moveq	#$03, d2			; LDY #$03
CODE_C21C84:
	move.b	(W+$0002).w, d0
	moveq	#0, d1				; LDX #$00
	jsr	CODE_C1077E
	bcc	CODE_C21C9F
	; PHP : REP #$31 (A16, X16, C=0!)
	LDW	(W+$0000).w, d1			; LDX $0000
	lea	(W).w, a0
	move.b	$09(a0,d1.w), d0		; LDA $0008,x
	lsl.w	#8, d0
	move.b	$08(a0,d1.w), d0
	subi.w	#$0008, d0			; SBC #$0007 with C=0 -> -8!
	move.b	d0, $08(a0,d1.w)		; STA $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	andi.w	#$00FF, d1			; PLP (back to X8)
CODE_C21C9F:
	move.b	(W+$0002).w, d0
	addq.b	#4, d0				; CLC : ADC #$04
	move.b	d0, (W+$0002).w
	subq.b	#1, d2				; DEY
	bne	CODE_C21C84
CODE_C21CAB:
	move.b	#$03, d0
CODE_C21CAD:
	cmp.b	$36(a5), d0
	beq	CODE_C21CB7
	move.b	d0, $36(a5)
	jsr	CODE_C03C3C
CODE_C21CB7:
	rts
