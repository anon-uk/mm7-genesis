; ---------------------------------------------------------------------------
; unit158: Rush Coil active state, ground/ceiling checks, and animation script
; (CODE_C146A4..CODE_C14EB3). D = $0C80 (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C146A4:
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDX $0B : JMP (DATA_C146A9,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C146A9_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C146A9_68k:
	dc.l	CODE_C146B1
	dc.l	CODE_C14921
	dc.l	CODE_C149A5
	dc.l	CODE_C14ADA

CODE_C14921:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02 : JSR (DATA_C14937,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C14937_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	move.b	$0E(a5), d0
	bne.s	CODE_C14936
	jsr	CODE_C108EF
CODE_C14936:
	rts

DATA_C14937_68k:
	dc.l	CODE_C1493D
	dc.l	CODE_C1494D
	dc.l	CODE_C14999

CODE_C1493D:
	move.b	#$02, $02(a5)
	bsr.w	CODE_C14C89
	move.b	#$00, d0
	jsr	CODE_C03C3C
	clr.b	$39(a5)
	rts

CODE_C1494D:
	bsr.w	CODE_C14E53
	bsr.w	CODE_C14E48
	bsr.w	CODE_C14E6D
	moveq	#0, d1				; LDX #$00
	bsr.w	CODE_C14E96
	jsr	CODE_C03C17
	jsr	CODE_C10A7E
	bcc.s	CODE_C14998
	bsr.s	CODE_C14C84
	move.b	(W+$0BCA).w, d0
	or.b	(W+$0C2F).w, d0
	bne.s	CODE_C14998
	move.b	(W+$0C02).w, d0
	cmpi.b	#$2A, d0
	beq.s	CODE_C14998
	move.b	#$04, $02(a5)
	move.b	#$39, d0
	jsr	CODE_C03205
	move.b	#$0A, d0
	jsr	CODE_C03C3C
	jsr	CODE_C30B49
	LDW	(W+$0B9A).w, d0			; REP #$20 : LDA $0B9A : SBC #$01FF (C=0 => -$0200)
	subi.w	#$0200, d0
	STW	d0, (W+$0B9A).w
CODE_C14998:
	rts

CODE_C14C84:
	move.b	#$01, $2F(a5)
	rts

CODE_C14C89:
	clr.b	$2F(a5)
	rts

CODE_C14E34:
	ori.b	#$40, $14(a5)			; REP #$10 : LDA #$40 : TSB $14
	move.b	$06(a5), d1			; LDX $05 (16-bit LE)
	lsl.w	#8, d1
	move.b	$05(a5), d1
	move.b	(W+$0C06).w, d3			; CPX $0C05 : BCS CODE_C14E45
	lsl.w	#8, d3
	move.b	(W+$0C05).w, d3
	cmp.w	d3, d1
	bhs.s	CODE_C14E45
	andi.b	#$BF, $14(a5)			; LDA #$40 : TRB $14
CODE_C14E45:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

CODE_C14E48:
	move.b	(W+$0C02).w, d0
	cmpi.b	#$30, d0
	bne.s	CODE_C14E52
	jmp	CODE_C14AD1
CODE_C14E52:
	rts

CODE_C14E53:
	; REP #$30 : LDX $23
	move.b	$24(a5), d1
	lsl.w	#8, d1
	move.b	$23(a5), d1
	lea	(SNESROM).l, a1
	moveq	#0, d3
	move.w	d1, d3
	adda.l	d3, a1
	moveq	#0, d0				; LDA $0005,x : AND #$00FF
	move.b	5(a1), d0
	move.b	$09(a5), d3			; CLC : ADC $08
	lsl.w	#8, d3
	move.b	$08(a5), d3
	add.w	d3, d0
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	jsr	CODE_C144CF			; returns 16-bit result in d0.w with Z set
	tst.w	d0				; SEP #$20 : BEQ CODE_C14E6C
	beq.s	CODE_C14E6C
	jmp	CODE_C14AD1
CODE_C14E6C:
	rts

CODE_C14E6D:
	; REP #$31 : LDX $23
	move.b	$24(a5), d1
	lsl.w	#8, d1
	move.b	$23(a5), d1
	lea	(SNESROM).l, a1
	moveq	#0, d3
	move.w	d1, d3
	adda.l	d3, a1
	moveq	#0, d0				; (byte 7 + byte 5 + 4) & $FF
	move.b	7(a1), d0
	add.b	5(a1), d0
	addq.b	#4, d0
	STW	d0, (W+$0000).w
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	$09(a5), d3			; LDA $08 : CLC : ADC $0000
	lsl.w	#8, d3
	move.b	$08(a5), d3
	add.w	d3, d0
	jsr	CODE_C144CF
	tst.w	d0				; SEP #$20 : BNE CODE_C14E95
	bne.s	CODE_C14E95
	jsr	CODE_C14AD1
	addq.l	#4, sp				; PLA : PLA (drop caller return addr)
CODE_C14E95:
	rts

CODE_C14E96:
	move.b	$17(a5), d0
	bpl.s	CODE_C14EB3
CODE_C14E9A:
	lea	(DATA_80A37F).l, a0
	move.b	(a0,d1.w), d0
	add.b	$38(a5), d0			; CLC : ADC $38 : TAY
	moveq	#0, d2
	move.b	d0, d2
	lea	(DATA_80A383).l, a0
	move.b	(a0,d2.w), d0
	bpl.s	CODE_C14EAD
	add.b	$38(a5), d0			; CLC : ADC $38 : STA $38
	move.b	d0, $38(a5)
	bra.s	CODE_C14E9A
CODE_C14EAD:
	jsr	CODE_C03C3C
	addq.b	#1, $38(a5)			; INC $38
CODE_C14EB3:
	rts
