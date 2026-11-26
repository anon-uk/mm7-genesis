; ---------------------------------------------------------------------------
; unit107: bank C0 stage tilemap setup + scrolling column/row refresh
; (CODE_C0274D .. CODE_C02AA7). Translated from build/work/unit107.txt.
; D-relative code with D=???? (scroll structs at $1DC0 / $1E10) uses a5 and
; byte-wise 16-bit accesses (alignment not assumed).
; ---------------------------------------------------------------------------

; Local helper: a0 = Genesis address of SNES $7E:d3.w. Clobbers d3.
CODE_C0274D_p7e:
	andi.l	#$0000FFFF, d3
	eori.w	#$8000, d3			; $7E:xxxx -> $FF0000 + (xxxx ^ $8000)
	movea.l	d3, a0
	adda.l	#WRAM7E, a0
	rts

; -- CODE_C0274D: set up the two BG tilemap scroll structs for stage $0B73 ----
CODE_C0274D:
	move.w	#$2000, d0
	STW	d0, (W+$1DCA).w
	move.w	#$5000, d0
	STW	d0, (W+$1DCC).w
	move.w	#$2400, d0
	STW	d0, (W+$1E1A).w
	move.w	#$5800, d0
	STW	d0, (W+$1E1C).w
	move.b	(W+$0B74).w, d0			; LDA $0B73 (16)
	lsl.w	#8, d0
	move.b	(W+$0B73).w, d0
	move.w	d0, d3
	add.w	d0, d0				; ASL
	add.w	d3, d0				; CLC : ADC $0B73
	andi.w	#$00FF, d0
	move.w	d0, d1				; TAX (X8; high byte already 0)
	lea	DATA_8091CD, a0
	move.b	1(a0,d1.w), d0			; LDA DATA_8091CD,x (16)
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	move.b	d0, (W+$E7).w			; STA $E7 (odd)
	ror.w	#8, d0
	move.b	d0, (W+$E8).w
	ror.w	#8, d0
	lea	DATA_8091F7, a1
	move.b	1(a1,d1.w), d0			; LDA DATA_8091F7,x (16)
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	STW	d0, (W+$EA).w
	move.b	2(a0,d1.w), d0			; SEP : LDA DATA_8091CD+2,x
	move.b	d0, (W+$E9).w
	move.b	2(a1,d1.w), d0			; LDA DATA_8091F7+2,x
	move.b	d0, (W+$EC).w
	move.b	(W+$0B73).w, d0			; LDA $0B73 (8)
	add.b	d0, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX (X8)
	move.w	#$2000, d0			; REP : LDA #$2000
	STW	d0, (W+$14).w
	lea	DATA_809195, a0
	move.b	1(a0,d1.w), d0			; LDA DATA_809195,x (16)
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STW	d0, (W+$10).w
	jsr	CODE_C0267D			; SEP : JSR
	move.b	(W+$0B73).w, d0
	add.b	d0, d0
	moveq	#0, d1
	move.b	d0, d1
	move.w	#$2400, d0
	STW	d0, (W+$14).w
	lea	DATA_8091B1, a0
	move.b	1(a0,d1.w), d0			; LDA DATA_8091B1,x (16)
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STW	d0, (W+$10).w
	jsr	CODE_C0267D
	rts

; -- CODE_C027B6: refresh a column/row when the scroll moved (D = struct) ------
CODE_C027B6:
	move.b	$06(a5), d0			; REP #$30 : LDA $05 (16)
	lsl.w	#8, d0
	move.b	$05(a5), d0
	move.b	$20(a5), d3
	lsl.w	#8, d3
	move.b	$1F(a5), d3
	cmp.w	d3, d0				; CMP $1F
	beq.s	CODE_C027C8
	bmi.s	CODE_C027C5
	bsr	CODE_C028BC
	bra.s	CODE_C027C8

CODE_C027C5:
	bsr	CODE_C028EC
