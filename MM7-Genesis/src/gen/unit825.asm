; ---------------------------------------------------------------------------
; unit825: Bank $D8 object dispatch stubs (CODE_D89CDE..CODE_D8A2EB) and the
;          player-like object main routine CODE_D8ABB7.
; D = current object (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_D89CDE / CODE_D89CEA: dispatch on $01, then common tail ------------
CODE_D89CDE:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D89CFB_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D89CFB,x)
	jsr	CODE_C03C17
	jmp	CODE_D89AD3

CODE_D89CEA:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D89CFB_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D89CFB,x)
	jsr	CODE_C03C17
	move.b	#$FF, d0
	move.b	d0, (W+$0000).w
	jmp	CODE_D89AD8

DATA_D89CFB_68k:
	dc.l	CODE_D89CFF
	dc.l	CODE_D89D6B

; -- CODE_D89D8B (A8 X16) ----------------------------------------------------
CODE_D89D8B:
	move.b	#$06, d0
	move.b	d0, (W+$0000).w
	clr.b	$36(a5)
	clr.b	$2F(a5)
	LDW	$0C(a5), d1			; LDX $0C (X16)
	lea	(W).w, a0
	move.b	$15(a0,d1.w), d0
	addi.b	#$20, d0			; CLC : ADC #$20
	move.b	d0, $15(a5)
	move.b	$14(a0,d1.w), d0
	andi.b	#$F0, d0
	or.b	(W+$0000).w, d0
	move.b	d0, $14(a5)
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	d0, $0F(a5)
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	clr.b	$18(a5)
	clr.b	$19(a5)
	clr.b	$1C(a5)
	rts

; -- CODE_D89DB9 (A8 X16) ----------------------------------------------------
CODE_D89DB9:
	LDW	$0C(a5), d1			; LDX $0C (X16)
	move.w	#$0004, d2			; LDY #$0004
	lea	(W).w, a0
	move.b	$15(a0,d1.w), d0		; LDA $0015,x : BEQ
	beq	CODE_D89DC6
	move.w	#$000A, d2			; LDY #$000A
CODE_D89DC6:
	STW	d2, (W+$0000).w			; STY.w $0000 (16)
	move.b	$14(a0,d1.w), d0
	andi.b	#$F0, d0
	or.b	(W+$0000).w, d0			; ORA.w $0000
	move.b	d0, $14(a5)
	rts

; -- CODE_D89DD4: two-fighter push-apart / hit check (JSL) -------------------
CODE_D89DD4:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	(W+$0BDB).w, d0
	beq	CODE_D89DDC
	rts
CODE_D89DDC:
	tst.b	(W+$0C2F).w			; BIT.w $0C2F : BMI
	bmi	CODE_D89DF8
	move.b	(W+$0C2E).w, d0
	beq	CODE_D89DF8
	lea	(W+$0C00).w, a5			; PEA $0C00 : PLD
	move.w	#$10C0, d1			; LDX #$10C0 (X16)
	STW	d1, (W+$0018).w
	move.w	#$0EC0, d1			; LDX #$0EC0
	jsr	CODE_D89E65
CODE_D89DF8:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	tst.b	(W+$19EF).w			; BIT.w $19EF : BMI
	bmi	CODE_D89E16
	move.b	(W+$19EE).w, d0
	beq	CODE_D89E16
	lea	(W+$19C0).w, a5			; PEA $19C0 : PLD
	move.w	#$0EC0, d1			; LDX #$0EC0 (X16)
	STW	d1, (W+$0018).w
	move.w	#$0CC0, d1			; LDX #$0CC0
	jsr	CODE_D89E65
CODE_D89E16:
	lea	(W).w, a5			; REP #$30 : PEA $0000 : PLD
	LDW	(W+$0C08).w, d0
	LDW	(W+$19C8).w, d3
	sub.w	d3, d0				; SEC : SBC.w $19C8
	addi.w	#$0020, d0			; CLC : ADC #$0020
	cmpi.w	#$0040, d0
	bhs	CODE_D89E62			; BCS
	LDWB	(W+$0C05).w, (W+$0C06).w, d0	; LDA.w $0C05 (odd)
	LDWB	(W+$19C5).w, (W+$19C6).w, d3	; (odd)
	sub.w	d3, d0				; SEC : SBC.w $19C5
	addi.w	#$0018, d0			; CLC : ADC #$0018
	cmpi.w	#$0030, d0
	bhs	CODE_D89E62			; BCS (carry clear when falling through)
	LDWB	(W+$0C05).w, (W+$0C06).w, d0
	LDWB	(W+$19C5).w, (W+$19C6).w, d3
	add.w	d3, d0				; ADC.w $19C5 (C = 0 here)
	lsr.w	#1, d0				; LSR
	LDWB	(W+$0C05).w, (W+$0C06).w, d4
	cmp.w	d4, d0				; CMP.w $0C05 : BCS
	bhs	CODE_D89E56
	addq.w	#2, d4				; INC.w $0C05 x2
	STWB	d4, (W+$0C05).w, (W+$0C06).w
	LDWB	(W+$19C5).w, (W+$19C6).w, d3
	subq.w	#2, d3				; DEC.w $19C5 x2
	STWB	d3, (W+$19C5).w, (W+$19C6).w
	bra	CODE_D89E62
