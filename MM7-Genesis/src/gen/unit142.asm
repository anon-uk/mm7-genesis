; ---------------------------------------------------------------------------
; unit142: bank C3 object/state routines (CODE_C33B5B .. CODE_C39344).
; Translated from build/work/unit142.txt.
; CODE_C33B5B..CODE_C33C25 run with D = $1A80; the rest with D = current
; object (a5). DB = $80 throughout.
; ---------------------------------------------------------------------------

; Local helper: a2 = Genesis address of SNES $80:d3.w (DB=$80 pointer).
; Keeps all data registers.
CODE_C35FA8_ptr:
	move.l	d0, -(sp)
	move.l	#$800000, d0
	move.w	d3, d0
	jsr	GenSnesPtr
	movea.l	a0, a2
	move.l	(sp)+, d0
	rts

; -- CODE_C33B5B ---------------------------------------------------------------
CODE_C33B5B:
	moveq	#$17, d2			; LDY #$17
	move.l	d0, d7				; keep B (hidden high byte of A)
	move.l	#$800000, d0			; LDA ($0C),y (bank = DB $80)
	move.b	$0D(a5), d0
	lsl.w	#8, d0
	move.b	$0C(a5), d0
	addi.l	#$17, d0
	jsr	GenSnesPtr
	move.l	d7, d0
	move.b	(a0), d0
	beq	CODE_C33B7F
	move.b	#$04, d0
	move.b	d0, $02(a5)
	move.b	#$3C, d0
	move.b	d0, $32(a5)
	move.b	(W+$0C06).w, d0			; LDA $0C05 (16)
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	addi.w	#$0012, d0			; CLC : ADC #$0012
	move.b	d0, $05(a5)			; STA $05 (16)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	move.b	(W+$0C09).w, d0			; LDA $0C08 (16)
	lsl.w	#8, d0
	move.b	(W+$0C08).w, d0
	subi.w	#$000C, d0			; SEC : SBC #$000C
	move.b	d0, $08(a5)			; STA $08 (16)
	ror.w	#8, d0
	move.b	d0, $09(a5)
	ror.w	#8, d0
CODE_C33B7F:
	jsr	CODE_C03C9E
	rts

; -- CODE_C33B84 ---------------------------------------------------------------
CODE_C33B84:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C33B96
	move.b	#$06, d0
	move.b	d0, $02(a5)
	move.b	#$39, d0
	jsr	CODE_C30A42
	move.b	#$18, d0
	move.b	d0, $32(a5)
CODE_C33B96:
	jsr	CODE_C03C9E
	rts

; -- CODE_C33B9B ---------------------------------------------------------------
CODE_C33B9B:
	move.b	$32(a5), d0
	beq	CODE_C33BA9
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C33BC7
	move.b	#$40, d0
	jsr	CODE_C03205
CODE_C33BA9:
	move.b	(W+$0C17).w, d0			; LDA $0C17 : BPL
	bpl	CODE_C33BC7
	move.b	#$08, d0
	move.b	d0, $02(a5)
	move.w	#$0186, d0			; LDA #$0186 (16)
	move.b	d0, $32(a5)			; STA $32 (16)
	move.b	#$01, $33(a5)
	move.b	#$26, d0			; SEP : LDA #$26 (B = $01)
	jsr	CODE_C030B7
	move.b	#$42, d0
	jsr	CODE_C30A42
CODE_C33BC7:
	rts

; -- CODE_C33BC8 ---------------------------------------------------------------
CODE_C33BC8:
	move.b	$33(a5), d3			; REP : DEC $32 (16)
	lsl.w	#8, d3
	move.b	$32(a5), d3
	subq.w	#1, d3
	move.b	d3, $32(a5)
	ror.w	#8, d3
	move.b	d3, $33(a5)
	ror.w	#8, d3
	tst.w	d3				; Z from the DEC
	bne	CODE_C33BE1
	jsr	CODE_C337F7
	move.b	#$3C, d0
	move.b	d0, $32(a5)
	move.b	#$0A, d0
	move.b	d0, $02(a5)
	move.b	#$00, d0
	jsr	CODE_C30A42
