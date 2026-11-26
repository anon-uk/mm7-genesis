; ---------------------------------------------------------------------------
; unit132: bank C2 object state machine (CODE_C21409 .. CODE_C21675).
; Translated from build/work/unit132.txt. D = current object (D=????), so
; direct-page accesses use a5. a5 alignment is unknown: 16-bit direct-page
; accesses use byte moves. Objects indexed through $3E use a4 = W + d1.w.
; ---------------------------------------------------------------------------

; -- init: $23 = DATA_80A845 (16-bit), $01 = 4 --------------------------------
CODE_C21409:
	move.w	#$A845, d0			; LDA.w #DATA_80A845 (A16)
	move.b	d0, $23(a5)			; STA $23 (16-bit, LE)
	move.b	#$A8, $24(a5)
	move.b	#$04, d0			; SEP : LDA #$04 (B stays $A8)
	move.b	d0, $01(a5)
	rts

; -- main: dispatch on $02 through DATA_C2142F ----------------------------------
CODE_C21417:
	move.b	$02(a5), d1			; LDX $02 (X8, high byte already 0)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2142F_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_C2142F,x)
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcc	CODE_C2142B			; carry-return convention: same sense
	jsr	CODE_C108DE
	rts

CODE_C2142B:
	jsr	CODE_C2167A
	rts

DATA_C2142F_68k:
	dc.l	CODE_C2143D
	dc.l	CODE_C214AE
	dc.l	CODE_C214D7
	dc.l	CODE_C214F6
	dc.l	CODE_C21531
	dc.l	CODE_C21556
	dc.l	CODE_C215A0

; -- state 0 -----------------------------------------------------------------
CODE_C2143D:
	jsr	CODE_C216E5
	move.b	$03(a5), d0
	bne	CODE_C21460
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$40, d0
	move.b	d0, $32(a5)
	move.w	#$FF00, d1			; REP #$10 : LDX #$FF00
	btst	#6, $14(a5)			; BIT $14 : BVC
	beq.s	CODE_C2145A
	move.w	#$0100, d1
CODE_C2145A:
	move.b	d1, $18(a5)			; STX $18 (16-bit)
	move.w	d1, d3
	lsr.w	#8, d3
	move.b	d3, $19(a5)
	andi.w	#$00FF, d1			; SEP #$10 (Y high byte already 0)
	addq.b	#1, $03(a5)			; INC $03
CODE_C21460:
	jsr	CODE_C10257
	jsr	CODE_C03C17
	jsr	CODE_C10301
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C21497
	move.b	#$40, d0
	move.b	d0, $32(a5)
	move.b	$14(a5), d0
	move.b	d0, $2C(a5)
	jsr	CODE_C30163
	move.b	$2C(a5), d0
	move.b	$14(a5), d3			; old $14 for CMP
	move.b	d0, $14(a5)			; STA $14
	cmp.b	d3, d0				; CMP $14 / (STA) / BEQ
	beq	CODE_C214AA
CODE_C21484:
	move.b	#$1D, d0
	jsr	CODE_C031DA
	move.b	#$5E, d0
	jsr	CODE_C031DA
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	rts

CODE_C21497:
	move.b	$25(a5), d0
	andi.b	#$0C, d0
	bne	CODE_C21484
	move.b	#$1D, d0
	move.b	d0, $28(a5)
	move.b	#$EE, d0
	jsr	CODE_C106AD
	move.b	d0, d1				; TAX (X8)
	beq	CODE_C21484
CODE_C214AA:
	jsr	CODE_C216D3
	rts

; -- state 2 -----------------------------------------------------------------
CODE_C214AE:
	move.b	$03(a5), d0
	bne	CODE_C214B8
	move.b	#$20, d0
	move.b	d0, $32(a5)
	addq.b	#1, $03(a5)
CODE_C214B8:
	jsr	CODE_C10301
	subq.b	#1, $32(a5)
	move.b	$32(a5), d0
	bne	CODE_C214C9
	move.b	#$00, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	rts

CODE_C214C9:
	cmpi.b	#$10, d0
	bne	CODE_C214D3
	move.b	$14(a5), d0
	eori.b	#$40, d0
	move.b	d0, $14(a5)
CODE_C214D3:
	jsr	CODE_C216D3
	rts

; -- state 4 -----------------------------------------------------------------
CODE_C214D7:
	move.b	$03(a5), d0
	bne	CODE_C214E7
	move.b	#$02, d0
	jsr	CODE_C03C3C
	move.b	#$04, d0
	move.b	d0, $2E(a5)
	addq.b	#1, $03(a5)
