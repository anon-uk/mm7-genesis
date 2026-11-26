; ---------------------------------------------------------------------------
; unit457: Super Adapter ladder-down, hurt, shock, freeze, bubble, and cutscene
; states (CODE_C13BE2..CODE_C13E39). Hand-translated from Routine_Macros_MM7.asm.
; D = $0C00 (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C13BE2:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : JMP (DATA_C13BE7,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C13BE7_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C13BE7_68k:
	dc.l	CODE_C13BED
	dc.l	CODE_C13BFE
	dc.l	CODE_C13C13

CODE_C13BED:
	move.b	#$02, $03(a5)
	clr.b	$75(a5)
	move.b	#$04, d0
	jsr	CODE_C03C3C
	clr.b	$77(a5)
	jsr	CODE_C1178A
CODE_C13BFE:
	subq.b	#1, $56(a5)
	bne.s	CODE_C13C10
	move.b	#$04, $03(a5)
	move.b	#$06, $56(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
CODE_C13C10:
	jmp	CODE_C11750

CODE_C13C13:
	subq.b	#1, $56(a5)
	bne.s	CODE_C13C10
	move.b	#$02, d0
	jsr	CODE_C03C3C
	jmp	CODE_C11773

CODE_C13C20:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : JMP (DATA_C13C25,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C13C25_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C13C25_68k:
	dc.l	CODE_C13C2B
	dc.l	CODE_C13C41
	dc.l	CODE_C13C51

CODE_C13C2B:
	move.b	#$02, $03(a5)
	clr.b	$75(a5)
	move.b	#$19, d0
	moveq	#0, d1
	move.b	(W+$0BC9).w, d1			; LDX $0BC9 : BEQ
	beq.s	CODE_C13C3A
	move.b	#$22, d0
CODE_C13C3A:
	jsr	CODE_C03C3C
	jsr	CODE_C11843
CODE_C13C41:
	tst.b	(W+$0BC9).w			; LDA $0BC9 : BPL
	bpl.s	CODE_C13C4E
	clr.b	(W+$0BC9).w
	moveq	#$19, d1
	jsr	CODE_C130CD
CODE_C13C4E:
	jmp	CODE_C117C6

CODE_C13C51:
	tst.b	(W+$0BC9).w			; LDA $0BC9 : BPL
	bpl.s	CODE_C13C5E
	clr.b	(W+$0BC9).w
	moveq	#$19, d1
	jsr	CODE_C130CD
CODE_C13C5E:
	subq.b	#1, $4E(a5)
	bne.s	CODE_C13C76
	move.b	$5A(a5), d0
	btst	#1, d0				; BIT #$02 : BNE
	bne.s	CODE_C13C73
	move.b	#$08, $02(a5)
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	d0, $29(a5)
	rts

CODE_C13C73:
	jmp	CODE_C13293

CODE_C13C76:
	move.b	#$01, $29(a5)
	move.b	$5A(a5), d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq.s	CODE_C13C88
	clr.b	$77(a5)
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	clr.b	$29(a5)
CODE_C13C88:
	clr.b	$18(a5)
	clr.b	$19(a5)
	jsr	CODE_C102A9
	jmp	CODE_C117C6

CODE_C13C93:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : JMP (DATA_C13C98,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C13C98_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C13C98_68k:
	dc.l	CODE_C13C9C
	dc.l	CODE_C13CA6

CODE_C13C9C:
	move.b	#$02, $03(a5)
	move.b	#$2E, d0
	jsr	CODE_C03C3C
CODE_C13CA6:
	jsr	CODE_C03C17
	tst.b	$17(a5)				; LDA $17 : BPL
	bpl.s	CODE_C13CB1
	jmp	CODE_C13293

CODE_C13CB1:
	rts

CODE_C13CB2:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : JMP (DATA_C13CB7,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C13CB7_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C13CB7_68k:
	dc.l	CODE_C13CBF
	dc.l	CODE_C13CD3
	dc.l	CODE_C13CE1
	dc.l	CODE_C118E1

CODE_C13CBF:
	move.b	#$02, $03(a5)
	move.b	#$24, d0
	moveq	#0, d1
	move.b	(W+$0BC9).w, d1			; LDX $0BC9 : BEQ
	beq.s	CODE_C13CCC
	move.b	#$25, d0
CODE_C13CCC:
	jsr	CODE_C03C3C
	jsr	CODE_C1189F
CODE_C13CD3:
	tst.b	(W+$0BC9).w			; LDA $0BC9 : BPL
	bpl.s	CODE_C13CDE
	move.b	#$24, d0
	jsr	CODE_C03C3C
CODE_C13CDE:
	jmp	CODE_C118AA

CODE_C13CE1:
	tst.b	(W+$0BC9).w			; LDA $0BC9 : BPL
	bpl.s	CODE_C13CEC
	move.b	#$24, d0
	jsr	CODE_C03C3C
CODE_C13CEC:
	jmp	CODE_C118D1

CODE_C13CEF:
	rts

CODE_C13CF0:
	move.b	#$26, d0
	jsr	CODE_C14099
	moveq	#$27, d1
	jsr	CODE_C140E0
	moveq	#$26, d1
	jsr	CODE_C140B4
	tst.b	$77(a5)
	bne.s	CODE_C13D0C
	move.b	$45(a5), d0
	btst	#7, d0				; BIT #$80 : BEQ
	beq.s	CODE_C13D0C
	jmp	CODE_C1411E

CODE_C13D0C:
	jmp	CODE_C11920

CODE_C13D0F:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : BNE
	bne.s	CODE_C13D1D
	move.b	#$0D, d0
	jsr	CODE_C14099
	clr.b	$77(a5)
	jsr	CODE_C11998
CODE_C13D1D:
	moveq	#$0E, d1
	jsr	CODE_C140E0
	moveq	#$0D, d1
	jsr	CODE_C140B4
	jmp	CODE_C13907

CODE_C13D2A:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : BNE
	bne.s	CODE_C13D3E
	move.b	#$19, d0
	moveq	#0, d1
	move.b	(W+$0BC9).w, d1			; LDX $0BC9 : BEQ
	beq.s	CODE_C13D37
	move.b	#$22, d0
CODE_C13D37:
	jsr	CODE_C03C3C
	jsr	CODE_C119F5
CODE_C13D3E:
	tst.b	(W+$0BC9).w			; LDA $0BC9 : BPL
	bpl.s	CODE_C13D4B
	clr.b	(W+$0BC9).w
	moveq	#$19, d1
	jsr	CODE_C130CD
CODE_C13D4B:
	jmp	CODE_C119BF

CODE_C13D4E:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : JMP (DATA_C13D53,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C13D53_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C13D53_68k:
	dc.l	CODE_C13D57
	dc.l	CODE_C13D60

CODE_C13D57:
	move.b	#$33, d0
	jsr	CODE_C03C3C
	jsr	CODE_C11A59
CODE_C13D60:
	tst.b	(W+$0BC9).w			; LDA $0BC9 : BPL
	bpl.s	CODE_C13D68
	clr.b	(W+$0BC9).w
CODE_C13D68:
	jmp	CODE_C11A17

CODE_C13D6B:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : BNE
	bne.s	CODE_C13D83
	move.b	#$00, d0
	moveq	#0, d1
	move.b	(W+$0BC9).w, d1			; LDX $0BC9 : BEQ
	beq.s	CODE_C13D78
	move.b	#$1C, d0
CODE_C13D78:
	jsr	CODE_C03C3C
	move.b	#$C8, $61(a5)
	jsr	CODE_C11AAA
CODE_C13D83:
	tst.b	(W+$0BC9).w			; LDA $0BC9 : BPL
	bpl.s	CODE_C13D90
	clr.b	(W+$0BC9).w
	moveq	#$00, d1
	jsr	CODE_C130CD
CODE_C13D90:
	jmp	CODE_C11A85

CODE_C13D93:
	tst.b	$03(a5)				; LDA $03 : BNE
	bne.s	CODE_C13DA7
	move.b	#$2F, d0
	moveq	#0, d1
	move.b	(W+$0BC9).w, d1			; LDX $0BC9 : BEQ
	beq.s	CODE_C13DA0
	move.b	#$30, d0
CODE_C13DA0:
	jsr	CODE_C03C3C
	jsr	CODE_C11AD5
CODE_C13DA7:
	tst.b	(W+$0BC9).w			; LDA $0BC9 : BPL
	bpl.s	CODE_C13DB4
	clr.b	(W+$0BC9).w
	moveq	#$2F, d1
	jsr	CODE_C130CD
CODE_C13DB4:
	jmp	CODE_C11AC9

CODE_C13DB7:
	tst.b	$03(a5)				; LDA $03 : BNE
	bne.s	CODE_C13DCB
	move.b	#$2F, d0
	moveq	#0, d1
	move.b	(W+$0BC9).w, d1			; LDX $0BC9 : BEQ
	beq.s	CODE_C13DC4
	move.b	#$30, d0
CODE_C13DC4:
	jsr	CODE_C03C3C
	jsr	CODE_C11B18
CODE_C13DCB:
	tst.b	(W+$0BC9).w			; LDA $0BC9 : BPL
	bpl.s	CODE_C13DD8
	clr.b	(W+$0BC9).w
	moveq	#$2F, d1
	jsr	CODE_C130CD
CODE_C13DD8:
	jmp	CODE_C11AEB

CODE_C13DDB:
	move.b	#$3C, $2F(a5)
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : JMP (DATA_C13DE4,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C13DE4_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C13DE4_68k:
	dc.l	CODE_C13DEE
	dc.l	CODE_C13DFF
	dc.l	CODE_C13E05
	dc.l	CODE_C13E0B
	dc.l	CODE_C13E11

CODE_C13DEE:
	move.b	#$02, $03(a5)
	move.b	#$26, d0
	moveq	#0, d1
	move.b	(W+$0BC9).w, d1			; LDX $0BC9 : BEQ
	beq.s	CODE_C13DFB
	move.b	#$28, d0
CODE_C13DFB:
	jsr	CODE_C03C3C
CODE_C13DFF:
	bsr.s	CODE_C13E17
	jmp	CODE_C11B58

CODE_C13E05:
	bsr.s	CODE_C13E17
	jmp	CODE_C11B6B

CODE_C13E0B:
	bsr.s	CODE_C13E17
	jmp	CODE_C11B85

CODE_C13E11:
	bsr.s	CODE_C13E17
	jmp	CODE_C11BB1

CODE_C13E17:
	tst.b	(W+$0BC9).w			; LDA $0BC9 : BPL
	bpl.s	CODE_C13E24
	clr.b	(W+$0BC9).w
	moveq	#$26, d1
	jmp	CODE_C130CD

CODE_C13E24:
	rts

CODE_C13E25:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : BNE
	bne.s	CODE_C13E39
	move.b	#$2F, d0
	moveq	#0, d1
	move.b	(W+$0BC9).w, d1			; LDX $0BC9 : BEQ
	beq.s	CODE_C13E32
	move.b	#$30, d0
CODE_C13E32:
	jsr	CODE_C03C3C
	jsr	CODE_C11CC7
CODE_C13E39:
	tst.b	(W+$0BC9).w			; LDA $0BC9 : BPL CODE_C13E46
	bmi.s	CODE_C13E39_clr
	jmp	CODE_C13E46
CODE_C13E39_clr:
	clr.b	(W+$0BC9).w
	moveq	#$2F, d1
	jmp	CODE_C130CD
