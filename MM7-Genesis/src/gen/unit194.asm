; ---------------------------------------------------------------------------
; unit194: Boss state machine & helper routines in bank $C2
; (CODE_C2831A..CODE_C28622). D = current object (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C2831A ------------------------------------------------------------
CODE_C2831A:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C28330
	move.b	#$10, d0
	move.b	d0, $03(a5)
	jsr	CODE_C30163
	move.b	#$0F, d0
	jsr	CODE_C03C3C
	move.b	#$12, d0
	move.b	d0, $32(a5)
CODE_C28330:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_C2834C
	move.b	#$16, d0
	move.b	d0, $03(a5)
	move.b	#$09, d0
	jsr	CODE_C03C3C
	move.b	#$10, d0
	move.b	d0, $32(a5)
	clr.b	$29(a5)
	move.b	#$4D, d0
	jsr	CODE_C031DA
CODE_C2834C:
	jsr	CODE_C102A9
	rts

; -- CODE_C28351 ------------------------------------------------------------
CODE_C28351:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C28365
	move.b	#$0A, d0
	move.b	d0, (W+$0000).w
	jsr	CODE_C2868D
	move.b	#$12, d0
	move.b	d0, $03(a5)
	move.b	#$03, d0
	move.b	d0, $32(a5)
CODE_C28365:
	bra	CODE_C28330

; -- CODE_C28367 ------------------------------------------------------------
CODE_C28367:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C28397
	jsr	CODE_C108C5			; returns X16 in d1.w, Z=0 if found
	bne	CODE_C28387
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)
	move.b	#$0D, d0
	move.b	d0, $000A(a0,d1.w)
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05
	move.b	d0, $0005(a0,d1.w)		; STA.w $0005,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, $0006(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0			; LDA $08
	move.b	d0, $0008(a0,d1.w)		; STA.w $0008,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, $0009(a0,d1.w)
	ror.w	#8, d0
CODE_C28387:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$29, d0
	jsr	CODE_C031DA
	move.b	#$14, d0
	move.b	d0, $03(a5)
	move.b	#$10, d0
	move.b	d0, $32(a5)
CODE_C28397:
	bra	CODE_C28330

; -- CODE_C2839A ------------------------------------------------------------
CODE_C2839A:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C283A1
	jmp	CODE_C2830B

CODE_C283A1:
	bra	CODE_C28330

; -- CODE_C283A4 ------------------------------------------------------------
CODE_C283A4:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C283B6
	move.b	#$18, d0
	move.b	d0, $03(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$10, d0
	move.b	d0, $32(a5)
CODE_C283B6:
	rts

; -- CODE_C283B7 ------------------------------------------------------------
CODE_C283B7:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C283D6
	move.b	#$1A, d0
	move.b	d0, $03(a5)
	move.b	#$40, d0
	andi.b	#$BF, $14(a5)			; TRB $14
	move.b	$19(a5), d0
	bpl	CODE_C283CB
	move.b	#$40, d0
	or.b	d0, $14(a5)			; TSB $14
CODE_C283CB:
	move.b	#$10, d0
	move.b	d0, $32(a5)
	subq.b	#1, $33(a5)			; DEC $33
	beq	CODE_C283D6
	jmp	CODE_C2825E

CODE_C283D6:
	rts

; -- CODE_C283D7 ------------------------------------------------------------
CODE_C283D7:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C283E1
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C283E1:
	rts

; -- CODE_C283E2 ------------------------------------------------------------
CODE_C283E2:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C28427
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	$3C(a5), d0			; LSR $3C
	lsr.b	#1, d0
	move.b	d0, $3C(a5)
	jsr	CODE_C30163
	move.b	#$08, d0
	jsr	CODE_C03C3C
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : SEC : LDA $05
	LDWB	(W+$0C05).w, (W+$0C06).w, d3	; SBC $0C05
	sub.w	d3, d0
	bpl	CODE_C28406
	neg.w	d0				; EOR #$FFFF : INC
CODE_C28406:
	ror.w	#8, d0				; XBA
	andi.w	#$FF00, d0
	lsr.w	#6, d0				; LSR x6
	btst	#6, $14(a5)			; BIT $13 (A16: V = bit 6 of $14) : BVS
	bne	CODE_C28418
	neg.w	d0				; EOR #$FFFF : INC
CODE_C28418:
	STW	d0, $18(a5)			; STA $18 (even)
	move.w	#$0700, d0
	STW	d0, $1A(a5)			; STA $1A (even)
	move.b	#$40, d0			; SEP #$20 : LDA #$40
	move.b	d0, $1C(a5)
	addq.b	#1, $29(a5)			; INC $29
CODE_C28427:
	rts

; -- CODE_C284D0 ------------------------------------------------------------
CODE_C284D0:
	subq.b	#1, $33(a5)			; DEC $33
	bne	CODE_C28502
	jsr	CODE_C1083B			; returns X16 in d1.w, Z=0 if found
	bne	CODE_C284FC
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)
	move.b	#$14, d0
	move.b	d0, $000A(a0,d1.w)
	clr.b	$000B(a0,d1.w)
	move.b	$39(a5), d0
	move.b	d0, $001F(a0,d1.w)
	addq.b	#1, $38(a5)			; INC $38
	move.b	$38(a5), d0
	andi.b	#$01, d0
	move.b	d0, $0014(a0,d1.w)
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05
	move.b	d0, $0005(a0,d1.w)		; STA.w $0005,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, $0006(a0,d1.w)
	ror.w	#8, d0
CODE_C284FC:
	; SEP #$20 (note: SNES does not SEP #$10 here)
	move.b	#$06, d0
	move.b	d0, $33(a5)
CODE_C28502:
	rts

; -- CODE_C28503 ------------------------------------------------------------
CODE_C28503:
	subq.b	#1, $33(a5)			; DEC $33
	bne	CODE_C28562
	moveq	#0, d1				; LDX #$00
CODE_C28509:
	LDW	(W+$1DFC).w, d0			; REP #$21 : LDA $1DFC
	lea	(DATA_80B0CE).l, a0
	move.b	1(a0,d1.w), d3			; ADC DATA_80B0CE,x (16-bit LE, C=0)
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	add.w	d3, d0
	LDWB	$05(a5), $06(a5), d3		; CMP $05 : SEP #$20
	cmp.w	d3, d0
	bhs	CODE_C28526			; BCS
	addq.b	#2, d1				; INX : INX (X8)
	move.b	$33(a5), d0
	addi.b	#$10, d0			; CLC : ADC #$10
	move.b	d0, $33(a5)
	cmpi.b	#$0A, d1			; CPX #$0A : BCS
	bhs	CODE_C28526
	bra	CODE_C28509

CODE_C28526:
	jsr	CODE_C1023D
	andi.b	#$0F, d0
	add.b	$33(a5), d0			; CLC : ADC $33
	moveq	#0, d1
	move.b	d0, d1				; TAX (X8)
	lea	(DATA_80B0D8).l, a0
	move.b	(a0,d1.w), d0
	moveq	#0, d1
	move.b	d0, d1				; TAX (X8)
	lea	(DATA_80B138).l, a0		; REP #$21 : LDA DATA_80B138,x (16-bit LE)
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	LDW	(W+$1DFC).w, d3			; ADC $1DFC (C=0 from REP #$21)
	add.w	d3, d0
	STW	d0, (W+$0000).w			; STA $0000 : SEP #$20
	jsr	CODE_C10893			; returns X16 in d1.w, Z=0 if found
	bne	CODE_C2855C
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)
	move.b	#$2C, d0
	move.b	d0, $000A(a0,d1.w)
	clr.b	$000B(a0,d1.w)
	LDW	(W+$0000).w, d0			; REP #$20 : LDA $0000
	move.b	d0, $0005(a0,d1.w)		; STA.w $0005,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, $0006(a0,d1.w)
	ror.w	#8, d0
CODE_C2855C:
	; SEP #$20 (note: SNES does not SEP #$10 here)
	move.b	#$20, d0
	move.b	d0, $33(a5)
CODE_C28562:
	rts

; -- CODE_C28563 ------------------------------------------------------------
CODE_C28563:
	subq.b	#1, $33(a5)			; DEC $33
	bne	CODE_C28591
	jsr	CODE_C1083B			; returns X16 in d1.w, Z=0 if found
	bne	CODE_C2858B
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)
	move.b	#$14, d0
	move.b	d0, $000A(a0,d1.w)
	move.b	#$04, d0
	move.b	d0, $000B(a0,d1.w)
	LDW	(W+$1E00).w, d0			; REP #$21 : LDA $1E00
	addi.w	#$00C0, d0			; ADC #$00C0 (C=0 from REP #$21)
	move.b	d0, $0008(a0,d1.w)		; STA.w $0008,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, $0009(a0,d1.w)
	ror.w	#8, d0
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	move.b	d0, $000C(a0,d1.w)		; STA.w $000C,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, $000D(a0,d1.w)
	ror.w	#8, d0
CODE_C2858B:
	; SEP #$20 (note: SNES does not SEP #$10 here)
	move.b	#$04, d0
	move.b	d0, $33(a5)
CODE_C28591:
	rts

; -- CODE_C28592 ------------------------------------------------------------
CODE_C28592:
	subq.b	#1, $3C(a5)			; DEC $3C
	bne	CODE_C285E1
	jsr	CODE_C1023D
	move.b	d0, (W+$0000).w
	jsr	CODE_C1023D
	move.b	d0, (W+$0002).w
	jsr	CODE_C1083B			; returns X16 in d1.w, Z=0 if found
	bne	CODE_C285DB
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)
	move.b	#$14, d0
	move.b	d0, $000A(a0,d1.w)
	move.b	#$06, d0
	move.b	d0, $000B(a0,d1.w)
	LDW	(W+$0000).w, d0			; REP #$20 : LDA $0000 (X preserved)
	andi.w	#$001F, d0
	move.w	#$00B0, d3			; ADC #$00B0 (uses live carry in X)
	addx.w	d3, d0
	LDW	(W+$1DFC).w, d3			; CLC : ADC $1DFC
	add.w	d3, d0
	move.b	d0, $0005(a0,d1.w)		; STA.w $0005,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, $0006(a0,d1.w)
	ror.w	#8, d0
	LDW	(W+$0002).w, d0			; LDA $0002 (X preserved from add.w)
	andi.w	#$0007, d0
	move.w	#$00B8, d3			; ADC #$00B8 (uses live carry in X)
	addx.w	d3, d0
	LDW	(W+$1E00).w, d3			; CLC : ADC $1E00
	add.w	d3, d0
	move.b	d0, $0008(a0,d1.w)		; STA.w $0008,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, $0009(a0,d1.w)
	ror.w	#8, d0
