; ---------------------------------------------------------------------------
; unit749: Bank $C3 upper (shard c3b) object/stage routines. D = a5, DB = $80.
; ---------------------------------------------------------------------------

CODE_C3DA84:
	; LDX.b $03
	move.b	$03(a5), d1
	; LDY.b $02
	move.b	$02(a5), d2
	bne	CODE_C3DAC1		; BNE.b CODE_C3DAC1
	; LDY.b $0B
	move.b	$0B(a5), d2
	bpl	CODE_C3DAA1		; BPL.b CODE_C3DAA1
	; LDA.w $0C04
	LDW	(W+$0C04).w, d0
	addi.w	#$0180, d0		; ADC.w #$0180
	move	sr, d7		; keep carry across stores
	; STA.w $0C04
	STW	d0, (W+$0C04).w
	move	d7, ccr
	bcc	CODE_C3DAB0		; BCC.b CODE_C3DAB0
	; INC.w $0C06
	LDW	(W+$0C06).w, d3
	addq.w	#1, d3
	STW	d3, (W+$0C06).w
	bra	CODE_C3DAB0		; BRA.b CODE_C3DAB0
CODE_C3DAA1:
	; LDA.w $0C07
	move.b	(W+$0C08).w, d0
	lsl.w	#8, d0
	move.b	(W+$0C07).w, d0
	tst.w	d0
	addi.w	#$0180, d0		; ADC.w #$0180
	move	sr, d7		; keep carry across stores
	; STA.w $0C07
	move.b	d0, (W+$0C07).w
	ror.w	#8, d0
	move.b	d0, (W+$0C08).w
	ror.w	#8, d0
	move	d7, ccr
	bcc	CODE_C3DAB0		; BCC.b CODE_C3DAB0
	; INC.w $0C09
	move.b	(W+$0C0A).w, d3
	lsl.w	#8, d3
	move.b	(W+$0C09).w, d3
	addq.w	#1, d3
	move.b	d3, (W+$0C09).w
	ror.w	#8, d3
	move.b	d3, (W+$0C0A).w
	ror.w	#8, d3
CODE_C3DAB0:
	; LDA.w $1DFE
	LDW	(W+$1DFE).w, d0
	; LDY.b $0B
	move.b	$0B(a5), d2
	bpl	CODE_C3DABA		; BPL.b CODE_C3DABA
	; LDA.w $1DFA
	LDW	(W+$1DFA).w, d0
CODE_C3DABA:
	; CMP.w $1DC1,x
	lea	(W+$1DC1).w, a0
	move.b	1(a0,d1.w), d3
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	cmp.w	d3, d0
	bne	CODE_C3DB06		; BNE.b CODE_C3DB06
	; INC.b $02
	LDW	$02(a5), d3
	addq.w	#1, d3
	STW	d3, $02(a5)
CODE_C3DAC1:
	; LDX.w $0050
	move.b	(W+$0050).w, d1
	bne	CODE_C3DB06		; BNE.b CODE_C3DB06
	move.b	#$02, d1		; LDX.b #$02
	; STX.b $01
	move.b	d1, $01(a5)
	; LDX.b $0E
	LDW	$0E(a5), d1
	; LDA.w $0008,x
	lea	(W+$0008).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; STA.w $1DFA
	STW	d0, (W+$1DFA).w
	; LDA.w $000A,x
	lea	(W+$000A).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; STA.w $1DFC
	STW	d0, (W+$1DFC).w
	; LDA.w $000C,x
	lea	(W+$000C).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; STA.w $1DFE
	STW	d0, (W+$1DFE).w
	; LDA.w $000E,x
	lea	(W+$000E).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; STA.w $1E00
	STW	d0, (W+$1E00).w
	move.w	#$0003, d0		; LDA.w #$0003
	; STA.w $1E02
	STW	d0, (W+$1E02).w
	; DEC.w $0BBF
	subq.b	#1, (W+$0BBF).w
	; DEC.w $0BC0
	subq.b	#1, (W+$0BC0).w
	; DEC.w $0BC1
	subq.b	#1, (W+$0BC1).w
	; DEC.w $0BC2
	subq.b	#1, (W+$0BC2).w
	; DEC.w $0BC3
	subq.b	#1, (W+$0BC3).w
	; DEC.w $0BC6
	subq.b	#1, (W+$0BC6).w
	; STZ.b $02
	clr.b	$02(a5)
	jsr	CODE_C30EE7		; JSL.l CODE_C30EE7
CODE_C3DB06:
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
	rts		; RTS

CODE_C3DC66:
	move.b	#$00, d0		; LDA.b #$00
	bra	CODE_C3DC6C		; BRA.b CODE_C3DC6C
CODE_C3DC6A:
	move.b	#$01, d0		; LDA.b #$01
CODE_C3DC6C:
	jsr	CODE_C3DD23		; JSR.w CODE_C3DD23
	move.b	#$15, d0		; LDA.b #$15
	; STA.w $00BA
	move.b	d0, (W+$00BA).w
	move.b	#$02, d0		; LDA.b #$02
	; STA.w $00BB
	move.b	d0, (W+$00BB).w
	move.b	#$02, d0		; LDA.b #$02
	; STA.w $00BC
	move.b	d0, (W+$00BC).w
	move.b	#$20, d0		; LDA.b #$20
	; STA.w $00BD
	move.b	d0, (W+$00BD).w
	rts		; RTS

CODE_C3DC84:
	move.b	#$17, d0		; LDA.b #$17
	; STA.w $00BA
	move.b	d0, (W+$00BA).w
	; STZ.w $00BB
	clr.b	(W+$00BB).w
	; STZ.w $00BC
	clr.b	(W+$00BC).w
	; STZ.w $00BD
	clr.b	(W+$00BD).w
	move.b	#$0C, d2		; LDY.b #$0C
	jsr	CODE_C3DD56		; JSR.w CODE_C3DD56
	move.b	#$09, d0		; LDA.b #$09
	; STA.w $0004
	move.b	d0, (W+$0004).w
	move.b	#$06, d2		; LDY.b #$06
	jmp	CODE_C3DD59		; JMP.w CODE_C3DD59

CODE_C3DCA1:
	rts		; RTS

CODE_C3DCA2:
	rts		; RTS

CODE_C3DCB7:
	jsr	CODE_C3DDBD		; JSR.w CODE_C3DDBD
	move.b	#$04, d0		; LDA.b #$04
	jmp	CODE_C3DD23		; JMP.w CODE_C3DD23

CODE_C3DCBF:
	move.b	#$21, d0		; LDA.b #$21
	; STA.w $0004
	move.b	d0, (W+$0004).w
	move.b	#$06, d2		; LDY.b #$06
	jsr	CODE_C3DD59		; JSR.w CODE_C3DD59
	move.b	#$40, d0		; LDA.b #$40
	; STA.w $0004
	move.b	d0, (W+$0004).w
	move.b	#$00, d2		; LDY.b #$00
	jsr	CODE_C3DD59		; JSR.w CODE_C3DD59
	move.b	#$2E, d0		; LDA.b #$2E
	; STA.w $0004
	move.b	d0, (W+$0004).w
	move.b	#$00, d2		; LDY.b #$00
	jsr	CODE_C3DD59		; JSR.w CODE_C3DD59
	move.b	#$2F, d0		; LDA.b #$2F
	; STA.w $0004
	move.b	d0, (W+$0004).w
	move.b	#$00, d2		; LDY.b #$00
	jmp	CODE_C3DD59		; JMP.w CODE_C3DD59

CODE_C3DCE7:
	jsr	CODE_C3DDBD		; JSR.w CODE_C3DDBD
	move.b	#$05, d0		; LDA.b #$05
	jmp	CODE_C3DD23		; JMP.w CODE_C3DD23

CODE_C3DCEF:
	move.b	#$21, d0		; LDA.b #$21
	; STA.w $0004
	move.b	d0, (W+$0004).w
	move.b	#$06, d2		; LDY.b #$06
	jsr	CODE_C3DD59		; JSR.w CODE_C3DD59
	move.b	#$40, d0		; LDA.b #$40
	; STA.w $0004
	move.b	d0, (W+$0004).w
	move.b	#$00, d2		; LDY.b #$00
	jsr	CODE_C3DD59		; JSR.w CODE_C3DD59
	move.b	#$05, d0		; LDA.b #$05
	; STA.w $0004
	move.b	d0, (W+$0004).w
	move.b	#$0C, d2		; LDY.b #$0C
	jmp	CODE_C3DD59		; JMP.w CODE_C3DD59

CODE_C3DD0D:
	move.b	#$02, d0		; LDA.b #$02
	; STA.w $00BC
	move.b	d0, (W+$00BC).w
	move.b	#$7F, d0		; LDA.b #$7F
	; STA.w $00BD
	move.b	d0, (W+$00BD).w
	move.b	#$17, d0		; LDA.b #$17
	; STA.w $00BA
	move.b	d0, (W+$00BA).w
	move.b	#$15, d0		; LDA.b #$15
	; STA.w $00BB
	move.b	d0, (W+$00BB).w
	rts		; RTS

CODE_C3DD22:
	rts		; RTS

CODE_C3DD9F:
	jsr	CODE_C10893		; JSL.l CODE_C10893
	rts		; RTS

CODE_C3DDA4:
	jsr	CODE_C1083B		; JSL.l CODE_C1083B
	rts		; RTS

CODE_C3DDAE:
	jsr	CODE_C1086D		; JSL.l CODE_C1086D
	rts		; RTS

CODE_C3DDC8:
	; LDA.b $01
	move.b	$01(a5), d0
	bne	CODE_C3DDE0		; BNE.b CODE_C3DDE0
	; INC.b $01
	addq.b	#1, $01(a5)
	; STZ.b $02
	clr.b	$02(a5)
CODE_C3DDD0:
	; STZ.w $00BE
	clr.b	(W+$00BE).w
	; STZ.w $00BF
	clr.b	(W+$00BF).w
	; STZ.w $00C0
	clr.b	(W+$00C0).w
	; STZ.w $0BE8
	clr.b	(W+$0BE8).w
	; STZ.w $0BE9
	clr.b	(W+$0BE9).w
	rts		; RTS
CODE_C3DDE0:
	; LDA.w $0B7D
	move.b	(W+$0B7D).w, d0
	cmpi.b	#$08, d0		; CMP.b #$08
	bne	CODE_C3DDED		; BNE.b CODE_C3DDED
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
	bra	CODE_C3DDD0		; BRA.b CODE_C3DDD0
CODE_C3DDED:
	; LDA.w $0BE9
	move.b	(W+$0BE9).w, d0
	bne	CODE_C3DDFC		; BNE.b CODE_C3DDFC
	; LDA.b $04
	move.b	$04(a5), d0
	beq	CODE_C3DDFC		; BEQ.b CODE_C3DDFC
	move.b	#$5E, d0		; LDA.b #$5E
	jsr	CODE_C03205		; JSL.l CODE_C03205
CODE_C3DDFC:
	; LDA.w $0BE9
	move.b	(W+$0BE9).w, d0
	; STA.b $04
	move.b	d0, $04(a5)
	; LDX.w $1DC8
	LDW	(W+$1DC8).w, d1
	cmpi.w	#$0300, d1		; CPX.w #$0300
	beq	CODE_C3DE10		; BEQ.b CODE_C3DE10
	cmpi.w	#$0100, d1		; CPX.w #$0100
	bne	CODE_C3DE13		; BNE.b CODE_C3DE13
CODE_C3DE10:
	; STZ.w $0BE9
	clr.b	(W+$0BE9).w
CODE_C3DE13:
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
	; LDA.w $0BE8
	move.b	(W+$0BE8).w, d0
	beq	CODE_C3DE53		; BEQ.b CODE_C3DE53
	; LDA.b $02
	move.b	$02(a5), d0
	bne	CODE_C3DE2C		; BNE.b CODE_C3DE2C
	; INC.w $00BE
	addq.b	#1, (W+$00BE).w
	; LDA.w $00BE
	move.b	(W+$00BE).w, d0
	cmpi.b	#$0C, d0		; CMP.b #$0C
	bne	CODE_C3DE2A		; BNE.b CODE_C3DE2A
	; INC.b $02
	addq.b	#1, $02(a5)
CODE_C3DE2A:
	bra	CODE_C3DE40		; BRA.b CODE_C3DE40
CODE_C3DE2C:
	; LDA.b $03
	move.b	$03(a5), d0
	andi.b	#$0F, d0		; AND.b #$0F
	move.b	d0, d1		; TAX
	; LDA.w DATA_80DC0E,x
	lea	(DATA_80DC0E).l, a0
	move.b	(a0,d1.w), d0
	; STA.w $00BE
	move.b	d0, (W+$00BE).w
	move.b	#$03, d0		; LDA.b #$03
	; BIT.w $00D2
	move.b	(W+$00D2).w, d3		; BIT.w $00D2 : Z = (A & M) == 0
	and.b	d0, d3
	bne	CODE_C3DE40		; BNE.b CODE_C3DE40
	; INC.b $03
	addq.b	#1, $03(a5)
