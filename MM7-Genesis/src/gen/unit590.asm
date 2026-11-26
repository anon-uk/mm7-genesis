; ---------------------------------------------------------------------------
; unit590: Bank $C2 routines CODE_C2B9D3 .. CODE_C2BBC8 (shard c2b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit590.notes.md.
; ---------------------------------------------------------------------------

CODE_C2B9D3:
	; REP.b #$20
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; CLC
	addi.w	#$FFFE, d0			; ADC.w #$FFFE
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	move.w	#$B7AF, d0			; LDA.w #DATA_80B7AF
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$20, d0			; LDA.b #$20
	; STA.b $37
	move.b	d0, $37(a5)
	clr.b	$30(a5)			; STZ.b $30
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $35
	move.b	d0, $35(a5)
	jsr	CODE_C2BE94			; JSR.w CODE_C2BE94
	move.b	#$03, d0			; LDA.b #$03
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $32
	move.b	d0, $32(a5)
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $01
	move.b	d0, $01(a5)
	rts			; RTS
CODE_C2BA04:
	move.b	#$3C, d2			; LDY.b #$3C
	bra	CODE_C2BA0A
CODE_C2BA08:
	move.b	#$3C, d2			; LDY.b #$3C
CODE_C2BA0A:
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$30, d0			; AND.b #$30
	beq	CODE_C2BA12
	move.b	#$01, d2			; LDY.b #$01
CODE_C2BA12:
	; STY.b $32
	move.b	d2, $32(a5)
	move.b	#$40, d0			; LDA.b #$40
	; TSB.b $37
	or.b	d0, $37(a5)
	jsr	CODE_C2BF39			; JSR.w CODE_C2BF39
	move.b	#$0A, d0			; LDA.b #$0A
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$20, d0			; LDA.b #$20
	; STA.b $36
	move.b	d0, $36(a5)
	rts			; RTS
CODE_C2BA24:
	; REP.b #$20
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; CLC
	addi.w	#$0020, d0			; ADC.w #$0020
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$3C, d2			; LDY.b #$3C
	bra	CODE_C2BA0A
CODE_C2BA34:
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3			; JMP.w (DATA_C2BA39,x)
	add.w	d3, d3
	lea	DATA_C2BA39_68k, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C2BA4F:
	jsr	CODE_C10301			; JSL.l CODE_C10301
	btst	#6, $37(a5)			; BIT.b $37
	bne	CODE_C2BA96
	jsr	CODE_C30450			; JSL.l CODE_C30450
	beq	CODE_C2BA8E
	bcs	CODE_C2BA8E
	bpl	CODE_C2BA73
	move.b	#$03, d0			; LDA.b #$03
	jsr	CODE_C107BF			; JSL.l CODE_C107BF
	jsr	CODE_C10165			; JSL.l CODE_C10165
	move.b	#$80, d0			; LDA.b #$80
	; STA.b $34
	move.b	d0, $34(a5)
	move.b	#$06, d0			; LDA.b #$06
	bra	CODE_C2BAA8
CODE_C2BA73:
	move.b	#$0E, d0			; LDA.b #$0E
	; TRB.b $14
	move.b	d0, d5
	not.b	d5
	and.b	d5, $14(a5)
	; LDA.b $3C
	move.b	$3C(a5), d0
	bne	CODE_C2BA8E
	; LDA.b $2E
	move.b	$2E(a5), d0
	; CMP.b $3B
	cmp.b	$3B(a5), d0
	bhs	CODE_C2BA8E
	addq.b	#1, $3C(a5)			; INC.b $3C
	move.b	#$01, d0			; LDA.b #$01
	; TSB.b $34
	or.b	d0, $34(a5)
	; LDA.b $29
	move.b	$29(a5), d0
	bne	CODE_C2BA8E
	jsr	CODE_C2BDA4			; JSR.w CODE_C2BDA4
CODE_C2BA8E:
	jsr	CODE_C3054F			; JSL.l CODE_C3054F
	tst.b	$37(a5)			; BIT.b $37
	bmi	CODE_C2BA9A
CODE_C2BA96:
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
CODE_C2BA9A:
	; LDA.b $37
	move.b	$37(a5), d0
	btst	#5, d0			; BIT.b #$20
	bne	CODE_C2BAAA
	jsr	CODE_C100F0			; JSL.l CODE_C100F0
	bcc	CODE_C2BAAA
	move.b	#$06, d0			; LDA.b #$06
CODE_C2BAA8:
	; STA.b $01
	move.b	d0, $01(a5)
CODE_C2BAAA:
	rts			; RTS
CODE_C2BAAB:
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3			; JMP.w (DATA_C2BAB0,x)
	add.w	d3, d3
	lea	DATA_C2BAB0_68k, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C2BAB6:
	move.b	#$2C, d0			; LDA.b #$2C
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
	move.b	#$06, d0			; LDA.b #$06
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$3C, d0			; LDA.b #$3C
	; STA.b $32
	move.b	d0, $32(a5)
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#1, d0			; BIT.b #$02
	beq	CODE_C2BADE
	clr.b	$18(a5)			; STZ.b $18
	clr.b	$19(a5)			; STZ.b $19
	bra	CODE_C2BADE
CODE_C2BAD6:
	; LDA.w $00D2
	move.b	(W+$00D2).w, d0
	andi.b	#$01, d0			; AND.b #$01
	bne	CODE_C2BADE
	rts			; RTS
CODE_C2BADE:
	jsr	CODE_C22BDD			; JSL.l CODE_C22BDD
	jsr	CODE_C10301			; JSL.l CODE_C10301
	bra	CODE_C2BA96
CODE_C2BAE8:
	subq.b	#1, $32(a5)			; DEC.b $32
	beq	CODE_C2BAF2
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	bra	CODE_C2BADE
CODE_C2BAF2:
	move.b	#$09, d0			; LDA.b #$09
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$3C, d0			; LDA.b #$3C
	; STA.b $32
	move.b	d0, $32(a5)
	bra	CODE_C2BADE
CODE_C2BB02:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	; LDA.b $17
	move.b	$17(a5), d0
	bpl	CODE_C2BADE
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C2BAD6
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $01
	move.b	d0, $01(a5)
	rts			; RTS
CODE_C2BB13:
	; LDA.b $0B
	move.b	$0B(a5), d0
	bmi	CODE_C2BB1C
	jsr	CODE_C108DE			; JSL.l CODE_C108DE
	rts			; RTS
CODE_C2BB1C:
	btst	#6, $0B(a5)			; BIT.b $0B
	beq	CODE_C2BB3F
	; REP.b #$30
	; LDA.b $3D
	move.b	$3E(a5), d0
	lsl.w	#8, d0
	move.b	$3D(a5), d0
	andi.w	#$000F, d0			; AND.w #$000F
	lsl.w	#1, d0			; ASL
	move.w	d0, d1			; TAX
	; LDA.w DATA_80B7FA,x
	lea	DATA_80B7FA, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	eori.w	#$FFFF, d0			; EOR.w #$FFFF
	; STA.w $0000
	ror.w	#8, d0
	move.w	d0, (W+$0000).w
	ror.w	#8, d0
	; LDX.b $3E
	move.w	$3E(a5), d1
	ror.w	#8, d1
	; LDA.w $000E,x
	lea	(W).w, a0
	move.b	$0F(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	$0E(a0,d1.w), d0
	; AND.w $0000
	move.w	(W+$0000).w, d3
	ror.w	#8, d3
	and.w	d3, d0
	; STA.w $000E,x
	move.b	d0, $0E(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $0F(a0,d1.w)
	ror.w	#8, d0
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
CODE_C2BB3F:
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
	rts			; RTS
CODE_C2BB44:
	; REP.b #$20
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; STA.w $0000
	ror.w	#8, d0
	move.w	d0, (W+$0000).w
	ror.w	#8, d0
	; LDA.w $0C05
	move.b	(W+$0C06).w, d0
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	; STA.w $0004
	ror.w	#8, d0
	move.w	d0, (W+$0004).w
	ror.w	#8, d0
	clr.w	(W+$0002).w			; STZ.w $0002
	clr.w	(W+$0006).w			; STZ.w $0006
	; SEP.b #$20
	jsr	CODE_C30086			; JSL.l CODE_C30086
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$30, d0			; AND.b #$30
	lsr.b	#1, d0			; LSR
	lsr.b	#1, d0			; LSR
	lsr.b	#1, d0			; LSR
	move.b	d0, d1			; TAX
	; LDA.w DATA_80B7EA,x
	lea	DATA_80B7EA, a1
	move.b	(a1,d1.w), d0
	beq	CODE_C2BB6F
	; CMP.w $0000
	cmp.b	(W+$0000).w, d0
	blo	CODE_C2BB76
CODE_C2BB6F:
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	jmp	CODE_C2B927
CODE_C2BB76:
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$07, d0			; AND.b #$07
	lsl.b	#1, d0			; ASL
	move.b	d0, d1			; TAX
	move.w	d1, d3			; JMP.w (DATA_C2BF91,x)
	add.w	d3, d3
	lea	DATA_C2BF91_68k, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C2BB7F:
	; REP.b #$20
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; STA.w $0002
	ror.w	#8, d0
	move.w	d0, (W+$0002).w
	ror.w	#8, d0
	; LDA.w $0C08
	move.w	(W+$0C08).w, d0
	ror.w	#8, d0
	; STA.w $0006
	ror.w	#8, d0
	move.w	d0, (W+$0006).w
	ror.w	#8, d0
	clr.w	(W+$0000).w			; STZ.w $0000
	clr.w	(W+$0004).w			; STZ.w $0004
	; SEP.b #$20
	jsr	CODE_C30086			; JSL.l CODE_C30086
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$30, d0			; AND.b #$30
	lsr.b	#1, d0			; LSR
	lsr.b	#1, d0			; LSR
	lsr.b	#1, d0			; LSR
	move.b	d0, d1			; TAX
	; LDA.w DATA_80B7F2,x
	lea	DATA_80B7F2, a1
	move.b	(a1,d1.w), d0
	beq	CODE_C2BBAA
	; CMP.w $0000
	cmp.b	(W+$0000).w, d0
	blo	CODE_C2BBB1
CODE_C2BBAA:
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	jmp	CODE_C2B927
CODE_C2BBB1:
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$07, d0			; AND.b #$07
	lsl.b	#1, d0			; ASL
	move.b	d0, d1			; TAX
	move.w	d1, d3			; JMP.w (DATA_C2BF91,x)
	add.w	d3, d3
	lea	DATA_C2BF91_68k, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C2BBBA:
	move.b	#$6F, d0			; LDA.b #$6F
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
	move.b	#$10, d0			; LDA.b #$10
	; STA.b $32
	move.b	d0, $32(a5)
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
CODE_C2BBC8:
	subq.b	#1, $32(a5)			; DEC.b $32
	bne.s	CODE_C2BBCA_sk
	jmp	CODE_C2BBD0
CODE_C2BBCA_sk:
	jsr	CODE_C2BE2C			; JSR.w CODE_C2BE2C
	rts			; RTS
	even
DATA_C2BA39_68k:
	dc.l	CODE_C2BBBA
	dc.l	CODE_C2BBC8
	dc.l	CODE_C2BBEE
	dc.l	CODE_C2BC16
	dc.l	CODE_C2BC28
	dc.l	CODE_C2BC38
	dc.l	CODE_C2BC7F
	dc.l	CODE_C2BC8D
	dc.l	CODE_C2BD1B
	dc.l	CODE_C2BD37
	dc.l	CODE_C2BD41
	even
DATA_C2BAB0_68k:
	dc.l	CODE_C2BAB6
	dc.l	CODE_C2BAE8
	dc.l	CODE_C2BB02
	even
DATA_C2BF91_68k:
	dc.l	CODE_C2BA9A
	dc.l	CODE_C2BA4F
	dc.l	CODE_C2BA96
	dc.l	CODE_C2BA96
	dc.l	CODE_C2BA96
	dc.l	CODE_C2BA96
	dc.l	CODE_C2BA4F
	dc.l	CODE_C2BA96
