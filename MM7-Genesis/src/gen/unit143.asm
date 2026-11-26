; ---------------------------------------------------------------------------
; unit143: bank C3 object routines (CODE_C393FB .. CODE_C3A35D).
; Translated from build/work/unit143.txt. D = current object (a5), X8 / A8
; unless noted; object fields are accessed byte-wise through a5.
; ---------------------------------------------------------------------------

; -- CODE_C393FB: move (C102A9), every other frame probe tile; bounce ---------
CODE_C393FB:
	jsr	CODE_C102A9
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0			; (no borrow: X = 0, used as ROL carry-in)
	roxl.b	#1, d0				; ROL x4
	roxl.b	#1, d0
	roxl.b	#1, d0
	roxl.b	#1, d0
	move.b	(W+$D2).w, d3			; EOR.w $00D2
	eor.b	d3, d0
	lsr.b	#1, d0				; LSR : BCC
	bcc	CODE_C3944B
	LDWB	$05(a5), $06(a5), d0		; LDA $05 (16)
	STW	d0, (W+$00).w			; STA.w $0000
	LDWB	$08(a5), $09(a5), d0		; LDA $08 (16)
	STW	d0, (W+$02).w			; STA.w $0002
	jsr	CODE_C106C4
	cmpi.w	#$0030, d0			; CMP #$0030 : BCC
	blo	CODE_C3943D
	LDWB	$1A(a5), $1B(a5), d0		; LDA $1A : EOR #$FFFF : INC : LSR
	neg.w	d0
	lsr.w	#1, d0
	STWB	d0, $1A(a5), $1B(a5)		; STA $1A
	move.w	#$0004, d1			; LDX #$04
	move.b	d1, $01(a5)			; STX $01
	bra	CODE_C3943D

CODE_C3942E:
	jsr	CODE_C102A9
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	roxl.b	#1, d0				; ROL x4
	roxl.b	#1, d0
	roxl.b	#1, d0
	roxl.b	#1, d0
	move.b	(W+$D2).w, d3			; EOR.w $00D2
	eor.b	d3, d0
	lsr.b	#1, d0				; LSR : BCC
	bcc	CODE_C3944B
CODE_C3943D:
	jsr	CODE_C03C9E
	move.b	$0E(a5), d0			; LDA $0E : BNE
	bne	CODE_C3944B
	jsr	CODE_C108EF
CODE_C3944B:
	rts

; -- CODE_C398B3: state dispatch on $01 ---------------------------------------
CODE_C398B3:
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3				; JMP (DATA_C398B8,x)
	add.w	d3, d3
	lea	DATA_C398B8_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C398B8_68k:				; X = 0,2,4 (word index * 2)
	dc.l	CODE_C398BE
	dc.l	CODE_C398D4
	dc.l	CODE_C398FB

; (hand-translated: not reached in the reference run; title screen path)
CODE_C398BE:					; A8 X8, D = object
	move.b	#$97, $12(a5)			; LDA #$97 : STA $12
	clr.b	$0F(a5)				; STZ $0F
	clr.b	$15(a5)				; STZ $15
	move.b	#$20, d0			; LDA #$20 : STA $14
	move.b	d0, $14(a5)
	move.b	$0B(a5), d0			; LDA $0B : INC : ASL
	addq.b	#1, d0
	add.b	d0, d0
	move.b	d0, $01(a5)			; STA $01
	moveq	#0, d1				; TAX (X8)
	move.b	d0, d1
	move.w	d1, d3				; JMP (DATA_C398B8,x)
	add.w	d3, d3
	lea	DATA_C398B8_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C398D4:
	move.b	$02(a5), d0			; LDA $02 : BNE
	bne	CODE_C398F2
	move.b	#$80, $05(a5)			; REP #$20 : LDA #$0080 : STA $05
	clr.b	$06(a5)
	move.b	#$70, $08(a5)			; LDA #$0070 : STA $08
	clr.b	$09(a5)
	move.w	#$0070, d0			; (A = $0070 after the REP block)
	addq.b	#1, $02(a5)			; SEP #$20 : INC $02
	move.b	(W+$0B7C).w, d0			; LDA $0B7C : CLC : ADC #$03
	addq.b	#3, d0
	jsr	CODE_C03C3C
CODE_C398F2:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

CODE_C398FB:
	move.b	$02(a5), d0			; LDA $02 : BNE
	bne	CODE_C39912
	addq.b	#1, $02(a5)			; INC $02
	move.b	#$08, d0
	jsr	CODE_C03C3C
	move.w	#$0058, d0			; REP : LDA #$0058 : STA $05
	move.b	d0, $05(a5)
	clr.b	$06(a5)
	clr.b	$08(a5)				; STZ $08 (16)
	clr.b	$09(a5)
CODE_C39912:
	move.b	(W+$39).w, d1			; LDX.w $0039
	lea	DATA_80CD44, a0			; LDA.w DATA_80CD44,x
	move.b	(a0,d1.w), d0
	move.b	d0, $08(a5)			; STA $08
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

