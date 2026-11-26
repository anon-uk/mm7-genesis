; ---------------------------------------------------------------------------
; unit863: Bank $D8 boss state routines (CODE_D8C33B..CODE_D8C59D).
; DB = $80, D = object slot (a5), A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_D8C33B:
	jsr	CODE_C1028F
	btst	#6, $14(a5)			; BIT $14 : BVC
	beq.s	CODE_D8C349
	move.b	$19(a5), d0
	bmi.s	CODE_D8C34D
	bra.s	CODE_D8C355

CODE_D8C349:
	move.b	$19(a5), d0
	bmi.s	CODE_D8C355
CODE_D8C34D:
	clr.b	$18(a5)				; REP #$20 : STZ $18 : STZ $1D : SEP #$20
	clr.b	$19(a5)
	clr.b	$1D(a5)
	clr.b	$1E(a5)
CODE_D8C355:
	LDWB	$3E(a5), $3F(a5), d1		; REP #$10 : LDX $3E
	lea	(W).w, a0
	move.b	$02(a0,d1.w), d0
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	tst.b	d0				; BNE
	bne.s	CODE_D8C367
	move.b	#$08, d0
	move.b	d0, $33(a5)
	jmp	CODE_D8CC71

CODE_D8C367:
	rts

CODE_D8C368:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8C36D_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_D8C36D_68k:
	dc.l	CODE_D8C373
	dc.l	CODE_D8C39D
	dc.l	CODE_D8C3B1

CODE_D8C373:
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 : CMP $38 : SEP #$20 : BCC
	LDWB	$38(a5), $39(a5), d3
	cmp.w	d3, d0
	blo.s	CODE_D8C382
	move.b	#$04, d0
	move.b	d0, $03(a5)
	rts

CODE_D8C382:
	move.b	#$0C, d0
	jsr	CODE_C03C3C
	move.w	#$0180, d0			; BIT $14 : REP #$20 : LDA #$0180 : BVC
	btst	#6, $14(a5)
	beq.s	CODE_D8C394
	move.w	#$FE80, d0
CODE_D8C394:
	STWB	d0, $18(a5), $19(a5)		; STA $18 : SEP #$20
	move.b	#$02, d0
	move.b	d0, $03(a5)
	rts

CODE_D8C39D:
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 : CMP $38 : SEP #$20 : BCC
	LDWB	$38(a5), $39(a5), d3
	cmp.w	d3, d0
	blo.s	CODE_D8C3AC
	move.b	#$04, d0
	move.b	d0, $03(a5)
	rts

CODE_D8C3AC:
	jsr	CODE_C10257
	rts

CODE_D8C3B1:
	move.b	#$08, d0
	jsr	CODE_C03C3C
	move.b	#$04, d0
	move.b	d0, $33(a5)
	jsr	CODE_C1023D
	andi.b	#$01, d0
	beq.s	CODE_D8C3D9
	LDWB	$3E(a5), $3F(a5), d1		; REP #$10 : LDX $3E
	lea	(W).w, a0
	move.b	$0D(a0,d1.w), d0
	bne.s	CODE_D8C3D9
	move.b	#$01, d0
	move.b	d0, $0D(a0,d1.w)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	#$0A, d0
	move.b	d0, $33(a5)
	bra.s	CODE_D8C3E0

CODE_D8C3D9:
	lea	(W).w, a0			; REP #$10 : STZ $000D,x : SEP #$10
	clr.b	$0D(a0,d1.w)
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
CODE_D8C3E0:
	jmp	CODE_D8CC71

CODE_D8C3E3:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8C3E8_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_D8C3E8_68k:
	dc.l	CODE_D8C3F6
	dc.l	CODE_D8C411
	dc.l	CODE_D8C42D
	dc.l	CODE_D8C431
	dc.l	CODE_D8C4E6
	dc.l	CODE_D8C50B
	dc.l	CODE_D8C52A

CODE_D8C3F6:
	LDWB	$3E(a5), $3F(a5), d1		; REP #$10 : LDX $3E
	lea	(W).w, a0
	move.b	#$06, d0
	move.b	d0, $02(a0,d1.w)
	clr.b	$03(a0,d1.w)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$FF, d0
	move.b	d0, $26(a5)
	move.b	#$3C, d0
	move.b	d0, $34(a5)
	rts

CODE_D8C411:
	subq.b	#1, $34(a5)
	bne.s	CODE_D8C42C
	move.b	#$04, d0
	move.b	d0, $03(a5)
	LDWB	$3E(a5), $3F(a5), d1		; REP #$10 : LDX $3E
	lea	(W).w, a0
	move.b	#$06, d0
	move.b	d0, $02(a0,d1.w)
	move.b	#$04, d0
	move.b	d0, $03(a0,d1.w)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	jsr	CODE_D8CD4E
CODE_D8C42C:
	rts

CODE_D8C42D:
	jsr	CODE_D8C293
	rts

CODE_D8C431:
	move.b	$26(a5), d0
	bne.s	CODE_D8C43B
	jsr	CODE_D8CDEF
	bra	CODE_D8C535

CODE_D8C43B:
	move.b	(W+$00D2).w, d0
	andi.b	#$03, d0
	cmpi.b	#$03, d0
	bne.s	CODE_D8C447
	jsr	CODE_D8CE01
CODE_D8C447:
	subq.b	#1, $26(a5)
	move.b	(W+$0BCA).w, d0
	or.b	(W+$0C2F).w, d0
	bne.s	CODE_D8C4C1
	move.w	#$BF1B, d1			; REP #$10 : LDX #DATA_80BF1B : STX $23
	STWB	d1, $23(a5), $24(a5)
	move.w	#$0C00, d1			; LDX #$0C00
	jsr	CODE_C30371
	move	sr, d7				; preserve carry across SEP #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move	d7, ccr
	bcc.s	CODE_D8C4C1
	jsr	CODE_C30BBE
	move.b	#$0A, d0
	move.b	d0, $03(a5)
	LDWB	$3E(a5), $3F(a5), d1		; REP #$10 : LDX $3E
	lea	(W).w, a0
	move.b	#$06, d0
	move.b	d0, $03(a0,d1.w)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	jsr	CODE_D8CDEF
	move.w	#$BED6, d0			; REP #$20 : LDA #DATA_80BED6 : STA $23 : SEP #$20
	STWB	d0, $23(a5), $24(a5)
	jsr	CODE_C1028F
	jsr	CODE_C10301
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0	; REP #$21 : LDA $1DC5 (odd) : ADC #$0060 : CMP $05 : SEP #$20 : BCS
	addi.w	#$0060, d0
	LDWB	$05(a5), $06(a5), d3
	cmp.w	d3, d0
	bhs.s	CODE_D8C49E
	move.b	$25(a5), d0
	btst	#2, d0				; BIT #$04 : BEQ
	beq.s	CODE_D8C4AE
CODE_D8C49E:
	move.b	#$08, d0
	move.b	d0, $03(a5)
	move.b	#$00, d0
	move.b	d0, $18(a5)
	move.b	#$01, d0
	move.b	d0, $19(a5)
	move.b	#$20, d0
	move.b	d0, $34(a5)
CODE_D8C4AE:
	move.b	#$0C, d0
	moveq	#0, d1
	move.b	$03(a5), d1
	cmpi.b	#$08, d1
	beq.s	CODE_D8C4BC
	move.b	#$3C, d0
	move.b	d0, $34(a5)
	move.b	#$00, d0
CODE_D8C4BC:
	jsr	CODE_C03C3C
	rts

CODE_D8C4C1:
	jsr	CODE_C1028F
	move.w	#$BED6, d0			; REP #$20 : LDA #DATA_80BED6 : STA $23 : SEP #$20
	STWB	d0, $23(a5), $24(a5)
	jsr	CODE_C10301
	move.b	$25(a5), d0
	andi.b	#$0C, d0			; BIT #$0C : BEQ
	beq.s	CODE_D8C4E5
	lea	(W).w, a0			; REP #$10 : STZ $000D,x : SEP #$10
	clr.b	$0D(a0,d1.w)
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	jsr	CODE_D8CDEF
	bra.s	CODE_D8C535

CODE_D8C4E5:
	rts

CODE_D8C4E6:
	jsr	CODE_C10257
	LDWB	(W+$0C05).w, (W+$0C06).w, d0	; REP #$20 : LDA $0C05 (odd) : CLC : ADC #$0001 : STA $0C05 : SEP #$20
	addq.w	#1, d0
	STWB	d0, (W+$0C05).w, (W+$0C06).w
	subq.b	#1, $34(a5)
	bne.s	CODE_D8C50A
	move.b	#$0A, d0
	move.b	d0, $03(a5)
	move.b	#$14, d0
	move.b	d0, $34(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
CODE_D8C50A:
	rts

CODE_D8C50B:
	subq.b	#1, $34(a5)
	bne.s	CODE_D8C529
	LDWB	$3E(a5), $3F(a5), d1		; REP #$10 : LDX $3E
	lea	(W).w, a0
	move.b	#$0A, d0
	move.b	d0, $03(a0,d1.w)
	move.b	#$06, d0
	move.b	d0, $02(a0,d1.w)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	#$0C, d0
	move.b	d0, $03(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
CODE_D8C529:
	rts

CODE_D8C52A:
	LDWB	$3E(a5), $3F(a5), d1		; REP #$10 : LDX $3E
	lea	(W).w, a0
	move.b	$02(a0,d1.w), d0
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	tst.b	d0				; BNE
	bne.s	CODE_D8C548
CODE_D8C535:
	LDWB	$3E(a5), $3F(a5), d1		; REP #$10 : LDX $3E
	lea	(W).w, a0
	clr.b	$02(a0,d1.w)
	clr.b	$03(a0,d1.w)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	#$08, d0
	move.b	d0, $33(a5)
	jmp	CODE_D8CC71

CODE_D8C548:
	rts

CODE_D8C549:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8C54E_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_D8C54E_68k:
	dc.l	CODE_D8C552
	dc.l	CODE_D8C58C

CODE_D8C552:
	move.b	#$01, d0
	jsr	CODE_C03C3C
	move.b	#$10, d0
	move.b	d0, $34(a5)
	move.b	#$02, d0
	move.b	d0, $03(a5)
	clr.b	$37(a5)
	LDWB	$3E(a5), $3F(a5), d1		; REP #$10 : LDX $3E
	lea	(W).w, a0
	move.b	#$04, d0
	move.b	d0, $01(a0,d1.w)
	clr.b	$02(a0,d1.w)
	move.b	$3B(a5), d0
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	tst.b	d0				; BNE
	bne.s	CODE_D8C58B
	move.b	$2E(a5), d0
	subq.b	#4, d0				; SEC : SBC #$04 : BPL
	bpl.s	CODE_D8C57D
	move.b	#$00, d0
CODE_D8C57D:
	move.b	d0, $2E(a5)
	beq.s	CODE_D8C585
	move.b	#$78, d0
	move.b	d0, $3B(a5)
CODE_D8C585:
	move.b	#$19, d0
	jsr	CODE_C031DA
CODE_D8C58B:
	rts

CODE_D8C58C:
	subq.b	#1, $34(a5)
	bne.s	CODE_D8C59D
	move.b	#$01, d0
	move.b	d0, $34(a5)
	clr.b	$37(a5)
	move.b	#$08, d0
	move.b	d0, $33(a5)
	jmp	CODE_D8CC75

CODE_D8C59D:
	rts
