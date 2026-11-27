; ---------------------------------------------------------------------------
; unit768: Bank $C3 routines CODE_C3E2C6 .. CODE_C3E692 (shard c3b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit768.notes.md.
; ---------------------------------------------------------------------------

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
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	addq.b	#1, $03(a5)			; INC.b $03
CODE_C3E306:
	rts			; RTS
CODE_C3E3A4:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C3E3B3
	move.b	#$06, d0			; LDA.b #$06
	; STA.w $0B7D
	move.b	d0, (W+$0B7D).w
	jsr	CODE_C01739			; JSL.l CODE_C01739
	addq.b	#1, $03(a5)			; INC.b $03
CODE_C3E3B3:
	; LDA.w $0050
	move.b	(W+$0050).w, d0
	bne	CODE_C3E3CF
	move.b	#$00, d0			; LDA.b #$00
	; STA.b $0B
	move.b	d0, $0B(a5)
CODE_C3E3BC:
	jsr	CODE_C3E5DE			; JSR.w CODE_C3E5DE
	bne	CODE_C3E3CF
	addq.b	#1, $0B(a5)			; INC.b $0B
	; LDA.b $0B
	move.b	$0B(a5), d0
	cmpi.b	#$01, d0			; CMP.b #$01
	bne	CODE_C3E3BC
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
CODE_C3E3CF:
	rts			; RTS
CODE_C3E3D0:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C3E3DE
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $0E
	move.b	d0, $0E(a5)
	move.b	#$03, d0			; LDA.b #$03
	; STA.b $0F
	move.b	d0, $0F(a5)
	addq.b	#1, $03(a5)			; INC.b $03
CODE_C3E3DE:
	subq.b	#1, $0E(a5)			; DEC.b $0E
	bne	CODE_C3E3F9
	jsr	CODE_C3E565			; JSR.w CODE_C3E565
	move.b	#$5B, d0			; LDA.b #$5B
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $0E
	move.b	d0, $0E(a5)
	subq.b	#1, $0F(a5)			; DEC.b $0F
	bpl	CODE_C3E3F9
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
CODE_C3E3F9:
	rts			; RTS
CODE_C3E3FA:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C3E418
	; REP.b #$20
	move.w	#$0008, d0			; LDA.w #$0008
	; STA.w $1E02
	ror.w	#8, d0
	move.w	d0, (W+$1E02).w
	ror.w	#8, d0
	move.w	#$0E00, d0			; LDA.w #$0E00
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
CODE_C3E418:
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
	bcc	CODE_C3E429
	; INC.w $0C06
	move.w	(W+$0C06).w, d3
	ror.w	#8, d3
	addq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, (W+$0C06).w
	ror.w	#8, d3
CODE_C3E429:
	; LDA.w $1DC5
	move.b	(W+$1DC6).w, d0
	lsl.w	#8, d0
	move.b	(W+$1DC5).w, d0
	; CMP.w $1DFA
	move.w	(W+$1DFA).w, d3
	ror.w	#8, d3
	cmp.w	d3, d0
	bne	CODE_C3E440
	move.w	#$00F0, d0			; LDA.w #$00F0
	jsr	CODE_C30EB0			; JSL.l CODE_C30EB0
	; SEP.b #$20
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
CODE_C3E440:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
CODE_C3E443:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C3E465
	; LDA.w $0B7E
	move.b	(W+$0B7E).w, d0
	cmpi.b	#$03, d0			; CMP.b #$03
	beq	CODE_C3E457
	move.b	#$03, d0			; LDA.b #$03
	; STA.w $0B7E
	move.b	d0, (W+$0B7E).w
	jsr	CODE_C3FF6B			; JSL.l CODE_C3FF6B
CODE_C3E457:
	; LDA.w $0050
	move.b	(W+$0050).w, d0
	bne	CODE_C3E464
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $0E
	move.b	d0, $0E(a5)
	clr.b	$0F(a5)			; STZ.b $0F
	addq.b	#1, $03(a5)			; INC.b $03
CODE_C3E464:
	rts			; RTS
CODE_C3E465:
	subq.b	#1, $0E(a5)			; DEC.b $0E
	bne	CODE_C3E499
	jsr	CODE_C3E598			; JSR.w CODE_C3E598
	move.b	#$5B, d0			; LDA.b #$5B
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $0E
	move.b	d0, $0E(a5)
	addq.b	#1, $0F(a5)			; INC.b $0F
	; LDA.b $0F
	move.b	$0F(a5), d0
	cmpi.b	#$04, d0			; CMP.b #$04
	bne	CODE_C3E499
	jsr	CODE_C30EE7			; JSL.l CODE_C30EE7
	clr.b	(W+$0BBF).w			; STZ.w $0BBF
	clr.b	(W+$0BC0).w			; STZ.w $0BC0
	clr.b	(W+$0BC1).w			; STZ.w $0BC1
	clr.b	(W+$0BC2).w			; STZ.w $0BC2
	clr.b	(W+$0BC3).w			; STZ.w $0BC3
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $01
	move.b	d0, $01(a5)
	clr.b	$02(a5)			; STZ.b $02
	clr.b	$03(a5)			; STZ.b $03
CODE_C3E499:
	rts			; RTS
CODE_C3E4A7:
	; REP.b #$20
	; LDA.w $0C05
	move.b	(W+$0C06).w, d0
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	cmpi.w	#$0EF0, d0			; CMP.w #$0EF0
	; SEP.b #$20
	bne	CODE_C3E4EC
	; LDA.w $0C25
	move.b	(W+$0C25).w, d0
	andi.b	#$02, d0			; AND.b #$02
	beq	CODE_C3E4EC
	jsr	CODE_C30F12			; JSL.l CODE_C30F12
	addq.b	#1, (W+$0BBF).w			; INC.w $0BBF
	addq.b	#1, (W+$0BC0).w			; INC.w $0BC0
	addq.b	#1, (W+$0BC1).w			; INC.w $0BC1
	addq.b	#1, (W+$0BC2).w			; INC.w $0BC2
	addq.b	#1, (W+$0BC3).w			; INC.w $0BC3
	jsr	CODE_C109CF			; JSL.l CODE_C109CF
	jsr	CODE_C10A0A			; JSL.l CODE_C10A0A
	jsr	CODE_C109AE			; JSL.l CODE_C109AE
	jsr	CODE_C1091D			; JSL.l CODE_C1091D
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
	move.b	#$0A, d0			; LDA.b #$0A
	; STA.w $0B7D
	move.b	d0, (W+$0B7D).w
	jsr	CODE_C01739			; JSL.l CODE_C01739
CODE_C3E4EC:
	rts			; RTS
CODE_C3E4ED:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C3E51C
	; LDA.w $0050
	move.b	(W+$0050).w, d0
	bne	CODE_C3E51B
	; REP.b #$20
	move.w	#$0008, d0			; LDA.w #$0008
	; STA.w $1E02
	ror.w	#8, d0
	move.w	d0, (W+$1E02).w
	ror.w	#8, d0
	move.w	#$0F00, d0			; LDA.w #$0F00
	; STA.w $1DFC
	ror.w	#8, d0
	move.w	d0, (W+$1DFC).w
	ror.w	#8, d0
	move.w	#$1100, d0			; LDA.w #$1100
	; STA.w $1DFA
	ror.w	#8, d0
	move.w	d0, (W+$1DFA).w
	ror.w	#8, d0
	move.w	#$0500, d0			; LDA.w #$0500
	; STA.w $1DFE
	ror.w	#8, d0
	move.w	d0, (W+$1DFE).w
	ror.w	#8, d0
	; STA.w $1E00
	ror.w	#8, d0
	move.w	d0, (W+$1E00).w
	ror.w	#8, d0
	; SEP.b #$20
	jsr	CODE_C30EC4			; JSL.l CODE_C30EC4
	addq.b	#1, $03(a5)			; INC.b $03
CODE_C3E51B:
	rts			; RTS
CODE_C3E51C:
	; REP.b #$30
	; LDA.w $0C04
	move.w	(W+$0C04).w, d0
	ror.w	#8, d0
	; CLC
	addi.w	#$0100, d0			; ADC.w #$0100
	move	sr, d7
	; STA.w $0C04
	ror.w	#8, d0
	move.w	d0, (W+$0C04).w
	ror.w	#8, d0
	move	d7, ccr		; restore saved flags
	bcc	CODE_C3E52D
	; INC.w $0C06
	move.w	(W+$0C06).w, d3
	ror.w	#8, d3
	addq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, (W+$0C06).w
	ror.w	#8, d3
CODE_C3E52D:
	; LDA.w $1DC5
	move.b	(W+$1DC6).w, d0
	lsl.w	#8, d0
	move.b	(W+$1DC5).w, d0
	; CMP.w $1DFC
	move.w	(W+$1DFC).w, d3
	ror.w	#8, d3
	cmp.w	d3, d0
	bne	CODE_C3E53D
	; SEP.b #$20
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
CODE_C3E53D:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
CODE_C3E540:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C3E546
	addq.b	#1, $03(a5)			; INC.b $03
CODE_C3E546:
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
	rts			; RTS
CODE_C3E54D:
	jsr	CODE_C30EE7			; JSL.l CODE_C30EE7
	clr.b	(W+$0BBF).w			; STZ.w $0BBF
	clr.b	(W+$0BC0).w			; STZ.w $0BC0
	clr.b	(W+$0BC1).w			; STZ.w $0BC1
	clr.b	(W+$0BC2).w			; STZ.w $0BC2
	clr.b	(W+$0BC3).w			; STZ.w $0BC3
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
	rts			; RTS
CODE_C3E692:
	move.b	#$15, d0			; LDA.b #$15
	; STA.w $00BA
	move.b	d0, (W+$00BA).w
	move.b	#$02, d0			; LDA.b #$02
	; STA.w $00BB
	move.b	d0, (W+$00BB).w
	move.b	#$02, d0			; LDA.b #$02
	; STA.w $00BC
	move.b	d0, (W+$00BC).w
	move.b	#$20, d0			; LDA.b #$20
	; STA.w $00BD
	move.b	d0, (W+$00BD).w
	clr.b	(W+$0300).w			; STZ.w $0300
	clr.b	(W+$0301).w			; STZ.w $0301
	addq.b	#1, (W+$00C9).w			; INC.w $00C9
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$FF, d0			; LDA.b #$FF
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $0B
	move.b	d0, $0B(a5)
	rts			; RTS
