; ---------------------------------------------------------------------------
; unit750: Bank $C3 upper (shard c3b) object/stage routines. D = a5, DB = $80.
; ---------------------------------------------------------------------------

CODE_C3E606:
	; LDA.b $01
	move.b	$01(a5), d0
	bne	CODE_C3E651		; BNE.b CODE_C3E651
	move.w	#$1E60, d1		; LDX.w #$1E60
	move.w	a5, d0		; TDC
	subi.w	#$8000, d0
	; STA.w $0000
	STW	d0, (W+$0000).w
CODE_C3E613:
	; LDA.w $000A,x
	lea	(W+$000A).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	andi.w	#$00FF, d0		; AND.w #$00FF
	cmpi.w	#$0016, d0		; CMP.w #$0016
	bne	CODE_C3E630		; BNE.b CODE_C3E630
	; LDA.w $0000,x
	lea	(W+$0000).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	andi.w	#$00FF, d0		; AND.w #$00FF
	beq	CODE_C3E630		; BEQ.b CODE_C3E630
	; CPX.w $0000
	LDW	(W+$0000).w, d3
	cmp.w	d3, d1
	beq	CODE_C3E630		; BEQ.b CODE_C3E630
	jsr	CODE_C108DE		; JSL.l CODE_C108DE
	rts		; RTS
CODE_C3E630:
	move.w	d1, d0		; TXA
	addi.w	#$0010, d0		; ADC.w #$0010
	move.w	d0, d1		; TAX
	cmpi.w	#$1F60, d1		; CPX.w #$1F60
	blo	CODE_C3E613		; BCC.b CODE_C3E613
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
	jsr	CODE_C3DDBD		; JSR.w CODE_C3DDBD
	; INC.b $01
	addq.b	#1, $01(a5)
	move.w	#$0064, d0		; LDA.w #$0064
	; STA.w $0BEA
	STW	d0, (W+$0BEA).w
	move.w	#$00C8, d0		; LDA.w #$00C8
	; STA.w $0BEC
	STW	d0, (W+$0BEC).w
	rts		; RTS
CODE_C3E651:
	move.w	#$0000, d1		; LDX.w #$0000
CODE_C3E656:
	; INC.w $0BE8,x
	lea	(W+$0BE8).w, a0
	move.b	1(a0,d1.w), d3
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	addq.w	#1, d3
	lea	(W+$0BE8).w, a0
	move.b	d3, (a0,d1.w)
	ror.w	#8, d3
	move.b	d3, 1(a0,d1.w)
	ror.w	#8, d3
	; LDA.w $0BE8,x
	lea	(W+$0BE8).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	cmpi.w	#$012C, d0		; CMP.w #$012C
	blo	CODE_C3E664		; BCC.b CODE_C3E664
	; STZ.w $0BE8,x
	lea	(W+$0BE8).w, a0
	clr.b	(a0,d1.w)
	clr.b	1(a0,d1.w)
CODE_C3E664:
	addq.w	#1, d1		; INX
	addq.w	#1, d1		; INX
	cmpi.w	#$0006, d1		; CPX.w #$0006
	blo	CODE_C3E656		; BCC.b CODE_C3E656
	rts		; RTS

CODE_C3E66C:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C3E671,x)
	add.w	d3, d3
	lea	DATA_C3E671_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C3E8D5:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JSR.w (DATA_C3E8F4,x)
	add.w	d3, d3
	lea	DATA_C3E8F4_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C3E961		; JSR.w CODE_C3E961
	; LDA.w $1DC5
	move.b	(W+$1DC6).w, d0
	lsl.w	#8, d0
	move.b	(W+$1DC5).w, d0
	tst.w	d0
	cmpi.w	#$1400, d0		; CMP.w #$1400
	move	sr, d7		; keep carry across stores
	move	d7, ccr
	blo	CODE_C3E8F3		; BCC.b CODE_C3E8F3
	move.b	#$46, d2		; LDY.b #$46
	jsr	CODE_C00791		; JSL.l CODE_C00791
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
CODE_C3E8F3:
	rts		; RTS

CODE_C3E9D4:
	; LDA.b $01
	move.b	$01(a5), d0
	beq	CODE_C3E9DB		; BEQ.b CODE_C3E9DB
	jmp	CODE_C3EA6E		; JMP.w CODE_C3EA6E
CODE_C3E9DB:
	; LDA.w $0BE9
	move.b	(W+$0BE9).w, d0
	cmpi.b	#$02, d0		; CMP.b #$02
	beq	CODE_C3EA03		; BEQ.b CODE_C3EA03
	move.w	#$1E60, d1		; LDX.w #$1E60
	move.w	a5, d0		; TDC
	subi.w	#$8000, d0
	; STA.w $0000
	STW	d0, (W+$0000).w
CODE_C3E9EB:
	; LDA.w $000A,x
	lea	(W+$000A).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	andi.w	#$00FF, d0		; AND.w #$00FF
	cmpi.w	#$0019, d0		; CMP.w #$0019
	bne	CODE_C3EA08		; BNE.b CODE_C3EA08
	; LDA.w $0000,x
	lea	(W+$0000).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	andi.w	#$00FF, d0		; AND.w #$00FF
	beq	CODE_C3EA08		; BEQ.b CODE_C3EA08
	; CPX.w $0000
	LDW	(W+$0000).w, d3
	cmp.w	d3, d1
	beq	CODE_C3EA08		; BEQ.b CODE_C3EA08
CODE_C3EA03:
	jsr	CODE_C108DE		; JSL.l CODE_C108DE
	rts		; RTS
CODE_C3EA08:
	move.w	d1, d0		; TXA
	addi.w	#$0010, d0		; ADC.w #$0010
	move.w	d0, d1		; TAX
	cmpi.w	#$1F60, d1		; CPX.w #$1F60
	blo	CODE_C3E9EB		; BCC.b CODE_C3E9EB
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
	move.b	#$80, d0		; LDA.b #$80
	; STA.b $00
	move.b	d0, $00(a5)
	; INC.b $01
	addq.b	#1, $01(a5)
	move.b	#$0B, d0		; LDA.b #$0B
	; STA.w $00C3
	move.b	d0, (W+$00C3).w
	move.b	#$01, d0		; LDA.b #$01
	; STA.w $00C1
	move.b	d0, (W+$00C1).w
	move.b	#$01, d0		; LDA.b #$01
	move.l	#$00C3EA27, (TRAP_ADDR).l		; STA !REGISTER_BGWindowLogicSettings: PPU/CPU register write
	jmp	Trap
	jsr	CODE_C31016		; JSL.l CODE_C31016
	; STZ.b $04
	clr.w	$04(a5)
	; STZ.b $02
	clr.w	$02(a5)
	; LDA.w $00D2
	LDW	(W+$00D2).w, d0
	lsr.w	#1, d0		; LSR
	bcs	CODE_C3EA3F		; BCS.b CODE_C3EA3F
	move.w	#$01C0, d0		; LDA.w #$01C0
	; STA.b $02
	STW	d0, $02(a5)
CODE_C3EA3F:
	move.w	#$0040, d0		; LDA.w #$0040
	; STA.w $0BF4
	STW	d0, (W+$0BF4).w
	move.w	#$0040, d0		; LDA.w #$0040
	; STA.w $0BF6
	STW	d0, (W+$0BF6).w
	move.w	#$0040, d0		; LDA.w #$0040
	; STA.w $0BF0
	STW	d0, (W+$0BF0).w
	move.w	#$0102, d0		; LDA.w #$0102
	; STA.l $7FC040
	STW	d0, (SRAM7F+$C040).l
	jsr	CODE_C31069		; JSL.l CODE_C31069
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
	jsr	CODE_C0079D		; JSL.l CODE_C0079D
	move.b	#$5B, d2		; LDY.b #$5B
	jsr	CODE_C0076F		; JSL.l CODE_C0076F
	move.b	#$62, d2		; LDY.b #$62
	jsr	CODE_C0076F		; JSL.l CODE_C0076F
CODE_C3EA6E:
	; LDA.b $04
	LDW	$04(a5), d0
	eori.w	#$0200, d0		; EOR.w #$0200
	; STA.b $04
	STW	d0, $04(a5)
	move.w	d0, d1		; TAX
	; LDY.b $02
	LDW	$02(a5), d2
	; LDA.w $0C05
	move.b	(W+$0C06).w, d0
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	tst.w	d0
	; SBC.w $1DC5
	move.b	(W+$1DC6).w, d3
	lsl.w	#8, d3
	move.b	(W+$1DC5).w, d3
	sub.w	d3, d0
	subi.w	#$0040, d0		; SBC.w #$0040
	; STA.w $0000
	STW	d0, (W+$0000).w
	; LDA.w $0C08
	LDW	(W+$0C08).w, d0
	; SBC.w $1DC8
	LDW	(W+$1DC8).w, d3
	sub.w	d3, d0
	subi.w	#$0040, d0		; SBC.w #$0040
	; STA.w $0002
	STW	d0, (W+$0002).w
	move.w	#$0100, d0		; LDA.w #$0100
	; STA.w $0004
	STW	d0, (W+$0004).w
	move.l	a5, -(sp)		; PHD
	lea	(W).w, a5		; PEA $0000 / PLD (D = 0)
	movea.l	(sp)+, a5		; PLD
	move.b	#$7F, d0		; LDA.b #$7FE100>>16
	; PHA / PLB: DB = $7F, no code (addresses below are explicit)
CODE_C3EAA8:
	; LDA.w $7FE100,y
	lea	(SRAM7F+$E100).l, a0
	move.b	(a0,d2.w), d0
	; BIT.b $01
	tst.b	$01(a5)		; BIT: N only. Z form needs: move.b mem,d3 / and.b d0,d3
	bmi	CODE_C3EABA		; BMI.b CODE_C3EABA
	; ADC.b $00
	add.b	$00(a5), d0
	bcc	CODE_C3EAC1		; BCC.b CODE_C3EAC1
	move.b	#$FF, d0		; LDA.b #$FF
	bra	CODE_C3EAC1		; BRA.b CODE_C3EAC1
CODE_C3EABA:
	; ADC.b $00
	add.b	$00(a5), d0
	bcs	CODE_C3EAC1		; BCS.b CODE_C3EAC1
	move.b	#$00, d0		; LDA.b #$00
CODE_C3EAC1:
	; STA.w $7FC100,x
	lea	(SRAM7F+$C100).l, a0
	move.b	d0, (a0,d1.w)
	addq.w	#1, d2		; INY
	addq.w	#1, d1		; INX
	; DEC.b $04
	LDW	$04(a5), d3
	subq.w	#1, d3
	STW	d3, $04(a5)
	bne	CODE_C3EAA8		; BNE.b CODE_C3EAA8
	movea.l	(sp)+, a5		; PLD
	move.w	#$0000, d1		; LDX.w #$0000
	; LDA.b $04
	LDW	$04(a5), d0
	beq	CODE_C3EADA		; BEQ.b CODE_C3EADA
	move.w	#$0020, d1		; LDX.w #$0020
CODE_C3EADA:
	; LDA.w $0002
	LDW	(W+$0002).w, d0
	bne	CODE_C3EAE2		; BNE.b CODE_C3EAE2
	addq.w	#1, d0		; INC
	bra	CODE_C3EAE9		; BRA.b CODE_C3EAE9
CODE_C3EAE2:
	bmi	CODE_C3EB5F		; BMI.b CODE_C3EB5F
	cmpi.w	#$0080, d0		; CMP.w #$0080
	bhs	CODE_C3EB1E		; BCS.b CODE_C3EB1E
CODE_C3EAE9:
	; STA.l $7FC000,x
	lea	(SRAM7F+$C000).l, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	move.w	#$C040, d0		; LDA.w #$C040
	; STA.l $7FC001,x
	lea	(SRAM7F+$C001).l, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	move.w	#$00C0, d0		; LDA.w #$00C0
	; STA.l $7FC003,x
	lea	(SRAM7F+$C003).l, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	move.w	#$C100, d0		; LDA.w #$C100
	; ADC.b $04
	LDW	$04(a5), d3
	add.w	d3, d0
	; STA.l $7FC004,x
	lea	(SRAM7F+$C004).l, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	move.w	#$00C0, d0		; LDA.w #$00C0
	; STA.l $7FC006,x
	lea	(SRAM7F+$C006).l, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	move.w	#$C180, d0		; LDA.w #$C180
	; ADC.b $04
	LDW	$04(a5), d3
	add.w	d3, d0
	; STA.l $7FC007,x
	lea	(SRAM7F+$C007).l, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	move.w	d1, d0		; TXA
	addi.w	#$0009, d0		; ADC.w #$0009
	move.w	d0, d1		; TAX
	bra	CODE_C3EB83		; BRA.b CODE_C3EB83
CODE_C3EB1E:
	lsr.w	#1, d0		; LSR
	; STA.l $7FC000,x
	lea	(SRAM7F+$C000).l, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	; MANUAL: ADC.w #$0000
	move.w	#$0000, d3
	addx.w	d3, d0		; ADC.w #$0000
	; STA.l $7FC003,x
	lea	(SRAM7F+$C003).l, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	move.w	#$C040, d0		; LDA.w #$C040
	; STA.l $7FC001,x
	lea	(SRAM7F+$C001).l, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	; STA.l $7FC004,x
	lea	(SRAM7F+$C004).l, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	move.w	#$00C0, d0		; LDA.w #$00C0
	; STA.l $7FC006,x
	lea	(SRAM7F+$C006).l, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	move.w	#$C100, d0		; LDA.w #$C100
	; ADC.b $04
	LDW	$04(a5), d3
	add.w	d3, d0
	; STA.l $7FC007,x
	lea	(SRAM7F+$C007).l, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	move.w	#$00C0, d0		; LDA.w #$00C0
	; STA.l $7FC009,x
	lea	(SRAM7F+$C009).l, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	move.w	#$C180, d0		; LDA.w #$C180
	; ADC.b $04
	LDW	$04(a5), d3
	add.w	d3, d0
	; STA.l $7FC00A,x
	lea	(SRAM7F+$C00A).l, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	move.w	d1, d0		; TXA
	addi.w	#$000C, d0		; ADC.w #$000C
	move.w	d0, d1		; TAX
	bra	CODE_C3EB83		; BRA.b CODE_C3EB83
CODE_C3EB5F:
	eori.w	#$FFFF, d0		; EOR.w #$FFFF
	addq.w	#1, d0		; INC
	; STA.w $0006
	STW	d0, (W+$0006).w
	move.w	#$0080, d0		; LDA.w #$0080
	; SBC.w $0006
	LDW	(W+$0006).w, d3
	sub.w	d3, d0
	ori.w	#$0080, d0		; ORA.w #$0080
	; STA.l $7FC000,x
	lea	(SRAM7F+$C000).l, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	; LDA.w $0006
	LDW	(W+$0006).w, d0
	lsl.w	#1, d0		; ASL
	addi.w	#$C100, d0		; ADC.w #$C100
	; STA.l $7FC001,x
	lea	(SRAM7F+$C001).l, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	addq.w	#1, d1		; INX
	addq.w	#1, d1		; INX
	addq.w	#1, d1		; INX
CODE_C3EB83:
	move.w	#$007F, d0		; LDA.w #$007F
	; STA.l $7FC000,x
	lea	(SRAM7F+$C000).l, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	; STA.l $7FC003,x
	lea	(SRAM7F+$C003).l, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	move.w	#$C040, d0		; LDA.w #$C040
	; STA.l $7FC001,x
	lea	(SRAM7F+$C001).l, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	; STA.l $7FC004,x
	lea	(SRAM7F+$C004).l, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	move.w	#$0000, d0		; LDA.w #$0000
	; STA.l $7FC006,x
	lea	(SRAM7F+$C006).l, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
	; LDY.b $0B
	move.b	$0B(a5), d2
	; LDA.w $1DC5
	move.b	(W+$1DC6).w, d0
	lsl.w	#8, d0
	move.b	(W+$1DC5).w, d0
	tst.w	d0
	; CMP.w DATA_80DD4F,y
	lea	(DATA_80DD4F).l, a0
	move.b	1(a0,d2.w), d3
	lsl.w	#8, d3
	move.b	(a0,d2.w), d3
	cmp.w	d3, d0
	blo	CODE_C3EBC5		; BCC.b CODE_C3EBC5
	; LDA.w $1DC8
	LDW	(W+$1DC8).w, d0
	; CMP.w DATA_80DD4F+$02,y
	lea	(DATA_80DD4F+$02).l, a0
	move.b	1(a0,d2.w), d3
	lsl.w	#8, d3
	move.b	(a0,d2.w), d3
	cmp.w	d3, d0
	bne	CODE_C3EBC5		; BNE.b CODE_C3EBC5
	move.b	#$5B, d2		; LDY.b #$5B
	jsr	CODE_C00791		; JSL.l CODE_C00791
	move.b	#$62, d2		; LDY.b #$62
	jsr	CODE_C00791		; JSL.l CODE_C00791
	jsr	CODE_C108DE		; JSL.l CODE_C108DE
	rts		; RTS
CODE_C3EBC5:
	move.b	#$00, d1		; LDX.b #$00
	; LDA.b $04
	LDW	$04(a5), d0
	beq	CODE_C3EBCD		; BEQ.b CODE_C3EBCD
	move.b	#$20, d1		; LDX.b #$20
CODE_C3EBCD:
	; LDA.w DATA_80DD47,y
	lea	(DATA_80DD47).l, a0
	move.b	1(a0,d2.w), d0
	lsl.w	#8, d0
	move.b	(a0,d2.w), d0
	tst.w	d0
	; SBC.w $1DC5
	move.b	(W+$1DC6).w, d3
	lsl.w	#8, d3
	move.b	(W+$1DC5).w, d3
	sub.w	d3, d0
	jsr	CODE_C3EC20		; JSR.w CODE_C3EC20
	; STA.l $7FC081,x
	lea	(SRAM7F+$C081).l, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	; STA.l $7FC084,x
	lea	(SRAM7F+$C084).l, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	; LDA.w DATA_80DD47+$02,y
	lea	(DATA_80DD47+$02).l, a0
	move.b	1(a0,d2.w), d0
	lsl.w	#8, d0
	move.b	(a0,d2.w), d0
	tst.w	d0
	; SBC.w $1DC5
	move.b	(W+$1DC6).w, d3
	lsl.w	#8, d3
	move.b	(W+$1DC5).w, d3
	sub.w	d3, d0
	jsr	CODE_C3EC20		; JSR.w CODE_C3EC20
	; STA.l $7FC082,x
	lea	(SRAM7F+$C082).l, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	; STA.l $7FC085,x
	lea	(SRAM7F+$C085).l, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	move.b	#$7F, d0		; LDA.b #$7F
	; STA.l $7FC080,x
	lea	(SRAM7F+$C080).l, a0
	move.b	d0, (a0,d1.w)
	; STA.l $7FC083,x
	lea	(SRAM7F+$C083).l, a0
	move.b	d0, (a0,d1.w)
	move.b	#$00, d0		; LDA.b #$00
	; STA.l $7FC086,x
	lea	(SRAM7F+$C086).l, a0
	move.b	d0, (a0,d1.w)
	move.b	#$01, d0		; LDA.b #$01
	; STA.w $0943
	move.b	d0, (W+$0943).w
	; LDA.w $0946
	move.b	(W+$0946).w, d0
	eori.b	#$20, d0		; EOR.b #$20
	; STA.w $0946
	move.b	d0, (W+$0946).w
	move.b	#$01, d0		; LDA.b #$01
	; STA.w $093C
	move.b	d0, (W+$093C).w
	; LDA.w $093F
	move.b	(W+$093F).w, d0
	eori.b	#$20, d0		; EOR.b #$20
	; STA.w $093F
	move.b	d0, (W+$093F).w
	rts		; RTS

CODE_C3EC2F:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JSR.w (DATA_C3EC46,x)
	add.w	d3, d3
	lea	DATA_C3EC46_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	; LDA.b $03
	move.b	$03(a5), d0
	; EOR.b $02
	move.b	$02(a5), d3
	eor.b	d3, d0
	; AND.b $03
	and.b	$03(a5), d0
	beq	CODE_C3EC45		; BEQ.b CODE_C3EC45
	; STZ.w $00BE
	clr.b	(W+$00BE).w
	; STZ.w $00BF
	clr.b	(W+$00BF).w
	; STZ.w $00C0
	clr.b	(W+$00C0).w
CODE_C3EC45:
	rts		; RTS

CODE_C3F05B:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C3F060,x)
	add.w	d3, d3
	lea	DATA_C3F060_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C3F209:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C3F20E,x)
	add.w	d3, d3
	lea	DATA_C3F20E_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C3F436:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C3F43B,x)
	add.w	d3, d3
	lea	DATA_C3F43B_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C3F526:
	; LDA.w $0BE7
	move.b	(W+$0BE7).w, d0
	; ORA.w $0BE8
	or.b	(W+$0BE8).w, d0
	; STA.b $04
	move.b	d0, $04(a5)
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JSR.w (DATA_C3F537,x)
	add.w	d3, d3
	lea	DATA_C3F537_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C3F5B5		; JSR.w CODE_C3F5B5
	rts		; RTS

DATA_C3E671_68k:
	dc.l	CODE_C3E679
	dc.l	CODE_C3E6DE
	dc.l	CODE_C3E82B
	dc.l	CODE_C3E8C3

DATA_C3E8F4_68k:
	dc.l	CODE_C3E8FA
	dc.l	CODE_C3E930
	dc.l	CODE_C3E954

DATA_C3EC46_68k:
	dc.l	CODE_C3EC4E
	dc.l	CODE_C3EC6C
	dc.l	CODE_C3EC81
	dc.l	CODE_C3ED11

DATA_C3F060_68k:
	dc.l	CODE_C3F064
	dc.l	CODE_C3F0A7

DATA_C3F20E_68k:
	dc.l	CODE_C3F212
	dc.l	CODE_C3F251

DATA_C3F43B_68k:
	dc.l	CODE_C3F43F
	dc.l	CODE_C3F470

DATA_C3F537_68k:
	dc.l	CODE_C3F53F
	dc.l	CODE_C3F554
	dc.l	CODE_C3F566
	dc.l	CODE_C3F593
