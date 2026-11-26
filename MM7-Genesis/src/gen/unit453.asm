; ---------------------------------------------------------------------------
; unit453: Bubble/wind float physics, cutscene player poses, ceiling bonk
; (CODE_C11B85..CODE_C11E72). Hand-translated from Routine_Macros_MM7.asm.
; D = $0C00 (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C11B85:
	bsr.s	CODE_C11BF6
	LDW	$1A(a5), d0			; REP #$20 : LDA $1A
	beq.s	CODE_C11BA3
	bpl.s	CODE_C11B98
	addq.w	#8, d0				; CLC : ADC #$0008
	bpl.s	CODE_C11BA0
	bra.s	CODE_C11BA3

CODE_C11B98:
	subq.w	#8, d0				; SEC : SBC #$0008
	bmi.s	CODE_C11BA0
	bpl.s	CODE_C11BA3
CODE_C11BA0:
	moveq	#0, d0
CODE_C11BA3:
	STW	d0, $1A(a5)			; STA $1A : SEP #$20
	jsr	CODE_C102CD
	bsr.s	CODE_C11BD4
	bra.s	CODE_C11BE6

CODE_C11BB1:
	bsr.s	CODE_C11BF6
	LDW	$1A(a5), d0			; REP #$20 : LDA $1A
	subq.w	#8, d0				; SEC : SBC #$0008
	bpl.s	CODE_C11BC6
	cmpi.w	#$FF00, d0			; CMP #$FF00 : BCS
	bhs.s	CODE_C11BC6
	move.w	#$FF00, d0
CODE_C11BC6:
	STW	d0, $1A(a5)			; STA $1A : SEP #$20
	jsr	CODE_C102CD
	bsr.s	CODE_C11BD4
	bra.s	CODE_C11BE6

CODE_C11BD4:
	LDW	(W+$1DC8).w, d0			; REP #$20 : LDA $1DC8
	addi.w	#$0010, d0			; CLC : ADC #$0010
	LDW	$08(a5), d3
	cmp.w	d3, d0				; CMP $08 : BCC
	blo.s	CODE_C11BE3
	STW	d0, $08(a5)
CODE_C11BE3:
	rts

CODE_C11BE6:
	move.b	$5A(a5), d0
	btst	#1, d0				; BIT #$02 : BNE
	bne.s	CODE_C11BF2
	move.b	$64(a5), d0
	btst	#7, d0				; BIT #$80 : BEQ
	beq.s	CODE_C11BF5
CODE_C11BF2:
	jmp	CODE_C132C0

CODE_C11BF5:
	rts

CODE_C11BF6:
	move.b	$64(a5), d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq.s	CODE_C11C02
	andi.b	#$BF, $14(a5)			; LDA #$40 : TRB $14
	bra.s	CODE_C11C0A

CODE_C11C02:
	btst	#0, d0				; BIT #$01 : BEQ
	beq.s	CODE_C11C0A
	ori.b	#$40, $14(a5)			; LDA #$40 : TSB $14
CODE_C11C0A:
	LDW	(W+$1DC8).w, d0			; REP #$20 : LDA $1DC8
	LDWB	(W+$1DE1).w, (W+$1DE2).w, d3	; SEC : SBC $1DE1 (odd)
	sub.w	d3, d0
	LDW	$08(a5), d3
	add.w	d3, d0				; CLC : ADC $08
	STW	d0, $08(a5)
	btst	#3, $64(a5)			; LDA $64 : BIT #$0008 : BEQ
	beq.s	CODE_C11C33
	LDW	$1A(a5), d0
	addi.w	#$0010, d0			; CLC : ADC #$0010
	STW	d0, $1A(a5)
	tst.w	d0				; BMI (restore N after STW)
	bmi.s	CODE_C11C4C
	cmpi.w	#$0100, d0			; CMP #$0100 : BCC
	blo.s	CODE_C11C4C
	move.w	#$0100, d0
	bra.s	CODE_C11C4C

CODE_C11C33:
	btst	#2, $64(a5)			; LDA $64 : BIT #$0004 : BEQ
	beq.s	CODE_C11C4E
	LDW	$1A(a5), d0
	subi.w	#$0010, d0			; SEC : SBC #$0010
	STW	d0, $1A(a5)
	tst.w	d0				; BPL (restore N after STW)
	bpl.s	CODE_C11C4C
	cmpi.w	#$FF00, d0			; CMP #$FF00 : BCS
	bhs.s	CODE_C11C4C
	move.w	#$FF00, d0
CODE_C11C4C:
	STW	d0, $1A(a5)
CODE_C11C4E:
	btst	#1, $64(a5)			; LDA $64 : BIT #$0002 : BEQ
	beq.s	CODE_C11C69
	LDW	$18(a5), d0
	subi.w	#$0010, d0			; SEC : SBC #$0010
	STW	d0, $18(a5)
	tst.w	d0				; BPL (restore N after STW)
	bpl.s	CODE_C11C9B
	cmpi.w	#$FF00, d0			; CMP #$FF00 : BCS
	bhs.s	CODE_C11C9B
	move.w	#$FF00, d0
	bra.s	CODE_C11C9B

CODE_C11C69:
	btst	#0, $64(a5)			; LDA $64 : BIT #$0001 : BEQ
	beq.s	CODE_C11C84
	LDW	$18(a5), d0
	addi.w	#$0010, d0			; CLC : ADC #$0010
	STW	d0, $18(a5)
	tst.w	d0				; BMI (restore N after STW)
	bmi.s	CODE_C11C9B
	cmpi.w	#$0100, d0			; CMP #$0100 : BCC
	blo.s	CODE_C11C9B
	move.w	#$0100, d0
	bra.s	CODE_C11C9B

CODE_C11C84:
	LDW	$18(a5), d0
	beq.s	CODE_C11C98
	bpl.s	CODE_C11C92
	addq.w	#8, d0				; CLC : ADC #$0008
	bmi.s	CODE_C11C9B
	bra.s	CODE_C11C98

CODE_C11C92:
	subq.w	#8, d0				; SEC : SBC #$0008
	bpl.s	CODE_C11C9B
CODE_C11C98:
	moveq	#0, d0
CODE_C11C9B:
	STW	d0, $18(a5)			; STA $18 : SEP #$20
	rts

CODE_C11CA0:
	moveq	#$33, d1
	jsr	CODE_C1265D
	bcs.s	CODE_C11CB8			; carry return
	moveq	#$2D, d1
	jsr	CODE_C126BC
	bcs.s	CODE_C11CB8			; carry return
	moveq	#$1D, d1
	jsr	CODE_C1307B
	moveq	#$1C, d1
	jmp	CODE_C1311F

CODE_C11CB8:
	rts

CODE_C11CB9:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : BNE
	bne.s	CODE_C11CC6
	move.b	#$27, d0
	jsr	CODE_C03C3C
	bsr.s	CODE_C11CC7
CODE_C11CC6:
	rts

CODE_C11CC7:
	jmp	CODE_C11843

CODE_C11D96:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : BNE
	bne.s	CODE_C11DA2
	addq.b	#1, $03(a5)
	move.b	#$40, d0
	jsr	CODE_C03C3C
CODE_C11DA2:
	jsr	CODE_C03C17
	jmp	CODE_C12226

CODE_C11DA9:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : BNE
	bne.s	CODE_C11DB5
	addq.b	#1, $03(a5)
	move.b	#$41, d0
	jsr	CODE_C03C3C
CODE_C11DB5:
	jsr	CODE_C03C17
	jmp	CODE_C12226

CODE_C11DBC:
	move.b	#$3C, $2F(a5)
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : JMP (DATA_C11DC5,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C11DC5_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C11DC5_68k:
	dc.l	CODE_C11DCD
	dc.l	CODE_C11DD6
	dc.l	CODE_C11E33
	dc.l	CODE_C11E73

CODE_C11DCD:
	move.b	#$27, d0
	jsr	CODE_C03C3C
	jsr	CODE_C11E89
CODE_C11DD6:
	jsr	CODE_C10270
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 (odd)
	STW	d0, (W+$0000).w			; STA $0000
	LDW	$08(a5), d0			; LDA $08
	subi.w	#$0014, d0			; SEC : SBC #$0014
	STW	d0, (W+$0002).w			; STA $0002 : SEP #$20
	jsr	CODE_C106C4
	cmpi.b	#$30, d0			; CMP #$30 : BCC
	blo.s	CODE_C11E32
	move.b	#$04, $03(a5)
	move.b	#$46, $61(a5)
	LDW	(W+$0002).w, d0			; REP #$20 : LDA $0002
	andi.w	#$7FF0, d0
	STW	d0, (W+$0002).w
	LDW	(W+$1DC8).w, d3
	sub.w	d3, d0				; SEC : SBC $1DC8
	lsr.w	#2, d0				; LSR : LSR
	STW	d0, (W+$0000).w
	move.w	#$0024, d0
	LDW	(W+$0000).w, d3
	sub.w	d3, d0				; SEC : SBC $0000
	LDW	(W+$0002).w, d3
	add.w	d3, d0				; CLC : ADC $0002
	STW	d0, $08(a5)			; STA $08 : SEP #$20
	move.b	(W+$0000).w, d0			; LDA $0000
	lsr.b	#1, d0				; LSR
	addq.b	#2, d0				; INC : INC
	jsr	CODE_C30AF6
	move.b	#$31, d0
	jsr	CODE_C03205
CODE_C11E32:
	rts

CODE_C11E33:
	move.b	$61(a5), d0
	andi.b	#$0F, d0
	bne.s	CODE_C11E62
	jsr	CODE_C1083B			; returns Z, X16 = slot
	bne.s	CODE_C11E60
	lea	(W).w, a0
	move.b	#$06, $0A(a0,d1.w)		; STA $000A,x
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	#$36, $0B(a0,d1.w)		; STA $000B,x
	move.b	#$11, $1C(a0,d1.w)		; STA $001C,x
	LDW	$08(a5), d0			; REP #$21 : LDA $08
	addi.w	#$FFF0, d0			; ADC #$FFF0 (C=0)
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)	; STA $0008,x
	LDWB	$05(a5), $06(a5), d0		; LDA $05 (odd)
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)	; STA $0005,x
CODE_C11E60:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
CODE_C11E62:
	subq.b	#1, $61(a5)
	bne.s	CODE_C11E72
	move.b	#$06, $03(a5)
	move.b	#$10, $61(a5)
	clr.b	$1A(a5)
	clr.b	$1B(a5)
CODE_C11E72:
	rts
