; ---------------------------------------------------------------------------
; unit466: round-2 stubs, shard c1: bank $C1 object handlers CODE_C16F2D ..
;          CODE_C17271 (DATA_C16F0A / C170E6 / C17136 / C171B9 / C17243 targets
;          and the small sub-state blocks they dispatch to).
; D = current object (a5), DB = $80, A8 X8 unless noted. See unit466.notes.md.
; ---------------------------------------------------------------------------

; -- DATA_C16F0A[0]: init + fall into the run state -----------------------------
CODE_C16F2D:
	jsr	CODE_C16F10			; JSR.w CODE_C16F10
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.b	#$0F, d0
	move.b	d0, d1				; TAX
	lea	DATA_80C1AE, a0
	move.b	(a0,d1.w), d0			; LDA.w DATA_80C1AE,x
	move.b	d0, $35(a5)
	move.b	d0, d1				; TAX
	lea	DATA_80C1BE, a0
	move.b	(a0,d1.w), d0			; LDA.w DATA_80C1BE,x
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$04, d0
	move.b	d0, $31(a5)
	move.b	$34(a5), d0
	add.b	d0, d0				; ASL
	move.b	d0, d1				; TAX (REP #$21 below clears carry)
	lea	DATA_80C1C1, a0
	move.b	$06(a5), d0			; LDA.b $05 (16)
	lsl.w	#8, d0
	move.b	$05(a5), d0
	move.b	1(a0,d1.w), d3			; ADC.w DATA_80C1C1,x (C = 0)
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	add.w	d3, d0
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	lea	DATA_80C1C9, a0
	move.b	$09(a5), d0			; CLC : LDA.b $08
	lsl.w	#8, d0
	move.b	$08(a5), d0
	move.b	1(a0,d1.w), d3			; ADC.w DATA_80C1C9,x
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	add.w	d3, d0
	move.b	d0, $08(a5)
	ror.w	#8, d0
	move.b	d0, $09(a5)
	ror.w	#8, d0
	move.w	#$C1A5, d0			; LDA.w #DATA_80C1A5
	move.b	d0, $23(a5)			; STA.b $23
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
; -- DATA_C16F0A[1]: run state (falls in from the init above) -------------------
CODE_C16F64:
	move.b	(W+$0BED).w, d0
CODE_C16F67:
	bne	CODE_C16FBE
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX.b $02
	move.w	d1, d3				; JSR.w (DATA_C16FC3,x)
	add.w	d3, d3
	lea	DATA_C16FC3_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	$00(a5), d0			; LDA.b $00 : BEQ
	beq	CODE_C16FB7
	move.b	(W+$0C2F).w, d0
	or.b	(W+$0BCA).w, d0			; ORA.w $0BCA : BNE
	bne	CODE_C16FB7
	move.b	(W+$0C2E).w, d0			; LDA.w $0C2E : BEQ
	beq	CODE_C16FB7
	move.b	(W+$0C02).w, d0
	cmpi.b	#$38, d0
	beq	CODE_C16FB7
	cmpi.b	#$28, d0
	beq	CODE_C16FB7
	move.b	$35(a5), d0			; LDA.b $35 : BEQ
	beq	CODE_C16FB8
	move.w	#$0C00, d1			; REP #$10 : LDX.w #$0C00
	jsr	CODE_C30371			; JSL.l CODE_C30371 (carry return)
	move.w	sr, d7				; SEP #$10 must not lose the carry
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move.w	d7, ccr
	bcc	CODE_C16FB7
	move.b	$35(a5), d0
	cmpi.b	#$01, d0			; CMP.b #$01 : BEQ
	beq	CODE_C16FA9
	jsr	CODE_C30C85			; JSL.l CODE_C30C85
	move.b	#$00, d0
	bra	CODE_C16FAF
CODE_C16FA9:
	jsr	CODE_C30A11			; JSL.l CODE_C30A11
	move.b	#$02, d0
CODE_C16FAF:
	move.b	d0, $02(a5)
	move.b	#$04, d0
	move.b	d0, $01(a5)
	clr.b	$03(a5)
CODE_C16FB7:
	rts
CODE_C16FB8:
	jsr	CODE_C3054F			; JSL.l CODE_C3054F : BEQ (Z)
	beq	CODE_C16FC2
CODE_C16FBE:
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
CODE_C16FC2:
	rts

	even
DATA_C16FC3_68k:
	dc.l	CODE_C16FC9
	dc.l	CODE_C16FF0
	dc.l	CODE_C17018

; -- DATA_C16FC3[0]: pick launch speed from DATA_80C1D1[$34] ---------------------
CODE_C16FC9:
	moveq	#0, d1
	move.b	$34(a5), d1			; LDX.b $34
	lea	DATA_80C1D1, a0
	move.b	(a0,d1.w), d0			; LDA.w DATA_80C1D1,x
	move.b	d0, d1				; TAX
	bsr	CODE_C16FC9_vel			; REP #$21 ... STA.b $18 / $1A
	move.b	#$02, d0			; SEP #$20 : LDA.b #$02
	move.b	d0, $33(a5)
CODE_C16FE8:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$10, d0
	move.b	d0, $32(a5)
CODE_C16FF0:
	move.b	$33(a5), d0			; LDA.b $33 : BEQ
	beq	CODE_C17000
	subq.b	#1, $32(a5)			; DEC.b $32 : BNE
	bne	CODE_C17000
	move.b	#$04, d0
	move.b	d0, $02(a5)
	move.b	#$10, d0
	move.b	d0, $32(a5)
CODE_C17000:
	jsr	CODE_C102CD			; JSL.l CODE_C102CD
	jsr	CODE_C100F0			; JSL.l CODE_C100F0 (carry return)
	bcc	CODE_C1700F
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
	rts
CODE_C1700F:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	rts

; shared by C16FC9 / C17018: $18 = DATA_80E913[x] + DATA_80E813[x], $1A = [x+2] + [x+2]
; (carry clear from REP #$21 / CLC). d1.b = x.  Returns with A16 value in d0.
CODE_C16FC9_vel:
	lea	DATA_80E913, a0
	lea	DATA_80E813, a1
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	move.b	1(a1,d1.w), d3
	lsl.w	#8, d3
	move.b	(a1,d1.w), d3
	add.w	d3, d0
	move.b	d0, $18(a5)			; STA.b $18
	ror.w	#8, d0
	move.b	d0, $19(a5)
	ror.w	#8, d0
	move.b	3(a0,d1.w), d0			; CLC : LDA DATA_80E913+$02,x
	lsl.w	#8, d0
	move.b	2(a0,d1.w), d0
	move.b	3(a1,d1.w), d3			; ADC DATA_80E813+$02,x
	lsl.w	#8, d3
	move.b	2(a1,d1.w), d3
	add.w	d3, d0
	move.b	d0, $1A(a5)			; STA.b $1A
	ror.w	#8, d0
	move.b	d0, $1B(a5)
	ror.w	#8, d0
	rts

; -- DATA_C16FC3[2]: bounce countdown ---------------------------------------------
CODE_C17018:
	subq.b	#1, $32(a5)			; DEC.b $32 : BNE
	bne	CODE_C17042
	subq.b	#1, $33(a5)			; DEC.b $33
	jsr	CODE_C30000			; JSL.l CODE_C30000
	add.b	d0, d0				; ASL : ASL
	add.b	d0, d0
	move.b	d0, d1				; TAX
	bsr	CODE_C16FC9_vel			; REP #$21 ... SEP #$20
	move.b	#$27, d0
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
	bra	CODE_C16FE8
CODE_C17042:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	rts

; -- DATA_C16F0A[2] -----------------------------------------------------------------
CODE_C1704B:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX.b $02 : JMP.w (DATA_C17050,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C17050_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

	even
DATA_C17050_68k:
	dc.l	CODE_C17054
	dc.l	CODE_C1706E

CODE_C17054:
	move.b	(W+$0C06).w, d0			; REP #$20 : LDA.w $0C05
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	move.b	d0, $05(a5)			; STA.b $05
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	move.b	(W+$0C09).w, d0			; LDA.w $0C08
	lsl.w	#8, d0
	move.b	(W+$0C08).w, d0
	move.b	d0, $08(a5)			; STA.b $08
	ror.w	#8, d0
	move.b	d0, $09(a5)
	ror.w	#8, d0
	move.b	(W+$0C02).w, d0			; SEP #$20 : LDA.w $0C02
	cmpi.b	#$28, d0
	beq	CODE_C1706D
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
CODE_C1706D:
	rts

CODE_C1706E:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX.b $03 : JMP.w (DATA_C17073,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C17073_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

	even
DATA_C17073_68k:
	dc.l	CODE_C17077
	dc.l	CODE_C170B0

CODE_C17077:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$9C, d0
	move.b	d0, $12(a5)
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7DAF).l, d0		; LDA.l $7EFDAF
	move.b	d0, $15(a5)
	move.b	(WRAM7E+$7EAF).l, d0		; LDA.l $7EFEAF
	andi.b	#$B1, d0
	ori.b	#$2A, d0
	move.b	d0, $14(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	andi.b	#$BF, $14(a5)			; LDA.b #$40 : TRB.b $14
	move.b	(W+$0C14).w, d0
	andi.b	#$40, d0
	or.b	d0, $14(a5)			; TSB.b $14
	move.b	#$6A, d0
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
	move.b	#$04, d0
	jsr	CODE_C30AD3			; JSL.l CODE_C30AD3
CODE_C170B0:
	move.b	(W+$0C06).w, d0			; REP #$20 : LDA.w $0C05
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	move.b	(W+$0C09).w, d0			; LDA.w $0C08
	lsl.w	#8, d0
	move.b	(W+$0C08).w, d0
	move.b	d0, $08(a5)
	ror.w	#8, d0
	move.b	d0, $09(a5)
	ror.w	#8, d0
	move.b	(W+$0C02).w, d0			; SEP #$20 : LDA.w $0C02
	cmpi.b	#$38, d0
	beq	CODE_C170DB
	move.b	#$05, d0
	move.b	d0, $32(a5)
CODE_C170C9:
	jsr	CODE_C17C57			; JSR.w CODE_C17C57
	subq.b	#1, $32(a5)			; DEC.b $32 : BNE
	bne	CODE_C170C9
	move.b	#$37, d0
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
	rts
CODE_C170DB:
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	rts

; -- DATA_C170E6[0] -------------------------------------------------------------------
CODE_C170EA:
	jsr	CODE_C16F10			; JSR.w CODE_C16F10
	move.b	#$09, d0
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $31(a5)
	move.b	$34(a5), d0
	add.b	d0, d0				; ASL
	move.b	d0, d1				; TAX (value is overwritten by LDX below)
	move.w	#$FFD5, d0			; REP #$21 : LDA.w #$FFD5 (C = 0)
	moveq	#0, d1
	move.b	$34(a5), d1			; LDX.b $34 : BEQ
	beq	CODE_C17107
	move.w	#$002B, d0
CODE_C17107:
	move.b	$06(a5), d3			; ADC.b $05 (C = 0)
	lsl.w	#8, d3
	move.b	$05(a5), d3
	add.w	d3, d0
	move.b	d0, $05(a5)			; STA.b $05
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	move.w	#$FFC6, d0			; CLC : LDA.w #$FFC6
	move.b	$09(a5), d3			; ADC.b $08
	lsl.w	#8, d3
	move.b	$08(a5), d3
	add.w	d3, d0
	move.b	d0, $08(a5)			; STA.b $08
	ror.w	#8, d0
	move.b	d0, $09(a5)
	ror.w	#8, d0
	move.b	#$0D, d0			; SEP #$20 : LDA.b #$0D
	move.b	d0, $32(a5)
; -- DATA_C170E6[1] ---------------------------------------------------------------------
CODE_C17119:
	move.b	(W+$0BED).w, d0
	bne	CODE_C17122
	subq.b	#1, $32(a5)			; DEC.b $32 : BNE
	bne	CODE_C17127
CODE_C17122:
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
	rts
CODE_C17127:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	rts

; -- DATA_C17136[0] ------------------------------------------------------------------------
CODE_C1713A:
	jsr	CODE_C16F10			; JSR.w CODE_C16F10
	move.b	#$0C, d0
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$04, d0
	move.b	d0, $31(a5)
	; REP #$21 : LDA.b $05 : ADC.w #$0000 : STA.b $05  -> value unchanged (C = 0)
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	move.b	$09(a5), d0			; CLC : LDA.b $08 : ADC.w #$002C
	lsl.w	#8, d0
	move.b	$08(a5), d0
	addi.w	#$002C, d0
	move.b	d0, $08(a5)
	ror.w	#8, d0
	move.b	d0, $09(a5)
	ror.w	#8, d0
	move.w	#$C1D5, d0			; LDA.w #DATA_80C1D5
	move.b	d0, $23(a5)			; STA.b $23
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
; -- DATA_C17136[1] ----------------------------------------------------------------------------
CODE_C1715F:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX.b $02 : JSR.w (DATA_C17171,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C17171_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10301			; JSL.l CODE_C10301
	move.b	#$02, d0
	move.b	d0, $30(a5)
	jsr	CODE_C3054F			; JSL.l CODE_C3054F
	rts

	even
DATA_C17171_68k:
	dc.l	CODE_C17175
	dc.l	CODE_C17188

CODE_C17175:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	d0, $29(a5)
	move.w	#$FB00, d0			; REP #$20 : LDA.w #$FB00
	move.b	d0, $1A(a5)			; STA.b $1A
	ror.w	#8, d0
	move.b	d0, $1B(a5)
	ror.w	#8, d0
	clr.b	$18(a5)				; STZ.b $18 (16)
	clr.b	$19(a5)
	clr.b	$25(a5)				; SEP #$20 : STZ.b $25
CODE_C17188:
	move.b	(W+$0BED).w, d0
	bne	CODE_C171A1
	move.b	$25(a5), d0
	andi.b	#$02, d0			; AND.b #$02 : BEQ
	beq	CODE_C171A6
	move.b	#$03, d0
	move.b	d0, $32(a5)
CODE_C17197:
	move.b	#$06, d0
	jsr	CODE_D8E051			; JSL.l CODE_D8E051
	subq.b	#1, $32(a5)			; DEC.b $32 : BPL
	bpl	CODE_C17197
CODE_C171A1:
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
	rts
CODE_C171A6:
	jsr	CODE_C10270			; JSL.l CODE_C10270
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	rts

; -- DATA_C171B9[0] ----------------------------------------------------------------------------
CODE_C171BD:
	jsr	CODE_C16F10			; JSR.w CODE_C16F10
	andi.b	#$BF, $14(a5)			; LDA.b #$40 : TRB.b $14
	move.b	$34(a5), d0
	andi.b	#$01, d0			; AND.b #$01 : BEQ
	beq	CODE_C171CE
	ori.b	#$40, $14(a5)			; LDA.b #$40 : TSB.b $14
CODE_C171CE:
	move.b	#$0D, d0
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$04, d0
	move.b	d0, $31(a5)
	; BIT.b $14: its V flag is overwritten-unused (no V branch before the next compare)
	move.b	$34(a5), d0
	add.b	d0, d0				; ASL
	move.b	d0, d1				; TAX
	clr.b	$18(a5)				; REP #$20 : STZ.b $18
	clr.b	$19(a5)
	lea	DATA_80C1DE, a0
	move.b	1(a0,d1.w), d0			; LDA.w DATA_80C1DE,x
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	move.b	d0, $1D(a5)			; STA.b $1D (odd address)
	ror.w	#8, d0
	move.b	d0, $1E(a5)
	ror.w	#8, d0
	clr.b	$1A(a5)				; STZ.b $1A
	clr.b	$1B(a5)
	move.w	#$C1E6, d0			; LDA.w #DATA_80C1E6
	move.b	d0, $23(a5)			; STA.b $23
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	clr.b	$1C(a5)				; SEP #$20 : STZ.b $1C
	clr.b	$29(a5)				; STZ.b $29
; -- DATA_C171B9[1] ----------------------------------------------------------------------------
CODE_C171F4:
	move.b	(W+$0BED).w, d0
	bne	CODE_C1722B
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX.b $02 : JSR.w (DATA_C1720B,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C1720B_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10301			; JSL.l CODE_C10301
	move.b	#$02, d0
	move.b	d0, $30(a5)
	jsr	CODE_C3054F			; JSL.l CODE_C3054F
	rts

	even
DATA_C1720B_68k:
	dc.l	CODE_C17211
	dc.l	CODE_C1721B
	dc.l	CODE_C17225

CODE_C17211:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$0A, d0
	move.b	d0, $32(a5)
	clr.b	$25(a5)
CODE_C1721B:
	subq.b	#1, $32(a5)			; DEC.b $32 : BNE
	bne	CODE_C17223
	move.b	#$04, d0
	move.b	d0, $02(a5)
CODE_C17223:
	bra	CODE_C17234
CODE_C17225:
	jsr	CODE_C100F0			; JSL.l CODE_C100F0 (carry return)
	bcc	CODE_C17230
CODE_C1722B:
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
	rts
CODE_C17230:
	jsr	CODE_C1028F			; JSL.l CODE_C1028F
CODE_C17234:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	rts

; -- DATA_C17243[0] ----------------------------------------------------------------------------
CODE_C17247:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$92, d0
	move.b	d0, $12(a5)
	move.b	#$06, d0
	move.b	d0, $0F(a5)
	move.b	#$40, d0
	move.b	d0, $15(a5)
	move.w	#$D2B5, d0			; REP #$20 : LDA.w #DATA_81D2B5
	move.b	d0, $2C(a5)			; STA.b $2C
	ror.w	#8, d0
	move.b	d0, $2D(a5)
	ror.w	#8, d0
	move.w	#$C1EF, d0			; LDA.w #DATA_80C1EF
	move.b	d0, $23(a5)			; STA.b $23
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	move.b	#$D2, d0			; SEP #$20 : LDA.b #$D2
	move.b	#$40, d1			; LDX.b #$40
	jsr	CODE_C008F4			; JSL.l CODE_C008F4
	move.b	#$28, d0
	move.b	d0, $14(a5)
; -- DATA_C17243[1] ----------------------------------------------------------------------------
CODE_C17271:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX.b $02 : JSR.w (DATA_C17277,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C17277_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts

	even
DATA_C17277_68k:
	dc.l	CODE_C17289
	dc.l	CODE_C1733F
	dc.l	CODE_C17383
	dc.l	CODE_C173DB
	dc.l	CODE_C17484
	dc.l	CODE_C1753A
	dc.l	CODE_C175DB
	dc.l	CODE_C176B4
	dc.l	CODE_C1775E
