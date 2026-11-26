; ---------------------------------------------------------------------------
; unit210: Floating enemy continuation (CODE_C33D8E..CODE_C33E13) and
; enemy/projectile objects (CODE_C35B0E..CODE_C36A82). DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C33D8E:
	jsr	CODE_C102A9
	LDW	$08(a5), d0			; REP #$20 : LDA $08
	LDW	(W+$0BE2).w, d3
	cmp.w	d3, d0				; CMP $0BE2 : BMI
	bmi.s	CODE_C33D9E
	bsr.s	CODE_C33DDA
CODE_C33D9E:
	LDWB	$33(a5), $34(a5), d3		; DEC $33 (16-bit LE, odd)
	subq.w	#1, d3
	STWB	d3, $33(a5), $34(a5)
	tst.w	d3				; SEP #$20 : BNE
	bne.s	CODE_C33DA8
	move.b	#$80, d0
	move.b	d0, $35(a5)
CODE_C33DA8:
	rts

CODE_C33DC7:
	LDW	$08(a5), d0			; REP #$20 : LDA $08
	LDW	(W+$0BE2).w, d3
	cmp.w	d3, d0				; CMP $0BE2 : BPL
	bpl.s	CODE_C33DD5
	move.b	#$01, d0			; SEP #$20 : LDA #$01
	rts

CODE_C33DD5:
	move.b	#$00, d0			; SEP #$20 : LDA #$00
	rts

CODE_C33DDA:
	move.b	#$40, d0			; PHP : SEP #$20
	move.b	d0, $1C(a5)
	clr.b	$18(a5)
	clr.b	$19(a5)
	jsr	CODE_C1023D
	andi.b	#$0F, d0
	moveq	#0, d1
	move.b	d0, d1				; TAX
	andi.b	#$01, d0
	beq.s	CODE_C33DF6
	move.b	$14(a5), d0
	eori.b	#$40, d0
	move.b	d0, $14(a5)
CODE_C33DF6:
	LDW	$08(a5), d0			; REP #$20 : LDA $08
	STW	d0, $36(a5)
	lea	(DATA_80BC12).l, a0
	LDWB	(a0,d1.w), 1(a0,d1.w), d0	; LDA DATA_80BC12,x (16-bit LE)
	andi.w	#$0001, d0
	beq.s	CODE_C33E0B
	move.w	#$0280, d0
	STW	d0, $1A(a5)
	bra.s	CODE_C33E10

CODE_C33E0B:
	move.w	#$0400, d0
	STW	d0, $1A(a5)
CODE_C33E10:
	rts					; SEP #$20 : PLP : RTS

CODE_C35B0E:
	move.b	$0B(a5), d0
	andi.b	#$7F, d0
	moveq	#0, d1
	move.b	d0, d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C35B16_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C35B16_68k:
	dc.l	CODE_C35B1A
	dc.l	CODE_C35BEC

CODE_C35B1A:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C35B44_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	$02(a5), d0
	cmpi.b	#$02, d0
	beq.s	CODE_C35B39
	jsr	CODE_C10301
	jsr	CODE_C3054F
	beq.s	CODE_C35B39
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C35B39:
	jsr	CODE_C100F0
	bcc.s	CODE_C35B43
	jsr	CODE_C108EF
CODE_C35B43:
	rts

DATA_C35B44_68k:
	dc.l	CODE_C35B48
	dc.l	CODE_C35B8A

CODE_C35B48:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	d0, $29(a5)
	move.b	#$04, d0
	tst.b	$0B(a5)				; BIT $0B : BPL
	bpl.s	CODE_C35B56
	move.b	#$06, d0
CODE_C35B56:
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D0C).l, d0		; LDA.l $7EFD0C
	move.b	d0, $15(a5)
	move.b	#$08, d0
	move.b	d0, $12(a5)
	move.b	#$08, d0
	tst.b	$0B(a5)				; BIT $0B : BPL
	bpl.s	CODE_C35B6A
	move.b	#$09, d0
CODE_C35B6A:
	jsr	CODE_C03C3C
	clr.b	$2E(a5)
	move.b	#$02, d0
	move.b	d0, $31(a5)
	move.b	#$01, d0
	move.b	d0, $2F(a5)
	clr.b	$30(a5)
	clr.w	$1A(a5)				; REP #$20 : STZ $1A
	move.w	#$C68D, d0			; LDA #DATA_80C68D
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	clr.w	$18(a5)				; STZ $18 : SEP #$20
	clr.b	$25(a5)
	rts

CODE_C35B8A:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C35B8F_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C35B8F_68k:
	dc.l	CODE_C35B93
	dc.l	CODE_C35BC5

CODE_C35B93:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C35B9D_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C9E
	rts

DATA_C35B9D_68k:
	dc.l	CODE_C35BA1
	dc.l	CODE_C35BA9

CODE_C35BA1:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$E8, d0
	move.b	d0, $1C(a5)
CODE_C35BA9:
	jsr	CODE_C10270
	LDW	$1C(a5), d0			; REP #$21 : LDA $1C
	ori.w	#$FF00, d0
	LDW	$1A(a5), d3
	add.w	d3, d0
	STW	d0, $1A(a5)			; SEP #$20
	move.b	$25(a5), d0
	beq.s	CODE_C35BC4
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C35BC4:
	rts

CODE_C35BC5:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C35BCA_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C35BCA_68k:
	dc.l	CODE_C35BCE
	dc.l	CODE_C35BE3

CODE_C35BCE:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	jsr	CODE_C10165
	move.w	#$C689, d0			; REP #$20 : LDA #DATA_80C689
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd) : SEP #$20
	move.b	#$10, d0
	move.b	d0, $32(a5)
CODE_C35BE3:
	subq.b	#1, $32(a5)
	bne.s	CODE_C35BEB
	jsr	CODE_C108EF
CODE_C35BEB:
	rts

CODE_C35BEC:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C35C06_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C3054F
	bne.s	CODE_C35C01
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcc.s	CODE_C35C05
CODE_C35C01:
	jsr	CODE_C108EF
CODE_C35C05:
	rts

DATA_C35C06_68k:
	dc.l	CODE_C35C0A
	dc.l	CODE_C35C44

CODE_C35C0A:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D0C).l, d0		; LDA.l $7EFD0C
	move.b	d0, $15(a5)
	move.b	#$08, d0
	move.b	d0, $12(a5)
	move.b	#$07, d0
	jsr	CODE_C03C3C
	clr.b	$2E(a5)
	move.b	#$02, d0
	move.b	d0, $31(a5)
	move.b	#$01, d0
	move.b	d0, $2F(a5)
	clr.b	$30(a5)
	move.w	#$C696, d0			; REP #$20 : LDA #DATA_80C696
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	moveq	#0, d1
	move.b	$33(a5), d1
	lea	(DATA_80E893).l, a0
	LDWB	(a0,d1.w), 1(a0,d1.w), d0	; LDA DATA_80E893,x
	STW	d0, $18(a5)
	LDWB	2(a0,d1.w), 3(a0,d1.w), d0	; LDA DATA_80E893+2,x
	STW	d0, $1A(a5)			; SEP #$20
	rts

CODE_C35C44:
	jsr	CODE_C102CD
	rts

CODE_C36961:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C36975_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C9E
	clr.b	$30(a5)
	jsr	CODE_C30450
	jsr	CODE_C3054F
	rts

DATA_C36975_68k:
	dc.l	CODE_C3697B
	dc.l	CODE_C369C8
	dc.l	CODE_C369ED

CODE_C3697B:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	d0, $29(a5)
	move.b	d0, $2E(a5)
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D4C).l, d0		; LDA.l $7EFD4C
	move.b	d0, $15(a5)
	move.b	(WRAM7E+$7E4C).l, d0		; LDA.l $7EFE4C
	andi.b	#$F1, d0
	ori.b	#$28, d0
	move.b	d0, $14(a5)
	move.b	#$46, d0
	move.b	d0, $12(a5)
	move.b	#$02, d0
	move.b	d0, $31(a5)
	clr.b	$2F(a5)
	move.w	#$C7D4, d0			; REP #$21 : LDA #DATA_80C7D4
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd) : SEP #$20
	clr.b	$25(a5)
	move.b	#$0A, d0
	jsr	CODE_C03C3C
	jsr	CODE_C30000
	lsl.b	#2, d0				; ASL : ASL : TAX
	moveq	#0, d1
	move.b	d0, d1
	lea	(DATA_80E913).l, a0
	LDWB	(a0,d1.w), 1(a0,d1.w), d0	; REP #$20 : LDA DATA_80E913,x
	STW	d0, $18(a5)
	LDWB	2(a0,d1.w), 3(a0,d1.w), d0	; LDA DATA_80E913+2,x
	STW	d0, $1A(a5)			; SEP #$20
	rts

CODE_C369C8:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C369CD_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C369CD_68k:
	dc.l	CODE_C369CF

CODE_C369CF:
	move.b	$25(a5), d0
	beq.s	CODE_C369E0
	move.b	#$04, d0
	move.b	d0, $01(a5)
	bsr.s	CODE_C369F2
	move.b	#$38, d0
	jsr	CODE_C031DA
CODE_C369E0:
	jsr	CODE_C102CD
	jsr	CODE_C102CD
	jsr	CODE_C10301
	rts

CODE_C369ED:
	jsr	CODE_C108EF
	rts

CODE_C369F2:
	move.b	#$03, d0
	move.b	d0, $32(a5)
CODE_C369F6:
	jsr	CODE_C1023D
	move.b	d0, (W+$0000).w
	move.b	#$80, d0
	move.b	d0, (W+$0002).w
	clr.b	(W+$0003).w
	move.b	$32(a5), d0
	andi.b	#$01, d0
	beq.s	CODE_C36A19
	LDW	(W+$0002).w, d0			; REP #$20 : LDA $0002
	neg.w	d0				; EOR #$FFFF : INC
	STW	d0, (W+$0002).w			; SEP #$20
CODE_C36A19:
	jsr	CODE_C1023D
	andi.b	#$40, d0
	move.b	d0, (W+$0004).w
	jsr	CODE_C1023D
	andi.b	#$07, d0
	move.b	d0, $33(a5)
	jsr	CODE_C1083B
	bne	CODE_C36A7C
	lea	(W).w, a1
	move.b	#$01, d0
	move.b	d0, (a1,d1.w)
	move.b	#$14, d0
	move.b	d0, $0A(a1,d1.w)
	move.b	#$08, d0
	move.b	d0, $0B(a1,d1.w)
	move.b	(W+$0004).w, d0
	move.b	d0, $14(a1,d1.w)
	move.b	$33(a5), d0
	move.b	d0, $0C(a1,d1.w)
	clr.b	$0D(a1,d1.w)
	move.b	#$40, d0
	move.b	d0, $1C(a1,d1.w)
	move.b	(W+$0004).w, d0
	move.b	d0, $14(a1,d1.w)
	move.b	(W+$0000).w, d0
	move.b	d0, $1A(a1,d1.w)
	andi.b	#$03, d0
	moveq	#0, d2
	move.b	d0, d2				; TAY
	lea	(DATA_80C7DD).l, a0
	move.b	(a0,d2.w), d0
	move.b	d0, $1B(a1,d1.w)
	LDW	(W+$0002).w, d0			; REP #$20 : LDA $0002
	STWB	d0, $18(a1,d1.w), $19(a1,d1.w)
	LDWB	$05(a5), $06(a5), d0		; LDA $05 (odd)
	STWB	d0, $05(a1,d1.w), $06(a1,d1.w)
	LDW	$08(a5), d0
	STWB	d0, $08(a1,d1.w), $09(a1,d1.w)
	clr.b	$1D(a1,d1.w)			; STZ $001D,x (16-bit)
	clr.b	$1E(a1,d1.w)
CODE_C36A7C:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	subq.b	#1, $32(a5)
	bne.s	CODE_C36A7C_loop
	jmp	CODE_C36A85
CODE_C36A7C_loop:
	bra	CODE_C369F6
