; ---------------------------------------------------------------------------
; unit127: bank C1 player state helpers (CODE_C1309A .. CODE_C1329C).
; Translated from build/work/unit127.txt. D = $0C00 (player object) -> a5.
; Carry-returning routines follow the unit convention: 68k C = X = SNES carry.
; ---------------------------------------------------------------------------

; -- CODE_C1309A ---------------------------------------------------------------
CODE_C1309A:
	move.b	$77(a5), d0			; LDA $77 : BEQ
	beq.s	CODE_C130A3
	move.w	d1, -(sp)			; PHX
	bsr	CODE_C130CD
	move.w	(sp)+, d1			; PLX
CODE_C130A3:
	move.b	$45(a5), d0			; LDA $45 : BIT #$40 : BEQ
	btst	#6, d0
	beq	CODE_C130CC
	jsr	CODE_C12EF7			; JSR : BMI (N returned by callee)
	bmi	CODE_C130CC
	move.b	(W+$0BC8).w, d0			; LDA.w $0BC8
	move.b	(W+$0BC7).w, d2			; LDY.w $0BC7 (X8: high byte 0)
	lea	(DATA_809FBF).l, a0
	cmp.b	(a0,d2.w), d0			; CMP DATA_809FBF,y : BCS
	bhs	CODE_C130CC
	jsr	CODE_C12A59			; JSR : BEQ (Z returned by callee)
	beq.s	CODE_C130C9
	move.b	$75(a5), d0			; LDA $75 : BNE
	bne.s	CODE_C130C5
	bsr	CODE_C130CD
CODE_C130C5:
	move.b	#$0E, d0
	move.b	d0, $75(a5)
CODE_C130C9:
	jmp	CODE_C12F41

CODE_C130CC:
	rts

; -- CODE_C130CD: load animation entry for set $12 / anim X (DB = $C4) ---------
CODE_C130CD:
	move.b	#$C4, d2			; LDY #$C4 : PHY : PLB
	move.b	d1, d0				; TXA
	add.b	d0, d0				; ASL
	move.b	d0, -(sp)			; PHA (byte)
	move.b	$13(a5), d0			; REP : LDA $12 (16)
	lsl.w	#8, d0
	move.b	$12(a5), d0
	andi.w	#$007F, d0			; AND #$007F
	add.w	d0, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX (X8: low byte)
	lea	(SNESROM+$040000).l, a0		; LDA.l DATA_C40000,x (16)
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	move.b	d0, $10(a5)			; STA $10 (16)
	ror.w	#8, d0
	move.b	d0, $11(a5)
	ror.w	#8, d0
	moveq	#0, d2
	move.b	(sp)+, d2			; PLY
	moveq	#0, d3				; LDA ($10),y (16), bank $C4
	move.b	$11(a5), d3
	lsl.w	#8, d3
	move.b	$10(a5), d3
	add.l	d2, d3
	lea	(SNESROM+$040000).l, a0
	adda.l	d3, a0
	move.b	1(a0), d0
	lsl.w	#8, d0
	move.b	(a0), d0
	move.b	d0, $10(a5)			; STA $10 (16)
	ror.w	#8, d0
	move.b	d0, $11(a5)
	ror.w	#8, d0
	move.b	$18(a5), d0			; LDA $17 (16)
	lsl.w	#8, d0
	move.b	$17(a5), d0
	andi.w	#$000F, d0			; AND #$000F
	move.b	d0, $70(a5)			; STA $70 (16)
	ror.w	#8, d0
	move.b	d0, $71(a5)
	ror.w	#8, d0
	add.w	d0, d0				; ASL
	move.b	$71(a5), d3			; CLC : ADC $70
	lsl.w	#8, d3
	move.b	$70(a5), d3
	add.w	d3, d0
	move.b	$11(a5), d3			; CLC : ADC $10
	lsl.w	#8, d3
	move.b	$10(a5), d3
	add.w	d3, d0
	move.b	d0, $10(a5)			; STA $10 (16)
	ror.w	#8, d0
	move.b	d0, $11(a5)
	ror.w	#8, d0
	moveq	#0, d3				; SEP : LDA ($10) (bank $C4)
	move.b	$11(a5), d3
	lsl.w	#8, d3
	move.b	$10(a5), d3
	lea	(SNESROM+$040000).l, a0
	adda.l	d3, a0
	move.b	(a0), d0
	move.b	d0, $13(a5)			; STA $13
	moveq	#$02, d2			; LDY #$02
	move.b	2(a0), d0			; LDA ($10),y : BPL
	bpl.s	CODE_C1310B
	move.b	#$80, d0			; LDA #$80 : TSB $17
	bset	#7, $17(a5)
	bra.s	CODE_C1310F

CODE_C1310B:
	move.b	#$80, d0			; LDA #$80 : TRB $17
	bclr	#7, $17(a5)
CODE_C1310F:
	move.b	#$80, d0			; LDA #$80 : TSB $11
	bset	#7, $11(a5)
	rts					; PLB : RTS

