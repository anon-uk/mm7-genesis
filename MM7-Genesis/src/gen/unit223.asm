; ---------------------------------------------------------------------------
; unit223: Bank $D8 math (polar/Mode 7 mul) and cutscene objects
; (CODE_D88E74..CODE_D8D337). DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_D88E74: polar-to-cartesian (D = $0000, A16 X16) -------------------
CODE_D88E74:
	clr.b	(W+$03).w			; REP #$30 : LDA #$FF00 : TRB $02
	LDW	(W+$00).w, d0			; LDA $00
CODE_D88E7D:
	cmpi.w	#$0168, d0			; CMP #$0168 : BCC
	blo.s	CODE_D88E87
	subi.w	#$0168, d0			; SBC #$0168 (C=1)
	bra.s	CODE_D88E7D

CODE_D88E87:
	cmpi.w	#$010E, d0			; CMP #$010E : BCC
	blo.s	CODE_D88E96
	move.w	#$0168, d0
	LDW	(W+$00).w, d3
	sub.w	d3, d0				; SBC $00 (C=1)
	bsr.s	CODE_D88ED4
	bra.s	CODE_D88EA7

CODE_D88E96:
	cmpi.w	#$00B4, d0			; CMP #$00B4 : BCC
	blo.s	CODE_D88EAF
	subi.w	#$00B4, d0			; SBC #$00B4 (C=1)
	bsr.s	CODE_D88ED4
	neg.w	d2				; TYA : EOR #$FFFF : INC : TAY
CODE_D88EA7:
	neg.w	d1				; TXA : EOR #$FFFF : INC : TAX
	bra.s	CODE_D88EC7

CODE_D88EAF:
	cmpi.w	#$005A, d0			; CMP #$005A : BCC
	blo.s	CODE_D88EC4
	move.w	#$00B4, d0
	LDW	(W+$00).w, d3
	sub.w	d3, d0				; SBC $00 (C=1)
	bsr.s	CODE_D88ED4
	neg.w	d2				; TYA : EOR #$FFFF : INC : TAY
	bra.s	CODE_D88EC7

CODE_D88EC4:
	bsr.s	CODE_D88ED4
CODE_D88EC7:
	move.w	d1, d0				; TXA : CLC : ADC $12 : STA $16
	LDW	(W+$12).w, d3
	add.w	d3, d0
	STW	d0, (W+$16).w
	move.w	d2, d0				; TYA : CLC : ADC $10 : STA $14
	LDW	(W+$10).w, d3
	add.w	d3, d0
	STW	d0, (W+$14).w
	rts					; RTL

CODE_D88ED4:
	STW	d0, (W+$04).w			; STA $04
	move.w	d0, d1				; TAX
	bsr.s	CODE_D88EEB
	move.w	d0, -(sp)			; REP #$31 (C=0!) : PHA
	move.w	#$005A, d0			; LDA #$005B : SBC $04 with C=0 => $005A - $04
	LDW	(W+$04).w, d3
	sub.w	d3, d0
	move.w	d0, d1				; TAX
	bsr.s	CODE_D88EEB
	move.w	d0, d2				; REP #$30 : TAY
	move.w	(sp)+, d1			; PLX
	rts

CODE_D88EEB:
	lea	(DATA_80A14F).l, a0
	moveq	#0, d0
	move.b	(a0,d1.w), d0			; LDA DATA_80A14F,x : AND #$00FF
	STW	d0, (W+$00).w			; STA $00
	LDW	(W+$02).w, d0			; LDA $02
	cmpi.w	#$002D, d1			; CPX #$002D : BNE
	bne.s	CODE_D88EFB
	addq.w	#1, d0				; INC
CODE_D88EFB:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	d0, (HW_4202).l			; STA !REGISTER_Multiplicand
	move.b	(W+$00).w, d0
	jsr	HwMul				; STA !REGISTER_Multiplier
	moveq	#0, d2				; REP #$20 : LDY !REGISTER_ProductOrRemainderHi
	move.b	(HW_4216).l, d2
	move.w	d2, d3				; TYA (saved in d3 while calling HwMul)
	move.b	(W+$01).w, d2			; LDY $01
	move.b	d2, d0				; STY !REGISTER_Multiplier
	jsr	HwMul
	move.w	d3, d0
	add.w	(HW_4216).l, d0			; CLC : ADC !REGISTER_ProductOrRemainderLo
	rts					; SEP #$30 : RTS (d0.w keeps 16-bit result)

; -- CODE_D88F29: signed 16-bit * 8.8 fixed-point multiply via Mode 7 mul ---
; D = ????, DB = $80, A16 X16 on entry/exit.
CODE_D88F29:
	move	sr, -(sp)			; PHP : REP #$30
	cmpi.w	#$0100, d0			; CMP #$0100 : BNE
	bne.s	CODE_D88F36
	LDW	(W+$0000).w, d0			; LDA $0000
	move	(sp)+, ccr			; PLP
	rts					; RTL

CODE_D88F36:
	STW	d0, (W+$0002).w			; STA $0002 : SEP #$20
	move.b	(W+$0000).w, d0
	jsr	Hw211B				; STA !REGISTER_Mode7MatrixParameterA
	move.b	(W+$0001).w, d0
	jsr	Hw211B				; STA !REGISTER_Mode7MatrixParameterA
	clr.b	(W+$0005).w			; STZ $0005
	move.b	(W+$0002).w, d0			; LDA $0002 : BMI
	bmi.s	CODE_D88F5A
	jsr	Hw211C				; STA !REGISTER_Mode7MatrixParameterB (x2)
	move.b	(HW_2134+2).l, d0		; LDA !REGISTER_PPUMultiplicationProductMid
	bra.s	CODE_D88F77

CODE_D88F5A:
	andi.b	#$7F, d0
	jsr	Hw211C				; STA !REGISTER_Mode7MatrixParameterB (x2)
	move.b	(HW_2134+2).l, d0		; LDA !REGISTER_PPUMultiplicationProductMid
	move.b	d0, (W+$0006).w
	move.b	#$7F, d0
	jsr	Hw211C				; STA !REGISTER_Mode7MatrixParameterB (x2)
	move.b	(W+$0006).w, d0
	addq.b	#1, d0				; SEC : ADC !REGISTER_PPUMultiplicationProductMid
	add.b	(HW_2134+2).l, d0
CODE_D88F77:
	bpl.s	CODE_D88F7C			; BPL (N from d0.b)
	subq.b	#1, (W+$0005).w			; DEC $0005
CODE_D88F7C:
	move.b	d0, (W+$0004).w			; STA $0004
	move.b	(W+$0000).w, d0
	jsr	Hw211B				; STA !REGISTER_Mode7MatrixParameterA
	move.b	(W+$0001).w, d0
	jsr	Hw211B				; STA !REGISTER_Mode7MatrixParameterA
	move.b	(W+$0003).w, d0
	jsr	Hw211C				; STA !REGISTER_Mode7MatrixParameterB (x2)
	move.w	(HW_2134+2).l, d0		; REP #$21 : LDA !REGISTER_PPUMultiplicationProductLo
	LDW	(W+$0004).w, d3			; ADC $0004 (C=0)
	add.w	d3, d0
	move	(sp)+, ccr			; PLP
	rts					; RTL

CODE_D8D1EE:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8D1F4_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts					; RTL

DATA_D8D1F4_68k:
	dc.l	CODE_D8D1FC
	dc.l	CODE_D8D2C2
	dc.l	CODE_D8D3A3
	dc.l	CODE_D8D454

CODE_D8D1FC:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8D206_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03CC4
	rts

DATA_D8D206_68k:
	dc.l	CODE_D8D210
	dc.l	CODE_D8D23D
	dc.l	CODE_D8D253
	dc.l	CODE_D8D28E
	dc.l	CODE_D8D2A2

CODE_D8D210:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$85, d0
	move.b	d0, $12(a5)
	move.b	#$23, d0
	move.b	d0, $14(a5)
	move.b	#$02, d0
	move.b	d0, $0F(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	move.w	#$0080, d0			; REP #$20 : LDA #$0080 : STA $05
	STWB	d0, $05(a5), $06(a5)
	move.w	#$FF80, d0			; LDA #$FF80 : STA $08 : SEP #$20
	STWB	d0, $08(a5), $09(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	bsr	CODE_D8D2A3
CODE_D8D23D:
	move.b	(W+$0BE8).w, d0
	beq.s	CODE_D8D252
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$18(a5)				; REP #$20 : STZ $18
	clr.b	$19(a5)
	clr.b	$1A(a5)				; STZ $1A : SEP #$20
	clr.b	$1B(a5)
	move.b	#$30, d0
	move.b	d0, $1C(a5)
CODE_D8D252:
	rts

CODE_D8D253:
	jsr	CODE_C102A9
	LDWB	$1A(a5), $1B(a5), d0		; REP #$20 : LDA $1A
	cmpi.w	#$FC00, d0			; CMP #$FC00 : BPL
	bpl.s	CODE_D8D265
	move.w	#$FC00, d0
	STWB	d0, $1A(a5), $1B(a5)
CODE_D8D265:
	LDWB	$08(a5), $09(a5), d0		; CLC : LDA $08
	tst.w	d0				; BMI (with SNES C=0)
	bmi.s	CODE_D8D253_cc
	cmpi.w	#$0074, d0			; CMP #$0074 : BCC
	blo.s	CODE_D8D253_cc
	move.w	#$0074, d0
	STWB	d0, $08(a5), $09(a5)
	ori	#$11, ccr			; SNES C=1
	bra.s	CODE_D8D274
CODE_D8D253_cc:
	andi	#$EE, ccr			; SNES C=0
CODE_D8D274:
	bcc.s	CODE_D8D28B			; SEP #$20 : BCC
	move.b	#$06, d0
	move.b	d0, $02(a5)
	move.b	#$60, d0
	move.b	d0, $32(a5)
	move.b	#$31, d0
	jsr	CODE_C03205
	move.b	#$38, d0
	move.b	d0, (W+$0BE9).w
CODE_D8D28B:
	bra.s	CODE_D8D2A3

CODE_D8D28E:
	jsr	CODE_C03C17
	bsr.s	CODE_D8D2A3
	subq.b	#1, $32(a5)
	bne.s	CODE_D8D2A2
	move.b	#$08, d0
	move.b	d0, $02(a5)
	move.b	#$02, d0
	ori.b	#$02, (W+$0BE8).w		; TSB $0BE8
CODE_D8D2A2:
	rts

CODE_D8D2A3:
	move.b	$17(a5), d0
	andi.b	#$7F, d0
	moveq	#0, d1
	move.b	d0, d1				; TAX
	LDWB	$05(a5), $06(a5), d0		; REP #$21 : LDA $05
	lea	(DATA_80C026).l, a0
	move.b	1(a0,d1.w), d3			; ADC DATA_80C026,x (C=0)
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	add.w	d3, d0
	STW	d0, (W+$00B2).w			; STA $00B2
	LDWB	$08(a5), $09(a5), d0		; LDA $08
	move.b	3(a0,d1.w), d3			; CLC : ADC DATA_80C026+2,x
	lsl.w	#8, d3
	move.b	2(a0,d1.w), d3
	add.w	d3, d0
	neg.w	d0				; EOR #$FFFF : INC
	STW	d0, (W+$00B4).w			; STA $00B4 : SEP #$20
	rts

CODE_D8D2C2:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8D2D0_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

DATA_D8D2D0_68k:
	dc.l	CODE_D8D2DC
	dc.l	CODE_D8D2FF
	dc.l	CODE_D8D326
	dc.l	CODE_D8D338
	dc.l	CODE_D8D34E
	dc.l	CODE_D8D373

CODE_D8D2DC:
	jsr	CODE_D8D381
	move.w	#$FE80, d0			; REP #$21 : LDA #$FE80 : STA $18
	STWB	d0, $18(a5), $19(a5)
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0	; LDA $1DC5 (odd) : ADC #$0160
	addi.w	#$0160, d0
	STWB	d0, $05(a5), $06(a5)
	LDW	(W+$1DC8).w, d0			; LDA $1DC8 : CLC : ADC #$00C9
	addi.w	#$00C9, d0
	STWB	d0, $08(a5), $09(a5)		; SEP #$20
	move.b	#$09, d0
	jsr	CODE_C03C3C
CODE_D8D2FF:
	jsr	CODE_C10257
	jsr	CODE_C03C17
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0	; REP #$21 : LDA $1DC5 : ADC #$00C0
	addi.w	#$00C0, d0
	LDWB	$05(a5), $06(a5), d3		; CMP $05 : SEP #$20 : BCC
	cmp.w	d3, d0
	blo.s	CODE_D8D325
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$0F(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$30, d0
	move.b	d0, $32(a5)
CODE_D8D325:
	rts

CODE_D8D326:
	subq.b	#1, $32(a5)
	bne.s	CODE_D8D337
	move.b	#$06, d0
	move.b	d0, $02(a5)
	move.b	#$01, d0
	ori.b	#$01, (W+$0BE8).w		; TSB $0BE8
	move.b	#$30, d0
	move.b	d0, $32(a5)
CODE_D8D337:
	rts
