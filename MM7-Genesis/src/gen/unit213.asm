; ---------------------------------------------------------------------------
; unit213: Boss door transition (CODE_C37DA8..CODE_C37E95), rotating wheel
; platform (CODE_C37FEB..CODE_C380E6), and misc object (CODE_C39153..CODE_C391E0).
; DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C37DA8:
	move.b	$0B(a5), d0
	lsl.b	#1, d0
	moveq	#0, d1
	move.b	d0, d1
	lea	(DATA_80C8C2).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C02D96
	jsr	CODE_C30F12
	addq.b	#1, (W+$0BBF).w
	addq.b	#1, (W+$0BC0).w
	addq.b	#1, (W+$0BC1).w
	addq.b	#1, (W+$0BC2).w
	addq.b	#1, (W+$0BC3).w
	addq.b	#1, (W+$0BC4).w
	addq.b	#1, (W+$0BC5).w
	addq.b	#1, (W+$0BC6).w
	move.b	#$80, d0
	move.b	d0, $00(a5)
	jsr	CODE_C109CF
	jsr	CODE_C10A0A
	jsr	CODE_C109AE
	jsr	CODE_C03C9E
	move.b	#$04, d0
	move.b	d0, $01(a5)
	move.b	#$2F, d0
	jsr	CODE_C03205
	rts

CODE_C37DEE:
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	bpl.s	CODE_C37E16
	move.b	#$06, d0
	move.b	d0, $01(a5)
	LDW	(W+$1DFA).w, d0			; REP #$20 : LDA $1DFA
	addi.w	#$0100, d0
	STW	d0, (W+$1DFA).w
	STW	d0, (W+$1DFC).w
	move.w	#$0008, d0
	STW	d0, (W+$1E02).w			; SEP #$20
	jsr	CODE_C30EC4
	rts

CODE_C37E16:
	jsr	CODE_C03C9E
	rts

CODE_C37E1B:
	LDW	(W+$0C04).w, d0			; REP #$20 : LDA $0C04
	addi.w	#$0190, d0
	bcc.s	CODE_C37E1B_nc
	STW	d0, (W+$0C04).w
	LDW	(W+$0C06).w, d3			; INC $0C06 (16-bit LE)
	addq.w	#1, d3
	STW	d3, (W+$0C06).w
	bra.s	CODE_C37E2C
CODE_C37E1B_nc:
	STW	d0, (W+$0C04).w
