; ---------------------------------------------------------------------------
; unit408: bank $C0 -- menu/screen task handlers CODE_C05734 .. CODE_C05AF1
; (continuation of unit407).  D = $19C0 (a5) unless a routine sets D=0.
; ".b" on direct-page operands is address mode only; INC/DEC/STZ width
; follows the accumulator width.
; ---------------------------------------------------------------------------

CODE_C05734:
	move.l	a5, -(sp)			; PHD
	lea	(W).w, a5			; PEA $0000 : PLD
	move.b	#$80, d0
	move.b	d0, (W+$00AD).w
	move.w	#$0100, d0			; REP #$30
	STW	d0, (W+$00B0).w
	STW	d0, (W+$00DA).w
	move.w	#$0105, d0
	jsr	CODE_C008DC
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C00114
	move.b	#$55, d0
	jsr	CODE_C050B9
	moveq	#$70, d1			; LDX #$70
	jsr	CODE_C050DE
	jsr	CODE_C00114
	move.b	#$0F, d0
	move.b	d0, (W+$00AD).w
	movea.l	(sp)+, a5			; PLD
	clr.b	$02(a5)
	rts

CODE_C0576D:
	move.l	a5, -(sp)			; PHD
	lea	(W).w, a5			; PEA $0000 : PLD
	move.b	#$80, d0
	move.b	d0, (W+$00AD).w
	move.b	#$01, d0
	or.b	d0, (W+$00CA).w			; TSB.w $00CA
	jsr	CODE_C00114
	move.w	#$005E, d2			; LDY #$5E
	jsr	CODE_C016D4
	jsr	CODE_C00114
	move.w	#$0107, d0			; REP #$30
	jsr	CODE_C008DC
	move.w	#$0106, d0
	jsr	CODE_C008DC
	move.w	#$0103, d0
	jsr	CODE_C008DC
	clr.w	(W+$00B0).w
	clr.w	(W+$00DA).w
	move.w	#$0100, d0
	STW	d0, (W+$00B4).w
	jsr	CODE_C00114
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$11, d0
	jsr	CODE_C050B9
	moveq	#$70, d1			; LDX #$70
	jsr	CODE_C050DE
	movea.l	(sp)+, a5			; PLD
	move.b	#$0F, d0
	move.b	d0, (W+$00AD).w
	addq.b	#1, $0B(a5)
	clr.b	$02(a5)
	rts

CODE_C057C6:
	LDW	(W+$00B2).w, d3			; REP #$20 : DEC.w $00B2
	subq.w	#1, d3
	STW	d3, (W+$00B2).w
	move.w	d3, d0				; LDA.w $00B2
	cmpi.w	#$FF00, d0
	bne	CODE_C0581B
	LDW	(W+$10C0).w, d3			; INC.w $10C0
	addq.w	#1, d3
	STW	d3, (W+$10C0).w
	move.w	#$0539, d0
	STW	d0, (W+$10CA).w
	clr.b	(W+$10C1).w			; STZ.w $10C1 (16-bit, odd)
	clr.b	(W+$10C2).w
	move.w	#$0080, d0
	STWB	d0, (W+$10C5).w, (W+$10C6).w	; odd
	move.w	#$0078, d0
	STW	d0, (W+$10C8).w
	clr.w	(W+$1DC8).w
	move.w	#$0140, d0
	STWB	d0, $05(a5), $06(a5)
	move.w	#$00C8, d0
	STW	d0, $08(a5)
	move.w	#$B89B, d0			; LDA #DATA_81B89B (SNES 16-bit value)
	STW	d0, $2C(a5)
	move.w	#$0040, d0
	andi.b	#$BF, $14(a5)			; TRB.b $14 (A16, A=$0040: only bit 6 of $14)
	move.w	#$FE9A, d0
	STW	d0, $18(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	clr.b	$12(a5)
	move.b	#$09, d0
	jsr	CODE_C03C3C
	move.b	#$06, d0
	moveq	#$40, d1			; LDX #$40
	jsr	CODE_C008F4
CODE_C05819:
	addq.b	#1, $02(a5)
CODE_C0581B:
	rts

CODE_C0581C:
	LDW	(W+$00B4).w, d3			; REP #$20 : INC.w $00B4
	addq.w	#1, d3
	STW	d3, (W+$00B4).w
	LDW	(W+$00DA).w, d3			; INC.w $00DA
	addq.w	#1, d3
	STW	d3, (W+$00DA).w
	LDW	(W+$00B0).w, d3			; INC.w $00B0
	addq.w	#1, d3
	STW	d3, (W+$00B0).w
	tst.w	d3
	beq	CODE_C05819
	rts

CODE_C0582A:
	jsr	CODE_C10257			; REP #$30 first
	LDWB	$05(a5), $06(a5), d0
	cmpi.w	#$0090, d0
	blo	CODE_C05819			; BCC
	rts

CODE_C05838:
	move.l	a5, -(sp)			; PHD
	lea	(W).w, a5			; PEA $0000 : PLD
	moveq	#1, d1				; LDX #$01
	moveq	#1, d2				; TXY
	jsr	CODE_C039A6
	move.b	#$07, d0
	or.b	d0, (W+$00CA).w			; TSB.w $00CA
	move.b	#$EF, d0
	jsr	CODE_C008E8
	jsr	CODE_C00114
	move.b	#$70, d0
	jsr	CODE_C050B9
	moveq	#$70, d1			; LDX #$70
	jsr	CODE_C050DE
	move.b	#$A6, d0
	moveq	#$40, d1			; LDX #$40
	jsr	CODE_C008F4
	jsr	CODE_C00114
	move.b	#$5C, d0
	jsr	CODE_C050B9
	moveq	#$74, d1			; LDX #$74
	jsr	CODE_C050DE
	jsr	CODE_C00114
	move.b	#$E2, d0
	moveq	#$50, d1			; LDX #$50
	jsr	CODE_C008F4
	move.w	#$0054, d2			; LDY #$54
	jsr	CODE_C016D4
	jsr	CODE_C00114
	move.w	#$00A8, d0			; REP #$30
	STW	d0, (W+$0008).w			; STA $08 (D=0)
	clr.w	(W+$10C0).w
	clr.b	(W+$10C1).w			; STZ.w $10C1 (16-bit, odd)
	clr.b	(W+$10C2).w
	clr.w	(W+$00DA).w
	clr.w	(W+$00AE).w
	clr.w	(W+$00B0).w
	move.w	#$1A00, d1			; LDX.w #$1A00
	clr.w	(W+$0000).w
	lea	(W).w, a0
CODE_C058A3:
	move.b	#$62, $0A(a0,d1.w)		; STA.w $000A,x = $0062
	clr.b	$0B(a0,d1.w)
	LDW	(W+$0000).w, d0
	move.b	d0, $0B(a0,d1.w)		; STA.w $000B,x (LE, odd)
	ror.w	#8, d0
	move.b	d0, $0C(a0,d1.w)
	ror.w	#8, d0
	clr.b	$01(a0,d1.w)			; STZ.w $0001,x
	clr.b	$02(a0,d1.w)
	move.b	#$01, (a0,d1.w)			; STA.w $0000,x = $0001
	clr.b	$01(a0,d1.w)
	move.w	d1, d0				; TXA
	addi.w	#$0040, d0			; CLC : ADC #$0040
	move.w	d0, d1				; TAX
	LDW	(W+$0000).w, d3			; INC.w $0000 : INC.w $0000
	addq.w	#2, d3
	STW	d3, (W+$0000).w
	move.w	d3, d0				; LDA.w $0000
	cmpi.w	#$000E, d0
	blo	CODE_C058A3			; BCC
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	moveq	#1, d1				; LDX #$01
	moveq	#1, d2				; TXY
	jsr	CODE_C0394E
	movea.l	(sp)+, a5			; PLD
	addq.b	#1, $02(a5)
	move.b	#$F4, d0
	move.b	d0, $32(a5)
CODE_C058DB:
	addq.l	#4, sp				; PLA : PLA (drop caller's return address)
	rts

CODE_C058DE:
	subq.b	#1, $32(a5)
	bne	CODE_C058DB
	addq.b	#1, $02(a5)
	move.b	#$FF, d0
	move.b	d0, $32(a5)
	move.w	#$011B, d0			; REP #$30
	jsr	CODE_C008DC
	move.w	#$0068, d0
	STW	d0, (W+$0300).w
	move.w	#$1A00, d1			; LDX.w #$1A00
	moveq	#0, d2				; LDY.w #$0000
CODE_C058FD:
	lea	(DATA_809C74).l, a0
	move.b	(a0,d2.w), d0			; SEP #$20 : LDA DATA_809C74,y
	lea	(W).w, a0
	move.b	d0, $14(a0,d1.w)		; STA.w $0014,x
	move.w	d1, d0				; REP #$21 : TXA
	addi.w	#$0040, d0			; ADC #$0040 (C=0)
	move.w	d0, d1				; TAX
	addq.w	#1, d2				; INY
	cmpi.w	#$0007, d2
	blo	CODE_C058FD			; BCC
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C061E5
	move.b	#$B3, d0
	move.b	d0, (W+$00C5).w
	addq.b	#1, (W+$0BBF).w
	move.b	#$1F, d0
	move.b	d0, $39(a5)
	move.b	d0, $3A(a5)
	move.b	d0, $3B(a5)
	move.b	#$3C, d0
	move.b	d0, (W+$00C3).w
	move.b	#$10, d0
	move.b	d0, (W+$00BE).w
	move.b	d0, (W+$00BF).w
	move.b	d0, (W+$00C0).w
	jsr	CODE_C061F8
	move.w	#$002A, d2			; LDY #$2A
	jsr	CODE_C0076F
	move.w	#$0062, d2			; LDY #$62
	jsr	CODE_C0076F
	moveq	#0, d1				; LDX #$00
CODE_C0594A:
	lea	(DATA_809C7B).l, a0
	move.b	(a0,d1.w), d0
	lea	(SRAM7F+$C000).l, a1
	move.b	d0, (a1,d1.w)			; STA.l $7FC000,x
	lea	(DATA_809C88).l, a0
	move.b	(a0,d1.w), d0
	lea	(SRAM7F+$C080).l, a1
	move.b	d0, (a1,d1.w)			; STA.l $7FC080,x
	addq.b	#1, d1				; INX
	cmpi.b	#$0D, d1
	blo	CODE_C0594A			; BCC
CODE_C0595D:
	addq.l	#4, sp				; PLA : PLA (drop caller's return address)
	rts

CODE_C05960:
	move.b	(W+$00D2).w, d0
	andi.b	#$03, d0
	bne	CODE_C0595D
	jsr	CODE_C061F8
	subq.b	#1, $39(a5)
	subq.b	#1, $3A(a5)
	subq.b	#1, $3B(a5)
	bpl	CODE_C0595D
	clr.b	$39(a5)
	clr.b	$3A(a5)
	clr.b	$3B(a5)
	subq.b	#1, $32(a5)
	bne	CODE_C0595D
	addq.b	#1, $01(a5)
	bra	CODE_C0595D

CODE_C05981:
	move.l	a5, -(sp)			; PHD
	lea	(W).w, a5			; PEA $0000 : PLD
	moveq	#1, d1				; LDX #$01
	moveq	#1, d2				; TXY
	jsr	CODE_C039A6
	clr.b	(W+$00C5).w
	clr.b	(W+$00C1).w
	clr.b	(W+$00BC).w
	clr.b	(W+$00BD).w
	clr.b	(W+$00BE).w
	clr.b	(W+$00BF).w
	clr.b	(W+$00C0).w
	jsr	CODE_C0079D
	move.b	#$07, d0
	or.b	d0, (W+$00CA).w			; TSB.w $00CA
	move.b	#$00, d0
	jsr	CODE_C008E8
	move.b	#$FE, d0
	jsr	CODE_C008E8
	jsr	CODE_C00114
	moveq	#0, d2				; LDY #$00
	jsr	CODE_C016D4
	moveq	#0, d2				; LDY #$00
	jsr	CODE_C03B83
	jsr	CODE_C00114
	move.w	#$0026, d2			; LDY #$26
	jsr	CODE_C03B83
	jsr	CODE_C00114
	move.w	#$0028, d2			; LDY #$28
	jsr	CODE_C03B83
	clr.b	(W+$00B0).w
	clr.b	(W+$00B1).w
	jsr	CODE_C00114
	move.b	#$05, d0
	move.b	d0, (W+$00BA).w
	moveq	#1, d1				; LDX #$01
	moveq	#1, d2				; TXY
	jsr	CODE_C0394E
	movea.l	(sp)+, a5			; PLD
	addq.b	#1, $01(a5)
	rts

; -- CODE_C059EB: menu screen setup (D=0) -----------------------------------
CODE_C059EB:
	lea	(W).w, a5			; PEA $0000 : PLD
	moveq	#1, d1				; LDX #$01
	moveq	#1, d2				; TXY
	jsr	CODE_C039A6
	jsr	CODE_C0079D
	jsr	CODE_C039EB
	jsr	CODE_C03A25
	jsr	CODE_C03D68
	move.b	#$07, d0
	or.b	d0, (W+$00CA).w			; TSB.w $00CA
	move.b	#$02, d0
	move.b	d0, (W+$19CF).w
	move.b	#$07, d0
	move.b	d0, (W+$19FA).w
	jsr	CODE_C00114
	move.b	#$52, d0
	move.l	#$00C05A16, (TRAP_ADDR).l	; STA !REGISTER_BG1AddressAndSize ($2107): PPU register write
	jmp	Trap
	move.b	#$5A, d0
	move.l	#$00C05A1B, (TRAP_ADDR).l	; STA !REGISTER_BG2AddressAndSize ($2108): PPU register write
	jmp	Trap
	move.w	#$0056, d2			; LDY #$56
	jsr	CODE_C016D4
	jsr	CODE_C00114
	move.w	#$005A, d2			; LDY #$5A
	jsr	CODE_C016D4
	jsr	CODE_C00114
	move.b	#$30, d0
	jsr	CODE_C030B7
	clr.w	(W+$00D8).w			; REP #$30
	clr.w	(W+$00DA).w
	clr.w	(W+$0300).w
	move.w	#$3000, d1			; LDX.w #$3000
	move.w	#$0000, d0			; LDA.w #$0000
	lea	(SRAM7F+$BFFE).l, a0
CODE_C05A45:
	clr.w	(a0,d1.w)			; STA.l $7FBFFE,x (word of 0)
	subq.w	#2, d1				; DEX : DEX
	bne	CODE_C05A45
	rts

CODE_C05A4E:
	move.b	#$01, d0
	move.b	d0, (W+$0920).w
	move.b	(W+$0923).w, d0
	moveq	#$10, d3
	eor.b	d3, d0				; EOR #$10
	move.b	d0, (W+$0923).w
	moveq	#0, d1
	move.b	d0, d1				; TAX
	rts

CODE_C05A5D:
	move.l	a5, -(sp)			; PHD
	lea	(W+$19C0).w, a5			; PEA $19C0 : PLD
	move.b	#$91, d0
	move.b	d0, $12(a5)
	move.w	#$D24D, d0			; REP #$20 : LDA #DATA_81D24D (SNES 16-bit value)
	STW	d0, $2C(a5)
	move.w	#$0040, d0
	STWB	d0, $05(a5), $06(a5)
	move.w	#$00A0, d0
	STW	d0, $08(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	$0B(a5), d0
	andi.b	#$03, d0
	jsr	CODE_C03C3C
	movea.l	(sp)+, a5			; PLD
CODE_C05A82:
	rts

; -- CODE_C05A83: per-frame scroll/HDMA tables for the menu (A16 X16) --------
CODE_C05A83:
	move.b	$02(a5), d0
	cmpi.b	#$0D, d0
	bhs	CODE_C05A82			; BCS
	LDW	(W+$00B0).w, d0			; REP #$30
	STW	d0, (W+$1DC8).w
	LDW	(W+$00B4).w, d0
	lea	(SRAM7F+$C000).l, a1
	move.b	d0, $5E(a1)			; STA.l $7FC05E (LE)
	ror.w	#8, d0
	move.b	d0, $5F(a1)
	ror.w	#8, d0
	move.w	#$0120, d0
	LDW	(W+$00B4).w, d3
	sub.w	d3, d0				; SEC : SBC.w $00B4
	cmpi.w	#$00FF, d0
	blo	CODE_C05AA7			; BCC
	move.w	#$00FF, d0
CODE_C05AA7:
	lsr.w	#1, d0				; LSR (X = C)
	move.b	d0, $40(a1)			; STA.l $7FC040
	moveq	#0, d3
	addx.b	d3, d0				; ADC.b #$00 (carry from LSR)
	move.b	d0, $43(a1)			; STA.l $7FC043
	LDW	(W+$00D2).w, d0
	andi.w	#$0001, d0
	bne	CODE_C05AC0
	LDW	$36(a5), d3			; INC.b $36 (A16)
	addq.w	#1, d3
	STW	d3, $36(a5)
CODE_C05AC0:
	LDW	$36(a5), d0
	andi.w	#$001F, d0
	move.w	d0, d2				; TAY
	moveq	#0, d1				; LDX #$0000
CODE_C05AC9:
	lea	(DATA_809C54).l, a0
	move.b	1(a0,d2.w), d0
	lsl.w	#8, d0
	move.b	(a0,d2.w), d0			; LDA.w DATA_809C54,y (16-bit)
	andi.w	#$00FF, d0
	btst	#7, d0				; BIT #$0080
	beq	CODE_C05AD7
	ori.w	#$FF00, d0
CODE_C05AD7:
	LDW	(W+$00B4).w, d3
	add.w	d3, d0				; CLC : ADC.w $00B4
	subi.w	#$0008, d0			; SEC : SBC #$0008
	lea	(SRAM7F+$C080).l, a1
	move.b	d0, (a1,d1.w)			; STA.l $7FC080,x (LE)
	ror.w	#8, d0
	move.b	d0, 1(a1,d1.w)
	ror.w	#8, d0
	addq.w	#1, d2				; INY
	move.w	d2, d0				; TYA
	andi.w	#$001F, d0
	move.w	d0, d2				; TAY
	addq.w	#2, d1				; INX : INX
	cmpi.w	#$0040, d1
	blo	CODE_C05AC9			; BCC
	rts

CODE_C05AF1:
	move.b	d0, -(sp)			; PHA
	move.w	d1, -(sp)			; PHX
	move.b	$0B(a5), d0
	cmpi.b	#$09, d0
	beq	CODE_C05B2D
	move.b	$38(a5), d0
	andi.b	#$1F, d0
	moveq	#0, d1
	move.b	d0, d1				; TAX
	move.b	(W+$00D2).w, d0
	andi.b	#$03, d0
	bne	CODE_C05B07
	addq.b	#1, $38(a5)
CODE_C05B07:
	move.b	$0B(a5), d0
	cmpi.b	#$08, d0
	blo	CODE_C05B20			; BCC
	move.b	(W+$00D2).w, d0
	andi.b	#$7F, d0
	bne	CODE_C05B20
	subq.b	#1, $3A(a5)
	bpl	CODE_C05B20
	cmpi.b	#$FD, d0
	bhs	CODE_C05B20			; BCS
	move.b	#$FD, d0
	move.b	d0, $3A(a5)
CODE_C05B20:
	lea	(DATA_809C54).l, a0
	move.b	(a0,d1.w), d0
	add.b	$3A(a5), d0			; CLC : ADC $3A
	bpl	CODE_C05B2A
	move.b	#$00, d0
CODE_C05B2A:
	move.b	d0, (W+$00BE).w
CODE_C05B2D:
	move.w	(sp)+, d1			; PLX
	move.b	(sp)+, d0			; PLA
	rts
