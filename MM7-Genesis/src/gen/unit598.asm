; ---------------------------------------------------------------------------
; unit598: Bank $C2 routines CODE_C2CA9A .. CODE_C2D82C (shard c2b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit598.notes.md.
; ---------------------------------------------------------------------------

CODE_C2CA9A:
	; LDX.b $03
	move.b	$03(a5), d1
	bne	CODE_C2CAA4
	addq.b	#1, $03(a5)			; INC.b $03
	move.b	#$20, d0			; LDA.b #$20
	; STA.b $32
	move.b	d0, $32(a5)
CODE_C2CAA4:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C2CABA
	move.b	#$F6, d0			; LDA.b #$F6
	move.b	#$08, d2			; LDY.b #$08
	jsr	CODE_C031B7			; JSL.l CODE_C031B7
	move.b	#$14, d0			; LDA.b #$14
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
CODE_C2CABA:
	rts			; RTS
CODE_C2CABB:
	; LDX.b $03
	move.b	$03(a5), d1
	move.w	d1, d3			; JMP.w (DATA_C2CAC0,x)
	add.w	d3, d3
	lea	DATA_C2CAC0_68k, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C2CACE:
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$20, d0			; LDA.b #$20
	; STA.b $32
	move.b	d0, $32(a5)
	rts			; RTS
CODE_C2CADD:
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C2CB31
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$0D, d0			; LDA.b #$0D
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	; REP.b #$20
	; CLC
	; LDA.w $1DC5
	move.b	(W+$1DC6).w, d0
	lsl.w	#8, d0
	move.b	(W+$1DC5).w, d0
	addi.w	#$0030, d0			; ADC.w #$0030
	; STA.w $0C50
	ror.w	#8, d0
	move.w	d0, (W+$0C50).w
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$70, d0			; LDA.b #$70
	jsr	CODE_C30E73			; JSL.l CODE_C30E73
	move.b	#$1E, d0			; LDA.b #$1E
	; STA.b $32
	move.b	d0, $32(a5)
	; REP.b #$20
	; CLC
	move.w	#$079C, d0			; LDA.w #$079C
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	move.w	#$0040, d0			; LDA.w #$0040
	; TSB.b $14
	ror.w	#8, d0
	or.w	d0, $14(a5)
	ror.w	#8, d0
	; LDA.w $1DC5
	move.b	(W+$1DC6).w, d0
	lsl.w	#8, d0
	move.b	(W+$1DC5).w, d0
	addi.w	#$00D0, d0			; ADC.w #$00D0
	; SEC
	; SBC.b $05
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	sub.w	d3, d0
	move	sr, d7
	; STA.w $0000
	ror.w	#8, d0
	move.w	d0, (W+$0000).w
	ror.w	#8, d0
	move	d7, ccr		; restore saved flags
	bhs	CODE_C2CB21
	move.w	#$0040, d0			; LDA.w #$0040
	; TRB.b $14
	ror.w	#8, d0
	move.w	d0, d5
	not.w	d5
	and.w	d5, $14(a5)
	ror.w	#8, d0
CODE_C2CB21:
	; LDA.w $0000
	move.w	(W+$0000).w, d0
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$3E, d1			; LDX.b #$3E
	jsr	CODE_C2CCBD			; JSR.w CODE_C2CCBD
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $1C
	move.b	d0, $1C(a5)
	; STA.b $29
	move.b	d0, $29(a5)
CODE_C2CB31:
	rts			; RTS
CODE_C2CB32:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jsr	CODE_C102A9			; JSL.l CODE_C102A9
	jsr	CODE_C2CD0A			; JSR.w CODE_C2CD0A
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#1, d0			; BIT.b #$02
	beq	CODE_C2CB55
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$20, d0			; LDA.b #$20
	; STA.b $32
	move.b	d0, $32(a5)
	move.b	#$40, d0			; LDA.b #$40
	; TRB.b $14
	move.b	d0, d5
	not.b	d5
	and.b	d5, $14(a5)
CODE_C2CB55:
	rts			; RTS
CODE_C2CB56:
	; LDA.w $0C63
	move.b	(W+$0C63).w, d0
	btst	#6, d0			; BIT.b #$40
	beq	CODE_C2CB72
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C2CB72
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $03
	move.b	d0, $03(a5)
	clr.b	$32(a5)			; STZ.b $32
	move.b	#$0D, d0			; LDA.b #$0D
	jsr	CODE_C2CE1D			; JSR.w CODE_C2CE1D
	move.b	#$0B, d0			; LDA.b #$0B
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
CODE_C2CB72:
	rts			; RTS
CODE_C2CB73:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	; LDA.w $00F2
	move.b	(W+$00F2).w, d0
	subq.b	#1, d0			; DEC
	bne	CODE_C2CB84
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	rts			; RTS
CODE_C2CB84:
	subq.b	#1, d0			; DEC
	bne	CODE_C2CBB9
	; LDA.b $32
	move.b	$32(a5), d0
	bne	CODE_C2CB91
	move.b	#$0A, d0			; LDA.b #$0A
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
CODE_C2CB91:
	; LDA.b $17
	move.b	$17(a5), d0
	andi.b	#$7F, d0			; AND.b #$7F
	beq	CODE_C2CBA0
	move.b	#$00, d0			; LDA.b #$00
	move.b	#$04, d1			; LDX.b #$04
	move.b	#$18, d2			; LDY.b #$18
	jsr	CODE_C2CDB8			; JSR.w CODE_C2CDB8
CODE_C2CBA0:
	addq.b	#1, $32(a5)			; INC.b $32
	; LDA.b $32
	move.b	$32(a5), d0
	cmpi.b	#$30, d0			; CMP.b #$30
	bne	CODE_C2CBB9
	move.b	#$0A, d0			; LDA.b #$0A
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$0E, d0			; LDA.b #$0E
	jsr	CODE_C2CE1D			; JSR.w CODE_C2CE1D
	move.b	#$1E, d0			; LDA.b #$1E
	; STA.b $32
	move.b	d0, $32(a5)
	jsr	CODE_C30971			; JSL.l CODE_C30971
CODE_C2CBB9:
	rts			; RTS
CODE_C2CBBA:
	; LDA.w $00F2
	move.b	(W+$00F2).w, d0
	subq.b	#1, d0			; DEC
	bne	CODE_C2CBC5
	jsr	CODE_C3096A			; JSL.l CODE_C3096A
	rts			; RTS
CODE_C2CBC5:
	subq.b	#1, d0			; DEC
	bne	CODE_C2CBDF
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C2CBDF
	move.b	#$0C, d0			; LDA.b #$0C
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$0F, d0			; LDA.b #$0F
	jsr	CODE_C2CE1D			; JSR.w CODE_C2CE1D
	move.b	#$1E, d0			; LDA.b #$1E
	; STA.b $32
	move.b	d0, $32(a5)
	move.b	#$0C, d0			; LDA.b #$0C
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
CODE_C2CBDF:
	rts			; RTS
CODE_C2CBE0:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	; LDA.w $00F2
	move.b	(W+$00F2).w, d0
	subq.b	#1, d0			; DEC
	bne	CODE_C2CBF1
	move.b	#$15, d0			; LDA.b #$15
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	rts			; RTS
CODE_C2CBF1:
	subq.b	#1, d0			; DEC
	bne	CODE_C2CC01
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C2CC01
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $01
	move.b	d0, $01(a5)
	clr.b	$02(a5)			; STZ.b $02
	clr.b	(W+$0BCA).w			; STZ.w $0BCA
CODE_C2CC01:
	rts			; RTS
CODE_C2D772:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C2D778,x)
	add.w	d3, d3
	lea	DATA_C2D778_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	rts			; RTS
