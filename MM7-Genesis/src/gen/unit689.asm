; ---------------------------------------------------------------------------
; unit689: Bank $C3 routines CODE_C36202 .. CODE_C366B5 (shard c3a). D = current object (a5), DB = $80.
; ---------------------------------------------------------------------------

CODE_C36202:
	jsr	CODE_C1028F			; JSL.l CODE_C1028F
	rts			; RTS
CODE_C36207:
	subq.b	#1, $33(a5)			; DEC.b $33
	bne	CODE_C36229
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $03
	move.b	d0, $03(a5)
	; LDA.b $14
	move.b	$14(a5), d0
	btst	#6, d0			; BIT.b #$40
	beq	CODE_C36221
	move.b	#$E0, d0			; LDA.b #$E0
	; STA.b $1D
	move.b	d0, $1D(a5)
	move.b	#$FF, d0			; LDA.b #$FF
	; STA.b $19
	move.b	d0, $19(a5)
	; STA.b $1E
	move.b	d0, $1E(a5)
	bra	CODE_C36229
CODE_C36221:
	move.b	#$20, d0			; LDA.b #$20
	; STA.b $1D
	move.b	d0, $1D(a5)
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $19
	move.b	d0, $19(a5)
CODE_C36229:
	rts			; RTS
CODE_C3622A:
	jsr	CODE_C10301			; JSL.l CODE_C10301
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#1, d0			; BIT.b #$02
	bne	CODE_C3623A
	jsr	CODE_C102A9			; JSL.l CODE_C102A9
	bra	CODE_C36248
CODE_C3623A:
	move.b	d0, d3			; BIT.b #$0C
	andi.b	#$0C, d3
	beq	CODE_C36240
	clr.b	$2E(a5)			; STZ.b $2E
CODE_C36240:
	clr.b	$1A(a5)			; STZ.b $1A
	clr.b	$1B(a5)			; STZ.b $1B
	jsr	CODE_C10257			; JSL.l CODE_C10257
CODE_C36248:
	; REP.b #$20
	; LDA.b $18
	move.w	$18(a5), d0
	ror.w	#8, d0
	bpl	CODE_C36252
	eori.w	#$FFFF, d0			; EOR.w #$FFFF
	addq.w	#1, d0			; INC
CODE_C36252:
	cmpi.w	#$0400, d0			; CMP.w #$0400
	bpl	CODE_C3625E
	; LDA.b $1D
	move.b	$1E(a5), d0
	lsl.w	#8, d0
	move.b	$1D(a5), d0
	; CLC
	; ADC.b $18
	move.w	$18(a5), d3
	ror.w	#8, d3
	add.w	d3, d0
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
CODE_C3625E:
	; SEP.b #$20
	rts			; RTS
CODE_C36261:
	jsr	CODE_C30000			; JSL.l CODE_C30000
	; CMP.b $35
	cmp.b	$35(a5), d0
	beq	CODE_C3627E
	; SEC
	; SBC.b $35
	sub.b	$35(a5), d0
	andi.b	#$1F, d0			; AND.b #$1F
	cmpi.b	#$10, d0			; CMP.b #$10
	bpl	CODE_C36279
	; LDA.b $35
	move.b	$35(a5), d0
	addq.b	#1, d0			; INC
	andi.b	#$1F, d0			; AND.b #$1F
	bra	CODE_C3627E
CODE_C36279:
	; LDA.b $35
	move.b	$35(a5), d0
	subq.b	#1, d0			; DEC
	andi.b	#$1F, d0			; AND.b #$1F
CODE_C3627E:
	; STA.b $35
	move.b	d0, $35(a5)
	lsl.b	#1, d0			; ASL
	lsl.b	#1, d0			; ASL
	move.b	d0, d1			; TAX
	; REP.b #$20
	; LDA.l DATA_80E893,x
	lea	DATA_80E893, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	; LDA.l DATA_80E893+$02,x
	lea	DATA_80E893+2, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	; SEP.b #$20
	jmp	CODE_C36293			; falls into already-ported label
CODE_C36333:
	; REP.b #$30
	; LDA.b $18
	move.w	$18(a5), d0
	ror.w	#8, d0
	beq	CODE_C36351
	; CLC
	; ADC.b $1D
	move.b	$1E(a5), d3
	lsl.w	#8, d3
	move.b	$1D(a5), d3
	add.w	d3, d0
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	bpl	CODE_C36344
	eori.w	#$FFFF, d0			; EOR.w #$FFFF
	addq.w	#1, d0			; INC
CODE_C36344:
	cmpi.w	#$0200, d0			; CMP.w #$0200
	bpl	CODE_C3634B
	; DEC.b $08
	move.w	$08(a5), d3
	ror.w	#8, d3
	subq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, $08(a5)
	ror.w	#8, d3
CODE_C3634B:
	jsr	CODE_C10257			; JSL.l CODE_C10257
	bra	CODE_C36386
CODE_C36351:
	move.w	#$0002, d0			; LDA.w #$0002
	; STA.b $02
	ror.w	#8, d0
	move.w	d0, $02(a5)
	ror.w	#8, d0
	clr.b	$33(a5)			; STZ.b $33
	clr.b	$34(a5)
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; STA.w $0000
	ror.w	#8, d0
	move.w	d0, (W+$0000).w
	ror.w	#8, d0
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; STA.w $0002
	ror.w	#8, d0
	move.w	d0, (W+$0002).w
	ror.w	#8, d0
	; LDA.b $3A
	move.w	$3A(a5), d0
	ror.w	#8, d0
	; STA.w $0004
	ror.w	#8, d0
	move.w	d0, (W+$0004).w
	ror.w	#8, d0
	; LDA.b $3C
	move.w	$3C(a5), d0
	ror.w	#8, d0
	; STA.w $0006
	ror.w	#8, d0
	move.w	d0, (W+$0006).w
	ror.w	#8, d0
	jsr	CODE_C30020			; JSL.l CODE_C30020
	andi.w	#$001F, d0			; AND.w #$001F
	lsl.w	#1, d0			; ASL
	lsl.w	#1, d0			; ASL
	move.w	d0, d1			; TAX
	; LDA.l DATA_80E813,x
	lea	DATA_80E813, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	; LDA.l DATA_80E813+$02,x
	lea	DATA_80E813+2, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	jsr	CODE_C102CD			; JSL.l CODE_C102CD
CODE_C36386:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
CODE_C36389:
	; REP.b #$20
	; LDA.b $33
	move.b	$34(a5), d0
	lsl.w	#8, d0
	move.b	$33(a5), d0
	cmpi.w	#$0020, d0			; CMP.w #$0020
	bpl	CODE_C363BE
	; INC.b $33
	move.b	$34(a5), d3
	lsl.w	#8, d3
	move.b	$33(a5), d3
	addq.w	#1, d3
	move.b	d3, $33(a5)
	ror.w	#8, d3
	move.b	d3, $34(a5)
	ror.w	#8, d3
	; LDA.b $18
	move.w	$18(a5), d0
	ror.w	#8, d0
	bpl	CODE_C363A1
	lsr.w	#1, d0			; LSR
	lsr.w	#1, d0			; LSR
	lsr.w	#1, d0			; LSR
	lsr.w	#1, d0			; LSR
	ori.w	#$F000, d0			; ORA.w #$F000
	bra	CODE_C363A5
CODE_C363A1:
	lsr.w	#1, d0			; LSR
	lsr.w	#1, d0			; LSR
	lsr.w	#1, d0			; LSR
	lsr.w	#1, d0			; LSR
CODE_C363A5:
	; CLC
	; ADC.b $18
	move.w	$18(a5), d3
	ror.w	#8, d3
	add.w	d3, d0
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	; LDA.b $1A
	move.w	$1A(a5), d0
	ror.w	#8, d0
	lsr.w	#1, d0			; LSR
	lsr.w	#1, d0			; LSR
	lsr.w	#1, d0			; LSR
	lsr.w	#1, d0			; LSR
	ori.w	#$F000, d0			; ORA.w #$F000
	bra	CODE_C363B9
CODE_C363B9:
	; CLC
	; ADC.b $1A
	move.w	$1A(a5), d3
	ror.w	#8, d3
	add.w	d3, d0
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
CODE_C363BE:
	; LDA.b $38
	move.w	$38(a5), d0
	ror.w	#8, d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	bne	CODE_C363E3
	; SEP.b #$20
	; REP.b #$10
	; LDA.b $33
	move.b	$33(a5), d0
	cmpi.b	#$20, d0			; CMP.b #$20
	bmi	CODE_C363E3
	; LDX.b $36
	move.w	$36(a5), d1
	ror.w	#8, d1
	lea	(W).w, a0
	addq.b	#1, $34(a0,d1.w)			; INC.w $0034,x
	addq.b	#1, $38(a5)			; INC.b $38
	clr.b	$05(a5)			; STZ.b $05
	clr.b	$06(a5)			; STZ.b $06
	move.b	#$5C, d0			; LDA.b #$5C
	jsr	CODE_C03205			; JSL.l CODE_C03205
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
CODE_C363E3:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	jsr	CODE_C102CD			; JSL.l CODE_C102CD
	rts			; RTS
CODE_C36418:
	; LDA.w $0C02
	move.b	(W+$0C02).w, d0
	cmpi.b	#$28, d0			; CMP.b #$28
	beq	CODE_C36423
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
CODE_C36423:
	rts			; RTS
CODE_C3663F:
	clr.b	$3D(a5)			; STZ.b $3D
	; LDA.l $7EFE53
	move.b	(WRAM7E+$7E53).l, d0
	; ORA.b $14
	or.b	$14(a5), d0
	; STA.b $14
	move.b	d0, $14(a5)
	; LDA.l $7EFD53
	move.b	(WRAM7E+$7D53).l, d0
	; STA.b $15
	move.b	d0, $15(a5)
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $0F
	move.b	d0, $0F(a5)
	move.b	#$4F, d0			; LDA.b #$4F
	; STA.b $12
	move.b	d0, $12(a5)
	move.b	#$02, d0			; LDA.b #$02
	; LDX.b $0B
	move.b	$0B(a5), d1
	cmpi.b	#$04, d1			; CPX.b #$04
	bmi	CODE_C36661
	move.b	#$04, d0			; LDA.b #$04
CODE_C36661:
	; STA.b $31
	move.b	d0, $31(a5)
	move.b	#$04, d0			; LDA.b #$04
	; LDX.b $0B
	move.b	$0B(a5), d1
	cmpi.b	#$04, d1			; CPX.b #$04
	bmi	CODE_C3666D
	move.b	#$03, d0			; LDA.b #$03
CODE_C3666D:
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	; LDA.b $0B
	move.b	$0B(a5), d0
	cmpi.b	#$04, d0			; CMP.b #$04
	bmi	CODE_C3667F
	move.b	#$6F, d0			; LDA.b #$6F
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
	bra	CODE_C36685
CODE_C3667F:
	move.b	#$6E, d0			; LDA.b #$6E
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
CODE_C36685:
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	btst	#6, $14(a5)			; BIT.b $14
	; REP.b #$20
	move.w	#$0180, d0			; LDA.w #$0180
	; LDX.b $0B
	move.b	$0B(a5), d1
	cmpi.b	#$04, d1			; CPX.b #$04
	bmi	CODE_C36699
	move.w	#$0300, d0			; LDA.w #$0300
CODE_C36699:
	btst	#6, $14(a5)		; BVS: V = bit 14 of the word at $13 (BIT $13 at C36689, A16 / bit 6 of $14); flags clobbered since
	bne	CODE_C366A7
	move.w	#$FE80, d0			; LDA.w #$FE80
	; LDX.b $0B
	move.b	$0B(a5), d1
	cmpi.b	#$04, d1			; CPX.b #$04
	bmi	CODE_C366A7
	move.w	#$FD00, d0			; LDA.w #$FD00
CODE_C366A7:
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	move.w	#$C77D, d0			; LDA.w #DATA_80C77D
	; LDX.b $0B
	move.b	$0B(a5), d1
	cmpi.b	#$04, d1			; CPX.b #$04
	bmi	CODE_C366B5
	move.w	#$C786, d0			; LDA.w #DATA_80C786
CODE_C366B5:
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	; SEP.b #$20
	rts			; RTS