CODE_C285DB:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$10, d0
	move.b	d0, $3C(a5)
CODE_C285E1:
	rts

; -- CODE_C285E2 ------------------------------------------------------------
CODE_C285E2:
	subq.b	#1, $3C(a5)			; DEC $3C
	bne	CODE_C28622
	jsr	CODE_C1023D
	move.b	d0, (W+$0000).w
	jsr	CODE_C1083B			; returns X16 in d1.w, Z=0 if found
	bne	CODE_C2861C
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)
	move.b	#$14, d0
	move.b	d0, $000A(a0,d1.w)
	move.b	#$06, d0
	move.b	d0, $000B(a0,d1.w)
	LDW	(W+$0000).w, d0			; REP #$21 : LDA $0000
	andi.w	#$000F, d0
	LDWB	$05(a5), $06(a5), d3		; ADC $05 (C=0 from REP #$21)
	add.w	d3, d0
	subq.w	#7, d0				; SEC : SBC #$0007
	move.b	d0, $0005(a0,d1.w)		; STA.w $0005,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, $0006(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0			; CLC : LDA $08
	addi.w	#$0020, d0			; ADC #$0020
	move.b	d0, $0008(a0,d1.w)		; STA.w $0008,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, $0009(a0,d1.w)
	ror.w	#8, d0
CODE_C2861C:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$04, d0
	move.b	d0, $3C(a5)
CODE_C28622:
	rts
