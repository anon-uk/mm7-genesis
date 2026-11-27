; ---------------------------------------------------------------------------
; unit757: Bank $C3 upper (shard c3b) object/stage routines. D = a5, DB = $80.
; ---------------------------------------------------------------------------

CODE_C3BDE6:
	; LDX.b $02
	LDW	$02(a5), d1
	; LDA.w $0005,x
	lea	(W+$0005).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; LDA.w $0008,x
	lea	(W+$0008).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	addi.w	#$000B, d0		; ADC.w #$000B
	; STA.b $08
	STW	d0, $08(a5)
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
	jmp	CODE_C3BD91		; BRL.w CODE_C3BD91

CODE_C3BE14:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C3BE19,x)
	add.w	d3, d3
	lea	DATA_C3BE19_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C3BE9A:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C3BE9F,x)
	add.w	d3, d3
	lea	DATA_C3BE9F_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C3D250:
	move.b	#$02, d0		; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	move.w	#$0150, d0		; LDA.w #$0150
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	move.w	#$FFE0, d0		; LDA.w #$FFE0
	; STA.b $08
	STW	d0, $08(a5)
	move.w	#$FC00, d0		; LDA.w #$FC00
	; STA.b $18
	STW	d0, $18(a5)
	; STA.b $1A
	STW	d0, $1A(a5)
	move.b	#$B4, d0		; LDA.b #$B4
	; STA.b $03
	move.b	d0, $03(a5)
	rts		; RTS

CODE_C3D26E:
	; LDA.b $03
	move.b	$03(a5), d0
	beq	CODE_C3D275		; BEQ.b CODE_C3D275
	; DEC.b $03
	subq.b	#1, $03(a5)
	rts		; RTS
CODE_C3D275:
	jsr	CODE_C102CD		; JSL.l CODE_C102CD
	; LDA.b $08
	LDW	$08(a5), d0
	cmpi.w	#$0060, d0		; CMP.w #$0060
	bmi	CODE_C3D297		; BMI.b CODE_C3D297
	move.b	#$04, d0		; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$01, d0		; LDA.b #$01
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
	; INC.w $0BE9
	addq.b	#1, (W+$0BE9).w
	move.b	#$31, d0		; LDA.b #$31
	jsr	CODE_C03205		; JSL.l CODE_C03205
CODE_C3D297:
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	rts		; RTS

CODE_C3D29C:
	jsr	CODE_C03C17		; JSL.l CODE_C03C17
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	rts		; RTS

CODE_C3D2FE:
	; LDA.w $0BE9
	move.b	(W+$0BE9).w, d0
	beq	CODE_C3D311		; BEQ.b CODE_C3D311
	move.b	#$02, d0		; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$0C, d0		; LDA.b #$0C
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$80, d0		; LDA.b #$80
	; STA.b $1A
	move.b	d0, $1A(a5)
	; STZ.b $1B
	clr.b	$1B(a5)
CODE_C3D311:
	rts		; RTS

CODE_C3D312:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C3D319		; BNE.b CODE_C3D319
	; DEC.b $03
	subq.b	#1, $03(a5)
	rts		; RTS
CODE_C3D319:
	jsr	CODE_C10270		; JSL.l CODE_C10270
	; LDA.b $08
	move.b	$08(a5), d0
	cmpi.b	#$5A, d0		; CMP.b #$5A
	bhs	CODE_C3D32B		; BCS.b CODE_C3D32B
	move.b	#$04, d0		; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$10, d0		; LDA.b #$10
	; STA.b $03
	move.b	d0, $03(a5)
CODE_C3D32B:
	rts		; RTS

CODE_C3D32C:
	; LDA.b $03
	move.b	$03(a5), d0
	beq	CODE_C3D333		; BEQ.b CODE_C3D333
	; DEC.b $03
	subq.b	#1, $03(a5)
	rts		; RTS
CODE_C3D333:
	; LDA.w $00D1
	move.b	(W+$00D1).w, d0
	andi.b	#$03, d0		; AND.b #$03
	bne	CODE_C3D34C		; BNE.b CODE_C3D34C
	; INC.b $05
	addq.b	#1, $05(a5)
	; DEC.b $08
	subq.b	#1, $08(a5)
	; LDA.b $05
	move.b	$05(a5), d0
	cmpi.b	#$E0, d0		; CMP.b #$E0
	blo	CODE_C3D34C		; BCC.b CODE_C3D34C
	move.b	#$06, d0		; LDA.b #$06
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$78, d0		; LDA.b #$78
	; STA.b $03
	move.b	d0, $03(a5)
CODE_C3D34C:
	rts		; RTS

CODE_C3D34D:
	; DEC.b $03
	subq.b	#1, $03(a5)
	bne	CODE_C3D354		; BNE.b CODE_C3D354
	; INC.w $0BE8
	addq.b	#1, (W+$0BE8).w
CODE_C3D354:
	rts		; RTS

CODE_C3D37E:
	move.b	#$02, d0		; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	; STA.b $0F
	move.b	d0, $0F(a5)
	rts		; RTS

CODE_C3D385:
	; LDA.w $00D1
	move.b	(W+$00D1).w, d0
	andi.b	#$07, d0		; AND.b #$07
	bne	CODE_C3D3A1		; BNE.b CODE_C3D3A1
	; DEC.b $05
	subq.b	#1, $05(a5)
	; LDA.b $05
	move.b	$05(a5), d0
	cmpi.b	#$80, d0		; CMP.b #$80
	bhs	CODE_C3D3A1		; BCS.b CODE_C3D3A1
	move.b	#$04, d0		; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$01, d0		; LDA.b #$01
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
	; INC.w $0BE9
	addq.b	#1, (W+$0BE9).w
CODE_C3D3A1:
	rts		; RTS

CODE_C3D3A2:
	jsr	CODE_C03C17		; JSL.l CODE_C03C17
	; LDA.b $17
	move.b	$17(a5), d0
	bpl	CODE_C3D3BF		; BPL.b CODE_C3D3BF
	move.b	#$06, d0		; LDA.b #$06
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$02, d0		; LDA.b #$02
	; STA.w $0B80
	move.b	d0, (W+$0B80).w
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
	jsr	CODE_C00876		; JSL.l CODE_C00876
	move.b	#$F0, d0		; LDA.b #$F0
	; STA.b $03
	move.b	d0, $03(a5)
CODE_C3D3BF:
	rts		; RTS

CODE_C3D3C0:
	; DEC.b $03
	subq.b	#1, $03(a5)
	bne	CODE_C3D3E7		; BNE.b CODE_C3D3E7
	move.b	#$08, d0		; LDA.b #$08
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$01, d0		; LDA.b #$01
	; STA.w $0B80
	move.b	d0, (W+$0B80).w
	jsr	CODE_C00876		; JSL.l CODE_C00876
	move.w	#$0119, d0		; LDA.w #$0119
	jsr	CODE_C008DC		; JSL.l CODE_C008DC
	move.b	#$D2, d0		; LDA.b #$D2
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$03, d0		; LDA.b #$03
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
	rts		; RTS
CODE_C3D3E7:
	jsr	CODE_C03C17		; JSL.l CODE_C03C17
	; LDA.b $17
	move.b	$17(a5), d0
	bpl	CODE_C3D412		; BPL.b CODE_C3D412
	jsr	CODE_C1083B		; JSL.l CODE_C1083B
	bne	CODE_C3D410		; BNE.b CODE_C3D410
	; INC.w $0000,x
	lea	(W+$0000).w, a0
	addq.b	#1, (a0,d1.w)
	move.b	#$3A, d0		; LDA.b #$3A
	; STA.w $000A,x
	lea	(W+$000A).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$15, d0		; LDA.b #$15
	; STA.w $000B,x
	lea	(W+$000B).w, a0
	move.b	d0, (a0,d1.w)
	move.w	#$0070, d0		; LDA.w #$0070
	; STA.w $0005,x
	lea	(W+$0005).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	move.w	#$005C, d0		; LDA.w #$005C
	; STA.w $0008,x
	lea	(W+$0008).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
CODE_C3D410:
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
CODE_C3D412:
	rts		; RTS

CODE_C3D413:
	jsr	CODE_C03C17		; JSL.l CODE_C03C17
	; DEC.b $03
	subq.b	#1, $03(a5)
	bne	CODE_C3D425		; BNE.b CODE_C3D425
	move.b	#$04, d0		; LDA.b #$04
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
	move.b	#$0A, d0		; LDA.b #$0A
	; STA.b $02
	move.b	d0, $02(a5)
CODE_C3D425:
	rts		; RTS

CODE_C3D426:
	jsr	CODE_C03C17		; JSL.l CODE_C03C17
	; LDA.b $17
	move.b	$17(a5), d0
	bpl	CODE_C3D436		; BPL.b CODE_C3D436
	move.b	#$0C, d0		; LDA.b #$0C
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$1E, d0		; LDA.b #$1E
	; STA.b $03
	move.b	d0, $03(a5)
CODE_C3D436:
	rts		; RTS

CODE_C3D437:
	; LDA.b $03
	move.b	$03(a5), d0
	beq	CODE_C3D466		; BEQ.b CODE_C3D466
	; DEC.b $03
	subq.b	#1, $03(a5)
	bne	CODE_C3D466		; BNE.b CODE_C3D466
	jsr	CODE_C1083B		; JSL.l CODE_C1083B
	bne	CODE_C3D462		; BNE.b CODE_C3D462
	; DEC.b $03
	subq.b	#1, $03(a5)
	; INC.w $0000,x
	lea	(W+$0000).w, a0
	addq.b	#1, (a0,d1.w)
	move.b	#$3A, d0		; LDA.b #$3A
	; STA.w $000A,x
	lea	(W+$000A).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$16, d0		; LDA.b #$16
	; STA.w $000B,x
	lea	(W+$000B).w, a0
	move.b	d0, (a0,d1.w)
	move.w	#$0080, d0		; LDA.w #$0080
	; STA.w $0005,x
	lea	(W+$0005).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	move.w	#$0060, d0		; LDA.w #$0060
	; STA.w $0008,x
	lea	(W+$0008).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
CODE_C3D462:
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
	; INC.b $03
	addq.b	#1, $03(a5)
CODE_C3D466:
	rts		; RTS

CODE_C3D504:
	move.w	#$F980, d0		; LDA.w #$F980
	; STA.b $1A
	STW	d0, $1A(a5)
	; STZ.b $18
	clr.w	$18(a5)
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$0F, d0		; AND.b #$0F
	move.b	d0, d1		; TAX
	; LDA.b $0B
	move.b	$0B(a5), d0
	lsr.b	#1, d0		; LSR
	lsr.b	#1, d0		; LSR
	lsr.b	#1, d0		; LSR
	lsr.b	#1, d0		; LSR
	move.b	d0, d2		; TAY
	; LDA.w DATA_80D21B,y
	lea	(DATA_80D21B).l, a0
	move.b	(a0,d2.w), d0
	; STA.b $1D
	move.b	d0, $1D(a5)
	; LDA.w DATA_80D202,x
	lea	(DATA_80D202).l, a0
	move.b	(a0,d1.w), d0
	; STA.b $12
	move.b	d0, $12(a5)
	; LDA.w DATA_80D207,x
	lea	(DATA_80D207).l, a0
	move.b	(a0,d1.w), d0
	; STA.b $15
	move.b	d0, $15(a5)
	; LDA.w DATA_80D216,x
	lea	(DATA_80D216).l, a0
	move.b	(a0,d1.w), d0
	; STA.b $14
	move.b	d0, $14(a5)
	; LDA.w DATA_80D211,x
	lea	(DATA_80D211).l, a0
	move.b	(a0,d1.w), d0
	; STA.b $01
	move.b	d0, $01(a5)
	; STZ.b $0F
	clr.b	$0F(a5)
	move.b	#$30, d0		; LDA.b #$30
	; STA.b $1C
	move.b	d0, $1C(a5)
	; LDA.w DATA_80D20C,x
	lea	(DATA_80D20C).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
	; LDA.b $0B
	move.b	$0B(a5), d0
	cmpi.b	#$02, d0		; CMP.b #$02
	blo	CODE_C3D58E		; BCC.b CODE_C3D58E
	andi.b	#$F0, d0		; AND.b #$F0
	bne	CODE_C3D58E		; BNE.b CODE_C3D58E
	move.b	#$80, d0		; LDA.b #$80
	; STA.b $05
	move.b	d0, $05(a5)
	move.b	#$0B, d0		; LDA.b #$0B
	; STA.b $06
	move.b	d0, $06(a5)
	; STZ.b $08
	clr.b	$08(a5)
	move.b	#$05, d0		; LDA.b #$05
	; STA.b $09
	move.b	d0, $09(a5)
	move.b	#$10, d0		; LDA.b #$10
	; STA.w $0000
	move.b	d0, (W+$0000).w
	move.b	#$07, d2		; LDY.b #$07
CODE_C3D560:
	jsr	CODE_C1083B		; JSL.l CODE_C1083B
	bne	CODE_C3D58E		; BNE.b CODE_C3D58E
	; INC.w $0000,x
	lea	(W+$0000).w, a0
	addq.b	#1, (a0,d1.w)
	move.b	#$3C, d0		; LDA.b #$3C
	; STA.w $000A,x
	lea	(W+$000A).w, a0
	move.b	d0, (a0,d1.w)
	; LDA.w $0000
	move.b	(W+$0000).w, d0
	; ORA.b $0B
	or.b	$0B(a5), d0
	; STA.w $000B,x
	lea	(W+$000B).w, a0
	move.b	d0, (a0,d1.w)
	; LDA.w $0000
	move.b	(W+$0000).w, d0
	addi.b	#$10, d0		; ADC.b #$10
	; STA.w $0000
	move.b	d0, (W+$0000).w
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	tst.w	d0
	; STA.w $0005,x
	lea	(W+$0005).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	; LDA.b $08
	LDW	$08(a5), d0
	; STA.w $0008,x
	lea	(W+$0008).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	subq.b	#1, d2		; DEY
	bne	CODE_C3D560		; BNE.b CODE_C3D560
CODE_C3D58E:
	rts		; RTS

CODE_C3D58F:
	; LDA.w $00D2
	move.b	(W+$00D2).w, d0
	andi.b	#$1F, d0		; AND.b #$1F
	bne	CODE_C3D59C		; BNE.b CODE_C3D59C
	move.b	#$44, d0		; LDA.b #$44
	jsr	CODE_C031DA		; JSL.l CODE_C031DA
CODE_C3D59C:
	; LDX.b $0C
	LDW	$0C(a5), d1
	; LDA.w $0001,x
	lea	(W+$0001).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	andi.w	#$00FF, d0		; AND.w #$00FF
	cmpi.w	#$0012, d0		; CMP.w #$0012
	bne	CODE_C3D5ED		; BNE.b CODE_C3D5ED
	; LDA.w $0008,x
	lea	(W+$0008).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	subi.w	#$001D, d0		; SBC.w #$001D
	; STA.b $08
	STW	d0, $08(a5)
	; LDA.w $0005,x
	lea	(W+$0005).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	jsr	CODE_C03C17		; JSL.l CODE_C03C17
CODE_C3D5BD:
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	rts		; RTS
CODE_C3D5C2:
	; DEC.b $1D
	subq.b	#1, $1D(a5)
	bne	CODE_C3D5BD		; BNE.b CODE_C3D5BD
	; INC.b $01
	addq.b	#1, $01(a5)
	; INC.b $01
	addq.b	#1, $01(a5)
	bra	CODE_C3D5BD		; BRA.b CODE_C3D5BD
CODE_C3D5CC:
	jsr	CODE_C102BD		; JSL.l CODE_C102BD
	; BIT.b $1B (only N is used: BMI)
	tst.b	$1B(a5)
	bmi	CODE_C3D5DE		; BMI.b CODE_C3D5DE
	move.b	#$0A, d0		; LDA.b #$0A
	; STA.b $01
	move.b	d0, $01(a5)
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$F0, d0		; AND.b #$F0
	bne	CODE_C3D5ED		; BNE.b CODE_C3D5ED
CODE_C3D5DE:
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$F0, d0		; AND.b #$F0
	beq	CODE_C3D5BD		; BEQ.b CODE_C3D5BD
	; LDA.w $00D2
	move.b	(W+$00D2).w, d0
	andi.b	#$01, d0		; AND.b #$01
	bne	CODE_C3D5F1		; BNE.b CODE_C3D5F1
	bra	CODE_C3D5BD		; BRA.b CODE_C3D5BD
CODE_C3D5ED:
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
CODE_C3D5F1:
	rts		; RTS

CODE_C3D5F2:
	move.b	#$0A, d0		; LDA.b #$0A
	; STA.b $01
	move.b	d0, $01(a5)
	; LDA.b $0C
	move.b	$0C(a5), d0
	lsl.b	#1, d0		; ASL
	lsl.b	#1, d0		; ASL
	move.b	d0, d1		; TAX
	; LDA.w DATA_80D223,x
	lea	(DATA_80D223).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; LDA.w DATA_80D223+$02,x
	lea	(DATA_80D223+$02).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; STA.b $08
	STW	d0, $08(a5)
	rts		; RTS

DATA_C3BE19_68k:
	dc.l	CODE_C3BE1D
	dc.l	CODE_C3BE86

DATA_C3BE9F_68k:
	dc.l	CODE_C3BEA3
	dc.l	CODE_C3BEC5
