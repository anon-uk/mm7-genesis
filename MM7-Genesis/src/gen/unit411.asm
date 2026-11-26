; ---------------------------------------------------------------------------
; unit411: bank $C0 -- map/stage-select screen task CODE_C076BF .. CODE_C07A5E.
; D = current object (a5), DB=$80, A8 X8 unless noted.
; ".b" on direct-page operands is address mode only; INC/DEC/STZ width follows
; the accumulator width (A16 => 16-bit little-endian).
; ---------------------------------------------------------------------------

CODE_C076BF:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C076C5_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts

DATA_C076C5_68k:
	dc.l	CODE_C076CD
	dc.l	CODE_C07714
	dc.l	CODE_C07761
	dc.l	CODE_C07AA6

CODE_C076CD:
	move.b	#$01, d0
	move.b	d0, $07(a5)
	clr.b	$08(a5)
	jsr	CODE_C1000F
	tst.b	d1				; CPX #$00
	beq	CODE_C076E0
	jsr	CODE_C108EF
	rts
CODE_C076E0:
	move.b	#$80, d0
	move.b	d0, $00(a5)
	move.b	(W+$0B74).w, d0
	bne	CODE_C076F1
	clr.b	(W+$0BA5).w
	move.b	#$02, d0
	move.b	d0, $01(a5)
	rts
CODE_C076F1:
	move.b	#$04, d0
	move.b	d0, $01(a5)
	addq.b	#1, (W+$0BFC).w
	move.b	(W+$0BA5).w, d0
	move.b	d0, $0B(a5)
	move.b	#$FF, d0
	move.b	d0, $04(a5)
CODE_C07701:
	addq.b	#1, $04(a5)
	move.b	$0B(a5), d3			; LSR.b $0B
	lsr.b	#1, d3
	move	sr, d7				; keep carry across the store
	move.b	d3, $0B(a5)
	move	d7, ccr
	bcc	CODE_C0770F
	move.b	$04(a5), d0
	jsr	CODE_C02D96
	bra	CODE_C07701
CODE_C0770F:
	move.b	$0B(a5), d0
	bne	CODE_C07701
	rts

CODE_C07714:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C07719_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C07719_68k:
	dc.l	CODE_C0771F
	dc.l	CODE_C0773F
	dc.l	CODE_C07753

CODE_C0771F:
	LDWB	(W+$0C05).w, (W+$0C06).w, d0	; REP #$20
	cmpi.w	#$01C8, d0
	blo	CODE_C0773C			; BCC
	LDW	(W+$0C08).w, d0
	cmpi.w	#$0300, d0
	blo	CODE_C0773C			; BCC
	moveq	#2, d1				; LDX #$02
	move.b	d1, $02(a5)			; STX $02
	jsr	CODE_C30941
	LDW	(W+$0BC6).w, d3			; INC.w $0BC6 (A16)
	addq.w	#1, d3
	STW	d3, (W+$0BC6).w
CODE_C0773C:
	rts

CODE_C0773F:
	move.b	(W+$0C63).w, d0
	andi.b	#$4F, d0
	beq	CODE_C07752
	move.b	#$04, d0
	move.b	d0, $02(a5)
	move.b	#$01, d0
	move.b	d0, (W+$0B74).w
	addq.b	#1, (W+$0BD8).w
CODE_C07752:
	rts

CODE_C07753:
	jsr	CODE_C039A0
	move.b	#$04, d0
	move.b	d0, $01(a5)
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	rts

CODE_C07761:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C07766_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C07766_68k:
	dc.l	CODE_C0776E
	dc.l	CODE_C077D8
	dc.l	CODE_C078A5
	dc.l	CODE_C078DB

CODE_C0776E:
	LDWB	(W+$0C05).w, (W+$0C06).w, d0	; REP #$20
	cmpi.w	#$0470, d0
	blo	CODE_C0779C			; BCC
	cmpi.w	#$0490, d0
	bhs	CODE_C0779C			; BCS
	move.b	(W+$0C25).w, d0			; SEP #$20
	andi.b	#$02, d0
	beq	CODE_C0779C
	move.b	$0E(a5), d0
	move.b	d0, -(sp)			; PHA
	jsr	CODE_C07B56
	move.b	(sp)+, d0			; PLA
	cmp.b	$0E(a5), d0
	beq	CODE_C0779C
	move.b	#$34, d0
	jsr	CODE_C30EB0
	move.b	#$04, d0
	move.b	d0, $02(a5)
	rts
CODE_C0779C:
	LDWB	(W+$0C05).w, (W+$0C06).w, d0	; REP #$20
	moveq	#0, d1				; LDX #$00
	cmpi.w	#$0428, d0
	blo	CODE_C077B2			; BCC
	moveq	#1, d1				; LDX #$01
	cmpi.w	#$04D8, d0
	bhs	CODE_C077B2			; BCS
	rts
CODE_C077B2:
	move.b	$0E(a5), d0			; SEP #$20
	add.b	d0, d0				; ASL
	move.b	d0, (W+$0000).w
	move.b	d1, d0				; TXA
	add.b	(W+$0000).w, d0			; CLC : ADC.w $0000
	move.b	d0, $0F(a5)
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(DATA_80E099).l, a0
	move.b	(a0,d1.w), d0
	and.b	(W+$0BA5).w, d0
	bne	CODE_C077D7
	jsr	CODE_C30941
	addq.b	#1, (W+$0BC6).w
	move.b	#$06, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C077D7:
	rts

CODE_C077D8:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C077DD_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C077DD_68k:
	dc.l	CODE_C077E3
	dc.l	CODE_C0783B
	dc.l	CODE_C07891

CODE_C077E3:
	move.w	#$0400, d0			; REP #$20
	STWB	d0, (W+$1DC5).w, (W+$1DC6).w	; odd
	move.w	#$0100, d0
	STW	d0, (W+$1DC8).w
	move.w	#$0400, d0
	STW	d0, (W+$1DFA).w
	STW	d0, (W+$1DFC).w
	move.w	#$0200, d0
	STW	d0, (W+$1DFE).w
	STW	d0, (W+$1E00).w
	move.w	#$0008, d0
	STW	d0, (W+$1E02).w
	clr.b	(W+$0B7F).w			; SEP #$20
	jsr	CODE_C02594
	clr.b	(W+$0B80).w
	jsr	CODE_C00876
	move.b	#$AD, d0
	jsr	CODE_C008E8
	move.b	$0E(a5), d0
	add.b	d0, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(DATA_80DF7B).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0			; REP #$20 : LDA DATA_80DF7B,x
	STWB	d0, (W+$1E39).w, (W+$1E3A).w	; odd
	jsr	CODE_C025C2
	move.b	#$02, d0			; SEP #$20
	move.b	d0, $03(a5)
	move.b	#$04, d0
	or.b	d0, (W+$00CA).w			; TSB.w $00CA
	rts

CODE_C0783B:
	LDW	(W+$1DFA).w, d0			; REP #$20
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d3
	cmp.w	d3, d0
	bne	CODE_C0788E
	LDW	(W+$1DFE).w, d0
	LDW	(W+$1DC8).w, d3
	cmp.w	d3, d0
	bne	CODE_C0788E
	move.w	#$0480, d0
	STWB	d0, (W+$0C05).w, (W+$0C06).w
	move.w	#$0220, d0
	STW	d0, (W+$0C08).w
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0
	STW	d0, (W+$00D8).w
	LDW	(W+$1DC8).w, d0
	STW	d0, (W+$00DA).w
	move.b	#$17, d0			; SEP #$20
	move.b	d0, (W+$00BA).w
	clr.b	(W+$00BB).w
	clr.b	(W+$00BC).w
	clr.b	(W+$00BD).w
	jsr	CODE_C03D7B
	jsr	CODE_C0397E
	move.b	#$01, d0
	move.b	d0, (W+$0C5D).w
	jsr	CODE_C30931
	addq.b	#1, (W+$0BD8).w
	addq.b	#1, (W+$0BFC).w
	move.b	#$04, d0
	move.b	d0, $03(a5)
CODE_C0788E:
	rts

CODE_C07891:
	move.b	(W+$0C02).w, d0
	bne	CODE_C078A4
	clr.b	$02(a5)
	clr.b	$03(a5)
	subq.b	#1, (W+$0BC6).w
	clr.b	(W+$0BCA).w
	jsr	CODE_C30EE7
CODE_C078A4:
	rts

CODE_C078A5:
	move.b	$0E(a5), d0
	add.b	d0, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX
	LDWB	(W+$1E39).w, (W+$1E3A).w, d0	; REP #$20
	lea	(DATA_80DF7B).l, a0
	move.b	1(a0,d1.w), d3
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3			; CMP.w DATA_80DF7B,x
	cmp.w	d3, d0
	beq	CODE_C078C5
	blo	CODE_C078B3			; BCC: A < M
	move.w	#$FFFE, d0
	bra	CODE_C078BB
CODE_C078B3:
	move.w	#$0002, d0
CODE_C078BB:
	LDWB	(W+$1E39).w, (W+$1E3A).w, d3
	add.w	d3, d0				; CLC : ADC.w $1E39
	STWB	d0, (W+$1E39).w, (W+$1E3A).w
	rts
CODE_C078C5:
	move.b	$0E(a5), d0			; SEP #$20
	move.b	d0, -(sp)			; PHA
	jsr	CODE_C07B56
	move.b	(sp)+, d0			; PLA
	cmp.b	$0E(a5), d0
	bne	CODE_C078A5
	jsr	CODE_C30EE7
	clr.b	$02(a5)
	clr.b	$03(a5)
	rts

CODE_C078DB:
	jsr	CODE_C07B72
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C078E3_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C078E3_68k:
	dc.l	CODE_C078F3
	dc.l	CODE_C07902
	dc.l	CODE_C0799F
	dc.l	CODE_C07A0B
	dc.l	CODE_C07A18
	dc.l	CODE_C07A2A
	dc.l	CODE_C07A4F
	dc.l	CODE_C07A5E

CODE_C078F3:
	move.b	(W+$0C63).w, d0
	andi.b	#$4F, d0
	beq	CODE_C07901
	move.b	#$02, d0
	move.b	d0, $03(a5)
	addq.b	#1, (W+$0BD8).w
CODE_C07901:
	rts

CODE_C07902:
	jsr	CODE_C039A0
	move.b	$0F(a5), d0
	addq.b	#1, d0				; INC
	move.b	d0, (W+$0B7D).w
	jsr	CODE_C01739
	moveq	#0, d1
	move.b	$0F(a5), d1			; LDX $0F
	lea	(DATA_80DFE3).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, (W+$0B7F).w
	lea	(DATA_80DFD3).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, (W+$0B80).w
	jsr	CODE_C00876
	jsr	CODE_C02594
	jsr	CODE_C025C2
	move.b	$0F(a5), d0
	add.b	d0, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(DATA_80DFC3).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0			; REP #$20 : LDA DATA_80DFC3,x
	jsr	CODE_C008DC
	LDWB	$0F(a5), $10(a5), d0
	andi.w	#$00FF, d0
	add.w	d0, d0				; ASL
	add.w	d0, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX (X8)
	lea	(DATA_80DF83).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STW	d0, (W+$1DFA).w
	move.b	3(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	2(a0,d1.w), d0
	STW	d0, (W+$1DFC).w
	STWB	d0, (W+$1DC5).w, (W+$1DC6).w	; odd
	lea	(DATA_80DFA3).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STW	d0, (W+$1DFE).w
	move.b	3(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	2(a0,d1.w), d0
	STW	d0, (W+$1E00).w
	subi.w	#$0100, d0			; SEC : SBC #$0100
	STW	d0, (W+$1DC8).w
	jsr	CODE_C10893			; returns A8 X16 (X = new object), Z
	bne	CODE_C0799C
	move.b	#$04, d0
	move.b	d0, $03(a5)
	addq.b	#1, (W+$0BBF).w
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x
	move.b	$0F(a5), d0
	cmpi.b	#$00, d0
	bne	CODE_C0797B
	move.b	#$81, d0
	move.b	d0, (a0,d1.w)			; STA.w $0000,x
CODE_C0797B:
	move.b	#$00, d0			; LDA #$00 : XBA
	ror.w	#8, d0
	move.b	$0F(a5), d0
	move.w	d0, d2				; TAY (16-bit)
	lea	(DATA_80DFDB).l, a1
	move.b	(a1,d2.w), d0
	lea	(W).w, a0
	move.b	d0, $0A(a0,d1.w)		; STA.w $000A,x
	move.b	$0F(a5), d0
	add.b	d0, d0				; ASL
	add.b	d0, d0				; ASL
	move.w	d0, d2				; TAY
	lea	(DATA_80DFEB).l, a1
	move.b	1(a1,d2.w), d0
	lsl.w	#8, d0
	move.b	(a1,d2.w), d0			; REP #$20 : LDA DATA_80DFEB,y
	move.b	d0, $05(a0,d1.w)		; STA.w $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	move.b	3(a1,d2.w), d0
	lsl.w	#8, d0
	move.b	2(a1,d2.w), d0			; LDA DATA_80DFEB+2,y
	move.b	d0, $08(a0,d1.w)		; STA.w $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	STW	d1, $0C(a5)			; STX.b $0C (X16)
CODE_C0799C:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_C0799F:
	LDW	(W+$1E00).w, d0			; REP #$20
	LDW	(W+$1DC8).w, d3
	cmp.w	d3, d0
	bne	CODE_C07A08
	move.b	$0F(a5), d0			; SEP #$20
	cmpi.b	#$06, d0
	bne	CODE_C079C5
	move.b	#$17, d0
	move.b	d0, (W+$00BA).w
	move.b	#$15, d0
	move.b	d0, (W+$00BB).w
	move.b	#$02, d0
	move.b	d0, (W+$00BC).w
	move.b	#$7F, d0
	move.b	d0, (W+$00BD).w
CODE_C079C5:
	clr.b	(W+$0BFC).w
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0	; REP #$20
	STW	d0, (W+$00D8).w
	LDW	(W+$1DC8).w, d0
	STW	d0, (W+$00DA).w
	jsr	CODE_C03D7B			; SEP #$20
	jsr	CODE_C0397E
	move.w	#$0030, d0			; REP #$20
	moveq	#0, d1
	move.b	$0F(a5), d1			; LDX $0F
	cmpi.b	#$03, d1
	bne	CODE_C079EC
	move.w	#$0060, d0
CODE_C079EC:
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d3
	add.w	d3, d0				; CLC : ADC.w $1DC5
	STWB	d0, (W+$0C05).w, (W+$0C06).w
	LDW	(W+$1DC8).w, d0
	STW	d0, (W+$0C08).w
	jsr	CODE_C30931			; SEP #$20
	move.b	#$0C, d0
	move.b	d0, (W+$0C5D).w
	move.b	#$06, d0
	move.b	d0, $03(a5)
CODE_C07A08:
	rts

CODE_C07A0B:
	move.b	(W+$0C02).w, d0
	bne	CODE_C07A17
	clr.b	(W+$0BBF).w
	move.b	#$08, d0
	move.b	d0, $03(a5)
CODE_C07A17:
	rts

CODE_C07A18:
	LDW	$0C(a5), d1			; REP #$10 : LDX $0C
	lea	(W).w, a0
	move.b	(a0,d1.w), d0			; LDA.w $0000,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	tst.b	d0
	bne	CODE_C07A29
	move.b	#$0A, d0
	move.b	d0, $03(a5)
	clr.b	$0B(a5)
CODE_C07A29:
	rts

CODE_C07A2A:
	move.b	#$01, d0
	move.b	d0, (W+$0BC6).w
	move.b	$0B(a5), d0
	beq	CODE_C07A40
	subq.b	#1, $0B(a5)
	bne	CODE_C07A3F
	move.b	#$0C, d0
	move.b	d0, $03(a5)
	jsr	CODE_C30941
CODE_C07A3F:
	rts
CODE_C07A40:
	move.b	#$1F, d0
	jsr	CODE_C10050
	tst.b	d1				; CPX #$00
	bne	CODE_C07A4E
	move.b	#$1E, d0
	move.b	d0, $0B(a5)
CODE_C07A4E:
	rts

CODE_C07A4F:
	move.b	(W+$0C63).w, d0
	andi.b	#$4F, d0
	beq	CODE_C07A5D
	move.b	#$0E, d0
	move.b	d0, $03(a5)
	addq.b	#1, (W+$0BD8).w
CODE_C07A5D:
	rts

CODE_C07A5E:
	jsr	CODE_C039A0
	clr.b	(W+$0BD0).w
	jsr	CODE_C10A0A
	jsr	CODE_C109CF
	jsr	CODE_C109AE
	moveq	#0, d1
	move.b	$0F(a5), d1			; LDA $0F : TAX
	move.b	d1, d0
	lea	(DATA_80E099).l, a0
	move.b	(a0,d1.w), d0
	or.b	d0, (W+$0BA5).w			; TSB.w $0BA5
	move.b	d1, d0				; TXA
	jsr	CODE_C02D96
	jsr	CODE_C00114
	move.b	#$23, d0
	jsr	CODE_C030B7
	move.b	#$04, d0
	or.b	d0, (W+$00CA).w			; TSB.w $00CA
	jsr	CODE_C039EB
	move.b	(W+$0BA5).w, d0
	cmpi.b	#$FF, d0
	beq	CODE_C07A9D
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	rts
CODE_C07A9D:
	move.b	#$06, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	clr.b	$03(a5)
	rts
