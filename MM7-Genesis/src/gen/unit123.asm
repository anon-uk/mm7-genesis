; ---------------------------------------------------------------------------
; unit123: bank C1 weapon/charge helpers (CODE_C12466 .. CODE_C126B4).
; Translated from build/work/unit123.txt. D = $0C00 throughout: direct-page
; accesses use a5 (= W+$0C00, set by the caller). DB = $80 except inside
; CODE_C1260A (DB = $C4).
; Carry returns follow the unit convention: 68k C = X = SNES carry.
; ---------------------------------------------------------------------------

CODE_C12466:
	move.b	#$2E, d1			; LDX #$2E
	bsr	CODE_C125F0
	bcs	CODE_C1248B
	move.b	#$28, d1			; LDX #$28
	bsr	CODE_C12603
	bcs	CODE_C1248B
	addq.b	#1, $03(a5)			; INC $03
	move.b	#$00, d0			; LDA #$00
	move.b	$53(a5), d1			; LDX $53 : BEQ
	beq	CODE_C12481
	move.b	$60(a5), d1			; LDX $60
	lea	(DATA_80A0C0).l, a0
	move.b	(a0,d1.w), d0			; LDA DATA_80A0C0,x
CODE_C12481:
	move.b	$75(a5), d1			; LDX $75 : BEQ
	beq	CODE_C12487
	move.b	#$0F, d0
CODE_C12487:
	jsr	CODE_C03C3C
CODE_C1248B:
	rts

CODE_C1248C:
	move.b	#$2E, d1
	bsr	CODE_C1265D
	bcs	CODE_C1248B
	move.b	#$28, d1
	jsr	CODE_C126BC
	bcs	CODE_C1248B
	move.b	$74(a5), d0			; LDA $74 : BNE
	bne	CODE_C12508
	move.b	(W+$0BC9).w, d0
	bne	CODE_C124CD
	move.b	$76(a5), d0
	beq	CODE_C124CD
	move.b	#$34, d0
	move.b	(W+$0BC7).w, d1			; LDX $0BC7 : CPX #$09 : BEQ
	cmpi.b	#$09, d1
	beq	CODE_C124B9
	move.b	#$06, d0
	move.b	$76(a5), d1			; LDX $76 : DEX : BEQ
	subq.b	#1, d1
	beq	CODE_C124B9
	move.b	#$19, d0
CODE_C124B9:
	jsr	CODE_C03C3C
	move.b	#$0E, d0
	move.b	d0, $75(a5)
	jsr	CODE_C12F41
	bcs	CODE_C12508
	move.b	#$01, d0
	move.b	d0, (W+$0BC9).w
	bra	CODE_C12508

CODE_C124CD:
	move.b	$77(a5), d0
	beq	CODE_C124D7
	move.b	#$0F, d0
	jsr	CODE_C03C3C
CODE_C124D7:
	move.b	$45(a5), d0			; LDA $45 : BIT #$40 : BEQ
	btst	#6, d0
	beq	CODE_C12508
	jsr	CODE_C12EF7
	tst.w	d0				; BMI on the 16-bit SBC result (A.w)
	bmi	CODE_C12508
	move.b	(W+$0BC8).w, d0
	moveq	#0, d2
	move.b	(W+$0BC7).w, d2			; LDY $0BC7
	lea	(DATA_809FBF).l, a0
	cmp.b	(a0,d2.w), d0			; CMP DATA_809FBF,y : BCS
	bhs	CODE_C12508
	jsr	CODE_C12A59
	tst.b	d0				; BEQ on Z of the last LDA (A.b)
	beq	CODE_C12505
	move.b	#$34, d0
	move.b	(W+$0BC7).w, d1
	cmpi.b	#$09, d1
	beq	CODE_C124FD
	move.b	#$06, d0
CODE_C124FD:
	jsr	CODE_C03C3C
	move.b	#$0E, d0
	move.b	d0, $75(a5)
CODE_C12505:
	jsr	CODE_C12F41
CODE_C12508:
	moveq	#0, d1				; LDX #$00
	jmp	CODE_C13133

CODE_C1250D:
	move.b	$0A(a5), d0
	bne	CODE_C12527
	move.b	$13(a5), d0
	cmpi.b	#$29, d0
	beq	CODE_C12530
	cmpi.b	#$2A, d0
	beq	CODE_C12530
	cmpi.b	#$3F, d0
	beq	CODE_C12530
	cmpi.b	#$40, d0
	beq	CODE_C12530
	cmpi.b	#$41, d0
	beq	CODE_C12530
