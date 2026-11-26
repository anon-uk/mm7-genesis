; ---------------------------------------------------------------------------
; unit202: Bank $C2 boss/enemy AI routines (CODE_C2ACC0..CODE_C2AFF3).
; D = ???? / $1A00 (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; Entered in A16 X8 from CODE_C2AC9A (unit201)
CODE_C2ACC0:
	move.w	#$FF4C, d0
CODE_C2ACC3:
	STW	d0, $18(a5)
	andi.b	#$FC, $0B(a5)			; SEP #$20 : LDA #$03 : TRB $0B
	rts

CODE_C2ACCC:
	jsr	CODE_C2B285
	beq.s	CODE_C2ACD4
	jmp	CODE_C2B213

CODE_C2ACD4:
	jsr	CODE_C2B1A2
	subq.b	#1, $33(a5)
	beq.s	CODE_C2ACE0
	jsr	CODE_C03C17
	rts

CODE_C2ACE0:
	move.b	$36(a5), d0
	beq.s	CODE_C2ACF1
	clr.b	$36(a5)
CODE_C2ACE6:
	bsr	CODE_C2AD3C
	bmi.s	CODE_C2ACEE
	jmp	CODE_C2B143

CODE_C2ACEE:
	jmp	CODE_C2B126

CODE_C2ACF1:
	jsr	CODE_C1023D
	andi.b	#$02, d0
	moveq	#0, d1
	move.b	d0, d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2ACFB_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C2ACFB_68k:
	dc.l	CODE_C2ACE6
	dc.l	CODE_C2B1F8

CODE_C2ACFF:
	move.b	$0B(a5), d0
	cmpi.b	#$01, d0
	beq.s	CODE_C2AD0D
	jsr	CODE_C2B285
	beq.s	CODE_C2AD0D
	jmp	CODE_C2B213

CODE_C2AD0D:
	bsr.s	CODE_C2AD3C
	beq.s	CODE_C2AD20
	bpl.s	CODE_C2AD17
	jmp	CODE_C2B126

CODE_C2AD17:
	subq.b	#1, d0
	bne.s	CODE_C2AD1D
	jmp	CODE_C2B1B1

CODE_C2AD1D:
	jmp	CODE_C2B1BC

CODE_C2AD20:
	subq.b	#1, $33(a5)
	bne.s	CODE_C2AD33
	jsr	CODE_C1023D
	andi.b	#$01, d0
	beq.s	CODE_C2AD2F
	jmp	CODE_C2B126

CODE_C2AD2F:
	move.b	#$28, d0
	move.b	d0, $33(a5)
CODE_C2AD33:
	jsr	CODE_C102CD
	jsr	CODE_C03C17
	rts

CODE_C2AD3C:
	move.b	$0B(a5), d0
	btst	#1, d0				; BIT #$02 : BNE
	bne.s	CODE_C2AD64
	btst	#0, d0				; BIT #$01 : BEQ
	beq.s	CODE_C2AD4A
	move.b	#$F6, d0
	bra.s	CODE_C2AD4C

CODE_C2AD4A:
	move.b	#$0A, d0
CODE_C2AD4C:
	move.b	d0, $28(a5)
	move.b	#$E8, d0
	move.b	d0, $27(a5)
	jsr	CODE_C106AD
	tst.b	d0				; INC : DEC : BNE
	bne.s	CODE_C2AD5C
	bra.s	CODE_C2AD8D

CODE_C2AD5C:
	move.b	$25(a5), d0
	andi.b	#$0C, d0			; BIT #$0C : BEQ
	beq.s	CODE_C2AD84
	bra.s	CODE_C2AD87

CODE_C2AD64:
	move.b	#$1C, d0
	tst.b	$14(a5)				; BIT $14 : BMI
	bmi.s	CODE_C2AD6C
	move.b	#$E4, d0
CODE_C2AD6C:
	move.b	d0, $28(a5)
	move.b	#$F6, d0
	move.b	d0, $27(a5)
	jsr	CODE_C106AD
	tst.b	d0				; INC : DEC : BNE
	bne.s	CODE_C2AD7C
	bra.s	CODE_C2AD8D

CODE_C2AD7C:
	move.b	$25(a5), d0
	andi.b	#$03, d0			; BIT #$03 : BEQ
	beq.s	CODE_C2AD84
	bra.s	CODE_C2AD8A

CODE_C2AD84:
	move.b	#$00, d0
	rts

CODE_C2AD87:
	move.b	#$01, d0
	rts

CODE_C2AD8A:
	move.b	#$02, d0
	rts

CODE_C2AD8D:
	move.b	#$80, d0
	rts

CODE_C2AE9C:
	move.b	$0B(a5), d0
	andi.b	#$03, d0
	lsl.b	#2, d0
	moveq	#0, d1
	move.b	d0, d1
	move.w	#$B549, d0			; REP #$20 : LDA #DATA_80B549 : STA $23
	STWB	d0, $23(a5), $24(a5)
	lea	(DATA_80B5A6).l, a0
	LDWB	(a0,d1.w), 1(a0,d1.w), d0	; LDA DATA_80B5A6,x : CLC : ADC $05 : STA $05
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0
	STWB	d0, $05(a5), $06(a5)
	LDWB	2(a0,d1.w), 3(a0,d1.w), d0	; LDA DATA_80B5A6+2,x : CLC : ADC $08 : STA $08
	LDW	$08(a5), d3
	add.w	d3, d0
	STW	d0, $08(a5)
	rts

CODE_C2AEBD:
	move.b	$02(a5), d0
	beq.s	CODE_C2AEC9
	jsr	CODE_C2B000
	bcc.s	CODE_C2AEC9
	jmp	CODE_C2B11C

CODE_C2AEC9:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2AECF_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts

DATA_C2AECF_68k:
	dc.l	CODE_C2AED7
	dc.l	CODE_C2AF74
	dc.l	CODE_C2AF9C
	dc.l	CODE_C2AFAD

CODE_C2AED7:
	move.b	$3B(a5), d0
	bne.s	CODE_C2AEE4
	subq.b	#1, $33(a5)
	beq.s	CODE_C2AEF9
	jsr	CODE_C03C17
	rts

CODE_C2AEE4:
	clr.b	$3B(a5)
	LDW	$08(a5), d0			; REP #$20 : LDA $08 : CLC : ADC #$FFF0 : STA $08
	addi.w	#$FFF0, d0
	STW	d0, $08(a5)
	bsr	CODE_C2AE9C
	clr.b	$0B(a5)
	bra.s	CODE_C2AEFC

CODE_C2AEF9:
	bsr	CODE_C2AE9C
CODE_C2AEFC:
	move.b	#$01, d0
	move.b	d0, $29(a5)
	move.b	#$04, d0
	jsr	CODE_C03C3C
	andi.b	#$7F, $14(a5)			; LDA #$80 : TRB $14
	jsr	CODE_C30163
	jsr	CODE_C30000
	bsr	CODE_C2AFC2
CODE_C2AF15:
	move.b	d0, $34(a5)
	lsl.b	#2, d0
	moveq	#0, d1
	move.b	d0, d1
	move.w	#$B55B, d0			; REP #$20 : LDA #DATA_80B55B : STA $23
	STWB	d0, $23(a5), $24(a5)
	lea	(DATA_80E813).l, a0
	LDWB	(a0,d1.w), 1(a0,d1.w), d0	; LDA DATA_80E813,x
	STW	d0, (W+$0000).w
	asr.w	#1, d0				; PHA : ASL : PLA : ROR
	STW	d0, $18(a5)
	LDWB	2(a0,d1.w), 3(a0,d1.w), d0	; LDA DATA_80E813+2,x
	STW	d0, (W+$0002).w
	asr.w	#1, d0				; PHA : ASL : PLA : ROR
	STW	d0, $1A(a5)
	LDW	(W+$0002).w, d0
	andi.w	#$F000, d0
	STW	d0, (W+$0004).w
	LDW	(W+$0002).w, d0
	lsr.w	#4, d0
	LDW	(W+$0004).w, d3
	or.w	d3, d0
	STW	d0, $1C(a5)
	LDW	(W+$0000).w, d0
	andi.w	#$F000, d0
	STW	d0, (W+$0004).w
	LDW	(W+$0000).w, d0
	lsr.w	#4, d0
	LDW	(W+$0004).w, d3
	or.w	d3, d0
	STWB	d0, $1D(a5), $1E(a5)		; STA $1D (odd, 16-bit)
	move.b	#$28, d0			; SEP #$20
	move.b	d0, $33(a5)
	move.b	#$3B, d0
	jsr	CODE_C031DA
	addq.b	#2, $02(a5)
	rts

CODE_C2AF74:
	jsr	CODE_C2B25B
	subq.b	#1, $33(a5)
	beq.s	CODE_C2AF7D
	bra.s	CODE_C2AFB1

CODE_C2AF7D:
	move.b	$34(a5), d0
	cmpi.b	#$07, d0
	blo.s	CODE_C2AF8F
	cmpi.b	#$11, d0
	blo.s	CODE_C2AF8B
	cmpi.b	#$1B, d0
	blo.s	CODE_C2AF8F
CODE_C2AF8B:
	move.b	#$01, d0
	bra.s	CODE_C2AF91

CODE_C2AF8F:
	move.b	#$FF, d0
CODE_C2AF91:
	move.b	d0, $35(a5)
	move.b	#$03, d0
	move.b	d0, $03(a5)
	jsr	CODE_C2B0AB
	bra.s	CODE_C2AFB1

CODE_C2AF9C:
	subq.b	#1, $33(a5)
	bne.s	CODE_C2AFAD
	subq.b	#1, $03(a5)
	beq.s	CODE_C2AFA9
	jsr	CODE_C2B0AB
	bra.s	CODE_C2AFAD

CODE_C2AFA9:
	addq.b	#2, $02(a5)
CODE_C2AFAD:
	jsr	CODE_C102CD
CODE_C2AFB1:
	move.b	#$40, d0
	moveq	#0, d2
	move.b	$19(a5), d2
	bpl.s	CODE_C2AFBB
	andi.b	#$BF, $14(a5)			; TRB $14
	bra.s	CODE_C2AFBD

CODE_C2AFBB:
	ori.b	#$40, $14(a5)			; TSB $14
CODE_C2AFBD:
	jsr	CODE_C03C17
	rts

CODE_C2AFC2:
	move.b	d0, (W+$0000).w
	move.b	$0B(a5), d0
	andi.b	#$03, d0
	move.b	d0, (W+$0002).w
	lsl.b	#1, d0
	add.b	(W+$0002).w, d0
	moveq	#0, d1
	move.b	d0, d1
	lea	(DATA_80B5CF).l, a0
	move.b	(a0,d1.w), d0
	beq.s	CODE_C2AFC2_z
	jmp	CODE_C2AFFC
CODE_C2AFC2_z:
	move.b	(W+$0000).w, d0
	cmp.b	1(a0,d1.w), d0
	bhs.s	CODE_C2AFC2_ge1
	jmp	CODE_C2AFFB
CODE_C2AFC2_ge1:
	bne.s	CODE_C2AFC2_gt1
	jmp	CODE_C2AFF5
CODE_C2AFC2_gt1:
	cmp.b	2(a0,d1.w), d0
	bne.s	CODE_C2AFC2_ne2
	jmp	CODE_C2AFF8
CODE_C2AFC2_ne2:
	blo.s	CODE_C2AFC2_lt2
	jmp	CODE_C2AFFB
CODE_C2AFC2_lt2:
	move.b	2(a0,d1.w), d0
	sub.b	(W+$0000).w, d0
	add.b	2(a0,d1.w), d0
	jmp	CODE_C2AFF9
