; ---------------------------------------------------------------------------
; unit769: Bank $C3 routines CODE_C3E6FE .. CODE_C3F27B (shard c3b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit769.notes.md.
; ---------------------------------------------------------------------------

CODE_C3E6FE:
	; REP.b #$20
	; LDA.w $1DC8
	move.w	(W+$1DC8).w, d0
	ror.w	#8, d0
	cmpi.w	#$0500, d0			; CMP.w #$0500
	beq	CODE_C3E70B
	bra	CODE_C3E822
CODE_C3E70B:
	; SEP.b #$20
	move.b	#$36, d0			; LDA.b #$36
	jsr	CODE_C10050			; JSL.l CODE_C10050
	move.b	d1, d0			; TXA
	lsr.b	#1, d0			; LSR
	cmpi.b	#$02, d0			; CMP.b #$02
	blo	CODE_C3E71C
	bra	CODE_C3E822
CODE_C3E71C:
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.b	#$1F, d0			; AND.b #$1F
	move.b	d0, d1			; TAX
	; LDA.w DATA_80DC79,x
	lea	DATA_80DC79, a1
	move.b	(a1,d1.w), d0
	; STA.w $0000
	move.b	d0, (W+$0000).w
	clr.b	(W+$0001).w			; STZ.w $0001
	; REP.b #$20
	clr.w	(W+$000C).w			; STZ.w $000C
	clr.w	(W+$000E).w			; STZ.w $000E
CODE_C3E734:
	; LDA.w $0000
	move.w	(W+$0000).w, d0
	ror.w	#8, d0
	lsl.w	#1, d0			; ASL
	lsl.w	#1, d0			; ASL
	; CLC
	; ADC.w $0000
	move.w	(W+$0000).w, d3
	ror.w	#8, d3
	add.w	d3, d0
	move.b	d0, d1			; TAX
	; LDA.w DATA_80DC99+$01,x
	lea	DATA_80DC99+1, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.w $0002
	ror.w	#8, d0
	move.w	d0, (W+$0002).w
	ror.w	#8, d0
	; LDA.w DATA_80DC99+$03,x
	lea	DATA_80DC99+3, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.w $0004
	ror.w	#8, d0
	move.w	d0, (W+$0004).w
	ror.w	#8, d0
	; LDA.w DATA_80DC99,x
	lea	DATA_80DC99, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.w $0008
	ror.w	#8, d0
	move.w	d0, (W+$0008).w
	ror.w	#8, d0
	; LDA.w $1DC5
	move.b	(W+$1DC6).w, d0
	lsl.w	#8, d0
	move.b	(W+$1DC5).w, d0
	; STA.w $0006
	ror.w	#8, d0
	move.w	d0, (W+$0006).w
	ror.w	#8, d0
	; SEC
	subi.w	#$0040, d0			; SBC.w #$0040
	; CMP.w $0002
	move.w	(W+$0002).w, d3
	ror.w	#8, d3
	cmp.w	d3, d0
	bhs	CODE_C3E792
	; LDA.w $0006
	move.w	(W+$0006).w, d0
	ror.w	#8, d0
	; CLC
	addi.w	#$0180, d0			; ADC.w #$0180
	; CMP.w $0002
	move.w	(W+$0002).w, d3
	ror.w	#8, d3
	cmp.w	d3, d0
	bhs	CODE_C3E7D0
	; LDA.w $000C
	move.w	(W+$000C).w, d0
	ror.w	#8, d0
	bne	CODE_C3E77A
	; INC.w $000C
	move.w	(W+$000C).w, d3
	ror.w	#8, d3
	addq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, (W+$000C).w
	ror.w	#8, d3
	btst	#6, (W+$0C14).w			; BIT.w $0C13
	beq	CODE_C3E79F
	bra	CODE_C3E7A7
CODE_C3E77A:
	; LDA.w $000E
	move.w	(W+$000E).w, d0
	ror.w	#8, d0
	beq	CODE_C3E784
	; DEC.w $000E
	move.w	(W+$000E).w, d3
	ror.w	#8, d3
	subq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, (W+$000E).w
	ror.w	#8, d3
	bra	CODE_C3E734
CODE_C3E784:
	; INC.w $0000
	move.w	(W+$0000).w, d3
	ror.w	#8, d3
	addq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, (W+$0000).w
	ror.w	#8, d3
	; LDA.w $0000
	move.w	(W+$0000).w, d0
	ror.w	#8, d0
	cmpi.w	#$000E, d0			; CMP.w #$000E
	blo	CODE_C3E734
	bra	CODE_C3E822
CODE_C3E792:
	; LDA.w $000C
	move.w	(W+$000C).w, d0
	ror.w	#8, d0
	bne	CODE_C3E7BB
	; INC.w $000C
	move.w	(W+$000C).w, d3
	ror.w	#8, d3
	addq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, (W+$000C).w
	ror.w	#8, d3
	btst	#6, (W+$0C14).w			; BIT.w $0C13
	bne	CODE_C3E7A7
CODE_C3E79F:
	move.w	#$000D, d0			; LDA.w #$000D
	; STA.w $0000
	ror.w	#8, d0
	move.w	d0, (W+$0000).w
	ror.w	#8, d0
	bra	CODE_C3E7AD
CODE_C3E7A7:
	move.w	#$0000, d0			; LDA.w #$0000
	; STA.w $0000
	ror.w	#8, d0
	move.w	d0, (W+$0000).w
	ror.w	#8, d0
CODE_C3E7AD:
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.w	#$0001, d0			; AND.w #$0001
	addq.w	#1, d0			; INC
	; STA.w $000E
	ror.w	#8, d0
	move.w	d0, (W+$000E).w
	ror.w	#8, d0
	bra	CODE_C3E734
CODE_C3E7BB:
	; LDA.w $000E
	move.w	(W+$000E).w, d0
	ror.w	#8, d0
	beq	CODE_C3E7C6
	; DEC.w $000E
	move.w	(W+$000E).w, d3
	ror.w	#8, d3
	subq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, (W+$000E).w
	ror.w	#8, d3
	bra	CODE_C3E734
CODE_C3E7C6:
	; DEC.w $0000
	move.w	(W+$0000).w, d3
	ror.w	#8, d3
	subq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, (W+$0000).w
	ror.w	#8, d3
	bpl	CODE_C3E7CD
	bra	CODE_C3E822
CODE_C3E7CD:
	bra	CODE_C3E734
CODE_C3E7D0:
	; LDA.w $0000
	move.w	(W+$0000).w, d0
	ror.w	#8, d0
	lsl.w	#1, d0			; ASL
	move.b	d0, d1			; TAX
	; LDA.w DATA_80DCE9,x
	lea	DATA_80DCE9, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.w $000A
	ror.w	#8, d0
	move.w	d0, (W+$000A).w
	ror.w	#8, d0
	; AND.b $0E
	move.w	$0E(a5), d3
	ror.w	#8, d3
	and.w	d3, d0
	bne	CODE_C3E822
	; LDA.w $000A
	move.w	(W+$000A).w, d0
	ror.w	#8, d0
	; TSB.b $0E
	ror.w	#8, d0
	or.w	d0, $0E(a5)
	ror.w	#8, d0
	; SEP.b #$20
	; REP.b #$10
	jsr	CODE_C10893			; JSL.l CODE_C10893
	bne	CODE_C3E822
	lea	(W).w, a0
	addq.b	#1, $00(a0,d1.w)			; INC.w $0000,x
	clr.b	$01(a0,d1.w)			; STZ.w $0001,x
	clr.b	$02(a0,d1.w)			; STZ.w $0002,x
	; LDA.w $0000
	move.b	(W+$0000).w, d0
	; STA.w $003D,x
	move.b	d0, $3D(a0,d1.w)
	move.b	#$36, d0			; LDA.b #$36
	; STA.w $000A,x
	move.b	d0, $0A(a0,d1.w)
	; REP.b #$20
	; LDA.w $0002
	move.w	(W+$0002).w, d0
	ror.w	#8, d0
	; STA.w $0005,x
	move.b	d0, $05(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	; LDA.w $0004
	move.w	(W+$0004).w, d0
	ror.w	#8, d0
	; STA.w $0008,x
	move.b	d0, $08(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	move.w	a5, d0			; TDC
	subi.w	#$8000, d0
	; STA.w $003E,x
	move.b	d0, $3E(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $3F(a0,d1.w)
	ror.w	#8, d0
	; SEP.b #$20
	; LDA.w $0008
	move.b	(W+$0008).w, d0
	ori.b	#$C0, d0			; ORA.b #$C0
	; STA.w $000B,x
	move.b	d0, $0B(a0,d1.w)
	move.b	#$5A, d0			; LDA.b #$5A
	bra	CODE_C3E826
CODE_C3E822:
	; SEP.b #$20
	move.b	#$01, d0			; LDA.b #$01
CODE_C3E826:
	; STA.b $03
	move.b	d0, $03(a5)
	; SEP.b #$10
	rts			; RTS
CODE_C3F0B4:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C3F0BA
	addq.b	#1, $03(a5)			; INC.b $03
CODE_C3F0BA:
	; LDA.w $0050
	move.b	(W+$0050).w, d0
	bne	CODE_C3F0D1
	move.b	#$00, d0			; LDA.b #$00
	; STA.b $0B
	move.b	d0, $0B(a5)
CODE_C3F0C3:
	addq.b	#1, $0B(a5)			; INC.b $0B
	; LDA.b $0B
	move.b	$0B(a5), d0
	cmpi.b	#$01, d0			; CMP.b #$01
	bne	CODE_C3F0C3
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
CODE_C3F0D1:
	rts			; RTS
CODE_C3F0D2:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C3F0E5
	; LDA.w $0050
	move.b	(W+$0050).w, d0
	bne	CODE_C3F0E3
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $0E
	move.b	d0, $0E(a5)
	move.b	#$03, d0			; LDA.b #$03
	; STA.b $0F
	move.b	d0, $0F(a5)
CODE_C3F0E3:
	addq.b	#1, $03(a5)			; INC.b $03
CODE_C3F0E5:
	subq.b	#1, $0E(a5)			; DEC.b $0E
	bne	CODE_C3F0FA
	jsr	CODE_C3F185			; JSR.w CODE_C3F185
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $0E
	move.b	d0, $0E(a5)
	subq.b	#1, $0F(a5)			; DEC.b $0F
	bpl	CODE_C3F0FA
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
CODE_C3F0FA:
	rts			; RTS
CODE_C3F0FB:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C3F11D
	; REP.b #$20
	move.w	#$0008, d0			; LDA.w #$0008
	; STA.w $1E02
	ror.w	#8, d0
	move.w	d0, (W+$1E02).w
	ror.w	#8, d0
	; LDA.w $1DFA
	move.w	(W+$1DFA).w, d0
	ror.w	#8, d0
	; CLC
	addi.w	#$0100, d0			; ADC.w #$0100
	; STA.w $1DFA
	ror.w	#8, d0
	move.w	d0, (W+$1DFA).w
	ror.w	#8, d0
	; STA.w $1DFC
	ror.w	#8, d0
	move.w	d0, (W+$1DFC).w
	ror.w	#8, d0
	; SEP.b #$20
	jsr	CODE_C30EC4			; JSL.l CODE_C30EC4
	addq.b	#1, $03(a5)			; INC.b $03
	rts			; RTS
CODE_C3F11D:
	; REP.b #$30
	; LDA.w $0C04
	move.w	(W+$0C04).w, d0
	ror.w	#8, d0
	; CLC
	addi.w	#$00C0, d0			; ADC.w #$00C0
	move	sr, d7
	; STA.w $0C04
	ror.w	#8, d0
	move.w	d0, (W+$0C04).w
	ror.w	#8, d0
	move	d7, ccr		; restore saved flags
	bcc	CODE_C3F12E
	; INC.w $0C06
	move.w	(W+$0C06).w, d3
	ror.w	#8, d3
	addq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, (W+$0C06).w
	ror.w	#8, d3
CODE_C3F12E:
	; LDA.w $1DC5
	move.b	(W+$1DC6).w, d0
	lsl.w	#8, d0
	move.b	(W+$1DC5).w, d0
	; CMP.w $1DFA
	move.w	(W+$1DFA).w, d3
	ror.w	#8, d3
	cmp.w	d3, d0
	bne	CODE_C3F145
	move.w	#$00F0, d0			; LDA.w #$00F0
	jsr	CODE_C30EB0			; JSL.l CODE_C30EB0
	; SEP.b #$20
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
CODE_C3F145:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
CODE_C3F148:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C3F154
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $0E
	move.b	d0, $0E(a5)
	clr.b	$0F(a5)			; STZ.b $0F
	addq.b	#1, $03(a5)			; INC.b $03
CODE_C3F154:
	subq.b	#1, $0E(a5)			; DEC.b $0E
	bne	CODE_C3F184
	jsr	CODE_C3F1BD			; JSR.w CODE_C3F1BD
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $0E
	move.b	d0, $0E(a5)
	addq.b	#1, $0F(a5)			; INC.b $0F
	; LDA.b $0F
	move.b	$0F(a5), d0
	cmpi.b	#$04, d0			; CMP.b #$04
	bne	CODE_C3F184
	jsr	CODE_C30EE7			; JSL.l CODE_C30EE7
	clr.b	(W+$0BBF).w			; STZ.w $0BBF
	clr.b	(W+$0BC0).w			; STZ.w $0BC0
	clr.b	(W+$0BC1).w			; STZ.w $0BC1
	clr.b	(W+$0BC2).w			; STZ.w $0BC2
	clr.b	(W+$0BC3).w			; STZ.w $0BC3
	clr.b	$01(a5)			; STZ.b $01
	clr.b	$02(a5)			; STZ.b $02
	clr.b	$03(a5)			; STZ.b $03
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
CODE_C3F184:
	rts			; RTS
CODE_C3F25C:
	; LDA.b $03
	move.b	$03(a5), d0
	beq.s	CODE_C3F25E_sk
	jmp	CODE_C3F286
CODE_C3F25E_sk:
	; REP.b #$30
	; LDA.b $0B
	move.b	$0C(a5), d0
	lsl.w	#8, d0
	move.b	$0B(a5), d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	lsl.w	#1, d0			; ASL
	move.w	d0, d1			; TAX
	; LDA.w DATA_80DE18,x
	lea	DATA_80DE18, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	move.w	d0, d1			; TAX
	; LDA.w $0019,x
	lea	(W).w, a0
	move.b	$1A(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	$19(a0,d1.w), d0
	tst.w	d0
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	bmi	CODE_C3F27B
	; STA.w $0B7D
	move.b	d0, (W+$0B7D).w
	jsr	CODE_C01739			; JSL.l CODE_C01739
CODE_C3F27B:
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $0E
	move.b	d0, $0E(a5)
	move.b	#$07, d0			; LDA.b #$07
	; STA.b $0F
	move.b	d0, $0F(a5)
	addq.b	#1, $03(a5)			; INC.b $03
	rts			; RTS
