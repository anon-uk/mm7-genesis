; ---------------------------------------------------------------------------
; unit187: Object routines in bank $C2 (CODE_C2452C..CODE_C26DC3).
; D = current object (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C2452C ------------------------------------------------------------
CODE_C2452C:
	move.b	#$F1, d0
	and.b	$14(a5), d0
	move.b	d0, $14(a5)
CODE_C24532:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C24546_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
CODE_C24537:
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcc	CODE_C24545
CODE_C24541:
	jsr	CODE_C108DE
CODE_C24545:
	rts

DATA_C24546_68k:
	dc.l	CODE_C2457E
	dc.l	CODE_C245B6
	dc.l	CODE_C245E4
	dc.l	CODE_C24613
	dc.l	CODE_C24552
	dc.l	CODE_C24632

; -- CODE_C24552 ------------------------------------------------------------
CODE_C24552:
	move.b	$03(a5), d0
	bne	CODE_C2456A
	LDW	(W+$1DC8).w, d0			; REP #$21 : LDA $1DC8
	addi.w	#$00FF, d0			; ADC #$00FF (C=0 from REP #$21)
	STW	d0, $08(a5)			; STA $08 (even)
	STW	d0, $3C(a5)			; STA $3C (even)
	LDWB	$05(a5), $06(a5), d0		; LDA $05 (odd)
	STW	d0, $3A(a5)			; STA $3A (even)
	addq.b	#1, $03(a5)			; SEP #$20 : INC $03
CODE_C2456A:
	jsr	CODE_C03C17
	moveq	#$40, d1			; LDX #$40
	jsr	CODE_C301B4
	bcc	CODE_C2457D
	move.b	#$00, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	rts

CODE_C2457D:
	rts

; -- CODE_C2457E ------------------------------------------------------------
CODE_C2457E:
	move.b	$03(a5), d0
	bne	CODE_C24592
	move.w	#$0300, d0			; REP #$20 : LDA #$0300
	STW	d0, $1A(a5)			; STA $1A (even)
	move.w	#$02C0, d0
	STW	d0, $18(a5)			; STA $18 (even)
	addq.b	#1, $03(a5)			; SEP #$20 : INC $03
CODE_C24592:
	jsr	CODE_C03C17
	jsr	CODE_C10270
	LDW	$3C(a5), d0			; REP #$21 : LDA $3C
	addi.w	#$FF30, d0			; ADC #$FF30 (C=0 from REP #$21)
	LDW	$08(a5), d3			; CMP $08
	cmp.w	d3, d0
	blo	CODE_C245B3			; BCC
	clr.b	$03(a5)				; STZ $03 (A16: clears $03..$04)
	clr.b	$04(a5)
	move.w	#$0002, d0
	moveq	#0, d1
	move.b	$34(a5), d1			; LDX $34 (X8)
	beq	CODE_C245B1
	move.w	#$0004, d0
CODE_C245B1:
	STW	d0, $02(a5)			; STA $02 (A16, even)
CODE_C245B3:
	rts					; SEP #$20 : RTS

; -- CODE_C245B6 ------------------------------------------------------------
CODE_C245B6:
	move.b	$03(a5), d0
	bne	CODE_C245C5
	move.w	#$FEC0, d0			; REP #$20 : LDA #$FEC0
	STW	d0, $1A(a5)			; STA $1A (even)
	addq.b	#1, $03(a5)			; SEP #$20 : INC $03
CODE_C245C5:
	jsr	CODE_C03C17
	bsr	CODE_C2472C
	jsr	CODE_C102CD
	LDW	(W+$1DC8).w, d0			; REP #$20 : LDA $1DC8 (X preserved)
	move.w	#$0100, d3			; ADC #$0100 (uses live carry in X from CODE_C102CD)
	addx.w	d3, d0
	LDW	$08(a5), d3			; CMP $08
	cmp.w	d3, d0
	bhs	CODE_C245E3			; BCS
	move.w	#$000A, d0
	STW	d0, $02(a5)			; STA $02 (A16, even)
	clr.b	$03(a5)				; STZ $03 (A16: clears $03..$04)
	clr.b	$04(a5)
CODE_C245E3:
	rts					; returns in A16 on SNES

; -- CODE_C2472C ------------------------------------------------------------
CODE_C2472C:
	LDW	$18(a5), d0			; REP #$21 : LDA $18
	LDWB	$1D(a5), $1E(a5), d3		; ADC $1D (C=0 from REP #$21)
	add.w	d3, d0
	STW	d0, $18(a5)			; STA $18 (even)
	tst.w	d0
	bpl	CODE_C2473A
	neg.w	d0				; EOR #$FFFF : INC
CODE_C2473A:
	cmpi.w	#$0300, d0
	blo	CODE_C24747			; BCC
	LDWB	$1D(a5), $1E(a5), d0		; LDA $1D
	neg.w	d0				; EOR #$FFFF : INC
	STWB	d0, $1D(a5), $1E(a5)		; STA $1D (odd)
CODE_C24747:
	rts					; SEP #$20 : RTS

; -- CODE_C26C38 ------------------------------------------------------------
CODE_C26C38:
	LDW	$0C(a5), d1			; REP #$10 : LDX $0C (even)
	lea	(W).w, a0
	move.b	$002E(a0,d1.w), d0		; LDA.w $002E,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	tst.b	d0				; BNE (from LDA)
	bne	CODE_C26C48
	jsr	CODE_C108EF
	rts

CODE_C26C48:
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDX $0B
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C26C4D_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C26C4D_68k:
	dc.l	CODE_C26C59
	dc.l	CODE_C26EBF
	dc.l	CODE_C2701A
	dc.l	CODE_C271A6
	dc.l	CODE_C272BD
	dc.l	CODE_C27369

; -- CODE_C26C59 ------------------------------------------------------------
CODE_C26C59:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C26D07_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	$35(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	move.b	$02(a5), d0
	beq	CODE_C26CDD
	cmpi.b	#$06, d0
	bne	CODE_C26C6D
	bra.w	CODE_C26CEE

CODE_C26C6D:
	cmpi.b	#$08, d0
	bne	CODE_C26C74
	bra.w	CODE_C26D02

CODE_C26C74:
	move.b	$34(a5), d0
	bmi	CODE_C26CC0
	move.b	(W+$0C2E).w, d0
	beq	CODE_C26CDD
	move.w	#$0C00, d1			; REP #$10 : LDX #$0C00
	jsr	CODE_C30371
	move	sr, d7				; preserve carry across SEP #$10
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move	d7, ccr
	bcc	CODE_C26CDD
	move.b	#$40, d0
	btst	#6, (W+$0C67).w			; BIT $0C67
	bne	CODE_C26CDD
	move.b	d0, $3D(a5)
	or.b	d0, (W+$0C67).w			; TSB $0C67
	move.b	#$0D, d0
	jsr	CODE_C03C3C
	move.b	#$08, d0
	move.b	d0, (W+$0002).w
	clr.b	(W+$0000).w
	jsr	CODE_C26E50
	move.w	#$AEFB, d0			; REP #$20 : LDA #DATA_80AEFB
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	LDWB	(W+$0C05).w, (W+$0C06).w, d0	; LDA $0C05 (odd)
	STWB	d0, $05(a5), $06(a5)		; STA $05 (odd)
	LDW	(W+$0C08).w, d0			; LDA $0C08 (even)
	STW	d0, $08(a5)			; STA $08 (even)
	jsr	CODE_C10301			; SEP #$20 : JSL CODE_C10301
CODE_C26CC0:
	move.b	#$80, d0
	move.b	d0, $34(a5)
	jsr	CODE_C30D1F
	move.b	(W+$0C44).w, d0
	move.b	(W+$0C45).w, d3
	eor.b	d3, d0
	beq	CODE_C26CDD
	move.b	$2E(a5), d0
	subq.b	#2, d0				; SEC : SBC #$02
	move.b	d0, $2E(a5)
	bmi	CODE_C26CE5
	beq	CODE_C26CE5
	bra	CODE_C26CEA

CODE_C26CDD:
	jsr	CODE_C30450
	beq	CODE_C26CEE
	bpl	CODE_C26CEA
CODE_C26CE5:
	jsr	CODE_C26E08
	bra	CODE_C26CEE

CODE_C26CEA:
	move.b	#$0E, d0
	andi.b	#$F1, $14(a5)			; TRB $14
CODE_C26CEE:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	move.b	$02(a5), d0
	cmpi.b	#$08, d0
	beq	CODE_C26D02
	jsr	CODE_C100F0
	bcc	CODE_C26D06
CODE_C26D02:
	jsr	CODE_C108EF
CODE_C26D06:
	rts

DATA_C26D07_68k:
	dc.l	CODE_C26D0B
	dc.l	CODE_C26D64

; -- CODE_C26D0B ------------------------------------------------------------
CODE_C26D0B:
	clr.b	$3D(a5)
	clr.b	$34(a5)
	clr.b	$39(a5)
	move.b	(WRAM7E+$7E0F).l, d0		; LDA.l $7EFE0F
	move.b	d0, $35(a5)
	or.b	$14(a5), d0
	move.b	d0, $14(a5)
	move.b	(WRAM7E+$7D0F).l, d0		; LDA.l $7EFD0F
	move.b	d0, $15(a5)
	move.b	#$06, d0
	move.b	d0, $0F(a5)
	move.b	d0, $29(a5)
	move.b	#$0B, d0
	move.b	d0, $12(a5)
	clr.b	$2F(a5)
	move.b	#$14, d0
	move.b	d0, $2E(a5)
	move.b	#$03, d0
	move.b	d0, $30(a5)
	move.b	#$02, d0
	move.b	d0, $31(a5)
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$0B, d0
	jsr	CODE_C03C3C
	move.w	#$AF04, d0			; REP #$20 : LDA #DATA_80AF04
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	move.w	#$00C0, d0
	btst	#6, $14(a5)			; BIT $14 (A8 before REP #$20) : BVS
	bne	CODE_C26D54
	move.w	#$FF40, d0
CODE_C26D54:
	STW	d0, $18(a5)			; STA $18 (even)
	move.w	#$00C0, d0
	STW	d0, $1A(a5)			; STA $1A (even)
	move.b	#$04, d0			; SEP #$20 : LDA #$04
	move.b	d0, $1C(a5)
	clr.b	$32(a5)
	rts

; -- CODE_C26D64 ------------------------------------------------------------
CODE_C26D64:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C26D69_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C26D69_68k:
	dc.l	CODE_C26D71
	dc.l	CODE_C26D85
	dc.l	CODE_C26DC3
	dc.l	CODE_C26DDA

; -- CODE_C26D71 ------------------------------------------------------------
CODE_C26D71:
	move.b	$17(a5), d0
	bpl	CODE_C26D84
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne	CODE_C26D84
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$08, d0
	jsr	CODE_C03C3C
CODE_C26D84:
	rts

; -- CODE_C26D85 ------------------------------------------------------------
CODE_C26D85:
	LDWB	(W+$0C05).w, (W+$0C06).w, d0	; REP #$20 : LDA $0C05
	LDWB	$05(a5), $06(a5), d3		; SEC : SBC $05
	sub.w	d3, d0
	bhs	CODE_C26D93			; BCS
	neg.w	d0				; EOR #$FFFF : INC
CODE_C26D93:
	cmpi.w	#$0010, d0			; CMP #$0010 : SEP #$20 : BCS
	bhs	CODE_C26D9D
	jmp	CODE_C26E43

CODE_C26D9D:
	move.w	#$00C0, d0			; REP #$20 : LDA #$00C0
	STW	d0, (W+$0000).w			; STA $0000
	move.w	#$FF40, d0
	STW	d0, (W+$0002).w			; STA $0002
	jsr	CODE_C26E98			; SEP #$20 : JSL CODE_C26E98
	move.b	$32(a5), d0
	beq	CODE_C26DBC
	jsr	CODE_C102BD
	jmp	CODE_C26DF6

CODE_C26DBC:
	jsr	CODE_C102A9
	jmp	CODE_C26DF6

; -- CODE_C26DC3 ------------------------------------------------------------
CODE_C26DC3:
	LDW	$1A(a5), d0			; REP #$20 : LDA $1A
	cmpi.w	#$0200, d0
	blo	CODE_C26DD1			; BCC
	move.w	#$0200, d0
	STW	d0, $1A(a5)
CODE_C26DD1:
	jsr	CODE_C102BD			; SEP #$20 : JSL CODE_C102BD
	jmp	CODE_C26DF6
