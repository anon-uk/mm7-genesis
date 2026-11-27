; ---------------------------------------------------------------------------
; unit463: stub round-2 routines CODE_C148D1 .. CODE_C179CF (shards c1/c0). D = current object (a5), DB = $80.
; Entry widths follow the shard annotations / callers; see unit463.notes.md.
; ---------------------------------------------------------------------------

CODE_C148D1:
	subq.b	#1, $3C(a5)			; DEC.b $3C
	bne	CODE_C148F9
	move.b	#$0E, d0			; LDA.b #$0E
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$80, d0			; LDA.b #$80
	move.b	#$20, d1			; LDX.b #$20
	jsr	CODE_C008F4			; JSL.l CODE_C008F4
	move.b	#$15, d0			; LDA.b #$15
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	; REP.b #$20
	; DEC.b $08
	move.w	$08(a5), d3
	ror.w	#8, d3
	subq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, $08(a5)
	ror.w	#8, d3
	; DEC.b $08
	move.w	$08(a5), d3
	ror.w	#8, d3
	subq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, $08(a5)
	ror.w	#8, d3
	; SEP.b #$20
	jsr	CODE_C30A6F			; JSL.l CODE_C30A6F
	move.b	#$55, d0			; LDA.b #$55
	jsr	CODE_C03205			; JSL.l CODE_C03205
CODE_C148F9:
	rts			; RTS
CODE_C148FA:
	; LDA.b $17
	move.b	$17(a5), d0
	bpl	CODE_C1491C
	subq.b	#1, (W+$0BD8).w			; DEC.w $0BD8
	jsr	CODE_C10ED5			; JSL.l CODE_C10ED5
	; LDA.w $0C54
	move.b	(W+$0C54).w, d0
	cmpi.b	#$06, d0			; CMP.b #$06
	bne	CODE_C1490F
	clr.b	(W+$0C53).w			; STZ.w $0C53
CODE_C1490F:
	move.b	#$00, d2			; LDY.b #$00
	jsr	CODE_C03A3A			; JSL.l CODE_C03A3A
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
	addq.l	#4, sp				; PLA : PLA (A8) drops the JSR return address of the dispatcher
	rts			; RTS
CODE_C1491C:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	rts			; RTS
CODE_C149C3:
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	jsr	CODE_C14C89			; JSR.w CODE_C14C89
	move.b	#$03, d0			; LDA.b #$03
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $29
	move.b	d0, $29(a5)
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $39
	move.b	d0, $39(a5)
CODE_C149D8:
	jsr	CODE_C14E53			; JSR.w CODE_C14E53
	jsr	CODE_C14E48			; JSR.w CODE_C14E48
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	; LDA.b $17
	move.b	$17(a5), d0
	bpl	CODE_C149EA
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
CODE_C149EA:
	rts			; RTS
CODE_C149EB:
	jsr	CODE_C14E53			; JSR.w CODE_C14E53
	jsr	CODE_C14E48			; JSR.w CODE_C14E48
	jsr	CODE_C10A7E			; JSL.l CODE_C10A7E
	bcc	CODE_C14A0B
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$47, d0			; LDA.b #$47
	jsr	CODE_C03205			; JSL.l CODE_C03205
	move.b	#$04, d0			; LDA.b #$04
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	clr.b	$3A(a5)			; STZ.b $3A
	bra	CODE_C14A0C
CODE_C14A0B:
	rts			; RTS
CODE_C14A0C:
	; REP.b #$10
	; LDA.b $3A
	move.b	$3A(a5), d0
	beq	CODE_C14A17
	move.w	#$0000, d1			; LDX.w #$0000
	bra	CODE_C14A59
CODE_C14A17:
	move.w	#$A3DE, d1			; LDX.w #$A3DE
	btst	#6, $14(a5)			; BIT.b $14
	beq	CODE_C14A21
	move.w	#$A3DA, d1			; LDX.w #$A3DA
CODE_C14A21:
	btst	#6, (W+$0C14).w			; BIT.w $0C14
	beq	CODE_C14A28
	addq.w	#1, d1			; INX
	addq.w	#1, d1			; INX
