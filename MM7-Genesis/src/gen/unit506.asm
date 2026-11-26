; ---------------------------------------------------------------------------
; unit506: Bank $C2 enemy routines (CODE_C224DF..CODE_C227FF).
; D = current object (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C224DF:
	move.b	$34(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C22512_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10301
	move.b	#$02, d0
	move.b	d0, $30(a5)
	jsr	CODE_C30450
	beq	CODE_C2250B
	bpl	CODE_C22507
CODE_C224F8:
	jsr	CODE_C10165
	move.b	#$00, d0
	jsr	CODE_C107BF
	jsr	CODE_C108EF
	rts

CODE_C22507:
	andi.b	#$F1, $14(a5)			; LDA #$0E : TRB $14
	move.b	#$0E, d0
CODE_C2250B:
	jsr	CODE_C3054F
	bne	CODE_C224F8
	rts

DATA_C22512_68k:
	dc.l	CODE_C22518
	dc.l	CODE_C22546
	dc.l	CODE_C225B5

CODE_C22518:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+($FD25-$8000)).l, d0	; LDA $7EFD25
	move.b	d0, $15(a5)
	move.b	#$17, d0
	move.b	d0, $12(a5)
	move.b	#$04, d0
	move.b	d0, $2E(a5)
	move.b	#$02, d0
	move.b	d0, $31(a5)
	; REP #$20
	move.w	#$AA22, d0			; LDA #DATA_80AA22
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	; SEP #$20
	move.b	#$01, d0
	jsr	CODE_C03C3C
	clr.b	$29(a5)
	clr.b	$2F(a5)
	rts

CODE_C22546:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C22565_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	$25(a5), d0
	andi.b	#$0C, d0
	bne	CODE_C224F8
	jsr	CODE_C100F0
	bcc	CODE_C2255C
	jsr	CODE_C108EF
	rts

CODE_C2255C:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

DATA_C22565_68k:
	dc.l	CODE_C2256B
	dc.l	CODE_C2258B
	dc.l	CODE_C2259D

CODE_C2256B:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	; BIT $14 : REP #$20 : LDA #$0280 : BVS + : LDA #$FD80
	move.w	#$0280, d0
	btst	#6, $14(a5)
	bne	CODE_C22581
	move.w	#$FD80, d0
CODE_C22581:
	STW	d0, $18(a5)
	clr.w	$1A(a5)				; STZ $1A (even)
	; SEP #$20
	move.b	#$40, d0
	move.b	d0, $1C(a5)
CODE_C2258B:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	bne	CODE_C22598
	move.b	#$04, d0
	move.b	d0, $02(a5)
	addq.b	#1, $29(a5)
	rts

CODE_C22598:
	jsr	CODE_C10257
	rts

CODE_C2259D:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_C225B0
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$29(a5)
	; REP #$20
	clr.w	$1A(a5)				; STZ $1A (even)
	; SEP #$20
	rts

CODE_C225B0:
	jsr	CODE_C102A9
	rts

CODE_C225B5:
	rts

CODE_C225B6:
	; REP #$20 (A16)
	STW	d0, (W+$0000).w			; STA $0000
	LDW	$1A(a5), d0
	bpl	CODE_C225C9
	LDW	(W+$0000).w, d3
	cmp.w	d3, d0				; CMP $0000 : BPL
	bpl	CODE_C225C9
	move.w	d3, d0				; LDA $0000
	STW	d0, $1A(a5)
CODE_C225C9:
	; SEP #$20
	rts

; -- CODE_C225CC..CODE_C227FF -----------------------------------------------
CODE_C225CC:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C225D1_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C225D1_68k:
	dc.l	CODE_C225D5
	dc.l	CODE_C225F2

CODE_C225D5:
	jsr	CODE_C3024A
	move.b	$14(a5), d0
	andi.b	#$0E, d0
	move.b	d0, $32(a5)
	clr.b	$35(a5)
	clr.b	$36(a5)
	move.b	#$01, d0
	move.b	d0, $34(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	rts

CODE_C225F2:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C22671_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	$32(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	move.b	$36(a5), d0
	bne	CODE_C2260D
	clr.b	$30(a5)
	move.b	#$2B, d0			; #DATA_80AA2B lo
	move.b	d0, $23(a5)
	move.b	#$AA, d0			; #DATA_80AA2B hi
	move.b	d0, $24(a5)
	jsr	CODE_C30450
CODE_C2260D:
	clr.b	$36(a5)
	move.b	$13(a5), d0
	bne	CODE_C22620
	move.b	$17(a5), d0
	cmpi.b	#$02, d0
	bne	CODE_C2262E
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne	CODE_C2262E
	bra	CODE_C2262A

CODE_C22620:
	move.b	$13(a5), d0
	cmpi.b	#$0A, d0
	beq	CODE_C2262E
	cmpi.b	#$0B, d0
	beq	CODE_C2262E
CODE_C2262A:
	move.b	#$01, d0
	move.b	d0, $36(a5)
CODE_C2262E:
	move.b	#$02, d0
	move.b	d0, $30(a5)
	move.b	#$34, d0			; #DATA_80AA34 lo
	move.b	d0, $23(a5)
	move.b	#$AA, d0			; #DATA_80AA34 hi
	move.b	d0, $24(a5)
	jsr	CODE_C30450
	beq	CODE_C22652
	bpl	CODE_C2264E
	jsr	CODE_C10165
	move.b	#$02, d0
	jsr	CODE_C107BF
	bra	CODE_C2266C

CODE_C2264E:
	andi.b	#$F1, $14(a5)			; LDA #$0E : TRB $14
	move.b	#$0E, d0
CODE_C22652:
	move.b	#$3D, d0			; #DATA_80AA3D lo
	move.b	d0, $23(a5)
	move.b	#$AA, d0			; #DATA_80AA3D hi
	move.b	d0, $24(a5)
	jsr	CODE_C3054F
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcc	CODE_C22670
CODE_C2266C:
	jsr	CODE_C108DE
CODE_C22670:
	rts

DATA_C22671_68k:
	dc.l	CODE_C22677
	dc.l	CODE_C226DA
	dc.l	CODE_C22710

CODE_C22677:
	jsr	CODE_C30163
	subq.b	#1, $34(a5)
	bne	CODE_C22670
	moveq	#$20, d1			; LDX #$20
	move.b	d1, $34(a5)
	moveq	#$40, d1			; LDX #$40
	moveq	#$50, d2			; LDY #$50
	jsr	CODE_C30189
	bcc	CODE_C226BC
	jsr	CODE_C1023D
	andi.b	#$03, d0
	cmpi.b	#$02, d0
	bpl	CODE_C226BC
	tst.b	d0				; CMP #$00 : REP #$20 : BNE
	bne	CODE_C226A8
	move.w	#$0680, d0
	STW	d0, $1A(a5)
	moveq	#$01, d1			; LDX #$01
	move.b	d1, $0B(a5)
	bra	CODE_C226B1

CODE_C226A8:
	move.w	#$0500, d0
	STW	d0, $1A(a5)
	moveq	#0, d1				; LDX #$00
	move.b	d1, $0B(a5)
CODE_C226B1:
	; SEP #$20
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	clr.b	$33(a5)
	rts

CODE_C226BC:
	move.b	(W+$0BC8).w, d0
	bne	CODE_C226D7
	move.b	$35(a5), d0
	beq	CODE_C226CD
	jsr	CODE_C1023D
	andi.b	#$01, d0
	bne	CODE_C226D7
CODE_C226CD:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$03, d0
	move.b	d0, $35(a5)
CODE_C226D7:
	subq.b	#1, $35(a5)
	rts

CODE_C226DA:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C226DF_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C226DF_68k:
	dc.l	CODE_C226E3
	dc.l	CODE_C226EE

CODE_C226E3:
	move.b	#$05, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $03(a5)
	rts

CODE_C226EE:
	move.b	$17(a5), d0
	bpl	CODE_C22704
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne	CODE_C2270F
	move.b	#$00, d0
	move.b	d0, $02(a5)
	jsr	CODE_C03C3C
	move.b	#$03, d0
	move.b	d0, $35(a5)
	rts

CODE_C22704:
	andi.b	#$0F, d0
	cmpi.b	#$01, d0
	bne	CODE_C2270F
	moveq	#0, d1
	move.b	$35(a5), d1			; LDX $35
	bsr	CODE_C227A9
CODE_C2270F:
	rts

CODE_C22710:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C22715_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C22715_68k:
	dc.l	CODE_C2271B
	dc.l	CODE_C22761
	dc.l	CODE_C2271B

CODE_C2271B:
	move.b	$17(a5), d0
	bpl	CODE_C22755
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne	CODE_C22755
	moveq	#0, d1
	move.b	$33(a5), d1			; LDX $33
	cmpi.b	#$01, d1
	bne	CODE_C2272A
CODE_C2272A:
	cmpi.b	#$06, d1
	beq	CODE_C22756
	lea	(DATA_80AA46).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
	addq.b	#1, $33(a5)
	move.b	$33(a5), d0
	cmpi.b	#$03, d0
	bne	CODE_C22755
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	d0, $29(a5)
	move.b	$0B(a5), d0
	beq	CODE_C22755
	clr.b	$03(a5)
	clr.b	$29(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	clr.b	$0B(a5)
	subq.b	#1, $33(a5)
CODE_C22755:
	rts

CODE_C22756:
	move.b	#$00, d0
	jsr	CODE_C03C3C
	clr.b	$02(a5)
	clr.b	$03(a5)
	rts

CODE_C22761:
	jsr	CODE_C102A9
	jsr	CODE_C10301
	move.b	$25(a5), d0
	btst	#0, d0				; BIT #$01 : BEQ
	beq	CODE_C22773
	clr.b	$1A(a5)
	clr.b	$1B(a5)
CODE_C22773:
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq	CODE_C22792
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	clr.b	$29(a5)
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	move.b	#$4E, d0
	jsr	CODE_C031DA
	addq.b	#1, $33(a5)
	rts

CODE_C22792:
	move.b	$33(a5), d0
	cmpi.b	#$04, d0
	beq	CODE_C227A8
	; REP #$20 : LDA $1A : SEP #$20 : BPL
	LDW	$1A(a5), d0
	tst.w	d0
	bpl	CODE_C227A8
	move.b	#$04, d0
	jsr	CODE_C03C3C
	addq.b	#1, $33(a5)
CODE_C227A8:
	rts

CODE_C227A9:
	move.b	#$18, d0
	btst	#6, $14(a5)			; BIT $14 : BVC
	beq	CODE_C227B1
	move.b	#$08, d0
CODE_C227B1:
	moveq	#$02, d1			; LDX #$02
	jsr	CODE_C1077E
	bcc	CODE_C227FF
	; BIT $14 : REP #$30 : LDX $0000 : LDA #$FFF2 : BVC + : LDA #$000E
	LDW	(W+$0000).w, d1			; LDX $0000 (X16)
	move.w	#$FFF2, d0
	btst	#6, $14(a5)
	beq	CODE_C227C8
	move.w	#$000E, d0
CODE_C227C8:
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; CLC : ADC $05
	lea	(W).w, a0
	move.b	d0, $05(a0,d1.w)		; STA $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0
	addi.w	#$0004, d0			; CLC : ADC #$0004
	move.b	d0, $08(a0,d1.w)		; STA $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C1083B			; returns X16 in d1, Z=1 on success
	bne	CODE_C227FF
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	#$22, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	; REP #$20
	LDWB	$05(a5), $06(a5), d0
	move.b	d0, $05(a0,d1.w)		; STA $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0
	move.b	d0, $08(a0,d1.w)		; STA $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	; SEP #$20
	move.b	$14(a5), d0
	andi.b	#$40, d0
	move.b	d0, $14(a0,d1.w)		; STA $0014,x
	clr.b	$0B(a0,d1.w)			; STZ $000B,x
CODE_C227FF:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts
