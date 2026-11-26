; ---------------------------------------------------------------------------
; unit122: bank C1 player (D = $0C00) helpers, CODE_C12226 .. CODE_C12463.
; Translated from build/work/unit122.txt. Direct page = a5 (D = $0C00).
; Objects returned by CODE_C1083B are indexed with a0 = W and d1.w (X16).
; ---------------------------------------------------------------------------

CODE_C12226:
	move.b	$6C(a5), d0			; SEC : ROL $6C
	ori	#$10, ccr			; X = 1
	roxl.b	#1, d0
	move.b	d0, $6C(a5)			; LDA $6C
	cmpi.b	#$01, d0
	bne	CODE_C12235
	move.b	#$03, d0
	jsr	CODE_C03205			; JSL
CODE_C12235:
	clr.b	$76(a5)
	clr.b	$5F(a5)
	jmp	CODE_C12166

CODE_C1223C:
	move.b	$69(a5), d0
	cmpi.b	#$01, d0
	bne	CODE_C12246
	move.b	#$10, d0
	move.b	d0, $6B(a5)
CODE_C12246:
	move.b	$6B(a5), d0
	beq	CODE_C122AE
	subq.b	#1, $6B(a5)			; DEC $6B
	lsr.b	#1, d0				; LSR : BCS
	bcs	CODE_C122AE
	move.b	$2E(a5), d0
	beq	CODE_C122AE
	jsr	CODE_C1023D			; JSL (random)
	andi.b	#$01, d0
	addq.b	#2, d0				; INC : INC
	add.b	d0, d0				; ASL
	move.b	d0, (W+$0000).w
	jsr	CODE_C1023D
	andi.b	#$0F, d0
	move.b	d0, (W+$0001).w
	jsr	CODE_C1023D
	andi.b	#$0F, d0
	move.b	d0, (W+$0002).w
	jsr	CODE_C1083B			; Z = found, X16 = object
	bne	CODE_C122AC
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	#$29, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$02, d0
	move.b	d0, $0B(a0,d1.w)
	move.b	(W+$0000).w, d0
	move.b	d0, $0F(a0,d1.w)
	move.b	(W+$0001).w, d0			; REP #$20 : LDA $0001 : AND #$00FF
	andi.w	#$00FF, d0
	subq.w	#8, d0				; SEC : SBC #$0008
	move.b	$06(a5), d3			; CLC : ADC $05 (16, odd)
	lsl.w	#8, d3
	move.b	$05(a5), d3
	add.w	d3, d0
	move.b	d0, $05(a0,d1.w)		; STA $0005,x (16)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	move.b	(W+$0002).w, d0			; LDA $0002 : AND #$00FF
	andi.w	#$00FF, d0
	subq.w	#2, d0				; SEC : SBC #$0002
	move.b	$09(a5), d3			; CLC : ADC $08 (16)
	lsl.w	#8, d3
	move.b	$08(a5), d3
	add.w	d3, d0
	move.b	d0, $08(a0,d1.w)		; STA $0008,x (16)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
CODE_C122AC:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
CODE_C122AE:
	rts

CODE_C122AF:
	move.b	$68(a5), d0
	lsr.b	#1, d0				; LSR : BCC
	bcc	CODE_C1231B
	move.b	$46(a5), d0
	andi.b	#$7F, d0
	cmpi.b	#$2C, d0
	bne	CODE_C1231B
	move.b	$2E(a5), d0
	beq	CODE_C1231B
	jsr	CODE_C1083B			; Z = found, X16 = object
	bne	CODE_C1231B
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	#$29, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$02, d0
	move.b	d0, $0B(a0,d1.w)
	move.b	#$02, d0
	move.b	d0, $0F(a0,d1.w)
	move.w	#$0000, d2			; LDY #$0000 (X16)
	move.b	$02(a5), d0
	cmpi.b	#$0C, d0
	beq	CODE_C122FF
	move.b	#$06, d0
	move.b	d0, $0F(a0,d1.w)
	move.w	#$0004, d2
	move.b	$02(a5), d0
	cmpi.b	#$10, d0
	beq	CODE_C122FF
	cmpi.b	#$14, d0
	beq	CODE_C122FF
	cmpi.b	#$12, d0
	beq	CODE_C122FF
	move.b	#$02, d0
	move.b	d0, $0F(a0,d1.w)
	move.w	#$0008, d2
