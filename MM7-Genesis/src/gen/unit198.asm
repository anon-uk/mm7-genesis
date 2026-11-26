; ---------------------------------------------------------------------------
; unit198: Bank $C2 boss/enemy AI routines (CODE_C28E14..CODE_C291BD).
; D = $19C0 / $1A00 / ???? (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C28E14:
	subq.b	#1, $32(a5)
	bne.s	CODE_C28E1E
	move.b	#$12, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C28E1E:
	rts

CODE_C28E1F:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C28E24_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C28E24_68k:
	dc.l	CODE_C28E28
	dc.l	CODE_C28E36

CODE_C28E28:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$08, d0
	move.b	d0, $32(a5)
CODE_C28E36:
	subq.b	#1, $32(a5)
	bne.s	CODE_C28E54
	move.b	#$0A, d0
	moveq	#0, d1
	move.b	$3A(a5), d1
	beq.s	CODE_C28E4A
	jsr	CODE_C1023D
	andi.b	#$0F, d0
	moveq	#0, d1
	move.b	d0, d1
	lea	(DATA_80B1CB).l, a0
	move.b	(a0,d1.w), d0
CODE_C28E4A:
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	clr.b	$3A(a5)
	move.b	#$06, d0
	move.b	d0, $39(a5)
CODE_C28E54:
	rts

CODE_C28F72:
	jsr	CODE_C108C5
	bne.s	CODE_C28F96
	lea	(W).w, a0
	move.b	#$02, d0
	move.b	d0, (a0,d1.w)
	move.b	#$14, d0
	move.b	d0, $0A(a0,d1.w)
	clr.b	$0B(a0,d1.w)
	move.b	$14(a5), d0
	move.b	d0, $14(a0,d1.w)
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 : STA $0005,x
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)
	LDW	$08(a5), d0			; LDA $08 : STA $0008,x
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)
CODE_C28F96:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$27, d0
	jsr	CODE_C031DA
	rts

CODE_C28F9F:
	moveq	#0, d1
	move.b	$0B(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C28FA4_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C28FA4_68k:
	dc.l	CODE_C28FAC
	dc.l	CODE_C29061
	dc.l	CODE_C2935B
	dc.l	CODE_C29492

CODE_C28FAC:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C28FC0_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C9E
	clr.b	$30(a5)
	jsr	CODE_C30450
	jsr	CODE_C3054F
	rts

DATA_C28FC0_68k:
	dc.l	CODE_C28FC6
	dc.l	CODE_C29003
	dc.l	CODE_C2905C

CODE_C28FC6:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	d0, $29(a5)
	move.b	d0, $2E(a5)
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D4C).l, d0		; LDA.l $7EFD4C
	move.b	d0, $15(a5)
	move.b	(WRAM7E+$7E4C).l, d0		; LDA.l $7EFE4C
	andi.b	#$F1, d0
	ori.b	#$28, d0
	move.b	d0, $14(a5)
	move.b	#$46, d0
	move.b	d0, $12(a5)
	move.b	#$02, d0
	move.b	d0, $31(a5)
	clr.b	$2F(a5)
	LDW	(W+$1E00).w, d0			; REP #$21 : LDA $1E00 : STA $08
	STW	d0, $08(a5)
	move.w	#$B1E9, d0			; LDA #DATA_80B1E9 : STA $23
	STWB	d0, $23(a5), $24(a5)
	clr.b	$25(a5)				; SEP #$20 : STZ $25
	move.b	#$0A, d0
	jsr	CODE_C03C3C
	rts

CODE_C29003:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C29008_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C29008_68k:
	dc.l	CODE_C2900A

CODE_C2900A:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C29010_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts

DATA_C29010_68k:
	dc.l	CODE_C29016
	dc.l	CODE_C29033
	dc.l	CODE_C29040

CODE_C29016:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.w	#$FF00, d0			; REP #$20
	STW	d0, $1A(a5)
	clr.w	$18(a5)
	move.b	#$40, d0			; SEP #$20
	move.b	d0, $1C(a5)
	move.b	#$20, d0
	move.b	d0, $32(a5)
	move.b	#$5D, d0
	jsr	CODE_C031DA
CODE_C29033:
	subq.b	#1, $32(a5)
	bne.s	CODE_C2903B
	move.b	#$04, d0
	move.b	d0, $03(a5)
CODE_C2903B:
	jsr	CODE_C102A9
	rts

CODE_C29040:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq.s	CODE_C29053
	move.b	#$04, d0
	move.b	d0, $01(a5)
	move.b	#$38, d0
	jsr	CODE_C031DA
	jsr	CODE_C29679
CODE_C29053:
	jsr	CODE_C102A9
	jsr	CODE_C10301
	rts

CODE_C2905C:
	jsr	CODE_C108EF
	rts

CODE_C29061:
	move.b	(W+$0BEF).w, d0
	bne.s	CODE_C2908E
	move.b	$3C(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C290A8_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	$2E(a5), d0
	move.b	d0, $35(a5)
	move.b	#$02, d0
	move.b	d0, $30(a5)
	jsr	CODE_C30450
	beq.s	CODE_C290A3
	bpl.s	CODE_C29097
	move.b	$34(a5), d0
	bne.s	CODE_C29097
	LDW	$0C(a5), d1			; REP #$10 : LDX $0C
	lea	(W).w, a0
	move.b	#$80, d0
	move.b	d0, $3E(a0,d1.w)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
CODE_C2908E:
	jsr	CODE_C10165
	jsr	CODE_C108EF
	rts

CODE_C29097:
	move.b	#$0E, d0
	andi.b	#$F1, $14(a5)			; TRB $14
	move.b	$34(a5), d0
	beq.s	CODE_C290A3
	move.b	$35(a5), d0
	move.b	d0, $2E(a5)
CODE_C290A3:
	jsr	CODE_C3054F
	rts

DATA_C290A8_68k:
	dc.l	CODE_C290AE
	dc.l	CODE_C290F0
	dc.l	CODE_C292B7

CODE_C290AE:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	d0, $29(a5)
	move.b	d0, $34(a5)
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D4C).l, d0		; LDA.l $7EFD4C
	move.b	d0, $15(a5)
	move.b	(WRAM7E+$7E4C).l, d0		; LDA.l $7EFE4C
	andi.b	#$F1, d0
	ori.b	#$28, d0
	move.b	d0, $3C(a5)
	move.b	d0, $14(a5)
	move.b	#$46, d0
	move.b	d0, $12(a5)
	move.b	#$03, d0
	move.b	d0, $31(a5)
	move.b	#$40, d0
	move.b	d0, $2E(a5)
	clr.b	$2F(a5)
	move.w	#$B1E9, d0			; REP #$21 : LDA #DATA_80B1E9 : STA $23
	STWB	d0, $23(a5), $24(a5)
	clr.b	$25(a5)				; SEP #$20
	move.b	#$0A, d0
	jsr	CODE_C03C3C
	move.b	#$08, d0
	move.b	d0, $36(a5)
	rts

CODE_C290F0:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2911A_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	$36(a5), d0
	andi.b	#$03, d0
	bne.s	CODE_C29101
	move.b	#$51, d0
	jsr	CODE_C031DA
CODE_C29101:
	andi.b	#$F1, $14(a5)			; LDA #$0E : TRB $14
	move.b	$36(a5), d0
	addq.b	#1, d0
	andi.b	#$07, d0
	move.b	d0, $36(a5)
	andi.b	#$04, d0
	beq.s	CODE_C29115
	move.b	$36(a5), d0
	lsl.b	#1, d0
	bra.s	CODE_C29117

CODE_C29115:
	move.b	#$08, d0
CODE_C29117:
	or.b	d0, $14(a5)			; TSB $14
	rts

DATA_C2911A_68k:
	dc.l	CODE_C29124
	dc.l	CODE_C2917B
	dc.l	CODE_C291E1
	dc.l	CODE_C29261
	dc.l	CODE_C292A5

CODE_C29124:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C29137_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.w	#$0C00, d1			; REP #$10 : LDX #$0C00
	jsr	CODE_C10A4A
	jsr	CODE_C03C9E
	rts

DATA_C29137_68k:
	dc.l	CODE_C2913D
	dc.l	CODE_C29145
	dc.l	CODE_C29161

CODE_C2913D:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$20, d0
	move.b	d0, $32(a5)
CODE_C29145:
	subq.b	#1, $32(a5)
	bne.s	CODE_C29160
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$08, d0
	jsr	CODE_C03C3C
	move.w	#$B1F6, d0			; REP #$20 : LDA #DATA_80B1F6
	STWB	d0, $23(a5), $24(a5)
	move.b	#$20, d0			; SEP #$20
	move.b	d0, $32(a5)
CODE_C29160:
	rts

CODE_C29161:
	subq.b	#1, $32(a5)
	bne.s	CODE_C2917A
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$10, d0
	jsr	CODE_C03C3C
	move.w	#$B1FF, d0			; REP #$20 : LDA #DATA_80B1FF
	STWB	d0, $23(a5), $24(a5)
CODE_C2917A:
	rts

CODE_C2917B:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C29196_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10301
	move.w	#$0C00, d1			; REP #$10 : LDX #$0C00
	jsr	CODE_C10A4A
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

DATA_C29196_68k:
	dc.l	CODE_C2919E
	dc.l	CODE_C291A6
	dc.l	CODE_C291BE
	dc.l	CODE_C291CF

CODE_C2919E:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$48, d0
	move.b	d0, $32(a5)
CODE_C291A6:
	subq.b	#1, $32(a5)
	bne.s	CODE_C291BD
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.w	#$FF00, d0			; REP #$20
	STW	d0, $1A(a5)
	clr.w	$18(a5)
	move.b	#$60, d0			; SEP #$20
	move.b	d0, $1C(a5)
CODE_C291BD:
	rts
