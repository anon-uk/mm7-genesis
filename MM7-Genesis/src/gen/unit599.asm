; ---------------------------------------------------------------------------
; unit599: Bank $C2 routines CODE_C2D847 .. CODE_C2DAFB (shard c2b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit599.notes.md.
; ---------------------------------------------------------------------------

CODE_C2D847:
	move.b	#$0C, d0			; LDA.b #$0C
	; STA.b $3E
	move.b	d0, $3E(a5)
	move.b	#$50, d0			; LDA.b #$50
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$B8, d0			; LDA.b #$B8
	; STA.b $1C
	move.b	d0, $1C(a5)
	; LDA.b $3D
	move.b	$3D(a5), d0
	lsl.b	#1, d0			; ASL
	lsl.b	#1, d0			; ASL
	; STA.w $0004
	move.b	d0, (W+$0004).w
	lsl.b	#1, d0			; ASL
	; CLC
	; ADC.w $0004
	add.b	(W+$0004).w, d0
	; CLC
	; ADC.b $3C
	add.b	$3C(a5), d0
	move.b	d0, d1			; TAX
	; LDA.l DATA_C2D8AC,x
	lea	DATA_C2D8AC, a1
	move.b	(a1,d1.w), d0
	; REP.b #$30
	andi.w	#$00FF, d0			; AND.w #$00FF
	lsl.w	#1, d0			; ASL
	; STA.w $0004
	ror.w	#8, d0
	move.w	d0, (W+$0004).w
	ror.w	#8, d0
	move.w	d0, d1			; TAX
	; LDA.l DATA_C2D8C4,x
	lea	DATA_C2D8C4, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; CLC
	; ADC.b $05
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	add.w	d3, d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	move.w	#$FFE8, d0			; LDA.w #$FFE8
	; CLC
	; ADC.b $08
	move.w	$08(a5), d3
	ror.w	#8, d3
	add.w	d3, d0
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.w	#$0003, d0			; AND.w #$0003
	lsl.w	#1, d0			; ASL
	lsl.w	#1, d0			; ASL
	move.w	d0, d1			; TAX
	; LDA.l DATA_C2D8CC,x
	lea	DATA_C2D8CC, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.b $36
	ror.w	#8, d0
	move.w	d0, $36(a5)
	ror.w	#8, d0
	; LDA.l DATA_C2D8CC+$02,x
	lea	DATA_C2D8CC+2, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.b $32
	ror.w	#8, d0
	move.w	d0, $32(a5)
	ror.w	#8, d0
	; SEP.b #$20
	; LDA.b $3C
	move.b	$3C(a5), d0
	andi.b	#$02, d0			; AND.b #$02
	beq	CODE_C2D8A6
	move.b	#$40, d0			; LDA.b #$40
	; TSB.b $14
	or.b	d0, $14(a5)
	bra	CODE_C2D8AA
CODE_C2D8A6:
	move.b	#$40, d0			; LDA.b #$40
	; TRB.b $14
	move.b	d0, d5
	not.b	d5
	and.b	d5, $14(a5)
CODE_C2D8AA:
	jmp	CODE_C2D82C
CODE_C2D8DC:
	; LDA.l $7EFD58
	move.b	(WRAM7E+$7D58).l, d0
	; STA.b $15
	move.b	d0, $15(a5)
	; LDA.l $7EFE58
	move.b	(WRAM7E+$7E58).l, d0
	; STA.b $35
	move.b	d0, $35(a5)
	ori.b	#$20, d0			; ORA.b #$20
	; STA.b $14
	move.b	d0, $14(a5)
	clr.b	$3F(a5)			; STZ.b $3F
	clr.b	$3E(a5)			; STZ.b $3E
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $0F
	move.b	d0, $0F(a5)
	move.b	#$54, d0			; LDA.b #$54
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$0A, d0			; LDA.b #$0A
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move	(sp)+, ccr			; PLP
	rts			; RTS
CODE_C2D900:
	move	(sp)+, ccr			; PLP
	rts			; RTS
CODE_C2D902:
	move	sr, -(sp)			; PHP
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C2D90A,x)
	add.w	d3, d3
	lea	DATA_C2D90A_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	move	(sp)+, ccr			; PLP
	rts			; RTS
CODE_C2D987:
	move	sr, -(sp)			; PHP
	; LDA.b $02
	move.b	$02(a5), d0
	lsr.b	#1, d0			; LSR
	move.b	d0, d1			; TAX
	; LDA.l DATA_C2D960,x
	lea	DATA_C2D960, a1
	move.b	(a1,d1.w), d0
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move	(sp)+, ccr			; PLP
	rts			; RTS
CODE_C2D996:
	; REP.b #$20
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; SEC
	; SBC.w $1DC8
	move.w	(W+$1DC8).w, d3
	ror.w	#8, d3
	sub.w	d3, d0
	cmpi.w	#$0080, d0			; CMP.w #$0080
	bpl	CODE_C2D9A8
	jsr	CODE_C2E00D			; JSR.w CODE_C2E00D
	bra	CODE_C2D9D1
CODE_C2D9A8:
	jsr	CODE_C2E00D			; JSR.w CODE_C2E00D
	move.w	#$B962, d0			; LDA.w #DATA_80B962
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	jsr	CODE_C10301			; JSL.l CODE_C10301
	; SEP.b #$20
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#1, d0			; BIT.b #$02
	beq	CODE_C2D9D1
	move.b	#$20, d0			; LDA.b #$20
	; STA.b $3E
	move.b	d0, $3E(a5)
	addq.b	#1, $02(a5)			; INC.b $02
	addq.b	#1, $02(a5)			; INC.b $02
	jsr	CODE_C2DF3B			; JSR.w CODE_C2DF3B
	jsr	CODE_C2D987			; JSR.w CODE_C2D987
	; REP.b #$20
	move.w	#$0300, d0			; LDA.w #$0300
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
CODE_C2D9D1:
	jmp	CODE_C2E03A
CODE_C2D9D4:
	; LDA.b $17
	move.b	$17(a5), d0
	cmpi.b	#$80, d0			; CMP.b #$80
	bne	CODE_C2D9E9
	; LDA.b $16
	move.b	$16(a5), d0
	cmpi.b	#$01, d0			; CMP.b #$01
	bne	CODE_C2D9E9
	addq.b	#1, $02(a5)			; INC.b $02
	addq.b	#1, $02(a5)			; INC.b $02
	jsr	CODE_C2D987			; JSR.w CODE_C2D987
	bra	CODE_C2D9ED
CODE_C2D9E9:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
CODE_C2D9ED:
	jmp	CODE_C2E03A
CODE_C2D9F0:
	addq.b	#1, $3E(a5)			; INC.b $3E
	; LDA.b $3E
	move.b	$3E(a5), d0
	cmpi.b	#$1E, d0			; CMP.b #$1E
	bne	CODE_C2D9FE
	move.b	#$4D, d0			; LDA.b #$4D
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
CODE_C2D9FE:
	bra	CODE_C2D9D4
CODE_C2DA00:
	jsr	CODE_C2DFB6			; JSR.w CODE_C2DFB6
	subq.b	#1, $3E(a5)			; DEC.b $3E
	bne	CODE_C2DA10
	addq.b	#1, $02(a5)			; INC.b $02
	addq.b	#1, $02(a5)			; INC.b $02
	jsr	CODE_C2D987			; JSR.w CODE_C2D987
	bra	CODE_C2DA14
CODE_C2DA10:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
CODE_C2DA14:
	jmp	CODE_C2E03A
CODE_C2DA17:
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$20, d0			; LDA.b #$20
	; STA.b $3E
	move.b	d0, $3E(a5)
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jsr	CODE_C2DFB6			; JSR.w CODE_C2DFB6
	jmp	CODE_C2E03A
CODE_C2DA29:
	jsr	CODE_C2DFB6			; JSR.w CODE_C2DFB6
	addq.b	#1, $02(a5)			; INC.b $02
	addq.b	#1, $02(a5)			; INC.b $02
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $3A
	move.b	d0, $3A(a5)
	jsr	CODE_C30163			; JSL.l CODE_C30163
	; REP.b #$20
	move.w	#$FF80, d0			; LDA.w #$FF80
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	move.w	#$0400, d0			; LDA.w #$0400
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	jsr	CODE_C2DFF8			; JSR.w CODE_C2DFF8
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jmp	CODE_C2E03A
CODE_C2DA4E:
	; REP.b #$20
	jsr	CODE_C2DFB6			; JSR.w CODE_C2DFB6
	jsr	CODE_C2E00D			; JSR.w CODE_C2E00D
	move.w	#$B962, d0			; LDA.w #DATA_80B962
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	jsr	CODE_C10301			; JSL.l CODE_C10301
	; SEP.b #$20
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#1, d0			; BIT.b #$02
	beq	CODE_C2DA85
	subq.b	#1, $3A(a5)			; DEC.b $3A
	beq	CODE_C2DA74
	; REP.b #$20
	move.w	#$0400, d0			; LDA.w #$0400
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	bra	CODE_C2DA82
CODE_C2DA74:
	addq.b	#1, $02(a5)			; INC.b $02
	addq.b	#1, $02(a5)			; INC.b $02
	jsr	CODE_C2D987			; JSR.w CODE_C2D987
	jsr	CODE_C30163			; JSL.l CODE_C30163
	jsr	CODE_C2DF62			; JSR.w CODE_C2DF62
CODE_C2DA82:
	jsr	CODE_C2DF3B			; JSR.w CODE_C2DF3B
CODE_C2DA85:
	jsr	CODE_C2DFEA			; JSR.w CODE_C2DFEA
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jmp	CODE_C2E03A
CODE_C2DA8F:
	; REP.b #$20
	jsr	CODE_C2DFB6			; JSR.w CODE_C2DFB6
	jsr	CODE_C2E00D			; JSR.w CODE_C2E00D
	move.w	#$B962, d0			; LDA.w #DATA_80B962
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	jsr	CODE_C10301			; JSL.l CODE_C10301
	; SEP.b #$20
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#1, d0			; BIT.b #$02
	beq	CODE_C2DAB5
	addq.b	#1, $02(a5)			; INC.b $02
	addq.b	#1, $02(a5)			; INC.b $02
	move.b	#$20, d0			; LDA.b #$20
	; STA.b $3E
	move.b	d0, $3E(a5)
	clr.b	$3D(a5)			; STZ.b $3D
	jsr	CODE_C2DF3B			; JSR.w CODE_C2DF3B
CODE_C2DAB5:
	jsr	CODE_C2DFEA			; JSR.w CODE_C2DFEA
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jmp	CODE_C2E03A
CODE_C2DABF:
	jsr	CODE_C2DFB6			; JSR.w CODE_C2DFB6
	jsr	CODE_C30163			; JSL.l CODE_C30163
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.b	#$01, d0			; AND.b #$01
	bne	CODE_C2DAD8
	move.b	#$12, d0			; LDA.b #$12
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$03, d0			; LDA.b #$03
	; STA.b $3A
	move.b	d0, $3A(a5)
	bra	CODE_C2DAFB
CODE_C2DAD8:
	move.b	#$1E, d0			; LDA.b #$1E
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$10, d0			; LDA.b #$10
	; STA.b $3E
	move.b	d0, $3E(a5)
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.b	#$01, d0			; AND.b #$01
	; STA.b $3D
	move.b	d0, $3D(a5)
	move.b	#$0C, d0			; LDA.b #$0C
	; STA.b $3A
	move.b	d0, $3A(a5)
	move.b	#$03, d0			; LDA.b #$03
	; STA.b $3B
	move.b	d0, $3B(a5)
	clr.b	$1C(a5)			; STZ.b $1C
	; REP.b #$20
	move.w	#$0040, d0			; LDA.w #$0040
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	clr.w	$18(a5)			; STZ.b $18
CODE_C2DAFB:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jmp	CODE_C2E03A
	even
DATA_C2D90A_68k:
	dc.l	CODE_C2D996
	dc.l	CODE_C2D996
	dc.l	CODE_C2D9D4
	dc.l	CODE_C2DA00
	dc.l	CODE_C2DA29
	dc.l	CODE_C2DA4E
	dc.l	CODE_C2DA8F
	dc.l	CODE_C2DA00
	dc.l	CODE_C2DABF
	dc.l	CODE_C2D9D4
	dc.l	CODE_C2D9D4
	dc.l	CODE_C2DB02
	dc.l	CODE_C2D9D4
	dc.l	CODE_C2D9F0
	dc.l	CODE_C2DA17
	dc.l	CODE_C2D9D4
	dc.l	CODE_C2D9D4
	dc.l	CODE_C2DB60
	dc.l	CODE_C2DB3B
	dc.l	CODE_C2D9D4
	dc.l	CODE_C2D9F0
	dc.l	CODE_C2DA17
	dc.l	CODE_C2DC0A
	dc.l	CODE_C2DC29
	dc.l	CODE_C2DC68
	dc.l	CODE_C2DC87
	dc.l	CODE_C2DC97
	dc.l	CODE_C2DCC0
	dc.l	CODE_C2DD0E
	dc.l	CODE_C2DD7F
	dc.l	CODE_C2DC68
	dc.l	CODE_C2DD9E
	dc.l	CODE_C2DDE6
	dc.l	CODE_C2DDB7
	dc.l	CODE_C2DC68
	dc.l	CODE_C2DD9E
	dc.l	CODE_C2DE4B
	dc.l	CODE_C2DBE1
	dc.l	CODE_C2DBF6
	dc.l	CODE_C2DEBB
	dc.l	CODE_C2DED5
	dc.l	CODE_C2DEBB
	dc.l	CODE_C2DEEF
