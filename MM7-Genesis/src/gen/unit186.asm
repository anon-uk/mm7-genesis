; ---------------------------------------------------------------------------
; unit186: Object routines in bank $C2 (CODE_C241DD..CODE_C24510).
; D = current object (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C241DD ------------------------------------------------------------
; Entry: A8 X8/16, DB = $80, D = object (a5). Exit: A8 X8.
CODE_C241DD:
	jsr	CODE_C1083B			; REP #$10 : JSL CODE_C1083B (returns X16 in d1.w, Z=0 if found)
	bne	CODE_C2421B
	lea	(W).w, a0
	clr.b	$0001(a0,d1.w)			; STZ.w $0001,x
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x
	move.b	#$02, d0
	move.b	d0, $000B(a0,d1.w)		; STA.w $000B,x
	move.b	#$0B, d0
	move.b	d0, $000A(a0,d1.w)		; STA.w $000A,x
	move.w	#$0010, d2			; REP #$20 : LDY #$0010
	LDWB	$0B(a5), $0C(a5), d0		; LDA $0B (16-bit LE)
	andi.w	#$0001, d0
	beq	CODE_C24207
	addq.b	#1, $000B(a0,d1.w)		; INC.w $000B,x (NOTE: in A16 mode this is 16-bit INC!)
	bne	CODE_C241DD_nohi
	addq.b	#1, $000C(a0,d1.w)
CODE_C241DD_nohi:
	move.w	#$FFF0, d2			; LDY #$FFF0
CODE_C24207:
	move.w	d2, d0				; TYA
	LDWB	$05(a5), $06(a5), d3		; CLC : ADC $05
	add.w	d3, d0
	lea	(W).w, a0
	move.b	d0, $0005(a0,d1.w)		; STA.w $0005,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, $0006(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0			; LDA $08 (even offset in object)
	; CLC : ADC #$0000 (no-op on value)
	move.b	d0, $0008(a0,d1.w)		; STA.w $0008,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, $0009(a0,d1.w)
	ror.w	#8, d0
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	move.b	d0, $0002(a0,d1.w)		; STA.w $0002,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, $0003(a0,d1.w)
	ror.w	#8, d0
CODE_C2421B:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C2421E ------------------------------------------------------------
; Entry: A8 X8, DB = $80, D = object (a5). Exit: A8 X8.
CODE_C2421E:
	jsr	CODE_C10889			; REP #$10 : JSL CODE_C10889
	bne	CODE_C2425E
	lea	(W).w, a0
	clr.b	$0001(a0,d1.w)			; STZ.w $0001,x
	addq.b	#1, $38(a5)			; INC $38
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x
	move.b	$0A(a5), d0
	move.b	d0, $000A(a0,d1.w)
	move.b	$0B(a5), d0
	andi.b	#$04, d0
	ori.b	#$80, d0
	move.b	d0, $000B(a0,d1.w)
	move.w	#$FFCC, d0			; REP #$20 : LDA #$FFCC
	btst	#6, $14(a5)			; BIT.b $13 (A16: V = bit 14 = bit 6 of $14)
	beq	CODE_C2424B			; BVC
	addq.b	#1, $000B(a0,d1.w)		; INC.w $000B,x (16-bit LE in A16)
	bne	CODE_C2421E_nohi
	addq.b	#1, $000C(a0,d1.w)
CODE_C2421E_nohi:
	move.w	#$0034, d0			; LDA #$0034
CODE_C2424B:
	LDWB	$05(a5), $06(a5), d3		; CLC : ADC $05
	add.w	d3, d0
	lea	(W).w, a0
	move.b	d0, $0005(a0,d1.w)		; STA.w $0005,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, $0006(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0			; LDA $08
	addi.w	#$FFFA, d0			; CLC : ADC #$FFFA
	move.b	d0, $0008(a0,d1.w)		; STA.w $0008,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, $0009(a0,d1.w)
	ror.w	#8, d0
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	move.b	d0, $0034(a0,d1.w)		; STA.w $0034,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, $0035(a0,d1.w)
	ror.w	#8, d0
CODE_C2425E:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C242BB ------------------------------------------------------------
CODE_C242BB:
	bsr.w	CODE_C2447F
	addq.b	#1, $14(a5)			; INC $14
	addq.b	#1, $14(a5)			; INC $14
	move.b	$14(a5), d0
	move.b	d0, $32(a5)
	move.b	#$01, d0
	move.b	d0, $2E(a5)
	move.b	#$00, d0
	move.b	d0, $30(a5)
	move.b	#$02, d0
	move.b	d0, $31(a5)
	move.b	#$01, d0
	move.b	d0, $29(a5)
	clr.b	$33(a5)
	clr.b	$3B(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
	move.w	#$ACA5, d0			; REP #$20 : LDA #DATA_80ACA5
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	rts					; SEP #$20 : RTS

; -- CODE_C242EA ------------------------------------------------------------
CODE_C242EA:
	move.b	$17(a5), d0
	bpl	CODE_C2430F
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne	CODE_C2430F
	move.b	#$04, d0
	move.b	d0, $01(a5)
	jsr	CODE_C03C3C
	clr.w	$18(a5)				; REP #$20 : STZ $18
	clr.w	$1A(a5)				; STZ $1A
	move.w	#$0040, d0			; LDA #$0040
	STW	d0, $1C(a5)			; STA $1C (even)
	LDW	$08(a5), d0			; LDA $08
	STWB	d0, $39(a5), $3A(a5)		; STA $39 (odd)
	rts					; SEP #$20 : RTS

; -- CODE_C2430F ------------------------------------------------------------
CODE_C2430F:
	jsr	CODE_C03C17
	rts

; -- CODE_C24314 ------------------------------------------------------------
CODE_C24314:
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02
	beq	CODE_C24338
	move.b	#$06, d0
	move.b	d0, $01(a5)
	clr.w	$18(a5)				; REP #$20 : STZ $18
	clr.w	$1A(a5)				; STZ $1A
	clr.w	$1C(a5)				; STZ $1C
	LDWB	$39(a5), $3A(a5), d0		; LDA $39
	LDW	$08(a5), d3			; SEC : SBC $08
	sub.w	d3, d0
	cmpi.w	#$FFA0, d0			; CMP #$FFA0 : BCS
	bhs	CODE_C24335
	cmpi.w	#$0060, d0			; CMP #$0060 : BCS
	bhs	CODE_C24381
CODE_C24335:
	rts					; SEP #$20 : RTS

; -- CODE_C24338 ------------------------------------------------------------
CODE_C24338:
	jsr	CODE_C102A9
	rts

; -- CODE_C2433D ------------------------------------------------------------
CODE_C2433D:
	LDW	$34(a5), d1			; REP #$10 : LDX $34 (even)
	beq	CODE_C24384
	lea	(W).w, a0
	move.b	$0013(a0,d1.w), d0		; LDA.w $0013,x
	cmpi.b	#$10, d0
	bne	CODE_C24378
	move.b	#$08, d0
	move.b	d0, $01(a5)
	move.b	$0B(a5), d0
	andi.b	#$04, d0
	bne	CODE_C24361
	move.b	#$01, d0
	move.b	d0, $29(a5)
	bsr.w	CODE_C241DD
	move.b	#$36, d0
	jsr	CODE_C031DA
CODE_C24361:
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	clr.w	$1A(a5)				; REP #$30 : STZ $1A
	move.w	#$FF80, d2			; LDY #$FF80
	LDWB	$0B(a5), $0C(a5), d0		; LDA $0B (16-bit LE)
	andi.w	#$0001, d0
	beq	CODE_C24376
	move.w	#$0080, d2			; LDY #$0080
CODE_C24376:
	STWB	d2, $1D(a5), $1E(a5)		; STY $1D (odd)
CODE_C24378:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C2437B ------------------------------------------------------------
CODE_C2437B:
	move.b	$25(a5), d0
	move.b	d0, d3
	andi.b	#$0C, d3			; BIT #$0C (preserves A)
	beq	CODE_C24392
CODE_C24381:
	jsr	CODE_C24431
CODE_C24384:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	addq.l	#4, sp				; PLA : PLA (drop 1 return address)
	bsr.w	CODE_C24473
	addq.b	#1, $33(a5)			; INC $33
	jsr	CODE_C108EF
	rts

; -- CODE_C24392 ------------------------------------------------------------
CODE_C24392:
	btst	#1, d0				; BIT #$02 (A still holds $25)
	beq	CODE_C243A8
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	move.b	$29(a5), d0
	beq	CODE_C243AC
	move.b	#$36, d0
	jsr	CODE_C031DA
	clr.b	$29(a5)
	bra	CODE_C243AC

CODE_C243A8:
	move.b	#$01, d0
	move.b	d0, $29(a5)
CODE_C243AC:
	LDWB	$1D(a5), $1E(a5), d0		; REP #$20 : LDA $1D
	LDW	$18(a5), d3			; CLC : ADC $18
	add.w	d3, d0
	bmi	CODE_C243BF
	cmpi.w	#$0400, d0
	blo	CODE_C243C7
	move.w	#$0400, d0
	bra	CODE_C243C7

CODE_C243BF:
	cmpi.w	#$FC00, d0
	bhs	CODE_C243C7
	move.w	#$FC00, d0
CODE_C243C7:
	STW	d0, $18(a5)			; STA $18 (even)
	jsr	CODE_C102A9
	LDW	$1A(a5), d0			; LDA $1A (16-bit LE)
	bpl	CODE_C243DB
	cmpi.w	#$FA00, d0
	bhs	CODE_C243DB
	move.w	#$FA00, d0
	STW	d0, $1A(a5)
CODE_C243DB:
	rts					; SEP #$20 : RTS

; -- CODE_C24473 ------------------------------------------------------------
CODE_C24473:
	LDW	$34(a5), d1			; REP #$10 : LDX $34 (even)
	beq	CODE_C2447C
	lea	(W).w, a0
	subq.b	#1, $0038(a0,d1.w)		; DEC.w $0038,x
CODE_C2447C:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

; -- CODE_C2447F ------------------------------------------------------------
CODE_C2447F:
	jsr	CODE_C3024A
	move.b	$14(a5), d0
	move.b	d0, $32(a5)
	clr.b	$33(a5)
	clr.b	$38(a5)
	clr.b	$3B(a5)
	rts

; -- CODE_C244B2 ------------------------------------------------------------
CODE_C244B2:
	move.b	$33(a5), d0
	or.b	$14(a5), d0
	move.b	d0, $14(a5)
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C244BD_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C244BD_68k:
	dc.l	CODE_C244C5
	dc.l	CODE_C24510
	dc.l	CODE_C24653
	dc.l	CODE_C2467B

; -- CODE_C244C5 ------------------------------------------------------------
CODE_C244C5:
	jsr	CODE_C3024A
	move.b	d0, $33(a5)
	jsr	CODE_C30163
	clr.b	$35(a5)
	move.b	$0B(a5), d0
	bmi	CODE_C244FA
	move.w	#$ACC0, d0			; REP #$20 : LDA #DATA_80ACC0
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	move.w	#$0040, d0
	STWB	d0, $1D(a5), $1E(a5)		; STA $1D (odd)
	move.b	#$00, d0			; SEP #$20 : LDA #$00
	jsr	CODE_C03C3C
	move.b	$0B(a5), d0
	move.b	d0, $34(a5)
	clr.b	$3E(a5)
	clr.b	$3F(a5)
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$08, d0
	move.b	d0, $02(a5)
	rts

; -- CODE_C244FA ------------------------------------------------------------
CODE_C244FA:
	move.w	#$ACC9, d0			; REP #$20 : LDA #DATA_80ACC9
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	move.b	#$05, d0			; SEP #$20 : LDA #$05
	jsr	CODE_C03C3C
	move.b	#$06, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	rts

; -- CODE_C24510 ------------------------------------------------------------
CODE_C24510:
	jsr	CODE_C3054F
	jsr	CODE_C30450
	jsr	CODE_C15DB5
	bvc	CODE_C24510_nov			; BVS CODE_C24541
	jmp	CODE_C24541
CODE_C24510_nov:
	bne	CODE_C24510_nz			; BEQ CODE_C24532
	jmp	CODE_C24532
CODE_C24510_nz:
	bmi	CODE_C24510_neg			; BPL CODE_C2452C
	jmp	CODE_C2452C
CODE_C24510_neg:
	move.b	#$04, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	clr.b	$03(a5)
	jmp	CODE_C24537
