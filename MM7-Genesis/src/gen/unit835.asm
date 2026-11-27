; ---------------------------------------------------------------------------
; unit835: Bank $D8 object code CODE_D8A331..CODE_D8A61F (round-2 stubs)
;          jump-table targets of CODE_D8A303 / CODE_D8A401 / CODE_D8A564.
; D = object slot (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_D8A331:
	move.w	#$BC45, d0			; REP #$20 : LDA #DATA_80BC45 : STA $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	move.w	#$D1CB, d0			; LDA #DATA_81D1CB : STA $2C
	move.b	d0, $2C(a5)
	ror.w	#8, d0
	move.b	d0, $2D(a5)
	ror.w	#8, d0
	move.b	#$06, d0			; SEP #$20
	move.b	d0, $0F(a5)
	clr.b	$3D(a5)
	move.b	$2E(a5), d0
	move.b	d0, $3C(a5)
	move.b	#$40, d0
	move.b	d0, $15(a5)
	move.b	#$01, d0
	andi.b	#$FE, $14(a5)			; TRB $14
	move.b	#$7D, d0
	move.b	d0, $12(a5)
	move.b	#$01, d0
	move.b	d0, $3B(a5)
	move.b	#$02, d0
	move.b	d0, $0B(a5)
	jsr	CODE_D8AB42
	move.b	#$04, d0
	move.b	d0, $0B(a5)
	jsr	CODE_D8AB42
	move.b	#$06, d0
	move.b	d0, $0B(a5)
	jsr	CODE_D8AB42
	move.b	#$08, d0
	move.b	d0, $0B(a5)
	move.b	#$10, d0
	move.b	d0, $3A(a5)
	move.b	#$0A, d0
	move.b	d0, $32(a5)
	jsr	CODE_D8AB42
	rts

CODE_D8A37E:
	move.w	#$BC57, d0			; REP #$20 : LDA #DATA_80BC57 : STA $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	move.b	#$0A, d0			; SEP #$20
	move.b	d0, $0F(a5)
	clr.b	$30(a5)
	move.b	#$10, d0
	andi.b	#$EF, $14(a5)			; TRB $14
	move.b	#$0E, d0
	move.b	d0, $3A(a5)
	move.b	#$0C, d0
	move.b	d0, $0B(a5)
	move.b	#$06, d0
	move.b	d0, $32(a5)
	jsr	CODE_D8AB42
	move.b	#$06, d0
	move.b	d0, $01(a5)
	rts

CODE_D8A3A5:
	move.w	#$BC60, d0			; REP #$20 : LDA #DATA_80BC60 : STA $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	clr.b	$30(a5)				; SEP #$20 : STZ $30
	move.b	#$06, d0
	move.b	d0, $0F(a5)
	move.b	#$08, d0
	move.b	d0, $01(a5)
	rts

CODE_D8A3B9:
	move.b	#$0A, d0
	move.b	d0, $01(a5)
	move.b	#$60, d0
	move.b	d0, $15(a5)
	move.b	#$01, d0
	andi.b	#$FE, $14(a5)			; TRB $14
	move.b	#$7D, d0
	move.b	d0, $12(a5)
	move.w	#$D1CB, d0			; REP #$20 : LDA #DATA_81D1CB : STA $2C
	move.b	d0, $2C(a5)
	ror.w	#8, d0
	move.b	d0, $2D(a5)
	ror.w	#8, d0
	rts

CODE_D8A3D3:
	move.b	#$0C, d0
	move.b	d0, $01(a5)
	move.b	$32(a5), d0
	move.b	d0, $0F(a5)
	move.b	$3A(a5), d0
	jsr	CODE_D8AAC7
	rts

CODE_D8A3E1:
	addq.b	#1, $03(a5)
CODE_D8A3E3:
	moveq	#0, d1				; REP #$10 : LDX $34 (X16)
	LDW	$34(a5), d1
	lea	(W).w, a0
	move.b	$14(a0,d1.w), d0		; LDA.w $0014,x
	move.b	d0, $14(a5)
	move.b	$36(a0,d1.w), d0		; LDA.w $0036,x
	move.b	d0, $36(a5)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	#$0C, d0
	move.b	d0, $01(a5)
	move.b	$32(a5), d0
	move.b	d0, $0F(a5)
	move.b	$3A(a5), d0
	jsr	CODE_D8AAC7
	rts

CODE_D8A413:
	move.b	$03(a5), d0
	bne	CODE_D8A46D
	move.w	#$0C00, d0			; REP #$20
	STW	d0, (W+$1DFA).w
	STW	d0, (W+$1DFC).w
	move.w	#$0100, d0
	STW	d0, (W+$1DFE).w
	STW	d0, (W+$1E00).w
	move.w	#$0B98, d0
	move.b	d0, (W+$1E37).w			; odd address: byte stores
	ror.w	#8, d0
	move.b	d0, (W+$1E38).w
	ror.w	#8, d0
	move.w	#$01A0, d0
	move.b	d0, (W+$1E39).w
	ror.w	#8, d0
	move.b	d0, (W+$1E3A).w
	ror.w	#8, d0
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	move.b	d0, (W+$1E43).w
	ror.w	#8, d0
	move.b	d0, (W+$1E44).w
	ror.w	#8, d0
	; The disassembly shows "LDA.b #$B8 : TSB.w $0585" here, but the ROM bytes
	; are A9 B8 0C 85 05 and M=0: LDA #$0CB8 : STA $05 (see notes).
	move.w	#$0CB8, d0
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	move.w	#$0080, d0
	STW	d0, $08(a5)
	move.b	#$0A, d0			; SEP #$20
	move.b	d0, (W+$1E11).w
	clr.b	(W+$1E12).w
	jsr	CODE_C025C2
	move.b	#$F6, d0
	moveq	#3, d2				; LDY #$03
	jsr	CODE_C031B7
	move.b	#$F0, d0
	jsr	CODE_C30EB0
	move.b	#$C0, d0
	move.b	d0, $37(a5)
	move.b	#$40, d0
	move.b	d0, $32(a5)
	addq.b	#1, $29(a5)
	addq.b	#1, $03(a5)
CODE_D8A46D:
	subq.b	#1, $32(a5)
	bne	CODE_D8A47F
	addq.b	#1, $32(a5)
	jsr	CODE_C30312
	bcs	CODE_D8A47F			; carry-return convention
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_D8A47F:
	rts

CODE_D8A480:
	move.b	$03(a5), d0
	bne	CODE_D8A49F
	move.b	#$02, d0
	jsr	CODE_D8AAC7
	jsr	CODE_C03A99
	move.b	#$C0, d0
	move.b	d0, $37(a5)
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	clr.w	$18(a5)				; REP #$20 : STZ $18 : STZ $1A
	clr.w	$1A(a5)
	addq.b	#1, $03(a5)			; SEP #$20 : INC $03 (N used by BMI)
CODE_D8A49F:
	bmi	CODE_D8A4D5
	jsr	CODE_C102A9
	LDW	$1A(a5), d0			; REP #$20 : LDA $1A : CMP #$FC00
	cmpi.w	#$FC00, d0
	bhs	CODE_D8A4B4			; BCS
	bpl	CODE_D8A4B4			; BPL
	clr.b	$1C(a5)
CODE_D8A4B4:
	jsr	CODE_C10301
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_D8A4D4
	clr.b	$1A(a5)
	move.b	#$02, d0
	move.b	d0, $1B(a5)
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	move.b	#$80, d0
	move.b	d0, $03(a5)
	move.b	#$10, d0
	moveq	#4, d1				; LDX #$04
	jsr	CODE_C0265B
CODE_D8A4D4:
	rts

CODE_D8A4D5:
	jsr	CODE_C102A9
	jsr	CODE_C10301
	andi.b	#$02, d0			; AND on A returned by C10301
	beq	CODE_D8A4FF
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	clr.b	$1C(a5)
	clr.b	$29(a5)
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$30, d0
	move.b	d0, $32(a5)
	moveq	#4, d1
	jsr	CODE_C0265B
	move.b	#$31, d0
	jsr	CODE_C031DA
CODE_D8A4FF:
	rts

CODE_D8A500:
	move.b	$03(a5), d0
	bne	CODE_D8A51F
	subq.b	#1, $32(a5)
	bne	CODE_D8A539
	move.b	#$50, d0
	move.b	d0, $32(a5)
	move.b	#$02, d0
	jsr	CODE_D8AAC7
	jsr	CODE_C03A99
	jsr	CODE_C302C0
	clr.b	$37(a5)
	clr.b	$30(a5)
	addq.b	#1, $03(a5)
CODE_D8A51F:
	bmi	CODE_D8A53A
	btst	#7, $17(a5)			; BIT $17 : BMI
	bne	CODE_D8A52D
	jsr	CODE_C03C17
	jsr	CODE_C03A99
CODE_D8A52D:
	subq.b	#1, $32(a5)
	bne	CODE_D8A539
	move.b	#$40, d0
	move.b	d0, $32(a5)
	move.b	#$80, d0
	move.b	d0, $03(a5)
CODE_D8A539:
	rts

CODE_D8A53A:
	jsr	CODE_C302D0
	bcc	CODE_D8A54A			; carry-return convention
	move.b	#$04, d0
	move.b	d0, $01(a5)
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_D8A54A:
	rts

CODE_D8A54B:
	move.b	$03(a5), d0
	bne	CODE_D8A555
	move.b	#$40, d0
	move.b	d0, $32(a5)
	addq.b	#1, $03(a5)
CODE_D8A555:
	subq.b	#1, $32(a5)
	bne	CODE_D8A563
	move.b	#$04, d0
	move.b	d0, $01(a5)
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_D8A563:
	rts

CODE_D8A59E:
	move.b	$03(a5), d0
	bne	CODE_D8A5C2
	move.b	#$C0, d0
	move.b	d0, $37(a5)
	move.b	#$30, d0
	move.b	d0, $32(a5)
	move.b	#$0E, d0
	move.b	d0, $30(a5)
	move.w	#$BC4E, d0			; REP #$20 : LDA #DATA_80BC4E : STA $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	move.b	#$01, d0			; SEP #$20
	jsr	CODE_D8AAC7
	jsr	CODE_C03A99
	addq.b	#1, $03(a5)
CODE_D8A5C2:
	move.b	#$0E, d0
	move.b	d0, $30(a5)
	btst	#6, $17(a5)			; BIT $17 : BVC
	beq	CODE_D8A5CC
	clr.b	$30(a5)
CODE_D8A5CC:
	btst	#7, $17(a5)			; BIT $17 : BMI
	bne	CODE_D8A5D8
	jsr	CODE_C03C17
	jsr	CODE_C03A99
CODE_D8A5D8:
	subq.b	#1, $32(a5)
	bne	CODE_D8A5DF
	jsr	CODE_D8ABA3
CODE_D8A5DF:
	rts

CODE_D8A5E0:
	move.b	$03(a5), d0
	bne	CODE_D8A602
	move.b	#$00, d0
	move.b	d0, $37(a5)
	move.b	#$02, d0
	jsr	CODE_D8AAC7
	jsr	CODE_C03A99
	move.b	#$30, d0
	move.b	d0, $32(a5)
	clr.b	$30(a5)
	move.w	#$BC4E, d0			; REP #$20 : LDA #DATA_80BC4E : STA $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	addq.b	#1, $03(a5)			; SEP #$20 : INC $03
CODE_D8A602:
	move.b	#$0E, d0
	move.b	d0, $30(a5)
	btst	#6, $17(a5)			; BIT $17 : BVC
	beq	CODE_D8A60C
	clr.b	$30(a5)
CODE_D8A60C:
	btst	#7, $17(a5)			; BIT $17 : BMI
	bne	CODE_D8A618
	jsr	CODE_C03C17
	jsr	CODE_C03A99
CODE_D8A618:
	subq.b	#1, $32(a5)
	bne	CODE_D8A61F
	jsr	CODE_D8ABA3
CODE_D8A61F:
	rts
