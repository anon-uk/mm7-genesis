; ---------------------------------------------------------------------------
; unit125: bank C1 player helpers (CODE_C1298F .. CODE_C12C59).
; Translated from build/work/unit125.txt. All code runs with D = $0C00
; (the player object), so direct-page operands are $xx(a5); absolute
; $0Bxx/$0Cxx operands (DB=$80) are (W+$xxxx).w.
; Return conventions: Z = SNES Z (C129BD, C12A59), C = X = SNES carry
; (C12B98, C12BD5).
; ---------------------------------------------------------------------------

; -- CODE_C1298F ---------------------------------------------------------------
CODE_C1298F:
	move.b	#$02, d0
	move.b	d0, $70(a5)
	move.b	#$F8, d0
	move.b	d0, $27(a5)
	bsr	CODE_C129BD
	bne	CODE_C129BC
	moveq	#$00, d1			; LDX #$00 (X8)
	moveq	#$05, d2			; LDY #$05
	jsr	CODE_C30D9E
CODE_C129A4:
	move.b	#$42, d0
	jsr	CODE_C03205
	move.b	$41(a5), d0			; LDA $41 : BIT #$80 : BEQ
	btst	#7, d0
	beq.s	CODE_C129B3
	jmp	CODE_C132B7

CODE_C129B3:
	move.b	$5A(a5), d0			; LDA $5A : BIT #$02 : BNE
	btst	#1, d0
	bne.s	CODE_C129BC
	jmp	CODE_C132C0

CODE_C129BC:
	rts

; -- CODE_C129BD: probe three tiles; Z set if one is $33 (or $39 path) --------
CODE_C129BD:
	move.b	#$FC, d0
	move.b	d0, $28(a5)
	jsr	CODE_C106D4
	cmp.b	#$39, d0
	beq	CODE_C129EC
	cmp.b	#$33, d0
	beq	CODE_C129EB
	move.b	#$F1, d0
	move.b	d0, $28(a5)
	jsr	CODE_C106D4
	cmp.b	#$39, d0
	beq	CODE_C129EC
	cmp.b	#$33, d0
	beq	CODE_C129EB
	move.b	#$0F, d0
	move.b	d0, $28(a5)
	jsr	CODE_C106D4
	cmp.b	#$39, d0
	beq	CODE_C129EC
	cmp.b	#$33, d0			; Z of this compare is the return value
CODE_C129EB:
	rts

CODE_C129EC:
	jsr	CODE_C128EC
	move.b	#$00, d0			; LDA #$00 -> Z = 1
	rts

; -- CODE_C12A59 ---------------------------------------------------------------
CODE_C12A59:
	move.b	(W+$0BC7).w, d2			; LDY $0BC7 (X8)
	lea	DATA_80A019, a0
	move.b	(a0,d2.w), d0
	add.b	$76(a5), d0			; CLC : ADC $76
	move.b	d0, d2				; TAY (X8)
	lea	DATA_80A028, a0
	move.b	(a0,d2.w), d0
	bpl.s	CODE_C12A71
	jsr	CODE_C13001
	bcs.s	CODE_C12A59_one			; LDA #$01 : BCS (move would clear C)
	move.b	#$00, d0
	rts
CODE_C12A59_one:
	move.b	#$01, d0
CODE_C12A71:
	rts

; -- CODE_C12ACD: $4C (16) = facing ? $0180 : $FE80 ----------------------------
CODE_C12ACD:
	move.w	#$FE80, d1			; REP #$10 : LDX #$FE80
	btst	#6, $14(a5)			; BIT $14 : BVC
	beq.s	CODE_C12AD9
	move.w	#$0180, d1
CODE_C12AD9:
	move.b	d1, $4C(a5)			; STX $4C (16)
	move.w	d1, d3
	lsr.w	#8, d3
	move.b	d3, $4D(a5)
	andi.w	#$00FF, d1			; SEP #$10
	rts

; -- CODE_C12ADE ---------------------------------------------------------------
CODE_C12ADE:
	move.b	$4B(a5), d0
	lsr.b	#1, d0
	bcc	CODE_C12B08
	btst	#6, $4F(a5)			; BIT $4F : BVS
	bne	CODE_C12B03
	move.b	$4D(a5), d0			; REP #$21 : LDA $4C (16)
	lsl.w	#8, d0
	move.b	$4C(a5), d0
	tst.w	d0
	beq	CODE_C12B01
	bmi	CODE_C12AF8
	sub.w	#$000D, d0			; SBC #$000C with carry clear
	bpl	CODE_C12B4F
	bra	CODE_C12AFF

CODE_C12AF8:
	move.b	$4D(a5), d0			; LDA $4C (16)
	lsl.w	#8, d0
	move.b	$4C(a5), d0
	add.w	#$000D, d0			; ADC #$000D (carry clear from REP #$21)
	bmi	CODE_C12B4F
CODE_C12AFF:
	clr.b	$4C(a5)				; STZ $4C (16)
	clr.b	$4D(a5)
CODE_C12B01:
CODE_C12B03:
	clr.b	$18(a5)
	clr.b	$19(a5)
	rts

CODE_C12B08:
	clr.b	$4C(a5)				; STZ $4C (16)
	clr.b	$4D(a5)
	clr.b	$18(a5)				; STZ $18 (16)
	clr.b	$19(a5)
	rts

; -- CODE_C12B11 ---------------------------------------------------------------
CODE_C12B11:
	move.b	$4B(a5), d0
	lsr.b	#1, d0
	bcc	CODE_C12B55
	btst	#6, $4F(a5)			; BIT $4F : BVS
	bne	CODE_C12B55
	move.b	$5A(a5), d0			; LDA $5A : BIT #$0C : BEQ
	move.b	d0, d3
	andi.b	#$0C, d3
	beq.s	CODE_C12B24
	clr.b	$4C(a5)
	clr.b	$4D(a5)
CODE_C12B24:
	move.b	$4B(a5), d0			; LDA $4B : BIT #$02 : BNE
	btst	#1, d0
	bne.s	CODE_C12B2D
	bsr	CODE_C12ACD
CODE_C12B2D:
	btst	#6, $14(a5)			; REP #$20 : BIT $13 (16) : BVC (bit 14)
	beq.s	CODE_C12B41
	move.b	$4D(a5), d0			; LDA $4C (16)
	lsl.w	#8, d0
	move.b	$4C(a5), d0
	add.w	#$000D, d0
	bmi	CODE_C12B4F
	move.b	$19(a5), d3			; CMP $18 (16) : BCC
	lsl.w	#8, d3
	move.b	$18(a5), d3
	cmp.w	d3, d0
	blo	CODE_C12B4F
	bra	CODE_C12B4D

CODE_C12B41:
	move.b	$4D(a5), d0			; LDA $4C (16)
	lsl.w	#8, d0
	move.b	$4C(a5), d0
	sub.w	#$000D, d0
	bpl	CODE_C12B4F
	move.b	$19(a5), d3			; CMP $18 (16) : BCS
	lsl.w	#8, d3
	move.b	$18(a5), d3
	cmp.w	d3, d0
	bhs	CODE_C12B4F
CODE_C12B4D:
	move.b	$19(a5), d0			; LDA $18 (16)
	lsl.w	#8, d0
	move.b	$18(a5), d0
CODE_C12B4F:
	move.b	d0, $4C(a5)			; STA $4C (16)
	move.b	d0, $18(a5)			; STA $18 (16)
	ror.w	#8, d0
	move.b	d0, $4D(a5)
	move.b	d0, $19(a5)
	ror.w	#8, d0
CODE_C12B55:
	rts

; -- CODE_C12B56: shift ladder/ground probe result into $4B -------------------
CODE_C12B56:
	move.b	$29(a5), d0
	bne	CODE_C12B94
	move.b	#$13, d0
	move.b	d0, $28(a5)
	clr.b	$27(a5)
	jsr	CODE_C106D4
	cmp.b	#$35, d0
	beq	CODE_C12B90
	cmp.b	#$38, d0
	beq	CODE_C12B90
	cmp.b	#$30, d0
	bhs	CODE_C12B94			; BCS
	move.b	#$07, d0
	move.b	d0, $27(a5)
	jsr	CODE_C106D4
	cmp.b	#$35, d0
	beq	CODE_C12B90
	cmp.b	#$38, d0
	beq	CODE_C12B90
	move.b	#$F9, d0
	move.b	d0, $27(a5)
	jsr	CODE_C106D4
	cmp.b	#$35, d0
	beq	CODE_C12B90
	cmp.b	#$38, d0
	bne	CODE_C12B94
CODE_C12B90:
	move.b	$4B(a5), d3			; SEC : ROL $4B
	ori	#$10, ccr			; X = 1 (bit shifted in)
	roxl.b	#1, d3				; C = X = bit 7 out
	move	sr, d4
	move.b	d3, $4B(a5)
	move	d4, ccr
	rts

CODE_C12B94:
	move.b	$4B(a5), d3			; CLC : ROL $4B
	lsl.b	#1, d3				; shift in 0; C = X = bit 7 out
	move	sr, d4
	move.b	d3, $4B(a5)
	move	d4, ccr
	rts

; -- CODE_C12B98: wall probe ahead; carry set (and $5A |= $70) on a hit -------
CODE_C12B98:
	move.b	#$08, d0
	moveq	#$08, d1			; LDX #$08 (X8)
	btst	#6, $14(a5)			; BIT $14 : BVS
	bne.s	CODE_C12BA5
	neg.b	d0				; EOR #$FF : INC
	moveq	#$04, d1
CODE_C12BA5:
	move.b	d1, $70(a5)
	move.b	d0, $27(a5)
	move.b	#$0F, d0
	move.b	d0, $28(a5)
	jsr	CODE_C106D4
	cmp.b	#$30, d0
	bhs	CODE_C12BCE
	move.b	#$E9, d0
	move.b	d0, $28(a5)
	jsr	CODE_C106D4
	cmp.b	#$30, d0
	bhs	CODE_C12BCE
	move.b	#$FC, d0
	move.b	d0, $28(a5)
	jsr	CODE_C106D4
	cmp.b	#$30, d0
	bhs	CODE_C12BCE
	andi	#$EE, ccr			; SNES carry = 0 here (CMP fell through)
	rts

CODE_C12BCE:
	move.b	$70(a5), d0
	or.b	$5A(a5), d0
	move.b	d0, $5A(a5)
	ori	#$11, ccr			; SNES carry still 1 from the CMP
	rts

; -- CODE_C12BD5: wall probe ahead; carry set on a hit -------------------------
CODE_C12BD5:
	move.b	#$08, d0
	btst	#6, $14(a5)			; BIT $14 : BVS
	bne.s	CODE_C12BDE
	neg.b	d0				; EOR #$FF : INC
CODE_C12BDE:
	move.b	d0, $27(a5)
	move.b	#$0F, d0
	move.b	d0, $28(a5)
	jsr	CODE_C106D4
	cmp.b	#$30, d0
	bhs.s	CODE_C12BD5_sec
	move.b	#$FD, d0
	move.b	d0, $28(a5)
	jsr	CODE_C106D4
	cmp.b	#$30, d0
	bhs.s	CODE_C12BD5_sec
	andi	#$EE, ccr			; SNES carry = 0
	rts
CODE_C12BD5_sec:
	ori	#$11, ccr			; SNES carry = 1
	rts

; CODE_C12BF6 is the shared RTS (C12BD5's exits above return the carry
; explicitly; C12BF7 only branches here to return).
CODE_C12BF6:
	rts

; -- CODE_C12BF7: weapon switch (L/R) handling ---------------------------------
CODE_C12BF7:
	move.b	(W+$0BFB).w, d0
	bne	CODE_C12BF6
	move.b	(W+$0BC6).w, d0
	bne	CODE_C12BF6
	move.b	(W+$0BFA).w, d0
	bne	CODE_C12BF6
	move.b	(W+$0BC8).w, d0
	or.b	(W+$0BC9).w, d0
	bne	CODE_C12BF6
	move.b	$40(a5), d0			; LDA $40 : BIT #$30 : BEQ
	move.b	d0, d3
	andi.b	#$30, d3
	beq	CODE_C12BF6
	move.b	(W+$0BC7).w, d0
	cmp.b	#$0A, d0
	beq.s	CODE_C12C2B
	cmp.b	#$0E, d0
	beq.s	CODE_C12C2B
	cmp.b	#$0B, d0
	beq.s	CODE_C12C2B
	cmp.b	#$0C, d0
	beq.s	CODE_C12C2B
	cmp.b	#$0D, d0
	bne.s	CODE_C12C32
CODE_C12C2B:
	move.b	(W+$0C80).w, d0
	beq.s	CODE_C12C41
	bra	CODE_C12BF7_rts			; BRA CODE_C12C9A (an RTS)

CODE_C12C32:
	move.b	$40(a5), d0
	andi.b	#$30, d0
	cmp.b	#$30, d0
	bne.s	CODE_C12C4C
	move.b	(W+$0BC7).w, d0
	cmp.b	#$00, d0
	beq	CODE_C12BF7_rts			; BEQ CODE_C12C9A (an RTS)
CODE_C12C41:
	jsr	CODE_C12D16
	clr.b	(W+$0BC7).w
	jsr	CODE_C12C9B
	rts

CODE_C12C4C:
	move.b	$44(a5), d0			; LDA $44 : BIT #$30 : BEQ
	move.b	d0, d3
	andi.b	#$30, d3
	beq	CODE_C12BF7_rts			; BEQ CODE_C12C9A (an RTS)
	btst	#4, d0				; BIT #$10 : BNE
	beq.s	CODE_C12C4C_y
	jmp	CODE_C12C77
CODE_C12C4C_y:
	move.b	(W+$0BC7).w, d2			; LDY $0BC7 (X8)
CODE_C12C59:
	move.b	(W+$0BC7).w, d0
	subq.b	#1, d0				; DEC : BPL
	bpl.s	CODE_C12C61
	move.b	#$08, d0
CODE_C12C61:
	move.b	d0, (W+$0BC7).w
	add.b	d0, d0				; ASL
	move.b	d0, d1				; TAX (X8)
	lea	(W+$0B83).w, a0
	move.b	(a0,d1.w), d0
	bpl.s	CODE_C12C59
	cmp.b	(W+$0BC7).w, d2			; CPY $0BC7 : BEQ
	beq.s	CODE_C12BF7_rts
	jsr	CODE_C12C9B
	jmp	CODE_C12D16

CODE_C12BF7_rts:					; same as CODE_C12C9A (RTS, unit126)
	rts
