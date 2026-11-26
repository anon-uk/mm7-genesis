; ---------------------------------------------------------------------------
; unit162: Bass boss AI — main loop, initialization, intro, attack states
; (CODE_C32AFF..CODE_C32D84). D = $19C0 (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C32AFF:
	move.b	#$19, d0
	jsr	CODE_C031DA
	moveq	#0, d2				; LDY #$00
	moveq	#2, d1				; LDX #$02
	move.b	$2E(a5), d0
	cmpi.b	#$6F, d0			; CMP #$6F / BCC CODE_C32AE9
	bhs.s	CODE_C32AFF_ge
	jmp	CODE_C32AE9
CODE_C32AFF_ge:
	move.b	(W+$0BEB).w, d0
	beq.s	CODE_C32B1B
	move.b	(W+$0BEC).w, d0
	move.b	d0, $2E(a5)
	bra.s	CODE_C32B23

CODE_C32B1B:
	move.b	#$28, d0
	move.b	d0, (W+$0BEB).w
	jsr	CODE_C33064
CODE_C32B23:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$08, d0
	moveq	#0, d1
	move.b	(W+$0BED).w, d1
	beq.s	CODE_C32B2E
	ori.b	#$02, d0
CODE_C32B2E:
	or.b	d0, $14(a5)			; TSB $14
	move.b	(W+$0BEB).w, d0
	beq.s	CODE_C32B43
	subq.b	#1, (W+$0BEB).w
	move.b	(W+$00D2).w, d0
	andi.b	#$01, d0
	beq.s	CODE_C32B43
	move.b	#$0E, d0			; LDA #$0E / TRB $14
	andi.b	#$F1, $14(a5)
CODE_C32B43:
	jsr	CODE_C03C9E
	move.b	$02(a5), d0
	cmpi.b	#$14, d0
	beq.s	CODE_C32B51
	jsr	CODE_C10301
CODE_C32B51:
	move.b	$17(a5), d0
	andi.b	#$20, d0
	beq.s	CODE_C32B78
	move.b	$0B(a5), d0
	cmpi.b	#$01, d0
	beq.s	CODE_C32B78
	addq.b	#1, $35(a5)
	move.b	$35(a5), d0
	cmpi.b	#$1E, d0
	bne.s	CODE_C32B6E
	jsr	CODE_C33064
	move.b	#$0E, d0			; LDA #$0E / TRB $14
	andi.b	#$F1, $14(a5)
	bra.s	CODE_C32B78

CODE_C32B6E:
	cmpi.b	#$20, d0
	bne.s	CODE_C32B78
	clr.b	$35(a5)
	move.b	#$08, d0			; LDA #$08 / TSB $14
	ori.b	#$08, $14(a5)
CODE_C32B78:
	move.b	(W+$0BEE).w, d0
	bne.s	CODE_C32B97
	LDW	$36(a5), d0			; REP #$20 : INC $36 : LDA $36
	addq.w	#1, d0
	STW	d0, $36(a5)
	cmpi.w	#$04B0, d0			; CMP #$04B0 / BCC
	blo.s	CODE_C32B97
	move.b	$02(a5), d0			; SEP #$30 : LDA $02
	cmpi.b	#$06, d0
	bne.s	CODE_C32B97
	moveq	#1, d1				; LDX #$01
	moveq	#0, d2				; LDY #$00
	jmp	CODE_C32AE9

CODE_C32B97:
	rts

DATA_C32B9C_68k:
	dc.l	CODE_C32C30
	dc.l	CODE_C32C56
	dc.l	CODE_C32D07
	dc.l	CODE_C32C82
	dc.l	CODE_C32CC6
	dc.l	CODE_C32D1A
	dc.l	CODE_C32D40
	dc.l	CODE_C32D92
	dc.l	CODE_C32DA4
	dc.l	CODE_C32E26
	dc.l	CODE_C32E49
	dc.l	CODE_C32E6A
	dc.l	CODE_C32EA4
	dc.l	CODE_C32ECF

DATA_C32BB8_68k:
	dc.l	CODE_C32F45
	dc.l	CODE_C32F50

CODE_C32BBC:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02 : JMP (DATA_C32B9C,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C32B9C_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C32BC1:
	clr.b	$02(a5)
	clr.b	$03(a5)
	moveq	#0, d1
CODE_C32BC7:
	lea	(W+$0BE8).w, a0
	clr.b	(a0,d1.w)			; STZ $0BE8,x
	addq.b	#1, d1
	cmpi.b	#$08, d1
	bne.s	CODE_C32BC7
	move.b	#$40, $15(a5)
	move.b	#$28, $14(a5)
	clr.b	$29(a5)
	clr.b	$2F(a5)
	clr.b	$35(a5)
	clr.b	$38(a5)
	move.b	#$04, $0F(a5)
	move.b	#$7F, $2E(a5)
	move.b	#$02, $31(a5)
CODE_C32BEB:
	move.b	#$02, $30(a5)
	move.b	#$4A, $12(a5)
	move.b	#$40, $1C(a5)
	move.b	#$68, d0
	moveq	#$40, d1
	jsr	CODE_C008F4
	clr.w	$18(a5)				; REP #$20 : STZ $18
	clr.b	$1D(a5)				; STZ $1D (odd 16-bit)
	clr.b	$1E(a5)
	clr.w	$1A(a5)				; STZ $1A
	clr.w	$36(a5)				; STZ $36
	move.w	#$C77F, d0			; LDA #DATA_81C77F : STA $2C
	STW	d0, $2C(a5)
	move.b	$0B(a5), d0			; SEP #$20 : LDA $0B : ASL : ASL : TAX
	lsl.b	#2, d0
	moveq	#0, d1
	move.b	d0, d1
	lea	(DATA_80B2DA).l, a0
	move.b	(a0,d1.w), $01(a5)
	move.b	1(a0,d1.w), $02(a5)
	move.b	3(a0,d1.w), d0			; PHA (popped into X8 below)
	move.b	d0, -(sp)
	move.b	2(a0,d1.w), d0
	move.b	d0, $34(a5)
	jsr	CODE_C03C3C
	moveq	#0, d1				; PLX (X8)
	move.b	(sp)+, d1
	move.w	d1, d3				; JMP (DATA_C32BB8,x)
	add.w	d3, d3
	lea	DATA_C32BB8_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C32C30:
	move.w	#$11FF, d0			; REP #$30 : LDA #$11FF
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d3	; CMP $1DC5 (odd 16-bit LE)
	cmp.w	d3, d0
	bhs.s	CODE_C32C55			; BCS CODE_C32C55
	move.w	#$F800, d0
	STW	d0, $1A(a5)
	move.b	#$27, d0			; SEP #$30 : LDA #$27
	jsr	CODE_C030B7
	move.b	#$F0, d0
	jsr	CODE_C30EB0
	move.b	#$80, d0			; LDA #$80 / TSB $38
	ori.b	#$80, $38(a5)
	move.b	#$02, d0
	move.b	d0, $02(a5)
CODE_C32C55:
	rts

CODE_C32C56:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq.s	CODE_C32C79
	move.b	#$4E, d0
	jsr	CODE_C031DA
	move.b	#$04, $02(a5)
	move.b	#$10, (W+$0BE8).w
	move.b	#$3C, (W+$0BE9).w
	jsr	CODE_C30EE7
	move.b	#$0E, d0
	jmp	CODE_C32F21

CODE_C32C79:
	jsr	CODE_C10270
	move.b	#$0D, d0
	jmp	CODE_C32F21

CODE_C32C82:
	move.b	(W+$0BE8).w, d0
	bne.s	CODE_C32CA0
	jsr	CODE_C32F8D			; returns carry in C/X
	bcc.s	CODE_C32CA3
	move.b	$17(a5), d0
	andi.b	#$10, d0
	bne.s	CODE_C32CA3
	move.b	#$40, $1A(a5)
	move.b	#$06, $1B(a5)
	move.b	#$08, d0
	move.b	d0, $02(a5)
	move.b	d0, $29(a5)
CODE_C32CA0:
	subq.b	#1, (W+$0BE8).w
CODE_C32CA3:
	jsr	CODE_C30163
	jsr	CODE_C102A9
	jsr	CODE_C32F7B
	jsr	CODE_C32FD6
	move.b	$17(a5), d0
	andi.b	#$10, d0
	bne.s	CODE_C32CBC
CODE_C32CB7:
	move.b	#$2A, d0
	jmp	CODE_C32F2E

CODE_C32CBC:
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.s	CODE_C32CC5
	tst.b	$17(a5)				; BIT $17 / BMI
	bmi.s	CODE_C32CB7
CODE_C32CC5:
	rts

CODE_C32CC6:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq.s	CODE_C32CE2
	move.b	#$4E, d0
	jsr	CODE_C031DA
	move.b	#$06, $02(a5)
	move.b	#$10, (W+$0BE8).w
	clr.b	$29(a5)
	move.b	#$03, d0
	jmp	CODE_C32F21

CODE_C32CE2:
	jsr	CODE_C102A9
	jsr	CODE_C32F7B
	jsr	CODE_C32FD6
	move.b	$17(a5), d0
	andi.b	#$10, d0
	bne.s	CODE_C32CFD
CODE_C32CF2:
	move.b	#$12, d0
	tst.b	$1B(a5)				; BIT $1B / BPL
	bpl.s	CODE_C32CFA
	move.b	#$13, d0
CODE_C32CFA:
	jmp	CODE_C32F21

CODE_C32CFD:
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.s	CODE_C32D06
	tst.b	$17(a5)				; BIT $17 / BMI
	bmi.s	CODE_C32CF2
CODE_C32D06:
	rts

CODE_C32D07:
	tst.b	$17(a5)				; BIT $17 / BPL
	bpl.s	CODE_C32D19
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.s	CODE_C32D19
	addq.b	#2, $02(a5)			; INC $02 : INC $02
	move.b	#$2A, d0
	jmp	CODE_C32F21

CODE_C32D19:
	rts

CODE_C32D1A:
	jsr	CODE_C30163
	move.b	#$70, d0			; REP #$10
	move.w	#$1238, d1
	btst	#6, $14(a5)			; BIT $14 / BVC
	beq.s	CODE_C32D2E
	move.b	#$30, d0
	move.w	#$12E0, d1
CODE_C32D2E:
	STW	d1, (W+$0C50).w			; STX $0C50 (16-bit LE)
	jsr	CODE_C30E73
	move.b	#$0C, $02(a5)
	addq.b	#1, $2F(a5)
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	rts					; returns X16; caller C32B23 does SEP #$30

CODE_C32D40:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq.s	CODE_C32D84
	move.b	#$4E, d0
	jsr	CODE_C031DA
	move.b	#$0E, $02(a5)
	clr.b	(W+$00F2).w
	move.b	#$3C, (W+$0BE8).w
	jsr	CODE_C10893			; returns X16 in d1, Z=1 if slot found
	bne.s	CODE_C32D84
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	#$31, $0A(a0,d1.w)
	clr.b	$0B(a0,d1.w)
	clr.b	$01(a0,d1.w)
	move.w	#$0020, d0			; REP #$30 : LDA #$0020
	btst	#6, $14(a5)			; BIT $13 (16-bit: V = bit 6 of $14) / BVC
	beq.s	CODE_C32D79
	neg.w	d0				; EOR #$FFFF : INC
CODE_C32D79:
	LDWB	$05(a5), $06(a5), d3		; CLC : ADC $05
	add.w	d3, d0
	lea	(W).w, a0
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)	; STA $0005,x
	LDW	$06(a5), d0			; LDA $06 : STA $0006,x
	STWB	d0, $06(a0,d1.w), $07(a0,d1.w)
CODE_C32D84:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C102A9
	jsr	CODE_C32F7B
	move.b	#$13, d0
	jmp	CODE_C32F21
