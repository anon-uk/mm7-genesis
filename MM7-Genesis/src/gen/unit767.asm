; ---------------------------------------------------------------------------
; unit767: Bank $C3 routines CODE_C3B9BF .. CODE_C3E306 (shard c3b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit767.notes.md.
; ---------------------------------------------------------------------------

CODE_C3B9BF:
	; LDA.b $14
	move.b	$14(a5), d0
	andi.b	#$E0, d0			; AND.b #$E0
	; STA.w $0000
	move.b	d0, (W+$0000).w
	; LDA.l $7EFE6D
	move.b	(WRAM7E+$7E6D).l, d0
	andi.b	#$01, d0			; AND.b #$01
	; ORA.w $0000
	or.b	(W+$0000).w, d0
	ori.b	#$0E, d0			; ORA.b #$0E
	; STA.b $14
	move.b	d0, $14(a5)
	; LDA.l $7EFD6D
	move.b	(WRAM7E+$7D6D).l, d0
	; STA.b $15
	move.b	d0, $15(a5)
	move.b	#$6F, d0			; LDA.b #$6F
	; STA.b $12
	move.b	d0, $12(a5)
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $0F
	move.b	d0, $0F(a5)
	move.b	#$02, d0			; LDA.b #$02
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	rts			; RTS
CODE_C3B9EC:
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3			; JMP.w (DATA_C3B9F1,x)
	add.w	d3, d3
	lea	DATA_C3B9F1_68k, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C3BA20:
	; LDA.b $17
	move.b	$17(a5), d0
	bpl	CODE_C3BA32
	; LDA.b $16
	move.b	$16(a5), d0
	subq.b	#1, d0			; DEC
	bne	CODE_C3BA32
	jmp	CODE_C3BA29			; falls into already-ported label
CODE_C3BA32:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	rts			; RTS
CODE_C3BA6E:
	jsr	CODE_C3B9BF			; JSR.w CODE_C3B9BF
	; LDA.b $14
	move.b	$14(a5), d0
	andi.b	#$F1, d0			; AND.b #$F1
	ori.b	#$0C, d0			; ORA.b #$0C
	; STA.b $14
	move.b	d0, $14(a5)
	move.b	#$0F, d0			; LDA.b #$0F
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$FF, d0			; LDA.b #$FF
	; STA.b $1C
	move.b	d0, $1C(a5)
	rts			; RTS
CODE_C3BA84:
	move.b	#$0F, d1			; LDX.b #$0F
	; LDA.b $1C
	move.b	$1C(a5), d0
	andi.b	#$02, d0			; AND.b #$02
	beq	CODE_C3BA8E
	move.b	#$10, d1			; LDX.b #$10
CODE_C3BA8E:
	move.b	d1, d0			; TXA
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	subq.b	#1, $1C(a5)			; DEC.b $1C
	jsr	CODE_C3BA3B			; JSR.w CODE_C3BA3B
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	rts			; RTS
CODE_C3BE1D:
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $0F
	move.b	d0, $0F(a5)
	; LDA.l $7EFD61
	move.b	(WRAM7E+$7D61).l, d0
	; STA.b $15
	move.b	d0, $15(a5)
	move.b	#$00, d1			; LDX.b #$00
	; LDA.b $14
	move.b	$14(a5), d0
	andi.b	#$01, d0			; AND.b #$01
	beq	CODE_C3BE35
	move.b	#$40, d1			; LDX.b #$40
CODE_C3BE35:
	; STX.w $0000
	move.b	d1, (W+$0000).w
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.b	#$80, d0			; AND.b #$80
	; TSB.w $0000
	or.b	d0, (W+$0000).w
	; LDA.l $7EFE61
	move.b	(WRAM7E+$7E61).l, d0
	ori.b	#$20, d0			; ORA.b #$20
	; ORA.w $0000
	or.b	(W+$0000).w, d0
	; STA.b $14
	move.b	d0, $14(a5)
	move.b	#$61, d0			; LDA.b #$61
	; STA.b $12
	move.b	d0, $12(a5)
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.b	#$01, d0			; AND.b #$01
	; LDX.b $0B
	move.b	$0B(a5), d1
	beq	CODE_C3BE5E
	ori.b	#$0A, d0			; ORA.b #$0A
	bra	CODE_C3BE60
CODE_C3BE5E:
	ori.b	#$08, d0			; ORA.b #$08
CODE_C3BE60:
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.b	#$03, d0			; AND.b #$03
	lsl.b	#1, d0			; ASL
	move.b	d0, d1			; TAX
	btst	#6, $14(a5)			; BIT.b $14
	move	sr, d7
	; REP.b #$20
	; LDA.w DATA_80D0A4,x
	lea	DATA_80D0A4, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	move	d7, ccr		; restore saved flags
	bne	CODE_C3BE79
	eori.w	#$FFFF, d0			; EOR.w #$FFFF
	addq.w	#1, d0			; INC
CODE_C3BE79:
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	; LDA.w DATA_80D0B4,x
	lea	DATA_80D0B4, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $1C
	move.b	d0, $1C(a5)
CODE_C3BE86:
	jsr	CODE_C100F0			; JSL.l CODE_C100F0
	bcc	CODE_C3BE91
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
	rts			; RTS
CODE_C3BE91:
	jsr	CODE_C102A9			; JSL.l CODE_C102A9
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	rts			; RTS
CODE_C3BEA3:
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $0F
	move.b	d0, $0F(a5)
	; LDA.l $7EFD61
	move.b	(WRAM7E+$7D61).l, d0
	; STA.b $15
	move.b	d0, $15(a5)
	; LDA.l $7EFE61
	move.b	(WRAM7E+$7E61).l, d0
	andi.b	#$F1, d0			; AND.b #$F1
	ori.b	#$2C, d0			; ORA.b #$2C
	; STA.b $14
	move.b	d0, $14(a5)
	move.b	#$61, d0			; LDA.b #$61
	; STA.b $12
	move.b	d0, $12(a5)
	move.b	#$05, d0			; LDA.b #$05
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
CODE_C3BEC5:
	; REP.b #$30
	; LDX.b $0C
	move.w	$0C(a5), d1
	ror.w	#8, d1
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
	; LDA.w $0002,x
	move.b	$02(a0,d1.w), d0
	cmpi.b	#$08, d0			; CMP.b #$08
	; SEP.b #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	beq	CODE_C3BEE3
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
	rts			; RTS
CODE_C3BEE3:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	rts			; RTS
CODE_C3E12C:
	subq.b	#1, $0E(a5)			; DEC.b $0E
	bne	CODE_C3E167
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $0E
	move.b	d0, $0E(a5)
	jsr	CODE_C3E25E			; JSR.w CODE_C3E25E
	move.b	#$5B, d0			; LDA.b #$5B
	jsr	CODE_C03205			; JSL.l CODE_C03205
	subq.b	#1, $0F(a5)			; DEC.b $0F
	bne	CODE_C3E167
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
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
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; CLC
	addi.w	#$0010, d0			; ADC.w #$0010
	; STA.w $1DFA
	ror.w	#8, d0
	move.w	d0, (W+$1DFA).w
	ror.w	#8, d0
	; STA.w $1DFC
	ror.w	#8, d0
	move.w	d0, (W+$1DFC).w
	ror.w	#8, d0
	move.w	#$0008, d0			; LDA.w #$0008
	; STA.w $1E02
	ror.w	#8, d0
	move.w	d0, (W+$1E02).w
	ror.w	#8, d0
	; SEP.b #$20
	jsr	CODE_C30EC4			; JSL.l CODE_C30EC4
CODE_C3E167:
	rts			; RTS
CODE_C3E168:
	; REP.b #$30
	; LDA.w $0C04
	move.w	(W+$0C04).w, d0
	ror.w	#8, d0
	; CLC
	addi.w	#$0180, d0			; ADC.w #$0180
	move	sr, d7
	; STA.w $0C04
	ror.w	#8, d0
	move.w	d0, (W+$0C04).w
	ror.w	#8, d0
	move	d7, ccr		; restore saved flags
	bcc	CODE_C3E179
	; INC.w $0C06
	move.w	(W+$0C06).w, d3
	ror.w	#8, d3
	addq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, (W+$0C06).w
	ror.w	#8, d3
CODE_C3E179:
	; LDA.w $1DC5
	move.b	(W+$1DC6).w, d0
	lsl.w	#8, d0
	move.b	(W+$1DC5).w, d0
	; CMP.w $1DFA
	move.w	(W+$1DFA).w, d3
	ror.w	#8, d3
	cmp.w	d3, d0
	bne	CODE_C3E196
	move.w	#$00F0, d0			; LDA.w #$00F0
	jsr	CODE_C30EB0			; JSL.l CODE_C30EB0
	; SEP.b #$20
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $0F
	move.b	d0, $0F(a5)
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $0E
	move.b	d0, $0E(a5)
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
CODE_C3E196:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
CODE_C3E199:
	subq.b	#1, $0E(a5)			; DEC.b $0E
	bne	CODE_C3E1D3
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $0E
	move.b	d0, $0E(a5)
	jsr	CODE_C3E292			; JSR.w CODE_C3E292
	move.b	#$5B, d0			; LDA.b #$5B
	jsr	CODE_C03205			; JSL.l CODE_C03205
	subq.b	#1, $0F(a5)			; DEC.b $0F
	bne	CODE_C3E1D3
	; REP.b #$20
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; SEC
	subi.w	#$0010, d0			; SBC.w #$0010
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	; SEP.b #$20
	jsr	CODE_C30EE7			; JSL.l CODE_C30EE7
	clr.b	(W+$0BBF).w			; STZ.w $0BBF
	clr.b	(W+$0BC0).w			; STZ.w $0BC0
	clr.b	(W+$0BC1).w			; STZ.w $0BC1
	clr.b	(W+$0BC2).w			; STZ.w $0BC2
	clr.b	(W+$0BC3).w			; STZ.w $0BC3
	addq.b	#1, $01(a5)			; INC.b $01
	addq.b	#1, $01(a5)			; INC.b $01
	clr.b	$02(a5)			; STZ.b $02
CODE_C3E1D3:
	rts			; RTS
CODE_C3E2C6:
	subq.b	#1, $03(a5)			; DEC.b $03
	bne	CODE_C3E306
	jsr	CODE_C10893			; JSL.l CODE_C10893
	bne	CODE_C3E302
	move.b	#$3B, d0			; LDA.b #$3B
	; STA.b $03
	move.b	d0, $03(a5)
	lea	(W).w, a0
	addq.b	#1, $00(a0,d1.w)			; INC.w $0000,x
	move.b	#$5F, d0			; LDA.b #$5F
	; STA.w $000A,x
	move.b	d0, $0A(a0,d1.w)
	; REP.b #$20
	; LDA.w $1DC8
	move.w	(W+$1DC8).w, d0
	ror.w	#8, d0
	; SEC
	subi.w	#$0010, d0			; SBC.w #$0010
	; STA.w $0008,x
	move.b	d0, $08(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.w	#$007F, d0			; AND.w #$007F
	; STA.w $0000
	ror.w	#8, d0
	move.w	d0, (W+$0000).w
	ror.w	#8, d0
	lsr.w	#1, d0			; LSR
	; CLC
	; ADC.w $0000
	move.w	(W+$0000).w, d3
	ror.w	#8, d3
	add.w	d3, d0
	; CLC
	; ADC.w $1DC5
	move.b	(W+$1DC6).w, d3
	lsl.w	#8, d3
	move.b	(W+$1DC5).w, d3
	add.w	d3, d0
	; CLC
	addi.w	#$0020, d0			; ADC.w #$0020
	; STA.w $0005,x
	lea	(W).w, a0
	move.b	d0, $05(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
CODE_C3E302:
	; SEP.b #$30
	addq.b	#1, $03(a5)			; INC.b $03
CODE_C3E306:
	rts			; RTS
	even
DATA_C3B9F1_68k:
	dc.l	CODE_C3B9F5
	dc.l	CODE_C3BA14
