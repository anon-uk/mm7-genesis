; ---------------------------------------------------------------------------
; unit455: Super Adapter stand/walk/jump/fall states
; (CODE_C137CC..CODE_C139D1). Hand-translated from Routine_Macros_MM7.asm.
; D = $0C00 (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C137CC:
	btst	#6, $17(a5)			; BIT $17 : BVS
	bne.s	CODE_C137E6
	jsr	CODE_C13063
	beq.s	CODE_C137E6
	jsr	CODE_C12B98
	bcs.s	CODE_C137E6			; carry return
	tst.b	$62(a5)
	beq.s	CODE_C137E1
	jmp	CODE_C132A5

CODE_C137E1:
	clr.b	$62(a5)
	jmp	CODE_C1329C

CODE_C137E6:
	tst.b	$62(a5)
	beq.s	CODE_C137EC
	subq.b	#1, $62(a5)
CODE_C137EC:
	jsr	CODE_C1326E
	rts

CODE_C137F0:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : BNE
	bne.s	CODE_C13811
	move.b	#$02, $03(a5)
	move.b	#$2B, d0
	jsr	CODE_C14099
	clr.b	$77(a5)
	move.w	#$FF00, d1			; REP #$10 : LDX #$FF00
	btst	#6, $14(a5)			; BIT $14 : BVC
	beq.s	CODE_C1380B
	move.w	#$0100, d1			; LDX #$0100
CODE_C1380B:
	STW	d1, $18(a5)			; STX $18
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	bra.s	CODE_C13815

CODE_C13811:
	clr.b	$18(a5)
	clr.b	$19(a5)
CODE_C13815:
	tst.b	$76(a5)
	beq.s	CODE_C1381F
	jsr	CODE_C13293
	jmp	CODE_C13785

CODE_C1381F:
	moveq	#$2C, d1
	jsr	CODE_C14118
	moveq	#$2B, d1
	jsr	CODE_C140B4
	jsr	CODE_C1291C
	move.b	$45(a5), d0
	btst	#7, d0				; BIT #$80 : BEQ
	beq.s	CODE_C13835
	jmp	CODE_C132B7

CODE_C13835:
	jsr	CODE_C12B98
	bcs.s	CODE_C1384C			; carry return
	jsr	CODE_C1326E
	jsr	CODE_C12B11
	jsr	CODE_C1285A
	jsr	CODE_C10257
	jsr	CODE_C13063
	bne.s	CODE_C1384F
CODE_C1384C:
	jmp	CODE_C13293

CODE_C1384F:
	move.b	$17(a5), d0
	andi.b	#$8F, d0
	beq.s	CODE_C13878
	move.b	$17(a5), d0
	andi.b	#$0F, d0
	beq.s	CODE_C1385C
	subq.b	#1, d0
CODE_C1385C:
	move.b	d0, (W+$0000).w
	move.b	$17(a5), d0
	andi.b	#$F0, d0
	or.b	(W+$0000).w, d0
	move.b	d0, $17(a5)
	andi.b	#$70, d0
	lsr.b	#4, d0
	addi.b	#$0A, d0
	moveq	#0, d1
	move.b	d0, d1				; TAX
	jsr	CODE_C130CD
	jmp	CODE_C132AE

CODE_C13878:
	rts

CODE_C13879:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : JMP (DATA_C1387E,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C1387E_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C1387E_68k:
	dc.l	CODE_C13884
	dc.l	CODE_C1388F
	dc.l	CODE_C13889

CODE_C13884:
	move.b	#$0A, d0
	jsr	CODE_C14099
CODE_C13889:
	move.b	#$02, $03(a5)
	clr.b	$77(a5)
CODE_C1388F:
	tst.b	$76(a5)
	beq.s	CODE_C13899
	jsr	CODE_C13293
	jmp	CODE_C13785

CODE_C13899:
	moveq	#$0B, d1
	jsr	CODE_C14118
	moveq	#$0A, d1
	jsr	CODE_C140B4
	jsr	CODE_C1291C
	move.b	$45(a5), d0
	btst	#7, d0				; BIT #$80 : BEQ
	beq.s	CODE_C138AF
	jmp	CODE_C132B7

CODE_C138AF:
	jsr	CODE_C13063
	bne.s	CODE_C138B7
CODE_C138B4:
	jmp	CODE_C1328D

CODE_C138B7:
	move.w	#$FE80, d1			; REP #$10 : LDX #$FE80
	btst	#1, d0				; BIT #$02 : BNE
	bne.s	CODE_C138C3
	move.w	#$0180, d1			; LDX #$0180
CODE_C138C3:
	STW	d1, $18(a5)			; STX $18
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	jsr	CODE_C12B98
	bcs.s	CODE_C138B4			; carry return
	jsr	CODE_C1326E
	jsr	CODE_C12B11
	jsr	CODE_C1285A
	jsr	CODE_C10257
	rts

CODE_C138DA:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : BNE
	bne.s	CODE_C138F7
	move.b	#$02, $03(a5)
	move.b	#$0D, d0
	jsr	CODE_C14099
	LDWB	$5B(a5), $5C(a5), d0		; REP #$20 : LDA $5B (odd)
	STW	d0, $1A(a5)			; STA $1A
	clr.w	$4C(a5)				; STZ $4C : SEP #$20
	move.b	#$06, d0
	jsr	CODE_C03205
CODE_C138F7:
	moveq	#$0E, d1
	jsr	CODE_C140E0
	moveq	#$0D, d1
	jsr	CODE_C140B4
	move.b	$41(a5), d0
	btst	#7, d0				; BIT #$80 : BEQ
	beq.s	CODE_C13944
CODE_C13907:
	tst.b	$77(a5)
	bne.s	CODE_C13914
	move.b	$45(a5), d0
	btst	#7, d0				; BIT #$80 : BEQ
	beq.s	CODE_C13914
	jmp	CODE_C1411E

CODE_C13914:
	jsr	CODE_C12892
	move.b	$5A(a5), d0
	btst	#0, d0				; BIT #$01 : BNE
	bne.s	CODE_C13944
	clr.b	$18(a5)
	clr.b	$19(a5)
	jsr	CODE_C13063
	beq.s	CODE_C13936
	move.w	#$FE80, d1			; REP #$10 : LDX #$FE80
	btst	#1, d0				; BIT #$02 : BNE
	bne.s	CODE_C13932
	move.w	#$0180, d1			; LDX #$0180
CODE_C13932:
	STW	d1, $18(a5)			; STX $18
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
CODE_C13936:
	jsr	CODE_C12887
	jsr	CODE_C102A9
	jsr	CODE_C1119A
	tst.b	$1B(a5)				; LDA $1B : BPL
	bpl.s	CODE_C13947
CODE_C13944:
	jmp	CODE_C132C0

CODE_C13947:
	rts

CODE_C13948:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : JMP (DATA_C1394D,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C1394D_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C1394D_68k:
	dc.l	CODE_C1396F
	dc.l	CODE_C13980
	dc.l	CODE_C13977
	dc.l	CODE_C13964
	dc.l	CODE_C13957

CODE_C13957:
	move.w	#$0400, d0			; REP #$20 : LDA #$0400
	STW	d0, $1A(a5)			; STA $1A
	clr.w	$4C(a5)				; STZ $4C : SEP #$20
	bra.s	CODE_C13977

CODE_C13964:
	LDW	$08(a5), d0			; REP #$21 : LDA $08
	addi.w	#$000B, d0			; ADC #$000B (C=0)
	STW	d0, $08(a5)			; STA $08 : SEP #$20
CODE_C1396F:
	clr.w	$1A(a5)				; REP #$20 : STZ $1A
	clr.w	$4C(a5)				; STZ $4C : SEP #$20
CODE_C13977:
	move.b	#$02, $03(a5)
	move.b	#$11, d0
	jsr	CODE_C14099
CODE_C13980:
	moveq	#$12, d1
	jsr	CODE_C140E0
	moveq	#$11, d1
	jsr	CODE_C140B4
	tst.b	$77(a5)
	bne.s	CODE_C13997
	move.b	$45(a5), d0
	btst	#7, d0				; BIT #$80 : BEQ
	beq.s	CODE_C13997
	jmp	CODE_C1411E

CODE_C13997:
	LDW	$1A(a5), d0			; REP #$20 : LDA $1A
	beq.s	CODE_C139A5
	LDWB	$47(a5), $48(a5), d3		; CMP $47 (odd) : BCS
	cmp.w	d3, d0
	bhs.s	CODE_C139A5
	move.w	d3, d0				; LDA $47 : STA $1A
	STW	d0, $1A(a5)
CODE_C139A5:
	clr.w	$18(a5)				; STZ $18 : SEP #$20
	jsr	CODE_C13063
	beq.s	CODE_C139BE
	move.w	#$FE80, d1			; REP #$10 : LDX #$FE80
	btst	#1, d0				; BIT #$02 : BNE
	bne.s	CODE_C139BA
	move.w	#$0180, d1			; LDX #$0180
CODE_C139BA:
	STW	d1, $18(a5)			; STX $18
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
CODE_C139BE:
	jsr	CODE_C12887
	jsr	CODE_C102A9
	jsr	CODE_C1119A
	move.b	$5A(a5), d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq.s	CODE_C139D1
	jmp	CODE_C132C9

CODE_C139D1:
	rts