CODE_C14A28:
	; LDY.w $0000,x with X = $A3DA..$A3E0 and DB=$80: ROM address $80:X
	moveq	#0, d3
	move.w	d1, d3
	lea	(SNESROM).l, a0
	adda.l	d3, a0
	move.b	1(a0), d2
	lsl.w	#8, d2
	move.b	(a0), d2
	; STY.b $18
	ror.w	#8, d2
	move.w	d2, $18(a5)
	ror.w	#8, d2
	move.w	#$0000, d1			; LDX.w #$0000
	; REP.b #$20
	; CLC
	; LDA.w $1DC8
	move.w	(W+$1DC8).w, d0
	ror.w	#8, d0
	addi.w	#$0010, d0			; ADC.w #$0010
	; CMP.b $08
	move.w	$08(a5), d3
	ror.w	#8, d3
	cmp.w	d3, d0
	; SEP.b #$20
	bhs	CODE_C14A4F
	; LDA.w $0C5A
	move.b	(W+$0C5A).w, d0
	btst	#0, d0			; BIT.b #$01
	bne	CODE_C14A4F
	; LDA.w $0C41
	move.b	(W+$0C41).w, d0
	btst	#3, d0			; BIT.b #$08
	beq	CODE_C14A4F
	move.w	#$0100, d1			; LDX.w #$0100
CODE_C14A4F:
	; LDA.w $0C41
	move.b	(W+$0C41).w, d0
	btst	#2, d0			; BIT.b #$04
	beq	CODE_C14A59
	move.w	#$FF00, d1			; LDX.w #$FF00
CODE_C14A59:
	; STX.b $1A
	ror.w	#8, d1
	move.w	d1, $1A(a5)
	ror.w	#8, d1
	; SEP.b #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	clr.b	$3A(a5)			; STZ.b $3A
	; LDA.w $0BC0
	move.b	(W+$0BC0).w, d0
	bne	CODE_C14A6C
	jsr	CODE_C10257			; JSL.l CODE_C10257
	jsr	CODE_C10270			; JSL.l CODE_C10270
CODE_C14A6C:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jsr	CODE_C10301			; JSL.l CODE_C10301
	; LDA.w $0C49
	move.b	(W+$0C49).w, d0
	bne	CODE_C14A8E
	; REP.b #$20
	move.w	#$A364, d0			; LDA.w #DATA_80A364
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	jsr	CODE_C10A7E			; JSL.l CODE_C10A7E
	move	sr, d7
	move.w	#$A35B, d0			; LDA.w #DATA_80A35B
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	move.w	#$0004, d0			; LDA.w #$0004
	move	d7, ccr		; restore saved flags
	bcs	CODE_C14A95
CODE_C14A8E:
	; REP.b #$20
	; INC.b $3A
	move.w	$3A(a5), d3
	ror.w	#8, d3
	addq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, $3A(a5)
	ror.w	#8, d3
	move.w	#$0002, d0			; LDA.w #$0002
CODE_C14A95:
	; STA.w $0000
	ror.w	#8, d0
	move.w	d0, (W+$0000).w
	ror.w	#8, d0
	; LDA.w $0B98
	move.w	(W+$0B98).w, d0
	ror.w	#8, d0
	andi.w	#$7FFF, d0			; AND.w #$7FFF
	; SEC
	; SBC.w $0000
	move.w	(W+$0000).w, d3
	ror.w	#8, d3
	sub.w	d3, d0
	cmpi.w	#$0100, d0			; CMP.w #$0100
	bhs	CODE_C14AAA
	move.w	#$0000, d0			; LDA.w #$0000
CODE_C14AAA:
	ori.w	#$8000, d0			; ORA.w #$8000
	; STA.w $0B98
	ror.w	#8, d0
	move.w	d0, (W+$0B98).w
	ror.w	#8, d0
	cmpi.w	#$8000, d0			; CMP.w #$8000
	; SEP.b #$20
	bne.s	CODE_C14AB5_sk
	jmp	CODE_C14AD1
CODE_C14AB5_sk:
	; LDA.w $0C02
	move.b	(W+$0C02).w, d0
	cmpi.b	#$1A, d0			; CMP.b #$1A
	bne.s	CODE_C14ABC_sk
	jmp	CODE_C14AD1
CODE_C14ABC_sk:
	cmpi.b	#$1C, d0			; CMP.b #$1C
	bne.s	CODE_C14AC0_sk
	jmp	CODE_C14AD1
CODE_C14AC0_sk:
	cmpi.b	#$30, d0			; CMP.b #$30
	bne.s	CODE_C14AC4_sk
	jmp	CODE_C14AD1
CODE_C14AC4_sk:
	; LDA.w $0C53
	move.b	(W+$0C53).w, d0
	beq.s	CODE_C14AC9_sk
	jmp	CODE_C14AD1
CODE_C14AC9_sk:
	; LDA.b $25
	move.b	$25(a5), d0
	move.b	d0, d3			; BIT.b #$0C
	andi.b	#$0C, d3
	bne.s	CODE_C14ACF_sk
	jmp	CODE_C14AD9
CODE_C14ACF_sk:
	jmp	CODE_C14AD1			; falls into omitted/ported block
