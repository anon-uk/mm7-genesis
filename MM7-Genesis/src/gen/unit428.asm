; ---------------------------------------------------------------------------
; unit428: bank C0 - palette white-flash clamp (C061F8..C0626D), HDMA table
; writer (C06274..C06289), menu/password helpers (C06617, C06BD8), and
; boss/enemy object dispatcher + init states (C06C12..C06DC6).
; Hand-translated from MM7-Disasm/MM7/Routine_Macros_MM7.asm (L13192-14805,
; skipping already-ported labels in C062BE..C06BFA).
; ---------------------------------------------------------------------------

; -- CODE_C061F8 / CODE_C061FF (D=$1DC0): clamp CGRAM channels >= ($39,$3A,$3B)
CODE_C061F8:
	move.w	#$01FE, d1			; REP #$30 : LDX #$01FE
	bra	CODE_C06204

CODE_C061FF:
	move.w	#$00BE, d1			; REP #$30 : LDX #$00BE
CODE_C06204:
	moveq	#0, d0
	move.b	$39(a5), d0			; LDA $39 : AND #$001F
	andi.w	#$001F, d0
	STW	d0, (W+$0000).w			; STA $0000
	moveq	#0, d0
	move.b	$3A(a5), d0			; LDA $3A : AND #$001F : ASL x5
	andi.w	#$001F, d0
	lsl.w	#5, d0
	STW	d0, (W+$0002).w			; STA $0002
	moveq	#0, d0
	move.b	$3B(a5), d0			; LDA $3B : AND #$001F : XBA : ASL x2
	andi.w	#$001F, d0
	lsl.w	#8, d0
	lsl.w	#2, d0
	STW	d0, (W+$0004).w			; STA $0004
CODE_C06224:
	bsr	CODE_C06231
	subq.w	#2, d1				; DEX : DEX
	bpl	CODE_C06224
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	addq.b	#1, (W+$00C9).w			; INC $00C9
	rts

CODE_C06231:
	clr.w	(W+$0006).w			; STZ $0006 (16-bit)
	lea	(SRAM7F+$C100).l, a0
	LDW	(a0,d1.w), d0			; LDA $7FC100,x
	andi.w	#$001F, d0			; AND #$001F
	LDW	(W+$0000).w, d3
	cmp.w	d3, d0				; CMP $0000
	beq	CODE_C06242
	bhs	CODE_C06245			; BCS
CODE_C06242:
	LDW	(W+$0000).w, d0			; LDA $0000
CODE_C06245:
	LDW	(W+$0006).w, d3			; TSB $0006
	or.w	d0, d3
	STW	d3, (W+$0006).w
	LDW	(a0,d1.w), d0			; LDA $7FC100,x
	andi.w	#$03E0, d0			; AND #$03E0
	LDW	(W+$0002).w, d3
	cmp.w	d3, d0				; CMP $0002
	beq	CODE_C06256
	bhs	CODE_C06259			; BCS
CODE_C06256:
	LDW	(W+$0002).w, d0			; LDA $0002
CODE_C06259:
	LDW	(W+$0006).w, d3			; TSB $0006
	or.w	d0, d3
	STW	d3, (W+$0006).w
	LDW	(a0,d1.w), d0			; LDA $7FC100,x
	andi.w	#$7C00, d0			; AND #$7C00
	LDW	(W+$0004).w, d3
	cmp.w	d3, d0				; CMP $0004
	beq	CODE_C0626A
	bhs	CODE_C0626D			; BCS
CODE_C0626A:
	LDW	(W+$0004).w, d0			; LDA $0004
CODE_C0626D:
	LDW	(W+$0006).w, d3			; ORA $0006
	or.w	d3, d0
	lea	(W+$0300).w, a1
	STW	d0, (a1,d1.w)			; STA $0300,x
	rts

; -- CODE_C06274 (A8 X8, D=$1DC0): double-buffered HDMA table at $7FC000 ----
CODE_C06274:
	moveq	#$70, d2			; LDY #$70
	jsr	CODE_C0076F
	moveq	#$40, d1			; LDX #$40
	move.b	$33(a5), d0			; LDA $33
	lsr.b	#1, d0				; LSR
	bcs	CODE_C06289
	moveq	#$77, d2			; LDY #$77
	jsr	CODE_C0076F
	moveq	#$00, d1			; LDX #$00
CODE_C06289:
	lea	(SRAM7F+$C000).l, a0
	move.b	#$30, d0			; LDA #$30
	move.b	d0, (a0,d1.w)			; STA $7FC000,x
	move.b	d0, 9(a0,d1.w)			; STA $7FC009,x
	move.b	#$7F, d0			; LDA #$7F
	move.b	d0, 3(a0,d1.w)			; STA $7FC003,x
	move.b	#$10, d0			; LDA #$10
	move.b	d0, 6(a0,d1.w)			; STA $7FC006,x
	LDW	$36(a5), d0			; REP #$20 : LDA $36
	STWB	d0, 1(a0,d1.w), 2(a0,d1.w)	; STA $7FC001,x
	STWB	d0, $0A(a0,d1.w), $0B(a0,d1.w)	; STA $7FC00A,x
	LDW	$34(a5), d0			; LDA $34
	STWB	d0, 4(a0,d1.w), 5(a0,d1.w)	; STA $7FC004,x
	STWB	d0, 7(a0,d1.w), 8(a0,d1.w)	; STA $7FC007,x
	move.b	#$00, d0			; SEP #$20 : LDA #$00
	move.b	d0, $0C(a0,d1.w)		; STA $7FC00C,x
	rts

; -- CODE_C06617 (A8 X8, D=0): cycle page $E3 in 0..8 -----------------------
CODE_C06617:
	move.b	(W+$00A6).w, d0			; LDA $00A6
	andi.b	#$50, d0			; AND #$50
	beq	CODE_C06632
	move.b	(W+$00E3).w, d0			; LDA $E3
	addq.b	#1, d0				; INC
	cmpi.b	#$09, d0			; CMP #$09
	blo	CODE_C06627			; BCC
	move.b	#$00, d0			; LDA #$00
CODE_C06627:
	move.b	d0, (W+$00E3).w			; STA $E3
	jsr	CODE_C039A0
	jsr	CODE_C06633
	jsr	CODE_C0397E
CODE_C06632:
	rts

; -- CODE_C06BD8 (A16 X16): count nonzero bytes referenced in DATA_80A275 ---
CODE_C06BD8:
	STW	d0, (W+$0002).w			; STA $0002
	clr.w	(W+$0000).w			; STZ $0000
	lea	DATA_80A275+2, a0
	lea	(W).w, a1
CODE_C06BDE:
	LDWB	(a0,d2.w), 1(a0,d2.w), d1	; LDA DATA_80A275+2,y : TAX
	moveq	#0, d0
	move.b	(a1,d1.w), d0			; LDA $0000,x : AND #$00FF
	beq	CODE_C06BED
	LDW	(W+$0000).w, d3			; INC $0000
	addq.w	#1, d3
	STW	d3, (W+$0000).w
CODE_C06BED:
	addq.w	#4, d2				; INY x4
	LDW	(W+$0002).w, d3
	cmp.w	d3, d2				; CPY $0002
	blo	CODE_C06BDE			; BCC
	LDW	(W+$0000).w, d0			; LDA $0000
	rts

; -- CODE_C06C12 (A8 X8, D=object): state dispatcher ------------------------
CODE_C06C12:
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3				; JSR (DATA_C06C18,x)
	add.w	d3, d3
	lea	DATA_C06C18_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts					; RTL

DATA_C06C18_68k:
	dc.l	CODE_C06C32
	dc.l	CODE_C06DC6
	dc.l	CODE_C06E62
	dc.l	CODE_C07004
	dc.l	CODE_C07095
	dc.l	CODE_C07126
	dc.l	CODE_C0713B
	dc.l	CODE_C0717B
	dc.l	CODE_C071B7
	dc.l	CODE_C071FB
	dc.l	CODE_C0720D
	dc.l	CODE_C07225
	dc.l	CODE_C07276

; -- CODE_C06C32 (A8 X8, D=object) ------------------------------------------
CODE_C06C32:
	move.b	(W+$0B7D).w, d0			; LDA $0B7D
	cmpi.b	#$0C, d0			; CMP #$0C
	beq	CODE_C06C54
	move.b	#$0C, d0			; LDA #$0C
	move.b	d0, (W+$0B7D).w			; STA $0B7D
	jsr	CODE_C01739
	move.b	#$C0, d0			; LDA #$C0
	move.b	d0, (W+$0C50).w			; STA $0C50
	move.b	#$0E, d0			; LDA #$0E
	move.b	d0, (W+$0C51).w			; STA $0C51
	move.b	#$F0, d0			; LDA #$F0
	jsr	CODE_C30E73
	bra	CODE_C06C6F

CODE_C06C54:
	move.b	(W+$0050).w, d0			; LDA $0050
	bne	CODE_C06C6F
	jsr	CODE_C3024A
	move.b	d0, $35(a5)			; STA $35
	move.b	#$FF, d0			; LDA #$FF
	move.b	d0, $34(a5)			; STA $34
	move.b	#$30, d0			; LDA #$30 : TSB $14
	or.b	d0, $14(a5)
	move.b	$0B(a5), d0			; LDA $0B
	andi.b	#$3F, d0			; AND #$3F
	move.b	d0, d1				; TAX (X8)
	move.w	d1, d3				; JMP (DATA_C06C70,x)
	add.w	d3, d3
	lea	DATA_C06C70_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C06C6F:
	rts

DATA_C06C70_68k:
	dc.l	CODE_C06C82
	dc.l	CODE_C06CD7
	dc.l	CODE_C06CF4
	dc.l	CODE_C06D15
	dc.l	CODE_C06D23
	dc.l	CODE_C06D4E
	dc.l	CODE_C06D7E
	dc.l	CODE_C06D8C
	dc.l	CODE_C06DC6

; -- CODE_C06C82 (A8 X8, D=object) ------------------------------------------
CODE_C06C82:
	move.w	#$BFA2, d0			; REP #$20 : LDA #DATA_80BFA2
	STWB	d0, $23(a5), $24(a5)		; STA $23
	move.w	#$0760, d0			; LDA #$0760
	STWB	d0, (W+$1E37).w, (W+$1E38).w	; STA $1E37
	move.w	#$0668, d0			; LDA #$0668
	STWB	d0, (W+$1E39).w, (W+$1E3A).w	; STA $1E39
	move.w	a5, d0				; TDC (D = low16(a5) - $8000)
	subi.w	#$8000, d0
	STWB	d0, (W+$1E43).w, (W+$1E44).w	; STA $1E43
	move.w	#$0E40, d0			; LDA #$0E40
	STWB	d0, $05(a5), $06(a5)		; STA $05
	move.w	#$0280, d0			; LDA #$0280
	STW	d0, $08(a5)			; STA $08
	move.b	#$0A, d0			; SEP #$20 : LDA #$0A
	move.b	d0, (W+$1E11).w			; STA $1E11
	clr.b	(W+$1E12).w			; STZ $1E12
	jsr	CODE_C025C2
	move.b	#$09, d0			; LDA #$09
	jsr	CODE_C07276
	move.b	#$08, d0			; LDA #$08
	move.b	d0, $0F(a5)			; STA $0F
	move.b	#$11, d0			; LDA #$11
	move.b	d0, $30(a5)			; STA $30
	clr.b	$3A(a5)				; STZ $3A
	clr.b	$39(a5)				; STZ $39
	move.b	#$30, d0			; LDA #$30 : TSB $0C14
	or.b	d0, (W+$0C14).w
	move.b	#$02, d0			; LDA #$02
	jsr	CODE_C0732C
	move.b	#$04, d0			; LDA #$04
	jsr	CODE_C0732C
	move.b	#$06, d0			; LDA #$06
	jsr	CODE_C0732C
	rts

; -- CODE_C06CD7 (A8 X8, D=object) ------------------------------------------
CODE_C06CD7:
	move.w	#$BFAB, d0			; REP #$20 : LDA #DATA_80BFAB
	STWB	d0, $23(a5), $24(a5)		; STA $23
	move.b	#$00, d0			; SEP #$20 : LDA #$00
	jsr	CODE_C07276
	clr.b	$30(a5)				; STZ $30
	move.b	#$0A, d0			; LDA #$0A
	move.b	d0, $0F(a5)			; STA $0F
	move.b	#$02, d0			; LDA #$02
	move.b	d0, $31(a5)			; STA $31
	move.b	#$06, d0			; LDA #$06
	move.b	d0, $01(a5)			; STA $01
	rts

; -- CODE_C06CF4 (A8 X8, D=object) ------------------------------------------
CODE_C06CF4:
	move.w	#$BFAF, d0			; REP #$20 : LDA #DATA_80BFAF
	STWB	d0, $23(a5), $24(a5)		; STA $23
	move.b	#$02, d0			; SEP #$20 : LDA #$02
	move.b	d0, $31(a5)			; STA $31
	move.b	#$10, d0			; LDA #$10 : TRB $14
	not.b	d0
	and.b	d0, $14(a5)
	move.b	#$0A, d0			; LDA #$0A
	move.b	d0, $0F(a5)			; STA $0F
	clr.b	$30(a5)				; STZ $30
	move.b	#$03, d0			; LDA #$03
	jsr	CODE_C07276
	move.b	#$08, d0			; LDA #$08
	move.b	d0, $01(a5)			; STA $01
	rts

; -- CODE_C06D15 (A8 X8, D=object) ------------------------------------------
CODE_C06D15:
	move.b	#$06, d0			; LDA #$06
	jsr	CODE_C07276
	move.b	#$08, d0			; LDA #$08
	move.b	d0, $0F(a5)			; STA $0F
	move.b	#$0A, d0			; LDA #$0A
	move.b	d0, $01(a5)			; STA $01
	rts

; -- CODE_C06D23 (A8 X8, D=object) ------------------------------------------
CODE_C06D23:
	move.w	#$BFB3, d0			; REP #$20 : LDA #DATA_80BFB3
	STWB	d0, $23(a5), $24(a5)		; STA $23
	move.w	#$0100, d0			; LDA #$0100
	STW	d0, $1A(a5)			; STA $1A
	move.w	#$0300, d0			; LDA #$0300
	STW	d0, $18(a5)			; STA $18
	move.b	#$40, d0			; SEP #$20 : LDA #$40
	move.b	d0, $1C(a5)			; STA $1C
	move.b	#$0A, d0			; LDA #$0A
	jsr	CODE_C07276
	move.b	#$1C, d0			; LDA #$1C
	jsr	CODE_C031DA
	move.b	#$06, d0			; LDA #$06
	move.b	d0, $0F(a5)			; STA $0F
	move.b	#$0E, d0			; LDA #$0E
	move.b	d0, $01(a5)			; STA $01
	rts

; -- CODE_C06D4E (A8 X8, D=object) ------------------------------------------
CODE_C06D4E:
	move.w	#$BFB7, d0			; REP #$20 : LDA #DATA_80BFB7
	STWB	d0, $23(a5), $24(a5)		; STA $23
	move.w	#$0100, d0			; LDA #$0100
	STW	d0, $18(a5)			; STA $18
	move.w	#$0010, d0			; LDA #$0010
	STWB	d0, $1D(a5), $1E(a5)		; STA $1D
	move.b	#$0C, d0			; SEP #$20 : LDA #$0C
	jsr	CODE_C0732C
	move.b	#$0B, d0			; LDA #$0B
	jsr	CODE_C07276
	move.b	#$70, d0			; LDA #$70 : TSB $14
	or.b	d0, $14(a5)
	move.b	#$35, d0			; LDA #$35
	jsr	CODE_C031DA
	move.b	#$10, d0			; LDA #$10
	move.b	d0, $01(a5)			; STA $01
	move.b	#$06, d0			; LDA #$06
	move.b	d0, $0F(a5)			; STA $0F
	rts

; -- CODE_C06D7E (A8 X8, D=object) ------------------------------------------
CODE_C06D7E:
	move.b	#$0C, d0			; LDA #$0C
	jsr	CODE_C07276
	move.b	#$40, d0			; LDA #$40 : TSB $14
	or.b	d0, $14(a5)
	move.b	#$12, d0			; LDA #$12
	move.b	d0, $01(a5)			; STA $01
	rts

; -- CODE_C06D8C (A8 X8, D=object) ------------------------------------------
CODE_C06D8C:
	move.b	#$09, d0			; LDA #$09
	move.b	d0, $12(a5)			; STA $12
	move.b	(WRAM7E+$7E0D).l, d0		; LDA $7EFE0D
	ori.b	#$36, d0			; ORA #$36
	move.b	d0, $14(a5)			; STA $14
	move.b	(WRAM7E+$7D0D).l, d0		; LDA $7EFD0D
	move.b	d0, $15(a5)			; STA $15
	move.b	#$15, d0			; LDA #$15
	jsr	CODE_C03C3C
	move.b	#$04, d0			; LDA #$04
	move.b	d0, $31(a5)			; STA $31
	move.b	d0, $2E(a5)			; STA $2E
	move.w	#$BFC0, d0			; REP #$20 : LDA #DATA_80BFC0
	STWB	d0, $23(a5), $24(a5)		; STA $23
	LDWB	$05(a5), $06(a5), d0		; LDA $05
	STW	d0, $2C(a5)			; STA $2C
	LDW	$08(a5), d0			; LDA $08
	STW	d0, $3E(a5)			; STA $3E
	move.b	#$1F, d0			; SEP #$20 : LDA #$1F
	jsr	CODE_C031DA
	move.b	#$16, d0			; LDA #$16
	move.b	d0, $01(a5)			; STA $01
	rts

; -- CODE_C06DC6 (A8 X8, D=object) ------------------------------------------
CODE_C06DC6:
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3				; JSR (DATA_C06DD0,x)
	add.w	d3, d3
	lea	DATA_C06DD0_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C9E
	rts

DATA_C06DD0_68k:
	dc.l	CODE_C06DD6
	dc.l	CODE_C06DFB
	dc.l	CODE_C06E33
