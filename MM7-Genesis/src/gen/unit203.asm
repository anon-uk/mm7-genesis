; ---------------------------------------------------------------------------
; unit203: Bank $C2 enemy AI routines (CODE_C2AFF5..CODE_C2B257).
; D = ???? / $1A00 (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C2AFF5:
	subq.b	#1, d0
	bra.s	CODE_C2AFF9

CODE_C2AFF8:
	addq.b	#1, d0
CODE_C2AFF9:
	andi.b	#$1F, d0
CODE_C2AFFB:
	rts

CODE_C2AFFC:
	move.b	(W+$0000).w, d0
	rts

CODE_C2B000:
	move.b	$1B(a5), d0
	bmi.s	CODE_C2B012
	move.b	$25(a5), d0
	btst	#0, d0				; BIT #$01 : BEQ
	beq.s	CODE_C2B01C
	ori.b	#$80, $14(a5)			; LDA #$80 : TSB $14
	moveq	#$01, d2
	bra	CODE_C2B064

CODE_C2B012:
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq.s	CODE_C2B01C
	moveq	#$00, d2
	bra	CODE_C2B064

CODE_C2B01C:
	move.b	$19(a5), d0
	bpl.s	CODE_C2B041
	move.b	$25(a5), d0
	btst	#2, d0				; BIT #$04 : BEQ
	beq	CODE_C2B075
	move.w	#$FFF8, d0			; REP #$20 : LDA #$FFF8 : CLC : ADC $05 : STA $05
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0
	STWB	d0, $05(a5), $06(a5)
	move.w	#$FFF0, d0			; LDA #$FFF0 : CLC : ADC $08 : STA $08
	LDW	$08(a5), d3
	add.w	d3, d0
	STW	d0, $08(a5)
	bsr.s	CODE_C2B077			; SEP #$20
	moveq	#$02, d2
	bra.s	CODE_C2B064

CODE_C2B041:
	move.b	$25(a5), d0
	btst	#3, d0				; BIT #$08 : BEQ
	beq.s	CODE_C2B075
	move.w	#$0008, d0			; REP #$20 : LDA #$0008 : CLC : ADC $05 : STA $05
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0
	STWB	d0, $05(a5), $06(a5)
	move.w	#$FFF0, d0			; LDA #$FFF0 : CLC : ADC $08 : STA $08
	LDW	$08(a5), d3
	add.w	d3, d0
	STW	d0, $08(a5)
	ori.b	#$40, $14(a5)			; SEP #$20 : LDA #$40 : TSB $14
	bsr.s	CODE_C2B077
	moveq	#$03, d2
CODE_C2B064:
	move.b	$0B(a5), d0
	andi.b	#$FC, d0
	move.b	d0, (W+$0000).w
	move.b	d2, d0
	or.b	(W+$0000).w, d0
	move.b	d0, $0B(a5)
	clr.b	$29(a5)
	ori	#$11, ccr			; SEC
	rts

CODE_C2B075:
	andi	#$EE, ccr			; CLC
	rts

CODE_C2B077:
	move.b	#$E8, d0
	move.b	d0, $28(a5)
	move.b	#$07, d0
	jsr	CODE_C106AD
	tst.b	d0				; ORA #$00 : BEQ
	beq.s	CODE_C2B08A
	jsr	CODE_C2B09E
	bra.s	CODE_C2B077

CODE_C2B08A:
	move.b	#$18, d0
	move.b	d0, $28(a5)
	move.b	#$07, d0
	jsr	CODE_C106AD
	tst.b	d0				; ORA #$00 : BEQ
	beq.s	CODE_C2B09D
	jsr	CODE_C2B09E
	bra.s	CODE_C2B08A

CODE_C2B09D:
	rts

CODE_C2B0AB:
	move.b	$35(a5), d0
	add.b	$34(a5), d0
	andi.b	#$1F, d0
	move.b	d0, $34(a5)
	lsl.b	#2, d0
	moveq	#0, d1
	move.b	d0, d1
	lea	(DATA_80E813).l, a0
	lea	(DATA_80E893).l, a1
	LDWB	(a0,d1.w), 1(a0,d1.w), d0	; REP #$20 : LDA DATA_80E813,x
	LDWB	(a1,d1.w), 1(a1,d1.w), d3
	add.w	d3, d0				; CLC : ADC DATA_80E893,x
	STW	d0, $18(a5)
	LDWB	2(a0,d1.w), 3(a0,d1.w), d0	; LDA DATA_80E813+2,x
	LDWB	2(a1,d1.w), 3(a1,d1.w), d3
	add.w	d3, d0				; CLC : ADC DATA_80E893+2,x
	STW	d0, $1A(a5)
	move.b	#$0A, d0			; SEP #$20
	move.b	d0, $33(a5)
	move.b	#$04, d0
	move.b	d0, $02(a5)
	rts

CODE_C2B11C:
	move.b	#$0A, d0
	move.b	d0, $33(a5)
	move.b	#$01, d0
	move.b	d0, $36(a5)
	bra.s	CODE_C2B12C

CODE_C2B126:
	move.b	#$14, d0
	move.b	d0, $33(a5)
	clr.b	$36(a5)
CODE_C2B12C:
	clr.b	$29(a5)
	moveq	#$00, d1
	move.b	$0B(a5), d0
	andi.b	#$02, d0
	beq.s	CODE_C2B138
	moveq	#$07, d1
CODE_C2B138:
	move.b	d1, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $01(a5)
	bra	CODE_C2B18E

CODE_C2B143:
	move.b	#$3B, d0
	jsr	CODE_C031DA
	clr.b	$29(a5)
	move.b	#$28, d0
	move.b	d0, $33(a5)
	bsr	CODE_C2B1A2
	move.b	$0B(a5), d0
	andi.b	#$02, d0
	bne.s	CODE_C2B174
CODE_C2B158:
	move.b	#$04, d0
	move.b	d0, $01(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	clr.w	$1A(a5)				; REP #$20 : STZ $1A
	move.w	#$FE80, d0
	btst	#6, $14(a5)			; BIT $13 (A16: V = bit 14 = bit 6 of $14) : BVC
	beq.s	CODE_C2B170
	move.w	#$0180, d0
CODE_C2B170:
	STW	d0, $18(a5)
	bra.s	CODE_C2B18E

CODE_C2B174:
	move.b	#$04, d0
	move.b	d0, $01(a5)
	move.b	#$09, d0
	jsr	CODE_C03C3C
	clr.w	$18(a5)				; REP #$20 : STZ $18
	move.w	#$FE80, d0
	btst	#7, $14(a5)			; BIT $13 (A16: N = bit 15 = bit 7 of $14) : BMI
	bne.s	CODE_C2B18C
	move.w	#$0180, d0
CODE_C2B18C:
	STW	d0, $1A(a5)
CODE_C2B18E:
	clr.b	$29(a5)				; SEP #$20
	move.b	$0B(a5), d0
	andi.b	#$02, d0
	moveq	#0, d1
	move.b	d0, d1
	lea	(DATA_80B545).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $23(a5)
	move.b	1(a0,d1.w), d0
	move.b	d0, $24(a5)
	rts

CODE_C2B1A2:
	move.b	$0B(a5), d0
	andi.b	#$02, d0
	bne.s	CODE_C2B1AD
	jsr	CODE_C30163
	rts

CODE_C2B1AD:
	bra	CODE_C2B248

CODE_C2B1B1:
	move.b	#$0A, d0
	move.b	d0, $01(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
	rts

CODE_C2B1BC:
	move.b	$0B(a5), d0
	andi.b	#$FC, d0
	move.b	d0, (W+$0000).w
	move.b	$14(a5), d0			; LDA $14 : REP #$20 : ASL : ASL : XBA : SEP #$20 : AND #$03
	lsl.w	#2, d0
	ror.w	#8, d0
	andi.b	#$03, d0
	moveq	#0, d1
	move.b	d0, d1
	lea	(DATA_80B582).l, a0
	move.b	(a0,d1.w), d0
	or.b	(W+$0000).w, d0
	move.b	d0, $0B(a5)
	move.b	d1, d0				; TXA : ASL : ASL : TAX
	lsl.b	#2, d0
	moveq	#0, d1
	move.b	d0, d1
	lea	(DATA_80B596).l, a0
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 : CLC : ADC DATA_80B596,x : STA $05
	LDWB	(a0,d1.w), 1(a0,d1.w), d3
	add.w	d3, d0
	STWB	d0, $05(a5), $06(a5)
	LDW	$08(a5), d0			; LDA $08 : CLC : ADC DATA_80B596+2,x : STA $08
	LDWB	2(a0,d1.w), 3(a0,d1.w), d3
	add.w	d3, d0
	STW	d0, $08(a5)
	move.b	$14(a5), d0			; SEP #$20
	eori.b	#$C0, d0
	move.b	d0, $14(a5)
	bra	CODE_C2B158

CODE_C2B1F8:
	move.b	$0B(a5), d0
	andi.b	#$03, d0
	lsl.b	#1, d0
	moveq	#0, d1
	move.b	d0, d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2B201_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C2B201_68k:
	dc.l	CODE_C2B213
	dc.l	CODE_C2B22D
	dc.l	CODE_C2B209
	dc.l	CODE_C2B209

CODE_C2B213:
	move.b	#$08, d0
	move.b	d0, $01(a5)
	move.b	#$08, d0
	move.b	d0, $33(a5)
	move.b	$0B(a5), d0
	btst	#1, d0				; BIT #$02 : BNE
	bne.s	CODE_C2B225
	move.b	#$06, d0
	bra.s	CODE_C2B227

CODE_C2B225:
	move.b	#$07, d0
CODE_C2B227:
	jsr	CODE_C03C3C
	bra.s	CODE_C2B239

CODE_C2B22D:
	move.b	#$06, d0
	move.b	d0, $01(a5)
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	move.b	#$0A, d0
	move.b	d0, $33(a5)
CODE_C2B239:
	clr.w	$18(a5)				; REP #$20 : STZ $18 : STZ $1A
	clr.w	$1A(a5)
	move.b	#$01, d0			; SEP #$20
	move.b	d0, $29(a5)
	clr.b	$02(a5)
	rts

CODE_C2B248:
	LDW	$08(a5), d0			; REP #$20 : LDA $08 : CMP $0C08
	LDW	(W+$0C08).w, d3
	cmp.w	d3, d0
	blo.s	CODE_C2B248_lt			; SEP #$20 : LDA #$80 : BCS
	move.b	#$80, d0
	jmp	CODE_C2B258
CODE_C2B248_lt:
	move.b	#$80, d0
	or.b	d0, $14(a5)			; TSB $14
	rts
