; ---------------------------------------------------------------------------
; unit146: bank C3 object/state handlers (CODE_C3C93C .. CODE_C3D7F5).
; Translated from build/work/unit146.txt. D = current object (a5) throughout,
; DB = $80. All A8/X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C3C93C ----------------------------------------------------------------
CODE_C3C93C:
	moveq	#$02, d2			; LDY #$02
	move.b	(W+$1E03).w, d0
	cmpi.b	#$06, d0
	bne.s	CODE_C3C947
	moveq	#$14, d2			; LDY #$14
CODE_C3C947:
	move.b	d2, $13(a5)			; STY $13
	addq.b	#1, $1A(a5)			; INC $1A
	move.b	$1A(a5), d0
	andi.b	#$20, d0
	bne.s	CODE_C3C955
	jsr	CODE_C03C98
CODE_C3C955:
	rts

; -- CODE_C3C956: $05/$08 from DATA_80D0BF[(A & $0F) * 2] ---------------------
CODE_C3C956:
	andi.b	#$0F, d0
	add.b	d0, d0				; ASL
	moveq	#0, d1				; TAX (X8)
	move.b	d0, d1
	lea	DATA_80D0BF, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $05(a5)
	move.b	1(a0,d1.w), d0
	move.b	d0, $08(a5)
	rts

; -- CODE_C3D0B5: dispatch on $01 through DATA_C3D0BA ----------------------------
CODE_C3D0B5:
	moveq	#0, d1				; LDX $01
	move.b	$01(a5), d1
CODE_C3D0B5_jmp:
	move.w	d1, d3				; JMP (DATA_C3D0BA,x)
	add.w	d3, d3
	lea	DATA_C3D0BA_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3D0BA_68k:
	dc.l	CODE_C3D0E0
	dc.l	CODE_C3D102
	dc.l	CODE_C3D118
	dc.l	CODE_C3D142
	dc.l	CODE_C3D1A3
	dc.l	CODE_C3D182
	dc.l	CODE_C3D1CD
	dc.l	CODE_C3D20A
	dc.l	CODE_C3D1F7
	dc.l	CODE_C3D218
	dc.l	CODE_C3D245
	dc.l	CODE_C3D2A5
	dc.l	CODE_C3D2C0
	dc.l	CODE_C3D2EC
	dc.l	CODE_C3D2F1
	dc.l	CODE_C3D355
	dc.l	CODE_C3D467
	dc.l	CODE_C3D49F
	dc.l	CODE_C3D4D0

; -- CODE_C3D0E0: init from tables indexed by $0B, then dispatch -----------------
CODE_C3D0E0:
	moveq	#0, d1				; LDX $0B
	move.b	$0B(a5), d1
	lea	DATA_80D18A, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $12(a5)
	lea	DATA_80D1BA, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $15(a5)
	lea	DATA_80D1D2, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $14(a5)
	lea	DATA_80D1EA, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $01(a5)
	lea	DATA_80D1A2, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
	moveq	#0, d1				; LDX $01
	move.b	$01(a5), d1
	bra	CODE_C3D0B5_jmp

; -- CODE_C3D102 --------------------------------------------------------------
CODE_C3D102:
	move.b	$02(a5), d0
	bne.s	CODE_C3D10C
	addq.b	#1, $02(a5)
	move.b	#$F0, d0
	move.b	d0, $03(a5)
CODE_C3D10C:
	subq.b	#1, $03(a5)
	bne.s	CODE_C3D113
	addq.b	#1, (W+$0BE8).w
CODE_C3D113:
	jsr	CODE_C03C9E
	rts

; -- CODE_C3D118 --------------------------------------------------------------
CODE_C3D118:
	move.b	$13(a5), d0
	bne.s	CODE_C3D135
	move.b	$11(a5), d0
	bpl.s	CODE_C3D135
	andi.b	#$7F, d0
	move.b	d0, $11(a5)
	move.b	#$66, d0
	jsr	CODE_C03205
	move.b	#$08, d0
	move.b	d0, (W+$00BE).w
	move.b	d0, (W+$00BF).w
	move.b	d0, (W+$00C0).w
CODE_C3D135:
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	bne.s	CODE_C3D141
	jsr	CODE_C03C98
CODE_C3D141:
	rts

; -- CODE_C3D142 --------------------------------------------------------------
CODE_C3D142:
	move.b	$02(a5), d0
	bne.s	CODE_C3D164
	addq.b	#1, $02(a5)
	jsr	CODE_C1023D			; (A16)
	andi.w	#$003F, d0
	addi.w	#$0060, d0			; CLC : ADC #$0060
	STWB	d0, $05(a5), $06(a5)
	jsr	CODE_C1023D
	andi.w	#$001F, d0
	addi.w	#$0070, d0
	STWB	d0, $1A(a5), $1B(a5)
