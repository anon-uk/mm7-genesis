; ---------------------------------------------------------------------------
; unit690: Bank $C3 routines CODE_C366BA .. CODE_C36D00 (shard c3a). D = current object (a5), DB = $80.
; ---------------------------------------------------------------------------

CODE_C366BA:
	jsr	CODE_C10257			; JSL.l CODE_C10257
	; LDA.b $0B
	move.b	$0B(a5), d0
	cmpi.b	#$04, d0			; CMP.b #$04
	bpl	CODE_C36717
	; LDA.b $3D
	move.b	$3D(a5), d0
	bne	CODE_C366CC
	jsr	CODE_C10301			; JSL.l CODE_C10301
CODE_C366CC:
	; REP.b #$10
	; LDX.b $33
	move.b	$34(a5), d1
	lsl.w	#8, d1
	move.b	$33(a5), d1
	; LDA.w $0014,x
	lea	(W).w, a0
	move.b	$14(a0,d1.w), d0
	andi.b	#$40, d0			; AND.b #$40
	; STA.w $0000
	move.b	d0, (W+$0000).w
	; LDA.b $14
	move.b	$14(a5), d0
	andi.b	#$40, d0			; AND.b #$40
	; CMP.w $0000
	cmp.b	(W+$0000).w, d0
	beq	CODE_C366F7
	jsr	CODE_C30371			; JSL.l CODE_C30371
	bcc	CODE_C366F7
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $01
	move.b	d0, $01(a5)
	; LDA.w $003B,x
	lea	(W).w, a0
	move.b	$3B(a0,d1.w), d0
	addq.b	#1, d0			; INC
	; STA.w $003B,x
	move.b	d0, $3B(a0,d1.w)
	; SEP.b #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	jmp	CODE_C36718
CODE_C366F7:
	; SEP.b #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	; LDA.b $3D
	move.b	$3D(a5), d0
	bne	CODE_C36717
	; LDA.b $25
	move.b	$25(a5), d0
	move.b	d0, d3			; BIT.b #$0C
	andi.b	#$0C, d3
	beq	CODE_C36717
	; LDA.b $14
	move.b	$14(a5), d0
	; STA.b $3D
	move.b	d0, $3D(a5)
	eori.b	#$40, d0			; EOR.b #$40
	; STA.b $14
	move.b	d0, $14(a5)
	; REP.b #$20
	; LDA.b $18
	move.w	$18(a5), d0
	ror.w	#8, d0
	eori.w	#$FFFF, d0			; EOR.w #$FFFF
	addq.w	#1, d0			; INC
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	; SEP.b #$20
CODE_C36717:
	rts			; RTS
CODE_C3675A:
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
	clr.b	$31(a5)			; STZ.b $31
	; LDA.b $0B
	move.b	$0B(a5), d0
	lsr.b	#1, d0			; LSR
	move.b	d0, d1			; TAX
	; LDA.w DATA_80C7B0,x
	lea	DATA_80C7B0, a1
	move.b	(a1,d1.w), d0
	; STA.b $01
	move.b	d0, $01(a5)
	; LDA.w DATA_80C7B8,x
	lea	DATA_80C7B8, a1
	move.b	(a1,d1.w), d0
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $36
	move.b	d0, $36(a5)
	; LDA.b $0B
	move.b	$0B(a5), d0
	; SEC
	subi.b	#$0A, d0			; SBC.b #$0A
	; STA.w $0000
	move.b	d0, (W+$0000).w
	btst	#6, $14(a5)			; BIT.b $14
	; REP.b #$20
	move.w	#$0180, d0			; LDA.w #$0180
	btst	#6, $14(a5)		; BVS: V from BIT $14 at C3678E (A8)
	bne	CODE_C3679A
	move.w	#$FE80, d0			; LDA.w #$FE80
CODE_C3679A:
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	move.b	#$01, d1			; LDX.b #$01
	; STX.b $32
	move.b	d1, $32(a5)
	move.w	#$FEC0, d0			; LDA.w #$FEC0
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	; LDX.b $3B
	move.b	$3B(a5), d1
	bne	CODE_C367B2
	move.b	#$00, d1			; LDX.b #$00
	; STX.b $32
	move.b	d1, $32(a5)
	move.w	#$0180, d0			; LDA.w #$0180
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
CODE_C367B2:
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; STA.b $37
	move.b	d0, $37(a5)
	ror.w	#8, d0
	move.b	d0, $38(a5)
	ror.w	#8, d0
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; STA.b $39
	move.b	d0, $39(a5)
	ror.w	#8, d0
	move.b	d0, $3A(a5)
	ror.w	#8, d0
	; LDX.w $0000
	move.b	(W+$0000).w, d1
	; LDA.w DATA_80C7AA,x
	lea	DATA_80C7AA, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$10, d0			; LDA.b #$10
	; STA.b $1C
	move.b	d0, $1C(a5)
	rts			; RTS
CODE_C367C9:
	btst	#6, $17(a5)			; BIT.b $17
	beq	CODE_C367E2
	; LDA.b $16
	move.b	$16(a5), d0
	subq.b	#1, d0			; DEC
	bne	CODE_C367E2
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$06, d0			; LDA.b #$06
	; LDX.b $36
	move.b	$36(a5), d1
	cmpi.b	#$02, d1			; CPX.b #$02
	beq	CODE_C367E0
	move.b	#$04, d0			; LDA.b #$04
CODE_C367E0:
	; STA.b $35
	move.b	d0, $35(a5)
CODE_C367E2:
	rts			; RTS
CODE_C367E3:
	; LDA.b $0B
	move.b	$0B(a5), d0
	cmpi.b	#$0A, d0			; CMP.b #$0A
	bne	CODE_C36802
	; LDA.b $36
	move.b	$36(a5), d0
	beq	CODE_C36802
	subq.b	#1, $35(a5)			; DEC.b $35
	bne	CODE_C36802
	subq.b	#1, $36(a5)			; DEC.b $36
	jsr	CODE_C36825			; JSR.w CODE_C36825
	move.b	#$05, d0			; LDA.b #$05
	; LDX.b $36
	move.b	$36(a5), d1
	cmpi.b	#$01, d1			; CPX.b #$01
	beq	CODE_C36800
	move.b	#$04, d0			; LDA.b #$04
CODE_C36800:
	; STA.b $35
	move.b	d0, $35(a5)
CODE_C36802:
	; REP.b #$20
	move.w	#$0140, d0			; LDA.w #$0140
	; STA.w $0000
	ror.w	#8, d0
	move.w	d0, (W+$0000).w
	ror.w	#8, d0
	move.w	#$FEC0, d0			; LDA.w #$FEC0
	; STA.w $0002
	ror.w	#8, d0
	move.w	d0, (W+$0002).w
	ror.w	#8, d0
	; SEP.b #$20
	jsr	CODE_C26E98			; JSL.l CODE_C26E98
	; LDA.b $32
	move.b	$32(a5), d0
	beq	CODE_C36820
	jsr	CODE_C102BD			; JSL.l CODE_C102BD
	bra	CODE_C36824
CODE_C36820:
	jsr	CODE_C102A9			; JSL.l CODE_C102A9
CODE_C36824:
	rts			; RTS
CODE_C36825:
	jsr	CODE_C108C5			; JSL.l CODE_C108C5
	bne	CODE_C36864
	move.b	#$0B, d0			; LDA.b #$0B
	; STA.w $000A,x
	lea	(W).w, a0
	move.b	d0, $0A(a0,d1.w)
	; STA.w $0000,x
	move.b	d0, $00(a0,d1.w)
	; LDA.b $14
	move.b	$14(a5), d0
	; STA.w $0014,x
	move.b	d0, $14(a0,d1.w)
	; LDA.b $3B
	move.b	$3B(a5), d0
	; STA.w $003B,x
	move.b	d0, $3B(a0,d1.w)
	move.b	#$0C, d0			; LDA.b #$0C
	; STA.w $0000
	move.b	d0, (W+$0000).w
	; LDA.b $36
	move.b	$36(a5), d0
	cmpi.b	#$01, d0			; CMP.b #$01
	beq	CODE_C3684D
	move.b	#$0E, d0			; LDA.b #$0E
	; STA.w $0000
	move.b	d0, (W+$0000).w
