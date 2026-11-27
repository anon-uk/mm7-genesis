; ---------------------------------------------------------------------------
; unit692: Bank $C3 routines CODE_C3711E .. CODE_C378B5 (shard c3a). D = current object (a5), DB = $80.
; ---------------------------------------------------------------------------

CODE_C3711E:
	jsr	CODE_C03C17			; JSL
	jsr	CODE_C10257			; JSL (PHP/PLP: carry passes through)
	move	sr, d6				; SNES carry as left by the callees (ADC at C3712C has no CLC)
	; REP #$20
	LDW	$18(a5), d0			; LDA $18 : BMI (N from the word)
	bmi	CODE_C37130
	move.b	$1E(a5), d3			; LDA $1D (odd)
	lsl.w	#8, d3
	move.b	$1D(a5), d3
	move	d6, ccr				; X = carry-in
	addx.w	d3, d0				; ADC $1D
	bra	CODE_C37133
CODE_C37130:
	; SEC
	; SBC.b $1D
	move.b	$1E(a5), d3
	lsl.w	#8, d3
	move.b	$1D(a5), d3
	sub.w	d3, d0
CODE_C37133:
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	; SEP.b #$20
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	jsr	CODE_C3054F			; JSL.l CODE_C3054F
	bne	CODE_C37145
	; LDA.b $0E
	move.b	$0E(a5), d0
	bne	CODE_C37149
CODE_C37145:
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
CODE_C37149:
	rts			; RTS
CODE_C37162:
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	; LDA.l $7EFD87
	move.b	(WRAM7E+$7D87).l, d0
	; STA.b $15
	move.b	d0, $15(a5)
	; LDA.l $7EFE87
	move.b	(WRAM7E+$7E87).l, d0
	ori.b	#$20, d0			; ORA.b #$20
	; STA.b $14
	move.b	d0, $14(a5)
	move.b	#$82, d0			; LDA.b #$82
	; STA.b $12
	move.b	d0, $12(a5)
	move.b	#$00, d0			; LDA.b #$00
	; STA.b $0F
	move.b	d0, $0F(a5)
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	; REP.b #$20
	move.w	#$C83A, d0			; LDA.w #DATA_80C83A
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	move.w	#$FE00, d0			; LDA.w #$FE00
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	move.w	#$0500, d0			; LDA.w #$0500
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $1C
	move.b	d0, $1C(a5)
CODE_C37199:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jsr	CODE_C102A9			; JSL.l CODE_C102A9
	jsr	CODE_C3724D			; JSL.l CODE_C3724D
	jsr	CODE_C10301			; JSL.l CODE_C10301
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#1, d0			; BIT.b #$02
	beq	CODE_C371B9
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$01, d0			; LDA.b #$01
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
CODE_C371B9:
	rts			; RTS
CODE_C371BA:
	; REP.b #$10
	move.w	#$0C00, d1			; LDX.w #$0C00
	jsr	CODE_C30371			; JSL.l CODE_C30371
	; SEP.b #$10
	move	sr, d6			; flags live across SEP: preserved
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move	d6, ccr
	bcc	CODE_C371CF
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $02
	move.b	d0, $02(a5)
	jsr	CODE_C309CC			; JSL.l CODE_C309CC
CODE_C371CF:
	rts			; RTS
CODE_C371D0:
	; LDA.w $0C17
	move.b	(W+$0C17).w, d0
	andi.b	#$7F, d0			; AND.b #$7F
	move.b	d0, d1			; TAX
	; REP.b #$20
	; LDA.w $0C05
	move.b	(W+$0C06).w, d0
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	; CLC
	; ADC.w DATA_80C84D,x
	lea	DATA_80C84D, a1
	move.b	1(a1,d1.w), d3
	lsl.w	#8, d3
	move.b	(a1,d1.w), d3
	add.w	d3, d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; LDA.w $0C08
	move.w	(W+$0C08).w, d0
	ror.w	#8, d0
	; CLC
	; ADC.w DATA_80C84D+$02,x
	lea	DATA_80C84D+2, a1
	move.b	1(a1,d1.w), d3
	lsl.w	#8, d3
	move.b	(a1,d1.w), d3
	add.w	d3, d0
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	; SEP.b #$20
	cmpi.b	#$08, d1			; CPX.b #$08
	bne	CODE_C371F8
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $32
	move.b	d0, $32(a5)
CODE_C371F8:
	rts			; RTS
CODE_C371F9:
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C3720F
	move.b	#$0A, d0			; LDA.b #$0A
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$13, d0			; LDA.b #$13
	jsr	CODE_C03205			; JSL.l CODE_C03205
	move.b	#$F0, d0			; LDA.b #$F0
	; STA.b $32
	move.b	d0, $32(a5)
	move.b	#$00, d0			; LDA.b #$00
	; STA.b $33
	move.b	d0, $33(a5)
CODE_C3720F:
	rts			; RTS
CODE_C37210:
	; REP.b #$20
	; DEC.b $32
	move.w	$32(a5), d3
	ror.w	#8, d3
	subq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, $32(a5)
	ror.w	#8, d3
	; SEP.b #$20
	bne	CODE_C37222
	move.b	#$0C, d0			; LDA.b #$0C
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$1D, d0			; LDA.b #$1D
	jsr	CODE_C2CE03			; JSL.l CODE_C2CE03
CODE_C37222:
	rts			; RTS
CODE_C37223:
	; LDA.w $00F2
	move.b	(W+$00F2).w, d0
	cmpi.b	#$02, d0			; CMP.b #$02
	bne	CODE_C3724C
	move.b	#$0E, d0			; LDA.b #$0E
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$9C, d0			; LDA.b #$9C
	; STA.w $0B95
	move.b	d0, (W+$0B95).w
	jsr	CODE_C30A2F			; JSL.l CODE_C30A2F
	jsr	CODE_C30EE7			; JSL.l CODE_C30EE7
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
	move.b	#$1C, d0			; LDA.b #$1C
	; LDX.w $0BB0
	move.b	(W+$0BB0).w, d1
	beq	CODE_C37248
	move.b	#$34, d0			; LDA.b #$34
CODE_C37248:
	jsr	CODE_C030B7			; JSL.l CODE_C030B7
CODE_C3724C:
	rts			; RTS
CODE_C37762:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C37771
	clr.b	$34(a5)			; STZ.b $34
	; LDA.b $0B
	move.b	$0B(a5), d0
	lsl.b	#1, d0			; ASL
	lsl.b	#1, d0			; ASL
	addq.b	#1, d0			; INC
	; STA.b $32
	move.b	d0, $32(a5)
	addq.b	#1, $03(a5)			; INC.b $03
CODE_C37771:
	jsr	CODE_C102CD			; JSL.l CODE_C102CD
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	; LDA.w $0BCA
	move.b	(W+$0BCA).w, d0
	bne	CODE_C3778F
	; REP.b #$10
	move.w	#$0C00, d1			; LDX.w #$0C00
	jsr	CODE_C30371			; JSL.l CODE_C30371
	; SEP.b #$10
	move	sr, d6			; flags live across SEP: preserved
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move	d6, ccr
	bcc	CODE_C3778F
	jsr	CODE_C30C85			; JSL.l CODE_C30C85
CODE_C3778F:
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C377D2
	; LDA.b $0B
	move.b	$0B(a5), d0
	bne	CODE_C377A9
	; LDA.b $34
	move.b	$34(a5), d0
	lsl.b	#1, d0			; ASL
	lsl.b	#1, d0			; ASL
	move.b	#$10, d3		; ADC.b #$10 (no CLC: carry = carry out of the 2nd ASL)
	addx.b	d3, d0
	; STA.b $32
	move.b	d0, $32(a5)
	jsr	CODE_C30000			; JSL.l CODE_C30000
	bra	CODE_C377CD
