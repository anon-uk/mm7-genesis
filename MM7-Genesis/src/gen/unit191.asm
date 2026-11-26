; ---------------------------------------------------------------------------
; unit191: Boss state machine routines in bank $C2 (CODE_C27C05..CODE_C27E86).
; D = current object (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C27C05 ------------------------------------------------------------
CODE_C27C05:
	jsr	CODE_C302EB
	bcs	CODE_C27C17
	move.b	#$0C, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C27C17:
	rts

; -- CODE_C27C18 ------------------------------------------------------------
CODE_C27C18:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C27C1D_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C27C1D_68k:
	dc.l	CODE_C27C2F
	dc.l	CODE_C27C4C
	dc.l	CODE_C27C7A
	dc.l	CODE_C27C9F
	dc.l	CODE_C27CB5
	dc.l	CODE_C27CED
	dc.l	CODE_C27D00
	dc.l	CODE_C27D15
	dc.l	CODE_C27D1E

; -- CODE_C27C2F ------------------------------------------------------------
CODE_C27C2F:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	clr.b	$39(a5)
CODE_C27C35:
	moveq	#0, d1
	move.b	$39(a5), d1			; LDX $39
	lea	(DATA_80B0CA).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $32(a5)
	move.b	#$06, d0
	move.b	d0, $33(a5)
	move.b	#$01, d0
	move.b	d0, $3C(a5)
	move.b	#$40, d0
	moveq	#1, d1				; LDX #$01
	jsr	CODE_C02655
CODE_C27C4C:
	jsr	CODE_C284D0
	jsr	CODE_C28592
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C27C79
	addq.b	#1, $39(a5)			; INC $39
	move.b	$39(a5), d0
	cmpi.b	#$04, d0
	bmi	CODE_C27C35
	subq.b	#1, $39(a5)			; DEC $39
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$0C, d0
	jsr	CODE_C03C3C
	move.w	#$0900, d0			; REP #$20 : LDA #$0900
	STW	d0, $1A(a5)			; STA $1A (even)
	clr.w	$18(a5)				; STZ $18
	move.b	#$40, d0			; SEP #$20 : LDA #$40
	move.b	d0, $1C(a5)
CODE_C27C79:
	rts

; -- CODE_C27C7A ------------------------------------------------------------
CODE_C27C7A:
	jsr	CODE_C284D0
	jsr	CODE_C28592
	LDW	(W+$1DFE).w, d0			; REP #$20 : LDA $1DFE (X preserved)
	move.w	#$00B0, d3			; ADC #$00B0 (uses live carry in X)
	addx.w	d3, d0
	LDW	$08(a5), d3			; CMP $08 : SEP #$20
	cmp.w	d3, d0
	blo	CODE_C27C9A			; BCC
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	d0, $29(a5)
	move.b	d0, $3C(a5)
	move.b	#$10, d0
	move.b	d0, $32(a5)
CODE_C27C9A:
	jsr	CODE_C102A9
	rts

; -- CODE_C27C9F ------------------------------------------------------------
CODE_C27C9F:
	move.b	$1B(a5), d0
	bmi	CODE_C27CA6
	jsr	CODE_C285E2
CODE_C27CA6:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C27CB0
	move.b	#$08, d0
	move.b	d0, $03(a5)
	clr.b	$25(a5)
CODE_C27CB0:
	jsr	CODE_C102A9
	rts

; -- CODE_C27CB5 ------------------------------------------------------------
CODE_C27CB5:
	move.b	$1B(a5), d0
	bmi	CODE_C27CBC
	jsr	CODE_C285E2
CODE_C27CBC:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_C27CE0
	move.b	#$0A, d0
	move.b	d0, $03(a5)
	move.b	#$04, d0
	jsr	CODE_C03C3C
	clr.b	$29(a5)
	move.b	#$31, d0
	jsr	CODE_C031DA
	move.b	#$50, d0
	move.b	d0, $32(a5)
	move.b	#$40, d0
	moveq	#2, d1				; LDX #$02
	jsr	CODE_C02655
CODE_C27CE0:
	jsr	CODE_C102A9
	jsr	CODE_C10301
	jsr	CODE_C302C0
	rts

; -- CODE_C27CED ------------------------------------------------------------
CODE_C27CED:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C27CFF
	move.b	#$0C, d0
	move.b	d0, $03(a5)
	move.b	#$05, d0
	jsr	CODE_C03C3C
	move.b	#$10, d0
	move.b	d0, $32(a5)
CODE_C27CFF:
	rts

; -- CODE_C27D00 ------------------------------------------------------------
CODE_C27D00:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C27D14
	move.b	#$0E, d0
	move.b	d0, $03(a5)
	move.b	#$0C, d0
	move.b	d0, (W+$0000).w
	jsr	CODE_C2868D
	move.b	#$20, d0
	move.b	d0, $32(a5)
CODE_C27D14:
	rts

; -- CODE_C27D15 ------------------------------------------------------------
CODE_C27D15:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C27D1D
	move.b	#$10, d0
	move.b	d0, $03(a5)
CODE_C27D1D:
	rts

; -- CODE_C27D1E ------------------------------------------------------------
CODE_C27D1E:
	jsr	CODE_C302D0
	bcc	CODE_C27D2A
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C27D2A:
	rts

; -- CODE_C27D2B ------------------------------------------------------------
CODE_C27D2B:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C27D35_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10301
	rts

DATA_C27D35_68k:
	dc.l	CODE_C27D45
	dc.l	CODE_C27D53
	dc.l	CODE_C27D73
	dc.l	CODE_C27D91
	dc.l	CODE_C27DAC
	dc.l	CODE_C27DD5
	dc.l	CODE_C27DEF
	dc.l	CODE_C27E07

; -- CODE_C27D45 ------------------------------------------------------------
CODE_C27D45:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	move.b	#$20, d0
	move.b	d0, $32(a5)
CODE_C27D53:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C27D72
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	move.w	#$0700, d0			; REP #$20 : LDA #$0700
	STW	d0, $1A(a5)			; STA $1A (even)
	clr.w	$18(a5)				; STZ $18
	move.b	#$40, d0			; SEP #$20 : LDA #$40
	move.b	d0, $1C(a5)
	addq.b	#1, $29(a5)			; INC $29
CODE_C27D72:
	rts

; -- CODE_C27D73 ------------------------------------------------------------
CODE_C27D73:
	LDW	$1A(a5), d0			; REP #$20 : LDA $1A
	cmpi.w	#$0400, d0			; CMP #$0400 : SEP #$20 : BCS
	bhs	CODE_C27D8C
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
	move.b	#$20, d0
	move.b	d0, $32(a5)
CODE_C27D8C:
	jsr	CODE_C102A9
	rts

; -- CODE_C27D91 ------------------------------------------------------------
CODE_C27D91:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C27D9F
	move.b	#$08, d0
	move.b	d0, $03(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
CODE_C27D9F:
	move.b	$1B(a5), d0
	bpl	CODE_C27DA7
	move.b	#$60, d0
	move.b	d0, $1C(a5)
CODE_C27DA7:
	jsr	CODE_C102A9
	rts

; -- CODE_C27DAC ------------------------------------------------------------
CODE_C27DAC:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_C27DD0
	move.b	#$0A, d0
	move.b	d0, $03(a5)
	move.b	#$04, d0
	jsr	CODE_C03C3C
	move.b	#$20, d0
	move.b	d0, $32(a5)
	moveq	#4, d1				; LDX #$04
	jsr	CODE_C02655
	move.b	#$30, d0
	move.b	d0, $33(a5)
	move.b	#$31, d0
	jsr	CODE_C031DA
CODE_C27DD0:
	jsr	CODE_C102A9
	rts

; -- CODE_C27DD5 ------------------------------------------------------------
CODE_C27DD5:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C27DE7
	move.b	#$0C, d0
	move.b	d0, $03(a5)
	move.b	#$20, d0
	move.b	d0, $32(a5)
	moveq	#2, d1				; LDX #$02
	jsr	CODE_C02655
CODE_C27DE7:
	jsr	CODE_C30A4A
	jsr	CODE_C28503
	rts

; -- CODE_C27DEF ------------------------------------------------------------
CODE_C27DEF:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C27E03
	move.b	#$0E, d0
	move.b	d0, $03(a5)
	move.b	#$80, d0
	move.b	d0, $32(a5)
	move.b	#$40, d0
	moveq	#1, d1				; LDX #$01
	jsr	CODE_C02655
CODE_C27E03:
	jsr	CODE_C28503
	rts

; -- CODE_C27E07 ------------------------------------------------------------
CODE_C27E07:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C27E11
	move.b	#$06, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C27E11:
	jsr	CODE_C28503
	rts

; -- CODE_C27E15 ------------------------------------------------------------
CODE_C27E15:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C27E1A_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C27E1A_68k:
	dc.l	CODE_C27E20
	dc.l	CODE_C27E32
	dc.l	CODE_C27E45

; -- CODE_C27E20 ------------------------------------------------------------
CODE_C27E20:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$20, d0
	move.b	d0, $32(a5)
	move.b	#$01, d0
	move.b	d0, $35(a5)
CODE_C27E32:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C27E44
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$06, d0
	jsr	CODE_C03C3C
	move.b	#$20, d0
	move.b	d0, $32(a5)
CODE_C27E44:
	rts

; -- CODE_C27E45 ------------------------------------------------------------
CODE_C27E45:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C27E86
	move.b	#$08, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	d0, $3A(a5)
	jsr	CODE_C1083B			; returns X16 in d1.w, Z=0 if found
	bne	CODE_C27E84
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)
	move.b	#$14, d0
	move.b	d0, $000A(a0,d1.w)
	move.b	#$02, d0
	move.b	d0, $000B(a0,d1.w)
	move.w	#$002C, d0			; BIT $14 : REP #$21 : LDA #$002C
	btst	#6, $14(a5)			; BVS
	bne	CODE_C27E72
	move.w	#$FFD4, d0
CODE_C27E72:
	LDWB	$05(a5), $06(a5), d3		; ADC $05 (C=0 from REP #$21)
	add.w	d3, d0
	move.b	d0, $0005(a0,d1.w)		; STA.w $0005,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, $0006(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0			; SEC : LDA $08
	subq.w	#8, d0				; SBC #$0008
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
CODE_C27E84:
	; SEP #$20 (note: SNES does not SEP #$10 here, leaving X16)
CODE_C27E86:
	rts