CODE_D89E56:
	subq.w	#2, d4				; DEC.w $0C05 x2 (d4 = $0C05)
	STWB	d4, (W+$0C05).w, (W+$0C06).w
	LDWB	(W+$19C5).w, (W+$19C6).w, d3
	addq.w	#2, d3				; INC.w $19C5 x2
	STWB	d3, (W+$19C5).w, (W+$19C6).w
CODE_D89E62:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_D89EDC (JSL) -------------------------------------------------------
CODE_D89EDC:
	move.b	$33(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D89EE6_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D89EE6,x)
	rts

DATA_D89EE6_68k:
	dc.l	CODE_D89EEE
	dc.l	CODE_D89F02
	dc.l	CODE_D89F40
	dc.l	CODE_D89F45

; -- CODE_D8A07D (JSL) -------------------------------------------------------
CODE_D8A07D:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8A08B_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D8A08B,x)
	move.b	$0E(a5), d0
	bne	CODE_D8A08A
	jsr	CODE_C108EF
CODE_D8A08A:
	rts

DATA_D8A08B_68k:
	dc.l	CODE_D8A0AF
	dc.l	CODE_D8A0F3
	dc.l	CODE_D8A126
	dc.l	CODE_D8A126
	dc.l	CODE_D8A126
	dc.l	CODE_D8A126
	dc.l	CODE_D8A126
	dc.l	CODE_D8A126
	dc.l	CODE_D8A126
	dc.l	CODE_D8A126
	dc.l	CODE_D8A126
	dc.l	CODE_D8A126
	dc.l	CODE_D8A126
	dc.l	CODE_D8A126
	dc.l	CODE_D8A126
	dc.l	CODE_D8A126
	dc.l	CODE_D8A126
	dc.l	CODE_D8A129

; -- CODE_D8A17A (JSL) -------------------------------------------------------
CODE_D8A17A:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8A19B_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D8A19B,x)
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcc	CODE_D8A19A
	move.b	$01(a5), d0
	cmpi.b	#$04, d0
	bne	CODE_D8A196
	subq.b	#1, (W+$0BE8).w			; DEC.w $0BE8 (A8)
CODE_D8A196:
	jsr	CODE_C108DE
CODE_D8A19A:
	rts

DATA_D8A19B_68k:
	dc.l	CODE_D8A1A1
	dc.l	CODE_D8A1B7
	dc.l	CODE_D8A1D1

; -- CODE_D8A1D2 (JSL) -------------------------------------------------------
CODE_D8A1D2:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8A1F6_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D8A1F6,x)
	jsr	CODE_C03C17
	jsr	CODE_C30163
	jsr	CODE_C3054F
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcc	CODE_D8A1F1
	jmp	CODE_C108DE			; JML
CODE_D8A1F1:
	move.b	#$7F, d0
	move.b	d0, $2E(a5)
	rts

DATA_D8A1F6_68k:
	dc.l	CODE_D8A202
	dc.l	CODE_D8A265
	dc.l	CODE_D8A2AB
	dc.l	CODE_D8A256
	dc.l	CODE_D8A2CF
	dc.l	CODE_D8A2D3

; -- CODE_D8A2EB (JSL) -------------------------------------------------------
CODE_D8A2EB:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8A2F1_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D8A2F1,x)
	rts

DATA_D8A2F1_68k:
	dc.l	CODE_D8A303
	dc.l	CODE_D8A401
	dc.l	CODE_D8A564
	dc.l	CODE_D8A7E2
	dc.l	CODE_D8A999
	dc.l	CODE_D8A947
	dc.l	CODE_D8AA61
	dc.l	CODE_D8AA80
	dc.l	CODE_D8AAB3

; -- CODE_D8ABB7: object main routine (JSL) ----------------------------------
CODE_D8ABB7:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8ACC5_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D8ACC5,x)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.w	#$B2E6, d0			; REP #$20 : LDA #DATA_80B2E6
	moveq	#0, d1
	move.b	$29(a5), d1			; LDX $29 : BEQ : BPL
	beq	CODE_D8ABD1
	bpl	CODE_D8ABCE
	move.w	#$BD15, d0			; LDA #DATA_80BD15
	bra	CODE_D8ABD1
CODE_D8ABCE:
	move.w	#$B2EF, d0			; LDA #DATA_80B2EF
CODE_D8ABD1:
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	move.b	$37(a5), d0			; SEP #$20
	bne	CODE_D8ABF4
	move.b	$34(a5), d0
	cmpi.b	#$0D, d0
	bne	CODE_D8ABF0
	LDW	$08(a5), d0			; REP #$20 : LDA $08
	LDW	(W+$1DC8).w, d3
	sub.w	d3, d0				; SEC : SBC.w $1DC8
	bmi	CODE_D8ABF4
	cmpi.w	#$0080, d0
	blo	CODE_D8ABF4			; BCC
