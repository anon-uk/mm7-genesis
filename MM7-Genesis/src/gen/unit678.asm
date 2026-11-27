; ---------------------------------------------------------------------------
; unit678: Bank $C3 routines CODE_C33639 .. CODE_C34DF3 (shard c3a). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit678.notes.md.
; ---------------------------------------------------------------------------

CODE_C33639:
	rts			; RTS
CODE_C3363A:
	rts			; RTS
CODE_C33E28:
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C33E2E,x)
	add.w	d3, d3
	lea	DATA_C33E2E_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	rts			; RTL
CODE_C33E9E:
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C34019,x)
	add.w	d3, d3
	lea	DATA_C34019_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	; LDA.b $3B
	move.b	$3B(a5), d0
	beq	CODE_C33EBB
	; LDA.b $39
	move.b	$39(a5), d0
	beq	CODE_C33EB3
	jsr	CODE_C3454B			; JSR.w CODE_C3454B
	jsr	CODE_C345A1			; JSR.w CODE_C345A1
	bra	CODE_C33EBF
CODE_C33EB3:
	jsr	CODE_C3454B			; JSR.w CODE_C3454B
	jsr	CODE_C34597			; JSR.w CODE_C34597
	bra	CODE_C33EBF
CODE_C33EBB:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
CODE_C33EBF:
	; LDA.b $39
	move.b	$39(a5), d0
	beq	CODE_C33EC6
	bra	CODE_C33FEB
CODE_C33EC6:
	jsr	CODE_C34620			; JSR.w CODE_C34620
	; REP.b #$30
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; STA.b $37
	move.b	d0, $37(a5)
	ror.w	#8, d0
	move.b	d0, $38(a5)
	ror.w	#8, d0
	; LDX.b $34
	move.w	$34(a5), d1
	ror.w	#8, d1
	; LDA.w $0008,x
	lea	(W).w, a0
	move.b	$09(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	$08(a0,d1.w), d0
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	move.w	#$BCBC, d0			; LDA.w #DATA_80BCBC
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$05, d0			; LDA.b #$05
	; STA.b $30
	move.b	d0, $30(a5)
	; LDA.b $13
	move.b	$13(a5), d0
	cmpi.b	#$23, d0			; CMP.b #$23
	beq	CODE_C33EF6
	cmpi.b	#$24, d0			; CMP.b #$24
	beq	CODE_C33EF6
	cmpi.b	#$25, d0			; CMP.b #$25
	beq	CODE_C33EF6
	; LDA.w $003B,x
	move.b	$3B(a0,d1.w), d0
	; SEP.b #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	tst.b	d0				; Z from the LDA.w $003B,x (andi clobbered it)
	beq	CODE_C33EFA
CODE_C33EF6:
	; SEP.b #$10 (reached from X16 via the BEQs above)
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	clr.b	$30(a5)			; STZ.b $30
CODE_C33EFA:
	; LDA.w $0C2E
	move.b	(W+$0C2E).w, d0
	bne	CODE_C33F02
	bra	CODE_C33FE3
CODE_C33F02:
	jsr	CODE_C30450			; JSL.l CODE_C30450
	bne	CODE_C33F0B
	bra	CODE_C33FE3
CODE_C33F0B:
	; LDA.b $30
	move.b	$30(a5), d0
	bne	CODE_C33F12
	bra	CODE_C33FE3
CODE_C33F12:
	; LDA.b $02
	move.b	$02(a5), d0
	beq	CODE_C33F3D
	; LDA.b $2E
	move.b	$2E(a5), d0
	bne	CODE_C33F3D
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $01
	move.b	d0, $01(a5)
	clr.b	$02(a5)			; STZ.b $02
	clr.b	$03(a5)			; STZ.b $03
	addq.b	#1, (W+$0BCA).w			; INC.w $0BCA
	; REP.b #$10
	; LDX.b $37
	move.b	$38(a5), d1
	lsl.w	#8, d1
	move.b	$37(a5), d1
	; STX.b $08
	ror.w	#8, d1
	move.w	d1, $08(a5)
	ror.w	#8, d1
	; LDX.b $34
	move.w	$34(a5), d1
	ror.w	#8, d1
	move.b	#$04, d0			; LDA.b #$04
	; STA.w $0001,x
	lea	(W).w, a0
	move.b	d0, $01(a0,d1.w)
	clr.b	$02(a0,d1.w)			; STZ.w $0002,x
	clr.b	$03(a0,d1.w)			; STZ.w $0003,x
	; SEP.b #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	bra	CODE_C34015
CODE_C33F3D:
	move.b	#$07, d0			; LDA.b #$07
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$19, d0			; LDA.b #$19
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
	; REP.b #$10
	; LDX.b $34
	move.w	$34(a5), d1
	ror.w	#8, d1
	move.b	#$01, d0			; LDA.b #$01
	; STA.w $0039,x
	lea	(W).w, a0
	move.b	d0, $39(a0,d1.w)
	; STA.b $39
	move.b	d0, $39(a5)
	clr.b	$3B(a5)			; STZ.b $3B
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
	; LDX.w $0BDF
	move.b	(W+$0BE0).w, d1
	lsl.w	#8, d1
	move.b	(W+$0BDF).w, d1
	; BIT.w $0014,x (no consumer)
	; REP.b #$20
	; LDA.b $30
	move.w	$30(a5), d0
	ror.w	#8, d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	lsl.w	#1, d0			; ASL
	move.w	d0, d1			; TAX
	; LDA.w DATA_80FC96,x
	lea	DATA_80FC96, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.w $0004
	ror.w	#8, d0
	move.w	d0, (W+$0004).w
	ror.w	#8, d0
	; LDA.w $0BDE
	move.w	(W+$0BDE).w, d0
	ror.w	#8, d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	; CLC
	; ADC.w $0004
	move.w	(W+$0004).w, d3
	ror.w	#8, d3
	add.w	d3, d0
	move.w	d0, d2			; TAY
	; LDA.w DATA_80FC96,y
	move.b	1(a1,d2.w), d0
	lsl.w	#8, d0
	move.b	(a1,d2.w), d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	; STA.w $0006
	ror.w	#8, d0
	move.w	d0, (W+$0006).w
	ror.w	#8, d0
	cmpi.w	#$0002, d0			; CMP.w #$0002
	bhs	CODE_C33F98
	move.w	#$0200, d0			; LDA.w #$0200
	; STA.w $0008
	ror.w	#8, d0
	move.w	d0, (W+$0008).w
	ror.w	#8, d0
	move.w	#$0002, d0			; LDA.w #$0002
	; STA.w $000A
	ror.w	#8, d0
	move.w	d0, (W+$000A).w
	ror.w	#8, d0
	bra	CODE_C33FA4
CODE_C33F98:
	move.w	#$0400, d0			; LDA.w #$0400
	; STA.w $0008
	ror.w	#8, d0
	move.w	d0, (W+$0008).w
	ror.w	#8, d0
	move.w	#$0004, d0			; LDA.w #$0004
	; STA.w $000A
	ror.w	#8, d0
	move.w	d0, (W+$000A).w
	ror.w	#8, d0
CODE_C33FA4:
	; SEP.b #$20
	; LDX.w $0BDF
	move.b	(W+$0BE0).w, d1
	lsl.w	#8, d1
	move.b	(W+$0BDF).w, d1
	lea	(W).w, a0
	btst	#6, $14(a0,d1.w)			; BIT.w $0014,x
	move	sr, d7
	; REP.b #$20
	; LDA.w $000A
	move.w	(W+$000A).w, d0
	ror.w	#8, d0
	eori.w	#$FFFF, d0			; EOR.w #$FFFF
	addq.w	#1, d0			; INC
	; STA.w $000C
	ror.w	#8, d0
	move.w	d0, (W+$000C).w
	ror.w	#8, d0
	; LDA.w $0008
	move.w	(W+$0008).w, d0
	ror.w	#8, d0
	move	d7, ccr		; restore saved flags
	bne	CODE_C33FCD
	; LDA.w $0008
	move.w	(W+$0008).w, d0
	ror.w	#8, d0
	eori.w	#$FFFF, d0			; EOR.w #$FFFF
	addq.w	#1, d0			; INC
	; STA.w $0008
	ror.w	#8, d0
	move.w	d0, (W+$0008).w
	ror.w	#8, d0
	; LDA.w $000A
	move.w	(W+$000A).w, d0
	ror.w	#8, d0
	; STA.w $000C
	ror.w	#8, d0
	move.w	d0, (W+$000C).w
	ror.w	#8, d0
CODE_C33FCD:
	; LDX.b $34
	move.w	$34(a5), d1
	ror.w	#8, d1
	; LDA.w $0008
	move.w	(W+$0008).w, d0
	ror.w	#8, d0
	; STA.w $0018,x
	lea	(W).w, a0
	move.b	d0, $18(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $19(a0,d1.w)
	ror.w	#8, d0
	; LDA.w $000C
	move.w	(W+$000C).w, d0
	ror.w	#8, d0
	; STA.w $001D,x
	move.b	d0, $1D(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $1E(a0,d1.w)
	ror.w	#8, d0
	move.w	#$0700, d0			; LDA.w #$0700
	; STA.w $001A,x
	move.b	d0, $1A(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $1B(a0,d1.w)
	ror.w	#8, d0
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
CODE_C33FE3:
	; REP.b #$20
	; LDA.b $37
	move.b	$38(a5), d0
	lsl.w	#8, d0
	move.b	$37(a5), d0
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	; SEP.b #$20
CODE_C33FEB:
	clr.b	$30(a5)			; STZ.b $30
	; LDA.b $17
	move.b	$17(a5), d0
	andi.b	#$38, d0			; AND.b #$38
	lsr.b	#1, d0			; LSR
	lsr.b	#1, d0			; LSR
	move.b	d0, d1			; TAX
	; REP.b #$20
	; LDA.w DATA_80BC64,x
	lea	DATA_80BC64, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	; SEP.b #$20
	jsr	CODE_C30450			; JSL.l CODE_C30450
	; LDA.b $02
	move.b	$02(a5), d0
	beq	CODE_C34011
	; LDA.b $2E
	move.b	$2E(a5), d0
	bne	CODE_C34011
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $01
	move.b	d0, $01(a5)
	clr.b	$02(a5)			; STZ.b $02
	clr.b	$03(a5)			; STZ.b $03
CODE_C34011:
	jsr	CODE_C3054F			; JSL.l CODE_C3054F
CODE_C34015:
	jmp	CODE_C03C9E
CODE_C34357:
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C3435D,x)
	add.w	d3, d3
	lea	DATA_C3435D_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	rts			; RTL
CODE_C3437B:
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C343B5,x)
	add.w	d3, d3
	lea	DATA_C343B5_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	; LDA.b $01
	move.b	$01(a5), d0
	cmpi.b	#$04, d0			; CMP.b #$04
	bne	CODE_C3438A
	jmp	CODE_C108EF
CODE_C3438A:
	; LDA.b $32
	move.b	$32(a5), d0
	beq	CODE_C343B2
	; LDA.b $3B
	move.b	$3B(a5), d0
	beq	CODE_C343AA
	bmi	CODE_C343AE
	; LDA.b $02
	move.b	$02(a5), d0
	cmpi.b	#$04, d0			; CMP.b #$04
	bne	CODE_C343A2
	jsr	CODE_C34571			; JSR.w CODE_C34571
	jsr	CODE_C345AB			; JSR.w CODE_C345AB
	bra	CODE_C343AE
CODE_C343A2:
	jsr	CODE_C3454B			; JSR.w CODE_C3454B
	jsr	CODE_C345AB			; JSR.w CODE_C345AB
	bra	CODE_C343AE
CODE_C343AA:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
CODE_C343AE:
	jmp	CODE_C03C9E
CODE_C343B2:
	clr.b	$0E(a5)			; STZ.b $0E
	rts			; RTL
CODE_C34D81:
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $03
	move.b	d0, $03(a5)
	; STA.b $29
	move.b	d0, $29(a5)
	move.b	#$0B, d0			; LDA.b #$0B
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	btst	#6, $14(a5)			; BIT.b $14
	move	sr, d7
	; REP.b #$20
	move.w	#$0300, d0			; LDA.w #$0300
	move	d7, ccr		; restore saved flags
	beq	CODE_C34D99
	move.w	#$FD00, d0			; LDA.w #$FD00
CODE_C34D99:
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	move.w	#$0400, d0			; LDA.w #$0400
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	move.w	#$BD6F, d0			; LDA.w #DATA_80BD6F
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $1C
	move.b	d0, $1C(a5)
	clr.b	$25(a5)			; STZ.b $25
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $35
	move.b	d0, $35(a5)
	move.b	#$6A, d0			; LDA.b #$6A
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
CODE_C34DB7:
	jsr	CODE_C35017			; JSR.w CODE_C35017
	; LDA.b $25
	move.b	$25(a5), d0
	andi.b	#$0C, d0			; AND.b #$0C
	beq	CODE_C34DC8
	; REP.b #$20
	clr.w	$18(a5)			; STZ.b $18
	clr.b	$1D(a5)			; STZ.b $1D
	clr.b	$1E(a5)
	; SEP.b #$20
CODE_C34DC8:
	; LDA.b $25
	move.b	$25(a5), d0
	andi.b	#$02, d0			; AND.b #$02
	beq	CODE_C34DF3
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$0C, d0			; LDA.b #$0C
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	btst	#6, $14(a5)			; BIT.b $14
	move	sr, d7
	; REP.b #$20
	move.w	#$0008, d0			; LDA.w #$0008
	move	d7, ccr		; restore saved flags
	bne	CODE_C34DE4
	move.w	#$FFF8, d0			; LDA.w #$FFF8
CODE_C34DE4:
	; STA.b $1D
	move.b	d0, $1D(a5)
	ror.w	#8, d0
	move.b	d0, $1E(a5)
	ror.w	#8, d0
	clr.w	$1A(a5)			; STZ.b $1A
	move.w	#$BD78, d0			; LDA.w #DATA_80BD78
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	; SEP.b #$20
	clr.b	$1C(a5)			; STZ.b $1C
	clr.b	$29(a5)			; STZ.b $29
CODE_C34DF3:
	jsr	CODE_C102A9			; JSL.l CODE_C102A9
	move.b	#$3F, d0			; LDA.b #$3F
	; STA.b $36
	move.b	d0, $36(a5)
	rts			; RTS
	even
DATA_C33E2E_68k:
	dc.l	CODE_C33E34
	dc.l	CODE_C33E4B
	dc.l	CODE_C33E54
	even
DATA_C34019_68k:
	dc.l	CODE_C34021
	dc.l	CODE_C34105
	dc.l	CODE_C3411C
	dc.l	CODE_C34289
	even
DATA_C3435D_68k:
	dc.l	CODE_C34361
	dc.l	CODE_C3436F
	even
DATA_C343B5_68k:
	dc.l	CODE_C343BB
	dc.l	CODE_C343E9
	dc.l	CODE_C3440B
