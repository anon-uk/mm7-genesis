; ---------------------------------------------------------------------------
; unit104: bank C0 - VRAM DMA queue fill from DATA_80F6A1 (CODE_C017E3),
; per-frame camera/object update (CODE_C01856), stage camera setup from
; DATA_808D1F (CODE_C0212A), camera follow at D=$1DC0 (CODE_C021A3 ..
; CODE_C02260). Translated from build/work/unit104.txt.
; ---------------------------------------------------------------------------

CODE_C017E0:
	jmp	CODE_C00198

; -- CODE_C017E3: queue the DMA list selected by $98 (A16 X16) ----------------
; Each 3-byte entry: size/16 (byte), VRAM high bits (&$3F), flags in the
; next entry's byte -1 (bit 6 = wait for a fresh $0500 queue, bit 7 = end).
CODE_C017E3:
	move.w	d1, -(sp)			; PHX
	clr.b	(W+$ED).w			; STZ $ED (16)
	clr.b	(W+$EE).w
	clr.w	d0
	move.b	(W+$98).w, d0			; LDA $98 : AND #$00FF
	add.w	d0, d0				; ASL
	move.w	d0, d1				; TAX
	lea	DATA_80F6A1, a0
	move.b	1(a0,d1.w), d0			; LDA.w DATA_80F6A1,x (16)
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	move.w	d0, d1				; TAX
	move.b	(a0,d1.w), d0			; SEP : LDA.w DATA_80F6A1,x (8)
	beq	CODE_C01852
CODE_C017F8:
	move.b	(W+$D0).w, d0			; LDA $D0
	beq	CODE_C01801
	jsr	CODE_C00114
	bra	CODE_C017F8

CODE_C01801:
	addq.b	#1, (W+$D0).w			; INC $D0
	clr.w	d0				; LDA #$00 : XBA
	move.b	(W+$CB).w, d0			; LDA $CB
	move.w	d0, d2				; TAY (X16: B = 0)
CODE_C01809:
	lea	(W+$0500).w, a1
	lea	DATA_80F6A1, a0
	LDWB	(W+$ED).w, (W+$EE).w, d0	; LDA $ED (16)
	STWB	d0, 5(a1,d2.w), 6(a1,d2.w)	; STA $0505,y
	clr.w	d0
	move.b	(a0,d1.w), d0			; LDA DATA,x : INX : AND #$00FF
	addq.w	#1, d1
	lsl.w	#4, d0				; ASL x4
	STWB	d0, 3(a1,d2.w), 4(a1,d2.w)	; STA $0503,y
	LDWB	(W+$ED).w, (W+$EE).w, d0	; LDA $ED
	LDWB	3(a1,d2.w), 4(a1,d2.w), d3
	add.w	d3, d0				; CLC : ADC $0503,y
	STWB	d0, (W+$ED).w, (W+$EE).w	; STA $ED
	clr.w	d0
	move.b	(a0,d1.w), d0			; LDA DATA,x : INX
	addq.w	#1, d1
	andi.w	#$003F, d0			; AND #$003F
	lsl.w	#8, d0				; XBA (high byte was 0)
	LDWB	(W+$EF).w, (W+$F0).w, d3
	add.w	d3, d0				; CLC : ADC $EF
	STWB	d0, 1(a1,d2.w), 2(a1,d2.w)	; STA $0501,y
	move.b	#$80, d0			; SEP : LDA #$80
	move.b	d0, (a1,d2.w)			; STA $0500,y
	move.b	#$7F, d0			; LDA #$7F0000>>16
	move.b	d0, 7(a1,d2.w)			; STA $0507,y
	clr.w	d0				; LDA #$00 : XBA : TYA (8-bit)
	move.b	d2, d0
	addq.b	#8, d0				; CLC : ADC #$08
	move.b	d0, (W+$CB).w			; STA $00CB
	move.w	d0, d2				; TAY (X16, high byte 0)
	move.b	-1(a0,d1.w), d3			; BIT.w DATA_80F6A1-1,x
	btst	#6, d3
	bne	CODE_C017F8			; BVS
	tst.b	d3
	bpl	CODE_C01809			; BPL
CODE_C01852:
	move.w	(sp)+, d1			; REP #$30 : PLX
	rts

; -- CODE_C01856: per-frame stage update (A8 X8, D=0) -------------------------
CODE_C01856:
	jsr	CODE_C134AC
	move.l	a5, -(sp)			; PHD
	clr.w	(W+$09CA).w			; STZ $09CA (16)
	clr.w	(W+$09CC).w
	clr.w	(W+$09CE).w
	jsr	CODE_C10CA5
	jsr	CODE_C136C5
	jsr	CODE_C13619
	jsr	CODE_C136E4
	jsr	CODE_C3087C
	jsr	CODE_C20000
	jsr	CODE_C30694
	move.b	(W+$0BD8).w, d1			; LDX $0BD8 (X8)
	bne	CODE_C018A0
	move.b	(W+$0C2E).w, d1			; LDX $0C2E
	beq	CODE_C018A0
	moveq	#0, d1				; LDX #$00
	move.b	d1, (W+$0BD7).w
	moveq	#0, d1
	move.b	d1, (W+$0BE7).w
	move.w	#$0C00, d0			; LDA #$0C00 : TCD
	lea	(W+$0C00).w, a5
	jsr	CODE_C10301
CODE_C018A0:
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0	; LDA $1DC5 (16)
	addi.w	#$0010, d0			; CLC : ADC #$0010
	LDWB	(W+$0C05).w, (W+$0C06).w, d3
	cmp.w	d3, d0				; CMP $0C05
	bhs	CODE_C018B5			; BCS
	addi.w	#$00E0, d0			; CLC : ADC #$00E0
	cmp.w	d3, d0
	bhs	CODE_C018B8			; BCS
CODE_C018B5:
	STWB	d0, (W+$0C05).w, (W+$0C06).w	; STA $0C05
CODE_C018B8:
	LDW	(W+$1DC8).w, d0			; LDA $1DC8
	subi.w	#$0018, d0			; SEC : SBC #$0018
	LDW	(W+$0C08).w, d3
	cmp.w	d3, d0				; CMP $0C08
	bmi	CODE_C018C7
	STW	d0, (W+$0C08).w
CODE_C018C7:
	bsr	CODE_C021A3
	jsr	CODE_C0243A
	jsr	CODE_C30740
	jsr	CODE_C307F3
	movea.l	(sp)+, a5			; PLD
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0	; LDA $1DC5
	STW	d0, (W+$00D8).w
	LDW	(W+$1DC8).w, d0
	STW	d0, (W+$00DA).w
	jsr	CODE_C007B5
	rts

; -- CODE_C0212A: load stage/room camera parameters from DATA_808D1F ----------
; index = table[$0B73*2] + $0B74*2 -> pointer -> 21-byte record.
CODE_C0212A:
	jsr	GenSetStagePlan			; Genesis: set stage plan before initial tilemap build
	lea	DATA_808D1F, a0
	clr.w	d0
	move.b	(W+$0B73).w, d0			; LDA $0B73 : AND #$00FF
	add.w	d0, d0
	move.w	d0, d1				; TAX
	clr.w	d0
	move.b	(W+$0B74).w, d0			; LDA $0B74 : AND #$00FF
	add.w	d0, d0
	move.b	1(a0,d1.w), d3			; CLC : ADC DATA_808D1F,x
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	add.w	d3, d0
	move.w	d0, d1				; TAX
	move.b	1(a0,d1.w), d0			; LDA DATA_808D1F,x
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	move.w	d0, d1				; TAX
	LDWB	(a0,d1.w), 1(a0,d1.w), d0
	STWB	d0, (W+$0B7D).w, (W+$0B7E).w
	LDWB	2(a0,d1.w), 3(a0,d1.w), d0
	STWB	d0, (W+$0B7F).w, (W+$0B80).w
	LDWB	4(a0,d1.w), 5(a0,d1.w), d0
	STWB	d0, (W+$0C05).w, (W+$0C06).w
	LDWB	6(a0,d1.w), 7(a0,d1.w), d0
	STWB	d0, (W+$0C08).w, (W+$0C09).w
	LDWB	8(a0,d1.w), 9(a0,d1.w), d0
	STWB	d0, (W+$1DC5).w, (W+$1DC6).w
	LDWB	$0A(a0,d1.w), $0B(a0,d1.w), d0
	STWB	d0, (W+$1DC8).w, (W+$1DC9).w
	LDWB	$0C(a0,d1.w), $0D(a0,d1.w), d0
	STWB	d0, (W+$1DFC).w, (W+$1DFD).w
	LDWB	$0E(a0,d1.w), $0F(a0,d1.w), d0
	STWB	d0, (W+$1DFA).w, (W+$1DFB).w
	LDWB	$10(a0,d1.w), $11(a0,d1.w), d0
	STWB	d0, (W+$1E00).w, (W+$1E01).w
	LDWB	$12(a0,d1.w), $13(a0,d1.w), d0
	STWB	d0, (W+$1DFE).w, (W+$1DFF).w
	move.b	$14(a0,d1.w), d0		; SEP #$20 : LDA +$14,x
	move.b	d0, (W+$0C5D).w
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

; -- CODE_C021A3: camera follow (D = $1DC0 inside) ----------------------------
CODE_C021A3:
	move.l	a5, -(sp)			; REP #$20 : PHD
	move.w	#$1DC0, d0			; LDA #$1DC0 : TCD
	lea	(W+$1DC0).w, a5
	LDWB	$05(a5), $06(a5), d0		; LDA $05
	STWB	d0, $1F(a5), $20(a5)		; STA $1F
	LDWB	$08(a5), $09(a5), d0		; LDA $08
	STWB	d0, $21(a5), $22(a5)		; STA $21
	LDWB	$12(a5), $13(a5), d0		; LDA $12 : EOR #$FFFF : INC
	neg.w	d0
	STWB	d0, $14(a5), $15(a5)		; STA $14
	move.b	$01(a5), d1			; SEP #$20 : LDX $01
	move.w	d1, d3				; JSR (DATA_C021D4,x)
	add.w	d3, d3
	lea	DATA_C021D4_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C027B6
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05
	STW	d0, (W+$00AE).w
	LDWB	$08(a5), $09(a5), d0		; LDA $08
	STW	d0, (W+$00B0).w
	movea.l	(sp)+, a5			; SEP #$20 : PLD
	rts

