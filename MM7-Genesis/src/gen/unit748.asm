; ---------------------------------------------------------------------------
; unit748: Bank $C3 upper (shard c3b) object/stage routines. D = a5, DB = $80.
; ---------------------------------------------------------------------------

CODE_C3B30B:
	; LDA.b $01
	move.b	$01(a5), d0
	bne	CODE_C3B32E		; BNE.b CODE_C3B32E
	; LDA.l $7EFD63
	move.b	(WRAM7E+$7D63).l, d0
	; STA.b $15
	move.b	d0, $15(a5)
	; LDA.l $7EFE63
	move.b	(WRAM7E+$7E63).l, d0
	ori.b	#$30, d0		; ORA.b #$30
	; STA.b $14
	move.b	d0, $14(a5)
	move.b	#$63, d0		; LDA.b #$63
	; STA.b $12
	move.b	d0, $12(a5)
	move.b	#$03, d0		; LDA.b #$03
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
	move.b	#$06, d0		; LDA.b #$06
	; STA.b $0F
	move.b	d0, $0F(a5)
	; STA.b $01
	move.b	d0, $01(a5)
	rts		; RTS
CODE_C3B32E:
	jsr	CODE_C03C17		; JSL.l CODE_C03C17
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	rts		; RTS

CODE_C3B39E:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JSR.w (DATA_C3B3A8,x)
	add.w	d3, d3
	lea	DATA_C3B3A8_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	rts		; RTS

CODE_C3B7D4:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C3B7D9,x)
	add.w	d3, d3
	lea	DATA_C3B7D9_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C3B8AD:
	jsr	CODE_C3B8B1		; JSR.w CODE_C3B8B1
	rts		; RTL

CODE_C3B9A0:
	; LDX.b $0C
	LDW	$0C(a5), d1
	; LDA.w $002E,x
	lea	(W+$002E).w, a0
	move.b	(a0,d1.w), d0
	move	sr, d7		; SEP #$10 before branch: keep flags
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
	move	d7, ccr
	beq	CODE_C3BA29		; BEQ.b CODE_C3BA29
	; LDX.b $0B
	move.b	$0B(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C3B9B0,x)
	add.w	d3, d3
	lea	DATA_C3B9B0_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)
CODE_C3BA29:
	; LDA.b $0B
	move.b	$0B(a5), d0
	bne	CODE_C3BA9D		; BNE.b CODE_C3BA9D
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
	rts		; RTS
CODE_C3BA9D:
	jsr	CODE_C10165		; JSL.l CODE_C10165
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
	rts		; RTS

CODE_C3BB3B:
	; LDA.w $00BE
	move.b	(W+$00BE).w, d0
	subq.b	#1, d0		; DEC
	; STA.w $00BE
	move.b	d0, (W+$00BE).w
	; STA.w $00BF
	move.b	d0, (W+$00BF).w
	; STA.w $00C0
	move.b	d0, (W+$00C0).w
	bne	CODE_C3BB4E		; BNE.b CODE_C3BB4E
	move.b	#$04, d0		; LDA.b #$04
	; STA.b $01
	move.b	d0, $01(a5)
CODE_C3BB4E:
	jsr	CODE_C03C98		; JSL.l CODE_C03C98
	rts		; RTS

CODE_C3BC2A:
	; LDA.b $01
	move.b	$01(a5), d0
	bne	CODE_C3BC5B		; BNE.b CODE_C3BC5B
	; INC.b $01
	addq.b	#1, $01(a5)
	move.b	#$09, d0		; LDA.b #$09
	; STA.b $12
	move.b	d0, $12(a5)
	; STZ.b $15
	clr.b	$15(a5)
	move.b	#$26, d0		; LDA.b #$26
	; STA.b $14
	move.b	d0, $14(a5)
	; STZ.b $0F
	clr.b	$0F(a5)
	move.b	#$16, d0		; LDA.b #$16
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
	jsr	CODE_C1023D		; JSL.l CODE_C1023D
	andi.b	#$03, d0		; AND.b #$03
	addi.b	#$0E, d0		; ADC.b #$0E
	lsl.b	#1, d0		; ASL
	lsl.b	#1, d0		; ASL
	move.b	d0, d1		; TAX
	; LDA.w DATA_80E893,x
	lea	(DATA_80E893).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; STA.b $18
	STW	d0, $18(a5)
	; LDA.w DATA_80E893+$02,x
	lea	(DATA_80E893+$02).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; STA.b $1A
	STW	d0, $1A(a5)
	rts		; RTS
