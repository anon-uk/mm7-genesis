; ---------------------------------------------------------------------------
; unit602: Bank $C2 routines CODE_C2DF08 .. CODE_C2E0CC (shard c2b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit602.notes.md.
; ---------------------------------------------------------------------------

CODE_C2DF08:
	; LDA.w $0005,x
	lea	(W).w, a0
	move.b	$06(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	$05(a0,d1.w), d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; LDA.w $0008,x
	move.b	$09(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	$08(a0,d1.w), d0
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	; SEP.b #$20
	; LDA.w $003F,x
	move.b	$3F(a0,d1.w), d0
	beq	CODE_C2DF23
	; CMP.b $3F
	cmp.b	$3F(a5), d0
	beq	CODE_C2DF23
	move.b	#$32, d0			; LDA.b #$32
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
CODE_C2DF23:
	; LDA.w $003F,x
	lea	(W).w, a0
	move.b	$3F(a0,d1.w), d0
	; STA.b $3F
	move.b	d0, $3F(a5)
	bne	CODE_C2DF2B
	rts			; RTS
CODE_C2DF2B:
	move.b	#$40, d0			; LDA.b #$40
	; TRB.b $14
	move.b	d0, d5
	not.b	d5
	and.b	d5, $14(a5)
	; AND.w $0014,x
	lea	(W).w, a0
	and.b	$14(a0,d1.w), d0
	; TSB.b $14
	or.b	d0, $14(a5)
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	bra	CODE_C2E0A7
CODE_C2DF3B:
	move	sr, -(sp)			; PHP
	; SEP.b #$30
	move.b	#$1E, d0			; LDA.b #$1E
	move.b	#$02, d1			; LDX.b #$02
	jsr	CODE_C0265B			; JSL.l CODE_C0265B
	move.b	#$31, d0			; LDA.b #$31
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
	move	(sp)+, ccr			; PLP
	rts			; RTS
CODE_C2DF4E:
	move	sr, -(sp)			; PHP
	; REP.b #$20
	; LDA.w $1DC5
	move.b	(W+$1DC6).w, d0
	lsl.w	#8, d0
	move.b	(W+$1DC5).w, d0
	; CLC
	addi.w	#$0010, d0			; ADC.w #$0010
	; STA.w $0006
	ror.w	#8, d0
	move.w	d0, (W+$0006).w
	ror.w	#8, d0
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	tst.w	d0
	; STA.w $0008
	ror.w	#8, d0
	move.w	d0, (W+$0008).w
	ror.w	#8, d0
	bra	CODE_C2DF70
CODE_C2DF62:
	move	sr, -(sp)			; PHP
	; REP.b #$20
	; LDA.w $0C05
	move.b	(W+$0C06).w, d0
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	; STA.w $0006
	ror.w	#8, d0
	move.w	d0, (W+$0006).w
	ror.w	#8, d0
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; STA.w $0008
	ror.w	#8, d0
	move.w	d0, (W+$0008).w
	ror.w	#8, d0
CODE_C2DF70:
	clr.w	$36(a5)			; STZ.b $36
	move.w	#$0030, d0			; LDA.w #$0030
	jsr	CODE_C2DFC6			; JSR.w CODE_C2DFC6
	bcs	CODE_C2DF90
	; INC.b $36
	move.w	$36(a5), d3
	ror.w	#8, d3
	addq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, $36(a5)
	ror.w	#8, d3
	move.w	#$0060, d0			; LDA.w #$0060
	jsr	CODE_C2DFC6			; JSR.w CODE_C2DFC6
	bcs	CODE_C2DF90
	; INC.b $36
	move.w	$36(a5), d3
	ror.w	#8, d3
	addq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, $36(a5)
	ror.w	#8, d3
	move.w	#$00A0, d0			; LDA.w #$00A0
	jsr	CODE_C2DFC6			; JSR.w CODE_C2DFC6
	bcs	CODE_C2DF90
	; INC.b $36
	move.w	$36(a5), d3
	ror.w	#8, d3
	addq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, $36(a5)
	ror.w	#8, d3
CODE_C2DF90:
	; LDA.b $36
	move.w	$36(a5), d0
	ror.w	#8, d0
	lsl.w	#1, d0			; ASL
	lsl.w	#1, d0			; ASL
	move.b	d0, d1			; TAX
	; LDA.l DATA_C2DFA6,x
	lea	DATA_C2DFA6, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	; LDA.l DATA_C2DFA6+$02,x
	lea	DATA_C2DFA6+2, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	jsr	CODE_C2DFF8			; JSR.w CODE_C2DFF8
	move	(sp)+, ccr			; PLP
	rts			; RTS
CODE_C2DFB6:
	move	sr, -(sp)			; PHP
	; SEP.b #$20
	move.b	#$01, d0			; LDA.b #$01
	; AND.b $39
	and.b	$39(a5), d0
	beq	CODE_C2DFC4
	; TRB.b $39
	move.b	d0, d5
	not.b	d5
	and.b	d5, $39(a5)
	jsr	CODE_C2D987			; JSR.w CODE_C2D987
CODE_C2DFC4:
	move	(sp)+, ccr			; PLP
	rts			; RTS
CODE_C2DFC6:
	move	sr, -(sp)			; PHP
	; REP.b #$20
	; STA.w $0002
	ror.w	#8, d0
	move.w	d0, (W+$0002).w
	ror.w	#8, d0
	lsl.w	#1, d0			; ASL
	; STA.w $0004
	ror.w	#8, d0
	move.w	d0, (W+$0004).w
	ror.w	#8, d0
	; LDA.w $0006
	move.w	(W+$0006).w, d0
	ror.w	#8, d0
	; SEC
	; SBC.w $0008
	move.w	(W+$0008).w, d3
	ror.w	#8, d3
	sub.w	d3, d0
	; CLC
	; ADC.w $0002
	move.w	(W+$0002).w, d3
	ror.w	#8, d3
	add.w	d3, d0
	bmi	CODE_C2DFE7
	; CMP.w $0004
	move.w	(W+$0004).w, d3
	ror.w	#8, d3
	cmp.w	d3, d0
	beq	CODE_C2DFE4
	bhs	CODE_C2DFE7
CODE_C2DFE4:
	move	(sp)+, ccr			; PLP
	ori	#$11, ccr			; SEC
	rts			; RTS
CODE_C2DFE7:
	move	(sp)+, ccr			; PLP
	andi	#$EE, ccr			; CLC
	rts			; RTS
CODE_C2DFEA:
	move	sr, -(sp)			; PHP
	; SEP.b #$20
	; LDA.b $25
	move.b	$25(a5), d0
	move.b	d0, d3			; BIT.b #$0C
	andi.b	#$0C, d3
	bne	CODE_C2DFF6
	move	(sp)+, ccr			; PLP
	andi	#$EE, ccr			; CLC
	rts			; RTS
CODE_C2DFF6:
	bra	CODE_C2DFF9
CODE_C2DFF8:
	move	sr, -(sp)			; PHP
CODE_C2DFF9:
	; REP.b #$20
	; LDA.b $14
	move.w	$14(a5), d0
	ror.w	#8, d0
	btst	#6, d0			; BIT.w #$0040
	beq	CODE_C2E00A
	; LDA.b $18
	move.w	$18(a5), d0
	ror.w	#8, d0
	eori.w	#$FFFF, d0			; EOR.w #$FFFF
	addq.w	#1, d0			; INC
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
CODE_C2E00A:
	move	(sp)+, ccr			; PLP
	ori	#$11, ccr			; SEC
	rts			; RTS
CODE_C2E00D:
	move	sr, -(sp)			; PHP
	; REP.b #$20
	; LDA.b $1C
	move.w	$1C(a5), d0
	ror.w	#8, d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	btst	#7, d0			; BIT.w #$0080
	beq	CODE_C2E01D
	ori.w	#$FF00, d0			; ORA.w #$FF00
CODE_C2E01D:
	; STA.w $0002
	ror.w	#8, d0
	move.w	d0, (W+$0002).w
	ror.w	#8, d0
	; LDA.b $1A
	move.w	$1A(a5), d0
	ror.w	#8, d0
	; CLC
	; ADC.w $0002
	move.w	(W+$0002).w, d3
	ror.w	#8, d3
	add.w	d3, d0
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	bpl	CODE_C2E034
	cmpi.w	#$F900, d0			; CMP.w #$F900
	bhs	CODE_C2E034
	move.w	#$F900, d0			; LDA.w #$F900
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
CODE_C2E034:
	jsr	CODE_C102CD			; JSL.l CODE_C102CD
	move	(sp)+, ccr			; PLP
	rts			; RTS
CODE_C2E03A:
	move	sr, -(sp)			; PHP
	; SEP.b #$30
	; LDA.b $35
	move.b	$35(a5), d0
	; TSB.b $14
	or.b	d0, $14(a5)
	jsr	CODE_C2E0BA			; JSR.w CODE_C2E0BA
	beq	CODE_C2E092
	bcs	CODE_C2E092
	bpl	CODE_C2E056
	move.b	#$B4, d0			; LDA.b #$B4
	; STA.b $3A
	move.b	d0, $3A(a5)
	move.b	#$2C, d0			; LDA.b #$2C
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$3F(a5)			; STZ.b $3F
	bra	CODE_C2E0A8
CODE_C2E056:
	move.b	#$10, d0			; LDA.b #$10
	; STA.b $34
	move.b	d0, $34(a5)
	; LDA.b $38
	move.b	$38(a5), d0
	bpl	CODE_C2E092
	; LDA.b $02
	move.b	$02(a5), d0
	lsr.b	#1, d0			; LSR
	move.b	d0, d1			; TAX
	; LDA.l DATA_C2D960,x
	lea	DATA_C2D960, a1
	move.b	(a1,d1.w), d0
	cmpi.b	#$00, d0			; CMP.b #$00
	bne	CODE_C2E072
	move.b	#$0C, d0			; LDA.b #$0C
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	bra	CODE_C2E092
CODE_C2E072:
	cmpi.b	#$03, d0			; CMP.b #$03
	bne	CODE_C2E083
	; LDA.b $02
	move.b	$02(a5), d0
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$4A, d0			; LDA.b #$4A
	; STA.b $02
	move.b	d0, $02(a5)
	jsr	CODE_C2D987			; JSR.w CODE_C2D987
	bra	CODE_C2E092
CODE_C2E083:
	cmpi.b	#$04, d0			; CMP.b #$04
	bne	CODE_C2E092
	; LDA.b $02
	move.b	$02(a5), d0
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$4C, d0			; LDA.b #$4C
	; STA.b $02
	move.b	d0, $02(a5)
	jsr	CODE_C2D987			; JSR.w CODE_C2D987
CODE_C2E092:
	; LDA.b $34
	move.b	$34(a5), d0
	andi.b	#$01, d0			; AND.b #$01
	bne	CODE_C2E09A
	bra	CODE_C2E0A2
CODE_C2E09A:
	; LDA.b $38
	move.b	$38(a5), d0
	bmi	CODE_C2E0A2
	move.b	#$0E, d0			; LDA.b #$0E
	; TRB.b $14
	move.b	d0, d5
	not.b	d5
	and.b	d5, $14(a5)
CODE_C2E0A2:
	jsr	CODE_C2E14C			; JSR.w CODE_C2E14C
	bra	CODE_C2E0A8
CODE_C2E0A7:
	move	sr, -(sp)			; PHP
CODE_C2E0A8:
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	jsr	CODE_C100F0			; JSL.l CODE_C100F0
	bcc	CODE_C2E0B8
	; SEP.b #$20
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $01
	move.b	d0, $01(a5)
CODE_C2E0B8:
	move	(sp)+, ccr			; PLP
	rts			; RTS
CODE_C2E0BA:
	; SEP.b #$30
	; LDA.b $34
	move.b	$34(a5), d0
	beq	CODE_C2E0CC
	subq.b	#1, $34(a5)			; DEC.b $34
	beq.s	CODE_C2E0C2_sk
	jmp	CODE_C2E101
CODE_C2E0C2_sk:
	clr.b	$38(a5)			; STZ.b $38
	move.b	#$01, d0			; LDA.b #$01
	; TSB.b $39
	or.b	d0, $39(a5)
	jmp	CODE_C2E101
CODE_C2E0CC:
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $30
	move.b	d0, $30(a5)
	move.b	#$03, d0			; LDA.b #$03
	jsr	CODE_C2E16B			; JSR.w CODE_C2E16B
	move	sr, d7
	; STA.b $36
	move.b	d0, $36(a5)
	move	d7, ccr		; restore saved flags
	bcc.s	CODE_C2E0D7_sk
	jmp	CODE_C2E101
CODE_C2E0D7_sk:
	ori.b	#$00, d0			; ORA.b #$00
	bpl.s	CODE_C2E0DB_sk
	jmp	CODE_C2E0E9
CODE_C2E0DB_sk:
	; LDA.b $32
	move.b	$32(a5), d0
	; STA.b $2E
	move.b	d0, $2E(a5)
	jsr	CODE_C30450			; JSL.l CODE_C30450
	bne.s	CODE_C2E0E5_sk
	jmp	CODE_C2E101
CODE_C2E0E5_sk:
	jmp	CODE_C2E132
