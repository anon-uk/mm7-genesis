; ---------------------------------------------------------------------------
; unit772: Bank $C3 callees (shard c3b): CODE_C38D16, CODE_C39882,
;   CODE_C3B01D, CODE_C3BA3B.
; D = current object (a5), DB = $80.
; ---------------------------------------------------------------------------

; Spawn object $53 when |$0C05 - $05| >= $18 (signed 16-bit distance).
CODE_C38D16:
	LDWB	(W+$0C05).w, (W+$0C06).w, d0	; REP #$20 : LDA.w $0C05
	LDWB	$05(a5), $06(a5), d3
	sub.w	d3, d0				; SEC : SBC.b $05
	bmi	CODE_C38D27			; N of the subtraction
	cmpi.w	#$0018, d0
	bhs	CODE_C38D2C			; BCS
	bra	CODE_C38D58
CODE_C38D27:
	cmpi.w	#$FFE8, d0
	bhs	CODE_C38D58			; BCS
CODE_C38D2C:
	jsr	CODE_C10893			; X16, Z = found, d1 = slot
	bne	CODE_C38D58
	lea	(W).w, a0
	addq.b	#1, (W+$0BE8).w			; INC.w $0BE8
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x
	clr.b	$01(a0,d1.w)
	clr.b	$0B(a0,d1.w)
	move.b	#$53, d0
	move.b	d0, $0A(a0,d1.w)
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA.b $05
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)
	move.w	#$0100, d0
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	STWB	d0, $32(a0,d1.w), $33(a0,d1.w)
CODE_C38D58:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; Table lookup of DATA_80CD03 by angle. A16 in: angle (low byte used; bit7/bit6 flags).
; The BIT.w $0003 reads the word $0003/$0004, so N = bit 7 and V = bit 6 of the
; byte at $0004 = low byte of the A just stored there.
CODE_C39882:
	STW	d0, (W+$0004).w			; STA.w $0004
	andi.w	#$003F, d0
	STW	d0, (W+$0006).w
	btst	#6, (W+$0004).w			; BIT.w $0003 : V (bit 14 of word)
	bne	CODE_C39895			; BVS
	moveq	#0, d1
	move.b	(W+$0006).w, d1			; LDX.w $0006 (X8)
	bra	CODE_C3989D
CODE_C39895:
	move.w	#$003F, d0
	LDW	(W+$0006).w, d3
	sub.w	d3, d0				; SEC : SBC.w $0006
	moveq	#0, d1
	move.b	d0, d1				; TAX (X8)
CODE_C3989D:
	lea	(SNESROM+$00CD03), a1		; DATA_80CD03
	moveq	#0, d0
	move.b	(a1,d1.w), d0			; LDA.w DATA_80CD03,x : AND #$00FF
	STW	d0, (W+$0006).w
	btst	#7, (W+$0004).w			; BIT.w $0003 : N (bit 15 of word)
	bne	CODE_C398B2			; BMI
	neg.w	d0				; EOR #$FFFF : INC
CODE_C398B2:
	rts

; Find an object (id $0F, list from CODE_C10050) overlapping the box around D.
; Carry out: set = hit found, clear = none. Widths restored to X8 on exit (PLP).
CODE_C3B01D:
	move.w	#$000F, d0			; PHP : REP #$30 : LDA.w #$000F
	jsr	CODE_C10050			; d1 = list byte count (X)
	move.w	d1, d0				; TXA
	beq	CODE_C3B0A4
	subq.w	#2, d0				; DEC : DEC
	STW	d0, (W+$0004).w
CODE_C3B02F:
	LDW	(W+$0004).w, d1			; LDX.w $0004
	lea	(SRAM7F+$8000).l, a1
	LDWB	(a1,d1.w), 1(a1,d1.w), d0	; LDA.l $7F8000,x
	move.w	d0, d2				; TAY
	lea	(W).w, a0
	moveq	#0, d0
	move.b	2(a0,d2.w), d0			; LDA.w $0002,y : AND #$00FF
	beq	CODE_C3B09C			; CMP #$0000 : BEQ
	LDWB	$23(a0,d2.w), $24(a0,d2.w), d0	; LDA.w $0023,y
	move.w	d0, d1				; TAX
	moveq	#0, d0
	move.b	2(a0,d1.w), d0			; LDA.w $0002,x : AND #$00FF
	addq.w	#8, d0				; CLC : ADC #$0008
	STW	d0, (W+$0006).w
	add.w	d0, d0				; ASL
	STW	d0, (W+$0008).w
	moveq	#0, d0
	move.b	3(a0,d1.w), d0			; LDA.w $0003,x : AND #$00FF
	addi.w	#$0020, d0
	STW	d0, (W+$000A).w
	add.w	d0, d0				; ASL
	STW	d0, (W+$000C).w
	moveq	#0, d0
	move.b	2(a0,d1.w), d0			; LDA.w $0002,x : AND #$00FF
	LDWB	$05(a0,d2.w), $06(a0,d2.w), d3	; CLC : ADC.w $0005,y
	add.w	d3, d0
	LDWB	$05(a5), $06(a5), d3		; SEC : SBC.b $05
	sub.w	d3, d0
	LDW	(W+$0006).w, d3			; CLC : ADC.w $0006
	add.w	d3, d0
	bmi	CODE_C3B09C			; N of the ADC
	LDW	(W+$0008).w, d3
	cmp.w	d3, d0				; CMP.w $0008
	beq	CODE_C3B082
	bhs	CODE_C3B09C			; BCS (A > M)
CODE_C3B082:
	moveq	#0, d0
	move.b	3(a0,d1.w), d0			; LDA.w $0003,x : AND #$00FF
	LDW	$08(a0,d2.w), d3		; CLC : ADC.w $0008,y
	add.w	d3, d0
	LDW	$08(a5), d3			; SEC : SBC.b $08
	sub.w	d3, d0
	LDW	(W+$000A).w, d3			; CLC : ADC.w $000A
	add.w	d3, d0
	bmi	CODE_C3B09C
	LDW	(W+$000C).w, d3
	cmp.w	d3, d0				; CMP.w $000C
	beq	CODE_C3B0A7
	blo	CODE_C3B0A7			; BCC
CODE_C3B09C:
	LDW	(W+$0004).w, d3
	subq.w	#2, d3				; DEC.w $0004 twice
	STW	d3, (W+$0004).w
	tst.w	d3				; BPL after the second DEC
	bpl	CODE_C3B02F
CODE_C3B0A4:
	andi.w	#$00FF, d1			; PLP (back to X8)
	andi.w	#$00FF, d2
	andi	#$EE, ccr			; CLC
	rts
CODE_C3B0A7:
	andi.w	#$00FF, d1			; PLP
	andi.w	#$00FF, d2
	ori	#$11, ccr			; SEC
	rts

; Copy position from the object pointed to by $0C; when it is type 8 and $0B==0 set state.
CODE_C3BA3B:
	LDW	$0C(a5), d1			; REP #$30 : LDX.b $0C
	lea	(W).w, a0
	LDWB	$05(a0,d1.w), $06(a0,d1.w), d0	; LDA.w $0005,x
	STWB	d0, $05(a5), $06(a5)		; STA.b $05
	LDWB	$08(a0,d1.w), $09(a0,d1.w), d0
	STW	d0, $08(a5)
	move.b	2(a0,d1.w), d0			; SEP #$20 : LDA.w $0002,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	cmpi.b	#$08, d0
	bne	CODE_C3BA62
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDX.b $0B
	bne	CODE_C3BA5E
	move.b	#$04, d0
	jsr	CODE_C03C3C
CODE_C3BA5E:
	move.b	#$04, d0
	move.b	d0, $01(a5)
CODE_C3BA62:
	rts