CODE_C027C8:
	move.b	$09(a5), d0			; LDA $08 (16)
	lsl.w	#8, d0
	move.b	$08(a5), d0
	move.b	$22(a5), d3
	lsl.w	#8, d3
	move.b	$21(a5), d3
	cmp.w	d3, d0				; CMP $21
	beq.s	CODE_C027D8
	bmi.s	CODE_C027D5
	bsr	CODE_C029DC
	bra.s	CODE_C027D8

CODE_C027D5:
	bsr	CODE_C02A0C
CODE_C027D8:
	andi.w	#$00FF, d1			; SEP #$30 clears X/Y high bytes
	andi.w	#$00FF, d2
	rts

; -- CODE_C02800: redraw the whole screen of scroll struct $1DC0 --------------
CODE_C02800:
	move.l	a5, -(sp)			; PHP : PHD
	lea	(W+$1DC0).w, a5			; REP #$30 : LDA #$1DC0 : TCD
	move.w	#$0080, d0
	STW	d0, $18(a5)
	move.w	#$0080, d0
	STW	d0, $16(a5)
	move.w	#$0040, d0
	STW	d0, $1A(a5)
	move.w	#$008C, d0
	STW	d0, $1C(a5)
	move.b	$06(a5), d0			; LDA $05
	lsl.w	#8, d0
	move.b	$05(a5), d0
	STW	d0, $0E(a5)			; STA $0E
	LDW	$08(a5), d0			; LDA $08
	STW	d0, $10(a5)			; STA $10
	move.b	$06(a5), d0			; LDA $05
	lsl.w	#8, d0
	move.b	$05(a5), d0
	subi.w	#$0100, d0			; SEC : SBC #$0100
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	subi.w	#$0010, d0			; SEC : SBC #$0010
	move.b	d0, $1F(a5)
	ror.w	#8, d0
	move.b	d0, $20(a5)
	ror.w	#8, d0
	move.w	#$0004, d2			; LDY #$0004
CODE_C02835:
	move.w	#$0004, d1			; LDX #$0004
CODE_C02838:
	move.w	d1, -(sp)			; PHX
	move.w	d2, -(sp)			; PHY
	bsr	CODE_C028BC
	move.w	(sp)+, d2			; PLY
	move.w	(sp)+, d1			; PLX
	move.b	$06(a5), d0			; LDA $05 : CLC : ADC #$0010
	lsl.w	#8, d0
	move.b	$05(a5), d0
	addi.w	#$0010, d0
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	subq.w	#1, d1				; DEX
	bpl.s	CODE_C02838
	jsr	CODE_C00114
	subq.w	#1, d2				; DEY
	bne.s	CODE_C02835
	bsr	CODE_C028BC
	LDW	$0E(a5), d0			; LDA $0E
	move.b	d0, $05(a5)			; STA $05
	ror.w	#8, d0
	move.b	d0, $06(a5)
	move.b	d0, $20(a5)			; STA $1F
	ror.w	#8, d0
	move.b	d0, $1F(a5)
	STW	d0, (W+$00AE).w			; STA $00AE
	LDW	$10(a5), d0			; LDA $10
	STW	d0, $08(a5)			; STA $08
	move.b	d0, $21(a5)			; STA $21
	ror.w	#8, d0
	move.b	d0, $22(a5)
	ror.w	#8, d0
	STW	d0, (W+$00B0).w			; STA $00B0
	movea.l	(sp)+, a5			; PLD
	andi.w	#$00FF, d1			; PLP back to X8
	andi.w	#$00FF, d2
	rts

