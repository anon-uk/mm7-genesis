; ---------------------------------------------------------------------------
; unit542: Bank $C2 enemy/boss routines (CODE_C24970..CODE_C24BC6).
; D = current object (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C24970 ------------------------------------------------------------
CODE_C24970:
	move.b	#$D2, d0			; LDA #DATA_80ACD2
	move.b	d0, $23(a5)
	move.b	#$AC, d0			; LDA #DATA_80ACD2>>8
	move.b	d0, $24(a5)
	clr.b	$30(a5)
	rts

; -- CODE_C2497B ------------------------------------------------------------
CODE_C2497B:
	; REP #$20
	LDW	$1A(a5), d0
	LDW	$1C(a5), d3
	sub.w	d3, d0				; SEC : SBC $1C
	bmi.s	CODE_C2498E
	cmpi.w	#$0600, d0
	blo.s	CODE_C24996			; BCC
	move.w	#$0600, d0
	bra.s	CODE_C24996

CODE_C2498E:
	cmpi.w	#$FA00, d0
	bhs.s	CODE_C24996			; BCS
	move.w	#$FA00, d0
CODE_C24996:
	STW	d0, $1A(a5)
	; SEP #$20
	jsr	CODE_C102CD
	rts

; -- CODE_C2499F: multi-part enemy dispatcher -------------------------------
CODE_C2499F:
	moveq	#0, d2
	move.b	$01(a5), d2			; LDY $01
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDX $0B
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C249AB_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C9E
	rts

DATA_C249AB_68k:
	dc.l	CODE_C249B1
	dc.l	CODE_C249C7
	dc.l	CODE_C249CE

; -- CODE_C249B1 ------------------------------------------------------------
CODE_C249B1:
	move.w	d2, d1				; TYX
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C249D5_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	; REP #$30
	move.w	#$ACED, d0			; LDA #DATA_80ACED
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	jsr	CODE_C30450
	jmp	CODE_C24DF3

; -- CODE_C249C7 ------------------------------------------------------------
CODE_C249C7:
	move.w	d2, d1				; TYX
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C249DF_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jmp	CODE_C24DC5

; -- CODE_C249CE ------------------------------------------------------------
CODE_C249CE:
	move.w	d2, d1				; TYX
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C249E7_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jmp	CODE_C24DC5

DATA_C249D5_68k:
	dc.l	CODE_C24D79
	dc.l	CODE_C249EF
	dc.l	CODE_C24A10
	dc.l	CODE_C24AD8
	dc.l	CODE_C24B2B

DATA_C249DF_68k:
	dc.l	CODE_C24B6C
	dc.l	CODE_C24B70
	dc.l	CODE_C24B9C
	dc.l	CODE_C24C0E

DATA_C249E7_68k:
	dc.l	CODE_C24B6C
	dc.l	CODE_C24B92
	dc.l	CODE_C24BCB
	dc.l	CODE_C24C23

; -- CODE_C249EF ------------------------------------------------------------
CODE_C249EF:
	jsr	CODE_C24D69
	bcc.s	CODE_C24A0F			; carry return from CODE_C24D69
	addq.b	#1, $31(a5)
	move.b	$31(a5), d0
	cmpi.b	#$40, d0
	blo.s	CODE_C24A0F			; BCC
	clr.b	$31(a5)
	clr.b	$37(a5)
	clr.b	$38(a5)
	clr.b	$39(a5)
	clr.b	$3A(a5)
	move.b	#$04, d0
	move.b	d0, $01(a5)
	move.b	#$04, d0
	jsr	CODE_C24D07
CODE_C24A0F:
	rts

; -- CODE_C24A10 ------------------------------------------------------------
CODE_C24A10:
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.w	CODE_C24A87
	btst	#6, $17(a5)			; BIT $17 : BVS
	bne.s	CODE_C24A42
	tst.b	$17(a5)				; BPL
	bpl.w	CODE_C24A87
	move.b	#$06, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	move.b	#$07, d0
	jsr	CODE_C24D07
	; REP #$10 (A8 X16)
	move.w	#$0200, d1
	btst	#6, $14(a5)			; BIT $14 : BVS
	bne.s	CODE_C24A32
	move.w	#$FE00, d1
CODE_C24A32:
	STW	d1, $18(a5)			; STX $18
	LDW	$32(a5), d1			; LDX $32
	lea	(W).w, a0
	move.b	#$04, d0
	move.b	d0, $01(a0,d1.w)		; STA $0001,x
	LDW	$34(a5), d1			; LDX $34
	move.b	d0, $01(a0,d1.w)		; STA $0001,x
	bra.w	CODE_C24AAE

CODE_C24A42:
	jsr	CODE_C10889			; returns A8 X16, Z=1 on success
	bne.s	CODE_C24A85
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	addq.b	#1, $31(a5)
	addq.b	#1, $31(a5)
	move.b	$31(a5), d0			; LDA $31 : XBA : LDA #$1C
	lsl.w	#8, d0
	move.b	#$1C, d0
	; REP #$30 (A16 X16)
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	ror.w	#8, d0
	move.b	d0, $0B(a0,d1.w)
	ror.w	#8, d0
	LDWB	$05(a5), $06(a5), d0		; LDA $05 (odd)
	move.b	d0, $05(a0,d1.w)		; STA $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0			; LDA $08 (even)
	move.b	d0, $08(a0,d1.w)		; STA $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	clr.b	$01(a0,d1.w)			; STZ $0001,x (A16)
	clr.b	$02(a0,d1.w)
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	move.b	d0, $32(a0,d1.w)		; STA $0032,x
	ror.w	#8, d0
	move.b	d0, $33(a0,d1.w)
	ror.w	#8, d0
	move.w	d1, -(sp)			; PHX
	moveq	#0, d0
	move.b	$31(a5), d0			; LDA $31 : AND #$000F
	andi.w	#$000F, d0
	move.w	d0, d1				; TAX
	move.w	(sp)+, d0			; PLA
	move.b	d0, $30(a5,d1.w)		; STA $30,x (A16)
	ror.w	#8, d0
	move.b	d0, $31(a5,d1.w)
	ror.w	#8, d0
	cmpi.w	#$0004, d1			; CPX #$0004 : BNE
	bne.s	CODE_C24A42
	lea	(DATA_80AD0B).l, a0
	LDWB	(a0), 1(a0), d0
	STWB	d0, $39(a5), $3A(a5)		; STA $39 (odd)
	lea	(DATA_80AD11).l, a0
	LDWB	(a0), 1(a0), d0
	STWB	d0, $37(a5), $38(a5)		; STA $37 (odd)
	bra.s	CODE_C24A87

CODE_C24A85:
	addq.b	#1, $16(a5)
CODE_C24A87:
	; REP #$21 (A16, C=0)
	LDWB	$39(a5), $3A(a5), d0		; LDA $39 (odd)
	tst.w	d0
	beq.s	CODE_C24AAE
	LDW	$08(a5), d3
	add.w	d3, d0				; ADC $08
	STW	d0, $08(a5)
	moveq	#0, d0
	move.b	$2E(a5), d0			; LDA $2E : AND #$00FF
	cmpi.w	#$000E, d0
	beq.s	CODE_C24AAA
	LDWB	$37(a5), $38(a5), d0		; LDA $37 (odd)
	btst	#6, $15(a5)			; A16 BIT $14 : BVS (bit 6 of $15)
	bne.s	CODE_C24AA5
	neg.w	d0				; EOR #$FFFF : INC
CODE_C24AA5:
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; CLC : ADC $05
	STWB	d0, $05(a5), $06(a5)
CODE_C24AAA:
	clr.b	$37(a5)				; STZ $37 (A16, odd)
	clr.b	$38(a5)
	clr.b	$39(a5)				; STZ $39 (A16, odd)
	clr.b	$3A(a5)
CODE_C24AAE:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	$17(a5), d0
	andi.b	#$03, d0
	beq.s	CODE_C24AD5
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(DATA_80AD21+1).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, (W+$0002).w
	clr.b	(W+$0003).w
	jsr	CODE_C1023D
	; REP #$20
	andi.w	#$002F, d0
	subi.w	#$0018, d0			; SEC : SBC #$0018
	STW	d0, (W+$0000).w
	; SEP #$20
	jsr	CODE_C24C38
CODE_C24AD5:
	jmp	CODE_C24D69

; -- CODE_C24AD8 ------------------------------------------------------------
CODE_C24AD8:
	jsr	CODE_C24D31
	jsr	CODE_C24D5B
	jsr	CODE_C24D14
	jsr	CODE_C24D47
	move.b	(DATA_80AD1F+1).l, d0
	move.b	d0, $28(a5)
	move.b	(DATA_80AD1F).l, d0
	jsr	CODE_C106AD
	tst.b	d0				; CMP #$00 : BNE
	bne.s	CODE_C24B20
	; REP #$10
	move.b	#$08, d0
	move.b	d0, $01(a5)
	LDW	$32(a5), d1			; LDX $32
	lea	(W).w, a0
	move.b	#$06, d0
	move.b	d0, $01(a0,d1.w)		; STA $0001,x
	LDW	$34(a5), d1			; LDX $34
	move.b	d0, $01(a0,d1.w)		; STA $0001,x
	clr.b	$04(a5)
	clr.b	$07(a5)
	; REP #$20
	move.w	#$0530, d0
	STW	d0, $1A(a5)
	LDW	$08(a5), d0
	addi.w	#$0015, d0			; CLC : ADC #$0015
	STW	d0, $08(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C24D69
	bra.s	CODE_C24B61

CODE_C24B20:
	jsr	CODE_C24D69
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C24C7F_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jmp	CODE_C24D07

DATA_C24C7F_68k:
	dc.l	CODE_C24C85
	dc.l	CODE_C24CA6
	dc.l	CODE_C24CCD

; -- CODE_C24B2B ------------------------------------------------------------
CODE_C24B2B:
	btst	#6, $17(a5)			; BIT $17 : BVC
	beq.s	CODE_C24B45
	clr.b	$25(a5)
	move.b	$16(a5), d0
	cmpi.b	#$02, d0
	bne.s	CODE_C24B55
	; REP #$20
	LDW	$08(a5), d0
	subi.w	#$0015, d0			; SEC : SBC #$0015
	STW	d0, $08(a5)
	; SEP #$20
	bra.s	CODE_C24B55

CODE_C24B45:
	jsr	CODE_C24D31
	jsr	CODE_C24D5B
	move.b	$25(a5), d0
	andi.b	#$0C, d0
	beq.s	CODE_C24B55
	clr.b	$18(a5)
	clr.b	$19(a5)
CODE_C24B55:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq.s	CODE_C24B5E
	jmp	CODE_C24CD6

CODE_C24B5E:
	jsr	CODE_C24D69
CODE_C24B61:
	move.b	#$0C, d0
	tst.b	$1B(a5)				; BIT $1B : BPL
	bpl.s	CODE_C24B69
	move.b	#$0D, d0
CODE_C24B69:
	jmp	CODE_C24D07

; -- CODE_C24B6C ------------------------------------------------------------
CODE_C24B6C:
	jsr	CODE_C24D79
	rts

; -- CODE_C24B70 ------------------------------------------------------------
CODE_C24B70:
	move.b	$16(a5), d0
	cmpi.b	#$02, d0
	bne.s	CODE_C24B8E
	; REP #$30 (A16 X16)
	moveq	#0, d0
	move.b	$17(a5), d0
	andi.w	#$000F, d0
	move.w	d0, d2				; TAY
	LDW	$32(a5), d1			; LDX $32
	lea	(W).w, a1
	lea	(DATA_80AD0D).l, a0
	move.b	(a0,d2.w), $39(a1,d1.w)		; LDA DATA_80AD0D,y : STA $0039,x
	move.b	1(a0,d2.w), $3A(a1,d1.w)
	lea	(DATA_80AD13).l, a0
	move.b	(a0,d2.w), $37(a1,d1.w)		; LDA DATA_80AD13,y : STA $0037,x
	move.b	1(a0,d2.w), $38(a1,d1.w)
	; SEP #$20 (X16 remains; cleared by CODE_C24D07)
CODE_C24B8E:
	move.b	#$05, d0
	bra.s	CODE_C24B94

; -- CODE_C24B92 ------------------------------------------------------------
CODE_C24B92:
	move.b	#$06, d0
CODE_C24B94:
	jsr	CODE_C24D07
	jsr	CODE_C03C17
	rts

; -- CODE_C24B9C ------------------------------------------------------------
CODE_C24B9C:
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	andi.b	#$0F, d0
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(DATA_80AD17).l, a0
	move.b	(a0,d1.w), d0
	; REP #$10
	LDW	$32(a5), d1			; LDX $32
	lea	(W).w, a0
	move.b	d0, $36(a0,d1.w)		; STA $0036,x
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	$13(a5), d0
	cmpi.b	#$24, d0
	bne.s	CODE_C24BC6
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.s	CODE_C24BC6
	tst.b	$0E(a5)
	beq.s	CODE_C24BC6
	move.b	#$4D, d0
	jsr	CODE_C031DA
CODE_C24BC6:
	move.b	#$08, d0
	jmp	CODE_C24D07
