; ---------------------------------------------------------------------------
; unit597: Bank $C2 routines CODE_C2C88C .. CODE_C2CA99 (shard c2b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit597.notes.md.
; ---------------------------------------------------------------------------

CODE_C2C88C:
	addi.w	#$0080, d0			; ADC.w #$0080
	bmi	CODE_C2C894
	move.w	#$0000, d0			; LDA.w #$0000
CODE_C2C894:
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	; SEP.b #$20
	bne	CODE_C2C8A2
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $03
	move.b	d0, $03(a5)
	jsr	CODE_C30163			; JSL.l CODE_C30163
CODE_C2C8A2:
	rts			; RTS
CODE_C2C8A3:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	; LDA.b $17
	move.b	$17(a5), d0
	bpl	CODE_C2C8BF
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $38
	move.b	d0, $38(a5)
	move.b	#$08, d1			; LDX.b #$08
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	cmpi.b	#$80, d0			; CMP.b #$80
	bhs	CODE_C2C8BB
	move.b	#$0E, d1			; LDX.b #$0E
CODE_C2C8BB:
	; STX.b $02
	move.b	d1, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
CODE_C2C8BF:
	rts			; RTS
CODE_C2C8C0:
	; LDX.b $03
	move.b	$03(a5), d1
	move.w	d1, d3			; JMP.w (DATA_C2C8C5,x)
	add.w	d3, d3
	lea	DATA_C2C8C5_68k, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C2C8D1:
	clr.b	$37(a5)			; STZ.b $37
	move.b	#$00, d0			; LDA.b #$00
	; LDX.b $38
	move.b	$38(a5), d1
	beq	CODE_C2C8DB
	move.b	#$14, d0			; LDA.b #$14
CODE_C2C8DB:
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	bra	CODE_C2C8E7
CODE_C2C8E1:
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
CODE_C2C8E7:
	jsr	CODE_C30163			; JSL.l CODE_C30163
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $32
	move.b	d0, $32(a5)
	move.b	#$06, d1			; LDX.b #$06
	addq.b	#1, $37(a5)			; INC.b $37
	; LDA.b $37
	move.b	$37(a5), d0
	cmpi.b	#$03, d0			; CMP.b #$03
	beq	CODE_C2C8FB
	move.b	#$02, d1			; LDX.b #$02
CODE_C2C8FB:
	; STX.b $03
	move.b	d1, $03(a5)
	rts			; RTS
CODE_C2C8FE:
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C2C929
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$0F, d0			; LDA.b #$0F
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	; REP.b #$20
	move.w	#$0100, d0			; LDA.w #$0100
	btst	#6, $14(a5)			; BIT.b $13
	bne	CODE_C2C918
	move.w	#$FF00, d0			; LDA.w #$FF00
CODE_C2C918:
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	move.w	#$05C9, d0			; LDA.w #$05C9
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $1C
	move.b	d0, $1C(a5)
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $29
	move.b	d0, $29(a5)
CODE_C2C929:
	rts			; RTS
CODE_C2C92A:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jsr	CODE_C102A9			; JSL.l CODE_C102A9
	jsr	CODE_C2CD0A			; JSR.w CODE_C2CD0A
	jsr	CODE_C2CCE6			; JSR.w CODE_C2CCE6
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#1, d0			; BIT.b #$02
	beq	CODE_C2C941
	bra	CODE_C2C8E1
CODE_C2C941:
	rts			; RTS
CODE_C2C942:
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C2C96A
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$10, d0			; LDA.b #$10
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	; REP.b #$20
	move.w	#$079C, d0			; LDA.w #$079C
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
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
	move.b	#$3E, d1			; LDX.b #$3E
	jsr	CODE_C2CCBD			; JSR.w CODE_C2CCBD
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $1C
	move.b	d0, $1C(a5)
	; STA.b $29
	move.b	d0, $29(a5)
CODE_C2C96A:
	rts			; RTS
CODE_C2C96B:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jsr	CODE_C102A9			; JSL.l CODE_C102A9
	jsr	CODE_C2CD0A			; JSR.w CODE_C2CD0A
	jsr	CODE_C2CCE6			; JSR.w CODE_C2CCE6
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#1, d0			; BIT.b #$02
	beq	CODE_C2C98D
	move.b	#$0A, d0			; LDA.b #$0A
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $32
	move.b	d0, $32(a5)
CODE_C2C98D:
	rts			; RTS
CODE_C2C98E:
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C2C9A6
	clr.b	$38(a5)			; STZ.b $38
	move.b	#$08, d1			; LDX.b #$08
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	cmpi.b	#$80, d0			; CMP.b #$80
	bhs	CODE_C2C9A0
	move.b	#$0E, d1			; LDX.b #$0E
CODE_C2C9A0:
	; STX.b $02
	move.b	d1, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
	clr.b	$38(a5)			; STZ.b $38
CODE_C2C9A6:
	rts			; RTS
CODE_C2C9A7:
	; LDX.b $03
	move.b	$03(a5), d1
	move.w	d1, d3			; JMP.w (DATA_C2C9AC,x)
	add.w	d3, d3
	lea	DATA_C2C9AC_68k, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C2C9B2:
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$08, d0			; LDA.b #$08
	; LDA.b $38
	move.b	$38(a5), d0
	beq	CODE_C2C9BE
	move.b	#$11, d0			; LDA.b #$11
CODE_C2C9BE:
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	clr.b	$32(a5)			; STZ.b $32
	jsr	CODE_C30163			; JSL.l CODE_C30163
	rts			; RTS
CODE_C2C9C9:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	; LDA.b $17
	move.b	$17(a5), d0
	bpl	CODE_C2C9E9
	jsr	CODE_C30163			; JSL.l CODE_C30163
	addq.b	#1, $32(a5)			; INC.b $32
	; LDA.b $32
	move.b	$32(a5), d0
	cmpi.b	#$08, d0			; CMP.b #$08
	bne	CODE_C2C9E9
	move.b	#$09, d0			; LDA.b #$09
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $03
	move.b	d0, $03(a5)
	clr.b	$32(a5)			; STZ.b $32
CODE_C2C9E9:
	rts			; RTS
CODE_C2C9EA:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	tst.b	$17(a5)			; BIT.b $17
	bpl	CODE_C2CA07
	move.b	#$0C, d1			; LDX.b #$0C
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	cmpi.b	#$80, d0			; CMP.b #$80
	bhs	CODE_C2C9FE
	move.b	#$0A, d1			; LDX.b #$0A
CODE_C2C9FE:
	; STX.b $02
	move.b	d1, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $38
	move.b	d0, $38(a5)
	rts			; RTS
CODE_C2CA07:
	btst	#6, $17(a5)		; BVC: V = bit 6 of $17 from the BIT $17 at C2C9EC
	beq	CODE_C2CA22
	move.b	#$05, d0			; LDA.b #$05
	jsr	CODE_C03205			; JSL.l CODE_C03205
	move.b	#$00, d0			; LDA.b #$00
	btst	#6, $14(a5)			; BIT.b $14
	beq	CODE_C2CA17
	move.b	#$40, d0			; LDA.b #$40
CODE_C2CA17:
	; ORA.b $32
	or.b	$32(a5), d0
	move.b	#$02, d1			; LDX.b #$02
	move.b	#$00, d2			; LDY.b #$00
	jsr	CODE_C2CDB8			; JSR.w CODE_C2CDB8
	addq.b	#1, $32(a5)			; INC.b $32
CODE_C2CA22:
	rts			; RTS
CODE_C2CA23:
	; LDX.b $03
	move.b	$03(a5), d1
	bne	CODE_C2CA64
	move.b	#$18, d0			; LDA.b #$18
	; STA.b $32
	move.b	d0, $32(a5)
	addq.b	#1, $03(a5)			; INC.b $03
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $29
	move.b	d0, $29(a5)
	move.b	#$19, d0			; LDA.b #$19
	jsr	CODE_C03205			; JSL.l CODE_C03205
	move.b	#$06, d0			; LDA.b #$06
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	; REP.b #$30
	; LDX.w $0BDF
	move.b	(W+$0BE0).w, d1
	lsl.w	#8, d1
	move.b	(W+$0BDF).w, d1
	move.w	#$0040, d0			; LDA.w #$0040
	; TRB.b $14
	ror.w	#8, d0
	move.w	d0, d5
	not.w	d5
	and.w	d5, $14(a5)
	ror.w	#8, d0
	move.w	#$0100, d2			; LDY.w #$0100
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; CMP.w $0005,x
	lea	(W).w, a0
	move.b	$06(a0,d1.w), d3
	lsl.w	#8, d3
	move.b	$05(a0,d1.w), d3
	cmp.w	d3, d0
	bhs	CODE_C2CA59
	move.w	#$0060, d0			; LDA.w #$0060
	; TSB.b $14
	ror.w	#8, d0
	or.w	d0, $14(a5)
	ror.w	#8, d0
	move.w	#$FF00, d2			; LDY.w #$FF00
CODE_C2CA59:
	; STY.b $18
	ror.w	#8, d2
	move.w	d2, $18(a5)
	ror.w	#8, d2
	clr.w	$1A(a5)			; STZ.b $1A
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $1C
	move.b	d0, $1C(a5)
	rts			; RTS
CODE_C2CA64:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	btst	#6, $17(a5)			; BIT.b $17
	bne	CODE_C2CA7E
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#1, d0			; BIT.b #$02
	beq	CODE_C2CA7A
	clr.b	$29(a5)			; STZ.b $29
	clr.b	$1C(a5)			; STZ.b $1C
	clr.b	$1A(a5)			; STZ.b $1A
	clr.b	$1B(a5)			; STZ.b $1B
CODE_C2CA7A:
	jsr	CODE_C102A9			; JSL.l CODE_C102A9
CODE_C2CA7E:
	; LDA.b $32
	move.b	$32(a5), d0
	beq	CODE_C2CA85
	subq.b	#1, $32(a5)			; DEC.b $32
	rts			; RTS
CODE_C2CA85:
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#1, d0			; BIT.b #$02
	beq	CODE_C2CA99
	move.b	#$0A, d1			; LDX.b #$0A
	; LDA.b $2E
	move.b	$2E(a5), d0
	bne	CODE_C2CA93
	move.b	#$12, d1			; LDX.b #$12
CODE_C2CA93:
	; STX.b $02
	move.b	d1, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
	clr.b	$38(a5)			; STZ.b $38
CODE_C2CA99:
	rts			; RTS
	even
DATA_C2C8C5_68k:
	dc.l	CODE_C2C8D1
	dc.l	CODE_C2C8FE
	dc.l	CODE_C2C92A
	dc.l	CODE_C2C942
	dc.l	CODE_C2C96B
	dc.l	CODE_C2C98E
	even
DATA_C2C9AC_68k:
	dc.l	CODE_C2C9B2
	dc.l	CODE_C2C9C9
	dc.l	CODE_C2C9EA