CODE_C214E7:
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	bpl	CODE_C214F5
	move.b	#$06, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C214F5:
	rts

; -- state 6 -----------------------------------------------------------------
CODE_C214F6:
	move.b	$03(a5), d0
	bne	CODE_C2150F
	move.b	#$01, d0
	jsr	CODE_C03C3C
	move.b	#$40, d0
	move.b	d0, $32(a5)
	move.w	#$0100, d0			; REP : LDA #$0100 : STA $1A
	move.b	#$00, $1A(a5)
	move.b	#$01, $1B(a5)
	addq.b	#1, $03(a5)
CODE_C2150F:
	jsr	CODE_C03C17
	jsr	CODE_C10270
	subq.b	#1, $32(a5)
	beq	CODE_C2152A
	LDW	(W+$1DC8).w, d0			; REP #$21 : LDA.w $1DC8
	addi.w	#$0020, d0			; ADC #$0020 (carry clear)
	move.b	$09(a5), d3			; CMP $08 (16-bit)
	lsl.w	#8, d3
	move.b	$08(a5), d3
	cmp.w	d3, d0
	bhs	CODE_C2152A			; BCS
	rts

CODE_C2152A:
	move.b	#$08, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	rts

; -- state 8 -----------------------------------------------------------------
CODE_C21531:
	move.b	$03(a5), d0
	bne	CODE_C2153B
	move.b	#$20, d0
	move.b	d0, $32(a5)
	addq.b	#1, $03(a5)
CODE_C2153B:
	jsr	CODE_C03C17
	subq.b	#1, $32(a5)
	move.b	$32(a5), d0
	cmpi.b	#$10, d0
	bne	CODE_C2154B
	jsr	CODE_C30163
CODE_C2154B:
	move.b	$32(a5), d0
	bne	CODE_C21555
	move.b	#$0A, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C21555:
	rts

; -- state $0A ---------------------------------------------------------------
CODE_C21556:
	move.b	$03(a5), d0
	bne	CODE_C21583
	move.b	#$10, d0
	move.b	d0, $1C(a5)
	move.b	#$50, d1			; LDX #$50 (X8)
	jsr	CODE_C301B4			; returns carry in C
	bcs.s	CODE_C21556_cs			; LDA #$FFFA (keeps C) : BCS
	move.w	#$FFF3, d0
	bra.s	CODE_C2156E
CODE_C21556_cs:
	move.w	#$FFFA, d0
CODE_C2156E:
	btst	#6, $14(a5)			; BIT $13 (A16): V = bit 14 = $14 bit 6
	beq.s	CODE_C21576
	neg.w	d0				; EOR #$FFFF : INC
CODE_C21576:
	move.b	d0, $1D(a5)			; STA $1D (16-bit)
	move.w	d0, d3
	lsr.w	#8, d3
	move.b	d3, $1E(a5)
	move.w	#$FC80, d0
	move.b	#$80, $1A(a5)			; STA $1A
	move.b	#$FC, $1B(a5)
	clr.b	$18(a5)				; STZ $18 (16-bit)
	clr.b	$19(a5)
	addq.b	#1, $03(a5)
CODE_C21583:
	move.b	$19(a5), d0			; REP #$21 : LDA $18
	lsl.w	#8, d0
	move.b	$18(a5), d0
	move.b	$1E(a5), d3
	lsl.w	#8, d3
	move.b	$1D(a5), d3
	add.w	d3, d0				; ADC $1D
	move.b	d0, $18(a5)			; STA $18
	ror.w	#8, d0
	move.b	d0, $19(a5)
	ror.w	#8, d0
	jsr	CODE_C102BD
	jsr	CODE_C03C17
	tst.b	$1B(a5)				; BIT $1B (A8) : BMI
	bmi	CODE_C2159F
	move.b	#$0C, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C2159F:
	rts

; -- state $0C ---------------------------------------------------------------
CODE_C215A0:
	move.b	$03(a5), d0
	bne	CODE_C215B2
	move.b	$1E(a5), d0			; REP : LDA $1D
	lsl.w	#8, d0
	move.b	$1D(a5), d0
	neg.w	d0				; EOR #$FFFF : INC
	move.b	d0, $1D(a5)
	ror.w	#8, d0
	move.b	d0, $1E(a5)
	ror.w	#8, d0
	addq.b	#1, $03(a5)
CODE_C215B2:
	move.b	$19(a5), d0			; REP #$21 : LDA $18
	lsl.w	#8, d0
	move.b	$18(a5), d0
	move.b	$1E(a5), d3
	lsl.w	#8, d3
	move.b	$1D(a5), d3
	add.w	d3, d0				; ADC $1D
	move.b	d0, $18(a5)			; STA $18
	ror.w	#8, d0
	move.b	d0, $19(a5)
	ror.w	#8, d0
	tst.w	d0				; Z of the 16-bit ADC result
	bne	CODE_C215DB
	clr.b	$1D(a5)				; REP : STZ $1D (16-bit)
	clr.b	$1E(a5)
	move.b	$3D(a5), d0			; LDA $3C
	lsl.w	#8, d0
	move.b	$3C(a5), d0
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	sub.w	d3, d0				; SEC : SBC $05
	bpl.s	CODE_C215CD
	neg.w	d0				; EOR #$FFFF : INC
CODE_C215CD:
	cmpi.w	#$0100, d0
	bhs	CODE_C215DB			; BCS
	move.b	#$08, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	rts

CODE_C215DB:
	jsr	CODE_C102BD
	jsr	CODE_C03C17
	rts

; -- check parent object ($3E) -------------------------------------------------
CODE_C215EF:
	move.b	$3F(a5), d1			; REP #$10 : LDX $3E (16-bit)
	lsl.w	#8, d1
	move.b	$3E(a5), d1
	lea	(W).w, a4
	move.b	(a4,d1.w), d0			; LDA.w $0000,x
	bne	CODE_C21604
	move.b	$2E(a4,d1.w), d0		; LDA.w $002E,x
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	tst.b	d0				; (Z from LDA)
	beq	CODE_C2161E
	jsr	CODE_C108EF
	rts

CODE_C21604:
	move.b	$06(a4,d1.w), d0		; REP #$20 : LDA.w $0005,x
	lsl.w	#8, d0
	move.b	$05(a4,d1.w), d0
	move.b	d0, $05(a5)			; STA $05
	ror.w	#8, d0
	move.b	d0, $06(a5)
	move.b	$09(a4,d1.w), d0		; LDA.w $0008,x
	lsl.w	#8, d0
	move.b	$08(a4,d1.w), d0
	move.b	d0, $08(a5)			; STA $08
	ror.w	#8, d0
	move.b	d0, $09(a5)
	ror.w	#8, d0
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C3054F
	jsr	CODE_C30450			; N/Z return
	beq	CODE_C21640
	bpl	CODE_C21632
CODE_C2161E:
	move.b	$09(a5), d0			; REP #$21 : LDA $08
	lsl.w	#8, d0
	move.b	$08(a5), d0
	addi.w	#$0008, d0			; ADC #$0008
	move.b	d0, $08(a5)
	ror.w	#8, d0
	move.b	d0, $09(a5)
	ror.w	#8, d0
	jsr	CODE_C10165
	jsr	CODE_C108EF
	rts

CODE_C21632:
	move.b	$3F(a5), d1			; REP #$10 : LDX $3E (16-bit)
	lsl.w	#8, d1
	move.b	$3E(a5), d1
	lea	(W).w, a4
	move.b	$14(a4,d1.w), d0		; LDA.w $0014,x
	andi.b	#$F1, d0
	move.b	d0, $14(a4,d1.w)		; STA.w $0014,x
	andi.w	#$00FF, d1			; SEP #$10
CODE_C21640:
	rts

; -- second object: dispatch on $02 through DATA_C21647 -------------------------
CODE_C21641:
	move.b	$02(a5), d1			; LDX $02 (X8)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C21647_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_C21647,x)
	rts

DATA_C21647_68k:
	dc.l	CODE_C2164F
	dc.l	CODE_C21675
	dc.l	CODE_C21675
	dc.l	CODE_C21675

CODE_C2164F:
	move.b	$09(a5), d3			; REP #$21 : LDA #$FFF3 : ADC $08
	lsl.w	#8, d3
	move.b	$08(a5), d3
	move.w	#$FFF3, d0
	add.w	d3, d0
	move.b	d0, $08(a5)			; STA $08
	ror.w	#8, d0
	move.b	d0, $09(a5)
	ror.w	#8, d0
	move.b	#$1D, d0
	jsr	CODE_C031DA
	move.b	#$5E, d0
	jsr	CODE_C031DA
	move.b	#$01, d0
	jsr	CODE_C107BF
	jsr	CODE_C10165
	jsr	CODE_C108DE
	rts

; CODE_C21675: not in any unit (never ran in the reference); from the disassembly.
CODE_C21675:
	jsr	CODE_C108DE
	rts
