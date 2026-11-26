; ---------------------------------------------------------------------------
; unit603: Bank $C2 routines CODE_C2E0E9 .. CODE_C2E712 (shard c2b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit603.notes.md.
; ---------------------------------------------------------------------------

CODE_C2E0E9:
	; LDA.b $36
	move.b	$36(a5), d0
	bpl	CODE_C2E101
	; LDA.b $33
	move.b	$33(a5), d0
	; STA.b $2E
	move.b	d0, $2E(a5)
	move.b	#$E4, d0			; LDA.b #DATA_80B9E4
	; STA.b $23
	move.b	d0, $23(a5)
	move.b	#$B9, d0			; LDA.b #DATA_80B9E4>>8
	; STA.b $24
	move.b	d0, $24(a5)
	jsr	CODE_C30450			; JSL.l CODE_C30450
	beq	CODE_C2E101
	bra	CODE_C2E13F
CODE_C2E101:
	; SEP.b #$20
	move.b	#$20, d0			; LDA.b #$20
	; STA.b $2E
	move.b	d0, $2E(a5)
	clr.b	$30(a5)			; STZ.b $30
	; LDA.w $00D2
	move.b	(W+$00D2).w, d0
	btst	#0, d0			; BIT.b #$01
	bne	CODE_C2E119
	move.b	#$02, d0			; LDA.b #$02
	jsr	CODE_C2E16B			; JSR.w CODE_C2E16B
	jsr	CODE_C30450			; JSL.l CODE_C30450
CODE_C2E119:
	move.b	#$01, d0			; LDA.b #$01
	jsr	CODE_C2E16B			; JSR.w CODE_C2E16B
	jsr	CODE_C30450			; JSL.l CODE_C30450
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C2E16B			; JSR.w CODE_C2E16B
	bmi	CODE_C2E12D
	jsr	CODE_C30450			; JSL.l CODE_C30450
CODE_C2E12D:
	; SEP.b #$20
	move.b	#$00, d0			; LDA.b #$00
	rts			; RTS
CODE_C2E132:
	; SEP.b #$20
	move	sr, -(sp)			; PHP
	; LDA.b $2E
	move.b	$2E(a5), d0
	; STA.b $32
	move.b	d0, $32(a5)
	move.b	#$FF, d0			; LDA.b #$FF
	; STA.b $38
	move.b	d0, $38(a5)
	move	(sp)+, ccr			; PLP
	rts			; RTS
CODE_C2E13F:
	; SEP.b #$20
	move	sr, -(sp)			; PHP
	; LDA.b $2E
	move.b	$2E(a5), d0
	; STA.b $33
	move.b	d0, $33(a5)
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $38
	move.b	d0, $38(a5)
	move	(sp)+, ccr			; PLP
	rts			; RTS
CODE_C2E14C:
	move	sr, -(sp)			; PHP
	; SEP.b #$30
	move.b	#$20, d0			; LDA.b #$20
	; STA.b $2E
	move.b	d0, $2E(a5)
	move.b	#$01, d0			; LDA.b #$01
	jsr	CODE_C2E16B			; JSR.w CODE_C2E16B
	jsr	CODE_C3054F			; JSL.l CODE_C3054F
	bne	CODE_C2E169
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C2E16B			; JSR.w CODE_C2E16B
	bmi	CODE_C2E169
	jsr	CODE_C3054F			; JSL.l CODE_C3054F
CODE_C2E169:
	move	(sp)+, ccr			; PLP
	rts			; RTS
CODE_C2E16B:
	move	sr, -(sp)			; PHP
	; REP.b #$30
	andi.w	#$00FF, d0			; AND.w #$00FF
	; STA.w $0002
	ror.w	#8, d0
	move.w	d0, (W+$0002).w
	ror.w	#8, d0
	lsl.w	#1, d0			; ASL
	move.w	d0, d1			; TAX
	; LDA.l DATA_C2E1B4,x
	lea	DATA_C2E1B4, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.w $0018
	ror.w	#8, d0
	move.w	d0, (W+$0018).w
	ror.w	#8, d0
	; LDA.b $13
	move.b	$14(a5), d0
	lsl.w	#8, d0
	move.b	$13(a5), d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	lsl.w	#1, d0			; ASL
	lsl.w	#1, d0			; ASL
	; CLC
	; ADC.w $0002
	move.w	(W+$0002).w, d3
	ror.w	#8, d3
	add.w	d3, d0
	move.w	d0, d1			; TAX
	; LDA.l DATA_C2E1C8,x
	lea	DATA_C2E1C8, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	; STA.w $0004
	ror.w	#8, d0
	move.w	d0, (W+$0004).w
	ror.w	#8, d0
	cmpi.w	#$00FF, d0			; CMP.w #$00FF
	beq	CODE_C2E1B1
	andi.w	#$007F, d0			; AND.w #$007F
	; STA.w $0002
	ror.w	#8, d0
	move.w	d0, (W+$0002).w
	ror.w	#8, d0
	lsl.w	#1, d0			; ASL
	lsl.w	#1, d0			; ASL
	lsl.w	#1, d0			; ASL
	; CLC
	; ADC.w $0002
	move.w	(W+$0002).w, d3
	ror.w	#8, d3
	add.w	d3, d0
	; CLC
	; ADC.w $0018
	move.w	(W+$0018).w, d3
	ror.w	#8, d3
	add.w	d3, d0
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	; LDA.w $0004
	move.w	(W+$0004).w, d0
	ror.w	#8, d0
	move	(sp)+, ccr			; PLP
	andi	#$EE, ccr			; CLC
	rts			; RTS
CODE_C2E1B1:
	move	(sp)+, ccr			; PLP
	ori	#$11, ccr			; SEC
	rts			; RTS
CODE_C2E1BC:
	addq.b	#1, $01(a5)			; INC.b $01
	addq.b	#1, $01(a5)			; INC.b $01
	clr.b	$02(a5)			; STZ.b $02
	rts			; RTS
CODE_C2E1C3:
	jsr	CODE_C108DE			; JSL.l CODE_C108DE
	rts			; RTS
CODE_C2E220:
	rts			; RTS
CODE_C2E387:
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$16, d0			; LDA.b #$16
	; STA.b $02
	move.b	d0, $02(a5)
	jsr	CODE_C2EB23			; JSR.w CODE_C2EB23
	move.b	#$19, d0			; LDA.b #$19
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
	jmp	CODE_C2E3E8
CODE_C2E60A:
	move.b	#$10, d0			; LDA.b #$10
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$0C, d0			; LDA.b #$0C
	; STA.b $34
	move.b	d0, $34(a5)
	rts			; RTS
CODE_C2E613:
	jsr	CODE_C2ED0E			; JSR.w CODE_C2ED0E
	bne	CODE_C2E622
	clr.b	(W+$00BD).w			; STZ.w $00BD
	clr.b	(W+$0BE8).w			; STZ.w $0BE8
	move.b	#$12, d0			; LDA.b #$12
	; STA.b $03
	move.b	d0, $03(a5)
CODE_C2E622:
	rts			; RTS
CODE_C2E623:
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $33
	move.b	d0, $33(a5)
	jmp	CODE_C2EB9D
CODE_C2E62A:
	; LDX.b $03
	move.b	$03(a5), d1
	move.w	d1, d3			; JMP.w (DATA_C2E62F,x)
	add.w	d3, d3
	lea	DATA_C2E62F_68k, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C2E63B:
	move.b	#$00, d0			; LDA.b #$00
	; STA.b $1A
	move.b	d0, $1A(a5)
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $1B
	move.b	d0, $1B(a5)
	move.b	#$14, d0			; LDA.b #$14
	; STA.b $34
	move.b	d0, $34(a5)
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $03
	move.b	d0, $03(a5)
	rts			; RTS
CODE_C2E64C:
	jsr	CODE_C30163			; JSL.l CODE_C30163
	jsr	CODE_C10270			; JSL.l CODE_C10270
	subq.b	#1, $34(a5)			; DEC.b $34
	bne	CODE_C2E67E
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.b	#$03, d0			; AND.b #$03
	move.b	d0, d1			; TAX
	; LDA.w DATA_80BA09,x
	lea	DATA_80BA09, a1
	move.b	(a1,d1.w), d0
	; STA.b $34
	move.b	d0, $34(a5)
	btst	#6, $14(a5)			; BIT.b $14
	move	sr, d7
	clr.b	$1C(a5)			; STZ.b $1C
	; REP.b #$20
	clr.w	$18(a5)			; STZ.b $18
	clr.w	$1A(a5)			; STZ.b $1A
	move.w	#$0020, d0			; LDA.w #$0020
	move	d7, ccr		; restore saved flags
	bne	CODE_C2E676
	move.w	#$FFE0, d0			; LDA.w #$FFE0
CODE_C2E676:
	; STA.b $1D
	move.b	d0, $1D(a5)
	ror.w	#8, d0
	move.b	d0, $1E(a5)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $03
	move.b	d0, $03(a5)
CODE_C2E67E:
	rts			; RTS
CODE_C2E67F:
	jsr	CODE_C1028F			; JSL.l CODE_C1028F
	; REP.b #$20
	; LDA.b $18
	move.w	$18(a5), d0
	ror.w	#8, d0
	bpl	CODE_C2E68D
	eori.w	#$FFFF, d0			; EOR.w #$FFFF
	addq.w	#1, d0			; INC
CODE_C2E68D:
	cmpi.w	#$0200, d0			; CMP.w #$0200
	blo	CODE_C2E69E
	move.w	#$0200, d0			; LDA.w #$0200
	; LDX.b $19
	move.b	$19(a5), d1
	bpl	CODE_C2E69C
	move.w	#$FE00, d0			; LDA.w #$FE00
CODE_C2E69C:
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
CODE_C2E69E:
	; SEP.b #$20
	move.b	#$3B, d0			; LDA.b #$3B
	; STA.b $28
	move.b	d0, $28(a5)
	move.b	#$E0, d0			; LDA.b #$E0
	jsr	CODE_C106AD			; JSL.l CODE_C106AD
	cmpi.b	#$00, d0			; CMP.b #$00
	beq	CODE_C2E6D4
	btst	#6, $14(a5)			; BIT.b $14
	; REP.b #$20
	beq	CODE_C2E6BD
	; LDA.w $0C05
	move.b	(W+$0C06).w, d0
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	; CMP.b $05
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	cmp.w	d3, d0
	bhs	CODE_C2E6CE
	bra	CODE_C2E6C4
CODE_C2E6BD:
	; LDA.w $0C05
	move.b	(W+$0C06).w, d0
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	; CMP.b $05
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	cmp.w	d3, d0
	blo	CODE_C2E6CE
CODE_C2E6C4:
	; SEP.b #$20
	move.b	#$50, d1			; LDX.b #$50
	jsr	CODE_C301B4			; JSL.l CODE_C301B4
	bcc	CODE_C2E6D4
CODE_C2E6CE:
	; SEP.b #$20
	subq.b	#1, $34(a5)			; DEC.b $34
	bne	CODE_C2E6E8
CODE_C2E6D4:
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $03
	move.b	d0, $03(a5)
	btst	#6, $14(a5)			; BIT.b $14
	move	sr, d7
	; REP.b #$20
	move.w	#$FFE0, d0			; LDA.w #$FFE0
	move	d7, ccr		; restore saved flags
	bne	CODE_C2E6E4
	move.w	#$0020, d0			; LDA.w #$0020
CODE_C2E6E4:
	; STA.b $1D
	move.b	d0, $1D(a5)
	ror.w	#8, d0
	move.b	d0, $1E(a5)
	ror.w	#8, d0
	; SEP.b #$20
CODE_C2E6E8:
	rts			; RTS
CODE_C2E6E9:
	jsr	CODE_C1028F			; JSL.l CODE_C1028F
	; REP.b #$20
	; LDA.b $18
	move.w	$18(a5), d0
	ror.w	#8, d0
	; SEP.b #$20
	bne	CODE_C2E712
	move.b	#$08, d1			; LDX.b #$08
	; LDA.b $34
	move.b	$34(a5), d0
	beq	CODE_C2E703
	; LDA.b $14
	move.b	$14(a5), d0
	eori.b	#$40, d0			; EOR.b #$40
	; STA.b $14
	move.b	d0, $14(a5)
	move.b	#$04, d1			; LDX.b #$04
CODE_C2E703:
	; STX.b $03
	move.b	d1, $03(a5)
	cmpi.b	#$08, d1			; CPX.b #$08
	bne	CODE_C2E712
	; REP.b #$20
	move.w	#$FF00, d0			; LDA.w #$FF00
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	; SEP.b #$20
CODE_C2E712:
	rts			; RTS
	even
DATA_C2E62F_68k:
	dc.l	CODE_C2E63B
	dc.l	CODE_C2E64C
	dc.l	CODE_C2E67F
	dc.l	CODE_C2E6E9
	dc.l	CODE_C2E713
	dc.l	CODE_C2E72A