CODE_C37E2C:
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0	; LDA $1DC5 (odd)
	LDW	(W+$1DFA).w, d3
	cmp.w	d3, d0
	bne.s	CODE_C37E54
	move.w	#$0003, d0
	STW	d0, (W+$1E02).w
	LDWB	$05(a5), $06(a5), d0		; LDA $05 (odd)
	addi.w	#$0010, d0
	STWB	d0, $05(a5), $06(a5)
	move.b	#$08, d0			; SEP #$20
	move.b	d0, $01(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	move.b	#$F0, d0
	jsr	CODE_C30EB0
CODE_C37E54:
	rts

CODE_C37E57:
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	bpl.s	CODE_C37E91
	move.b	$0B(a5), d0
	lsl.b	#1, d0
	moveq	#0, d1
	move.b	d0, d1
	lea	(DATA_80C8C2+1).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C02D96
	move.b	#$30, d0
	jsr	CODE_C03205
	jsr	CODE_C30EE7
	subq.b	#1, (W+$0BBF).w
	subq.b	#1, (W+$0BC0).w
	subq.b	#1, (W+$0BC1).w
	subq.b	#1, (W+$0BC2).w
	subq.b	#1, (W+$0BC3).w
	subq.b	#1, (W+$0BC4).w
	subq.b	#1, (W+$0BC5).w
	clr.b	(W+$0BC6).w
	jsr	CODE_C108EF
	rts

CODE_C37E91:
	jsr	CODE_C03C9E
	rts

CODE_C37FEB:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C37FF9_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	jsr	CODE_C03C72
	rts

DATA_C37FF9_68k:
	dc.l	CODE_C37FFF
	dc.l	CODE_C38075
	dc.l	CODE_C380E7

CODE_C37FFF:
	move.b	(WRAM7E+$7D0B).l, d0		; LDA.l $7EFD0B
	move.b	d0, $15(a5)
	move.b	(WRAM7E+$7E0B).l, d0		; LDA.l $7EFE0B
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	#$02, d0
	move.b	d0, $0F(a5)
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$07, d0
	move.b	d0, $12(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	clr.b	$26(a5)
	move.b	$0B(a5), d0
	andi.b	#$7F, d0
	moveq	#0, d2
	move.b	d0, d2				; TAY
	lsl.b	#2, d0				; ASL : ASL : TAX
	moveq	#0, d1
	move.b	d0, d1
	lea	(DATA_80C8D2).l, a0
	move.b	(a0,d2.w), d0
	move.b	d0, $27(a5)
	LDWB	2(a0,d1.w), 3(a0,d1.w), d0	; REP #$20 : LDA DATA_80C8D2+2,x
	tst.b	$0B(a5)				; BIT $0A (16-bit: bit 15 = $0B bit 7)
	bpl.s	CODE_C3803B
	neg.w	d0				; EOR #$FFFF : INC
CODE_C3803B:
	STW	d0, $28(a5)
	clr.w	$1C(a5)				; STZ $1C
	clr.b	$1D(a5)				; STZ $1D (odd)
	clr.b	$1E(a5)
	LDWB	$05(a5), $06(a5), d0		; LDA $05 (odd)
	STW	d0, $18(a5)
	LDW	$08(a5), d0
	STW	d0, $1A(a5)
	move.w	#$C8CA, d0			; LDA #DATA_80C8CA
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	clr.w	$2A(a5)				; STZ $2A
	jsr	CODE_C10893
	bne.s	CODE_C38074
	STW	d1, $2A(a5)			; STX $2A (16-bit)
	lea	(W).w, a1
	addq.b	#1, (a1,d1.w)			; INC $0000,x
	move.w	#$0012, d0			; REP #$30 : LDA #$0012
	STWB	d0, $0A(a1,d1.w), $0B(a1,d1.w)	; STA $000A,x
	clr.b	$01(a1,d1.w)			; STZ $0001,x (16-bit)
	clr.b	$02(a1,d1.w)
	LDWB	$05(a5), $06(a5), d0		; LDA $05 (odd)
	STWB	d0, $05(a1,d1.w), $06(a1,d1.w)
	LDW	$08(a5), d0
	STWB	d0, $08(a1,d1.w), $09(a1,d1.w)
	move.l	a5, d0				; TDC
	subi.w	#$8000, d0
	STWB	d0, $32(a1,d1.w), $33(a1,d1.w)
CODE_C38074:
	rts

CODE_C38075:
	LDW	$18(a5), d0			; REP #$21 : LDA $18
	STW	d0, (W+$0010).w
	LDW	$1A(a5), d0
	STW	d0, (W+$0012).w
	LDW	$28(a5), d0
	LDW	$1C(a5), d3
	add.w	d3, d0				; ADC $1C (sets X = carry out)
	STW	d0, $1C(a5)			; preserves X
	move.b	$27(a5), d0			; SEP #$20 (preserves X)
	move.b	d0, (W+$0002).w
	move.b	#$00, d0
	tst.b	$29(a5)				; BIT $29 : BPL (preserves X)
	bpl.s	CODE_C38095
	move.b	#$FF, d0			; DEC (0 -> $FF without touching X)
CODE_C38095:
	move.b	$1E(a5), d3
	addx.b	d3, d0				; ADC $1E
	move.b	d0, $1E(a5)
	LDWB	$1D(a5), $1E(a5), d0		; REP #$20 : LDA $1D (odd)
	tst.w	d0				; BMI (LDWB sets N from low byte)
	bmi.s	CODE_C380A9
	cmpi.w	#$0168, d0			; CMP #$0168 : BCC
	blo.s	CODE_C380AE
	subi.w	#$0168, d0			; SBC #$0168 (C=1)
	bra.s	CODE_C380AC

CODE_C380A9:
	addi.w	#$0168, d0			; ADC #$0168 (C=0 when negative)
CODE_C380AC:
	STWB	d0, $1D(a5), $1E(a5)		; STA $1D (odd)
CODE_C380AE:
	LDWB	$1D(a5), $1E(a5), d0		; LDA $1D (odd)
	STW	d0, (W+$0000).w
	move.l	a5, -(sp)			; PHD
	lea	(W).w, a5			; PEA $0000 : PLD
	jsr	CODE_D88E74
	movea.l	(sp)+, a5			; PLD
	LDW	(W+$0014).w, d0
	STWB	d0, $05(a5), $06(a5)		; STA $05 (odd)
	LDW	(W+$0016).w, d0
	STW	d0, $08(a5)
	LDWB	$0B(a5), $0C(a5), d0		; LDA $0B (16-bit, odd)
	andi.w	#$007F, d0
	lsl.w	#2, d0
	move.w	d0, d1				; TAX (X16)
	move.w	d1, -(sp)			; PHX
	jsr	CODE_C10A7E
	move	sr, d7				; preserve carry across PLX
	move.w	(sp)+, d1			; PLX
	move	d7, ccr
	bcc.s	CODE_C380D9
	addq.w	#2, d1				; INX : INX
CODE_C380D9:
	lea	(DATA_80C8D4).l, a0
	LDWB	(a0,d1.w), 1(a0,d1.w), d0	; LDA DATA_80C8D4,x
	tst.b	$0B(a5)				; BIT $0A (16-bit: bit 15 = $0B bit 7)
	bpl.s	CODE_C380E4
	neg.w	d0				; EOR #$FFFF : INC
CODE_C380E4:
	STW	d0, $28(a5)
	rts

CODE_C39153:
	moveq	#0, d1
	move.b	$0B(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C39158_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C39158_68k:
	dc.l	CODE_C3915C
	dc.l	CODE_C391E6

CODE_C3915C:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C39166_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C9E
	rts

DATA_C39166_68k:
	dc.l	CODE_C3916E
	dc.l	CODE_C3918F
	dc.l	CODE_C391A4
	dc.l	CODE_C391E1

CODE_C3916E:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$06, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D0C).l, d0		; LDA.l $7EFD0C
	move.b	d0, $15(a5)
	move.b	(WRAM7E+$7E0C).l, d0		; LDA.l $7EFE0C
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	#$08, d0
	move.b	d0, $12(a5)
	move.b	#$05, d0
	jsr	CODE_C03C3C
	rts

CODE_C3918F:
	LDW	$0C(a5), d1			; REP #$31 : LDX $0C
	lea	(W).w, a1
	LDWB	$08(a1,d1.w), $09(a1,d1.w), d0
	STW	d0, $08(a5)
	LDWB	$05(a1,d1.w), $06(a1,d1.w), d0
	STWB	d0, $05(a5), $06(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C03C17
	rts

CODE_C391A4:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C391AE_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	rts

DATA_C391AE_68k:
	dc.l	CODE_C391B2
	dc.l	CODE_C391C4

CODE_C391B2:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.w	#$0180, d0			; REP #$20 : LDA #$0180
	STW	d0, $1A(a5)			; SEP #$20
	move.b	#$20, d0
	move.b	d0, $1C(a5)
	rts

CODE_C391C4:
	jsr	CODE_C10270
	LDW	$1C(a5), d0			; REP #$21 : LDA $1C
	andi.w	#$00FF, d0
	LDW	$1A(a5), d3
	add.w	d3, d0
	STW	d0, $1A(a5)			; SEP #$20
	jsr	CODE_C100F0
	bcc.s	CODE_C391E0
	jsr	CODE_C108EF
CODE_C391E0:
	rts
