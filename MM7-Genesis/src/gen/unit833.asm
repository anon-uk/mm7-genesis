; ---------------------------------------------------------------------------
; unit833: Bank $D8 cutscene/menu object states CODE_D8D543..CODE_D8D8F6
;          (targets of DATA_D8D52B / DATA_D8D621 and their helpers)
; D = object (a5), DB = $80, A8 X8 unless REP.
; ---------------------------------------------------------------------------

CODE_D8D543:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$35, d0
	jsr	CODE_C2CE03
	rts

CODE_D8D54E:
	move.b	(W+$00F2).w, d0
	cmpi.b	#$01, d0
	bne	CODE_D8D55E
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$40, d0
	or.b	d0, (W+$0BE8).w			; TSB.w $0BE8
CODE_D8D55E:
	rts

CODE_D8D55F:
	move.b	(W+$0BE8).w, d0
	btst	#5, d0				; BIT #$20 : BEQ
	beq	CODE_D8D573
	move.b	#$06, d0
	move.b	d0, $03(a5)
	moveq	#$08, d1
	jsr	CODE_D8D9EC
	move.b	#$30, d0
	move.b	d0, $32(a5)
CODE_D8D573:
	rts

CODE_D8D574:
	subq.b	#1, $32(a5)
	bne	CODE_D8D582
	move.b	#$08, d0
	move.b	d0, $03(a5)
	move.b	#$36, d0
	jsr	CODE_C2CE03
CODE_D8D582:
	rts

CODE_D8D583:
	move.b	(W+$00F2).w, d0
	cmpi.b	#$01, d0
	bne	CODE_D8D58E
	move.b	#$0A, d0
	move.b	d0, $03(a5)
CODE_D8D58E:
	rts

CODE_D8D58F:
	move.b	#$0C, d0
	move.b	d0, $03(a5)
	rts

CODE_D8D594:
	move.b	#$0E, d0
	move.b	d0, $03(a5)
	rts

CODE_D8D599:
	move.b	#$10, d0
	move.b	d0, $03(a5)
	moveq	#$12, d1
	jsr	CODE_D8D9EC
	clr.b	$37(a5)
	move.b	#$10, d0
	or.b	d0, (W+$0BE8).w			; TSB.w $0BE8
	rts

CODE_D8D5AA:
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	andi.b	#$7F, d0
	beq	CODE_D8D5BA
	move.b	#$24, d0
	jsr	CODE_C03205
CODE_D8D5BA:
	move.b	$17(a5), d0
	bpl	CODE_D8D5D7
	addq.b	#1, $37(a5)
	move.b	$37(a5), d0
	cmpi.b	#$04, d0
	bne	CODE_D8D5D7
	move.b	#$12, d0
	move.b	d0, $03(a5)
	move.b	#$F6, d0
	moveq	#$01, d2			; LDY #$01
	jsr	CODE_C031B7
	moveq	#$14, d1
	jmp	CODE_D8D9EC

CODE_D8D5D7:
	rts

CODE_D8D5D8:
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	bpl	CODE_D8D5EC
	move.b	#$14, d0
	move.b	d0, $03(a5)
	clr.b	$32(a5)
	move.b	#$26, d0
	jsr	CODE_C030B7
CODE_D8D5EC:
	rts

CODE_D8D5ED:
	subq.b	#1, $32(a5)
	bne	CODE_D8D5FB
	move.b	#$16, d0
	move.b	d0, $03(a5)
	move.b	#$37, d0
	jsr	CODE_C2CE03
CODE_D8D5FB:
	rts

CODE_D8D5FC:
	move.b	(W+$00F2).w, d0
	cmpi.b	#$01, d0
	bne	CODE_D8D61B
	move.b	#$08, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	clr.b	$33(a5)
	move.b	#$01, d0
	or.b	d0, (W+$0B77).w			; TSB.w $0B77
	move.b	#$2C, d0
	jsr	CODE_C030B7
	moveq	#$00, d1
	jmp	CODE_D8D9EC

CODE_D8D61B:
	rts

CODE_D8D637:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$24, d0
	jsr	CODE_C2CE07
	move.b	#$20, d0
	move.b	d0, $32(a5)
	rts

CODE_D8D646:
	subq.b	#1, $32(a5)
	bne	CODE_D8D672
	move.b	#$04, d0
	move.b	d0, $03(a5)
	clr.b	$33(a5)
	jsr	CODE_D8D9FC
	clr.w	(W+$0BEA).w			; REP #$20 : STZ.w $0BEA
	move.w	#$0140, d0
	STW	d0, (W+$0BEC).w
	clr.b	$34(a5)				; SEP #$20
	clr.b	$35(a5)
	move.b	#$09, d0
	move.b	d0, $EC(a5)
	move.b	(W+$0070).w, d0
	move.b	d0, $36(a5)
	moveq	#$0A, d1
	jmp	CODE_D8D9EC

CODE_D8D672:
	rts

CODE_D8D673:
	moveq	#0, d1
	move.b	$33(a5), d1			; LDX $33
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8D69B_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D8D69B,x)
	move.b	(W+$0070).w, d0
	bne	CODE_D8D688
	move.b	$36(a5), d0
	beq	CODE_D8D691
	moveq	#$00, d1
	jsr	CODE_D8D9EC
	bra	CODE_D8D691

CODE_D8D688:
	move.b	$36(a5), d0
	bne	CODE_D8D691
	moveq	#$0A, d1
	jsr	CODE_D8D9EC
CODE_D8D691:
	move.b	(W+$0070).w, d0
	move.b	d0, $36(a5)
	jsr	CODE_C03C17
	rts

DATA_D8D69B_68k:
	dc.l	CODE_D8D6A1
	dc.l	CODE_D8D6EB
	dc.l	CODE_D8D719

CODE_D8D6A1:
	move.b	$34(a5), d0
	cmp.b	$35(a5), d0			; CMP $35 : BEQ
	beq	CODE_D8D6AC
	move.b	d0, $35(a5)
	jsr	CODE_D8D9CE
CODE_D8D6AC:
	move.b	(W+$0C45).w, d0
	btst	#7, d0				; BIT #$80 : BEQ
	beq	CODE_D8D6BA
	move.b	#$14, d0
	move.b	d0, $03(a5)
	clr.b	$33(a5)
	rts

CODE_D8D6BA:
	move.b	(W+$0C45).w, d0
	move.b	d0, d3
	andi.b	#$50, d3			; BIT #$50 : BEQ
	beq	CODE_D8D6CB
	clr.b	(W+$0BEE).w
	move.b	#$06, d0
	move.b	d0, $03(a5)
	clr.b	$33(a5)
	rts

CODE_D8D6CB:
	move.b	(W+$0C45).w, d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq	CODE_D8D6DC
	move.b	#$11, d0
	jsr	CODE_C03205
	move.b	#$02, d0
	bra	CODE_D8D6E8

CODE_D8D6DC:
	btst	#0, d0				; BIT #$01 (A still = $0C45) : BEQ
	beq	CODE_D8D6EA
	move.b	#$11, d0
	jsr	CODE_C03205
	move.b	#$04, d0
CODE_D8D6E8:
	move.b	d0, $33(a5)
CODE_D8D6EA:
	rts

CODE_D8D6EB:
	LDW	(W+$0BEA).w, d0			; REP #$20
	subi.w	#$0004, d0			; SEC : SBC #$0004
	bpl	CODE_D8D6FD
	LDW	(W+$0BEC).w, d0
	subi.w	#$0004, d0			; SEC : SBC #$0004
CODE_D8D6FD:
	STW	d0, (W+$0BEA).w
	andi.w	#$001F, d0
	bne	CODE_D8D716
	clr.b	$33(a5)				; SEP #$20
	move.b	$34(a5), d0
	addq.b	#1, d0				; INC
	cmp.b	$EC(a5), d0
	beq	CODE_D8D714
	blo	CODE_D8D714			; BCC
	move.b	#$00, d0
CODE_D8D714:
	move.b	d0, $34(a5)
CODE_D8D716:
	rts

CODE_D8D719:
	LDW	(W+$0BEA).w, d0			; REP #$20
	addq.w	#4, d0				; CLC : ADC #$0004
	LDW	(W+$0BEC).w, d3
	cmp.w	d3, d0				; CMP.w $0BEC : BCC
	blo	CODE_D8D72A
	move.w	#$0000, d0
CODE_D8D72A:
	STW	d0, (W+$0BEA).w
	andi.w	#$001F, d0
	bne	CODE_D8D73F
	clr.b	$33(a5)				; SEP #$20
	move.b	$34(a5), d0
	subq.b	#1, d0				; DEC
	bpl	CODE_D8D73D
	move.b	$EC(a5), d0
CODE_D8D73D:
	move.b	d0, $34(a5)
CODE_D8D73F:
	rts

CODE_D8D742:
	move.b	#$08, d0
	move.b	d0, $03(a5)
	clr.b	$33(a5)
	rts

CODE_D8D749:
	moveq	#0, d1
	move.b	$33(a5), d1			; LDX $33
	beq	CODE_D8D750
	bra	CODE_D8D7DA

CODE_D8D750:
	jsr	CODE_D8D9DC			; returns Y (d2)
	cmpi.b	#$04, d2
	beq	CODE_D8D787
	cmpi.b	#$09, d2
	beq	CODE_D8D787
	cmpi.b	#$0E, d2
	beq	CODE_D8D790
CODE_D8D75F:
	jsr	CODE_D8D9DC
	move.b	d2, d0				; TYA
	add.b	d0, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8D965_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D8D965,x)
	bcs	CODE_D8D771			; carry-return convention
	move.b	#$0A, d0
	move.b	d0, $03(a5)
	clr.b	$33(a5)
	rts

CODE_D8D771:
	move.b	#$2F, d0
CODE_D8D773:
	move.b	d0, (W+$00F1).w
	jsr	CODE_C01625
	addq.b	#1, $33(a5)
	move.b	#$16, d0
	jsr	CODE_C03205
	moveq	#$0C, d1
	jmp	CODE_D8D9EC

CODE_D8D787:
	moveq	#0, d1
	move.b	(W+$0BA3).w, d1			; LDX.w $0BA3 : BMI
	bmi	CODE_D8D75F
	move.b	#$38, d0
	bra	CODE_D8D773

CODE_D8D790:
	moveq	#0, d1
	move.b	(W+$0B9E).w, d1			; LDX.w $0B9E : BMI
	bmi	CODE_D8D75F
	move.b	#$39, d0
	bra	CODE_D8D773

CODE_D8D799:
	moveq	#0, d1
	move.b	$33(a5), d1			; LDX $33
	bne	CODE_D8D7DA
	jsr	CODE_D8D9DC
	move.b	d2, d0				; TYA
	add.b	d0, d0				; ASL
	moveq	#0, d2
	move.b	d0, d2				; TAY
	LDW	(W+$0BA6).w, d0			; REP #$20
	lea	(DATA_80C0E9).l, a0
	move.b	1(a0,d2.w), d3			; SEC : SBC.w DATA_80C0E9,y
	lsl.w	#8, d3
	move.b	(a0,d2.w), d3
	sub.w	d3, d0
	bmi	CODE_D8D7B1
	STW	d0, (W+$0BA6).w
	bra	CODE_D8D7CB			; (N = 0 here, so the BPL after SEP #$20 is taken)

CODE_D8D7B1:
	addq.b	#1, $33(a5)			; (N = 1: BPL not taken)
	move.b	#$16, d0
	jsr	CODE_C03205
	move.b	#$2E, d0
	move.b	d0, (W+$00F1).w
	jsr	CODE_C01625
	moveq	#$0C, d1
	jmp	CODE_D8D9EC

CODE_D8D7CB:
	move.b	#$0C, d0
	move.b	d0, $03(a5)
	clr.b	$33(a5)
	jsr	CODE_D8D9DC
	move.b	d2, d0				; TYA
	add.b	d0, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8D915_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_D8D915,x)

CODE_D8D7DA:
	jsr	CODE_C03C17
	move.b	(W+$0070).w, d0
	bne	CODE_D8D7EE
	move.b	#$04, d0
	move.b	d0, $03(a5)
	clr.b	$33(a5)
	moveq	#$00, d1
	jmp	CODE_D8D9EC

CODE_D8D7EE:
	rts

CODE_D8D7EF:
	moveq	#0, d1
	move.b	$33(a5), d1			; LDX $33
	bne	CODE_D8D803
	addq.b	#1, $33(a5)
	move.b	#$31, d0
	move.b	d0, (W+$00F1).w
	jsr	CODE_C01625
	moveq	#$0C, d1
	jmp	CODE_D8D9EC

CODE_D8D803:
	move.b	(W+$0070).w, d0
	bne	CODE_D8D826
	move.b	#$0E, d0
	move.b	d0, $03(a5)
	clr.b	$33(a5)
	move.b	#$33, d0
	move.b	d0, (W+$00F1).w
	jsr	CODE_C01625
	move.b	#$80, d0
	or.b	d0, (W+$0BE8).w			; TSB.w $0BE8
	move.b	#$FF, d0
	move.b	d0, (W+$00F2).w
	moveq	#$00, d1
	jmp	CODE_D8D9EC

CODE_D8D826:
	rts

CODE_D8D827:
	moveq	#0, d1
	move.b	$33(a5), d1			; LDX $33
	bne	CODE_D8D832
	addq.b	#1, $33(a5)
	moveq	#$0E, d1
	jsr	CODE_D8D9EC
CODE_D8D832:
	move.b	$17(a5), d0
	bpl	CODE_D8D87B
	jsr	CODE_D8D9DC			; Y in d2
	lea	(DATA_80C107).l, a0
	move.b	(a0,d2.w), d0
	move.b	d0, (W+$0000).w
	move.b	(W+$0B77).w, d0
	btst	#0, d0				; BIT #$01 : BNE
	bne	CODE_D8D853
	jsr	CODE_C1023D
	cmpi.b	#$80, d0
	bhs	CODE_D8D853
	move.b	#$02, d0
	or.b	d0, (W+$0BEE).w			; TSB.w $0BEE
CODE_D8D853:
	move.b	#$10, d0
	move.b	d0, $03(a5)
	clr.b	$33(a5)
	move.b	d2, d0				; TYA
	or.b	d0, (W+$0BE8).w			; TSB.w $0BE8
	jsr	CODE_C1083B			; REP #$31 inside: slot in d1 (X16)
	bne	CODE_D8D879
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x
	move.b	#$32, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	(W+$0000).w, d0
	move.b	d0, $0B(a0,d1.w)
	move.b	#$10, d0
	move.b	d0, 1(a0,d1.w)
	clr.b	2(a0,d1.w)
CODE_D8D879:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
CODE_D8D87B:
	jsr	CODE_C03C17
	rts

CODE_D8D880:
	moveq	#0, d1
	move.b	$33(a5), d1			; LDX $33
	bne	CODE_D8D89E
	move.b	#$08, d0
	btst	#3, (W+$0BEE).w			; BIT.w $0BEE (A = $08) : BEQ
	beq	CODE_D8D899
	move.b	(W+$0BEE).w, d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq	CODE_D8D897
	moveq	#$16, d1
	jsr	CODE_D8D9EC
CODE_D8D897:
	addq.b	#1, $33(a5)
CODE_D8D899:
	jsr	CODE_C03C17
	rts

CODE_D8D89E:
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	bpl	CODE_D8D8B0
	move.b	#$12, d0
	move.b	d0, $03(a5)
	clr.b	$33(a5)
	move.b	#$10, d0
	move.b	d0, $32(a5)
CODE_D8D8B0:
	rts

CODE_D8D8B1:
	moveq	#0, d1
	move.b	$33(a5), d1			; LDX $33
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8D8B6_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_D8D8B6,x)

DATA_D8D8B6_68k:
	dc.l	CODE_D8D8BC
	dc.l	CODE_D8D8CE
	dc.l	CODE_D8D8E6

CODE_D8D8BC:
	subq.b	#1, $32(a5)
	bne	CODE_D8D8CD
	move.b	#$02, d0
	move.b	d0, $33(a5)
	move.b	#$20, d0
	move.b	d0, $32(a5)
	moveq	#$00, d1
	jmp	CODE_D8D9EC

CODE_D8D8CD:
	rts

CODE_D8D8CE:
	subq.b	#1, $32(a5)
	bne	CODE_D8D8E5
	move.b	#$04, d0
	move.b	d0, $33(a5)
	move.b	#$32, d0
	jsr	CODE_C2CE07
	move.b	#$20, d0
	move.b	d0, $32(a5)
	moveq	#$0C, d1
	jmp	CODE_D8D9EC

CODE_D8D8E5:
	rts

CODE_D8D8E6:
	subq.b	#1, $32(a5)
	bne	CODE_D8D8F5
	move.b	#$04, d0
	move.b	d0, $03(a5)
	clr.b	$33(a5)
	move.b	#$80, d0
	andi.b	#$7F, (W+$0BE8).w		; TRB.w $0BE8
CODE_D8D8F5:
	rts

CODE_D8D8F6:
	moveq	#0, d1
	move.b	$33(a5), d1			; LDX $33
	bne	CODE_D8D90A
	addq.b	#1, $33(a5)
	move.b	#$34, d0
	move.b	d0, (W+$00F1).w
	jsr	CODE_C01625
	moveq	#$0C, d1
	jmp	CODE_D8D9EC

CODE_D8D90A:
	move.b	(W+$0070).w, d0
	bne	CODE_D8D914
	move.b	#$04, d0
	or.b	d0, (W+$0BEE).w			; TSB.w $0BEE
CODE_D8D914:
	rts

DATA_D8D915_68k:
	dc.l	CODE_D8D933
	dc.l	CODE_D8D937
	dc.l	CODE_D8D93B
	dc.l	CODE_D8D93F
	dc.l	CODE_D8D945
	dc.l	CODE_D8D933
	dc.l	CODE_D8D937
	dc.l	CODE_D8D93B
	dc.l	CODE_D8D93F
	dc.l	CODE_D8D945
	dc.l	CODE_D8D94F
	dc.l	CODE_D8D959
	dc.l	CODE_D8D95F
	dc.l	CODE_D8D949
	dc.l	CODE_D8D953

DATA_D8D965_68k:
	dc.l	CODE_D8D983
	dc.l	CODE_D8D989
	dc.l	CODE_D8D98F
	dc.l	CODE_D8D995
	dc.l	CODE_D8D9A0
	dc.l	CODE_D8D983
	dc.l	CODE_D8D989
	dc.l	CODE_D8D98F
	dc.l	CODE_D8D995
	dc.l	CODE_D8D9A0
	dc.l	CODE_D8D9B1
	dc.l	CODE_D8D9C0
	dc.l	CODE_D8D9C7
	dc.l	CODE_D8D9A8
	dc.l	CODE_D8D9B7
