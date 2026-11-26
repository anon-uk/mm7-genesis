; ---------------------------------------------------------------------------
; unit425: bank C0 - ending/cutscene setup, HDMA wave, dialogue/cutscene
; driver (CODE_C059EB .. CODE_C05C83).
; Hand-translated from MM7-Disasm/MM7/Routine_Macros_MM7.asm (lines 12043-12387).
; ---------------------------------------------------------------------------

; -- CODE_C059EB (A8 X8 -> returns A16 X16, D=0) -----------------------------
CODE_C059EB:
	lea	(W).w, a5			; PEA $0000 : PLD
	moveq	#$01, d1			; LDX #$01
	moveq	#$01, d2			; TXY
	jsr	CODE_C039A6
	jsr	CODE_C0079D
	jsr	CODE_C039EB
	jsr	CODE_C03A25
	jsr	CODE_C03D68
	move.b	#$07, d0			; LDA #$07 : TSB $00CA
	or.b	d0, (W+$00CA).w
	move.b	#$02, d0			; LDA #$02 : STA $19CF
	move.b	d0, (W+$19CF).w
	move.b	#$07, d0			; LDA #$07 : STA $19FA
	move.b	d0, (W+$19FA).w
	jsr	CODE_C00114
	move.b	#$52, d0			; STA $2107 (BG1SC) - skipped HW poke
	move.b	#$5A, d0			; STA $2108 (BG2SC) - skipped HW poke
	moveq	#$56, d2			; LDY #$56
	jsr	CODE_C016D4
	jsr	CODE_C00114
	moveq	#$5A, d2			; LDY #$5A
	jsr	CODE_C016D4
	jsr	CODE_C00114
	move.b	#$30, d0			; LDA #$30
	jsr	CODE_C030B7
	clr.w	(W+$00D8).w			; REP #$30 : STZ $00D8
	clr.w	(W+$00DA).w			; STZ $00DA
	clr.w	(W+$0300).w			; STZ $0300
	move.w	#$3000, d1			; LDX #$3000
	move.w	#$0000, d0			; LDA #$0000
	lea	(SRAM7F+$BFFE).l, a0
CODE_C05A45:
	move.w	d0, (a0,d1.w)			; STA $7FBFFE,x (0 -> even addr)
	subq.w	#2, d1				; DEX : DEX
	bne	CODE_C05A45
	rts

; -- CODE_C05A4E (A8 X8) ----------------------------------------------------
CODE_C05A4E:
	move.b	#$01, d0			; LDA #$01
	move.b	d0, (W+$0920).w			; STA $0920
	move.b	(W+$0923).w, d0			; LDA $0923
	eori.b	#$10, d0			; EOR #$10
	move.b	d0, (W+$0923).w			; STA $0923
	move.b	d0, d1				; TAX (X8: high byte stays 0)
	rts

; -- CODE_C05A5D (A8 X8) ----------------------------------------------------
CODE_C05A5D:
	move.l	a5, -(sp)			; PHD
	lea	(W+$19C0).w, a5			; PEA $19C0 : PLD
	move.b	#$91, d0			; LDA #$91
	move.b	d0, $12(a5)			; STA $12
	move.w	#$D24D, d0			; REP #$20 : LDA #DATA_81D24D
	STW	d0, $2C(a5)			; STA $2C
	move.w	#$0040, d0			; LDA #$0040
	STWB	d0, $05(a5), $06(a5)		; STA $05
	move.w	#$00A0, d0			; LDA #$00A0
	STW	d0, $08(a5)			; STA $08
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	$0B(a5), d0			; LDA $0B
	andi.b	#$03, d0			; AND #$03
	jsr	CODE_C03C3C
	movea.l	(sp)+, a5			; PLD
CODE_C05A82:
	rts

