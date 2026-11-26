; ---------------------------------------------------------------------------
; unit606: Bank $C2 routines CODE_C2EE4A .. CODE_C2F00F (shard c2b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit606.notes.md.
; ---------------------------------------------------------------------------

CODE_C2EE4A:
	move	(sp)+, ccr			; PLP
	rts			; RTS
CODE_C2EE4C:
	move	sr, -(sp)			; PHP
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C2EE54,x)
	add.w	d3, d3
	lea	DATA_C2EE54_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	move	(sp)+, ccr			; PLP
	rts			; RTS
CODE_C2EE5E:
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C2EE69
	move.b	#$80, d0			; LDA.b #$80
	; STA.b $32
	move.b	d0, $32(a5)
	jsr	CODE_C2EE6A			; JSR.w CODE_C2EE6A
CODE_C2EE69:
	rts			; RTS
CODE_C2EE6A:
	move	sr, -(sp)			; PHP
	jsr	CODE_C10893			; JSL.l CODE_C10893
	bne	CODE_C2EE93
	; REP.b #$30
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; STA.w $0005,x
	lea	(W).w, a0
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
	; SEP.b #$20
	move.b	#$01, d0			; LDA.b #$01
	; STA.w $0000,x
	move.b	d0, $00(a0,d1.w)
	; LDA.b $0B
	move.b	$0B(a5), d0
	ori.b	#$80, d0			; ORA.b #$80
	; STA.w $000B,x
	move.b	d0, $0B(a0,d1.w)
	; LDA.b $0A
	move.b	$0A(a5), d0
	; STA.w $000A,x
	move.b	d0, $0A(a0,d1.w)
	move	(sp)+, ccr			; PLP
	andi	#$EE, ccr			; CLC
	rts			; RTS
CODE_C2EE93:
	move	(sp)+, ccr			; PLP
	ori	#$11, ccr			; SEC
	rts			; RTS
CODE_C2EE96:
	jsr	CODE_C10270			; JSL.l CODE_C10270
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C2EEA6
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$20, d0			; LDA.b #$20
	; TSB.b $14
	or.b	d0, $14(a5)
CODE_C2EEA6:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	bra	CODE_C2EEFA
CODE_C2EEAD:
	; LDA.b $32
	move.b	$32(a5), d0
	beq	CODE_C2EEBF
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C2EEBF
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
CODE_C2EEBF:
	jsr	CODE_C10257			; JSL.l CODE_C10257
	jsr	CODE_C2EF01			; JSR.w CODE_C2EF01
	bcs	CODE_C2EEE0
	jsr	CODE_C2EF2D			; JSR.w CODE_C2EF2D
	bcc	CODE_C2EEE0
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $32
	move.b	d0, $32(a5)
	move.b	#$01, d0			; LDA.b #$01
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	jsr	CODE_C2EF8F			; JSR.w CODE_C2EF8F
	bra	CODE_C2EEE4
CODE_C2EEE0:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
CODE_C2EEE4:
	bra	CODE_C2EEFA
CODE_C2EEE7:
	jsr	CODE_C10270			; JSL.l CODE_C10270
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C2EEF3
	addq.b	#1, $01(a5)			; INC.b $01
	addq.b	#1, $01(a5)			; INC.b $01
CODE_C2EEF3:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	bra	CODE_C2EEFA
CODE_C2EEFA:
	move	sr, -(sp)			; PHP
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	move	(sp)+, ccr			; PLP
	rts			; RTS
CODE_C2EF01:
	move	sr, -(sp)			; PHP
	; REP.b #$20
	; SEP.b #$10
	; LDX.b $33
	move.b	$33(a5), d1
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; CMP.l DATA_C2EDD6,x
	lea	DATA_C2EDD6, a1
	move.b	1(a1,d1.w), d3
	lsl.w	#8, d3
	move.b	(a1,d1.w), d3
	cmp.w	d3, d0
	bmi	CODE_C2EF13
	move	(sp)+, ccr			; PLP
	andi	#$EE, ccr			; CLC
	rts			; RTS
CODE_C2EF13:
	; LDA.l DATA_C2EDD6,x
	lea	DATA_C2EDD6, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $32
	move.b	d0, $32(a5)
	; REP.b #$20
	move.w	#$0100, d0			; LDA.w #$0100
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	move	(sp)+, ccr			; PLP
	ori	#$11, ccr			; SEC
	rts			; RTS
CODE_C2EF2D:
	move	sr, -(sp)			; PHP
	; REP.b #$30
	; LDA.b $13
	move.b	$14(a5), d0
	lsl.w	#8, d0
	move.b	$13(a5), d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	lsl.w	#1, d0			; ASL
	; STA.b $34
	ror.w	#8, d0
	move.w	d0, $34(a5)
	ror.w	#8, d0
	move.w	d0, d1			; TAX
	; LDA.l DATA_C2EFB9,x
	lea	DATA_C2EFB9, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	jsr	CODE_C2EF69			; JSR.w CODE_C2EF69
	bcc	CODE_C2EF4A
	jsr	CODE_C10A4A			; JSL.l CODE_C10A4A
	bra	CODE_C2EF5D
CODE_C2EF4A:
	; SEP.b #$20
	; LDA.b $39
	move.b	$39(a5), d0
	beq	CODE_C2EF54
	subq.b	#1, $39(a5)			; DEC.b $39
	bra	CODE_C2EF5D
CODE_C2EF54:
	move.w	#$0C00, d1			; LDX.w #$0C00
	jsr	CODE_C30371			; JSL.l CODE_C30371
	bcs	CODE_C2EF60
CODE_C2EF5D:
	move	(sp)+, ccr			; PLP
	andi	#$EE, ccr			; CLC
	rts			; RTS
CODE_C2EF60:
	; SEP.b #$20
	move.b	#$10, d0			; LDA.b #$10
	; STA.b $39
	move.b	d0, $39(a5)
	move	(sp)+, ccr			; PLP
	ori	#$11, ccr			; SEC
	rts			; RTS
CODE_C2EF69:
	move	sr, -(sp)			; PHP
	; REP.b #$20
	move.w	#$000E, d0			; LDA.w #$000E
	; STA.w $0002
	ror.w	#8, d0
	move.w	d0, (W+$0002).w
	ror.w	#8, d0
	lsl.w	#1, d0			; ASL
	; STA.w $0004
	ror.w	#8, d0
	move.w	d0, (W+$0004).w
	ror.w	#8, d0
	; LDA.w $0C05
	move.b	(W+$0C06).w, d0
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	; SEC
	; SBC.b $05
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	sub.w	d3, d0
	; CLC
	; ADC.w $0002
	move.w	(W+$0002).w, d3
	ror.w	#8, d3
	add.w	d3, d0
	bmi	CODE_C2EF8C
	; CMP.w $0004
	move.w	(W+$0004).w, d3
	ror.w	#8, d3
	cmp.w	d3, d0
	beq	CODE_C2EF89
	bhs	CODE_C2EF8C
CODE_C2EF89:
	move	(sp)+, ccr			; PLP
	ori	#$11, ccr			; SEC
	rts			; RTS
CODE_C2EF8C:
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move	(sp)+, ccr			; PLP
	andi	#$EE, ccr			; CLC
	rts			; RTS
CODE_C2EF8F:
	move	sr, -(sp)			; PHP
	; REP.b #$30
	; LDA.w $0C05
	move.b	(W+$0C06).w, d0
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	; CMP.b $05
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	cmp.w	d3, d0
	bpl	CODE_C2EFA1
	move.w	#$0000, d1			; LDX.w #$0000
	move.w	#$00FD, d2			; LDY.w #$00FD
	bra	CODE_C2EFA7
CODE_C2EFA1:
	move.w	#$0000, d1			; LDX.w #$0000
	move.w	#$0003, d2			; LDY.w #$0003
