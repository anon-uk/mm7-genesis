; ---------------------------------------------------------------------------
; unit694: Bank $C3 callees of the unit680-682 fighter/boss states (shard c3a):
;   CODE_C3293B, CODE_C32951, CODE_C329CD, CODE_C32A11, CODE_C32A38,
;   CODE_C32A6A, CODE_C3363B.
; D = current object (a5), DB = $80, A8 X8 at entry unless noted.
; ---------------------------------------------------------------------------

; Spawn check: carry out = object created / found (SEC), clear otherwise.
CODE_C3293B:
	moveq	#0, d1
	move.b	#$80, d1			; LDX.b #$80
	jsr	CODE_C301B4			; returns SNES carry in C and X
	bcc	CODE_C32950
	move.b	#$08, d0
	move.b	d0, $03(a5)
	move.b	#$10, d0
	move.b	d0, $34(a5)
	clr.b	$37(a5)
	clr.b	$39(a5)
	ori	#$11, ccr			; SEC
CODE_C32950:
	rts

; Spawn a small object ($0B) at D+offset. X16 from CODE_C108C5 until the SEP #$30.
CODE_C32951:
	jsr	CODE_C108C5			; Z = found, d1 = slot (X16)
	bne	CODE_C329CA
	lea	(W).w, a0
	move.b	#$0B, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	move.b	d0, (a0,d1.w)			; STA $0000,x
	move.b	$14(a5), d0
	andi.b	#$60, d0
	move.b	d0, $14(a0,d1.w)
	move.b	$0B(a5), d0
	move.b	d0, $0B(a0,d1.w)
	move.w	#$FFFC, d2			; LDY.w #$FFFC
	STW	d2, (W+$0000).w			; STY.w $0000
	move.b	$0B(a5), d0
	andi.b	#$FF, d0			; AND.b #$FF (sets Z)
	beq	CODE_C32981
	cmpi.b	#$04, d0
	beq	CODE_C32981
	move.w	#$FFF0, d2
	STW	d2, (W+$0000).w
CODE_C32981:
	LDW	(W+$0000).w, d0			; REP #$21 (carry clear) : LDA.w $0000
	LDW	$08(a5), d3
	add.w	d3, d0				; ADC.b $08, carry clear from REP #$21
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)	; STA $0008,x (odd/unknown alignment)
	move.w	#$FFD8, d2			; SEP #$20 : LDY.w #$FFD8
	STW	d2, (W+$0000).w
	move.b	$0B(a5), d0
	andi.b	#$FF, d0
	cmpi.b	#$04, d0
	bmi	CODE_C329A1			; BMI after CMP: N of the result
	move.w	#$FFD0, d2
	STW	d2, (W+$0000).w
CODE_C329A1:
	move.b	$14(a5), d0
	andi.b	#$40, d0
	beq	CODE_C329BB
	move.w	#$0028, d2
	STW	d2, (W+$0000).w
	move.b	$0B(a5), d0
	andi.b	#$FF, d0
	cmpi.b	#$04, d0
	bmi	CODE_C329BB
	move.w	#$0030, d2
	STW	d2, (W+$0000).w
CODE_C329BB:
	LDW	(W+$0000).w, d0			; REP #$20
	LDWB	$05(a5), $06(a5), d3		; CLC : ADC.b $05
	add.w	d3, d0
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	STWB	d0, $33(a0,d1.w), $34(a0,d1.w)	; STA $0033,x
CODE_C329CA:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; Spawn a type-$0B object with $0B=$0A, flip-dependent X offset.
CODE_C329CD:
	jsr	CODE_C108C5			; Z = found, d1 = slot (X16)
	bne	CODE_C32A08
	lea	(W).w, a0
	move.b	#$0B, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	d0, (a0,d1.w)
	move.b	$14(a5), d0
	andi.b	#$60, d0
	move.b	d0, $14(a0,d1.w)
	move.b	#$0A, d0
	move.b	d0, $0B(a0,d1.w)
	move.b	$3E(a5), d0
	andi.b	#$01, d0
	move.b	d0, $3B(a0,d1.w)
	btst	#6, $14(a5)			; BIT.b $14 : V = bit 6
	beq	CODE_C329CD_vc			; BVC
	move.w	#$0010, d0			; LDA.w #$0010
	bra	CODE_C329FA
CODE_C329CD_vc:
	move.w	#$FFF0, d0			; LDA.w #$FFF0
CODE_C329FA:
	LDWB	$05(a5), $06(a5), d3		; ADC.b $05, carry clear from REP #$21
	add.w	d3, d0
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)
	LDW	$08(a5), d0
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	STWB	d0, $33(a0,d1.w), $34(a0,d1.w)
CODE_C32A08:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$35, d0
	jsr	CODE_C031DA
	rts

; Returns A = 0 when ($17 negative and $16 == 1), else A = 1; Z set by the LDA.
CODE_C32A11:
	move.b	$17(a5), d0
	bpl	CODE_C32A1D
	move.b	$16(a5), d0
	subq.b	#1, d0				; DEC
	bne	CODE_C32A1D
	move.b	#$00, d0
	rts
CODE_C32A1D:
	move.b	#$01, d0
	rts

CODE_C32A38:
	subq.b	#1, $34(a5)
	bne	CODE_C32A69
	move.b	#$01, d0
	jsr	CODE_C30AD3
	move.b	#$6D, d0
	jsr	CODE_C031DA
	addq.b	#1, $26(a5)
	move.b	$26(a5), d0
	cmpi.b	#$06, d0
	bne	CODE_C32A55
	jsr	CODE_C30A89
	rts
CODE_C32A55:
	andi.b	#$01, d0
	bne	CODE_C32A65
	addq.b	#1, $2E(a5)
	move.b	$2E(a5), d0
	cmpi.b	#$1C, d0
	bmi	CODE_C32A65			; BMI: N of (A - $1C)
	move.b	#$1C, d0
	move.b	d0, $2E(a5)
CODE_C32A65:
	move.b	#$1E, d0
	move.b	d0, $34(a5)
CODE_C32A69:
	rts

; Sets $0C05/$0C08 from D+$05/$08 with a flip-dependent X offset.
; Returns the carry (and Z/N) of the final ADC (callers in unit681 do not use it).
CODE_C32A6A:
	btst	#6, $14(a5)			; BIT.b $14 : V = bit 6
	bne	CODE_C32A6A_v			; BVS
	move.w	#$FFFA, d0
	bra	CODE_C32A76
CODE_C32A6A_v:
	move.w	#$0006, d0
CODE_C32A76:
	LDWB	$05(a5), $06(a5), d3		; CLC : ADC.b $05
	add.w	d3, d0
	STWB	d0, (W+$0C05).w, (W+$0C06).w	; STA.w $0C05 (odd address)
	LDWB	$08(a5), $09(a5), d0		; LDA.b $08
	addi.w	#$0008, d0			; CLC : ADC.w #$0008
	move	sr, d4				; keep carry/Z/N of the ADC across the stores
	STWB	d0, (W+$0C08).w, (W+$0C09).w
	move.w	d4, ccr
	rts

; Spawn 26 objects ($0A=6) from the table at $80:BB62 (5 bytes each: type, X, Y).
CODE_C3363B:
	clr.b	$38(a5)
CODE_C3363D:
	jsr	CODE_C1083B			; Z = found, d1 = slot (X16)
	bne	CODE_C3367A
	moveq	#0, d0
	move.b	$38(a5), d0			; LDA $38 : AND #$00FF
	STW	d0, (W+$0000).w
	lsl.w	#2, d0				; ASL : ASL (carry out is 0, $38 < $1A)
	LDW	(W+$0000).w, d3
	add.w	d3, d0				; ADC.w $0000 (carry clear: no bit shifted out)
	addi.w	#$BB62, d0			; CLC : ADC.w #$BB62
	move.w	d0, d2				; TAY
	moveq	#0, d3
	move.w	d2, d3
	lea	SNESROM, a1
	adda.l	d3, a1				; DB=$80: ROM $80:Y
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x
	move.b	#$06, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	(a1), d0			; LDA.w $0000,y
	move.b	d0, $0B(a0,d1.w)
	move.b	#$10, d0
	move.b	d0, $1C(a0,d1.w)
	LDWB	1(a1), 2(a1), d0		; LDA.w $0001,y
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)
	LDWB	3(a1), 4(a1), d0		; LDA.w $0003,y
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)
CODE_C3367A:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	addq.b	#1, $38(a5)
	move.b	$38(a5), d0
	cmpi.b	#$1A, d0
	bne	CODE_C3363D
	rts