; -- CODE_C13115 ---------------------------------------------------------------
CODE_C13115:
	move.b	$75(a5), d1			; LDX $75 : BEQ
	beq.s	CODE_C1311A
	addq.b	#1, d0				; INC
CODE_C1311A:
	jsr	CODE_C03C3C
	rts

; -- CODE_C1311F ---------------------------------------------------------------
CODE_C1311F:
	move.b	$74(a5), d0			; LDA $74 : BNE
	bne.s	CODE_C1312B
	move.b	$75(a5), d0			; LDA $75 : BEQ
	beq.s	CODE_C1312E
	subq.b	#1, $75(a5)			; DEC $75 : BNE
	bne.s	CODE_C1312E
CODE_C1312B:
	bsr	CODE_C130CD
CODE_C1312E:
	jsr	CODE_C03C17
	rts

; -- CODE_C13133 ---------------------------------------------------------------
CODE_C13133:
	move.b	$74(a5), d0			; LDA $74 : BNE
	bne.s	CODE_C13143
	move.b	$75(a5), d0			; LDA $75 : BEQ
	beq.s	CODE_C1312E
	subq.b	#1, $75(a5)			; DEC $75 : BNE
	bne.s	CODE_C1312E
	btst	#6, $17(a5)			; BIT $17 : BVC
	beq.s	CODE_C13153
CODE_C13143:
	moveq	#0, d1				; LDX #$00
	move.b	$53(a5), d0			; LDA $53 : BEQ
	beq.s	CODE_C1314E
	move.b	$60(a5), d2			; LDY $60
	lea	(DATA_80A0C0).l, a0
	move.b	(a0,d2.w), d1			; LDX DATA_80A0C0,y
CODE_C1314E:
	move.b	d1, d0				; TXA
	jsr	CODE_C03C3C
CODE_C13153:
	jsr	CODE_C03C17
	rts

; -- CODE_C13158 ---------------------------------------------------------------
CODE_C13158:
	move.b	$02(a5), d0			; LDA $02
	cmpi.b	#$42, d0
	beq	CODE_C131CF
	cmpi.b	#$44, d0
	beq	CODE_C131CF
	move.b	$02(a5), d0
	cmpi.b	#$1C, d0
	beq	CODE_C131CF
	move.b	$2E(a5), d0			; LDA $2E : BEQ
	beq	CODE_C1319C
	LDW	(W+$1DC8).w, d0			; REP #$21 : LDA.w $1DC8
	addi.w	#$010F, d0			; ADC #$010F
	move.b	$09(a5), d3			; CMP $08 (16)
	lsl.w	#8, d3
	move.b	$08(a5), d3
	cmp.w	d3, d0				; SEP : BCS
	bhs.s	CODE_C13187
	move.b	#$1C, d0
	move.b	d0, $02(a5)
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	d0, $29(a5)
	clr.b	$2E(a5)
	rts

CODE_C13187:
	bsr	CODE_C131D0			; JSR : BCC (carry returned)
	bcc	CODE_C131CF
	move.b	$2F(a5), d0			; LDA $2F : BNE
	bne.s	CODE_C131A7
	move.b	$2A(a5), d0
	cmpi.b	#$3F, d0
	beq.s	CODE_C1319C
	move.b	$2B(a5), d0
	cmpi.b	#$3F, d0
	bne.s	CODE_C131A7
CODE_C1319C:
	move.b	#$1C, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	d0, $29(a5)
	clr.b	$2E(a5)
	rts

CODE_C131A7:
	move.b	$30(a5), d0			; LDA $30 : BEQ
	beq.s	CODE_C131CF
	clr.b	$30(a5)
	move.b	#$20, d0
	move.b	d0, $4E(a5)
	move.b	$02(a5), d0
	cmpi.b	#$0C, d0
	bne.s	CODE_C131C7
	btst	#6, $17(a5)			; BIT $17 : BVS
	bne.s	CODE_C131C7
	jsr	CODE_C12A76			; JSR : BCC (carry returned)
	bcc.s	CODE_C131C7
	move.b	#$1A, d0
	jsr	CODE_C03C3C
	rts

CODE_C131C7:
	move.b	#$16, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	clr.b	$29(a5)
CODE_C131CF:
	rts

; -- CODE_C131D0: returns carry (clear = blocked) ------------------------------
CODE_C131D0:
	move.b	$02(a5), d0			; LDA $02 : CMP #$30 : BEQ
	cmpi.b	#$30, d0
	beq	CODE_C1323E
	move.b	$65(a5), d0			; LDA $65 : LSR : BCS
	lsr.b	#1, d0
	bcs	CODE_C1323E
	move.b	$53(a5), d0			; LDA $53 : BEQ
	beq.s	CODE_C131E9
	move.b	$54(a5), d0
	cmpi.b	#$08, d0
	beq	CODE_C1323E
	cmpi.b	#$06, d0
	bne	CODE_C13240
CODE_C131E9:
	LDW	(W+$1DC8).w, d0			; REP #$21 : LDA.w $1DC8
	addi.w	#$0103, d0			; ADC #$0103
	move.b	$09(a5), d3			; CMP $08 (16)
	lsl.w	#8, d3
	move.b	$08(a5), d3
	cmp.w	d3, d0				; SEP : BCS
	bhs	CODE_C13240
	move.b	(W+$0BA3).w, d0			; LDA.w $0BA3 : BPL
	bpl	CODE_C13240
	andi.b	#$7F, d0			; AND #$7F : BEQ
	beq	CODE_C13240
	jsr	CODE_C10893			; JSL : BNE (Z returned; X = slot, X16)
	bne	CODE_C13240
	lea	(W).w, a0
	move.b	#$80, d0
	move.b	d0, $00(a0,d1.w)		; STA.w $0000,x
	clr.b	$01(a0,d1.w)			; STZ.w $0001,x
	move.b	#$22, d0
	move.b	d0, $0A(a0,d1.w)		; STA.w $000A,x
	move.b	$14(a5), d0			; LDA $14 : AND #$30
	andi.b	#$30, d0
	move.b	d0, $14(a0,d1.w)		; STA.w $0014,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	#$30, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	d0, $29(a5)
	move.b	#$08, d0
	move.b	d0, $54(a5)
	clr.b	$55(a5)
	move.b	$65(a5), d3			; SEC : ROL $65
	add.b	d3, d3
	ori.b	#$01, d3
	move.b	d3, $65(a5)
	move.b	#$08, d0
	move.b	d0, $4A(a5)
	move.b	#$3C, d0
	move.b	d0, $2F(a5)
	subq.b	#1, (W+$0BA3).w			; DEC.w $0BA3
	addq.b	#1, (W+$0BFB).w			; INC.w $0BFB
	bsr	CODE_C13242
CODE_C1323E:
	andi	#$EE, ccr			; CLC
	rts

CODE_C13240:
	ori	#$11, ccr			; SEC
	rts

; -- CODE_C13242: $08 = $1DC8 + $0104 (not in any unit; ported here) ----------
CODE_C13242:
	LDW	(W+$1DC8).w, d0			; REP #$21 : LDA.w $1DC8
	addi.w	#$0104, d0			; ADC #$0104
	move.b	d0, $08(a5)			; STA $08 (16)
	ror.w	#8, d0
	move.b	d0, $09(a5)
	ror.w	#8, d0
	rts

; -- CODE_C1324F ---------------------------------------------------------------
CODE_C1324F:
	move.b	$2F(a5), d0			; LDA $2F : BEQ
	beq.s	CODE_C1326D
	move.b	$02(a5), d0
	cmpi.b	#$1A, d0
	beq.s	CODE_C13265
	cmpi.b	#$1E, d0
	beq.s	CODE_C13265
	subq.b	#1, $2F(a5)			; DEC $2F : BNE
	bne.s	CODE_C13265
	move.b	#$01, d0
	bra.s	CODE_C1326B

CODE_C13265:
	if DEBUG
	cmpa.w	#(W+$0C00)&$FFFF, a5		; debug ROM: Mega Man does not blink
	bne.s	CODE_C13265_d			; while invincible
	move.b	#$01, d0
	bra.s	CODE_C1326B
CODE_C13265_d:
	endif
	move.b	$46(a5), d0			; LDA $46 : AND #$01 : EOR #$01
	andi.b	#$01, d0
	eori.b	#$01, d0
CODE_C1326B:
	move.b	d0, $0E(a5)
CODE_C1326D:
	rts

; -- CODE_C1326E / C13274 ------------------------------------------------------
CODE_C1326E:
	move.b	$5A(a5), d0			; LDA $5A : BIT #$02 : BNE
	btst	#1, d0
	bne.s	CODE_C1328C
CODE_C13274:
	move.b	#$08, d0
	move.b	d0, $02(a5)
	move.b	d0, $29(a5)
	clr.b	$03(a5)
	move.b	$4F(a5), d0			; LDA $4F : BMI
	bmi.s	CODE_C13286
	move.b	$4B(a5), d0			; LDA $4B : AND #$0F : BEQ
	andi.b	#$0F, d0
	beq.s	CODE_C1328A
CODE_C13286:
	move.b	#$06, d0
	move.b	d0, $03(a5)
CODE_C1328A:
	addq.l	#4, sp				; PLA : PLA (drop caller's return address)
CODE_C1328C:
	rts

; -- CODE_C1328D / C13293 / C1329C: set player state ---------------------------
CODE_C1328D:
	move.b	#$0A, d0
	move.b	d0, $62(a5)
	bra.s	CODE_C13295

CODE_C13293:
	clr.b	$62(a5)
CODE_C13295:
	clr.b	$02(a5)
	clr.b	$03(a5)
	clr.b	$29(a5)
	rts

CODE_C1329C:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	clr.b	$29(a5)
	rts
