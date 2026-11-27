; ---------------------------------------------------------------------------
; unit682: Bank $C3 routines (shard c3a): C32A20, C333F7..C33440, C33E34..C33E54, C34021, C34105, C3411C.
; D = current object (a5), DB = $80. A8 X8. See unit682.notes.md.
; ---------------------------------------------------------------------------

; Returns A=0/Z set if $0C02 == $2C, else A=1 (Z clear) after setting up the object
CODE_C32A20:
	move.b	(W+$0C02).w, d0
	cmpi.b	#$2C, d0
	beq	CODE_C32A35
	clr.b	$03(a5)
	move.b	#$06, d0
	move.b	d0, $0F(a5)
	move.b	#$3C, d0
	move.b	d0, (W+$0C2F).w
	move.b	#$01, d0
	rts
CODE_C32A35:
	move.b	#$00, d0
	rts

CODE_C333F7:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$0B, d0
	jsr	CODE_C03C3C
	move.b	#$C0, d0
	move.b	d0, $32(a5)
	rts

CODE_C33406:
	move.b	$32(a5), d0
	andi.b	#$03, d0
	bne	CODE_C3342B
	move.w	#$0068, d0			; REP #$21 / LDA.w #$0068
	STWB	d0, (W+$000C).w, (W+$000D).w
	move.w	#$0064, d0
	STWB	d0, (W+$000E).w, (W+$000F).w
	LDWB	$05(a5), $06(a5), d0
	move.w	d0, -(sp)			; PHA (16-bit)
	subi.w	#$0020, d0			; SBC.w #$001F with C=0: A-$1F-1
	STWB	d0, $05(a5), $06(a5)
	jsr	CODE_C10111
	move.w	(sp)+, d0			; PLA
	STWB	d0, $05(a5), $06(a5)
CODE_C3342B:
	subq.b	#1, $32(a5)			; SEP #$20 / DEC.b $32
	bne	CODE_C3343F
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$04, d0
	jsr	CODE_C02D96
	move.b	#$0A, d0
	jsr	CODE_C03C3C
CODE_C3343F:
	rts

CODE_C33440:
	move.b	#$06, d0
	move.b	d0, $03(a5)
	addq.b	#1, (W+$0BE9).w			; INC.w $0BE9
	move.b	#$5E, d0
	jsr	CODE_C03205
	jmp	CODE_C3363B

CODE_C33E34:
	move.b	#$F6, d0
	move.b	#$03, d2			; LDY.b #$03
	jsr	CODE_C031B7
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$40, d0
	move.b	d0, $32(a5)
	move.b	#$F0, d0
	jsr	CODE_C30EB0
	rts

CODE_C33E4B:
	subq.b	#1, $32(a5)
	bne	CODE_C33E53
	move.b	#$04, d0
	move.b	d0, $02(a5)
CODE_C33E53:
	rts

CODE_C33E54:
	jsr	CODE_C30312
	bcs	CODE_C33E9D
	jsr	CODE_C3024A
	move.b	#$20, d0
	or.b	d0, $14(a5)			; TSB.b $14
	move.b	$14(a5), d0
	andi.b	#$0E, d0
	move.b	d0, $3A(a5)
	clr.b	$2F(a5)
	clr.b	$30(a5)
	clr.b	$33(a5)
	move.b	#$04, d0
	move.b	d0, $31(a5)
	LDW	(W+$1DC8).w, d0			; REP #$21: carry clear
	addi.w	#$FFD0, d0			; ADC.w #$FFD0
	STWB	d0, $08(a5), $09(a5)
	move.w	#$BC74, d0			; LDA.w #DATA_80BC74 (SNES 16-bit address)
	STWB	d0, $23(a5), $24(a5)
	move.b	#$02, d0			; SEP #$20
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	clr.b	$3B(a5)
	clr.b	$36(a5)
	clr.b	$39(a5)
	move.b	#$04, d0
	move.b	d0, $3F(a5)
	clr.b	$3C(a5)
	clr.b	$3D(a5)
	move.b	#$04, d0
	jsr	CODE_C03C3C
CODE_C33E9D:
	rts

; state dispatch: JMP (DATA_C34026,x), X = $03
CODE_C34021:
	move.b	$03(a5), d1			; LDX.b $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C34026_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C34105:
	subq.b	#1, $32(a5)
	bne	CODE_C34117
	jsr	CODE_C1023D
	andi.b	#$01, d0
	move.b	d0, $33(a5)
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C34117:
	jsr	CODE_C30163
	rts

CODE_C3411C:
	move.b	$03(a5), d1			; LDX.b $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C34121_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C34026_68k:
	dc.l	CODE_C34034, CODE_C34041, CODE_C3408D, CODE_C340A3
	dc.l	CODE_C340BC, CODE_C340BC, CODE_C340EE

DATA_C34121_68k:
	dc.l	CODE_C34137, CODE_C34163, CODE_C34177, CODE_C341CC
	dc.l	CODE_C341E6, CODE_C341F4, CODE_C34208, CODE_C34216
	dc.l	CODE_C34230, CODE_C34251, CODE_C3427C
