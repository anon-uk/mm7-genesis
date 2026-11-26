; ---------------------------------------------------------------------------
; unit197: Bank $C2 boss/enemy AI routines (CODE_C28B9D..CODE_C28E13).
; D = $19C0 (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C28B9D:
	LDW	$1A(a5), d0			; REP #$20 : LDA $1A : CMP #$FF00
	cmpi.w	#$FF00, d0
	bpl.s	CODE_C28BBB			; SEP #$20 : BPL
	move.b	#$0A, d0
	move.b	d0, $03(a5)
	move.b	#$07, d0
	jsr	CODE_C03C3C
	move.w	#$B173, d0			; REP #$20 : LDA #DATA_80B173
	STWB	d0, $23(a5), $24(a5)
CODE_C28BBB:
	jsr	CODE_C102A9
	rts

CODE_C28BC0:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq.s	CODE_C28BE1
	move.b	#$4E, d0
	jsr	CODE_C031DA
	move.b	$25(a5), d0
	andi.b	#$0C, d0
	bne.s	CODE_C28BD5
	jmp	CODE_C28AE8

CODE_C28BD5:
	move.b	$39(a5), d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	$14(a5), d0
	eori.b	#$40, d0
	move.b	d0, $14(a5)
CODE_C28BE1:
	jsr	CODE_C102A9
	rts

CODE_C28BE6:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C28C07_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	$38(a5), d0
	bne.s	CODE_C28C02
	move.b	$33(a5), d0
	lsl.b	#1, d0
	moveq	#0, d1
	move.b	d0, d1
	LDW	$1A(a5), d0			; REP #$20 : LDA $1A
	lea	(DATA_80B1DB).l, a0
	LDWB	(a0,d1.w), 1(a0,d1.w), d3
	cmp.w	d3, d0				; CMP DATA_80B1DB,x
	bpl.s	CODE_C28C02			; SEP #$20 : BPL
	move.b	#$0A, d0
	move.b	d0, $03(a5)
CODE_C28C02:
	jsr	CODE_C10301
	rts

DATA_C28C07_68k:
	dc.l	CODE_C28C17
	dc.l	CODE_C28C53
	dc.l	CODE_C28C6D
	dc.l	CODE_C28C90
	dc.l	CODE_C28CB3
	dc.l	CODE_C28CCC
	dc.l	CODE_C28CE5
	dc.l	CODE_C28D24

CODE_C28C17:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$04, d0
	jsr	CODE_C03C3C
	move.b	#$07, d0
	move.b	d0, $32(a5)
	clr.b	$38(a5)
	jsr	CODE_C1023D
	andi.b	#$03, d0
	move.b	d0, $33(a5)
	btst	#6, $14(a5)			; BIT $14
	move.w	#$0120, d0			; REP #$20 : LDA #$0120
	bne.s	CODE_C28C3B			; BVS
	move.w	#$FEE0, d0
CODE_C28C3B:
	STW	d0, $18(a5)
	move.w	#$0820, d0
	STW	d0, $1A(a5)
	clr.b	$1D(a5)				; STZ $1D (odd, 16-bit)
	clr.b	$1E(a5)
	move.w	#$B158, d0			; LDA #DATA_80B158
	STWB	d0, $23(a5), $24(a5)
	move.b	#$40, d0			; SEP #$20
	move.b	d0, $1C(a5)
	move.b	#$10, d0
	move.b	d0, $39(a5)
CODE_C28C53:
	subq.b	#1, $32(a5)
	bne.s	CODE_C28C6C
	addq.b	#1, $29(a5)
CODE_C28C59:
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$05, d0
	jsr	CODE_C03C3C
	move.w	#$B161, d0			; REP #$20 : LDA #DATA_80B161
	STWB	d0, $23(a5), $24(a5)
CODE_C28C6C:
	rts

CODE_C28C6D:
	LDW	$1A(a5), d0			; REP #$20 : LDA $1A : CMP #$0300
	cmpi.w	#$0300, d0
	bhs.s	CODE_C28C8B			; SEP #$20 : BCS
CODE_C28C78:
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	#$06, d0
	jsr	CODE_C03C3C
	move.w	#$B16A, d0			; REP #$20 : LDA #DATA_80B16A
	STWB	d0, $23(a5), $24(a5)
CODE_C28C8B:
	jsr	CODE_C102A9
	rts

CODE_C28C90:
	LDW	$1A(a5), d0			; REP #$20 : LDA $1A : CMP #$FF00
	cmpi.w	#$FF00, d0
	bpl.s	CODE_C28CAE			; SEP #$20 : BPL
CODE_C28C9B:
	move.b	#$08, d0
	move.b	d0, $03(a5)
	move.b	#$07, d0
	jsr	CODE_C03C3C
	move.w	#$B173, d0			; REP #$20 : LDA #DATA_80B173
	STWB	d0, $23(a5), $24(a5)
CODE_C28CAE:
	jsr	CODE_C102A9
	rts

CODE_C28CB3:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq.s	CODE_C28CC7
	clr.b	$29(a5)
	move.b	#$0E, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$4E, d0
	jsr	CODE_C031DA
CODE_C28CC7:
	jsr	CODE_C102A9
	rts

CODE_C28CCC:
	move.b	#$0C, d0
	move.b	d0, $03(a5)
	move.b	#$0D, d0
	jsr	CODE_C03C3C
	move.b	#$0C, d0
	move.b	d0, $32(a5)
	addq.b	#1, $38(a5)
	move.w	#$B18E, d0			; REP #$20 : LDA #DATA_80B18E
	STWB	d0, $23(a5), $24(a5)
CODE_C28CE5:
	subq.b	#1, $32(a5)
	bne.s	CODE_C28D1F
	jsr	CODE_C108C5
	bne.s	CODE_C28D0F
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)
	move.b	#$14, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$02, d0
	move.b	d0, $0B(a0,d1.w)
	move.b	$14(a5), d0
	move.b	d0, $14(a0,d1.w)
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 : STA $0005,x
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)
	LDW	$08(a5), d0			; LDA $08 : STA $0008,x
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)
CODE_C28D0F:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$27, d0
	jsr	CODE_C031DA
	move.b	#$0E, d0
	move.b	d0, $03(a5)
	move.b	#$08, d0
	move.b	d0, $32(a5)
CODE_C28D1F:
	jsr	CODE_C102A9
	rts

CODE_C28D24:
	subq.b	#1, $32(a5)
	bne.s	CODE_C28D4A
	move.b	#$06, d0
	move.b	d0, $33(a5)
CODE_C28D2C:
	subq.b	#1, $33(a5)
	subq.b	#1, $33(a5)
	beq.s	CODE_C28D3F
	moveq	#0, d1
	move.b	$33(a5), d1
	LDW	$1A(a5), d0			; REP #$20 : LDA $1A
	lea	(DATA_80B1E3).l, a0
	LDWB	(a0,d1.w), 1(a0,d1.w), d3
	cmp.w	d3, d0				; CMP DATA_80B1E3,x
	bpl.s	CODE_C28D2C			; SEP #$20 : BPL
CODE_C28D3F:
	moveq	#0, d1
	move.b	$33(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C28D44_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C28D44_68k:
	dc.l	CODE_C28C59
	dc.l	CODE_C28C78
	dc.l	CODE_C28C9B

CODE_C28D4A:
	jsr	CODE_C102A9
	rts

CODE_C28D4F:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C28D54_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C28D54_68k:
	dc.l	CODE_C28D58
	dc.l	CODE_C28D66

CODE_C28D58:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$10, d0
	move.b	d0, $32(a5)
CODE_C28D66:
	subq.b	#1, $32(a5)
	bne.s	CODE_C28D7C
	jsr	CODE_C1023D
	andi.b	#$0F, d0
	moveq	#0, d1
	move.b	d0, d1
	lea	(DATA_80B1BB).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$10, d0
	move.b	d0, $39(a5)
CODE_C28D7C:
	rts

CODE_C28D7D:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C28D82_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C28D82_68k:
	dc.l	CODE_C28D88
	dc.l	CODE_C28DA3
	dc.l	CODE_C28E14

CODE_C28D88:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$08, d0
	jsr	CODE_C03C3C
	move.b	#$20, d0
	move.b	d0, $32(a5)
	move.b	#$06, d0
	move.b	d0, $39(a5)
	move.w	#$B17C, d0			; REP #$20 : LDA #DATA_80B17C
	STWB	d0, $23(a5), $24(a5)
CODE_C28DA3:
	subq.b	#1, $32(a5)
	bne	CODE_C28E13
	jsr	CODE_C1083B
	bne.s	CODE_C28DDB
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)
	move.b	#$25, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$08, d0
	move.b	d0, $0B(a0,d1.w)
	move.b	$14(a5), d0
	move.b	d0, $14(a0,d1.w)
	btst	#6, $14(a5)			; BIT $14
	move.w	#$0003, d0			; REP #$21 : LDA #$0003
	bne.s	CODE_C28DCD			; BVS
	move.w	#$FFFD, d0
CODE_C28DCD:
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; ADC $05 (C=0)
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)
	move.w	#$FFDC, d0			; CLC : LDA #$FFDC
	LDW	$08(a5), d3
	add.w	d3, d0				; ADC $08
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)
CODE_C28DDB:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C108C5
	bne.s	CODE_C28E03
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)
	move.b	#$14, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$06, d0
	move.b	d0, $0B(a0,d1.w)
	move.b	$14(a5), d0
	move.b	d0, $14(a0,d1.w)
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 : STA $0005,x
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)
	LDW	$08(a5), d0			; LDA $08 : STA $0008,x
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)
CODE_C28E03:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$27, d0
	jsr	CODE_C031DA
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$20, d0
	move.b	d0, $32(a5)
CODE_C28E13:
	rts
