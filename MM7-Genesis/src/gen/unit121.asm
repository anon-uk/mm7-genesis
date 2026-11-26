; ---------------------------------------------------------------------------
; unit121: bank C1 (CODE_C117E8 .. CODE_C12225). Translated from
; build/work/unit121.txt. All code runs with D = $0C00 (object at $0C00):
; direct-page operands use a5 (= W+D). DB = $80.
; ---------------------------------------------------------------------------

; -- CODE_C117E8 (A8 X16 on entry) ---------------------------------------------
CODE_C117E8:
	move.w	#$FF80, d1			; LDX #$FF80
	btst	#0, d0				; BIT #$01
	beq.s	CODE_C117F2
	move.w	#$FFC0, d1			; LDX #$FFC0
CODE_C117F2:
	STWB	d1, $18(a5), $19(a5)		; STX $18 (16)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	jsr	CODE_C10257
	jsr	CODE_C03C17
	rts

; -- CODE_C117FF ------------------------------------------------------------------
CODE_C117FF:
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$1B, d0
	jsr	CODE_C03C3C
	bsr	CODE_C11843
CODE_C1180C:
	move.b	$4E(a5), d0
	beq.s	CODE_C11814
	subq.b	#1, $4E(a5)			; DEC $4E
	bne	CODE_C11828
CODE_C11814:
	move.b	$5A(a5), d0
	btst	#1, d0				; BIT #$02
	bne.s	CODE_C11825
	move.b	#$08, d0
	move.b	d0, $02(a5)
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	d0, $29(a5)
	rts

CODE_C11825:
	jmp	CODE_C13293

CODE_C11828:
	move.b	#$01, d0
	move.b	d0, $29(a5)
	move.b	$5A(a5), d0
	btst	#1, d0				; BIT #$02
	beq.s	CODE_C11838
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	clr.b	$29(a5)
CODE_C11838:
	clr.b	$18(a5)
	clr.b	$19(a5)
	jsr	CODE_C102A9
	jmp	CODE_C117C6

CODE_C11843:
	clr.b	$75(a5)
	clr.b	$4C(a5)				; STZ $4C (16)
	clr.b	$4D(a5)
	clr.b	$58(a5)				; STZ $58 (16)
	clr.b	$59(a5)
	clr.b	$18(a5)				; STZ $18 (16)
	clr.b	$19(a5)
	clr.b	$1A(a5)				; STZ $1A (16)
	clr.b	$1B(a5)
	rts

; -- CODE_C1187D ------------------------------------------------------------------
CODE_C1187D:
	move.b	$29(a5), d0
	bne.s	CODE_C11885
	jsr	CODE_C03C17
CODE_C11885:
	bra	CODE_C12205

; -- CODE_C11888: JMP (DATA_C1188D,x) with X = $03 ---------------------------------
CODE_C11888:
	move.b	$03(a5), d1			; LDX $03 (X8: high byte stays 0)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C1188D_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C118D1:
	clr.b	$0E(a5)
	subq.b	#1, $61(a5)			; DEC $61
	bne.s	CODE_C118DC
	move.b	#$80, d0
	move.b	d0, (W+$0BCB).w
CODE_C118DC:
	jsr	CODE_C03C17
CODE_C118E0:
	rts

CODE_C118E1:
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$30, d0
	move.b	d0, $61(a5)
	move.b	#$01, d0
	move.b	d0, (W+$0BCB).w
	move.b	#$0D, d0
	jsr	CODE_C03205
	rts

; -- CODE_C11CF8 ------------------------------------------------------------------
CODE_C11CF8:
	move.b	$03(a5), d1			; LDX $03
	bne.s	CODE_C11D08
	addq.b	#1, $03(a5)			; INC $03
	move.b	#$35, d0
	move.b	d0, $61(a5)
	move.b	d0, $7A(a5)
	jsr	CODE_C03C3C
CODE_C11D08:
	jsr	CODE_C12226
	move.b	$61(a5), d0
	cmp.b	$7A(a5), d0
	beq.s	CODE_C11D17
	move.b	d0, $7A(a5)
	jsr	CODE_C03C3C
CODE_C11D17:
	jsr	CODE_C03C17
	rts

; -- CODE_C11F8F: JMP (DATA_C11F9A,x) with X = $54 ---------------------------------
CODE_C11F8F:
	clr.b	$40(a5)
	clr.b	$42(a5)
	clr.b	$44(a5)
	move.b	$54(a5), d1			; LDX $54
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C11F9A_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C11FA8:
	move.b	$55(a5), d1			; LDX $55
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C11FAD_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C11FB3:
	move.b	#$02, d0
	move.b	d0, $55(a5)
	clr.b	$6A(a5)
	bsr	CODE_C12146
	move.b	$53(a5), d0
	bmi.s	CODE_C11FC6
	jsr	CODE_C12D16
	bsr	CODE_C12166
CODE_C11FC6:
	bsr	CODE_C1216F
CODE_C11FC9:
	bsr	CODE_C12188			; returns Z from its final LDA
	bne.s	CODE_C11FDB
	move.b	$02(a5), d0			; LDA $02 : CMP #$00
	bne.s	CODE_C11FDB
	move.b	#$04, d0
	move.b	d0, $55(a5)
	bra	CODE_C1212D

CODE_C11FDB:
	rts

CODE_C11FDC:
	move.b	#$40, d0
	or.b	d0, $63(a5)			; TSB $63
	rts

CODE_C11FE1:
	move.b	$55(a5), d1			; LDX $55
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C11FE6_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C11FEC:
	move.b	#$02, d0
	move.b	d0, $55(a5)
	clr.b	$6A(a5)
	bsr	CODE_C12146
	move.b	$53(a5), d0
	bmi.s	CODE_C11FFF
	jsr	CODE_C12D16
	bsr	CODE_C12166
CODE_C11FFF:
	move.b	$02(a5), d0			; LDA $02 : CMP #$00
	bne.s	CODE_C1200C
	move.b	#$04, d0
	move.b	d0, $55(a5)
	bra	CODE_C1212D

CODE_C1200C:
	rts

; -- CODE_C1212D ------------------------------------------------------------------
CODE_C1212D:
	move.b	$53(a5), d0
	btst	#2, d0				; BIT #$04
	bne.s	CODE_C1213D
	move.b	#$40, d0
	bclr	#6, $14(a5)			; TRB $14
	move.b	$53(a5), d0
	andi.b	#$40, d0
	or.b	d0, $14(a5)			; TSB $14
CODE_C1213D:
	move.b	$53(a5), d0
	btst	#5, d0				; BIT #$20
	bne.s	CODE_C12145
	clr.b	$53(a5)
CODE_C12145:
	rts

; -- CODE_C12146 ------------------------------------------------------------------
CODE_C12146:
	clr.b	$41(a5)
	clr.b	$43(a5)
	move.b	$02(a5), d1			; LDX $02
	move.b	$0A(a5), d0
	bne.s	CODE_C1215E
	cmpi.b	#$0C, d1
	bne.s	CODE_C12165
	jsr	CODE_C12A76			; returns SNES carry in 68k C
	bcs.s	CODE_C12165
	jsr	CODE_C1150F
	bra.s	CODE_C12165

CODE_C1215E:
	cmpi.b	#$0C, d1
	bne.s	CODE_C12165
	jsr	CODE_C132C0
CODE_C12165:
	rts

CODE_C12166:
	move.b	$5E(a5), d0
	moveq	#$10, d1			; LDX #$10
	jsr	CODE_C008F4
	rts

; -- CODE_C1216F: $53 |= ($50 >= $05) ? 1 : 2; $14 bit 6 = ($50 >= $05) ------------
CODE_C1216F:
	LDWB	$50(a5), $51(a5), d1		; REP #$10 : LDX $50
	LDWB	$05(a5), $06(a5), d3
	bclr	#6, $14(a5)			; LDA #$40 : TRB $14
	move.b	#$02, d0			; LDA #$02
	cmp.w	d3, d1				; CPX $05 ... BCC
	blo.s	CODE_C12183
	bset	#6, $14(a5)			; LDA #$40 : TSB $14
	move.b	#$01, d0
CODE_C12183:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	or.b	d0, $53(a5)			; TSB $53
	rts

; -- CODE_C12188 ------------------------------------------------------------------
CODE_C12188:
	LDWB	$05(a5), $06(a5), d3
	LDWB	$50(a5), $51(a5), d0		; REP #$21 : LDA $50
	addi.w	#$0020, d0			; ADC #$0020 (carry in 0)
	bcs.s	CODE_C12188_nb			; SBC $05 borrows 1 when that ADC had no carry
	subq.w	#1, d0
CODE_C12188_nb:
	sub.w	d3, d0				; SBC $05
	cmpi.w	#$0040, d0			; CMP #$0040 : SEP #$20 : BCC
	blo	CODE_C121E2
	move.b	$67(a5), d0
	btst	#7, d0				; BIT #$80
	beq.s	CODE_C121C0
	move.b	$29(a5), d0
	beq.s	CODE_C121BA
	move.b	#$1F, d0
	move.b	d0, $28(a5)
	move.b	#$E1, d0
	jsr	CODE_C106AD
	move.b	d0, $70(a5)
	move.b	#$F1, d0
	jsr	CODE_C106AD
	or.b	$70(a5), d0			; ORA $70 : CMP #$00
	bne.s	CODE_C121DC
CODE_C121BA:
	move.b	#$80, d0
	bclr	#7, $67(a5)			; TRB $67
	bra.s	CODE_C121DC

CODE_C121C0:
	move.b	#$0F, d0
	move.b	d0, $28(a5)
	move.b	#$E1, d0
	jsr	CODE_C106AD
	move.b	d0, $70(a5)
	move.b	#$F1, d0
	jsr	CODE_C106AD
	or.b	$70(a5), d0
	cmpi.b	#$30, d0
	blo.s	CODE_C121DC
	move.b	#$80, d0
	or.b	d0, $67(a5)			; TSB $67
CODE_C121DC:
	move.b	$67(a5), d0
	andi.b	#$80, d0
	or.b	d0, $52(a5)			; TSB $52
CODE_C121E2:
	LDWB	$50(a5), $51(a5), d1		; REP #$10 : LDX $50
	LDWB	$05(a5), $06(a5), d3
	cmp.w	d3, d1				; CPX $05
	scc	d4				; d4 = $FF when SNES carry set (X >= $05)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	$53(a5), d0
	btst	#1, d0				; BIT #$02
	bne.s	CODE_C121F9
	tst.b	d4				; BCC
	beq.s	CODE_C12202
	move.b	#$01, d0
	or.b	d0, $52(a5)			; TSB $52
	move.b	#$01, d0			; Z = 0
	rts

CODE_C121F9:
	tst.b	d4				; BCS
	bne.s	CODE_C12202
	move.b	#$02, d0
	or.b	d0, $52(a5)			; TSB $52
	move.b	#$01, d0			; Z = 0
	rts

CODE_C12202:
	move.b	#$00, d0			; Z = 1
	rts

; -- CODE_C12205: snap $05 to 16 px + 8 for $13 in $2B..$2E ------------------------
CODE_C12205:
	move.b	$13(a5), d0
	cmpi.b	#$2B, d0
	beq.s	CODE_C12217
	cmpi.b	#$2C, d0
	beq.s	CODE_C12217
	cmpi.b	#$2D, d0
	beq.s	CODE_C12217
	cmpi.b	#$2E, d0
	bne.s	CODE_C12225
CODE_C12217:
	LDWB	$05(a5), $06(a5), d0		; REP #$21 : LDA $05
	andi.w	#$FFF0, d0
	addq.w	#8, d0				; ADC #$0008 (carry 0)
	STWB	d0, $05(a5), $06(a5)
CODE_C12225:
	rts

; -- jump tables (68k copies of the SNES dw tables) --------------------------------
DATA_C1188D_68k:
	dc.l	CODE_C11895
	dc.l	CODE_C118AA
	dc.l	CODE_C118D1
	dc.l	CODE_C118E1
DATA_C11F9A_68k:
	dc.l	CODE_C11FA8
	dc.l	CODE_C11FE1
	dc.l	CODE_C1200D
	dc.l	CODE_C120D6
	dc.l	CODE_C1210C
	dc.l	CODE_C12115
	dc.l	CODE_C1211C
DATA_C11FAD_68k:
	dc.l	CODE_C11FB3
	dc.l	CODE_C11FC9
	dc.l	CODE_C11FDC
DATA_C11FE6_68k:
	dc.l	CODE_C11FEC
	dc.l	CODE_C11FFF
	dc.l	CODE_C11FDC