CODE_C2EFA7:
	jsr	CODE_C30D9E			; JSL.l CODE_C30D9E
	move	(sp)+, ccr			; PLP
	rts			; RTS
CODE_C2EFAD:
	addq.b	#1, $01(a5)			; INC.b $01
	addq.b	#1, $01(a5)			; INC.b $01
	clr.b	$02(a5)			; STZ.b $02
	rts			; RTS
CODE_C2EFB4:
	jsr	CODE_C108DE			; JSL.l CODE_C108DE
	rts			; RTS
CODE_C2EFC3:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C2EFD3,x)
	add.w	d3, d3
	lea	DATA_C2EFD3_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	addq.b	#1, $2F(a5)			; INC.b $2F
	rts			; RTS
CODE_C2EFDD:
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $35
	move.b	d0, $35(a5)
	jsr	CODE_C3024A			; JSL.l CODE_C3024A
	clr.b	$34(a5)			; STZ.b $34
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $0F
	move.b	d0, $0F(a5)
	; LDA.b $14
	move.b	$14(a5), d0
	; CLC
	addi.b	#$02, d0			; ADC.b #$02
	; STA.b $14
	move.b	d0, $14(a5)
	; REP.b #$30
	clr.w	$32(a5)			; STZ.b $32
	move.w	#$BA2C, d0			; LDA.w #DATA_80BA2C
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	move.w	#$0000, d1			; LDX.w #$0000
CODE_C2F004:
	lea	(W+$0BE8).w, a1
	clr.b	(a1,d1.w)			; STZ.w $0BE8,x
	clr.b	1(a1,d1.w)
	addq.w	#1, d1			; INX
	addq.w	#1, d1			; INX
	cmpi.w	#$0008, d1			; CPX.w #$0008
	blo	CODE_C2F004
	rts			; RTS
CODE_C2F00F:
	; LDA.w $0BC7
	move.b	(W+$0BC7).w, d0
	cmpi.b	#$02, d0			; CMP.b #$02
	beq.s	CODE_C2F014_sk
	jmp	CODE_C2F049
CODE_C2F014_sk:
	clr.b	$2F(a5)			; STZ.b $2F
	jsr	CODE_C30450			; JSL.l CODE_C30450
	bne.s	CODE_C2F01C_sk
	jmp	CODE_C2F049
CODE_C2F01C_sk:
	move.b	#$01, d0			; LDA.b #$01
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	addq.b	#1, $01(a5)			; INC.b $01
	addq.b	#1, $01(a5)			; INC.b $01
	move.b	#$7F, d0			; LDA.b #$7F
	; STA.b $2E
	move.b	d0, $2E(a5)
	; REP.b #$10
	; LDX.w $0BDF
	move.b	(W+$0BE0).w, d1
	lsl.w	#8, d1
	move.b	(W+$0BDF).w, d1
	; LDA.w $0014,x
	lea	(W).w, a0
	move.b	$14(a0,d1.w), d0
	; STA.b $36
	move.b	d0, $36(a5)
	; LDX.b $32
	move.w	$32(a5), d1
	ror.w	#8, d1
	beq.s	CODE_C2F038_sk
	jmp	CODE_C2F043
CODE_C2F038_sk:
	; LDA.b $14
	move.b	$14(a5), d0
	; SEC
	subi.b	#$02, d0			; SBC.b #$02
	; STA.b $14
	move.b	d0, $14(a5)
	jmp	CODE_C2F049
	even
DATA_C2EE54_68k:
	dc.l	CODE_C2EE96
	dc.l	CODE_C2EEBF
	dc.l	CODE_C2EEAD
	dc.l	CODE_C2EEE7
	dc.l	CODE_C2EE5E
	even
DATA_C2EFD3_68k:
	dc.l	CODE_C2EFDD
	dc.l	CODE_C2F00F
	dc.l	CODE_C2F062
	dc.l	CODE_C2F0B5
	dc.l	CODE_C2F0CA
