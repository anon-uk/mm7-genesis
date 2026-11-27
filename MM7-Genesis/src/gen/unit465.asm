; ---------------------------------------------------------------------------
; unit465: round-2 stubs, shard c1: CODE_C14B7B..CODE_C14C8C jump-table targets
;          (DATA_C14B71 states), CODE_C14C46 / CODE_C14C8C (carry-return searches)
;          and CODE_C14DF9 (spawn helper).
; D = current object (a5), DB = $80, A8 X8 unless noted. See unit465.notes.md.
; ---------------------------------------------------------------------------

CODE_C14B7B:
	move.b	#$02, d0			; LDA.b #$02
	move.b	d0, $03(a5)			; STA.b $03
	move.b	#$1D, d0
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	jsr	CODE_C1023D			; JSL.l CODE_C1023D (random)
	andi.b	#$03, d0
	addi.b	#$03, d0			; CLC : ADC.b #$03
	move.b	d0, $3A(a5)
	rts

CODE_C14B91:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	move.b	$17(a5), d0			; LDA.b $17 : BPL
	bpl	CODE_C14BC7
	subq.b	#1, $3A(a5)			; DEC.b $3A : BNE
	bne	CODE_C14BC7
	move.b	#$04, d0
	move.b	d0, $03(a5)
	jsr	CODE_C14CBC			; JSR.w CODE_C14CBC
	moveq	#0, d1
	move.b	$3B(a5), d1			; LDX.b $3B
	lea	DATA_80A3FC, a0
	move.b	(a0,d1.w), d0			; LDA.w DATA_80A3FC,x
	andi.b	#$BF, d0
	move.b	d0, $3D(a5)
	move.b	#$17, d0			; LDA.b #$17
	btst	#6, (a0,d1.w)			; BIT.w DATA_80A3FC,x : BVC (V = bit 6)
	beq	CODE_C14BB6
	move.b	#$02, d0
CODE_C14BB6:
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.b	#$03, d0
	add.b	$3D(a5), d0			; CLC : ADC.b $3D
	andi.b	#$7F, d0
	move.b	d0, $3A(a5)
CODE_C14BC7:
	rts

CODE_C14BC8:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	move.b	$17(a5), d0
	andi.b	#$7F, d0			; AND.b #$7F : BEQ
	beq	CODE_C14BD8
	move.b	#$09, d0
	jsr	CODE_C03205			; JSL.l CODE_C03205
CODE_C14BD8:
	move.b	$17(a5), d0			; LDA.b $17 : BPL
	bpl	CODE_C14BFE
	subq.b	#1, $3A(a5)			; DEC.b $3A : BNE
	bne	CODE_C14BFE
	move.b	$3D(a5), d0			; LDA.b $3D : BPL
	bpl	CODE_C14BF4
	andi.b	#$7F, $3D(a5)			; LDA.b #$80 : TRB.b $3D
	move.b	#$1E, d0
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$05, d0
	move.b	d0, $3A(a5)
	bra	CODE_C14BFE
CODE_C14BF4:
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	#$19, d0
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
CODE_C14BFE:
	rts

CODE_C14BFF:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	move.b	$17(a5), d0
	andi.b	#$7F, d0			; AND.b #$7F : BEQ
	beq	CODE_C14C0C
	jsr	CODE_C14DB5			; JSR.w CODE_C14DB5
CODE_C14C0C:
	move.b	$17(a5), d0			; LDA.b $17 : BPL
	bpl	CODE_C14C1E
	move.b	#$08, d0
	move.b	d0, $03(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$78, d0
	move.b	d0, $3C(a5)
CODE_C14C1E:
	rts

CODE_C14C1F:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	subq.b	#1, $3C(a5)			; DEC.b $3C : BNE
	bne	CODE_C14C2A
	jmp	CODE_C14AD1			; JMP.w CODE_C14AD1
CODE_C14C2A:
	rts

; -- CODE_C14C46: scan object slots $10C0..$15BF for an object type $23 ---------
; Enters A8 X8 (caller), runs A16 X16, exits A8 X8 with carry = SNES carry:
; found -> CLC (sets $14 bit 6 from the X compare), none -> SEC.
CODE_C14C46:
	move.w	#$10C0, d1			; REP #$30 : LDX.w #$10C0
	lea	(W).w, a0
CODE_C14C4B:
	moveq	#0, d0
	move.b	(a0,d1.w), d0			; LDA.w $0000,x : AND.w #$00FF : BEQ
	beq	CODE_C14C76
	moveq	#0, d0
	move.b	$0A(a0,d1.w), d0		; LDA.w $000A,x : AND.w #$00FF
	cmpi.w	#$0023, d0			; CMP.w #$0023 : BNE
	bne	CODE_C14C76
	move.w	#$0040, d2			; LDY.w #$0040
	move.b	$06(a0,d1.w), d0		; LDA.w $0005,x (odd address: bytes)
	lsl.w	#8, d0
	move.b	$05(a0,d1.w), d0
	move.b	$06(a5), d3			; CMP.b $05 (16)
	lsl.w	#8, d3
	move.b	$05(a5), d3
	cmp.w	d3, d0				; BCS -> A >= M
	bhs	CODE_C14C6B
	move.w	#$0000, d2			; LDY.w #$0000
CODE_C14C6B:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	andi.b	#$BF, $14(a5)			; LDA.b #$40 : TRB.b $14
	move.b	d2, d0				; TYA
	or.b	d0, $14(a5)			; TSB.b $14
	andi	#$EE, ccr			; CLC
	rts
CODE_C14C76:
	move.w	d1, d0				; TXA : CLC : ADC.w #$0020 : TAX
	addi.w	#$0020, d0
	move.w	d0, d1
	cmpi.w	#$15C0, d0			; CMP.w #$15C0 : BCC
	blo	CODE_C14C4B
	andi.w	#$00FF, d1			; SEP #$31 (X8, carry set)
	andi.w	#$00FF, d2
	ori	#$11, ccr			; SEC
	rts

; -- CODE_C14C8C: probe two offsets ahead of the object; carry set = hit ---------
CODE_C14C8C:
	move.b	#$F0, d1			; LDX.b #$F0
	btst	#6, $14(a5)			; BIT.b $14 : BVC
	beq	CODE_C14C94
	move.b	#$10, d1
CODE_C14C94:
	move.b	d1, $27(a5)			; STX.b $27
	move.b	#$13, d0
	move.b	d0, $28(a5)
	jsr	CODE_C106D4			; JSL.l CODE_C106D4
	cmpi.b	#$30, d0			; CMP.b #$30 : BCS
	bhs	CODE_C14CA4
CODE_C14CA2:
	andi	#$EE, ccr			; CLC
	rts
CODE_C14CA4:
	move.b	#$E8, d1			; LDX.b #$E8
	btst	#6, $14(a5)			; BIT.b $14 : BVC
	beq	CODE_C14CAC
	move.b	#$18, d1
CODE_C14CAC:
	move.b	d1, $27(a5)
	move.b	#$0B, d0
	move.b	d0, $28(a5)
	jsr	CODE_C106D4			; JSL.l CODE_C106D4
	cmpi.b	#$30, d0			; CMP.b #$30 : BCS
	bhs	CODE_C14CA2
	ori	#$11, ccr			; SEC
	rts

; -- CODE_C14DF9: spawn an object (type 7) at this object's position ------------
CODE_C14DF9:
	jsr	CODE_C10854			; JSL.l CODE_C10854 : returns X (16-bit), Z = ok
	bne	CODE_C14E1D
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)			; STA.w $0000,x
	move.b	#$07, d0
	move.b	d0, $0A(a0,d1.w)		; STA.w $000A,x
	clr.b	$01(a0,d1.w)			; STZ.w $0001,x
	move.b	$14(a5), d0
	move.b	d0, $14(a0,d1.w)		; STA.w $0014,x
	move.b	$06(a5), d0			; REP #$20 : LDA.b $05
	lsl.w	#8, d0
	move.b	$05(a5), d0
	move.b	d0, $05(a0,d1.w)		; STA.w $0005,x (LE bytes)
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
CODE_C14E1D:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts
