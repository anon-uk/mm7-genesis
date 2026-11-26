; ---------------------------------------------------------------------------
; unit106: bank C0 camera/scroll target helpers (D = $1E10) and stage
; tilemap/metatile builders (CODE_C02498 .. CODE_C0274C).
; Translated from build/work/unit106.txt.
; With D = $1E10, a5 = W+$1E10 (even), so dp $xx is at an even Genesis address
; exactly when $xx is even. Odd 16-bit fields use byte moves.
; ---------------------------------------------------------------------------

; -- 68k copies of the dispatch tables (originals stay in ROM for data reads).
; Named per routine (not DATA_xxxx_68k) because unit105 dispatches through the
; same tables and may define its own copies.
CODE_C0249A_tbl:				; DATA_C02480
	dc.l	CODE_C027B6, CODE_C027B6, CODE_C027B6, CODE_C027B6
	dc.l	CODE_C027B6, CODE_C027B6, CODE_C027B6, CODE_C027DB
	dc.l	CODE_C027B6, CODE_C027B6, CODE_C027B6, CODE_C027B6
CODE_C025C2_tbl:				; DATA_C02468
	dc.l	CODE_C02498, CODE_C024D4, CODE_C024E7, CODE_C024F8
	dc.l	CODE_C0251B, CODE_C02530, CODE_C0254F, CODE_C025FB
	dc.l	CODE_C025FB, CODE_C02561, CODE_C02573, CODE_C0258B

; -- CODE_C02498 (A16 X8, D=$1E10) ---------------------------------------------
CODE_C02498:
	moveq	#$03, d1			; LDX #$03
CODE_C0249A:
	move.b	$06(a5), d0			; LDA $05 (16)
	lsl.w	#8, d0
	move.b	$05(a5), d0
	addi.w	#$0010, d0			; CLC : ADC #$0010
	move.b	d0, $05(a5)			; STA $05
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	move.w	d1, -(sp)			; PHX
	move.b	$03(a5), d1			; LDX $03 (X8, high byte stays 0)
	move.w	d1, d3				; JSR (DATA_C02480,x)
	add.w	d3, d3
	lea	CODE_C0249A_tbl, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.w	(sp)+, d1			; PLX
	subq.b	#1, d1				; DEX
	bne	CODE_C0249A
	move.b	$06(a5), d0			; LDA $05 (16)
	lsl.w	#8, d0
	move.b	$05(a5), d0
	move.b	$2C(a5), d3			; CMP $2B : BMI
	lsl.w	#8, d3
	move.b	$2B(a5), d3
	cmp.w	d3, d0
	bmi	CODE_C024CB
	move.b	$2B(a5), d0			; LDA $2B
	move.b	$2C(a5), d3
	move.b	d0, $05(a5)			; STA $05
	move.b	d3, $06(a5)
	lsl.w	#8, d3
	move.b	d0, d3
	move.w	d3, d0
	move.b	$2E(a5), d0			; LDA $2D (16)
	lsl.w	#8, d0
	move.b	$2D(a5), d0
	STW	d0, $08(a5)			; STA $08
	move.b	$03(a5), d0			; SEP : LDA $03
	move.b	d0, $01(a5)			; STA $01
	move.b	#$02, d0			; LDA #$02 : TSB $00BA
	or.b	d0, (W+$00BA).w
CODE_C024CB:
	move.b	$06(a5), d0			; LDA $05 (16)
	lsl.w	#8, d0
	move.b	$05(a5), d0
	move.b	d0, $1F(a5)			; STA $1F
	ror.w	#8, d0
	move.b	d0, $20(a5)
	ror.w	#8, d0
	LDW	$08(a5), d0			; LDA $08
	move.b	d0, $21(a5)			; STA $21
	ror.w	#8, d0
	move.b	d0, $22(a5)
	ror.w	#8, d0
	rts

; -- CODE_C024D4 (A16 X8, D=$1E10) ---------------------------------------------
CODE_C024D4:
	move.b	(W+$1DC6).w, d0			; LDA $1DC5 (16)
	lsl.w	#8, d0
	move.b	(W+$1DC5).w, d0
	lsr.w	#1, d0				; LSR
	move.b	$28(a5), d3			; CLC : ADC $27
	lsl.w	#8, d3
	move.b	$27(a5), d3
	add.w	d3, d0
	move.b	d0, $05(a5)			; STA $05
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	LDW	(W+$1DC8).w, d0			; LDA $1DC8
	lsr.w	#1, d0				; LSR
	move.b	$2A(a5), d3			; CLC : ADC $29
	lsl.w	#8, d3
	move.b	$29(a5), d3
	add.w	d3, d0
	STW	d0, $08(a5)			; STA $08
	rts

; -- CODE_C02530 (A16, X16 inside, D=$1E10) ------------------------------------
CODE_C02530:
	move.b	$34(a5), d1			; REP #$10 : LDX $33 (16)
	lsl.w	#8, d1
	move.b	$33(a5), d1
	lea	(W).w, a4
	move.b	(W+$1DC6).w, d0			; LDA $1DC5 (16)
	lsl.w	#8, d0
	move.b	(W+$1DC5).w, d0
	move.b	$06(a4,d1.w), d3		; SEC : SBC $0005,x
	lsl.w	#8, d3
	move.b	$05(a4,d1.w), d3
	sub.w	d3, d0
	move.b	$28(a5), d3			; CLC : ADC $27
	lsl.w	#8, d3
	move.b	$27(a5), d3
	add.w	d3, d0
	move.b	d0, $05(a5)			; STA $05
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	LDW	(W+$1DC8).w, d0			; LDA $1DC8
	move.b	$09(a4,d1.w), d3		; SEC : SBC $0008,x
	lsl.w	#8, d3
	move.b	$08(a4,d1.w), d3
	sub.w	d3, d0
	move.b	$2A(a5), d3			; CLC : ADC $29
	lsl.w	#8, d3
	move.b	$29(a5), d3
	add.w	d3, d0
	STW	d0, $08(a5)			; STA $08
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

; -- CODE_C02594 (A8 X8, D=0): load stage scroll limits ------------------------
CODE_C02594:
	move.b	(W+$0B73).w, d0			; LDA $0B73
	lsl.b	#1, d0				; ASL
	move.b	d0, d1				; TAX (X8)
	move.b	(W+$0B7F).w, d0			; LDA $0B7F
	lsl.b	#1, d0				; ASL
	lsl.b	#1, d0				; ASL (carry -> X)
	move.b	(W+$0B7F).w, d3
	addx.b	d3, d0				; ADC $0B7F (carry from ASL)
	andi.w	#$00FF, d0			; REP #$21 : AND #$00FF
	lea	DATA_80FBBC, a0
	move.b	1(a0,d1.w), d3			; ADC DATA_80FBBC,x (carry 0)
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	add.w	d3, d0
	move.b	d0, d1				; TAX (X8: low byte only)
	move.b	1(a0,d1.w), d0			; LDA DATA_80FBBC,x
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	move.b	d0, (W+$1E37).w			; STA $1E37
	ror.w	#8, d0
	move.b	d0, (W+$1E38).w
	move.b	3(a0,d1.w), d0			; LDA DATA_80FBBC+$02,x
	lsl.w	#8, d0
	move.b	2(a0,d1.w), d0
	move.b	d0, (W+$1E39).w			; STA $1E39
	ror.w	#8, d0
	move.b	d0, (W+$1E3A).w
	ror.w	#8, d0
	move.b	4(a0,d1.w), d0			; SEP : LDA DATA_80FBBC+$04,x
	move.b	d0, (W+$1E11).w			; STA $1E11
	clr.b	(W+$1E12).w			; STZ $1E12
	rts

; -- CODE_C025C2 (D=1E10 inside) ----------------------------------------------
CODE_C025C2:
	move.l	a5, -(sp)			; PHD
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.w	#$1E10, d0			; LDA #$1E10 : TCD
	lea	(W+$1E10).w, a5
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3				; JSR (DATA_C02468,x)
	add.w	d3, d3
	lea	CODE_C025C2_tbl, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	$01(a5), d1			; LDX $01
	move.b	d1, $03(a5)			; STX $03
	moveq	#$00, d1			; LDX #$00
	move.b	d1, $01(a5)			; STX $01
	move.b	$06(a5), d0			; LDA $05 (16)
	lsl.w	#8, d0
	move.b	$05(a5), d0
	move.b	d0, $2B(a5)			; STA $2B
	ror.w	#8, d0
	move.b	d0, $2C(a5)
	ror.w	#8, d0
	move.b	$03(a5), d1			; LDX $03
	cmpi.b	#$16, d1			; CPX #$16
	bne	CODE_C025E8
	subi.w	#$0200, d0			; SEC : SBC #$0200
	bra	CODE_C025EC
CODE_C025E8:
	subi.w	#$0140, d0			; SEC : SBC #$0140
CODE_C025EC:
	move.b	d0, $05(a5)			; STA $05
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	LDW	$08(a5), d0			; LDA $08
	move.b	d0, $2D(a5)			; STA $2D
	ror.w	#8, d0
	move.b	d0, $2E(a5)
	ror.w	#8, d0
	move.b	#$02, d0			; SEP : LDA #$02 : TRB $00BA
	move.b	d0, d3
	not.b	d3
	and.b	d3, (W+$00BA).w
	movea.l	(sp)+, a5			; PLD
	rts

; -- CODE_C0260E (A16 X8, D=$1E10): limit $05/$08 to within 14 of $1F/$21 ------
CODE_C0260E:
	move.b	$06(a5), d0			; LDA $05
	lsl.w	#8, d0
	move.b	$05(a5), d0
	move.b	$20(a5), d3			; SEC : SBC $1F
	lsl.w	#8, d3
	move.b	$1F(a5), d3
	sub.w	d3, d0
	beq	CODE_C02631
	bmi	CODE_C02624
	cmpi.w	#$000F, d0			; CMP #$000F : BMI
	bmi	CODE_C02631
	move.b	$20(a5), d0			; LDA $1F
	lsl.w	#8, d0
	move.b	$1F(a5), d0
	addi.w	#$000E, d0			; CLC : ADC #$000E
	bra	CODE_C0262F
CODE_C02624:
	cmpi.w	#$FFF1, d0			; CMP #$FFF1 : BPL
	bpl	CODE_C02631
	move.b	$20(a5), d0			; LDA $1F
	lsl.w	#8, d0
	move.b	$1F(a5), d0
	subi.w	#$000E, d0			; SEC : SBC #$000E
CODE_C0262F:
	move.b	d0, $05(a5)			; STA $05
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
CODE_C02631:
	LDW	$08(a5), d0			; LDA $08
	move.b	$22(a5), d3			; SEC : SBC $21
	lsl.w	#8, d3
	move.b	$21(a5), d3
	sub.w	d3, d0
	beq	CODE_C02654
	bmi	CODE_C02647
	cmpi.w	#$000F, d0			; CMP #$000F : BMI
	bmi	CODE_C02654
	move.b	$22(a5), d0			; LDA $21
	lsl.w	#8, d0
	move.b	$21(a5), d0
	addi.w	#$000E, d0			; CLC : ADC #$000E
	bra	CODE_C02652
CODE_C02647:
	cmpi.w	#$FFF1, d0			; CMP #$FFF1 : BPL
	bpl	CODE_C02654
	move.b	$22(a5), d0			; LDA $21
	lsl.w	#8, d0
	move.b	$21(a5), d0
	subi.w	#$000E, d0			; SEC : SBC #$000E
CODE_C02652:
	STW	d0, $08(a5)			; STA $08
CODE_C02654:
	rts

; -- CODE_C02655 / CODE_C0265B (A8 X8) ----------------------------------------
CODE_C02655:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$3C, d0			; LDA #$3C
	moveq	#$02, d1			; LDX #$02
CODE_C0265B:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	d0, (W+$1DE4).w			; STA $1DE4
	move.b	#$01, d0			; LDA #$01
	move.b	d0, (W+$1DE7).w			; STA $1DE7
	move.b	d1, (W+$1DE5).w			; STX $1DE5
	rts