CODE_C122FF:
	lea	DATA_80A0C8, a1			; REP #$20 : LDA DATA_80A0C8,y (16)
	move.b	1(a1,d2.w), d0
	lsl.w	#8, d0
	move.b	(a1,d2.w), d0
	btst	#6, $14(a5)			; BIT $14 : BVC
	beq	CODE_C1230C
	neg.w	d0				; EOR #$FFFF : INC
CODE_C1230C:
	move.b	$06(a5), d3			; CLC : ADC $05 (16)
	lsl.w	#8, d3
	move.b	$05(a5), d3
	add.w	d3, d0
	lea	(W).w, a0
	move.b	d0, $05(a0,d1.w)		; STA $0005,x (16)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	lea	DATA_80A0C8, a1
	move.b	3(a1,d2.w), d0			; LDA DATA_80A0C8+2,y (16)
	lsl.w	#8, d0
	move.b	2(a1,d2.w), d0
	move.b	$09(a5), d3			; CLC : ADC $08
	lsl.w	#8, d3
	move.b	$08(a5), d3
	add.w	d3, d0
	move.b	d0, $08(a0,d1.w)		; STA $0008,x (16)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
CODE_C1231B:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_C1231E:
	move.b	#$10, d0
	or.b	d0, $4F(a5)			; TSB $4F
	rts

CODE_C12323:
	move.b	$4F(a5), d0
	btst	#4, d0				; BIT #$10
	bne	CODE_C12343
	move.b	(W+$0BE6).w, d0
	bne	CODE_C12347
	bsr	CODE_C12417
	move.b	$68(a5), d0
	btst	#0, d0				; BIT #$01
	beq	CODE_C12343
	move.b	#$20, d0
	move.b	d0, $1C(a5)
	move.b	#$00, d0
	move.b	d0, $47(a5)
	move.b	#$FC, d0
	move.b	d0, $48(a5)
CODE_C12343:
	rts

CODE_C12344:					; SEP #$20
	rts

CODE_C12347:
	bsr	CODE_C12417
	move.b	$01(a5), d0
	beq	CODE_C12344
	move.b	$02(a5), d0
	cmpi.b	#$1E, d0
	beq	CODE_C12344
	cmpi.b	#$1A, d0
	beq	CODE_C12344
	cmpi.b	#$1C, d0
	beq	CODE_C12344
	cmpi.b	#$18, d0
	beq	CODE_C12344
	move.b	$4F(a5), d0
	btst	#6, d0				; BIT #$40
	bne	CODE_C12344
	LDW	$08(a5), d0			; REP #$21 : LDA $08
	subq.w	#7, d0				; SBC #$0006 with carry clear = -7
	LDW	(W+$0BE2).w, d3
	cmp.w	d3, d0				; CMP $0BE2 : BCC
	blo	CODE_C12344
	LDW	$08(a5), d0
	subi.w	#$000D, d0			; SBC #$000D (carry set by the CMP)
	cmp.w	d3, d0				; CMP $0BE2 : BCS
	bhs	CODE_C123B8
	LDW	$1A(a5), d0			; LDA $1A : BMI
	bmi	CODE_C123B8
	LDW	$08(a5), d0
	subq.w	#8, d0				; SEC : SBC #$0008
	cmp.w	d3, d0				; CMP $0BE2 : BCS
	bhs	CODE_C1238F
	LDW	$08(a5), d4			; INC $08 : INC $08 (16)
	addq.w	#2, d4
	STW	d4, $08(a5)
CODE_C1238F:
	LDW	(W+$0BE2).w, d0
	LDW	(W+$0BE4).w, d3
	sub.w	d3, d0				; SEC : SBC $0BE4
	LDW	$08(a5), d3
	add.w	d3, d0				; CLC : ADC $08
	STW	d0, $08(a5)
	bsr	CODE_C123FE			; SEP #$20 : JSR
	move.b	$45(a5), d0
	btst	#7, d0				; BIT #$80
	beq	CODE_C123A9
	jsr	CODE_C132B7
CODE_C123A9:
	LDW	$08(a5), d0			; REP #$21 : LDA $08
	subi.w	#$000A, d0			; SBC #$0009 with carry clear = -10
	LDW	(W+$0BE2).w, d3
	cmp.w	d3, d0				; CMP $0BE2 : SEP : BCS
	bhs	CODE_C123B8
	rts

