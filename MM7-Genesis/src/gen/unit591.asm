; ---------------------------------------------------------------------------
; unit591: Bank $C2 routines CODE_C2BBD0 .. CODE_C2BDB9 (shard c2b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit591.notes.md.
; ---------------------------------------------------------------------------

CODE_C2BBD0:
	move.b	#$6F, d0			; LDA.b #$6F
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.b	#$0F, d0			; AND.b #$0F
	beq	CODE_C2BBE0
	move.b	#$02, d0			; LDA.b #$02
CODE_C2BBE0:
	; STA.b $35
	move.b	d0, $35(a5)
	jsr	CODE_C2BE94			; JSR.w CODE_C2BE94
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $32
	move.b	d0, $32(a5)
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
	rts			; RTS
CODE_C2BBEE:
	subq.b	#1, $32(a5)			; DEC.b $32
	beq	CODE_C2BBF6
	jsr	CODE_C2BE2C			; JSR.w CODE_C2BE2C
	rts			; RTS
CODE_C2BBF6:
	; REP.b #$20
	move.w	#$B7AF, d0			; LDA.w #DATA_80B7AF
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$03, d0			; LDA.b #$03
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$80, d0			; LDA.b #$80
	; TRB.b $37
	move.b	d0, d5
	not.b	d5
	and.b	d5, $37(a5)
	; LDA.b $35
	move.b	$35(a5), d0
	bne	CODE_C2BC1D
	move.b	#$20, d0			; LDA.b #$20
	; STA.b $32
	move.b	d0, $32(a5)
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $02
	move.b	d0, $02(a5)
	rts			; RTS
CODE_C2BC16:
	subq.b	#1, $32(a5)			; DEC.b $32
	beq	CODE_C2BC1D
	jmp	CODE_C2BA4F
CODE_C2BC1D:
	move.b	#$20, d0			; LDA.b #$20
	; STA.b $32
	move.b	d0, $32(a5)
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $02
	move.b	d0, $02(a5)
	jmp	CODE_C2BA4F
CODE_C2BC28:
	subq.b	#1, $32(a5)			; DEC.b $32
	beq	CODE_C2BC2F
	jmp	CODE_C2BA4F
CODE_C2BC2F:
	move.b	#$43, d0			; LDA.b #$43
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
	jmp	CODE_C2BDBE
CODE_C2BC38:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C2BC57
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#1, d0			; BIT.b #$02
	bne	CODE_C2BC5D
	; LDA.b $1B
	move.b	$1B(a5), d0
	bpl	CODE_C2BC71
	jsr	CODE_C2BF28			; JSR.w CODE_C2BF28
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $30
	move.b	d0, $30(a5)
	move.b	#$40, d0			; LDA.b #$40
	; TRB.b $37
	move.b	d0, d5
	not.b	d5
	and.b	d5, $37(a5)
	addq.b	#1, $03(a5)			; INC.b $03
	addq.b	#1, $03(a5)			; INC.b $03
	bra	CODE_C2BC71
CODE_C2BC57:
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#1, d0			; BIT.b #$02
	beq	CODE_C2BC71
CODE_C2BC5D:
	jsr	CODE_C2BF28			; JSR.w CODE_C2BF28
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $30
	move.b	d0, $30(a5)
	move.b	#$40, d0			; LDA.b #$40
	; TRB.b $37
	move.b	d0, d5
	not.b	d5
	and.b	d5, $37(a5)
	clr.b	$1A(a5)			; STZ.b $1A
	clr.b	$1B(a5)			; STZ.b $1B
	clr.b	$29(a5)			; STZ.b $29
	bra	CODE_C2BD62
CODE_C2BC71:
	jsr	CODE_C22BDD			; JSL.l CODE_C22BDD
	jsr	CODE_C2BF4A			; JSR.w CODE_C2BF4A
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jmp	CODE_C2BA4F
CODE_C2BC7F:
	; LDA.b $17
	move.b	$17(a5), d0
	bpl	CODE_C2BC86
	jmp	CODE_C2BDE3
CODE_C2BC86:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jmp	CODE_C2BA4F
CODE_C2BC8D:
	subq.b	#1, $39(a5)			; DEC.b $39
	bne	CODE_C2BCA6
	move.b	#$3C, d0			; LDA.b #$3C
	; STA.b $39
	move.b	d0, $39(a5)
	subq.b	#1, $3A(a5)			; DEC.b $3A
	bne	CODE_C2BC9C
	bra	CODE_C2BD55
CODE_C2BC9C:
	move.b	#$07, d0			; LDA.b #$07
	jsr	CODE_C2BD78			; JSR.w CODE_C2BD78
	beq	CODE_C2BCA6
	bra	CODE_C2BD55
CODE_C2BCA6:
	btst	#6, $14(a5)			; BIT.b $14
	bne	CODE_C2BCB2
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#2, d0			; BIT.b #$04
	bne	CODE_C2BCE0
	bra	CODE_C2BCB8
CODE_C2BCB2:
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#3, d0			; BIT.b #$08
	bne	CODE_C2BCE0
CODE_C2BCB8:
	btst	#1, d0			; BIT.b #$02
	beq	CODE_C2BCC5
	jsr	CODE_C2BE0A			; JSR.w CODE_C2BE0A
	jsr	CODE_C102CD			; JSL.l CODE_C102CD
	bra	CODE_C2BCD9
CODE_C2BCC5:
	; LDA.b $29
	move.b	$29(a5), d0
	bne	CODE_C2BCD5
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $29
	move.b	d0, $29(a5)
	clr.b	$1A(a5)			; STZ.b $1A
	clr.b	$1B(a5)			; STZ.b $1B
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $1C
	move.b	d0, $1C(a5)
CODE_C2BCD5:
	jsr	CODE_C22BDD			; JSL.l CODE_C22BDD
CODE_C2BCD9:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jmp	CODE_C2BA4F
CODE_C2BCE0:
	; REP.b #$20
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; SEC
	; SBC.w $0C05
	move.b	(W+$0C06).w, d3
	lsl.w	#8, d3
	move.b	(W+$0C05).w, d3
	sub.w	d3, d0
	; SEP.b #$20
	blo	CODE_C2BCF2
	btst	#6, $14(a5)			; BIT.b $14
	beq	CODE_C2BCF8
	bra	CODE_C2BCFA
CODE_C2BCF2:
	btst	#6, $14(a5)			; BIT.b $14
	bne	CODE_C2BCF8
	bra	CODE_C2BCFA
CODE_C2BCF8:
	bra	CODE_C2BD55
CODE_C2BCFA:
	move.b	#$01, d0			; LDA.b #$01
	jsr	CODE_C2BD78			; JSR.w CODE_C2BD78
	bne	CODE_C2BD55
	move.b	#$0C, d0			; LDA.b #$0C
	; TRB.b $25
	move.b	d0, d5
	not.b	d5
	and.b	d5, $25(a5)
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
	; LDA.b $14
	move.b	$14(a5), d0
	eori.b	#$40, d0			; EOR.b #$40
	; STA.b $14
	move.b	d0, $14(a5)
	; LDA.b $25
	move.b	$25(a5), d0
	bra	CODE_C2BCB8
CODE_C2BD1B:
	subq.b	#1, $32(a5)			; DEC.b $32
	beq	CODE_C2BD22
	jmp	CODE_C2BA4F
CODE_C2BD22:
	move.b	#$04, d0			; LDA.b #$04
	jsr	CODE_C02D96			; JSL.l CODE_C02D96
	move.b	#$38, d0			; LDA.b #$38
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
	jsr	CODE_C2BE51			; JSR.w CODE_C2BE51
	jsr	CODE_C2BF28			; JSR.w CODE_C2BF28
	jmp	CODE_C2BDBE
CODE_C2BD37:
	subq.b	#1, $32(a5)			; DEC.b $32
	beq	CODE_C2BD3E
	jmp	CODE_C2BA4F
CODE_C2BD3E:
	jmp	CODE_C2BDBE
CODE_C2BD41:
	subq.b	#1, $36(a5)			; DEC.b $36
	beq	CODE_C2BD4E
	; REP.b #$20
	; DEC.b $08
	move.w	$08(a5), d3
	ror.w	#8, d3
	subq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, $08(a5)
	ror.w	#8, d3
	; SEP.b #$20
	jmp	CODE_C2BA4F
CODE_C2BD4E:
	move.b	#$12, d0			; LDA.b #$12
	; STA.b $02
	move.b	d0, $02(a5)
	jmp	CODE_C2BA4F
CODE_C2BD55:
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $01
	move.b	d0, $01(a5)
	clr.b	$02(a5)			; STZ.b $02
	clr.b	$18(a5)			; STZ.b $18
	clr.b	$19(a5)			; STZ.b $19
	jmp	CODE_C2BA4F
CODE_C2BD62:
	clr.b	$29(a5)			; STZ.b $29
	jsr	CODE_C2BF28			; JSR.w CODE_C2BF28
	clr.b	$1A(a5)			; STZ.b $1A
	clr.b	$1B(a5)			; STZ.b $1B
	move.b	#$0C, d0			; LDA.b #$0C
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$0C, d0			; LDA.b #$0C
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	jmp	CODE_C2BA4F
CODE_C2BD78:
	; STA.w $0000
	move.b	d0, (W+$0000).w
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	; AND.w $0000
	and.b	(W+$0000).w, d0
	bne	CODE_C2BD9B
	; LDA.b $34
	move.b	$34(a5), d0
	bne	CODE_C2BD93
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.b	#$01, d0			; AND.b #$01
	addq.b	#1, d0			; INC
	; STA.b $34
	move.b	d0, $34(a5)
	bra	CODE_C2BD9B
CODE_C2BD93:
	cmpi.b	#$03, d0			; CMP.b #$03
	beq	CODE_C2BDA1
	move.b	#$03, d0			; LDA.b #$03
	; STA.b $34
	move.b	d0, $34(a5)
CODE_C2BD9B:
	jsr	CODE_C2BDA4			; JSR.w CODE_C2BDA4
	move.b	#$00, d0			; LDA.b #$00
	rts			; RTS
CODE_C2BDA1:
	move.b	#$FF, d0			; LDA.b #$FF
	rts			; RTS
CODE_C2BDA4:
	; LDA.b $34
	move.b	$34(a5), d0
	lsl.b	#1, d0			; ASL
	lsl.b	#1, d0			; ASL
	; CLC
	; ADC.b $38
	add.b	$38(a5), d0
	move.b	d0, d1			; TAX
	; REP.b #$20
	; LDA.w DATA_80B7DA,x
	lea	DATA_80B7DA, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	btst	#6, $14(a5)			; BIT.b $13
	bne	CODE_C2BDB9
	eori.w	#$FFFF, d0			; EOR.w #$FFFF
	addq.w	#1, d0			; INC
CODE_C2BDB9:
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	; SEP.b #$20
	rts			; RTS
