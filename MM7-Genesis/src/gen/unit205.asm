; ---------------------------------------------------------------------------
; unit205: Bank $C2 boss AI routines (CODE_C2E326..CODE_C2E5B8).
; D = $19C0 (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C2E326:
	move.b	$14(a5), d0
	andi.b	#$0E, d0
	beq.s	CODE_C2E338
	cmpi.b	#$08, d0
	beq.s	CODE_C2E338
	move.b	(W+$0002).w, d0
	jsr	CODE_C2EC0D
	bra.s	CODE_C2E33C

CODE_C2E338:
	move.b	$32(a5), d0
	or.b	d0, $14(a5)			; TSB $14
CODE_C2E33C:
	move.b	$2E(a5), d0
	move.b	d0, $3D(a5)
	move.b	(W+$0C2E).w, d0
	bne.s	CODE_C2E348
	bra	CODE_C2E3CA

CODE_C2E348:
	jsr	CODE_C30450
	jsr	CODE_C15E1A
	bvs.s	CODE_C2E36C
	beq	CODE_C2E3CA
	bne.s	CODE_C2E36C
CODE_C2E356:
	move.b	(W+$0BDE).w, d0
	cmpi.b	#$09, d0
	bne.s	CODE_C2E363
	move.b	$3D(a5), d0
	move.b	d0, $2E(a5)
	bra.s	CODE_C2E36C

CODE_C2E363:
	move.b	#$04, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	jmp	CODE_C2EB5F

CODE_C2E36C:
	move.b	$30(a5), d0
	beq.s	CODE_C2E3CA
	move.b	$3E(a5), d0
	bne.s	CODE_C2E3CA
	move.b	$2E(a5), d0
	beq.s	CODE_C2E356
	bmi.s	CODE_C2E356
	move.b	#$3C, d0
	move.b	d0, $3E(a5)
	move.b	(W+$0BDE).w, d0
	cmpi.b	#$09, d0
	beq.s	CODE_C2E39A
	bra.s	CODE_C2E3A9

CODE_C2E39A:
	move.b	$3D(a5), d0
	move.b	d0, $2E(a5)
	move.b	#$06, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	jsr	CODE_C2E920
	bra.s	CODE_C2E3E8

CODE_C2E3A9:
	cmpi.b	#$05, d0
	beq.s	CODE_C2E3B1
	cmpi.b	#$0E, d0
	bne.s	CODE_C2E3BA
CODE_C2E3B1:
	ori.b	#$01, (W+$0C67).w		; LDA #$01 : TSB $0C67
	clr.b	$3E(a5)
	bra.s	CODE_C2E3E8

CODE_C2E3BA:
	move.b	$30(a5), d0
	beq.s	CODE_C2E3E8
	move.b	#$19, d0
	jsr	CODE_C031DA
	andi.b	#$F1, $14(a5)			; LDA #$0E : TRB $14
	bra.s	CODE_C2E3E8

CODE_C2E3CA:
	move.b	$3E(a5), d0
	beq.s	CODE_C2E3E8
	move.b	$3D(a5), d0
	move.b	d0, $2E(a5)
	move.b	$3E(a5), d0
	andi.b	#$01, d0
	bne.s	CODE_C2E3DE
	move.b	$32(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	bra.s	CODE_C2E3E6

CODE_C2E3DE:
	move.b	$30(a5), d0
	beq.s	CODE_C2E3E6
	andi.b	#$F1, $14(a5)			; LDA #$0E : TRB $14
CODE_C2E3E6:
	subq.b	#1, $3E(a5)
CODE_C2E3E8:
	jsr	CODE_C3054F
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

CODE_C2E3FF:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2E404_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C2E404_68k:
	dc.l	CODE_C2E416
	dc.l	CODE_C2E420
	dc.l	CODE_C2E43B
	dc.l	CODE_C2E456
	dc.l	CODE_C2E484
	dc.l	CODE_C2E4D3
	dc.l	CODE_C2E4E6
	dc.l	CODE_C2E502
	dc.l	CODE_C2E510

CODE_C2E416:
	btst	#6, (W+$0C63).w			; BIT $0C63 : BVC
	beq.s	CODE_C2E41F
	move.b	#$02, d0
	move.b	d0, $03(a5)
CODE_C2E41F:
	rts

CODE_C2E420:
	clr.w	$1A(a5)				; REP #$20 : STZ $1A : STZ $18
	clr.w	$18(a5)
	move.b	#$40, d0			; SEP #$20
	move.b	d0, $1C(a5)
	move.b	#$09, d0
	jsr	CODE_C03C3C
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$12, d0
	move.b	d0, $34(a5)
	rts

CODE_C2E43B:
	jsr	CODE_C102A9
	subq.b	#1, $34(a5)
	bne.s	CODE_C2E455
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	move.b	#$10, d0
	move.b	d0, $1C(a5)
	move.b	#$01, d0
	move.b	d0, $36(a5)
CODE_C2E455:
	rts

CODE_C2E456:
	jsr	CODE_C102BD
	move.b	#$27, d0
	move.b	d0, $28(a5)
	move.b	#$00, d0
	jsr	CODE_C106AD
	cmpi.b	#$00, d0
	bne.s	CODE_C2E473
	LDW	$1A(a5), d0			; REP #$20 : LDA $1A : CMP #$0080 : SEP #$20 : BNE
	cmpi.w	#$0080, d0
	bne.s	CODE_C2E47B
CODE_C2E473:
	move.b	#$08, d0
	move.b	d0, $03(a5)
	move.b	#$40, d0
	move.b	d0, $34(a5)
CODE_C2E47B:
	move.b	$36(a5), d0
	bne.s	CODE_C2E483
	move.b	#$04, d0
	move.b	d0, $36(a5)
CODE_C2E483:
	rts

CODE_C2E484:
	jsr	CODE_C2ED1E
	move.b	$34(a5), d0
	cmpi.b	#$38, d0
	bpl.s	CODE_C2E498
	cmpi.b	#$18, d0
	bmi.s	CODE_C2E498
	andi.b	#$04, d0
	beq.s	CODE_C2E498
	jsr	CODE_C2ECF2
CODE_C2E498:
	move.b	$34(a5), d0
	cmpi.b	#$10, d0
	bne.s	CODE_C2E4C0
	LDW	(W+$1DC8).w, d0			; REP #$21 : LDA $1DC8 : ADC #$FFE0 : STA $0002
	addi.w	#$FFE0, d0
	STW	d0, (W+$0002).w
	LDWB	$05(a5), $06(a5), d0		; LDA $05 : STA $0000
	STW	d0, (W+$0000).w
	move.b	#$10, d0			; SEP #$20
	move.b	d0, (W+$0004).w
	clr.b	(W+$0006).w
	move.b	#$04, d0
	move.b	d0, (W+$0008).w
	jsr	CODE_C2EBB4
CODE_C2E4C0:
	subq.b	#1, $34(a5)
	bne.s	CODE_C2E4D2
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$0A, d0
	move.b	d0, $03(a5)
	jsr	CODE_C302C0
CODE_C2E4D2:
	rts

CODE_C2E4D3:
	move.b	$35(a5), d0
	beq.s	CODE_C2E4E5
	move.b	#$06, d0
	move.b	d0, $36(a5)
	move.b	#$07, d0
	jsr	CODE_C03C3C
	move.b	#$0C, d0
	move.b	d0, $03(a5)
CODE_C2E4E5:
	rts

CODE_C2E4E6:
	jsr	CODE_C2EB90
	bne.s	CODE_C2E501
	subq.b	#1, $36(a5)
	beq.s	CODE_C2E4F7
	move.b	#$07, d0
	jsr	CODE_C03C3C
	bra.s	CODE_C2E501

CODE_C2E4F7:
	move.b	#$06, d0
	jsr	CODE_C03C3C
	move.b	#$0E, d0
	move.b	d0, $03(a5)
CODE_C2E501:
	rts

CODE_C2E502:
	move.b	$17(a5), d0
	bpl.s	CODE_C2E501
	move.b	$16(a5), d0
	cmpi.b	#$30, d0
	bne.s	CODE_C2E501
	move.b	#$10, d0
	move.b	d0, $03(a5)
CODE_C2E510:
	jsr	CODE_C302D0
	bcc.s	CODE_C2E501
	move.b	#$08, d0
	move.b	d0, $33(a5)
	jsr	CODE_C2EB9D
	LDW	(W+$1DFA).w, d0			; REP #$21 : LDA $1DFA : ADC #$0100 : STA $1DFA
	addi.w	#$0100, d0
	STW	d0, (W+$1DFA).w
	LDW	(W+$0C08).w, d0			; LDA $0C08 : STA $37 (odd, 16-bit)
	STWB	d0, $37(a5), $38(a5)
	rts

CODE_C2E530:
	subq.b	#1, $34(a5)
	bne.s	CODE_C2E53A
	move.b	$33(a5), d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C2E53A:
	rts

CODE_C2E53B:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2E540_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C2E540_68k:
	dc.l	CODE_C2E554
	dc.l	CODE_C2E565
	dc.l	CODE_C2E576
	dc.l	CODE_C2E595
	dc.l	CODE_C2E5B9
	dc.l	CODE_C2E5DB
	dc.l	CODE_C2E5F2
	dc.l	CODE_C2E60A
	dc.l	CODE_C2E613
	dc.l	CODE_C2E623

CODE_C2E554:
	move.b	#$30, d0
	move.b	d0, $34(a5)
	move.b	#$03, d0
	move.b	d0, $3B(a5)
	jsr	CODE_C30163
	move.b	#$02, d0
	move.b	d0, $03(a5)
	rts

CODE_C2E565:
	jsr	CODE_C2EC5E
	jsr	CODE_C2E79E
	move.b	$03(a5), d0
	cmpi.b	#$06, d0
	bne.s	CODE_C2E575
	move.b	#$04, d0
	move.b	d0, $03(a5)
CODE_C2E575:
	rts

CODE_C2E576:
	jsr	CODE_C2EC5E
	jsr	CODE_C2E7E1
	move.b	$03(a5), d0
	cmpi.b	#$08, d0
	bne.s	CODE_C2E594
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	$3B(a5), d0
	cmpi.b	#$03, d0
	bne.s	CODE_C2E594
	jsr	CODE_C1023D
	andi.b	#$01, d0
	move.b	d0, $39(a5)
CODE_C2E594:
	rts

CODE_C2E595:
	jsr	CODE_C2EC5E
	jsr	CODE_C2E80E
	move.b	$03(a5), d0
	cmpi.b	#$0A, d0
	bne.s	CODE_C2E5B8
	clr.b	$35(a5)
	move.b	$39(a5), d0
	bne.s	CODE_C2E5A9
	move.b	#$02, d0
CODE_C2E5A9:
	move.b	d0, (W+$0BE8).w
	move.b	#$08, d0
	jsr	CODE_C03C3C
	move.b	#$08, d0
	move.b	d0, $03(a5)
	subq.b	#1, $3B(a5)
CODE_C2E5B8:
	rts
