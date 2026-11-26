; ---------------------------------------------------------------------------
; unit456: Super Adapter landing, jet boost, and ladder states
; (CODE_C139D2..CODE_C13BD5). Hand-translated from Routine_Macros_MM7.asm.
; D = $0C00 (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C139D2:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : BNE
	bne.s	CODE_C139EF
	move.b	#$02, $03(a5)
	move.b	#$15, d0
	jsr	CODE_C14099
	move.b	#$05, $61(a5)
	clr.b	$77(a5)
	clr.b	$4C(a5)
	clr.b	$4D(a5)
	move.b	#$07, d0
	jsr	CODE_C03205
CODE_C139EF:
	moveq	#$16, d1
	jsr	CODE_C140E0
	moveq	#$15, d1
	jsr	CODE_C140B4
	jsr	CODE_C1291C
	jsr	CODE_C1284C
	jsr	CODE_C10257
	move.b	$45(a5), d0
	btst	#7, d0				; BIT #$80 : BEQ
	beq.s	CODE_C13A0C
	jmp	CODE_C132B7

CODE_C13A0C:
	jsr	CODE_C13063
	beq.s	CODE_C13A1C
	jsr	CODE_C12B98
	bcs.s	CODE_C13A1C			; carry return
	jsr	CODE_C12ACD
	jmp	CODE_C132A5

CODE_C13A1C:
	subq.b	#1, $61(a5)
	bne.s	CODE_C13A23
	jmp	CODE_C13293

CODE_C13A23:
	move.b	$5A(a5), d0
	btst	#1, d0				; BIT #$02 : BNE
	bne.s	CODE_C13A2C
	jmp	CODE_C132C0

CODE_C13A2C:
	rts

CODE_C13A2D:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : BNE
	bne.s	CODE_C13A5C
	move.b	#$02, $03(a5)
	move.b	#$01, $77(a5)
	move.b	#$1D, d0
	jsr	CODE_C14099
	move.w	#$02C0, d0			; REP #$20 : LDA #$02C0
	STW	d0, $1A(a5)			; STA $1A
	clr.w	$4C(a5)				; STZ $4C
	clr.w	$58(a5)				; STZ $58 : SEP #$20
	move.b	#$19, $61(a5)
	move.b	#$04, $79(a5)
	jsr	CODE_C13063
	move.b	#$0A, d0
	jsr	CODE_C03205
CODE_C13A5C:
	moveq	#$1E, d1
	jsr	CODE_C140E0
	moveq	#$1D, d1
	jsr	CODE_C140B4
	jsr	CODE_C12892
	LDW	$1A(a5), d0			; BIT $14 : REP #$20 : LDA $1A
	btst	#6, $14(a5)			; BVS CODE_C13A75
	bne.s	CODE_C13A75
	neg.w	d0				; EOR #$FFFF : INC
CODE_C13A75:
	STW	d0, $18(a5)			; STA $18 : SEP #$20
	jsr	CODE_C10257
	jsr	CODE_C10270
	LDW	$1A(a5), d0			; REP #$20 : LDA $1A
	subi.w	#$0010, d0			; SEC : SBC #$0010
	bpl.s	CODE_C13A8E
	moveq	#0, d0
CODE_C13A8E:
	STW	d0, $1A(a5)			; STA $1A : SEP #$20
	jsr	CODE_C1119A
	subq.b	#1, $61(a5)
	bne.s	CODE_C13AA0
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	jmp	CODE_C132C0

CODE_C13AA0:
	jmp	CODE_C13FBA

CODE_C13AA3:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : BNE
	bne.s	CODE_C13AD2
	move.b	#$02, $03(a5)
	move.b	#$23, d0
	moveq	#0, d1
	move.b	(W+$0BC9).w, d1			; LDX $0BC9 : BNE
	bne.s	CODE_C13ABA
	move.b	#$05, d0
	move.b	$75(a5), d1			; LDX $75 : BNE
	bne.s	CODE_C13ABA
	move.b	#$02, d0
CODE_C13ABA:
	jsr	CODE_C03C3C
	clr.w	$4C(a5)				; REP #$21 : STZ $4C
	clr.w	$58(a5)				; STZ $58
	LDWB	$05(a5), $06(a5), d0		; LDA $05 (odd)
	andi.w	#$FFF0, d0
	addq.w	#8, d0				; ADC #$0008 (C=0)
	STWB	d0, $05(a5), $06(a5)		; STA $05 : SEP #$20
	clr.b	$77(a5)
CODE_C13AD2:
	tst.b	(W+$0BC9).w
	bne.s	CODE_C13B0D
	tst.b	$76(a5)
	beq.s	CODE_C13AF0
	jsr	CODE_C13063
	clr.b	$75(a5)
	move.b	#$21, d0
	jsr	CODE_C03C3C
	move.b	#$01, (W+$0BC9).w
	jsr	CODE_C12F23
	bra.s	CODE_C13B0D

CODE_C13AF0:
	move.b	$45(a5), d0
	btst	#6, d0				; BIT #$40 : BEQ
	beq.s	CODE_C13B0D
	move.b	(W+$0BC8).w, d0
	cmpi.b	#$03, d0			; CMP #$03 : BCS
	bhs.s	CODE_C13B0D
	jsr	CODE_C13063
	move.b	#$0E, $75(a5)
	move.b	#$05, d0
	jsr	CODE_C03C3C
	jsr	CODE_C12F1A
CODE_C13B0D:
	move.b	(W+$0BC9).w, d0
	bmi.s	CODE_C13B1C
	bne.s	CODE_C13B25
	tst.b	$75(a5)
	beq.s	CODE_C13B25
	subq.b	#1, $75(a5)
	bne.s	CODE_C13B25
CODE_C13B1C:
	clr.b	(W+$0BC9).w
	move.b	#$06, d0
	jsr	CODE_C03C3C
CODE_C13B25:
	move.b	(W+$0BC9).w, d0
	or.b	$75(a5), d0
	bne.s	CODE_C13B82
	move.b	$41(a5), d0
	move.b	d0, d3
	andi.b	#$0C, d3			; BIT #$0C : BEQ
	beq.s	CODE_C13B82
	clr.b	$27(a5)
	btst	#3, d0				; BIT #$08 : BEQ
	beq.s	CODE_C13B53
	move.b	#$80, $1A(a5)
	move.b	#$01, $1B(a5)
	jsr	CODE_C10270
	move.b	#$08, $28(a5)
	jsr	CODE_C106D4
	cmpi.b	#$0F, d0
	bne.s	CODE_C13B68
	jmp	CODE_C132EC

CODE_C13B53:
	move.b	#$80, $1A(a5)
	move.b	#$FE, $1B(a5)
	jsr	CODE_C10270
	move.b	$5A(a5), d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq.s	CODE_C13B68
	jmp	CODE_C13293

CODE_C13B68:
	clr.b	$28(a5)
	jsr	CODE_C106D4
	cmpi.b	#$0E, d0
	beq.s	CODE_C13B79
	cmpi.b	#$0F, d0
	beq.s	CODE_C13B79
CODE_C13B76:
	jmp	CODE_C132C0

CODE_C13B79:
	jsr	CODE_C03C17
	move.b	#$01, $49(a5)
	rts

CODE_C13B82:
	move.b	$45(a5), d0
	btst	#7, d0				; BIT #$80 : BEQ
	beq.s	CODE_C13B8B
	jmp	CODE_C132C0

CODE_C13B8B:
	btst	#6, $17(a5)			; BIT $17 : BVC
	beq.s	CODE_C13B93
	jsr	CODE_C03C17
CODE_C13B93:
	clr.b	$27(a5)
	clr.b	$28(a5)
	jsr	CODE_C106D4
	tst.b	d0				; CMP #$00 : BEQ
	beq.s	CODE_C13B76
	move.b	#$01, $49(a5)
	rts

CODE_C13BA4:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : JMP (DATA_C13BA9,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C13BA9_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C13BA9_68k:
	dc.l	CODE_C13BAF
	dc.l	CODE_C13BC0
	dc.l	CODE_C13BD5

CODE_C13BAF:
	move.b	#$02, $03(a5)
	clr.b	$75(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
	clr.b	$77(a5)
	jsr	CODE_C11710
CODE_C13BC0:
	subq.b	#1, $56(a5)
	bne.s	CODE_C13BD2
	move.b	#$04, $03(a5)
	move.b	#$06, $56(a5)
	move.b	#$04, d0
	jsr	CODE_C03C3C
CODE_C13BD2:
	jmp	CODE_C11750

CODE_C13BD5:
	subq.b	#1, $56(a5)
	bne.s	CODE_C13BD2
	move.b	#$00, d0
	jsr	CODE_C03C3C
	jmp	CODE_C116F6
