; ---------------------------------------------------------------------------
; unit196: Bank $C2 boss/enemy AI routines (CODE_C28925..CODE_C28B9C).
; D = $19C0 (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C28925:
	move.b	(W+$0C02).w, d0
	cmpi.b	#$00, d0
	beq.s	CODE_C28936
	move.b	#$0C, d0
	move.b	d0, $39(a5)
	move.b	#$0A, d0
CODE_C28932:
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C28936:
	rts

CODE_C2893D:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$80, d0
	move.b	d0, $32(a5)
CODE_C2894B:
	subq.b	#1, $32(a5)
	bne.s	CODE_C2895D
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
	move.b	#$50, d0
	move.b	d0, $32(a5)
CODE_C2895D:
	rts

CODE_C28963:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2896D_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10301
	rts

DATA_C2896D_68k:
	dc.l	CODE_C2897D
	dc.l	CODE_C2899C
	dc.l	CODE_C289C3
	dc.l	CODE_C289EB
	dc.l	CODE_C28A12
	dc.l	CODE_C28A3B
	dc.l	CODE_C28A91
	dc.l	CODE_C28AB2

CODE_C2897D:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$04, d0
	jsr	CODE_C03C3C
	move.w	#$B158, d0			; REP #$20 : LDA #DATA_80B158
	STWB	d0, $23(a5), $24(a5)
	move.b	#$07, d0			; SEP #$20
	move.b	d0, $32(a5)
	jsr	CODE_C30163
	move.b	#$0C, d0
	move.b	d0, $39(a5)
CODE_C2899C:
	subq.b	#1, $32(a5)
	bne.s	CODE_C289C2
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	d0, $29(a5)
	move.b	#$05, d0
	jsr	CODE_C03C3C
	move.w	#$B161, d0			; REP #$20 : LDA #DATA_80B161
	STWB	d0, $23(a5), $24(a5)
	move.w	#$0820, d0
	STW	d0, $1A(a5)
	clr.w	$18(a5)
	clr.b	$1D(a5)				; STZ $1D (odd, 16-bit)
	clr.b	$1E(a5)
	move.b	#$40, d0			; SEP #$20
	move.b	d0, $1C(a5)
CODE_C289C2:
	rts

CODE_C289C3:
	move.w	#$B16A, d0			; REP #$20 : LDA #DATA_80B16A
	STWB	d0, $23(a5), $24(a5)
	LDW	$1A(a5), d0
	cmpi.w	#$0300, d0
	bhs.s	CODE_C289E6			; SEP #$20 : BCS
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	#$06, d0
	jsr	CODE_C03C3C
	move.w	#$B16A, d0			; REP #$20 : LDA #DATA_80B16A
	STWB	d0, $23(a5), $24(a5)
CODE_C289E6:
	jsr	CODE_C102A9
	rts

CODE_C289EB:
	LDW	$1A(a5), d0			; REP #$20 : LDA $1A : CMP #$FF00
	cmpi.w	#$FF00, d0
	bpl.s	CODE_C28A0D			; SEP #$20 : BPL
	move.b	#$08, d0
	move.b	d0, $03(a5)
	move.b	#$0C, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $33(a5)
	move.w	#$B173, d0			; REP #$20 : LDA #DATA_80B173
	STWB	d0, $23(a5), $24(a5)
CODE_C28A0D:
	jsr	CODE_C102A9
	rts

CODE_C28A12:
	move.b	$33(a5), d0
	lsl.b	#1, d0
	moveq	#0, d1
	move.b	d0, d1
	LDW	$08(a5), d0			; REP #$20 : SEC : LDA $08
	lea	(DATA_80B1A5).l, a0
	LDWB	(a0,d1.w), 1(a0,d1.w), d3
	sub.w	d3, d0				; SBC DATA_80B1A5,x
	LDW	(W+$1E00).w, d3
	cmp.w	d3, d0				; CMP $1E00
	blo.s	CODE_C28A36			; SEP #$20 : BCC
	move.b	#$0A, d0
	move.b	d0, $03(a5)
	move.w	#$B185, d0			; REP #$20 : LDA #DATA_80B185
	STWB	d0, $23(a5), $24(a5)
	move.b	#$04, d0			; SEP #$20
	move.b	d0, $32(a5)
CODE_C28A36:
	jsr	CODE_C102A9
	rts

CODE_C28A3B:
	jsr	CODE_C102A9
	move.b	$33(a5), d0
	bne.s	CODE_C28A47
	subq.b	#1, $32(a5)
	bne	CODE_C28A90
CODE_C28A47:
	jsr	CODE_C1083B
	bne.s	CODE_C28A7B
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
	move.w	#$0022, d0			; REP #$21 : LDA #$0022
	bne.s	CODE_C28A6D			; BVS
	move.w	#$FFDE, d0
CODE_C28A6D:
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; ADC $05 (C=0)
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)
	move.w	#$FFF6, d0			; CLC : LDA #$FFF6
	LDW	$08(a5), d3
	add.w	d3, d0				; ADC $08
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)
CODE_C28A7B:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C28F72
	move.b	#$08, d0
	move.b	d0, $03(a5)
	addq.b	#1, $33(a5)
	move.b	$33(a5), d0
	cmpi.b	#$03, d0
	blo.s	CODE_C28A90
	move.b	#$0C, d0
	move.b	d0, $03(a5)
CODE_C28A90:
	rts

CODE_C28A91:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq.s	CODE_C28AAD
	move.b	#$0E, d0
	move.b	d0, $03(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$08, d0
	move.b	d0, $32(a5)
	clr.b	$29(a5)
	move.b	#$4E, d0
	jsr	CODE_C031DA
CODE_C28AAD:
	jsr	CODE_C102A9
	rts

CODE_C28AB2:
	subq.b	#1, $32(a5)
	bne.s	CODE_C28ABC
	move.b	#$08, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C28ABC:
	rts

CODE_C28ABD:
	jsr	CODE_C1023D
	andi.b	#$0F, d0
	moveq	#0, d1
	move.b	d0, d1
	lea	(DATA_80B1AB).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $02(a5)
	move.b	#$0C, d0
	move.b	d0, $39(a5)
	rts

CODE_C28ACE:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C28AD8_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10301
	rts

DATA_C28AD8_68k:
	dc.l	CODE_C28AE4
	dc.l	CODE_C28B0D
	dc.l	CODE_C28B57
	dc.l	CODE_C28B7A
	dc.l	CODE_C28B9D
	dc.l	CODE_C28BC0

CODE_C28AE4:
	jsr	CODE_C30163
CODE_C28AE8:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	addq.b	#1, $3A(a5)
	btst	#6, $14(a5)			; BIT $14
	move.w	#$0200, d0			; REP #$20 : LDA #$0200
	bne.s	CODE_C28B00			; BVS
	move.w	#$FE00, d0
CODE_C28B00:
	STW	d0, $18(a5)
	clr.b	$1D(a5)				; STZ $1D (odd, 16-bit)
	clr.b	$1E(a5)
	move.w	#$B14F, d0			; LDA #DATA_80B14F
	STWB	d0, $23(a5), $24(a5)
	clr.b	$25(a5)				; SEP #$20 : STZ $25
CODE_C28B0D:
	move.b	$25(a5), d0
	andi.b	#$0C, d0
	beq.s	CODE_C28B16
	jmp	CODE_C28BD5

CODE_C28B16:
	LDW	$08(a5), d0			; REP #$21 : LDA $08
	addi.w	#$FFE0, d0			; ADC #$FFE0 (C=0)
	LDW	(W+$0C08).w, d3
	cmp.w	d3, d0				; CMP $0C08
	bhs.s	CODE_C28B42			; SEP #$20 : BCS
	move.b	(W+$0C63).w, d0
	andi.b	#$80, d0
	beq.s	CODE_C28B42
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$04, d0
	jsr	CODE_C03C3C
	move.b	#$07, d0
	move.b	d0, $32(a5)
	move.w	#$B158, d0			; REP #$20 : LDA #DATA_80B158
	STWB	d0, $23(a5), $24(a5)
CODE_C28B42:
	jsr	CODE_C10257
	move.b	$13(a5), d0
	cmpi.b	#$10, d0
	beq.s	CODE_C28B50
	cmpi.b	#$0C, d0
	bne.s	CODE_C28B56
CODE_C28B50:
	move.b	#$4E, d0
	jsr	CODE_C031DA
CODE_C28B56:
	rts

CODE_C28B57:
	subq.b	#1, $32(a5)
	bne.s	CODE_C28B79
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.w	#$0500, d0			; REP #$20
	STW	d0, $1A(a5)
	move.w	#$B161, d0			; LDA #DATA_80B161
	STWB	d0, $23(a5), $24(a5)
	move.b	#$40, d0			; SEP #$20
	move.b	d0, $1C(a5)
	move.b	#$05, d0
	jsr	CODE_C03C3C
	addq.b	#1, $29(a5)
CODE_C28B79:
	rts

CODE_C28B7A:
	LDW	$1A(a5), d0			; REP #$20 : LDA $1A : CMP #$0300
	cmpi.w	#$0300, d0
	bhs.s	CODE_C28B98			; SEP #$20 : BCS
	move.b	#$08, d0
	move.b	d0, $03(a5)
	move.b	#$06, d0
	jsr	CODE_C03C3C
	move.w	#$B16A, d0			; REP #$20 : LDA #DATA_80B16A
	STWB	d0, $23(a5), $24(a5)
CODE_C28B98:
	jsr	CODE_C102A9
	rts