CODE_C3BC5B:
	jsr	CODE_C102CD		; JSL.l CODE_C102CD
	; LDA.b $16
	move.b	$16(a5), d0
	subq.b	#1, d0		; DEC
	bne	CODE_C3BC6D		; BNE.b CODE_C3BC6D
	; BIT.b $17
	tst.b	$17(a5)		; BIT: N only. Z form needs: move.b mem,d3 / and.b d0,d3
	bpl	CODE_C3BC6D		; BPL.b CODE_C3BC6D
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
	rts		; RTS
CODE_C3BC6D:
	jsr	CODE_C03C17		; JSL.l CODE_C03C17
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	rts		; RTS

CODE_C3BD26:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JSR.w (DATA_C3BD2C,x)
	add.w	d3, d3
	lea	DATA_C3BD2C_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts		; RTS

CODE_C3BDAA:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JSR.w (DATA_C3BDC1,x)
	add.w	d3, d3
	lea	DATA_C3BDC1_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	; LDX.b $02
	LDW	$02(a5), d1
	; LDA.w $0001,x
	lea	(W+$0001).w, a0
	move.b	(a0,d1.w), d0
	cmpi.b	#$04, d0		; CMP.b #$04
	move	sr, d7		; SEP #$10 before branch: keep flags
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
	move	d7, ccr
	bne	CODE_C3BDC0		; BNE.b CODE_C3BDC0
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
CODE_C3BDC0:
	rts		; RTS

CODE_C3BDFD:
	; LDX.b $0B
	move.b	$0B(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C3BE02,x)
	add.w	d3, d3
	lea	DATA_C3BE02_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C3D245:
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C3D24A,x)
	add.w	d3, d3
	lea	DATA_C3D24A_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C3D2A5:
	; LDA.w $0BE9
	move.b	(W+$0BE9).w, d0
	bne	CODE_C3D2AB		; BNE.b CODE_C3D2AB
	rts		; RTS
CODE_C3D2AB:
	jsr	CODE_C03C17		; JSL.l CODE_C03C17
	; LDA.b $17
	move.b	$17(a5), d0
	bpl	CODE_C3D2BB		; BPL.b CODE_C3D2BB
	; INC.w $0BE8
	addq.b	#1, (W+$0BE8).w
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
	rts		; RTS
CODE_C3D2BB:
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	rts		; RTS

CODE_C3D2C0:
	; LDA.b $02
	move.b	$02(a5), d0
	bne	CODE_C3D2CA		; BNE.b CODE_C3D2CA
	; INC.b $02
	addq.b	#1, $02(a5)
	move.b	#$78, d0		; LDA.b #$78
	; STA.b $03
	move.b	d0, $03(a5)
CODE_C3D2CA:
	; LDA.b $03
	move.b	$03(a5), d0
	beq	CODE_C3D2D1		; BEQ.b CODE_C3D2D1
	; DEC.b $03
	subq.b	#1, $03(a5)
	rts		; RTS
CODE_C3D2D1:
	; LDA.b $17
	move.b	$17(a5), d0
	bpl	CODE_C3D2E3		; BPL.b CODE_C3D2E3
	move.b	#$77, d0		; LDA.b #$77
	jsr	CODE_C03205		; JSL.l CODE_C03205
	; INC.w $0BE9
	addq.b	#1, (W+$0BE9).w
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
	rts		; RTS
CODE_C3D2E3:
	jsr	CODE_C03C17		; JSL.l CODE_C03C17
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	rts		; RTS

CODE_C3D2EC:
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3		; JSR.w (DATA_C3D2F6,x)
	add.w	d3, d3
	lea	DATA_C3D2F6_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
CODE_C3D2F1:
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	rts		; RTS

CODE_C3D355:
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3		; JSR.w (DATA_C3D370,x)
	add.w	d3, d3
	lea	DATA_C3D370_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	tst.w	d0
	subi.w	#$00B3, d0		; SBC.w #$00B3
	eori.w	#$FFFF, d0		; EOR.w #$FFFF
	addq.w	#1, d0		; INC
	; STA.w $00AE
	STW	d0, (W+$00AE).w
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	rts		; RTS

