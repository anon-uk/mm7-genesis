; ---------------------------------------------------------------------------
; unit612: Bank $C2 routines CODE_C2FA6B .. CODE_C2FC76 (shard c2b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit612.notes.md.
; ---------------------------------------------------------------------------

CODE_C2FA6B:
	; REP.b #$20
	clr.w	(W+$0002).w			; STZ.w $0002
	clr.w	(W+$0006).w			; STZ.w $0006
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; STA.w $0000
	ror.w	#8, d0
	move.w	d0, (W+$0000).w
	ror.w	#8, d0
	; LDA.w $0C05
	move.b	(W+$0C06).w, d0
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	; STA.w $0004
	ror.w	#8, d0
	move.w	d0, (W+$0004).w
	ror.w	#8, d0
	jsr	CODE_C30086			; JSL.l CODE_C30086
	cmpi.w	#$0030, d0			; CMP.w #$0030
	; SEP.b #$20
	bhs	CODE_C2FA8C
	bra	CODE_C2FA9A
CODE_C2FA8C:
	jsr	CODE_C2FD3A			; JSR.w CODE_C2FD3A
	jsr	CODE_C22BDD			; JSL.l CODE_C22BDD
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jmp	CODE_C2F985
CODE_C2FA9A:
	; REP.b #$20
	move.w	#$0280, d0			; LDA.w #$0280
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	; STA.b $38
	ror.w	#8, d0
	move.w	d0, $38(a5)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$19, d0			; LDA.b #$19
	; STA.b $32
	move.b	d0, $32(a5)
	jsr	CODE_C2FD3A			; JSR.w CODE_C2FD3A
	bra	CODE_C2FAB8
CODE_C2FAB8:
	subq.b	#1, $32(a5)			; DEC.b $32
	beq	CODE_C2FAEF
	; LDA.b $25
	move.b	$25(a5), d0
	move.b	d0, d3			; BIT.b #$0C
	andi.b	#$0C, d3
	bne	CODE_C2FAEF
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#1, d0			; BIT.b #$02
	beq	CODE_C2FAD4
	; LDA.b $29
	move.b	$29(a5), d0
	beq	CODE_C2FAE4
	clr.b	$1A(a5)			; STZ.b $1A
	clr.b	$1B(a5)			; STZ.b $1B
	clr.b	$29(a5)			; STZ.b $29
	bra	CODE_C2FAEF
CODE_C2FAD4:
	; LDA.b $29
	move.b	$29(a5), d0
	bne	CODE_C2FAE4
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $29
	move.b	d0, $29(a5)
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $1C
	move.b	d0, $1C(a5)
	clr.b	$1A(a5)			; STZ.b $1A
	clr.b	$1B(a5)			; STZ.b $1B
CODE_C2FAE4:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jsr	CODE_C22BDD			; JSL.l CODE_C22BDD
	jmp	CODE_C2F985
CODE_C2FAEF:
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $3A
	move.b	d0, $3A(a5)
	jsr	CODE_C2FDAE			; JSR.w CODE_C2FDAE
	jmp	CODE_C2F888
CODE_C2FAF9:
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
	move.b	#$02, d0			; LDA.b #$02
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	jmp	CODE_C2F985
CODE_C2FB08:
	; LDX.b $03
	move.b	$03(a5), d1
	move.w	d1, d3			; JMP.w (DATA_C2FB0D,x)
	add.w	d3, d3
	lea	DATA_C2FB0D_68k, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C2FB13:
	; LDA.b $17
	move.b	$17(a5), d0
	bmi	CODE_C2FB1E
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jmp	CODE_C2F985
CODE_C2FB1E:
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $29
	move.b	d0, $29(a5)
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $1C
	move.b	d0, $1C(a5)
	; REP.b #$20
	move.w	#$0560, d0			; LDA.w #$0560
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	move.w	#$0180, d0			; LDA.w #$0180
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	; SEP.b #$20
	bra	CODE_C2FB5D
CODE_C2FB3A:
	tst.b	$1B(a5)			; BIT.b $1B
	bpl	CODE_C2FB5D
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#1, d0			; BIT.b #$02
	beq	CODE_C2FB5D
	clr.b	$29(a5)			; STZ.b $29
	; REP.b #$20
	clr.w	$1A(a5)			; STZ.b $1A
	; LDA.b $38
	move.w	$38(a5), d0
	ror.w	#8, d0
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$06, d0			; LDA.b #$06
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	jmp	CODE_C2F985
CODE_C2FB5D:
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#0, d0			; BIT.b #$01
	beq	CODE_C2FB67
	clr.b	$1A(a5)			; STZ.b $1A
	clr.b	$1B(a5)			; STZ.b $1B
CODE_C2FB67:
	jsr	CODE_C2FD3A			; JSR.w CODE_C2FD3A
	jsr	CODE_C22BDD			; JSL.l CODE_C22BDD
	jmp	CODE_C2F985
CODE_C2FB71:
	tst.b	$17(a5)			; BIT.b $17
	bmi	CODE_C2FB7C
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jmp	CODE_C2F985
CODE_C2FB7C:
	; LDA.b $3A
	move.b	$3A(a5), d0
	bne	CODE_C2FB83
	jmp	CODE_C2F9DB
CODE_C2FB83:
	bra	CODE_C2FAEF
CODE_C2FB86:
	; LDA.b $17
	move.b	$17(a5), d0
	bmi	CODE_C2FB91
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jmp	CODE_C2F8F6
CODE_C2FB91:
	move.b	#$30, d0			; LDA.b #$30
	; STA.b $2E
	move.b	d0, $2E(a5)
	bra	CODE_C2FB97
CODE_C2FB97:
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	move.b	#$03, d2			; LDY.b #$03
	andi.b	#$01, d0			; AND.b #$01
	bne	CODE_C2FBA3
	move.b	#$08, d2			; LDY.b #$08
CODE_C2FBA3:
	move.b	d2, d0			; TYA
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	; REP.b #$20
	move.w	#$BBF9, d0			; LDA.w #DATA_80BBF9
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$0C, d0			; LDA.b #$0C
	; STA.b $02
	move.b	d0, $02(a5)
	jmp	CODE_C2FD14
CODE_C2FBB8:
	; LDA.b $17
	move.b	$17(a5), d0
	bmi	CODE_C2FBC3
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jmp	CODE_C2FD14
CODE_C2FBC3:
	jsr	CODE_C30163			; JSL.l CODE_C30163
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.b	#$01, d0			; AND.b #$01
	bne	CODE_C2FBEA
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.b	#$01, d0			; AND.b #$01
	bne	CODE_C2FB97
CODE_C2FBD7:
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.b	#$07, d0			; AND.b #$07
	move.b	d0, d1			; TAX
	; LDA.w DATA_80BC0A,x
	lea	DATA_80BC0A, a1
	move.b	(a1,d1.w), d0
	; STA.b $32
	move.b	d0, $32(a5)
	move.b	#$10, d0			; LDA.b #$10
	; STA.b $02
	move.b	d0, $02(a5)
	jmp	CODE_C2FD14
CODE_C2FBEA:
	clr.b	$3C(a5)			; STZ.b $3C
	clr.b	$3D(a5)			; STZ.b $3D
CODE_C2FBEE:
	; REP.b #$20
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; STA.w $0000
	ror.w	#8, d0
	move.w	d0, (W+$0000).w
	ror.w	#8, d0
	; LDA.w $0C05
	move.b	(W+$0C06).w, d0
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	; STA.w $0004
	ror.w	#8, d0
	move.w	d0, (W+$0004).w
	ror.w	#8, d0
	clr.w	(W+$0002).w			; STZ.w $0002
	clr.w	(W+$0006).w			; STZ.w $0006
	jsr	CODE_C30086			; JSL.l CODE_C30086
	cmpi.w	#$0050, d0			; CMP.w #$0050
	; SEP.b #$20
	bhs	CODE_C2FC1E
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $3D
	move.b	d0, $3D(a5)
	; LDA.b $3C
	move.b	$3C(a5), d0
	cmpi.b	#$03, d0			; CMP.b #$03
	bhs	CODE_C2FC37
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.b	#$01, d0			; AND.b #$01
	beq	CODE_C2FC37
CODE_C2FC1E:
	move.b	#$0E, d0			; LDA.b #$0E
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
	jsr	CODE_C30163			; JSL.l CODE_C30163
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $1C
	move.b	d0, $1C(a5)
	clr.b	$29(a5)			; STZ.b $29
	move.b	#$04, d0			; LDA.b #$04
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	jmp	CODE_C2F8C6
CODE_C2FC37:
	bra	CODE_C2FBD7
CODE_C2FC3A:
	; LDX.b $03
	move.b	$03(a5), d1
	move.w	d1, d3			; JMP.w (DATA_C2FC3F,x)
	add.w	d3, d3
	lea	DATA_C2FC3F_68k, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C2FC49:
	; LDA.b $17
	move.b	$17(a5), d0
	bpl	CODE_C2FC6F
	move.b	#$15, d0			; LDA.b #$15
	; STA.b $13
	move.b	d0, $13(a5)
	; LDX.b $3D
	move.b	$3D(a5), d1
	; REP.b #$20
	; LDA.w DATA_80BC02,x
	lea	DATA_80BC02, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	; LDA.w DATA_80BC02+$02,x
	lea	DATA_80BC02+2, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $29
	move.b	d0, $29(a5)
	jsr	CODE_C2FD3A			; JSR.w CODE_C2FD3A
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $03
	move.b	d0, $03(a5)
	jmp	CODE_C2F8C6
CODE_C2FC6F:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jmp	CODE_C2F8C6
CODE_C2FC76:
	tst.b	$1B(a5)			; BIT.b $1B
	bpl.s	CODE_C2FC78_sk
	jmp	CODE_C2FC86
CODE_C2FC78_sk:
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#0, d0			; BIT.b #$01
	bne.s	CODE_C2FC7E_sk
	jmp	CODE_C2FCD6
CODE_C2FC7E_sk:
	clr.b	$1A(a5)			; STZ.b $1A
	clr.b	$1B(a5)			; STZ.b $1B
	jmp	CODE_C2FCD6
	even
DATA_C2FB0D_68k:
	dc.l	CODE_C2FB13
	dc.l	CODE_C2FB3A
	dc.l	CODE_C2FB71
	even
DATA_C2FC3F_68k:
	dc.l	CODE_C2FC49
	dc.l	CODE_C2FC76
	dc.l	CODE_C2FC8C
	dc.l	CODE_C2FCA2
	dc.l	CODE_C2FCBB