CODE_D8ABF0:
	jsr	CODE_C10301
CODE_D8ABF4:
	move.b	$17(a5), d0
	andi.b	#$20, d0
	bne	CODE_D8AC61
	move.b	$2E(a5), d0
	move.b	d0, (W+$0028).w			; STA.w $0028
	move.b	$2F(a5), d0
	bne	CODE_D8AC09
	jsr	CODE_C3054F
CODE_D8AC09:
	jsr	CODE_C30450			; returns N/Z/C
	beq	CODE_D8AC61
	bcs	CODE_D8AC61
	bpl	CODE_D8AC42
CODE_D8AC13:
	move.b	#$F6, d0
	move.b	#$03, d2			; LDY #$03 (Y8)
	jsr	CODE_C031B7
	addq.b	#1, (W+$0BCA).w			; INC.w $0BCA
	move.b	#$01, d0
	move.b	d0, $2E(a5)
	clr.b	$35(a5)
	clr.b	$36(a5)
	clr.b	$32(a5)
	clr.b	$3A(a5)
	clr.b	$3B(a5)
	clr.b	$37(a5)
	clr.b	(W+$0BE8).w			; STZ.w
	clr.b	(W+$0BE9).w
	move.b	$0B(a5), d0
	bne	CODE_D8AC3C
	move.b	#$0E, d0
	bra	CODE_D8AC3E
CODE_D8AC3C:
	move.b	#$2A, d0
CODE_D8AC3E:
	move.b	d0, $01(a5)
	bra	CODE_D8ACA4
CODE_D8AC42:
	move.b	#$19, d0
	jsr	CODE_C031DA
	move.b	$32(a5), d0
	bne	CODE_D8AC5C
	move.b	$2E(a5), d0
	cmpi.b	#$01, d0
	blo	CODE_D8AC13			; BCC
	move.b	#$28, d0
	move.b	d0, $32(a5)
	jsr	CODE_C33060
	bra	CODE_D8AC61
CODE_D8AC5C:
	move.b	(W+$0028).w, d0
	move.b	d0, $2E(a5)
CODE_D8AC61:
	move.b	#$0E, d0
	andi.b	#$F1, $14(a5)			; TRB $14 (A = $0E)
	move.b	$32(a5), d0
	beq	CODE_D8AC72
	subq.b	#1, $32(a5)
	move.b	(W+$00D2).w, d0
	andi.b	#$01, d0
	bne	CODE_D8AC78
CODE_D8AC72:
	move.b	$33(a5), d0
	ori.b	#$20, d0
	or.b	d0, $14(a5)			; TSB $14
CODE_D8AC78:
	move.b	$35(a5), d0
	beq	CODE_D8AC9E
	btst	#6, $17(a5)			; BIT $17 : BVC (V = bit 6)
	beq	CODE_D8AC9C
	move.b	$38(a5), d0
	cmpi.b	#$02, d0
	beq	CODE_D8AC8B
	move.b	$16(a5), d0
	subq.b	#1, d0				; DEC A
	bne	CODE_D8AC9C
CODE_D8AC8B:
	jsr	CODE_D8B9CC
	move.b	$38(a5), d0
	beq	CODE_D8AC9C
	subq.b	#1, $38(a5)
	addq.b	#1, $35(a5)
	addq.b	#1, $36(a5)
	move.b	#$08, d0
	move.b	d0, $16(a5)
CODE_D8AC9C:
	subq.b	#1, $35(a5)
CODE_D8AC9E:
	move.b	$36(a5), d0
	beq	CODE_D8ACA4
	subq.b	#1, $36(a5)
CODE_D8ACA4:
	move.b	$0B(a5), d0
	beq	CODE_D8ACAC
	jsr	CODE_C30E44
CODE_D8ACAC:
	move.b	$0B(a5), d0
	beq	CODE_D8ACB4
	jsr	CODE_C3EFD2
CODE_D8ACB4:
	clr.b	$2F(a5)
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	jsr	CODE_D8B8CE
	jmp	CODE_C03C9E			; JML

DATA_D8ACC5_68k:
	dc.l	CODE_D8ACF1
	dc.l	CODE_D8ADCF
	dc.l	CODE_D8AE2E
	dc.l	CODE_D8AE9E
	dc.l	CODE_D8AF08
	dc.l	CODE_D8AF8D
	dc.l	CODE_D8AFE3
	dc.l	CODE_D8B020
	dc.l	CODE_D8B13E
	dc.l	CODE_D8B194
	dc.l	CODE_D8B3DF
	dc.l	CODE_D8B463
	dc.l	CODE_D8B489
	dc.l	CODE_D8B52F
	dc.l	CODE_D8B579
	dc.l	CODE_D8B5CE
	dc.l	CODE_D8B625
	dc.l	CODE_D8B666
	dc.l	CODE_D8B6C6
	dc.l	CODE_D8B753
	dc.l	CODE_D8B786
	dc.l	CODE_D8B842
