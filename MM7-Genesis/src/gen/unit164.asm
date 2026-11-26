; ---------------------------------------------------------------------------
; unit164: Treble / post-Bass cutscene object (CODE_C330DE..CODE_C33351),
; Bass projectile object (CODE_C36489..CODE_C36521), and Bass effect object
; (CODE_C3A18B..CODE_C3A1B1). DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C330DE:
	jsr	CODE_C3024A
	clr.b	$0F(a5)
	clr.b	$32(a5)
	move.b	$14(a5), d0
	andi.b	#$0E, d0
	move.b	d0, $35(a5)
	moveq	#0, d1
	move.b	$0B(a5), d0
	add.b	d0, d0
	move.b	d0, d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C330F3_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C330F3_68k:
	dc.l	CODE_C330F9
	dc.l	CODE_C33128
	dc.l	CODE_C330F9

CODE_C330F9:
	move.b	#$02, $01(a5)
	clr.b	$02(a5)
	clr.b	$03(a5)
	move.b	#$03, $33(a5)
	move.b	#$05, d0
	move.b	d0, $34(a5)
	jsr	CODE_C03C3C
	jsr	CODE_C30163
	move.b	#$3E, d0
	jsr	CODE_C031DA
	; REP #$20
	move.w	#$F800, d0
	move.b	d0, $1A(a5)
	ror.w	#8, d0
	move.b	d0, $1B(a5)
	LDW	(W+$1DC8).w, d0
	subi.w	#$0020, d0
	move.b	d0, $08(a5)
	ror.w	#8, d0
	move.b	d0, $09(a5)
	ror.w	#8, d0
	rts

CODE_C3314D:
	jsr	CODE_C10270
	moveq	#$05, d1
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq.s	CODE_C3316B
	btst	#7, $17(a5)
	beq.s	CODE_C33169
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.s	CODE_C33169
	moveq	#0, d1
	move.b	$0B(a5), d1
	lea	(DATA_80B312).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $01(a5)
CODE_C33169:
	moveq	#$06, d1
CODE_C3316B:
	move.b	d1, d0
	bra.w	CODE_C33347

CODE_C3316F:
	jsr	CODE_C30163
	move.b	(W+$0BEF).w, d0
	btst	#0, d0
	beq.s	CODE_C33186
	move.b	#$3F, d0
	jsr	CODE_C031DA
	clr.b	$02(a5)
	move.b	#$06, d0
	bra.s	CODE_C33196

CODE_C33186:
	btst	#1, d0
	beq.s	CODE_C3318E
	move.b	#$08, d0
	bra.s	CODE_C33196

CODE_C3318E:
	btst	#2, d0
	beq.s	CODE_C3319C
	clr.b	$02(a5)
	move.b	#$0E, d0
CODE_C33196:
	move.b	d0, $01(a5)
	clr.b	(W+$0BEF).w
	rts

CODE_C3319C:
	move.b	#$00, d0
	bsr.w	CODE_C33347
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.w	CODE_C331E3
	moveq	#0, d1
	move.b	$0B(a5), d0
	add.b	d0, d0
	move.b	d0, d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C331AD_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C331AD_68k:
	dc.l	CODE_C331E3
	dc.l	CODE_C331B3
	dc.l	CODE_C33204

CODE_C331B3:
	; REP #$20
	moveq	#0, d1
	move.b	$02(a5), d1
	beq.s	CODE_C331B3_zero
	jmp	CODE_C331E4
CODE_C331B3_zero:
	move.b	(W+$1DC6).w, d0			; LDA $1DC5 (odd, 16-bit LE)
	lsl.w	#8, d0
	move.b	(W+$1DC5).w, d0
	cmpi.w	#$10B0, d0
	blo.s	CODE_C331E3
CODE_C331C1:
	move.b	#$00, $1A(a5)			; LDA #$0300 : STA $1A
	move.b	#$03, $1B(a5)
	clr.b	$1D(a5)				; STZ $1D (16-bit)
	clr.b	$1E(a5)
	move.w	#$0380, d0
	btst	#6, $14(a5)			; BIT $13 (A16) : BVS (bit 14 = $14 bit 6)
	bne.s	CODE_C331D2
	move.w	#$FC80, d0
CODE_C331D2:
	move.b	d0, $18(a5)
	ror.w	#8, d0
	move.b	d0, $19(a5)
	ror.w	#8, d0
	; SEP #$20
	move.b	#$40, $1C(a5)
	move.b	#$0C, $01(a5)
	move.b	#$03, d0
	bsr.w	CODE_C33347
CODE_C331E3:
	rts

CODE_C33205:
	moveq	#0, d1
	move.b	$02(a5), d1
	bne.s	CODE_C33220
	btst	#7, $17(a5)
	beq.s	CODE_C3321C
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.s	CODE_C3321C
	addq.b	#1, $02(a5)
	clr.b	$1A(a5)
	move.b	#$08, $1B(a5)
CODE_C3321C:
	move.b	#$07, d0
	bra.s	CODE_C33236

CODE_C33220:
	jsr	CODE_C10270
	move.b	$0E(a5), d0
	bne.s	CODE_C33234
	moveq	#0, d1
	move.b	$0B(a5), d0
	add.b	d0, d0
	move.b	d0, d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C33239_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C108EF
	rts

DATA_C33239_68k:
	dc.l	CODE_C3323D
	dc.l	CODE_C33247

CODE_C33234:
	move.b	#$05, d0
CODE_C33236:
	bra.w	CODE_C33347

CODE_C3323D:
	clr.b	(W+$00F2).w
	move.b	#$0A, $01(a5)
	addq.l	#4, sp				; PLA : PLA (drop return addr from JSR (DATA_C33239,x))
	rts

CODE_C33254:
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.s	CODE_C33272
	btst	#6, $17(a5)
	beq.s	CODE_C33263
	move.b	#$45, d0
	jsr	CODE_C031DA
CODE_C33263:
	btst	#7, $17(a5)
	beq.s	CODE_C33272
	move.b	#$04, $01(a5)
	moveq	#0, d1
	move.b	$0B(a5), d0
	add.b	d0, d0
	move.b	d0, d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C33277_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
CODE_C33272:
	move.b	#$01, d0
	bra.s	CODE_C33347

DATA_C33277_68k:
	dc.l	CODE_C3327B
	dc.l	CODE_C33281

CODE_C3327B:
	move.b	#$01, (W+$0BEF).w
	rts

CODE_C33284:
	clr.b	(W+$000A).w
	clr.b	(W+$000B).w
	moveq	#0, d1
	move.b	(W+$00F2).w, d0
	add.b	d0, d0
	move.b	d0, d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C33293_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts

DATA_C33293_68k:
	dc.l	CODE_C32DE2
	dc.l	CODE_C32E15
	dc.l	CODE_C33299

CODE_C33299:
	jsr	CODE_C3096A
	jsr	CODE_C30EE7
	move.b	#$10, d0
	jsr	CODE_C30E4E
	jsr	CODE_C108EF
	rts

CODE_C33347:
	cmp.b	$34(a5), d0
	beq.s	CODE_C33351
	move.b	d0, $34(a5)
	jsr	CODE_C03C3C
CODE_C33351:
	rts

; ---------------------------------------------------------------------------
; Bass projectile object (CODE_C36489..CODE_C36521)
; ---------------------------------------------------------------------------

CODE_C36489:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C364A9_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	jsr	CODE_C3054F
	move.b	$0B(a5), d0
	cmpi.b	#$02, d0
	beq.s	CODE_C364A8
	move.b	$0E(a5), d0
	bne.s	CODE_C364A8
	jsr	CODE_C108EF
CODE_C364A8:
	rts

DATA_C364A9_68k:
	dc.l	CODE_C364B3
	dc.l	CODE_C36521
	dc.l	CODE_C36521
	dc.l	CODE_C36526
	dc.l	CODE_C36587

CODE_C364B3:
	moveq	#0, d1
	move.b	$0B(a5), d1
	lea	(DATA_80C77A).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C031DA
	move.b	(WRAM7E+$7D4F).l, d0		; LDA.l $7EFD4F
	move.b	d0, $15(a5)
	ori.b	#$2B, $14(a5)			; LDA #$2B : TSB $14
	clr.b	$2F(a5)
	clr.b	$1C(a5)
	move.b	#$02, $0F(a5)
	move.b	#$4B, $12(a5)
	move.b	$0B(a5), d0			; X = $0B * 6
	add.b	d0, d0
	add.b	d0, d0
	add.b	$0B(a5), d0
	add.b	$0B(a5), d0
	moveq	#0, d1
	move.b	d0, d1
	lea	(DATA_80C75C).l, a1
	move.b	(a1,d1.w), $01(a5)
	move.b	3(a1,d1.w), $31(a5)
	move.b	4(a1,d1.w), $18(a5)
	move.b	5(a1,d1.w), $19(a5)
	move.b	2(a1,d1.w), d0
	move.b	d0, -(sp)			; PHA
	move.b	1(a1,d1.w), d0
	jsr	CODE_C03C3C
	moveq	#0, d0
	move.b	(sp)+, d0			; PLA : REP #$30 : AND #$00FF
	addi.w	#(DATA_80C76E&$FFFF), d0	; CLC : ADC #DATA_80C76E (16-bit SNES addr)
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	move.b	#$A0, $1D(a5)			; LDA #$FFA0 : STA $1D
	move.b	#$FF, $1E(a5)
	clr.b	$1A(a5)				; STZ $1A (16-bit)
	clr.b	$1B(a5)
	btst	#6, $14(a5)			; BIT $13 (A16) : BVS (bit 14 = $14 bit 6)
	bne.s	CODE_C36520
	move.b	$19(a5), d0			; LDA $18 : EOR #$FFFF : INC : STA $18
	lsl.w	#8, d0
	move.b	$18(a5), d0
	neg.w	d0
	move.b	d0, $18(a5)
	ror.w	#8, d0
	move.b	d0, $19(a5)
	move.b	#$60, $1D(a5)			; LDA #$0060 : STA $1D
	clr.b	$1E(a5)
CODE_C36520:
	rts

CODE_C36521:
	jsr	CODE_C10257
	rts

; ---------------------------------------------------------------------------
; Bass effect object (CODE_C3A18B..CODE_C3A1B1)
; ---------------------------------------------------------------------------

CODE_C3A18B:
	moveq	#0, d1
	move.b	$01(a5), d1
	bne.s	CODE_C3A1B1
	move.b	(WRAM7E+$7D4F).l, d0		; LDA.l $7EFD4F
	move.b	d0, $15(a5)
	move.b	#$21, $14(a5)
	move.b	#$4B, $12(a5)
	move.b	#$4B, $01(a5)
	clr.b	$0F(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	move.b	#$28, $1A(a5)
	rts

CODE_C3A1AC:
	jsr	CODE_C108EF
	rts

CODE_C3A1B1:
	subq.b	#1, $1A(a5)
	beq.s	CODE_C3A1AC
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	; REP #$30 : LDX $18 (16-bit LE low-RAM object offset)
	move.b	$19(a5), d1
	lsl.w	#8, d1
	move.b	$18(a5), d1
	lea	(W).w, a0
	moveq	#0, d3
	move.w	d1, d3
	adda.l	d3, a0
	move.b	$34(a0), d0			; LDA $0034,x : AND #$00FF : CMP #$000D
	cmpi.b	#$0D, d0
	beq.s	CODE_C3A1AC
	move.b	$05(a0), $05(a5)		; LDA $0005,x : STA $05
	move.b	$06(a0), $06(a5)
	move.b	$08(a0), $08(a5)		; LDA $0008,x : STA $08
	move.b	$09(a0), $09(a5)
	rts