DATA_C021D4_68k:				; X = 0 / 2 (word table -> 4-byte entries)
	dc.l	CODE_C021D8
	dc.l	CODE_C02221

; -- CODE_C021D8: camera state 0 -> init, switch to state 2 (A8 X8, D=$1DC0)
CODE_C021D8:
	move.b	#$02, d0
	move.b	d0, $01(a5)			; STA $01
	clr.b	$02(a5)				; STZ $02
	clr.b	$03(a5)				; STZ $03
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05
	STWB	d0, $1F(a5), $20(a5)		; STA $1F
	STWB	d0, $2E(a5), $2F(a5)		; STA $2E
	LDWB	$08(a5), $09(a5), d0		; LDA $08
	STWB	d0, $21(a5), $22(a5)		; STA $21
	STWB	d0, $30(a5), $31(a5)		; STA $30
	LDWB	$3A(a5), $3B(a5), d0
	STWB	d0, $32(a5), $33(a5)
	LDWB	$3C(a5), $3D(a5), d0
	STWB	d0, $34(a5), $35(a5)
	LDWB	$3E(a5), $3F(a5), d0
	STWB	d0, $36(a5), $37(a5)
	LDWB	$40(a5), $41(a5), d0
	STWB	d0, $38(a5), $39(a5)
	clr.b	$29(a5)				; STZ $29 (16)
	clr.b	$2A(a5)
	clr.b	$24(a5)				; STZ $24 (16)
	clr.b	$25(a5)
	move.w	#$0008, d0
	STWB	d0, $12(a5), $13(a5)		; STA $12
	move.w	#$0003, d0
	STWB	d0, $42(a5), $43(a5)		; STA $42
	move.b	#$01, d0			; SEP #$20 : LDA #$01
	move.b	d0, $2A(a5)
	move.b	d0, $2C(a5)
	move.b	d0, $2B(a5)
	clr.b	$2D(a5)
	move.b	d0, $25(a5)
	move.b	d0, $27(a5)
	move.b	d0, $26(a5)
	clr.b	$28(a5)
	rts

; -- CODE_C02221: camera state 2 -> per-frame update (returns A16) ------------
CODE_C02221:
	bsr	CODE_C02236			; REP #$20
	bsr	CODE_C02260
	jsr	CODE_C02304
	jsr	CODE_C02401
	jsr	CODE_C0227D
	jsr	CODE_C022C0
	rts

; A16, D=$1DC0: clamp $2E toward $0C05 within [$16, $18]
CODE_C02236:
	LDWB	(W+$0C05).w, (W+$0C06).w, d0	; LDA $0C05
	LDWB	$2E(a5), $2F(a5), d3
	sub.w	d3, d0				; SEC : SBC $2E
	LDWB	$16(a5), $17(a5), d3
	sub.w	d3, d0				; SEC : SBC $16
	bmi	CODE_C0224D
	LDWB	(W+$0C05).w, (W+$0C06).w, d0
	LDWB	$2E(a5), $2F(a5), d3
	sub.w	d3, d0
	LDWB	$18(a5), $19(a5), d3
	sub.w	d3, d0				; SEC : SBC $18
	bpl	CODE_C0224D
	rts

CODE_C0224D:
	LDWB	$2E(a5), $2F(a5), d3
	add.w	d3, d0				; CLC : ADC $2E
	STWB	d0, $2E(a5), $2F(a5)
	rts

; unreferenced in the reference run (no caller found); translated for completeness
CODE_C02253:
	LDWB	(W+$0C1F).w, (W+$0C20).w, d0	; LDA $0C1F
	LDWB	(W+$0C05).w, (W+$0C06).w, d3
	sub.w	d3, d0				; SEC : SBC $0C05
	LDWB	$2E(a5), $2F(a5), d3
	add.w	d3, d0				; CLC : ADC $2E
	STWB	d0, $2E(a5), $2F(a5)
	rts

; A16, D=$1DC0: same for $30 toward $0C08 within [$1A, $1C]
CODE_C02260:
	LDW	(W+$0C08).w, d0			; LDA $0C08
	LDWB	$30(a5), $31(a5), d3
	sub.w	d3, d0				; SEC : SBC $30
	LDWB	$1A(a5), $1B(a5), d3
	sub.w	d3, d0				; SEC : SBC $1A
	bpl.s	CODE_C02260_a
	jmp	CODE_C02277			; BMI
CODE_C02260_a:
	LDW	(W+$0C08).w, d0
	LDWB	$30(a5), $31(a5), d3
	sub.w	d3, d0
	LDWB	$1C(a5), $1D(a5), d3
	sub.w	d3, d0				; SEC : SBC $1C
	bmi.s	CODE_C02260_b
	jmp	CODE_C02277			; BPL
CODE_C02260_b:
	rts