; -- local pointer helpers (keep d0-d2; clobber d3, a0) -------------------------
; a0 = Genesis address of the long pointer [$10] ($10-$12, D=0).
CODE_C0267D_p10:
	move.l	d0, -(sp)
	moveq	#0, d0
	move.b	(W+$12).w, d0
	swap	d0
	move.b	(W+$11).w, d0
	lsl.w	#8, d0
	move.b	(W+$10).w, d0
	jsr	GenSnesPtr
	move.l	(sp)+, d0
	rts
; a0 = Genesis address of ($14),y with DB = $7E (24-bit add, may carry to $7F).
CODE_C0267D_p14y:
	move.l	d0, -(sp)
	move.l	#$007E0000, d0
	move.b	(W+$15).w, d0
	lsl.w	#8, d0
	move.b	(W+$14).w, d0
	moveq	#0, d3
	move.w	d2, d3
	add.l	d3, d0
	jsr	GenSnesPtr
	move.l	(sp)+, d0
	rts
; a0 = Genesis address of [$14],y (long pointer $14-$16 plus Y).
CODE_C026D0_p14y:
	move.l	d0, -(sp)
	moveq	#0, d0
	move.b	(W+$16).w, d0
	swap	d0
	move.b	(W+$15).w, d0
	lsl.w	#8, d0
	move.b	(W+$14).w, d0
	moveq	#0, d3
	move.w	d2, d3
	add.l	d3, d0
	jsr	GenSnesPtr
	move.l	(sp)+, d0
	rts

; -- CODE_C0267D (A8 X8, D=0): unpack a block of bytes from [$10] into the
; $7E buffer at ($14) (cleared first, $400 bytes) -------------------------------
CODE_C0267D:
	move.b	#$81, d0			; LDA #$81
	move.b	d0, (W+$12).w			; STA $12
	bsr	CODE_C0267D_p10
	move.b	(a0), d0			; LDA [$10]
	move.b	d0, (W+$00).w			; STA $00
	clr.b	(W+$01).w			; STZ $01
	moveq	#$01, d2			; LDY #$01
	move.b	1(a0), d0			; LDA [$10],y
	move.b	d0, (W+$04).w			; STA $04
	clr.b	(W+$05).w			; STZ $05
	clr.b	(W+$02).w			; STZ $02
	clr.b	(W+$03).w			; STZ $03
	move.w	#$03FE, d2			; PHB : DB=$7E : REP #$30 : LDY #$03FE
	move.w	#$0000, d0			; LDA #$0000
CODE_C026A0:
	bsr	CODE_C0267D_p14y		; STA ($14),y
	move.b	d0, (a0)
	move.b	d0, 1(a0)			; (A = 0: both bytes 0)
	subq.w	#2, d2				; DEY : DEY : BPL
	bpl	CODE_C026A0
	LDW	(W+$10).w, d0			; LDA $10
	addq.w	#2, d0				; INC : INC
	STW	d0, (W+$10).w			; STA $10
CODE_C026AC:
	LDW	(W+$02).w, d0			; LDA $02
	lsl.w	#5, d0				; ASL x5
	move.w	d0, d2				; TAY
	LDW	(W+$00).w, d1			; LDX $00
CODE_C026B8:
	bsr	CODE_C0267D_p10			; SEP : LDA [$10]
	move.b	(a0), d0
	bsr	CODE_C0267D_p14y		; STA ($14),y
	move.b	d0, (a0)
	LDW	(W+$10).w, d3			; REP : INC $10 (16)
	addq.w	#1, d3
	STW	d3, (W+$10).w
	addq.w	#1, d2				; INY
	subq.w	#1, d1				; DEX
	bne	CODE_C026B8
	LDW	(W+$02).w, d3			; INC $02
	addq.w	#1, d3
	STW	d3, (W+$02).w
	LDW	(W+$04).w, d3			; DEC $04 : BNE
	subq.w	#1, d3
	STW	d3, (W+$04).w
	tst.w	d3
	bne	CODE_C026AC
	andi.w	#$00FF, d1			; PLB : SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C026D0 (A8 X8, D=0): build the stage metatile map at $7E:2800 --------