CODE_C3D164:
	LDW	(W+$00B4).w, d0			; LDA $00B4 (16)
	LDWB	$1A(a5), $1B(a5), d3
	add.w	d3, d0				; CLC : ADC $1A
	STWB	d0, $08(a5), $09(a5)
	jsr	CODE_C03C17			; (A8)
	move.b	$17(a5), d0
	bpl.s	CODE_C3D17D
	jsr	CODE_C108EF
	rts

CODE_C3D17D:
	jsr	CODE_C03C9E
	rts

; -- CODE_C3D182 --------------------------------------------------------------
CODE_C3D182:
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	bpl.s	CODE_C3D17D
	move.b	(W+$00E4).w, d3			; LDA $00E4 : CMP #$10
	move.b	#$0E, d0			; LDA #$0E
	cmpi.b	#$10, d3
	blo.s	CODE_C3D195			; BCC
	move.b	#$1F, d0
CODE_C3D195:
	move.b	d0, (W+$00BE).w
	move.b	d0, (W+$00BF).w
	move.b	d0, (W+$00C0).w
	jsr	CODE_C108EF
	rts

; -- CODE_C3D1A3 --------------------------------------------------------------
CODE_C3D1A3:
	move.b	$03(a5), d0
	bne.s	CODE_C3D1C4
	move.b	(W+$00D1).w, d0
	andi.b	#$03, d0
	bne.s	CODE_C3D1BB
	move.b	$05(a5), d0
	addq.b	#1, d0
	move.b	d0, $05(a5)
	cmpi.b	#$5F, d0
	blo.s	CODE_C3D1BB
	move.b	#$78, d0
	move.b	d0, $03(a5)
CODE_C3D1BB:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

CODE_C3D1C4:
	subq.b	#1, $03(a5)
	bne.s	CODE_C3D1BB
	addq.b	#1, (W+$0BE8).w
	bra.s	CODE_C3D1BB

; -- CODE_C3D1CD --------------------------------------------------------------
CODE_C3D1CD:
	move.b	(W+$00AD).w, d0
	cmpi.b	#$0F, d0
	bne	CODE_C3D213
	move.b	$02(a5), d0
	bne.s	CODE_C3D1E8
	move.b	$17(a5), d0
	bpl	CODE_C3D20F
	addq.b	#1, $02(a5)
	move.b	#$78, d0
	move.b	d0, $03(a5)
	move.b	#$11, d0
	jsr	CODE_C03205
CODE_C3D1E8:
	move.b	$03(a5), d0
	beq	CODE_C3D20F
	subq.b	#1, $03(a5)
	bne	CODE_C3D20F
	move.b	#$01, d0			; LDA #$01 : TSB $0BE9
	or.b	d0, (W+$0BE9).w
	bra	CODE_C3D20F

; -- CODE_C3D1F7 --------------------------------------------------------------
CODE_C3D1F7:
	move.b	$17(a5), d0
	beq.s	CODE_C3D20A
	bmi.s	CODE_C3D205
	move.b	#$79, d0
	jsr	CODE_C03205
	bra.s	CODE_C3D20A

CODE_C3D205:
	move.b	#$01, d0			; LDA #$01 : TSB $0BE8
	or.b	d0, (W+$0BE8).w
CODE_C3D20A:
	move.b	(W+$0BE9).w, d0
	beq.s	CODE_C3D217
CODE_C3D20F:
	jsr	CODE_C03C17
CODE_C3D213:
	jsr	CODE_C03C9E
CODE_C3D217:
	rts

; -- CODE_C3D608 --------------------------------------------------------------
CODE_C3D608:
	LDWB	$05(a5), $06(a5), d0		; REP : LDA $05 (16)
	subi.w	#$0080, d0			; SEC : SBC #$0080
	move.b	(W+$1DC6).w, d3			; CMP $1DC5 (16, odd)
	lsl.w	#8, d3
	move.b	(W+$1DC5).w, d3
	cmp.w	d3, d0
	bhs.s	CODE_C3D625			; SEP : BCS
	move.b	$0B(a5), d0
	andi.b	#$0F, d0
	cmp.b	(W+$0B7D).w, d0
	beq.s	CODE_C3D637
	move.b	d0, (W+$0B7D).w
	bra.s	CODE_C3D633

CODE_C3D625:
	move.b	$0B(a5), d0
	lsr.b	#4, d0
	cmp.b	(W+$0B7D).w, d0
	beq.s	CODE_C3D637
	move.b	d0, (W+$0B7D).w
CODE_C3D633:
	jsr	CODE_C01739
CODE_C3D637:
	jsr	CODE_C100F0
	bcc.s	CODE_C3D641			; carry return (same sense)
	jsr	CODE_C108DE
CODE_C3D641:
	rts

; -- CODE_C3D67C --------------------------------------------------------------
CODE_C3D67C:
	LDWB	$05(a5), $06(a5), d0		; REP : LDA $05 (16)
	move.b	(W+$0C06).w, d3			; CMP $0C05 (16, odd)
	lsl.w	#8, d3
	move.b	(W+$0C05).w, d3
	cmp.w	d3, d0
	bhs.s	CODE_C3D692			; SEP : BCS
	move.b	$0B(a5), d0
	andi.b	#$0F, d0
	cmp.b	(W+$0B7E).w, d0
	beq.s	CODE_C3D6A4
	bra.s	CODE_C3D69D

CODE_C3D692:
	move.b	$0B(a5), d0
	lsr.b	#4, d0
	cmp.b	(W+$0B7E).w, d0
	beq.s	CODE_C3D6A4
CODE_C3D69D:
	move.b	d0, (W+$0B7E).w
	jsr	CODE_C3FF6B
CODE_C3D6A4:
	jsr	CODE_C100F0
	bcc.s	CODE_C3D6AE
	jsr	CODE_C108DE
CODE_C3D6AE:
	rts

; -- CODE_C3D7B6: dispatch on $01 through DATA_C3D7BB ----------------------------
CODE_C3D7B6:
	moveq	#0, d1				; LDX $01
	move.b	$01(a5), d1
	move.w	d1, d3				; JMP (DATA_C3D7BB,x)
	add.w	d3, d3
	lea	DATA_C3D7BB_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3D7BB_68k:
	dc.l	CODE_C3D7C1
	dc.l	CODE_C3D7F5
	dc.l	CODE_C3D861

; -- CODE_C3D7C1 --------------------------------------------------------------
CODE_C3D7C1:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	(W+$0B74).w, d0			; REP : LDA $0B73 (16, odd)
	lsl.w	#8, d0
	move.b	(W+$0B73).w, d0
	andi.w	#$00FF, d0
	add.w	d0, d0				; ASL
	moveq	#0, d1				; TAX (X8: low byte)
	move.b	d0, d1
	LDWB	$0B(a5), $0C(a5), d0		; LDA $0B (16)
	andi.w	#$007F, d0
	lsl.w	#3, d0				; ASL x3 (last carry out is 0)
	lea	DATA_80D233, a0
	move.b	1(a0,d1.w), d3			; ADC DATA_80D233,x (16)
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	add.w	d3, d0
	STWB	d0, $0E(a5), $0F(a5)
	moveq	#0, d1				; LDX $0B (X8)
	move.b	$0B(a5), d1
	bpl.s	CODE_C3D7E7
	LDWB	$05(a5), $06(a5), d0		; LDA $05 : CMP $0C05 (not run)
	move.b	(W+$0C06).w, d3
	lsl.w	#8, d3
	move.b	(W+$0C05).w, d3
	cmp.w	d3, d0
	bra.s	CODE_C3D7EC

CODE_C3D7E7:
	move.b	(W+$0C06).w, d0			; LDA $0C05 : CMP $05 (16)
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	LDWB	$05(a5), $06(a5), d3
	cmp.w	d3, d0
CODE_C3D7EC:
	blo.s	CODE_C3D7F4			; SEP : BCC
	jsr	CODE_C108DE
CODE_C3D7F4:
	rts

; -- CODE_C3D7F5 --------------------------------------------------------------
CODE_C3D7F5:
	move.b	(W+$0C30).w, d0
	beq.s	CODE_C3D7F5_go
	jmp	CODE_C3D860
CODE_C3D7F5_go:
	moveq	#0, d1				; REP : LDX $0B (X8)
	move.b	$0B(a5), d1
	bpl.s	CODE_C3D807
	LDWB	$05(a5), $06(a5), d0		; LDA $05 : CMP $0C05 (not run)
	move.b	(W+$0C06).w, d3
	lsl.w	#8, d3
	move.b	(W+$0C05).w, d3
	cmp.w	d3, d0
	bra.s	CODE_C3D80C

CODE_C3D807:
	move.b	(W+$0C06).w, d0			; LDA $0C05 : CMP $05 (16)
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	LDWB	$05(a5), $06(a5), d3
	cmp.w	d3, d0
CODE_C3D80C:
	bhs.s	CODE_C3D80C_go			; BCC CODE_C3D854
	jmp	CODE_C3D854
CODE_C3D80C_go:
	moveq	#$04, d1			; LDX #$04
	move.b	d1, $01(a5)			; STX $01
	move.w	#$0010, d0
	moveq	#0, d1				; LDX $0B
	move.b	$0B(a5), d1
	bpl.s	CODE_C3D81C
	move.w	#$FEF0, d0			; (not run)
CODE_C3D81C:
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; CLC : ADC $05
	STW	d0, (W+$1DFA).w
	STW	d0, (W+$1DFC).w
	move.w	#$0008, d0
	STW	d0, (W+$1E02).w
	jsr	CODE_C30EC4			; (A8)
	addq.b	#1, (W+$0BBF).w
	addq.b	#1, (W+$0BC0).w
	addq.b	#1, (W+$0BC1).w
	addq.b	#1, (W+$0BC2).w
	addq.b	#1, (W+$0BC3).w
	addq.b	#1, (W+$0BC6).w
	jsr	CODE_C109CF
	jsr	CODE_C10A0A
	jsr	CODE_C109AE
	jsr	CODE_C03224
	rts
