; ---------------------------------------------------------------------------
; unit130: bank C1 object routines (CODE_C14FA6 .. CODE_C16763).
; Translated from build/work/unit130.txt. D = current object -> a5.
; NOTE: "BIT.b $13" executed with A16 reads the word $13/$14, so its
; V flag is bit 6 of $14 and N is bit 7 of $14.
; ---------------------------------------------------------------------------

; -- CODE_C14FA6: (jump-table entry from DATA_C14F5D) -----------------------
CODE_C14FA6:
	move.b	#$01, d0			; LDA #$01
	move.b	$36(a5), d3			; BIT $36
	bpl.s	CODE_C14FA6_nm
	jmp	CODE_C14F41			; BMI
CODE_C14FA6_nm:
	btst	#6, d3				; BVS
	bne	CODE_C14FBB
	btst	#0, d3				; BNE (A & M with A = 1)
	beq.s	CODE_C14FB0
	jmp	CODE_C14F41
CODE_C14FB0:
	jsr	CODE_C10257
	rts

CODE_C14FB5:
	jsr	CODE_C10270
	bra	CODE_C14FB0

CODE_C14FBB:
	move.b	#$04, d0
	move.b	d0, $01(a5)
	move.w	#$02D3, d0			; REP #$20 : LDA #$02D3
	STWB	d0, $1A(a5), $1B(a5)
	neg.w	d0				; EOR #$FFFF : INC
	bra	CODE_C1504A

; -- CODE_C14FCD: object init (D = $0CC0) -------------------------------------
CODE_C14FCD:
	move.b	#$20, d0
	move.b	d0, $15(a5)
	move.b	#$0F, d0			; LDA #$0F : TRB $14
	andi.b	#$F0, $14(a5)
	move.b	(W+$0C14).w, d0
	andi.b	#$F0, d0
	ori.b	#$04, d0
	or.b	d0, $14(a5)			; TSB $14
	clr.b	$36(a5)
	clr.b	$2F(a5)
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$02, d0
	move.b	d0, $0F(a5)
	move.b	$0A(a5), d0
	move.b	d0, d1				; TAX (X8)
	add.b	d0, d0				; ASL
	move.b	d0, d2				; TAY (X8)
	lea	DATA_80A57C-1, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $12(a5)
	clr.b	$27(a5)				; STZ $27 (16)
	clr.b	$28(a5)
	lea	DATA_80A556-2, a0		; LDA DATA_80A556-2,y (16)
	move.b	1(a0,d2.w), d0
	lsl.w	#8, d0
	move.b	(a0,d2.w), d0
	STWB	d0, $2C(a5), $2D(a5)
	clr.b	$18(a5)				; STZ $18 / $1A / $1D (16)
	clr.b	$19(a5)
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	clr.b	$1D(a5)
	clr.b	$1E(a5)
	clr.b	$1C(a5)				; SEP : STZ $1C
	lea	DATA_80A58F-1, a0
	move.b	(a0,d1.w), d0
	addq.b	#1, d0				; INC : BEQ
	beq.s	CODE_C15012
	subq.b	#1, d0				; DEC
	jsr	CODE_C031DA
CODE_C15012:
	rts

CODE_C15013:
	bsr	CODE_C15017
	rts

; -- CODE_C15017: if active and within $100 of camera ($1DC5/$1DC8), run the
; on-screen test C03C98 and return C=1; otherwise clear $0E and return C=0.
CODE_C15017:
	moveq	#0, d0				; LDA $00 : AND #$00FF
	move.b	$00(a5), d0
	beq	CODE_C1503E
	LDWB	$05(a5), $06(a5), d0		; LDA $05
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d3
	sub.w	d3, d0				; SEC : SBC $1DC5
	andi.w	#$FF00, d0
	bne	CODE_C1503E
	LDWB	$08(a5), $09(a5), d0		; LDA $08
	LDW	(W+$1DC8).w, d3
	sub.w	d3, d0				; SEC : SBC $1DC8
	andi.w	#$FF00, d0
	bne	CODE_C1503E
	jsr	CODE_C03C98			; (leaves X8: X/Y high bytes clear)
	ori	#$11, ccr			; PLP : SEC
	rts

CODE_C1503E:
	move.w	#$00FF, d0			; LDA #$00FF : TRB $0E (16) -> $0E = 0
	clr.b	$0E(a5)
	andi	#$EE, ccr			; PLP : CLC
	rts

; -- CODE_C1504A: $18 = A, negated unless bit 6 of $14 (BIT $13, A16) ------
CODE_C1504A:
	btst	#6, $14(a5)			; BIT $13 (16) : BVS
	bne.s	CODE_C15052
	neg.w	d0				; EOR #$FFFF : INC
CODE_C15052:
	STWB	d0, $18(a5), $19(a5)
	rts

; -- CODE_C15055: A16 X16; A = table address (bank $80). Adds the signed
; byte pair at table[$37*2] to X ($05) and Y ($08).
CODE_C15055:
	STW	d0, (W+$0000).w			; STA.w $0000
	moveq	#0, d0				; LDA $37 : AND #$00FF
	move.b	$37(a5), d0
	add.w	d0, d0				; ASL
	LDW	(W+$0000).w, d3
	add.w	d3, d0				; CLC : ADC.w $0000
	move.w	d0, d1				; TAX
	bsr	CODE_C15055_xpt			; a2 = DB $80 : X
	moveq	#0, d0				; LDA.w $0000,x : AND #$00FF
	move.b	(a2), d0
	btst	#6, $14(a5)			; BIT $13 (16) : BVS
	bne.s	CODE_C15071
	neg.w	d0
CODE_C15071:
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; CLC : ADC $05
	STWB	d0, $05(a5), $06(a5)
	moveq	#0, d0				; LDA.w $0001,x : AND #$00FF
	move.b	1(a2), d0
	btst	#7, $14(a5)			; BIT $13 (16) : BMI
	bne.s	CODE_C15084
	neg.w	d0
CODE_C15084:
	LDWB	$08(a5), $09(a5), d3
	add.w	d3, d0				; CLC : ADC $08
	STWB	d0, $08(a5), $09(a5)
	rts

; Local helper: a2 = Genesis address of DB=$80 : d1.w (low RAM below $8000,
; bank $80 ROM from $8000). Keeps all data registers.
CODE_C15055_xpt:
	movea.w	d1, a2
	cmpi.w	#$8000, d1
	bhs.s	CODE_C15055_xrom
	adda.l	#W, a2
	rts
CODE_C15055_xrom:
	adda.l	#SNESROM+$10000, a2		; sign-extended d1 - $10000 + $10000
	rts

; -- CODE_C1508A: object main (D = $0CC0): state $01 dispatch ------------
CODE_C1508A:
	move.b	$01(a5), d1			; LDX $01 (X8)
	move.w	d1, d3				; JSR (DATA_C150A3,x)
	add.w	d3, d3
	lea	DATA_C150A3_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	bsr	CODE_C15017
	bcc	CODE_C1509D
	rts

CODE_C1509D:
	clr.b	(W+$0BC9).w
	jmp	CODE_C14F49

DATA_C150A3_68k:
	dc.l	CODE_C150B7
	dc.l	CODE_C150F6
	dc.l	CODE_C150A9

; CODE_C150A9 / CODE_C150B6: never run in the reference playthrough;
; translated from the disassembly (table entry 2 of DATA_C150A3).
CODE_C150A9:
	tst.b	$17(a5)				; BIT $17 : BPL
	bpl.s	CODE_C150B6
	move.b	$16(a5), d0			; LDA $16 : DEC : BNE
	subq.b	#1, d0
	bne.s	CODE_C150B6
	addq.l	#4, sp				; PLA : PLA (drop the table JSR return)
	bra	CODE_C1509D
CODE_C150B6:
	rts

CODE_C150B7:
	move.b	#$3C, d0
	move.b	#$20, d1
	jsr	CODE_C008F4
	bsr	CODE_C14FCD			; JSR.w CODE_C04FCD = $C1:4FCD in bank C1
	move.b	$0A(a5), d1			; LDX $0A (X8)
	move.w	#(DATA_80A5A2-SNESROM), d0	; LDA #DATA_80A5A2
	cmpi.b	#$01, d1
	beq.s	CODE_C150D1
	addi.w	#(DATA_80A5A6-DATA_80A5A2), d0
CODE_C150D1:
	STWB	d0, $23(a5), $24(a5)
	move.w	#(DATA_809F82-SNESROM), d0	; REP #$10 : LDA #DATA_809F82
	bsr	CODE_C15055
	LDWB	$0A(a5), $0B(a5), d0		; LDA $0A : AND #$0002 : TAX
	andi.w	#$0002, d0
	move.w	d0, d1
	lea	DATA_80A5AE, a0			; LDA DATA_80A5AE,x (16)
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	bsr	CODE_C1504A
	LDWB	$0A(a5), $0B(a5), d0		; LDA $0A : AND #$000F : DEC
	andi.w	#$000F, d0
	subq.w	#1, d0
	jsr	CODE_C03C3C
	jsr	CODE_C03A99
	rts

CODE_C150F6:
	move.b	#$01, d0			; LDA #$01 : BIT $36
	move.b	$36(a5), d3
	bmi	CODE_C15144
	btst	#6, d3
	bne	CODE_C15144
	clr.b	$36(a5)
	btst	#0, d3				; BEQ (Z of BIT: A & old $36)
	beq.s	CODE_C1510A
	clr.b	$36(a5)
	clr.b	$2F(a5)
	jsr	CODE_C10222
CODE_C1510A:
	move.b	$17(a5), d0
	andi.b	#$0F, d0
	bne.s	CODE_C15115
	jsr	CODE_C10257
	rts

CODE_C15115:
	btst	#6, $17(a5)			; BIT $17 : BVC
	beq.s	CODE_C15135
	move.b	$16(a5), d0			; LDA $16 : DEC : BNE
	subq.b	#1, d0
	bne.s	CODE_C15135
	move.b	$0A(a5), d0
	andi.b	#$02, d0
	move.b	d0, d1				; TAX (X8)
	lea	DATA_80A5AA, a0			; REP : LDA DATA_80A5AA,x (16)
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	btst	#6, $14(a5)			; BIT $13 (16) : BVS
	bne.s	CODE_C15130
	neg.w	d0
CODE_C15130:
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; CLC : ADC $05
	STWB	d0, $05(a5), $06(a5)
CODE_C15135:
	LDWB	(W+$0C05).w, (W+$0C06).w, d0	; LDA $0C05 (16)
	LDWB	(W+$0C1F).w, (W+$0C20).w, d3
	sub.w	d3, d0				; SEC : SBC $0C1F
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; CLC : ADC $05
	STWB	d0, $05(a5), $06(a5)
	rts

CODE_C15144:
	move.b	$0A(a5), d0			; LDA $0A : INC
	addq.b	#1, d0
	jsr	CODE_C03C3C
	addq.b	#1, $16(a5)
	addq.b	#2, $01(a5)			; INC $01 : INC $01
	addq.b	#1, $2F(a5)
	LDWB	$32(a5), $33(a5), d0		; LDA $32 : STA $05
	STWB	d0, $05(a5), $06(a5)
	LDWB	$34(a5), $35(a5), d0		; LDA $34 : STA $08
	STWB	d0, $08(a5), $09(a5)
	rts

; -- CODE_C15DB5: spawn a child object (Z in = caller's flag). Returns the
; caller's flags with V set if spawned (SEP #$40), V clear otherwise.
CODE_C15DB5:
	move.w	sr, -(sp)			; PHP
	beq	CODE_C15E16			; REP #$30 : BEQ (caller's Z)
	moveq	#0, d0				; LDA $0BDE : AND #$00FF
	move.b	(W+$0BDE).w, d0
	cmpi.w	#$0009, d0
	bne	CODE_C15E16
	jsr	CODE_C10854			; X16 = free slot, A8
	bne	CODE_C15E16
	LDWB	(W+$0BDF).w, (W+$0BE0).w, d2	; LDY $0BDF (16)
	lea	(W).w, a4
	addq.b	#1, (a4,d1.w)			; INC.w $0000,x (A8)
	move.b	#$0D, d0
	move.b	d0, $0A(a4,d1.w)
	move.b	$12(a5), d0
	move.b	d0, $12(a4,d1.w)
	move.b	$13(a5), d0
	move.b	d0, $13(a4,d1.w)
	move.b	$14(a5), d0
	move.b	d0, $14(a4,d1.w)
	move.b	$15(a5), d0
	move.b	d0, $15(a4,d1.w)
	move.b	$16(a5), d0
	move.b	d0, $16(a4,d1.w)
	LDWB	$10(a5), $11(a5), d0		; REP #$30 : LDA $10 : STA $0010,x
	move.b	d0, $10(a4,d1.w)
	ror.w	#8, d0
	move.b	d0, $11(a4,d1.w)
	ror.w	#8, d0
	move.b	6(a4,d2.w), d0			; LDA $0005,y : STA $0005,x
	lsl.w	#8, d0
	move.b	5(a4,d2.w), d0
	move.b	d0, $05(a4,d1.w)
	ror.w	#8, d0
	move.b	d0, $06(a4,d1.w)
	ror.w	#8, d0
	move.b	9(a4,d2.w), d0			; LDA $0008,y : STA $0008,x
	lsl.w	#8, d0
	move.b	8(a4,d2.w), d0
	move.b	d0, $08(a4,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a4,d1.w)
	ror.w	#8, d0
	move.w	d2, d0				; TYA : STA $0002,x
	move.b	d0, $02(a4,d1.w)
	ror.w	#8, d0
	move.b	d0, $03(a4,d1.w)
	ror.w	#8, d0
	move.w	d1, d0				; TXA : STA $003A,y
	move.b	d0, $3A(a4,d2.w)
	ror.w	#8, d0
	move.b	d0, $3B(a4,d2.w)
	ror.w	#8, d0
	move.b	$39(a4,d2.w), d0		; LDA $0038,y : TAY
	lsl.w	#8, d0
	move.b	$38(a4,d2.w), d0
	move.w	d0, d2
	move.w	d1, d0				; TXA : STA $0002,y
	move.b	d0, $02(a4,d2.w)
	ror.w	#8, d0
	move.b	d0, $03(a4,d2.w)
	ror.w	#8, d0
	andi.w	#$00FF, d1			; PLP (back to X8)
	andi.w	#$00FF, d2
	move.w	(sp)+, ccr
	ori	#$02, ccr			; SEP #$40 (V = 1)
	rts

CODE_C15E16:
	andi.w	#$00FF, d1			; PLP (back to X8)
	andi.w	#$00FF, d2
	move.w	(sp)+, ccr
	andi	#$FD, ccr			; REP #$40 (V = 0)
	rts

; -- CODE_C16727: object main: state $01 dispatch ---------------------------
CODE_C16727:
	move.b	$01(a5), d1			; LDX $01 (X8)
	move.w	d1, d3				; JSR (DATA_C16735,x)
	add.w	d3, d3
	lea	DATA_C16735_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

DATA_C16735_68k:
	dc.l	CODE_C1673B
	dc.l	CODE_C16763
	dc.l	CODE_C16788

CODE_C1673B:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	jsr	CODE_C1023D
	andi.b	#$C0, d0
	or.b	$14(a5), d0
	ori.b	#$06, d0
	or.b	d0, $14(a5)			; TSB $14
	jsr	CODE_C1023D
	andi.b	#$08, d0
	move.b	d0, $0F(a5)
	move.b	#$54, d0
	move.b	d0, $12(a5)
	clr.b	$15(a5)
	move.b	$0B(a5), d0
	jsr	CODE_C03C3C
	clr.b	$1A(a5)
	clr.b	$1B(a5)
CODE_C16763:
	LDWB	$1A(a5), $1B(a5), d0		; REP #$21 : LDA $1A
	cmpi.w	#$0500, d0			; CMP #$0500 : BCS
	blo.s	CODE_C16763_lo
	jmp	CODE_C16781
CODE_C16763_lo:
	addi.w	#$00FF, d0			; ADC #$00FF (carry clear)
	STWB	d0, $1A(a5), $1B(a5)
	LDWB	$07(a5), $08(a5), d0		; LDA $07
	LDWB	$1A(a5), $1B(a5), d3
	sub.w	d3, d0				; SEC : SBC $1A; X = borrow
	STWB	d0, $07(a5), $08(a5)		; (move.b / ror keep X)
	move.b	$09(a5), d0			; SEP : LDA $09
	moveq	#0, d3				; (moveq keeps X)
	subx.b	d3, d0				; SBC #$00 with borrow
	move.b	d0, $09(a5)
	rts
