; ---------------------------------------------------------------------------
; unit211: Debris return (CODE_C36A85) and Freeze/Ice/enemy projectile objects
; (CODE_C36FC3..CODE_C37483). DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C36A85:
	rts

CODE_C36FC3:
	LDW	$0C(a5), d1			; REP #$10 : LDX $0C
	lea	(W).w, a0
	move.b	$2E(a0,d1.w), d0		; LDA $002E,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	tst.b	d0				; BNE CODE_C36FD1
	bne.s	CODE_C36FD1
	bra	CODE_C37063

CODE_C36FD1:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C36FD6_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C36FD6_68k:
	dc.l	CODE_C36FDC
	dc.l	CODE_C37040
	dc.l	CODE_C37063

CODE_C36FDC:
	move.b	$02(a5), d0
	bne.s	CODE_C36FE9
	moveq	#0, d1
	move.b	$0B(a5), d1
	lea	(DATA_80C82E).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $32(a5)
	addq.b	#1, $02(a5)
CODE_C36FE9:
	move.b	#$01, d0
	move.b	d0, $2E(a5)
	move.b	#$02, d0
	move.b	d0, $31(a5)
	move.b	$32(a5), d0
	beq.s	CODE_C36FF9
	subq.b	#1, $32(a5)
	bne	CODE_C3703F
CODE_C36FF9:
	clr.b	$30(a5)
	move.b	$14(a5), d0
	andi.b	#$BF, d0
	move.b	d0, (W+$0000).w
	moveq	#0, d1
	move.b	$0B(a5), d1
	lea	(DATA_80C822).l, a0
	move.b	(a0,d1.w), d0
	or.b	(W+$0000).w, d0
	move.b	d0, $14(a5)
	clr.b	$1C(a5)
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.w	#$C826, d0			; REP #$30 : LDA #DATA_80C826
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	clr.w	$1A(a5)				; STZ $1A
	move.w	#$0200, d0
	move.w	#$0024, d1
	btst	#6, $14(a5)			; BIT $14 : BVS
	bne.s	CODE_C3702B
	move.w	#$FE00, d0
	move.w	#$FFDC, d1
CODE_C3702B:
	STW	d0, $18(a5)
	STWB	d1, $1D(a5), $1E(a5)		; STX $1D (odd)
	move.b	#$00, d0			; SEP #$20
	jsr	CODE_C03C3C
	jsr	CODE_C3054F
	jsr	CODE_C03C9E
CODE_C3703F:
	rts

CODE_C37040:
	jsr	CODE_C1028F
	move.b	#$08, d0
	move.b	d0, $28(a5)
	move.b	#$F0, d0
	jsr	CODE_C106AD
	cmpi.b	#$00, d0
	bne.s	CODE_C37056
	move.b	#$04, d0
	move.b	d0, $01(a5)
CODE_C37056:
	jsr	CODE_C3054F
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

CODE_C37063:
	jsr	CODE_C10165
	jsr	CODE_C108EF
	rts

CODE_C3725E:
	moveq	#0, d1
	move.b	$0B(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C37263_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C37263_68k:
	dc.l	CODE_C3726B
	dc.l	CODE_C3740A
	dc.l	CODE_C37491
	dc.l	CODE_C37555

CODE_C3726B:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C37270_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C37270_68k:
	dc.l	CODE_C37276
	dc.l	CODE_C37299
	dc.l	CODE_C373B6

CODE_C37276:
	jsr	CODE_C3763B
	move.w	#$0022, d0			; BIT $14 : REP #$21
	btst	#6, $14(a5)			; BVS
	bne.s	CODE_C37285
	move.w	#$FFDE, d0
CODE_C37285:
	LDWB	$05(a5), $06(a5), d3		; ADC $05 (odd)
	add.w	d3, d0
	STWB	d0, $05(a5), $06(a5)
	move.w	#$FFF6, d0			; CLC : LDA #$FFF6
	LDW	$08(a5), d3
	add.w	d3, d0
	STW	d0, $08(a5)
	move.w	#$C86F, d0			; LDA #DATA_80C86F
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd) : SEP #$20
	rts

CODE_C37299:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C372D6_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
CODE_C3729E:
	move.b	$00(a5), d0
	beq.s	CODE_C372D5
	move.b	(W+$0C2F).w, d0
	or.b	(W+$0BCA).w, d0
	bne.s	CODE_C372D5
	move.b	(W+$0C2E).w, d0
	beq.s	CODE_C372D5
	move.b	(W+$0C02).w, d0
	cmpi.b	#$38, d0
	beq.s	CODE_C372D5
	move.w	#$0C00, d1			; REP #$10 : LDX #$0C00
	jsr	CODE_C30371
	move	sr, d7				; preserve carry across SEP #$10
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move	d7, ccr
	bcc.s	CODE_C372D5
	jsr	CODE_C30A11
	move.b	#$01, d0
	jsr	CODE_C30AD3
	move.b	#$04, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	clr.b	$03(a5)
CODE_C372D5:
	rts

DATA_C372D6_68k:
	dc.l	CODE_C372DC
	dc.l	CODE_C37321
	dc.l	CODE_C37340

CODE_C372DC:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C372F8_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10301
	move.b	$25(a5), d0
	beq.s	CODE_C372EF
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C372EF:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

DATA_C372F8_68k:
	dc.l	CODE_C372FC
	dc.l	CODE_C37318

CODE_C372FC:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.w	#$0400, d0			; BIT $14 : REP #$20
	btst	#6, $14(a5)			; BVS
	bne.s	CODE_C3730C
	move.w	#$FC00, d0
CODE_C3730C:
	STW	d0, $18(a5)
	clr.b	$1D(a5)				; STZ $1D (odd)
	clr.b	$1E(a5)
	clr.w	$1A(a5)				; STZ $1A : SEP #$20
	move.b	#$08, d0
	move.b	d0, $32(a5)
CODE_C37318:
	move.b	$32(a5), d0
	bne	CODE_C3731C
CODE_C3731C:
	jsr	CODE_C10257
	rts

CODE_C37340:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C37346_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts

DATA_C37346_68k:
	dc.l	CODE_C3734C
	dc.l	CODE_C37354
	dc.l	CODE_C3738F

CODE_C3734C:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$05, d0
	move.b	d0, $32(a5)
CODE_C37354:
	jsr	CODE_C1083B
	bne.s	CODE_C37378
	lea	(W).w, a1
	move.b	#$01, d0
	move.b	d0, (a1,d1.w)
	move.b	#$25, d0
	move.b	d0, $0A(a1,d1.w)
	clr.b	$0B(a1,d1.w)
	move.b	$32(a5), d0
	move.b	d0, $0C(a1,d1.w)
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 (odd)
	STWB	d0, $05(a1,d1.w), $06(a1,d1.w)
	LDW	$08(a5), d0
	STWB	d0, $08(a1,d1.w), $09(a1,d1.w)
CODE_C37378:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	subq.b	#1, $32(a5)
	bpl.s	CODE_C37354
	move.b	#$04, d0
	move.b	d0, $03(a5)
	clr.b	$33(a5)
	move.b	#$08, d0
	move.b	d0, $32(a5)
	move.b	#$6B, d0
	jsr	CODE_C031DA
	rts

CODE_C3738F:
	moveq	#0, d1
	move.b	$33(a5), d1
	lea	(DATA_80C85F).l, a0
	move.b	(a0,d1.w), d0
	subq.b	#1, $32(a5)
	beq.s	CODE_C373B1
	cmp.b	$32(a5), d0			; CMP $32 : BCC
	blo.s	CODE_C373B0
	move.b	$33(a5), d0
	cmpi.b	#$03, d0
	beq.s	CODE_C373B0
	move.b	d1, d0				; TXA : ASL : TAX
	lsl.b	#1, d0
	moveq	#0, d1
	move.b	d0, d1
	lea	(DATA_80C859).l, a0
	LDWB	(a0,d1.w), 1(a0,d1.w), d0	; REP #$20 : LDA DATA_80C859,x
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd) : SEP #$20
	addq.b	#1, $33(a5)
CODE_C373B0:
	rts

CODE_C373B1:
	jsr	CODE_C108EF
	rts

CODE_C373B6:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C373BB_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C373BB_68k:
	dc.l	CODE_C373BF
	dc.l	CODE_C373DA

CODE_C373BF:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	andi.b	#$BF, $14(a5)			; LDA #$40 : TRB $14
	move.b	(W+$0C14).w, d0
	andi.b	#$40, d0
	or.b	d0, $14(a5)			; TSB $14
	move.b	#$08, d0
	jsr	CODE_C03C3C
	move.b	#$6A, d0
	jsr	CODE_C031DA
CODE_C373DA:
	LDWB	(W+$0C05).w, (W+$0C06).w, d0	; REP #$20 : LDA $0C05 (odd)
	STWB	d0, $05(a5), $06(a5)
	LDW	(W+$0C08).w, d0
	STW	d0, $08(a5)			; SEP #$20
	move.b	(W+$0C02).w, d0
	cmpi.b	#$38, d0
	beq.s	CODE_C37405
	move.b	#$05, d0
	move.b	d0, $32(a5)
CODE_C373F3:
	jsr	CODE_C37612
	subq.b	#1, $32(a5)
	bne.s	CODE_C373F3
	move.b	#$37, d0
	jsr	CODE_C031DA
	jsr	CODE_C108EF
	rts

CODE_C37405:
	jsr	CODE_C03C9E
	rts

CODE_C3740A:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3740F_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3740F_68k:
	dc.l	CODE_C37415
	dc.l	CODE_C37437
	dc.l	CODE_C373B6

CODE_C37415:
	jsr	CODE_C3763B
	move.w	#$0013, d0			; BIT $14 : REP #$21
	btst	#6, $14(a5)			; BVS
	bne.s	CODE_C37424
	move.w	#$FFED, d0
CODE_C37424:
	LDWB	$05(a5), $06(a5), d3		; ADC $05 (odd)
	add.w	d3, d0
	STWB	d0, $05(a5), $06(a5)
	move.w	#$0003, d0			; CLC : LDA #$0003
	LDW	$08(a5), d3
	add.w	d3, d0
	STW	d0, $08(a5)
	move.w	#$C878, d0			; LDA #DATA_80C878
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd) : SEP #$20
CODE_C37437:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C37443_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10301
	bra	CODE_C3729E

DATA_C37443_68k:
	dc.l	CODE_C37445

CODE_C37445:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3744A_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3744A_68k:
	dc.l	CODE_C3744E
	dc.l	CODE_C3745D

CODE_C3744E:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.w	#$F700, d0			; REP #$20 : LDA #$F700
	STW	d0, $1A(a5)			; SEP #$20
	addq.b	#1, $29(a5)
CODE_C3745D:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	bne.s	CODE_C3745D_1
	jmp	CODE_C37484
CODE_C3745D_1:
	move.b	#$04, d0
	move.b	d0, $32(a5)
CODE_C37467:
	jsr	CODE_C37612
	subq.b	#1, $32(a5)
	bne.s	CODE_C37467
	move.b	#$37, d0
	jsr	CODE_C031DA
	move.b	#$01, d0
	move.b	d0, $32(a5)
CODE_C37478:
	jsr	CODE_C37678
	subq.b	#1, $32(a5)
	bpl.s	CODE_C37478
	jsr	CODE_C108EF
	rts
