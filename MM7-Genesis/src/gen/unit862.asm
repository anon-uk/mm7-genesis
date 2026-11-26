; ---------------------------------------------------------------------------
; unit862: Bank $D8 boss state routines (CODE_D8C065..CODE_D8C338).
; DB = $80, D = object slot (a5), A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_D8C065:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8C06A_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_D8C06A_68k:
	dc.l	CODE_D8C076
	dc.l	CODE_D8C095
	dc.l	CODE_D8C109
	dc.l	CODE_D8C142
	dc.l	CODE_D8C156
	dc.l	CODE_D8C173

CODE_D8C076:
	clr.b	$18(a5)				; REP #$20 : STZ $18 : STZ $1A : SEP #$20
	clr.b	$19(a5)
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	d0, $29(a5)
	move.b	#$A0, d0
	move.b	d0, $34(a5)
	move.b	#$A0, d0
	moveq	#$02, d1			; LDX #$02
	jsr	CODE_C0265B
	rts

CODE_D8C095:
	subq.b	#1, $34(a5)
	beq	CODE_D8C104
	jsr	CODE_C1023D
	andi.b	#$0F, d0
	cmpi.b	#$06, d0
	bpl	CODE_D8C101
	jsr	CODE_C1083B			; returns X16 in d1, Z=1 if slot found
	bne	CODE_D8C101
	lea	(W).w, a0
	move.b	#$06, d0
	move.b	d0, $0A(a0,d1.w)
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	jsr	CODE_C1023D
	move.b	d0, (W+$0000).w
	clr.b	(W+$0001).w
	move.b	(W+$00D2).w, d0
	andi.b	#$01, d0
	beq.s	CODE_D8C0CE
	LDW	(W+$0000).w, d0			; REP #$20 : LDA $0000 : EOR #$FFFF : INC : STA $0000
	neg.w	d0
	STW	d0, (W+$0000).w
CODE_D8C0CE:
	lea	(W).w, a1
	LDW	(W+$1DC8).w, d0			; REP #$20 : LDA $1DC8 : CLC : ADC #$0010 : CLC : ADC $35
	addi.w	#$0010, d0
	LDWB	$35(a5), $36(a5), d3
	add.w	d3, d0
	STWB	d0, $08(a1,d1.w), $09(a1,d1.w)
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0	; LDA $1DC5 (odd) : CLC : ADC #$00C0 : CLC : ADC $0000
	addi.w	#$00C0, d0
	LDW	(W+$0000).w, d3
	add.w	d3, d0
	STWB	d0, $05(a1,d1.w), $06(a1,d1.w)
	jsr	CODE_C1023D
	andi.w	#$0003, d0
	move.w	d0, d2				; TAY
	lea	(W).w, a1
	lea	(DATA_80BE42).l, a0
	move.b	(a0,d2.w), d0
	move.b	d0, $0B(a1,d1.w)
	lea	(DATA_80BE46).l, a0
	move.b	(a0,d2.w), d0
	move.b	d0, $1C(a1,d1.w)
CODE_D8C101:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

CODE_D8C104:
	move.b	#$04, d0
	move.b	d0, $03(a5)
	rts

CODE_D8C109:
	jsr	CODE_C102A9
	LDW	(W+$1DC8).w, d0			; REP #$21 : LDA $1DC8 : ADC #$0050 : CMP $08 : SEP #$20 : BCS
	addi.w	#$0050, d0
	LDWB	$08(a5), $09(a5), d3
	cmp.w	d3, d0
	bhs.s	CODE_D8C141
	jsr	CODE_C10301
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq.s	CODE_D8C141
	move.b	#$2D, d0
	jsr	CODE_C031DA
	move.b	#$07, d0
	jsr	CODE_C03C3C
	move.b	#$20, d0
	moveq	#$04, d1			; LDX #$04
	jsr	CODE_C0265B
	move.b	#$06, d0
	move.b	d0, $03(a5)
	jsr	CODE_C302C0
CODE_D8C141:
	rts

CODE_D8C142:
	jsr	CODE_D8CC64
	bcs.s	CODE_D8C155
	move.b	#$08, d0
	move.b	d0, $03(a5)
	move.b	#$08, d0
	jsr	CODE_C03C3C
	move.b	#$3C, d0
	move.b	d0, $34(a5)
CODE_D8C155:
	rts

CODE_D8C156:
	subq.b	#1, $34(a5)
	bne.s	CODE_D8C172
	move.b	#$0A, d0
	move.b	d0, $03(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	LDWB	$3E(a5), $3F(a5), d1		; REP #$10 : LDX $3E
	lea	(W).w, a0
	move.b	#$02, d0
	move.b	d0, $02(a0,d1.w)
	clr.b	$03(a0,d1.w)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
CODE_D8C172:
	rts

CODE_D8C173:
	LDWB	$3E(a5), $3F(a5), d1		; REP #$10 : LDX $3E
	lea	(W).w, a0
	move.b	$02(a0,d1.w), d0
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	tst.b	d0				; BNE
	bne.s	CODE_D8C185
	move.b	#$04, d0
	move.b	d0, $33(a5)
	jmp	CODE_D8CC71

CODE_D8C185:
	rts

CODE_D8C186:
	subq.b	#1, $34(a5)
	bne.s	CODE_D8C190
	move.b	$33(a5), d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_D8C190:
	rts

CODE_D8C191:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8C196_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_D8C196_68k:
	dc.l	CODE_D8C1A2
	dc.l	CODE_D8C1BC
	dc.l	CODE_D8C1C9
	dc.l	CODE_D8C22B
	dc.l	CODE_D8C238
	dc.l	CODE_D8C252

CODE_D8C1A2:
	clr.b	$18(a5)				; REP #$20 : STZ $18
	clr.b	$19(a5)
	move.w	#$0400, d0			; LDA #$0400 : STA $1A : SEP #$20
	STWB	d0, $1A(a5), $1B(a5)
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	move.b	#$09, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $03(a5)
	rts

CODE_D8C1BC:
	jsr	CODE_D8CC64
	bcs.s	CODE_D8C1C8
	move.b	#$04, d0
	move.b	d0, $03(a5)
	jsr	CODE_D8CD4E
CODE_D8C1C8:
	rts

CODE_D8C1C9:
	jsr	CODE_C102A9
	move.b	$1B(a5), d0
	bpl.s	CODE_D8C1DF
	LDWB	$1A(a5), $1B(a5), d0		; REP #$20 : LDA $1A : CMP #$FA00 : BCS
	cmpi.w	#$FA00, d0
	bhs.s	CODE_D8C1DF
	move.w	#$FA00, d0
	STWB	d0, $1A(a5), $1B(a5)
CODE_D8C1DF:
	jsr	CODE_C10301
	move.b	$25(a5), d0
	btst	#0, d0				; BIT #$01 : BEQ
	beq.s	CODE_D8C1EF
	clr.b	$1A(a5)
	clr.b	$1B(a5)
CODE_D8C1EF:
	move.b	$1B(a5), d0
	bpl.s	CODE_D8C22A
	move.b	#$08, d0
	jsr	CODE_C03C3C
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq.s	CODE_D8C22A
	move.b	#$A0, d0
	moveq	#$02, d1			; LDX #$02
	jsr	CODE_C0265B
	move.b	#$2D, d0
	jsr	CODE_C031DA
	move.b	#$07, d0
	jsr	CODE_C03C3C
	move.b	#$06, d0
	move.b	d0, $03(a5)
	LDWB	$2C(a5), $2D(a5), d1		; REP #$10 : LDX $2C
	lea	(W).w, a0
	move.b	#$04, d0
	move.b	d0, $01(a0,d1.w)
	clr.b	$2C(a5)
	clr.b	$2D(a5)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	#$A0, d0
	move.b	d0, $34(a5)
CODE_D8C22A:
	rts

CODE_D8C22B:
	bsr	CODE_D8C095
	jsr	CODE_D8CC64
	bcs.s	CODE_D8C237
	move.b	#$08, d0
	move.b	d0, $03(a5)
CODE_D8C237:
	rts

CODE_D8C238:
	bsr	CODE_D8C095
	move.b	$34(a5), d0
	cmpi.b	#$40, d0
	bne.s	CODE_D8C247
	jsr	CODE_D8CD2B
	jsr	CODE_D8CCC3
CODE_D8C247:
	move.b	$03(a5), d0
	cmpi.b	#$04, d0
	bne.s	CODE_D8C251
	move.b	#$0A, d0
	move.b	d0, $03(a5)
CODE_D8C251:
	rts

CODE_D8C252:
	move.b	#$06, d0
	move.b	d0, $33(a5)
	move.b	#$01, d0
	move.b	d0, $34(a5)
	jmp	CODE_D8CC75

CODE_D8C25D:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8C262_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_D8C262_68k:
	dc.l	CODE_D8C26C
	dc.l	CODE_D8C293
	dc.l	CODE_D8C293
	dc.l	CODE_D8C2BA
	dc.l	CODE_D8C33B

CODE_D8C26C:
	move.b	$37(a5), d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq.s	CODE_D8C27D
	move.b	#$08, d0
	move.b	d0, $33(a5)
	move.b	#$01, d0
	move.b	d0, $34(a5)
	jmp	CODE_D8CC75

CODE_D8C27D:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	LDWB	$3E(a5), $3F(a5), d1		; REP #$10 : LDX $3E
	lea	(W).w, a0
	move.b	#$04, d0
	move.b	d0, $02(a0,d1.w)
	clr.b	$03(a0,d1.w)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	jsr	CODE_D8CD4E
	rts

CODE_D8C293:
	move.b	#$00, d0
	jsr	CODE_C03C3C
	clr.b	$1C(a5)
	clr.b	$1A(a5)				; REP #$30 : STZ $1A
	clr.b	$1B(a5)
	move.w	#$0200, d0			; BIT $14 : LDA #$0200 : LDX #$0020 : BVS
	move.w	#$0020, d1
	btst	#6, $14(a5)
	bne.s	CODE_D8C2AF
	move.w	#$FE00, d0
	move.w	#$FFE0, d1
CODE_D8C2AF:
	STWB	d0, $18(a5), $19(a5)
	STWB	d1, $1D(a5), $1E(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$06, d0
	move.b	d0, $03(a5)
	rts

CODE_D8C2BA:
	jsr	CODE_C1028F
	move.b	$37(a5), d0			; REP #$10 : LDA $37 : BIT #$04 : BNE
	btst	#2, d0
	bne	CODE_D8C338
	move.w	#$BECD, d1			; LDX #DATA_80BECD : STX $23
	STWB	d1, $23(a5), $24(a5)
	LDWB	$3C(a5), $3D(a5), d1		; LDX $3C
	jsr	CODE_C30371
	move	sr, d7				; preserve carry across SEP #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move	d7, ccr
	bcc.w	CODE_D8C338
	move.b	#$08, d0
	move.b	d0, $03(a5)
	move.b	#$04, d0
	move.b	d0, $34(a5)
	LDWB	$2C(a5), $2D(a5), d1		; REP #$10 : BIT $14 : LDX $2C
	lea	(W).w, a0
	move.b	#$04, d0
	move.b	d0, $01(a0,d1.w)
	clr.b	$2C(a5)				; REP #$20 : STZ $2C
	clr.b	$2D(a5)
	LDWB	$18(a5), $19(a5), d0		; LDA $18 : EOR #$FFFF : INC
	neg.w	d0
	bmi.s	CODE_D8C2FC
	lsr.w	#6, d0
	bra.s	CODE_D8C305

CODE_D8C2FC:
	lsr.w	#6, d0
	ori.w	#$FF00, d0
CODE_D8C305:
	STWB	d0, $1D(a5), $1E(a5)		; STA $1D : SEP #$20
	LDWB	$3E(a5), $3F(a5), d1		; LDX $3E
	lea	(W).w, a0
	move.b	#$06, d0
	move.b	d0, $03(a0,d1.w)
	clr.b	$1C(a0,d1.w)			; STZ $001C,x
	LDWB	$3C(a5), $3D(a5), d0		; REP #$20 : LDA $3C : STA $003C,x
	STWB	d0, $3C(a0,d1.w), $3D(a0,d1.w)
	clr.b	$1A(a0,d1.w)			; STZ $001A,x (16)
	clr.b	$1B(a0,d1.w)
	LDWB	$18(a5), $19(a5), d0		; LDA $18 : STA $0018,x : BMI
	STWB	d0, $18(a0,d1.w), $19(a0,d1.w)
	tst.w	d0
	bmi.s	CODE_D8C330
	move.w	#$0080, d0
	STWB	d0, $1D(a0,d1.w), $1E(a0,d1.w)
	bra.s	CODE_D8C336

CODE_D8C330:
	move.w	#$FF80, d0
	STWB	d0, $1D(a0,d1.w), $1E(a0,d1.w)
CODE_D8C336:
CODE_D8C338:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts
