; ---------------------------------------------------------------------------
; unit145: bank C3 object routines (CODE_C3A7B2 .. CODE_C3C928).
; Translated from build/work/unit145.txt. All routines run with D = current
; object (D=????), so direct-page operands use a5. DB = $80 throughout:
; absolute operands below $2000 are low RAM, DATA_80xxxx are ROM equates.
; ---------------------------------------------------------------------------

; -- CODE_C3A7B2 --------------------------------------------------------------
CODE_C3A7B2:
	subq.b	#1, $1C(a5)			; DEC $1C
	bne.s	CODE_C3A7CD
	move.b	#$06, d0
	move.b	d0, $01(a5)
	move.w	#$0200, d0			; REP : LDA #$0200
	move.b	d0, $1A(a5)			; STA $1A (16)
	move.b	#$02, $1B(a5)
	clr.b	$18(a5)				; STZ $18 (16)
	clr.b	$19(a5)
	move.b	#$40, d0			; SEP : LDA #$40 (B stays $02)
	move.b	d0, $1C(a5)
	move.b	#$0F, d0
	move.b	d0, $1D(a5)
CODE_C3A7CD:
	jmp	CODE_C03C9E			; JSL : RTS

; -- CODE_C3A7D2 --------------------------------------------------------------
CODE_C3A7D2:
	bsr	CODE_C3A7F1
	bcs	CODE_C3A7E0			; C = SNES carry (return convention)
	jsr	CODE_C10165
	jmp	CODE_C108EF			; JSL : RTS

CODE_C3A7E0:
	subq.b	#1, $1D(a5)			; DEC $1D : BMI
	bmi.s	CODE_C3A7E8
	jsr	CODE_C102A9
CODE_C3A7E8:
	jsr	CODE_C03C17
	jmp	CODE_C03C9E			; JSL : RTS

; -- CODE_C3A7F1: returns SNES carry = (word[$0005+X] - $20 >= word $05) -------
CODE_C3A7F1:
	move.b	$03(a5), d1			; REP #$30 : LDX $02 (16)
	lsl.w	#8, d1
	move.b	$02(a5), d1
	lea	(W).w, a0
	move.b	$06(a0,d1.w), d0		; LDA.w $0005,x (16)
	lsl.w	#8, d0
	move.b	$05(a0,d1.w), d0
	subi.w	#$0020, d0			; SEC : SBC #$0020
	andi.w	#$00FF, d1			; SEP #$30 (Y already X8-clear)
	move.b	$06(a5), d3			; CMP $05 (16)
	lsl.w	#8, d3
	move.b	$05(a5), d3
	cmp.w	d3, d0
	bhs.s	CODE_C3A7F1_sec
	andi	#$EE, ccr			; carry clear
	rts
CODE_C3A7F1_sec:
	ori	#$11, ccr			; carry set
	rts

; -- CODE_C3AD74: dispatch on $01 ---------------------------------------------
CODE_C3AD74:
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3AD79_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_C3AD79,x)

DATA_C3AD79_68k:
	dc.l	CODE_C3ADEF
	dc.l	CODE_C3ADCD
	dc.l	CODE_C3ADB5
	dc.l	CODE_C3AD81

; -- CODE_C3AD81 --------------------------------------------------------------
CODE_C3AD81:
	subq.b	#1, (W+$00BE).w
	subq.b	#1, (W+$00BF).w
	subq.b	#1, (W+$00C0).w
	bne.s	CODE_C3ADB4
	clr.b	(W+$00BE).w
	clr.b	(W+$00BF).w
	clr.b	(W+$00C0).w
	clr.b	(W+$00C1).w
	clr.b	(W+$00BD).w
	clr.b	(W+$00C5).w
	clr.b	(W+$00BC).w
	jsr	CODE_C108EF
	moveq	#$2A, d2			; LDY #$2A
	jsr	CODE_C00791
	moveq	#$31, d2			; LDY #$31
	jsr	CODE_C00791
	addq.b	#1, (W+$00F2).w
CODE_C3ADB4:
	rts

; -- CODE_C3ADB5 --------------------------------------------------------------
CODE_C3ADB5:
	move.b	$0A(a5), d0
	cmpi.b	#$34, d0
	beq.s	CODE_C3ADC5
	move.b	(W+$0070).w, d0
	bne.s	CODE_C3ADC4
CODE_C3ADC0:
	addq.b	#1, $01(a5)
	addq.b	#1, $01(a5)
CODE_C3ADC4:
	rts

CODE_C3ADC5:
	move.b	(W+$00F2).w, d0
	cmpi.b	#$FF, d0
	beq.s	CODE_C3ADC0
	rts

; -- CODE_C3ADCD --------------------------------------------------------------
CODE_C3ADCD:
	addq.b	#1, (W+$00BE).w
	addq.b	#1, (W+$00BF).w
	addq.b	#1, (W+$00C0).w
	move.b	#$1F, d0
	cmp.b	(W+$00BE).w, d0			; CMP $00BE : BCS
	bhs.s	CODE_C3ADEE
	move.b	d0, (W+$00BE).w
	move.b	d0, (W+$00BF).w
	move.b	d0, (W+$00C0).w
	addq.b	#1, $01(a5)
	addq.b	#1, $01(a5)
	jsr	CODE_C01625
CODE_C3ADEE:
	rts

; -- CODE_C3ADEF --------------------------------------------------------------
CODE_C3ADEF:
	move.b	(W+$00F1).w, d1			; LDX.w $00F1
	lea	DATA_80CDF9, a0
	move.b	(a0,d1.w), d0
	beq.s	CODE_C3ADF9
	move.b	d0, $0B(a5)
CODE_C3ADF9:
	addq.b	#1, $01(a5)
	addq.b	#1, $01(a5)
	move.b	#$20, d0
	move.b	d0, (W+$00C5).w
	move.b	#$10, d0
	move.b	d0, (W+$00BC).w
	move.b	#$23, d0
	move.b	d0, (W+$00BD).w
	clr.b	(W+$00BE).w
	clr.b	(W+$00BF).w
	clr.b	(W+$00C0).w
	move.b	#$07, d0
	move.b	d0, (W+$00C1).w
	move.b	$0A(a5), d0
	cmpi.b	#$3B, d0
	bne.s	CODE_C3AE25
	move.b	#$33, d0
	move.b	d0, (W+$00BD).w
CODE_C3AE25:
	moveq	#$2A, d2			; LDY #$2A
	jsr	CODE_C0076F
	moveq	#$31, d2			; LDY #$31
	jsr	CODE_C0076F
	moveq	#$00, d1			; LDX #$00
CODE_C3AE33:
	lea	DATA_80CDB5, a0
	move.b	(a0,d1.w), d0
	cmpi.b	#$FF, d0
	beq.s	CODE_C3AE41
	lea	(SRAM7F+$C000).l, a1
	move.b	d0, (a1,d1.w)			; STA $7FC000,x
	addq.b	#1, d1				; INX (X8)
	bra.s	CODE_C3AE33

CODE_C3AE41:
	moveq	#$00, d2			; LDY #$00
	move.b	$0B(a5), d0
	addq.b	#1, d0				; INC : BEQ
	beq.s	CODE_C3AE89
CODE_C3AE48:
	lea	DATA_80CDE2, a0
	move.b	(a0,d2.w), d0
	cmpi.b	#$FF, d0
	beq.s	CODE_C3AE89
	lea	(SRAM7F+$C000).l, a1
	tst.b	$0B(a5)				; BIT $0B : BPL
	bpl.s	CODE_C3AE6C
	neg.b	d0				; EOR #$FF : INC
	add.b	$0B(a5), d0			; CLC : ADC $0B
	move.b	d0, 2(a1,d1.w)			; STA $7FC002,x
	lea	DATA_80CDEE, a0
	move.b	(a0,d2.w), d0
	neg.b	d0
	add.b	$0B(a5), d0
	move.b	d0, 1(a1,d1.w)			; STA $7FC001,x
	bra.s	CODE_C3AE7D

CODE_C3AE6C:
	lea	(SRAM7F+$C000).l, a1
	add.b	$0B(a5), d0			; CLC : ADC $0B
	move.b	d0, 1(a1,d1.w)			; STA $7FC001,x
	lea	DATA_80CDEE, a0
	move.b	(a0,d2.w), d0
	add.b	$0B(a5), d0
	move.b	d0, 2(a1,d1.w)			; STA $7FC002,x
CODE_C3AE7D:
	lea	(SRAM7F+$C000).l, a1
	move.b	#$01, d0
	move.b	d0, (a1,d1.w)			; STA $7FC000,x
	addq.b	#1, d2				; INY
	addq.b	#3, d1				; INX x3 (8-bit wrap)
	bra.s	CODE_C3AE48

CODE_C3AE89:
	moveq	#$00, d2			; LDY #$00
CODE_C3AE8B:
	lea	DATA_80CDDA, a0
	move.b	(a0,d2.w), d0
	cmpi.b	#$FF, d0
	beq.s	CODE_C3AE9A
	lea	(SRAM7F+$C000).l, a1
	move.b	d0, (a1,d1.w)			; STA $7FC000,x
	addq.b	#1, d2
	addq.b	#1, d1
	bra.s	CODE_C3AE8B

CODE_C3AE9A:
	move.b	(W+$00F1).w, d1			; LDX.w $00F1
	lea	DATA_80CEA2, a0
	move.b	(a0,d1.w), d0
	move.b	d0, (SRAM7F+$C000).l
	addq.b	#5, d0				; CLC : ADC #$05
	move.b	d0, (SRAM7F+$C080).l
	lea	DATA_80CF4B, a0
	move.b	(a0,d1.w), d0
	subi.b	#$0A, d0			; SEC : SBC #$0A
	move.b	d0, (SRAM7F+$C082).l
	move.b	d0, (SRAM7F+$C012).l
	move.b	#$7F, d0
	move.b	d0, (SRAM7F+$C084).l
	move.b	d0, (SRAM7F+$C086).l
	move.b	(W+$00BA).w, d0
	move.b	d0, (SRAM7F+$C083).l
	andi.b	#$13, d0
	move.b	d0, (SRAM7F+$C081).l
	move.b	d0, (SRAM7F+$C085).l
	move.b	d0, (SRAM7F+$C087).l
	move.b	#$00, d0
	move.b	d0, (SRAM7F+$C088).l
	rts

; -- CODE_C3C838: dispatch on $01 ---------------------------------------------
CODE_C3C838:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3C840_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_C3C840,x)
	rts

DATA_C3C840_68k:
	dc.l	CODE_C3C848
	dc.l	CODE_C3C900
	dc.l	CODE_C3C8B8
	dc.l	CODE_C3C93C

; -- CODE_C3C848 --------------------------------------------------------------
CODE_C3C848:
	move.b	#$96, d0
	move.b	d0, $12(a5)
	move.b	#$06, d0
	move.b	d0, $0F(a5)
	clr.b	$15(a5)
	clr.b	$09(a5)
	clr.b	$06(a5)
	move.b	$0B(a5), d0
	bmi.s	CODE_C3C878
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	$0B(a5), d0
	jsr	CODE_C3C956
	bsr	CODE_C3C920
	move.b	$0B(a5), d0
	andi.b	#$F0, d0
	bne.s	CODE_C3C872
	move.b	#$06, d0
	move.b	d0, $0F(a5)
	bra.s	CODE_C3C8B3

CODE_C3C872:
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	bra.s	CODE_C3C8B3

CODE_C3C878:
	btst	#6, $0B(a5)			; BIT $0B : BVS
	bne.s	CODE_C3C894
	move.b	#$80, d0
	move.b	d0, $05(a5)
	move.b	#$12, d0
	move.b	d0, $08(a5)
	move.b	#$06, d0
	move.b	d0, $01(a5)
	move.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	bra.s	CODE_C3C8B3

CODE_C3C894:
	move.b	#$04, d0
	move.b	d0, $01(a5)
	move.b	(W+$1E02).w, d0
	jsr	CODE_C3C956
	move.b	(W+$1E04).w, d0
	move.b	d0, $18(a5)
	clr.b	$19(a5)
	move.b	#$22, d0
	move.b	d0, $14(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $0F(a5)
CODE_C3C8B3:
	jmp	CODE_C03C98			; JSL : RTS

; -- CODE_C3C900 --------------------------------------------------------------
CODE_C3C900:
	move.b	(W+$1E03).w, d0
	cmpi.b	#$06, d0
	bne.s	CODE_C3C912
	move.b	$0B(a5), d0
	andi.b	#$10, d0
	bne.s	CODE_C3C91B
	bsr	CODE_C3C91C
	bra.s	CODE_C3C915

CODE_C3C912:
	bsr	CODE_C3C920
CODE_C3C915:
	move.b	d0, $13(a5)
	jsr	CODE_C03C98
CODE_C3C91B:
	rts

; Not in any unit (never run in the reference playthrough); from the disassembly.
CODE_C3C91C:
	move.b	#$08, d0
	bra.s	CODE_C3C928

; -- CODE_C3C920: $14 = table byte, A = next byte ------------------------------
CODE_C3C920:
	move.b	$0B(a5), d0
	andi.b	#$0F, d0
	move.b	d0, d1				; TAX (X8)
	lea	(W+$1DF2).w, a0
	move.b	(a0,d1.w), d0			; LDA.w $1DF2,x
CODE_C3C928:
	lsl.b	#2, d0				; ASL : ASL
	move.b	d0, d1				; TAX
	move.b	$0B(a5), d0
	andi.b	#$F0, d0
	beq.s	CODE_C3C933
	addq.b	#2, d1				; INX : INX
CODE_C3C933:
	lea	DATA_80D0DF, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $14(a5)
	move.b	1(a0,d1.w), d0			; LDA.w DATA_80D0DF+$01,x
	rts
