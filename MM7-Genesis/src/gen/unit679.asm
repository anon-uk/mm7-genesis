; ---------------------------------------------------------------------------
; unit679: Bank $C3 routines CODE_C34DFC .. CODE_C34F6D (shard c3a). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit679.notes.md.
; ---------------------------------------------------------------------------

CODE_C34DFC:
	jsr	CODE_C35017			; JSR.w CODE_C35017
	move.b	#$3F, d0			; LDA.b #$3F
	; STA.b $36
	move.b	d0, $36(a5)
	; LDA.b $1E
	move.b	$1E(a5), d0
	bpl	CODE_C34E1C
	; LDA.b $19
	move.b	$19(a5), d0
	bpl	CODE_C34E20
CODE_C34E0B:
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $32
	move.b	d0, $32(a5)
	; REP.b #$20
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	tst.w	d0
	; STA.b $3B
	move.b	d0, $3B(a5)
	ror.w	#8, d0
	move.b	d0, $3C(a5)
	ror.w	#8, d0
	; SEP.b #$20
	rts			; RTS
CODE_C34E1C:
	; LDA.b $19
	move.b	$19(a5), d0
	bpl	CODE_C34E0B
CODE_C34E20:
	; LDA.b $25
	move.b	$25(a5), d0
	andi.b	#$0C, d0			; AND.b #$0C
	beq	CODE_C34E3A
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
	; LDA.b $1D
	move.b	$1E(a5), d0
	lsl.w	#8, d0
	move.b	$1D(a5), d0
	eori.w	#$FFFF, d0			; EOR.w #$FFFF
	addq.w	#1, d0			; INC
	; STA.b $1D
	move.b	d0, $1D(a5)
	ror.w	#8, d0
	move.b	d0, $1E(a5)
	ror.w	#8, d0
	; SEP.b #$20
CODE_C34E3A:
	jsr	CODE_C1028F			; JSL.l CODE_C1028F
	rts			; RTS
CODE_C34E3F:
	move.b	#$3F, d0			; LDA.b #$3F
	; STA.b $36
	move.b	d0, $36(a5)
	jsr	CODE_C35017			; JSR.w CODE_C35017
	; LDA.w $00D2
	move.b	(W+$00D2).w, d0
	andi.b	#$03, d0			; AND.b #$03
	lsl.b	#1, d0			; ASL
	move.b	d0, d1			; TAX
	; REP.b #$20
	; CLC
	; LDA.w DATA_80BE0B,x
	lea	DATA_80BE0B, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; ADC.b $3B
	move.b	$3C(a5), d3
	lsl.w	#8, d3
	move.b	$3B(a5), d3
	add.w	d3, d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; SEP.b #$20
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C34E94
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$0F, d0			; LDA.b #$0F
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$0E, d0			; LDA.b #$0E
	; TRB.b $14
	move.b	d0, d5
	not.b	d5
	and.b	d5, $14(a5)
	clr.b	$35(a5)			; STZ.b $35
	move.b	#$10, d0			; LDA.b #$10
	; STA.b $32
	move.b	d0, $32(a5)
	; REP.b #$20
	; LDA.b $3B
	move.b	$3C(a5), d0
	lsl.w	#8, d0
	move.b	$3B(a5), d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	move.w	#$BD39, d0			; LDA.w #DATA_80BD39
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $36
	move.b	d0, $36(a5)
	move.b	#$05, d0			; LDA.b #$05
	; STA.w $0000
	move.b	d0, (W+$0000).w
CODE_C34E86:
	jsr	CODE_C35029			; JSR.w CODE_C35029
	subq.b	#1, (W+$0000).w			; DEC.w $0000
	bne	CODE_C34E86
	move.b	#$6B, d0			; LDA.b #$6B
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
CODE_C34E94:
	rts			; RTS
CODE_C34E95:
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C34EB0
	move.b	#$0A, d0			; LDA.b #$0A
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$01, d0			; LDA.b #$01
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $32
	move.b	d0, $32(a5)
	; REP.b #$20
	move.w	#$BD27, d0			; LDA.w #DATA_80BD27
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	; SEP.b #$20
CODE_C34EB0:
	rts			; RTS
CODE_C34EB1:
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C34EBF
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
CODE_C34EBF:
	rts			; RTS
CODE_C34EDE:
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $03
	move.b	d0, $03(a5)
	; STA.b $29
	move.b	d0, $29(a5)
	move.b	#$0A, d0			; LDA.b #$0A
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	btst	#6, $14(a5)			; BIT.b $14
	move	sr, d7
	; REP.b #$20
	move.w	#$0280, d0			; LDA.w #$0280
	move	d7, ccr		; restore saved flags
	beq	CODE_C34EF6
	move.w	#$FD80, d0			; LDA.w #$FD80
CODE_C34EF6:
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	move.w	#$0400, d0			; LDA.w #$0400
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	move.w	#$BD66, d0			; LDA.w #DATA_80BD66
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $1C
	move.b	d0, $1C(a5)
	clr.b	$25(a5)			; STZ.b $25
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $33
	move.b	d0, $33(a5)
	move.b	#$74, d0			; LDA.b #$74
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
CODE_C34F14:
	move.b	#$3F, d0			; LDA.b #$3F
	; STA.b $36
	move.b	d0, $36(a5)
	jsr	CODE_C35020			; JSR.w CODE_C35020
	subq.b	#1, $33(a5)			; DEC.b $33
	bne	CODE_C34F26
	jsr	CODE_C35053			; JSR.w CODE_C35053
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $33
	move.b	d0, $33(a5)
CODE_C34F26:
	; LDA.b $25
	move.b	$25(a5), d0
	andi.b	#$02, d0			; AND.b #$02
	beq	CODE_C34F4D
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$04, d0			; LDA.b #$04
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$0E, d0			; LDA.b #$0E
	; TRB.b $14
	move.b	d0, d5
	not.b	d5
	and.b	d5, $14(a5)
	; REP.b #$20
	move.w	#$BD39, d0			; LDA.w #DATA_80BD39
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	; SEP.b #$20
	clr.b	$29(a5)			; STZ.b $29
	move.b	#$10, d0			; LDA.b #$10
	; STA.b $32
	move.b	d0, $32(a5)
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $36
	move.b	d0, $36(a5)
CODE_C34F4D:
	jsr	CODE_C102A9			; JSL.l CODE_C102A9
	rts			; RTS
CODE_C34F52:
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C34F6D
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$01, d0			; LDA.b #$01
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $32
	move.b	d0, $32(a5)
	; REP.b #$20
	move.w	#$BD27, d0			; LDA.w #DATA_80BD27
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	; SEP.b #$20
CODE_C34F6D:
	rts			; RTS
