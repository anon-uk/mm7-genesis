; ---------------------------------------------------------------------------
; unit137: bank C2 object routines (CODE_C29EA1 .. CODE_C2A05A) and bank C3
; helpers (CODE_C30163, CODE_C301B4, CODE_C3024A/C30278).
; Translated from build/work/unit137.txt. D = the current object, so all
; direct-page accesses go through a5. 16-bit direct-page values are read and
; written byte-wise. X16 indexed accesses use a0 = W (SNES $0000) + d1.w.
; ---------------------------------------------------------------------------

; -- CODE_C29EA1 ---------------------------------------------------------------
CODE_C29EA1:
	move.b	$03(a5), d0
	bne	CODE_C29EC3
	move.b	#$0E, d0
	jsr	CODE_C03C3C
	move.b	#$5C, d0
	jsr	CODE_C031DA
	move.b	$2D(a5), d1			; REP #$30 : LDX $2C (16)
	lsl.w	#8, d1
	move.b	$2C(a5), d1
	lea	(W).w, a0
	move.b	$06(a0,d1.w), d0		; LDA.w $0005,x (16)
	lsl.w	#8, d0
	move.b	$05(a0,d1.w), d0
	move.b	d0, $05(a5)			; STA $05
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	move.b	$09(a0,d1.w), d0		; LDA.w $0008,x (16)
	lsl.w	#8, d0
	move.b	$08(a0,d1.w), d0
	move.b	d0, $08(a5)			; STA $08
	ror.w	#8, d0
	move.b	d0, $09(a5)
	ror.w	#8, d0
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	addq.b	#1, $03(a5)			; INC $03
CODE_C29EC3:
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	bpl	CODE_C29EDD
	move.b	#$00, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	$2D(a5), d1			; REP #$10 : LDX $2C (16)
	lsl.w	#8, d1
	move.b	$2C(a5), d1
	move.b	#$00, d0
	lea	(W).w, a0
	move.b	d0, $33(a0,d1.w)		; STA.w $0033,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

CODE_C29EDD:
	rts

; -- CODE_C29EDE ---------------------------------------------------------------
CODE_C29EDE:
	move.b	$03(a5), d0
	bne	CODE_C29F27
	move.b	$0B(a5), d0
	cmpi.b	#$0A, d0
	beq	CODE_C29F25
	move.b	#$03, d0
	move.b	d0, $32(a5)
CODE_C29EEC:
	jsr	CODE_C1023D
	andi.b	#$03, d0
	addi.b	#$16, d0			; CLC : ADC #$16
	move.b	d0, $27(a5)
	move.b	#$06, d0
	move.b	d0, $28(a5)
	move.b	#$01, d0
	move.b	d0, $37(a5)
	bsr	CODE_C29FCA
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C29EEC
	move.b	$0B(a5), d0
	subi.b	#$0A, d0			; SEC : SBC #$0A
	lsl.b	#1, d0				; ASL
	move.b	d0, d1				; TAX (X8)
	lea	DATA_80B28C, a0			; REP #$20 : LDA.w DATA_80B28C,x
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	move.b	$06(a5), d3			; CLC : ADC $05
	lsl.w	#8, d3
	move.b	$05(a5), d3
	add.w	d3, d0
	move.b	d0, $05(a5)			; STA $05
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	move.b	3(a0,d1.w), d0			; LDA.w DATA_80B28C+$02,x
	lsl.w	#8, d0
	move.b	2(a0,d1.w), d0
	move.b	$09(a5), d3			; CLC : ADC $08
	lsl.w	#8, d3
	move.b	$08(a5), d3
	add.w	d3, d0
	move.b	d0, $08(a5)			; STA $08
	ror.w	#8, d0
	move.b	d0, $09(a5)
	ror.w	#8, d0
	jsr	CODE_C10165			; SEP #$20 : JSL
CODE_C29F25:
	addq.b	#1, $03(a5)			; INC $03
CODE_C29F27:
	bsr	CODE_C2A01E			; returns Z from LDA.w $0000,x
	bne	CODE_C29F31
CODE_C29F2C:
	jsr	CODE_C108EF
	rts

CODE_C29F31:
	move.b	$2D(a5), d1			; REP #$10 : LDX $2C (16)
	lsl.w	#8, d1
	move.b	$2C(a5), d1
	lea	(W).w, a0
	move.b	$39(a0,d1.w), d0		; LDA.w $0039,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	tst.b	d0				; (flags of the LDA)
	bne	CODE_C29F2C
	move.b	(W+$D2).w, d0			; LDA.w $00D2
	andi.b	#$0F, d0
	move.b	d0, (W+$00).w			; STA.w $0000
	move.b	$0B(a5), d0
	subi.b	#$0A, d0			; SEC : SBC #$0A
	lsl.b	#1, d0				; ASL
	cmp.b	(W+$00).w, d0			; CMP.w $0000
	bne	CODE_C29F5A
	move.b	#$F5, d0
	move.b	d0, $27(a5)
	move.b	#$10, d0
	move.b	d0, $28(a5)
	bsr	CODE_C29FCA
CODE_C29F5A:
	move.b	$0B(a5), d0
	cmpi.b	#$0A, d0
	beq	CODE_C29F63
	bsr	CODE_C2A00E
CODE_C29F63:
	rts

; -- CODE_C29F64 ---------------------------------------------------------------
CODE_C29F64:
	jsr	CODE_C30450			; returns N/Z
	beq	CODE_C29F9B
	bpl	CODE_C29F75
	move.b	#$06, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	clr.b	$03(a5)
	rts

CODE_C29F75:
	move.b	#$19, d0
	jsr	CODE_C031DA
	move.b	#$12, d0
	; STA $2131 (colour math select/enable): no Genesis equivalent, skipped
CODE_C29F75_hw:					; continuation after the PPU write
	move.b	$34(a5), d0
	sub.b	$2E(a5), d0			; SEC : SBC $2E
	cmpi.b	#$07, d0
	blo	CODE_C29F9B			; BCC
	move.b	$2E(a5), d0
	move.b	d0, $34(a5)
	addq.b	#1, $36(a5)
	addq.b	#1, $35(a5)
	move.b	$35(a5), d0
	cmpi.b	#$09, d0
	beq	CODE_C29F9B
	lsl.b	#1, d0				; ASL
	bsr	CODE_C29F9C
CODE_C29F9B:
	rts

; -- CODE_C29F9C: spawn a child object (A = its $0B) ---------------------------
CODE_C29F9C:
	move.w	d0, -(sp)			; PHA
	jsr	CODE_C10889			; REP #$10 : JSL (X = slot, Z = found)
	bne	CODE_C29FC6
	move.b	d1, $2C(a5)			; STX $2C (16)
	move.w	d1, d3
	lsr.w	#8, d3
	move.b	d3, $2D(a5)
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x
	move.b	#$2D, d0
	move.b	d0, $0A(a0,d1.w)
	move.w	(sp)+, d3			; PLA (A8: low byte only)
	move.b	d3, d0
	move.b	d0, $0B(a0,d1.w)
	move.w	a5, d0				; REP #$20 : TDC
	subi.w	#$8000, d0
	move.b	d0, $2C(a0,d1.w)		; STA.w $002C,x (16)
	ror.w	#8, d0
	move.b	d0, $2D(a0,d1.w)
	ror.w	#8, d0
	move.b	$05(a5), $05(a0,d1.w)		; LDA $05 : STA.w $0005,x (16)
	move.b	$06(a5), $06(a0,d1.w)
	move.b	$08(a5), $08(a0,d1.w)		; LDA $08 : STA.w $0008,x (16)
	move.b	$09(a5), $09(a0,d1.w)
	move.b	$09(a5), d0			; A ends as $08 (16)
	lsl.w	#8, d0
	move.b	$08(a5), d0
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_C29FC6:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.w	(sp)+, d3			; PLA
	move.b	d3, d0
	rts

; -- CODE_C29FCA: spawn a debris object from $27/$28/$37 -----------------------
CODE_C29FCA:
	jsr	CODE_C1083B			; REP #$10 : JSL (X = slot, Z = found)
	bne	CODE_C2A00B
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x
	move.b	#$00, d0
	move.b	d0, $14(a0,d1.w)
	move.b	$28(a5), d0
	move.b	d0, $0A(a0,d1.w)
	move.b	$27(a5), d0
	move.b	d0, $0B(a0,d1.w)
	move.b	$37(a5), d0
	move.b	d0, $1C(a0,d1.w)
	move.b	#$00, d0			; LDA #$00 : XBA
	ror.w	#8, d0
	move.b	$0B(a5), d0
	subi.b	#$0A, d0			; SEC : SBC #$0A
	lsl.b	#1, d0				; ASL
	move.w	d0, d2				; TAY (X16: all 16 bits, high = 0)
	lea	DATA_80B28C, a1			; REP #$20 : LDA.w DATA_80B28C,y
	move.b	1(a1,d2.w), d0
	lsl.w	#8, d0
	move.b	(a1,d2.w), d0
	move.b	$06(a5), d3			; CLC : ADC $05
	lsl.w	#8, d3
	move.b	$05(a5), d3
	add.w	d3, d0
	move.b	d0, $05(a0,d1.w)		; STA.w $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	move.b	3(a1,d2.w), d0			; LDA.w DATA_80B28C+$02,y
	lsl.w	#8, d0
	move.b	2(a1,d2.w), d0
	move.b	$09(a5), d3			; CLC : ADC $08
	lsl.w	#8, d3
	move.b	$08(a5), d3
	add.w	d3, d0
	move.b	d0, $08(a0,d1.w)		; STA.w $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	move.b	d0, $02(a0,d1.w)		; STA.w $0002,x (16)
	ror.w	#8, d0
	move.b	d0, $03(a0,d1.w)
	ror.w	#8, d0
CODE_C2A00B:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C2A00E ---------------------------------------------------------------
CODE_C2A00E:
	move.b	$2D(a5), d1			; REP #$10 : LDX $2C (16)
	lsl.w	#8, d1
	move.b	$2C(a5), d1
	lea	(W).w, a0
	move.b	$38(a0,d1.w), d0		; LDA.w $0038,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	tst.b	d0
	beq	CODE_C2A01D
	jsr	CODE_C03C72
CODE_C2A01D:
	rts

; -- CODE_C2A01E: copy parent ($2C) position to self; A = parent $00 (Z) ------
CODE_C2A01E:
	move.b	$2D(a5), d1			; REP #$30 : LDX $2C (16)
	lsl.w	#8, d1
	move.b	$2C(a5), d1
	lea	(W).w, a0
	move.b	$06(a0,d1.w), d0		; LDA.w $0005,x (16)
	lsl.w	#8, d0
	move.b	$05(a0,d1.w), d0
	move.b	d0, $05(a5)			; STA $05
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	move.b	$09(a0,d1.w), d0		; LDA.w $0008,x (16)
	lsl.w	#8, d0
	move.b	$08(a0,d1.w), d0
	move.b	d0, $08(a5)			; STA $08
	ror.w	#8, d0
	move.b	d0, $09(a5)
	ror.w	#8, d0
	move.b	$2E(a0,d1.w), d0		; SEP #$20 : LDA.w $002E,x
	move.b	d0, (W+$00).w			; STA.w $0000
	move.b	(a0,d1.w), d0			; LDA.w $0000,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	tst.b	d0				; Z/N of the LDA for the caller
	rts

; -- CODE_C2A03A ---------------------------------------------------------------
CODE_C2A03A:
	move.b	#$02, d0
	move.w	#$0002, d1			; LDX #$02 (X8)
	jsr	CODE_C0265B
	rts

; -- CODE_C2A043 ---------------------------------------------------------------
CODE_C2A043:
	move.b	$3B(a5), d0
	lsl.b	#2, d0				; ASL : ASL
	add.b	$3B(a5), d0			; CLC : ADC $3B (X = carry)
	move.b	$02(a5), d3
	addx.b	d3, d0				; ADC $02 with that carry
	lsr.b	#1, d0				; LSR
	move.b	d0, d1				; TAX (X8)
	move.b	$02(a5), d0
	move.b	d0, $3B(a5)
	lea	DATA_80B2A4, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	rts

; -- CODE_C2A05A: sound $2E every 4 frames -------------------------------------
CODE_C2A05A:
	move.b	(W+$D2).w, d0
	andi.b	#$03, d0
	bne	CODE_C2A067
	move.b	#$2E, d0
	jsr	CODE_C031DA
CODE_C2A067:
	rts

; -- CODE_C30163: $14 bit 6 = (X pos $05 < $0C05) -----------------------------
CODE_C30163:
	move.b	$06(a5), d0			; REP #$30 : LDA $05 (16)
	lsl.w	#8, d0
	move.b	$05(a5), d0
	move.b	(W+$0C06).w, d3			; CMP.w $0C05 (odd: bytes)
	lsl.w	#8, d3
	move.b	(W+$0C05).w, d3
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	cmp.w	d3, d0
	bhs	CODE_C30163_cs			; BCS (LDA #$40 below keeps carry)
	move.b	#$40, d0
	or.b	d0, $14(a5)			; TSB $14
	rts
CODE_C30163_cs:
	move.b	#$40, d0
	andi.b	#$BF, $14(a5)			; TRB $14
	ori	#$01, ccr			; SNES carry still set from the CMP
	rts
CODE_C30173:
	move.b	d0, d3				; TRB $14
	not.b	d3
	and.b	d3, $14(a5)
	rts

; -- CODE_C301B4: carry = (X >= |$05 - $0C05|) ---------------------------------
; Returns SNES carry in 68k C and X, Z = equal (CPX result).
CODE_C301B4:
	move.b	$06(a5), d0			; REP #$30 : LDA $05 (16)
	lsl.w	#8, d0
	move.b	$05(a5), d0
	move.b	(W+$0C06).w, d3
	lsl.w	#8, d3
	move.b	(W+$0C05).w, d3
	sub.w	d3, d0				; SEC : SBC.w $0C05
	bcc	CODE_C301C2			; BCS (no borrow)
	neg.w	d0				; EOR #$FFFF : INC
CODE_C301C2:
	move.b	d0, (W+$00).w			; STA.w $0000 (16)
	ror.w	#8, d0
	move.b	d0, (W+$01).w
	ror.w	#8, d0
	cmp.w	d0, d1				; CPX.w $0000
	move	sr, d4
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	eori.b	#$01, d4			; SNES carry = no borrow
	andi.b	#$EF, d4			; X = C
	move.b	d4, d5
	andi.b	#$01, d5
	lsl.b	#4, d5
	or.b	d5, d4
	move.w	d4, ccr
	rts

; -- CODE_C3024A: set up object from DATA_809489 entry $0A --------------------
CODE_C3024A:
	moveq	#0, d0				; PHP : REP #$30
	move.b	$0A(a5), d0			; LDA $0A : AND #$00FF
	move.b	d0, (W+$00).w			; STA.w $0000 (16)
	clr.b	(W+$01).w
	move.w	d0, d3
	lsl.w	#2, d0				; ASL : ASL
	add.w	d3, d0				; CLC : ADC.w $0000
	move.w	d0, d2				; TAY
	move.b	#$00, d0			; SEP #$20 : LDA #$00 : XBA
	ror.w	#8, d0
	lea	DATA_809489, a1
	move.b	(a1,d2.w), d0			; LDA.w DATA_809489,y
	move.w	d0, d1				; TAX (X16: all 16 bits)
	move.b	2(a1,d2.w), d0
	move.b	d0, $31(a5)
	move.b	3(a1,d2.w), d0
	move.b	d0, $30(a5)
	move.b	4(a1,d2.w), d0
	move.b	d0, $2E(a5)
	clr.b	$2F(a5)
	clr.b	$29(a5)
CODE_C30278:					; A8 X16, Y = table offset, X = index
	move.b	#$06, d0
	move.b	d0, $0F(a5)
	lea	(WRAM7E+$7E00).l, a0		; $7EFE00
	move.b	(a0,d1.w), d0
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	lea	(WRAM7E+$7D00).l, a0		; $7EFD00
	move.b	(a0,d1.w), d0
	move.b	d0, $15(a5)
	lea	DATA_809489, a1
	move.b	1(a1,d2.w), d0			; LDA.w DATA_809489+$01,y
	move.b	d0, $12(a5)
	clr.b	$18(a5)				; REP #$20 : STZ $18/$1A/$1D (16)
	clr.b	$19(a5)
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	clr.b	$1D(a5)
	clr.b	$1E(a5)
	clr.b	$1C(a5)				; SEP #$20 : STZ $1C
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	$14(a5), d0
	andi.b	#$0E, d0
	andi.w	#$00FF, d1			; PLP: back to X8
	andi.w	#$00FF, d2
	rts
