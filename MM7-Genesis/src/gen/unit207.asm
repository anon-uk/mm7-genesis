; ---------------------------------------------------------------------------
; unit207: Boss helpers (CODE_C2EB9A..CODE_C2ED4B) and breakable-block/enemy
; object (CODE_C2FDD5..CODE_C2FF32). DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C2EB9A:
	move.b	#$01, d0
	rts

CODE_C2EB9D:
	move.b	#$20, d0
	move.b	d0, $34(a5)
CODE_C2EBA1:
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	clr.b	$35(a5)
	clr.b	$3B(a5)
	clr.b	$3A(a5)
	rts

CODE_C2EBB4:
	jsr	CODE_C10893
	bne.s	CODE_C2EBFB
	lea	(W).w, a1
	addq.b	#1, (a1,d1.w)			; INC $0000,x
	move.b	#$43, d0
	move.b	d0, $0A(a1,d1.w)
	move.b	$14(a5), d0
	andi.b	#$40, d0
	move.b	d0, $14(a1,d1.w)
	move.b	(W+$0004).w, d0
	move.b	d0, $03(a1,d1.w)
	move.b	#$02, d0
	move.b	d0, $0C(a1,d1.w)
	move.b	(W+$0006).w, d0
	move.b	d0, $0D(a1,d1.w)
	move.b	(W+$0008).w, d0
	move.b	d0, $0F(a1,d1.w)
	clr.b	$29(a1,d1.w)
	clr.b	$25(a1,d1.w)
	clr.b	$0B(a1,d1.w)
	LDW	(W+$0000).w, d0			; REP #$21 : LDA $0000
	STWB	d0, $05(a1,d1.w), $06(a1,d1.w)	; STA $0005,x (odd)
	LDW	(W+$0002).w, d0
	STWB	d0, $08(a1,d1.w), $09(a1,d1.w)	; STA $0008,x
	move.l	a5, d0				; TDC
	subi.w	#$8000, d0
	STWB	d0, $32(a1,d1.w), $33(a1,d1.w)	; STA $0032,x
CODE_C2EBFB:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$51, d0
	moveq	#0, d1
	move.b	(W+$0004).w, d1
	cmpi.b	#$10, d1
	beq.s	CODE_C2EC08
	move.b	#$35, d0
CODE_C2EC08:
	jsr	CODE_C031DA
	rts

CODE_C2EC0D:
	lsr.b	#2, d0				; LSR : LSR : TAX
	moveq	#0, d1
	move.b	d0, d1
	lea	(DATA_80BA0D).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, (W+$0000).w
	move.b	$14(a5), d0
	andi.b	#$F1, d0
	or.b	(W+$0000).w, d0
	move.b	d0, $14(a5)
	move.b	(W+$0000).w, d0
	cmpi.b	#$0A, d0
	bne.s	CODE_C2EC2C
	move.b	#$66, d0
	jsr	CODE_C031DA
CODE_C2EC2C:
	rts

CODE_C2EC2D:
	jsr	CODE_C1083B
	bne.s	CODE_C2EC5B
	lea	(W).w, a1
	addq.b	#1, (a1,d1.w)			; INC $0000,x
	move.b	#$22, d0
	move.b	d0, $0A(a1,d1.w)
	move.b	$14(a5), d0
	andi.b	#$40, d0
	move.b	d0, $14(a1,d1.w)
	move.b	(W+$0008).w, d0
	move.b	d0, $0B(a1,d1.w)
	LDWB	$05(a5), $06(a5), d0		; REP #$21 : LDA $05 (odd)
	LDW	(W+$000A).w, d3
	add.w	d3, d0
	STWB	d0, $05(a1,d1.w), $06(a1,d1.w)	; STA $0005,x
	LDW	$08(a5), d0
	LDW	(W+$000C).w, d3
	add.w	d3, d0
	STWB	d0, $08(a1,d1.w), $09(a1,d1.w)	; STA $0008,x
CODE_C2EC5B:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_C2EC5E:
	move.b	$3A(a5), d0
	beq.s	CODE_C2EC97
	move.b	(W+$00BE).w, d0
	cmpi.b	#$0C, d0
	beq.s	CODE_C2EC76
	addq.b	#1, (W+$00BE).w
	addq.b	#1, (W+$00BF).w
	move.b	(W+$00BE).w, d0
	lsr.b	#1, d0
	move.b	d0, (W+$00C0).w
CODE_C2EC76:
	move.b	#$A3, d0
	move.b	d0, (W+$00BD).w
	move.w	#$01C0, d0			; REP #$20 : LDA #$01C0
	moveq	#0, d1
	move.b	$39(a5), d1
	beq.s	CODE_C2EC87
	move.w	#$FE40, d0
CODE_C2EC87:
	STW	d0, (W+$0000).w			; STA $0000 : SEP #$20
	jsr	CODE_C30DB7
	bcs.s	CODE_C2EC97
	move.b	#$80, d0
	or.b	d0, (W+$0C4F).w			; TSB $0C4F
CODE_C2EC97:
	rts

CODE_C2ECF2:
	move.b	(W+$00BD).w, d0
	move.b	d0, $3C(a5)
	move.b	#$23, d0
	move.b	d0, (W+$00BD).w
	move.b	#$1F, d0
	move.b	d0, (W+$00BE).w
	move.b	d0, (W+$00BF).w
	move.b	d0, (W+$00C0).w
	move.b	#$66, d0
	jsr	CODE_C031DA
	rts

