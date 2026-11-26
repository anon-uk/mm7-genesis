; ---------------------------------------------------------------------------
; unit821: Bank $D8 Versus Mode fighter controller & state machine
;          (CODE_D88F9E..CODE_D8937A).
; DB = $80, D = $0C00 or $19C0 (a5), A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_D88F9E:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.l	a5, -(sp)			; PHD
	lea	(W+$0C00).w, a5			; PEA $0C00 : PLD
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDX $0B
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D88FB3_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D88FB3,x)
	jsr	CODE_D89DD4			; JSL CODE_D89DD4
	jsr	CODE_D89830			; JSR CODE_D89830
	movea.l	(sp)+, a5			; PLD
	rts

DATA_D88FB3_68k:
	dc.l	CODE_D88FBB
	dc.l	CODE_D88FC9
	dc.l	CODE_D88FD7
	dc.l	CODE_D88FEF

CODE_D88FBB:
	bsr.s	CODE_D89007
	bsr.s	CODE_D89064
	bsr.s	CODE_D89048
	bsr.s	CODE_D89050
	bra.s	CODE_D88FE3

CODE_D88FC9:
	bsr.s	CODE_D89007
	bsr.s	CODE_D89064
	bsr.s	CODE_D89048
	bsr.s	CODE_D89050
	bra.s	CODE_D88FFB

CODE_D88FD7:
	bsr.s	CODE_D89007
	bsr	CODE_D890B9
	bsr.s	CODE_D89048
	bsr.s	CODE_D89050
CODE_D88FE3:
	bsr.s	CODE_D89026
	bsr.s	CODE_D89064
	bsr.s	CODE_D8904C
	bra.s	CODE_D89050

CODE_D88FEF:
	bsr.s	CODE_D89007
	bsr	CODE_D890B9
	bsr.s	CODE_D89048
	bsr.s	CODE_D89050
CODE_D88FFB:
	bsr.s	CODE_D89026
	bsr	CODE_D890B9
	bsr.s	CODE_D8904C
	bra.s	CODE_D89050

CODE_D89007:
	lea	(W+$0C00).w, a5			; PEA $0C00 : PLD
	move.b	#$01, d0
	move.b	d0, $0E(a5)
	clr.b	$15(a5)
	LDWB	(W+$00A1).w, (W+$00A2).w, d0	; REP #$20 : LDA $00A1 : STA $45
	STWB	d0, $45(a5), $46(a5)
	LDWB	(W+$00A3).w, (W+$00A4).w, d0	; LDA $00A3 : STA $47
	STWB	d0, $47(a5), $48(a5)
	LDWB	(W+$00A5).w, (W+$00A6).w, d0	; LDA $00A5 : STA $49 : SEP #$20
	STWB	d0, $49(a5), $4A(a5)
	bra.s	CODE_D89041

CODE_D89026:
	lea	(W+$19C0).w, a5			; PEA $19C0 : PLD
	move.b	#$40, d0
	move.b	d0, $15(a5)
	LDWB	(W+$00A7).w, (W+$00A8).w, d0	; REP #$20 : LDA $00A7 : STA $45
	STWB	d0, $45(a5), $46(a5)
	LDWB	(W+$00A9).w, (W+$00AA).w, d0	; LDA $00A9 : STA $47
	STWB	d0, $47(a5), $48(a5)
	LDWB	(W+$00AB).w, (W+$00AC).w, d0	; LDA $00AB : STA $49 : SEP #$20
	STWB	d0, $49(a5), $4A(a5)
CODE_D89041:
	jsr	CODE_D897F5
	jsr	CODE_D89804
	rts

CODE_D89048:
	jsr	CODE_D897D9
	rts

CODE_D8904C:
	jsr	CODE_D897D9
	rts

CODE_D89050:
	move.b	$15(a5), d0
	bne.s	CODE_D8905B
	move.b	$4B(a5), d0
	beq.s	CODE_D89063
	clr.b	$0E(a5)
	rts

CODE_D8905B:
	move.b	$4B(a5), d0
	bne.s	CODE_D89063
	jsr	CODE_C03C9E
CODE_D89063:
	rts

