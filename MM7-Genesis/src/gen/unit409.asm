; ---------------------------------------------------------------------------
; unit409: bank $C0 -- object routines CODE_C06DD6 .. CODE_C07094
; (state handlers of a $C0-resident enemy/NPC object).
; D = current object (a5), DB=$80, A8 X8 unless noted.
; ".b" on direct-page operands is address mode only; INC/DEC/STZ width follows
; the accumulator width.
; ---------------------------------------------------------------------------

CODE_C06DD6:
	move.b	$03(a5), d0
	bne	CODE_C06DE8
	move.b	#$40, d0
	move.b	d0, $32(a5)
	move.b	#$F6, d0
	moveq	#3, d2				; LDY #$03
	jsr	CODE_C031B7
	addq.b	#1, $03(a5)
CODE_C06DE8:
	subq.b	#1, $32(a5)
	bne	CODE_C06DFA
	addq.b	#1, $32(a5)
	jsr	CODE_C30312
	bcs	CODE_C06DFA			; carry-return convention
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C06DFA:
	rts

CODE_C06DFB:
	move.b	$03(a5), d0
	bne	CODE_C06E21
	move.w	#$FA60, d0			; REP #$20
	STW	d0, $1A(a5)
	move.b	#$10, d0
	move.b	d0, $1C(a5)
	move.b	#$80, d0
	move.b	d0, $3E(a5)
	move.b	#$09, d0
	jsr	CODE_C07276
	jsr	CODE_C302C0
	move.b	#$B0, d0
	jsr	CODE_C30EB0
	addq.b	#1, $03(a5)
CODE_C06E21:
	jsr	CODE_C0729E
	jsr	CODE_C03C17
	tst.b	$17(a5)				; BIT $17 : BPL
	bpl	CODE_C06E32
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C06E32:
	rts

CODE_C06E33:
	jsr	CODE_C0729E
	move.b	$03(a5), d0
	bne	CODE_C06E53
	jsr	CODE_C302D0
	bcc	CODE_C06E61			; carry-return convention
	move.b	#$08, d0
	jsr	CODE_C07276
	move.b	#$40, d0
	move.b	d0, $32(a5)
	move.b	$2E(a5), d0
	move.b	d0, $3B(a5)
	move.b	#$11, d0
	move.b	d0, $30(a5)
	addq.b	#1, $03(a5)
CODE_C06E53:
	subq.b	#1, $32(a5)
	bne	CODE_C06E61
	move.b	#$04, d0
	move.b	d0, $01(a5)
	move.b	#$00, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C06E61:
	rts

CODE_C06E62:
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 (odd)
	LDWB	(W+$0C05).w, (W+$0C06).w, d3
	cmp.w	d3, d0
	blo	CODE_C06E6E			; BCC
	STWB	d0, (W+$0C05).w, (W+$0C06).w
CODE_C06E6E:
	move.b	$34(a5), d0			; SEP #$20
	cmpi.b	#$09, d0
	bne	CODE_C06E7E
	jsr	CODE_C03C17
	tst.b	$17(a5)				; BIT $17 : BPL
	bpl	CODE_C06E91