CODE_C2ED1E:
	move.b	$02(a5), d0
	cmpi.b	#$04, d0
	bne.s	CODE_C2ED3D
	move.b	$3B(a5), d0
	cmpi.b	#$03, d0
	beq.s	CODE_C2ED3D
	move.b	#$A3, d0
	move.b	d0, (W+$00BD).w
	move.b	#$06, d0
	move.b	d0, (W+$00BE).w
	move.b	d0, (W+$00BF).w
	move.b	#$03, d0
	move.b	d0, (W+$00C0).w
	rts

CODE_C2ED3D:
	move.b	$3C(a5), d0
	move.b	d0, (W+$00BD).w
	clr.b	(W+$00BE).w
	clr.b	(W+$00BF).w
	clr.b	(W+$00C0).w
	rts

CODE_C2FDD5:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2FDDA_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C2FDDA_68k:
	dc.l	CODE_C2FDDE
	dc.l	CODE_C2FE15

CODE_C2FDDE:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D5B).l, d0		; LDA.l $7EFD5B
	move.b	d0, $15(a5)
	move.b	(WRAM7E+$7E5B).l, d0		; LDA.l $7EFE5B
	andi.b	#$F1, d0
	ori.b	#$2A, d0
	move.b	d0, $14(a5)
	move.b	#$56, d0
	move.b	d0, $12(a5)
	clr.b	$2E(a5)
	move.b	#$02, d0
	move.b	d0, $31(a5)
	move.b	#$01, d0
	move.b	d0, $2F(a5)
	clr.b	$30(a5)
	clr.b	$29(a5)
	clr.w	$18(a5)				; REP #$20 : STZ $18
	clr.w	$1A(a5)				; STZ $1A
	move.w	#$BC26, d0			; LDA #DATA_80BC26
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd) : SEP #$20
CODE_C2FE15:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2FE1B_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts

DATA_C2FE1B_68k:
	dc.l	CODE_C2FE21
	dc.l	CODE_C2FE4B
	dc.l	CODE_C2FEB2

CODE_C2FE21:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2FE26_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C2FE26_68k:
	dc.l	CODE_C2FE2A
	dc.l	CODE_C2FE38

CODE_C2FE2A:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	move.b	#$30, d0
	move.b	d0, $32(a5)
CODE_C2FE38:
	subq.b	#1, $32(a5)
	bne.s	CODE_C2FE42
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C2FE42:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

CODE_C2FE4B:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2FE5E_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10301
	jsr	CODE_C3054F
	beq.s	CODE_C2FE5D
	bra.s	CODE_C2FE89

CODE_C2FE5D:
	rts

DATA_C2FE5E_68k:
	dc.l	CODE_C2FE62
	dc.l	CODE_C2FE7F

CODE_C2FE62:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	d0, $29(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
	move.w	#$0000, d0			; REP #$20 : LDA #$0000
	STW	d0, $1A(a5)
	clr.w	$18(a5)				; STZ $18 : SEP #$20
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	clr.b	$25(a5)
CODE_C2FE7F:
	jsr	CODE_C102A9
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq.s	CODE_C2FEAD
CODE_C2FE89:
	move.b	#$03, d0
	move.b	d0, $0C(a5)
CODE_C2FE8D:
	jsr	CODE_C3B859
	subq.b	#1, $0C(a5)
	bne.s	CODE_C2FE8D
	move.b	#$37, d0
	jsr	CODE_C031DA
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 (odd)
	STW	d0, $34(a5)
	LDW	$08(a5), d0
	STW	d0, $36(a5)			; SEP #$20
CODE_C2FEAD:
	jsr	CODE_C03C9E
	rts

CODE_C2FEB2:
	move.b	#$10, d0
	move.b	d0, $28(a5)
	move.b	#$08, d0
	move.b	d0, $27(a5)
	jsr	CODE_C106D4
	cmpi.b	#$38, d0
	bne.s	CODE_C2FEEA
	LDWB	$05(a5), $06(a5), d0		; REP #$31 : LDA $05 (odd)
	addq.w	#8, d0
	STW	d0, (W+$0000).w
	STWB	d0, $05(a5), $06(a5)
	LDW	$08(a5), d0			; CLC : LDA $08
	addi.w	#$0010, d0
	STW	d0, (W+$0002).w
	STW	d0, $08(a5)
	jsr	CODE_C02C83
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$02, d0
	move.b	d0, $32(a5)
CODE_C2FEE3:
	jsr	CODE_C2FF33
	subq.b	#1, $32(a5)
	bne.s	CODE_C2FEE3
CODE_C2FEEA:
	LDW	$34(a5), d0			; REP #$20 : LDA $34
	STWB	d0, $05(a5), $06(a5)
	LDW	$36(a5), d0
	STW	d0, $08(a5)			; SEP #$20
	move.b	#$10, d0
	move.b	d0, $28(a5)
	move.b	#$F8, d0
	move.b	d0, $27(a5)
	jsr	CODE_C106D4
	cmpi.b	#$38, d0
	bne.s	CODE_C2FF23
	LDWB	$05(a5), $06(a5), d0		; REP #$31 : LDA $05 (odd)
	addi.w	#$FFF8, d0
	STW	d0, (W+$0000).w
	STWB	d0, $05(a5), $06(a5)
	LDW	$08(a5), d0			; CLC : LDA $08
	addi.w	#$0010, d0
	STW	d0, (W+$0002).w
	STW	d0, $08(a5)
	jsr	CODE_C02C83
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
CODE_C2FF23:
	move.b	#$02, d0
	move.b	d0, $32(a5)
CODE_C2FF27:
	jsr	CODE_C2FF33
	subq.b	#1, $32(a5)
	bne.s	CODE_C2FF27
	jsr	CODE_C108EF
	rts
