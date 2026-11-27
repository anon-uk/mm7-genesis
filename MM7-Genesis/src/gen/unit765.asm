; ---------------------------------------------------------------------------
; unit765: Bank $C3 routines CODE_C3AAAD .. CODE_C3AC88 (shard c3b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit765.notes.md.
; ---------------------------------------------------------------------------

CODE_C3AAAD:
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$01, d0			; AND.b #$01
	move.b	d0, d1			; TAX
	; LDA.w DATA_80CDB1,x
	lea	DATA_80CDB1, a1
	move.b	(a1,d1.w), d0
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$3C, d0			; LDA.b #$3C
	; STA.b $03
	move.b	d0, $03(a5)
	jmp	CODE_C3AA66
CODE_C3AAC3:
	; LDA.w $00D2
	move.b	(W+$00D2).w, d0
	andi.b	#$01, d0			; AND.b #$01
	beq.s	CODE_C3AAC8_sk
	jmp	CODE_C3AA66
CODE_C3AAC8_sk:
	rts			; RTS
CODE_C3AACB:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	subq.b	#1, $03(a5)			; DEC.b $03
	beq.s	CODE_C3AAD1_sk
	jmp	CODE_C3AA66
CODE_C3AAD1_sk:
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$01, d0			; AND.b #$01
	move.b	d0, d1			; TAX
	; LDA.w DATA_80CDB3,x
	lea	DATA_80CDB3, a1
	move.b	(a1,d1.w), d0
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	jmp	CODE_C3AA66
CODE_C3AAE5:
	; LDA.b $17
	move.b	$17(a5), d0
	bmi	CODE_C3AAC3
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jmp	CODE_C3AA66
CODE_C3AB01:
	; REP.b #$30
	move.w	#$FD00, d2			; LDY.w #$FD00
	; LDA.w $0C05
	move.b	(W+$0C06).w, d0
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	; CMP.b $05
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	cmp.w	d3, d0
	bhs	CODE_C3AB10
	move.w	#$0300, d2			; LDY.w #$0300
CODE_C3AB10:
	; STY.b $18
	ror.w	#8, d2
	move.w	d2, $18(a5)
	ror.w	#8, d2
	move.w	#$0000, d0			; LDA.w #$0000
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	; SEP.b #$20
	; LDX.b $1D
	move.b	$1E(a5), d1
	lsl.w	#8, d1
	move.b	$1D(a5), d1
	; LDA.w $0033,x
	lea	(W).w, a0
	move.b	$33(a0,d1.w), d0
	andi.b	#$3F, d0			; AND.b #$3F
	; STA.b $14
	move.b	d0, $14(a5)
	; LDA.w $0014,x
	move.b	$14(a0,d1.w), d0
	andi.b	#$C0, d0			; AND.b #$C0
	; ORA.b $14
	or.b	$14(a5), d0
	; STA.b $14
	move.b	d0, $14(a5)
	; SEP.b #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $1C
	move.b	d0, $1C(a5)
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $03
	move.b	d0, $03(a5)
CODE_C3AB39:
	; LDA.w $00D2
	move.b	(W+$00D2).w, d0
	andi.b	#$01, d0			; AND.b #$01
	beq	CODE_C3AB4E
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	jsr	CODE_C100F0			; JSL.l CODE_C100F0
	bcc	CODE_C3AB4E
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $01
	move.b	d0, $01(a5)
CODE_C3AB4E:
	rts			; RTS
CODE_C3AB4F:
	jsr	CODE_C22BDD			; JSL.l CODE_C22BDD
	; REP.b #$20
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; CLC
	addi.w	#$0002, d0			; ADC.w #$0002
	; STA.w $0002
	ror.w	#8, d0
	move.w	d0, (W+$0002).w
	ror.w	#8, d0
	move.w	#$FFF9, d0			; LDA.w #$FFF9
	btst	#6, $14(a5)			; BIT.b $13
	beq	CODE_C3AB68
	move.w	#$0007, d0			; LDA.w #$0007
CODE_C3AB68:
	; CLC
	; ADC.b $05
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	add.w	d3, d0
	; STA.w $0000
	ror.w	#8, d0
	move.w	d0, (W+$0000).w
	ror.w	#8, d0
	; SEP.b #$20
	jsr	CODE_C106C4			; JSL.l CODE_C106C4
	andi.b	#$FF, d0			; AND.b #$FF
	bne	CODE_C3AB7A
	bra	CODE_C3AB39
CODE_C3AB7A:
	subq.b	#1, $03(a5)			; DEC.b $03
	beq	CODE_C3AB8A
	; REP.b #$20
	move.w	#$02C0, d0			; LDA.w #$02C0
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	; SEP.b #$20
	bra	CODE_C3AB39
CODE_C3AB8A:
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $01
	move.b	d0, $01(a5)
	; REP.b #$20
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; CLC
	addi.w	#$FFF8, d0			; ADC.w #$FFF8
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	move.w	#$FFF6, d0			; LDA.w #$FFF6
	btst	#6, $14(a5)			; BIT.b $13
	beq	CODE_C3ABA2
	move.w	#$000A, d0			; LDA.w #$000A
CODE_C3ABA2:
	; CLC
	; ADC.b $05
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	add.w	d3, d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	jsr	CODE_C10165			; JSL.l CODE_C10165
	rts			; RTS
CODE_C3ABB1:
	; REP.b #$20
	; DEC.b $1A
	move.w	$1A(a5), d3
	ror.w	#8, d3
	subq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, $1A(a5)
	ror.w	#8, d3
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.w	#$0001, d0			; AND.w #$0001
	; CLC
	; ADC.b $1A
	move.w	$1A(a5), d3
	ror.w	#8, d3
	add.w	d3, d0
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.w	#$0001, d0			; AND.w #$0001
	; CLC
	; ADC.b $18
	move.w	$18(a5), d3
	ror.w	#8, d3
	add.w	d3, d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; SEP.b #$20
	subq.b	#1, $03(a5)			; DEC.b $03
	bne	CODE_C3ABED
	; REP.b #$20
	; LDA.b $1A
	move.w	$1A(a5), d0
	ror.w	#8, d0
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	; LDA.b $18
	move.w	$18(a5), d0
	ror.w	#8, d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; SEP.b #$20
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$02, d0			; AND.b #$02
	bne	CODE_C3ABFC
	move.b	#$20, d0			; LDA.b #$20
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
CODE_C3ABED:
	; LDA.w $00D2
	move.b	(W+$00D2).w, d0
	andi.b	#$01, d0			; AND.b #$01
	beq	CODE_C3ABF7
	jmp	CODE_C3AA85
CODE_C3ABF7:
	rts			; RTS
CODE_C3ABF8:
	subq.b	#1, $03(a5)			; DEC.b $03
	bne	CODE_C3AC0C
CODE_C3ABFC:
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$07, d0			; AND.b #$07
	cmpi.b	#$06, d0			; CMP.b #$06
	blo	CODE_C3AC04
CODE_C3AC04:
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$20, d0			; LDA.b #$20
	; STA.b $03
	move.b	d0, $03(a5)
CODE_C3AC0C:
	jmp	CODE_C3AA85
CODE_C3AC0F:
	; REP.b #$10
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$07, d0			; AND.b #$07
	cmpi.b	#$06, d0			; CMP.b #$06
	blo	CODE_C3AC29
	; LDX.b $1D
	move.b	$1E(a5), d1
	lsl.w	#8, d1
	move.b	$1D(a5), d1
	; LDA.w $0001,x
	lea	(W).w, a0
	move.b	$01(a0,d1.w), d0
	cmpi.b	#$02, d0			; CMP.b #$02
	bne	CODE_C3AC40
	; LDA.w $0002,x
	move.b	$02(a0,d1.w), d0
	cmpi.b	#$08, d0			; CMP.b #$08
	bne	CODE_C3AC40
CODE_C3AC29:
	move.b	#$5C, d0			; LDA.b #$5C
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
	move.b	#$14, d0			; LDA.b #$14
	; STA.b $02
	move.b	d0, $02(a5)
CODE_C3AC33:
	; SEP.b #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	subq.b	#1, $03(a5)			; DEC.b $03
	bne	CODE_C3AC40
	jmp	CODE_C3AD69
CODE_C3AC40:
	; SEP.b #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	jmp	CODE_C3AA85
CODE_C3AC45:
	subq.b	#1, $03(a5)			; DEC.b $03
	bne	CODE_C3AC51
CODE_C3AC49:
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$20, d0			; LDA.b #$20
	; STA.b $03
	move.b	d0, $03(a5)
CODE_C3AC51:
	rts			; RTS
CODE_C3AC52:
	; REP.b #$10
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$07, d0			; AND.b #$07
	cmpi.b	#$06, d0			; CMP.b #$06
	blo	CODE_C3AC6C
	; LDX.b $1D
	move.b	$1E(a5), d1
	lsl.w	#8, d1
	move.b	$1D(a5), d1
	; LDA.w $0001,x
	lea	(W).w, a0
	move.b	$01(a0,d1.w), d0
	cmpi.b	#$02, d0			; CMP.b #$02
	bne	CODE_C3AC77
	; LDA.w $0002,x
	move.b	$02(a0,d1.w), d0
	cmpi.b	#$08, d0			; CMP.b #$08
	bne	CODE_C3AC77
CODE_C3AC6C:
	move.b	#$16, d0			; LDA.b #$16
	; STA.b $02
	move.b	d0, $02(a5)
CODE_C3AC70:
	subq.b	#1, $03(a5)			; DEC.b $03
	bne	CODE_C3AC77
	jmp	CODE_C3AD69
CODE_C3AC77:
	; SEP.b #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	jmp	CODE_C3AA85
CODE_C3AC7C:
	subq.b	#1, $03(a5)			; DEC.b $03
	beq	CODE_C3AC83
	bra	CODE_C3AB39
CODE_C3AC83:
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $01
	move.b	d0, $01(a5)
	rts			; RTS
CODE_C3AC88:
	; REP.b #$10
	; LDX.b $1D
	move.b	$1E(a5), d1
	lsl.w	#8, d1
	move.b	$1D(a5), d1
	; LDA.w $0014,x
	lea	(W).w, a0
	move.b	$14(a0,d1.w), d0
	andi.b	#$CF, d0			; AND.b #$CF
	; STA.w $0000
	move.b	d0, (W+$0000).w
	; LDA.b $14
	move.b	$14(a5), d0
	andi.b	#$30, d0			; AND.b #$30
	; ORA.w $0000
	or.b	(W+$0000).w, d0
	; STA.b $14
	move.b	d0, $14(a5)
	; LDA.w $0001,x
	move.b	$01(a0,d1.w), d0
	cmpi.b	#$04, d0			; CMP.b #$04
	blo.s	CODE_C3ACA2_sk
	jmp	CODE_C3ACC9
CODE_C3ACA2_sk:
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$01, d0			; AND.b #$01
	beq.s	CODE_C3ACA8_sk
	jmp	CODE_C3ACB9
CODE_C3ACA8_sk:
	; LDA.w $003C,x
	move.b	$3C(a0,d1.w), d0
	beq.s	CODE_C3ACAD_sk
	jmp	CODE_C3ACDD
CODE_C3ACAD_sk:
	; LDA.w $0034,x
	move.b	$34(a0,d1.w), d0
	andi.b	#$01, d0			; AND.b #$01
	bne.s	CODE_C3ACB4_sk
	jmp	CODE_C3ACC3
CODE_C3ACB4_sk:
	jmp	CODE_C3AD3E
