; ---------------------------------------------------------------------------
; unit224: Bank $D8 cutscene object routines (CODE_D8D338..CODE_D8D9EC).
; DB = $80, D = object slot (a5), A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_D8D338:
	move.b	(W+$0BE8).w, d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq.s	CODE_D8D34D
	subq.b	#1, $32(a5)
	bne.s	CODE_D8D34D
	move.b	#$08, d0
	move.b	d0, $02(a5)
	move.b	#$09, d0
	jsr	CODE_C03C3C
CODE_D8D34D:
	rts

CODE_D8D34E:
	jsr	CODE_C10257
	jsr	CODE_C03C17
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0	; REP #$21 : LDA $1DC5 (odd) : ADC #$0080
	addi.w	#$0080, d0
	LDWB	$05(a5), $06(a5), d3		; CMP $05 : SEP #$20 : BCC
	cmp.w	d3, d0
	blo.s	CODE_D8D372
	move.b	#$0A, d0
	move.b	d0, $02(a5)
	move.b	#$06, d0
	move.b	d0, $0F(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
CODE_D8D372:
	rts

CODE_D8D373:
	move.b	(W+$0BE8).w, d0
	btst	#2, d0				; BIT #$04 : BEQ
	beq.s	CODE_D8D380
	jsr	CODE_C108EF
	addq.l	#4, sp				; PLA : PLA (drop JSR return addr to CODE_D8D2C2)
CODE_D8D380:
	rts

CODE_D8D381:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	clr.b	$12(a5)
	clr.b	$15(a5)
	move.b	#$06, d0
	moveq	#0, d1				; LDX #$00
	jsr	CODE_C008F4
	move.w	#$B89B, d0			; REP #$20 : LDA #DATA_81B89B
	STWB	d0, $2C(a5), $2D(a5)		; STA $2C : SEP #$20
	rts

CODE_D8D3A3:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8D3B1_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

DATA_D8D3B1_68k:
	dc.l	CODE_D8D3BB
	dc.l	CODE_D8D3D2
	dc.l	CODE_D8D3FE
	dc.l	CODE_D8D412
	dc.l	CODE_D8D421

CODE_D8D3BB:
	bsr.s	CODE_D8D381
	move.w	#$0090, d0			; REP #$20 : LDA #$0090 : STA $05
	STWB	d0, $05(a5), $06(a5)
	move.w	#$00A8, d0			; LDA #$00A8 : STA $08 : SEP #$20
	STWB	d0, $08(a5), $09(a5)
CODE_D8D3CC:
	move.b	#$00, d0
	jsr	CODE_C03C3C
CODE_D8D3D2:
	move.b	#$40, d0
	btst	#6, (W+$0BE8).w			; BIT $0BE8 : BEQ
	beq.s	CODE_D8D3E5
	andi.b	#$BF, (W+$0BE8).w		; TRB $0BE8
	move.b	#$06, d0
	move.b	d0, $02(a5)
	move.b	#$50, d0
	move.b	d0, $32(a5)
	rts

CODE_D8D3E5:
	move.b	#$10, d0
	btst	#4, (W+$0BEE).w			; BIT $0BEE : BEQ
	beq.s	CODE_D8D3FD
	andi.b	#$EF, (W+$0BEE).w		; TRB $0BEE
	move.b	#$04, d0
	move.b	d0, $02(a5)
	move.b	#$41, d0
	jsr	CODE_C03C3C
	move.b	#$40, d0
	move.b	d0, $32(a5)
CODE_D8D3FD:
	rts

CODE_D8D454:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8D462_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

DATA_D8D462_68k:
	dc.l	CODE_D8D46C
	dc.l	CODE_D8D4A5
	dc.l	CODE_D8D4CA
	dc.l	CODE_D8D526
	dc.l	CODE_D8D61C

CODE_D8D46C:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	clr.b	$33(a5)
	move.b	#$73, d0
	move.b	d0, $12(a5)
	move.b	#$02, d0
	move.b	d0, $0F(a5)
	move.b	#$40, d0
	move.b	d0, $15(a5)
	move.b	#$78, d0
	move.b	d0, $14(a5)
	move.b	#$FD, d0
	moveq	#$40, d1			; LDX #$40
	jsr	CODE_C008F4
	moveq	#0, d1				; LDX #$00
	bsr	CODE_D8D9EC
	move.w	#$D0B2, d0			; REP #$20 : LDA #DATA_81D0B2
	STWB	d0, $2C(a5), $2D(a5)		; STA $2C
	move.w	#$0044, d0			; LDA #$0044 : STA $05
	STWB	d0, $05(a5), $06(a5)
	move.w	#$00A0, d0			; LDA #$00A0 : STA $08 : SEP #$20
	STWB	d0, $08(a5), $09(a5)
	rts

CODE_D8D4A5:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : BNE
	bne.s	CODE_D8D4AF
	addq.b	#1, $03(a5)
	move.b	#$30, d0
	move.b	d0, $32(a5)
CODE_D8D4AF:
	subq.b	#1, $32(a5)
	bne.s	CODE_D8D4C9
	moveq	#$04, d1			; LDX #$04
	move.b	(W+$0B77).w, d0
	btst	#0, d0				; BIT #$01 : BNE
	bne.s	CODE_D8D4C5
	move.b	(W+$0BA4).w, d0
	btst	#4, d0				; BIT #$10 : BEQ
	beq.s	CODE_D8D4C5
	moveq	#$06, d1			; LDX #$06
CODE_D8D4C5:
	move.b	d1, $02(a5)
	clr.b	$03(a5)
CODE_D8D4C9:
	rts

CODE_D8D4CA:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8D4CF_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_D8D4CF_68k:
	dc.l	CODE_D8D4D5
	dc.l	CODE_D8D4E3
	dc.l	CODE_D8D514

CODE_D8D4D5:
	moveq	#$02, d1			; LDX #$02
	move.b	(W+$0B77).w, d0
	andi.b	#$81, d0			; BIT #$81 : BEQ
	beq.s	CODE_D8D4E0
	moveq	#$04, d1			; LDX #$04
CODE_D8D4E0:
	move.b	d1, $03(a5)
	rts

CODE_D8D4E3:
	moveq	#0, d1
	move.b	$33(a5), d1			; LDX $33 : BNE
	bne.s	CODE_D8D4F9
	move.b	#$80, d0
	ori.b	#$80, (W+$0B77).w		; TSB $0B77
	addq.b	#1, $33(a5)
	moveq	#$0C, d1			; LDX #$0C
	bsr.s	CODE_D8D9EC
	move.b	#$22, d0
	jsr	CODE_C2CE03
CODE_D8D4F9:
	jsr	CODE_C03C17
	move.b	(W+$00F2).w, d0
	subq.b	#1, d0				; DEC : BNE
	bne.s	CODE_D8D508
	moveq	#0, d1				; LDX #$00
	bsr.s	CODE_D8D9EC
CODE_D8D508:
	subq.b	#1, d0				; DEC : BNE
	bne.s	CODE_D8D513
	move.b	#$08, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	clr.b	$33(a5)
CODE_D8D513:
	rts

CODE_D8D9EC:
	move.b	(W+$0B77).w, d0
	btst	#0, d0				; BIT #$01 : BEQ
	beq.s	CODE_D8D9F4
	addq.b	#1, d1				; INX
CODE_D8D9F4:
	lea	(DATA_80C036).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
	rts