; -- CODE_C028BC: scrolled right: draw the column entering on the right --------
CODE_C028BC:
	move.b	$20(a5), d0			; LDA $1F
	lsl.w	#8, d0
	move.b	$1F(a5), d0
	andi.w	#$FFF0, d0
	STW	d0, (W+$0000).w
	move.b	$06(a5), d0			; LDA $05
	lsl.w	#8, d0
	move.b	$05(a5), d0
	andi.w	#$FFF0, d0
	LDW	(W+$0000).w, d3
	cmp.w	d3, d0				; CMP $0000
	beq.s	CODE_C028EB
	move.b	$06(a5), d0			; LDA $05 : CLC : ADC #$0100
	lsl.w	#8, d0
	move.b	$05(a5), d0
	addi.w	#$0100, d0
	andi.w	#$FFF0, d0
	STW	d0, (W+$0000).w
	move.b	$09(a5), d0			; LDA $08
	lsl.w	#8, d0
	move.b	$08(a5), d0
	andi.w	#$FFF0, d0
	STW	d0, (W+$0002).w
	move.w	#$000F, d0
	STW	d0, (W+$0004).w
	bsr	CODE_C02A38
CODE_C028EB:
	rts

; -- CODE_C028EC: scrolled left: draw the column entering on the left ----------
CODE_C028EC:
	move.b	$20(a5), d0			; LDA $1F
	lsl.w	#8, d0
	move.b	$1F(a5), d0
	andi.w	#$FFF0, d0
	STW	d0, (W+$0000).w
	move.b	$06(a5), d0			; LDA $05
	lsl.w	#8, d0
	move.b	$05(a5), d0
	andi.w	#$FFF0, d0
	LDW	(W+$0000).w, d3
	cmp.w	d3, d0
	beq.s	CODE_C02917
	move.b	$06(a5), d0			; LDA $05
	lsl.w	#8, d0
	move.b	$05(a5), d0
	andi.w	#$FFF0, d0
	STW	d0, (W+$0000).w
	move.b	$09(a5), d0			; LDA $08
	lsl.w	#8, d0
	move.b	$08(a5), d0
	andi.w	#$FFF0, d0
	STW	d0, (W+$0002).w
	move.w	#$000F, d0
	STW	d0, (W+$0004).w
	bsr	CODE_C02A38
CODE_C02917:
	rts

; -- CODE_C029DC: scrolled down: draw the row entering at the bottom -----------
CODE_C029DC:
	move.b	$22(a5), d0			; LDA $21
	lsl.w	#8, d0
	move.b	$21(a5), d0
	andi.w	#$FFF0, d0
	STW	d0, (W+$0000).w
	move.b	$09(a5), d0			; LDA $08
	lsl.w	#8, d0
	move.b	$08(a5), d0
	andi.w	#$FFF0, d0
	LDW	(W+$0000).w, d3
	cmp.w	d3, d0
	beq.s	CODE_C02A0B
	move.b	$06(a5), d0			; LDA $05
	lsl.w	#8, d0
	move.b	$05(a5), d0
	andi.w	#$FFF0, d0
	STW	d0, (W+$0000).w
	move.b	$09(a5), d0			; LDA $08 : CLC : ADC #$00E0
	lsl.w	#8, d0
	move.b	$08(a5), d0
	addi.w	#$00E0, d0
	andi.w	#$FFF0, d0
	STW	d0, (W+$0002).w
	move.w	#$0011, d0
	STW	d0, (W+$0004).w
	jsr	CODE_C02B00
CODE_C02A0B:
	rts

; -- CODE_C02A0C: scrolled up: draw the row entering at the top ----------------
CODE_C02A0C:
	move.b	$22(a5), d0			; LDA $21
	lsl.w	#8, d0
	move.b	$21(a5), d0
	andi.w	#$FFF0, d0
	STW	d0, (W+$0000).w
	move.b	$09(a5), d0			; LDA $08
	lsl.w	#8, d0
	move.b	$08(a5), d0
	andi.w	#$FFF0, d0
	LDW	(W+$0000).w, d3
	cmp.w	d3, d0
	beq.s	CODE_C02A37
	move.b	$06(a5), d0			; LDA $05
	lsl.w	#8, d0
	move.b	$05(a5), d0
	andi.w	#$FFF0, d0
	STW	d0, (W+$0000).w
	move.b	$09(a5), d0			; LDA $08
	lsl.w	#8, d0
	move.b	$08(a5), d0
	andi.w	#$FFF0, d0
	STW	d0, (W+$0002).w
	move.w	#$0011, d0
	STW	d0, (W+$0004).w
	jsr	CODE_C02B00
