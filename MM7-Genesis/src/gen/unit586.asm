; ---------------------------------------------------------------------------
; unit586: Bank $C2 routines CODE_C2AB17 .. CODE_C2AE98 (shard c2b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit586.notes.md.
; ---------------------------------------------------------------------------

CODE_C2AB17:
	jsr	CODE_C3024A			; JSL.l CODE_C3024A
	; REP.b #$20
	move.w	#$B564, d0			; LDA.w #DATA_80B564
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	; SEP.b #$20
	; LDA.b $14
	move.b	$14(a5), d0
	; STA.b $32
	move.b	d0, $32(a5)
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $0F
	move.b	d0, $0F(a5)
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $2E
	move.b	d0, $2E(a5)
	move.b	#$0A, d0			; LDA.b #$0A
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	clr.b	$39(a5)			; STZ.b $39
CODE_C2AB38:
	move.b	#$78, d0			; LDA.b #$78
	; STA.b $33
	move.b	d0, $33(a5)
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	rts			; RTS
CODE_C2AB41:
	; LDX.w $0C00
	move.b	(W+$0C00).w, d1
	jsr	CODE_C10A4A			; JSL.l CODE_C10A4A
	subq.b	#1, $33(a5)			; DEC.b $33
	beq	CODE_C2AB4D
	rts			; RTS
CODE_C2AB4D:
	move.b	#$02, d0			; LDA.b #$02
	jsr	CODE_C2AB54			; JSR.w CODE_C2AB54
	bra	CODE_C2AB38
CODE_C2AB54:
	move.b	d0, -(sp)			; PHA
	jsr	CODE_C1005F			; JSL.l CODE_C1005F
	move.b	d1, d0			; TXA
	lsr.b	#1, d0			; LSR
	; STA.b $37
	move.b	d0, $37(a5)
	move.b	(sp)+, d0			; PLA
	; STA.w $0000
	move.b	d0, (W+$0000).w
	move.b	d0, d1			; TAX
	; LDA.w DATA_80B5C6,x
	lea	DATA_80B5C6, a1
	move.b	(a1,d1.w), d0
	; STA.w $0004
	move.b	d0, (W+$0004).w
	; LDA.w DATA_80B5C9,x
	lea	DATA_80B5C9, a1
	move.b	(a1,d1.w), d0
	; STA.w $0006
	move.b	d0, (W+$0006).w
	clr.b	(W+$0002).w			; STZ.w $0002
	; LDA.w DATA_80B5CC,x
	lea	DATA_80B5CC, a1
	move.b	(a1,d1.w), d0
	; STA.w $0008
	move.b	d0, (W+$0008).w
	; REP.b #$10
CODE_C2AB79:
	; LDA.b $37
	move.b	$37(a5), d0
	; CMP.w $0008
	cmp.b	(W+$0008).w, d0
	bhs	CODE_C2ABC0
	jsr	CODE_C10889			; JSL.l CODE_C10889
	bne	CODE_C2ABC0
	lea	(W).w, a0
	clr.b	$01(a0,d1.w)			; STZ.w $0001,x
	addq.b	#1, $00(a0,d1.w)			; INC.w $0000,x
	addq.b	#1, $37(a5)			; INC.b $37
	; LDA.b $0A
	move.b	$0A(a5), d0
	; STA.w $000A,x
	move.b	d0, $0A(a0,d1.w)
	; LDA.w $0006
	move.b	(W+$0006).w, d0
	; STA.w $000B,x
	move.b	d0, $0B(a0,d1.w)
	; REP.b #$20
	; CLC
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	addi.w	#$0000, d0			; ADC.w #$0000
	; STA.w $0005,x
	move.b	d0, $05(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	addi.w	#$FFFE, d0			; ADC.w #$FFFE
	; STA.w $0008,x
	move.b	d0, $08(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	move.w	a5, d0			; TDC
	subi.w	#$8000, d0
	; STA.w $003A,x
	move.b	d0, $3A(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $3B(a0,d1.w)
	ror.w	#8, d0
	; SEP.b #$20
	addq.b	#1, (W+$0006).w			; INC.w $0006
	addq.b	#1, (W+$0002).w			; INC.w $0002
	; LDA.w $0002
	move.b	(W+$0002).w, d0
	; CMP.w $0004
	cmp.b	(W+$0004).w, d0
	blo	CODE_C2AB79
CODE_C2ABC0:
	; SEP.b #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
CODE_C2ABC3:
	; REP.b #$10
	jsr	CODE_C1083B			; JSL.l CODE_C1083B
	bne	CODE_C2AC01
	move.b	#$06, d0			; LDA.b #$06
	; STA.w $000A,x
	lea	(W).w, a0
	move.b	d0, $0A(a0,d1.w)
	move.w	d1, -(sp)			; PHX
	; SEP.b #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.b	#$0F, d0			; AND.b #$0F
	move.b	d0, d1			; TAX
	; LDA.w DATA_80B5B6,x
	lea	DATA_80B5B6, a1
	move.b	(a1,d1.w), d0
	; CLC
	addi.b	#$1B, d0			; ADC.b #$1B
	; REP.b #$10
	move.w	(sp)+, d1			; PLX
	; STA.w $000B,x
	lea	(W).w, a0
	move.b	d0, $0B(a0,d1.w)
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.b	#$87, d0			; AND.b #$87
	; STA.w $001C,x
	lea	(W).w, a0
	move.b	d0, $1C(a0,d1.w)
	addq.b	#1, $00(a0,d1.w)			; INC.w $0000,x
	clr.b	$01(a0,d1.w)			; STZ.w $0001,x
	; REP.b #$20
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; STA.w $0005,x
	move.b	d0, $05(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; STA.w $0008,x
	move.b	d0, $08(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
CODE_C2AC01:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
CODE_C2AC04:
	addq.l	#4, sp		; PLA : PLA (drop the JSR return address)
	jmp	CODE_C2AA8B
CODE_C2AD90:
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3			; JMP.w (DATA_C2AD95,x)
	add.w	d3, d3
	lea	DATA_C2AD95_68k, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C2AD9B:
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#1, d0			; BIT.b #$02
	bne	CODE_C2ADAC
	bra	CODE_C2ADA7
CODE_C2ADA3:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
CODE_C2ADA7:
	jsr	CODE_C22BDD			; JSL.l CODE_C22BDD
	rts			; RTS
CODE_C2ADAC:
	clr.b	$29(a5)			; STZ.b $29
	jsr	CODE_C2B285			; JSR.w CODE_C2B285
	; REP.b #$20
	move.w	#$0320, d0			; LDA.w #$0320
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	; SEP.b #$20
	; LDA.b $0B
	move.b	$0B(a5), d0
	btst	#1, d0			; BIT.b #$02
	beq	CODE_C2ADC6
	; LDA.b $14
	move.b	$14(a5), d0
	eori.b	#$40, d0			; EOR.b #$40
	; STA.b $14
	move.b	d0, $14(a5)
CODE_C2ADC6:
	move.b	#$80, d0			; LDA.b #$80
	; TSB.b $14
	or.b	d0, $14(a5)
	jsr	CODE_C2AE9C			; JSR.w CODE_C2AE9C
	move.b	#$03, d0			; LDA.b #$03
	; TRB.b $0B
	move.b	d0, d5
	not.b	d5
	and.b	d5, $0B(a5)
	; LDA.b $3B
	move.b	$3B(a5), d0
	beq	CODE_C2ADD8
	jmp	CODE_C2B213
CODE_C2ADD8:
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $29
	move.b	d0, $29(a5)
	move.b	#$05, d0			; LDA.b #$05
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
CODE_C2ADE2:
	addq.b	#1, $02(a5)			; INC.b $02
	addq.b	#1, $02(a5)			; INC.b $02
	rts			; RTS
CODE_C2ADE7:
	; LDA.b $1B
	move.b	$1B(a5), d0
	bpl	CODE_C2ADA3
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	bra	CODE_C2ADE2
CODE_C2ADF1:
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#1, d0			; BIT.b #$02
	beq	CODE_C2ADA3
	jsr	CODE_C2B285			; JSR.w CODE_C2B285
	beq	CODE_C2ADFF
	jmp	CODE_C2B213
CODE_C2ADFF:
	clr.b	$29(a5)			; STZ.b $29
	subq.b	#1, $33(a5)			; DEC.b $33
	beq	CODE_C2AE0A
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	rts			; RTS
CODE_C2AE0A:
	move.b	#$80, d0			; LDA.b #$80
	; TRB.b $14
	move.b	d0, d5
	not.b	d5
	and.b	d5, $14(a5)
	jsr	CODE_C30163			; JSL.l CODE_C30163
	jmp	CODE_C2ACE6
CODE_C2AE15:
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3			; JMP.w (DATA_C2AE1A,x)
	add.w	d3, d3
	lea	DATA_C2AE1A_68k, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C2AE1E:
	subq.b	#1, $33(a5)			; DEC.b $33
	beq	CODE_C2AE27
CODE_C2AE22:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	rts			; RTS
CODE_C2AE27:
	jsr	CODE_C30163			; JSL.l CODE_C30163
	move.b	#$0A, d0			; LDA.b #$0A
	; STA.b $33
	move.b	d0, $33(a5)
	addq.b	#1, $02(a5)			; INC.b $02
	addq.b	#1, $02(a5)			; INC.b $02
	rts			; RTS
CODE_C2AE34:
	subq.b	#1, $33(a5)			; DEC.b $33
	bne	CODE_C2AE22
	clr.b	$02(a5)			; STZ.b $02
	; REP.b #$20
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; CLC
	addi.w	#$0010, d0			; ADC.w #$0010
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	; SEP.b #$20
	jmp	CODE_C2B143
CODE_C2AE49:
	jsr	CODE_C2B000			; JSR.w CODE_C2B000
	bcc	CODE_C2AE51
	jmp	CODE_C2B11C
CODE_C2AE51:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jsr	CODE_C102A9			; JSL.l CODE_C102A9
	rts			; RTS
CODE_C2AE5A:
	jsr	CODE_C2B000			; JSR.w CODE_C2B000
	bcc	CODE_C2AE62
	jmp	CODE_C2B11C
CODE_C2AE62:
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3			; JMP.w (DATA_C2AE67,x)
	add.w	d3, d3
	lea	DATA_C2AE67_68k, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C2AE6B:
	jsr	CODE_C102CD			; JSL.l CODE_C102CD
	subq.b	#1, $33(a5)			; DEC.b $33
	bne	CODE_C2AE7B
	move.b	#$14, d0			; LDA.b #$14
	; STA.b $33
	move.b	d0, $33(a5)
	addq.b	#1, $02(a5)			; INC.b $02
	addq.b	#1, $02(a5)			; INC.b $02
CODE_C2AE7B:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	rts			; RTS
CODE_C2AE80:
	; LDA.b $08
	move.b	$08(a5), d0
	eori.b	#$01, d0			; EOR.b #$01
	; STA.b $08
	move.b	d0, $08(a5)
	subq.b	#1, $33(a5)			; DEC.b $33
	bne	CODE_C2AE7B
	clr.b	$02(a5)			; STZ.b $02
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$08, d2			; LDY.b #$08
	btst	#6, $14(a5)			; BIT.b $14
	bne	CODE_C2AE98
	move.b	#$18, d2			; LDY.b #$18
CODE_C2AE98:
	move.b	d2, d0			; TYA
	jmp	CODE_C2AF15
	even
DATA_C2AD95_68k:
	dc.l	CODE_C2AD9B
	dc.l	CODE_C2ADE7
	dc.l	CODE_C2ADF1
	even
DATA_C2AE1A_68k:
	dc.l	CODE_C2AE1E
	dc.l	CODE_C2AE34
	even
DATA_C2AE67_68k:
	dc.l	CODE_C2AE6B
	dc.l	CODE_C2AE80