CODE_D89064:
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 : STA $1F
	STWB	d0, $1F(a5), $20(a5)
	LDW	$08(a5), d0			; LDA $08 : STA $21
	STWB	d0, $21(a5), $22(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_D89658
	jsr	CODE_D896BB
	jsr	CODE_D8971E
	jsr	CODE_D8985B
	jsr	CODE_D89781
	jsr	CODE_D897A6
	jsr	CODE_D89558
	clr.b	$5F(a5)
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D89099_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D89099,x)
	jsr	CODE_D895F7
	jsr	CODE_C03A99
	jsr	CODE_D89589
	addq.b	#1, $40(a5)			; INC $40
	rts

DATA_D89099_68k:
	dc.l	CODE_D89146
	dc.l	CODE_D89177
	dc.l	CODE_D891B4
	dc.l	CODE_D891E0
	dc.l	CODE_D8921E
	dc.l	CODE_D8926C
	dc.l	CODE_D892A4
	dc.l	CODE_D892D5
	dc.l	CODE_D8937B
	dc.l	CODE_D893C6
	dc.l	CODE_D893FC
	dc.l	CODE_D89433
	dc.l	CODE_D89454
	dc.l	CODE_D8948F
	dc.l	CODE_D894AE
	dc.l	CODE_D894EF

CODE_D890B9:
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 : STA $1F
	STWB	d0, $1F(a5), $20(a5)
	LDW	$08(a5), d0			; LDA $08 : STA $21
	STWB	d0, $21(a5), $22(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_D89658
	jsr	CODE_D896BB
	jsr	CODE_D8971E
	jsr	CODE_D8985B
	jsr	CODE_D89637
	jsr	CODE_D89612
	jsr	CODE_D89558
	clr.b	$5F(a5)
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D890F1_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D890F1,x)
	jsr	CODE_D895F7
	jsr	CODE_D895D5
	jsr	CODE_C03A99
	jsr	CODE_D895B3
	addq.b	#1, $40(a5)			; INC $40
	rts

DATA_D890F1_68k:
	dc.l	CODE_D89111
	dc.l	CODE_D89177
	dc.l	CODE_D891B4
	dc.l	CODE_D891E0
	dc.l	CODE_D8921E
	dc.l	CODE_D8926C
	dc.l	CODE_D892A4
	dc.l	CODE_D892D5
	dc.l	CODE_D8937B
	dc.l	CODE_D893C6
	dc.l	CODE_D893FC
	dc.l	CODE_D89433
	dc.l	CODE_D89454
	dc.l	CODE_D8948F
	dc.l	CODE_D894AE
	dc.l	CODE_D894EF

CODE_D89111:
	move.w	#$C77F, d0			; REP #$20 : LDA #DATA_81C77F : STA $2C
	STW	d0, $2C(a5)
	move.w	#$A1BC, d0			; LDA #DATA_80A1BC : STA $23
	STWB	d0, $23(a5), $24(a5)
	move.w	#$078A, d0			; LDA #$078A : STA $3B
	STWB	d0, $3B(a5), $3C(a5)
	move.w	#$0180, d0			; LDA #$0180 : STA $39 : SEP #$20
	STWB	d0, $39(a5), $3A(a5)
	move.b	#$60, d0
	move.b	d0, $3D(a5)
	move.b	#$68, d0
	moveq	#0, d1
	move.b	$15(a5), d1			; LDX $15 : BEQ
	beq.s	CODE_D89135
	move.b	#$73, d0
CODE_D89135:
	move.b	d0, $36(a5)
	move.b	#$74, d0
	move.b	d0, $41(a5)
	move.b	#$4A, d0
	move.b	d0, $12(a5)
	move.b	#$01, d0
	move.b	d0, $0A(a5)
	jmp	CODE_D89A13

CODE_D89146:
	move.w	#$B89B, d0			; REP #$20 : LDA #DATA_81B89B : STA $2C
	STW	d0, $2C(a5)
	move.w	#$A1AA, d0			; LDA #DATA_80A1AA : STA $23
	STWB	d0, $23(a5), $24(a5)
	move.w	#$059C, d0			; LDA #$059C : STA $3B
	STWB	d0, $3B(a5), $3C(a5)
	move.w	#$0180, d0			; LDA #$0180 : STA $39 : SEP #$20
	STWB	d0, $39(a5), $3A(a5)
	move.b	#$40, d0
	move.b	d0, $3D(a5)
	clr.b	$0A(a5)
	clr.b	$12(a5)
	move.b	#$06, d0
	moveq	#0, d1
	move.b	$15(a5), d1			; LDX $15 : BEQ
	beq.s	CODE_D8916E
	move.b	#$0A, d0
