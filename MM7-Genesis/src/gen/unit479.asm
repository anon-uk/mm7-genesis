; ---------------------------------------------------------------------------
; unit479: Bank $C1 upper routines (CODE_C160E0..CODE_C16383).
; Skips CODE_C1624C..CODE_C162B2 (already ported in unit151).
; DB = $80, D = current object (a5) unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C160E0 ------------------------------------------------------------
; A8 X8 on entry.
CODE_C160E0:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C160F5_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	move.b	$0E(a5), d0
	bne	CODE_C160F4
	jmp	CODE_C14F49

CODE_C160F4:
	rts

DATA_C160F5_68k:
	dc.l	CODE_C160FB
	dc.l	CODE_C16125
	dc.l	CODE_C1617B

; -- CODE_C160FB ------------------------------------------------------------
CODE_C160FB:
	jsr	CODE_C14FCD
	move.b	#$04, d0
	move.b	d0, $38(a5)
	jsr	CODE_C03C3C
	move.b	#$40, $1C(a5)
	clr.b	$3A(a5)
	move.b	#$B4, $39(a5)
	; REP #$30
	moveq	#0, d0
	move.b	$0B(a5), d0
	bne	CODE_C1611F
	move.w	#$9F82, d0			; LDA #DATA_809F82
	jsr	CODE_C15055
CODE_C1611F:
	move.w	#$A6AA, d0			; LDA #DATA_80A6AA
	STWB	d0, $23(a5), $24(a5)
	rts

; -- CODE_C16125 ------------------------------------------------------------
CODE_C16125:
	; REP #$20
	btst	#7, $1B(a5)			; BIT $1A (16-bit LE) : BPL
	beq	CODE_C16134
	move.w	#$FB00, d0
	LDWB	$1A(a5), $1B(a5), d3
	cmp.w	d3, d0				; CMP $1A : BCC
	blo	CODE_C16134
	STWB	d0, $1A(a5), $1B(a5)
CODE_C16134:
	; SEP #$20
	move.b	$36(a5), d0
	bne	CODE_C1613E
	subq.b	#1, $39(a5)
	bne	CODE_C16152
CODE_C1613E:
	addq.b	#2, $01(a5)			; INC $01 : INC $01
	clr.b	$2F(a5)
	move.b	#$B3, $23(a5)			; #DATA_80A6B3
	move.b	#$A6, $24(a5)
	move.b	#$1C, d0
	jsr	CODE_C031DA
CODE_C16152:
	move.b	$39(a5), d0
	cmpi.b	#$1E, d0
	bne	CODE_C1615A
	addq.b	#1, $3A(a5)
CODE_C1615A:
	jsr	CODE_C102A9
	jsr	CODE_C10301
	moveq	#$03, d1
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_C1616C
	moveq	#$05, d1
CODE_C1616C:
	move.b	d1, d0
	add.b	$3A(a5), d0
	cmp.b	$38(a5), d0
	beq	CODE_C1617A
	move.b	d0, $38(a5)
	jsr	CODE_C03C3C
CODE_C1617A:
	rts

; -- CODE_C1617B ------------------------------------------------------------
CODE_C1617B:
	moveq	#$06, d2
CODE_C1617D:
	jsr	CODE_C10854			; returns A8 X16
	bne	CODE_C161A3
	lea	(W).w, a0
	adda.w	d1, a0
	addq.b	#1, (a0)			; INC $0000,x (A8)
	move.b	#$09, $0A(a0)
	lea	DATA_80A5CE, a1
	move.b	(a1,d2.w), $0B(a0)
	clr.b	1(a0)
	; REP #$30
	LDWB	$05(a5), $06(a5), d0
	STWB	d0, 5(a0), 6(a0)
	LDWB	$08(a5), $09(a5), d0
	STWB	d0, 8(a0), 9(a0)
	subq.w	#1, d2
	bne	CODE_C1617D
