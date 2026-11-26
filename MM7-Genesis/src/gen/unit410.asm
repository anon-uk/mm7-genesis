; ---------------------------------------------------------------------------
; unit410: bank $C0 -- object routines CODE_C07095 .. CODE_C07614
; (continuation of unit409: more state handlers, spawn helpers, HDMA table
; builder CODE_C074EA, Mode-7-multiply proximity test CODE_C07456).
; D = current object (a5), DB=$80, A8 X8 unless noted.
; ".b" on direct-page operands is address mode only; INC/DEC/STZ width follows
; the accumulator width.
; ---------------------------------------------------------------------------

CODE_C07095:
	jsr	CODE_C07281
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C070B2_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C30450
	jsr	CODE_C3054F
	jsr	CODE_C03C9E
	move.b	$39(a5), d0
	bpl	CODE_C070B1
	move.b	#$14, d0
	move.b	d0, $01(a5)
CODE_C070B1:
	rts

DATA_C070B2_68k:
	dc.l	CODE_C070B6
	dc.l	CODE_C070D9

CODE_C070B6:
	move.b	$03(a5), d0
	bne	CODE_C070CA
	move.b	#$03, d0
	jsr	CODE_C07276
	btst	#6, $38(a5)			; BIT $38 : BVC
	beq	CODE_C070D8
	addq.b	#1, $03(a5)
	move.b	#$04, d0
	jsr	CODE_C07276
CODE_C070CA:
	tst.b	$17(a5)				; BIT $17 : BPL
	bpl	CODE_C070D4
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C070D4:
	jsr	CODE_C03C17
CODE_C070D8:
	rts

CODE_C070D9:
	move.b	$03(a5), d0
	bne	CODE_C07109
	jsr	CODE_C074C6			; REP #$10 : returns X (16-bit) and Z
	bne	CODE_C07100
	lea	(W).w, a0
	move.b	#$08, d0
	move.b	d0, $0B(a0,d1.w)		; STA.w $000B,x
	move.w	a5, d0				; REP #$21 : TDC
	subi.w	#$8000, d0
	move.b	d0, $3E(a0,d1.w)		; STA.w $003E,x
	ror.w	#8, d0
	move.b	d0, $3F(a0,d1.w)
	ror.w	#8, d0
	LDWB	$05(a5), $06(a5), d0
	addi.w	#$0030, d0			; ADC #$0030 (C=0)
	move.b	d0, $05(a0,d1.w)		; STA.w $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0
	addi.w	#$FFD8, d0			; CLC : ADC #$FFD8
	move.b	d0, $08(a0,d1.w)		; STA.w $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
CODE_C07100:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$05, d0
	jsr	CODE_C07276
	addq.b	#1, $03(a5)
CODE_C07109:
	jsr	CODE_C03C17
	tst.b	$17(a5)				; BIT $17 : BPL
	bpl	CODE_C07125
	LDW	$3E(a5), d1			; REP #$10 : LDX $3E
	lea	(W).w, a0
	move.b	$38(a0,d1.w), d0
	andi.b	#$BF, d0
	move.b	d0, $38(a0,d1.w)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	#$00, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C07125:
	rts

CODE_C07126:
	jsr	CODE_C07281
	move.b	$39(a5), d0
	bpl	CODE_C07132
	jsr	CODE_C108EF
	rts
CODE_C07132:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

CODE_C0713B:
	move.b	$02(a5), d0
	bne	CODE_C07168
	jsr	CODE_C1083B
	bne	CODE_C07178
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x
	move.b	#$33, d0
	move.b	d0, $0A(a0,d1.w)		; STA.w $000A,x
	move.w	a5, d0				; REP #$20 : TDC
	subi.w	#$8000, d0
	move.b	d0, $0C(a0,d1.w)		; STA.w $000C,x
	ror.w	#8, d0
	move.b	d0, $0D(a0,d1.w)
	ror.w	#8, d0
	clr.w	$18(a5)				; STZ.b $18 (A16)
	move.w	#$FFF0, d0
	STW	d0, $1A(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$40, d0
	move.b	d0, $32(a5)
	clr.b	(W+$00BC).w
	clr.b	(W+$00BD).w
	addq.b	#1, $02(a5)
CODE_C07168:
	move.b	$32(a5), d0
	beq	CODE_C07170
	subq.b	#1, $32(a5)
	bra	CODE_C07174
CODE_C07170:
	jsr	CODE_C10270
CODE_C07174:
	jsr	CODE_C03C9E
CODE_C07178:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_C0717B:
	jsr	CODE_C03C17
	jsr	CODE_C102A9
	jsr	CODE_C30450
	bne	CODE_C07198
	move.w	#$0C00, d1			; REP #$10 : LDX #$0C00
	jsr	CODE_C30371
	move	sr, d7				; keep carry across SEP #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move	d7, ccr
	bcc	CODE_C0719F			; carry-return convention
	bra	CODE_C07198
CODE_C07198:
	move.b	#$0E, d0
	jsr	CODE_C0732C
	bra	CODE_C071B2
CODE_C0719F:
	move.b	#$0C, d0
	move.b	d0, $28(a5)
	move.b	#$06, d0
	jsr	CODE_C106AD
	moveq	#0, d1
	move.b	d0, d1				; TAX
	bne	CODE_C07198
	jsr	CODE_C03C9E
	bcc	CODE_C071B6			; carry-return convention
CODE_C071B2:
	jsr	CODE_C108EF
CODE_C071B6:
	rts

CODE_C071B7:
	jsr	CODE_C03C17
	jsr	CODE_C1028F
	jsr	CODE_C10A4A
	jsr	CODE_C30450
	bne	CODE_C071DE
	move.b	$19(a5), d0
	cmpi.b	#$04, d0
	bne	CODE_C071D1
	clr.b	$1D(a5)
CODE_C071D1:
	move.w	#$0C00, d1			; REP #$10 : LDX #$0C00
	jsr	CODE_C30371
	move	sr, d7				; keep carry across SEP #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move	d7, ccr
	bcc	CODE_C071F0			; carry-return convention
CODE_C071DE:
	move.w	#$0010, d0			; REP #$21 : LDA #$0010 ; ADC $05 (C=0)
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0
	STWB	d0, $05(a5), $06(a5)
	move.b	#$0E, d0			; SEP #$20
	jsr	CODE_C0732C
	bra	CODE_C071F6
CODE_C071F0:
	jsr	CODE_C03C9E
	bcc	CODE_C071FA			; carry-return convention
CODE_C071F6:
	jsr	CODE_C108EF
CODE_C071FA:
	rts

CODE_C071FB:
	jsr	CODE_C03C17
	tst.b	$17(a5)				; BIT $17 : BPL
	bpl	CODE_C07208
	jsr	CODE_C108EF
	rts
CODE_C07208:
	jsr	CODE_C03C9E
	rts

CODE_C0720D:
	jsr	CODE_C07281
	LDW	$3E(a5), d1			; REP #$10 : LDX $3E
	lea	(W).w, a0
	move.b	(a0,d1.w), d0			; LDA.w $0000,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	tst.b	d0
	bne	CODE_C07220
	jsr	CODE_C108EF
	rts
CODE_C07220:
	jsr	CODE_C03C9E
	rts

CODE_C07225:
	move.b	$02(a5), d0
	bne	CODE_C0722D
	clr.b	$32(a5)
	addq.b	#1, $02(a5)
CODE_C0722D:
	move.b	$32(a5), d0
	addq.b	#2, d0				; CLC : ADC #$02
	move.b	d0, $32(a5)
	cmpi.b	#$20, d0
	blo	CODE_C0723D			; BCC
	jsr	CODE_C108EF
	rts
CODE_C0723D:
	move.b	(W+$00D2).w, d0
	andi.b	#$01, d0
	beq	CODE_C07246
	move.b	#$10, d0
CODE_C07246:
	move.b	$32(a5), d3
	eor.b	d3, d0				; EOR $32
	andi.b	#$1F, d0
	add.b	d0, d0				; ASL
	add.b	d0, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX
	LDW	$2C(a5), d0			; REP #$20
	STWB	d0, $05(a5), $06(a5)
	LDW	$3E(a5), d0
	STW	d0, $08(a5)
	lea	(DATA_80E913).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0			; LDA.w DATA_80E913,x
	add.w	d0, d0				; ASL
	STW	d0, $18(a5)
	move.b	3(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	2(a0,d1.w), d0			; LDA.w DATA_80E913+2,x
	add.w	d0, d0				; ASL
	STW	d0, $1A(a5)
	jsr	CODE_C102CD
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	jsr	CODE_C3054F
	rts

CODE_C07276:
	cmp.b	$34(a5), d0
	beq	CODE_C07280
	move.b	d0, $34(a5)
	jsr	CODE_C03C3C
CODE_C07280:
	rts

; -- CODE_C07281: copy host object's pos/flags ($3E = host RAM address) ------
CODE_C07281:
	LDW	$3E(a5), d1			; REP #$30 : LDX $3E
	lea	(W).w, a0
	LDWB	5(a0,d1.w), 6(a0,d1.w), d0	; LDA.w $0005,x
	STWB	d0, $05(a5), $06(a5)
	LDWB	8(a0,d1.w), 9(a0,d1.w), d0	; LDA.w $0008,x
	STWB	d0, $08(a5), $09(a5)
	move.b	$39(a0,d1.w), d0		; SEP #$20
	move.b	d0, $39(a5)
	move.b	$38(a0,d1.w), d0
	move.b	d0, $38(a5)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

CODE_C0729E:
	tst.b	$3E(a5)				; BIT $3E : BPL
	bpl	CODE_C072B4
	LDW	$1A(a5), d0			; REP #$20
	cmpi.w	#$0180, d0
	bne	CODE_C072AF
	clr.b	$3E(a5)
CODE_C072AF:
	jsr	CODE_C102BD
	rts
CODE_C072B4:
	LDW	$1A(a5), d0			; REP #$20
	cmpi.w	#$FE80, d0
	bne	CODE_C072C3
	move.b	#$80, d0
	move.b	d0, $3E(a5)
CODE_C072C3:
	jsr	CODE_C102A9
	rts

; -- CODE_C072C8: contact damage / hit reaction (flags from CODE_C30450) -----
CODE_C072C8:
	move.b	(W+$0C2E).w, d0
	beq	CODE_C07317
	jsr	CODE_C30450
	beq	CODE_C07317
	move	sr, d7				; PHP
	move.b	$3A(a5), d0
	bne	CODE_C072FE
	move	d7, ccr				; PLP
	bpl	CODE_C07304
	move.b	(W+$0C2E).w, d0
	beq	CODE_C07317
	addq.b	#1, (W+$0BCA).w
	move.b	#$80, d0
	move.b	d0, $39(a5)
	jsr	CODE_C30C59
	move.b	$02(a5), d0
	cmpi.b	#$02, d0
	bne	CODE_C072F7
	move.b	#$5E, d0
	jsr	CODE_C031DA
CODE_C072F7:
	move.b	#$0C, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	rts
CODE_C072FE:
	move.b	$3B(a5), d0			; PLP (discard)
	move.b	d0, $2E(a5)
	rts
CODE_C07304:
	bcs	CODE_C07317
	move.b	#$20, d0
	move.b	d0, $3A(a5)
	move.b	$2E(a5), d0
	move.b	d0, $3B(a5)
	move.b	#$0E, d0
	andi.b	#$F1, $14(a5)			; TRB.b $14 (A=$0E)
	move.b	#$09, d0
	jsr	CODE_C07276
CODE_C07317:
	rts

; -- CODE_C07318 / C0732C / C07338: spawn child object -----------------------
; C07318: offset (8,$2C), type $0A.  C0732C: A = type, offset (0,0).
CODE_C07318:
	move.w	#$0008, d0			; REP #$20
	STW	d0, (W+$0004).w
	move.w	#$002C, d0
	STW	d0, (W+$0006).w
	move.b	#$0A, d0			; SEP #$20
	bra	CODE_C07338
CODE_C0732C:
	clr.b	(W+$0004).w
	clr.b	(W+$0005).w
	clr.b	(W+$0006).w
	clr.b	(W+$0007).w
CODE_C07338:
	move.b	d0, (W+$0000).w
	jsr	CODE_C10889			; REP #$10 first
	bne	CODE_C0736C
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x
	move.b	#$57, d0
	move.b	d0, $0A(a0,d1.w)		; STA.w $000A,x
	move.b	(W+$0000).w, d0
	move.b	d0, $0B(a0,d1.w)		; STA.w $000B,x
	move.w	a5, d0				; REP #$20 : TDC
	subi.w	#$8000, d0
	move.b	d0, $3E(a0,d1.w)		; STA.w $003E,x
	ror.w	#8, d0
	move.b	d0, $3F(a0,d1.w)
	ror.w	#8, d0
	LDWB	$05(a5), $06(a5), d0
	LDW	(W+$0004).w, d3
	add.w	d3, d0				; CLC : ADC.w $0004
	move.b	d0, $05(a0,d1.w)		; STA.w $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0
	LDW	(W+$0006).w, d3
	add.w	d3, d0				; CLC : ADC.w $0006
	move.b	d0, $08(a0,d1.w)		; STA.w $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	move.w	#$0000, d0			; LDA #$0000
CODE_C0736C:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C0736F: scroll the object by +1 and run the 'screen wrap' logic -----
CODE_C0736F:
	LDWB	$05(a5), $06(a5), d3		; REP #$20 : INC.b $05 (16-bit)
	addq.w	#1, d3
	STWB	d3, $05(a5), $06(a5)
	; (LDA.w $1DC5 : AND #$000F : BNE $C0737B -- no effect, both paths join)
	addq.b	#1, (W+$1DFC).w
	addq.b	#1, (W+$1DFA).w
	bne	CODE_C07393
	move.b	(W+$1DFB).w, d0
	cmpi.b	#$11, d0
	beq	CODE_C07394
	addq.b	#1, d0				; INC
	move.b	d0, (W+$1DFB).w
	move.b	d0, (W+$1DFD).w
CODE_C07393:
	rts
CODE_C07394:
	subq.b	#1, d0				; DEC
	subq.b	#1, d0				; DEC
	move.b	d0, (W+$1DFD).w
	move.b	d0, (W+$1DFB).w
	move.b	d0, (W+$1DC6).w
	clr.b	(W+$1DC5).w
	subq.b	#3, (W+$0C86).w			; 3 x DEC.w $0C86
	subq.b	#3, (W+$0C06).w			; 3 x DEC.w $0C06
	move.w	#$1980, d1			; REP #$30 : LDX #$1980
	lea	(W).w, a0
CODE_C073B9:
	move.w	d1, d0				; TXA
	addi.w	#$0040, d0
	move.w	d0, d1				; TAX
	cmpi.w	#$1DC0, d0
	bhs	CODE_C073D3			; BCS
	subq.b	#3, $06(a0,d1.w)		; 3 x DEC.w $0006,x
	bra	CODE_C073B9
CODE_C073D3:
	move.w	#$0C80, d1			; LDX #$0C80
CODE_C073D8:
	move.w	d1, d0
	addi.w	#$0040, d0
	move.w	d0, d1
	cmpi.w	#$0EC0, d0
	bhs	CODE_C073F2			; BCS
	subq.b	#3, $06(a0,d1.w)
	bra	CODE_C073D8
CODE_C073F2:
	move.w	#$10A0, d1			; LDX #$10A0
CODE_C073F7:
	move.w	d1, d0
	addi.w	#$0020, d0
	move.w	d0, d1
	cmpi.w	#$15C0, d0
	bhs	CODE_C07411			; BCS
	subq.b	#3, $06(a0,d1.w)
	bra	CODE_C073F7
CODE_C07411:
	rts

CODE_C07412:
	LDWB	$05(a5), $06(a5), d0		; REP #$20
	andi.w	#$FFF0, d0
	STWB	d0, $05(a5), $06(a5)
	move.w	#$03C0, d0
	STW	d0, $08(a5)
	move.b	#$10, d0			; SEP #$20
	move.b	d0, $0B(a5)
	jsr	CODE_C0732C
	move.b	#$10, d0
	move.b	d0, (W+$0004).w
	clr.b	(W+$0005).w
	clr.b	(W+$0006).w
	clr.b	(W+$0007).w
	move.b	#$50, d0
	move.b	d0, $0B(a5)
	jsr	CODE_C07338
	move.b	#$F0, d0
	move.b	d0, (W+$0004).w
	move.b	#$FF, d0
	move.b	d0, (W+$0005).w
	clr.b	(W+$0006).w
	clr.b	(W+$0007).w
	move.b	#$90, d0
	move.b	d0, $0B(a5)
	jsr	CODE_C07338
	rts

; -- CODE_C07456: proximity test using the Mode-7 hardware multiplier --------
CODE_C07456:
	LDWB	$05(a5), $06(a5), d0		; REP #$20
	addi.w	#$0009, d0			; CLC : ADC #$0009
	STW	d0, (W+$0000).w
	LDWB	(W+$0C05).w, (W+$0C06).w, d0
	LDW	(W+$0000).w, d3
	sub.w	d3, d0				; SEC : SBC.w $0000
	blo	CODE_C074C5			; BCC (borrow)
	STW	d0, (W+$0000).w
	LDW	$08(a5), d0
	subi.w	#$002D, d0			; SEC : SBC #$002D
	STW	d0, (W+$0002).w
	LDW	(W+$0C08).w, d0
	LDW	(W+$0002).w, d3
	sub.w	d3, d0				; SEC : SBC.w $0002
	blo	CODE_C074C5			; BCC (borrow)
	STW	d0, (W+$0002).w
	move.b	$36(a5), d0			; SEP #$20
	add.b	d0, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(DATA_80BFDC).l, a0
	move.b	(a0,d1.w), d0
	jsr	Hw211B				; STA $211B (low)
	move.b	1(a0,d1.w), d0
	jsr	Hw211B				; STA $211B (high)
	move.b	#$00, d0
	jsr	Hw211C				; STZ $211C
	move.b	(W+$0002).w, d0
	jsr	Hw211C				; STA $211C -> product in HW_2134
	move.b	(HW_2134+2).l, d0		; LDA $2135
	move.b	d0, (W+$0004).w
	move.b	(HW_2134+1).l, d0		; LDA $2136
	move.b	d0, (W+$0005).w
	LDW	(W+$0004).w, d0			; REP #$20
	LDW	(W+$0000).w, d3
	sub.w	d3, d0				; SEC : SBC.w $0000
	bpl	CODE_C074B8
	neg.w	d0				; EOR #$FFFF : INC
CODE_C074B8:
	cmpi.w	#$0018, d0
	bhs	CODE_C074C5			; BCS
	move.b	#$04, d0			; SEP #$20
	jsr	CODE_C30B1E
CODE_C074C5:
	rts

CODE_C074C6:
	jsr	CODE_C10889
	bne	CODE_C074D6
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x
	move.b	#$57, d0
	move.b	d0, $0A(a0,d1.w)		; STA.w $000A,x
	move.b	#$00, d0			; sets Z
CODE_C074D6:
	rts

CODE_C074D7:
	move.w	#$0000, d0			; REP #$30 : LDA #$0000
	move.w	#$03FE, d1			; LDX #$03FE
	lea	(SRAM7F+$C100).l, a0
CODE_C074DF:
	clr.w	(a0,d1.w)			; STA.l $7FC100,x
	subq.w	#2, d1				; DEX
	subq.w	#2, d1				; DEX
	bmi	CODE_C074DF
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C074EA: build HDMA scroll table at SRAM7F:$C000 (A = angle, X = ofs) -
CODE_C074EA:
	move.b	d1, (W+$0008).w			; STX.w $0008
	add.b	d0, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(DATA_80BFDC).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, (W+$0000).w
	move.b	1(a0,d1.w), d0
	move.b	d0, (W+$0001).w
	move.b	$05(a5), d0
	addi.b	#$0B, d0			; CLC : ADC #$0B
	sub.b	(W+$1DC5).w, d0			; SEC : SBC.w $1DC5
	move.b	d0, (W+$0006).w
	move.b	d0, (W+$0003).w
	clr.b	(W+$0002).w
	add.b	(W+$0008).w, d0			; CLC : ADC.w $0008
	move.b	d0, (W+$0005).w
	move.b	d0, (W+$0004).w
	clr.b	(W+$000B).w
	moveq	#0, d3				; REP #$10 : LDA #0 : XBA : LDA.w $0940 ...
	move.b	(W+$0940).w, d3
	andi.b	#$03, d3
	eori.b	#$02, d3
	lsl.w	#8, d3				; (value << 8) is in B; TAX copies all 16 bits
	move.w	d3, d0
	move.w	d0, d1				; TAX
	move.b	$08(a5), d0
	subi.b	#$2D, d0			; SEC : SBC #$2D
	move.b	(W+$1DC8).w, d3
	subx.b	d3, d0				; SBC.w $1DC8 (borrow chain)
	move.b	d0, (W+$0008).w
	lea	(SRAM7F+$C000).l, a0
	move.b	d0, (a0,d1.w)			; STA.l $7FC000,x
	addq.w	#1, d1				; INX
	move.b	#$FF, d0
	move.b	d0, (a0,d1.w)
	addq.w	#1, d1				; INX
	addq.b	#1, d0				; INC
	move.b	d0, (a0,d1.w)
	addq.w	#1, d1				; INX
	move.b	#$C1, d0
	sub.b	(W+$0008).w, d0			; SEC : SBC.w $0008
	move.b	d0, (W+$000A).w
	ori.b	#$80, d0
	move.b	d0, (a0,d1.w)
	move.b	(W+$000A).w, d0
	cmpi.b	#$70, d0
	blo	CODE_C0756C			; BCC
	subi.b	#$70, d0			; SEC : SBC #$70
	move.b	d0, (W+$000B).w
	move.b	#$F0, d0
	move.b	d0, (a0,d1.w)
	move.b	#$70, d0
	move.b	d0, (W+$000A).w
CODE_C0756C:
	addq.w	#1, d1				; INX
	STW	d1, (W+$000E).w			; STX.w $000E
	move.l	a5, -(sp)			; PHD (PHB/PLB: DB=$7F -> SRAM7F)
	lea	(W).w, a5			; PEA $0000 : PLD
CODE_C07583:
	LDW	$02(a5), d0			; REP #$21
	LDW	$00(a5), d3
	add.w	d3, d0				; ADC $00 (C=0)
	STW	d0, $02(a5)
	LDW	$04(a5), d0
	add.w	d3, d0				; CLC : ADC $00
	STW	d0, $04(a5)
	move.b	$03(a5), d0			; SEP #$20
	move.b	d0, (a0,d1.w)			; STA.w $7FC000,x
	addq.w	#1, d1				; INX
	move.b	$05(a5), d0
	move.b	d0, (a0,d1.w)
	addq.w	#1, d1				; INX
	subq.b	#1, $0A(a5)
	move.b	$0A(a5), d0
	bne	CODE_C07583
	move.b	$0B(a5), d0
	beq	CODE_C075B6
	move.b	d0, $0A(a5)
	clr.b	$0B(a5)
	ori.b	#$80, d0
	move.b	d0, (a0,d1.w)
	addq.w	#1, d1				; INX
	bra	CODE_C07583
CODE_C075B6:
	move.b	#$7F, d0
	move.b	d0, (a0,d1.w)
	addq.w	#1, d1
	move.b	d0, (a0,d1.w)
	addq.w	#1, d1
	move.b	#$00, d0
	move.b	d0, (a0,d1.w)
	LDW	$0E(a5), d1			; LDX $0E
	moveq	#0, d2				; LDY.w #$0000
	move.b	#$09, d0
	move.b	d0, $07(a5)
	movea.l	(sp)+, a5			; PLD (PLB)
CODE_C075D0:
	lea	(DATA_80C014).l, a1
	move.b	(a1,d2.w), d0
	add.b	(W+$0006).w, d0			; CLC : ADC.w $0006
	lea	(SRAM7F+$C000).l, a0
	move.b	d0, (a0,d1.w)			; STA.l $7FC000,x
	addq.w	#1, d1				; INX
	move.b	(a0,d1.w), d3			; LDA.l $7FC000,x
	move.b	d3, (W+$0002).w			; STA.w $0002
	lea	(DATA_80C01D).l, a1
	move.b	(a1,d2.w), d0
	add.b	(W+$0006).w, d0			; CLC : ADC.w $0006
	cmp.b	(W+$0002).w, d0
	blo	CODE_C075F3			; BCC
	move.b	d0, (a0,d1.w)			; STA.l $7FC000,x
CODE_C075F3:
	addq.w	#1, d1				; INX
	addq.w	#1, d2				; INY
	subq.b	#1, (W+$0007).w			; DEC.w $0007
	bne	CODE_C075D0
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	(W+$0940).w, d0
	eori.b	#$02, d0
	move.b	d0, (W+$0940).w
	move.b	#$10, d0
	move.b	d0, (W+$093C).w
	move.b	(W+$00D2).w, d0
	andi.b	#$03, d0
	bne	CODE_C07613
	jsr	CODE_C07614
CODE_C07613:
	rts

CODE_C07614:
	jsr	CODE_C1083B			; REP #$10 first
	bne	CODE_C07640
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x
	move.b	#$10, d0
	move.b	d0, $0A(a0,d1.w)		; STA.w $000A,x
	move.b	#$E6, d0
	move.b	d0, $0B(a0,d1.w)		; STA.w $000B,x
	clr.b	$14(a0,d1.w)			; STZ.w $0014,x
	LDWB	(W+$0003).w, (W+$0004).w, d0	; REP #$21
	andi.w	#$00FF, d0
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d3
	add.w	d3, d0				; ADC.w $1DC5 (C=0)
	move.b	d0, $05(a0,d1.w)		; STA.w $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	move.w	#$03C0, d0
	move.b	d0, $08(a0,d1.w)		; STA.w $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
CODE_C07640:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts
