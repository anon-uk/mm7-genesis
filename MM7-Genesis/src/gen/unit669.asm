; ---------------------------------------------------------------------------
; unit669: Bank $C3 object handlers (CODE_C31670..CODE_C31B20, stub list c3a).
; D = current object (a5), DB = $80. Y = other object pointer (X16) where noted.
; ---------------------------------------------------------------------------

; -- CODE_C31670: copy parameters from object Y (X16 pointer) ----------------
CODE_C31670:
	; SEP #$20 (A8), X16 at entry
	move.w	d2, d1				; TYX
	lea	(W).w, a0
	move.b	$01(a0,d1.w), d0		; LDA $0001,x
	beq	CODE_C3168F
	move.b	$02(a0,d1.w), d0
	move.b	d0, $03(a5)
	move.b	$26(a0,d1.w), d0
	move.b	d0, $26(a5)
	clr.b	$3E(a5)
	clr.b	$38(a5)
	clr.b	$29(a5)
	clr.b	$27(a5)
	clr.b	$25(a5)
	bra	CODE_C31705
CODE_C3168F:
	clr.b	$2E(a5)
	bra	CODE_C31705

CODE_C31694:				; A8 X16, x = Y = other object
	move.b	$29(a5), d0
	beq	CODE_C316B0
	subq.b	#1, d0				; DEC
	beq	CODE_C316EF
	lea	(W).w, a0
	move.b	$29(a0,d1.w), d0
	cmp.b	$26(a5), d0			; CMP / BMI (N of A-M)
	bmi	CODE_C316BB
	move.b	#$08, d0
	move.b	d0, $0F(a5)
	move.b	$3E(a5), d0
	cmpi.b	#$01, d0
	beq	CODE_C316B0
	move.b	#$0A, d0
	move.b	d0, $0F(a5)
CODE_C316B0:
	move.b	$3E(a5), d0
	bne	CODE_C316EF
	lea	(W).w, a0
	move.b	$3E(a0,d1.w), d0
	beq	CODE_C316BB
	bpl	CODE_C316BE
CODE_C316BB:
	bra	CODE_C31705
CODE_C316BE:
	lea	(W).w, a0
	addq.b	#1, $29(a5)			; INC $29
	addq.b	#1, $29(a0,d1.w)		; INC $0029,x
	move.b	d0, $3E(a5)			; STA $3E
	clr.b	$3E(a0,d1.w)			; STZ $003E,x
	subq.b	#1, d0				; DEC
	beq	CODE_C316D3
	move.b	#$04, d0
	jsr	CODE_C03C3C
	bra	CODE_C316D9
CODE_C316D3:
	move.b	#$02, d0
	jsr	CODE_C03C3C
CODE_C316D9:
	; REP #$30 (A16 X16)
	LDW	$34(a5), d1			; LDX $34
	lea	(W).w, a0
	move.w	$34(a0,d1.w), d0		; LDA $0034,x
	ror.w	#8, d0
	STWB	d0, $05(a5), $06(a5)		; STA $05 (odd)
	STW	d0, (SRAM7F+$EEFE).l		; STA $7FEEFE
	move.w	$2A(a0,d1.w), d0		; LDA $002A,x
	ror.w	#8, d0
	STW	d0, $08(a5)
	; SEP #$20 (A8 X16)
	addq.b	#1, $25(a5)			; INC $25
CODE_C316EF:
	lea	(W).w, a0
	move.b	$38(a0,d1.w), d0
	cmp.b	$38(a5), d0
	bne	CODE_C316FB
	jsr	CODE_C317E1
	bra	CODE_C31705
CODE_C316FB:
	jsr	CODE_C3191A
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	jsr	CODE_C03C72
	rts
CODE_C31705:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

CODE_C31708:
	; SEP #$20 : REP #$10 (A8 X16)
	move.w	d2, d1				; TYX
	bra	CODE_C31694

CODE_C31710:
	; SEP #$30 (A8 X8)
	move.b	#$08, d0
	move.b	d0, $03(a5)
	move.b	#$06, d0
	move.b	d0, $0F(a5)
	rts

CODE_C3171B:
	; REP #$30 (A16 X16)
	move.w	d2, d1				; TYX
	lea	(W).w, a0
	move.w	$02(a0,d1.w), d0		; LDA $0002,x (even)
	ror.w	#8, d0
	andi.w	#$00FF, d0
	; SEP #$20 (A8 X16)
	cmp.b	$03(a5), d0
	beq	CODE_C31737
	move.b	d0, $03(a5)
	move.b	d0, $25(a5)
	jsr	CODE_C318E2
	move.b	#$02, d0
	jsr	CODE_C03C3C
