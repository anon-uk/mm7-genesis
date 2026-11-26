; ---------------------------------------------------------------------------
; unit601: Bank $C2 routines CODE_C2DD0E .. CODE_C2DEEF (shard c2b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit601.notes.md.
; ---------------------------------------------------------------------------

CODE_C2DD0E:
	; LDA.b $3B
	move.b	$3B(a5), d0
	beq	CODE_C2DD16
	subq.b	#1, $3B(a5)			; DEC.b $3B
	bra	CODE_C2DD38
CODE_C2DD16:
	addq.b	#1, $3A(a5)			; INC.b $3A
	; LDA.b $3A
	move.b	$3A(a5), d0
	lsr.b	#1, d0			; LSR
	lsr.b	#1, d0			; LSR
	lsr.b	#1, d0			; LSR
	andi.b	#$01, d0			; AND.b #$01
	move.b	d0, d1			; TAX
	; LDA.l DATA_C2DD7D,x
	lea	DATA_C2DD7D, a1
	move.b	(a1,d1.w), d0
	; STA.b $1C
	move.b	d0, $1C(a5)
	andi.b	#$D8, d0			; AND.b #$D8
	eori.b	#$D8, d0			; EOR.b #$D8
	; STA.b $3F
	move.b	d0, $3F(a5)
	; LDA.b $3A
	move.b	$3A(a5), d0
	andi.b	#$07, d0			; AND.b #$07
	bne	CODE_C2DD38
	; REP.b #$20
	; LDA.b $32
	move.w	$32(a5), d0
	ror.w	#8, d0
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
CODE_C2DD38:
	jsr	CODE_C2E00D			; JSR.w CODE_C2E00D
	jsr	CODE_C10301			; JSL.l CODE_C10301
	; SEP.b #$20
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#2, d0			; BIT.b #$04
	bne	CODE_C2DD5F
	; REP.b #$20
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; SEC
	; SBC.w $1DC5
	move.b	(W+$1DC6).w, d3
	lsl.w	#8, d3
	move.b	(W+$1DC5).w, d3
	sub.w	d3, d0
	cmpi.w	#$0040, d0			; CMP.w #$0040
	bpl	CODE_C2DD73
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; SEC
	; SBC.w $1DC8
	move.w	(W+$1DC8).w, d3
	ror.w	#8, d3
	sub.w	d3, d0
	cmpi.w	#$0080, d0			; CMP.w #$0080
	bpl	CODE_C2DD73
CODE_C2DD5F:
	; SEP.b #$20
	addq.b	#1, $02(a5)			; INC.b $02
	addq.b	#1, $02(a5)			; INC.b $02
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $3A
	move.b	d0, $3A(a5)
	move.b	#$B8, d0			; LDA.b #$B8
	; STA.b $1C
	move.b	d0, $1C(a5)
	; REP.b #$20
	clr.w	$18(a5)			; STZ.b $18
	clr.w	$1A(a5)			; STZ.b $1A
CODE_C2DD73:
	jsr	CODE_C2DE9F			; JSR.w CODE_C2DE9F
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jmp	CODE_C2E0A7
CODE_C2DD7F:
	jsr	CODE_C2E00D			; JSR.w CODE_C2E00D
	jsr	CODE_C10301			; JSL.l CODE_C10301
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#1, d0			; BIT.b #$02
	beq	CODE_C2DD94
	addq.b	#1, $02(a5)			; INC.b $02
	addq.b	#1, $02(a5)			; INC.b $02
	jsr	CODE_C02655			; JSL.l CODE_C02655
CODE_C2DD94:
	jsr	CODE_C2DE9F			; JSR.w CODE_C2DE9F
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jmp	CODE_C2E0A7
CODE_C2DD9E:
	subq.b	#1, $3A(a5)			; DEC.b $3A
	beq	CODE_C2DDA9
	; LDA.b $3A
	move.b	$3A(a5), d0
	andi.b	#$01, d0			; AND.b #$01
	bne	CODE_C2DDAD
	rts			; RTS
CODE_C2DDA9:
	addq.b	#1, $02(a5)			; INC.b $02
	addq.b	#1, $02(a5)			; INC.b $02
CODE_C2DDAD:
	jsr	CODE_C2DE9F			; JSR.w CODE_C2DE9F
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jmp	CODE_C2E0A7
CODE_C2DDB7:
	; REP.b #$20
	; LDA.b $18
	move.w	$18(a5), d0
	ror.w	#8, d0
	; CLC
	addi.w	#$0018, d0			; ADC.w #$0018
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	jsr	CODE_C2E00D			; JSR.w CODE_C2E00D
	jsr	CODE_C10301			; JSL.l CODE_C10301
	; SEP.b #$20
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#3, d0			; BIT.b #$08
	beq	CODE_C2DDDC
	addq.b	#1, $02(a5)			; INC.b $02
	addq.b	#1, $02(a5)			; INC.b $02
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $3A
	move.b	d0, $3A(a5)
	jsr	CODE_C02669			; JSL.l CODE_C02669
CODE_C2DDDC:
	jsr	CODE_C2DE9F			; JSR.w CODE_C2DE9F
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jmp	CODE_C2E0A7
CODE_C2DDE6:
	; REP.b #$20
	move.w	#$0020, d0			; LDA.w #$0020
	; STA.w $0008
	ror.w	#8, d0
	move.w	d0, (W+$0008).w
	ror.w	#8, d0
	move.w	#$00D0, d0			; LDA.w #$00D0
	; STA.w $000A
	ror.w	#8, d0
	move.w	d0, (W+$000A).w
	ror.w	#8, d0
	; LDA.w $1DC5
	move.b	(W+$1DC6).w, d0
	lsl.w	#8, d0
	move.b	(W+$1DC5).w, d0
	; CLC
	; ADC.w $0008
	move.w	(W+$0008).w, d3
	ror.w	#8, d3
	add.w	d3, d0
	; CLC
	addi.w	#$0008, d0			; ADC.w #$0008
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; LDA.w $1DC8
	move.w	(W+$1DC8).w, d0
	ror.w	#8, d0
	; CLC
	; ADC.w $000A
	move.w	(W+$000A).w, d3
	ror.w	#8, d3
	add.w	d3, d0
	; CLC
	addi.w	#$0010, d0			; ADC.w #$0010
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	jsr	CODE_C10165			; JSL.l CODE_C10165
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; CLC
	addi.w	#$0010, d0			; ADC.w #$0010
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	jsr	CODE_C10165			; JSL.l CODE_C10165
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; CLC
	addi.w	#$0010, d0			; ADC.w #$0010
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	jsr	CODE_C10165			; JSL.l CODE_C10165
	move.w	#$002D, d0			; LDA.w #$002D
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
	move.w	#$0006, d0			; LDA.w #$0006
	jsr	CODE_C02D96			; JSL.l CODE_C02D96
CODE_C2DE38:
	; SEP.b #$20
	clr.b	$0E(a5)			; STZ.b $0E
	move.b	#$05, d0			; LDA.b #$05
	jsr	CODE_C107BF			; JSL.l CODE_C107BF
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$FF, d0			; LDA.b #$FF
	; STA.b $3F
	move.b	d0, $3F(a5)
	rts			; RTS
CODE_C2DE4B:
	; REP.b #$20
	move.w	#$00F0, d0			; LDA.w #$00F0
	; STA.w $0008
	ror.w	#8, d0
	move.w	d0, (W+$0008).w
	ror.w	#8, d0
	move.w	#$0090, d0			; LDA.w #$0090
	; STA.w $000A
	ror.w	#8, d0
	move.w	d0, (W+$000A).w
	ror.w	#8, d0
	; LDA.w $1DC5
	move.b	(W+$1DC6).w, d0
	lsl.w	#8, d0
	move.b	(W+$1DC5).w, d0
	; CLC
	; ADC.w $0008
	move.w	(W+$0008).w, d3
	ror.w	#8, d3
	add.w	d3, d0
	; CLC
	addi.w	#$0008, d0			; ADC.w #$0008
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; LDA.w $1DC8
	move.w	(W+$1DC8).w, d0
	ror.w	#8, d0
	; CLC
	; ADC.w $000A
	move.w	(W+$000A).w, d3
	ror.w	#8, d3
	add.w	d3, d0
	; CLC
	addi.w	#$0010, d0			; ADC.w #$0010
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	jsr	CODE_C10165			; JSL.l CODE_C10165
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; CLC
	addi.w	#$0010, d0			; ADC.w #$0010
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	jsr	CODE_C10165			; JSL.l CODE_C10165
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; CLC
	addi.w	#$0010, d0			; ADC.w #$0010
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	jsr	CODE_C10165			; JSL.l CODE_C10165
	move.w	#$002D, d0			; LDA.w #$002D
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
	move.w	#$0005, d0			; LDA.w #$0005
	jsr	CODE_C02D96			; JSL.l CODE_C02D96
	bra	CODE_C2DE38
CODE_C2DE9F:
	move	sr, -(sp)			; PHP
	; SEP.b #$20
	addq.b	#1, $3E(a5)			; INC.b $3E
	; LDA.b $3E
	move.b	$3E(a5), d0
	andi.b	#$07, d0			; AND.b #$07
	bne	CODE_C2DEB9
	; REP.b #$20
	move.w	#$003F, d0			; LDA.w #$003F
	; STA.w $000C
	ror.w	#8, d0
	move.w	d0, (W+$000C).w
	ror.w	#8, d0
	; STA.w $000E
	ror.w	#8, d0
	move.w	d0, (W+$000E).w
	ror.w	#8, d0
	jsr	CODE_C10111			; JSL.l CODE_C10111
CODE_C2DEB9:
	move	(sp)+, ccr			; PLP
	rts			; RTS
CODE_C2DEBB:
	jsr	CODE_C2E00D			; JSR.w CODE_C2E00D
CODE_C2DEBE:
	; SEP.b #$20
	; LDA.w $00D2
	move.b	(W+$00D2).w, d0
	btst	#0, d0			; BIT.b #$01
	beq	CODE_C2DED2
	jsr	CODE_C3054F			; JSL.l CODE_C3054F
	bcc	CODE_C2DED2
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $01
	move.b	d0, $01(a5)
	rts			; RTS
CODE_C2DED2:
	jmp	CODE_C2E0A7
CODE_C2DED5:
	jsr	CODE_C2E00D			; JSR.w CODE_C2E00D
	subq.b	#1, $3E(a5)			; DEC.b $3E
	bne	CODE_C2DEED
	addq.b	#1, $02(a5)			; INC.b $02
	addq.b	#1, $02(a5)			; INC.b $02
	; REP.b #$20
	; LDA.b $36
	move.w	$36(a5), d0
	ror.w	#8, d0
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	; LDA.b $32
	move.w	$32(a5), d0
	ror.w	#8, d0
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	jsr	CODE_C2DFF8			; JSR.w CODE_C2DFF8
CODE_C2DEED:
	bra	CODE_C2DEBE
CODE_C2DEEF:
	; REP.b #$30
	; LDA.b $32
	move.w	$32(a5), d0
	ror.w	#8, d0
	move.w	d0, d1			; TAX
	; LDA.w $003F,x
	lea	(W).w, a0
	move.b	$40(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	$3F(a0,d1.w), d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	cmpi.w	#$00FF, d0			; CMP.w #$00FF
	beq.s	CODE_C2DEFD_sk
	jmp	CODE_C2DF08
CODE_C2DEFD_sk:
	; SEP.b #$20
	clr.b	$0E(a5)			; STZ.b $0E
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $01
	move.b	d0, $01(a5)
	rts			; RTS