CODE_C02A37:
	rts

; -- CODE_C02A38: queue a vertical strip of 16x16 blocks (count $0004) ---------
; $0000 = X pixel, $0002 = Y pixel, $0004 = block count.
CODE_C02A38:
	move.b	$0B(a5), d0			; LDA $0A
	lsl.w	#8, d0
	move.b	$0A(a5), d0
	STW	d0, (W+$0010).w
	move.b	$0D(a5), d0			; LDA $0C
	lsl.w	#8, d0
	move.b	$0C(a5), d0
	STW	d0, (W+$0014).w
CODE_C02A42:
	move.l	a5, -(sp)			; PHD
	lea	(W).w, a5			; LDA #$0000 : TCD
	move.b	#$7E, d0			; SEP : PHB : LDA #$7E : PHA : PLB (DB tracked)
CODE_C02A4E:
	LDW	(W+$02).w, d0			; REP #$21 : LDA $02
	addi.w	#$0100, d0			; ADC #$0100 (carry clear)
	andi.w	#$FF00, d0
	STW	d0, (W+$0E).w
	LDW	(W+$02).w, d3
	sub.w	d3, d0				; SEC : SBC $02
	lsr.w	#4, d0
	LDW	(W+$04).w, d3
	cmp.w	d3, d0				; CMP $04 / BCS
	bhs.s	CODE_C02A79
	STW	d0, (W+$0E).w
	LDW	(W+$04).w, d0			; LDA $04 : SEC : SBC $0E
	LDW	(W+$0E).w, d3
	sub.w	d3, d0
	move.w	d0, -(sp)			; PHA
	LDW	(W+$0E).w, d0
	STW	d0, (W+$04).w
	bsr	CODE_C02A7F
	move.w	(sp)+, d0			; PLA
	STW	d0, (W+$04).w
	bra	CODE_C02A4E

CODE_C02A79:
	bsr	CODE_C02A7F
	movea.l	(sp)+, a5			; PLB : PLD
	rts

; -- CODE_C02A7F: write one strip header + 16x16 block tile words to the
; $7E:E000 VRAM-update buffer (DB=$7E, D=0) --------------------------------
CODE_C02A7F:
	move.b	(W+$CE).w, d0			; LDA $CD
	lsl.w	#8, d0
	move.b	(W+$CD).w, d0
	addi.w	#$E000, d0			; CLC : ADC #$E000
	STW	d0, (W+$18).w
	LDW	(W+$04).w, d0			; LDA $04
	move.w	d0, d1				; TAX
	lsl.w	#2, d0				; ASL : ASL (X = carry out)
	moveq	#$04, d3
	addx.w	d3, d0				; ADC #$0004
	LDW	(W+$18).w, d3			; (LDW keeps X)
	addx.w	d3, d0				; ADC $18
	STW	d0, (W+$1C).w
	move.w	#$0081, d0			; LDA #$0081
	LDW	(W+$18).w, d3			; STA ($18)
	bsr	CODE_C0274D_p7e
	move.b	d0, (a0)
	clr.b	1(a0)
	LDW	(W+$1C).w, d3			; STA ($1C)
	bsr	CODE_C0274D_p7e
	move.b	d0, (a0)
	clr.b	1(a0)
	LDW	(W+$18).w, d3			; INC $18
	addq.w	#1, d3
	STW	d3, (W+$18).w
	LDW	(W+$1C).w, d3			; INC $1C
	addq.w	#1, d3
	STW	d3, (W+$1C).w
	move.w	#$0001, d0
	STW	d0, (W+$0006).w			; STA.w $0006
	jsr	CODE_C02C20			; (X = $04 must come back as on the SNES)
CODE_C02AA7:
	LDW	(W+$00).w, d0			; LDA $00 : AND #$00F0 : LSR x4
	andi.w	#$00F0, d0
	lsr.w	#4, d0
	STW	d0, (W+$0E).w
	LDW	(W+$02).w, d0			; LDA $02 : AND #$00F0
	andi.w	#$00F0, d0
	LDW	(W+$0E).w, d3
	add.w	d3, d0				; CLC : ADC $0E
	add.w	d0, d0				; ASL
	move.w	d0, d2				; TAY
	LDW	(W+$20).w, d3			; LDA ($20),y  (bank $7E)
	add.w	d2, d3
	bsr	CODE_C0274D_p7e
	move.b	1(a0), d0
	lsl.w	#8, d0
	move.b	(a0), d0
	lsl.w	#3, d0				; ASL x3
	move.w	d0, d2				; TAY
	moveq	#0, d0				; [$E7] long pointer + Y
	move.b	(W+$E9).w, d0
	swap	d0
	move.b	(W+$E8).w, d0
	lsl.w	#8, d0
	move.b	(W+$E7).w, d0
	moveq	#0, d3
	move.w	d2, d3
	add.l	d3, d0
	jsr	GenSnesPtr
	movea.l	a0, a1				; a1 = [$E7],y source
	move.b	1(a1), d0			; LDA [$E7],y
	lsl.w	#8, d0
	move.b	(a1), d0
	LDW	(W+$18).w, d3			; STA ($18)
	bsr	CODE_C0274D_p7e
	move.b	d0, (a0)
	move.w	d0, d4
	lsr.w	#8, d4
	move.b	d4, 1(a0)
	LDW	(W+$18).w, d3			; INC $18 : INC $18
	addq.w	#2, d3
	STW	d3, (W+$18).w
	move.b	3(a1), d0			; INY x2 : LDA [$E7],y
	lsl.w	#8, d0
	move.b	2(a1), d0
	LDW	(W+$1C).w, d3			; STA ($1C)
	bsr	CODE_C0274D_p7e
	move.b	d0, (a0)
	move.w	d0, d4
	lsr.w	#8, d4
	move.b	d4, 1(a0)
	LDW	(W+$1C).w, d3			; INC $1C : INC $1C
	addq.w	#2, d3
	STW	d3, (W+$1C).w
	move.b	5(a1), d0			; INY x2 : LDA [$E7],y
	lsl.w	#8, d0
	move.b	4(a1), d0
	LDW	(W+$18).w, d3			; STA ($18)
	bsr	CODE_C0274D_p7e
	move.b	d0, (a0)
	move.w	d0, d4
	lsr.w	#8, d4
	move.b	d4, 1(a0)
	LDW	(W+$18).w, d3			; INC $18 : INC $18
	addq.w	#2, d3
	STW	d3, (W+$18).w
	move.b	7(a1), d0			; INY x2 : LDA [$E7],y
	lsl.w	#8, d0
	move.b	6(a1), d0
	addq.w	#6, d2				; Y after the three INY pairs
	LDW	(W+$1C).w, d3			; STA ($1C)
	bsr	CODE_C0274D_p7e
	move.b	d0, (a0)
	move.w	d0, d4
	lsr.w	#8, d4
	move.b	d4, 1(a0)
	LDW	(W+$1C).w, d3			; INC $1C : INC $1C
	addq.w	#2, d3
	STW	d3, (W+$1C).w
	LDW	(W+$02).w, d0			; LDA $02 : CLC : ADC #$0010
	addi.w	#$0010, d0
	STW	d0, (W+$02).w
	subq.w	#1, d1				; DEX
	bne	CODE_C02AA7
	move.b	(W+$CE).w, d3			; (operand $CD loaded first)
	lsl.w	#8, d3
	move.b	(W+$CD).w, d3
	LDW	(W+$04).w, d0			; LDA $04 (ror keeps X)
	lsl.w	#3, d0				; ASL x3: X = carry out
	addx.w	d3, d0				; ADC $CD
	moveq	#$08, d3
	addx.w	d3, d0				; ADC #$0008
	move.b	d0, (W+$CD).w			; STA $CD
	ror.w	#8, d0
	move.b	d0, (W+$CE).w
	ror.w	#8, d0
	rts
