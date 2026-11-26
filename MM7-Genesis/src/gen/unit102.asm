; ---------------------------------------------------------------------------
; unit102: bank C0 stage/menu glue (CODE_C00D7B .. CODE_C00F48) and the
; BG3 text printer (CODE_C0125E .. CODE_C01387). Translated from
; build/work/unit102.txt. DB = $80, D = 0 throughout.
; ---------------------------------------------------------------------------

; -- CODE_C00D7B ---------------------------------------------------------------
CODE_C00D7B:
	move.b	(W+$AD).w, d0			; LDA $AD : BPL
	bpl.s	CODE_C00D8E
	jsr	CODE_C0079D
	jsr	CODE_C00170
	move.b	#$06, d0
	move.b	d0, (W+$E0).w
	clr.b	(W+$E1).w
	clr.b	(W+$E2).w
CODE_C00D8E:
	rts

; -- CODE_C00E0F ---------------------------------------------------------------
CODE_C00E0F:
	clr.b	(W+$E0).w
	clr.b	(W+$E1).w
	clr.b	(W+$E2).w
	clr.b	(W+$0B75).w
	move.b	(W+$0B81).w, d0			; LDA $0B81 : BEQ
	beq.s	CODE_C00E21
	subq.b	#1, (W+$0B81).w			; DEC $0B81
	rts

CODE_C00E21:
	move.b	#$08, d0
	move.b	d0, (W+$DF).w
	rts

; -- CODE_C00E26 ---------------------------------------------------------------
CODE_C00E26:
	jsr	CODE_C06739
	move.b	#$04, d0
	move.b	d0, (W+$DF).w
	move.b	#$02, d0
	move.b	d0, (W+$0B81).w
	rts

; -- CODE_C00E40 ---------------------------------------------------------------
CODE_C00E40:					; SEP #$30 (already A8 X8)
	bsr	CODE_C00E50
	bne.s	CODE_C00E4D			; Z returned by CODE_C00E50
	jsr	CODE_C01856
	jmp	CODE_C03D7B

CODE_C00E4D:
	jmp	CODE_C0441E

; Returns Z (68k Z = SNES Z): Z=1 -> A = 0.
CODE_C00E50:
	move.b	(W+$0BD9).w, d0
	bne.s	CODE_C00E74
	move.b	(W+$0BC6).w, d0
	or.b	(W+$0BFB).w, d0
	bne.s	CODE_C00E6E
	move.b	(W+$0C2E).w, d0
	beq.s	CODE_C00E6E
	move.b	(W+$0C45).w, d0
	andi.b	#$10, d0
	beq.s	CODE_C00E6E
	move.b	(W+$0040).w, d0
	beq.s	CODE_C00E71
CODE_C00E6E:
	move.b	#$00, d0			; LDA #$00 (Z=1)
	rts

CODE_C00E71:
	addq.b	#1, (W+$0BD9).w			; INC $0BD9 (Z from the result)
CODE_C00E74:
	rts

; -- CODE_C00E75 ---------------------------------------------------------------
CODE_C00E75:
	jsr	CODE_C039EB
	jsr	CODE_C026D0
	jsr	CODE_C0274D
	jsr	CODE_C0212A
	jsr	CODE_C00876
	move.b	#$07, d0
	move.b	d0, (W+$CA).w
	jsr	CODE_C02800
	jsr	CODE_C00114
	jsr	CODE_C02594
	jsr	CODE_C025C2
CODE_C00E97:
	jsr	CODE_C0243A
	move.b	(W+$1E11).w, d0
	beq.s	CODE_C00E97
	jsr	CODE_C03A25
	moveq	#0, d1				; LDX #$00
	move.b	#$00, d0			; LDA #$00
	lea	(WRAM7E+$7D00).l, a0		; $7EFD00
	lea	(WRAM7E+$7E00).l, a1		; $7EFE00
CODE_C00EA6:
	move.b	d0, (a0,d1.w)
	move.b	d0, (a1,d1.w)
	subq.b	#1, d1				; DEX : BNE (X8)
	bne.s	CODE_C00EA6
	move.b	d0, (a0)			; STA $7EFD00
	move.b	d0, (a1)			; STA $7EFE00
	move.b	(W+$0B75).w, d0
	beq.s	CODE_C00EDB
	moveq	#$07, d1
	lea	(W+$0BA8).w, a0
CODE_C00EC0:
	clr.b	(a0,d1.w)			; STZ $0BA8,x
	subq.b	#1, d1				; DEX : BPL (X8)
	bpl.s	CODE_C00EC0
	moveq	#$1C, d1
	lea	(W+$0B82).w, a0
CODE_C00EC8:
	move.b	1(a0,d1.w), d0			; LDA $0B83,x : BPL
	bpl.s	CODE_C00ED7
	move.b	#$9C, d0
	move.b	d0, 1(a0,d1.w)			; STA $0B83,x
	move.b	#$FF, d0
	move.b	d0, (a0,d1.w)			; STA $0B82,x
CODE_C00ED7:
	subq.b	#2, d1				; DEX : DEX : BNE
	bne.s	CODE_C00EC8
CODE_C00EDB:
	move.b	#$9C, d0
	move.b	d0, (W+$0B83).w
	move.b	#$FF, d0
	move.b	d0, (W+$0B82).w
	move.b	#$11, d0
	moveq	#$30, d1
	jsr	CODE_C008F4
	move.b	#$15, d0
	jsr	CODE_C008E8
	moveq	#$06, d2
	jsr	CODE_C016D4
	jsr	CODE_C00114
	move.b	(W+$0B7E).w, d0
	move.b	d0, -(sp)			; PHA
	clr.b	(W+$0B7E).w
	jsr	CODE_C3FF6B
	move.b	(sp)+, d0			; PLA
	move.b	d0, (W+$0B7E).w
	jsr	CODE_C3FF6B
	move.b	(W+$0B73).w, d0
	addi.b	#$10, d0			; CLC : ADC #$10
	add.b	d0, d0				; ASL
	moveq	#0, d2				; TAY (X8)
	move.b	d0, d2
	jsr	CODE_C016D4
	jsr	CODE_C00114
	jsr	CODE_C01739
CODE_C00F20:
	jsr	CODE_C00114
	move.b	(W+$50).w, d0
	bne.s	CODE_C00F20
	jsr	CODE_C00114
	jsr	CODE_C13348
	jsr	CODE_C132FE
	move.b	#$02, d0
	move.b	d0, (W+$0BCE).w
	addq.b	#1, (W+$0BD8).w
	addq.b	#1, (W+$0BC6).w
	move.b	#$40, d0
	move.b	d0, (W+$0BE3).w
	clr.b	(W+$0BE2).w
	clr.b	(W+$0BE6).w
	rts

; -- CODE_C0125E: BG3 text printer --------------------------------------------
; $78-$7A = 24-bit pointer into the text (bank $81). Bytes < $16 are control
; codes (dispatched through DATA_C0135B), others are characters queued into
; the $7EE000 buffer (offset $CD) as 6-byte VRAM writes.

; Local helper: a0 = Genesis address of the SNES pointer [$78] (24-bit).
; Keeps all data registers.
CODE_C0125E_ptr78:
	move.l	d0, -(sp)
	moveq	#0, d0
	move.b	(W+$7A).w, d0
	swap	d0
	move.b	(W+$79).w, d0
	lsl.w	#8, d0
	move.b	(W+$78).w, d0
	jsr	GenSnesPtr
	move.l	(sp)+, d0
	rts

CODE_C0125E:
	move.b	#$81, d0			; LDA #DATA_818156>>16 (SNES bank $81; the
					; Genesis equate's >>16 would give $11)
	move.b	d0, (W+$7A).w
	moveq	#0, d0				; REP #$30 : LDA $F1 : AND #$00FF
	move.b	(W+$F1).w, d0
	add.w	d0, d0				; ASL
	move.w	d0, d1				; TAX
	lea	DATA_818000, a0
	move.b	1(a0,d1.w), d0			; LDA.l DATA_818000,x (16)
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	move.b	d0, (W+$78).w			; STA $78 (16)
	ror.w	#8, d0
	move.b	d0, (W+$79).w
	ror.w	#8, d0
	clr.b	(W+$7E).w			; STZ $7E (16)
	clr.b	(W+$7F).w
	clr.b	(W+$F5).w			; STZ $F5 (16)
	clr.b	(W+$F6).w
	clr.b	(W+$B6).w			; STZ $B6 (16)
	clr.b	(W+$B7).w
	clr.b	(W+$B8).w			; STZ $B8 (16)
	clr.b	(W+$B9).w
	andi.w	#$00FF, d1			; SEP #$30 (Y already clear)
	move.b	#$04, d0
	move.b	d0, (W+$F4).w
	clr.b	(W+$F3).w
	clr.b	(W+$F9).w
	move.b	#$0A, d0
	move.b	d0, (GEN_BG3SC).l		; STA $2109: BG3 map 32x64 (Genesis shadow)
CODE_C01288:
	bsr	CODE_C0125E_ptr78
	move.b	(a0), d0			; LDA [$78]
	cmpi.b	#$16, d0
	bhs.s	CODE_C01293			; BCS
	bsr	CODE_C01350
	bra	CODE_C01288

CODE_C01293:
	jsr	CODE_C01611
	bne	CODE_C012F4
	move.b	(W+$CE).w, d1			; REP #$10 : LDX $CD (16)
	lsl.w	#8, d1
	move.b	(W+$CD).w, d1
	lea	(WRAM7E+$6000).l, a1		; $7EE000
	move.b	#$80, d0
	move.b	d0, (a1,d1.w)			; STA $7EE000,x
	move.b	#$02, d0
	move.b	d0, 3(a1,d1.w)			; STA $7EE003,x
	bsr	CODE_C0125E_ptr78
	move.b	(a0), d0			; LDA [$78]
	move.b	d0, 4(a1,d1.w)			; STA $7EE004,x
	move.b	(W+$F7).w, d0
	move.b	d0, 5(a1,d1.w)			; STA $7EE005,x
	move.b	(W+$F6).w, d0			; REP #$20 : LDA $F5 (16)
	lsl.w	#8, d0
	move.b	(W+$F5).w, d0
	addi.w	#$0800, d0			; CLC : ADC #$0800
	move.b	d0, 1(a1,d1.w)			; STA $7EE001,x (16)
	ror.w	#8, d0
	move.b	d0, 2(a1,d1.w)
	ror.w	#8, d0
	move.w	d1, d0				; TXA
	addq.w	#6, d0				; CLC : ADC #$0006
	move.b	d0, (W+$CD).w			; STA $CD (16)
	ror.w	#8, d0
	move.b	d0, (W+$CE).w
	ror.w	#8, d0
	addq.b	#1, (W+$78).w			; INC $78 (16)
	bcc.s	CODE_C01293_noc
	addq.b	#1, (W+$79).w
CODE_C01293_noc:
	move.b	(W+$F6).w, d0			; LDA $F5 (16)
	lsl.w	#8, d0
	move.b	(W+$F5).w, d0
	addq.w	#1, d0				; INC
	andi.w	#$07FF, d0
	move.b	d0, (W+$F5).w			; STA $F5 (16)
	ror.w	#8, d0
	move.b	d0, (W+$F6).w
	ror.w	#8, d0
	andi.w	#$00FF, d1			; SEP #$30 (Y already clear)
	move.b	(W+$F9).w, d0
	beq.s	CODE_C012DB
	jsr	CODE_C03205
CODE_C012DB:
	move.b	(W+$F4).w, d0
	beq	CODE_C01288
	move.b	d0, (W+$F8).w
CODE_C012E1:
	jsr	CODE_C00114
	subq.b	#1, (W+$F8).w			; DEC $F8 : BEQ
	beq	CODE_C01288
	jsr	CODE_C01611
	bne.s	CODE_C012F4
	jsr	CODE_C0161B
	beq.s	CODE_C012E1
	bra	CODE_C01288

; Run of characters: find its length, then queue it as one VRAM string.
CODE_C012F4:
	move.w	#$00FF, d2			; LDY #$FF (X8)
CODE_C012F6:
	addq.b	#1, d2				; INY
	bsr	CODE_C0125E_ptr78
	move.b	(a0,d2.w), d0			; LDA [$78],y
	cmpi.b	#$16, d0
	bhs.s	CODE_C012F6			; BCS
	tst.b	d2				; CPY #$00 : BEQ
	beq	CODE_C01288
	move.b	d2, (W+$00).w			; REP #$30 : STY $00 (16, Y < $100)
	clr.b	(W+$01).w
	move.b	(W+$CE).w, d1			; LDX $CD (16)
	lsl.w	#8, d1
	move.b	(W+$CD).w, d1
	move.b	(W+$F6).w, d0			; LDA $F5 (16)
	lsl.w	#8, d0
	move.b	(W+$F5).w, d0
	addi.w	#$0800, d0			; CLC : ADC #$0800
	lea	(WRAM7E+$6000).l, a1		; $7EE000
	move.b	d0, 1(a1,d1.w)			; STA $7EE001,x (16)
	ror.w	#8, d0
	move.b	d0, 2(a1,d1.w)
	ror.w	#8, d0
	move.b	#$80, d0			; SEP #$20 : LDA #$80
	move.b	d0, (a1,d1.w)			; STA $7EE000,x
	move.b	d2, d0				; TYA (A8)
	add.b	d0, d0				; ASL
	move.b	d0, 3(a1,d1.w)			; STA $7EE003,x
	addq.w	#4, d1				; INX x4 (X16)
	moveq	#0, d2				; LDY #$0000
	bsr	CODE_C0125E_ptr78		; a0 = [$78] (pointer unchanged in loop)
	move.b	(W+$01).w, d3			; d3.w = $00 (16)
	lsl.w	#8, d3
	move.b	(W+$00).w, d3
CODE_C01326:
	move.b	(a0,d2.w), d0			; LDA [$78],y
	move.b	d0, (a1,d1.w)			; STA $7EE000,x
	move.b	(W+$F7).w, d0
	move.b	d0, 1(a1,d1.w)			; STA $7EE001,x
	addq.w	#2, d1				; INX : INX
	addq.w	#1, d2				; INY
	cmp.w	d3, d2				; CPY $00 : BCC
	blo.s	CODE_C01326
	move.b	d1, (W+$CD).w			; STX $CD (16)
	move.w	d1, d3
	lsr.w	#8, d3
	move.b	d3, (W+$CE).w
	move.b	(W+$79).w, d0			; REP #$20 : LDA $78 (16)
	lsl.w	#8, d0
	move.b	(W+$78).w, d0
	move.b	(W+$01).w, d3
	lsl.w	#8, d3
	move.b	(W+$00).w, d3
	add.w	d3, d0				; CLC : ADC $00
	move.b	d0, (W+$78).w			; STA $78 (16)
	ror.w	#8, d0
	move.b	d0, (W+$79).w
	ror.w	#8, d0
	move.b	(W+$F6).w, d0			; LDA $F5 (16)
	lsl.w	#8, d0
	move.b	(W+$F5).w, d0
	add.w	d3, d0				; CLC : ADC $00
	move.b	d0, (W+$F5).w			; STA $F5 (16)
	ror.w	#8, d0
	move.b	d0, (W+$F6).w
	ror.w	#8, d0
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	bra	CODE_C01288

; -- CODE_C01350: text control code dispatch (A = code < $16) -------------------
CODE_C01350:
	addq.b	#1, (W+$78).w			; INC $78 : BNE : INC $79
	bne.s	CODE_C01356
	addq.b	#1, (W+$79).w
CODE_C01356:
	add.b	d0, d0				; ASL
	moveq	#0, d1				; TAX (X8)
	move.b	d0, d1
	move.w	d1, d3				; JMP (DATA_C0135B,x)
	add.w	d3, d3
	lea	DATA_C0135B_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C0135B_68k:
	dc.l	CODE_C01387, CODE_C01395, CODE_C013A0, CODE_C013AB
	dc.l	CODE_C013BA, CODE_C013FC, CODE_C01485, CODE_C014E9
	dc.l	CODE_C01505, CODE_C01522, CODE_C01541, CODE_C01550
	dc.l	CODE_C01553, CODE_C01557, CODE_C01589, CODE_C0158C
	dc.l	CODE_C01591, CODE_C0159C, CODE_C015A9, CODE_C015B9
	dc.l	CODE_C015C4, CODE_C01606

; -- CODE_C01387: control code $00 (end of text) --------------------------------
CODE_C01387:
	move.b	#$09, d0
	move.b	d0, (GEN_BG3SC).l		; STA $2109: BG3 map back to 64x32
	clr.b	(W+$B6).w			; REP #$20 : STZ $B6 (16)
	clr.b	(W+$B7).w
	clr.b	(W+$B8).w			; STZ $B8 (16)
	clr.b	(W+$B9).w
	jmp	CODE_C00198
