; ---------------------------------------------------------------------------
; unit400: Bank $C0 unported routines CODE_C00497 .. CODE_C00F72
; IRQ epilogue (CODE_C00499), Sound Test (CODE_C00642..C006FB),
; Bank $C0 wrappers & cutscene/ending dispatch (CODE_C00983..C00F72).
; ---------------------------------------------------------------------------

; -- CODE_C00497: unused IRQ infinite loop ----------------------------------
CODE_C00497:
	bra.s	CODE_C00497

; -- CODE_C00499: IRQ handler 9 (skip PPU/HV timer regs, clear $D7, RTI) ----
CODE_C00499:
	move.b	(W+$1FAD).w, d0			; LDA.w $1FAD
	; STA !REGISTER_MainScreenLayers ($212C) skipped (hardware PPU reg)
	clr.b	(W+$D7).w			; STZ.b $D7
	move.b	#$90, d0			; STA !REGISTER_HCountTimerLo ($4207) skipped
	move.b	#$DF, d0			; STA !REGISTER_VCountTimerLo ($4209) skipped
	; REP #$30 : PLB : PLD : PLY : PLX : PLA : RTI
	movea.l	(sp)+, a5
	move.w	(sp)+, d2
	move.w	(sp)+, d1
	move.w	(sp)+, d0
	rte

; -- CODE_C004B3: unused infinite loop --------------------------------------
CODE_C004B3:
	bra.s	CODE_C004B3

; -- CODE_C00642: Sound Test screen (A8 X8, D=0 inside, DB=$80) -------------
CODE_C00642:
	move.l	a5, -(sp)			; PHD
	lea	(W).w, a5			; PEA #$0000 : PLD
	clr.b	(W+$38).w			; STZ $38
	move.b	#$01, d0
	move.b	d0, (W+$39).w
	move.b	#$11, d0
	move.b	d0, (W+$3A).w
	move.b	#$07, d0
	move.b	d0, (W+$CA).w
	jsr	CODE_C039EB
	jsr	CODE_C00114
	move.b	#$05, d0
	jsr	CODE_C008E8
	moveq	#$02, d2
	jsr	CODE_C016D4
	moveq	#$1C, d2
	jsr	CODE_C03B83
	jsr	CODE_C00114
	move.b	#$0F, d0
	jsr	CODE_C008E8
	moveq	#$0E, d2
	jsr	CODE_C016D4
	jsr	CODE_C00114
	move.b	#$0F, d0
	move.b	d0, (W+$AD).w
	move.b	#$50, d0
	move.b	d0, (W+$0700).w
	st	(GEN_OAMDIRTY).l		; Genesis: OAM written outside a fused build
	move.b	#$48, d0
	move.b	d0, (W+$0702).w
	move.b	#$30, d0
	move.b	d0, (W+$0703).w

CODE_C0068F:
	move.b	(W+$A6).w, d0
	btst	#7, d0				; BIT #$80
	beq	CODE_C0069B
	jsr	CODE_C031B1
	bra	CODE_C006FB

CODE_C0069B:
	move.b	d0, d3
	andi.b	#$0C, d3			; BIT #$0C
	beq	CODE_C006A5
	move.b	(W+$38).w, d0
	eori.b	#$01, d0
	move.b	d0, (W+$38).w

CODE_C006A5:
	move.b	(W+$38).w, d0
	bne	CODE_C006D3
	move.b	(W+$A6).w, d0
	btst	#6, d0				; BIT #$40
	beq	CODE_C006B7
	move.b	(W+$39).w, d0
	jsr	CODE_C031DA
	bra	CODE_C006FB

CODE_C006B7:
	btst	#1, d0				; BIT #$02
	beq	CODE_C006C5
	move.b	(W+$39).w, d0
	cmpi.b	#$01, d0
	beq	CODE_C006FB
	subq.b	#1, (W+$39).w
	bra	CODE_C006FB

CODE_C006C5:
	btst	#0, d0				; BIT #$01
	beq	CODE_C006FB
	move.b	(W+$39).w, d0
	cmpi.b	#$7F, d0
	beq	CODE_C006FB
	addq.b	#1, (W+$39).w
	bra	CODE_C006FB

CODE_C006D3:
	move.b	(W+$A6).w, d0
	btst	#6, d0				; BIT #$40
	beq	CODE_C006E1
	move.b	(W+$3A).w, d0
	jsr	CODE_C030C5
	bra	CODE_C006FB

CODE_C006E1:
	btst	#1, d0				; BIT #$02
	beq	CODE_C006EF
	move.b	(W+$3A).w, d0
	cmpi.b	#$11, d0
	beq	CODE_C006FB
	subq.b	#1, (W+$3A).w
	bra	CODE_C006FB

CODE_C006EF:
	btst	#0, d0				; BIT #$01
	beq	CODE_C006FB
	move.b	(W+$3A).w, d0
	cmpi.b	#$35, d0
	beq	CODE_C006FB
	addq.b	#1, (W+$3A).w

CODE_C006FB:
	moveq	#0, d1
	move.b	(W+$38).w, d1			; LDX $38 (X8)
	lea	DATA_808088, a0
	move.b	(a0,d1.w), d0
	move.b	d0, (W+$0701).w
	move.b	#$80, d0
	move.b	d0, (W+$0600).w
	move.b	d0, (W+$0608).w
	move.w	#$0912, d0			; REP #$20 : LDA #$0912 : STA $0601
	STWB	d0, (W+$0601).w, (W+$0602).w
	move.w	#$0952, d0			; LDA #$0952 : STA $0609
	STWB	d0, (W+$0609).w, (W+$060A).w
	move.b	#$04, d0			; SEP #$20
	move.b	d0, (W+$0603).w
	move.b	d0, (W+$060B).w
	move.b	#$20, d0
	move.b	d0, (W+$0605).w
	move.b	d0, (W+$0607).w
	move.b	d0, (W+$060D).w
	move.b	d0, (W+$060F).w
	lea	DATA_80808A, a0
	move.b	(W+$39).w, d0
	lsr.b	#4, d0
	move.b	d0, d1				; TAX (X8, high byte 0)
	move.b	(a0,d1.w), d0
	move.b	d0, (W+$0604).w
	move.b	(W+$39).w, d0
	andi.b	#$0F, d0
	move.b	d0, d1
	move.b	(a0,d1.w), d0
	move.b	d0, (W+$0606).w
	move.b	(W+$3A).w, d0
	lsr.b	#4, d0
	move.b	d0, d1
	move.b	(a0,d1.w), d0
	move.b	d0, (W+$060C).w
	move.b	(W+$3A).w, d0
	andi.b	#$0F, d0
	move.b	d0, d1
	move.b	(a0,d1.w), d0
	move.b	d0, (W+$060E).w
	move.b	#$10, d0
	move.b	d0, (W+$CC).w
	jsr	CODE_C00114
	bra	CODE_C0068F

; -- CODE_C0076B: JSL wrapper for CODE_C03B83 -------------------------------
CODE_C0076B:
	jsr	CODE_C03B83
	rts

; -- CODE_C00983: Capcom/title/demo wait screen (A8 X8, D=0, DB=$80) --------
CODE_C00983:
	move.b	(W+$E0).w, d0
	bne	CODE_C009CA
	addq.b	#1, (W+$E0).w
	move.b	#$07, d0
	or.b	d0, (W+$CA).w			; TSB $CA
	move.b	#$04, d0
	jsr	CODE_C008E8
	moveq	#$02, d2
	jsr	CODE_C016D4
	jsr	CODE_C00114
	moveq	#$16, d2
	jsr	CODE_C016D4
	jsr	CODE_C00114
	moveq	#$18, d2
	jsr	CODE_C016D4
	move.b	#$42, d0
	jsr	CODE_C008E8
	moveq	#$06, d2
	jsr	CODE_C03B83
	move.w	#$0C01, d0			; REP #$20
	STW	d0, (W+$0300).w
	move.w	#$0384, d0
	STW	d0, (W+$38).w
	move.b	#$13, d0			; SEP #$20
	jsr	CODE_C030C5
	jsr	CODE_C0397E

CODE_C009CA:
	LDW	(W+$38).w, d3			; REP #$20 : DEC $38 : SEP #$20
	subq.w	#1, d3
	STW	d3, (W+$38).w
	tst.w	d3
	bne	CODE_C009DB
	move.b	#$06, d0
	move.b	d0, (W+$DF).w
	clr.b	(W+$E0).w
	jsr	CODE_C039A0
CODE_C009DB:
	rts

; -- CODE_C009DC: Demo/cutscene state dispatch (A8 X8, D=0, DB=$80) ---------
DATA_C009E1_68k:
	dc.l	CODE_C009E9
	dc.l	CODE_C00A0B
	dc.l	CODE_C00A0B
	dc.l	CODE_C00A0B

CODE_C009DC:
	moveq	#0, d1
	move.b	(W+$E0).w, d1			; LDX $E0
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C009E1_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C009E9:
	move.b	#$02, d0
	move.b	d0, (W+$E0).w
	move.w	#$FA00, d0			; REP #$20 : LDA #DATA_C4FA00 : STA $FC
	STW	d0, (W+$FC).w
	move.b	#$C4, d0			; SEP #$20 : LDA #DATA_C4FA00>>16 : STA $FE
	move.b	d0, (W+$FE).w
	jsr	CODE_C03D68
	jsr	CODE_C020DE
	jsr	CODE_C00E75
	moveq	#$02, d1
	moveq	#$01, d2
	jsr	CODE_C0394E
	rts

CODE_C00A0B:
	addq.b	#1, (W+$D2).w			; INC $00D2
	jsr	CODE_C1023D
	jsr	CODE_C020A1
	jsr	CODE_C00E40
	LDWB	(W+$1FE1).w, (W+$1FE2).w, d0	; REP #$20 : LDA $1FE1
	LDW	(W+$1FE4).w, d3			; CMP $1FE4
	cmp.w	d3, d0				; SEP #$20 : BCC
	blo	CODE_C00A41
	jsr	CODE_C00170
	jsr	CODE_C039A0
	jsr	CODE_C03D68
	jsr	CODE_C03A25
	jsr	CODE_C039EB
	jsr	CODE_C0079D
	move.b	#$07, d0
	move.b	d0, (W+$CA).w
	move.b	#$02, d0
	move.b	d0, (W+$DF).w
	clr.b	(W+$E0).w
CODE_C00A41:
	rts

; -- CODE_C00F49: jump to CODE_C03103 ---------------------------------------
CODE_C00F49:
	jmp	CODE_C03103

; -- CODE_C00F4C: Ending/credits task main loop -----------------------------
DATA_C00F6A_68k:
	dc.l	CODE_C00F72
	dc.l	CODE_C01003
	dc.l	CODE_C010A7
	dc.l	CODE_C010F1

CODE_C00F4C:
	move.w	#$0000, d0			; REP #$30 : LDA #$0000 : TCD
	lea	(W).w, a5
	clr.b	(W+$DF).w			; STZ $DF (16)
	clr.b	(W+$E0).w
	clr.b	(W+$E1).w			; STZ $E1 (16)
	clr.b	(W+$E2).w
	clr.b	(W+$E3).w			; STZ $E3 (16)
	clr.b	(W+$E4).w
	clr.b	(W+$E5).w			; STZ $E5 (16)
	clr.b	(W+$E6).w
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2

CODE_C00F5C:
	moveq	#0, d1
	move.b	(W+$DF).w, d1			; LDX $DF
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C00F6A_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$01, d0
	jsr	CODE_C00121
	bra	CODE_C00F5C

; -- CODE_C00F72: Ending setup (A8 X8 on entry, D=0, DB=$80) ----------------
CODE_C00F72:
	move.b	#$02, d0
	move.b	d0, (W+$DF).w
	move.b	#$0D, d0
	move.b	d0, (W+$0B73).w
	move.b	#$04, d0
	move.b	d0, (W+$0B74).w
	jsr	CODE_C01228
	clr.b	(W+$0BCE).w
	clr.b	(W+$E6).w
	jsr	CODE_C10893			; returns X16 in d1.w, A8
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	#$61, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	clr.b	$0B(a0,d1.w)			; STZ $000B,x
	move.w	#$0B50, d0			; REP #$20
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)	; STA $0005,x
	move.w	#$0530, d0
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)	; STA $0008,x
	jsr	CODE_C10893			; returns X16 in d1.w, A8
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	#$61, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	move.b	#$01, d0
	move.b	d0, $0B(a0,d1.w)		; STA $000B,x
	move.w	#$0BB0, d0			; REP #$20
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)	; STA $0005,x
	move.w	#$0530, d0
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)	; STA $0008,x
	jsr	CODE_D88B00
	move.w	#$0B80, d0
	STW	d0, (W+$0BF4).w
	move.w	#$0500, d0
	STW	d0, (W+$0BF6).w
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$23, d0
	move.b	d0, (W+$00BD).w
	move.b	#$10, d0
	move.b	d0, (W+$00BC).w
	move.b	#$20, d0
	move.b	d0, (W+$00C5).w
	move.b	#$22, d0
	move.b	d0, (W+$00C3).w
	move.b	#$03, d0
	move.b	d0, (W+$00C1).w
	move.b	#$2B, d0
	jsr	CODE_C030C5
	moveq	#$24, d2
	jsr	CODE_C03B83
	moveq	#$02, d1
	moveq	#$01, d2
	jsr	CODE_C0394E
	rts
