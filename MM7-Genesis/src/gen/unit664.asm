; ---------------------------------------------------------------------------
; unit664: Bank $C3 multi-segment enemy/mid-boss AI part 2
; (CODE_C31339..CODE_C315A6). DB = $80, D = object slot (a5), A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C31339:
	LDW	$36(a5), d0			; REP #$20 : LDA $36
	STW	d0, $08(a5)
	STW	d0, $2A(a5)
	LDWB	$05(a5), $06(a5), d0		; LDA $05
	STW	d0, $34(a5)
	STW	d0, (WRAM7E+$6EFE).l		; STA $7FEEFE (even)
	btst	#6, $14(a5)			; LDA $14 : AND #$0040 : BEQ
	beq.s	CODE_C31360
	move.w	#$0100, d0
	STW	d0, $18(a5)
	moveq	#0, d0				; LDA $33 : AND #$00FF (odd-safe)
	move.b	$33(a5), d0
	lsl.w	#1, d0
	andi.w	#$00FF, d0
	bra.s	CODE_C3136F

CODE_C31360:
	move.w	#$FF00, d0
	STW	d0, $18(a5)
	moveq	#0, d0				; LDA $33 : AND #$00FF
	move.b	$33(a5), d0
	lsl.w	#1, d0
	neg.w	d0				; EOR #$FFFF : INC
CODE_C3136F:
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; CLC : ADC $05
	STW	d0, $3A(a5)			; STA $3A : SEP #$20
	move.b	#$1E, $1C(a5)
	jsr	CODE_C319E4
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	d0, $25(a5)
	clr.b	$3E(a5)
	clr.b	$3F(a5)
	clr.b	$27(a5)
	clr.b	$28(a5)
	clr.b	$29(a5)
	move.b	#$2B, d0
	move.b	d0, (WRAM7E+$6EFD).l		; STA $7FEEFD
	jsr	CODE_C03205
	jmp	CODE_C31267

CODE_C3139A:
	jsr	CODE_C102CD
	jsr	CODE_C319C3
	jsr	CODE_C31897
	jsr	CODE_C31859
	subq.b	#1, $39(a5)
	bpl.w	CODE_C313FB
	subq.b	#1, $1C(a5)
	jsr	CODE_C319E4
	moveq	#0, d0				; REP #$20 : LDA $1C : AND #$00FF
	move.b	$1C(a5), d0
	cmpi.w	#$0011, d0
	bne.s	CODE_C313FB
	LDW	$08(a5), d0			; LDA $08 : CLC : ADC #$0008
	addq.w	#8, d0
	STW	d0, $08(a5)
	btst	#6, $14(a5)			; LDA $14 : AND #$0040 : BNE
	bne.s	CODE_C313D3
	LDWB	$05(a5), $06(a5), d0		; LDA $05 : CMP $3A : BMI
	LDW	$3A(a5), d3
	cmp.w	d3, d0
	bmi.s	CODE_C313E5
	bra.s	CODE_C313D9

CODE_C313D3:
	LDWB	$05(a5), $06(a5), d0		; LDA $05 : CMP $3A : BPL
	LDW	$3A(a5), d3
	cmp.w	d3, d0
	bpl.s	CODE_C313E5
CODE_C313D9:
	move.b	#$04, $02(a5)			; SEP #$20
	clr.b	$39(a5)
	clr.b	$25(a5)
	bra.s	CODE_C313EF

CODE_C313E5:
	move.b	#$06, $02(a5)			; SEP #$20
	clr.b	$39(a5)
	clr.b	$25(a5)
CODE_C313EF:
	clr.b	(WRAM7E+$6EFD).l		; STA $7FEEFD
	move.b	#$2C, d0
	jsr	CODE_C03205
CODE_C313FB:
	jmp	CODE_C31267			; SEP #$20 : JMP CODE_C31267

CODE_C31400:
	jsr	CODE_C31897
	jsr	CODE_C31859
	tst.b	$3E(a5)				; LDA $3E : BMI
	bmi.s	CODE_C3140D
	jmp	CODE_C31267

CODE_C3140D:
	move.b	#$08, $02(a5)
	clr.b	$03(a5)
	jsr	CODE_C30163
	jsr	CODE_C1023D
	andi.b	#$07, d0
	beq.s	CODE_C31429
	moveq	#$60, d1
	moveq	#$60, d2
	jsr	CODE_C30189
	bcs.s	CODE_C3143A
CODE_C31429:
	move.b	#$1E, $39(a5)
	move.b	#$08, $03(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	bra	CODE_C3152E

CODE_C3143A:
	LDW	$3C(a5), d0			; REP #$20 : LDA $3C : STA $05
	STWB	d0, $05(a5), $06(a5)
	LDW	$36(a5), d0			; LDA $36 : SEC : SBC #$0010 : STA $08
	subi.w	#$0010, d0
	STW	d0, $08(a5)
	move.b	#$05, d0			; SEP #$20
	jsr	CODE_C03C3C
	jmp	CODE_C31267

CODE_C31453:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C31458_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C31458_68k:
	dc.l	CODE_C31462
	dc.l	CODE_C31476
	dc.l	CODE_C314A9
	dc.l	CODE_C314B9
	dc.l	CODE_C3152E

CODE_C31462:
	jsr	CODE_C319FA
	bne.s	CODE_C31473
	move.b	#$06, d0
	jsr	CODE_C03C3C
	move.b	#$02, $03(a5)
	clr.b	$38(a5)
CODE_C31473:
	jmp	CODE_C31263

CODE_C31476:
	move.b	$13(a5), d0
	cmpi.b	#$18, d0
	bne.s	CODE_C31485
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.s	CODE_C31485
	jsr	CODE_C30163
