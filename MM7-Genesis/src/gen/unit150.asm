; ---------------------------------------------------------------------------
; unit150: player slide state (CODE_C1143B .. CODE_C1154C, player state $0C,
; DATA_C111xx table index 2) and its helpers CODE_C129F5 (slide dust) and
; CODE_C12A76 (probe ahead for a wall). Not in the Milestone-1 coverage (the
; recorded play never slid). D = player object (a5), A8 X8 unless noted.
; BIT dp in 16-bit mode ($13) reads $13/$14: V = bit 6 of $14.
; ---------------------------------------------------------------------------
CODE_C1143B:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	bne	CODE_C11475
	move.b	(W+$0BFF).w, d0			; LDA $0BFF : BPL
	bpl.s	CODE_C11447
	jmp	CODE_C13293

CODE_C11447:
	addq.b	#1, $03(a5)			; INC $03
	clr.b	$75(a5)				; STZ $75
	move.b	#$08, d0
	move.b	$62(a5), d1			; LDX $62 : BMI
	bmi.s	CODE_C11453
	move.b	#$16, d0
CODE_C11453:
	jsr	CODE_C03C3C
	move.b	#$20, d0
	move.b	d0, $61(a5)
	move.w	#$FC80, d1			; REP #$30 : LDX #$FC80
	btst	#6, $14(a5)			; BIT $13 (16-bit) : BVC
	beq.s	CODE_C11467
	move.w	#$0380, d1