CODE_C123B8:
	LDW	$5A(a5), d0			; REP #$20 : LDA $5A
	btst	#1, d0				; BIT #$0002
	beq	CODE_C123C3
	clr.b	$1A(a5)				; STZ $1A (16)
	clr.b	$1B(a5)
CODE_C123C3:
	LDW	$1A(a5), d0
	cmpi.w	#$00C0, d0
	beq	CODE_C123E7
	bpl	CODE_C123D9			; N of A - $C0
	addi.w	#$003C, d0			; CLC : ADC #$003C
	bmi	CODE_C123E5
	cmpi.w	#$00C0, d0			; CMP : BCC
	blo	CODE_C123E5
	bra	CODE_C123E2

CODE_C123D9:
	subq.w	#5, d0				; SEC : SBC #$0005
	cmpi.w	#$00C0, d0			; CMP : BCS
	bhs	CODE_C123E5
CODE_C123E2:
	move.w	#$00C0, d0
CODE_C123E5:
	STW	d0, $1A(a5)
CODE_C123E7:
	move.b	$08(a5), d0			; LDA $07 (16, odd)
	lsl.w	#8, d0
	move.b	$07(a5), d0
	LDW	$1A(a5), d3
	sub.w	d3, d0				; SEC : SBC $1A ; X = borrow (= !SNES carry)
	move.b	d0, $07(a5)			; STA $07 (move/ror keep X)
	ror.w	#8, d0
	move.b	d0, $08(a5)
	ror.w	#8, d0
	clr.b	$70(a5)				; SEP #$20 : STZ $70 (keeps X)
	move.b	$1B(a5), d0			; LDA $1B : BPL
	bpl	CODE_C123F8
	move.b	#$FF, $70(a5)			; DEC $70 (known 0; keeps X)
CODE_C123F8:
	move.b	$09(a5), d0
	move.b	$70(a5), d3
	subx.b	d3, d0				; SBC $70 with the borrow from SBC $1A
	move.b	d0, $09(a5)
CODE_C123FE:
	move.b	$2E(a5), d0
	beq	CODE_C12414
	move.b	$02(a5), d0
	cmpi.b	#$16, d0
	beq	CODE_C12414
	move.b	#$20, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	d0, $29(a5)
	move.b	#$10, d0
	move.b	d0, $1C(a5)
CODE_C12414:					; SEP #$20
	rts

; -- CODE_C12417: shift "Y below $0BE2" bits into $68 / $69 -------------------
CODE_C12417:
	LDW	$08(a5), d0			; REP #$21 : LDA $08
	subi.w	#$0016, d0			; SBC #$0015 with carry clear = -$16
	LDW	(W+$0BE2).w, d3
	cmp.w	d3, d0				; CMP $0BE2
	shs	d4				; d4 = $FF if SNES carry
	add.b	d4, d4				; X = SNES carry
	move.b	$68(a5), d5			; SEP #$20 : ROL $68
	roxl.b	#1, d5
	move.b	d5, $68(a5)
	move.b	d5, d0				; LDA $68 (A8, B kept)
	cmpi.b	#$FE, d0
	bne	CODE_C1242E
	bsr	CODE_C12443
CODE_C1242E:
	LDW	$08(a5), d0			; REP #$21 : LDA $08
	addi.w	#$000C, d0			; ADC #$000C (carry clear)
	LDW	(W+$0BE2).w, d3
	cmp.w	d3, d0				; CMP $0BE2
	shs	d4
	add.b	d4, d4				; X = SNES carry
	move.b	$69(a5), d5			; SEP #$20 : ROL $69
	roxl.b	#1, d5
	move.b	d5, $69(a5)
	move.b	d5, d0				; LDA $69
	cmpi.b	#$01, d0
	beq	CODE_C12443
	rts

CODE_C12443:
	jsr	CODE_C1083B			; Z = found, X16 = object
	bne	CODE_C12463
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	#$29, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$02, d0
	move.b	d0, $0F(a0,d1.w)
	clr.b	$0B(a0,d1.w)
	move.b	$05(a5), d0
	move.b	d0, $05(a0,d1.w)
	move.b	$06(a5), d0
	move.b	d0, $06(a0,d1.w)
CODE_C12463:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts
