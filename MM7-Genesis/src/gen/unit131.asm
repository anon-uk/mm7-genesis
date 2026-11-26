; ---------------------------------------------------------------------------
; unit131: bank C1 tail helpers (CODE_C16781 .. CODE_C167A3), the bank C2
; object-type dispatcher CODE_C20000 (D walks the slots $19C0-$1D80) and the
; handlers for object types 0 (CODE_C201C5 family) and 6 (CODE_C213D5 family).
; Translated from build/work/unit131.txt. D (a5) = the current object.
; ---------------------------------------------------------------------------

; -- CODE_C16781: $01 = 4 ----------------------------------------------------
CODE_C16781:
	move.b	#$04, d0			; SEP #$20 : LDA #$04
	move.b	d0, $01(a5)
	rts

; -- CODE_C16788: if $1A >= 0: $1A -= $200, Y position ($07-$09) -= $1A -------
CODE_C16788:
	LDWB	$1A(a5), $1B(a5), d0		; REP #$21 : LDA $1A (16)
	tst.w	d0
	bmi	CODE_C167A3
	subi.w	#$0200, d0			; SBC #$01FF with carry clear
	STWB	d0, $1A(a5), $1B(a5)
	move.w	d0, d3				; d3 = new $1A
	LDWB	$07(a5), $08(a5), d0		; LDA $07
	sub.w	d3, d0				; SEC : SBC $1A; X = borrow
	STWB	d0, $07(a5), $08(a5)		; (move.b / ror keep X)
	move.b	$09(a5), d0			; SEP #$20 : LDA $09
	moveq	#0, d3				; (moveq keeps X)
	subx.b	d3, d0				; SBC #$00 with the borrow
	move.b	d0, $09(a5)
	rts

; -- CODE_C167A3: delete object and return to our caller's caller -------------
CODE_C167A3:
	jsr	CODE_C108EF			; SEP #$20 : JSL CODE_C108EF
	addq.l	#4, sp				; PLA : PLA (drop the JSR return)
	rts

; -- CODE_C20000: run the type handler of every live object in $19C0-$1D80 ---
CODE_C20000:
	move.b	#$03, d1			; REP #$21 : LDX #$03
	move.b	d1, (W+$0BD7).w			; STX $0BD7
	lea	(W+$19C0).w, a5			; direct slot walk
CODE_C2000A:
	move.b	(a5), d1			; LDX $00
	beq.s	CODE_C20038
	move.b	$05(a5), $1F(a5)		; raw LE copy $05/$06 -> $1F/$20
	move.b	$06(a5), $20(a5)
	move.b	$08(a5), $21(a5)		; raw LE copy $08/$09 -> $21/$22
	move.b	$09(a5), $22(a5)
	move.b	(W+$0BBF).w, d0			; SEP #$30 : LDA $0BBF
	beq.s	CODE_C2002C
	move.b	(a5), d0			; LDA $00 : BMI
	bmi.s	CODE_C2002C
	move.b	$0E(a5), d0			; LDA $0E : BEQ
	beq.s	CODE_C20033
	jsr	CODE_C03C9E
	bra.s	CODE_C20033

CODE_C2002C:
	move.b	$0A(a5), d0			; LDA $0A : ASL : TAX
	add.b	d0, d0
	moveq	#0, d1
	move.b	d0, d1
	move.w	d1, d3				; JSR (DATA_C20046,x)
	add.w	d3, d3
	lea	DATA_C20046_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
CODE_C20033:
	andi.w	#$00FF, d1			; REP #$21 : SEP #$10
	andi.w	#$00FF, d2
CODE_C20038:
	lea	$40(a5), a5
	cmpa.w	#W+$1DC0, a5
	blo.s	CODE_C2000A			; BCC
	move.w	#$1DC0, d0
	moveq	#0, d1				; LDX #$00
	move.b	d1, (W+$0BD7).w			; STX $0BD7
	rts

CODE_C2013E:
	jmp	CODE_C33685			; JSL : RTS

CODE_C201B6:
	jmp	CODE_D8EB0E			; JSL : RTS

; -- CODE_C201C5: object type 0 ----------------------------------------------
CODE_C201C5:
	move.w	#$A74A, d0			; REP #$20 : LDA #DATA_80A74A (low 16)
	STWB	d0, $23(a5), $24(a5)		; STA $23
	move.b	$35(a5), d0			; SEP #$20 : LDA $35 : TSB $14
	or.b	d0, $14(a5)
	move.b	$01(a5), d1			; LDX $01 : JSR (DATA_C2021D,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2021D_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10301
	move.b	#$02, d0
	move.b	d0, $30(a5)
	move.b	$34(a5), d0
	beq.s	CODE_C201ED
	clr.b	$30(a5)
	move.b	#$46, d0			; LDA #DATA_80A746 (low) : STA $23
	move.b	d0, $23(a5)
	move.b	#$A7, d0			; LDA #DATA_80A746>>8 : STA $24
	move.b	d0, $24(a5)
CODE_C201ED:
	jsr	CODE_C30450			; returns SNES N/Z/C in 68k N/Z/C
	beq.s	CODE_C2020A
	bcs.s	CODE_C2020A
	bpl.s	CODE_C20206
	jsr	CODE_C10165
	move.b	#$01, d0
	jsr	CODE_C107BF
	jsr	CODE_C108DE
	rts

CODE_C20206:
	move.b	#$0E, d0			; LDA #$0E : TRB $14
	andi.b	#$F1, $14(a5)
CODE_C2020A:
	jsr	CODE_C3054F
	jsr	CODE_C03C9E
	jsr	CODE_C100F0			; SNES carry in 68k C
	bcc.s	CODE_C2021C
	jsr	CODE_C108DE
CODE_C2021C:
	rts

; -- type 0 states (DATA_C2021D) ---------------------------------------------
CODE_C20229:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$06, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D06).l, d0		; LDA.l $7EFD06
	move.b	d0, $15(a5)
	move.b	(WRAM7E+$7E06).l, d0		; LDA.l $7EFE06
	move.b	d0, $35(a5)
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	#$02, d0
	move.b	d0, $12(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $2E(a5)
	clr.b	$29(a5)
	move.b	#$10, d0
	move.b	d0, $32(a5)
	move.b	d0, $34(a5)
	move.b	#$02, d0
	move.b	d0, $31(a5)
	rts

CODE_C2025C:
	subq.b	#1, $32(a5)			; DEC $32
	bne.s	CODE_C20288
	jsr	CODE_C30163
	move.b	$0E(a5), d0
	beq.s	CODE_C20284
	bsr	CODE_C20345
	beq.s	CODE_C20284
	move.b	#$50, d1			; LDX #$50
	jsr	CODE_C301B4			; SNES carry in 68k C
	bcc.s	CODE_C20284
	move.b	#$04, d0
	move.b	d0, $01(a5)
	clr.b	$34(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	bra	CODE_C20348

CODE_C20284:
	move.b	#$10, d0
	move.b	d0, $32(a5)
CODE_C20288:
	bra	CODE_C20348

CODE_C2028B:
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	beq.s	CODE_C202C0
	bmi.s	CODE_C202A0
	move.b	$16(a5), d0			; LDA $16 : DEC
	subq.b	#1, d0
	bne.s	CODE_C2029D
	bsr	CODE_C2032F
CODE_C2029D:
	bra	CODE_C20348

CODE_C202A0:
	move.b	#$06, d0
	move.b	d0, $01(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.w	#$0140, d0			; BIT $14 : REP : LDA #$0140 : BVS
	btst	#6, $14(a5)
	bne.s	CODE_C202B6
	move.w	#$FEC0, d0
CODE_C202B6:
	STWB	d0, $18(a5), $19(a5)		; STA $18 (16)
	move.b	#$39, d0			; SEP #$20
	move.b	d0, $32(a5)
	clr.b	$33(a5)
CODE_C202C0:
	bra	CODE_C20348

CODE_C202C3:
	move.b	$33(a5), d0
	beq.s	CODE_C202D8
	subq.b	#1, $33(a5)
	bne.s	CODE_C202D8
CODE_C202CB:
	move.b	#$08, d0
	move.b	d0, $01(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	bra	CODE_C20348

CODE_C202D8:
	subq.b	#1, $32(a5)
	beq.s	CODE_C202CB
	move.b	$33(a5), d0
	bne.s	CODE_C202ED
	move.b	(W+$0C14).w, d0			; LDA $0C14 : EOR $14 : AND #$40
	move.b	$14(a5), d3
	eor.b	d3, d0
	andi.b	#$40, d0
	beq.s	CODE_C202ED
	move.b	#$14, d0
	move.b	d0, $33(a5)
CODE_C202ED:
	jsr	CODE_C10257
	jsr	CODE_C03C17
	bra	CODE_C20348

CODE_C202F8:
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	bpl.s	CODE_C20310
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	d0, $34(a5)
	move.b	#$18, d0
	move.b	d0, $32(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
CODE_C20310:
	bra	CODE_C20348

CODE_C20313:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq.s	CODE_C20326
	move.b	#$08, d0
	move.b	d0, $01(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	clr.b	$29(a5)
	rts

CODE_C20326:
	jsr	CODE_C03C17
	jsr	CODE_C102A9
	rts

; -- CODE_C2032F: three calls of CODE_C1077E with DATA_80A753[y] (y = 2..0),
; mirrored by -$10 when facing (bit 6 of $14) -------------------------------
CODE_C2032F:
	moveq	#$02, d2			; LDY #$02
CODE_C20331:
	lea	DATA_80A753, a0			; LDA DATA_80A753,y
	move.b	(a0,d2.w), d0
	btst	#6, $14(a5)			; BIT $14 : BVC
	beq.s	CODE_C2033B
	subi.b	#$10, d0			; SEC : SBC #$10
CODE_C2033B:
	moveq	#0, d1				; LDX #$00
	jsr	CODE_C1077E
	subq.b	#1, d2				; DEY : BPL
	bpl.s	CODE_C20331
	rts

CODE_C20345:
	move.b	#$01, d0			; LDA #$01 (Z clear)
	rts

; -- CODE_C20348: unless bit 1 of $25, reset to state $0A ---------------------
CODE_C20348:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	bne.s	CODE_C20368
	move.b	#$0A, d0
	move.b	d0, $01(a5)
	move.b	d0, $29(a5)
	clr.b	$34(a5)
	clr.b	$1A(a5)				; REP #$20 : STZ $1A
	clr.b	$1B(a5)
	clr.b	$18(a5)				; STZ $18
	clr.b	$19(a5)
	move.b	#$40, d0			; SEP #$20 : LDA #$40
	move.b	d0, $1C(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
CODE_C20368:
	rts

; -- CODE_C213D5: object type 6 state dispatch ---------------------------------
CODE_C213D5:
	move.b	$01(a5), d1			; LDX $01 : JMP (DATA_C213DA,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C213DA_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C213E2:
	jsr	CODE_C3024A
	move.b	d0, $33(a5)
	move.b	$0B(a5), d0
	bpl.s	CODE_C213E2_nm
	jmp	CODE_C21409			; BMI (outside this unit)
CODE_C213E2_nm:
	jsr	CODE_C30163
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 : STA $3C
	STWB	d0, $3C(a5), $3D(a5)
	move.w	#$A83C, d0			; LDA #DATA_80A83C (low 16) : STA $23
	STWB	d0, $23(a5), $24(a5)
	jsr	CODE_C10301			; SEP #$20
	jsr	CODE_C216B3
	move.b	#$02, d0
	move.b	d0, $01(a5)
	rts

; -- 68k dispatch tables (same order as the SNES dw tables) --------------------
	even
DATA_C2021D_68k:
	dc.l	CODE_C20229
	dc.l	CODE_C2025C
	dc.l	CODE_C2028B
	dc.l	CODE_C202C3
	dc.l	CODE_C202F8
	dc.l	CODE_C20313

DATA_C213DA_68k:
	dc.l	CODE_C213E2
	dc.l	CODE_C21417
	dc.l	CODE_C215EF
	dc.l	CODE_C21641

DATA_C20046_68k:
	dc.l	CODE_C201C5
	dc.l	CODE_C20369
	dc.l	CODE_C20483
	dc.l	CODE_C2063F
	dc.l	CODE_C209C4
	dc.l	CODE_C210BC
	dc.l	CODE_C213D5
	dc.l	CODE_C216F4
	dc.l	CODE_C216F4
	dc.l	CODE_C21803
	dc.l	CODE_C21BA1
	dc.l	CODE_C21CB8
	dc.l	CODE_C21DC8
	dc.l	CODE_C2220B
	dc.l	CODE_C225CC
	dc.l	CODE_C22802
	dc.l	CODE_C22A9C
	dc.l	CODE_C22C31
	dc.l	CODE_C22D68
	dc.l	CODE_C22E93
	dc.l	CODE_C23052
	dc.l	CODE_C23364
	dc.l	CODE_C237F3
	dc.l	CODE_C239CE
	dc.l	CODE_C23BB0
	dc.l	CODE_C23F62
	dc.l	CODE_C244B2
	dc.l	CODE_C247A5
	dc.l	CODE_C2499F
	dc.l	CODE_C2010C
	dc.l	CODE_C24E1D
	dc.l	CODE_C253F6
	dc.l	CODE_C257BE
	dc.l	CODE_C2613C
	dc.l	CODE_C263C2
	dc.l	CODE_C266AD
	dc.l	CODE_C26978
	dc.l	CODE_C26C38
	dc.l	CODE_C20111
	dc.l	CODE_C273AB
	dc.l	CODE_C27489
	dc.l	CODE_C20116
	dc.l	CODE_C27A7A
	dc.l	CODE_C286E0
	dc.l	CODE_C28F9F
	dc.l	CODE_C297DD
	dc.l	CODE_C2A068
	dc.l	CODE_C2A1F9
	dc.l	CODE_C2011B
	dc.l	CODE_C20120
	dc.l	CODE_C2A38E
	dc.l	CODE_C2A898
	dc.l	CODE_C2AA48
	dc.l	CODE_C2B31A
	dc.l	CODE_C2B927
	dc.l	CODE_C2BFA1
	dc.l	CODE_C2C132
	dc.l	CODE_C2C470
	dc.l	CODE_C2CE43
	dc.l	CODE_C2D772
	dc.l	CODE_C2E220
	dc.l	CODE_C2E221
	dc.l	CODE_C20125
	dc.l	CODE_C2ED4C
	dc.l	CODE_C2EFC3
	dc.l	CODE_C2F10A
	dc.l	CODE_C2F6E8
	dc.l	CODE_C2012A
	dc.l	CODE_C2012F
	dc.l	CODE_C20134
	dc.l	CODE_C20139
	dc.l	CODE_C2013E
	dc.l	CODE_C20143
	dc.l	CODE_C20148
	dc.l	CODE_C2FDD5
	dc.l	CODE_C2014D
	dc.l	CODE_C20152
	dc.l	CODE_C20157
	dc.l	CODE_C2015C
	dc.l	CODE_C20161
	dc.l	CODE_C20166
	dc.l	CODE_C2016B
	dc.l	CODE_C20170
	dc.l	CODE_C20175
	dc.l	CODE_C2017A
	dc.l	CODE_C2017F
	dc.l	CODE_C20184
	dc.l	CODE_C20189
	dc.l	CODE_C2018E
	dc.l	CODE_C20193
	dc.l	CODE_C20198
	dc.l	CODE_C2019D
	dc.l	CODE_C201A2
	dc.l	CODE_C201A7
	dc.l	CODE_C201AC
	dc.l	CODE_C201B1
	dc.l	CODE_C201B6
	dc.l	CODE_C201BB
	dc.l	CODE_C201C0
