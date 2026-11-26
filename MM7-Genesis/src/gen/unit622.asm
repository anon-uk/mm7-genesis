; ---------------------------------------------------------------------------
; unit622: Bank $C2 routines CODE_C2D12A..CODE_C2D44B.
; D = object slot (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C2D12A:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2D12F_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C2D12F_68k:
	dc.l	CODE_C2D13F
	dc.l	CODE_C2D175
	dc.l	CODE_C2D178
	dc.l	CODE_C2D199
	dc.l	CODE_C2D1AD
	dc.l	CODE_C2D1C0
	dc.l	CODE_C2D1E0
	dc.l	CODE_C2D201

CODE_C2D13F:
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0	; REP #$21 : LDA $1DC5
	addi.w	#$0080, d0
	LDWB	$05(a5), $06(a5), d3
	sub.w	d3, d0
	STW	d0, (W+$0000).w
	lsl.w	#2, d0				; ASL : ASL
	STW	d0, $18(a5)
	tst.w	d0				; BPL (N from ASL)
	bpl.s	CODE_C2D15A
	andi.b	#$BF, $14(a5)			; LDA #$0040 : TRB $14
	bra.s	CODE_C2D15F

CODE_C2D15A:
	ori.b	#$40, $14(a5)			; LDA #$0040 : TSB $14
CODE_C2D15F:
	move.w	#$0600, d0
	STW	d0, $1A(a5)
	move.b	#$02, d0			; SEP #$20
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $03(a5)
	clr.b	$29(a5)
	clr.b	$39(a5)
	rts

CODE_C2D175:
	bra	CODE_C2D2B8

CODE_C2D178:
	move.b	$13(a5), d0
	cmpi.b	#$06, d0
	bne.s	CODE_C2D198
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.s	CODE_C2D198
	move.b	#$12, d0
	jsr	CODE_C03C3C
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.w	#$0600, d0			; REP #$20
	STW	d0, $1A(a5)
	clr.w	$18(a5)
CODE_C2D198:
	rts

CODE_C2D199:
	jsr	CODE_C2D68A
	bne.s	CODE_C2D1AC
	move.b	$1B(a5), d0
	bpl.s	CODE_C2D1AC
	move.b	#$06, d0
	jsr	CODE_C03C3C
	move.b	#$08, d0
	move.b	d0, $03(a5)
CODE_C2D1AC:
	rts

CODE_C2D1AD:
	jsr	CODE_C2D58A
	bne.s	CODE_C2D1BF
	jsr	CODE_C30163
	clr.b	$3D(a5)
	jsr	CODE_C2D6D1
	move.b	#$0A, d0
	move.b	d0, $03(a5)
CODE_C2D1BF:
	rts

CODE_C2D1C0:
	move.b	$3D(a5), d0
	beq.s	CODE_C2D1DF
	addq.b	#1, $39(a5)
	moveq	#$08, d1
	moveq	#$06, d2
	move.b	$39(a5), d0
	cmpi.b	#$01, d0
	beq.s	CODE_C2D1D4
	moveq	#$0C, d1
	moveq	#$03, d2
CODE_C2D1D4:
	move.b	d1, $03(a5)
	move.b	d2, d0
	jsr	CODE_C03C3C
	jsr	CODE_C30163
CODE_C2D1DF:
	rts

CODE_C2D1E0:
	jsr	CODE_C102A9
	jsr	CODE_C10301
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02
	beq.s	CODE_C2D200
	clr.b	$29(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	move.b	#$4E, d0
	jsr	CODE_C031DA
	move.b	#$0E, d0
	move.b	d0, $03(a5)
CODE_C2D200:
	rts

CODE_C2D201:
	jsr	CODE_C2D58A
	bne.s	CODE_C2D200
	move.b	#$06, d0
	move.b	d0, $38(a5)
	jmp	CODE_C2D60A

CODE_C2D20D:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2D212_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C2D212_68k:
	dc.l	CODE_C2D218
	dc.l	CODE_C2D230
	dc.l	CODE_C2D25D

CODE_C2D218:
	move.b	$37(a5), d0
	beq.s	CODE_C2D225
	move.b	#$08, d0
	move.b	d0, $02(a5)
	move.b	d0, $38(a5)
	bra.s	CODE_C2D268

CODE_C2D225:
	move.b	#$08, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $03(a5)
CODE_C2D22F:
	rts

CODE_C2D230:
	move.b	$17(a5), d0
	bpl.s	CODE_C2D248
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.s	CODE_C2D22F
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$10, d0
	move.b	d0, $35(a5)
	moveq	#0, d0
	jsr	CODE_C03C3C
CODE_C2D247:
	rts

CODE_C2D248:
	btst	#6, $17(a5)			; BIT $17 / BVC
	beq.s	CODE_C2D22F
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.s	CODE_C2D22F
	move.b	#$02, d0
	move.b	d0, $37(a5)
	move.b	#$01, d0
	move.b	d0, (W+$0000).w
	jmp	CODE_C2D597

CODE_C2D25D:
	subq.b	#1, $35(a5)
	bne.s	CODE_C2D247
	move.b	#$08, d0
	move.b	d0, $38(a5)
	jmp	CODE_C2D60A

CODE_C2D268:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2D26D_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C2D26D_68k:
	dc.l	CODE_C2D27D
	dc.l	CODE_C2D2B8
	dc.l	CODE_C2D2F4
	dc.l	CODE_C2D30E
	dc.l	CODE_C2D326
	dc.l	CODE_C2D35E
	dc.l	CODE_C2D404
	dc.l	CODE_C2D432

CODE_C2D27D:
	move.b	#$02, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $03(a5)
	LDWB	(W+$0C05).w, (W+$0C06).w, d0	; REP #$20 : LDA $0C05
	LDWB	$05(a5), $06(a5), d3
	sub.w	d3, d0
	STW	d0, (W+$0000).w
	tst.w	d0
	bpl.s	CODE_C2D29F
	addi.w	#$0008, d0
	bmi.s	CODE_C2D2A8
	LDW	(W+$0000).w, d0
	bra.s	CODE_C2D2A8

CODE_C2D29F:
	subi.w	#$0008, d0
	bpl.s	CODE_C2D2A8
	LDW	(W+$0000).w, d0
CODE_C2D2A8:
	lsl.w	#2, d0				; ASL : ASL
	STW	d0, $18(a5)
	move.w	#$0600, d0
	STW	d0, $1A(a5)
	move.b	#$02, d0			; SEP #$20
	move.b	d0, $03(a5)
	rts

CODE_C2D2B8:
	jsr	CODE_C2D68A
	bne.s	CODE_C2D2F3
	move.b	$1B(a5), d0
	bpl.s	CODE_C2D2CD
	move.b	$17(a5), d0
	andi.b	#$10, d0
	bne.s	CODE_C2D2CD
	move.b	#$03, d0
	jsr	CODE_C03C3C
CODE_C2D2CD:
	jsr	CODE_C10301
	move.b	$25(a5), d0
	move.b	d0, d3
	andi.b	#$0C, d3			; BIT #$0C
	beq.s	CODE_C2D2DB
	clr.b	$18(a5)
	clr.b	$19(a5)
CODE_C2D2DB:
	btst	#1, d0				; BIT #$02
	beq.s	CODE_C2D2F3
	clr.b	$29(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	move.b	#$4E, d0
	jsr	CODE_C031DA
	move.b	#$04, d0
	move.b	d0, $03(a5)
	clr.b	$3B(a5)
CODE_C2D2F3:
	rts

CODE_C2D2F4:
	jsr	CODE_C2D58A
	bne.s	CODE_C2D2F3
	clr.b	$03(a5)
	jsr	CODE_C30163
	addq.b	#1, $39(a5)
	move.b	$39(a5), d0
	cmpi.b	#$03, d0
	bne.s	CODE_C2D2F3
	move.b	#$04, d0
	move.b	d0, $38(a5)
	jmp	CODE_C2D60A

CODE_C2D30E:
	move.b	#$08, d0
	move.b	d0, $02(a5)
	jsr	CODE_C2D61D
	jsr	CODE_C2D64C
	move.b	d2, d0
	jsr	CODE_C03C3C
	clr.b	$0F(a5)
	move.b	$03(a5), d0
	cmpi.b	#$08, d0
	bne.s	CODE_C2D343
	rts

CODE_C2D326:
	jsr	CODE_C102A9
	jsr	CODE_C10301
	jsr	CODE_C2D61D
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02
	beq.s	CODE_C2D35D
	move.b	#$04, d0
	jsr	CODE_C03C3C
	move.b	#$4E, d0
	jsr	CODE_C031DA
CODE_C2D343:
	clr.b	$29(a5)
	move.b	#$0A, d0
	move.b	d0, $03(a5)
	moveq	#0, d1
	move.b	d1, $39(a5)
	lea	(DATA_80B954).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $35(a5)
	move.w	#$0400, d0			; REP #$20
	STW	d0, $1A(a5)
	clr.w	$18(a5)
CODE_C2D35D:
	rts

CODE_C2D35E:
	move.b	$17(a5), d0
	andi.b	#$20, d0
	cmpi.b	#$20, d0
	bne.s	CODE_C2D371
	subq.b	#1, $35(a5)
	bne.s	CODE_C2D35D
	move.b	#$11, d0
	jsr	CODE_C03C3C
	rts

CODE_C2D371:
	move.b	#$0B, d0
	move.b	d0, (W+$0000).w
	move.w	#$FFD9, d0			; REP #$20
	STW	d0, (W+$0002).w
	jsr	CODE_C2D670			; SEP #$20
	move.b	#$0C, d0
	move.b	d0, (W+$0000).w
	move.w	#$FFF5, d0			; REP #$20
	STW	d0, (W+$0002).w
	jsr	CODE_C2D670			; SEP #$20
	move.b	#$01, d0
	move.b	d0, $29(a5)
	jsr	CODE_C102A9
	move.b	$39(a5), d0
	beq.s	CODE_C2D3A5
	move.b	$1B(a5), d0
	bpl.w	CODE_C2D3A5
CODE_C2D3A5:
	jsr	CODE_C10301
	move.b	$25(a5), d0
	btst	#0, d0				; BIT #$01
	beq.s	CODE_C2D3C7
	move.b	#$08, d0
	jsr	CODE_C30AF6
	move.b	#$31, d0
	jsr	CODE_C031DA
	move.b	#$30, d0
	moveq	#$04, d1
	jsr	CODE_C0265B
	clr.b	$1A(a5)
	clr.b	$1B(a5)
CODE_C2D3C7:
	jsr	CODE_C2D61D
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02
	beq.s	CODE_C2D403
	move.b	#$4E, d0
	jsr	CODE_C031DA
	clr.b	$29(a5)
	addq.b	#1, $39(a5)
	moveq	#0, d1
	move.b	$39(a5), d1
	lea	(DATA_80B954).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $35(a5)
	cmpi.b	#$01, d1
	beq.s	CODE_C2D3F0
	move.b	#$0C, d0
	move.b	d0, $03(a5)
	move.b	#$0F, d0
	jsr	CODE_C03C3C
	rts

CODE_C2D3F0:
	move.w	#$0700, d0			; REP #$20
	STW	d0, $1A(a5)
	clr.w	$18(a5)
	move.b	#$04, d0			; SEP #$20
	move.b	d0, $29(a5)
	jsr	CODE_C03C3C
CODE_C2D403:
	rts

CODE_C2D404:
	move.b	$17(a5), d0
	bpl.s	CODE_C2D431
	move.b	$14(a5), d0
	andi.b	#$40, d0
	eori.b	#$40, d0
	move.b	d0, (W+$0000).w
	move.b	(W+$0C14).w, d0
	andi.b	#$3F, d0
	or.b	(W+$0000).w, d0
	move.b	d0, (W+$0C14).w
	jsr	CODE_C30BD5
	move.b	#$3C, d0
	move.b	d0, (W+$0C2F).w
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$08, d0
	move.b	d0, $0F(a5)
	move.b	#$02, d0
	move.b	d0, $39(a5)
CODE_C2D431:
	rts

CODE_C2D432:
	move.b	$39(a5), d0
	bne.s	CODE_C2D44B
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.s	CODE_C2D44B
	addq.b	#1, $39(a5)
	move.b	#$0E, d0
	jsr	CODE_C03C3C
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$02, d0
	move.b	d0, $39(a5)
CODE_C2D44B:
	rts
