; ---------------------------------------------------------------------------
; unit115: bank C0 screen-state handlers (CODE_C06410 .. CODE_C0671F).
; Two small state machines dispatched on $E1, the shared screen setup
; CODE_C06633 (graphics, palettes, BG settings, objects for screen $E3) and
; the pad edge detector CODE_C0671F. Translated from build/work/unit115.txt.
; All code runs with DB=$80, D=0000.
; ---------------------------------------------------------------------------

; -- CODE_C06410: dispatch on $E1 through DATA_C06415 ---------------------------
CODE_C06410:
	moveq	#0, d1
	move.b	(W+$E1).w, d1			; LDX $E1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C06415_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_C06415,x)

DATA_C06415_68k:
	dc.l	CODE_C0641D
	dc.l	CODE_C06436
	dc.l	CODE_C0648E
	dc.l	CODE_C064B2

CODE_C0641D:
	move.b	#$02, d0
	move.b	d0, (W+$E1).w
	clr.b	(W+$E4).w
	move.b	#$3C, d0
	move.b	d0, (W+$E5).w
	move.b	#$33, d0
	move.b	d0, (W+$BD).w
	move.b	#$A1, d0
	move.b	d0, (W+$F1).w
	jsr	CODE_C01625
	rts

CODE_C06436:
	move.b	(W+$BE).w, d0
	beq.s	CODE_C06455
	cmpi.b	#$1F, d0
	blo.s	CODE_C06449			; BCC
	move.b	#$04, d0
	move.b	d0, (W+$E1).w
	move.b	#$01, d0
	bclr	#0, (W+$BA).w			; TRB $BA
	rts

CODE_C06449:
	subq.b	#2, d0				; SEC : SBC #$02
	move.b	d0, (W+$BE).w
	move.b	d0, (W+$BF).w
	move.b	d0, (W+$C0).w
CODE_C06455:
	subq.b	#1, (W+$E5).w			; DEC $E5
	bne	CODE_C0648D
	move.b	#$06, d0
	jsr	CODE_C03205
	move.b	(W+$E4).w, d0
	add.b	d0, d0				; ASL
	moveq	#0, d2
	move.b	d0, d2				; TAY (X8)
	jsr	CODE_C1083B			; Z = found, X16 = object
	bne.s	CODE_C06482
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	#$3A, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$07, d0
	move.b	d0, $0B(a0,d1.w)
	lea	DATA_809ED2, a1
	move.b	(a1,d2.w), d0
	move.b	d0, $05(a0,d1.w)
	move.b	1(a1,d2.w), d0
	move.b	d0, $08(a0,d1.w)
CODE_C06482:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	(W+$E4).w, d1			; LDX $E4
	addq.b	#1, (W+$E4).w
	lea	DATA_809EF2, a0
	move.b	(a0,d1.w), d0
	move.b	d0, (W+$E5).w
CODE_C0648D:
	rts

CODE_C0648E:
	move.b	(W+$D1).w, d0
	andi.b	#$03, d0
	bne.s	CODE_C064B1
	move.b	(W+$BE).w, d0
	subq.b	#1, d0				; DEC
	move.b	d0, (W+$BE).w
	move.b	d0, (W+$BF).w
	move.b	d0, (W+$C0).w			; Z from the DEC value
	bne.s	CODE_C064B1
	move.b	#$06, d0
	move.b	d0, (W+$E1).w
	move.b	#$A2, d0
	move.b	d0, (W+$F1).w
	jsr	CODE_C01625
CODE_C064B1:
	rts

CODE_C064B2:
	move.b	(W+$70).w, d0
	bne.s	CODE_C064D5
	move.b	#$0A, d0
	move.b	d0, (W+$E0).w
	clr.b	(W+$E1).w
	moveq	#$02, d2
	jsr	CODE_C031AB
	moveq	#$05, d1
	moveq	#$01, d2
	jsr	CODE_C039A6
	addq.b	#1, (W+$E3).w
	bsr	CODE_C06633
	moveq	#$05, d1
	moveq	#$01, d2
	jsr	CODE_C0394E
CODE_C064D5:
	rts

; -- CODE_C064D6: dispatch on $E1 through DATA_C064DB ---------------------------
CODE_C064D6:
	moveq	#0, d1
	move.b	(W+$E1).w, d1			; LDX $E1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C064DB_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_C064DB,x)

DATA_C064DB_68k:
	dc.l	CODE_C064E3
	dc.l	CODE_C064FC
	dc.l	CODE_C0650A
	dc.l	CODE_C06530

CODE_C064E3:
	move.b	#$02, d0
	move.b	d0, (W+$E1).w
	move.b	#$08, d0
	move.b	d0, (W+$BE).w
	move.b	d0, (W+$BF).w
	move.b	d0, (W+$C0).w
	move.b	#$A3, d0
	move.b	d0, (W+$F1).w
	jsr	CODE_C01625
	rts

CODE_C064FC:
	move.b	(W+$0BE8).w, d0
	beq.s	CODE_C06509
	move.b	#$04, d0
	move.b	d0, (W+$E1).w
	move.b	#$78, d0
	move.b	d0, (W+$E4).w
CODE_C06509:
	rts

CODE_C0650A:
	move.b	(W+$E4).w, d0
	beq.s	CODE_C06511
	subq.b	#1, (W+$E4).w
	rts

CODE_C06511:
	move.b	(W+$D1).w, d0
	andi.b	#$07, d0
	bne.s	CODE_C0652F
	move.b	(W+$BE).w, d0
	subq.b	#1, d0				; DEC
	move.b	d0, (W+$BE).w
	move.b	d0, (W+$BF).w
	move.b	d0, (W+$C0).w
	bne.s	CODE_C0652F
	move.b	#$06, d0
	move.b	d0, (W+$E1).w
	move.b	#$F0, d0
	move.b	d0, (W+$E4).w
CODE_C0652F:
	rts

CODE_C06530:
	subq.b	#1, (W+$E4).w			; DEC $E4
	bne.s	CODE_C06558
	moveq	#$05, d1
	moveq	#$01, d2
	jsr	CODE_C039A6
	addq.b	#1, (W+$E3).w
	bsr	CODE_C06633
	move.b	#$0E, d0
	move.b	d0, (W+$E0).w
	clr.b	(W+$E1).w
	clr.b	(W+$E4).w
	moveq	#$05, d1
	moveq	#$01, d2
	jsr	CODE_C0394E
	move.b	#$AA, d0
	move.b	d0, (W+$F1).w
	jsr	CODE_C01625
CODE_C06558:
	rts

; -- CODE_C06633: set up screen $E3 (graphics, palettes, BG, objects) ----------
CODE_C06633:
	clr.w	(W+$00D8).w			; STZ $00D8 (16)
	clr.w	(W+$00DA).w			; STZ $00DA (16)
	jsr	CODE_C03D68
	jsr	CODE_C039EB
	moveq	#0, d1
	move.b	(W+$E3).w, d1			; LDX $E3
	lea	DATA_809DCA, a0
	move.b	(a0,d1.w), d0
	or.b	d0, (W+$CA).w			; TSB $00CA
	lea	DATA_809DD5, a0
	move.b	(a0,d1.w), d0
	move.b	d0, d1				; TAX (X8; high byte stays 0)
CODE_C0664F:
	lea	DATA_809DD5, a0
	move.b	(a0,d1.w), d0
	cmpi.b	#$FF, d0
	beq.s	CODE_C06663
	add.b	d0, d0				; ASL
	moveq	#0, d2
	move.b	d0, d2				; TAY
	move.w	d1, -(sp)			; PHX
	jsr	CODE_C016D4
	jsr	CODE_C00114
	move.w	(sp)+, d1			; PLX
	addq.b	#1, d1				; INX (X8)
	bra.s	CODE_C0664F

CODE_C06663:
	move.b	(W+$E3).w, d0
	add.b	d0, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	DATA_809DFC, a0
	move.b	1(a0,d1.w), d0			; LDA DATA_809DFC,x (16)
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	beq.s	CODE_C06672
	jsr	CODE_C008DC
CODE_C06672:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$0E, d0
	move.b	d0, (W+$0B73).w
	move.b	#$01, d0
	move.b	d0, (W+$0B80).w
	jsr	CODE_C00876
	move.b	(W+$E3).w, d0
	add.b	d0, d0				; ASL : ASL
	add.b	d0, d0
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	DATA_809E1D, a0
	move.b	(a0,d1.w), d0
	move.b	d0, (W+$BA).w
	move.b	1(a0,d1.w), d0
	move.b	d0, (W+$BB).w
	move.b	2(a0,d1.w), d0
	move.b	d0, (W+$BD).w
	move.b	3(a0,d1.w), d0
	move.b	d0, (W+$BC).w
	moveq	#0, d1
	move.b	(W+$E3).w, d1			; LDX $E3
	lea	DATA_809E49, a0
	move.b	(a0,d1.w), d0
	move.b	d0, d1				; TAX
CODE_C066A5:
	lea	DATA_809E49, a0
	move.b	(a0,d1.w), d0
	cmpi.b	#$FF, d0
	beq.s	CODE_C066C1
	move.w	d1, -(sp)			; PHX
	jsr	CODE_C050BD
	move.w	(sp)+, d1			; PLX
	move.w	d1, -(sp)			; PHX
	lea	DATA_809E49, a0
	move.b	1(a0,d1.w), d0
	moveq	#0, d1
	move.b	d0, d1				; TAX
	jsr	CODE_C050E2
	jsr	CODE_C00114
	move.w	(sp)+, d1			; PLX
	addq.b	#2, d1				; INX : INX (X8)
	bra.s	CODE_C066A5

CODE_C066C1:
	moveq	#0, d0
	move.b	(W+$E3).w, d0			; LDA $E3 : AND #$00FF (16)
	add.w	d0, d0				; ASL
	move.w	d0, d1				; TAX
	lea	DATA_809E75, a0
	move.b	1(a0,d1.w), d0			; LDA DATA_809E75,x (16)
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	move.w	d0, d2				; TAY
CODE_C066CE:
	lea	DATA_809E75, a0
	move.b	(a0,d2.w), d0			; LDA DATA_809E75,y (8)
	cmpi.b	#$FF, d0
	beq.s	CODE_C06702
	jsr	CODE_C1083B			; Z = found, X16 = object, Y kept
	bne.s	CODE_C06702
	lea	(W).w, a1
	addq.b	#1, (a1,d1.w)			; INC $0000,x
	move.b	#$3A, d0
	move.b	d0, $0A(a1,d1.w)
	lea	DATA_809E75, a0
	move.b	(a0,d2.w), d0
	move.b	d0, $0B(a1,d1.w)
	move.b	1(a0,d2.w), d0
	move.b	d0, $05(a1,d1.w)
	clr.b	$06(a1,d1.w)
	move.b	2(a0,d2.w), d0
	move.b	d0, $08(a1,d1.w)
	clr.b	$09(a1,d1.w)
	addq.w	#3, d2				; INY x3 (X16)
	bra.s	CODE_C066CE

CODE_C06702:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$8C, d2			; LDY #$8C
	jsr	CODE_C0076F
	move.b	#$33, d0
	move.b	d0, (W+$C3).w
	move.b	#$02, d0
	move.b	d0, (W+$C4).w
	move.b	#$33, d0
	move.b	d0, (W+$C5).w
	move.b	#$17, d0
	move.b	d0, (W+$C1).w
	rts

; -- CODE_C0671F: pad edge detect: $0C44 = newly pressed buttons ---------------
CODE_C0671F:
	LDW	(W+$0C40).w, d0			; LDA $0C40 (16)
	STW	d0, (W+$0C42).w
	move.b	(W+$00A2).w, d0			; LDA $00A1 (16, odd address)
	lsl.w	#8, d0
	move.b	(W+$00A1).w, d0
	STW	d0, (W+$0C40).w
	move.w	d0, d3
	LDW	(W+$0C42).w, d4
	eor.w	d4, d0				; EOR $0C42
	and.w	d3, d0				; AND $0C40
	STW	d0, (W+$0C44).w
	rts
