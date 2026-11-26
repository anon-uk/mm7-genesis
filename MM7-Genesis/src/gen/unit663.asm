; ---------------------------------------------------------------------------
; unit663: Bank $C3 circle HDMA window generator & enemy/mid-boss AI part 1
; (CODE_C31069..CODE_C31322). DB = $80, D = object slot (a5) unless noted, A8 X8.
; ---------------------------------------------------------------------------

CODE_C31069:
	move.l	a5, -(sp)			; PHD
	lea	(W).w, a5			; REP #$30 : LDA #$0000 : TCD
	clr.w	(W+$000A).w			; STZ $0A
	LDW	(W+$0BF0).w, d0			; LDA $0BF0
	cmpi.w	#$0002, d0
	blo.s	CODE_C31084
	cmpi.w	#$00C0, d0
	blo.s	CODE_C31087
	move.w	#$00C0, d0
	bra.s	CODE_C31087

CODE_C31084:
	move.w	#$0002, d0
CODE_C31087:
	STW	d0, (W+$0BF0).w
	STW	d0, (W+$0002).w
	STW	d0, (W+$0010).w
	clr.w	(W+$0000).w
	clr.w	(W+$000C).w
	subq.w	#1, d0				; DEC
	LDW	(W+$000A).w, d3
	add.w	d3, d0				; CLC : ADC $0A
	STW	d0, (W+$0008).w
	STW	d3, (W+$0006).w			; LDA $0A : STA $06
	LDW	(W+$0BF0).w, d0
	lsl.w	#1, d0				; ASL (C=0 since <= $C0)
	neg.w	d0				; EOR #$FFFF : INC
	addq.w	#3, d0				; ADC #$0003 (C=0)
	STW	d0, (W+$0004).w
CODE_C310A9:
	LDW	(W+$0000).w, d0
	LDW	(W+$0002).w, d3
	cmp.w	d3, d0				; CMP $02
	bhs	CODE_C31100			; BCS CODE_C31100
	LDW	(W+$0004).w, d0
	tst.w	d0
	bpl.s	CODE_C310C3
	LDW	(W+$0000).w, d0
	lsl.w	#2, d0				; ASL : ASL (C=0)
	addq.w	#6, d0				; ADC #$0006
	LDW	(W+$0004).w, d3
	add.w	d3, d0				; CLC : ADC $04
	STW	d0, (W+$0004).w
	LDW	(W+$0000).w, d3			; INC $00
	addq.w	#1, d3
	STW	d3, (W+$0000).w
	bra.s	CODE_C310A9

CODE_C310C3:
	LDW	(W+$0000).w, d0
	LDW	(W+$0002).w, d3
	sub.w	d3, d0				; SEC : SBC $02
	lsl.w	#1, d0				; ASL
	lsl.w	#1, d0				; ASL (X = bit shifted out)
	move.w	#$000A, d3
	addx.w	d3, d0				; ADC #$000A (with C from ASL!)
	LDW	(W+$0004).w, d3
	add.w	d3, d0				; CLC : ADC $04
	STW	d0, (W+$0004).w
	LDW	(W+$0006).w, d1			; LDX $06
	move.w	d1, d3
	addq.w	#1, d3				; INC $06
	STW	d3, (W+$0006).w
	LDW	(W+$0000).w, d0			; LDA $00 (high byte B = 0)
	lea	(SRAM7F+$E000).l, a0		; SEP #$21 (A8, C=1)
	move.b	d0, (a0,d1.w)			; STA $7FE000,x
	sub.b	(W+$000C).w, d0			; SBC $0C (C=1)
	move.w	d0, d2				; TAY (X16: full 16-bit B:A)
	LDW	(W+$0008).w, d1			; LDX $08
CODE_C310E3:
	move.b	(W+$0002).w, d0			; LDA $02 (8-bit)
	move.b	d0, (a0,d1.w)			; STA $7FE000,x
	subq.w	#1, d1				; DEX
	subq.w	#1, d2				; DEY
	bne.s	CODE_C310E3
	subq.b	#1, d0				; DEC
	move.b	d0, (a0,d1.w)			; STA $7FE000,x
	STW	d1, (W+$0008).w			; STX $08
	LDW	(W+$0000).w, d0			; REP #$20 : LDA $00
	STW	d0, (W+$000C).w			; STA $0C
	LDW	(W+$0002).w, d3			; DEC $02
	subq.w	#1, d3
	STW	d3, (W+$0002).w
	addq.w	#1, d0				; INC $00
	STW	d0, (W+$0000).w
	bra	CODE_C310A9

CODE_C31100:
	LDW	(W+$000A).w, d1			; LDX $0A
	STW	d1, (W+$0012).w			; STX $12
	andi.w	#$00FF, d1			; SEP #$10
	moveq	#$4D, d2			; LDY #$4D
	LDW	(W+$00D2).w, d0			; LDA $00D2 (A16)
	lsr.w	#1, d0				; LSR
	bcs.s	CODE_C31118
	moveq	#$54, d2			; LDY #$54
	LDW	(W+$000A).w, d0
	addi.w	#$01C0, d0			; CLC : ADC #$01C0
	STW	d0, (W+$000A).w
CODE_C31118:
	jsr	CODE_C0076F
	LDW	(W+$000A).w, d0			; REP #$30 : LDA $0A
	addi.w	#$0100, d0			; CLC : ADC #$0100
	STW	d0, (W+$000A).w
	move.w	d0, d1				; TAX
	move.w	#$00E0, d2			; LDY #$00E0
	move.w	#$00FF, d0			; LDA #$00FF
	lea	(SRAM7F+$E000).l, a0
CODE_C3112D:
	STW	d0, (a0,d1.w)			; STA $7FE000,x (even X)
	addq.w	#2, d1				; INX : INX
	subq.w	#1, d2				; DEY
	bne.s	CODE_C3112D
	LDW	(W+$000A).w, d0
	addi.w	#$01C0, d0
	STW	d0, (W+$0014).w
	LDW	(W+$0BF6).w, d0
	LDW	(W+$0BF0).w, d3
	sub.w	d3, d0				; SEC : SBC $0BF0
	bmi.s	CODE_C3114F
	cmpi.w	#$00E0, d0
	blo.s	CODE_C3114F
	bra	CODE_C311CB

CODE_C3114F:
	STW	d0, (W+$0016).w
	lsl.w	#1, d0				; ASL
	LDW	(W+$000A).w, d3
	add.w	d3, d0				; CLC : ADC $000A
	STW	d0, (W+$0018).w
	LDW	(W+$0BF6).w, d0
	LDW	(W+$0BF0).w, d4
	add.w	d4, d0				; CLC : ADC $0BF0
	bmi	CODE_C311CB
	subq.w	#1, d0				; DEC
	lsl.w	#1, d0				; ASL (X = bit shifted out)
	addx.w	d3, d0				; ADC $0A (with C from ASL)
	STW	d0, (W+$001A).w
CODE_C31167:
	LDW	(W+$0010).w, d3			; DEC $10
	subq.w	#1, d3
	STW	d3, (W+$0010).w
	bmi.s	CODE_C311CB
	LDW	(W+$0012).w, d1			; LDX $12
	lea	(SRAM7F+$E000).l, a0
	moveq	#0, d0				; LDA $7FE000,x : AND #$00FF (byte-safe)
	move.b	(a0,d1.w), d0
	STW	d0, (W+$001C).w
	moveq	#0, d1				; LDX #$0000
	LDW	(W+$0BF4).w, d0
	LDW	(W+$001C).w, d3
	sub.w	d3, d0				; SEC : SBC $1C
	bmi.s	CODE_C31187
	cmpi.w	#$0100, d0
	blo.s	CODE_C31188
	subq.w	#1, d1				; DEX ($FFFF)
CODE_C31187:
	move.w	d1, d0				; TXA
CODE_C31188:
	STW	d0, (W+$001E).w
	LDW	(W+$0BF4).w, d0
	LDW	(W+$001C).w, d3
	add.w	d3, d0				; CLC : ADC $1C
	bpl.s	CODE_C31197
	moveq	#0, d0
	bra.s	CODE_C3119F

CODE_C31197:
	cmpi.w	#$0100, d0
	blo.s	CODE_C3119F
	move.w	#$FFFF, d0
CODE_C3119F:
	STWB	d0, (W+$001F).w, (W+$0020).w	; STA $1F (odd!)
	LDW	(W+$0018).w, d1			; LDX $18
	LDW	(W+$0016).w, d0			; LDA $16
	tst.w	d0
	bmi.s	CODE_C311AD
	LDW	(W+$001E).w, d0			; LDA $1E
	STW	d0, (a0,d1.w)			; STA $7FE000,x (even X)
CODE_C311AD:
	addq.w	#2, d1				; INX : INX
	STW	d1, (W+$0018).w
	LDW	(W+$0016).w, d3			; INC $16
	addq.w	#1, d3
	STW	d3, (W+$0016).w
	LDW	(W+$001A).w, d1			; LDX $1A
	LDW	(W+$0014).w, d3
	cmp.w	d3, d1				; CPX $14
	bhs.s	CODE_C311C3
	LDW	(W+$000A).w, d3
	cmp.w	d3, d1				; CPX $0A
	blo.s	CODE_C311C3
	LDW	(W+$001E).w, d0
	STW	d0, (a0,d1.w)			; STA $7FE000,x (even X)
CODE_C311C3:
	subq.w	#2, d1				; DEX : DEX
	STW	d1, (W+$001A).w
	LDW	(W+$0012).w, d3			; INC $12
	addq.w	#1, d3
	STW	d3, (W+$0012).w
	bra.s	CODE_C31167

CODE_C311CB:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	movea.l	(sp)+, a5			; PLD : RTL
	rts

CODE_C311CF:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C311D5_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C311D5_68k:
	dc.l	CODE_C311DB
	dc.l	CODE_C3125E
	dc.l	CODE_C31233

CODE_C311DB:
	jsr	CODE_C3024A
	move.b	(WRAM7E+$7E1F).l, d0		; LDA $7EFE1F
	move.b	d0, $32(a5)
	move.b	#$09, $26(a5)
	move.b	$0B(a5), d0
	btst	#7, d0				; BIT #$80
	beq.s	CODE_C311F3
	move.b	#$06, $26(a5)
CODE_C311F3:
	move.b	$0B(a5), d0
	andi.b	#$3F, d0
	bne.s	CODE_C311FB
	move.b	#$10, d0
CODE_C311FB:
	lsl.b	#2, d0				; ASL : ASL
	move.b	d0, $33(a5)
	move.w	#$AD25, d0			; REP #$20 : LDA #DATA_80AD25
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd!)
	LDWB	$05(a5), $06(a5), d0		; LDA $05
	STW	d0, $3C(a5)			; STA $3C
	LDW	$08(a5), d0			; LDA $08
	STW	d0, $36(a5)			; STA $36
	clr.w	$38(a5)				; STZ $38 : SEP #$20
CODE_C31212:
	jsr	CODE_C3194E
	move.b	$39(a5), d0
	cmp.b	$26(a5), d0			; CMP $26 : BMI
	bmi.s	CODE_C31212
	clr.b	$39(a5)
	clr.b	$25(a5)
	clr.b	(WRAM7E+$6EFD).l		; STA $7FEEFD
	jsr	CODE_C30163
	jsr	CODE_C31538
	move.b	#$00, d0
	jmp	CODE_C03C3C			; JSL CODE_C03C3C : RTS

CODE_C31233:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	$02(a5), d0
	cmpi.b	#$0E, d0
	bne.s	CODE_C3124D
	subq.b	#1, $39(a5)
	beq.s	CODE_C31244
	jmp	CODE_C03C72

CODE_C31244:
	jsr	CODE_C10165
	jmp	CODE_C108EF

CODE_C3124D:
	move.b	(WRAM7E+$6EFD).l, d0		; LDA $7FEEFD
	beq.s	CODE_C31259
	move.b	#$2C, d0
	jsr	CODE_C03205
CODE_C31259:
	jmp	CODE_C108DE

CODE_C3125E:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C31329_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C31263:
	jsr	CODE_C03C17
CODE_C31267:
	move.b	$02(a5), d0
	cmpi.b	#$0E, d0
	beq.s	CODE_C312D6
	move.b	$32(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	move.b	$25(a5), d0
	beq.s	CODE_C312A6
	bmi.s	CODE_C31293
	jsr	CODE_C3054F
	jsr	CODE_C30450
	beq.s	CODE_C312A6
	bpl.s	CODE_C312A2
CODE_C31283:
	jsr	CODE_C10165
	move.b	#$01, d0
	jsr	CODE_C107BF
	move.b	#$04, d0
	move.b	d0, $01(a5)
	bra.s	CODE_C312D3

CODE_C31293:
	move.b	$2E(a5), d0
	cmpi.b	#$03, d0
	bmi.s	CODE_C31283
	subq.b	#2, d0				; SEC : SBC #$02
	move.b	d0, $2E(a5)
	move.b	#$80, d0
	andi.b	#$7F, $25(a5)			; TRB $25
CODE_C312A2:
	move.b	#$0E, d0
	andi.b	#$F1, $14(a5)			; TRB $14
CODE_C312A6:
	jsr	CODE_C03C72
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05
	STW	d0, $2C(a5)
	LDW	$3C(a5), d0
	STWB	d0, $05(a5), $06(a5)		; STA $05 : SEP #$20
	jsr	CODE_C100F0
	bcc.s	CODE_C312CD
CODE_C312BC:
	move.b	(WRAM7E+$6EFD).l, d0		; LDA $7FEEFD
	beq.s	CODE_C312C8
	move.b	#$2C, d0
	jsr	CODE_C03205
CODE_C312C8:
	jmp	CODE_C108DE

CODE_C312CD:
	LDW	$2C(a5), d0			; REP #$20 : LDA $2C
	STWB	d0, $05(a5), $06(a5)		; STA $05
CODE_C312D3:
	rts					; SEP #$20 : RTS

CODE_C312D6:
	move.b	$25(a5), d0
	beq.s	CODE_C31302
	move.b	(W+$00D2).w, d0
	move.b	$0B(a5), d3
	eor.b	d3, d0
	andi.b	#$01, d0
	beq.s	CODE_C31302
	jsr	CODE_C3054F
	jsr	CODE_C30450
	beq.s	CODE_C31302
	move.b	(W+$0BC7).w, d0
	andi.b	#$0F, d0
	cmpi.b	#$02, d0
	bne.s	CODE_C31302
	LDW	$34(a5), d1			; REP #$10 : LDX $34
	lea	(W+$0025).w, a0
	move.b	(a0,d1.w), d0
	ori.b	#$80, d0
	move.b	d0, (a0,d1.w)
CODE_C31302:
	LDW	$34(a5), d1			; REP #$10 : LDX $34
	lea	(W).w, a0
	move.b	$2E(a0,d1.w), d0		; LDA $002E,x
	beq.s	CODE_C31314
	move.b	$01(a0,d1.w), d0		; LDA $0001,x
	beq.s	CODE_C31322
	cmpi.b	#$04, d0
	bne.s	CODE_C3131F
CODE_C31314:
	move.b	#$04, $01(a5)
	move.b	$0B(a5), d0
	lsl.b	#3, d0				; ASL : ASL : ASL
	move.b	d0, $39(a5)
CODE_C3131F:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

CODE_C31322:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	jmp	CODE_C108EF

DATA_C31329_68k:
	dc.l	CODE_C31339
	dc.l	CODE_C3139A
	dc.l	CODE_C31400
	dc.l	CODE_C31400
	dc.l	CODE_C31453
	dc.l	CODE_C31573
	dc.l	CODE_C3161E
	dc.l	CODE_C31640