CODE_C161A3:
	jmp	CODE_C14F49

; -- CODE_C161A6 ------------------------------------------------------------
; A8 X8 on entry.
CODE_C161A6:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C161AB_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C161AB_68k:
	dc.l	CODE_C161AF
	dc.l	CODE_C161C0

; -- CODE_C161AF ------------------------------------------------------------
CODE_C161AF:
	jsr	CODE_C14FCD
	clr.b	$2F(a5)
	clr.b	$38(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	clr.b	$18(a5)
	clr.b	$19(a5)
	; fallthrough to CODE_C161C0

; -- CODE_C161C0 ------------------------------------------------------------
CODE_C161C0:
	move.b	$38(a5), d0
	bne	CODE_C161F0
	move.b	$36(a5), d0
	move.b	d0, d3
	andi.b	#$81, d3			; BIT #$81 : BEQ
	beq	CODE_C161F0
	move.b	d0, $38(a5)
	jsr	CODE_C10854			; returns A8 X16
	bne	CODE_C161EE
	lea	(W).w, a0
	adda.w	d1, a0
	addq.b	#1, (a0)			; INC $0000,x (A8)
	move.b	#$0A, $0A(a0)
	clr.b	1(a0)
	move.b	$14(a5), $14(a0)
	; REP #$20
	LDWB	$32(a5), $33(a5), d0
	STWB	d0, 5(a0), 6(a0)
	LDWB	$34(a5), $35(a5), d0
	STWB	d0, 8(a0), 9(a0)
CODE_C161EE:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
CODE_C161F0:
	clr.b	$2F(a5)
	clr.b	$36(a5)
	andi.b	#$BF, $14(a5)			; LDA #$40 : TRB $14
	move.b	(W+$0C14).w, d0
	andi.b	#$40, d0
	or.b	d0, $14(a5)			; TSB $14
	; REP #$21
	moveq	#0, d0
	move.b	$19(a5), d0
	addq.w	#2, d0				; CLC : ADC #$0002 (C=0)
	btst	#6, (W+$0C14).w			; BIT $0C13 (16-bit LE) : BVS
	bne	CODE_C16213
	neg.w	d0				; EOR #$FFFF : INC
CODE_C16213:
	LDWB	(W+$0C05).w, (W+$0C06).w, d3
	add.w	d3, d0				; ADC $0C05 (C=0)
	STWB	d0, $05(a5), $06(a5)
	LDW	(W+$0C08).w, d0
	addq.w	#1, d0
	STWB	d0, $08(a5), $09(a5)
	LDWB	$18(a5), $19(a5), d0
	addi.w	#$0240, d0
	STWB	d0, $18(a5), $19(a5)
	moveq	#0, d0
	move.b	$17(a5), d0
	andi.w	#$000F, d0
	lsl.w	#2, d0
	addi.w	#$A6B7, d0			; ADC #DATA_80A6B7 (C=0)
	STWB	d0, $23(a5), $24(a5)
	; SEP #$20
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	tst.b	$17(a5)
	bpl	CODE_C1624B
	subq.b	#1, (W+$0BC8).w
	jsr	CODE_C108EF
CODE_C1624B:
	rts

; (CODE_C1624C..CODE_C162B2 already ported in unit151.asm)

; -- CODE_C162B9 ------------------------------------------------------------
; A8 X8 on entry.
CODE_C162B9:
	moveq	#0, d1
	move.b	$02(a5), d1
	bne	CODE_C162F4
	ori.b	#$04, $14(a5)			; LDA #$04 : TSB $14
	move.b	#$54, $12(a5)
	move.b	#$20, $15(a5)
	; REP #$20 (A16, X8!)
	LDWB	$0B(a5), $0C(a5), d0
	moveq	#0, d2
	move.b	d0, d2				; TAY (X8)
	add.w	d0, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX (X8)
	lea	DATA_80A6D5, a0
	LDWB	(a0,d1.w), 1(a0,d1.w), d0
	STWB	d0, $1E(a5), $1F(a5)
	clr.w	$1C(a5)
	; SEP #$20
	lea	DATA_80A6DC+1, a0
	move.b	(a0,d2.w), $02(a5)
	move.b	#$01, $03(a5)
	move.b	#$01, $0B(a5)
	move.b	#$28, $0C(a5)
	move.b	#$38, $0D(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
CODE_C162F4:
	; REP #$20 (A16, X8)
	LDWB	(W+$0C05).w, (W+$0C06).w, d0
	STWB	d0, $05(a5), $06(a5)
	LDW	(W+$0C08).w, d0
	STWB	d0, $08(a5), $09(a5)
	LDWB	$0B(a5), $0C(a5), d0
	andi.w	#$FF00, d0
	cmpi.w	#$1C00, d0			; CMP #$1C00 : BCC
	blo	CODE_C1630C
	LDWB	$0C(a5), $0D(a5), d3		; DEC $0C (16-bit LE)
	subq.w	#1, d3
	STWB	d3, $0C(a5), $0D(a5)
CODE_C1630C:
	STW	d0, (W+$0008).w
	LDWB	$0C(a5), $0D(a5), d0
	andi.w	#$FF00, d0
	cmpi.w	#$0400, d0			; CMP #$0400 : BCC
	blo	CODE_C1631B
	LDWB	$0D(a5), $0E(a5), d3		; DEC $0D (16-bit LE, odd)
	subq.w	#1, d3
	STWB	d3, $0D(a5), $0E(a5)
CODE_C1631B:
	STW	d0, (W+$000A).w
	moveq	#0, d0
	move.b	$0B(a5), d0
	cmpi.w	#$0008, d0			; CMP #$0008 : BCS
	bhs	CODE_C1632A
	LDWB	$0B(a5), $0C(a5), d3		; INC $0B (16-bit LE, odd)
	addq.w	#1, d3
	STWB	d3, $0B(a5), $0C(a5)
CODE_C1632A:
	LDWB	$1E(a5), $1F(a5), d3
	add.w	d3, d0
	cmpi.w	#$0168, d0			; CMP #$0168 : BCC
	blo	CODE_C16335
	subi.w	#$0168, d0
CODE_C16335:
	STWB	d0, $1E(a5), $1F(a5)
	STW	d0, (W+$0002).w
	moveq	#0, d0
	move.b	$03(a5), d0
	cmpi.w	#$0010, d0			; CMP #$0010 : BCS
	bhs	CODE_C16346
	LDWB	$03(a5), $04(a5), d3		; INC $03 (16-bit LE, odd)
	addq.w	#1, d3
	STWB	d3, $03(a5), $04(a5)
CODE_C16346:
	LDWB	$1C(a5), $1D(a5), d3
	add.w	d3, d0
	cmpi.w	#$0168, d0			; CMP #$0168 : BCC
	blo	CODE_C16351
	subi.w	#$0168, d0
CODE_C16351:
	STWB	d0, $1C(a5), $1D(a5)
	STW	d0, (W+$0000).w
	LDWB	$1C(a5), $1D(a5), d0
	clr.b	$0F(a5)				; SEP #$20 : STZ $0F (before branch)
	cmpi.w	#$00B4, d0			; CMP #$00B4 : BCS
	bhs	CODE_C16365_ge
	move.b	#$00, d0
	bra	CODE_C16365
CODE_C16365_ge:
	move.b	#$08, d0
CODE_C16365:
	move.b	$02(a5), d3
	eor.b	d3, d0
	andi.b	#$7F, d0
	move.b	d0, $0F(a5)
	jsr	CODE_C16384
	jsr	CODE_C102CD
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	move.b	(W+$0C5F).w, d0
	bne	CODE_C16383
	jsr	CODE_C108EF
CODE_C16383:
	rts
