; ---------------------------------------------------------------------------
; unit605: Bank $C2 routines CODE_C2EAFD .. CODE_C2EE20 (shard c2b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit605.notes.md.
; ---------------------------------------------------------------------------

CODE_C2EAFD:
	jsr	CODE_C2EB90			; JSR.w CODE_C2EB90
	beq.s	CODE_C2EB00_sk
	jmp	CODE_C2EA9C
CODE_C2EB00_sk:
	; LDA.b $14
	move.b	$14(a5), d0
	andi.b	#$F1, d0			; AND.b #$F1
	ori.b	#$02, d0			; ORA.b #$02
	; STA.b $14
	move.b	d0, $14(a5)
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$3C, d0			; LDA.b #$3C
	; STA.b $3E
	move.b	d0, $3E(a5)
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $33
	move.b	d0, $33(a5)
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $34
	move.b	d0, $34(a5)
	jmp	CODE_C2EBA1
CODE_C2EB23:
	move.b	#$02, d0			; LDA.b #$02
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$18, d0			; LDA.b #$18
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$1A(a5)			; STZ.b $1A
	clr.b	$1B(a5)			; STZ.b $1B
	clr.b	$18(a5)			; STZ.b $18
	clr.b	$19(a5)			; STZ.b $19
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $1C
	move.b	d0, $1C(a5)
	move.b	#$0C, d0			; LDA.b #$0C
	; STA.b $34
	move.b	d0, $34(a5)
	rts			; RTS
CODE_C2EB3E:
	jsr	CODE_C2E9AF			; JSR.w CODE_C2E9AF
	; LDA.b $02
	move.b	$02(a5), d0
	cmpi.b	#$04, d0			; CMP.b #$04
	bne	CODE_C2EB4E
	move.b	#$1A, d0			; LDA.b #$1A
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	(W+$00BD).w			; STZ.w $00BD
CODE_C2EB4E:
	rts			; RTS
CODE_C2EB4F:
	; LDA.b $17
	move.b	$17(a5), d0
	bpl	CODE_C2EB5D
	move.b	#$03, d0			; LDA.b #$03
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$12, d0			; LDA.b #$12
	; STA.b $02
	move.b	d0, $02(a5)
CODE_C2EB5D:
	rts			; RTS
CODE_C2EB5E:
	rts			; RTS
CODE_C2EB5F:
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3			; JMP.w (DATA_C2EB64,x)
	add.w	d3, d3
	lea	DATA_C2EB64_68k, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C2EB68:
	; LDA.b $32
	move.b	$32(a5), d0
	; STA.w $0000
	move.b	d0, (W+$0000).w
	jsr	CODE_C2108C			; JSL.l CODE_C2108C
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$03, d0			; LDA.b #$03
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	jsr	CODE_C03A99			; JSL.l CODE_C03A99
	clr.b	(W+$00BD).w			; STZ.w $00BD
	clr.b	(W+$00BE).w			; STZ.w $00BE
	clr.b	(W+$00BF).w			; STZ.w $00BF
	clr.b	(W+$00C0).w			; STZ.w $00C0
	clr.b	(W+$0BE8).w			; STZ.w $0BE8
	rts			; RTS
CODE_C2EB8F:
	rts			; RTS
CODE_C2EC98:
	move.b	#$04, d2			; LDY.b #$04
CODE_C2EC9A:
	jsr	CODE_C108C5			; JSL.l CODE_C108C5
	bne	CODE_C2ECD9
	move.b	#$12, d0			; LDA.b #$12
	; STA.w $000A,x
	lea	(W).w, a0
	move.b	d0, $0A(a0,d1.w)
	addq.b	#1, $00(a0,d1.w)			; INC.w $0000,x
	move.b	#$6F, d0			; LDA.b #$6F
	; STA.w $0012,x
	move.b	d0, $12(a0,d1.w)
	move.b	#$06, d0			; LDA.b #$06
	; STA.w $000F,x
	move.b	d0, $0F(a0,d1.w)
	; LDA.l $7EFD6D
	move.b	(WRAM7E+$7D6D).l, d0
	; STA.w $0015,x
	move.b	d0, $15(a0,d1.w)
	; LDA.l $7EFE6D
	move.b	(WRAM7E+$7E6D).l, d0
	ori.b	#$20, d0			; ORA.b #$20
	; STA.w $0014,x
	move.b	d0, $14(a0,d1.w)
	move.b	d2, d0			; TYA
	; STA.w $000B,x
	move.b	d0, $0B(a0,d1.w)
	; REP.b #$20
	; CLC
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	addi.w	#$0020, d0			; ADC.w #$0020
	; STA.w $0008,x
	move.b	d0, $08(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; STA.w $0005,x
	move.b	d0, $05(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	move.w	a5, d0			; TDC
	subi.w	#$8000, d0
	; STA.w $000C,x
	move.b	d0, $0C(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $0D(a0,d1.w)
	ror.w	#8, d0
CODE_C2ECD9:
	; SEP.b #$30
	subq.b	#1, d2			; DEY
	bpl	CODE_C2EC9A
	rts			; RTS
CODE_C2ECDF:
	move.b	#$A3, d0			; LDA.b #$A3
	; STA.w $00BD
	move.b	d0, (W+$00BD).w
	move.b	#$0C, d0			; LDA.b #$0C
	; STA.w $00BE
	move.b	d0, (W+$00BE).w
	; STA.w $00BF
	move.b	d0, (W+$00BF).w
	move.b	#$06, d0			; LDA.b #$06
	; STA.w $00C0
	move.b	d0, (W+$00C0).w
	rts			; RTS
CODE_C2ED0E:
	subq.b	#1, (W+$00BE).w			; DEC.w $00BE
	subq.b	#1, (W+$00BF).w			; DEC.w $00BF
	; LDA.w $00BE
	move.b	(W+$00BE).w, d0
	lsr.b	#1, d0			; LSR
	; STA.w $00C0
	move.b	d0, (W+$00C0).w
	subq.b	#1, $34(a5)			; DEC.b $34
	rts			; RTS
CODE_C2ED4C:
	; SEP.b #$30
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C2ED54,x)
	add.w	d3, d3
	lea	DATA_C2ED54_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	rts			; RTS
CODE_C2ED5C:
	move	sr, -(sp)			; PHP
	jsr	CODE_C3024A			; JSL.l CODE_C3024A
	clr.b	$02(a5)			; STZ.b $02
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$0F, d0			; AND.b #$0F
	lsl.b	#1, d0			; ASL
	lsl.b	#1, d0			; ASL
	; STA.b $33
	move.b	d0, $33(a5)
	; LDA.b $0B
	move.b	$0B(a5), d0
	bmi	CODE_C2ED98
	jsr	CODE_C2EDDE			; JSR.w CODE_C2EDDE
	bcc	CODE_C2ED7A
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $01
	move.b	d0, $01(a5)
	move	(sp)+, ccr			; PLP
	rts			; RTS
CODE_C2ED7A:
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $32
	move.b	d0, $32(a5)
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $02
	move.b	d0, $02(a5)
	; LDX.b $33
	move.b	$33(a5), d1
	; REP.b #$20
	; LDA.l DATA_C2EDD6+$02,x
	lea	DATA_C2EDD6+2, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	andi.w	#$FF00, d0			; AND.w #$FF00
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	jsr	CODE_C2EE0E			; JSR.w CODE_C2EE0E
	bra	CODE_C2EDD4
CODE_C2ED98:
	move.b	#$00, d0			; LDA.b #$00
	; STA.b $0F
	move.b	d0, $0F(a5)
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $32
	move.b	d0, $32(a5)
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	clr.b	$39(a5)			; STZ.b $39
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$F0, d0			; AND.b #$F0
	cmpi.b	#$F0, d0			; CMP.b #$F0
	bne	CODE_C2EDC0
	; LDA.b $38
	move.b	$38(a5), d0
	; STA.b $02
	move.b	d0, $02(a5)
	; REP.b #$20
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; CLC
	addi.w	#$0020, d0			; ADC.w #$0020
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	bra	CODE_C2EDCA
CODE_C2EDC0:
	; REP.b #$20
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; SEC
	subi.w	#$0020, d0			; SBC.w #$0020
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
CODE_C2EDCA:
	move.w	#$FEC0, d0			; LDA.w #$FEC0
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	move.w	#$FF00, d0			; LDA.w #$FF00
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
CODE_C2EDD4:
	move	(sp)+, ccr			; PLP
	rts			; RTS
CODE_C2EDDE:
	move	sr, -(sp)			; PHP
	; REP.b #$30
	; LDA.b $0A
	move.w	$0A(a5), d0
	ror.w	#8, d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	jsr	CODE_C1005F			; JSL.l CODE_C1005F
	move.w	d1, d0			; TXA
	beq	CODE_C2EE08
	lsr.w	#1, d0			; LSR
	; STA.w $0004
	ror.w	#8, d0
	move.w	d0, (W+$0004).w
	ror.w	#8, d0
	move.w	#$0000, d1			; LDX.w #$0000
CODE_C2EDF4:
	; LDA.l $7F8000,x
	lea	(SRAM7F+$8000).l, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	move.w	d0, d2			; TAY
	; LDA.w $0002,y
	lea	(W).w, a0
	move.b	$03(a0,d2.w), d0
	lsl.w	#8, d0
	move.b	$02(a0,d2.w), d0
	cmpi.w	#$0008, d0			; CMP.w #$0008
	beq	CODE_C2EE0B
	addq.w	#1, d1			; INX
	addq.w	#1, d1			; INX
	; DEC.w $0004
	move.w	(W+$0004).w, d3
	ror.w	#8, d3
	subq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, (W+$0004).w
	ror.w	#8, d3
	bne	CODE_C2EDF4
CODE_C2EE08:
	move	(sp)+, ccr			; PLP
	andi	#$EE, ccr			; CLC
	rts			; RTS
CODE_C2EE0B:
	move	(sp)+, ccr			; PLP
	ori	#$11, ccr			; SEC
	rts			; RTS
CODE_C2EE0E:
	move	sr, -(sp)			; PHP
	; REP.b #$30
	move.w	#$FF60, d0			; LDA.w #$FF60
	; CLC
	; ADC.b $05
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	add.w	d3, d0
	; STA.b $34
	ror.w	#8, d0
	move.w	d0, $34(a5)
	ror.w	#8, d0
	; LDA.b $33
	move.b	$34(a5), d0
	lsl.w	#8, d0
	move.b	$33(a5), d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	; STA.b $36
	ror.w	#8, d0
	move.w	d0, $36(a5)
	ror.w	#8, d0
CODE_C2EE20:
	; LDX.b $36
	move.w	$36(a5), d1
	ror.w	#8, d1
	; LDA.b $34
	move.w	$34(a5), d0
	ror.w	#8, d0
	; CMP.l DATA_C2EDD6,x
	lea	DATA_C2EDD6, a1
	move.b	1(a1,d1.w), d3
	lsl.w	#8, d3
	move.b	(a1,d1.w), d3
	cmp.w	d3, d0
	bpl.s	CODE_C2EE28_sk
	jmp	CODE_C2EE4A
CODE_C2EE28_sk:
	jsr	CODE_C2EE6A			; JSR.w CODE_C2EE6A
	; SEP.b #$20
	; LDA.b $0B
	move.b	$0B(a5), d0
	ori.b	#$F0, d0			; ORA.b #$F0
	; STA.w $000B,x
	lea	(W).w, a0
	move.b	d0, $0B(a0,d1.w)
	move.b	#$02, d0			; LDA.b #$02
	; STA.w $0038,x
	move.b	d0, $38(a0,d1.w)
	; REP.b #$20
	; LDA.b $34
	move.w	$34(a5), d0
	ror.w	#8, d0
	; STA.w $0005,x
	move.b	d0, $05(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	; CLC
	addi.w	#$FF60, d0			; ADC.w #$FF60
	; STA.b $34
	ror.w	#8, d0
	move.w	d0, $34(a5)
	ror.w	#8, d0
	bra	CODE_C2EE20
	even
DATA_C2EB64_68k:
	dc.l	CODE_C2EB68
	dc.l	CODE_C2EB8F
	even
DATA_C2ED54_68k:
	dc.l	CODE_C2ED5C
	dc.l	CODE_C2EE4C
	dc.l	CODE_C2EFAD
	dc.l	CODE_C2EFB4
