; ---------------------------------------------------------------------------
; unit847: Bank $D8 CODE_D8EDB1..CODE_D8EF14 (table targets of D8ED98 /
;          D8EE70: Dr. Light capsule / select states) and helper D8EECA.
; D = object slot (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_D8EDB1:
	addq.b	#1, $01(a5)			; INC $01 : INC $01
	addq.b	#1, $01(a5)
	move.b	$0B(a5), d0
	move.b	d0, $32(a5)
	moveq	#0, d1				; TAX
	move.b	d0, d1
	lea	DATA_80C5EC, a0
	move.b	2(a0,d1.w), d0			; LDA.w DATA_80C5EC+$02,x
	move.b	d0, $14(a5)
	move.b	4(a0,d1.w), d0			; LDA.w DATA_80C5EC+$04,x
	move.b	d0, $15(a5)
CODE_D8EDC4:
	move.b	$32(a5), d0
	moveq	#0, d1				; TAX
	move.b	d0, d1
	add.b	d0, d0				; ASL
	moveq	#0, d2				; TAY
	move.b	d0, d2
	lea	DATA_80C5EC, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $12(a5)
	lea	DATA_80C5F6, a0
	move.b	(a0,d2.w), d0
	move.b	d0, $2C(a5)
	move.b	1(a0,d2.w), d0
	move.b	d0, $2D(a5)
	lea	DATA_80C606, a0
	move.b	(a0,d2.w), d0
	move.b	d0, $08(a5)
	move.b	1(a0,d2.w), d0
	move.b	d0, $09(a5)
	lea	DATA_80C5EC, a0
	move.b	6(a0,d1.w), d0			; LDA.w DATA_80C5EC+$06,x
	move.w	d1, -(sp)			; PHX
	jsr	CODE_C03C3C
	move.w	(sp)+, d2			; PLY
	moveq	#0, d1				; LDX #$00
	move.b	$15(a5), d0			; LDA $15 : BEQ
	beq	CODE_D8EDF3
	moveq	#$40, d1			; LDX #$40
CODE_D8EDF3:
	lea	DATA_80C5EC, a0
	move.b	8(a0,d2.w), d0			; LDA.w DATA_80C5EC+$08,y
	jsr	CODE_C008F4
	rts

CODE_D8EDFB:
	move.b	(W+$00AD).w, d0
	andi.b	#$0F, d0
	cmpi.b	#$0F, d0
	bne	CODE_D8EE35
	moveq	#0, d2
	move.b	$0B(a5), d2			; LDY $0B
	lea	DATA_80C5EA, a0
	moveq	#0, d1
	move.b	(a0,d2.w), d1			; LDX.w DATA_80C5EA,y
	lea	(W+$00A6).w, a0
	move.b	(a0,d1.w), d0			; LDA.w $00A6,x
	move.b	d0, d3				; BIT #$03 : BEQ
	andi.b	#$03, d3
	beq	CODE_D8EE1E
	move.b	$32(a5), d0
	eori.b	#$01, d0
	move.b	d0, $32(a5)
	move.b	#$14, d0
	jsr	CODE_C031DA
	bra	CODE_D8EDC4
CODE_D8EE1E:
	move.b	d0, d3				; BIT #$50 : BEQ
	andi.b	#$50, d3
	beq	CODE_D8EE35
	move.b	#$04, d0
	move.b	d0, $01(a5)
	moveq	#0, d1
	move.b	$32(a5), d1			; LDX $32
	lea	DATA_80C5FC, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
	move.b	#$08, d0
	move.b	d0, $1B(a5)
	clr.b	$1A(a5)
CODE_D8EE35:
	rts

CODE_D8EE36:
	btst	#7, $17(a5)			; BIT $17 : BPL
	beq	CODE_D8EE52
	move.b	#$06, d0
	move.b	d0, $01(a5)
	moveq	#0, d1
	move.b	$32(a5), d1			; LDX $32
	lea	DATA_80C604, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C031DA
	moveq	#0, d1
	move.b	$32(a5), d1			; LDX $32
	lea	DATA_80C5FE, a0
	move.b	(a0,d1.w), d0			; LDA.w DATA_80C5FE,x : BMI
	bmi	CODE_D8EE52
	jsr	CODE_C03C3C
CODE_D8EE52:
	rts

CODE_D8EE53:
	jsr	CODE_C10270
	move.b	$0E(a5), d0
	bne	CODE_D8EE52
	move.b	$0B(a5), d0
	add.b	d0, d0				; ASL
	add.b	$32(a5), d0			; CLC : ADC $32
	moveq	#0, d1				; TAX
	move.b	d0, d1
	lea	DATA_80C600, a0
	move.b	(a0,d1.w), d0
	or.b	d0, (W+$00E6).w			; TSB.w $00E6
	addq.b	#1, (W+$0BE8).w
	jsr	CODE_C108EF
	rts

CODE_D8EE87:
	move.b	$01(a5), d0
	bne	CODE_D8EE8E
	jsr	CODE_D8EECA
CODE_D8EE8E:
	jsr	CODE_C03A99
	rts

CODE_D8EE93:
	move.b	$01(a5), d0
	bne	CODE_D8EE9A
	jsr	CODE_D8EECA
CODE_D8EE9A:
	jsr	CODE_C03C17
	rts

CODE_D8EE9F:
	move.b	$01(a5), d0
	bne	CODE_D8EEAA
	jsr	CODE_D8EECA
	move.b	#$10, d0
	move.b	d0, $02(a5)
CODE_D8EEAA:
	move.b	$17(a5), d0
	bpl	CODE_D8EEB8
	subq.b	#1, $02(a5)
	bne	CODE_D8EEB8
	move.b	#$10, d0
	jsr	CODE_C03C3C
CODE_D8EEB8:
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	rts

CODE_D8EEC1:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01 : BNE
	bne	CODE_D8EEB8
	jsr	CODE_D8EECA
	bra	CODE_D8EEB8

CODE_D8EECA:
	move.b	$0B(a5), d0
	lsr.b	#1, d0				; LSR
	moveq	#0, d2				; TAY
	move.b	d0, d2
	addq.b	#1, $01(a5)
	lea	DATA_80C60A, a0
	move.b	(a0,d2.w), d0
	move.b	d0, $12(a5)
	lea	DATA_80C611, a0
	move.b	(a0,d2.w), d0
	move.b	d0, $14(a5)
	lea	DATA_80C618, a0
	move.b	(a0,d2.w), d0
	move.b	d0, $0F(a5)
	lea	DATA_80C61F, a0
	move.b	(a0,d2.w), d0
	move.b	d0, $15(a5)
	lea	DATA_80C626, a0
	move.b	(a0,d2.w), d0
	jsr	CODE_C03C3C
	moveq	#0, d2				; REP #$20 : LDY $0B
	move.b	$0B(a5), d2
	lea	DATA_80C62D, a0
	move.b	1(a0,d2.w), d0			; LDA.w DATA_80C62D,y (LE word)
	lsl.w	#8, d0
	move.b	(a0,d2.w), d0
	tst.w	d0				; BEQ (Z of the 16-bit load)
	beq	CODE_D8EEF6
	STW	d0, $2C(a5)			; STA $2C
CODE_D8EEF6:
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0	; LDA $1DC5 (odd)
	lea	DATA_80C649, a0
	move.b	1(a0,d2.w), d3			; CLC : ADC.w DATA_80C649,y (LE word)
	lsl.w	#8, d3
	move.b	(a0,d2.w), d3
	add.w	d3, d0
	STWB	d0, $05(a5), $06(a5)		; STA $05 (odd)
	LDW	(W+$1DC8).w, d0			; LDA $1DC8
	lea	DATA_80C657, a0
	move.b	1(a0,d2.w), d3			; CLC : ADC.w DATA_80C657,y
	lsl.w	#8, d3
	move.b	(a0,d2.w), d3
	add.w	d3, d0
	STW	d0, $08(a5)			; STA $08
	lea	DATA_80C63B, a0			; SEP #$20
	move.b	(a0,d2.w), d0			; LDA.w DATA_80C63B,y
	moveq	#0, d1
	move.b	1(a0,d2.w), d1			; LDX.w DATA_80C63B+$01,y
	jsr	CODE_C008F4
	rts
