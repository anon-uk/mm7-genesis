; ---------------------------------------------------------------------------
; unit607: Bank $C2 routines CODE_C2F043 .. CODE_C2F22C (shard c2b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit607.notes.md.
; ---------------------------------------------------------------------------

CODE_C2F043:
	lea	(W).w, a0
	clr.b	$00(a0,d1.w)			; STZ.w $0000,x
	clr.b	$01(a0,d1.w)			; STZ.w $0001,x
CODE_C2F049:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	; LDA.w $0BE8
	move.b	(W+$0BE8).w, d0
	beq	CODE_C2F061
	jsr	CODE_C3EFD2			; JSL.l CODE_C3EFD2
	; LDA.w $00D2
	move.b	(W+$00D2).w, d0
	andi.b	#$1F, d0			; AND.b #$1F
	bne	CODE_C2F061
	move.b	#$62, d0			; LDA.b #$62
	jsr	CODE_C03205			; JSL.l CODE_C03205
CODE_C2F061:
	rts			; RTS
CODE_C2F062:
	; LDA.b $17
	move.b	$17(a5), d0
	bpl	CODE_C2F0B3
	; LDA.b $16
	move.b	$16(a5), d0
	subq.b	#1, d0			; DEC
	bne	CODE_C2F0B3
	addq.b	#1, $34(a5)			; INC.b $34
	; LDA.b $34
	move.b	$34(a5), d0
	cmpi.b	#$08, d0			; CMP.b #$08
	bne	CODE_C2F0B3
	; REP.b #$10
	; LDA.b $35
	move.b	$35(a5), d0
	; STA.b $01
	move.b	d0, $01(a5)
	; LDX.b $32
	move.w	$32(a5), d1
	ror.w	#8, d1
	bne	CODE_C2F0A2
	jsr	CODE_C1083B			; JSL.l CODE_C1083B
	bne	CODE_C2F09E
	lea	(W).w, a0
	addq.b	#1, $00(a0,d1.w)			; INC.w $0000,x
	move.b	#$21, d0			; LDA.b #$21
	; STA.w $000A,x
	move.b	d0, $0A(a0,d1.w)
	clr.b	$01(a0,d1.w)			; STZ.w $0001,x
	; STX.b $32
	ror.w	#8, d1
	move.w	d1, $32(a5)
	ror.w	#8, d1
	; REP.b #$20
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; STA.w $0005,x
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
CODE_C2F09E:
	move.b	#$02, d0			; LDA.b #$02
	bra	CODE_C2F0AF
CODE_C2F0A2:
	clr.b	$32(a5)			; STZ.b $32
	clr.b	$33(a5)			; STZ.b $33
	; LDA.b $14
	move.b	$14(a5), d0
	; CLC
	addi.b	#$02, d0			; ADC.b #$02
	; STA.b $14
	move.b	d0, $14(a5)
	move.b	#$00, d0			; LDA.b #$00
CODE_C2F0AF:
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
CODE_C2F0B3:
	bra	CODE_C2F049
CODE_C2F0B5:
	clr.b	$34(a5)			; STZ.b $34
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $35
	move.b	d0, $35(a5)
	; LDA.b $0B
	move.b	$0B(a5), d0
	lsl.b	#1, d0			; ASL
	move.b	d0, d1			; TAX
	move.w	d1, d3			; JMP.w (DATA_C2F0C6,x)
	add.w	d3, d3
	lea	DATA_C2F0C6_68k, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C2F0CA:
	clr.b	$34(a5)			; STZ.b $34
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $35
	move.b	d0, $35(a5)
	; LDA.b $0B
	move.b	$0B(a5), d0
	lsl.b	#1, d0			; ASL
	move.b	d0, d1			; TAX
	move.w	d1, d3			; JMP.w (DATA_C2F0DB,x)
	add.w	d3, d3
	lea	DATA_C2F0DB_68k, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C2F0DF:
	; LDA.w DATA_80DD6B
	move.b	(DATA_80DD6B).l, d0
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $02
	move.b	d0, $02(a5)
	addq.b	#1, (W+$0BE8).w			; INC.w $0BE8
	rts			; RTS
CODE_C2F0EC:
	clr.b	(W+$0BE8).w			; STZ.w $0BE8
	rts			; RTS
CODE_C2F0F0:
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $02
	move.b	d0, $02(a5)
	; LDA.w DATA_80DD6B
	move.b	(DATA_80DD6B).l, d0
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$02, d0			; LDA.b #$02
	btst	#6, $36(a5)			; BIT.b $36
	beq	CODE_C2F106
	; LDA.w DATA_80DD6B+$01
	move.b	(DATA_80DD6B+1).l, d0
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$04, d0			; LDA.b #$04
CODE_C2F106:
	; STA.w $0BE8
	move.b	d0, (W+$0BE8).w
	rts			; RTS
CODE_C2F10A:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3			; JMP.w (DATA_C2F10F,x)
	add.w	d3, d3
	lea	DATA_C2F10F_68k, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C2F119:
	jsr	CODE_C3024A			; JSL.l CODE_C3024A
	; STA.b $34
	move.b	d0, $34(a5)
	move.b	#$40, d0			; LDA.b #$40
	; TSB.b $14
	or.b	d0, $14(a5)
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $0F
	move.b	d0, $0F(a5)
	move.b	#$FF, d0			; LDA.b #$FF
	; STA.b $33
	move.b	d0, $33(a5)
	clr.b	$35(a5)			; STZ.b $35
	; LDA.b $0B
	move.b	$0B(a5), d0
	bmi	CODE_C2F151
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$01, d0			; AND.b #$01
	lsl.b	#1, d0			; ASL
	lsl.b	#1, d0			; ASL
	move.b	d0, d1			; TAX
	; REP.b #$20
	; LDA.w DATA_80BA3D,x
	lea	DATA_80BA3D, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; LDA.w DATA_80BA3D+$02,x
	lea	DATA_80BA3D+2, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	move.w	#$BA30, d0			; LDA.w #DATA_80BA30
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	; SEP.b #$20
	addq.b	#1, $35(a5)			; INC.b $35
	jsr	CODE_C2F594			; JSR.w CODE_C2F594
	rts			; RTS
CODE_C2F151:
	addq.b	#1, $14(a5)			; INC.b $14
	addq.b	#1, $14(a5)			; INC.b $14
	clr.b	$30(a5)			; STZ.b $30
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C2F589			; JSR.w CODE_C2F589
	; REP.b #$20
	move.w	#$BA39, d0			; LDA.w #DATA_80BA39
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	; SEP.b #$20
	rts			; RTS
CODE_C2F16A:
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C2F170,x)
	add.w	d3, d3
	lea	DATA_C2F170_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	rts			; RTS
CODE_C2F176:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C2F1EB
	; LDA.b $0B
	move.b	$0B(a5), d0
	bne	CODE_C2F18C
	; REP.b #$20
	; LDA.w $0C05
	move.b	(W+$0C06).w, d0
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	cmpi.w	#$0230, d0			; CMP.w #$0230
	; SEP.b #$20
	blo	CODE_C2F1EA
	bra	CODE_C2F193
CODE_C2F18C:
	; LDA.w $0C25
	move.b	(W+$0C25).w, d0
	andi.b	#$02, d0			; AND.b #$02
	beq	CODE_C2F1EA
CODE_C2F193:
	addq.b	#1, $03(a5)			; INC.b $03
	move.b	#$80, d0			; LDA.b #$80
	; STA.b $32
	move.b	d0, $32(a5)
	; LDA.b $0B
	move.b	$0B(a5), d0
	bne	CODE_C2F1B3
	move.b	#$B0, d0			; LDA.b #$B0
	jsr	CODE_C30EB0			; JSL.l CODE_C30EB0
	; REP.b #$20
	; LDA.w $1DFA
	move.w	(W+$1DFA).w, d0
	ror.w	#8, d0
	; STA.b $1D
	move.b	d0, $1D(a5)
	ror.w	#8, d0
	move.b	d0, $1E(a5)
	ror.w	#8, d0
	move.w	#$0160, d0			; LDA.w #$0160
	; STA.w $1DFA
	ror.w	#8, d0
	move.w	d0, (W+$1DFA).w
	ror.w	#8, d0
	; STA.w $1DFC
	ror.w	#8, d0
	move.w	d0, (W+$1DFC).w
	ror.w	#8, d0
CODE_C2F1B3:
	; REP.b #$20
	move.w	#$0290, d0			; LDA.w #$0290
	; STA.w $1E37
	move.b	d0, (W+$1E37).w
	ror.w	#8, d0
	move.b	d0, (W+$1E38).w
	ror.w	#8, d0
	move.w	#$0795, d0			; LDA.w #$0795
	; STA.w $1E39
	move.b	d0, (W+$1E39).w
	ror.w	#8, d0
	move.b	d0, (W+$1E3A).w
	ror.w	#8, d0
	move.w	a5, d0			; TDC
	subi.w	#$8000, d0
	; STA.w $1E43
	move.b	d0, (W+$1E43).w
	ror.w	#8, d0
	move.b	d0, (W+$1E44).w
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$0A, d0			; LDA.b #$0A
	; STA.w $1E11
	move.b	d0, (W+$1E11).w
	clr.b	(W+$1E12).w			; STZ.w $1E12
	jsr	CODE_C025C2			; JSL.l CODE_C025C2
	move.b	#$10, d0			; LDA.b #$10
	; TSB.w $0C14
	or.b	d0, (W+$0C14).w
	; LDA.b $0B
	move.b	$0B(a5), d0
	beq	CODE_C2F1EA
	move.b	#$2B, d0			; LDA.b #$2B
	jsr	CODE_C03205			; JSL.l CODE_C03205
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $01
	move.b	d0, $01(a5)
	clr.b	$02(a5)			; STZ.b $02
	clr.b	$03(a5)			; STZ.b $03
CODE_C2F1EA:
	rts			; RTS
CODE_C2F1EB:
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C2F1FB
	move.b	#$2B, d0			; LDA.b #$2B
	jsr	CODE_C03205			; JSL.l CODE_C03205
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
CODE_C2F1FB:
	jsr	CODE_C2F5F1			; JSR.w CODE_C2F5F1
	rts			; RTS
CODE_C2F1FF:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C2F213
	; REP.b #$20
	move.w	#$0100, d0			; LDA.w #$0100
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$02, d0			; LDA.b #$02
	jsr	CODE_C2F589			; JSR.w CODE_C2F589
	addq.b	#1, $03(a5)			; INC.b $03
CODE_C2F213:
	jsr	CODE_C10257			; JSL.l CODE_C10257
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	; REP.b #$20
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	cmpi.w	#$01B0, d0			; CMP.w #$01B0
	; SEP.b #$20
	blo	CODE_C2F22C
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
CODE_C2F22C:
	; SEP.b #$20
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	jsr	CODE_C2F5F1			; JSR.w CODE_C2F5F1
	move.b	#$07, d0			; LDA.b #$07
	jsr	CODE_C2F5BE			; JSR.w CODE_C2F5BE
	rts			; RTS
	even
DATA_C2F0C6_68k:
	dc.l	CODE_C2F0DF
	dc.l	CODE_C2F0F0
	even
DATA_C2F0DB_68k:
	dc.l	CODE_C2F0EC
	dc.l	CODE_C2F0EC
	even
DATA_C2F10F_68k:
	dc.l	CODE_C2F119
	dc.l	CODE_C2F16A
	dc.l	CODE_C2F26D
	dc.l	CODE_C2F401
	dc.l	CODE_C2F51C
	even
DATA_C2F170_68k:
	dc.l	CODE_C2F176
	dc.l	CODE_C2F1FF
	dc.l	CODE_C2F23B
