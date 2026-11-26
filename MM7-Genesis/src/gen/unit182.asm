; ---------------------------------------------------------------------------
; unit182: Segmented enemy states/helpers & rolling/patrol enemy init
; (CODE_C211FB..CODE_C2175F). D = object (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C211FB: segmented enemy dive/climb state --------------------------
CODE_C211FB:
	move.b	$03(a5), d0
	bne.s	CODE_C2120E
	move.b	#$01, d0
	jsr	CODE_C03C3C
	move.b	#$04, d0
	move.b	d0, $32(a5)
	bsr.w	CODE_C2137B
	addq.b	#1, $03(a5)			; INC $03
CODE_C2120E:
	jsr	CODE_C03C17
	jsr	CODE_C102CD
	bsr.w	CODE_C213A5
	; REP #$30 (A16 X16)
	LDW	$36(a5), d1			; LDX $36
	bne.s	CODE_C21223
	LDW	$3C(a5), d0
	beq.s	CODE_C21238
CODE_C21223:
	LDW	$3C(a5), d0
	beq.s	CODE_C21232
	LDWB	$05(a5), $06(a5), d3
	cmp.w	d3, d0				; CMP $05 (SNES C = $3C >= $05)
	scc	d4
	add.b	d4, d4				; X = SNES C
	roxl.b	#1, d0				; SEP #$20 : ROL
	move.b	$1E(a5), d3
	eor.b	d3, d0
	andi.b	#$01, d0
	bne.s	CODE_C2124E
CODE_C21232:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	bsr.w	CODE_C2138F
	rts

CODE_C21238:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	$32(a5), d0
	bne.s	CODE_C2125E
	moveq	#$08, d2			; LDY #$08
	jsr	CODE_C301CB
	bcc.s	CODE_C21262
	; REP #$20 (A16 X8)
	LDWB	$05(a5), $06(a5), d0
	STW	d0, $3C(a5)
	; SEP #$20 (A8 X8)
CODE_C2124E:
	move.b	#$18, d0
	btst	#6, $14(a5)			; BIT $14 : BVC
	beq.s	CODE_C21256
	move.b	#$08, d0
CODE_C21256:
	move.b	d0, $33(a5)
	move.b	#$06, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C2125E:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	subq.b	#1, $32(a5)			; DEC $32
CODE_C21262:
	bsr.w	CODE_C2138F
	rts

; -- CODE_C21266: segmented enemy horizontal exit ---------------------------
CODE_C21266:
	move.b	$03(a5), d0
	bne.s	CODE_C2127B
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$00, d0
	move.b	$14(a5), d3
	eor.b	d3, d0
	move.b	d0, $14(a5)
	bsr.w	CODE_C2137B
	addq.b	#1, $03(a5)			; INC $03
CODE_C2127B:
	jsr	CODE_C03C17
	jsr	CODE_C102CD
	bsr.w	CODE_C2138F
	rts

; -- CODE_C21287: segmented enemy enraged (1.5x horizontal speed) -----------
CODE_C21287:
	move.b	$03(a5), d0
	bne.s	CODE_C212B1
	move.b	#$18, d0
	btst	#6, $14(a5)			; BIT $14 : BVC
	beq.s	CODE_C21293
	move.b	#$08, d0
CODE_C21293:
	move.b	d0, $33(a5)
	bsr.w	CODE_C2137B
	; REP #$20 (A16 X8)
	clr.w	$1A(a5)				; STZ $1A (A16)
	LDW	$18(a5), d0			; LDA $18 : ASL : LDA $18 : ROR (signed >> 1)
	asr.w	#1, d0
	LDW	$18(a5), d3
	add.w	d3, d0				; CLC : ADC $18
	STW	d0, $18(a5)
	; SEP #$20 (A8 X8)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	addq.b	#1, $03(a5)			; INC $03
CODE_C212B1:
	jsr	CODE_C03C17
	jsr	CODE_C102CD
	rts

; -- CODE_C212BA: segmented enemy destroy/despawn dispatch ------------------
CODE_C212BA:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C212C0_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_C212C0,x)
	rts

DATA_C212C0_68k:
	dc.l	CODE_C212C4
	dc.l	CODE_C21308

CODE_C212C4:
	jsr	CODE_C10165
	; REP #$10 (A8 X16)
	LDW	$36(a5), d1			; LDX $36
	bne.s	CODE_C212E4
	LDW	$38(a5), d1			; LDX $38
	beq.s	CODE_C212DD
	lea	(W).w, a0
	addq.b	#1, $35(a0,d1.w)		; INC $0035,x
	clr.b	$36(a0,d1.w)			; STZ $0036,x
	clr.b	$37(a0,d1.w)			; STZ $0037,x
	bra.s	CODE_C212F2

CODE_C212DD:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	jsr	CODE_C108DE
	rts

CODE_C212E4:
	LDW	$38(a5), d2			; LDY $38
	beq.s	CODE_C212F9
	; REP #$20 (A16 X16)
	lea	(W).w, a0
	move.w	d2, d0				; TYA
	move.b	d0, $38(a0,d1.w)		; STA $0038,x
	ror.w	#8, d0
	move.b	d0, $39(a0,d1.w)
	ror.w	#8, d0
	move.w	d1, d0				; TXA
	move.b	d0, $36(a0,d2.w)		; STA $0036,y
	ror.w	#8, d0
	move.b	d0, $37(a0,d2.w)
	ror.w	#8, d0
CODE_C212F2:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C108EF
	rts

CODE_C212F9:
	; REP #$20 (A16 X16)
	lea	(W).w, a0
	clr.b	$38(a0,d1.w)			; STZ $0038,x (A16)
	clr.b	$39(a0,d1.w)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$02, d0
	jsr	CODE_C107BF
	bra.s	CODE_C212F2

CODE_C21308:
	; REP #$10 (A8 X16)
	LDW	$36(a5), d1			; LDX $36
	bne.s	CODE_C21324
	LDW	$38(a5), d1			; LDX $38
	bne.s	CODE_C21319
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	jsr	CODE_C108DE
	rts

CODE_C21319:
	lea	(W).w, a0
	clr.b	$0B(a0,d1.w)			; STZ $000B,x
	clr.b	$36(a0,d1.w)			; STZ $0036,x
	clr.b	$37(a0,d1.w)			; STZ $0037,x
	bra.s	CODE_C2132C

CODE_C21324:
	LDW	$36(a5), d1			; LDX $36
	lea	(W).w, a0
	clr.b	$38(a0,d1.w)			; STZ $0038,x
	clr.b	$39(a0,d1.w)			; STZ $0039,x
CODE_C2132C:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C108EF
	rts

; -- CODE_C21333: spawn trailing segment linked to self ---------------------
CODE_C21333:
	; REP #$10 (A8 X16)
	jsr	CODE_C10889			; returns X16, Z=1 on success
	bne.w	CODE_C21378
	STW	d1, $38(a5)			; STX $38
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	$0B(a5), d0
	addq.b	#1, d0
	move.b	d0, $0B(a0,d1.w)		; STA $000B,x
	move.b	#$05, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	move.b	$14(a5), d0
	move.b	d0, $14(a0,d1.w)		; STA $0014,x
	move.b	$33(a5), d0
	move.b	d0, $33(a0,d1.w)		; STA $0033,x
	; REP #$20 (A16 X16)
	LDW	$0C(a5), d0
	move.b	d0, $0C(a0,d1.w)		; STA $000C,x
	ror.w	#8, d0
	move.b	d0, $0D(a0,d1.w)
	ror.w	#8, d0
	move.w	#$0020, d0
	btst	#6, $14(a5)			; BIT $13 (A16: V = bit 6 of $14) : BVC
	beq.s	CODE_C21366
	move.w	#$FFE0, d0
CODE_C21366:
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; CLC : ADC $05
	move.b	d0, $05(a0,d1.w)		; STA $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0
	move.b	d0, $08(a0,d1.w)		; STA $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	move.b	d0, $36(a0,d1.w)		; STA $0036,x
	ror.w	#8, d0
	move.b	d0, $37(a0,d1.w)
	ror.w	#8, d0
	move.w	#$0000, d0
CODE_C21378:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C2137B: load velocity ($18, $1A) from direction table $33 ---------
CODE_C2137B:
	move.b	$33(a5), d0
	lsl.b	#2, d0				; ASL : ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX
	; REP #$20 (A16 X8)
	lea	(DATA_80E893).l, a0
	move.b	1(a0,d1.w), d0			; LDA DATA_80E893,x
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STW	d0, $18(a5)
	move.b	3(a0,d1.w), d0			; LDA DATA_80E893+2,x
	lsl.w	#8, d0
	move.b	2(a0,d1.w), d0
	STW	d0, $1A(a5)
	; SEP #$20
	rts

; -- CODE_C2138F: propagate rage flag $35 to trailing segment ---------------
CODE_C2138F:
	; REP #$10 (A8 X16)
	move.b	$35(a5), d0
	beq.s	CODE_C213A2
	LDW	$38(a5), d1			; LDX $38
	beq.s	CODE_C2139C
	lea	(W).w, a0
	addq.b	#1, $35(a0,d1.w)		; INC $0035,x
CODE_C2139C:
	move.b	#$08, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C213A2:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

; -- CODE_C213A5: copy turn waypoints ($3A, $3C) from leading segment -------
CODE_C213A5:
	; REP #$30 (A16 X16)
	LDW	$36(a5), d1			; LDX $36
	beq.s	CODE_C213D2
	lea	(W).w, a0
	LDW	$3A(a5), d0
	bne.s	CODE_C213C2
	move.b	$3B(a0,d1.w), d0		; LDA $003A,x
	lsl.w	#8, d0
	move.b	$3A(a0,d1.w), d0
	STW	d0, $3A(a5)
	LDWB	$05(a5), $06(a5), d3
	cmp.w	d3, d0				; CMP $05 (SNES C = $3A >= $05)
	scc	d4
	add.b	d4, d4				; X = SNES C
	roxl.b	#1, d0				; SEP #$20 : ROL
	move.b	d0, $1D(a5)
	move.b	$34(a0,d1.w), d0		; LDA $0034,x
	move.b	d0, $34(a5)
	; REP #$20
CODE_C213C2:
	LDW	$3C(a5), d0
	bne.s	CODE_C213D2
	move.b	$3D(a0,d1.w), d0		; LDA $003C,x
	lsl.w	#8, d0
	move.b	$3C(a0,d1.w), d0
	STW	d0, $3C(a5)
	LDW	$3A(a5), d3
	cmp.w	d3, d0				; CMP $3A (SNES C = $3C >= $3A)
	scc	d4
	add.b	d4, d4				; X = SNES C
	roxl.b	#1, d0				; SEP #$20 : ROL
	move.b	d0, $1E(a5)
CODE_C213D2:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C216F4: rolling/tumbling enemy main handler -----------------------
CODE_C216F4:
	; REP #$20 : SEP #$20
	move.b	$35(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C21739_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_C21739,x)
	jsr	CODE_C10301
	move.b	#$02, d0
	move.b	d0, $30(a5)
	jsr	CODE_C30450
	beq.s	CODE_C21726
	bcs.s	CODE_C21726
	bpl.s	CODE_C21722
	jsr	CODE_C10165
	move.b	#$01, d0
	jsr	CODE_C107BF
	jsr	CODE_C108DE
	rts

CODE_C21722:
	move.b	#$0E, d0
	andi.b	#$F1, $14(a5)			; TRB $14
CODE_C21726:
	jsr	CODE_C3054F
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcc.s	CODE_C21738
	jsr	CODE_C108DE
CODE_C21738:
	rts

DATA_C21739_68k:
	dc.l	CODE_C2173D
	dc.l	CODE_C21760

CODE_C2173D:
	jsr	CODE_C3024A
	move.b	$14(a5), d0
	move.b	d0, $35(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	moveq	#$00, d2			; LDY #$00
	move.b	$0B(a5), d0
	move.b	d0, $33(a5)
	beq.s	CODE_C21755
	moveq	#$0A, d2			; LDY #$0A
CODE_C21755:
	move.b	d2, $34(a5)			; STY $34
	clr.b	$29(a5)
	move.b	#$08, d0
	move.b	d0, $32(a5)
	jmp	CODE_C217E9			; BRL CODE_C217E9 (unit183)