CODE_C33BE1:
	rts

; -- CODE_C33BE2 ---------------------------------------------------------------
CODE_C33BE2:
	move.b	(W+$00F2).w, d0			; LDA.w $00F2 (absolute)
	cmpi.b	#$39, d0
	blo	CODE_C33BF9			; BCC
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C33BF9
	jsr	CODE_C30A2F
	addq.b	#1, $F2(a5)			; INC.b $F2 (direct page: D+$F2)
	move.b	#$0C, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C33BF9:
	rts

; -- CODE_C33BFA ---------------------------------------------------------------
CODE_C33BFA:
	move.b	$03(a5), d0
	bne	CODE_C33C0E
	addq.b	#1, $03(a5)
	move.b	#$70, d0
	jsr	CODE_C30E73
	move.w	#$0930, d0			; REP : LDA #$0930
	STW	d0, (W+$0C50).w
CODE_C33C0E:
	move.b	(W+$0C06).w, d0			; REP : LDA $0C05 (16)
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	cmpi.w	#$0890, d0
	blo	CODE_C33C25			; BCC
	move.w	#$0080, d0
	STW	d0, (W+$1DD6).w
	STW	d0, (W+$1DD8).w
	jsr	CODE_C108EF
CODE_C33C25:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C35F83: object state dispatch via DATA_C35FA4 ------------------------
CODE_C35F83:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3				; JSR (DATA_C35FA4,x)
	add.w	d3, d3
	lea	DATA_C35FA4_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	jsr	CODE_C15013
	bcs	CODE_C35F97			; carry return
	jsr	CODE_C108EF
	rts

CODE_C35F97:
	move.b	$3A(a5), d0
	bne	CODE_C35FA3
	addq.b	#1, $3A(a5)
	move.b	$39(a5), d0
	jsr	CODE_C031DA
CODE_C35FA3:
	rts

DATA_C35FA4_68k:
	dc.l	CODE_C35FA8
	dc.l	CODE_C36023

; -- CODE_C35FA8: state 0 init -------------------------------------------------
CODE_C35FA8:
	addq.b	#1, $01(a5)			; INC $01 : INC $01
	addq.b	#1, $01(a5)
	move.b	#$02, d0
	move.b	d0, $0F(a5)
	move.b	#$00, d0
	move.b	d0, $39(a5)
	move.b	d0, $3A(a5)
	ror.w	#8, d0				; XBA (B = 0)
	moveq	#0, d1
	move.b	$38(a5), d1			; LDX $38 (X8)
	lea	DATA_80C6DC, a0			; REP #$10 : LDY DATA_80C6DC,x (16)
	move.b	1(a0,d1.w), d2
	lsl.w	#8, d2
	move.b	(a0,d1.w), d2
	move.b	d2, $23(a5)			; STY $23 (16)
	move.w	d2, d3
	lsr.w	#8, d3
	move.b	d3, $24(a5)
	move.w	d2, d3
	bsr	CODE_C35FA8_ptr			; a2 = $80:Y
	move.b	9(a2), d0			; LDA $0009,y
	move.b	d0, $39(a5)
	move.b	4(a2), d0			; LDA $0004,y
	move.w	d0, d1				; TAX (B = 0)
	lea	(WRAM7E+$7D00).l, a0		; LDA.l $7EFD00,x
	move.b	(a0,d1.w), d0
	move.b	d0, $15(a5)
	cmpi.w	#$000D, d1			; CPX #$000D
	bne	CODE_C35FD8
	move.b	#$36, d0
	bra	CODE_C35FE0

CODE_C35FD8:
	lea	(WRAM7E+$7E00).l, a0		; LDA.l $7EFE00,x
	move.b	(a0,d1.w), d0
	andi.b	#$0F, d0
	ori.b	#$30, d0
CODE_C35FE0:
	or.b	d0, $14(a5)			; TSB $14
	move.b	#$00, d0
	move.b	$0C(a5), d1			; LDX $0B (16)
	lsl.w	#8, d1
	move.b	$0B(a5), d1
	cmpi.w	#$0010, d1
	bhs	CODE_C35FED			; BCS
	move.b	#$40, d0
CODE_C35FED:
	or.b	d0, $14(a5)			; TSB $14
	move.w	d2, d3
	bsr	CODE_C35FA8_ptr
	move.b	7(a2), d0			; LDA $0007,y
	move.b	d0, $31(a5)
	move.b	5(a2), d0			; LDA $0005,y
	move.b	d0, $12(a5)
	move.w	d2, -(sp)			; PHY (PHP: no code)
	move.b	6(a2), d0			; LDA $0006,y
	jsr	CODE_C03C3C
	move.w	(sp)+, d2			; PLP : PLY (X16)
	move.w	d2, d3
	bsr	CODE_C35FA8_ptr
	move.b	8(a2), d0			; LDA $0008,y
	andi.w	#$00FF, d0			; REP #$31 : AND #$00FF
	move.w	d0, d1				; TAX
	move.b	$0C(a5), d0			; LDA $0B (16)
	lsl.w	#8, d0
	move.b	$0B(a5), d0
	andi.w	#$001F, d0
	add.w	d0, d0				; ASL : ASL (carry out 0)
	add.w	d0, d0
	lea	DATA_80C6D6, a0			; ADC DATA_80C6D6,x (carry 0)
	move.b	1(a0,d1.w), d3
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	add.w	d3, d0
	move.w	d0, d1				; TAX
	move.w	d1, d3
	bsr	CODE_C35FA8_ptr			; a2 = $80:X
	move.b	1(a2), d0			; LDA $0000,x (16)
	lsl.w	#8, d0
	move.b	(a2), d0
	move.b	d0, $18(a5)			; STA $18 (16)
	ror.w	#8, d0
	move.b	d0, $19(a5)
	ror.w	#8, d0
	move.b	3(a2), d0			; LDA $0002,x (16)
	lsl.w	#8, d0
	move.b	2(a2), d0
	move.b	d0, $1A(a5)			; STA $1A (16)
	ror.w	#8, d0
	move.b	d0, $1B(a5)
	ror.w	#8, d0
	rts					; returns A16 X16

; -- CODE_C36023: state 2 ------------------------------------------------------
CODE_C36023:
	jsr	CODE_C102CD
	jsr	CODE_C3054F
	beq	CODE_C36033			; Z return
	addq.l	#4, sp				; PLA : PLA (drop return into C35F83)
	jsr	CODE_C108EF
CODE_C36033:
	rts

; -- CODE_C39060 ---------------------------------------------------------------
CODE_C39060:
	move.b	$01(a5), d0
	bne	CODE_C3909B
	addq.b	#1, $01(a5)
	move.b	#$09, d0
	move.b	d0, $12(a5)
	move.b	#$02, d0
	move.b	d0, $0F(a5)
	move.b	#$13, d0
	jsr	CODE_C03C3C
	clr.b	$15(a5)
	move.b	(W+$0C14).w, d0
	andi.b	#$30, d0
	ori.b	#$06, d0
	move.b	d0, $14(a5)
	jsr	CODE_C1023D
	moveq	#0, d1
	move.b	d0, d1				; TAX (X8)
	; SRAM probe at $30:6000,x. The cartridge has no SRAM there: the read is
	; open bus (last fetched byte = bank $30), the write is lost, and the
	; compare never matches.
	move.b	#$30, d0			; LDA.l $306000,x (open bus)
	addq.b	#1, d0				; INC
						; STA.l $306000,x (no effect)
	cmpi.b	#$30, d0			; CMP.l $306000,x
	beq	CODE_C39098
	clr.b	(W+$1FEC).w			; STZ $1FEC
	bra	CODE_C3909B