CODE_C3DE40:
	move.b	#$37, d0		; LDA.b #$37
	; STA.w $00BD
	move.b	d0, (W+$00BD).w
	; LDA.w $00D2
	move.b	(W+$00D2).w, d0
	andi.b	#$1F, d0		; AND.b #$1F
	bne	CODE_C3DE52		; BNE.b CODE_C3DE52
	move.b	#$74, d0		; LDA.b #$74
	jsr	CODE_C03205		; JSL.l CODE_C03205
CODE_C3DE52:
	rts		; RTS
CODE_C3DE53:
	; LDA.w $00BE
	move.b	(W+$00BE).w, d0
	beq	CODE_C3DE62		; BEQ.b CODE_C3DE62
	; DEC.w $00BE
	subq.b	#1, (W+$00BE).w
	bne	CODE_C3DE62		; BNE.b CODE_C3DE62
	; STZ.w $00BD
	clr.b	(W+$00BD).w
	; STZ.b $03
	clr.b	$03(a5)
CODE_C3DE62:
	; STZ.b $02
	clr.b	$02(a5)
	rts		; RTS

CODE_C3DFB5:
	; LDA.b $01
	move.b	$01(a5), d0
	bne	CODE_C3E006		; BNE.b CODE_C3E006
	; INC.b $01
	addq.b	#1, $01(a5)
	move.b	#$3C, d0		; LDA.b #$3C
	; STA.b $02
	move.b	d0, $02(a5)
	; STA.b $03
	move.b	d0, $03(a5)
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	tst.w	d0
	andi.w	#$FFF0, d0		; AND.w #$FFF0
	ori.w	#$0004, d0		; ORA.w #$0004
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; LDA.b $08
	LDW	$08(a5), d0
	andi.w	#$FFF0, d0		; AND.w #$FFF0
	ori.w	#$0004, d0		; ORA.w #$0004
	; STA.b $08
	STW	d0, $08(a5)
	move.w	a5, d0		; TDC
	subi.w	#$8000, d0
	; STA.w $0000
	STW	d0, (W+$0000).w
	move.w	#$1E60, d1		; LDX.w #$1E60
CODE_C3DFDE:
	; CPX.w $0000
	LDW	(W+$0000).w, d3
	cmp.w	d3, d1
	beq	CODE_C3DFFA		; BEQ.b CODE_C3DFFA
	; LDA.w $000A,x
	lea	(W+$000A).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	andi.w	#$00FF, d0		; AND.w #$00FF
	cmpi.w	#$0011, d0		; CMP.w #$0011
	bne	CODE_C3DFFA		; BNE.b CODE_C3DFFA
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	tst.w	d0
	; CMP.w $0005,x
	lea	(W+$0005).w, a0
	move.b	1(a0,d1.w), d3
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	cmp.w	d3, d0
	bne	CODE_C3DFFA		; BNE.b CODE_C3DFFA
CODE_C3DFF5:
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
	rts		; RTS
CODE_C3DFFA:
	move.w	d1, d0		; TXA
	addi.w	#$0010, d0		; ADC.w #$0010
	move.w	d0, d1		; TAX
	cmpi.w	#$1F60, d1		; CPX.w #$1F60
	blo	CODE_C3DFDE		; BCC.b CODE_C3DFDE
	rts		; RTS
CODE_C3E006:
	; LDA.w $0B7D
	move.b	(W+$0B7D).w, d0
	cmpi.b	#$08, d0		; CMP.b #$08
	beq	CODE_C3DFF5		; BEQ.b CODE_C3DFF5
	; DEC.b $02
	subq.b	#1, $02(a5)
	bne	CODE_C3E034		; BNE.b CODE_C3E034
	jsr	CODE_C1023D		; JSL.l CODE_C1023D
	andi.b	#$1F, d0		; AND #$1F (disasm shows AND.w #$181F: bytes 29 1F 18 = AND #$1F / CLC)
	addi.b	#$18, d0		; CLC : ADC.b #$18
	; STA.b $02
	move.b	d0, $02(a5)
	jsr	CODE_C1023D		; JSL.l CODE_C1023D
	andi.b	#$17, d0		; AND.b #$17
	; STA.w $0004
	move.b	d0, (W+$0004).w
	; STZ.w $0006
	clr.b	(W+$0006).w
	jsr	CODE_C1023D		; JSL.l CODE_C1023D
	andi.b	#$01, d0		; AND.b #$01
	ori.b	#$F0, d0		; ORA.b #$F0
	jsr	CODE_C101BC		; JSL.l CODE_C101BC
CODE_C3E034:
	; DEC.b $03
	subq.b	#1, $03(a5)
	bne	CODE_C3E059		; BNE.b CODE_C3E059
	jsr	CODE_C1023D		; JSL.l CODE_C1023D
	andi.b	#$1F, d0		; AND.b #$1F
	addi.b	#$10, d0		; ADC.b #$10
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$FC, d0		; LDA.b #$FC
	; STA.w $0004
	move.b	d0, (W+$0004).w
	move.b	#$24, d0		; LDA.b #$24
	; STA.w $0006
	move.b	d0, (W+$0006).w
	jsr	CODE_C1023D		; JSL.l CODE_C1023D
	andi.b	#$01, d0		; AND.b #$01
	ori.b	#$F0, d0		; ORA.b #$F0
	jsr	CODE_C101BC		; JSL.l CODE_C101BC
CODE_C3E059:
	rts		; RTS

CODE_C3E05A:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C3E05F,x)
	add.w	d3, d3
	lea	DATA_C3E05F_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C3E307:
	; LDA.b $01
	move.b	$01(a5), d0
	bne	CODE_C3E315		; BNE.b CODE_C3E315
	move.w	#$0001, d0		; LDA.w #$0001
	; STA.b $0E
	STW	d0, $0E(a5)
	; STA.b $01
	move.b	d0, $01(a5)
	ror.w	#8, d0
	move.b	d0, $02(a5)
	ror.w	#8, d0
	rts		; RTS
CODE_C3E315:
	; DEC.b $0E
	LDW	$0E(a5), d3
	subq.w	#1, d3
	STW	d3, $0E(a5)
	bne	CODE_C3E33E		; BNE.b CODE_C3E33E
	jsr	CODE_C10893		; JSL.l CODE_C10893
	bne	CODE_C3E33C		; BNE.b CODE_C3E33C
	; INC.w $0000,x
	lea	(W+$0000).w, a0
	move.b	1(a0,d1.w), d3
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	addq.w	#1, d3
	lea	(W+$0000).w, a0
	move.b	d3, (a0,d1.w)
	ror.w	#8, d3
	move.b	d3, 1(a0,d1.w)
	ror.w	#8, d3
	move.w	#$002E, d0		; LDA.w #$002E
	; STA.w $000A,x
	lea	(W+$000A).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	; STZ.w $0001,x
	lea	(W+$0001).w, a0
	clr.b	(a0,d1.w)
	clr.b	1(a0,d1.w)
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	tst.w	d0
	; STA.w $0005,x
	lea	(W+$0005).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	; LDA.b $08
	LDW	$08(a5), d0
	; STA.w $0008,x
	lea	(W+$0008).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	move.w	#$012B, d0		; LDA.w #$012B
	; STA.b $0E
	STW	d0, $0E(a5)
CODE_C3E33C:
	; INC.b $0E
	LDW	$0E(a5), d3
	addq.w	#1, d3
	STW	d3, $0E(a5)
CODE_C3E33E:
	rts		; RTS

CODE_C3E33F:
	move.b	#$10, d0		; LDA.b #$10
	jsr	CODE_C30E4E		; JSL.l CODE_C30E4E
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
	rts		; RTS

CODE_C3E34A:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C3E34F,x)
	add.w	d3, d3
	lea	DATA_C3E34F_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3E05F_68k:
	dc.l	CODE_C3E07A
	dc.l	CODE_C3E121
	dc.l	CODE_C3E1D4
	dc.l	CODE_C3E1E4
	dc.l	CODE_C3E23F
	dc.l	CODE_C3E07A
	dc.l	CODE_C3E121
	dc.l	CODE_C3E24A

DATA_C3E34F_68k:
	dc.l	CODE_C3E355
	dc.l	CODE_C3E397
	dc.l	CODE_C3E49A