CODE_C12527:
	move.b	#$02, d0			; LDA #<DATA_809F02
	move.b	d0, $23(a5)
	move.b	#$9F, d0			; LDA #>DATA_809F02
	move.b	d0, $24(a5)
	rts

CODE_C12530:
	move.b	#$0B, d0			; LDA #<DATA_809F0B
	move.b	d0, $23(a5)
	move.b	#$9F, d0			; LDA #>DATA_809F0B
	move.b	d0, $24(a5)
	rts

CODE_C12539:
	move.b	(W+$0B73).w, d0
	bne	CODE_C12576
	move.b	(W+$0B75).w, d0			; LDA $0B75 : DEC : BNE
	subq.b	#1, d0
	bne	CODE_C12576
	move.b	(W+$1DC6).w, d0			; LDA $1DC5 (16)
	lsl.w	#8, d0
	move.b	(W+$1DC5).w, d0
	addi.w	#$0080, d0
	move.b	d0, $05(a5)			; STA $05 (16)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	move.b	(W+$1DC9).w, d0			; LDA $1DC8 (16)
	lsl.w	#8, d0
	move.b	(W+$1DC8).w, d0
	addi.w	#$0080, d0
	move.b	d0, $08(a5)			; STA $08 (16)
	ror.w	#8, d0
	move.b	d0, $09(a5)
	ror.w	#8, d0
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$40, d0
	ori.b	#$40, $14(a5)			; TSB $14
	move.b	#$36, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	clr.b	$29(a5)
	clr.b	(W+$0BD8).w
	subq.b	#1, (W+$0BC6).w
	move.b	#$3D, d0
	jsr	CODE_C03C3C
CODE_C12576:
	rts

CODE_C12594:
	move.b	(W+$0BC7).w, d0
	cmpi.b	#$05, d0
	beq	CODE_C125AB
	cmpi.b	#$08, d0
	beq	CODE_C125AB
	cmpi.b	#$03, d0
	beq	CODE_C125AB
	cmpi.b	#$09, d0
	beq	CODE_C125AB
	cmpi.b	#$04, d0
	bne	CODE_C125B1
CODE_C125AB:
	move.b	$75(a5), d0
	beq	CODE_C125B1
	andi	#$EE, ccr			; CLC
	rts

CODE_C125B1:
	ori	#$11, ccr			; SEC
	rts

CODE_C125B3:
	move.b	(W+$0BC7).w, d0
	cmpi.b	#$05, d0
	beq	CODE_C125C6
	cmpi.b	#$08, d0
	beq	CODE_C125C6
	cmpi.b	#$03, d0
	beq	CODE_C125C6
	cmpi.b	#$04, d0
	bne	CODE_C125EE
CODE_C125C6:
	move.b	$75(a5), d0
	beq	CODE_C125D2
CODE_C125CA:
	jsr	CODE_C13293
	addq.l	#4, sp				; PLA : PLA (drop our caller's return address)
	jmp	CODE_C1111F

CODE_C125D2:
	jsr	CODE_C12EF7
	tst.w	d0				; BMI on the 16-bit SBC result (A.w)
	bmi	CODE_C125E8
	move.b	(W+$0BC8).w, d0
	moveq	#0, d2
	move.b	(W+$0BC7).w, d2
	lea	(DATA_809FBF).l, a0
	cmp.b	(a0,d2.w), d0
	bhs	CODE_C125E8
	move.b	$45(a5), d0			; LDA $45 : BIT #$40 : BNE
	btst	#6, d0
	bne	CODE_C125CA
CODE_C125E8:
	jsr	CODE_C03C17
	ori	#$11, ccr			; SEC
	rts

CODE_C125EE:
	andi	#$EE, ccr			; CLC
	rts

CODE_C125F0:
	move.b	(W+$0BC7).w, d0
	cmpi.b	#$08, d0
	beq	CODE_C125FF
	cmpi.b	#$03, d0
	beq	CODE_C125FF
	cmpi.b	#$04, d0
	bne	CODE_C12601
CODE_C125FF:
	bra	CODE_C1260A

CODE_C12601:
	andi	#$EE, ccr			; CLC
	rts

CODE_C12603:
	move.b	(W+$0BC7).w, d0
	cmpi.b	#$05, d0
	bne	CODE_C1265B
CODE_C1260A:
	move.b	$75(a5), d0
	beq	CODE_C1265B
	move.b	$17(a5), d0			; LDA $17 : AND #$70 : CMP #$70
	andi.b	#$70, d0
	cmpi.b	#$70, d0
	beq	CODE_C12659
	; PHB : LDY #$C4 : PHY : PLB  -> DB = $C4 (Y is reloaded below)
	move.b	d1, d0				; TXA
	add.b	d0, d0				; ASL
	move.b	d0, -(sp)			; PHA (8-bit)
	move.b	$13(a5), d0			; REP : LDA $12 (16)
	lsl.w	#8, d0
	move.b	$12(a5), d0
	andi.w	#$007F, d0
	add.w	d0, d0				; ASL
	move.b	d0, d1				; TAX (X8: low byte only)
	lea	(DATA_C40000).l, a0
	move.b	1(a0,d1.w), d0			; LDA.l DATA_C40000,x (16)
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	move.b	d0, $10(a5)			; STA $10
	ror.w	#8, d0
	move.b	d0, $11(a5)
	ror.w	#8, d0
	moveq	#0, d2
	move.b	(sp)+, d2			; PLY (8-bit)
	moveq	#0, d3				; LDA ($10),y (16, bank $C4)
	move.w	d0, d3
	add.l	d2, d3
	lea	(SNESROM+$040000).l, a0
	move.b	1(a0,d3.l), d0
	lsl.w	#8, d0
	move.b	(a0,d3.l), d0
	move.b	d0, $10(a5)			; STA $10
	ror.w	#8, d0
	move.b	d0, $11(a5)
	ror.w	#8, d0
	move.b	$18(a5), d0			; LDA $17 (16)
	lsl.w	#8, d0
	move.b	$17(a5), d0
	andi.w	#$0070, d0
	lsr.w	#4, d0				; LSR x4
	move.b	d0, $70(a5)			; STA $70 (16)
	move.b	#$00, $71(a5)			; (high byte is 0 after AND #$0070)
	move.w	d0, d3
	add.w	d0, d0				; ASL
	add.w	d3, d0				; CLC : ADC $70
	move.b	$11(a5), d3			; CLC : ADC $10
	lsl.w	#8, d3
	move.b	$10(a5), d3
	add.w	d3, d0
	move.b	d0, $10(a5)			; STA $10
	ror.w	#8, d0
	move.b	d0, $11(a5)
	ror.w	#8, d0
	moveq	#0, d3				; SEP : LDA ($10) (bank $C4)
	move.w	d0, d3
	move.b	(a0,d3.l), d0
	move.b	d0, $13(a5)
	moveq	#2, d2				; LDY #$02
	move.b	2(a0,d3.l), d0			; LDA ($10),y
	move.b	d0, $17(a5)
	move.b	#$80, d0
	ori.b	#$80, $11(a5)			; TSB $11
	ori	#$11, ccr			; PLB : SEC
	rts

CODE_C12659:
	clr.b	$75(a5)
CODE_C1265B:
	andi	#$EE, ccr			; CLC
	rts

CODE_C1265D:
	move.b	$74(a5), d0
	beq.s	CODE_C1265D_no74
	jmp	CODE_C126BA			; BNE CODE_C126BA (CLC : RTS, unit124)
CODE_C1265D_no74:
	move.b	(W+$0BC7).w, d0
	cmpi.b	#$08, d0
	beq	CODE_C12670
	cmpi.b	#$03, d0
	beq	CODE_C12670
	cmpi.b	#$04, d0
	beq	CODE_C12670
	jmp	CODE_C126BA			; BNE CODE_C126BA
CODE_C12670:
	move.b	$75(a5), d0
	bne	CODE_C12693
	move.b	$45(a5), d0			; LDA $45 : BIT #$40 : BEQ
	btst	#6, d0
	beq	CODE_C126B4
	jsr	CODE_C12EF7
	tst.w	d0				; BMI on the 16-bit SBC result (A.w)
	bmi	CODE_C126B4
	move.b	(W+$0BC8).w, d0
	moveq	#0, d2
	move.b	(W+$0BC7).w, d2
	lea	(DATA_809FBF).l, a0
	cmp.b	(a0,d2.w), d0
	bhs	CODE_C126B4
	move.b	#$12, d0
	move.b	d0, $75(a5)
	move.b	d1, d0				; TXA
	jsr	CODE_C03C3C
CODE_C12693:
	subq.b	#1, $75(a5)
	move.b	$17(a5), d0
	andi.b	#$70, d0
	cmpi.b	#$20, d0
	bne	CODE_C126B4
	move.b	(W+$0BC7).w, d0
	cmpi.b	#$08, d0
	bne	CODE_C126B1
	move.b	$79(a5), d0
	beq	CODE_C126B1
	move.b	#$01, d0
	move.b	d0, $76(a5)
	move.b	d0, (W+$0BC9).w
	clr.b	$79(a5)
CODE_C126B1:
	jsr	CODE_C12F41
CODE_C126B4:
	jsr	CODE_C03C17
	ori	#$11, ccr			; SEC
	rts
