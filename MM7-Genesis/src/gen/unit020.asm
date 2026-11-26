; ---------------------------------------------------------------------------
; unit020: bank C1 object position update + tile collision probes
; (CODE_C102A9 .. CODE_C1052A). Translated from build/work/unit020.txt.
; Inside CODE_C10301 D = 0 and X = the object's direct-page address; X-indexed
; accesses use a4 = W (SNES $0000) with d1.w as the index.
; ---------------------------------------------------------------------------

; -- CODE_C102A9 / C102BD / C102CD: move object (D = object) -------------------
; $04-$06 (24-bit X position) += sign-extended $18 (X speed);
; $07-$09 (24-bit Y position) -= sign-extended $1A (Y speed).
; C102A9 first does $1A -= $1C (byte), C102BD does $1A += $1C.
CODE_C102A9:
	moveq	#0, d3
	move.b	$1C(a5), d3			; LDA $1C : AND #$FF : EOR #$FFFF : INC
	neg.w	d3
	move.b	$1B(a5), d0
	lsl.w	#8, d0
	move.b	$1A(a5), d0
	add.w	d3, d0				; CLC : ADC $1A
	move.b	d0, $1A(a5)
	ror.w	#8, d0
	move.b	d0, $1B(a5)
	ror.w	#8, d0
	bra	CODE_C102D0			; CLC : BRA

CODE_C102BD:
	moveq	#0, d3
	move.b	$1C(a5), d3
	move.b	$1B(a5), d0
	lsl.w	#8, d0
	move.b	$1A(a5), d0
	add.w	d3, d0
	move.b	d0, $1A(a5)
	ror.w	#8, d0
	move.b	d0, $1B(a5)
	ror.w	#8, d0
	bra	CODE_C102D0

CODE_C102CD:					; REP #$21: carry clear
CODE_C102D0:
	move.b	$05(a5), d0			; LDA $04 (16)
	lsl.w	#8, d0
	move.b	$04(a5), d0
	move.b	$19(a5), d3
	lsl.w	#8, d3
	move.b	$18(a5), d3
	add.w	d3, d0				; ADC $18 (carry in = 0); X = carry out
	move.b	d0, $04(a5)			; (move.b / ror keep X)
	ror.w	#8, d0
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	#$00, d0			; SEP : LDA #$00
	tst.b	$19(a5)				; BIT $19 : BPL
	bpl.s	CODE_C102DF
	move.b	#$FF, d0			; DEC (keeps X, unlike subq)
CODE_C102DF:
	move.b	$06(a5), d3
	addx.b	d3, d0				; ADC $06 with carry from the low word
	move.b	d0, $06(a5)
	move.b	$08(a5), d0			; REP : LDA $07 (16)
	lsl.w	#8, d0
	move.b	$07(a5), d0
	move.b	$1B(a5), d3
	lsl.w	#8, d3
	move.b	$1A(a5), d3
	sub.w	d3, d0				; SEC : SBC $1A; X = borrow
	move.b	d0, $07(a5)
	ror.w	#8, d0
	move.b	d0, $08(a5)
	ror.w	#8, d0
	clr.b	(W+$00).w			; STZ.w $0000 (clr keeps X)
	tst.b	$1B(a5)				; BIT $1B : BPL
	bpl.s	CODE_C102F8
	move.b	#$FF, (W+$00).w			; DEC.w $0000
CODE_C102F8:
	move.b	(W+$00).w, d3
	move.b	$09(a5), d0
	subx.b	d3, d0				; SBC.w $0000 with borrow from the low word
	move.b	d0, $09(a5)
	rts					; PLP : RTL

; -- CODE_C10301: tile collision for the object at D ---------------------------
CODE_C10301:
	move.l	a5, -(sp)			; PHP : PHD
	clr.b	$25(a5)				; STZ $25
	move.w	a5, d1				; TDC : TAX -> X = D
	subi.w	#$8000, d1
	clr.w	d0				; LDA #$0000
	lea	(W).w, a5			; TCD
	bsr	CODE_C103DD
	bsr	CODE_C10318
	movea.l	(sp)+, a5			; PLD
	andi.w	#$00FF, d1			; PLP back to X8 clears X/Y high bytes
	andi.w	#$00FF, d2
	rts

; Local helper: a2 = Genesis address of DB=$80 : d2.w (Y-indexed operand base).
; Low RAM below $8000, bank $80 ROM from $8000. Keeps all data registers.
CODE_C10301_ypt:
	movea.w	d2, a2
	cmpi.w	#$8000, d2
	bhs.s	CODE_C10301_yrom
	adda.l	#W, a2
	rts
CODE_C10301_yrom:
	adda.l	#SNESROM+$10000, a2		; sign-extended d2 - $10000 + $10000
	rts

; -- CODE_C10318: vertical probes ----------------------------------------------
CODE_C10318:
	lea	(W).w, a4
	move.b	$09(a4,d1.w), d0		; LDA.w $0008,x (16)
	lsl.w	#8, d0
	move.b	$08(a4,d1.w), d0
	move.b	$22(a4,d1.w), d3
	lsl.w	#8, d3
	move.b	$21(a4,d1.w), d3
	cmp.w	d3, d0				; CMP.w $0021,x
	beq.s	CODE_C10326
	bpl.s	CODE_C1032C
	bra	CODE_C10392

CODE_C10326:
	move.b	$1B(a4,d1.w), d0		; LDA $1A,x (16)
	lsl.w	#8, d0
	move.b	$1A(a4,d1.w), d0
	tst.w	d0
	beq.s	CODE_C1032C
	bpl	CODE_C10392
CODE_C1032C:
	moveq	#$04, d2			; LDY #$0004
	move.b	$29(a4,d1.w), d0		; LDA $29,x : BEQ
	beq.s	CODE_C10338
	moveq	#$00, d2			; LDY #$0000
CODE_C10338:
	move.b	d2, (W+$06).w			; STY $06 (16)
	move.w	d2, d3
	lsr.w	#8, d3
	move.b	d3, (W+$07).w
	move.b	#$80, d0
	move.b	d0, (W+$08).w
	move.b	$24(a4,d1.w), d2		; LDY $23,x (16)
	lsl.w	#8, d2
	move.b	$23(a4,d1.w), d2
	bsr	CODE_C10301_ypt
	move.b	5(a2), d0			; LDA $0005,y : CLC : ADC $0007,y
	add.b	7(a2), d0
	move.b	d0, $28(a4,d1.w)
	move.b	4(a2), d0			; LDA $0004,y
	btst	#6, $14(a4,d1.w)		; BIT $14,x : BVC
	beq.s	CODE_C10353
	neg.b	d0				; EOR #$FF : INC
CODE_C10353:
	move.b	d0, $27(a4,d1.w)
	bsr	CODE_C1044D
	bne	CODE_C1038B
	lea	(W).w, a4
	clr.b	(W+$08).w			; STZ $08
	move.b	$24(a4,d1.w), d2
	lsl.w	#8, d2
	move.b	$23(a4,d1.w), d2
	bsr	CODE_C10301_ypt
	move.b	4(a2), d0
	btst	#6, $14(a4,d1.w)
	beq.s	CODE_C10368
	neg.b	d0
CODE_C10368:
	sub.b	6(a2), d0			; SEC : SBC $0006,y
	move.b	d0, $27(a4,d1.w)
	bsr	CODE_C1044D
	bne	CODE_C1038B
	lea	(W).w, a4
	move.b	$24(a4,d1.w), d2
	lsl.w	#8, d2
	move.b	$23(a4,d1.w), d2
	bsr	CODE_C10301_ypt
	move.b	4(a2), d0
	btst	#6, $14(a4,d1.w)
	beq.s	CODE_C1037F
	neg.b	d0
CODE_C1037F:
	add.b	6(a2), d0			; CLC : ADC $0006,y
	move.b	d0, $27(a4,d1.w)
	bsr	CODE_C1044D
	bne	CODE_C1038B
	rts

CODE_C1038B:
	lea	(W).w, a4
	move.b	#$02, d0
	or.b	$25(a4,d1.w), d0
	move.b	d0, $25(a4,d1.w)
	rts

