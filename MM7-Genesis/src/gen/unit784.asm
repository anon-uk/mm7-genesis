; ---------------------------------------------------------------------------
; unit784: Bank $C3 upper routines (CODE_C3CBEC..CODE_C3CE88).
; DB = $80, D = object slot (a5), A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C3CBEC:
	subq.b	#1, $0C(a5)
	bne.s	CODE_C3CBFE
	move.b	#$04, d0
	move.b	d0, $02(a5)
	jsr	CODE_C308FB
	move.b	#$B4, d0
	jsr	CODE_C30EA6
CODE_C3CBFE:
	jsr	CODE_C102A9
	jsr	CODE_C17F46
	jsr	CODE_C03C9E
	rts

CODE_C3CC0B:
	LDW	(W+$1E00).w, d0			; REP #$21 : LDA $1E00 : ADC #$00A8
	addi.w	#$00A8, d0
	LDWB	$08(a5), $09(a5), d3
	cmp.w	d3, d0				; CMP $08 : SEP #$20 : BCS
	bhs.s	CODE_C3CC42
	move.b	#$06, d0
	move.b	d0, $02(a5)
	move.b	#$10, d0
	move.b	d0, $0C(a5)
	addq.b	#1, (W+$0BE9).w
	move.b	#$32, d0
	jsr	CODE_C031DA
	LDW	(W+$1E00).w, d0			; REP #$21 : LDA $1E00 : ADC #$00A8
	addi.w	#$00A8, d0
	STWB	d0, $08(a5), $09(a5)
	moveq	#0, d1				; SEP #$20 : LDX $1F
	move.b	$1F(a5), d1
	lea	(DATA_80D14D).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $0C(a5)
	jsr	CODE_C03C9E
	rts

CODE_C3CC42:
	jsr	CODE_C102A9
	jsr	CODE_C17F46
	jsr	CODE_C03C9E
	rts

CODE_C3CC4F:
	subq.b	#1, $0C(a5)
	bne.s	CODE_C3CC57
	move.b	#$08, d0
	move.b	d0, $02(a5)
CODE_C3CC57:
	jsr	CODE_C03C9E
	rts

CODE_C3CC5C:
	tst.b	(W+$0BEA).w
	beq.s	CODE_C3CC81
	move.b	#$0A, d0
	move.b	d0, $02(a5)
	move.b	$1F(a5), d0
	lsl.b	#1, d0
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(DATA_80D150).l, a0		; REP #$20 : LDA DATA_80D150,x
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STWB	d0, $18(a5), $19(a5)
	lea	(DATA_80D156).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STWB	d0, $1A(a5), $1B(a5)
	move.b	#$40, d0			; SEP #$20
	move.b	d0, $1C(a5)
	move.b	#$32, d0
	jsr	CODE_C031DA
CODE_C3CC81:
	rts

CODE_C3CC82:
	jsr	CODE_C100F0
	bcc.s	CODE_C3CC8D
	jsr	CODE_C108EF
	rts

CODE_C3CC8D:
	jsr	CODE_C102A9
	jsr	CODE_C17F46
	jsr	CODE_C03C9E
	rts

CODE_C3CC9A:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3CC9F_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3CC9F_68k:
	dc.l	CODE_C3CCA3
	dc.l	CODE_C3CCD5

CODE_C3CCA3:
	jsr	CODE_C3CA98			; in unit783.asm
	move.b	#$02, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7E98).l, d0		; LDA.l $7EFE98
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	#$08, d0
	jsr	CODE_C03C3C
	LDW	(W+$1DFC).w, d0			; REP #$21 : LDA $1DFC : ADC #$009E
	addi.w	#$009E, d0
	STWB	d0, $05(a5), $06(a5)
	LDW	(W+$1E00).w, d0			; SEC : LDA $1E00 : SBC #$0020
	subi.w	#$0020, d0
	STWB	d0, $08(a5), $09(a5)
	clr.b	$18(a5)				; STZ $18 (16-bit)
	clr.b	$19(a5)
	clr.b	$1A(a5)				; STZ $1A (16-bit)
	clr.b	$1B(a5)
	move.b	#$40, d0			; SEP #$20
	move.b	d0, $1C(a5)
CODE_C3CCD5:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3CCDA_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3CCDA_68k:
	dc.l	CODE_C3CCDE
	dc.l	CODE_C3CD18

CODE_C3CCDE:
	LDW	(W+$1E00).w, d0			; REP #$21 : LDA $1E00 : ADC #$00A8
	addi.w	#$00A8, d0
	LDWB	$08(a5), $09(a5), d3
	cmp.w	d3, d0				; CMP $08 : SEP #$20 : BCS
	bhs.s	CODE_C3CD0B
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	(W+$0BE9).w
	move.b	#$11, d0
	jsr	CODE_C031DA
	move.w	#$0400, d0			; REP #$20
	STWB	d0, $1A(a5), $1B(a5)
	move.w	#$FF00, d0
	STWB	d0, $18(a5), $19(a5)
	move.b	#$40, d0			; SEP #$20
	move.b	d0, $1C(a5)
CODE_C3CD0B:
	jsr	CODE_C102A9
	jsr	CODE_C17F46
	jsr	CODE_C03C9E
	rts

CODE_C3CD18:
	jsr	CODE_C100F0
	bcc.s	CODE_C3CD23
	jsr	CODE_C108EF
	rts

CODE_C3CD23:
	jsr	CODE_C102A9
	jsr	CODE_C03C9E
	rts

CODE_C3CD2C:
	tst.b	$01(a5)
	bne.s	CODE_C3CD4B
	addq.b	#1, $01(a5)
	LDWB	$02(a5), $03(a5), d1		; REP #$10 : LDX $02
	lea	(W).w, a0
	move.b	$15(a0,d1.w), d0
	move.b	d0, $15(a5)
	move.b	$12(a0,d1.w), d0
	move.b	d0, $12(a5)
	move.b	#$08, d0
	move.b	d0, $0F(a5)
	move.b	#$16, d0
	jsr	CODE_C03C3C
	rts

CODE_C3CD4B:
	LDWB	$02(a5), $03(a5), d1		; REP #$30 : LDX $02
	lea	(W).w, a0
	move.b	5(a0,d1.w), $05(a5)		; LDA $0005,x : STA $05
	move.b	6(a0,d1.w), $06(a5)
	move.b	8(a0,d1.w), $08(a5)		; LDA $0008,x : STA $08
	move.b	9(a0,d1.w), $09(a5)
	move.b	1(a0,d1.w), d0			; SEP #$20 : LDA $0001,x
	cmpi.b	#$1C, d0
	beq.s	CODE_C3CD74
	move.b	$14(a0,d1.w), d0
	andi.b	#$70, d0
	ori.b	#$0E, d0
	move.b	d0, $14(a5)
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

CODE_C3CD74:
	jsr	CODE_C108EF
	rts

CODE_C3CD79:
	moveq	#0, d1
	move.b	$0B(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3CD7E_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3CD7E_68k:
	dc.l	CODE_C3CD84
	dc.l	CODE_C3CDE6
	dc.l	CODE_C3CE26

CODE_C3CD84:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3CD89_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3CD89_68k:
	dc.l	CODE_C3CDC4
	dc.l	CODE_C3CDC7

CODE_C3CD8D:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$6A, d0
	move.b	d0, $12(a5)
	moveq	#0, d1
	move.b	$1F(a5), d1
	lea	(DATA_80D15C).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D6A).l, d0		; LDA.l $7EFD6A
	move.b	d0, $15(a5)
	move.b	$14(a5), d0
	andi.b	#$40, d0
	move.b	d0, (W+$0000).w
	move.b	(WRAM7E+$7E6A).l, d0		; LDA.l $7EFE6A
	andi.b	#$81, d0
	or.b	(W+$0000).w, d0
	lea	(DATA_80D160).l, a0
	or.b	(a0,d1.w), d0
	move.b	d0, $14(a5)
	lea	(DATA_80D168).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $0C(a5)
	lea	(DATA_80D164).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
	rts

CODE_C3CDC4:
	bsr.s	CODE_C3CD8D
CODE_C3CDC7:
	move.b	$1F(a5), d0
	cmpi.b	#$03, d0
	bne.s	CODE_C3CDD4
	tst.b	(W+$0BEC).w			; BIT $0BEC : BMI
	bmi.s	CODE_C3CDD8
	bra.s	CODE_C3CDDD

CODE_C3CDD4:
	subq.b	#1, $0C(a5)
	bne.s	CODE_C3CDDD
CODE_C3CDD8:
	jsr	CODE_C108EF
	rts

CODE_C3CDDD:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

CODE_C3CDE6:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3CDEB_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3CDEB_68k:
	dc.l	CODE_C3CDEF
	dc.l	CODE_C3CDF2

CODE_C3CDEF:
	bsr.w	CODE_C3CD8D
CODE_C3CDF2:
	andi.b	#$BF, $14(a5)			; LDA #$40 : TRB $14
	LDWB	$1D(a5), $1E(a5), d1		; REP #$30 : LDX $1D (odd)
	lea	(W).w, a0
	move.b	5(a0,d1.w), $05(a5)		; LDA $0005,x : STA $05
	move.b	6(a0,d1.w), $06(a5)
	move.b	8(a0,d1.w), $08(a5)		; LDA $0008,x : STA $08
	move.b	9(a0,d1.w), $09(a5)
	move.b	$14(a0,d1.w), d0		; SEP #$20 : LDA $0014,x
	andi.b	#$40, d0
	or.b	d0, $14(a5)			; TSB $14
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	tst.b	(W+$0BEB).w
	beq.s	CODE_C3CE18
	jsr	CODE_C03C17
CODE_C3CE18:
	jsr	CODE_C03C9E
	tst.b	(W+$0BEC).w			; BIT $0BEC : BPL
	bpl.s	CODE_C3CE25
	jsr	CODE_C108EF
CODE_C3CE25:
	rts

CODE_C3CE26:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3CE2C_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts

DATA_C3CE2C_68k:
	dc.l	CODE_C3CE34
	dc.l	CODE_C3CE89
	dc.l	CODE_C3CEFE
	dc.l	CODE_C3CF56

CODE_C3CE34:
	move.b	#$02, d0
	moveq	#$04, d1
	jsr	CODE_C0266F
	jsr	CODE_C3CF6D			; in unit785.asm
	tst.b	$03(a5)
	bne.s	CODE_C3CE59
	addq.b	#1, (W+$0C2F).w
	move.b	#$60, d0
	move.b	d0, $19(a5)
	move.b	#$F2, d0
	jsr	CODE_C031B7
	move.b	#$20, d0
	move.b	d0, $18(a5)
	addq.b	#1, $03(a5)
	clr.b	$1D(a5)
	rts

CODE_C3CE59:
	subq.b	#1, $19(a5)
	bne.s	CODE_C3CE88
	move.b	$18(a5), d0
	lsr.b	#1, d0
	move.b	d0, $19(a5)
	move.w	#$003F, d0			; REP #$20
	STW	d0, (W+$000C).w
	STW	d0, (W+$000E).w
	jsr	CODE_C10148			; SEP #$20
	jsr	CODE_D8E082
	subq.b	#1, $18(a5)
	move.b	$18(a5), d0
	cmpi.b	#$08, d0
	bne.s	CODE_C3CE88
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C3CE88:
	rts
