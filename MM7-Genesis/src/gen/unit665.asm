; ---------------------------------------------------------------------------
; unit665: Bank $C3 object routines, C315A7..C31A37 (unported stubs of shard c3a).
; D = current object (a5), DB = $80. Widths per routine comments.
; ---------------------------------------------------------------------------

JMPTBL665	macro	tbl			; JMP (tbl,x): d1.w = byte offset into dw table
	move.w	d1, d3
	add.w	d3, d3
	lea	\tbl, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)
	endm
JSRTBL665	macro	tbl
	move.w	d1, d3
	add.w	d3, d3
	lea	\tbl, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	endm

; -- CODE_C315A7 (A8 X8) ----------------------------------------------------
CODE_C315A7:
	jsr	CODE_C102CD
	bsr	CODE_C319C3
	clr.b	$38(a5)
	bsr	CODE_C31A05
	subq.b	#1, $39(a5)			; DEC $39 : BNE
	beq.s	CODE_C315A7_cont
	jmp	CODE_C315A6
CODE_C315A7_cont:
	move.b	#$1E, d0
	move.b	d0, $39(a5)
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$00, d0
	move.b	d0, (SRAM7F+$EE00).l
	move.b	d0, (SRAM7F+$EE01).l
	move.b	d0, (SRAM7F+$EF00).l
	move.b	d0, (SRAM7F+$EF01).l
	rts

; -- CODE_C315D2 (A8 X8, A16 at the end) ------------------------------------
CODE_C315D2:
	subq.b	#1, $39(a5)			; DEC $39 : BNE
	beq.s	CODE_C315D2_cont
	jmp	CODE_C315A6
CODE_C315D2_cont:
	move.b	#$0C, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$00, d0
	move.b	d0, (SRAM7F+$EEFD).l
	move.b	#$2C, d0
	jsr	CODE_C03205
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	$14(a5), d0
	andi.b	#$40, d0
	bne.s	CODE_C315F8
	move.b	#$0A, d0
	bra.s	CODE_C315FA
CODE_C315F8:
	move.b	#$16, d0
CODE_C315FA:
	add.b	d0, d0				; ASL
	add.b	d0, d0				; ASL
	moveq	#0, d1				; TAX (X8)
	move.b	d0, d1
	; REP #$20 (A16)
	lea	(DATA_80E813).l, a0
	move.b	1(a0,d1.w), d0			; LDA.l DATA_80E813,x (LE word)
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	btst	#14, d0				; BIT #$4000
	beq.s	CODE_C3160B
	ori.w	#$8000, d0
CODE_C3160B:
	STW	d0, $18(a5)
	move.b	3(a0,d1.w), d0			; LDA.l DATA_80E813+2,x
	lsl.w	#8, d0
	move.b	2(a0,d1.w), d0
	btst	#14, d0				; BIT #$4000
	beq.s	CODE_C31619
	ori.w	#$8000, d0
CODE_C31619:
	STW	d0, $1A(a5)
	; SEP #$20
	rts

; -- CODE_C3161E (A8 X8) ----------------------------------------------------
CODE_C3161E:
	jsr	CODE_C102CD
	bsr	CODE_C319C3
	bsr	CODE_C31859
	clr.b	$38(a5)
	; REP #$20
	LDW	$08(a5), d0
	LDW	$36(a5), d3
	cmp.w	d3, d0				; CMP $36 : BMI (N of A-M)
	bmi.s	CODE_C3163B
	; SEP #$20
	clr.b	$39(a5)
	clr.b	$25(a5)
	jmp	CODE_C31400
CODE_C3163B:
	jmp	CODE_C31263

; -- CODE_C31640 (A8, X16 then A16 X16, back to A8 X8) ----------------------
CODE_C31640:
	; REP #$10
	LDW	$34(a5), d1			; LDX $34
	move.w	d1, d2				; TXY
	lea	(W).w, a0
	move.b	$14(a0,d1.w), d0		; LDA.w $0014,x
	move.b	d0, $14(a5)
	; REP #$20
	move.b	2(a0,d1.w), d0			; LDA.w $0002,x : AND #$00FF
	andi.w	#$00FF, d0
	move.w	d0, d1				; TAX
	JSRTBL665	DATA_C31662_68k		; JSR (DATA_C31662,x)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	$2E(a5), d0
	bne.s	CODE_C3165F
	jmp	CODE_C312BC
CODE_C3165F:
	jmp	CODE_C31267

; -- CODE_C3180D (A8 X16 -> A8 X8) ------------------------------------------
CODE_C3180D:
	; REP #$10
	jsr	CODE_C1083B
	bne	CODE_C31856
	addq.b	#1, $3F(a5)
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x
	move.b	#$06, d0
	move.b	d0, $0A(a0,d1.w)
	jsr	CODE_C1023D
	lea	(W).w, a0
	andi.b	#$07, d0
	addq.b	#3, d0				; CLC : ADC #$03
	move.b	d0, $1C(a0,d1.w)
	move.b	$14(a5), d0
	btst	#6, d0				; BIT #$40
	bne.s	CODE_C31839
	move.b	$1C(a0,d1.w), d0
	ori.b	#$80, d0
	move.b	d0, $1C(a0,d1.w)
CODE_C31839:
	jsr	CODE_C1023D
	lea	(W).w, a0
	andi.w	#$0007, d0			; AND #$07 : XBA : LDA #0 : XBA  (B cleared)
	move.w	d0, d2				; TAY
	lea	(DATA_80AD55).l, a1
	move.b	(a1,d2.w), d0			; LDA.w DATA_80AD55,y
	move.b	d0, $0B(a0,d1.w)
	; REP #$20
	LDWB	$05(a5), $06(a5), d0
	move.b	d0, $05(a0,d1.w)		; STA $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	LDW	$08(a5), d0
	move.b	d0, $08(a0,d1.w)		; STA $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
CODE_C31856:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C31859 (A8 X16 -> A8 X8) ------------------------------------------
CODE_C31859:
	; REP #$10
	move.b	$3F(a5), d0
	addq.b	#1, d0
	andi.b	#$07, d0
	move.b	d0, $3F(a5)
	bne	CODE_C31856
	jsr	CODE_C1083B
	bne	CODE_C31856
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x
	move.b	#$06, d0
	move.b	d0, $0A(a0,d1.w)
	jsr	CODE_C1023D
	lea	(W).w, a0
	andi.b	#$03, d0
	move.b	d0, $0B(a0,d1.w)
	andi.b	#$01, d0
	addq.b	#2, d0				; INC : INC
	move.b	d0, $1C(a0,d1.w)
	; REP #$20
	LDW	$36(a5), d0
	subi.w	#$0010, d0			; SEC : SBC #$0010
	move.b	d0, $08(a0,d1.w)		; STA $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	LDW	(SRAM7F+$EEFE).l, d0
	move.b	d0, $05(a0,d1.w)		; STA $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	jmp	CODE_C31856

; -- CODE_C31897 (A8 X8, A16 in the middle) ---------------------------------
CODE_C31897:
	move.b	$02(a5), d0
	cmpi.b	#$06, d0
	bne.s	CODE_C318AC
	move.b	(W+$00D2).w, d0
	andi.b	#$07, d0
	bne.s	CODE_C318C2
	; REP #$20 : INC.b $2A (16-bit)
	LDW	$2A(a5), d3
	addq.w	#1, d3
	STW	d3, $2A(a5)
	bra.s	CODE_C318C2
CODE_C318AC:
	move.b	(W+$00D2).w, d0
	andi.b	#$03, d0
	bne.s	CODE_C318C2
	; REP #$20
	LDW	$14(a5), d0
	andi.w	#$0040, d0
	beq.s	CODE_C318C0
	LDW	$34(a5), d3			; INC.b $34 (16-bit)
	addq.w	#1, d3
	STW	d3, $34(a5)
	bra.s	CODE_C318C2
CODE_C318C0:
	LDW	$34(a5), d3			; DEC.b $34 (16-bit)
	subq.w	#1, d3
	STW	d3, $34(a5)
CODE_C318C2:
	; SEP #$20
	addq.b	#1, $27(a5)
	move.b	$27(a5), d0
	cmpi.b	#$12, d0
	bne.s	CODE_C318E1
	clr.b	$27(a5)
	move.b	$26(a5), d0
	add.b	d0, d0				; ASL
	cmp.b	$28(a5), d0			; CMP $28 : BEQ : BMI
	beq.s	CODE_C318DB
	bmi.s	CODE_C318E1
	move.b	#$01, d0
	bra.s	CODE_C318DD
CODE_C318DB:
	move.b	#$02, d0
CODE_C318DD:
	move.b	d0, $3E(a5)
	addq.b	#1, $28(a5)
CODE_C318E1:
	rts

; -- CODE_C3194E (A8 X16 -> X8) ---------------------------------------------
CODE_C3194E:
	; REP #$10
	jsr	CODE_C10889
	bne.s	CODE_C31968
	jsr	CODE_C3196F
	; REP #$20
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	lea	(W).w, a0
	move.b	d0, $34(a0,d1.w)		; STA $0034,x
	ror.w	#8, d0
	move.b	d0, $35(a0,d1.w)
	ror.w	#8, d0
	move.w	#$AD29, d0
	move.b	d0, $23(a0,d1.w)		; STA $0023,x
	ror.w	#8, d0
	move.b	d0, $24(a0,d1.w)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts
CODE_C31968:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	$39(a5), d0
	move.b	d0, $26(a5)
	rts

; -- CODE_C319C3 (A16, X8): record position delta into $7F:EE00/EF00,x ------
CODE_C319C3:
	; REP #$20
	moveq	#0, d1				; LDX.b $38 (X8)
	move.b	$38(a5), d1
	LDWB	$05(a5), $06(a5), d0
	LDWB	$1F(a5), $20(a5), d3
	sub.w	d3, d0				; SEC : SBC $1F
	lea	(SRAM7F+$EE00).l, a0
	move.b	d0, (a0,d1.w)			; STA.l $7FEE00,x
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	LDW	$08(a5), d0
	LDWB	$21(a5), $22(a5), d3
	sub.w	d3, d0				; SEC : SBC $21
	lea	(SRAM7F+$EF00).l, a0
	move.b	d0, (a0,d1.w)			; STA.l $7FEF00,x
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	; SEP #$20
	move.b	$38(a5), d0
	addq.b	#2, d0				; INC : INC
	move.b	d0, $38(a5)			; AND #$FF is a no-op
	rts

; -- CODE_C319E4 (A8 X8) ----------------------------------------------------
CODE_C319E4:
	move.b	#$06, d0
	move.b	d0, $39(a5)
	move.b	$1C(a5), d0
	andi.b	#$7F, d0
	add.b	d0, d0				; ASL
	add.b	d0, d0				; ASL
	moveq	#0, d1				; TAX
	move.b	d0, d1
	; REP #$21 (A16, carry clear)
	lea	(DATA_80E813+2).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STW	d0, $1A(a5)
	; SEP #$20
	andi	#$EE, ccr			; carry clear (REP #$21)
	rts

; -- CODE_C319FA (A8): Z result ---------------------------------------------
CODE_C319FA:
	move.b	$17(a5), d0
	bpl.s	CODE_C31A02
	move.b	$16(a5), d0
	subq.b	#1, d0				; DEC
	rts
CODE_C31A02:
	ori.b	#$01, d0
	rts

; -- CODE_C31A05 (A16) ------------------------------------------------------
CODE_C31A05:
	; REP #$20
	LDW	$1A(a5), d0
	lsr.w	#4, d0
	not.w	d0				; EOR #$FFFF
	addq.w	#1, d0				; INC
	LDW	$1A(a5), d3
	add.w	d3, d0				; CLC : ADC $1A
	STW	d0, $1A(a5)
	LDW	$18(a5), d0
	tst.w	d0
	bpl.s	CODE_C31A1E
	not.w	d0
	addq.w	#1, d0
CODE_C31A1E:
	lsr.w	#4, d0
	STWB	d0, $1D(a5), $1E(a5)		; STA $1D (odd)
	LDW	$18(a5), d0
	tst.w	d0
	bpl.s	CODE_C31A2F
	LDWB	$1D(a5), $1E(a5), d3
	add.w	d3, d0				; CLC : ADC $1D
	STW	d0, $18(a5)
	bra.s	CODE_C31A34
CODE_C31A2F:
	LDWB	$1D(a5), $1E(a5), d3
	sub.w	d3, d0				; SEC : SBC $1D
	STW	d0, $18(a5)
CODE_C31A34:
	; SEP #$20
	rts

; -- CODE_C31A37 (X8): state dispatch ---------------------------------------
CODE_C31A37:
	moveq	#0, d1
	move.b	$01(a5), d1
	JMPTBL665	DATA_C31A3C_68k

DATA_C31662_68k:
	dc.l	CODE_C31670, CODE_C31708, CODE_C31708, CODE_C31708
	dc.l	CODE_C31710, CODE_C3171B, CODE_C31788
DATA_C31A3C_68k:
	dc.l	CODE_C31A44, CODE_C31AC8, CODE_C31AE3, CODE_C31E0B