CODE_C31737:
	; REP #$30 (A16 X16)
	LDW	(SRAM7F+$EE00).l, d0		; LDA $7FEE00
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; CLC : ADC $05
	STWB	d0, $05(a5), $06(a5)
	LDW	(SRAM7F+$EF00).l, d0		; LDA $7FEF00
	LDW	$08(a5), d3
	add.w	d3, d0				; CLC : ADC $08
	STW	d0, $08(a5)
	LDW	$36(a5), d3
	cmp.w	d3, d0				; CMP $36 / BPL (N of A-M)
	bpl	CODE_C3177D
	move.w	d2, d1				; TYX
	lea	(W).w, a0
	move.b	$04(a0,d1.w), d0		; LDA $0003,x (odd): lo=3 hi=4
	lsl.w	#8, d0
	move.b	$03(a0,d1.w), d0
	andi.w	#$000F, d0
	beq	CODE_C31763
	subq.w	#2, d0				; DEC : DEC
	beq	CODE_C31772
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C03C72
	rts
CODE_C31763:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C03C17
	jsr	CODE_C03C17
	jsr	CODE_C03C72
	rts
CODE_C31772:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C03C17
	jsr	CODE_C03C72
	rts
CODE_C3177D:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C03C17
	jsr	CODE_C03C17
	rts

CODE_C31788:
	; REP #$10 : SEP #$20 (A8 X16)
	move.w	d2, d1				; TYX
	lea	(W).w, a0
	move.b	$02(a0,d1.w), d0
	cmp.b	$03(a5), d0
	beq	CODE_C317AE
	move.b	d0, $03(a5)
	move.b	$13(a5), d0
	move.b	d0, $39(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
	move.b	$39(a5), d0
	move.b	d0, $13(a5)
	move.b	$26(a5), d0
	addq.b	#1, d0				; INC
	sub.b	$0B(a5), d0			; SEC : SBC $0B
	add.b	d0, d0				; ASL
	add.b	d0, d0				; ASL
	move.b	d0, $39(a5)
CODE_C317AE:
	; REP #$30 (A16 X16)
	LDW	(SRAM7F+$EE00).l, d0
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; CLC : ADC $05
	STWB	d0, $05(a5), $06(a5)
	LDW	(SRAM7F+$EF00).l, d0
	LDW	$08(a5), d3
	add.w	d3, d0				; CLC : ADC $08
	STW	d0, $08(a5)
	LDW	$36(a5), d3
	cmp.w	d3, d0				; CMP $36 / BPL
	bpl	CODE_C317DC
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	$39(a5), d0
	beq	CODE_C317D3
	subq.b	#1, $39(a5)			; DEC $39
	jsr	CODE_C03C72
	rts
CODE_C317D3:
	jsr	CODE_C03C17
	jsr	CODE_C03C72
	rts
CODE_C317DC:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	clr.b	$25(a5)
	rts

; -- CODE_C3196F: spawn child object at x (A16 X16 entry) ---------------------
CODE_C3196F:
	; REP #$30 (A16 X16), x = new object pointer
	lea	(W).w, a0
	LDWB	$05(a5), $06(a5), d0
	move.b	d0, $05(a0,d1.w)		; STA $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0
	move.w	d0, d3				; STA $0008,x (even)
	ror.w	#8, d3
	move.w	d3, $08(a0,d1.w)
	; SEP #$20 (A8 X16)
	move.b	#$01, d0
	move.b	d0, $00(a0,d1.w)
	move.b	$0A(a5), d0
	move.b	d0, $0A(a0,d1.w)
	move.b	$14(a5), d0
	move.b	d0, $14(a0,d1.w)
	move.b	$15(a5), d0
	move.b	d0, $15(a0,d1.w)
	move.b	$12(a5), d0
	move.b	d0, $12(a0,d1.w)
	move.b	#$06, d0
	move.b	d0, $0F(a0,d1.w)
	move.b	#$03, d0
	move.b	d0, $31(a0,d1.w)
	move.b	#$02, d0
	move.b	d0, $01(a0,d1.w)
	move.b	#$0E, d0
	move.b	d0, $02(a0,d1.w)
	move.b	#$FF, d0
	move.b	d0, $03(a0,d1.w)
	move.b	$39(a5), d0
	addq.b	#1, d0				; INC
	move.b	d0, $39(a5)
	move.b	d0, $0B(a0,d1.w)
	clr.b	$38(a0,d1.w)
	move.b	#$02, d0
	move.b	d0, $2E(a0,d1.w)
	clr.b	$30(a0,d1.w)
	rts

; -- CODE_C31A44: RTL entry, object init / state 0 --------------------------
CODE_C31A44:
	move.b	$0B(a5), d0
	bmi	CODE_C31A85
	clr.b	$33(a5)
	move.b	#$FF, d0
	move.b	d0, $35(a5)
	clr.b	$37(a5)
	jsr	CODE_C3024A
	move.b	d0, $3C(a5)
	move.b	#$80, d0
	move.b	d0, $2E(a5)
	subq.b	#1, d0				; DEC
	move.b	d0, $3B(a5)
	move.b	#$00, d0
	jsr	CODE_C31FF6
	move.b	$0B(a5), d0
	andi.b	#$01, d0
	add.b	d0, d0				; ASL
	add.b	d0, d0				; ASL
	moveq	#0, d1				; TAX (X8)
	move.b	d0, d1
	; REP #$20 (A16)
	lea	(DATA_80AF16).l, a0
	LDW	(a0,d1.w), d0			; LDA DATA_80AF16,x
	STW	d0, (W+$1DFC).w
	STW	d0, (W+$1DFA).w
	LDW	2(a0,d1.w), d0			; LDA DATA_80AF16+$02,x
	STW	d0, (W+$1E00).w
	STW	d0, (W+$1DFE).w
	move.w	#$AF0D, d0			; LDA #DATA_80AF0D
	STWB	d0, $23(a5), $24(a5)
	; SEP #$20 (A8)
	rts
CODE_C31A85:
	move.b	$02(a5), d0
	bne	CODE_C31AA1
	jsr	CODE_C3024A
	addq.b	#1, $14(a5)			; INC $14
	addq.b	#1, $14(a5)
	clr.b	$01(a5)
	move.b	#$0C, d0
	jsr	CODE_C03C3C
	move.b	#$32, d0
	jsr	CODE_C031DA
	addq.b	#1, $02(a5)			; INC $02
CODE_C31AA1:
	; REP #$30 (A16 X16)
	LDW	$38(a5), d1			; LDX $38
	lea	(W).w, a0
	move.b	$06(a0,d1.w), d0		; LDA $0005,x (odd): lo=5 hi=6
	lsl.w	#8, d0
	move.b	$05(a0,d1.w), d0
	STWB	d0, $05(a5), $06(a5)
	move.w	$08(a0,d1.w), d0		; LDA $0008,x (even)
	ror.w	#8, d0
	STW	d0, $08(a5)
	; SEP #$20 (A8 X16)
	move.b	$02(a0,d1.w), d0
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	cmpi.b	#$0C, d0
	beq	CODE_C31ABF
	jsr	CODE_C108EF
	rts
CODE_C31ABF:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

CODE_C31AC8:
	jsr	CODE_C10301
	move.b	$25(a5), d0
	andi.b	#$02, d0
	bne	CODE_C31ADA
	; REP #$20 (A16)
	LDW	$08(a5), d3			; INC $08 (16-bit LE)
	addq.w	#1, d3
	STW	d3, $08(a5)
	; SEP #$20 (A8)
	bra	CODE_C31ADE
CODE_C31ADA:
	move.b	#$04, d0
	move.b	d0, $01(a5)
CODE_C31ADE:
	jsr	CODE_C03C9E
	rts

CODE_C31AE3:
	move.b	$3C(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	move.b	$33(a5), d0
	beq	CODE_C31B06
	move.b	$29(a5), d0
	bne	CODE_C31B00
	move.b	#$00, d0
	cmp.b	$02(a5), d0
	beq	CODE_C31B00
	; REP #$20 (A16)
	LDW	$08(a5), d0
	eori.w	#$0002, d0
	STW	d0, $08(a5)
	; SEP #$20 (A8)
CODE_C31B00:
	move.b	#$0E, d0
	move.b	d0, d3				; TRB $14
	not.b	d3
	and.b	d3, $14(a5)
	subq.b	#1, $33(a5)			; DEC $33
CODE_C31B06:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3				; JSR (DATA_C31B21,x)
	add.w	d3, d3
	lea	DATA_C31B21_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C31F4C
	jsr	CODE_C03C9E
	jsr	CODE_C3054F
	move.b	(W+$D2).w, d0
	andi.b	#$3F, d0
	bne	CODE_C31B20
	jsr	CODE_C31FA3
CODE_C31B20:
	rts

DATA_C31B21_68k:
	dc.l	CODE_C31B37
	dc.l	CODE_C31B4C
	dc.l	CODE_C31B93
	dc.l	CODE_C31BDE
	dc.l	CODE_C31C28
	dc.l	CODE_C31C84
	dc.l	CODE_C31CBB
	dc.l	CODE_C31CF6
	dc.l	CODE_C31D52
	dc.l	CODE_C31DB5
	dc.l	CODE_C31DC3
