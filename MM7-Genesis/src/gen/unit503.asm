; ---------------------------------------------------------------------------
; unit503: Bank $C2 enemy routine (CODE_C21DC8..CODE_C21F70).
; D = current object (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C21DC8:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C21DCD_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C21DCD_68k:
	dc.l	CODE_C21DD7
	dc.l	CODE_C21E57
	dc.l	CODE_C21F28
	dc.l	CODE_C21F71
	dc.l	CODE_C220DC

CODE_C21DD7:
	jsr	CODE_C3024A
	move.b	d0, $33(a5)
	move.b	#$03, d0
	move.b	d0, $34(a5)
	clr.b	$35(a5)
	clr.b	$25(a5)
	; REP #$20
	move.w	#$A994, d0			; LDA #DATA_80A994
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	clr.w	$18(a5)				; STZ $18 (even)
	clr.w	$1A(a5)				; STZ $1A (even)
	; SEP #$20
	move.b	$0B(a5), d0
	andi.b	#$0F, d0
	lsl.b	#1, d0
	moveq	#0, d1
	move.b	d0, d1				; TAX
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C21DFB_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C21DFB_68k:
	dc.l	CODE_C21E05
	dc.l	CODE_C21E13
	dc.l	CODE_C21E13
	dc.l	CODE_C21E13
	dc.l	CODE_C21E52

CODE_C21E05:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	jsr	CODE_C30163
	move.b	#$04, d0
	jsr	CODE_C22112
	rts

CODE_C21E13:
	; REP #$30 (A16 X16)
	LDW	$2C(a5), d1			; LDX $2C (even)
	lea	(W).w, a0
	move.b	$06(a0,d1.w), d0		; LDA $0005,x
	lsl.w	#8, d0
	move.b	$05(a0,d1.w), d0
	STWB	d0, $05(a5), $06(a5)		; STA $05 (odd)
	move.b	$09(a0,d1.w), d0		; LDA $0008,x
	lsl.w	#8, d0
	move.b	$08(a0,d1.w), d0
	STW	d0, $08(a5)			; STA $08 (even)
	move.w	#$A99D, d0			; LDA #DATA_80A99D
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	$0B(a5), d0
	bmi	CODE_C21E32
	ori.b	#$40, $14(a5)
	move.b	$14(a5), d0
CODE_C21E32:
	jsr	CODE_C221C2
	move.b	#$04, d0
	move.b	d0, $31(a5)
	jsr	CODE_C1023D			; returns RNG in d0.b, X = carry
	andi.b	#$1F, d0			; preserves X
	move.b	#$A0, d3
	addx.b	d3, d0				; ADC #$A0 (no preceding CLC)
	move.b	d0, $36(a5)
	move.b	#$06, d0
	jsr	CODE_C03C3C
	move.b	#$06, d0
	move.b	d0, $01(a5)
	jsr	CODE_C03C9E
	rts

CODE_C21E52:
	move.b	#$08, d0
	move.b	d0, $01(a5)
	rts

CODE_C21E57:
	jsr	CODE_C100F0
	bcc	CODE_C21E62
	jsr	CODE_C108DE
	rts

CODE_C21E62:
	move.b	$33(a5), d0
	or.b	$14(a5), d0
	move.b	d0, $14(a5)
	jsr	CODE_C3054F
	jsr	CODE_C30450
	beq	CODE_C21E87
	bmi	CODE_C21E7A
	andi.b	#$F1, $14(a5)			; LDA #$0E : TRB $14
	move.b	#$0E, d0
	bra	CODE_C21E87

CODE_C21E7A:
	move.b	#$04, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	clr.b	$03(a5)
	jsr	CODE_C03C9E
	rts

CODE_C21E87:
	jsr	CODE_C2213B
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C21E9E_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10301
	move.b	$25(a5), d0
	andi.b	#$0C, d0			; BIT #$0C : BNE
	bne	CODE_C21E7A
	jsr	CODE_C03C9E
	rts

DATA_C21E9E_68k:
	dc.l	CODE_C21EA2
	dc.l	CODE_C21EE9

CODE_C21EA2:
	move.b	$03(a5), d0
	bne	CODE_C21EC3
	moveq	#0, d1				; LDX #$00
	jsr	CODE_C22180
	; REP #$20 : LDA #$FD80 : BIT $13 (bit 14 = bit 6 of $14) : BVC +
	move.w	#$FD80, d0
	btst	#6, $14(a5)
	beq	CODE_C21EB7
	move.w	#$0280, d0
CODE_C21EB7:
	STW	d0, $18(a5)			; STA $18 (even)
	; SEP #$20
	move.b	#$E6, d0
	jsr	CODE_C101F3
	addq.b	#1, $03(a5)
CODE_C21EC3:
	jsr	CODE_C03C17
	move.b	$25(a5), d0
	andi.b	#$02, d0
	bne	CODE_C21EE4
	move.b	#$15, d0
	move.b	d0, $28(a5)
	move.b	#$13, d0
	jsr	CODE_C106AD
	moveq	#0, d1
	move.b	d0, d1				; TAX
	bne	CODE_C21EE4
	move.b	#$FF, d0
	move.b	d0, $32(a5)
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C21EE4:
	jsr	CODE_C10257
	rts

CODE_C21EE9:
	move.b	$03(a5), d0
	bne	CODE_C21EFC
	moveq	#$01, d1			; LDX #$01
	jsr	CODE_C22180
	move.b	#$20, d0
	move.b	d0, $1C(a5)
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	addq.b	#1, $03(a5)
CODE_C21EFC:
	jsr	CODE_C03C17
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_C21F23
	addq.b	#1, $32(a5)
	beq	CODE_C21F11
	move.b	#$00, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	rts

CODE_C21F11:
	; REP #$20
	LDW	$1A(a5), d0
	neg.w	d0				; EOR #$FFFF : INC
	lsr.w	#1, d0				; LSR
	STW	d0, $1A(a5)
	; SEP #$20
	moveq	#$01, d1			; LDX #$01
	jsr	CODE_C22180
CODE_C21F23:
	jsr	CODE_C102A9
	rts

CODE_C21F28:
	move.b	$02(a5), d0
	bne	CODE_C21F45
	addq.b	#1, $03(a5)
CODE_C21F2E:
	move.b	$34(a5), d0
	beq	CODE_C21F45
	move.b	$34(a5), d0
	ori.b	#$40, d0
	btst	#6, $14(a5)			; BIT $14 : BVS
	bne	CODE_C21F3C
	ori.b	#$80, d0
CODE_C21F3C:
	jsr	CODE_C22112
	bne	CODE_C21F45
	subq.b	#1, $34(a5)
	bra	CODE_C21F2E

CODE_C21F45:
	; REP #$21 (A16, C=0)
	move.w	#$0010, d0
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; ADC $05 (C=0)
	move	sr, -(sp)			; preserve C across CODE_C10165
	STWB	d0, $05(a5), $06(a5)
	jsr	CODE_C10165
	move	(sp)+, ccr
	move.w	#$FFE0, d0
	LDWB	$05(a5), $06(a5), d3
	addx.w	d3, d0				; ADC $05 (live C)
	move	sr, -(sp)
	STWB	d0, $05(a5), $06(a5)
	jsr	CODE_C10165
	move	(sp)+, ccr
	move.w	#$0010, d0
	LDWB	$05(a5), $06(a5), d3
	addx.w	d3, d0				; ADC $05 (live C)
	STWB	d0, $05(a5), $06(a5)
	; SEP #$20
	move.b	#$04, d0
	jsr	CODE_C107BF
	jsr	CODE_C108DE
	rts