; -- CODE_C39A25 / C39A61 -----------------------------------------------------
CODE_C39A25:
	move.b	$01(a5), d0			; LDA $01 : BNE
	bne	CODE_C39A61
	move.b	#$09, d0
	move.b	d0, $12(a5)
	move.b	$0B(a5), d0			; LDA $0B : AND #$30
	andi.b	#$30, d0
	or.b	(WRAM7E+$7E0D).l, d0		; ORA.l $7EFE0D
	ori.b	#$06, d0
	or.b	$14(a5), d0			; ORA $14
	move.b	d0, $14(a5)
	move.b	(WRAM7E+$7D0D).l, d0		; LDA.l $7EFD0D
	move.b	d0, $15(a5)
	move.b	$0B(a5), d0			; LDA $0B : AND #$0E
	andi.b	#$0E, d0
	move.b	d0, $0F(a5)
	move.b	$0B(a5), d0			; LDA $0B : AND #$00 : CLC : ADC #$16
	andi.b	#$00, d0
	addi.b	#$16, d0
	jsr	CODE_C03C3C
	clr.b	$1A(a5)				; STZ $1A
	clr.b	$1B(a5)				; STZ $1B
	tst.b	$0B(a5)				; BIT $0B : BPL
	bpl	CODE_C39A5E
	move.b	#$F0, d0
	move.b	d0, $1A(a5)
CODE_C39A5E:
	addq.b	#1, $01(a5)			; INC $01
	rts

CODE_C39A61:
	jsr	CODE_C03C17
	jsr	CODE_C10270
	btst	#6, $0B(a5)			; BIT $0B : BVC
	beq	CODE_C39A7C
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	andi.b	#$20, d0			; AND #$20 : LSR x5
	lsr.b	#5, d0
	move.b	(W+$D2).w, d3			; EOR.w $00D2
	eor.b	d3, d0
	andi.b	#$01, d0			; AND #$01 : BNE
	bne	CODE_C39A80
CODE_C39A7C:
	jsr	CODE_C03C9E
CODE_C39A80:
	tst.b	$17(a5)				; BIT $17 : BPL
	bpl	CODE_C39A88
	jsr	CODE_C108EF
CODE_C39A88:
	rts

; -- CODE_C3A1D7: state dispatch on $01 ---------------------------------------
CODE_C3A1D7:
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3				; JMP (DATA_C3A1DC,x)
	add.w	d3, d3
	lea	DATA_C3A1DC_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3A1DC_68k:				; X = 0,2,..,$14 (word index * 2)
	dc.l	CODE_C3A1F2
	dc.l	CODE_C3A25C
	dc.l	CODE_C3A40B
	dc.l	CODE_C3A44D
	dc.l	CODE_C3A490
	dc.l	CODE_C3A4D3
	dc.l	CODE_C3A516
	dc.l	CODE_C3A556
	dc.l	CODE_C3A579
	dc.l	CODE_C3A723
	dc.l	CODE_C3A730

CODE_C3A1F2:
	move.b	$0B(a5), d0			; LDA $0B
	cmpi.b	#$07, d0			; CMP #$07 : BCS
	bhs	CODE_C3A241
	cmpi.b	#$06, d0			; CMP #$06 : BEQ
	beq	CODE_C3A220
	addq.b	#1, d0				; INC : ASL
	add.b	d0, d0
	move.b	d0, $01(a5)
	move.b	#$47, d0
	move.b	d0, $12(a5)
	move.b	(WRAM7E+$7D4D).l, d0		; LDA.l $7EFD4D
	move.b	d0, $15(a5)
	move.b	(WRAM7E+$7E4D).l, d0		; LDA.l $7EFE4D : ORA #$20
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	$0B(a5), d1			; LDX $0B
	lea	DATA_80CD9F, a0			; LDA.w DATA_80CD9F,x
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
	move.b	#$08, d0
	move.b	d0, $0F(a5)
	rts

CODE_C3A220:
	move.b	#$62, d0
	move.b	d0, $12(a5)
	move.b	(WRAM7E+$7D62).l, d0		; LDA.l $7EFD62
	move.b	d0, $15(a5)
	move.b	(WRAM7E+$7E62).l, d0		; LDA.l $7EFE62 : ORA #$20
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	#$0E, d0
	move.b	d0, $01(a5)
	rts

CODE_C3A241:					; not run
	addq.b	#1, d0				; INC : ASL
	add.b	d0, d0
	move.b	d0, $01(a5)
	move.b	#$62, d0
	move.b	d0, $12(a5)
	move.b	(WRAM7E+$7D62).l, d0		; LDA.l $7EFD62
	move.b	d0, $15(a5)
	move.b	(WRAM7E+$7E62).l, d0		; LDA.l $7EFE62 : ORA #$20
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	rts

; -- CODE_C3A25C: sub-state dispatch on $02 -----------------------------------
CODE_C3A25C:
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3				; JMP (DATA_C3A261,x)
	add.w	d3, d3
	lea	DATA_C3A261_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3A261_68k:				; X = 0,2,..,$0E (word index * 2)
	dc.l	CODE_C3A271
	dc.l	CODE_C3A28C
	dc.l	CODE_C3A2C5
	dc.l	CODE_C3A303
	dc.l	CODE_C3A364
	dc.l	CODE_C3A392
	dc.l	CODE_C3A3A9
	dc.l	CODE_C3A3D3

CODE_C3A271:
	move.b	(W+$0BE8).w, d0			; LDA.w $0BE8 : BEQ
	beq	CODE_C3A28B
	addq.b	#1, (W+$0BE9).w			; INC.w $0BE9
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$78, d0
	move.b	d0, $03(a5)
	move.b	#$04, d0
	move.b	d0, $1D(a5)
	move.b	#$70, d0
	jsr	CODE_C30EA6
CODE_C3A28B:
	rts

CODE_C3A28C:
	subq.b	#1, $03(a5)			; DEC $03 : BNE
	bne	CODE_C3A2C4
	move.b	$1D(a5), d0			; LDA $1D : BNE
	bne	CODE_C3A2A1
	move.b	#$78, d0
	move.b	d0, $03(a5)
	move.b	#$20, d0
	move.b	d0, $1D(a5)
	move.b	#$04, d0
	move.b	d0, $02(a5)
	rts

CODE_C3A2A1:
	jsr	CODE_C1083B			; returns Z (free slot), X16 = slot
	bne	CODE_C3A2BA
	lea	(W).w, a4
	addq.b	#1, (a4,d1.w)			; INC.w $0000,x
	move.b	#$16, d0
	move.b	d0, $0A(a4,d1.w)
	move.b	$1D(a5), d0			; LDA $1D : STA.w $000B,x
	move.b	d0, $0B(a4,d1.w)
	subq.b	#1, $1D(a5)			; DEC $1D
	move.b	#$3B, d0
	move.b	d0, $03(a5)
CODE_C3A2BA:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$34, d0
	jsr	CODE_C03205
	addq.b	#1, $03(a5)			; INC $03
CODE_C3A2C4:
	rts

CODE_C3A2C5:
	subq.b	#1, $03(a5)			; DEC $03 : BNE
	bne	CODE_C3A302
	move.b	#$08, d0
	move.b	d0, $03(a5)
	jsr	CODE_C1083B			; returns Z (free slot), X16 = slot
	bne	CODE_C3A300
	lea	(W).w, a4
	addq.b	#1, (a4,d1.w)			; INC.w $0000,x
	move.b	#$16, d0
	move.b	d0, $0A(a4,d1.w)
	move.b	#$05, d0
	move.b	d0, $0B(a4,d1.w)
	subq.b	#1, $1D(a5)			; DEC $1D : BNE
	bne	CODE_C3A300
	move.b	#$06, d0
	move.b	d0, $02(a5)
	move.b	#$07, d0
	jsr	CODE_C02D96
	move.w	#$0180, d0			; REP : LDA #$0180 : STA $1A
	STWB	d0, $1A(a5), $1B(a5)
	move.w	#$0080, d0			; LDA #$0080 : STA $18
	STWB	d0, $18(a5), $19(a5)
	move.b	#$0C, d0			; SEP : LDA #$0C
	move.b	d0, $1C(a5)
CODE_C3A300:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
CODE_C3A302:
	rts

CODE_C3A303:
	jsr	CODE_C102BD
	LDWB	$08(a5), $09(a5), d0		; REP : LDA $08 (16)
	cmpi.w	#$01F0, d0			; CMP #$01F0 : BCS
	bhs	CODE_C3A35D
	LDW	(W+$0BE8).w, d3			; INC.w $0BE8 (16)
	addq.w	#1, d3
	STW	d3, (W+$0BE8).w
	move.w	#$0008, d1			; LDX #$08 : STX $02
	move.b	d1, $02(a5)
	move.w	#$FE80, d0			; LDA #$FE80 : STA $1A
	STWB	d0, $1A(a5), $1B(a5)
	move.w	#$09D0, d0			; LDA #$09D0 : STA $05
	STWB	d0, $05(a5), $06(a5)
	move.b	#$62, d0			; SEP : LDA #$62
	move.b	d0, $12(a5)
	move.b	(WRAM7E+$7D62).l, d0		; LDA.l $7EFD62
	move.b	d0, $15(a5)
	move.b	(WRAM7E+$7E62).l, d0		; LDA.l $7EFE62 : CLC : ADC #$22
	addi.b	#$22, d0
	move.b	d0, $14(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	move.b	#$33, d0
	jsr	CODE_C03205
	jsr	CODE_C10831			; returns Z (free slot), X16 = slot
	bne	CODE_C3A35B
	lea	(W).w, a4
	addq.b	#1, (a4,d1.w)			; INC.w $0000,x
	move.b	#$16, d0
	move.b	d0, $0A(a4,d1.w)
	move.b	#$06, d0
	move.b	d0, $0B(a4,d1.w)
	move.w	a5, d0				; REP : TDC : STA.w $000C,x (16)
	subi.w	#$8000, d0
	move.b	d0, $0C(a4,d1.w)
	ror.w	#8, d0
	move.b	d0, $0D(a4,d1.w)
	ror.w	#8, d0
CODE_C3A35B:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
CODE_C3A35D:
	jsr	CODE_C03C9E
	rts
