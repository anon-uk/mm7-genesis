; ---------------------------------------------------------------------------
; unit671: Bank $C3 boss/enemy state handlers (CODE_C34B6D..CODE_C35D60, stub list c3a).
; D = current object (a5), DB = $80. Entry A8 X8 unless noted.
; INC/DEC/STZ on memory use the accumulator width (M flag).
; ---------------------------------------------------------------------------

; -- CODE_C34B6D .. C34BF4: boss state handlers (table DATA_C34B63) ----------
CODE_C34B6D:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$40, d0
	move.b	d0, $32(a5)
	move.b	#$30, d0
	move.b	d0, $33(a5)
	move.b	#$FF, d0
	move.b	d0, $39(a5)
CODE_C34B7D:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C34B8F
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$28, d0
	move.b	d0, $32(a5)
	moveq	#$01, d1			; LDX #$01
	jsr	CODE_C02655
CODE_C34B8F:
	jsr	CODE_C34F6E
	rts
CODE_C34B93:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C34BA5
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	#$3C, d0
	move.b	d0, $32(a5)
	moveq	#$03, d1			; LDX #$03
	jsr	CODE_C02655
CODE_C34BA5:
	jsr	CODE_C34F6E
	rts
CODE_C34BA9:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C34BF0
	move.b	#$08, d0
	move.b	d0, $03(a5)
	move.b	#$58, d0
	move.b	d0, $32(a5)
	moveq	#$01, d1			; LDX #$01
	jsr	CODE_C02655
	; BIT $14 : REP #$21 (A16, C=0) : LDA #$0023 : BVS : LDA #$00DE : ADC $1DFC
	btst	#6, $14(a5)			; V = bit 6 of $14
	bne	CODE_C34BA9_v
	move.w	#$00DE, d0
	bra	CODE_C34BC7
CODE_C34BA9_v:
	move.w	#$0023, d0
CODE_C34BC7:
	LDW	(W+$1DFC).w, d3
	add.w	d3, d0				; ADC $1DFC (C=0)
	STWB	d0, $05(a5), $06(a5)		; STA $05 (odd)
	move.w	#$0018, d0			; CLC : LDA #$0018
	LDW	(W+$1E00).w, d3
	add.w	d3, d0				; ADC $1E00
	STW	d0, $08(a5)
	move.w	#$FE00, d0
	STW	d0, $1A(a5)
	clr.w	$18(a5)				; STZ $18
	move.w	#$BD42, d0			; LDA #DATA_80BD42
	STWB	d0, $23(a5), $24(a5)
	; SEP #$20 (A8)
	move.b	#$08, d0
	move.b	d0, $1C(a5)
	move.b	#$09, d0
	jsr	CODE_C03C3C
	jsr	CODE_C34FBD
CODE_C34BF0:
	jsr	CODE_C34F6E
	rts
CODE_C34BF4:
	; REP #$20 (A16). ADC with no CLC: carry on entry unknown, assumed clear (see notes)
	LDW	(W+$1E00).w, d0
	addi.w	#$0050, d0			; ADC #$0050
	LDW	$08(a5), d3
	cmp.w	d3, d0				; CMP $08 / BCS
	bhs	CODE_C34C08
	STW	d0, $08(a5)
	clr.w	$1A(a5)				; STZ $1A
	; SEP #$20
	clr.b	$1C(a5)				; STZ $1C
CODE_C34C08:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C34C1C
	jsr	CODE_C1023D
	andi.b	#$0F, d0
	moveq	#0, d1				; TAX
	move.b	d0, d1
	lea	(DATA_80BD9B).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C34C1C:
	jsr	CODE_C102BD
	jsr	CODE_C34F6E
	jsr	CODE_C35077
	rts

; -- CODE_C34C39 --------------------------------------------------------------
CODE_C34C39:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	jsr	CODE_C30000
	moveq	#0, d1				; TAX
	move.b	d0, d1
	btst	#6, $14(a5)			; BIT $14 : V = bit 6
	bne	CODE_C34C39_v
	lea	(DATA_80BDCB).l, a0
	move.b	(a0,d1.w), d0
	bra	CODE_C34C4C
CODE_C34C39_v:
	lea	(DATA_80BDAB).l, a0
	move.b	(a0,d1.w), d0
CODE_C34C4C:
	moveq	#0, d2				; TAY
	move.b	d0, d2
	add.b	d0, d0				; ASL
	add.b	d0, d0				; ASL
	moveq	#0, d1				; TAX
	move.b	d0, d1
	; REP #$21 (A16, C=0)
	lea	(DATA_80E913).l, a0		; tables are at odd ROM offsets: byte reads
	lea	(DATA_80E893).l, a1
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0			; LDA DATA_80E913,x
	move.b	1(a1,d1.w), d3
	lsl.w	#8, d3
	move.b	(a1,d1.w), d3
	add.w	d3, d0				; ADC DATA_80E893,x (C=0)
	STW	d0, $18(a5)
	move.b	3(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	2(a0,d1.w), d0			; CLC : LDA DATA_80E913+$02,x
	move.b	3(a1,d1.w), d3
	lsl.w	#8, d3
	move.b	2(a1,d1.w), d3
	add.w	d3, d0				; ADC DATA_80E893+$02,x
	STW	d0, $1A(a5)
	move.w	#$BD54, d0			; LDA #DATA_80BD54
	lea	(DATA_80BDEB).l, a0
	moveq	#0, d1
	move.b	(a0,d2.w), d1			; LDX DATA_80BDEB,y (X8)
	cmpi.b	#$07, d1
	beq	CODE_C34C70
	move.w	#$BD5D, d0			; LDA #DATA_80BD5D
CODE_C34C70:
	STWB	d0, $23(a5), $24(a5)
	; SEP #$20
	move.b	d1, d0				; TXA
	jsr	CODE_C03C3C
	clr.b	$25(a5)
	move.b	#$04, d0
	move.b	d0, $33(a5)
	move.b	#$01, d0
	move.b	d0, $35(a5)
	move.b	#$70, d0
	jsr	CODE_C031DA
CODE_C34C89:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_C34C9F
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$0F, d0
	jsr	CODE_C03C3C
	move.b	#$10, d0
	move.b	d0, $32(a5)
	clr.b	$29(a5)
CODE_C34C9F:
	subq.b	#1, $33(a5)			; DEC $33
	bne	CODE_C34CB3
	jsr	CODE_C34FDB
	move.b	#$04, d0
	move.b	d0, $33(a5)
	; REP #$20
	move.w	#$BD39, d0			; LDA #DATA_80BD39
	STWB	d0, $23(a5), $24(a5)
	; SEP #$20
CODE_C34CB3:
	jsr	CODE_C102CD
	jsr	CODE_C35077
	rts
CODE_C34CBB:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C34CE0
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $32(a5)
	move.b	#$00, d0
	move.b	d0, $35(a5)
	; REP #$20
	move.w	#$BD27, d0			; LDA #DATA_80BD27
	STWB	d0, $23(a5), $24(a5)
	; SEP #$20
	move.b	#$4E, d0
	jsr	CODE_C031DA
CODE_C34CE0:
	rts
CODE_C34CE1:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C34CEB
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C34CEB:
	rts

; -- CODE_C34CFC --------------------------------------------------------------
CODE_C34CFC:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	; REP #$20
	moveq	#0, d0				; LDA #$0000
	clr.w	$1A(a5)				; STA $1A
	clr.w	$18(a5)				; STZ $18
	move.w	#$BD30, d0			; LDA #DATA_80BD30
	STWB	d0, $23(a5), $24(a5)
	; SEP #$20
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	move.b	$25(a5), d0			; LDA $25 (value unused)
	move.b	#$00, d0
	move.b	d0, $35(a5)
CODE_C34D20:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_C34D43
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	move.b	#$06, d0
	move.b	d0, $32(a5)
	; REP #$20
	move.w	#$BD27, d0			; LDA #DATA_80BD27
	STWB	d0, $23(a5), $24(a5)
	; SEP #$20
	move.b	#$4E, d0
	jsr	CODE_C031DA
CODE_C34D43:
	jsr	CODE_C102A9
	rts
CODE_C34D48:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C34D52
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C34D52:
	rts

CODE_C34D5E:
	rts
CODE_C34D5F:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3				; JSR (DATA_C34D75,x)
	add.w	d3, d3
	lea	DATA_C34D75_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10301
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

DATA_C34D75_68k:
	dc.l	CODE_C34D81
	dc.l	CODE_C34DB7
	dc.l	CODE_C34DFC
	dc.l	CODE_C34E3F
	dc.l	CODE_C34E95
	dc.l	CODE_C34EB1

CODE_C34EC0:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3				; JSR (DATA_C34ED6,x)
	add.w	d3, d3
	lea	DATA_C34ED6_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10301
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

DATA_C34ED6_68k:
	dc.l	CODE_C34EDE
	dc.l	CODE_C34F14
	dc.l	CODE_C34F52
	dc.l	CODE_C34EB1

; -- CODE_C350A2 --------------------------------------------------------------
CODE_C350A2:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	bne	CODE_C350BC
	jsr	CODE_C3024A
	move.b	#$01, d0
	jsr	CODE_C03C3C
	; REP #$20
	LDWB	$05(a5), $06(a5), d0
	STWB	d0, $37(a5), $38(a5)		; STA $37 (odd)
	LDW	$08(a5), d0
	STWB	d0, $39(a5), $3A(a5)		; STA $39 (odd)
	; SEP #$20
CODE_C350BC:
	move.b	$34(a5), d0
	add.b	d0, d0				; ASL
	moveq	#0, d1				; TAX
	move.b	d0, d1
	; REP #$30 (A16 X16)
	lea	(DATA_80BE32).l, a0
	LDW	(a0,d1.w), d0
	STW	d0, (W+$0008).w
	STW	d0, (W+$000A).w
	LDW	$32(a5), d1			; LDX $32
	lea	(W).w, a0
	moveq	#0, d0
	move.b	$33(a0,d1.w), d0		; LDA $0033,x : AND #$00FF
	addi.w	#$0034, d0			; CLC : ADC #$0034
	STW	d0, (W+$0000).w
	clr.w	(W+$0002).w			; STZ $0002
	LDWB	$37(a5), $38(a5), d0
	STWB	d0, $05(a5), $06(a5)
	LDWB	$39(a5), $3A(a5), d0
	STW	d0, $08(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	clr.b	$04(a5)
	clr.b	$07(a5)
	jsr	CODE_C16384
	jsr	CODE_C102CD
	jsr	CODE_C03C9E
	; REP #$10
	LDW	$32(a5), d1			; LDX $32
	lea	(W).w, a0
	move.b	$0A(a0,d1.w), d0
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	cmpi.b	#$51, d0
	beq	CODE_C3510D
	move.b	#$33, d0
	jsr	CODE_C352D5
	jsr	CODE_C108EF
CODE_C3510D:
	rts
CODE_C3510E:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3				; JMP (DATA_C35113,x)
	add.w	d3, d3
	lea	DATA_C35113_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C35113_68k:
	dc.l	CODE_C35117
	dc.l	CODE_C35199

; -- CODE_C3534D --------------------------------------------------------------
CODE_C3534D:
	jsr	CODE_C3024A
	move.b	$14(a5), d0
	move.b	d0, $34(a5)
	; REP #$20
	move.w	#$BF28, d0			; LDA #DATA_80BF28
	STWB	d0, $23(a5), $24(a5)
	; SEP #$20
	move.b	#$00, d0
	tst.b	$0B(a5)				; BIT $0B / BPL
	bpl	CODE_C35366
	move.b	#$04, d0
CODE_C35366:
	move.b	d0, $02(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	move.b	#$01, d0
	move.b	d0, $29(a5)
	; REP #$20
	LDWB	$05(a5), $06(a5), d0
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d3
	sub.w	d3, d0				; SEC : SBC $1DC5
	addi.w	#$0020, d0			; CLC : ADC #$0020
	cmpi.w	#$0140, d0
	; SEP #$20
	bhs	CODE_C3538F
	move.b	#$5D, d0
	jsr	CODE_C031DA
CODE_C3538F:
	rts
CODE_C35390:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3				; JMP (DATA_C35395,x)
	add.w	d3, d3
	lea	DATA_C35395_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C35395_68k:
	dc.l	CODE_C353F6
	dc.l	CODE_C35439
	dc.l	CODE_C3547C
	dc.l	CODE_C354C0
	dc.l	CODE_C354E9
	dc.l	CODE_C354FE

; -- CODE_C353CE --------------------------------------------------------------
CODE_C353CE:
	move.b	$0B(a5), d0
	bne	CODE_C353E2
	; REP #$10
	LDW	$32(a5), d1			; LDX $32 / BEQ (Z from 16-bit result)
	beq	CODE_C353F1
	lea	(W).w, a0
	clr.b	$1C(a0,d1.w)			; STZ $001C,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	subq.b	#1, (W+$0BE8).w			; DEC $0BE8
	bra	CODE_C353F1
CODE_C353E2:
	bpl	CODE_C353F1			; flags from LDA $0B
	; REP #$10
	LDW	$32(a5), d1			; LDX $32
	beq	CODE_C353F1
	lea	(W).w, a0
	move.b	#$08, d0
	move.b	d0, $01(a0,d1.w)		; STA $0001,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
CODE_C353F1:
	jsr	CODE_C108EF
	rts

; -- CODE_C3557E --------------------------------------------------------------
CODE_C3557E:
	jsr	CODE_C3024A
	; REP #$20
	move.w	#$BF54, d0			; LDA #DATA_80BF54
	STWB	d0, $23(a5), $24(a5)
	; SEP #$20
	move.b	$33(a5), d0
	lsr.b	#1, d0				; LSR
	move.b	d0, $36(a5)
	move.b	$33(a5), d0
	andi.b	#$01, d0
	move.b	d0, $33(a5)
	move.b	#$04, d0
	move.b	d0, $19(a5)
	move.b	$0B(a5), d0
	bpl	CODE_C355A6
	move.b	#$FC, d0
	move.b	d0, $19(a5)
	move.b	#$40, d0
	or.b	d0, $14(a5)			; TSB $14
CODE_C355A6:
	clr.b	$25(a5)
	clr.b	$34(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	rts
CODE_C355B1:
	jsr	CODE_C03C9E
	; REP #$20
	LDW	$32(a5), d0			; LDA $32 / BEQ
	beq	CODE_C355BF
	subq.w	#1, d0				; DEC $32 (16-bit)
	STW	d0, $32(a5)
	bra	CODE_C355E7
CODE_C355BF:
	LDW	$14(a5), d0
	andi.w	#$0040, d0
	bne	CODE_C355D0
	LDWB	$05(a5), $06(a5), d0
	addq.w	#4, d0				; CLC : ADC #$0004
	STWB	d0, $05(a5), $06(a5)
	bra	CODE_C355D8
CODE_C355D0:
	LDWB	$05(a5), $06(a5), d0
	subq.w	#4, d0				; SEC : SBC #$0004
	STWB	d0, $05(a5), $06(a5)
CODE_C355D8:
	; SEP #$20
	subq.b	#1, $36(a5)			; DEC $36
	move.b	$34(a5), d0
	addq.b	#1, $34(a5)			; INC $34
	andi.b	#$03, d0
	bne	CODE_C355E7
	jsr	CODE_C35609
CODE_C355E7:
	move.b	$32(a5), d0
	subq.b	#1, d0				; DEC
	bne	CODE_C355F8
	move.b	$0E(a5), d0
	beq	CODE_C355F8
	move.b	#$74, d0
	jsr	CODE_C03205
CODE_C355F8:
	jsr	CODE_C03C17
	jsr	CODE_C3054F
	move.b	$36(a5), d0
	bne	CODE_C35608
	jsr	CODE_C108DE
CODE_C35608:
	rts

; -- CODE_C356C6 / CODE_C356F6 ------------------------------------------------
CODE_C356C6:
	move.w	sr, -(sp)			; PHP
	addq.b	#1, $01(a5)			; INC $01
	addq.b	#1, $01(a5)
	clr.b	$02(a5)
	move.b	$14(a5), d0
	move.b	d0, $32(a5)
	move.b	d0, $35(a5)
	andi.b	#$0E, d0
	lsr.b	#1, d0				; LSR
	addq.b	#1, d0				; INC
	add.b	d0, d0				; ASL
	move.b	d0, (W+$0004).w
	move.b	#$0E, d0
	move.b	d0, d3				; TRB $35
	not.b	d3
	and.b	d3, $35(a5)
	move.b	(W+$0004).w, d0
	or.b	d0, $35(a5)			; TSB $35
	move.b	$0B(a5), d0
	move.b	d0, (W+$0004).w
	add.b	d0, d0				; ASL
	add.b	(W+$0004).w, d0			; CLC : ADC $0004
	move.b	d0, $33(a5)
	clr.b	$1D(a5)
	clr.b	$1C(a5)
	move.w	(sp)+, ccr			; PLP
	rts
CODE_C356F6:
	move.w	sr, -(sp)			; PHP
	; REP #$10
	LDW	$18(a5), d2			; LDY $18
	lea	(W).w, a0
	move.b	$1C(a0,d2.w), d0
	cmpi.b	#$FF, d0
	bne	CODE_C35708
	move.b	#$04, d0
	move.b	d0, $01(a5)
	andi.w	#$00FF, d1			; PLP restores X8 (entry assumed X8)
	andi.w	#$00FF, d2
	move.w	(sp)+, ccr			; PLP
	rts
CODE_C35708:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3				; JSR (DATA_C35711,x)
	add.w	d3, d3
	lea	DATA_C35711_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.w	(sp)+, ccr			; PLP
	rts

DATA_C35711_68k:
	dc.l	CODE_C3571B
	dc.l	CODE_C35735
	dc.l	CODE_C35759
	dc.l	CODE_C35769
	dc.l	CODE_C35792

CODE_C35856:
	addq.b	#1, $01(a5)			; INC $01
	addq.b	#1, $01(a5)
	clr.b	$02(a5)
	rts
CODE_C3585D:
	jsr	CODE_C108EF
	rts

; -- CODE_C3589F / CODE_C358C1 ------------------------------------------------
CODE_C3589F:
	jsr	CODE_C3024A
	move.b	$14(a5), d0
	ori.b	#$30, d0
	move.b	d0, $14(a5)
	andi.b	#$0E, d0
	move.b	d0, $32(a5)
	; REP #$20
	move.w	#$C5DF, d0			; LDA #DATA_80C5DF
	STWB	d0, $23(a5), $24(a5)
	move.w	#$FEC0, d0
	STW	d0, $1A(a5)
	; SEP #$20
	move.b	#$00, d0
	jmp	CODE_C03C3C			; JML
CODE_C358C1:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3				; JSR (DATA_C358FF,x)
	add.w	d3, d3
	lea	DATA_C358FF_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	$32(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	jsr	CODE_C30450
	jsr	CODE_C15DB5			; flags (Z/N/C) in, V out
	bvs	CODE_C358FA
	beq	CODE_C358E8
	bpl	CODE_C358E4
	jsr	CODE_C10165
	move.b	#$01, d0
	jsr	CODE_C107BF
	bra	CODE_C358FA
CODE_C358E4:
	move.b	#$0E, d0
	move.b	d0, d3				; TRB $14
	not.b	d3
	and.b	d3, $14(a5)
CODE_C358E8:
	jsr	CODE_C3054F
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcc	CODE_C358FE
CODE_C358FA:
	jmp	CODE_C108EF			; JML
CODE_C358FE:
	rts

DATA_C358FF_68k:
	dc.l	CODE_C35905
	dc.l	CODE_C35920
	dc.l	CODE_C35962

; -- CODE_C35A29 --------------------------------------------------------------
CODE_C35A29:
	; REP #$20
	clr.w	$1A(a5)				; STZ $1A
	clr.w	$18(a5)				; STZ $18
	move.w	#$C665, d0			; LDA #DATA_80C665
	STWB	d0, $23(a5), $24(a5)
	; SEP #$20
	move.b	$14(a5), d0
	andi.b	#$0E, d0
	move.b	d0, $32(a5)
	clr.b	$2F(a5)
	move.b	#$03, d0
	move.b	d0, $31(a5)
	move.b	#$04, d0
	move.b	d0, $2E(a5)
	move.b	#$02, d0
	move.b	d0, $30(a5)
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	move.b	#$04, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $01(a5)
	clr.b	$0B(a5)
	move.b	#$A0, d0
	move.b	d0, $38(a5)
	rts
CODE_C35A5F:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3				; JMP (DATA_C35A64,x)
	add.w	d3, d3
	lea	DATA_C35A64_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C35A64_68k:
	dc.l	CODE_C35A68
	dc.l	CODE_C35AA0

; -- CODE_C35AC4 / CODE_C35ACC ------------------------------------------------
CODE_C35AC4:
	moveq	#0, d1
	move.b	(W+$0C00).w, d1			; LDX $0C00 (X8)
	jsr	CODE_C10A4A
	rts
CODE_C35ACC:
	move.b	#$04, d0
	move.b	d0, (W+$0000).w
CODE_C35AD1:
	jsr	CODE_C1083B
	bne	CODE_C35B0B
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, 0(a0,d1.w)			; STA $0000,x
	move.b	#$06, d0
	move.b	d0, $0A(a0,d1.w)
	jsr	CODE_C1023D
	; REP #$20
	andi.w	#$0007, d0
	move.w	d0, d2				; TAY
	; SEP #$20
	lea	(DATA_80C66E).l, a1
	move.b	(a1,d2.w), d0
	lea	(W).w, a0
	move.b	d0, $1C(a0,d1.w)
	move.b	#$0E, d0
	move.b	d0, $0B(a0,d1.w)
	; REP #$20
	LDWB	$05(a5), $06(a5), d0
	move.b	d0, $05(a0,d1.w)		; STA $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0
	move.w	d0, d3				; STA $0008,x (even)
	ror.w	#8, d3
	move.w	d3, $08(a0,d1.w)
	; SEP #$20
	subq.b	#1, (W+$0000).w			; DEC $0000
	bne	CODE_C35AD1
CODE_C35B0B:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

; -- CODE_C35C6C --------------------------------------------------------------
CODE_C35C6C:
	; REP #$20
	move.w	#$C457, d0			; LDA #DATA_81C457
	STW	d0, $2C(a5)
	; SEP #$20
	move.b	#$FF, d0
	move.b	d0, $33(a5)
	move.b	$0B(a5), d0
	bmi	CODE_C35CA2
	beq	CODE_C35C81
	move.b	#$04, d0
CODE_C35C81:
	addq.b	#4, d0				; CLC : ADC #$04
	moveq	#0, d1				; TAX
	move.b	d0, d1
	jsr	CODE_C35EEC
	jsr	CODE_C35EC7
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	#$04, d0
	move.b	d0, $31(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	jsr	CODE_C03A99
	move.b	#$02, d0
	move.b	d0, $01(a5)
	rts
CODE_C35CA2:
	move.b	$0B(a5), d0
	andi.b	#$1F, d0
	move.b	d0, $37(a5)
	btst	#6, $0B(a5)			; BIT $0B / BVS
	bne	CODE_C35CE2
	jsr	CODE_C35EC7
	move.b	#$00, d0
	jsr	CODE_C03C3C
	jsr	CODE_C03A99
	move.b	#$26, d0
	jsr	CODE_C302A5
	addq.b	#1, $14(a5)			; INC $14
	addq.b	#1, $14(a5)
	moveq	#0, d1				; LDX #$00
	jsr	CODE_C35EEC
	move.b	#$0D, d0
	jsr	CODE_C35EBC
	move.b	#$04, d0
	move.b	d0, $2E(a5)
	clr.b	$2F(a5)
	clr.b	$29(a5)
	move.b	#$02, d0
	move.b	d0, $30(a5)
	move.b	#$03, d0
	move.b	d0, $31(a5)
	move.b	#$04, d0
	move.b	d0, $01(a5)
	rts
CODE_C35CE2:
	move.b	#$26, d0
	jsr	CODE_C302A5
	addq.b	#1, $14(a5)			; INC $14
	addq.b	#1, $14(a5)
	move.b	#$01, d0
	move.b	d0, $2E(a5)
	move.b	#$02, d0
	move.b	d0, $30(a5)
	clr.b	$2F(a5)
	move.b	#$02, d0
	move.b	d0, $31(a5)
	move.b	#$04, d0
	move.b	d0, $01(a5)
	move.b	d0, $02(a5)
	move.b	d0, $0F(a5)
	rts
CODE_C35D03:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3				; JSR (DATA_C35D0D,x)
	add.w	d3, d3
	lea	DATA_C35D0D_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C9E
	rts

DATA_C35D0D_68k:
	dc.l	CODE_C35D0F

CODE_C35D60:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3				; JSR (DATA_C35D6A,x)
	add.w	d3, d3
	lea	DATA_C35D6A_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C9E
	rts

DATA_C35D6A_68k:
	dc.l	CODE_C35D72
	dc.l	CODE_C35DFE
	dc.l	CODE_C35E39
	dc.l	CODE_C35E9A