CODE_C2D780:
	move	sr, -(sp)			; PHP
	; LDA.b $35
	move.b	$35(a5), d0
	andi.b	#$40, d0			; AND.b #$40
	; STA.b $36
	move.b	d0, $36(a5)
	jsr	CODE_C3024A			; JSL.l CODE_C3024A
	clr.b	$02(a5)			; STZ.b $02
	clr.b	$34(a5)			; STZ.b $34
	; LDX.b $0B
	move.b	$0B(a5), d1
	move.w	d1, d3			; JMP.w (DATA_C2D794,x)
	add.w	d3, d3
	lea	DATA_C2D794_68k, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C2D79E:
	clr.b	$38(a5)			; STZ.b $38
	clr.b	$39(a5)			; STZ.b $39
	clr.b	$3F(a5)			; STZ.b $3F
	; LDA.b $14
	move.b	$14(a5), d0
	; STA.b $35
	move.b	d0, $35(a5)
	; LDA.b $2E
	move.b	$2E(a5), d0
	; STA.b $32
	move.b	d0, $32(a5)
	; STA.b $33
	move.b	d0, $33(a5)
	move.b	#$D8, d0			; LDA.b #$D8
	; STA.b $1C
	move.b	d0, $1C(a5)
	jsr	CODE_C2D987			; JSR.w CODE_C2D987
	jsr	CODE_C30163			; JSL.l CODE_C30163
	; REP.b #$20
	move.w	#$B962, d0			; LDA.w #DATA_80B962
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	; LDA.w $1DC5
	move.b	(W+$1DC6).w, d0
	lsl.w	#8, d0
	move.b	(W+$1DC5).w, d0
	; CLC
	addi.w	#$00B0, d0			; ADC.w #$00B0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; LDA.w $1DC8
	move.w	(W+$1DC8).w, d0
	ror.w	#8, d0
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	jsr	CODE_C10893			; JSL.l CODE_C10893
	bne	CODE_C2D7F4
	; REP.b #$30
	move.w	a5, d0				; PHD : PLA (A = D, the slot's SNES address;
	subi.w	#W&$FFFF, d0			; was move.l/move.w: left 2 bytes on the stack)
	; STA.w $0032,x
	lea	(W).w, a0
	move.b	d0, $32(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $33(a0,d1.w)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$01, d0			; LDA.b #$01
	; STA.w $0000,x
	move.b	d0, $00(a0,d1.w)
	; LDA.b $0A
	move.b	$0A(a5), d0
	; STA.w $000A,x
	move.b	d0, $0A(a0,d1.w)
	; LDA.w $0014
	move.b	(W+$0014).w, d0
	andi.b	#$40, d0			; AND.b #$40
	; STA.w $0035,x
	move.b	d0, $35(a0,d1.w)
	move.b	#$06, d0			; LDA.b #$06
	; STA.w $000B,x
	move.b	d0, $0B(a0,d1.w)
CODE_C2D7F4:
	move	(sp)+, ccr			; PLP
	rts			; RTS
CODE_C2D7F6:
	; LDA.b $14
	move.b	$14(a5), d0
	; ORA.b $36
	or.b	$36(a5), d0
	; STA.b $14
	move.b	d0, $14(a5)
	; STA.b $35
	move.b	d0, $35(a5)
	move.b	#$4E, d0			; LDA.b #$4E
	; STA.b $02
	move.b	d0, $02(a5)
	; LDA.b $3C
	move.b	$3C(a5), d0
	lsl.b	#1, d0			; ASL
	move.b	d0, d1			; TAX
	; REP.b #$20
	move.w	#$FC00, d0			; LDA.w #$FC00
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	move.w	#$0400, d0			; LDA.w #$0400
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	jsr	CODE_C2DFF8			; JSR.w CODE_C2DFF8
	jsr	CODE_C2E00D			; JSR.w CODE_C2E00D
	; LDA.l DATA_C2D841,x
	lea	DATA_C2D841, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	move.b	d0, d1			; TAX
	; LDA.l DATA_80E913,x
	lea	DATA_80E913, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	; LDA.l DATA_80E913+$02,x
	lea	DATA_80E913+2, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	jsr	CODE_C2DFF8			; JSR.w CODE_C2DFF8
CODE_C2D82C:
	; SEP.b #$20
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $0F
	move.b	d0, $0F(a5)
	move.b	#$09, d0			; LDA.b #$09
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	; REP.b #$20
	move.w	#$B97D, d0			; LDA.w #DATA_80B97D
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	move	(sp)+, ccr			; PLP
	rts			; RTS
	even
DATA_C2CAC0_68k:
	dc.l	CODE_C2CACE
	dc.l	CODE_C2CADD
	dc.l	CODE_C2CB32
	dc.l	CODE_C2CB56
	dc.l	CODE_C2CB73
	dc.l	CODE_C2CBBA
	dc.l	CODE_C2CBE0
	even
DATA_C2D778_68k:
	dc.l	CODE_C2D780
	dc.l	CODE_C2D902
	dc.l	CODE_C2E1BC
	dc.l	CODE_C2E1C3
	even
DATA_C2D794_68k:
	dc.l	CODE_C2D79E
	dc.l	CODE_C2D7F6
	dc.l	CODE_C2D847
	dc.l	CODE_C2D8DC
	dc.l	CODE_C2D900