; -- CODE_C05A83 (A8 X8 -> returns A16 X16, D=$19C0) ------------------------
CODE_C05A83:
	move.b	$02(a5), d0			; LDA $02
	cmpi.b	#$0D, d0			; CMP #$0D
	bhs	CODE_C05A82			; BCS
	LDW	(W+$00B0).w, d0			; REP #$30 : LDA $00B0
	STW	d0, (W+$1DC8).w			; STA $1DC8
	LDW	(W+$00B4).w, d0			; LDA $00B4
	STW	d0, (SRAM7F+$C05E).l		; STA $7FC05E
	move.w	#$0120, d0			; LDA #$0120
	LDW	(W+$00B4).w, d3
	sub.w	d3, d0				; SEC : SBC $00B4
	cmpi.w	#$00FF, d0			; CMP #$00FF
	blo	CODE_C05AA7			; BCC
	move.w	#$00FF, d0			; LDA #$00FF
CODE_C05AA7:
	lsr.w	#1, d0				; LSR (bit 0 -> C and X)
	move.b	d0, (SRAM7F+$C040).l		; SEP #$20 : STA $7FC040 (preserves X)
	moveq	#0, d3
	addx.b	d3, d0				; ADC #$00 (adds X)
	move.b	d0, (SRAM7F+$C043).l		; STA $7FC043
	LDW	(W+$00D2).w, d0			; REP #$20 : LDA $00D2
	andi.w	#$0001, d0			; AND #$0001
	bne	CODE_C05AC0
	LDW	$36(a5), d3			; INC $36 (16-bit)
	addq.w	#1, d3
	STW	d3, $36(a5)
CODE_C05AC0:
	LDW	$36(a5), d0			; LDA $36
	andi.w	#$001F, d0			; AND #$001F
	move.w	d0, d2				; TAY
	moveq	#0, d1				; LDX #$0000
	lea	DATA_809C54, a0
	lea	(SRAM7F+$C080).l, a1
CODE_C05AC9:
	moveq	#0, d0
	move.b	(a0,d2.w), d0			; LDA DATA_809C54,y : AND #$00FF
	btst	#7, d0				; BIT #$0080
	beq	CODE_C05AD7
	ori.w	#$FF00, d0			; ORA #$FF00
CODE_C05AD7:
	LDW	(W+$00B4).w, d3
	add.w	d3, d0				; CLC : ADC $00B4
	subq.w	#8, d0				; SEC : SBC #$0008
	STW	d0, (a1,d1.w)			; STA $7FC080,x (even X)
	addq.w	#1, d2				; INY
	move.w	d2, d0				; TYA
	andi.w	#$001F, d0			; AND #$001F
	move.w	d0, d2				; TAY
	addq.w	#2, d1				; INX : INX
	cmpi.w	#$0040, d1			; CPX #$0040
	blo	CODE_C05AC9			; BCC
	rts

; -- CODE_C05AF1 (A8 X8, D=$19C0) -------------------------------------------
CODE_C05AF1:
	move.b	d0, -(sp)			; PHA
	move.w	d1, -(sp)			; PHX
	move.b	$0B(a5), d0			; LDA $0B
	cmpi.b	#$09, d0			; CMP #$09
	beq	CODE_C05B2D
	move.b	$38(a5), d0			; LDA $38
	andi.b	#$1F, d0			; AND #$1F
	move.b	d0, d1				; TAX (X8)
	move.b	(W+$00D2).w, d0			; LDA $00D2
	andi.b	#$03, d0			; AND #$03
	bne	CODE_C05B07
	addq.b	#1, $38(a5)			; INC $38
CODE_C05B07:
	move.b	$0B(a5), d0			; LDA $0B
	cmpi.b	#$08, d0			; CMP #$08
	blo	CODE_C05B20			; BCC
	move.b	(W+$00D2).w, d0			; LDA $00D2
	andi.b	#$7F, d0			; AND #$7F
	bne	CODE_C05B20
	subq.b	#1, $3A(a5)			; DEC $3A
	bpl	CODE_C05B20
	cmpi.b	#$FD, d0			; CMP #$FD (compares A, not $3A)
	bhs	CODE_C05B20			; BCS
	move.b	#$FD, d0			; LDA #$FD
	move.b	d0, $3A(a5)			; STA $3A
CODE_C05B20:
	lea	DATA_809C54, a0
	move.b	(a0,d1.w), d0			; LDA DATA_809C54,x
	add.b	$3A(a5), d0			; CLC : ADC $3A
	bpl	CODE_C05B2A
	move.b	#$00, d0			; LDA #$00
CODE_C05B2A:
	move.b	d0, (W+$00BE).w			; STA $00BE
CODE_C05B2D:
	move.w	(sp)+, d1			; PLX
	move.b	(sp)+, d0			; PLA
	rts

; -- CODE_C05B30 (cutscene/intermission main loop) --------------------------
CODE_C05B30:
	move.l	a5, -(sp)			; PHD
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	d0, -(sp)			; PHA
	jsr	CODE_C03D68
	move.b	(sp)+, d0			; PLA
	lea	(W+$1DC0).w, a5			; PEA $1DC0 : PLD
	move.b	d0, $3C(a5)			; STA $3C
	bsr	CODE_C05BB3
CODE_C05B41:
	clr.w	(W+$09CA).w			; REP #$20 : STZ $09CA
	clr.w	(W+$09CC).w			; STZ $09CC
	clr.w	(W+$09CE).w			; STZ $09CE
	jsr	CODE_C0671F			; SEP #$20
	bsr	CODE_C05B87
	jsr	CODE_C20000
	jsr	CODE_C30740
	lea	(W+$1DC0).w, a5			; PEA $1DC0 : PLD
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05
	STW	d0, (W+$00AE).w			; STA $00AE
	STW	d0, (W+$00D8).w			; STA $00D8
	LDW	$08(a5), d0			; LDA $08
	STW	d0, (W+$00B0).w			; STA $00B0
	STW	d0, (W+$00DA).w			; STA $00DA
	move.b	$32(a5), d0			; SEP #$20 : LDA $32
	bne	CODE_C05B82
	jsr	CODE_C03D7B
	jsr	CODE_C00114
	addq.b	#1, $33(a5)			; INC $33
	bra	CODE_C05B41

CODE_C05B82:
	jsr	CODE_C00170
	movea.l	(sp)+, a5			; PLD
	rts

; -- CODE_C05B87 (A8 X8) ----------------------------------------------------
CODE_C05B87:
	lea	(W+$1DC0).w, a5			; PEA $1DC0 : PLD
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05
	STWB	d0, $1F(a5), $20(a5)		; STA $1F
	LDW	$08(a5), d0			; LDA $08
	STWB	d0, $21(a5), $22(a5)		; STA $21
	move.b	$38(a5), d0			; SEP #$20 : LDA $38
	beq	CODE_C05B9F
	subq.b	#1, $38(a5)			; DEC $38
	bra	CODE_C05BA4

CODE_C05B9F:
	move.b	$01(a5), d1			; LDX $01 (X8)
	move.w	d1, d3				; JSR (DATA_C05BA5,x)
	add.w	d3, d3
	lea	DATA_C05BA5_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
CODE_C05BA4:
	rts

DATA_C05BA5_68k:
	dc.l	CODE_C05BB3
	dc.l	CODE_C05CA6
	dc.l	CODE_C05DD8
	dc.l	CODE_C05E24
	dc.l	CODE_C05EFF
	dc.l	CODE_C06027
	dc.l	CODE_C06076

; -- CODE_C05BB3 (A8 X8) ----------------------------------------------------
CODE_C05BB3:
	moveq	#$01, d1			; LDX #$01
	moveq	#$01, d2			; TXY
	jsr	CODE_C039A6
	lea	(W).w, a5			; PEA $0000 : PLD
	jsr	CODE_C039EB
	jsr	CODE_C03A25
	jsr	CODE_C0079D
	move.b	#$07, d0			; LDA #$07 : TSB $00CA
	or.b	d0, (W+$00CA).w
	move.b	(W+$1DFC).w, d0			; LDA $1DFC
	lsl.b	#1, d0				; ASL
	move.b	d0, d1				; TAX (X8)
	move.w	d1, d3				; JSR (DATA_C05C1C,x)
	add.w	d3, d3
	lea	DATA_C05C1C_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	clr.w	(W+$0BE8).w			; REP #$20 : STZ $0BE8
	clr.w	(W+$0BEA).w			; STZ $0BEA
	clr.w	(W+$0BEC).w			; STZ $0BEC
	clr.w	(W+$0BEE).w			; STZ $0BEE
	move.w	#$0108, d0			; LDA #$0108
	jsr	CODE_C008DC
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$04, d0			; LDA #$04
	jsr	CODE_C008E8
	move.b	#$16, d0			; LDA #$16
	move.b	d0, (W+$00BA).w			; STA $00BA
	jsr	CODE_C00114
	moveq	#$03, d1			; LDX #$03
	moveq	#$01, d2			; LDY #$01
	jsr	CODE_C0394E
	lea	(W+$1DC0).w, a5			; PEA $1DC0 : PLD
	move.b	#$29, d0			; LDA #$29
	move.b	$3C(a5), d1			; LDX $3C
	cmpi.b	#$03, d1			; CPX #$03
	bne	CODE_C05C0E
	move.b	#$2A, d0			; LDA #$2A
CODE_C05C0E:
	jsr	CODE_C030B7
	move.b	$3C(a5), d1			; LDX $3C
	lea	DATA_809CD6, a0
	move.b	(a0,d1.w), d0			; LDA DATA_809CD6,x
	move.b	d0, $01(a5)			; STA $01
	clr.b	$32(a5)				; STZ $32
	rts

DATA_C05C1C_68k:
	dc.l	CODE_C05C24
	dc.l	CODE_C05C56
	dc.l	CODE_C05C73
	dc.l	CODE_C05C83

; -- CODE_C05C24 (A8 X8, D=0) -----------------------------------------------
CODE_C05C24:
	moveq	#$62, d2			; LDY #$62
	jsr	CODE_C016D4
	jsr	CODE_C00114
	moveq	#$64, d2			; LDY #$64
	jsr	CODE_C016D4
	jsr	CODE_C00114
	moveq	#$66, d2			; LDY #$66
	jsr	CODE_C016D4
	jsr	CODE_C00114
	move.b	#$70, d0			; LDA #$70
	jsr	CODE_C050BD
	moveq	#$64, d1			; LDX #$64
	jsr	CODE_C050E2
	jsr	CODE_C00114
	move.b	#$94, d0			; LDA #$94
	jsr	CODE_C050BD
	moveq	#$70, d1			; LDX #$70
	jsr	CODE_C050E2
	jmp	CODE_C00114

; -- CODE_C05C56 (A8 X8, D=0) -----------------------------------------------
CODE_C05C56:
	moveq	#$66, d2			; LDY #$66
	jsr	CODE_C016D4
	jsr	CODE_C00114
	moveq	#$64, d2			; LDY #$64
	jsr	CODE_C016D4
	jsr	CODE_C00114
	move.b	#$AD, d0			; LDA #$AD
	jsr	CODE_C050BD
	moveq	#$70, d1			; LDX #$70
	jsr	CODE_C050E2
	jmp	CODE_C00114

; -- CODE_C05C73 (A8 X8, D=0) -----------------------------------------------
CODE_C05C73:
	moveq	#$66, d2			; LDY #$66
	jsr	CODE_C016D4
	jsr	CODE_C00114
	moveq	#$64, d2			; LDY #$64
	jsr	CODE_C016D4
	jmp	CODE_C00114

; -- CODE_C05C83 (A8 X8, D=0) -----------------------------------------------
CODE_C05C83:
	moveq	#$66, d2			; LDY #$66
	jsr	CODE_C016D4
	jsr	CODE_C00114
	moveq	#$64, d2			; LDY #$64
	jsr	CODE_C016D4
	jsr	CODE_C00114
	move.b	#$AD, d0			; LDA #$AD
	jsr	CODE_C050BD
	moveq	#$70, d1			; LDX #$70
	jsr	CODE_C050E2
	jsr	CODE_C00114
	move.b	#$01, d0			; LDA #$01
	move.b	d0, (W+$00B3).w			; STA $00B3
	rts
