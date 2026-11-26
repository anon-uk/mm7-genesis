; ---------------------------------------------------------------------------
; unit742: Bank $C3 object routines (CODE_C37E96..CODE_C37FEA, CODE_C380E7..CODE_C3820F).
; DB = $80, D = object slot (a5), A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C37E96:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C37EA4_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	andi.w	#$00FF, d1			; ensure X8 invariant after X16 sub-handlers
	andi.w	#$00FF, d2
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

DATA_C37EA4_68k:
	dc.l	CODE_C37EB0
	dc.l	CODE_C37F26
	dc.l	CODE_C37F33
	dc.l	CODE_C37F8F
	dc.l	CODE_C37EBF
	dc.l	CODE_C37FC9

CODE_C37EB0:
	move.b	$08(a5), $2A(a5)
	move.b	$09(a5), $2B(a5)
	moveq	#0, d1
	move.b	$0B(a5), d1
	lea	(DATA_80C8CB).l, a0
	move.b	(a0,d1.w), $03(a5)
CODE_C37EBF:
	move.b	(WRAM7E+$7D2F).l, $15(a5)	; $7EFD2F
	move.b	(WRAM7E+$7E2F).l, d0		; $7EFE2F
	ori.b	#$10, d0
	move.b	d0, $14(a5)
	move.b	#$06, $0F(a5)
	move.b	#$02, $01(a5)
	move.b	#$29, $29(a5)
	move.b	#$08, $1C(a5)
	move.b	#$21, $12(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	clr.b	$26(a5)
	; REP #$20
	move.b	#$C2, $23(a5)			; #DATA_80C8C2
	move.b	#$C8, $24(a5)
	clr.b	$27(a5)
	clr.b	$28(a5)
	move.b	#$66, $1A(a5)
	clr.b	$1B(a5)
	clr.b	$18(a5)
	clr.b	$19(a5)
	clr.b	$1D(a5)
	clr.b	$1E(a5)
	jsr	CODE_C1083B			; returns A8 X16, Z=1 if slot found
	bne.s	CODE_C37F25
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)
	clr.b	1(a0,d1.w)
	clr.b	$0B(a0,d1.w)
	move.b	#$09, $0A(a0,d1.w)
	; REP #$20 (X16)
	move.w	d1, d3
	move.b	d3, $27(a5)
	ror.w	#8, d3
	move.b	d3, $28(a5)
	move.b	$05(a5), 5(a0,d1.w)
	move.b	$06(a5), 6(a0,d1.w)
	move.b	$09(a5), d0
	lsl.w	#8, d0
	move.b	$08(a5), d0
	subi.w	#$0010, d0
	move.b	d0, 8(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 9(a0,d1.w)
	move.w	a5, d0
	subi.w	#$8000, d0			; TDC
	move.b	d0, $18(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $19(a0,d1.w)
CODE_C37F25:
	rts

CODE_C37F26:
	subq.b	#1, $03(a5)
	bne.s	CODE_C37F32
	move.b	#$04, $01(a5)
	move.b	#$01, $03(a5)
CODE_C37F32:
	rts

CODE_C37F33:
	clr.b	$2E(a5)
	jsr	CODE_C10270
	tst.b	$0E(a5)
	beq.s	CODE_C37F6B
	jsr	CODE_C10A7E
	bcc.s	CODE_C37F6B
	addq.b	#1, $2E(a5)
	move.b	$2E(a5), d0
	cmp.b	$2F(a5), d0
	beq.s	CODE_C37F6B
	move.b	#$0F, d0
	jsr	CODE_C031DA
	move.b	$08(a5), $2C(a5)
	move.b	$09(a5), $2D(a5)
	move.b	#$0A, $01(a5)
	move.b	#$40, $1C(a5)
	move.b	#$80, $1A(a5)
	move.b	#$FD, $1B(a5)
	bra.s	CODE_C37F8A

CODE_C37F6B:
	subq.b	#1, $29(a5)
	bne.s	CODE_C37F8A
	move.b	#$06, $01(a5)
	ori.b	#$30, $14(a5)
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	move.b	#$08, $1C(a5)
	; REP #$10
	moveq	#0, d1
	move.b	$28(a5), d1
	lsl.w	#8, d1
	move.b	$27(a5), d1
	tst.w	d1
	beq.s	CODE_C37F8A
	lea	(W).w, a0
	move.b	#$04, 1(a0,d1.w)
CODE_C37F8A:
	move.b	$2E(a5), $2F(a5)
	rts

CODE_C37F8F:
	clr.b	$18(a5)
	clr.b	$19(a5)
	jsr	CODE_C102A9
	tst.b	$0E(a5)
	beq.s	CODE_C37F9F
	jsr	CODE_C10A7E
CODE_C37F9F:
	; REP #$30
	move.b	$09(a5), d0
	lsl.w	#8, d0
	move.b	$08(a5), d0
	cmpi.w	#$0800, d0
	blo.s	CODE_C37FC8
	move.b	$2A(a5), $08(a5)
	move.b	$2B(a5), $09(a5)
	move.b	#$08, $01(a5)
	clr.b	$02(a5)
	andi.b	#$CF, $14(a5)
	moveq	#0, d1
	move.b	$28(a5), d1
	lsl.w	#8, d1
	move.b	$27(a5), d1
	tst.w	d1
	beq.s	CODE_C37FC8
	clr.b	$27(a5)
	clr.b	$28(a5)
	lea	(W).w, a0
	clr.b	8(a0,d1.w)
	move.b	#$80, 9(a0,d1.w)
	move.b	#$02, 1(a0,d1.w)
	clr.b	2(a0,d1.w)
CODE_C37FC8:
	rts

CODE_C37FC9:
	jsr	CODE_C102BD
	jsr	CODE_C10A7E
	; REP #$30
	move.b	$2D(a5), d0
	lsl.w	#8, d0
	move.b	$2C(a5), d0
	move.b	$09(a5), d3
	lsl.w	#8, d3
	move.b	$08(a5), d3
	cmp.w	d3, d0
	blo.s	CODE_C37FEA
	move.b	d0, $08(a5)
	ror.w	#8, d0
	move.b	d0, $09(a5)
	move.b	#$66, $1A(a5)
	clr.b	$1B(a5)
	; SEP #$20
	move.b	#$04, $01(a5)
	move.b	#$08, $1C(a5)
CODE_C37FEA:
	rts

; ---------------------------------------------------------------------------
; CODE_C380E7..CODE_C3820F
; ---------------------------------------------------------------------------

CODE_C380E7:
	jsr	CODE_C10A7E
	rts

CODE_C380EC:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C38136_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10A4A
	bcc.w	CODE_C38135
	move.b	$01(a5), d0
	cmpi.b	#$02, d0
	bne.w	CODE_C38135
	subq.b	#1, $02(a5)
	bne.w	CODE_C38135
	addq.b	#2, $01(a5)			; INC $01 : INC $01
	; REP #$31 (A16, X16, CLC!)
	move.b	#$04, $18(a5)
	clr.b	$19(a5)
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	subi.w	#$0020, d0			; SBC #$001F with C=0 from REP #$31
	STW	d0, (W+$0000).w
	move.b	$09(a5), d0
	lsl.w	#8, d0
	move.b	$08(a5), d0
	STW	d0, (W+$0002).w
CODE_C38119:
	move.w	#$000B, d2
	STW	d2, (W+$0004).w
	jsr	CODE_C02CB5
	LDW	(W+$0000).w, d0
	addi.w	#$0010, d0
	STW	d0, (W+$0000).w
	move.b	$19(a5), d0			; DEC $18 (16-bit LE)
	lsl.w	#8, d0
	move.b	$18(a5), d0
	subq.w	#1, d0
	move.b	d0, $18(a5)
	ror.w	#8, d0
	move.b	d0, $19(a5)
	ror.w	#8, d0
	tst.w	d0
	bne.s	CODE_C38119
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	jsr	CODE_C03C9E
CODE_C38135:
	rts

DATA_C38136_68k:
	dc.l	CODE_C3813C
	dc.l	CODE_C38174
	dc.l	CODE_C38175

CODE_C3813C:
	move.b	#$02, $01(a5)
	clr.b	$26(a5)
	move.b	(WRAM7E+$7D4E).l, $15(a5)	; $7EFD4E
	move.b	(WRAM7E+$7E4E).l, d0		; $7EFE4E
	ori.b	#$30, d0
	move.b	d0, $14(a5)
	move.b	#$08, $0F(a5)
	move.b	#$48, $12(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$D8, $23(a5)			; #DATA_80C8D8
	move.b	#$C8, $24(a5)
	andi.b	#$F0, $05(a5)
	andi.b	#$F0, $08(a5)
	ori.b	#$07, $08(a5)
	move.b	#$1E, $02(a5)
CODE_C38174:
	rts

CODE_C38175:
	jsr	CODE_C03C17
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.w	CODE_C381D1
	btst	#7, $17(a5)
	beq.w	CODE_C381D1
	; REP #$30
	move.w	#$FFE8, d0
	STW	d0, (W+$0000).w
CODE_C3818A:
	jsr	CODE_C1083B			; returns A8 X16
	bne.s	CODE_C381C4
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)
	jsr	CODE_C1023D
	andi.b	#$03, d0
	addi.b	#$0B, d0
	lea	(W).w, a0
	move.b	d0, $1C(a0,d1.w)
	; REP #$30
	move.b	#$06, $0A(a0,d1.w)		; LDA #$1306 : STA $000A,x
	move.b	#$13, $0B(a0,d1.w)
	move.b	$08(a5), 8(a0,d1.w)
	move.b	$09(a5), 9(a0,d1.w)
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	LDW	(W+$0000).w, d3
	add.w	d3, d0
	move.b	d0, 5(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 6(a0,d1.w)
	LDW	(W+$0000).w, d0
	addi.w	#$0008, d0
	STW	d0, (W+$0000).w
	cmpi.w	#$0020, d0
	bne.s	CODE_C3818A
CODE_C381C4:
	; SEP #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move.b	#$38, d0
	jsr	CODE_C031DA
	jsr	CODE_C108EF
	rts

CODE_C381D1:
	move.b	(W+$00D2).w, d0
	andi.b	#$03, d0
	bne.s	CODE_C3820F
	jsr	CODE_C1083B			; returns A8 X16
	bne.s	CODE_C3820F
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)
	move.b	#$06, $0A(a0,d1.w)
	move.b	#$0B, $1C(a0,d1.w)
	jsr	CODE_C1023D
	andi.b	#$01, d0
	addi.b	#$14, d0
	lea	(W).w, a0
	move.b	d0, $0B(a0,d1.w)
	; REP #$20
	move.b	$08(a5), 8(a0,d1.w)
	move.b	$09(a5), 9(a0,d1.w)
	jsr	CODE_C1023D
	andi.w	#$003F, d0
	subi.w	#$0020, d0
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	add.w	d3, d0
	lea	(W).w, a0
	move.b	d0, 5(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 6(a0,d1.w)
CODE_C3820F:
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	jsr	CODE_C03C9E
	rts