CODE_C39098:
	addq.b	#1, (W+$1FEC).w
CODE_C3909B:
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	bmi	CODE_C390AB
	jsr	CODE_C03C9E
	move.b	$0E(a5), d0
	bne	CODE_C390AF
CODE_C390AB:
	jsr	CODE_C108EF
CODE_C390AF:
	rts

; -- CODE_C390B0 ---------------------------------------------------------------
CODE_C390B0:
	move.b	$01(a5), d0
	bne	CODE_C390CF
	addq.b	#1, $01(a5)
	move.b	#$09, d0
	move.b	d0, $12(a5)
	move.b	#$02, d0
	move.b	d0, $0F(a5)
	move.b	#$14, d0
	jsr	CODE_C03C3C
	clr.b	$15(a5)
	move.b	(W+$0C14).w, d0
	andi.b	#$30, d0
	ori.b	#$06, d0
	move.b	d0, $14(a5)
CODE_C390CF:
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	bmi	CODE_C390DF
	jsr	CODE_C03C9E
	move.b	$0E(a5), d0
	bne	CODE_C390E3
CODE_C390DF:
	jsr	CODE_C108EF
CODE_C390E3:
	rts

; -- CODE_C39339: state dispatch via DATA_C3933E -------------------------------
CODE_C39339:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3				; JMP (DATA_C3933E,x)
	add.w	d3, d3
	lea	DATA_C3933E_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3933E_68k:
	dc.l	CODE_C39344
	dc.l	CODE_C393FB
	dc.l	CODE_C3942E

; -- CODE_C39344: state 0 init (random speed/attributes from tables) -----------
CODE_C39344:
	moveq	#0, d0				; REP #$30 : LDA $0B : AND #$007F
	move.b	$0B(a5), d0
	andi.w	#$007F, d0
	STW	d0, (W+$0000).w			; STA $0000
	move.w	d0, d3
	add.w	d0, d0				; ASL : ASL (carry 0)
	add.w	d0, d0
	add.w	d3, d0				; ADC $0000 (carry 0)
	move.w	d0, d2				; TAY
	moveq	#0, d0				; LDA $1C : AND #$007F
	move.b	$1C(a5), d0
	andi.w	#$007F, d0
	lsl.w	#3, d0				; ASL x3 (carry 0)
	move.w	d0, d1				; TAX
	lea	DATA_80CC53, a1
	move.b	5(a1,d1.w), d0			; LDA DATA_80CC53+4,x
	lsl.w	#8, d0
	move.b	4(a1,d1.w), d0
	moveq	#1, d4				; d4 = SNES carry out of LSR
	and.w	d0, d4
	lsr.w	#1, d0
	STW	d0, (W+$0000).w			; STA $0000
	movem.l	d1-d2/d4, -(sp)			; C1023D keeps the carry (PHP/PLP)
	jsr	CODE_C1023D
	movem.l	(sp)+, d1-d2/d4
	lea	DATA_80CC53, a1
	move.b	5(a1,d1.w), d3			; AND DATA_80CC53+4,x
	lsl.w	#8, d3
	move.b	4(a1,d1.w), d3
	and.w	d3, d0
	LDW	(W+$0000).w, d3			; SBC $0000 (carry in = d4)
	not.w	d3				; A + ~M + C
	moveq	#0, d5
	move.w	d0, d5
	moveq	#0, d6
	move.w	d3, d6
	add.l	d6, d5
	add.l	d4, d5
	move.w	d5, d0
	swap	d5
	move.w	d5, d4				; d4 = SNES carry out (0/1)
	move.b	1(a1,d1.w), d3			; ADC DATA_80CC53,x (carry in = d4)
	lsl.w	#8, d3
	move.b	(a1,d1.w), d3
	moveq	#0, d5
	move.w	d0, d5
	moveq	#0, d6
	move.w	d3, d6
	add.l	d6, d5
	add.l	d4, d5
	move.w	d5, d0
	swap	d5
	move.w	d5, d4				; d4 = SNES carry out (0/1)
	btst	#7, $1C(a5)			; BIT $1B (16): N = bit 15
	beq	CODE_C39379			; BPL
	not.w	d0				; EOR #$FFFF : INC
	addq.w	#1, d0
CODE_C39379:
	move.b	d0, $18(a5)			; STA $18 (16)
	ror.w	#8, d0
	move.b	d0, $19(a5)
	ror.w	#8, d0
	move.b	3(a1,d1.w), d0			; LDA DATA_80CC53+2,x
	lsl.w	#8, d0
	move.b	2(a1,d1.w), d0
	move.b	d0, $1A(a5)			; STA $1A (16)
	ror.w	#8, d0
	move.b	d0, $1B(a5)
	ror.w	#8, d0
	movem.l	d1-d2/d4, -(sp)			; carry (d4) survives C1023D
	jsr	CODE_C1023D
	movem.l	(sp)+, d1-d2/d4
	lea	DATA_80CC53, a1
	move.b	7(a1,d1.w), d3			; AND DATA_80CC53+6,x
	lsl.w	#8, d3
	move.b	6(a1,d1.w), d3
	and.w	d3, d0
	move.b	$1B(a5), d3			; ADC $1A (carry in = d4)
	lsl.w	#8, d3
	move.b	$1A(a5), d3
	add.w	d3, d0
	add.w	d4, d0
	move.b	d0, $1A(a5)			; STA $1A (16)
	ror.w	#8, d0
	move.b	d0, $1B(a5)
	ror.w	#8, d0
	move.b	#$00, d0			; SEP #$20 : LDA #$00 : XBA
	ror.w	#8, d0
	lea	DATA_80CB31, a1
	move.b	(a1,d2.w), d0			; LDA DATA_80CB31,y
	move.b	d0, $12(a5)
	clr.b	(W+$0002).w			; STZ $0002
	move.b	1(a1,d2.w), d0			; LDA DATA_80CB31+1,y : AND #$01
	andi.b	#$01, d0
	move.b	d0, (W+$0002).w
	move.b	1(a1,d2.w), d0			; AND #$0E
	andi.b	#$0E, d0
	move.b	d0, $0F(a5)
	move.b	1(a1,d2.w), d0			; LSR x4 : AND #$0F
	lsr.b	#4, d0
	andi.b	#$0F, d0
	move.b	d0, (W+$0000).w
	move.b	2(a1,d2.w), d0			; LDA DATA_80CB31+2,y
	move.w	d0, d1				; TAX (B = 0)
	lea	(WRAM7E+$7E00).l, a0		; LDA.l $7EFE00,x
	move.b	(a0,d1.w), d0
	add.b	(W+$0000).w, d0			; CLC : ADC $0000
	move.b	d0, $14(a5)
	lea	(WRAM7E+$7D00).l, a0		; LDA.l $7EFD00,x
	move.b	(a0,d1.w), d0
	move.b	d0, $15(a5)
	move.b	4(a1,d2.w), d0			; LDA DATA_80CB31+4,y
	move.b	d0, (W+$0000).w
	lsl.b	#4, d0				; ASL x4 : AND #$F0
	andi.b	#$F0, d0
	or.b	d0, $14(a5)			; TSB $14
	movem.l	d1-d2, -(sp)
	jsr	CODE_C1023D
	movem.l	(sp)+, d1-d2
	and.b	(W+$0000).w, d0			; AND $0000 : AND #$F0
	andi.b	#$F0, d0
	or.b	d0, $14(a5)			; TSB $14
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	(W+$0002).w, d0			; LDA $0002
	beq	CODE_C393ED
	move.b	#$04, d0
	move.b	d0, $01(a5)
CODE_C393ED:
	lea	DATA_80CB31, a1
	move.b	3(a1,d2.w), d0			; LDA DATA_80CB31+3,y
	jsr	CODE_C03C3C
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts
