; ---------------------------------------------------------------------------
; unit751: Bank $C3 upper (shard c3b) object/stage routines. D = a5, DB = $80.
; ---------------------------------------------------------------------------

CODE_C3F73B:
	; LDA.w $00BE
	move.b	(W+$00BE).w, d0
	bne	CODE_C3F753		; BNE.b CODE_C3F753
	; INC.b $06
	addq.b	#1, $06(a5)
	; LDA.b $06
	move.b	$06(a5), d0
	cmpi.b	#$1F, d0		; CMP.b #$1F
	bne	CODE_C3F757		; BNE.b CODE_C3F757
	; LDA.b $01
	move.b	$01(a5), d0
	cmpi.b	#$0C, d0		; CMP.b #$0C
	bne	CODE_C3F753		; BNE.b CODE_C3F753
CODE_C3F74E:
	move.b	#$12, d0		; LDA.b #$12
	; STA.b $01
	move.b	d0, $01(a5)
	rts		; RTS
CODE_C3F753:
	; INC.b $01
	addq.b	#1, $01(a5)
	; INC.b $01
	addq.b	#1, $01(a5)
CODE_C3F757:
	; LDA.b $06
	move.b	$06(a5), d0
	jsr	CODE_C3F88C		; JSR.w CODE_C3F88C
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C3F75E_s1		; BEQ.b CODE_C3F73A
	jmp	CODE_C3F73A
CODE_C3F75E_s1:
	jmp	CODE_C3EFD6		; JMP.w CODE_C3EFD6

CODE_C3F763:
	; LDX.b $04
	move.b	$04(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C3F768,x)
	add.w	d3, d3
	lea	DATA_C3F768_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C3F7CF:
	; DEC.w $00BE
	subq.b	#1, (W+$00BE).w
	; DEC.w $00BF
	subq.b	#1, (W+$00BF).w
	; DEC.w $00C0
	subq.b	#1, (W+$00C0).w
	; DEC.b $06
	subq.b	#1, $06(a5)
	; LDA.b $06
	move.b	$06(a5), d0
	bne	CODE_C3F81F		; BNE.b CODE_C3F81F
	move.b	#$02, d0		; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$17, d0		; LDA.b #$17
	; STA.w $00BA
	move.b	d0, (W+$00BA).w
	move.b	#$17, d0		; LDA.b #$17
	; STA.w $00BD
	move.b	d0, (W+$00BD).w
	bra	CODE_C3F814		; BRA.b CODE_C3F814
CODE_C3F7EE:
	; DEC.b $06
	subq.b	#1, $06(a5)
	; LDA.b $06
	move.b	$06(a5), d0
	cmpi.b	#$0F, d0		; CMP.b #$0F
	bne	CODE_C3F81F		; BNE.b CODE_C3F81F
	move.b	#$0E, d0		; LDA.b #$0E
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$67, d0		; LDA.b #$67
	jsr	CODE_C03205		; JSL.l CODE_C03205
	move.b	#$17, d0		; LDA.b #$17
	; STA.w $00BA
	move.b	d0, (W+$00BA).w
	move.b	#$04, d0		; LDA.b #$04
	; STA.w $00BB
	move.b	d0, (W+$00BB).w
	move.b	#$02, d0		; LDA.b #$02
	; STA.w $00BC
	move.b	d0, (W+$00BC).w
	move.b	#$83, d0		; LDA.b #$83
	; STA.w $00BD
	move.b	d0, (W+$00BD).w
CODE_C3F814:
	; STZ.w $00BE
	clr.b	(W+$00BE).w
	; STZ.w $00BF
	clr.b	(W+$00BF).w
	; STZ.w $00C0
	clr.b	(W+$00C0).w
	; STZ.b $06
	clr.b	$06(a5)
CODE_C3F81F:
	jsr	CODE_C3EFD6		; JSR.w CODE_C3EFD6
	; LDA.b $06
	move.b	$06(a5), d0
	jmp	CODE_C3F88C		; JMP.w CODE_C3F88C

CODE_C3F827:
	; INC.w $00BE
	addq.b	#1, (W+$00BE).w
	; INC.w $00BF
	addq.b	#1, (W+$00BF).w
	; INC.w $00C0
	addq.b	#1, (W+$00C0).w
	; LDA.w $00C0
	move.b	(W+$00C0).w, d0
	cmpi.b	#$0F, d0		; CMP.b #$0F
	bne	CODE_C3F83B		; BNE.b CODE_C3F83B
	move.b	#$02, d0		; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
CODE_C3F83B:
	jmp	CODE_C3EFD6		; JMP.w CODE_C3EFD6

CODE_C3F83E:
	; DEC.w $00BE
	subq.b	#1, (W+$00BE).w
	; DEC.w $00BF
	subq.b	#1, (W+$00BF).w
	; DEC.w $00C0
	subq.b	#1, (W+$00C0).w
	bne	CODE_C3F84C		; BNE.b CODE_C3F84C
	jmp	CODE_C3F6BD		; JMP.w CODE_C3F6BD
CODE_C3F84C:
	rts		; RTS

CODE_C3F84D:
	move.w	#$0000, d0		; LDA.w #$0000
	move.b	d0, d1		; TAX
CODE_C3F853:
	; STA.l $7FEF00,x
	lea	(SRAM7F+$EF00).l, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	; STA.l $7FEF40,x
	lea	(SRAM7F+$EF40).l, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	; STA.l $7FEF80,x
	lea	(SRAM7F+$EF80).l, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	; STA.l $7FEFC0,x
	lea	(SRAM7F+$EFC0).l, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	addq.b	#1, d1		; INX
	addq.b	#1, d1		; INX
	cmpi.b	#$40, d1		; CPX.b #$40
	blo	CODE_C3F853		; BCC.b CODE_C3F853
	move.b	#$5E, d0		; LDA.b #$5E
	jsr	CODE_C03205		; JSL.l CODE_C03205
	move.b	#$84, d2		; LDY.b #$84
	jsr	CODE_C03A3A		; JSL.l CODE_C03A3A
	jsr	CODE_C108DE		; JSL.l CODE_C108DE
	move.b	#$17, d0		; LDA.b #$17
	; STA.w $00BA
	move.b	d0, (W+$00BA).w
	; STZ.w $00BB
	clr.b	(W+$00BB).w
	; STZ.w $00BC
	clr.b	(W+$00BC).w
	; STZ.w $00BD
	clr.b	(W+$00BD).w
	addq.l	#4, sp			; PLA : PLA = drop this routine's JSR return; RTS then returns to caller's caller
	rts		; RTS

CODE_C3F9D0:
	; INC.b $06
	addq.b	#1, $06(a5)
	; LDA.b $06
	move.b	$06(a5), d0
	cmpi.b	#$05, d0		; CMP.b #$05
	bne	CODE_C3F9EF		; BNE.b CODE_C3F9EF
	move.b	#$13, d1		; LDX.b #$13
	; STX.w $00BA
	move.b	d1, (W+$00BA).w
	; STZ.w $00BB
	clr.b	(W+$00BB).w
	; STZ.w $00BC
	clr.b	(W+$00BC).w
	move.b	#$A3, d1		; LDX.b #$A3
	; STX.w $00BD
	move.b	d1, (W+$00BD).w
	move.b	#$02, d1		; LDX.b #$02
	; STX.b $01
	move.b	d1, $01(a5)
	; STZ.w $0BE9
	clr.b	(W+$0BE9).w
CODE_C3F9EF:
	jmp	CODE_C3F88C		; JMP.w CODE_C3F88C

CODE_C3F9F2:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JSR.w (DATA_C3F9F8,x)
	add.w	d3, d3
	lea	DATA_C3F9F8_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts		; RTS

CODE_C3FB7B:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C3FB80,x)
	add.w	d3, d3
	lea	DATA_C3FB80_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C3FD6A:
	; LDA.b $01
	move.b	$01(a5), d0
	bne	CODE_C3FD77		; BNE.b CODE_C3FD77
	; STZ.b $02
	clr.b	$02(a5)
	; STZ.b $03
	clr.b	$03(a5)
	move.b	#$02, d0		; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	rts		; RTS
CODE_C3FD77:
	; LDX.b $0B
	move.b	$0B(a5), d1
	; LDA.w DATA_80E00B,x
	lea	(DATA_80E00B).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	bmi	CODE_C3FD88		; BMI.b CODE_C3FD88
	jsr	CODE_C3FD8F		; JSR.w CODE_C3FD8F
	rts		; RTS
CODE_C3FD88:
	jsr	CODE_C108DE		; JSL.l CODE_C108DE
	rts		; RTS

CODE_C3FDC0:
	; LDA.b $01
	move.b	$01(a5), d0
	bne	CODE_C3FE0C		; BNE.b CODE_C3FE0C
	move.w	a5, d0		; TDC
	subi.w	#$8000, d0
	; STA.w $0000
	STW	d0, (W+$0000).w
	move.w	#$1E60, d1		; LDX.w #$1E60
CODE_C3FDCD:
	; LDA.w $000A,x
	lea	(W+$000A).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	andi.w	#$00FF, d0		; AND.w #$00FF
	cmpi.w	#$0026, d0		; CMP.w #$0026
	bne	CODE_C3FDEA		; BNE.b CODE_C3FDEA
	; LDA.w $0000,x
	lea	(W+$0000).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	andi.w	#$00FF, d0		; AND.w #$00FF
	beq	CODE_C3FDEA		; BEQ.b CODE_C3FDEA
	; CPX.w $0000
	LDW	(W+$0000).w, d3
	cmp.w	d3, d1
	beq	CODE_C3FDEA		; BEQ.b CODE_C3FDEA
CODE_C3FDE5:
	jsr	CODE_C108DE		; JSL.l CODE_C108DE
	rts		; RTS
CODE_C3FDEA:
	move.w	d1, d0		; TXA
	addi.w	#$0010, d0		; ADC.w #$0010
	move.w	d0, d1		; TAX
	cmpi.w	#$1F60, d1		; CPX.w #$1F60
	blo	CODE_C3FDCD		; BCC.b CODE_C3FDCD
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
	; INC.b $01
	addq.b	#1, $01(a5)
	move.b	#$80, d0		; LDA.b #$80
	; STA.b $00
	move.b	d0, $00(a5)
	move.b	#$B3, d0		; LDA.b #$B3
	; STA.w $00BD
	move.b	d0, (W+$00BD).w
	; STZ.w $00BE
	clr.b	(W+$00BE).w
	; STZ.w $00BF
	clr.b	(W+$00BF).w
	; STZ.w $00C0
	clr.b	(W+$00C0).w
	rts		; RTS
CODE_C3FE0C:
	; LDA.w $0B7D
	move.b	(W+$0B7D).w, d0
	cmpi.b	#$0A, d0		; CMP.b #$0A
	beq	CODE_C3FDE5		; BEQ.b CODE_C3FDE5
	; LDA.w $00D2
	move.b	(W+$00D2).w, d0
	andi.b	#$03, d0		; AND.b #$03
	bne	CODE_C3FE3E		; BNE.b CODE_C3FE3E
	; LDA.w $1DC8
	LDW	(W+$1DC8).w, d0
	cmpi.w	#$0100, d0		; CMP.w #$0100
	beq	CODE_C3FE3F		; BEQ.b CODE_C3FE3F
CODE_C3FE26:
	; DEC.w $00BE
	subq.b	#1, (W+$00BE).w
	bpl	CODE_C3FE2E		; BPL.b CODE_C3FE2E
	; STZ.w $00BE
	clr.b	(W+$00BE).w
CODE_C3FE2E:
	; DEC.w $00BF
	subq.b	#1, (W+$00BF).w
	bpl	CODE_C3FE36		; BPL.b CODE_C3FE36
	; STZ.w $00BF
	clr.b	(W+$00BF).w
CODE_C3FE36:
	; DEC.w $00C0
	subq.b	#1, (W+$00C0).w
	bpl	CODE_C3FE3E		; BPL.b CODE_C3FE3E
	; STZ.w $00C0
	clr.b	(W+$00C0).w
CODE_C3FE3E:
	rts		; RTS
CODE_C3FE3F:
	; LDA.w $0BEF
	move.b	(W+$0BEF).w, d0
	beq	CODE_C3FE26		; BEQ.b CODE_C3FE26
	move.b	#$18, d0		; LDA.b #$18
	; INC.w $00BE
	addq.b	#1, (W+$00BE).w
	; CMP.w $00BE
	cmp.b	(W+$00BE).w, d0
	bhs	CODE_C3FE51		; BCS.b CODE_C3FE51
	; STA.w $00BE
	move.b	d0, (W+$00BE).w
CODE_C3FE51:
	move.b	#$10, d0		; LDA.b #$10
	; INC.w $00BF
	addq.b	#1, (W+$00BF).w
	; CMP.w $00BF
	cmp.b	(W+$00BF).w, d0
	bhs	CODE_C3FE5E		; BCS.b CODE_C3FE5E
	; STA.w $00BF
	move.b	d0, (W+$00BF).w
CODE_C3FE5E:
	move.b	#$08, d0		; LDA.b #$08
	; INC.w $00C0
	addq.b	#1, (W+$00C0).w
	; CMP.w $00C0
	cmp.b	(W+$00C0).w, d0
	bhs	CODE_C3FE6B		; BCS.b CODE_C3FE6B
	; STA.w $00C0
	move.b	d0, (W+$00C0).w
CODE_C3FE6B:
	rts		; RTS

CODE_C3FE6C:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C3FE71,x)
	add.w	d3, d3
	lea	DATA_C3FE71_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3F768_68k:
	dc.l	CODE_C3F778
	dc.l	CODE_C3F7A5
	dc.l	CODE_C3F7A5
	dc.l	CODE_C3F7B4
	dc.l	CODE_C3F794
	dc.l	CODE_C3F7A5
	dc.l	CODE_C3F7A5
	dc.l	CODE_C3F7B4

DATA_C3F9F8_68k:
	dc.l	CODE_C3FA02
	dc.l	CODE_C3FA43
	dc.l	CODE_C3FA78
	dc.l	CODE_C3FA96
	dc.l	CODE_C3FA7D

DATA_C3FB80_68k:
	dc.l	CODE_C3FB94
	dc.l	CODE_C3FBC9
	dc.l	CODE_C3FC48
	dc.l	CODE_C3FC51
	dc.l	CODE_C3FC6C
	dc.l	CODE_C3FC48
	dc.l	CODE_C3FCDA
	dc.l	CODE_C3FCE8
	dc.l	CODE_C3FD05
	dc.l	CODE_C3FC48

DATA_C3FE71_68k:
	dc.l	CODE_C3FE77
	dc.l	CODE_C3FEE4
	dc.l	CODE_C3FF66