CODE_C10392:
	move.b	$24(a4,d1.w), d2		; LDY $23,x (16)
	lsl.w	#8, d2
	move.b	$23(a4,d1.w), d2
	bsr	CODE_C10301_ypt
	move.b	5(a2), d0			; LDA $0005,y : SEC : SBC $0007,y
	sub.b	7(a2), d0
	move.b	d0, $28(a4,d1.w)
	move.b	4(a2), d0
	btst	#6, $14(a4,d1.w)
	beq.s	CODE_C103A9
	neg.b	d0
CODE_C103A9:
	add.b	6(a2), d0
	move.b	d0, $27(a4,d1.w)
	bsr	CODE_C1052A
	bne	CODE_C103D3
	lea	(W).w, a4
	move.b	$24(a4,d1.w), d2
	lsl.w	#8, d2
	move.b	$23(a4,d1.w), d2
	bsr	CODE_C10301_ypt
	move.b	$27(a4,d1.w), d0
	sub.b	6(a2), d0
	move.b	d0, $27(a4,d1.w)
	bsr	CODE_C1052A
	bne	CODE_C103D3
	lea	(W).w, a4
	move.b	$24(a4,d1.w), d2
	lsl.w	#8, d2
	move.b	$23(a4,d1.w), d2
	bsr	CODE_C10301_ypt
	move.b	$27(a4,d1.w), d0
	sub.b	6(a2), d0
	move.b	d0, $27(a4,d1.w)
	bsr	CODE_C1052A
	bne	CODE_C103D3
	rts

CODE_C103D3:					; not in any work unit (gap); hit above
	lea	(W).w, a4
	move.b	#$01, d0
	or.b	$25(a4,d1.w), d0
	move.b	d0, $25(a4,d1.w)
	rts

CODE_C103DA:
	rts					; SEP #$20 : RTS

; -- CODE_C103DD: horizontal probes --------------------------------------------
CODE_C103DD:
	lea	(W).w, a4
	move.b	$24(a4,d1.w), d2		; LDY $23,x (16)
	lsl.w	#8, d2
	move.b	$23(a4,d1.w), d2
	bsr	CODE_C10301_ypt
	move.b	$06(a4,d1.w), d0		; LDA $05,x (16)
	lsl.w	#8, d0
	move.b	$05(a4,d1.w), d0
	move.b	$20(a4,d1.w), d3
	lsl.w	#8, d3
	move.b	$1F(a4,d1.w), d3
	cmp.w	d3, d0				; CMP $1F,x
	beq.s	CODE_C103E9
	bpl.s	CODE_C103EF
	bra.s	CODE_C10401

CODE_C103E9:
	move.b	$19(a4,d1.w), d0		; LDA $18,x (16)
	lsl.w	#8, d0
	move.b	$18(a4,d1.w), d0
	tst.w	d0
	beq.s	CODE_C103DA
	bmi.s	CODE_C10401
CODE_C103EF:
	move.b	#$80, d0
	move.b	d0, (W+$08).w
	move.b	4(a2), d0			; LDA $0004,y : EOR #$FF : INC
	neg.b	d0
	add.b	6(a2), d0			; CLC : ADC $0006,y
	bra.s	CODE_C1040C

CODE_C10401:
	clr.b	(W+$08).w
	move.b	4(a2), d0
	sub.b	6(a2), d0
CODE_C1040C:
	move.b	d0, $27(a4,d1.w)
	move.b	5(a2), d0			; LDA $0005,y - $0007,y + 7
	sub.b	7(a2), d0
	addq.b	#$07, d0
	move.b	d0, $28(a4,d1.w)
	jsr	CODE_C105F0
	bne.s	CODE_C10440
	lea	(W).w, a4
	move.b	$24(a4,d1.w), d2
	lsl.w	#8, d2
	move.b	$23(a4,d1.w), d2
	bsr	CODE_C10301_ypt
	move.b	5(a2), d0
	move.b	d0, $28(a4,d1.w)
	jsr	CODE_C105F0
	bne.s	CODE_C10440
	lea	(W).w, a4
	move.b	$24(a4,d1.w), d2
	lsl.w	#8, d2
	move.b	$23(a4,d1.w), d2
	bsr	CODE_C10301_ypt
	move.b	5(a2), d0			; LDA $0005,y + $0007,y - $0008,y
	add.b	7(a2), d0
	sub.b	8(a2), d0
	move.b	d0, $28(a4,d1.w)
	jsr	CODE_C105F0
	bne.s	CODE_C10440
	rts

CODE_C10440:
	lea	(W).w, a4
	move.b	#$08, d0
	move.b	(W+$08).w, d2			; LDY $07 (16) : BMI
	lsl.w	#8, d2
	move.b	(W+$07).w, d2
	tst.w	d2
	bmi.s	CODE_C10448
	move.b	#$04, d0
CODE_C10448:
	or.b	$25(a4,d1.w), d0
	move.b	d0, $25(a4,d1.w)
	rts

; -- CODE_C1044D: probe the tile at ($27,x , $28,x + $06) ----------------------
; Returns Z clear when the tile handler reports a hit.
CODE_C1044D:
	lea	(W).w, a4
	move.b	$28(a4,d1.w), d0
	move.b	d0, -(sp)			; PHA
	add.b	(W+$06).w, d0			; CLC : ADC $06
	move.b	d0, $28(a4,d1.w)
	STW	d1, (W+$2C).w			; STX $2C
	jsr	CODE_C106CE
	LDW	(W+$2C).w, d1			; LDX $2C
	lea	(W).w, a4
	move.b	d0, $2B(a4,d1.w)
	andi.b	#$3F, d0
	add.b	d0, d0
	move.b	d0, (W+$10).w
	clr.b	(W+$11).w
	move.b	(sp)+, d0			; PLA
	move.b	d0, $28(a4,d1.w)
	moveq	#0, d1				; LDX $10 (16)
	move.b	(W+$10).w, d1
	move.w	d1, d3				; JSR (DATA_C10473,x)
	add.w	d3, d3
	lea	DATA_C10473_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.w	sr, -(sp)			; PHP
	LDW	(W+$2C).w, d1			; LDX $2C
	move.w	(sp)+, ccr			; PLP
	rts

CODE_C104F3:					; not in any work unit (gap)
	bra.s	CODE_C104F3			; BRA self: infinite loop in the original

CODE_C104F5:
	move.b	#$00, d0
	rts

; CODE_C104F8 / C10506: not in any work unit (gap). Tile-table entries 54/55.
CODE_C104F8:
	LDW	(W+$2C).w, d1			; REP : LDX $2C
	LDW	(W+$D2).w, d0			; LDA.w $00D2 : LSR : BCC
	lsr.w	#1, d0
	bcc	CODE_C1051B
	lea	(W).w, a4
	move.b	$06(a4,d1.w), d3		; INC.b $05,x (16)
	lsl.w	#8, d3
	move.b	$05(a4,d1.w), d3
	addq.w	#1, d3
	move.b	d3, $05(a4,d1.w)
	lsr.w	#8, d3
	move.b	d3, $06(a4,d1.w)
	bra	CODE_C1051B

CODE_C10506:
	LDW	(W+$2C).w, d1
	LDW	(W+$D2).w, d0
	lsr.w	#1, d0
	bcc	CODE_C1051B
	lea	(W).w, a4
	move.b	$06(a4,d1.w), d3		; DEC.b $05,x (16)
	lsl.w	#8, d3
	move.b	$05(a4,d1.w), d3
	subq.w	#1, d3
	move.b	d3, $05(a4,d1.w)
	lsr.w	#8, d3
	move.b	d3, $06(a4,d1.w)
	bra	CODE_C1051B

CODE_C10514:
	addq.b	#1, (W+$0BE7).w
CODE_C10517:
	LDW	(W+$2C).w, d1			; LDX $2C
CODE_C1051B:
	lea	(W).w, a4
	move.b	$09(a4,d1.w), d0		; LDA $08,x (16)
	lsl.w	#8, d0
	move.b	$08(a4,d1.w), d0
	LDW	(W+$06).w, d3
	add.w	d3, d0				; CLC : ADC $06
	LDW	(W+$0E).w, d3
	sub.w	d3, d0				; SEC : SBC $0E
	move.b	d0, $08(a4,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a4,d1.w)
	ror.w	#8, d0
	move.b	#$01, d0			; SEP : LDA #$01
	rts

; -- CODE_C1052A: probe the tile at ($27,x , $28,x) -----------------------------
CODE_C1052A:
	STW	d1, (W+$2C).w			; STX $2C
	jsr	CODE_C106CE
	LDW	(W+$2C).w, d1
	lea	(W).w, a4
	move.b	d0, $2B(a4,d1.w)
	andi.b	#$3F, d0
	add.b	d0, d0
	move.b	d0, (W+$10).w
	clr.b	(W+$11).w
	moveq	#0, d1				; LDX $10 (16)
	move.b	(W+$10).w, d1
	move.w	d1, d3				; JSR (DATA_C10545,x)
	add.w	d3, d3
	lea	DATA_C10545_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.w	sr, -(sp)			; PHP
	LDW	(W+$2C).w, d1			; LDX $2C
	move.w	(sp)+, ccr			; PLP
	rts

DATA_C10473_68k:
	dc.l	CODE_C104F5, CODE_C104F3, CODE_C104F3, CODE_C104F3
	dc.l	CODE_C104F3, CODE_C104F3, CODE_C104F3, CODE_C104F3
	dc.l	CODE_C104F3, CODE_C104F3, CODE_C104F3, CODE_C104F5
	dc.l	CODE_C104F5, CODE_C104F5, CODE_C104F5, CODE_C10517
	dc.l	CODE_C104F3, CODE_C104F3, CODE_C104F3, CODE_C104F3
	dc.l	CODE_C104F3, CODE_C104F3, CODE_C104F3, CODE_C104F3
	dc.l	CODE_C104F3, CODE_C104F3, CODE_C104F3, CODE_C104F3
	dc.l	CODE_C104F3, CODE_C104F3, CODE_C104F3, CODE_C104F3
	dc.l	CODE_C104F3, CODE_C104F3, CODE_C104F3, CODE_C104F3
	dc.l	CODE_C104F3, CODE_C104F3, CODE_C104F3, CODE_C104F3
	dc.l	CODE_C104F3, CODE_C104F3, CODE_C104F3, CODE_C104F3
	dc.l	CODE_C104F3, CODE_C104F3, CODE_C104F3, CODE_C104F3
	dc.l	CODE_C104F3, CODE_C10517, CODE_C10514, CODE_C10517
	dc.l	CODE_C10517, CODE_C10517, CODE_C104F8, CODE_C10506
	dc.l	CODE_C10517, CODE_C10517, CODE_C10517, CODE_C10517
	dc.l	CODE_C10517, CODE_C10517, CODE_C10517, CODE_C10517

DATA_C10545_68k:
	dc.l	CODE_C105C5, CODE_C104F3, CODE_C104F3, CODE_C104F3
	dc.l	CODE_C104F3, CODE_C104F3, CODE_C104F3, CODE_C104F3
	dc.l	CODE_C104F3, CODE_C104F3, CODE_C104F3, CODE_C105C5
	dc.l	CODE_C105C5, CODE_C105C5, CODE_C105C5, CODE_C105C5
	dc.l	CODE_C104F3, CODE_C104F3, CODE_C104F3, CODE_C104F3
	dc.l	CODE_C104F3, CODE_C104F3, CODE_C104F3, CODE_C104F3
	dc.l	CODE_C104F3, CODE_C104F3, CODE_C104F3, CODE_C104F3
	dc.l	CODE_C104F3, CODE_C104F3, CODE_C104F3, CODE_C104F3
	dc.l	CODE_C104F3, CODE_C104F3, CODE_C104F3, CODE_C104F3
	dc.l	CODE_C104F3, CODE_C104F3, CODE_C104F3, CODE_C104F3
	dc.l	CODE_C104F3, CODE_C104F3, CODE_C104F3, CODE_C104F3
	dc.l	CODE_C104F3, CODE_C104F3, CODE_C104F3, CODE_C104F3
	dc.l	CODE_C104F3, CODE_C105DC, CODE_C105DC, CODE_C105DC
	dc.l	CODE_C105DC, CODE_C105DC, CODE_C105DC, CODE_C105DC
	dc.l	CODE_C105DC, CODE_C105DC, CODE_C105DC, CODE_C105DC
	dc.l	CODE_C105C8, CODE_C105DC, CODE_C105DC, CODE_C105DC