CODE_C14B17:
	jsr	CODE_C14E53			; JSR.w CODE_C14E53
	jsr	CODE_C14E48			; JSR.w CODE_C14E48
	jsr	CODE_C14E6D			; JSR.w CODE_C14E6D
	move.b	#$01, d1			; LDX.b #$01
	jsr	CODE_C14E96			; JSR.w CODE_C14E96
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	; LDA.b $38
	move.b	$38(a5), d0
	cmpi.b	#$08, d0			; CMP.b #$08
	bne	CODE_C14B4F
	clr.b	$38(a5)			; STZ.b $38
	jsr	CODE_C14C46			; JSR.w CODE_C14C46
	bcs	CODE_C14B3D
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
	rts			; RTS
CODE_C14B3D:
	jsr	CODE_C14C8C			; JSR.w CODE_C14C8C
	bcs	CODE_C14B49
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
	rts			; RTS
CODE_C14B49:
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
CODE_C14B4F:
	rts			; RTS
CODE_C14B50:
	jsr	CODE_C14E53			; JSR.w CODE_C14E53
	jsr	CODE_C14E48			; JSR.w CODE_C14E48
	jsr	CODE_C14E6D			; JSR.w CODE_C14E6D
	move.b	#$03, d1			; LDX.b #$03
	jsr	CODE_C14E96			; JSR.w CODE_C14E96
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	rts			; RTS
CODE_C14B63:
	; LDX.b $03
	move.b	$03(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C14B71,x)
	add.w	d3, d3
	lea	DATA_C14B71_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	jsr	CODE_C14E53			; JSR.w CODE_C14E53
	jsr	CODE_C14E48			; JSR.w CODE_C14E48
	jmp	CODE_C14E6D
CODE_C14C2B:
	move.b	#$02, d1			; LDX.b #$02
	jsr	CODE_C14E96			; JSR.w CODE_C14E96
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	; LDA.b $38
	move.b	$38(a5), d0
	cmpi.b	#$13, d0			; CMP.b #$13
	blo	CODE_C14C3D
	jmp	CODE_C14AD1
CODE_C14C3D:
	jsr	CODE_C14E53			; JSR.w CODE_C14E53
	jsr	CODE_C14E48			; JSR.w CODE_C14E48
	jmp	CODE_C14E6D
CODE_C16F04:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C16F0A,x)
	add.w	d3, d3
	lea	DATA_C16F0A_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	rts			; RTL
CODE_C170E0:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C170E6,x)
	add.w	d3, d3
	lea	DATA_C170E6_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	rts			; RTL
CODE_C17130:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C17136,x)
	add.w	d3, d3
	lea	DATA_C17136_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	rts			; RTL
CODE_C171B3:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C171B9,x)
	add.w	d3, d3
	lea	DATA_C171B9_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	rts			; RTL
CODE_C1723D:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C17243,x)
	add.w	d3, d3
	lea	DATA_C17243_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	rts			; RTL
CODE_C17881:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C17887,x)
	add.w	d3, d3
	lea	DATA_C17887_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	rts			; RTL
CODE_C17938:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C1793E,x)
	add.w	d3, d3
	lea	DATA_C1793E_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	rts			; RTL
CODE_C179CF:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C179D5,x)
	add.w	d3, d3
	lea	DATA_C179D5_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	rts			; RTL
	even
DATA_C14B71_68k:
	dc.l	CODE_C14B7B
	dc.l	CODE_C14B91
	dc.l	CODE_C14BC8
	dc.l	CODE_C14BFF
	dc.l	CODE_C14C1F
	even
DATA_C16F0A_68k:
	dc.l	CODE_C16F2D
	dc.l	CODE_C16F64
	dc.l	CODE_C1704B
	even
DATA_C170E6_68k:
	dc.l	CODE_C170EA
	dc.l	CODE_C17119
	even
DATA_C17136_68k:
	dc.l	CODE_C1713A
	dc.l	CODE_C1715F
	even
DATA_C171B9_68k:
	dc.l	CODE_C171BD
	dc.l	CODE_C171F4
	even
DATA_C17243_68k:
	dc.l	CODE_C17247
	dc.l	CODE_C17271
	even
DATA_C17887_68k:
	dc.l	CODE_C17891
	dc.l	CODE_C178A7
	dc.l	CODE_C178C1
	dc.l	CODE_C178FF
	dc.l	CODE_C17915
	even
DATA_C1793E_68k:
	dc.l	CODE_C17948
	dc.l	CODE_C1795F
	dc.l	CODE_C17986
	dc.l	CODE_C17993
	dc.l	CODE_C179B5
	even
DATA_C179D5_68k:
	dc.l	CODE_C179E1
	dc.l	CODE_C17A14
	dc.l	CODE_C17A4F
	dc.l	CODE_C17A82
	dc.l	CODE_C17AB7
	dc.l	CODE_C17AF3