CODE_C3684D:
	; LDA.w $0000
	move.b	(W+$0000).w, d0
	; STA.w $000B,x
	lea	(W).w, a0
	move.b	d0, $0B(a0,d1.w)
	; REP.b #$20
	; LDA.b $37
	move.b	$38(a5), d0
	lsl.w	#8, d0
	move.b	$37(a5), d0
	; STA.w $0005,x
	move.b	d0, $05(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	; LDA.b $39
	move.b	$3A(a5), d0
	lsl.w	#8, d0
	move.b	$39(a5), d0
	; STA.w $0008,x
	move.b	d0, $08(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	; LDA.b $33
	move.b	$34(a5), d0
	lsl.w	#8, d0
	move.b	$33(a5), d0
	tst.w	d0
	; STA.w $0033,x
	move.b	d0, $33(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $34(a0,d1.w)
	ror.w	#8, d0
CODE_C36864:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
CODE_C36C9E:
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	; LDA.b $3F
	move.b	$3F(a5), d0
	lsl.b	#1, d0			; ASL
	lsl.b	#1, d0			; ASL
	move.b	d0, d1			; TAX
	; REP.b #$20
	; CLC
	; LDA.w DATA_80E913,x
	lea	DATA_80E913, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	lsl.w	#1, d0			; ASL
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	bpl	CODE_C36CB5
	eori.w	#$FFFF, d0			; EOR.w #$FFFF
	addq.w	#1, d0			; INC
CODE_C36CB5:
	lsr.w	#1, d0			; LSR
	lsr.w	#1, d0			; LSR
	lsr.w	#1, d0			; LSR
	lsr.w	#1, d0			; LSR
	lsr.w	#1, d0			; LSR
	lsr.w	#1, d0			; LSR
	; STA.b $1D
	move.b	d0, $1D(a5)
	ror.w	#8, d0
	move.b	d0, $1E(a5)
	ror.w	#8, d0
	; LDY.b $19
	move.b	$19(a5), d2
	bpl	CODE_C36CC7
	eori.w	#$FFFF, d0			; EOR.w #$FFFF
	addq.w	#1, d0			; INC
	; STA.b $1D
	move.b	d0, $1D(a5)
	ror.w	#8, d0
	move.b	d0, $1E(a5)
	ror.w	#8, d0
CODE_C36CC7:
	; LDA.w DATA_80E913+$02,x
	lea	DATA_80E913+2, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	lsl.w	#1, d0			; ASL
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	eori.w	#$FFFF, d0			; EOR.w #$FFFF
	addq.w	#1, d0			; INC
	lsr.w	#1, d0			; LSR
	lsr.w	#1, d0			; LSR
	lsr.w	#1, d0			; LSR
	lsr.w	#1, d0			; LSR
	lsr.w	#1, d0			; LSR
	lsr.w	#1, d0			; LSR
	; SEP.b #$20
	; STA.b $1C
	move.b	d0, $1C(a5)
	move.b	#$15, d0			; LDA.b #$15
	; STA.b $2C
	move.b	d0, $2C(a5)
	jsr	CODE_C36D71			; JSR.w CODE_C36D71
	bne	CODE_C36CF2
	; REP.b #$10
	; LDX.b $3C
	move.w	$3C(a5), d1
	ror.w	#8, d1
	lea	(W).w, a0
	addq.b	#1, $3D(a0,d1.w)			; INC.w $003D,x
	; SEP.b #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
	rts			; RTS
CODE_C36CF2:
	move.b	#$03, d0			; LDA.b #$03
	; LDX.b $3F
	move.b	$3F(a5), d1
	cmpi.b	#$0F, d1			; CPX.b #$0F
	bmi	CODE_C36D00
	cmpi.b	#$12, d1			; CPX.b #$12
	bpl	CODE_C36D00
	move.b	#$0A, d0			; LDA.b #$0A
CODE_C36D00:
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	rts			; RTS
