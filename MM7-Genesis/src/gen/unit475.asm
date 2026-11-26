; ---------------------------------------------------------------------------
; unit475: Bank $C1 upper routines (CODE_C153FB..CODE_C157E1).
; Skips CODE_C154EA..CODE_C156C3 (already ported in unit172/unit173).
; DB = $80, D = current object (a5) unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C153FB ------------------------------------------------------------
; A8 X8 on entry.
CODE_C153FB:
	btst	#7, $17(a5)			; BIT $17 : BPL
	beq	CODE_C1544F
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne	CODE_C1544F
	jsr	CODE_C108AC			; returns A8 X16, Z=1 on success
	bne	CODE_C15450
	addq.b	#1, (W+$0BC8).w			; INC $0BC8 (A8)
	lea	(W).w, a0
	adda.w	d1, a0
	addq.b	#1, (a0)			; INC $0000,x (A8)
	; REP #$21 (A16, C=0)
	move.w	#$010D, d0
	STWB	d0, $0A(a0), $0B(a0)
	clr.b	1(a0)				; STZ $0001,x (16-bit, odd)
	clr.b	2(a0)
	LDWB	$14(a5), $15(a5), d0
	eori.w	#$0080, d0
	STWB	d0, $14(a0), $15(a0)
	LDWB	$05(a5), $06(a5), d0
	STWB	d0, 5(a0), 6(a0)
	LDWB	$08(a5), $09(a5), d0
	addi.w	#$0018, d0			; ADC #$0018 (C=0 from REP #$21)
	STWB	d0, 8(a0), 9(a0)
	move.l	a5, d0				; TDC
	subi.w	#$8000, d0
	STWB	d0, $38(a0), $39(a0)
	move.w	#$000D, d0
	STWB	d0, $0A(a5), $0B(a5)
	clr.b	$01(a5)				; STZ $01 (16-bit, odd)
	clr.b	$02(a5)
	LDWB	$08(a5), $09(a5), d0
	subi.w	#$0018, d0			; SEC : SBC #$0018
	STWB	d0, $08(a5), $09(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$01, d0
	jsr	CODE_C03C3C
	jsr	CODE_C03A99
CODE_C1544F:
	rts

CODE_C15450:
	addq.b	#1, $16(a5)
	rts

; -- CODE_C15453 ------------------------------------------------------------
; A8 X8 on entry.
CODE_C15453:
	btst	#7, $17(a5)			; BIT $17 : BPL
	beq	CODE_C15461
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne	CODE_C15461
CODE_C1545C:
	addq.l	#4, sp				; PLA : PLA (drop 16-bit JSR ret)
	jmp	CODE_C14F49

CODE_C15461:
	rts

; -- CODE_C15462 ------------------------------------------------------------
; A8 X8 on entry.
CODE_C15462:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C15475_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	jsr	CODE_C15013
	bcs	CODE_C15474			; carry-return routine
	jmp	CODE_C14F49

CODE_C15474:
	rts

DATA_C15475_68k:
	dc.l	CODE_C15479
	dc.l	CODE_C15496

; -- CODE_C15479 ------------------------------------------------------------
CODE_C15479:
	jsr	CODE_C14FCD
	move.b	#$01, d0
	jsr	CODE_C03C3C
	; REP #$30
	move.w	#$FA80, d0
	btst	#7, $14(a5)			; BIT $13 (16-bit LE) : BMI
	bne	CODE_C1548E
	move.w	#$0580, d0
CODE_C1548E:
	STWB	d0, $1A(a5), $1B(a5)
	move.w	#$A5E2, d0			; LDA #DATA_80A5E2
	STWB	d0, $23(a5), $24(a5)
	rts

; -- CODE_C15496 ------------------------------------------------------------
CODE_C15496:
	jsr	CODE_C10270
	move.b	(W+$00D2).w, d0
	andi.b	#$03, d0
	bne	CODE_C154CC
	jsr	CODE_C10854			; returns A8 X16
	bne	CODE_C154CC
	lea	(W).w, a0
	adda.w	d1, a0
	addq.b	#1, (a0)			; INC $0000,x (A8)
	move.b	#$0B, $0A(a0)
	clr.b	1(a0)
	; REP #$20
	move.w	#$000C, d0
	btst	#7, $14(a5)			; BIT $13 (16-bit LE) : BPL
	beq	CODE_C154BF
	neg.w	d0				; EOR #$FFFF : INC
CODE_C154BF:
	LDWB	$08(a5), $09(a5), d3
	add.w	d3, d0				; CLC : ADC $08
	STWB	d0, 8(a0), 9(a0)
	LDWB	$05(a5), $06(a5), d0
	STWB	d0, 5(a0), 6(a0)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
CODE_C154CC:
	move.b	#$01, d0
	btst	#6, $36(a5)			; BIT $36 : BVS
	bne	CODE_C154E3
	btst	#7, $36(a5)			; BMI
	bne	CODE_C154D6
	and.b	$36(a5), d0			; BEQ
	beq	CODE_C154DC
CODE_C154D6:
	clr.b	$36(a5)
	move.b	#$06, $2F(a5)
CODE_C154DC:
	move.b	$2F(a5), d0
	beq	CODE_C154E2
	subq.b	#1, $2F(a5)
CODE_C154E2:
	rts

CODE_C154E3:
	jsr	CODE_C10165
	bra	CODE_C1545C

; (CODE_C154EA..CODE_C156C3 already ported in unit172.asm and unit173.asm)

; -- CODE_C156C5 ------------------------------------------------------------
; A8 X8 on entry.
CODE_C156C5:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C15726_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	$0B(a5), d0
	bne	CODE_C15706
	jsr	CODE_C15A4E
	move.b	(W+$0C41).w, d0
	andi.b	#$40, d0
	bne	CODE_C156DC
	addq.b	#1, $02(a5)
CODE_C156DC:
	jsr	CODE_C15AC9
	jsr	CODE_C100F0
	bcc	CODE_C15706			; carry-return routine
CODE_C156E5:
	; REP #$30
	jsr	CODE_C15A35
	move.l	a5, -(sp)			; PHD
	moveq	#0, d1
CODE_C156EE:
	lea	(W+$0008).w, a0
	LDWB	(a0,d1.w), 1(a0,d1.w), d0
	beq	CODE_C156FB
	lea	(W).w, a5			; PHA : PLD
	adda.w	d0, a5
	move.w	d1, -(sp)			; PHX
	jsr	CODE_C108EF
	move.w	(sp)+, d1			; PLX
CODE_C156FB:
	addq.w	#2, d1				; INX : INX
	cmpi.w	#$0008, d1
	blo	CODE_C156EE			; BCC
	movea.l	(sp)+, a5			; PLD
	jmp	CODE_C14F49

CODE_C15706:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	$00(a5), d0
	beq	CODE_C15725
	move.b	$0B(a5), d0
	bne	CODE_C15725
	move.b	$01(a5), d0
	cmpi.b	#$0A, d0
	beq	CODE_C15725
	; REP #$20
	LDW	(W+$0BE2).w, d0
	LDWB	$08(a5), $09(a5), d3
	cmp.w	d3, d0				; CMP $08 : SEP #$20 : BCS
	bhs	CODE_C15725
	move.b	#$08, $01(a5)
CODE_C15725:
	rts

DATA_C15726_68k:
	dc.l	CODE_C15732
	dc.l	CODE_C157E8
	dc.l	CODE_C158C5
	dc.l	CODE_C15A12
	dc.l	CODE_C15834
	dc.l	CODE_C159BB

; -- CODE_C15732 ------------------------------------------------------------
CODE_C15732:
	move.b	#$80, $00(a5)
	move.b	$0B(a5), d0
	beq	CODE_C1573D
	bra	CODE_C157CD

CODE_C1573D:
	move.b	#$3C, $37(a5)
	clr.b	$36(a5)
	clr.b	$2F(a5)
	clr.b	$02(a5)
	clr.b	$03(a5)
	clr.b	$1C(a5)
	; REP #$20
	LDW	(W+$0BE2).w, d0
	LDWB	$08(a5), $09(a5), d3
	cmp.w	d3, d0				; CMP $08 : SEP #$20 : BCS
	bhs	CODE_C1575F
	move.b	#$0A, $01(a5)
	move.b	#$08, $37(a5)
	rts

CODE_C1575F:
	move.b	#$06, $0C(a5)
	move.b	#$02, $01(a5)
	move.b	#$30, $1C(a5)
	move.b	#$06, $0F(a5)
	clr.b	$38(a5)
	clr.b	$39(a5)
	clr.b	$3A(a5)
	clr.b	$3B(a5)
	clr.b	$3F(a5)
	clr.b	$3C(a5)
	move.b	#$04, (W+$0000).w
	move.b	#$06, (W+$0002).w
	move.b	#$01, (W+$0003).w
CODE_C1578A:
	jsr	CODE_C108AC			; returns A8 X16
	bne	CODE_C157BD
	; REP #$30
	lea	(W).w, a0
	adda.w	d1, a0
	LDWB	(a0), 1(a0), d0			; INC $0000,x (16-bit LE)
	addq.w	#1, d0
	STWB	d0, (a0), 1(a0)
	LDW	(W+$0002).w, d0
	STWB	d0, $0A(a0), $0B(a0)
	LDWB	$05(a5), $06(a5), d0
	STWB	d0, 5(a0), 6(a0)
	LDWB	$08(a5), $09(a5), d0
	STWB	d0, 8(a0), 9(a0)
	move.l	a5, d0				; TDC
	subi.w	#$8000, d0
	STWB	d0, $38(a0), $39(a0)
	move.w	d1, d0				; TXA : LSR x4
	lsr.w	#4, d0
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	(W+$0000).w, d1			; LDX $0000 (X8, hi byte 0)
	move.b	d0, $37(a5,d1.w)		; STA $37,x
	addq.b	#1, (W+$0003).w
	subq.b	#1, (W+$0000).w
	bne	CODE_C1578A
CODE_C157BD:
	; REP #$30
	clr.w	$18(a5)
	clr.w	$1A(a5)
	clr.b	$1D(a5)				; STZ $1D (16-bit, odd)
	clr.b	$1E(a5)
	clr.b	$3D(a5)				; STZ $3D (16-bit, odd)
	clr.b	$3E(a5)
	move.w	#$A672, d0			; LDA #DATA_80A672
	STWB	d0, $23(a5), $24(a5)
	rts

CODE_C157CD:
	jsr	CODE_C14FCD
	addq.b	#1, $2F(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	$0B(a5), d0
	subq.b	#1, d0
	bne	CODE_C157E1
	jsr	CODE_C03A99
CODE_C157E1:
	move.b	#$06, $0F(a5)
	move.b	#$06, $01(a5)
	rts
