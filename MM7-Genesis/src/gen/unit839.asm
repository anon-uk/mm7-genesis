; ---------------------------------------------------------------------------
; unit839: Bank $D8 object code CODE_D8B1BB..CODE_D8B3DE (round-2 stubs)
;          table targets of CODE_D8B194 / CODE_D8B3xx state machines.
; D = object slot (a5), DB = $80, A8 X8 unless noted.
; Each routine returns A = animation id (d0.b) to its dispatcher.
; ---------------------------------------------------------------------------

CODE_D8B1BB:
	addq.b	#1, (W+$00F2).w
	move.b	#$1F, d0
	move.b	d0, (W+$00F1).w
CODE_D8B1C3:
	move.b	#$06, d0
	rts

CODE_D8B1C6:
	jsr	CODE_C10893			; slot in d1 (X16), Z flag
	bne	CODE_D8B1EF
	lea	(W).w, a0
	addq.b	#1, (W+$00F2).w
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x
	move.b	#$31, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$02, d0
	move.b	d0, $0B(a0,d1.w)
	move.b	#$04, d0
	move.b	d0, (W+$0BEF).w
	move.w	a5, d0				; REP #$21 : TDC
	subi.w	#$8000, d0
	STW	d0, $36(a0,d1.w)		; STA.w $0036,x
	LDWB	$05(a5), $06(a5), d0		; LDA $05
	addi.w	#$0020, d0			; ADC #$0020 (C=0)
	move.b	d0, $05(a0,d1.w)		; STA.w $0005,x (odd)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
CODE_D8B1EF:
	ori	#$11, ccr			; SEP #$21 : carry set on return
	bra	CODE_D8B1C3

CODE_D8B1F3:
	addq.b	#1, (W+$00F2).w
	move.w	#$0780, d0			; REP #$20
	STW	d0, $1A(a5)
	clr.w	$18(a5)
	bra	CODE_D8B1EF

CODE_D8B201:
	jsr	CODE_C102A9
	LDW	$08(a5), d0			; REP #$30 : LDA $08
	cmpi.w	#$0858, d0
	bhs	CODE_D8B245			; BCS
	move.w	#$0040, d0
	jsr	CODE_C031DA
	addq.b	#1, (W+$00F2).w			; INC.w $00F2 (A16: 16-bit inc, LE)
	bcc	CODE_D8B201_nc
	addq.b	#1, (W+$00F3).w
CODE_D8B201_nc:
	jsr	CODE_D88B00
	move.w	#$06B0, d0
	STW	d0, (W+$0BF4).w
	move.w	#$0848, d0
	STW	d0, (W+$0BF6).w
	move.w	#$00C0, d0
	STW	d0, (W+$0BF0).w
	clr.b	(W+$00BE).w			; STZ.w $00BE (16) : STZ.w $00BF (16)
	clr.b	(W+$00BF).w
	clr.b	(W+$00BF).w
	clr.b	(W+$00C0).w
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$33, d0
	move.b	d0, (W+$00BD).w
	move.b	#$10, d0
	move.b	d0, (W+$00BC).w
	move.b	#$20, d0
	move.b	d0, (W+$00C5).w
CODE_D8B245:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$12, d0
	rts

CODE_D8B24A:
	move.b	(W+$00D1).w, d0
	andi.b	#$01, d0
	bne	CODE_D8B26A
	addq.b	#1, (W+$00BE).w
	addq.b	#1, (W+$00BF).w
	addq.b	#1, (W+$00C0).w
	move.b	#$1F, d0
	cmp.b	(W+$00BE).w, d0
	bhs	CODE_D8B26A			; BCS
	move.b	d0, (W+$00BE).w
	move.b	d0, (W+$00BF).w
	move.b	d0, (W+$00C0).w
CODE_D8B26A:
	subq.b	#1, (W+$0BF0).w			; REP #$31 : DEC.w $0BF0 (16-bit LE dec)
	bcc	CODE_D8B26A_nb
	subq.b	#1, (W+$0BF1).w
CODE_D8B26A_nb:
	move.w	#$0004, d0
	LDW	(W+$0BF0).w, d3
	cmp.w	d3, d0
	blo	CODE_D8B28B			; BCC
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	addq.b	#1, (W+$00F2).w
	moveq	#$15, d2			; LDY #$15
	jsr	CODE_C00791
	moveq	#$1C, d2			; LDY #$1C
	jsr	CODE_C00791
	move.b	#$25, d0
	rts

CODE_D8B28B:
	LDW	(W+$0BF2).w, d0			; C=0 here (BCC taken)
	addi.w	#$0004, d0			; ADC #$0004
	cmpi.w	#$005A, d0
	blo	CODE_D8B299			; BCC
	subi.w	#$005A, d0			; SBC #$005A (C=1: BCC not taken)
CODE_D8B299:
	STW	d0, (W+$0BF2).w
	jsr	CODE_D88BAF
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$12, d0
	moveq	#0, d1
	move.b	(W+$00BE).w, d1			; LDX.w $00BE (X8)
	cmpi.b	#$1F, d1
	bne	CODE_D8B2CC
	move.b	#$73, d0
	moveq	#$40, d1
	jsr	CODE_C008F4
	move.b	#$F2, d0
	moveq	#$70, d1
	jsr	CODE_C008F4
	move.b	#$20, d0
	move.b	d0, (W+$0BEF).w
	move.b	#$50, d0
	move.b	d0, $08(a5)
	move.b	#$08, d0
	move.b	d0, $09(a5)
	addq.b	#1, $16(a5)
	move.b	#$25, d0
CODE_D8B2CC:
	rts

CODE_D8B2CD:
	moveq	#$2A, d2			; LDY #$2A
	jsr	CODE_C0076F
	move.b	#$7F, d0
	move.b	d0, (SRAM7F+$C000).l
	move.b	d0, (SRAM7F+$C003).l
	move.b	d0, (SRAM7F+$C010).l
	move.b	d0, (SRAM7F+$C013).l
	move.b	#$B1, d0
	move.b	d0, (SRAM7F+$C001).l
	move.b	d0, (SRAM7F+$C004).l
	move.b	d0, (W+$0BE9).w
	move.b	#$AF, d0
	move.b	d0, (SRAM7F+$C002).l
	move.b	d0, (SRAM7F+$C005).l
	move.b	d0, (W+$0BEF).w
	move.b	#$00, d0
	move.b	d0, (SRAM7F+$C006).l
	move.b	d0, (SRAM7F+$C016).l
	addq.b	#1, (W+$00F2).w
	clr.b	(W+$0BE8).w
	move.b	#$23, d0
	move.b	d0, (W+$00BD).w
	move.b	#$74, d0
	jsr	CODE_C031DA
	bra	CODE_D8B375

CODE_D8B31C:
	moveq	#0, d2				; LDY #$00
	move.b	#$01, d0
	move.b	d0, (W+$0920).w
	move.b	(W+$0923).w, d0
	eori.b	#$10, d0
	move.b	d0, (W+$0923).w
	moveq	#0, d1				; TAX
	move.b	d0, d1
	move.b	(W+$00D2).w, d0
	andi.b	#$03, d0
	bne	CODE_D8B340
	addq.b	#1, (W+$0BE8).w
	move.b	#$20, d0
	cmp.b	(W+$0BE8).w, d0
	bhs	CODE_D8B340			; BCS
	move.b	d0, (W+$0BE8).w
CODE_D8B340:
	move.b	(W+$0BE9).w, d0
	sub.b	(W+$0BE8).w, d0			; SEC : SBC
	bcc	CODE_D8B34C			; SNES BCS (no borrow) = 68k bcc
	move.b	#$00, d0
	addq.b	#1, d2				; INY
CODE_D8B34C:
	move.b	d0, (W+$0BE9).w
	lea	(SRAM7F+$C001).l, a0
	move.b	d0, (a0,d1.w)			; STA.l $7FC001,x
	lea	(SRAM7F+$C004).l, a0
	move.b	d0, (a0,d1.w)			; STA.l $7FC004,x
	move.b	(W+$0BEF).w, d0
	add.b	(W+$0BE8).w, d0			; CLC : ADC
	bcc	CODE_D8B363
	move.b	#$FF, d0
	addq.b	#1, d2				; INY
CODE_D8B363:
	move.b	d0, (W+$0BEF).w
	lea	(SRAM7F+$C002).l, a0
	move.b	d0, (a0,d1.w)			; STA.l $7FC002,x
	lea	(SRAM7F+$C005).l, a0
	move.b	d0, (a0,d1.w)			; STA.l $7FC005,x
	cmpi.b	#$02, d2
	blo	CODE_D8B375			; BCC
	addq.b	#1, (W+$00F2).w
CODE_D8B375:
	move.b	#$25, d0
	rts

CODE_D8B378:
	move.b	(W+$00D2).w, d0
	andi.b	#$03, d0
	bne	CODE_D8B375
	subq.b	#1, (W+$00BE).w
	subq.b	#1, (W+$00BF).w
	subq.b	#1, (W+$00C0).w
	bne	CODE_D8B375
	move.b	#$08, d0
	move.b	d0, $33(a5)
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	addq.b	#1, (W+$00F2).w
	move.b	#$08, d0
	move.b	d0, $33(a5)
	moveq	#$2A, d2			; LDY #$2A
	jsr	CODE_C00791
	bra	CODE_D8B375

CODE_D8B3A1:
	jsr	CODE_C102A9
	jsr	CODE_C32F77
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_D8B3C3
	move.b	#$4E, d0
	jsr	CODE_C031DA
	jsr	CODE_C302C0
	addq.b	#1, (W+$00F2).w
	move.b	#$2B, d0
	move.b	d0, $34(a5)
	move.b	#$17, d0
	rts
CODE_D8B3C3:
	move.b	#$28, d0
	rts

CODE_D8B3C6:
	jsr	CODE_C302D0
	bcc	CODE_D8B3DC			; carry-return convention
	clr.b	(W+$0BC6).w
	jsr	CODE_C30EE7
	move.b	#$16, d0
	move.b	d0, $01(a5)
	move.b	#$0A, d0
	move.b	d0, (W+$0BE8).w
CODE_D8B3DC:
	move.b	#$2B, d0
	rts