CODE_C06E7E:
	move.b	$08(a5), d0
	cmp.b	(W+$0C08).w, d0			; SEC : SBC #0 : CMP.w $0C08
	bhs	CODE_C06E7E_c1			; BCS (LDA #imm would clear C)
	move.b	#$08, d0
	bra	CODE_C06E8E
CODE_C06E7E_c1:
	move.b	#$07, d0
CODE_C06E8E:
	jsr	CODE_C07276
CODE_C06E91:
	move.b	$35(a5), d0
	or.b	d0, $14(a5)			; TSB.b $14
	move.b	$3A(a5), d0
	beq	CODE_C06EA2
	move.b	(W+$00D2).w, d0
	andi.b	#$01, d0
	beq	CODE_C06EA2
	subq.b	#1, $3A(a5)
CODE_C06EA2:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C06EB2_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C0736F
	jsr	CODE_C03C9E
	jsr	CODE_C072C8
	rts

DATA_C06EB2_68k:
	dc.l	CODE_C06EB8
	dc.l	CODE_C06EF0
	dc.l	CODE_C06FAF

CODE_C06EB8:
	move.b	$03(a5), d0
	bne	CODE_C06ED5
	move.b	#$10, d0
	move.b	d0, $1C(a5)
	clr.b	$18(a5)
	clr.b	$19(a5)
	move.b	#$40, d0
	move.b	d0, $32(a5)
	jsr	CODE_C1023D
	andi.b	#$03, d0
	addq.b	#4, d0				; CLC : ADC #$04
	move.b	d0, $33(a5)
	addq.b	#1, $03(a5)
CODE_C06ED5:
	jsr	CODE_C0729E
	subq.b	#1, $32(a5)
	bne	CODE_C06EEF
	move.b	#$30, d0
	move.b	d0, $32(a5)
	subq.b	#1, $33(a5)
	bne	CODE_C06EEC
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	bra	CODE_C06EEF
CODE_C06EEC:
	jsr	CODE_C07318
CODE_C06EEF:
	rts

CODE_C06EF0:
	move.b	$03(a5), d0
	bne	CODE_C06F4B
	move.b	#$C0, d0
	move.b	d0, (W+$00C5).w
	move.b	#$33, d0
	move.b	d0, (W+$00BD).w
	move.b	#$22, d0
	move.b	d0, (W+$00BC).w
	move.b	#$1F, d0
	move.b	d0, (W+$00BF).w
	clr.b	(W+$00BE).w
	clr.b	(W+$00C0).w
	clr.b	(W+$00BB).w
	clr.b	(W+$00C1).w
	clr.b	(W+$00C2).w
	move.b	#$17, d0
	move.b	d0, (W+$00BA).w
	move.b	#$10, d0
	move.b	d0, $1C(a5)
	clr.b	$18(a5)
	clr.b	$19(a5)
	jsr	CODE_C0079D
	jsr	CODE_C074D7
	move.w	#$0069, d2			; LDY #$69
	jsr	CODE_C0076F
	move.b	#$60, d0
	move.b	d0, $32(a5)
	clr.b	$3C(a5)
	move.b	#$72, d0
	jsr	CODE_C031DA
	move.b	#$02, d0
	move.b	d0, $33(a5)
	move.b	#$00, d0
	move.b	d0, $36(a5)
	move.b	#$02, d0
	move.b	d0, $37(a5)
	addq.b	#1, $03(a5)
CODE_C06F4B:
	jsr	CODE_C0729E
	subq.b	#1, $32(a5)
	bne	CODE_C06F95
	move.b	#$01, d0
	move.b	d0, $32(a5)
	move.b	#$04, d0
	move.b	d0, $3C(a5)
	move.b	$36(a5), d0
	add.b	$33(a5), d0			; CLC : ADC $33
	move.b	d0, $36(a5)
	bpl	CODE_C06F6D
	move.b	#$01, d0
	move.b	d0, $33(a5)
	move.b	#$00, d0
	move.b	d0, $36(a5)
	bra	CODE_C06F95
CODE_C06F6D:
	cmpi.b	#$1C, d0
	bne	CODE_C06F95
	move.b	#$FF, d0
	move.b	d0, $33(a5)
	move.b	#$1B, d0
	move.b	d0, $36(a5)
	subq.b	#1, $37(a5)
	bne	CODE_C06F95
	move.w	#$0069, d2			; LDY #$69
	jsr	CODE_C00791
	clr.b	(W+$00BC).w
	clr.b	(W+$00BD).w
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$5E, d0
	jsr	CODE_C031DA
CODE_C06F95:
	jsr	CODE_C1023D
	andi.b	#$1F, d0
	move.b	d0, (W+$00BE).w
	ror.w	#8, d0				; XBA
	andi.b	#$1F, d0
	move.b	d0, (W+$00C0).w
	move.b	$36(a5), d0
	moveq	#0, d1
	move.b	$3C(a5), d1			; LDX $3C
	jsr	CODE_C074EA
	jsr	CODE_C07456
	rts

CODE_C06FAF:
	move.b	$03(a5), d0
	bne	CODE_C06FD1
	jsr	CODE_C0729E
	move.w	#$0200, d0			; REP #$20
	STW	d0, $18(a5)
	LDWB	$05(a5), $06(a5), d0
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d3
	sub.w	d3, d0				; SEC : SBC.w $1DC5
	cmpi.w	#$00C0, d0
	blo	CODE_C06FD0			; BCC
	move.b	#$40, d0
	move.b	d0, $32(a5)
	addq.b	#1, $03(a5)
CODE_C06FD0:
	rts
CODE_C06FD1:
	jsr	CODE_C0729E
	move.w	#$FF00, d0			; REP #$20
	STW	d0, $18(a5)
	LDWB	$05(a5), $06(a5), d0
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d3
	sub.w	d3, d0				; SEC : SBC.w $1DC5
	cmpi.w	#$0040, d0
	bhs	CODE_C06FEF			; BCS
	move.b	#$00, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	rts
CODE_C06FEF:
	subq.b	#1, $32(a5)
	move.b	$32(a5), d0
	cmpi.b	#$3F, d0
	bne	CODE_C06FFB
	move.b	#$40, d0
	or.b	d0, $38(a5)			; TSB.b $38
CODE_C06FFB:
	cmpi.b	#$28, d0
	bne	CODE_C07003
	move.b	#$80, d0
	or.b	d0, $38(a5)			; TSB.b $38
CODE_C07003:
	rts

CODE_C07004:
	jsr	CODE_C07281
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C07021_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C30450
	jsr	CODE_C3054F
	jsr	CODE_C03C9E
	move.b	$39(a5), d0
	bpl	CODE_C07020
	move.b	#$14, d0
	move.b	d0, $01(a5)
CODE_C07020:
	rts

DATA_C07021_68k:
	dc.l	CODE_C07025
	dc.l	CODE_C07048

CODE_C07025:
	move.b	$03(a5), d0
	bne	CODE_C07039
	move.b	#$00, d0
	jsr	CODE_C07276
	tst.b	$38(a5)				; BIT $38 : BPL
	bpl	CODE_C07047
	addq.b	#1, $03(a5)
	move.b	#$01, d0
	jsr	CODE_C07276
CODE_C07039:
	tst.b	$17(a5)				; BIT $17 : BPL
	bpl	CODE_C07043
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C07043:
	jsr	CODE_C03C17
CODE_C07047:
	rts

CODE_C07048:
	move.b	$03(a5), d0
	bne	CODE_C07078
	jsr	CODE_C074C6			; REP #$10 : returns X (16-bit) and Z
	bne	CODE_C0706F
	lea	(W).w, a0
	move.b	#$08, d0
	move.b	d0, $0B(a0,d1.w)		; STA.w $000B,x
	move.w	a5, d0				; REP #$21 : TDC
	subi.w	#$8000, d0
	move.b	d0, $3E(a0,d1.w)		; STA.w $003E,x
	ror.w	#8, d0
	move.b	d0, $3F(a0,d1.w)
	ror.w	#8, d0
	LDWB	$05(a5), $06(a5), d0
	addi.w	#$FFE0, d0			; ADC #$FFE0 (C=0)
	move.b	d0, $05(a0,d1.w)		; STA.w $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0
	addi.w	#$FFD8, d0			; CLC : ADC #$FFD8
	move.b	d0, $08(a0,d1.w)		; STA.w $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
CODE_C0706F:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$02, d0
	jsr	CODE_C07276
	addq.b	#1, $03(a5)
CODE_C07078:
	jsr	CODE_C03C17
	tst.b	$17(a5)				; BIT $17 : BPL
	bpl	CODE_C07094
	LDW	$3E(a5), d1			; REP #$10 : LDX $3E
	lea	(W).w, a0
	move.b	$38(a0,d1.w), d0
	andi.b	#$7F, d0
	move.b	d0, $38(a0,d1.w)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	#$00, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C07094:
	rts
