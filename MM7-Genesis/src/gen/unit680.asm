; ---------------------------------------------------------------------------
; unit680: Bank $C3 routines (shard c3a): C31F7B, C31FD8, C32001, C322FB..C32562.
; D = current object (a5), DB = $80. A8 X8 entry. See unit680.notes.md.
; ---------------------------------------------------------------------------

CODE_C31F7B:
	; REP #$10 (X16)
	jsr	CODE_C108C5			; JSL.l CODE_C108C5
	bne	CODE_C31FA0
	lea	(W+$0000).w, a0
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x (8-bit)
	move.b	#$03, d0			; LDA.b #$03
	move.b	d0, $0A(a0,d1.w)		; STA.w $000A,x
	move.b	$37(a5), d0			; LDA.b $37
	move.b	d0, $0B(a0,d1.w)		; STA.w $000B,x
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	move.b	d0, $38(a0,d1.w)		; STA.w $0038,x
	ror.w	#8, d0
	move.b	d0, $39(a0,d1.w)
	ror.w	#8, d0
	LDWB	$05(a5), $06(a5), d0		; LDA.b $05
	move.b	d0, $05(a0,d1.w)		; STA.w $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDWB	$08(a5), $09(a5), d0		; LDA.b $08
	move.b	d0, $08(a0,d1.w)		; STA.w $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
CODE_C31FA0:
	andi.w	#$00FF, d1			; SEP #$30: clear high bytes
	andi.w	#$00FF, d2
	rts

CODE_C31FD8:
	jsr	CODE_C10889			; JSL.l CODE_C10889 (X16)
	bne	CODE_C31FF3
	lea	(W+$0000).w, a0
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x
	move.b	#$26, d0			; LDA.b #$26
	move.b	d0, $0A(a0,d1.w)		; STA.w $000A,x
	move.b	#$80, d0			; LDA.b #$80
	move.b	d0, $0B(a0,d1.w)		; STA.w $000B,x
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	move.b	d0, $38(a0,d1.w)		; STA.w $0038,x
	ror.w	#8, d0
	move.b	d0, $39(a0,d1.w)
	ror.w	#8, d0
CODE_C31FF3:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; Palette fade-down loop over $0480..$049F (BGR555: each channel -1 / low field +1 w/ wrap to $1F)
CODE_C32001:
	move.b	#$1E, d1			; LDX.b #$1E
CODE_C32003:
	lea	(W+$0480).w, a0
	move.b	1(a0,d1.w), d0			; LDA.w $0480,x  (m)
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	move.w	d0, d3
	lsr.w	#8, d3
	lsr.w	#2, d3
	andi.w	#$001F, d3			; g = (m>>10)&$1F  -> $0004
	move.w	d0, d4
	lsr.w	#5, d4
	andi.w	#$001F, d4			; b = (m>>5)&$1F   (low byte of $0000 after 5 RORs, AND #$1F)
	move.b	d0, d5
	addq.b	#1, d5				; INC
	andi.b	#$1F, d5			; r = (m_lo+1)&$1F
	bne	CODE_C32033
	move.b	#$1F, d5			; LDA.b #$1F
CODE_C32033:
	tst.b	d4				; DEC / BPL / LDA #0
	beq	CODE_C32043
	subq.b	#1, d4
CODE_C32043:
	tst.b	d3
	beq	CODE_C32051
	subq.b	#1, d3
CODE_C32051:
	; ASL x4 (b<<4, carry=b bit4), ROL.b $0004 twice (g<<2 | b>>3), ORA r
	move.b	d4, d6
	lsl.b	#5, d6				; (b<<5)&$FF
	or.b	d5, d6
	move.b	d6, (a0,d1.w)		; STA.w $0480,x  (a0 = W+$0480)
	move.b	d3, d7
	lsl.b	#2, d7
	move.b	d4, d0
	lsr.b	#3, d0
	or.b	d0, d7				; high byte
	move.b	d7, 1(a0,d1.w)			; STA.w $0481,x
	; scratch RAM $0000-$0005 final values (as left by the original)
	move.b	d4, (W+$0000).w
	clr.b	(W+$0001).w
	move.b	d5, (W+$0002).w
	clr.b	(W+$0003).w
	move.b	d7, (W+$0004).w
	clr.b	(W+$0005).w
	clr.w	d0
	move.b	d7, d0				; A = LDA.w $0004 (B = 0)
	subq.b	#2, d1				; DEX / DEX
	bne	CODE_C32003
	subq.b	#1, d1				; DEX
	move.b	d1, (W+$00C9).w			; STX.w $00C9
	rts

CODE_C322FB:
	move.b	#$00, d0			; LDA.b #$00
	move.b	d0, $1A(a5)
	move.b	#$FF, d0
	move.b	d0, $1B(a5)
	move.b	#$04, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	d0, $29(a5)
	rts

CODE_C32310:
	jsr	CODE_C10270
	LDW	(W+$1DC8).w, d0			; REP #$21: carry clear
	addi.w	#$0040, d0			; ADC.w #$0040
	LDWB	$08(a5), $09(a5), d3
	cmp.w	d3, d0				; CMP.b $08
	bhs	CODE_C32342			; BCS
	jsr	CODE_C10301
	move.b	$25(a5), d0
	btst	#1, d0				; BIT.b #$02
	beq	CODE_C32342
	clr.b	$29(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	move.b	#$4E, d0
	jsr	CODE_C031DA
	jsr	CODE_C302C0
	move.b	#$04, d0
	move.b	d0, $03(a5)
CODE_C32342:
	rts

CODE_C32343:
	move.b	$13(a5), d0
	cmpi.b	#$07, d0
	bne	CODE_C32342
	move.b	#$06, d0
	move.b	d0, $03(a5)
CODE_C3234D:
	move.b	$03(a5), d0
	cmpi.b	#$08, d0
	beq	CODE_C3235D
	jsr	CODE_C302D0
	bcc	CODE_C32375			; carry-return convention
	move.b	#$08, d0
	move.b	d0, $03(a5)
CODE_C3235D:
	move.b	$17(a5), d0
	bpl	CODE_C32375
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$10, d0
	move.b	d0, $34(a5)
	clr.b	$3B(a5)
	move.b	#$04, d0
	move.b	d0, $3A(a5)
CODE_C32375:
	rts

CODE_C3239C:
	move.b	#$04, d0
	jsr	CODE_C03C3C
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	move.b	#$80, d0
	move.b	d0, $34(a5)
	clr.b	$37(a5)
	clr.b	$39(a5)
	clr.b	$38(a5)
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	d0, $29(a5)
	clr.b	$26(a5)
	move.w	#$0100, d0			; REP #$20 / LDA.w #$0100
	STWB	d0, $1A(a5), $1B(a5)
	clr.b	$1D(a5)				; STZ.b $1D (16-bit)
	clr.b	$1E(a5)
	rts

CODE_C323C4:
	LDW	(W+$1DC8).w, d0			; ADC with no CLC: carry assumed clear (see notes)
	addi.w	#$0040, d0
	STWB	d0, $32(a5), $33(a5)
	LDWB	$08(a5), $09(a5), d3
	cmp.w	d3, d0
	bne	CODE_C323E1
	clr.b	$1A(a5)				; STZ.b $1A (16-bit)
	clr.b	$1B(a5)
	clr.b	$18(a5)				; STZ.b $18
	clr.b	$19(a5)
	move.b	#$0C, d1			; LDX.b #$0C
	move.b	d1, $03(a5)
	move.b	#$18, d1			; LDX.b #$18
	move.b	d1, $34(a5)
	rts
CODE_C323E1:
	jsr	CODE_C10270
	rts

CODE_C323E8:
	move.b	$34(a5), d0
	bne	CODE_C323F5
	move.b	#$01, d0
	move.b	d0, $34(a5)
	jsr	CODE_C3293B
	bcs	CODE_C32417
CODE_C323F5:
	subq.b	#1, $34(a5)			; DEC.b $34
	move.w	#$FFF0, d0			; REP #$20
	move.b	$37(a5), d1			; LDX.b $37
	beq	CODE_C32403
	move.w	#$0010, d0
CODE_C32403:
	STWB	d0, $1D(a5), $1E(a5)
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	clr.b	$18(a5)
	clr.b	$19(a5)
	clr.b	$1C(a5)				; SEP #$20 / STZ.b $1C
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	$37(a5), d0
	eori.b	#$01, d0
	move.b	d0, $37(a5)
CODE_C32417:
	rts

CODE_C32418:
	move.b	$39(a5), d1			; REP #$20 (A16, X8): LDX.b $39
	beq	CODE_C32424
	move.b	#$00, d1			; LDX.b #$00
	move.b	d1, $39(a5)
	bra	CODE_C32433
CODE_C32424:
	LDWB	$18(a5), $19(a5), d0
	tst.w	d0
	bpl	CODE_C3242C
	eori.w	#$FFFF, d0
	addq.w	#1, d0				; INC
CODE_C3242C:
	cmpi.w	#$0140, d0
	bne	CODE_C32433
	clr.b	$1D(a5)				; STZ.b $1D (16-bit)
	clr.b	$1E(a5)
CODE_C32433:
	move.b	$38(a5), d0			; SEP #$20
	cmpi.b	#$FF, d0
	beq	CODE_C3244A
	move.b	$34(a5), d0
	bne	CODE_C32448
	move.b	#$01, d0
	move.b	d0, $34(a5)
	jsr	CODE_C3293B
	bcs	CODE_C32417
CODE_C32448:
	subq.b	#1, $34(a5)
CODE_C3244A:
	jsr	CODE_C1028F
	jsr	CODE_C30163
	move.b	$37(a5), d1			; REP #$20: LDX.b $37
	beq	CODE_C32465
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0
	addi.w	#$0038, d0			; CLC / ADC
	LDWB	$05(a5), $06(a5), d3
	cmp.w	d3, d0
	bhs	CODE_C32470			; BCS
	bra	CODE_C32480
CODE_C32465:
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0
	addi.w	#$00C8, d0
	LDWB	$05(a5), $06(a5), d3
	cmp.w	d3, d0
	bhs	CODE_C32480
CODE_C32470:
	move.w	#$FFF0, d0
	move.b	$19(a5), d1			; LDX.b $19
	bpl	CODE_C3247A
	move.w	#$0010, d0
CODE_C3247A:
	STWB	d0, $1D(a5), $1E(a5)
	move.b	#$01, d1			; LDX.b #$01
	move.b	d1, $39(a5)
CODE_C32480:
	LDWB	$18(a5), $19(a5), d0		; LDA.b $18 (16-bit, sets Z)
	tst.w	d0
	bne	CODE_C324B4			; SEP #$20 doesn't change Z
	move.b	#$04, d0
	move.b	$38(a5), d1
	cmpi.b	#$FF, d1			; CPX.b #$FF
	bne	CODE_C324B2
	move.w	#$FF00, d0			; REP #$20
	STWB	d0, $1A(a5), $1B(a5)
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0
	addi.w	#$0080, d0
	LDWB	$05(a5), $06(a5), d3
	cmp.w	d3, d0
	bhs	CODE_C324A8			; BCS
	move.b	$14(a5), d0
	andi.b	#$BF, d0
	bra	CODE_C324AE
CODE_C324A8:
	move.b	$14(a5), d0
	andi.b	#$BF, d0
	ori.b	#$40, d0
CODE_C324AE:
	move.b	d0, $14(a5)
	move.b	#$0E, d0
CODE_C324B2:
	move.b	d0, $03(a5)
CODE_C324B4:
	rts

CODE_C324B5:
	jsr	CODE_C30163
	move.b	$34(a5), d0
	cmpi.b	#$10, d0
	bne	CODE_C324C5
	move.b	#$0B, d0
	jsr	CODE_C03C3C
CODE_C324C5:
	subq.b	#1, $34(a5)
	bne	CODE_C324F7
	move.b	#$0C, d0
	jsr	CODE_C03C3C
	move.b	#$70, d0
	jsr	CODE_C031DA
	move.b	$14(a5), d0
	move.b	d0, $36(a5)
	LDWB	(W+$0C05).w, (W+$0C06).w, d0	; REP #$20
	LDWB	$05(a5), $06(a5), d3
	sub.w	d3, d0				; SEC / SBC.b $05
	lsl.w	#3, d0				; ASL x3
	STWB	d0, $18(a5), $19(a5)
	move.w	#$F8B0, d0
	STWB	d0, $1A(a5), $1B(a5)
	clr.b	$1D(a5)
	clr.b	$1E(a5)
	move.b	#$40, d0			; SEP #$20
	move.b	d0, $1C(a5)
	move.b	#$0A, d0
	move.b	d0, $03(a5)
CODE_C324F7:
	rts

CODE_C324F8:
	jsr	CODE_C102BD
	move.b	$14(a5), d0
	move.b	d0, $36(a5)
	move.b	#$40, d0
	move.b	d0, d5				; TRB.b $14
	not.b	d5
	and.b	d5, $14(a5)
	move.b	$19(a5), d1			; LDX.b $19
	bmi	CODE_C3250C
	move.b	#$40, d0
	or.b	d0, $14(a5)			; TSB.b $14
CODE_C3250C:
	clr.b	$28(a5)
	move.b	#$E3, d0
	jsr	CODE_C106AD
	tst.b	d0				; CMP.b #$00 (only Z used)
	beq	CODE_C3251C
	clr.b	$18(a5)
	clr.b	$19(a5)
CODE_C3251C:
	move.b	$36(a5), d1			; LDX.b $36
	move.b	d1, $14(a5)			; STX.b $14
	tst.b	$37(a5)				; BIT.b $37 / BMI
	bmi	CODE_C32538
	move.b	$1B(a5), d0
	bmi	CODE_C32538
	move.b	$14(a5), d0
	eori.b	#$40, d0
	move.b	d0, $14(a5)
	move.b	#$0D, d0
	jsr	CODE_C03C3C
	move.b	#$80, d0
	or.b	d0, $37(a5)			; TSB.b $37
CODE_C32538:
	LDWB	$32(a5), $33(a5), d0		; REP #$20
	LDWB	$08(a5), $09(a5), d3
	cmp.w	d3, d0
	bmi	CODE_C3255F			; BMI: N of result (same on 68k)
	STWB	d0, $08(a5), $09(a5)
	move.b	#$0C, d0			; SEP #$20
	move.b	d0, $03(a5)
	move.b	#$30, d0
	move.b	d0, $34(a5)
	clr.b	$37(a5)
	btst	#6, $14(a5)			; BIT.b $14 / BVC
	beq	CODE_C32556
	move.b	#$01, d0
	move.b	d0, $37(a5)
CODE_C32556:
	move.b	#$04, d0
	jsr	CODE_C03C3C
	addq.b	#1, $38(a5)
	rts
CODE_C3255F:
	rts

CODE_C32562:
	subq.b	#1, $34(a5)
	bne	CODE_C3259A
	move.b	#$80, d0
	move.b	$38(a5), d1			; LDX.b $38
	beq	CODE_C32594
	cmpi.b	#$02, d1
	beq	CODE_C3257D
	jsr	CODE_C1023D
	andi.b	#$0F, d0
	move.b	$38(a5), d1
	lea	(DATA_80B06D).l, a0
	cmp.b	(a0,d1.w), d0			; CMP.w DATA_80B06D,x (8-bit)
	bmi	CODE_C3258A
CODE_C3257D:
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$FF, d0
	move.b	d0, $38(a5)
	move.b	#$01, d0
	move.b	d0, $34(a5)
	rts
CODE_C3258A:
	jsr	CODE_C1023D
	andi.b	#$07, d0
	move.b	d0, d1				; TAX
	lea	(DATA_80B065).l, a0
	move.b	(a0,d1.w), d0			; LDA.w DATA_80B065,x
CODE_C32594:
	move.b	d0, $34(a5)
	move.b	#$04, d0
	move.b	d0, $03(a5)
CODE_C3259A:
	rts
