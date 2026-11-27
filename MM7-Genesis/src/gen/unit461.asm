; ---------------------------------------------------------------------------
; unit461: stub round-2 routines CODE_C14143 .. CODE_C14388 (shards c1/c0). D = current object (a5), DB = $80.
; Entry widths follow the shard annotations / callers; see unit461.notes.md.
; ---------------------------------------------------------------------------

CODE_C14143:
	move.b	#$0A, d0			; LDA.b #$0A
	move.b	#$20, d1			; LDX.b #$20
	jsr	CODE_C008F4			; JSL.l CODE_C008F4
	move.b	#$0B, d0			; LDA.b #$0B
	jsr	CODE_C03205			; JSL.l CODE_C03205
	clr.b	$3C(a5)			; STZ.b $3C
	move.b	#$20, d0			; LDA.b #$20
	; STA.b $15
	move.b	d0, $15(a5)
	move.b	#$08, d1			; LDX.b #$08
	; LDA.w $0C14
	move.b	(W+$0C14).w, d0
	andi.b	#$F0, d0			; AND.b #$F0
	ori.b	#$04, d0			; ORA.b #$04
	; STA.b $14
	move.b	d0, $14(a5)
	btst	#6, $14(a5)			; BIT.b $14
	bne	CODE_C14168
	move.b	#$18, d1			; LDX.b #$18
CODE_C14168:
	; STX.b $38
	move.b	d1, $38(a5)
	move.b	#$62, d0			; LDA.b #DATA_81BF62
	; STA.b $2C
	move.b	d0, $2C(a5)
	move.b	#$BF, d0			; LDA.b #DATA_81BF62>>8
	; STA.b $2D
	move.b	d0, $2D(a5)
	move.b	#$10, d0			; LDA.b #$10
	; STA.b $12
	move.b	d0, $12(a5)
	move.b	#$02, d0			; LDA.b #$02
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	jsr	CODE_C03A99			; JSL.l CODE_C03A99
	clr.b	$36(a5)			; STZ.b $36
	clr.b	$2F(a5)			; STZ.b $2F
	addq.b	#1, $01(a5)			; INC.b $01
	addq.b	#1, $01(a5)			; INC.b $01
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $0F
	move.b	d0, $0F(a5)
	; LDA.b $0B
	move.b	$0B(a5), d0
	beq	CODE_C141A4_a8			; reached with A8 (M flag differs from the other entries)
	jsr	CODE_C142B0			; JSR.w CODE_C142B0
	; LDA.b $3E
	move.w	$3E(a5), d0
	ror.w	#8, d0
	tst.w	d0
	beq	CODE_C141A4
	move.w	#$00F0, d0			; LDA.w #$00F0
	; STA.b $02
	ror.w	#8, d0
	move.w	d0, $02(a5)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $01
	move.b	d0, $01(a5)
	; REP.b #$20
CODE_C141A4:
	clr.w	$0C(a5)			; STZ.b $0C (A16)
	clr.w	$3A(a5)			; STZ.b $3A (A16)
	bra	CODE_C141A8
CODE_C141A4_a8:
	clr.b	$0C(a5)			; STZ.b $0C (A8: reached via BEQ at C1418E)
	clr.b	$3A(a5)			; STZ.b $3A (A8)
CODE_C141A8:
	jsr	CODE_C10854			; JSL.l CODE_C10854
	; REP.b #$20
	bne	CODE_C141C4
	; STX.b $3A
	ror.w	#8, d1
	move.w	d1, $3A(a5)
	ror.w	#8, d1
	; INC.w $0000,x
	lea	(W).w, a0
	move.b	$01(a0,d1.w), d3
	lsl.w	#8, d3
	move.b	$00(a0,d1.w), d3
	addq.w	#1, d3
	move.b	d3, $00(a0,d1.w)
	ror.w	#8, d3
	move.b	d3, $01(a0,d1.w)
	ror.w	#8, d3
	move.w	#$0001, d0			; LDA.w #$0001
	; STA.w $000A,x
	move.b	d0, $0A(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $0B(a0,d1.w)
	ror.w	#8, d0
	; LDA.b $14
	move.w	$14(a5), d0
	ror.w	#8, d0
	; STA.w $0014,x
	move.b	d0, $14(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $15(a0,d1.w)
	ror.w	#8, d0
	move.w	a5, d0			; TDC
	subi.w	#$8000, d0
	; STA.w $0038,x
	move.b	d0, $38(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $39(a0,d1.w)
	ror.w	#8, d0
CODE_C141C4:
	move.w	#$A129, d0			; LDA.w #DATA_80A129
	jsr	CODE_C15055			; JSR.w CODE_C15055
	move.w	#$FFA0, d0			; LDA.w #$FFA0
	btst	#6, $14(a5)			; BIT.b $13
	bne	CODE_C141D5
	eori.w	#$FFFF, d0			; EOR.w #$FFFF
	addq.w	#1, d0			; INC
CODE_C141D5:
	; STA.b $1D
	move.b	d0, $1D(a5)
	ror.w	#8, d0
	move.b	d0, $1E(a5)
	ror.w	#8, d0
	; LDA.b $0B
	move.b	$0C(a5), d0
	lsl.w	#8, d0
	move.b	$0B(a5), d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	lsl.w	#1, d0			; ASL
	move.w	d0, d1			; TAX
	; LDA.w DATA_80A346,x
	lea	DATA_80A346, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	jsr	CODE_C1504A			; JSR.w CODE_C1504A
	move.w	#$A33D, d0			; LDA.w #DATA_80A33D
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	rts			; RTS
CODE_C141EA:
	; REP #$21: A16 X16, C=0
	tst.b	$36(a5)			; BIT.b $35 (16-bit): N = bit 15 = bit 7 of $36
	bmi	CODE_C14215
	btst	#6, $36(a5)			; V = bit 14 = bit 6 of $36
	bne	CODE_C14219
	move.w	$18(a5), d0			; LDA.b $18
	ror.w	#8, d0
	move.b	$1E(a5), d3			; ADC.b $1D (C=0 from REP #$21)
	lsl.w	#8, d3
	move.b	$1D(a5), d3
	add.w	d3, d0
	move	sr, d7				; keep carry across STA/BIT
	ror.w	#8, d0
	move.w	d0, $18(a5)			; STA.b $18
	ror.w	#8, d0
	tst.b	$1E(a5)			; BIT.b $1D (16-bit): N = bit 7 of $1E
	bmi	CODE_C14200
	move	d7, ccr
	bcs	CODE_C1421D
	bra	CODE_C14202
CODE_C14200:
	move	d7, ccr				; carry of the ADC above
	bcc	CODE_C1421D
CODE_C14202:
	jsr	CODE_C10257			; JSL.l CODE_C10257
	; LDA.b $18
	move.w	$18(a5), d0
	ror.w	#8, d0
	tst.w	d0
	bpl	CODE_C1420E
	eori.w	#$FFFF, d0			; EOR.w #$FFFF
	addq.w	#1, d0			; INC
CODE_C1420E:
	cmpi.w	#$0400, d0			; CMP.w #$0400
	bhs	CODE_C14225
	bra	CODE_C1421D
CODE_C14215:
	; INC.b $3C
	move.w	$3C(a5), d3
	ror.w	#8, d3
	addq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, $3C(a5)
	ror.w	#8, d3
	; INC.b $3C
	move.w	$3C(a5), d3
	ror.w	#8, d3
	addq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, $3C(a5)
	ror.w	#8, d3
CODE_C14219:
	jsr	CODE_C10222			; JSL.l CODE_C10222
CODE_C1421D:
	; INC.b $01
	move.b	$02(a5), d3
	lsl.w	#8, d3
	move.b	$01(a5), d3
	addq.w	#1, d3
	move.b	d3, $01(a5)
	ror.w	#8, d3
	move.b	d3, $02(a5)
	ror.w	#8, d3
	; INC.b $01
	move.b	$02(a5), d3
	lsl.w	#8, d3
	move.b	$01(a5), d3
	addq.w	#1, d3
	move.b	d3, $01(a5)
	ror.w	#8, d3
	move.b	d3, $02(a5)
	ror.w	#8, d3
	clr.w	$18(a5)			; STZ.b $18
	clr.w	$1A(a5)			; STZ.b $1A
CODE_C14225:
	rts			; RTS
CODE_C14226:
	; REP.b #$30
	; LDA.w $00D2
	move.w	(W+$00D2).w, d0
	ror.w	#8, d0
	andi.w	#$0003, d0			; AND.w #$0003
	bne	CODE_C14277
	; LDA.b $3C
	move.w	$3C(a5), d0
	ror.w	#8, d0
	tst.w	d0
	beq	CODE_C14236
	; DEC.b $3C
	move.w	$3C(a5), d3
	ror.w	#8, d3
	subq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, $3C(a5)
	ror.w	#8, d3
CODE_C14236:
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
	; LDA.w $0C05
	move.b	(W+$0C06).w, d0
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	; STA.w $0004
	ror.w	#8, d0
	move.w	d0, (W+$0004).w
	ror.w	#8, d0
	; LDA.w $0C08
	move.w	(W+$0C08).w, d0
	ror.w	#8, d0
	; SEC
	subi.w	#$0004, d0			; SBC.w #$0004
	; STA.w $0006
	ror.w	#8, d0
	move.w	d0, (W+$0006).w
	ror.w	#8, d0
	jsr	CODE_C30020			; JSL.l CODE_C30020
	andi.w	#$001F, d0			; AND.w #$001F
	lsl.w	#1, d0			; ASL
	lsl.w	#1, d0			; ASL
	move.w	d0, d1			; TAX
	; LDA.w DATA_80E913+$02,x
	lea	DATA_80E913+2, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	; LDA.w DATA_80E913,x
	lea	DATA_80E913, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	tst.b	$0E(a5)			; BIT.b $0D
	bmi	CODE_C1426C
	move.w	$18(a5), d3			; ASL.b $18 (16-bit)
	ror.w	#8, d3
	add.w	d3, d3
	ror.w	#8, d3
	move.w	d3, $18(a5)
	move.w	$1A(a5), d3			; ASL.b $1A (16-bit)
	ror.w	#8, d3
	add.w	d3, d3
	ror.w	#8, d3
	move.w	d3, $1A(a5)
CODE_C1426C:
	move.w	#$4000, d0			; LDA.w #$4000
	; TRB.b $13
	bclr	#6, $14(a5)			; TRB.b $13 with A=$4000 (16-bit): clears bit 14 = bit 6 of $14
	tst.b	$19(a5)			; BIT.b $18
	bmi	CODE_C14277
	; TSB.b $13
	bset	#6, $14(a5)			; TSB.b $13 with A=$4000: sets bit 6 of $14
CODE_C14277:
	jsr	CODE_C102CD			; JSL.l CODE_C102CD
	move.w	#$0C00, d1			; LDX.w #$0C00
	jsr	CODE_C30371			; JSL.l CODE_C30371
	bcc	CODE_C14292
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$80, d0			; LDA.b #$80
	; TSB.w $0BC9
	or.b	d0, (W+$0BC9).w
	subq.b	#1, (W+$0BC8).w			; DEC.w $0BC8
CODE_C14292:
	rts			; RTS
CODE_C14293:
	; REP.b #$30
	; LDX.b $3A
	move.w	$3A(a5), d1
	ror.w	#8, d1
	tst.w	d1
	beq	CODE_C142A2
	lea	(W).w, a0
	clr.b	$00(a0,d1.w)			; STZ.w $0000,x
	clr.b	$01(a0,d1.w)
	clr.b	$02(a0,d1.w)			; STZ.w $0002,x
	clr.b	$03(a0,d1.w)
	clr.b	$0E(a0,d1.w)			; STZ.w $000E,x
	clr.b	$0F(a0,d1.w)
CODE_C142A2:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move.b	#$09, d0			; LDA.b #$09
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
	addq.l	#4, sp				; PLA : PLA (A8) drops the JSR return address of the dispatcher
	jmp	CODE_C14F4E
CODE_C142B0:
	; REP.b #$30
	move.w	#$FFFF, d0			; LDA.w #$FFFF
	; STA.b $02
	ror.w	#8, d0
	move.w	d0, $02(a5)
	ror.w	#8, d0
	clr.w	$3E(a5)			; STZ.b $3E
	move.w	#$19C0, d1			; LDX.w #$19C0
CODE_C142BC:
	; LDA.w $0000,x
	lea	(W).w, a0
	move.b	$01(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	$00(a0,d1.w), d0
	tst.w	d0
	beq	CODE_C1430E
	; SEP.b #$20
	; LDA.w $000A,x
	move.b	$0A(a0,d1.w), d0
	cmpi.b	#$1F, d0			; CMP.b #$1F
	beq	CODE_C1430C
	; LDA.w $000E,x
	move.b	$0E(a0,d1.w), d0
	beq	CODE_C1430C
	; LDA.w $002F,x
	move.b	$2F(a0,d1.w), d0
	bne	CODE_C1430C
	; LDA.w $0030,x
	move.b	$30(a0,d1.w), d0
	beq	CODE_C1430C
	; REP.b #$20
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; STA.w $0000
	ror.w	#8, d0
	move.w	d0, (W+$0000).w
	ror.w	#8, d0
	; CMP.w $0005,x
	move.b	$06(a0,d1.w), d3
	lsl.w	#8, d3
	move.b	$05(a0,d1.w), d3
	cmp.w	d3, d0				; CMP.w $0005,x (SNES C = 68k not-borrow)
	btst	#6, $14(a5)			; BIT.b $13 (16-bit): V = bit 6 of $14 (btst leaves C)
	bne	CODE_C142EB			; BVS
	bhs	CODE_C142ED			; BCS
	bra	CODE_C1430E
CODE_C142EB:
	bhs	CODE_C1430E			; BCS (carry still from the CMP)
CODE_C142ED:
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; STA.w $0002
	ror.w	#8, d0
	move.w	d0, (W+$0002).w
	ror.w	#8, d0
	; LDA.w $0005,x
	lea	(W).w, a0
	move.b	$06(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	$05(a0,d1.w), d0
	; STA.w $0004
	ror.w	#8, d0
	move.w	d0, (W+$0004).w
	ror.w	#8, d0
	; LDA.w $0008,x
	move.b	$09(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	$08(a0,d1.w), d0
	; STA.w $0006
	ror.w	#8, d0
	move.w	d0, (W+$0006).w
	ror.w	#8, d0
	move.w	d1, -(sp)			; PHX
	jsr	CODE_C30086			; JSL.l CODE_C30086
	move.w	(sp)+, d1			; PLX
	; CMP.b $02
	move.w	$02(a5), d3
	ror.w	#8, d3
	cmp.w	d3, d0
	bhs	CODE_C1430E
	; STA.b $02
	ror.w	#8, d0
	move.w	d0, $02(a5)
	ror.w	#8, d0
	; STX.b $3E
	ror.w	#8, d1
	move.w	d1, $3E(a5)
	ror.w	#8, d1
CODE_C1430C:
	; REP.b #$20
CODE_C1430E:
	move.w	d1, d0			; TXA
	; CLC
	addi.w	#$0040, d0			; ADC.w #$0040
	move.w	d0, d1			; TAX
	cmpi.w	#$1DC0, d1			; CPX.w #$1DC0
	blo	CODE_C142BC
	rts			; RTS
CODE_C1431A:
	; REP.b #$10
	; LDX.b $3E
	move.w	$3E(a5), d1
	ror.w	#8, d1
	tst.w	d1
	bne.s	CODE_C1431E_sk
	jmp	CODE_C14391
CODE_C1431E_sk:
	; LDA.b $36
	move.b	$36(a5), d0
	beq.s	CODE_C14322_sk
	jmp	CODE_C14391
CODE_C14322_sk:
	; LDA.w $0000,x
	lea	(W).w, a0
	move.b	$00(a0,d1.w), d0
	bne.s	CODE_C14327_sk
	jmp	CODE_C14391
CODE_C14327_sk:
	; LDA.w $000E,x
	move.b	$0E(a0,d1.w), d0
	bne.s	CODE_C1432C_sk
	jmp	CODE_C14391
CODE_C1432C_sk:
	; LDA.w $002F,x
	move.b	$2F(a0,d1.w), d0
	beq.s	CODE_C14331_sk
	jmp	CODE_C14391
CODE_C14331_sk:
	; LDA.w $0030,x
	move.b	$30(a0,d1.w), d0
	bne.s	CODE_C14336_sk
	jmp	CODE_C14391
CODE_C14336_sk:
	; LDY.b $05
	move.b	$06(a5), d2
	lsl.w	#8, d2
	move.b	$05(a5), d2
	; STY.w $0000
	ror.w	#8, d2
	move.w	d2, (W+$0000).w
	ror.w	#8, d2
	; LDY.b $08
	move.w	$08(a5), d2
	ror.w	#8, d2
	; STY.w $0002
	ror.w	#8, d2
	move.w	d2, (W+$0002).w
	ror.w	#8, d2
	; LDY.w $0005,x
	move.b	$06(a0,d1.w), d2
	lsl.w	#8, d2
	move.b	$05(a0,d1.w), d2
	; STY.w $0004
	ror.w	#8, d2
	move.w	d2, (W+$0004).w
	ror.w	#8, d2
	; LDY.w $0008,x
	move.b	$09(a0,d1.w), d2
	lsl.w	#8, d2
	move.b	$08(a0,d1.w), d2
	; STY.w $0006
	ror.w	#8, d2
	move.w	d2, (W+$0006).w
	ror.w	#8, d2
	jsr	CODE_C30020			; JSL.l CODE_C30020
	; SEC
	; SBC.b $38
	sub.b	$38(a5), d0
	beq	CODE_C1437B
	andi.b	#$1F, d0			; AND.b #$1F
	cmpi.b	#$10, d0			; CMP.b #$10
	blo	CODE_C14361
	subq.b	#1, $38(a5)			; DEC.b $38
	subq.b	#1, $38(a5)			; DEC.b $38
CODE_C14361:
	addq.b	#1, $38(a5)			; INC.b $38
	; Disassembly shows LDA.w #$14E0 / SEC; real bytes (A8) are A9 E0 / 14 38 / A5 38
	move.b	#$E0, d0			; LDA #$E0
	andi.b	#$1F, $38(a5)			; TRB $38 (A=$E0): clear bits 7-5 of $38
	move.b	$38(a5), d0			; LDA.b $38
	; REP.b #$30
	andi.w	#$00FF, d0			; AND.w #$00FF
	lsl.w	#1, d0			; ASL
	lsl.w	#1, d0			; ASL
	move.w	d0, d1			; TAX
	; LDA.w DATA_80E913,x
	lea	DATA_80E913, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	; LDA.w DATA_80E913+$02,x
	lea	DATA_80E913+2, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
CODE_C1437B:
	; REP.b #$30
	move.w	#$0040, d0			; LDA.w #$0040
	bclr	#6, $14(a5)			; TRB.b $14 (16-bit, A=$0040)
	tst.b	$19(a5)			; BIT.b $18 (16-bit): N = bit 7 of $19
	bmi	CODE_C14388
	bset	#6, $14(a5)			; TSB.b $14
CODE_C14388:
	; DEC.b $02
	move.w	$02(a5), d3
	ror.w	#8, d3
	subq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, $02(a5)
	ror.w	#8, d3
	bne.s	CODE_C1438A_sk
	jmp	CODE_C14391
CODE_C1438A_sk:
	jsr	CODE_C102CD			; JSL.l CODE_C102CD
	rts			; RTS