CODE_C11467:
	move.b	d1, $18(a5)			; STX $18 (16)
	move.w	d1, d0
	lsr.w	#8, d0
	move.b	d0, $19(a5)
	clr.b	$4C(a5)				; STZ $4C (16)
	clr.b	$4D(a5)
	clr.b	$58(a5)				; STZ $58 (16)
	clr.b	$59(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$08, d0
	jsr	CODE_C03205
CODE_C11475:
	move.b	$4E(a5), d0
	beq.s	CODE_C11483
	subq.b	#1, $4E(a5)			; DEC $4E
	bne	CODE_C114C8
	move.b	#$16, d0
	jsr	CODE_C03C3C
CODE_C11483:
	jsr	CODE_C1291C
	move.b	$45(a5), d0
	btst	#7, d0				; BIT #$80
	beq.s	CODE_C1149A
	move.b	$41(a5), d0
	btst	#2, d0				; BIT #$04
	bne.s	CODE_C1149A
	jsr	CODE_C12A76
	bcs.s	CODE_C1149A
	jmp	CODE_C132B7

CODE_C1149A:
	move.b	$41(a5), d0
	move.b	d0, d3
	andi.b	#$03, d3			; BIT #$03
	beq	CODE_C114C8
	btst	#6, $14(a5)			; BIT $14 : BVC
	beq.s	CODE_C114AA
	btst	#1, d0				; BIT #$02
	beq	CODE_C114C8
	bra.s	CODE_C114AE

CODE_C114AA:
	btst	#0, d0				; BIT #$01
	beq	CODE_C114C8
CODE_C114AE:
	jsr	CODE_C12A76
	bcs.s	CODE_C114B9
	jsr	CODE_C12ACD
	jmp	CODE_C132A5

CODE_C114B9:
	jsr	CODE_C13063
	move.b	$19(a5), d0			; REP #$20 : LDA $18 : EOR #$FFFF : INC : STA $18
	lsl.w	#8, d0
	move.b	$18(a5), d0
	neg.w	d0
	move.b	d0, $18(a5)
	move.w	d0, d3
	lsr.w	#8, d3
	move.b	d3, $19(a5)
CODE_C114C8:
	move.b	$5A(a5), d0			; SEP #$20 : LDA $5A
	btst	#1, d0				; BIT #$02
	bne.s	CODE_C114E0
	move.b	$4E(a5), d0
	beq.s	CODE_C114DD
	move.b	#$16, d0
	move.b	d0, $02(a5)
	move.b	#$06, d0
	move.b	d0, $03(a5)
	clr.b	$29(a5)
	rts

CODE_C114DD:
	jsr	CODE_C13274
CODE_C114E0:
	btst	#6, $14(a5)			; BIT $14 : BVC
	beq.s	CODE_C114EC
	move.b	$5A(a5), d0
	btst	#3, d0				; BIT #$08
	bne.s	CODE_C114F0
	bra.s	CODE_C114F5

CODE_C114EC:
	btst	#2, d0				; BIT #$04 (A as it is)
	beq.s	CODE_C114F5
CODE_C114F0:
	jsr	CODE_C12A76
	bcc.s	CODE_C11500
CODE_C114F5:
	subq.b	#1, $61(a5)			; DEC $61
	bne.s	CODE_C1151A
	jsr	CODE_C12A76
	bcs.s	CODE_C11518
	clr.b	$29(a5)
CODE_C11500:
	move.b	$4E(a5), d0
	beq.s	CODE_C1150F
	move.b	#$16, d0
	move.b	d0, $02(a5)
	move.b	#$06, d0
	move.b	d0, $03(a5)
	clr.b	$29(a5)
	rts

CODE_C1150F:
	move.b	#$0E, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	clr.b	$29(a5)
	rts

CODE_C11518:
	addq.b	#1, $61(a5)			; INC $61
CODE_C1151A:
	jsr	CODE_C03C17
	btst	#6, $17(a5)			; BIT $17 : BVS
	bne.s	CODE_C1154C
	move.b	$17(a5), d0
	andi.b	#$03, d0
	beq.s	CODE_C1152B
	jsr	CODE_C129F5
CODE_C1152B:
	move.b	$62(a5), d0
	andi.b	#$7F, d0
	bne.s	CODE_C11548
	addq.b	#1, $62(a5)			; INC $62
	move.w	#$FFF6, d0			; REP #$21 : LDA #$FFF6
	btst	#6, $14(a5)			; BIT $13 (16-bit) : BVC
	beq.s	CODE_C1153F
	move.w	#$000A, d0
CODE_C1153F:
	move.b	d0, $70(a5)			; STA $70 (16)
	move.w	d0, d3
	lsr.w	#8, d3
	move.b	d3, $71(a5)
	move.b	$06(a5), d3			; ADC $05 (carry 0)
	lsl.w	#8, d3
	move.b	$05(a5), d3
	add.w	d3, d0
	move.b	d0, $05(a5)			; STA $05 (16)
	move.w	d0, d3
	lsr.w	#8, d3
	move.b	d3, $06(a5)
	rts

CODE_C11548:
	jsr	CODE_C10257
CODE_C1154C:
	rts

; -- CODE_C129F5: slide dust (A = $17 & 3) ------------------------------------
CODE_C129F5:
	move.b	d0, $70(a5)			; STA $70
	move.b	$68(a5), d0
	btst	#0, d0				; BIT #$01
	bne	CODE_C12A58
	move	sr, d7				; ADC below uses the live carry (X)
	move.w	#$FFF6, d0			; REP #$20 : LDA #$FFF6
	btst	#6, $14(a5)			; BIT $13 (16-bit) : BVC
	beq.s	CODE_C12A09
	move.w	#$000A, d0
CODE_C12A09:
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	move	d7, ccr
	addx.w	d3, d0				; ADC $05
	move.b	d0, $72(a5)			; STA $72
	move.w	d0, d3
	lsr.w	#8, d3
	move.b	d3, $73(a5)
	move.b	d0, (W+$00).w			; STA.w $0000
	move.b	d3, (W+$01).w
	move.b	$09(a5), d0			; LDA $08 : CLC : ADC #$0010 : STA.w $0002
	lsl.w	#8, d0
	move.b	$08(a5), d0
	addi.w	#$0010, d0
	move.b	d0, (W+$02).w
	move.w	d0, d3
	lsr.w	#8, d3
	move.b	d3, (W+$03).w
	move.b	$26(a5), d0			; SEP #$20 : LDA $26
	btst	#1, d0				; BIT #$02
	bne.s	CODE_C12A29
	jsr	CODE_C106C4
	tst.b	d0				; CMP #$00
	beq	CODE_C12A58
CODE_C12A29:
	jsr	CODE_C10854			; Z = found, X16 = object
	bne	CODE_C12A56
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x
	clr.b	$0A(a0,d1.w)
	move.b	#$02, $01(a0,d1.w)
	move.b	$70(a5), $0B(a0,d1.w)
	move.b	$14(a5), d0
	andi.b	#$F0, d0
	move.b	d0, $14(a0,d1.w)
	move.b	$72(a5), $05(a0,d1.w)		; REP #$20 : LDA $72 : STA $0005,x
	move.b	$73(a5), $06(a0,d1.w)
	move.b	$09(a5), d0			; LDA $08 : CLC : ADC #$0010 : STA $0008,x
	lsl.w	#8, d0
	move.b	$08(a5), d0
	addi.w	#$0010, d0
	move.b	d0, $08(a0,d1.w)
	lsr.w	#8, d0
	move.b	d0, $09(a0,d1.w)
CODE_C12A56:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
CODE_C12A58:
	rts

; -- CODE_C12A76: wall ahead? carry = SNES carry (CMP #$30 result) ------------
CODE_C12A76:
	move.b	#$E9, d0
	move.b	d0, $28(a5)
	move.b	#$07, d0
	move.b	d0, $27(a5)
	jsr	CODE_C106D4
	cmp.b	#$30, d0
	bhs.s	CODE_C12A90
	move.b	#$F9, d0
	move.b	d0, $27(a5)
	jsr	CODE_C106D4
	cmp.b	#$30, d0
	bhs.s	CODE_C12A90
	andi	#$EE, ccr			; SNES carry clear
	rts
CODE_C12A90:
	ori	#$11, ccr			; SNES carry set (A >= $30)
	rts
