; ---------------------------------------------------------------------------
; unit169: Cutscene shake toggle/object spawners and Password screen main
; loop, input handler, and decoder (CODE_C051F2..CODE_C06B30).
; DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C051F2: Cutscene screen-shake sign toggle -------------------------
; D = $1DC0, DB = $80, A8 X8.
CODE_C051F2:
	move.b	$35(a5), d0
	bne	CODE_C05206
	move.b	#$01, d0
	move.b	d0, $35(a5)
	LDWB	$33(a5), $34(a5), d0		; REP #$20 : LDA $33 (odd)
	neg.w	d0				; EOR #$FFFF : INC
	STWB	d0, $33(a5), $34(a5)		; STA $33 : SEP #$20
CODE_C05206:
	subq.b	#1, $35(a5)			; DEC $35
CODE_C05208:
	rts

; -- CODE_C05209: Spawn cutscene objects from DATA_809BE9 -------------------
; D = ????, DB = $80, A8 X8 -> X16 -> A8 X8.
CODE_C05209:
	lea	(DATA_809BE9).l, a0
	move.b	(a0,d1.w), d0			; LDA DATA_809BE9,x
	move.b	d0, (W+$0000).w			; STA $0000
	clr.b	(W+$0001).w			; STZ $0001
CODE_C05212:
	jsr	CODE_C10893			; returns Z=0 if slot found, X16=slot
	bne	CODE_C05237
	lea	(W).w, a1
	addq.b	#1, (a1,d1.w)			; INC $0000,x
	move.b	#$58, d0
	move.b	d0, $0A(a1,d1.w)		; STA $000A,x
	LDW	(W+$0000).w, d2			; LDY $0000 (16-bit LE)
	lea	(DATA_809BE9+2).l, a0
	move.b	(a0,d2.w), d0			; LDA DATA_809BE9+$02,y
	move.b	d0, 1(a1,d1.w)			; STA $0001,x
	clr.b	2(a1,d1.w)			; STZ $0002,x
	addq.b	#1, (W+$0000).w			; INC $0000 (8-bit)
	LDW	(W+$0000).w, d2			; LDY $0000
	move.b	(a0,d2.w), d0			; LDA DATA_809BE9+$02,y
	bpl	CODE_C05212
CODE_C05237:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C0523A: Spawn cutscene objects from DATA_809BF1 -------------------
; D = ????, DB = $80, A8 X8 -> X16 -> A8 X8.
CODE_C0523A:
	lea	(DATA_809BF1).l, a0
	move.b	(a0,d1.w), d0			; LDA DATA_809BF1,x
	move.b	d0, (W+$0000).w			; STA $0000
	clr.b	(W+$0001).w			; STZ $0001
CODE_C05243:
	jsr	CODE_C1083B			; returns Z=0 if slot found, X16=slot
	bne	CODE_C05268
	lea	(W).w, a1
	addq.b	#1, (a1,d1.w)			; INC $0000,x
	move.b	#$32, d0
	move.b	d0, $0A(a1,d1.w)		; STA $000A,x
	LDW	(W+$0000).w, d2			; LDY $0000 (16-bit LE)
	lea	(DATA_809BF1+2).l, a0
	move.b	(a0,d2.w), d0			; LDA DATA_809BF1+$02,y
	move.b	d0, 1(a1,d1.w)			; STA $0001,x
	clr.b	2(a1,d1.w)			; STZ $0002,x
	addq.b	#1, (W+$0000).w			; INC $0000 (8-bit)
	LDW	(W+$0000).w, d2			; LDY $0000
	move.b	(a0,d2.w), d0			; LDA DATA_809BF1+$02,y
	bpl	CODE_C05243
CODE_C05268:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C0684D: Password screen main loop ---------------------------------
; D = $0000 -> $1DC0, DB = $80, A8 X8.
CODE_C0684D:
	move.l	a5, -(sp)			; PHD
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	lea	(W+$1DC0).w, a5			; PEA $1DC0 : PLD
	clr.b	$01(a5)
	clr.b	$02(a5)
	clr.b	$03(a5)
	clr.b	$4D(a5)
CODE_C0685C:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C06886_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.l	a5, -(sp)			; PHD
	jsr	CODE_C30740
	movea.l	(sp)+, a5			; PLD
	jsr	CODE_C03D7B
	; A16 X8 after CODE_C30740 / CODE_C03D7B
	clr.w	(W+$09CA).w			; STZ $09CA
	clr.w	(W+$09CC).w			; STZ $09CC
	clr.b	(W+$09CD).w			; STZ $09CD (16-bit, odd)
	clr.b	(W+$09CE).w
	clr.w	(W+$09CE).w			; STZ $09CE
	; SEP #$20
	jsr	CODE_C007B5
	move.b	$45(a5), d0
	bne	CODE_C06884
	jsr	CODE_C00114
	bra	CODE_C0685C

CODE_C06884:
	movea.l	(sp)+, a5			; PLD
	rts

DATA_C06886_68k:
	dc.l	CODE_C06890
	dc.l	CODE_C06821
	dc.l	CODE_C068BC
	dc.l	CODE_C06845
	dc.l	CODE_C06990

; -- CODE_C06890: Password screen state 0 (init) ----------------------------
CODE_C06890:
	moveq	#PLAN_PASSWORD, d0		; Genesis: dedicated Password screen palette plan
	jsr	GenSetPlan
	jsr	CODE_C06782
	bsr	CODE_C069B6
	bsr	CODE_C069F8
	bsr	CODE_C06A9A
	beq	CODE_C068AB
	bsr	CODE_C069B6
	move.b	$4C(a5), d0
	move.b	d0, (W+$0B79).w
	bsr	CODE_C069A2
	bra	CODE_C068AE

CODE_C068AB:
	bsr	CODE_C069F8
CODE_C068AE:
	jsr	CODE_C06A04
	clr.b	$42(a5)
	move.b	#$02, d0
	move.b	d0, $43(a5)
	move.b	#$01, d0
	move.b	d0, $44(a5)
	rts

; -- CODE_C068BC: Password screen state 4 (cursor & digit input) ------------
CODE_C068BC:
	moveq	#0, d1
	move.b	$42(a5), d1			; LDX $42
	move.b	(W+$00A5).w, d0			; LDA $00A5
	lsl.b	#1, d0				; ASL : BCS CODE_C06910
	bcs	CODE_C06910
	lsl.b	#1, d0				; ASL : BCS CODE_C06910
	bcs	CODE_C06910
	move.b	(W+$00A6).w, d0			; LDA $00A6
	lsl.b	#1, d0				; ASL : BCS CODE_C068EA
	bcs	CODE_C068EA
	lsl.b	#1, d0				; ASL : BCS CODE_C068E1
	bcs	CODE_C068E1
	lsl.b	#2, d0				; ASL : ASL : BCS CODE_C06935
	bcs	CODE_C06935
	lsl.b	#1, d0				; ASL : BCS CODE_C068F3
	bcs	CODE_C068F3
	lsl.b	#1, d0				; ASL : BCS CODE_C068F9
	bcs	CODE_C068F9
	lsl.b	#1, d0				; ASL : BCS CODE_C068FF
	bcs	CODE_C068FF
	lsl.b	#1, d0				; ASL : BCS CODE_C06903
	bcs	CODE_C06903
	rts

CODE_C068E1:
	move.b	$32(a5,d1.w), d0
	addq.b	#1, d0
	andi.b	#$07, d0
	move.b	d0, $32(a5,d1.w)
	bra	CODE_C06909

CODE_C068EA:
	move.b	$32(a5,d1.w), d0
	subq.b	#1, d0
	andi.b	#$07, d0
	move.b	d0, $32(a5,d1.w)
	bra	CODE_C06909

CODE_C068F3:
	move.b	d1, d0
	addi.b	#$0C, d0
	bra	CODE_C06905

CODE_C068F9:
	move.b	d1, d0
	addq.b	#4, d0
	bra	CODE_C06905

CODE_C068FF:
	move.b	d1, d0
	subq.b	#1, d0
	bra	CODE_C06905

CODE_C06903:
	move.b	d1, d0
	addq.b	#1, d0
CODE_C06905:
	andi.b	#$0F, d0
	move.b	d0, $42(a5)
CODE_C06909:
	move.b	#$14, d0
	jsr	CODE_C031DA
	rts

CODE_C06910:
	move.b	#$16, d0
	jsr	CODE_C031DA
	move.b	#$00, d0
	move.b	d0, $DF(a5)
	jsr	CODE_C06BFA
	bsr	CODE_C069B6
	bsr	CODE_C069F8
	bsr	CODE_C06A9A
	beq	CODE_C06930
	bsr	CODE_C069B6
	move.b	$4C(a5), d0
	move.b	d0, (W+$0B79).w
CODE_C06930:
	jsr	CODE_C06C06
	bra	CODE_C0697F

CODE_C06935:
	jsr	CODE_C06BFA
	bsr	CODE_C06A9A
	beq	CODE_C06958
	bsr	CODE_C069B6
	move.b	#$25, d0
	jsr	CODE_C031DA
	move.b	#$08, d0
	move.b	d0, $01(a5)
	move.b	#$B4, d0
	move.b	d0, $48(a5)
	move.b	#$06, d0
	move.b	d0, $43(a5)
	move.b	$4C(a5), d0
	move.b	d0, (W+$0B79).w
	rts

CODE_C06958:
	move.b	#$15, d0
	jsr	CODE_C031DA
	jsr	CODE_C069CF
	move.b	#$80, d0
	move.b	d0, (W+$0B9B).w
	move.b	#$02, d0
	move.b	d0, (W+$0B81).w
	move.b	#$04, d0
	move.b	d0, $DF(a5)
	addq.b	#1, (W+$0B76).w			; INC $0B76
	jsr	CODE_C06C06
	move.b	(W+$0B9F).w, d0
	bpl	CODE_C0697F
	move.b	#$FF, d0
	move.b	d0, (W+$0B9E).w
CODE_C0697F:
	move.b	#$06, d0
	move.b	d0, $01(a5)
	moveq	#$02, d1
	moveq	#$01, d2
	jsr	CODE_C03969
	moveq	#$08, d2
	jsr	CODE_C031AB
	rts

; -- CODE_C06990: Password screen error delay timer -------------------------
CODE_C06990:
	subq.b	#1, $48(a5)			; DEC $48
	bne	CODE_C069A1
	bsr	CODE_C069A2
	clr.b	$42(a5)
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$02, d0
	move.b	d0, $43(a5)
CODE_C069A1:
	rts

; -- CODE_C069A2: Fill 16 password digits ($32..$41) with $01 ---------------
CODE_C069A2:
	moveq	#$0F, d1
	move.b	#$01, d0
CODE_C069A6:
	move.b	d0, $32(a5,d1.w)
	subq.b	#1, d1
	bpl	CODE_C069A6
	andi.w	#$00FF, d1			; keep X8 high byte clear ($00FF)
	rts

; -- CODE_C069B6: Clear all password-mapped RAM flags -----------------------
CODE_C069B6:
	; PHP : SEP #$20 : REP #$10
	moveq	#0, d2				; LDY #$0000
	lea	(DATA_80A275+2).l, a0
	lea	(W).w, a1
CODE_C069BE:
	LDWB	(a0,d2.w), 1(a0,d2.w), d1	; LDX DATA_80A275+$02,y (16-bit LE)
	moveq	#0, d3
	move.w	d1, d3
	clr.b	(a1,d3.l)			; STZ $0000,x
	addq.w	#4, d2				; INY x4
	cmpi.w	#$00C0, d2
	blo	CODE_C069BE
	andi.w	#$00FF, d1			; PLP (restores X8)
	andi.w	#$00FF, d2
	rts

; -- CODE_C069F8: Copy last password from $7FFFE0..$7FFFEF to $32..$41 ------
CODE_C069F8:
	moveq	#$0F, d1
	lea	(SRAM7F+$FFE0).l, a0
CODE_C069FA:
	move.b	(a0,d1.w), d0			; LDA $7FFFE0,x
	move.b	d0, $32(a5,d1.w)
	subq.b	#1, d1
	bpl	CODE_C069FA
	andi.w	#$00FF, d1
	rts

; -- CODE_C06A9A: Decode password & validate checksum -----------------------
; D = $1DC0, DB = $80, A8 X8.
CODE_C06A9A:
	clr.b	$4B(a5)
	clr.b	$4D(a5)
	moveq	#$0F, d1
	lea	(DATA_80A255).l, a0
CODE_C06AA0:
	move.b	$32(a5,d1.w), d0
	cmp.b	(a0,d1.w), d0			; CMP DATA_80A255,x
	bne	CODE_C06AC8
	subq.b	#1, d1
	bpl	CODE_C06AA0
	moveq	#$0F, d1
	lea	(DATA_80A265).l, a0
CODE_C06AAC:
	move.b	(a0,d1.w), d0			; LDA DATA_80A265,x
	move.b	d0, $32(a5,d1.w)
	subq.b	#1, d1
	bpl	CODE_C06AAC
	move.b	#$01, d0
	move.b	d0, $4D(a5)
	move.b	(W+$00A1).w, d0
	andi.b	#$30, d0
	cmpi.b	#$30, d0
	bne	CODE_C06AC8
	move.b	#$FF, d0
	move.b	d0, $4D(a5)
	addq.b	#1, (W+$0BB2).w			; INC $0BB2
CODE_C06AC8:
	moveq	#$0F, d1
	lea	(DATA_80A245).l, a0
CODE_C06ACA:
	move.b	$32(a5,d1.w), d0
	move.b	(a0,d1.w), d3
	eor.b	d3, d0				; EOR DATA_80A245,x
	move.b	d0, $32(a5,d1.w)
	subq.b	#1, d1
	bpl	CODE_C06ACA
	andi.w	#$00FF, d1
	bsr	CODE_C069B6
	; REP #$30
	moveq	#0, d2				; LDY #$0000
	lea	(DATA_80A275).l, a0
	lea	(DATA_80A23D).l, a1
	lea	(W).w, a2
CODE_C06ADC:
	LDWB	(a0,d2.w), 1(a0,d2.w), d0	; LDA DATA_80A275,y (16-bit LE)
	andi.w	#$00F0, d0
	lsr.w	#4, d0
	move.w	d0, d1				; TAX
	LDWB	$32(a5,d1.w), $33(a5,d1.w), d0	; LDA $32,x (16-bit LE)
	STW	d0, (W+$0002).w			; STA $0002
	LDWB	(a0,d2.w), 1(a0,d2.w), d0	; LDA DATA_80A275,y
	andi.w	#$0003, d0
	move.w	d0, d1				; TAX
	moveq	#0, d0
	move.b	(a1,d1.w), d0			; LDA DATA_80A23D,x : AND #$00FF
	LDW	(W+$0002).w, d3
	and.w	d3, d0				; AND $0002
	beq	CODE_C06B1D
	LDWB	2(a0,d2.w), 3(a0,d2.w), d1	; LDA DATA_80A275+$02,y : TAX
	moveq	#0, d0
	move.b	1(a0,d2.w), d0			; LDA DATA_80A275+$01,y : AND #$00FF
	cmpi.w	#$00FF, d0
	bne	CODE_C06B10
	move.w	#$0001, d0
CODE_C06B10:
	moveq	#0, d3
	move.w	d1, d3
	lea	(a2,d3.l), a3
	LDWB	(a3), 1(a3), d4			; ORA $0000,x (16-bit LE)
	or.w	d4, d0
	STWB	d0, (a3), 1(a3)			; STA $0000,x
	cmpi.w	#$00B8, d2			; CPY #$00B8 : BCS
	bhs	CODE_C06B1D
	LDWB	$4B(a5), $4C(a5), d4		; INC $4B (16-bit LE, odd)
	addq.w	#1, d4
	STWB	d4, $4B(a5), $4C(a5)
CODE_C06B1D:
	addq.w	#4, d2				; INY x4
	cmpi.w	#$00C0, d2			; CPY #$00C0 : BCC
	blo	CODE_C06ADC
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	$4B(a5), d0
	andi.b	#$03, d0
	cmp.b	$49(a5), d0
	bne	CODE_C06B2E_ne
	jmp	CODE_C06B33
CODE_C06B2E_ne:
	jmp	CODE_C06BD3
