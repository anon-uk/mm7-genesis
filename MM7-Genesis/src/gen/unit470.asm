; ---------------------------------------------------------------------------
; unit470: Bank $C1 state machine, dispatched from CODE_C17271 (unit466) via
;          DATA_C17277_68k: states CODE_C17289, C1733F, C17383, C173DB.
; D = object (a5), DB = $80, A8 X8 unless noted.  Each state is entered with a
; plain JSR from C17271 and returns with RTS; the SNES JSL helpers are jsr.
; Sub-state tables are JMP (tbl,x) / JSR (tbl,x) on $03 (word-sized entries
; become long entries here).
; ---------------------------------------------------------------------------

; -- CODE_C17289 ------------------------------------------------------------
CODE_C17289:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX.b $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C1728E_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP.w (DATA_C1728E,x)

	even
DATA_C1728E_68k:
	dc.l	CODE_C17298
	dc.l	CODE_C172A0
	dc.l	CODE_C172C9
	dc.l	CODE_C17300
	dc.l	CODE_C17324

CODE_C17298:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$60, d0
	move.b	d0, $32(a5)
CODE_C172A0:
	subq.b	#1, $32(a5)			; DEC.b $32 : BNE
	bne	CODE_C172C8
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	d0, $29(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.w	#$FE40, d0			; REP #$20
	STW	d0, $18(a5)
	move.w	#$0000, d0
	STW	d0, $1A(a5)
	move.b	#$30, d0			; SEP #$20
	move.b	d0, $1C(a5)
	move.b	#$40, d0
	andi.b	#$BF, $14(a5)			; TRB.b $14 (A = $40)
	clr.b	$25(a5)
CODE_C172C8:
	rts

CODE_C172C9:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_C172E7
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	move.b	#$C0, d0
	move.b	d0, $32(a5)
	jsr	CODE_C30A2F
	move.b	#$B4, d0
	jsr	CODE_C30EA6
CODE_C172E7:
	jsr	CODE_C102A9
	jsr	CODE_C17F46
	jsr	CODE_C10301
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

CODE_C17300:
	subq.b	#1, $32(a5)
	bne	CODE_C17317
	move.b	#$08, d0
	move.b	d0, $03(a5)
	move.w	#$012C, d0			; REP #$20
	STW	d0, $32(a5)
	move.b	#$2E, d0			; SEP #$20
	jsr	CODE_C030B7
CODE_C17317:
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

CODE_C17324:
	LDW	$32(a5), d3			; REP #$20 : DEC.b $32 (16-bit)
	subq.w	#1, d3
	STW	d3, $32(a5)
	tst.w	d3				; SEP #$20 : BNE
	bne	CODE_C17332
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C17332:
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

; -- CODE_C1733F ------------------------------------------------------------
CODE_C1733F:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX.b $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C17351_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR.w (DATA_C17351,x)
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

	even
DATA_C17351_68k:
	dc.l	CODE_C17357
	dc.l	CODE_C1736A
	dc.l	CODE_C17378

CODE_C17357:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$08, d0
	jsr	CODE_C03C3C
	move.b	#$9A, d0
	jsr	CODE_C2CE03
	clr.b	(W+$00F2).w
CODE_C1736A:
	move.b	(W+$00F2).w, d0			; LDA.w $00F2 : BEQ
	beq	CODE_C17377
	move.b	#$10, d0
	move.b	d0, $32(a5)
	move.b	#$04, d0
	move.b	d0, $03(a5)
CODE_C17377:
	rts

CODE_C17378:
	subq.b	#1, $32(a5)
	bne	CODE_C17382
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C17382:
	rts

; -- CODE_C17383 ------------------------------------------------------------
CODE_C17383:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX.b $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C17395_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR.w (DATA_C17395,x)
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

	even
DATA_C17395_68k:
	dc.l	CODE_C1739B
	dc.l	CODE_C173B4
	dc.l	CODE_C173C7

CODE_C1739B:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	jsr	CODE_C3091F
	clr.b	(W+$00F2).w
	move.b	#$9B, d0
	jsr	CODE_C2CE03
	move.b	#$30, d0
	move.b	d0, $32(a5)
	jsr	CODE_C30971
CODE_C173B4:
	subq.b	#1, $32(a5)
	bne	CODE_C173C6
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	move.b	#$40, d0
	move.b	d0, $32(a5)
CODE_C173C6:
	rts

CODE_C173C7:
	move.b	(W+$00F2).w, d0
	beq	CODE_C173DA
	subq.b	#1, $32(a5)
	bne	CODE_C173DA
	jsr	CODE_C3096A
	move.b	#$06, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C173DA:
	rts

; -- CODE_C173DB ------------------------------------------------------------
CODE_C173DB:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX.b $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C173E0_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP.w (DATA_C173E0,x)

	even
DATA_C173E0_68k:
	dc.l	CODE_C173E8
	dc.l	CODE_C173FB
	dc.l	CODE_C1741C
	dc.l	CODE_C1744F

CODE_C173E8:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
	move.b	#$9C, d0
	jsr	CODE_C2CE03
	clr.b	(W+$00F2).w
CODE_C173FB:
	move.b	(W+$00F2).w, d0
	beq	CODE_C17408
	move.b	#$20, d0
	move.b	d0, $32(a5)
	move.b	#$04, d0
	move.b	d0, $03(a5)
CODE_C17408:
	move.b	$13(a5), d0
	move.b	d0, $34(a5)
	jsr	CODE_C03C17
	jsr	CODE_C17C9F
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

CODE_C1741C:
	subq.b	#1, $32(a5)
	bne	CODE_C1743B
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	#$34, d0
	jsr	CODE_C30EB0
	move.b	#$9D, d0
	jsr	CODE_C2CE03
	jsr	CODE_C30971
	clr.b	(W+$00F2).w
	move.b	#$20, d0
	move.b	d0, $32(a5)
CODE_C1743B:
	move.b	$13(a5), d0
	move.b	d0, $34(a5)
	jsr	CODE_C03C17
	jsr	CODE_C17C9F
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

CODE_C1744F:
	move.b	(W+$00F2).w, d0
	beq	CODE_C1747F
	subq.b	#1, $32(a5)
	bne	CODE_C1747F
	move.b	#$08, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	jsr	CODE_C3096A
	jsr	CODE_C10893			; returns A8 X16, Z = slot found
	bne	CODE_C17477
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)			; STA.w $0000,x
	move.b	#$5B, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$0C, d0
	move.b	d0, $0B(a0,d1.w)
CODE_C17477:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	clr.b	(W+$0BEB).w
	clr.b	(W+$0BEC).w
CODE_C1747F:
	jsr	CODE_C03C9E
	rts