CODE_C377A9:
	; REP.b #$30
	; LDX.b $2C
	move.w	$2C(a5), d1
	ror.w	#8, d1
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; STA.w $0000
	ror.w	#8, d0
	move.w	d0, (W+$0000).w
	ror.w	#8, d0
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; STA.w $0002
	ror.w	#8, d0
	move.w	d0, (W+$0002).w
	ror.w	#8, d0
	; LDA.w $0005,x
	lea	(W).w, a0
	move.b	$06(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	$05(a0,d1.w), d0
	; STA.w $0004
	ror.w	#8, d0
	move.w	d0, (W+$0004).w
	ror.w	#8, d0
	; LDA.w $0008,x
	move.b	$09(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	$08(a0,d1.w), d0
	; STA.w $0006
	ror.w	#8, d0
	move.w	d0, (W+$0006).w
	ror.w	#8, d0
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $32
	move.b	d0, $32(a5)
	jsr	CODE_C30020			; JSL.l CODE_C30020
CODE_C377CD:
	jsr	CODE_C37B91			; JSR.w CODE_C37B91
	addq.b	#1, $34(a5)			; INC.b $34
CODE_C377D2:
	rts			; RTS
CODE_C3781F:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C37833
	; REP.b #$20
	move.w	#$FF80, d0			; LDA.w #$FF80
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	clr.w	$1A(a5)			; STZ.b $1A
	move.w	#$0060, d0			; LDA.w #$0060
	; STA.b $32
	ror.w	#8, d0
	move.w	d0, $32(a5)
	ror.w	#8, d0
	; INC.b $03
	move.b	$04(a5), d3
	lsl.w	#8, d3
	move.b	$03(a5), d3
	addq.w	#1, d3
	move.b	d3, $03(a5)
	ror.w	#8, d3
	move.b	d3, $04(a5)
	ror.w	#8, d3
CODE_C37833:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jsr	CODE_C10257			; JSL.l CODE_C10257
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C37857
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$03, d0			; AND.b #$03
	move.b	d0, d1			; TAX
	; LDA.w DATA_80C8A4,x
	lea	DATA_80C8A4, a1
	move.b	(a1,d1.w), d0
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $0F
	move.b	d0, $0F(a5)
	; REP.b #$20
	; INC.b $08
	move.w	$08(a5), d3
	ror.w	#8, d3
	addq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, $08(a5)
	ror.w	#8, d3
	; INC.b $08
	move.w	$08(a5), d3
	ror.w	#8, d3
	addq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, $08(a5)
	ror.w	#8, d3
	; SEP.b #$20
CODE_C37857:
	rts			; RTS
CODE_C37858:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C37879
	; REP.b #$20
	move.w	#$FF80, d0			; LDA.w #$FF80
	btst	#6, $14(a5)			; BIT.b $13
	beq	CODE_C37868
	move.w	#$0080, d0			; LDA.w #$0080
CODE_C37868:
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	clr.w	$1A(a5)			; STZ.b $1A
	; SEP.b #$20
	move.b	#$06, d0			; LDA.b #$06
	jsr	CODE_C37B86			; JSR.w CODE_C37B86
	move.b	#$60, d0			; LDA.b #$60
	; STA.b $32
	move.b	d0, $32(a5)
	addq.b	#1, $03(a5)			; INC.b $03
CODE_C37879:
	jsr	CODE_C10257			; JSL.l CODE_C10257
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	btst	#6, $14(a5)			; BIT.b $14
	beq	CODE_C3789C
	; REP.b #$30
	; LDX.b $2C
	move.w	$2C(a5), d1
	ror.w	#8, d1
	; LDA.w $0005,x
	lea	(W).w, a0
	move.b	$06(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	$05(a0,d1.w), d0
	; SEC
	subi.w	#$0030, d0			; SBC.w #$0030
	; CMP.b $05
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	cmp.w	d3, d0
	; SEP.b #$30
	move	sr, d6			; flags live across SEP: preserved
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move	d6, ccr
	bhs	CODE_C3789C
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
CODE_C3789C:
	jsr	CODE_C10301			; JSL.l CODE_C10301
	jsr	CODE_C37C22			; JSR.w CODE_C37C22
	beq	CODE_C378AB
	move.b	#$40, d0			; LDA.b #$40
	; EOR.b $14
	move.b	$14(a5), d3
	eor.b	d3, d0
	; STA.b $14
	move.b	d0, $14(a5)
CODE_C378AB:
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C378B5
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
CODE_C378B5:
	rts			; RTS
