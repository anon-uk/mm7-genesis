; ---------------------------------------------------------------------------
; unit155: bank C0 pause-screen meter/BCD/icon builders (CODE_C04CDA ..
; CODE_C04F6F) and bank C1 collision check (CODE_C10A7E).
; Translated from build/work3/unit155.txt. DB = $80; D = $1F60 (C0) or $0C80
; (C1). A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C04CDA (D=1F60): draw 7-tile energy meter into $7F:A300 ------------
CODE_C04CDA:
	STW	d0, $2A(a5)			; REP #$30 : STA $2A
	lea	(DATA_80971E).l, a0
	move.b	1(a0,d2.w), d1			; LDX DATA_80971E,y (16 LE, all even)
	lsl.w	#8, d1
	move.b	(a0,d2.w), d1
	lea	(SRAM7F+$A300).l, a1
	move.w	#$1A28, (a1,d1.w)		; $281A LE -> $7FA300,x
	move.w	#$1AA8, $40(a1,d1.w)		; $A81A LE -> $7FA340,x
	move.w	#$1B28, $06(a1,d1.w)		; $281B LE -> $7FA306,x
	move.w	#$2B28, $46(a1,d1.w)		; $282B LE -> $7FA346,x
	move.w	#$1C28, $08(a1,d1.w)		; $281C LE -> $7FA308,x
	move.w	#$2C28, $48(a1,d1.w)		; $282C LE -> $7FA348,x
	move.w	#$3228, $18(a1,d1.w)		; $2832 LE -> $7FA318,x
	move.w	#$4228, $58(a1,d1.w)		; $2842 LE -> $7FA358,x
	move.w	d1, d0				; TXA : CLC : ADC #$000A : TAX
	addi.w	#$000A, d0
	move.w	d0, d1
	move.b	#$07, d0			; SEP #$20
	move.b	d0, $2B(a5)
CODE_C04D25:
	move.w	#$2831, d2
	move.b	$2A(a5), d0
	beq.s	CODE_C04D47
	cmpi.b	#$04, d0			; CMP #$04 : BCC
	blo.s	CODE_C04D37
	move.w	#$281D, d2
	subq.b	#4, d0				; SBC #$04 (C=1)
	bra.s	CODE_C04D47

CODE_C04D37:
	move.w	#$2830, d2
	subq.b	#1, d0
	beq.s	CODE_C04D47
	move.w	#$281F, d2
	subq.b	#1, d0
	beq.s	CODE_C04D47
	move.w	#$281E, d2
	subq.b	#1, d0
CODE_C04D47:
	move.b	d0, $2A(a5)
	move.w	d2, d0				; REP #$20 : TYA
	STW	d0, (a1,d1.w)			; STA $7FA300,x
	addi.w	#$0010, d0
	STW	d0, $40(a1,d1.w)		; STA $7FA340,x
	addq.w	#2, d1				; INX : INX
	subq.b	#1, $2B(a5)			; SEP #$20 : DEC $2B : BNE
	bne.s	CODE_C04D25
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

; -- CODE_C04D63 (D=1F60): queue lives digit to $0600 ------------------------
CODE_C04D63:
	move.b	(W+$0B81).w, d0
	move.w	#$00DA, d1			; LDX #$DA (keep X8 high byte 0)
	moveq	#$56, d2
	bsr	CODE_C04E7B
	rts

; -- CODE_C04D6F (D=1F60): convert bolts to BCD and queue 3 digits -----------
CODE_C04D6F:
	bsr.s	CODE_C04D9D
	move.b	(W+$0002).w, d0
	andi.b	#$0F, d0
	moveq	#$08, d1
	moveq	#$57, d2
	bsr	CODE_C04E7B
	move.b	(W+$0002).w, d0
	lsr.b	#4, d0
	moveq	#$07, d1
	moveq	#$57, d2
	bsr	CODE_C04E7B
	move.b	(W+$0003).w, d0
	andi.b	#$0F, d0
	moveq	#$06, d1
	moveq	#$57, d2
	bsr	CODE_C04E7B
	rts

; -- CODE_C04D9D (D=1F60): 10-bit binary ($0BA6) -> 4-digit BCD ($0002) ------
CODE_C04D9D:
	LDW	(W+$0BA6).w, d0			; REP #$20
	STW	d0, (W+$0000).w
	clr.w	(W+$0002).w
	moveq	#0, d1
	lea	(DATA_80973C).l, a0
CODE_C04DAA:
	LDW	(W+$0000).w, d3			; LSR $0000 (16 LE) : BCC
	lsr.w	#1, d3
	bcs.s	CODE_C04DAA_bcd
	STW	d3, (W+$0000).w
	bra.s	CODE_C04DBB

CODE_C04DAA_bcd:
	STW	d3, (W+$0000).w
	move.b	(a0,d1.w), d3			; SED : CLC : ADC DATA_80973C,x + $0002
	move.b	(W+$0002).w, d4
	andi	#$EF, ccr			; X = 0 (CLC)
	abcd	d3, d4				; low BCD byte
	move.b	d4, (W+$0002).w
	move.b	1(a0,d1.w), d3
	move.b	(W+$0003).w, d0
	abcd	d3, d0				; high BCD byte + carry
	move.b	d0, (W+$0003).w
	lsl.w	#8, d0
	move.b	d4, d0				; d0.w = 16-bit BCD result (CLD)
CODE_C04DBB:
	addq.b	#2, d1				; INX : INX (X8)
	cmpi.b	#$14, d1
	bne.s	CODE_C04DAA
	rts					; SEP #$20 : RTL

; -- CODE_C04DC4 (D=1F60): draw Rush/special item icons ----------------------
CODE_C04DC4:
	clr.b	$2A(a5)
	clr.b	$2B(a5)
CODE_C04DC8:
	move.b	(W+$0BA3).w, d0
	bpl.s	CODE_C04DE8
	andi.b	#$7F, d0
	cmp.b	$2B(a5), d0			; CMP $2B : BEQ / BCC
	bls.s	CODE_C04DE8
	moveq	#0, d1
	moveq	#0, d2
	move.b	$2A(a5), d2
	jsr	CODE_C04EC6
	move.b	$2A(a5), d0
	addq.b	#3, d0
	move.b	d0, $2A(a5)
	addq.b	#1, $2B(a5)
	bra.s	CODE_C04DC8

CODE_C04DE8:
	move.b	(W+$0BA4).w, d0
	bpl.s	CODE_C04DF3
	moveq	#$02, d1
	jsr	CODE_C04ECD
CODE_C04DF3:
	jsr	CODE_C00114
	move.b	(W+$0BA4).w, d0
	move.b	d0, $2A(a5)
	move.b	#$04, d0
	move.b	d0, $2B(a5)
	move.b	d0, $2C(a5)
CODE_C04E03:
	move.b	$2A(a5), d3			; LSR $2A : BCC
	lsr.b	#1, d3
	bcc.s	CODE_C04E03_clr
	move.b	d3, $2A(a5)
	moveq	#0, d1
	move.b	$2C(a5), d1
	jsr	CODE_C04ECD
	bra.s	CODE_C04E0D

CODE_C04E03_clr:
	move.b	d3, $2A(a5)
CODE_C04E0D:
	addq.b	#2, $2C(a5)			; INC $2C : INC $2C
	subq.b	#1, $2B(a5)			; DEC $2B : BNE
	bne.s	CODE_C04E03
	btst	#6, (W+$0BA4).w			; BIT $0BA4 : BVC
	beq.s	CODE_C04E20
	moveq	#$0C, d1
	jsr	CODE_C04ECD
CODE_C04E20:
	rts

; -- CODE_C04E21 (D=1F60): draw E/W/S-tank and Beat icons --------------------
CODE_C04E21:
	clr.b	$2A(a5)
	clr.b	$2B(a5)
	move.b	#$2A, d0
	moveq	#0, d1
	move.b	(W+$0BA0).w, d1
	moveq	#$04, d2
	bsr.s	CODE_C04E52
	move.b	#$2C, d0
	moveq	#0, d1
	move.b	(W+$0BA1).w, d1
	moveq	#$04, d2
	bsr.s	CODE_C04E52
	move.b	#$2E, d0
	moveq	#0, d1
	move.b	(W+$0BA2).w, d1
	bne.s	CODE_C04E42
	ori.b	#$80, d0
CODE_C04E42:
	bsr	CODE_C04F2B
	move.b	(W+$0BA4).w, d0
	btst	#5, d0				; BIT #$20 : BEQ
	beq.s	CODE_C04E51
	move.b	#$30, d0
	bsr	CODE_C04F2B
CODE_C04E51:
	rts

CODE_C04E52:
	move.b	d0, $2C(a5)
	move.b	d1, $2D(a5)
	move.b	d2, $2E(a5)
	clr.b	$2A(a5)
	clr.b	$2B(a5)
CODE_C04E5C:
	move.b	$2C(a5), d0
	moveq	#0, d1
	move.b	$2A(a5), d1
	cmp.b	$2D(a5), d1			; CPX $2D : BCC
	blo.s	CODE_C04E66
	ori.b	#$80, d0
CODE_C04E66:
	moveq	#0, d2
	move.b	$2B(a5), d2
	bsr	CODE_C04F24
	move.b	$2B(a5), d0
	add.b	$2E(a5), d0
	move.b	d0, $2B(a5)
	addq.b	#1, $2A(a5)
	move.b	$2A(a5), d0
	cmpi.b	#$04, d0
	bne.s	CODE_C04E5C
	rts

; -- CODE_C04E7B (D=1F60): queue 2-row digit tiles to $0600 ------------------
CODE_C04E7B:
	move.b	d0, (W+$0000).w
	clr.b	(W+$0001).w
	move.b	d1, (W+$0010).w
	move.b	d2, (W+$0011).w
	move.b	(W+$00CC).w, d0
	moveq	#0, d1
	move.b	d0, d1
	addi.b	#$0C, d0
	move.b	d0, (W+$00CC).w
	lea	(W+$0600).w, a0
	move.b	#$80, (a0,d1.w)
	move.b	#$80, 6(a0,d1.w)
	move.b	#$02, 3(a0,d1.w)
	move.b	#$02, 9(a0,d1.w)
	LDW	(W+$0000).w, d0			; REP #$21
	addi.w	#$0010, d0
	ori.w	#$2C00, d0
	STWB	d0, 4(a0,d1.w), 5(a0,d1.w)	; STA $0604,x
	addi.w	#$0010, d0
	STWB	d0, 10(a0,d1.w), 11(a0,d1.w)	; STA $060A,x
	LDW	(W+$0010).w, d0
	STWB	d0, 1(a0,d1.w), 2(a0,d1.w)	; STA $0601,x
	addi.w	#$0020, d0
	STWB	d0, 7(a0,d1.w), 8(a0,d1.w)	; STA $0607,x
	rts					; SEP #$20 : RTL

; -- CODE_C04F24 / CODE_C04F2B (D=1F60): stamp icon tilemap into $7F:A300 ----
CODE_C04F24:
	STW	d2, (W+$0000).w			; REP #$30 : STY $0000
	bra.s	CODE_C04F30

CODE_C04F2B:
	clr.w	(W+$0000).w			; REP #$30 : STZ $0000
CODE_C04F30:
	move.w	#$FFFF, d1
	move.w	d1, (W+$0002).w
	andi.w	#$00FF, d0
	btst	#7, d0				; BIT #$0080 : BEQ
	beq.s	CODE_C04F47
	andi.w	#$007F, d0
	move.w	#$FC00, d2
	STW	d2, (W+$0002).w
CODE_C04F47:
	move.w	d0, d1				; TAX
	lea	(DATA_809750).l, a0
	move.b	1(a0,d1.w), d2			; LDY DATA_809750,x (16 LE)
	lsl.w	#8, d2
	move.b	(a0,d1.w), d2
	lea	(SNESROM).l, a0
	lea	(SRAM7F+$A300).l, a1
CODE_C04F4B:
	moveq	#0, d3
	move.w	d2, d3
	move.b	1(a0,d3.l), d0			; LDA $0000,y (bank $80 ROM, 16 LE)
	lsl.w	#8, d0
	move.b	(a0,d3.l), d0
	LDW	(W+$0000).w, d3
	add.w	d3, d0
	move.w	d0, d1				; TAX
CODE_C04F53:
	addq.w	#2, d2				; INY : INY
	moveq	#0, d3
	move.w	d2, d3
	move.b	1(a0,d3.l), d0			; LDA $0000,y (bank $80 ROM, 16 LE)
	lsl.w	#8, d0
	move.b	(a0,d3.l), d0
	move.w	d0, d3				; BIT #$FFFE : BNE
	andi.w	#$FFFE, d3
	bne.s	CODE_C04F64
	subq.w	#1, d0				; DEC : BNE
	bne.s	CODE_C04F6F
	addq.w	#2, d2				; INY : INY
	bra.s	CODE_C04F4B

CODE_C04F64:
	LDW	(W+$0002).w, d3
	and.w	d3, d0
	STWB	d0, (a1,d1.w), 1(a1,d1.w)	; STA $7FA300,x
	addq.w	#2, d1				; INX : INX
	bra.s	CODE_C04F53

CODE_C04F6F:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C10A7E (D=0C80): player/object collision test (-> CODE_C10AB1) -----
CODE_C10A7E:
	move.w	#$0C00, d1			; PHP (width-only) : REP #$30 : LDX #$0C00
	jsr	CODE_C10C76
	jsr	CODE_C10AC2
	bcc.s	CODE_C10A7E_no1			; BCS CODE_C10AB1
	jmp	CODE_C10AB1
CODE_C10A7E_no1:
	LDW	(W+$0018).w, d0
	LDW	(W+$001A).w, d3
	add.w	d3, d0				; ADC $001A (C=0 from BCC)
	LDW	(W+$000E).w, d3
	cmp.w	d3, d0				; CMP $000E : BCS CODE_C10AB1
	blo.s	CODE_C10A7E_no2
	jmp	CODE_C10AB1
CODE_C10A7E_no2:
	lea	(W+$001B).w, a0			; BIT $001A,x (A16: N = bit 7 of $001B,x)
	btst	#7, (a0,d1.w)
	bne.s	CODE_C10A7E_no3			; BPL CODE_C10AB1
	jmp	CODE_C10AB1
CODE_C10A7E_no3:
	jsr	CODE_C10C35
	lea	(W+$0026).w, a0
	move.b	1(a0,d1.w), d0			; LDA $0026,x (16 LE)
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	andi.w	#$0002, d0
	bne.s	CODE_C10A7E_no4			; BEQ CODE_C10AB1
	jmp	CODE_C10AB1
CODE_C10A7E_no4:
	move.w	#$0080, d0
	ori.b	#$80, $26(a5)			; TSB $26 (A16: bit 7 of low byte)
	andi.w	#$00FF, d1			; PLP (restores X8)
	andi.w	#$00FF, d2
	ori	#$11, ccr			; SEC
	rts
