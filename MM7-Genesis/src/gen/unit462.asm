; ---------------------------------------------------------------------------
; unit462: stub round-2 routines CODE_C14391 .. CODE_C148D0 (shards c1/c0). D = current object (a5), DB = $80.
; Entry widths follow the shard annotations / callers; see unit462.notes.md.
; ---------------------------------------------------------------------------

CODE_C14391:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $01
	move.b	d0, $01(a5)
	rts			; RTS
CODE_C146CF:
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	jsr	CODE_C14C89			; JSR.w CODE_C14C89
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	clr.b	$39(a5)			; STZ.b $39
CODE_C146DE:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	; LDA.w $0C63
	move.b	(W+$0C63).w, d0
	btst	#5, d0			; BIT.b #$20
	bne	CODE_C146F4
	; LDA.w $0C02
	move.b	(W+$0C02).w, d0
	cmpi.b	#$16, d0			; CMP.b #$16
	blo	CODE_C146F7
	cmpi.b	#$24, d0			; CMP.b #$24
	beq	CODE_C146F7
CODE_C146F4:
	jmp	CODE_C14AD1
CODE_C146F7:
	cmpi.b	#$0C, d0			; CMP.b #$0C
	bne	CODE_C14707
	move.l	a5, -(sp)			; PHD
	lea	(W+$0C00).w, a5			; PEA.w $0C00 : PLD
	jsr	CODE_C12A72			; JSL.l CODE_C12A72 (returns carry)
	movea.l	(sp)+, a5			; PLD (movea leaves the carry)
	bcs	CODE_C146F4
CODE_C14707:
	jsr	CODE_C30AA0			; JSL.l CODE_C30AA0
	; LDA.w $0C54
	move.b	(W+$0C54).w, d0
	cmpi.b	#$06, d0			; CMP.b #$06
	bne	CODE_C146F4
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
	jmp	CODE_C14C84
CODE_C1471A:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	; LDA.w $0C54
	move.b	(W+$0C54).w, d0
	cmpi.b	#$06, d0			; CMP.b #$06
	bne	CODE_C146F4
	; LDA.w $0C2E
	move.b	(W+$0C2E).w, d0
	beq	CODE_C14748
	; LDA.b $0E
	move.b	$0E(a5), d0
	beq	CODE_C14748
	; LDA.w $0C63
	move.b	(W+$0C63).w, d0
	btst	#5, d0			; BIT.b #$20
	bne	CODE_C14748
	; LDA.w $0C02
	move.b	(W+$0C02).w, d0
	cmpi.b	#$1A, d0			; CMP.b #$1A
	beq	CODE_C14757
	cmpi.b	#$1E, d0			; CMP.b #$1E
	beq	CODE_C14757
	cmpi.b	#$1C, d0			; CMP.b #$1C
	beq	CODE_C14748
	cmpi.b	#$30, d0			; CMP.b #$30
	bne	CODE_C1475A
CODE_C14748:
	; LDA.w $0C02
	move.b	(W+$0C02).w, d0
	cmpi.b	#$18, d0			; CMP.b #$18
	bne	CODE_C14753
	jsr	CODE_C30A2F			; JSL.l CODE_C30A2F
CODE_C14753:
	jsr	CODE_C30EE7			; JSL.l CODE_C30EE7
CODE_C14757:
	jmp	CODE_C14AD1
CODE_C1475A:
	; LDA.w $0C02
	move.b	(W+$0C02).w, d0
	cmpi.b	#$18, d0			; CMP.b #$18
	beq	CODE_C14765
	cmpi.b	#$10, d0			; CMP.b #$10
	bne	CODE_C14787
CODE_C14765:
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $02
	move.b	d0, $02(a5)
	addq.b	#1, (W+$0BCA).w			; INC.w $0BCA
	addq.b	#1, (W+$0BBF).w			; INC.w $0BBF
	addq.b	#1, (W+$0BC0).w			; INC.w $0BC0
	addq.b	#1, (W+$0BC1).w			; INC.w $0BC1
	addq.b	#1, (W+$0BC2).w			; INC.w $0BC2
	addq.b	#1, (W+$0BC3).w			; INC.w $0BC3
	addq.b	#1, (W+$0BC4).w			; INC.w $0BC4
	addq.b	#1, (W+$0BC5).w			; INC.w $0BC5
	addq.b	#1, (W+$0BD8).w			; INC.w $0BD8
	addq.b	#1, (W+$0BC6).w			; INC.w $0BC6
CODE_C14787:
	rts			; RTS
CODE_C14788:
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $02
	move.b	d0, $02(a5)
	jsr	CODE_C14E20			; JSR.w CODE_C14E20
	move.b	#$14, d0			; LDA.b #$14
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	; BIT.w $0C14: V = bit 6 of $0C14, kept for the BVC below (nothing in between changes V)
	; REP.b #$20
	move.w	#$0000, d0			; LDA.w #$0000
	; LDX.w $0C02
	move.b	(W+$0C02).w, d1
	cmpi.b	#$10, d1			; CPX.b #$10
	beq	CODE_C147AD
	move.w	#$FFFA, d0			; LDA.w #$FFFA
	btst	#6, (W+$0C14).w			; BVC: V (bit 6 of $0C14) clear -> Z set
	beq	CODE_C147AD
	eori.w	#$FFFF, d0			; EOR.w #$FFFF
	addq.w	#1, d0			; INC
CODE_C147AD:
	clr.w	(W+$0004).w			; STZ.w $0004
	; CLC
	; ADC.w $0C05
	move.b	(W+$0C06).w, d3
	lsl.w	#8, d3
	move.b	(W+$0C05).w, d3
	add.w	d3, d0
	bpl	CODE_C147BC
	move.w	#$0100, d0			; LDA.w #$0100
	; STA.w $0004
	ror.w	#8, d0
	move.w	d0, (W+$0004).w
	ror.w	#8, d0
CODE_C147BC:
	; SEC
	; SBC.b $05
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	sub.w	d3, d0
	; CLC
	; ADC.w $0004
	move.w	(W+$0004).w, d3
	ror.w	#8, d3
	add.w	d3, d0
	; STA.w $0006
	ror.w	#8, d0
	move.w	d0, (W+$0006).w
	ror.w	#8, d0
	tst.w	d0
	bpl	CODE_C147CC
	eori.w	#$FFFF, d0			; EOR.w #$FFFF
	addq.w	#1, d0			; INC
CODE_C147CC:
	ror.w	#8, d0			; XBA
	andi.w	#$FF00, d0			; AND.w #$FF00
	; STA.w $0000
	ror.w	#8, d0
	move.w	d0, (W+$0000).w
	ror.w	#8, d0
	clr.w	(W+$0004).w			; STZ.w $0004
	; LDA.w $0C08
	move.w	(W+$0C08).w, d0
	ror.w	#8, d0
	; SEC
	subi.w	#$0038, d0			; SBC.w #$0038
	bpl	CODE_C147E5
	move.w	#$0100, d0			; LDA.w #$0100
	; STA.w $0004
	ror.w	#8, d0
	move.w	d0, (W+$0004).w
	ror.w	#8, d0
CODE_C147E5:
	; SEC
	; SBC.b $08
	move.w	$08(a5), d3
	ror.w	#8, d3
	sub.w	d3, d0
	; CLC
	; ADC.w $0004
	move.w	(W+$0004).w, d3
	ror.w	#8, d3
	add.w	d3, d0
	; STA.w $0008
	ror.w	#8, d0
	move.w	d0, (W+$0008).w
	ror.w	#8, d0
	tst.w	d0
	bpl	CODE_C147F5
	eori.w	#$FFFF, d0			; EOR.w #$FFFF
	addq.w	#1, d0			; INC
CODE_C147F5:
	ror.w	#8, d0			; XBA
	andi.w	#$FF00, d0			; AND.w #$FF00
	; STA.w $0002
	ror.w	#8, d0
	move.w	d0, (W+$0002).w
	ror.w	#8, d0
	; LDA.w $0000
	move.w	(W+$0000).w, d0
	ror.w	#8, d0
	move.w	d0, (HW_4204).l			; STA.w $4204 (WRDIV, word; HW_4204 is big-endian)
	; SEP.b #$20
	move.b	#$12, d0			; LDA.b #$12
	jsr	HwDiv				; STA.w $4206 (divisor); PHA/PLA delay dropped
	; REP.b #$20
	move.w	(HW_4214).l, d0			; LDA.w $4214 (quotient)
	; LDX.w $0007
	move.b	(W+$0007).w, d1
	bpl	CODE_C1481B
	eori.w	#$FFFF, d0			; EOR.w #$FFFF
	addq.w	#1, d0			; INC
CODE_C1481B:
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	; LDA.w $0002
	move.w	(W+$0002).w, d0
	ror.w	#8, d0
	move.w	d0, (HW_4204).l			; STA.w $4204
	; SEP.b #$20
	move.b	#$12, d0			; LDA.b #$12
	jsr	HwDiv				; STA.w $4206; PHA/PLA delay dropped
	; REP.b #$20
	move.w	(HW_4214).l, d0			; LDA.w $4214
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	; LDX.w $0009
	move.b	(W+$0009).w, d1
	bmi	CODE_C1483E
	eori.w	#$FFFF, d0			; EOR.w #$FFFF
	addq.w	#1, d0			; INC
CODE_C1483E:
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	move.w	#$0400, d0			; LDA.w #$0400
	; STA.b $1D
	move.b	d0, $1D(a5)
	ror.w	#8, d0
	move.b	d0, $1E(a5)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$12, d0			; LDA.b #$12
	; STA.b $3A
	move.b	d0, $3A(a5)
	rts			; RTS
CODE_C1484C:
	; REP.b #$20
	; LDA.b $1D
	move.b	$1E(a5), d0
	lsl.w	#8, d0
	move.b	$1D(a5), d0
	; SEC
	subi.w	#$0040, d0			; SBC.w #$0040
	; STA.b $1D
	move.b	d0, $1D(a5)
	ror.w	#8, d0
	move.b	d0, $1E(a5)
	ror.w	#8, d0
	; LDA.b $07
	move.b	$08(a5), d0
	lsl.w	#8, d0
	move.b	$07(a5), d0
	; SEC
	; SBC.b $1D
	move.b	$1E(a5), d3
	lsl.w	#8, d3
	move.b	$1D(a5), d3
	sub.w	d3, d0				; X = borrow (= not SNES carry); kept for the SBC at C1486B
	; STA.b $07 (move/ror/clr/tst/btst leave X)
	move.b	d0, $07(a5)
	ror.w	#8, d0
	move.b	d0, $08(a5)
	ror.w	#8, d0
	; SEP.b #$20
	clr.b	(W+$0000).w			; STZ.w $0000
	tst.b	$1E(a5)			; BIT.b $1E: N = bit 7 of $1E
	bpl	CODE_C14869
	move.b	#$FF, (W+$0000).w		; DEC.w $0000 (known 0 -> $FF; avoids touching X)
CODE_C14869:
	; LDA.b $09
	move.b	$09(a5), d0
	move.b	(W+$0000).w, d3
	subx.b	d3, d0				; SBC.w $0000 with the carry from the 16-bit SBC at C14859
	; STA.b $09
	move.b	d0, $09(a5)
	jsr	CODE_C102CD			; JSL.l CODE_C102CD
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	subq.b	#1, $3A(a5)			; DEC.b $3A
	bne	CODE_C14888
	move.b	#$0A, d0			; LDA.b #$0A
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$80, d0			; LDA.b #$80
	; STA.b $1A
	move.b	d0, $1A(a5)
	move.b	#$F8, d0			; LDA.b #$F8
	; STA.b $1B
	move.b	d0, $1B(a5)
CODE_C14888:
	rts			; RTS
CODE_C14889:
	; LDA.b $17
	move.b	$17(a5), d0
	andi.b	#$01, d0			; AND.b #$01
	beq	CODE_C1489E
	move.b	#$40, d0			; LDA.b #$40
	; TRB.b $14
	move.b	d0, d5
	not.b	d5
	and.b	d5, $14(a5)
	; LDA.w $0C14
	move.b	(W+$0C14).w, d0
	andi.b	#$40, d0			; AND.b #$40
	; TSB.b $14
	or.b	d0, $14(a5)
	move.b	#$00, d0			; LDA.b #$00
	; STA.b $0F
	move.b	d0, $0F(a5)
CODE_C1489E:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	btst	#6, $17(a5)			; BIT.b $17
	bne	CODE_C148D0
	jsr	CODE_C10270			; JSL.l CODE_C10270
	jsr	CODE_C14DF9			; JSR.w CODE_C14DF9
	; REP.b #$20
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; CLC
	addi.w	#$0003, d0			; ADC.w #$0003
	; CMP.w $0C08
	move.w	(W+$0C08).w, d3
	ror.w	#8, d3
	cmp.w	d3, d0
	; SEP.b #$20
	blo	CODE_C148D0
	; REP.b #$20
	; CLC
	; LDA.w $0C08
	move.w	(W+$0C08).w, d0
	ror.w	#8, d0
	subi.w	#$0003, d0			; SBC.w #$0002
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$0C, d0			; LDA.b #$0C
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$05, d0			; LDA.b #$05
	; STA.b $3C
	move.b	d0, $3C(a5)
CODE_C148D0:
	rts			; RTS
