; ---------------------------------------------------------------------------
; unit407: bank $C0 -- menu/screen task CODE_C0526B (D=$19C0 object) and its
; state handlers CODE_C052C1 .. CODE_C05672.
; D = $19C0 menu object (a5) unless a routine sets D=0 (PEA $0000 : PLD).
; Note: ".b" on direct-page operands is the address mode only; INC/DEC/STZ
; width follows the accumulator width (A16 => 16-bit little-endian).
; ---------------------------------------------------------------------------

; -- CODE_C0526B: menu main loop (never returns) ----------------------------
CODE_C0526B:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.l	a5, -(sp)			; PHD
	jsr	CODE_C059EB
	lea	(W+$19C0).w, a5			; PEA $19C0 : PLD
CODE_C05275:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 (odd)
	STWB	d0, $1F(a5), $20(a5)		; STA $1F (odd)
	LDW	$08(a5), d0
	STWB	d0, $21(a5), $22(a5)		; STA $21 (odd)
	clr.w	(W+$09CA).w
	clr.w	(W+$09CC).w
	clr.w	(W+$09CE).w
	jsr	CODE_C052A1
	move.l	a5, -(sp)			; PHD
	jsr	CODE_C20000
	jsr	CODE_C30740
	movea.l	(sp)+, a5			; PLD
	jsr	CODE_C03D7B
	jsr	CODE_C00114
	bra	CODE_C05275

CODE_C0529F:
	movea.l	(sp)+, a5			; PLD
	rts

; -- CODE_C052A1: dispatch on $01 -------------------------------------------
CODE_C052A1:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	addq.b	#1, (W+$00D2).w
	move.b	$01(a5), d0
	add.b	d0, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C052B3_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C05A83
CODE_C052B2:
	rts

DATA_C052B3_68k:
	dc.l	CODE_C052C1
	dc.l	CODE_C05453
	dc.l	CODE_C0544A
	dc.l	CODE_C05462
	dc.l	CODE_C054AF
	dc.l	CODE_C05981
	dc.l	CODE_C052B2

; -- CODE_C052C1: screen init (D=0 inside) ----------------------------------
CODE_C052C1:
	move.l	a5, -(sp)			; PHD
	lea	(W).w, a5			; PEA $0000 : PLD
	moveq	#1, d1				; LDX #$01
	moveq	#1, d2				; TXY
	jsr	CODE_C039A6
	move.w	#$005E, d2			; LDY #$5E
	jsr	CODE_C016D4
	jsr	CODE_C00114
	move.w	#$005C, d2			; LDY #$5C
	jsr	CODE_C016D4
	jsr	CODE_C00114
	move.w	#$0058, d2			; LDY #$58
	jsr	CODE_C016D4
	jsr	CODE_C00114
	move.w	#$0060, d2			; LDY #$60
	jsr	CODE_C016D4
	jsr	CODE_C00114
	move.b	#$33, d0
	move.b	d0, (W+$00C3).w
	move.b	d0, (W+$00C5).w
	move.b	d0, (W+$00BD).w
	move.b	#$20, d0
	move.b	d0, (W+$00BC).w
	move.w	#$0107, d0			; REP #$30
	jsr	CODE_C008DC
	move.w	#$0106, d0
	jsr	CODE_C008DC
	move.w	#$0103, d0
	jsr	CODE_C008DC
	clr.w	(W+$00AE).w
	clr.w	(W+$00B0).w
	clr.w	(W+$00B2).w
	move.w	#$0100, d0
	STW	d0, (W+$00B4).w
	move.w	#$10C0, d1			; LDX.w #$10C0
	move.w	#$0100, (W+$10C0).w		; [X+0] = $0001
	move.w	#$3900, (W+$10CA).w		; [X+A] = $0039
	move.b	#$40, (W+$10C5).w		; [X+5] = $0040 (odd)
	clr.b	(W+$10C6).w
	move.w	#$6F00, (W+$10C8).w		; [X+8] = $006F
	move.w	#$11A0, d1			; LDX.w #$11A0
	move.w	#$0100, (W+$11A0).w
	move.w	#$3901, (W+$11AA).w		; $0139
	move.b	#$10, (W+$11A5).w		; $0010
	clr.b	(W+$11A6).w
	move.w	#$E800, (W+$11A8).w		; $00E8
	move.w	#$11C0, d1			; LDX.w #$11C0
	move.w	#$0100, (W+$11C0).w
	move.w	#$3902, (W+$11CA).w		; $0239
	move.b	#$70, (W+$11C5).w		; $0070
	clr.b	(W+$11C6).w
	move.w	#$E800, (W+$11C8).w		; $00E8
	move.w	#$00E8, d0
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.w	#$002A, d2			; LDY #$2A
	jsr	CODE_C0076F
	move.w	#$0085, d2			; LDY #$85
	jsr	CODE_C0076F
	lea	(SRAM7F+$C000).l, a0
	move.b	#$7F, d0
	move.b	d0, $00(a0)
	move.b	d0, $03(a0)
	move.b	d0, $10(a0)
	move.b	d0, $13(a0)
	move.b	#$00, d0
	move.b	d0, $06(a0)
	move.b	d0, $16(a0)
	move.b	#$10, d0
	move.b	d0, $01(a0)
	move.b	d0, $04(a0)
	move.b	#$70, d0
	move.b	d0, $02(a0)
	move.b	d0, $05(a0)
	move.b	#$01, d0
	move.b	d0, $40(a0)
	move.b	d0, $43(a0)
	move.b	#$A0, d0
	move.b	d0, $46(a0)
	move.b	d0, $49(a0)
	move.b	d0, $4C(a0)
	move.b	d0, $4F(a0)
	move.b	d0, $52(a0)
	move.b	d0, $55(a0)
	move.b	d0, $58(a0)
	move.b	#$00, d0
	move.b	d0, $5B(a0)
	move.w	#$C05E, d0			; REP #$20
	move.b	#$5E, $41(a0)			; STA.l $7FC041 (LE word, odd)
	move.b	#$C0, $42(a0)
	move.b	#$5E, $44(a0)
	move.b	#$C0, $45(a0)
	move.w	#$C080, d0
	move.b	#$80, $47(a0)
	move.b	#$C0, $48(a0)
	move.b	#$80, $4A(a0)
	move.b	#$C0, $4B(a0)
	move.b	#$80, $4D(a0)
	move.b	#$C0, $4E(a0)
	move.b	#$80, $50(a0)
	move.b	#$C0, $51(a0)
	move.b	#$80, $53(a0)
	move.b	#$C0, $54(a0)
	move.b	#$80, $56(a0)
	move.b	#$C0, $57(a0)
	move.b	#$80, $59(a0)
	move.b	#$C0, $5A(a0)
	jsr	CODE_C05A5D			; SEP #$20
	move.b	#$28, d0
	move.b	d0, (W+$19D4).w
	move.b	#$D6, d0
	moveq	#$40, d1			; LDX #$40
	jsr	CODE_C008F4
	move.b	#$11, d0
	jsr	CODE_C050B9
	moveq	#$70, d1			; LDX #$70
	jsr	CODE_C050DE
	jsr	CODE_C00114
	move.b	#$17, d0
	moveq	#$50, d1			; LDX #$50
	jsr	CODE_C008F4
	jsr	CODE_C00114
	move.b	#$15, d0
	move.b	d0, (W+$00BA).w
	moveq	#1, d1				; LDX #$01
	moveq	#1, d2				; TXY
	jsr	CODE_C0394E
	movea.l	(sp)+, a5			; PLD
	move.b	#$FF, d0
	move.b	d0, $32(a5)
	addq.b	#1, $01(a5)
	rts

CODE_C0544A:
	jsr	CODE_C05AF1
	subq.b	#1, $32(a5)
	bne	CODE_C05453
	addq.b	#1, $01(a5)
CODE_C05453:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	jsr	CODE_C03CC4
	rts

CODE_C05462:
	move.l	a5, -(sp)			; PHD
	lea	(W).w, a5			; PEA $0000 : PLD
	move.b	#$17, d0
	move.b	d0, (W+$00BA).w
	move.b	#$13, d0
	move.b	d0, (W+$00C1).w
	clr.b	(W+$00BF).w
	clr.b	(W+$00C0).w
	lea	(SRAM7F+$C000).l, a0
	move.b	#$10, d0
	move.b	d0, $01(a0)
	move.b	d0, $04(a0)
	addq.b	#1, d0				; INC
	move.b	d0, (W+$19F2).w
	move.b	#$70, d0
	move.b	d0, $02(a0)
	move.b	d0, $05(a0)
	subq.b	#1, d0				; DEC
	move.b	d0, (W+$19F3).w
	clr.w	(W+$00AE).w			; REP #$20
	clr.w	(W+$00B0).w
	clr.w	(W+$00B2).w
	move.w	#$0100, d0
	STW	d0, (W+$00B4).w
	movea.l	(sp)+, a5			; PLD
	addq.b	#1, $01(a5)
	clr.b	$02(a5)
	clr.b	$0B(a5)
	bra	CODE_C054B6
CODE_C054AF:
	move.b	$02(a5), d0
	add.b	d0, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C054C3_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
CODE_C054B6:
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	jsr	CODE_C03CC4
	rts

DATA_C054C3_68k:
	dc.l	CODE_C0552F
	dc.l	CODE_C05597
	dc.l	CODE_C0560A
	dc.l	CODE_C056A5
	dc.l	CODE_C054E9
	dc.l	CODE_C05523
	dc.l	CODE_C055EC
	dc.l	CODE_C056A1
	dc.l	CODE_C05734
	dc.l	CODE_C05615
	dc.l	CODE_C0564F
	dc.l	CODE_C0576D
	dc.l	CODE_C05673
	dc.l	CODE_C057C6
	dc.l	CODE_C0581C
	dc.l	CODE_C0582A
	dc.l	CODE_C05838
	dc.l	CODE_C058DE
	dc.l	CODE_C05960

CODE_C054E9:
	addq.b	#1, $02(a5)
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDX $0B
	lea	(DATA_809C4C).l, a0
	move.b	(a0,d1.w), d0
	moveq	#0, d1				; LDX #$00
	jsr	CODE_C008F4
	move.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	$0B(a5), d0
	add.b	d0, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(DATA_809C3C).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $12(a5)
	move.b	1(a0,d1.w), d0			; LDA DATA_809C3C+1,x
	move.b	d0, (W+$0002).w
	lea	(DATA_809C2C).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0			; REP #$20 : LDA DATA_809C2C,x
	STW	d0, $2C(a5)
	move.w	#$00C0, d0
	STWB	d0, $05(a5), $06(a5)
	move.w	#$FFC0, d0
	STW	d0, $08(a5)
	move.b	(W+$0002).w, d0			; SEP #$20 : LDA.w $0002
	jsr	CODE_C03C3C
CODE_C05523:
	addq.b	#1, $16(a5)
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDX $0B
	lea	(DATA_809C24).l, a0
	moveq	#0, d2
	move.b	(a0,d1.w), d2			; LDY DATA_809C24,x
	move.b	#$88, d0
	bra	CODE_C055B2

CODE_C0552F:
	jsr	CODE_C05AF1
	addq.b	#1, $02(a5)
	clr.b	$15(a5)
	move.b	#$28, d0
	move.b	d0, $14(a5)
	move.b	$0B(a5), d0
	cmpi.b	#$08, d0
	bne	CODE_C0558E
	move.b	#$4A, d0
	move.b	d0, $12(a5)
	clr.w	(W+$00BE).w			; REP #$30 : STZ.w $00BE
	move.w	#$C77F, d0			; LDA #DATA_81C77F (SNES 16-bit value)
	STW	d0, $2C(a5)
	move.w	#$0034, d0
	STWB	d0, $05(a5), $06(a5)
	move.w	#$0178, d0
	STW	d0, $08(a5)
	move.w	#$10C0, d1			; LDX.w #$10C0
	move.w	#$0100, (W+$10C0).w		; [X+0] = $0001
	move.w	#$3904, (W+$10CA).w		; [X+A] = $0439
	move.b	#$58, (W+$10C5).w		; [X+5] = $0058 (odd)
	clr.b	(W+$10C6).w
	move.w	#$8001, (W+$10C8).w		; [X+8] = $0180
	move.w	#$0180, d0
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$06, d0
	jsr	CODE_C03C3C
	move.b	#$68, d0
	moveq	#$40, d1			; LDX #$40
	jsr	CODE_C008F4
	jsr	CODE_C00114
	addq.b	#1, $0B(a5)
	move.b	#$6F, d0
	moveq	#$50, d1			; LDX #$50
	bra	CODE_C0559C
CODE_C0558E:
	move.b	$0B(a5), d0
	beq	CODE_C055AB
	jsr	CODE_C05A5D
	move.b	#$D6, d0
CODE_C05597:
	jsr	CODE_C05AF1
	moveq	#$40, d1			; LDX #$40
CODE_C0559C:
	jsr	CODE_C008F4
	move.w	#$0103, d0			; REP #$30
	jsr	CODE_C008DC
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
CODE_C055AB:
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDX $0B
	lea	(DATA_809C19).l, a0
	moveq	#0, d2
	move.b	(a0,d1.w), d2			; LDY DATA_809C19,x
	move.b	#$10, d0
CODE_C055B2:
	move.b	d0, (W+$0000).w
	move.b	d2, (W+$00F1).w			; STY.w $00F1
	jsr	CODE_C05A4E
	addq.b	#1, $33(a5)
	move.b	$33(a5), d0
	lea	(SRAM7F+$C000).l, a0
	move.b	d0, 2(a0,d1.w)
	move.b	d0, 5(a0,d1.w)
	subq.b	#1, $32(a5)
	move.b	$32(a5), d0
	move.b	d0, 1(a0,d1.w)
	move.b	d0, 4(a0,d1.w)
	cmp.b	(W+$0000).w, d0
	bne	CODE_C055EB
	addq.b	#1, $02(a5)
	move.b	$0B(a5), d0
	cmpi.b	#$0A, d0
	bne	CODE_C055E4
	move.b	#$09, d0
	move.b	d0, $02(a5)
CODE_C055E4:
	clr.b	(W+$00F2).w
	jsr	CODE_C01625
CODE_C055EB:
	rts

CODE_C055EC:
	addq.b	#1, $16(a5)
	LDW	$08(a5), d0			; REP #$21 (C=0)
	addi.w	#$0004, d0
	STW	d0, $08(a5)
	bmi	CODE_C05606
	move.w	#$0070, d0
	LDW	$08(a5), d3
	cmp.w	d3, d0
	bhs	CODE_C05606			; BCS
	STW	d0, $08(a5)
	subq.b	#1, $16(a5)			; SEP #$20 : DEC $16
CODE_C05606:
	bra	CODE_C0560D
CODE_C0560A:
	jsr	CODE_C05AF1
CODE_C0560D:
	move.b	(W+$0070).w, d0
	bne	CODE_C05614
	addq.b	#1, $02(a5)
CODE_C05614:
	rts

CODE_C05615:
	jsr	CODE_C05AF1
	move.b	(W+$00D2).w, d0
	andi.b	#$03, d0
	bne	CODE_C05672
	move.w	#$001E, d0			; REP #$30
	STW	d0, $34(a5)
	LDW	(W+$00DA).w, d3			; DEC.w $00DA
	subq.w	#1, d3
	STW	d3, (W+$00DA).w
	LDW	(W+$00B0).w, d3			; DEC.w $00B0
	subq.w	#1, d3
	STW	d3, (W+$00B0).w
	LDW	(W+$00B4).w, d3			; DEC.w $00B4
	subq.w	#1, d3
	STW	d3, (W+$00B4).w
	tst.w	d3
	bne	CODE_C05672
	LDW	$02(a5), d3			; INC.b $02 (A16 => 16-bit)
	addq.w	#1, d3
	STW	d3, $02(a5)
	move.w	#$10C0, d1			; LDX.w #$10C0
	move.w	#$0100, (W+$10C0).w
	move.w	#$3903, (W+$10CA).w		; $0339
	move.b	#$40, (W+$10C5).w		; $0040
	clr.b	(W+$10C6).w
	move.w	#$60FF, (W+$10C8).w		; $FF60
	move.w	#$FF60, d0
	rts

CODE_C0564F:
	LDW	$34(a5), d3			; REP #$20 : DEC.b $34 (16-bit)
	subq.w	#1, d3
	STW	d3, $34(a5)
	tst.w	d3
	bne	CODE_C05672
	move.w	#$011C, d0
	jsr	CODE_C008DC
	jsr	CODE_C0079D
	moveq	#$0C, d1			; LDX.b #$0C
	move.b	d1, $02(a5)			; STX.b $02 (X8)
	moveq	#$00, d1			; LDX #$00
	move.b	d1, (W+$0B7D).w
	moveq	#$0E, d1			; LDX #$0E
	move.b	d1, (W+$0B73).w
	jsr	CODE_C01739
CODE_C05672:
	rts
