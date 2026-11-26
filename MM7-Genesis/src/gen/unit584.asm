; ---------------------------------------------------------------------------
; unit584: Bank $C2 upper-half routines (CODE_C2A38E..CODE_C2A698).
; D = ???? (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C2A38E:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2A393_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C2A393_68k:
	dc.l	CODE_C2A39D
	dc.l	CODE_C2A43B
	dc.l	CODE_C2A48B
	dc.l	CODE_C2A4DD
	dc.l	CODE_C2A501

CODE_C2A39D:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2A3A2_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C2A3A2_68k:
	dc.l	CODE_C2A3A6
	dc.l	CODE_C2A3DC

CODE_C2A3A6:
	LDWB	(W+$0C05).w, (W+$0C06).w, d0	; REP #$20 : LDA $0C05 (odd)
	cmpi.w	#$0FE0, d0
	blo.s	CODE_C2A3DB
	LDW	$08(a5), d0
	subi.w	#$0100, d0
	STW	d0, $08(a5)
	move.w	#$0FB3, d0
	STWB	d0, (W+$1E37).w, (W+$1E38).w	; STA $1E37 (odd)
	move.w	#$055F, d0
	STWB	d0, (W+$1E39).w, (W+$1E3A).w	; STA $1E39 (odd)
	move.w	a5, d0				; TDC : STA $1E43 (odd) : STA $32
	subi.w	#$8000, d0
	STWB	d0, (W+$1E43).w, (W+$1E44).w
	STW	d0, $32(a5)
	clr.b	$34(a5)				; SEP #$20
	move.b	#$0A, d0
	move.b	d0, (W+$1E11).w
	move.b	#$02, d0
	move.b	d0, $02(a5)
	jsr	CODE_C025C2
CODE_C2A3DB:
	rts

CODE_C2A3DC:
	move.b	(W+$1E11).w, d0
	cmpi.b	#$0A, d0
	bne.s	CODE_C2A43A
CODE_C2A3E3:
	jsr	CODE_C10889
	beq.s	CODE_C2A3EA
	rts

CODE_C2A3EA:
	lea	(W).w, a0			; X16 from CODE_C10889
	addq.b	#1, $00(a0,d1.w)
	move.b	#$33, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	$34(a5), d0
	move.b	d0, $0B(a0,d1.w)
	LDW	$32(a5), d0			; REP #$20 : LDA $32 : STA $0032,x
	STWB	d0, $32(a0,d1.w), $33(a0,d1.w)
	move.w	a5, d0				; TDC : STA $000C,x
	subi.w	#$8000, d0
	STWB	d0, $0C(a0,d1.w), $0D(a0,d1.w)
	STW	d1, $32(a5)			; STX $32 (X16)
	move.b	$34(a5), d0			; SEP #$20
	addq.b	#1, d0
	move.b	d0, $34(a5)
	cmpi.b	#$06, d0
	blo.s	CODE_C2A3E3
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	jsr	CODE_C3024A
	move.b	d0, $37(a5)
	ori.b	#$70, $14(a5)			; LDA #$70 : TSB $14
	move.w	#$FA00, d0			; REP #$20 : LDA #$FA00 : STA $1A
	STW	d0, $1A(a5)
	clr.b	$0F(a5)				; SEP #$20
	move.b	#$02, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	move.b	#$04, d0
	jsr	CODE_C03C3C
	move.b	#$0A, d0
	move.b	d0, (W+$0BE8).w
	clr.b	(W+$0BE9).w
CODE_C2A43A:
	rts

CODE_C2A43B:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2A445_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C9E
	rts

DATA_C2A445_68k:
	dc.l	CODE_C2A449
	dc.l	CODE_C2A470

CODE_C2A449:
	jsr	CODE_C10270
	LDW	$08(a5), d0			; REP #$20 : LDA $08
	cmpi.w	#$033E, d0
	blo.s	CODE_C2A46F
	move.w	#$033E, d0
	STW	d0, $08(a5)
	move.b	#$02, d0			; SEP #$20
	move.b	d0, $02(a5)
	move.b	#$3C, d0
	moveq	#$05, d1
	jsr	CODE_C0265B
	move.b	#$31, d0
	jsr	CODE_C031DA
CODE_C2A46F:
	rts

CODE_C2A470:
	move.b	#$04, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	move.w	#$1100, d0			; REP #$20
	STW	d0, (W+$1DFA).w
	move.w	#$0F80, d0
	STW	d0, (W+$1DFC).w
	move.b	#$03, d0			; SEP #$20
	move.b	d0, $35(a5)
	rts

CODE_C2A48B:
	move.b	#$7F, d0
	move.b	d0, $2E(a5)
	subq.b	#1, $35(a5)
	bne.s	CODE_C2A4A4
	move.b	(W+$0BE8).w, d0
	addq.b	#1, d0
	andi.b	#$1F, d0
	move.b	d0, (W+$0BE8).w
	moveq	#0, d1
	move.b	d0, d1				; TAX
	move.b	#$03, d0
	move.b	d0, $35(a5)
	jsr	CODE_C2A814
CODE_C2A4A4:
	jsr	CODE_C2A86D
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 : CMP #$1180 : SEP #$20 : BCC
	cmpi.w	#$1180, d0
	blo.s	CODE_C2A4C0
	move.b	#$06, d0
	move.b	d0, $01(a5)
	move.b	#$3F, d0
	move.b	d0, $2E(a5)
	move.b	#$3C, d0
	move.b	d0, $3B(a5)
	clr.b	$3A(a5)
CODE_C2A4C0:
	jsr	CODE_C03C9E
	jsr	CODE_C2A7DA
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 : SEC : SBC #$0080
	subi.w	#$0080, d0
	cmpi.w	#$1100, d0
	blo.s	CODE_C2A4D7
	move.w	#$1100, d0
CODE_C2A4D7:
	STW	d0, (W+$1DFC).w			; STA $1DFC : SEP #$20
	rts

CODE_C2A4DD:
	bsr.w	CODE_C2A595
	jsr	CODE_C2A86D
	jsr	CODE_C2A699
	jsr	CODE_C2A7DA
	tst.b	$2E(a5)
	bne.s	CODE_C2A4FC
	move.b	#$08, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	clr.b	$03(a5)
	addq.b	#1, (W+$0BE9).w
	move.b	#$80, d0
	move.b	d0, $00(a5)
CODE_C2A4FC:
	jsr	CODE_C03C9E
	rts

CODE_C2A501:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2A506_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C2A506_68k:
	dc.l	CODE_C2A50C
	dc.l	CODE_C2A514
	dc.l	CODE_C2A582

CODE_C2A50C:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$78, d0
	move.b	d0, $35(a5)
CODE_C2A514:
	tst.b	(W+$0BBF).w
	beq.s	CODE_C2A523
	jsr	CODE_C03C9E
	ori.b	#$02, (W+$00BA).w		; LDA #$02 : TSB $00BA
	rts

CODE_C2A523:
	subq.b	#1, $35(a5)
	bne.s	CODE_C2A53E
	clr.b	(W+$0BE9).w
	andi.b	#$FD, (W+$00BA).w		; LDA #$02 : TRB $00BA
	move.b	#$3C, d0
	move.b	d0, $35(a5)
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$0E(a5)
	move.b	#$01, d0
	move.b	d0, $00(a5)
	rts

CODE_C2A53E:
	andi.b	#$FD, (W+$00BA).w		; LDA #$02 : TRB $00BA
	move.b	(W+$00D2).w, d0
	lsr.b	#1, d0
	bcc.s	CODE_C2A552
	jsr	CODE_C03C9E
	ori.b	#$02, (W+$00BA).w		; LDA #$02 : TSB $00BA
CODE_C2A552:
	move.b	$35(a5), d0
	andi.b	#$07, d0
	bne.s	CODE_C2A581
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 : SEC : SBC #$0030 : STA $05
	subi.w	#$0030, d0
	STWB	d0, $05(a5), $06(a5)
	LDW	$08(a5), d0			; LDA $08 : CLC : ADC #$0030 : STA $08
	addi.w	#$0030, d0
	STW	d0, $08(a5)
	move.w	#$007F, d0
	STW	d0, (W+$000C).w
	STW	d0, (W+$000E).w
	jsr	CODE_C10111
	LDWB	$1F(a5), $20(a5), d0		; LDA $1F (odd) : STA $05
	STWB	d0, $05(a5), $06(a5)
	LDWB	$21(a5), $22(a5), d0		; LDA $21 (odd) : STA $08
	STW	d0, $08(a5)			; SEP #$20
CODE_C2A581:
	rts

CODE_C2A582:
	subq.b	#1, $35(a5)
	bne.s	CODE_C2A594
	move.w	#$1300, d0			; REP #$20 : LDA #$1300 : STA $1DFA : SEP #$20
	STW	d0, (W+$1DFA).w
	jsr	CODE_C108EF
CODE_C2A594:
	rts

CODE_C2A595:
	move.b	$2E(a5), d0
	andi.b	#$3F, d0
	lsr.b	#2, d0
	lsl.b	#1, d0
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(DATA_80B39D).l, a0		; REP #$20 : LDA DATA_80B39D,x : STA $38 : SEP #$20
	LDWB	(a0,d1.w), 1(a0,d1.w), d0
	STW	d0, $38(a5)
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2A5AB_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C2A5AB_68k:
	dc.l	CODE_C2A5B1
	dc.l	CODE_C2A5FF
	dc.l	CODE_C2A64B

CODE_C2A5B1:
	bsr.w	CODE_C2A67D
	beq.s	CODE_C2A5FE
	move.b	(W+$0BE8).w, d0
	addq.b	#1, d0
	andi.b	#$1F, d0
	move.b	d0, (W+$0BE8).w
	jsr	CODE_C2A814
	move.b	(W+$0BE8).w, d0
	cmpi.b	#$09, d0
	beq.s	CODE_C2A5CD
	cmpi.b	#$18, d0
	bne.s	CODE_C2A5FE
CODE_C2A5CD:
	tst.b	$3A(a5)
	beq.s	CODE_C2A5E1
CODE_C2A5D1:
	move.b	#$04, d0
	move.b	d0, $02(a5)
	jsr	CODE_C1023D
	andi.b	#$1F, d0
	addi.b	#$1F, d0
	move.b	d0, $34(a5)
	rts

CODE_C2A5E1:
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 : CMP #$11C0 : SEP #$20 : BCS
	cmpi.w	#$11C0, d0
	bhs.s	CODE_C2A5FA
	jsr	CODE_C1023D
	andi.b	#$1F, d0
	cmpi.b	#$10, d0
	blo.s	CODE_C2A5FE
	cmpi.b	#$18, d0
	blo.s	CODE_C2A5D1
CODE_C2A5FA:
	move.b	#$02, d0
	move.b	d0, $02(a5)
CODE_C2A5FE:
	rts

CODE_C2A5FF:
	bsr.w	CODE_C2A67D
	beq.s	CODE_C2A64A
	move.b	(W+$0BE8).w, d0
	subq.b	#1, d0
	andi.b	#$1F, d0
	move.b	d0, (W+$0BE8).w
	jsr	CODE_C2A83F
	move.b	(W+$0BE8).w, d0
	cmpi.b	#$09, d0
	beq.s	CODE_C2A61B
	cmpi.b	#$18, d0
	bne.s	CODE_C2A64A
CODE_C2A61B:
	tst.b	$3A(a5)
	beq.s	CODE_C2A62F
CODE_C2A61F:
	move.b	#$04, d0
	move.b	d0, $02(a5)
	jsr	CODE_C1023D
	andi.b	#$1F, d0
	addi.b	#$1F, d0
	move.b	d0, $34(a5)
	rts

CODE_C2A62F:
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 : CMP #$1140 : SEP #$20 : BCC
	cmpi.w	#$1140, d0
	blo.s	CODE_C2A648
	jsr	CODE_C1023D
	andi.b	#$1F, d0
	cmpi.b	#$10, d0
	blo.s	CODE_C2A64A
	cmpi.b	#$18, d0
	blo.s	CODE_C2A61F
CODE_C2A648:
	clr.b	$02(a5)
CODE_C2A64A:
	rts

CODE_C2A64B:
	bsr.s	CODE_C2A67D
	beq.s	CODE_C2A67C
	subq.b	#1, $34(a5)
	bne.s	CODE_C2A67C
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05
	cmpi.w	#$11C0, d0
	blo.s	CODE_C2A661
	moveq	#$02, d1
	bra.s	CODE_C2A678

CODE_C2A661:
	cmpi.w	#$1140, d0
	bhs.s	CODE_C2A66A
	moveq	#0, d1
	bra.s	CODE_C2A678

CODE_C2A66A:
	jsr	CODE_C1023D			; SEP #$20
	moveq	#0, d1
	cmpi.b	#$80, d0
	blo.s	CODE_C2A678
	moveq	#$02, d1
CODE_C2A678:
	move.b	d1, $02(a5)			; SEP #$20 : STX $02
CODE_C2A67C:
	rts

CODE_C2A67D:
	LDW	$38(a5), d0			; REP #$20 : LDA $38 : CLC : ADC $35 (odd) : STA $35
	LDWB	$35(a5), $36(a5), d3
	add.w	d3, d0
	STWB	d0, $35(a5), $36(a5)
	move.b	$36(a5), d0			; SEP #$20
	cmpi.b	#$03, d0
	blo.s	CODE_C2A696
	subq.b	#3, d0
	move.b	d0, $36(a5)
	move.b	#$01, d0			; Z=0 return
	rts

CODE_C2A696:
	moveq	#0, d0				; Z=1 return
	rts
