; ---------------------------------------------------------------------------
; unit684: Bank $C3 routines CODE_C35053 .. CODE_C352B4 (shard c3a). D = current object (a5), DB = $80.
; ---------------------------------------------------------------------------

CODE_C35053:
	jsr	CODE_C1083B			; JSL.l CODE_C1083B
	bne	CODE_C35074
	move.b	#$01, d0			; LDA.b #$01
	; STA.w $0000,x
	lea	(W).w, a0
	move.b	d0, $00(a0,d1.w)
	move.b	#$2D, d0			; LDA.b #$2D
	; STA.w $000A,x
	move.b	d0, $0A(a0,d1.w)
	move.b	#$0E, d0			; LDA.b #$0E
	; STA.w $000B,x
	move.b	d0, $0B(a0,d1.w)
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
CODE_C35074:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
CODE_C35077:
	move.b	#$0E, d0			; LDA.b #$0E
	; TRB.b $14
	move.b	d0, d5
	not.b	d5
	and.b	d5, $14(a5)
	move.b	#$0C, d0			; LDA.b #$0C
	; LDX.b $13
	move.b	$13(a5), d1
	cmpi.b	#$06, d1			; CPX.b #$06
	beq	CODE_C35095
	cmpi.b	#$0E, d1			; CPX.b #$0E
	beq	CODE_C35095
	cmpi.b	#$0F, d1			; CPX.b #$0F
	beq	CODE_C35095
	cmpi.b	#$11, d1			; CPX.b #$11
	beq	CODE_C35095
	cmpi.b	#$12, d1			; CPX.b #$12
	beq	CODE_C35095
	move.b	#$0A, d0			; LDA.b #$0A
CODE_C35095:
	; TSB.b $14
	or.b	d0, $14(a5)
	rts			; RTS
CODE_C35117:
	; LDA.w $0BA3
	move.b	(W+$0BA3).w, d0
	bpl	CODE_C35121
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
	rts			; RTS
CODE_C35121:
	jsr	CODE_C3024A			; JSL.l CODE_C3024A
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	; REP.b #$20
	move.w	#$8000, d0			; LDA.w #$8000
	; STA.b $32
	ror.w	#8, d0
	move.w	d0, $32(a5)
	ror.w	#8, d0
	clr.b	$35(a5)			; STZ.b $35
	clr.b	$36(a5)
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; STA.b $37
	move.b	d0, $37(a5)
	ror.w	#8, d0
	move.b	d0, $38(a5)
	ror.w	#8, d0
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; STA.b $39
	move.b	d0, $39(a5)
	ror.w	#8, d0
	move.b	d0, $3A(a5)
	ror.w	#8, d0
	move.w	#$BE2E, d0			; LDA.w #DATA_80BE2E
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	; SEP.b #$20
	clr.b	$3B(a5)			; STZ.b $3B
	clr.b	$34(a5)			; STZ.b $34
	clr.b	(W+$0000).w			; STZ.w $0000
	clr.b	(W+$0001).w			; STZ.w $0001
CODE_C3514D:
	jsr	CODE_C10889			; JSL.l CODE_C10889
	bne	CODE_C35174
	lea	(W).w, a0
	addq.b	#1, $00(a0,d1.w)			; INC.w $0000,x
	move.b	#$51, d0			; LDA.b #$51
	; STA.w $000A,x
	move.b	d0, $0A(a0,d1.w)
	clr.b	$0B(a0,d1.w)			; STZ.w $000B,x
	; LDA.w $0000
	move.b	(W+$0000).w, d0
	; STA.w $0034,x
	move.b	d0, $34(a0,d1.w)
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
	move.w	a5, d0			; TDC
	subi.w	#$8000, d0
	; STA.w $0032,x
	move.b	d0, $32(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $33(a0,d1.w)
	ror.w	#8, d0
CODE_C35174:
	; LDA.w $0000
	move.w	(W+$0000).w, d0
	ror.w	#8, d0
	; INC.w $0000
	move.w	(W+$0000).w, d3
	ror.w	#8, d3
	addq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, (W+$0000).w
	ror.w	#8, d3
	cmpi.w	#$0004, d0			; CMP.w #$0004
	bne	CODE_C3514D
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	jsr	CODE_C10889			; JSL.l CODE_C10889
	bne	CODE_C35197
	lea	(W).w, a0
	addq.b	#1, $00(a0,d1.w)			; INC.w $0000,x
	move.b	#$54, d0			; LDA.b #$54
	; STA.w $000A,x
	move.b	d0, $0A(a0,d1.w)
	; REP.b #$20
	move.w	a5, d0			; TDC
	subi.w	#$8000, d0
	; STA.w $0032,x
	move.b	d0, $32(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $33(a0,d1.w)
	ror.w	#8, d0
	; STX.b $3E
	ror.w	#8, d1
	move.w	d1, $3E(a5)
	ror.w	#8, d1
CODE_C35197:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
CODE_C35199:
	clr.b	$04(a5)			; STZ.b $04
	clr.b	$07(a5)			; STZ.b $07
	move.b	#$30, d0			; LDA.b #$30
	; STA.b $2E
	move.b	d0, $2E(a5)
	clr.b	(W+$0BEF).w			; STZ.w $0BEF
	jsr	CODE_C30450			; JSL.l CODE_C30450
	bne	CODE_C351AD
	bra	CODE_C3521A
CODE_C351AD:
	; LDA.w $0BDE
	move.b	(W+$0BDE).w, d0
	cmpi.b	#$02, d0			; CMP.b #$02
	bne	CODE_C351E0
	move.b	#$02, d1			; LDX.b #$02
	; STX.w $0BEF
	move.b	d1, (W+$0BEF).w
	; REP.b #$20
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; SEC
	subi.w	#$0010, d0			; SBC.w #$0010
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$31, d0			; LDA.b #$31
	jsr	CODE_C352D5			; JSR.w CODE_C352D5
	; REP.b #$20
	; CLC
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	addi.w	#$0020, d0			; ADC.w #$0020
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	move.w	#$0032, d0			; LDA.w #$0032
	clr.b	(W+$0001).w		; A16 entry: STA.w $0000 also stores the zero high byte at $0001
	jsr	CODE_C352D5		; JSR.w CODE_C352D5
	clr.w	$0A(a5)			; STZ.b $0A
	jsr	CODE_C108DE			; JSL.l CODE_C108DE
	rts			; RTS
CODE_C351E0:
	; REP.b #$30
	; LDX.w $0BDF
	move.b	(W+$0BE0).w, d1
	lsl.w	#8, d1
	move.b	(W+$0BDF).w, d1
	; LDA.w $0005,x
	lea	(W).w, a0
	move.b	$06(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	$05(a0,d1.w), d0
	move.w	#$0180, d2			; LDY.w #$0180
	; CMP.b $05
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	cmp.w	d3, d0
	bhs	CODE_C351F2
	move.w	#$FE80, d2			; LDY.w #$FE80
CODE_C351F2:
	move.w	d2, d0			; TYA
	; CLC
	; ADC.b $35
	move.b	$36(a5), d3
	lsl.w	#8, d3
	move.b	$35(a5), d3
	add.w	d3, d0
	bpl	CODE_C35202
	cmpi.w	#$F600, d0			; CMP.w #$F600
	bhs	CODE_C3520A
	move.w	#$F600, d0			; LDA.w #$F600
	bra	CODE_C3520A
CODE_C35202:
	cmpi.w	#$0A00, d0			; CMP.w #$0A00
	blo	CODE_C3520A
	move.w	#$0A00, d0			; LDA.w #$0A00
CODE_C3520A:
	; STA.b $35
	move.b	d0, $35(a5)
	ror.w	#8, d0
	move.b	d0, $36(a5)
	ror.w	#8, d0
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	; LDA.b $34
	move.b	$34(a5), d0
	bne	CODE_C3521A
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $34
	move.b	d0, $34(a5)
	move.b	#$40, d0			; LDA.b #$40
	; TSB.b $3B
	or.b	d0, $3B(a5)
CODE_C3521A:
	; REP.b #$20
	; CLC
	; LDA.b $37
	move.b	$38(a5), d0
	lsl.w	#8, d0
	move.b	$37(a5), d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; LDA.b $39
	move.b	$3A(a5), d0
	lsl.w	#8, d0
	move.b	$39(a5), d0
	addi.w	#$001D, d0			; ADC.w #$001D
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	; LDX.b $34
	move.b	$34(a5), d1
	bne	CODE_C3522E
	bra	CODE_C352B4
CODE_C3522E:
	move.b	#$01, d1			; LDX.b #$01
	; STX.w $0BEF
	move.b	d1, (W+$0BEF).w
	btst	#6, $3B(a5)			; BIT.b $3A
	beq	CODE_C3523F
	; LDA.b $35
	move.b	$36(a5), d0
	lsl.w	#8, d0
	move.b	$35(a5), d0
	; SEC
	subi.w	#$0020, d0			; SBC.w #$0020
	bra	CODE_C35245
CODE_C3523F:
	; LDA.b $35
	move.b	$36(a5), d0
	lsl.w	#8, d0
	move.b	$35(a5), d0
	; CLC
	addi.w	#$0020, d0			; ADC.w #$0020
CODE_C35245:
	; STA.b $35
	move.b	d0, $35(a5)
	ror.w	#8, d0
	move.b	d0, $36(a5)
	ror.w	#8, d0
	; LDA.b $32
	move.w	$32(a5), d0
	ror.w	#8, d0
	; STA.b $3C
	ror.w	#8, d0
	move.w	d0, $3C(a5)
	ror.w	#8, d0
	; LDA.b $32
	move.w	$32(a5), d0
	ror.w	#8, d0
	; CLC
	; ADC.b $35
	move.b	$36(a5), d3
	lsl.w	#8, d3
	move.b	$35(a5), d3
	add.w	d3, d0
	cmpi.w	#$1000, d0			; CMP.w #$1000
	bhs	CODE_C3525A
	clr.b	$35(a5)			; STZ.b $35
	clr.b	$36(a5)
	move.w	#$1100, d0			; LDA.w #$1100
CODE_C3525A:
	cmpi.w	#$F000, d0			; CMP.w #$F000
	blo	CODE_C35264
	clr.b	$35(a5)			; STZ.b $35
	clr.b	$36(a5)
	move.w	#$EF00, d0			; LDA.w #$EF00
CODE_C35264:
	; STA.b $32
	ror.w	#8, d0
	move.w	d0, $32(a5)
	ror.w	#8, d0
	; LDA.b $32
	move.w	$32(a5), d0
	ror.w	#8, d0
	; CMP.b $3C
	move.w	$3C(a5), d3
	ror.w	#8, d3
	cmp.w	d3, d0
	beq	CODE_C352B4
	; LDA.b $3C
	move.w	$3C(a5), d0
	ror.w	#8, d0
	cmpi.w	#$8000, d0			; CMP.w #$8000
	bhs	CODE_C3527C
	; LDA.b $32
	move.w	$32(a5), d0
	ror.w	#8, d0
	cmpi.w	#$8000, d0			; CMP.w #$8000
	bhs	CODE_C35285
	bra	CODE_C352B4
CODE_C3527C:
	; LDA.b $32
	move.w	$32(a5), d0
	ror.w	#8, d0
	cmpi.w	#$8000, d0			; CMP.w #$8000
	blo	CODE_C35285
	bra	CODE_C352B4
CODE_C35285:
	; LDA.b $3B
	move.b	$3C(a5), d0
	lsl.w	#8, d0
	move.b	$3B(a5), d0
	eori.w	#$0040, d0			; EOR.w #$0040
	; STA.b $3B
	move.b	d0, $3B(a5)
	ror.w	#8, d0
	move.b	d0, $3C(a5)
	ror.w	#8, d0
	; LDA.b $35
	move.b	$36(a5), d0
	lsl.w	#8, d0
	move.b	$35(a5), d0
	tst.w	d0
	bpl	CODE_C35298
	; CLC
	addi.w	#$007F, d0			; ADC.w #$007F
	; STA.b $35
	move.b	d0, $35(a5)
	ror.w	#8, d0
	move.b	d0, $36(a5)
	ror.w	#8, d0
	bra	CODE_C3529E
CODE_C35298:
	; SEC
	subi.w	#$007F, d0			; SBC.w #$007F
	; STA.b $35
	move.b	d0, $35(a5)
	ror.w	#8, d0
	move.b	d0, $36(a5)
	ror.w	#8, d0
CODE_C3529E:
	; LDA.b $35
	move.b	$36(a5), d0
	lsl.w	#8, d0
	move.b	$35(a5), d0
	; CLC
	addi.w	#$0080, d0			; ADC.w #$0080
	cmpi.w	#$0100, d0			; CMP.w #$0100
	bhs	CODE_C352B4
	clr.b	$35(a5)			; STZ.b $35
	clr.b	$36(a5)
	move.w	#$8000, d0			; LDA.w #$8000
	; STA.b $32
	ror.w	#8, d0
	move.w	d0, $32(a5)
	ror.w	#8, d0
	; STA.b $3C
	ror.w	#8, d0
	move.w	d0, $3C(a5)
	ror.w	#8, d0
	clr.w	$34(a5)			; STZ.b $34
CODE_C352B4:
	; SEP.b #$20
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	jsr	CODE_C35300			; JSR.w CODE_C35300
	jsr	CODE_C102CD			; JSL.l CODE_C102CD
	jmp	CODE_C352C4
