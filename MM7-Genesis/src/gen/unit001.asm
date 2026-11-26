; ---------------------------------------------------------------------------
; unit001: rest of the boot task CODE_C004B5 after the copyright screen
; (CODE_C00510-CODE_C00615): save-RAM header check / init, title fade-in
; loop with "any button" skip, then hand over to the title task.
; CODE_C0062B: test pad 1 for a newly held button (carry set = pressed).
;
; Entry: the block before CODE_C00510 ($C0050A: REP #$20 / LDX.b #$1E /
; LDY.b #$00) belongs to CODE_C004F0 (hand-ported, currently traps at
; $C0050B). It becomes: move.w #$001E,d1 / move.w #$0000,d2 / bra CODE_C00510.
; ---------------------------------------------------------------------------

; A16 X8: copy the 32-byte SNES header title ($80:FFC0) to $7E:FFC0;
; Y counts the words that differed.
CODE_C00510:
	lea	(SNESROM+$00FFC0).l, a0		; SNES_Header_0_ProgramTitle&$BFFFFF
	lea	(WRAM7E+$7FC0).l, a1		; $7E:FFC0
	move.w	(a1,d1.w), d3			; old word (X is even: word access ok)
	move.w	(a0,d1.w), d0			; LDA.l title,x (raw little-endian)
	move.w	d0, (a1,d1.w)			; STA.l $7EFFC0,x
	ror.w	#8, d0				; A as the SNES sees it
	ror.w	#8, d3
	cmp.w	d3, d0				; CMP.l $7EFFC0,x (old value)
	beq	CODE_C0051F
	addq.b	#1, d2				; INY
CODE_C0051F:
	subq.b	#2, d1				; DEX : DEX
	bpl	CODE_C00510
	move.w	#$001E, d1			; LDX.b #$1E
; same for $7F:FFC0 (save RAM)
CODE_C00525:
	lea	(SNESROM+$00FFC0).l, a0
	lea	(SRAM7F+$FFC0).l, a1		; $7F:FFC0
	move.w	(a1,d1.w), d3
	move.w	(a0,d1.w), d0
	move.w	d0, (a1,d1.w)			; STA.l $7FFFC0,x
	ror.w	#8, d0
	ror.w	#8, d3
	cmp.w	d3, d0				; CMP.l $7FFFC0,x
	beq	CODE_C00534
	addq.b	#1, d2				; INY
CODE_C00534:
	subq.b	#2, d1
	bpl	CODE_C00525
	; SEP #$20
	move.b	(WRAM7E+$7FFB).l, d0		; LDA.l $7EFFFB
	cmpi.b	#$F7, d0
	beq	CODE_C00553
	cmpi.b	#$F8, d0
	bne	CODE_C00556
	move.w	#$000F, d1			; LDX.b #$0F
CODE_C00548:
	lea	(SRAM7F+$FFE0).l, a0		; $7F:FFE0
	move.b	(a0,d1.w), d0			; LDA.l $7FFFE0,x
	cmpi.b	#$08, d0
	bhs	CODE_C00556			; BCS
	subq.b	#1, d1				; DEX
	bpl	CODE_C00548
CODE_C00553:
	subq.b	#1, d2				; DEY
	bmi	CODE_C00568
CODE_C00556:
	move.w	#$0010, d1			; LDX.b #$10
	lea	(DATA_80E0A1).l, a0
	lea	(SRAM7F+$FFE0).l, a1
CODE_C00558:
	move.b	(a0,d1.w), d0			; LDA.w DATA_80E0A1,x
	move.b	d0, (a1,d1.w)			; STA.l $7FFFE0,x
	subq.b	#1, d1
	bpl	CODE_C00558
	move.b	#$F7, d0
	move.b	d0, (WRAM7E+$7FFB).l		; STA.l $7EFFFB
CODE_C00568:
	move.b	(WRAM7E+$7FFF).l, d0		; LDA.l $7EFFFF
	bne	CODE_C00571
	jsr	CODE_C03015
CODE_C00571:
	move.b	#$01, d0
	move.b	d0, (WRAM7E+$7FFF).l		; STA.l $7EFFFF
	move.w	#$00F9, d2			; LDY.b #$F9
	jsr	CODE_C03015
	move.b	#$02, d0
	move.w	#$00F9, d2
	jsr	CODE_C03015
	move.b	#$FF, d0
	move.b	d0, (WRAM7E+$7FFC).l		; STA.l $7EFFFC
	move.b	d0, (WRAM7E+$7FFD).l		; STA.l $7EFFFD
	jsr	CODE_C031B1
	move.b	#$1E, d0
	jsr	CODE_C00121
	move.b	#$11, d0
	jsr	CODE_C030C5
	move.b	(WRAM7E+$7FFB).l, d0		; LDA.l $7EFFFB
	jsr	CODE_C031C3
	move.b	#$00, d0
	jsr	CODE_C008E8			; JSL
	move.w	#$0000, d2
	jsr	CODE_C016D4
	move.w	#$0000, d2
	jsr	CODE_C03B83
	move.b	#$0F, d0
	move.b	d0, (W+$AD).w
	move.b	#$1F, d0
	move.b	d0, (W+$BE).w
	move.b	d0, (W+$BF).w
	move.b	d0, (W+$C0).w
	clr.b	(W+$BC).w			; STZ.w $00BC
	move.b	#$BF, d0
	move.b	d0, (W+$BD).w
	jsr	CODE_C00114
; fade step: $BE/$BF/$C0 count down; a button press skips ahead
CODE_C005C8:
	move.b	(W+$BE).w, d0
	beq	CODE_C005DF
	subq.b	#1, d0				; DEC
	move.b	d0, (W+$BE).w
	move.b	d0, (W+$BF).w
	move.b	d0, (W+$C0).w
	bsr	CODE_C0062B
	bcs	CODE_C00603			; carry = button pressed
	move.b	#$02, d0
	jsr	CODE_C00121
	bra	CODE_C005C8

CODE_C005DF:
	move.b	#$3C, d0
	jsr	CODE_C00121
	move.w	#$0000, d1			; LDX.b #$00
CODE_C005E6:
	move.w	d1, -(sp)			; PHX (X8: word keeps XH=0 on PLX)
	lea	(DATA_80807B).l, a0
	move.b	(a0,d1.w), d0			; LDA.w DATA_80807B,x
	jsr	CODE_C008E8			; JSL
	bsr	CODE_C0062B
	bcs	CODE_C005E6_pressed		; PLX must not lose the carry
	move.w	(sp)+, d1			; PLX
	move.b	#$03, d0
	jsr	CODE_C00121
	addq.b	#1, d1				; INX
	cmpi.b	#$07, d1
	blo	CODE_C005E6			; BCC
	move.b	#$39, d0
	jsr	CODE_C00121
	bra	CODE_C00603
CODE_C005E6_pressed:
	move.w	(sp)+, d1			; PLX
CODE_C00603:
	move.b	(W+$BE).w, d0
	cmpi.b	#$1F, d0
	beq	CODE_C00615
	addq.b	#1, d0				; INC
	move.b	d0, (W+$BE).w
	move.b	d0, (W+$BF).w
	move.b	d0, (W+$C0).w
	jsr	CODE_C00114
	bra	CODE_C00603

CODE_C00615:
	clr.b	(W+$AD).w
	clr.b	(W+$BD).w
	clr.b	(W+$BE).w
	clr.b	(W+$BF).w
	clr.b	(W+$C0).w
	move.w	#$0000, d1			; LDX.b #$00
	; REP #$20
	lea	(DATA_808082).l, a0
	move.b	1(a0,d1.w), d0			; LDA.w DATA_808082,x (16-bit LE)
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STW	d0, (W+$2C).w			; STA.b $2C: next task entry
	jmp	CODE_C00140

; Carry set if pad 1 has a button held ($A1 | ($A2 & $F0)): then load
; palette set 1 and send sound command 8.
CODE_C0062B:
	move.b	(W+$A2).w, d0
	andi.b	#$F0, d0
	or.b	(W+$A1).w, d0
	beq	CODE_C0062B_none		; BEQ CODE_C00640
	move.b	#$01, d0
	jsr	CODE_C008E8			; JSL
	move.w	#$0008, d2			; LDY.b #$08
	jsr	CODE_C031AB
	ori.b	#$11, ccr			; SEC (C and X)
	rts
CODE_C0062B_none:
	; CODE_C00640 is just CLC : RTS (another unit); inlined so this path
	; doesn't run into its stub.
	andi.b	#$EE, ccr			; CLC
	rts