CODE_C31485:
	jsr	CODE_C319FA
	bne.s	CODE_C31473
	clr.b	$38(a5)
	move.b	$14(a5), d0
	move.b	d0, $39(a5)
	jsr	CODE_C30163
	move.b	$14(a5), d0
	move.b	$39(a5), d3
	eor.b	d3, d0
	andi.b	#$40, d0
	bne.s	CODE_C31473
	move.b	#$04, $03(a5)
	move.b	#$07, d0
	jsr	CODE_C03C3C
	jmp	CODE_C31263

CODE_C314A9:
	jsr	CODE_C319FA
	bne.s	CODE_C31473
	move.b	#$20, $39(a5)
	move.b	#$06, $03(a5)
	jmp	CODE_C31267

CODE_C314B9:
	subq.b	#1, $39(a5)
	beq.s	CODE_C314C6
	LDW	$08(a5), d0			; REP #$20 : INC $08 : SEP #$20
	addq.w	#1, d0
	STW	d0, $08(a5)
	jmp	CODE_C31267

CODE_C314C6:
	LDW	$36(a5), d0			; REP #$20 : LDA $36 : SEC : SBC #$0008
	subq.w	#8, d0
	STW	d0, $08(a5)			; STA $08 : SEP #$20
	move.b	#$0A, d0
	move.b	d0, $02(a5)
	move.b	d0, $25(a5)
	clr.b	$03(a5)
	clr.b	$38(a5)
	clr.b	$3F(a5)
	move.b	#$06, $31(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	move.b	$26(a5), d0
	andi.b	#$0F, d0
	lsl.b	#1, d0
	addq.b	#6, d0				; CLC : ADC #$06
	move.b	d0, $39(a5)
	btst	#6, $14(a5)			; LDA $14 : BIT #$40 : BNE
	bne.s	CODE_C314FC
	move.b	#$1A, d0
	bra.s	CODE_C314FE

CODE_C314FC:
	move.b	#$06, d0
CODE_C314FE:
	lsl.b	#2, d0				; ASL : ASL : TAX
	moveq	#0, d1
	move.b	d0, d1
	lea	(DATA_80E893).l, a0		; REP #$20 : LDA DATA_80E893,x
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	lea	(DATA_80E813).l, a1		; CLC : ADC DATA_80E813,x
	move.b	1(a1,d1.w), d3
	lsl.w	#8, d3
	move.b	(a1,d1.w), d3
	add.w	d3, d0
	STW	d0, $18(a5)			; STA $18
	move.b	3(a0,d1.w), d0			; LDA DATA_80E893+2,x
	lsl.w	#8, d0
	move.b	2(a0,d1.w), d0
	move.b	3(a1,d1.w), d3			; CLC : ADC DATA_80E813+2,x
	lsl.w	#8, d3
	move.b	2(a1,d1.w), d3
	add.w	d3, d0
	STW	d0, $1A(a5)			; STA $1A
	LDW	$3C(a5), d0
	STW	d0, (WRAM7E+$6EFE).l		; STA $7FEEFE : SEP #$20
	move.b	#$2B, d0
	move.b	d0, (WRAM7E+$6EFD).l		; STA $7FEEFD
	jsr	CODE_C03205
	jmp	CODE_C31267

CODE_C3152E:
	subq.b	#1, $39(a5)
	bne.s	CODE_C31570
	clr.b	$02(a5)
	clr.b	$03(a5)
	clr.b	$38(a5)
CODE_C31538:
	jsr	CODE_C1023D
	andi.b	#$01, d0
	beq.s	CODE_C31546
	move.b	#$40, d0
	ori.b	#$40, $14(a5)			; TSB $14
	bra.s	CODE_C3155C

CODE_C31546:
	move.b	#$40, d0
	andi.b	#$BF, $14(a5)			; TRB $14
	moveq	#0, d0				; REP #$20 : LDA $33 : CLC : ADC #$0018 : AND #$00FF
	move.b	$33(a5), d0
	addi.w	#$0018, d0
	andi.w	#$00FF, d0
	LDW	$3C(a5), d3
	add.w	d3, d0				; CLC : ADC $3C
	STWB	d0, $05(a5), $06(a5)		; STA $05
	bra.s	CODE_C31570

CODE_C3155C:
	moveq	#0, d0				; REP #$20 : LDA $33 : CLC : ADC #$0018 : AND #$00FF
	move.b	$33(a5), d0
	addi.w	#$0018, d0
	andi.w	#$00FF, d0
	neg.w	d0				; EOR #$FFFF : INC
	LDW	$3C(a5), d3
	add.w	d3, d0				; CLC : ADC $3C
	STWB	d0, $05(a5), $06(a5)		; STA $05
CODE_C31570:
	rts					; SEP #$20 : RTS

CODE_C31573:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3157B_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jmp	CODE_C31263

DATA_C3157B_68k:
	dc.l	CODE_C31581
	dc.l	CODE_C315A7
	dc.l	CODE_C315D2

CODE_C31581:
	move.b	$3F(a5), d0
	cmpi.b	#$08, d0
	beq.s	CODE_C3158A
	jsr	CODE_C3180D
CODE_C3158A:
	jsr	CODE_C102CD
	jsr	CODE_C319C3
	clr.b	$38(a5)
	subq.b	#1, $39(a5)
	bne.s	CODE_C315A6
	move.b	#$02, $03(a5)
	move.b	#$28, $39(a5)
	move.b	#$04, $31(a5)
	jmp	CODE_C31A05			; JSR CODE_C31A05 : RTS
CODE_C315A6:
	rts
