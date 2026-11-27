; ---------------------------------------------------------------------------
; unit468: round-2 stubs, shard c1: CODE_C17B1F .. CODE_C17F45 (DATA_C17B1B /
;          C17C2F / C17CE7 / C17D75 / C17E68 targets, their sub-state tables
;          DATA_C17B51 / C17C36 / C17D38 / C17DA6 and the helpers C17C57,
;          C17C80, C17CEB, C17EA2).
; D = current object (a5), DB = $80, A8 X8 unless noted. See unit468.notes.md.
; ---------------------------------------------------------------------------

; -- DATA_C17B1B[0]: init -------------------------------------------------------------
CODE_C17B1F:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$51, d0
	move.b	d0, $12(a5)
	clr.b	$0F(a5)
	move.b	(WRAM7E+$7D55).l, d0		; LDA.l $7EFD55
	move.b	d0, $15(a5)
	move.b	(WRAM7E+$7E55).l, d0		; LDA.l $7EFE55
	andi.b	#$BF, d0
	ori.b	#$20, d0
	move.b	d0, $14(a5)
; -- DATA_C17B1B[1]: run -------------------------------------------------------------
CODE_C17B39:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX.b $02 : JSR.w (DATA_C17B51,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C17B51_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	move.b	$02(a5), d0
	cmpi.b	#$0C, d0			; CMP.b #$0C : BNE
	bne	CODE_C17B50
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
CODE_C17B50:
	rts

	even
DATA_C17B51_68k:
	dc.l	CODE_C17B5D
	dc.l	CODE_C17B87
	dc.l	CODE_C17BB7
	dc.l	CODE_C17BD0
	dc.l	CODE_C17BF9
	dc.l	CODE_C17C11

CODE_C17B5D:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$05, d0
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	(W+$1DFD).w, d0			; REP #$21 : LDA.w $1DFC (C = 0)
	lsl.w	#8, d0
	move.b	(W+$1DFC).w, d0
	addi.w	#$0098, d0			; ADC.w #$0098
	move.b	d0, $05(a5)			; STA.b $05
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	move.b	(W+$1E01).w, d0			; SEC : LDA.w $1E00 : SBC.w #$0020
	lsl.w	#8, d0
	move.b	(W+$1E00).w, d0
	subi.w	#$0020, d0
	move.b	d0, $08(a5)			; STA.b $08
	ror.w	#8, d0
	move.b	d0, $09(a5)
	ror.w	#8, d0
	move.w	#$F810, d0			; LDA.w #$F810
	move.b	d0, $1A(a5)			; STA.b $1A
	ror.w	#8, d0
	move.b	d0, $1B(a5)
	ror.w	#8, d0
	move.b	#$3E, d0			; SEP #$20 : LDA.b #$3E
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
CODE_C17B87:
	move.b	(W+$1E01).w, d0			; REP #$20 : LDA.w $1E00 : ADC.w #$00B0
	lsl.w	#8, d0
	move.b	(W+$1E00).w, d0
	addi.w	#$00B0, d0			; carry in is not set up here (see notes)
	move.b	$09(a5), d3			; CMP.b $08 : BCS
	lsl.w	#8, d3
	move.b	$08(a5), d3
	cmp.w	d3, d0
	bhs	CODE_C17BB0
	move.b	d0, $08(a5)			; STA.b $08
	ror.w	#8, d0
	move.b	d0, $09(a5)
	ror.w	#8, d0
	move.b	#$04, d0			; SEP #$20 : LDA.b #$04
	move.b	d0, $02(a5)
	move.b	#$06, d0
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$20, d0
	move.b	d0, $32(a5)
	jsr	CODE_C30A2F			; JSL.l CODE_C30A2F
	move.b	#$B4, d0
	jsr	CODE_C30EA6			; JSL.l CODE_C30EA6
	rts
CODE_C17BB0:
	jsr	CODE_C10270			; SEP #$20 : JSL.l CODE_C10270
	rts
CODE_C17BB7:
	subq.b	#1, $32(a5)			; DEC.b $32 : BNE
	bne	CODE_C17BCF
	move.b	#$06, d0
	move.b	d0, $02(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$45, d0
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
	move.b	#$60, d0
	move.b	d0, $32(a5)
CODE_C17BCF:
	rts
CODE_C17BD0:
	subq.b	#1, $32(a5)			; DEC.b $32 : BNE
	bne	CODE_C17BEC
CODE_C17BD4:
	move.b	#$08, d0
	move.b	d0, $02(a5)
	move.b	#$07, d0
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	addq.b	#1, (W+$0BEA).w			; INC.w $0BEA
	move.b	#$0C, d0
	move.b	d0, $32(a5)
	move.b	#$3F, d0
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
	rts
CODE_C17BEC:
	move.b	$13(a5), d0
	cmpi.b	#$03, d0			; CMP.b #$03 : BNE
	bne	CODE_C17BF8
	move.b	#$46, d0
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
CODE_C17BF8:
	rts
CODE_C17BF9:
	subq.b	#1, $32(a5)			; DEC.b $32 : BNE
	bne	CODE_C17C10
	move.b	#$0A, d0
	move.b	d0, $02(a5)
	move.b	#$05, d0
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.w	#$07F0, d0			; REP #$20 : LDA.w #$07F0
	move.b	d0, $1A(a5)			; STA.b $1A
	ror.w	#8, d0
	move.b	d0, $1B(a5)
	ror.w	#8, d0
CODE_C17C10:
	rts
CODE_C17C11:
	move.b	(W+$1E01).w, d0			; REP #$20 : SEC : LDA.w $1E00
	lsl.w	#8, d0
	move.b	(W+$1E00).w, d0
	subi.w	#$0020, d0			; SBC.w #$0020
	move.b	$09(a5), d3			; CMP.b $08 (SEP does not touch C) : BCC
	lsl.w	#8, d3
	move.b	$08(a5), d3
	cmp.w	d3, d0
	blo	CODE_C17C24
	move.b	#$0C, d0
	move.b	d0, $02(a5)
CODE_C17C24:
	jsr	CODE_C10270			; JSL.l CODE_C10270
	rts

; -- DATA_C17C2F[0] -----------------------------------------------------------------------
CODE_C17C31:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX.b $02 : JMP.w (DATA_C17C36,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C17C36_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

	even
DATA_C17C36_68k:
	dc.l	CODE_C17C3A
	dc.l	CODE_C17C43

CODE_C17C3A:
	move.b	#$02, d0
	move.b	d0, $02(a5)
CODE_C17C3E:
	move.b	#$08, d0
	move.b	d0, $33(a5)
	rts
CODE_C17C43:
	subq.b	#1, $33(a5)			; DEC.b $33 : BNE
	bne	CODE_C17C56
	move.b	#$04, d0
	move.b	d0, (W+$0000).w
	move.b	#$20, d0
	move.b	d0, (W+$0001).w
	jsr	CODE_C17C80			; JSR.w CODE_C17C80
	bra	CODE_C17C3E
CODE_C17C56:
	rts

; -- spawn helper: object type $36 copying this object's position ------------------------
CODE_C17C57:
	jsr	CODE_C1083B			; JSL.l CODE_C1083B : returns X (16-bit), Z = ok
	bne	CODE_C17C7D
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)			; STA.w $0000,x
	move.b	#$36, d0
	move.b	d0, $0A(a0,d1.w)		; STA.w $000A,x
	move.b	#$02, d0
	move.b	d0, $0B(a0,d1.w)		; STA.w $000B,x
	move.b	$32(a5), d0
	move.b	d0, $14(a0,d1.w)		; STA.w $0014,x
	move.b	$06(a5), d0			; REP #$20 : LDA.b $05
	lsl.w	#8, d0
	move.b	$05(a5), d0
	move.b	d0, $05(a0,d1.w)		; STA.w $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	move.b	$09(a5), d0			; LDA.b $08
	lsl.w	#8, d0
	move.b	$08(a5), d0
	move.b	d0, $08(a0,d1.w)		; STA.w $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
CODE_C17C7D:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- spawn helper: object type $36 with params $0000/$0001 ---------------------------------
CODE_C17C80:
	jsr	CODE_C1083B			; JSL.l CODE_C1083B : returns X (16-bit), Z = ok
	bne	CODE_C17C9C
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)			; STA.w $0000,x
	move.b	#$36, d0
	move.b	d0, $0A(a0,d1.w)		; STA.w $000A,x
	move.b	(W+$0000).w, d0
	move.b	d0, $0B(a0,d1.w)		; STA.w $000B,x
	move.b	(W+$0001).w, d0
	move.b	d0, $1F(a0,d1.w)		; STA.w $001F,x
CODE_C17C9C:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

; -- DATA_C17CE7 (dispatcher CODE_C17CC6, ported elsewhere): init helper -------------------
CODE_C17CEB:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	d0, $2F(a5)
	move.b	#$6A, d0
	move.b	d0, $12(a5)
	move.b	(WRAM7E+$7D6A).l, d0		; LDA.l $7EFD6A
	move.b	d0, $15(a5)
	move.b	$0B(a5), d0			; LDA.b $0B : LSR : TAX
	lsr.b	#1, d0
	move.b	d0, d1
	lea	DATA_80C581, a0
	move.b	(a0,d1.w), d0			; LDA.w DATA_80C581,x
	move.b	d0, $0F(a5)
	move.b	$14(a5), d0
	andi.b	#$40, d0
	move.b	d0, $14(a5)
	move.b	(WRAM7E+$7E6A).l, d0		; LDA.l $7EFE6A
	andi.b	#$81, d0
	lea	DATA_80C587, a0
	or.b	(a0,d1.w), d0			; ORA.w DATA_80C587,x
	andi.b	#$CF, d0
	move.b	d0, $34(a5)
	or.b	(a0,d1.w), d0			; ORA.w DATA_80C587,x
	or.b	d0, $14(a5)			; TSB.b $14
	lea	DATA_80C58C, a0
	move.b	(a0,d1.w), d0			; LDA.w DATA_80C58C,x
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDX.b $0B
	lea	DATA_80C591, a0
	move.b	1(a0,d1.w), d0			; REP #$20 : LDA.w DATA_80C591,x
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	move.b	d0, $23(a5)			; STA.b $23
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	rts

CODE_C17D2F:
	jsr	CODE_C17CEB			; JSR.w CODE_C17CEB
CODE_C17D32:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX.b $02 : JSR.w (DATA_C17D38,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C17D38_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts

	even
DATA_C17D38_68k:
	dc.l	CODE_C17D3A

CODE_C17D3A:
	jsr	CODE_C17EA2			; JSR.w CODE_C17EA2
	rts

; -- DATA_C17D75[0] ------------------------------------------------------------------------
CODE_C17D79:
	jsr	CODE_C17CEB			; JSR.w CODE_C17CEB
	move.b	#$02, d0
	move.b	d0, $31(a5)
	move.b	#$20, d0
	move.b	d0, $2E(a5)
	clr.b	$2F(a5)
	move.w	#$FFF8, d0			; BIT.b $14 : REP #$21 : LDA.w #$FFF8 : BVS
	btst	#6, $14(a5)			; V = bit 6 of $14
	bne	CODE_C17D92
	move.w	#$0008, d0
CODE_C17D92:
	move.b	$06(a5), d3			; ADC.b $05 (C = 0 from REP #$21)
	lsl.w	#8, d3
	move.b	$05(a5), d3
	add.w	d3, d0
	move.b	d0, $05(a5)			; STA.b $05
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	move.w	#$FFB0, d0			; CLC : LDA.w #$FFB0
	move.b	$09(a5), d3			; ADC.b $08
	lsl.w	#8, d3
	move.b	$08(a5), d3
	add.w	d3, d0
	move.b	d0, $08(a5)			; STA.b $08
	ror.w	#8, d0
	move.b	d0, $09(a5)
	ror.w	#8, d0				; SEP #$20
CODE_C17DA0:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX.b $02 : JSR.w (DATA_C17DA6,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C17DA6_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts

	even
DATA_C17DA6_68k:
	dc.l	CODE_C17DB0
	dc.l	CODE_C17DD6
	dc.l	CODE_C17DFE
	dc.l	CODE_C17E15
	dc.l	CODE_C17E2E

CODE_C17DB0:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	d0, $29(a5)
	move.b	$35(a5), d0			; BIT.b $14 : LDA.b $35 : ASL : TAX
	add.b	d0, d0
	move.b	d0, d1
	lea	DATA_80C5B6, a0
	move.b	1(a0,d1.w), d0			; REP #$20 : LDA.w DATA_80C5B6,x
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	btst	#6, $14(a5)			; BVS (V = bit 6 of $14)
	bne	CODE_C17DC7
	neg.w	d0				; EOR.w #$FFFF : INC
CODE_C17DC7:
	move.b	d0, $18(a5)			; STA.b $18
	ror.w	#8, d0
	move.b	d0, $19(a5)
	ror.w	#8, d0
	move.w	#$0500, d0
	move.b	d0, $1A(a5)			; STA.b $1A
	ror.w	#8, d0
	move.b	d0, $1B(a5)
	ror.w	#8, d0
	move.b	#$40, d0			; SEP #$20 : LDA.b #$40
	move.b	d0, $1C(a5)
	clr.b	$25(a5)
CODE_C17DD6:
	move.b	$25(a5), d0
	andi.b	#$02, d0			; AND.b #$02 : BEQ
	beq	CODE_C17DF2
	move.b	#$04, d0
	move.b	d0, $02(a5)
	move.b	#$10, d0
	move.b	d0, $32(a5)
	move.b	#$09, d0
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$4E, d0
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
	clr.b	$29(a5)
CODE_C17DF2:
	jsr	CODE_C102A9			; JSL.l CODE_C102A9
	jsr	CODE_C17F4A			; JSR.w CODE_C17F4A
	jsr	CODE_C10301			; JSL.l CODE_C10301
	rts
CODE_C17DFE:
	subq.b	#1, $32(a5)			; DEC.b $32 : BNE
	bne	CODE_C17E14
CODE_C17E02:
	move.b	#$06, d0
	move.b	d0, $02(a5)
	move.b	#$40, d0
	move.b	d0, $32(a5)
	move.b	#$08, d0
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	jsr	CODE_C30163			; JSL.l CODE_C30163
CODE_C17E14:
	rts
CODE_C17E15:
	subq.b	#1, $32(a5)			; DEC.b $32 : BNE
	bne	CODE_C17E2D
	move.b	#$08, d0
	move.b	d0, $02(a5)
	move.w	#$0100, d0			; BIT.b $14 : REP #$20 : LDA.w #$0100 : BVS
	btst	#6, $14(a5)
	bne	CODE_C17E29
	move.w	#$FF00, d0
CODE_C17E29:
	move.b	d0, $18(a5)			; STA.b $18 : SEP #$20
	ror.w	#8, d0
	move.b	d0, $19(a5)
	ror.w	#8, d0
CODE_C17E2D:
	rts
CODE_C17E2E:
	move.b	$14(a5), d0
	move.b	d0, $32(a5)
	jsr	CODE_C30163			; JSL.l CODE_C30163
	move.b	$14(a5), d0
	cmp.b	$32(a5), d0			; CMP.b $32 : BEQ
	beq	CODE_C17E3F
	jmp	CODE_C17E02
CODE_C17E3F:
	jsr	CODE_C10257			; JSL.l CODE_C10257
	rts

; -- DATA_C17E68[0] ------------------------------------------------------------------------
CODE_C17E6C:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	d0, $2E(a5)
	move.w	#$C5BA, d0			; REP #$20 : LDA.w #DATA_80C5BA
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDX.b $0B
	cmpi.b	#$0A, d1			; CPX.b #$0A : BEQ
	beq	CODE_C17E80
	move.w	#$C5BE, d0			; LDA.w #DATA_80C5BE
CODE_C17E80:
	move.b	d0, $23(a5)			; STA.b $23
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	move.b	#$04, d0			; SEP #$20 : LDA.b #$04
	move.b	d0, $31(a5)
	clr.b	$2F(a5)
; -- DATA_C17E68[1]: copy the owner object's position/flags ($37 = owner pointer) ------------
CODE_C17E8A:
	move.b	$38(a5), d1			; REP #$30 : LDX.b $37
	lsl.w	#8, d1
	move.b	$37(a5), d1
	lea	(W).w, a0
	move.b	$06(a0,d1.w), d0		; LDA.w $0005,x
	lsl.w	#8, d0
	move.b	$05(a0,d1.w), d0
	move.b	d0, $05(a5)			; STA.b $05
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	move.b	$09(a0,d1.w), d0		; LDA.w $0008,x
	lsl.w	#8, d0
	move.b	$08(a0,d1.w), d0
	move.b	d0, $08(a5)			; STA.b $08
	ror.w	#8, d0
	move.b	d0, $09(a5)
	ror.w	#8, d0
	move.b	$14(a0,d1.w), d0		; SEP #$20 : LDA.w $0014,x
	move.b	d0, $14(a5)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

; -- helper: follow the owner object (X16 inside) -------------------------------------------
CODE_C17EA2:
	andi.b	#$BF, $14(a5)			; REP #$10 : LDA.b #$40 : TRB.b $14
	move.b	$38(a5), d1			; LDX.b $37
	lsl.w	#8, d1
	move.b	$37(a5), d1
	lea	(W).w, a0
	move.b	$14(a0,d1.w), d0		; LDA.w $0014,x
	andi.b	#$40, d0
	or.b	d0, $14(a5)			; TSB.b $14
	move.w	#$0000, d1			; LDX.w #$0000
	move.b	$0B(a5), d0
	cmpi.b	#$04, d0			; CMP.b #$04 : BCC
	blo	CODE_C17EBD
	move.w	#$FFB0, d1			; LDX.w #$FFB0
CODE_C17EBD:
	move.w	d1, d0				; BIT.b $14 : REP #$20 : TXA : BVC
	btst	#6, $14(a5)
	beq	CODE_C17EC8
	neg.w	d0				; EOR.w #$FFFF : INC
CODE_C17EC8:
	move.b	$38(a5), d1			; LDX.b $37
	lsl.w	#8, d1
	move.b	$37(a5), d1
	move.b	$06(a0,d1.w), d3		; CLC : ADC.w $0005,x
	lsl.w	#8, d3
	move.b	$05(a0,d1.w), d3
	add.w	d3, d0
	move.b	d0, $05(a5)			; STA.b $05
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	move.b	$09(a0,d1.w), d0		; LDA.w $0008,x
	lsl.w	#8, d0
	move.b	$08(a0,d1.w), d0
	move.b	d0, $08(a5)			; STA.b $08
	ror.w	#8, d0
	move.b	d0, $09(a5)
	ror.w	#8, d0
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	(W+$0BE9).w, d0			; LDA.w $0BE8 (16-bit)
	lsl.w	#8, d0
	move.b	(W+$0BE8).w, d0
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDX.b $0B
	cmpi.b	#$04, d1			; CPX.b #$04 : BCC
	blo	CODE_C17EE3
	move.b	(W+$0BEA).w, d0			; LDA.w $0BE9 (16-bit)
	lsl.w	#8, d0
	move.b	(W+$0BE9).w, d0
CODE_C17EE3:
	andi.w	#$00FF, d0
	add.w	d0, d0				; ASL
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDX.b $0B
	lea	DATA_80C435, a0
	move.b	1(a0,d1.w), d3			; CLC : ADC.w DATA_80C435,x
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	add.w	d3, d0
	move.w	d0, d1				; REP #$10 : TAX
	move.b	1(a0,d1.w), d0			; LDA.w DATA_80C435,x
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	move.b	d0, (W+$0000).w			; STA.w $0000
	ror.w	#8, d0
	move.b	d0, (W+$0001).w
	ror.w	#8, d0
	andi.w	#$00FF, d0
	btst	#7, d0				; BIT.w #$0080 : BEQ
	beq	CODE_C17F01
	ori.w	#$FF00, d0			; sign extend
CODE_C17F01:
	btst	#6, $14(a5)			; BIT.b $13 (A16): V = bit 14 of $13/$14 = bit 6 of $14
	beq	CODE_C17F09
	neg.w	d0				; EOR.w #$FFFF : INC
CODE_C17F09:
	move.b	$06(a5), d3			; CLC : ADC.b $05
	lsl.w	#8, d3
	move.b	$05(a5), d3
	add.w	d3, d0
	move.b	d0, $05(a5)			; STA.b $05
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	move.b	2(a0,d1.w), d0			; LDA.w DATA_80C435+$01,x
	lsl.w	#8, d0
	move.b	1(a0,d1.w), d0
	move.b	d0, (W+$0002).w			; STA.w $0002
	ror.w	#8, d0
	move.b	d0, (W+$0003).w
	ror.w	#8, d0
	andi.w	#$00FF, d0
	btst	#7, d0				; BIT.w #$0080 : BEQ
	beq	CODE_C17F1F
	ori.w	#$FF00, d0
CODE_C17F1F:
	move.b	$09(a5), d3			; CLC : ADC.b $08
	lsl.w	#8, d3
	move.b	$08(a5), d3
	add.w	d3, d0
	move.b	d0, $08(a5)			; STA.b $08
	ror.w	#8, d0
	move.b	d0, $09(a5)
	ror.w	#8, d0
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	$0B(a5), d0			; LDA.b $0B : BNE
	bne	CODE_C17F45
	clr.b	(W+$0BEB).w
	move.b	(W+$0000).w, d0			; LDA.w $0000 : CMP.b $39 : STA.b $39 : BEQ
	move.b	$39(a5), d3
	move.b	d0, $39(a5)
	cmp.b	d3, d0
	beq	CODE_C17F39
	addq.b	#1, (W+$0BEB).w			; INC.w $0BEB
CODE_C17F39:
	move.b	(W+$0002).w, d0			; LDA.w $0002 : CMP.b $3A : STA.b $3A : BEQ
	move.b	$3A(a5), d3
	move.b	d0, $3A(a5)
	cmp.b	d3, d0
	beq	CODE_C17F45
	addq.b	#1, (W+$0BEB).w			; INC.w $0BEB
CODE_C17F45:
	rts