CODE_C3D467:
	; LDA.b $02
	move.b	$02(a5), d0
	bne	CODE_C3D47B		; BNE.b CODE_C3D47B
	move.w	#$FE00, d0		; LDA.w #$FE00
	; STA.b $18
	STW	d0, $18(a5)
	move.w	#$FF00, d0		; LDA.w #$FF00
	; STA.b $1A
	STW	d0, $1A(a5)
	; INC.b $02
	addq.b	#1, $02(a5)
CODE_C3D47B:
	; LDA.b $1A
	LDW	$1A(a5), d0
	beq	CODE_C3D487		; BEQ.b CODE_C3D487
	addi.w	#$0004, d0		; ADC.w #$0004
	; STA.b $1A
	STW	d0, $1A(a5)
CODE_C3D487:
	jsr	CODE_C102CD		; JSL.l CODE_C102CD
	; LDA.b $06
	move.b	$06(a5), d0
	bpl	CODE_C3D496		; BPL.b CODE_C3D496
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
	rts		; RTS
CODE_C3D496:
	jsr	CODE_C03C17		; JSL.l CODE_C03C17
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	rts		; RTS

CODE_C3D49F:
	; LDA.b $02
	move.b	$02(a5), d0
	bne	CODE_C3D4B2		; BNE.b CODE_C3D4B2
	jsr	CODE_C03C17		; JSL.l CODE_C03C17
	; LDA.b $17
	move.b	$17(a5), d0
	bpl	CODE_C3D4AD		; BPL.b CODE_C3D4AD
	; INC.b $02
	addq.b	#1, $02(a5)
CODE_C3D4AD:
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	rts		; RTS
CODE_C3D4B2:
	; LDA.w $00BE
	move.b	(W+$00BE).w, d0
	addq.b	#1, d0		; INC
	; STA.w $00BE
	move.b	d0, (W+$00BE).w
	; STA.w $00BF
	move.b	d0, (W+$00BF).w
	; STA.w $00C0
	move.b	d0, (W+$00C0).w
	cmpi.b	#$1F, d0		; CMP.b #$1F
	blo	CODE_C3D4CB		; BCC.b CODE_C3D4CB
	; INC.w $0BE8
	addq.b	#1, (W+$0BE8).w
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
	rts		; RTS
CODE_C3D4CB:
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	rts		; RTS

CODE_C3D4D0:
	; LDA.w $00AE
	LDW	(W+$00AE).w, d0
	eori.w	#$FFFF, d0		; EOR.w #$FFFF
	addq.w	#1, d0		; INC
	addi.w	#$00A2, d0		; ADC.w #$00A2
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	move.b	#$02, d0		; LDA.b #$02
	; STA.b $0F
	move.b	d0, $0F(a5)
	; LDA.w $0BE9
	move.b	(W+$0BE9).w, d0
	bne	CODE_C3D4EE		; BNE.b CODE_C3D4EE
	jsr	CODE_C03C17		; JSL.l CODE_C03C17
CODE_C3D4EE:
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	rts		; RTS

CODE_C3D4F3:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C3D4F8,x)
	add.w	d3, d3
	lea	DATA_C3D4F8_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C3D6AF:
	; LDA.b $08
	LDW	$08(a5), d0
	; CMP.w $0C08
	LDW	(W+$0C08).w, d3
	cmp.w	d3, d0
	move	sr, d7		; keep carry across stores
	move	d7, ccr
	blo	CODE_C3D6C5		; BCC.b CODE_C3D6C5
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$0F, d0		; AND.b #$0F
	; CMP.w $0B7E
	cmp.b	(W+$0B7E).w, d0
	beq	CODE_C3D6D7		; BEQ.b CODE_C3D6D7
	bra	CODE_C3D6D0		; BRA.b CODE_C3D6D0
CODE_C3D6C5:
	; LDA.b $0B
	move.b	$0B(a5), d0
	lsr.b	#1, d0		; LSR
	lsr.b	#1, d0		; LSR
	lsr.b	#1, d0		; LSR
	lsr.b	#1, d0		; LSR
	; CMP.w $0B7E
	cmp.b	(W+$0B7E).w, d0
	beq	CODE_C3D6D7		; BEQ.b CODE_C3D6D7
CODE_C3D6D0:
	; STA.w $0B7E
	move.b	d0, (W+$0B7E).w
	jsr	CODE_C3FF6B		; JSL.l CODE_C3FF6B
CODE_C3D6D7:
	jsr	CODE_C100F0		; JSL.l CODE_C100F0
	bcc	CODE_C3D6E1		; BCC.b CODE_C3D6E1
	jsr	CODE_C108DE		; JSL.l CODE_C108DE
CODE_C3D6E1:
	rts		; RTS

CODE_C3D719:
	; LDA.b $08
	LDW	$08(a5), d0
	; CMP.w $0C08
	LDW	(W+$0C08).w, d3
	cmp.w	d3, d0
	move	sr, d7		; keep carry across stores
	move	d7, ccr
	blo	CODE_C3D72F		; BCC.b CODE_C3D72F
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$0F, d0		; AND.b #$0F
	; CMP.w $0B7F
	cmp.b	(W+$0B7F).w, d0
	beq	CODE_C3D745		; BEQ.b CODE_C3D745
	bra	CODE_C3D73A		; BRA.b CODE_C3D73A
CODE_C3D72F:
	; LDA.b $0B
	move.b	$0B(a5), d0
	lsr.b	#1, d0		; LSR
	lsr.b	#1, d0		; LSR
	lsr.b	#1, d0		; LSR
	lsr.b	#1, d0		; LSR
	; CMP.w $0B7F
	cmp.b	(W+$0B7F).w, d0
	beq	CODE_C3D745		; BEQ.b CODE_C3D745
CODE_C3D73A:
	; STA.w $0B7F
	move.b	d0, (W+$0B7F).w
	jsr	CODE_C02594		; JSL.l CODE_C02594
	jsr	CODE_C025C2		; JSL.l CODE_C025C2
CODE_C3D745:
	jsr	CODE_C100F0		; JSL.l CODE_C100F0
	bcc	CODE_C3D74F		; BCC.b CODE_C3D74F
	jsr	CODE_C108DE		; JSL.l CODE_C108DE
CODE_C3D74F:
	rts		; RTS

CODE_C3D783:
	; LDA.b $08
	LDW	$08(a5), d0
	; CMP.w $0C08
	LDW	(W+$0C08).w, d3
	cmp.w	d3, d0
	move	sr, d7		; keep carry across stores
	move	d7, ccr
	blo	CODE_C3D799		; BCC.b CODE_C3D799
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$0F, d0		; AND.b #$0F
	; CMP.w $0B80
	cmp.b	(W+$0B80).w, d0
	beq	CODE_C3D7AB		; BEQ.b CODE_C3D7AB
	bra	CODE_C3D7A4		; BRA.b CODE_C3D7A4
CODE_C3D799:
	; LDA.b $0B
	move.b	$0B(a5), d0
	lsr.b	#1, d0		; LSR
	lsr.b	#1, d0		; LSR
	lsr.b	#1, d0		; LSR
	lsr.b	#1, d0		; LSR
	; CMP.w $0B80
	cmp.b	(W+$0B80).w, d0
	beq	CODE_C3D7AB		; BEQ.b CODE_C3D7AB
CODE_C3D7A4:
	; STA.w $0B80
	move.b	d0, (W+$0B80).w
	jsr	CODE_C00876		; JSL.l CODE_C00876
CODE_C3D7AB:
	jsr	CODE_C100F0		; JSL.l CODE_C100F0
	bcc	CODE_C3D7B5		; BCC.b CODE_C3D7B5
	jsr	CODE_C108DE		; JSL.l CODE_C108DE
CODE_C3D7B5:
	rts		; RTS

CODE_C3D9A3:
	; LDX.b $03
	move.b	$03(a5), d1
	; LDY.b $02
	move.b	$02(a5), d2
	bne	CODE_C3D9CB		; BNE.b CODE_C3D9CB
	; LDA.w $0C00,x
	lea	(W+$0C00).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	subi.w	#$0180, d0		; SBC.w #$0180
	move	sr, d7		; keep carry across stores
	; STA.w $0C00,x
	lea	(W+$0C00).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	move	d7, ccr
	bhs	CODE_C3D9BA		; BCS.b CODE_C3D9BA
	; DEC.w $0C02,x
	lea	(W+$0C02).w, a0
	move.b	1(a0,d1.w), d3
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	subq.w	#1, d3
	lea	(W+$0C02).w, a0
	move.b	d3, (a0,d1.w)
	ror.w	#8, d3
	move.b	d3, 1(a0,d1.w)
	ror.w	#8, d3
CODE_C3D9BA:
	; LDA.w $1DFE
	LDW	(W+$1DFE).w, d0
	; LDY.b $0B
	move.b	$0B(a5), d2
	bpl	CODE_C3D9C4		; BPL.b CODE_C3D9C4
	; LDA.w $1DFA
	LDW	(W+$1DFA).w, d0
CODE_C3D9C4:
	; CMP.w $1DC1,x
	lea	(W+$1DC1).w, a0
	move.b	1(a0,d1.w), d3
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	cmp.w	d3, d0
	bne	CODE_C3DA10		; BNE.b CODE_C3DA10
	; INC.b $02
	LDW	$02(a5), d3
	addq.w	#1, d3
	STW	d3, $02(a5)
CODE_C3D9CB:
	; LDY.w $0050
	move.b	(W+$0050).w, d2
	bne	CODE_C3DA10		; BNE.b CODE_C3DA10
	move.b	#$06, d2		; LDY.b #$06
	; STY.b $01
	move.b	d2, $01(a5)
	; LDY.b $0E
	LDW	$0E(a5), d2
	; LDA.w $0000,y
	lea	(W+$0000).w, a0
	move.b	1(a0,d2.w), d0
	lsl.w	#8, d0
	move.b	(a0,d2.w), d0
	tst.w	d0
	; STA.w $1DFA
	STW	d0, (W+$1DFA).w
	; LDA.w $0002,y
	lea	(W+$0002).w, a0
	move.b	1(a0,d2.w), d0
	lsl.w	#8, d0
	move.b	(a0,d2.w), d0
	tst.w	d0
	; STA.w $1DFC
	STW	d0, (W+$1DFC).w
	; LDA.w $0004,y
	lea	(W+$0004).w, a0
	move.b	1(a0,d2.w), d0
	lsl.w	#8, d0
	move.b	(a0,d2.w), d0
	tst.w	d0
	; STA.w $1DFE
	STW	d0, (W+$1DFE).w
	; LDA.w $0006,y
	lea	(W+$0006).w, a0
	move.b	1(a0,d2.w), d0
	lsl.w	#8, d0
	move.b	(a0,d2.w), d0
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
CODE_C3DA10:
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
	rts		; RTS

DATA_C3B3A8_68k:
	dc.l	CODE_C3B3B4
	dc.l	CODE_C3B42D
	dc.l	CODE_C3B450
	dc.l	CODE_C3B493
	dc.l	CODE_C3B4A8
	dc.l	CODE_C3B4EB

DATA_C3B7D9_68k:
	dc.l	CODE_C3B7DD
	dc.l	CODE_C3B810

DATA_C3B9B0_68k:
	dc.l	CODE_C3B9B4
	dc.l	CODE_C3BA63

DATA_C3BD2C_68k:
	dc.l	CODE_C3BD32
	dc.l	CODE_C3BD6C
	dc.l	CODE_C3BDA1

DATA_C3BDC1_68k:
	dc.l	CODE_C3BDC5
	dc.l	CODE_C3BDE6

DATA_C3BE02_68k:
	dc.l	CODE_C3BE14
	dc.l	CODE_C3BE9A
	dc.l	CODE_C3BEEC
	dc.l	CODE_C3BF33
	dc.l	CODE_C3BE14
	dc.l	CODE_C3BF9B
	dc.l	CODE_C3BFFE
	dc.l	CODE_C3C07B
	dc.l	CODE_C3C0EF

DATA_C3D24A_68k:
	dc.l	CODE_C3D250
	dc.l	CODE_C3D26E
	dc.l	CODE_C3D29C

DATA_C3D2F6_68k:
	dc.l	CODE_C3D2FE
	dc.l	CODE_C3D312
	dc.l	CODE_C3D32C
	dc.l	CODE_C3D34D

DATA_C3D370_68k:
	dc.l	CODE_C3D37E
	dc.l	CODE_C3D385
	dc.l	CODE_C3D3A2
	dc.l	CODE_C3D3C0
	dc.l	CODE_C3D413
	dc.l	CODE_C3D426
	dc.l	CODE_C3D437

DATA_C3D4F8_68k:
	dc.l	CODE_C3D504
	dc.l	CODE_C3D58F
	dc.l	CODE_C3D5F2
	dc.l	CODE_C3D5C2
	dc.l	CODE_C3D5CC
	dc.l	CODE_C3D5BD
