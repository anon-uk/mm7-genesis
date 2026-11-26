; ---------------------------------------------------------------------------
; unit480: Bank $C1 upper routines (CODE_C16384..CODE_C16601).
; Skips CODE_C16534..CODE_C165BA (already ported in unit173/unit174).
; DB = $80, D = current object (a5) unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C16384 ------------------------------------------------------------
; 2D rotation helper using sin/cos table DATA_80A14F and hw multiply.
CODE_C16384:
	; REP #$30
	LDW	(W+$0000).w, d0
	bsr	CODE_C1641B
	LDW	(W+$000C).w, d1
	LDW	(W+$0008).w, d0
	bsr	CODE_C164B7
	LDW	(W+$000C).w, d1
	bpl	CODE_C1639E
	neg.w	d0
CODE_C1639E:
	STWB	d0, $18(a5), $19(a5)
	STW	d0, (W+$0018).w
	LDW	(W+$000E).w, d1
	LDW	(W+$000A).w, d0
	bsr	CODE_C164B7
	LDW	(W+$000E).w, d1
	bpl	CODE_C163B5
	neg.w	d0
CODE_C163B5:
	STWB	d0, $1A(a5), $1B(a5)
	LDW	(W+$0002).w, d0
	bsr	CODE_C1641B
	LDW	(W+$000E).w, d1
	LDWB	$18(a5), $19(a5), d0
	bsr	CODE_C164B7
	LDW	(W+$000E).w, d1
	bpl	CODE_C163CE
	neg.w	d0
CODE_C163CE:
	STW	d0, (W+$0014).w
	LDW	(W+$000C).w, d1
	LDWB	$1A(a5), $1B(a5), d0
	bsr	CODE_C164B7
	LDW	(W+$000C).w, d1
	bpl	CODE_C163E2
	neg.w	d0
CODE_C163E2:
	LDW	(W+$0014).w, d3
	add.w	d3, d0
	STWB	d0, $18(a5), $19(a5)
	LDW	(W+$000C).w, d1
	LDW	(W+$0018).w, d0
	bsr	CODE_C164B7
	LDW	(W+$000C).w, d1
	bpl	CODE_C163FA
	neg.w	d0
CODE_C163FA:
	neg.w	d0
	STW	d0, (W+$0014).w
	LDW	(W+$000E).w, d1
	LDWB	$1A(a5), $1B(a5), d0
	bsr	CODE_C164B7
	LDW	(W+$000E).w, d1
	bpl	CODE_C16412
	neg.w	d0
CODE_C16412:
	LDW	(W+$0014).w, d3
	add.w	d3, d0
	STWB	d0, $1A(a5), $1B(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C1641B ------------------------------------------------------------
; Sin/Cos lookup from DATA_80A14F for angle d0.w (0..359) -> $000C, $000E.
CODE_C1641B:
	; REP #$30
	move.w	d0, d1
	cmpi.w	#$005A, d1
	bhs	CODE_C16441
	lea	DATA_80A14F, a0
	moveq	#0, d0
	move.b	(a0,d1.w), d0
	STW	d0, (W+$000C).w
	STW	d1, (W+$0004).w
	move.w	#$005A, d0
	sub.w	d1, d0
	move.w	d0, d1
	moveq	#0, d0
	move.b	(a0,d1.w), d0
	STW	d0, (W+$000E).w
	rts

CODE_C16441:
	cmpi.w	#$00B4, d1
	bhs	CODE_C1646A
	move.w	d1, d0
	subi.w	#$005A, d0
	move.w	d0, d1
	lea	DATA_80A14F, a0
	moveq	#0, d0
	move.b	(a0,d1.w), d0
	ori.w	#$FF00, d0
	STW	d0, (W+$000E).w
	STW	d1, (W+$0004).w
	move.w	#$005A, d0
	sub.w	d1, d0
	move.w	d0, d1
	moveq	#0, d0
	move.b	(a0,d1.w), d0
	STW	d0, (W+$000C).w
	rts

CODE_C1646A:
	cmpi.w	#$010E, d1
	bhs	CODE_C16493
	move.w	d1, d0
	subi.w	#$00B4, d0
	move.w	d0, d1
	lea	DATA_80A14F, a0
	moveq	#0, d0
	move.b	(a0,d1.w), d0
	ori.w	#$FF00, d0
	STW	d0, (W+$000C).w
	STW	d1, (W+$0004).w
	move.w	#$005A, d0
	sub.w	d1, d0
	move.w	d0, d1
	moveq	#0, d0
	move.b	(a0,d1.w), d0
	ori.w	#$FF00, d0
	STW	d0, (W+$000E).w
	rts

CODE_C16493:
	move.w	d1, d0
	subi.w	#$010E, d0
	move.w	d0, d1
	lea	DATA_80A14F, a0
	moveq	#0, d0
	move.b	(a0,d1.w), d0
	STW	d0, (W+$000E).w
	STW	d1, (W+$0004).w
	move.w	#$005A, d0
	sub.w	d1, d0
	move.w	d0, d1
	moveq	#0, d0
	move.b	(a0,d1.w), d0
	ori.w	#$FF00, d0
	STW	d0, (W+$000C).w
	rts

; -- CODE_C164B7 ------------------------------------------------------------
; Signed 16-bit d0 * unsigned 8-bit d1.b / 256 via HW multiply ($4202/$4203).
CODE_C164B7:
	move.b	d1, (HW_4202).l			; SEP #$10 : STX $4202 : REP #$10
	move.w	d0, d2				; TAY
	bpl	CODE_C164C5
	neg.w	d0				; EOR #$FFFF : INC
CODE_C164C5:
	jsr	HwMul				; STA $4203 (lo byte)
	move.w	(HW_4216).l, d1			; LDX $4216 (big-endian word)
	STW	d1, (W+$0006).w
	ror.w	#8, d0				; XBA
	jsr	HwMul				; STA $4203 (hi byte)
	moveq	#0, d0
	move.b	(W+$0007).w, d0			; LDA $0007 : AND #$00FF
	add.w	(HW_4216).l, d0			; CLC : ADC $4216
	move.w	d2, d1				; TYX
	bpl	CODE_C164E7
	neg.w	d0				; EOR #$FFFF : INC
CODE_C164E7:
	rts

; -- CODE_C164E8 ------------------------------------------------------------
; A8 X8 on entry.
CODE_C164E8:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C164F2_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C9E
CODE_C164F1:
	rts

DATA_C164F2_68k:
	dc.l	CODE_C164F6
	dc.l	CODE_C16515

; -- CODE_C164F6 ------------------------------------------------------------
CODE_C164F6:
	move.b	#$02, $01(a5)
	move.b	#$20, $15(a5)
	move.b	#$04, $0F(a5)
	move.b	(W+$0C14).w, d0
	andi.b	#$F0, d0
	ori.b	#$02, d0
	move.b	d0, $14(a5)
	move.b	#$10, $12(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	; fallthrough to CODE_C16515

; -- CODE_C16515 ------------------------------------------------------------
CODE_C16515:
	; REP #$30
	LDWB	$38(a5), $39(a5), d1
	lea	(W).w, a0
	adda.w	d1, a0
	LDWB	5(a0), 6(a0), d0
	STWB	d0, $05(a5), $06(a5)
	LDWB	8(a0), 9(a0), d0
	STWB	d0, $08(a5), $09(a5)
	andi.b	#$BF, $14(a5)			; LDA #$4000 : TRB $13
	btst	#6, $14(a0)			; BIT $0013,x : BVC
	beq	CODE_C1652F
	ori.b	#$40, $14(a5)			; TSB $13
CODE_C1652F:
	jsr	CODE_C03C17
	rts

; (CODE_C16534..CODE_C165BA already ported in unit173.asm and unit174.asm)

; -- CODE_C165C3 ------------------------------------------------------------
; A8 X8 on entry.
CODE_C165C3:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C165F5_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	move.b	$03(a5), d0
	beq	CODE_C165E5
	move.l	a5, d0				; TDC : AND #$20 : LSR x5
	subi.w	#$8000, d0
	andi.b	#$20, d0
	lsr.b	#5, d0
	move.b	d0, (W+$0000).w
	move.b	(W+$00D2).w, d0
	andi.b	#$01, d0
	cmp.b	(W+$0000).w, d0
	bne	CODE_C165F4
CODE_C165E5:
	jsr	CODE_C03C9E
	move.b	$0E(a5), d0
	bne	CODE_C165F4
	subq.b	#1, (W+$0BFA).w
	jsr	CODE_C108EF
CODE_C165F4:
	rts

DATA_C165F5_68k:
	dc.l	CODE_C16601
	dc.l	CODE_C16639
	dc.l	CODE_C16655
	dc.l	CODE_C1666A
	dc.l	CODE_C166AB
	dc.l	CODE_C166C8

; -- CODE_C16601 ------------------------------------------------------------
CODE_C16601:
	addq.b	#1, (W+$0BFA).w
	move.b	#$20, d0
	move.b	d0, $15(a5)
	move.b	d0, $1C(a5)
	clr.b	$0F(a5)
	move.b	#$3F, $12(a5)
	clr.b	$0C(a5)
	move.b	$0B(a5), d0
	add.b	d0, d0				; ASL
	add.b	$0B(a5), d0			; CLC : ADC $0B (*3)
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	DATA_80A6F5, a0
	move.b	(a0,d1.w), $03(a5)
	move.b	2(a0,d1.w), $01(a5)
	move.b	1(a0,d1.w), d0
	jsr	CODE_C03C3C
	; REP #$20
	clr.w	$18(a5)
	clr.w	$1A(a5)
	clr.b	$1D(a5)				; STZ $1D (16-bit, odd)
	clr.b	$1E(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C165F5_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)
