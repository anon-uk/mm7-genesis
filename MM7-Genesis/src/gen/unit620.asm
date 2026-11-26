; ---------------------------------------------------------------------------
; unit620: Bank $C2 routines CODE_C2CC02..CODE_C2CE16.
; (CODE_C2CE03 and CODE_C2CE1D..CODE_C2CE40 are already ported.)
; D = object slot (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C2CC02:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2CC10_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

DATA_C2CC10_68k:
	dc.l	CODE_C2CC16
	dc.l	CODE_C2CC35
	dc.l	CODE_C2CC48

CODE_C2CC16:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$12(a5)
	move.b	#$40, d0
	move.b	d0, $15(a5)
	move.b	#$25, d0
	jsr	CODE_C03C3C
	move.w	#$B89B, d0			; REP #$20 : LDA #DATA_81B89B
	STW	d0, $2C(a5)
	move.w	#$0800, d0
	STW	d0, $1A(a5)
	rts

CODE_C2CC35:
	move.b	$17(a5), d0
	bpl.s	CODE_C2CC43
	move.b	#$04, d0
	move.b	d0, $02(a5)
	move.b	#$3F, d0
	jsr	CODE_C03205
CODE_C2CC43:
	jsr	CODE_C03C17
	rts

CODE_C2CC48:
	jsr	CODE_C10270
	LDW	$08(a5), d0			; REP #$20
	addi.w	#$0018, d0
	bmi.s	CODE_C2CC5E
	LDW	(W+$1DC8).w, d3
	cmp.w	d3, d0
	blo.s	CODE_C2CC5E			; CMP $1DC8 / BCC
	rts

CODE_C2CC5E:
	jsr	CODE_C108EF
	move.b	$0B(a5), d0
	cmpi.b	#$04, d0
	bne.s	CODE_C2CC86
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0	; REP #$21 : LDA $1DC5
	addi.w	#$0080, d0
	STW	d0, (W+$0C50).w
	move.b	#$70, d0			; SEP #$20
	jsr	CODE_C30E73
	bsr.s	CODE_C2CC99
	move.b	#$04, d0
	or.b	d0, $78(a5)			; TSB $78
	bra.s	CODE_C2CC96

CODE_C2CC86:
	jsr	CODE_C30EE7
	move.b	#$17, d0
	moveq	#0, d1
	move.b	$0B(a5), d1
	beq.s	CODE_C2CC92
	move.b	#$19, d0
CODE_C2CC92:
	jsr	CODE_C030B7
CODE_C2CC96:
	addq.l	#4, sp				; PLA / PLA (drop JSR return addr)
	rts

CODE_C2CC99:
	jsr	CODE_C1086D
	bne.s	CODE_C2CCBA
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)
	move.b	#$1D, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$03, d0
	move.b	d0, $0B(a0,d1.w)
	move.w	#$0C00, d0			; REP #$20
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)
	move.w	#$05A0, d0
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)
CODE_C2CCBA:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_C2CCBD:
	cmpi.w	#$8000, d0			; REP #$20
	blo.s	CODE_C2CCC8
	neg.w	d0				; EOR #$FFFF : INC
CODE_C2CCC8:
	lsl.w	#8, d0				; XBA : AND #$FF00
	move.w	d0, (HW_4204).l			; STA $4204 (16-bit dividend)
	move.b	d1, d0
	jsr	HwDiv				; STX $4206 (divisor)
	move.w	(HW_4214).l, d0			; LDA $4214 (16-bit quotient)
	btst	#6, $14(a5)			; A16 BIT $13 -> V = bit 6 of $14
	bne.s	CODE_C2CCE1
	neg.w	d0
CODE_C2CCE1:
	STW	d0, $18(a5)
	rts

CODE_C2CCE6:
	move.b	$17(a5), d0
	andi.b	#$70, d0
	beq.s	CODE_C2CD09
	lsr.b	#4, d0
	moveq	#0, d1
	move.b	d0, d1
	moveq	#0, d2
	lea	(DATA_80B8CF).l, a0
	move.b	(a0,d1.w), d2
	lea	(DATA_80B8D9).l, a0
	move.b	(a0,d1.w), d0
	btst	#6, $14(a5)			; BIT $14 / BVS
	bne.s	CODE_C2CCFE
	lea	(DATA_80B8D4).l, a0
	move.b	(a0,d1.w), d0
CODE_C2CCFE:
	moveq	#0, d1
	bsr	CODE_C2CDB8
	move.b	#$28, d0
	jsr	CODE_C03205
CODE_C2CD09:
	rts

CODE_C2CD0A:
	LDW	$1A(a5), d0			; REP #$20
	cmpi.w	#$FA00, d0
	bpl.s	CODE_C2CD16
	move.w	#$FA00, d0
CODE_C2CD16:
	STW	d0, $1A(a5)
	rts

CODE_C2CD1B:
	move.b	$17(a5), d0
	andi.b	#$0F, d0
	lsl.b	#1, d0
	moveq	#0, d1
	move.b	d0, d1
	lea	(DATA_80B898).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $23(a5)
	move.b	1(a0,d1.w), d0
	move.b	d0, $24(a5)
	rts

CODE_C2CD2C:
	moveq	#0, d1
	move.b	$13(a5), d0
	cmpi.b	#$0C, d0
	beq.s	CODE_C2CD5E
	cmpi.b	#$19, d0
	beq.s	CODE_C2CD5E
	cmpi.b	#$1A, d0
	beq.s	CODE_C2CD5E
	cmpi.b	#$1B, d0
	beq.s	CODE_C2CD5E
	cmpi.b	#$1C, d0
	beq.s	CODE_C2CD5E
	cmpi.b	#$1D, d0
	beq.s	CODE_C2CD5E
	moveq	#$04, d1
	cmpi.b	#$0D, d0
	beq.s	CODE_C2CD5E
	cmpi.b	#$0E, d0
	beq.s	CODE_C2CD5E
	cmpi.b	#$0F, d0
	beq.s	CODE_C2CD5E
	cmpi.b	#$10, d0
	beq.s	CODE_C2CD5E
	cmpi.b	#$11, d0
	bne.s	CODE_C2CD72
CODE_C2CD5E:
	move.w	d1, d0				; REP #$21 : TXA : ADC #DATA_80B8A9
	addi.w	#$B8A9, d0
	STWB	d0, $23(a5), $24(a5)
	jsr	CODE_C3054F			; SEP #$20
	clr.b	$30(a5)
	jsr	CODE_C30450
CODE_C2CD72:
	move.b	#$13, d0
	move.b	d0, $30(a5)
	rts

CODE_C2CD77:
	subq.b	#1, $36(a5)
	bpl.s	CODE_C2CDB5
	move.b	#$03, d0
	move.b	d0, $36(a5)
	jsr	CODE_C1083B
	bne.s	CODE_C2CDB5
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)
	clr.b	$01(a0,d1.w)
	clr.b	$02(a0,d1.w)
	move.b	#$26, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	$14(a5), d0
	andi.b	#$30, d0
	move.b	d0, $14(a0,d1.w)
	move.w	#$FFFA, d0			; REP #$20
	btst	#6, $14(a5)			; A16 BIT $13 -> V = bit 6 of $14
	bne.s	CODE_C2CDA6
	move.w	#$0006, d0
CODE_C2CDA6:
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)
	LDW	$08(a5), d0
	addi.w	#$0010, d0
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)
CODE_C2CDB5:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_C2CDB8:
	move.b	d0, (W+$0000).w
	move.b	d1, (W+$0001).w
	move.b	d2, (W+$0002).w
	clr.b	(W+$0003).w
	jsr	CODE_C108C5
	bne.s	CODE_C2CE00
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)
	move.b	(W+$0001).w, d0
	move.b	d0, $01(a0,d1.w)
	clr.b	$02(a0,d1.w)
	move.b	#$13, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	(W+$0000).w, d0
	move.b	d0, $0B(a0,d1.w)
	LDW	(W+$0002).w, d2			; X16 LDY $0002
	lea	(DATA_80B8B4).l, a1
	LDWB	(a1,d2.w), 1(a1,d2.w), d0	; REP #$20 : LDA DATA_80B8B4,y
	btst	#6, $14(a5)			; A16 BIT $13 -> V = bit 6 of $14
	bne.s	CODE_C2CDF1
	neg.w	d0
CODE_C2CDF1:
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)
	LDWB	2(a1,d2.w), 3(a1,d2.w), d0	; LDA DATA_80B8B4+$02,y
	LDW	$08(a5), d3
	add.w	d3, d0
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)
CODE_C2CE00:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; CODE_C2CE03 is already ported.

CODE_C2CE07:
	bsr.s	CODE_C2CE16
	rts

CODE_C2CE0B:
	bsr.s	CODE_C2CE0F
	rts

CODE_C2CE0F:
	move.b	d0, (W+$0000).w
	move.b	#$3B, d0
	jmp	CODE_C2CE22

CODE_C2CE16:
	move.b	d0, (W+$0000).w
	move.b	#$34, d0
	jmp	CODE_C2CE22

; CODE_C2CE1D..CODE_C2CE40 are already ported.