CODE_D8916E:
	move.b	d0, $36(a5)
	move.b	#$7A, d0
	move.b	d0, $41(a5)
	jmp	CODE_D89A13

CODE_D89177:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8917C_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_D8917C_68k:
	dc.l	CODE_D89182
	dc.l	CODE_D89199
	dc.l	CODE_D891A8

CODE_D89182:
	addq.b	#2, $02(a5)			; INC $02 : INC $02
	move.b	#$00, d0
	jsr	CODE_D89A5C
	move.w	#$F800, d0			; REP #$20 : LDA #$F800 : STA $1A : SEP #$20
	STW	d0, $1A(a5)
	move.b	#$00, d0
	jmp	CODE_D89A68

CODE_D89199:
	jsr	CODE_C10270
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq.s	CODE_D891A7
	addq.b	#2, $02(a5)			; INC $02 : INC $02
CODE_D891A7:
	rts

CODE_D891A8:
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	bpl.s	CODE_D891B3
	jmp	CODE_D89A74

CODE_D891B3:
	rts

CODE_D891B4:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02 : BNE
	bne.s	CODE_D891BF
	addq.b	#1, $02(a5)
	move.b	#$02, d0
	jsr	CODE_D89A5C
CODE_D891BF:
	moveq	#$10, d1			; LDX #$10
	jsr	CODE_D899D8
	moveq	#$12, d1			; LDX #$12
	jsr	CODE_D899EC
	moveq	#$02, d1			; LDX #$02
	jsr	CODE_D89A02
	move.b	$35(a5), d0
	bne.s	CODE_D891DD
	jsr	CODE_D89991
	jsr	CODE_D899AE
	beq.s	CODE_D891DD
	jmp	CODE_D89A7D

CODE_D891DD:
	jmp	CODE_D899CA

CODE_D891E0:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02 : BNE
	bne.s	CODE_D891EB
	addq.b	#1, $02(a5)
	move.b	#$04, d0
	jsr	CODE_D89A5C
CODE_D891EB:
	move.b	$34(a5), d0
	beq.s	CODE_D891F5
	move.b	$33(a5), d0
	bne.s	CODE_D89204
	bra.s	CODE_D891FF

CODE_D891F5:
	move.b	$4A(a5), d0
	btst	#6, d0				; BIT #$40 : BEQ
	beq.s	CODE_D89204
	move.b	$32(a5), d0
	bne.s	CODE_D89204
CODE_D891FF:
	jsr	CODE_D89A74
	bra.s	CODE_D891B4

CODE_D89204:
	jsr	CODE_D89991
	jsr	CODE_D899AE
	bne.s	CODE_D8920F
	jmp	CODE_D89A74

CODE_D8920F:
	moveq	#$04, d1			; LDX #$04
	jsr	CODE_D89A02
	jsr	CODE_D8999D
	jsr	CODE_C10257
	jmp	CODE_D899CA

CODE_D8921E:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02 : BNE
	bne.s	CODE_D89235
	addq.b	#1, $02(a5)
	move.b	#$06, d0
	jsr	CODE_D89A5C
	LDWB	$3B(a5), $3C(a5), d0		; REP #$20 : LDA $3B : STA $1A : SEP #$20
	STW	d0, $1A(a5)
	move.b	$3D(a5), d0
	move.b	d0, $1C(a5)
CODE_D89235:
	moveq	#$14, d1			; LDX #$14
	jsr	CODE_D899D8
	moveq	#$14, d1			; LDX #$14
	jsr	CODE_D899EC
	moveq	#$16, d1			; LDX #$16
	jsr	CODE_D89A02
	move.b	$1B(a5), d0
	bmi.s	CODE_D89254
	move.b	$25(a5), d0
	btst	#0, d0				; BIT #$01 : BNE
	bne.s	CODE_D89254
	move.b	$46(a5), d0
	btst	#7, d0				; BIT #$80 : BNE
	bne.s	CODE_D8925B
CODE_D89254:
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	jmp	CODE_D89A8F

CODE_D8925B:
	jsr	CODE_D899AE
	beq.s	CODE_D89263
	jsr	CODE_D8999D
CODE_D89263:
	jsr	CODE_C102A9
	jsr	CODE_C3724D
	rts

CODE_D8926C:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02 : BNE
	bne.s	CODE_D8927B
	addq.b	#1, $02(a5)
	move.b	#$08, d0
	jsr	CODE_D89A5C
	move.b	$3D(a5), d0
	move.b	d0, $1C(a5)
CODE_D8927B:
	moveq	#$18, d1			; LDX #$18
	jsr	CODE_D899D8
	moveq	#$18, d1			; LDX #$18
	jsr	CODE_D899EC
	moveq	#$1A, d1			; LDX #$1A
	jsr	CODE_D89A02
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq.s	CODE_D89293
	jmp	CODE_D89A98

CODE_D89293:
	jsr	CODE_D899AE
	beq.s	CODE_D8929B
	jsr	CODE_D8999D
CODE_D8929B:
	jsr	CODE_C102A9
	jsr	CODE_C3724D
	rts

CODE_D892A4:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02 : BNE
	bne.s	CODE_D892B3
	addq.b	#1, $02(a5)
	move.b	#$0A, d0
	jsr	CODE_D89A5C
	move.b	#$05, d0
	move.b	d0, $3E(a5)
CODE_D892B3:
	moveq	#$1C, d1			; LDX #$1C
	jsr	CODE_D899D8
	moveq	#$1C, d1			; LDX #$1C
	jsr	CODE_D899EC
	moveq	#$1E, d1			; LDX #$1E
	jsr	CODE_D89A02
	jsr	CODE_D89991
	jsr	CODE_D899AE
	beq.s	CODE_D892CD
	jmp	CODE_D89A7D

CODE_D892CD:
	subq.b	#1, $3E(a5)
	bne.s	CODE_D892D4
	jmp	CODE_D89A74

CODE_D892D4:
	rts

CODE_D892D5:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D892DA_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_D892DA_68k:
	dc.l	CODE_D892E4
	dc.l	CODE_D892FF
	dc.l	CODE_D8930E
	dc.l	CODE_D8933B
	dc.l	CODE_D8934B

CODE_D892E4:
	move.b	#$0C, d0
	jsr	CODE_D89A5C
	move.b	#$FF, d0
	move.b	d0, $44(a5)
	moveq	#$02, d1			; LDX #$02
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02 : BNE
	bne.s	CODE_D892F7
	moveq	#$06, d1			; LDX #$06
CODE_D892F7:
	move.b	d1, $02(a5)
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	bra.s	CODE_D892D5

CODE_D892FF:
	addq.b	#2, $02(a5)			; INC $02 : INC $02
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	clr.b	$29(a5)
	move.b	#$08, d0
	move.b	d0, $3E(a5)
	rts

CODE_D8930E:
	jsr	CODE_C03C17
	move.w	#$00E0, d0			; REP #$20 : LDA #$00E0
	btst	#6, $14(a5)			; BIT $13 (A16: V = bit 14 = bit 6 of $14) : BVC
	beq.s	CODE_D8931F
	neg.w	d0				; EOR #$FFFF : INC
CODE_D8931F:
	STW	d0, $18(a5)			; STA $18 : SEP #$20
	jsr	CODE_C10257
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02 : BNE
	bne.s	CODE_D89332
	move.b	#$08, d0
	move.b	d0, $02(a5)
	rts

CODE_D89332:
	subq.b	#1, $3E(a5)
	bne.s	CODE_D8933A
	move.b	#$10, d0
	bra.s	CODE_D8936C

CODE_D8933A:
	rts

CODE_D8933B:
	addq.b	#2, $02(a5)			; INC $02 : INC $02
	move.w	#$0200, d0			; REP #$20 : LDA #$0200 : STA $1A : SEP #$20
	STW	d0, $1A(a5)
	clr.b	$29(a5)
	rts

CODE_D8934B:
	jsr	CODE_C03C17
	move.w	#$0180, d0			; REP #$20 : LDA #$0180
	btst	#6, $14(a5)			; BIT $13 (A16: V = bit 14 = bit 6 of $14) : BVC
	beq.s	CODE_D8935C
	neg.w	d0				; EOR #$FFFF : INC
CODE_D8935C:
	STW	d0, $18(a5)			; STA $18 : SEP #$20
	jsr	CODE_C102A9
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq.s	CODE_D8937A
	move.b	#$10, d0
CODE_D8936C:
	move.b	d0, $44(a5)
	move.b	$42(a5), d0
	cmpi.b	#$10, d0			; CMP #$10 : BCS
	bhs.s	CODE_D89377
	jmp	CODE_D89A74

CODE_D89377:
	jmp	CODE_D89AB3

CODE_D8937A:
	rts