CODE_C026D0:
	move.b	(W+$0B73).w, d0			; LDA $0B73
	lsl.b	#1, d0				; ASL
	move.b	d0, d2				; TAY
	add.b	(W+$0B73).w, d0			; CLC : ADC $0B73
	move.b	d0, d1				; TAX
	lea	DATA_80914F, a0
	move.b	2(a0,d1.w), d0			; LDA DATA_80914F+$02,x
	move.b	d0, (W+$12).w			; STA $12
	move.b	1(a0,d1.w), d0			; REP #$30 : LDA DATA_80914F,x
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STW	d0, (W+$10).w			; STA $10
	lea	DATA_809179, a0
	move.b	1(a0,d2.w), d0			; LDA DATA_809179,y
	lsl.w	#8, d0
	move.b	(a0,d2.w), d0
	STW	d0, (W+$00).w			; STA $00
	lea	DATA_CA5600, a0
	move.b	1(a0,d1.w), d0			; LDA.l DATA_CA5600,x
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	addi.w	#$5600, d0			; CLC : ADC #DATA_CA5600 (low 16); X = carry
	STW	d0, (W+$14).w			; STA $14 (ror/move keep X)
	move.b	2(a0,d1.w), d0			; SEP : LDA.l DATA_CA5600+$02,x
	move.b	#$CA, d3
	addx.b	d3, d0				; ADC #$CA with carry
	move.b	d0, (W+$16).w			; STA $16
	clr.w	(W+$18).w			; PHB : DB=$7E : REP : STZ $18
CODE_C02708:
	bsr	CODE_C0267D_p10			; LDA [$10] (16)
	move.b	1(a0), d0
	lsl.w	#8, d0
	move.b	(a0), d0
	move.w	d0, d2				; TAY
	LDW	(W+$18).w, d0			; LDA $18
	andi.w	#$001F, d0			; AND #$001F
	STW	d0, (W+$02).w			; STA $02
	LDW	(W+$18).w, d0			; LDA $18
	andi.w	#$FFE0, d0			; AND #$FFE0
	lsl.w	#1, d0				; ASL (carry -> X)
	LDW	(W+$02).w, d3			; (move/ror keep X)
	addx.w	d3, d0				; ADC $02
	move.w	d0, d1				; TAX (keep d1 = X for parity)
	moveq	#0, d3
	move.w	d1, d3
	addi.w	#$2800, d3			; SNES $7E:2800 + X
	eori.w	#$8000, d3			; rotate bank $7E for WRAM7E
	lea	(WRAM7E).l, a1
	adda.l	d3, a1
	bsr	CODE_C026D0_p14y		; LDA [$14],y
	move.b	(a0), (a1)			; STA $7E2800,x
	move.b	1(a0), 1(a1)
	addq.w	#2, d2				; INY : INY
	bsr	CODE_C026D0_p14y		; LDA [$14],y
	move.b	(a0), 2(a1)			; STA $7E2802,x
	move.b	1(a0), 3(a1)
	addq.w	#2, d2
	bsr	CODE_C026D0_p14y
	move.b	(a0), $20(a1)			; STA $7E2820,x
	move.b	1(a0), $21(a1)
	addq.w	#2, d2
	bsr	CODE_C026D0_p14y
	move.b	1(a0), d0			; LDA [$14],y (A = last word)
	lsl.w	#8, d0
	move.b	(a0), d0
	move.b	d0, $22(a1)			; STA $7E2822,x
	ror.w	#8, d0
	move.b	d0, $23(a1)
	ror.w	#8, d0
	LDW	(W+$10).w, d3			; INC $10 : INC $10 : BNE
	addq.w	#2, d3
	STW	d3, (W+$10).w
	tst.w	d3
	bne	CODE_C0273D
	LDW	(W+$12).w, d3			; INC $12 (16-bit, A16)
	addq.w	#1, d3
	STW	d3, (W+$12).w
CODE_C0273D:
	LDW	(W+$18).w, d0			; LDA $18
	addq.w	#4, d0				; CLC : ADC #$0004
	STW	d0, (W+$18).w			; STA $18
	LDW	(W+$00).w, d3			; DEC $00 : BNE
	subq.w	#1, d3
	STW	d3, (W+$00).w
	tst.w	d3
	bne	CODE_C02708
	andi.w	#$00FF, d1			; PLB : SEP #$30
	andi.w	#$00FF, d2
	rts
