; ---------------------------------------------------------------------------
; unit820: Bank $D8 HDMA rotating-box window builder (CODE_D88BAF..CODE_D88E6A)
;          and multiply wrapper (CODE_D88F1D).
; (CODE_D88E74..CODE_D88EFB and CODE_D88F29..CODE_D88F7C are already ported.)
; ---------------------------------------------------------------------------

CODE_D88BAF:
	move.l	a5, -(sp)			; PHD
	lea	(W).w, a5			; PEA $0000 : PLD (D = $0000)
	LDW	(W+$0BF0).w, d0			; REP #$30 : LDA $0BF0
	STW	d0, (W+$0002).w			; STA $02
	LDW	(W+$0BF4).w, d0			; LDA $0BF4
	STW	d0, (W+$0010).w			; STA $10
	LDW	(W+$0BF6).w, d0			; LDA $0BF6
	STW	d0, (W+$0012).w			; STA $12
	move.w	#$0004, d0			; LDA #$0004
	LDW	(W+$0BF0).w, d3			; CMP $0BF0 : BCS
	cmp.w	d3, d0
	bhs.s	CODE_D88BD5
	move.w	#$0080, d0			; LDA #$0080
	cmp.w	d3, d0				; CMP $0BF0 : BCS
	bhs.s	CODE_D88BD8
CODE_D88BD5:
	STW	d0, (W+$0BF0).w			; STA $0BF0
CODE_D88BD8:
	moveq	#0, d1				; LDX #$0000
	LDW	(W+$0BF2).w, d0			; LDA $0BF2
CODE_D88BDE:
	cmpi.w	#$005A, d0			; CMP #$005A : BCC
	blo.s	CODE_D88BE8
	subi.w	#$005A, d0			; SBC #$005A (C=1 from CMP)
	bra.s	CODE_D88BDE

CODE_D88BE8:
	addi.w	#$002D, d0			; CLC : ADC #$002D
CODE_D88BEC:
	STW	d0, (W+$0000).w			; STA $00
	move.w	d0, -(sp)			; PHA
	move.w	d1, -(sp)			; PHX
	jsr	CODE_D88E74			; JSL CODE_D88E74
	move.w	(sp)+, d1			; PLX
	lea	(W+$0020).w, a0
	LDW	(W+$0014).w, d0			; LDA $14 : STA $20,x (d1 = 0,4,8,12 even)
	STW	d0, (a0,d1.w)
	LDW	(W+$0016).w, d0			; LDA $16 : STA $22,x
	STW	d0, 2(a0,d1.w)
	move.w	(sp)+, d0			; PLA
	addi.w	#$005A, d0			; CLC : ADC #$005A
	addq.w	#4, d1				; INX x4
	cmpi.w	#$0010, d1			; CPX #$0010 : BCC
	blo.s	CODE_D88BEC
	; SEP #$11 (X8, C=1, A stays A16)
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	LDW	(W+$0028).w, d0			; LDA $28
	LDW	(W+$0024).w, d3			; SBC $24 (C=1 from SEP #$11)
	sub.w	d3, d0
	STW	d0, (W+$0000).w			; STA $00
	andi.w	#$00FF, d0			; AND #$00FF
	ror.w	#8, d0				; XBA
	move.w	d0, (HW_4204).l			; STA $4204 (16-bit dividend)
	LDW	(W+$0026).w, d0			; LDA $26 : SEC : SBC $2A : STA $02
	LDW	(W+$002A).w, d3
	sub.w	d3, d0
	STW	d0, (W+$0002).w
	move.b	d0, d1				; TAX (X8, d1.hi=0)
	jsr	HwDiv				; STX $4206 (d0.b == d1.b)
	LDW	(W+$0026).w, d0			; LDA $26 : SEC : SBC $2A : STA $1C
	LDW	(W+$002A).w, d3
	sub.w	d3, d0
	STW	d0, (W+$001C).w
	LDW	(W+$0022).w, d0			; LDA $22 : SEC : SBC $26 : STA $1E
	LDW	(W+$0026).w, d3
	sub.w	d3, d0
	STW	d0, (W+$001E).w
	move.w	(HW_4214).l, d0			; LDA $4214 : STA $18
	STW	d0, (W+$0018).w
	LDW	(W+$0002).w, d0			; LDA $02 : AND #$00FF : XBA : STA $4204
	andi.w	#$00FF, d0
	ror.w	#8, d0
	move.w	d0, (HW_4204).l
	move.b	(W+$0000).w, d1			; LDX $00 (X8)
	move.b	d1, d0
	jsr	HwDiv				; STX $4206 (NOP #8 dropped)
	move.w	(HW_4214).l, d0			; LDA $4214 : STA $1A
	STW	d0, (W+$001A).w
	; REP #$30 (A16, X16)
	LDW	(W+$0BF8).w, d0			; LDA $0BF8 : STA $08 : TAX
	STW	d0, (W+$0008).w
	move.w	d0, d1
	eori.w	#$0200, d0			; EOR #$0200 : STA $0BF8
	STW	d0, (W+$0BF8).w
	LDW	(W+$0020).w, d0			; LDA $20 : CMP $24 : BEQ
	LDW	(W+$0024).w, d3
	cmp.w	d3, d0
	beq.w	CODE_D88C99
	LDW	(W+$002A).w, d0			; LDA $2A : CMP $2E : BNE
	LDW	(W+$002E).w, d3
	cmp.w	d3, d0
	bne.w	CODE_D88CD1
	LDW	(W+$0028).w, d0			; LDA $28 : SEC : SBC $1DC5 (odd)
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d3
	sub.w	d3, d0
	bsr	CODE_D88E33
	STW	d0, (W+$0010).w			; STA $10
	LDW	(W+$002C).w, d0			; LDA $2C : SEC : SBC $1DC5 (odd)
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d3
	sub.w	d3, d0
	bsr	CODE_D88E33
	STW	d0, (W+$0012).w			; STA $12
	bsr	CODE_D88E42
CODE_D88C86:
	lea	(SRAM7F+$C100).l, a0
	LDW	(W+$0010).w, d0			; LDA $10 : STA $7FC100,x (x may be odd)
	STWB	d0, (a0,d1.w), 1(a0,d1.w)
	lea	(SRAM7F+$C200).l, a0
	LDW	(W+$0012).w, d0			; LDA $12 : STA $7FC200,x
	STWB	d0, (a0,d1.w), 1(a0,d1.w)
	addq.w	#1, d1				; INX
	LDW	(W+$001C).w, d3			; DEC $1C : BNE
	subq.w	#1, d3
	STW	d3, (W+$001C).w
	tst.w	d3
	bne.s	CODE_D88C86
	bra.w	CODE_D88CC3

CODE_D88C99:
	LDW	(W+$0024).w, d0			; LDA $24 : SEC : SBC $1DC5 (odd)
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d3
	sub.w	d3, d0
	bsr	CODE_D88E33
	STW	d0, (W+$0010).w			; STA $10
	LDW	(W+$0028).w, d0			; LDA $28 : SEC : SBC $1DC5 (odd)
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d3
	sub.w	d3, d0
	bsr	CODE_D88E33
	STW	d0, (W+$0012).w			; STA $12
	bsr	CODE_D88E42
CODE_D88CB2:
	lea	(SRAM7F+$C100).l, a0
	LDW	(W+$0010).w, d0			; LDA $10 : STA $7FC100,x
	STWB	d0, (a0,d1.w), 1(a0,d1.w)
	lea	(SRAM7F+$C200).l, a0
	LDW	(W+$0012).w, d0			; LDA $12 : STA $7FC200,x
	STWB	d0, (a0,d1.w), 1(a0,d1.w)
	addq.w	#1, d1				; INX
	LDW	(W+$001E).w, d3			; DEC $1E : BNE
	subq.w	#1, d3
	STW	d3, (W+$001E).w
	tst.w	d3
	bne.s	CODE_D88CB2
CODE_D88CC3:
	moveq	#0, d0				; LDA #$0000
	lea	(SRAM7F+$C100).l, a0
	STWB	d0, (a0,d1.w), 1(a0,d1.w)	; STA $7FC100,x
	lea	(SRAM7F+$C200).l, a0
	STWB	d0, (a0,d1.w), 1(a0,d1.w)	; STA $7FC200,x
	bra	CODE_D88D60

CODE_D88CD1:
	clr.w	(W+$0010).w			; STZ $10
	clr.w	(W+$0012).w			; STZ $12
	LDW	(W+$0028).w, d0			; LDA $28 : SEC : SBC $1DC5 (odd)
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d3
	sub.w	d3, d0
	STWB	d0, (W+$0011).w, (W+$0012).w	; STA $11 (odd)
	tst.w	d0				; BPL
	bpl.s	CODE_D88CE4
	move.w	#$FFFF, d0			; LDA #$FFFF : STA $12
	move.w	d0, (W+$0012).w
CODE_D88CE4:
	LDW	(W+$0010).w, d0			; LDA $10 : PHA
	move.w	d0, -(sp)
	LDW	(W+$0012).w, d0			; LDA $12 : PHA
	move.w	d0, -(sp)
	move.w	d1, -(sp)			; PHX
	LDW	(W+$001C).w, d2			; LDY $1C
CODE_D88CED:
	LDW	(W+$0010).w, d0			; LDA $10 : SEC : SBC $18 : STA $10
	LDW	(W+$0018).w, d3
	sub.w	d3, d0
	move	sr, d7
	STW	d0, (W+$0010).w
	move	d7, ccr				; BCS (no borrow -> bhs)
	bhs.s	CODE_D88CF8
	LDW	(W+$0012).w, d3			; DEC $12
	subq.w	#1, d3
	STW	d3, (W+$0012).w
CODE_D88CF8:
	bsr	CODE_D88E53
	lea	(SRAM7F+$C100).l, a0
	STWB	d0, (a0,d1.w), 1(a0,d1.w)	; STA $7FC100,x
	addq.w	#1, d1				; INX
	subq.w	#1, d2				; DEY : BNE
	bne.s	CODE_D88CED
	LDW	(W+$001E).w, d2			; LDY $1E
CODE_D88D05:
	LDW	(W+$0010).w, d0			; LDA $10 : CLC : ADC $1A : STA $10
	LDW	(W+$001A).w, d3
	add.w	d3, d0
	move	sr, d7
	STW	d0, (W+$0010).w
	move	d7, ccr				; BCC
	bcc.s	CODE_D88D10
	LDW	(W+$0012).w, d3			; INC $12
	addq.w	#1, d3
	STW	d3, (W+$0012).w
CODE_D88D10:
	bsr	CODE_D88E53
	lea	(SRAM7F+$C100).l, a0
	STWB	d0, (a0,d1.w), 1(a0,d1.w)	; STA $7FC100,x
	addq.w	#1, d1				; INX
	subq.w	#1, d2				; DEY : BNE
	bne.s	CODE_D88D05
	moveq	#0, d0				; LDA #$0000 : STA $7FC100,x
	lea	(SRAM7F+$C100).l, a0
	STWB	d0, (a0,d1.w), 1(a0,d1.w)
	move.w	(sp)+, d1			; PLX
	move.w	(sp)+, d0			; PLA : STA $12
	STW	d0, (W+$0012).w
	move.w	(sp)+, d0			; PLA : STA $10
	STW	d0, (W+$0010).w
	LDW	(W+$001E).w, d2			; LDY $1E
CODE_D88D2B:
	LDW	(W+$0010).w, d0			; LDA $10 : CLC : ADC $1A : STA $10
	LDW	(W+$001A).w, d3
	add.w	d3, d0
	move	sr, d7
	STW	d0, (W+$0010).w
	move	d7, ccr				; BCC
	bcc.s	CODE_D88D36
	LDW	(W+$0012).w, d3			; INC $12
	addq.w	#1, d3
	STW	d3, (W+$0012).w
CODE_D88D36:
	bsr	CODE_D88E6A
	lea	(SRAM7F+$C200).l, a0
	STWB	d0, (a0,d1.w), 1(a0,d1.w)	; STA $7FC200,x
	addq.w	#1, d1				; INX
	subq.w	#1, d2				; DEY : BNE
	bne.s	CODE_D88D2B
	LDW	(W+$001C).w, d2			; LDY $1C
CODE_D88D43:
	LDW	(W+$0010).w, d0			; LDA $10 : SEC : SBC $18 : STA $10
	LDW	(W+$0018).w, d3
	sub.w	d3, d0
	move	sr, d7
	STW	d0, (W+$0010).w
	move	d7, ccr				; BCS (no borrow -> bhs)
	bhs.s	CODE_D88D4E
	LDW	(W+$0012).w, d3			; DEC $12
	subq.w	#1, d3
	STW	d3, (W+$0012).w
CODE_D88D4E:
	bsr	CODE_D88E6A
	lea	(SRAM7F+$C200).l, a0
	STWB	d0, (a0,d1.w), 1(a0,d1.w)	; STA $7FC200,x
	addq.w	#1, d1				; INX
	subq.w	#1, d2				; DEY : BNE
	bne.s	CODE_D88D43
	moveq	#0, d0				; LDA #$0000 : STA $7FC200,x
	lea	(SRAM7F+$C200).l, a0
	STWB	d0, (a0,d1.w), 1(a0,d1.w)
CODE_D88D60:
	move.w	d1, d0				; TXA : SEC : SBC $08 : STA $00
	LDW	(W+$0008).w, d3
	sub.w	d3, d0
	STW	d0, (W+$0000).w
	clr.w	(W+$0002).w			; STZ $02
	moveq	#0, d1				; LDX #$0000
	move.w	#$C100, d2			; LDY #$C100
	LDW	(W+$0BF8).w, d0			; LDA $0BF8 : BNE
	tst.w	d0
	bne.s	CODE_D88D79
	moveq	#$40, d1			; LDX #$0040
	move.w	#$C300, d2			; LDY #$C300
CODE_D88D79:
	LDW	(W+$002A).w, d0			; LDA $2A : SEC : SBC $1DC8 : STA $06 : BPL
	LDW	(W+$1DC8).w, d3
	sub.w	d3, d0
	STW	d0, (W+$0006).w
	tst.w	d0
	bpl.s	CODE_D88DB3
	move.w	d0, -(sp)			; PHA
	LDW	(W+$0000).w, d3			; CLC : ADC $00
	add.w	d3, d0
	bmi.s	CODE_D88D8E
	cmpi.w	#$0002, d0			; CMP #$0002 : BCS
	bhs.s	CODE_D88DAA
CODE_D88D8E:
	addq.l	#2, sp				; PLA
	move.w	d1, -(sp)			; PHX
	LDW	(W+$0BF8).w, d0			; LDA $0BF8 : EOR #$0200 : TAX
	eori.w	#$0200, d0
	move.w	d0, d1
	move.w	#$0101, d0			; LDA #$0101 : STA $7FC100,x
	lea	(SRAM7F+$C100).l, a0
	STWB	d0, (a0,d1.w), 1(a0,d1.w)
	moveq	#0, d0				; LDA #$0000 : STA $7FC200,x
	lea	(SRAM7F+$C200).l, a0
	STWB	d0, (a0,d1.w), 1(a0,d1.w)
	move.w	(sp)+, d1			; PLX
	move.w	d0, -(sp)			; PHA (pushes $0000)
	move.w	#$0002, d0			; LDA #$0002
CODE_D88DAA:
	STW	d0, (W+$0000).w			; STA $00
	move.w	(sp)+, d0			; PLA
	neg.w	d0				; EOR #$FFFF : INC
	STW	d0, (W+$0002).w			; STA $02
CODE_D88DB3:
	LDW	(W+$0000).w, d0			; LDA $00 : LSR : STA $04
	lsr.w	#1, d0
	STW	d0, (W+$0004).w
	move.w	d2, d0				; TYA : CLC : ADC $02 : STA $7FC007,x
	LDW	(W+$0002).w, d3
	add.w	d3, d0
	lea	(SRAM7F+$C000).l, a0
	STWB	d0, $07(a0,d1.w), $08(a0,d1.w)
	move.w	d0, d2				; TAY
	LDW	(W+$0004).w, d3			; CLC : ADC $04 : STA $7FC00A,x
	add.w	d3, d0
	STWB	d0, $0A(a0,d1.w), $0B(a0,d1.w)
	addi.w	#$0100, d0			; CLC : ADC #$0100 : STA $7FC02A,x
	STWB	d0, $2A(a0,d1.w), $2B(a0,d1.w)
	move.w	d2, d0				; TYA : CLC : ADC #$0100 : STA $7FC027,x
	addi.w	#$0100, d0
	STWB	d0, $27(a0,d1.w), $28(a0,d1.w)
	LDW	(W+$0006).w, d0			; LDA $06 : BMI
	tst.w	d0
	bmi.s	CODE_D88DEA
	cmpi.w	#$00E0, d0			; CMP #$00E0 : BCC
	blo.s	CODE_D88DE5
	move.w	#$00E0, d0			; LDA #$00E0
CODE_D88DE5:
	cmpi.w	#$0002, d0			; CMP #$0002 : BCS
	bhs.s	CODE_D88DED
CODE_D88DEA:
	move.w	#$0002, d0			; LDA #$0002
CODE_D88DED:
	; SEP #$20 (A8, X16)
	moveq	#0, d3
	lsr.b	#1, d0				; LSR (X = bit 0)
	move.b	d0, (a0,d1.w)			; STA $7FC000,x (keeps X)
	move.b	d0, $20(a0,d1.w)		; STA $7FC020,x (keeps X)
	addx.b	d3, d0				; ADC #$00
	move.b	d0, $03(a0,d1.w)		; STA $7FC003,x
	move.b	d0, $23(a0,d1.w)		; STA $7FC023,x
	move.b	(W+$0000).w, d0			; LDA $00
	lsr.b	#1, d0				; LSR (X = bit 0)
	ori.b	#$80, d0			; ORA #$80 (keeps X)
	move.b	d0, $06(a0,d1.w)		; STA $7FC006,x (keeps X)
	move.b	d0, $26(a0,d1.w)		; STA $7FC026,x (keeps X)
	addx.b	d3, d0				; ADC #$00
	move.b	d0, $09(a0,d1.w)		; STA $7FC009,x
	move.b	d0, $29(a0,d1.w)		; STA $7FC029,x
	move.b	(W+$0923).w, d0			; LDA $0923 : EOR #$40 : STA $0923
	eori.b	#$40, d0
	move.b	d0, (W+$0923).w
	move.b	(W+$092A).w, d0			; LDA $092A : EOR #$40 : STA $092A
	eori.b	#$40, d0
	move.b	d0, (W+$092A).w
	move.b	#$01, d0			; LDA #$01 : STA $0920 : STA $0927
	move.b	d0, (W+$0920).w
	move.b	d0, (W+$0927).w
	movea.l	(sp)+, a5			; PLD
	rts

CODE_D88E33:
	bmi.s	CODE_D88E3E			; BMI (N from caller's SBC)
	cmpi.w	#$0100, d0			; CMP #$0100 : BCC
	blo.s	CODE_D88E41
	move.w	#$00FF, d0			; LDA #$00FF
	rts

CODE_D88E3E:
	moveq	#0, d0				; LDA #$0000
CODE_D88E41:
	rts

CODE_D88E42:
	LDW	(W+$0010).w, d0			; LDA $10 : CMP $12 : BNE
	LDW	(W+$0012).w, d3
	cmp.w	d3, d0
	bne.s	CODE_D88E52
	move.w	#$0002, d0			; LDA #$0002 : STA $10
	STW	d0, (W+$0010).w
	move.w	#$0001, d0			; LDA #$0001 : STA $12
	STW	d0, (W+$0012).w
CODE_D88E52:
	rts

CODE_D88E53:
	LDW	(W+$0012).w, d0			; LDA $12 : BEQ / BMI
	tst.w	d0
	beq.s	CODE_D88E65
	bmi.s	CODE_D88E5D
	move.w	#$00FF, d0			; LDA #$00FF
	rts

CODE_D88E5D:
	move.w	#$0001, d0			; LDA #$0001
	rts

CODE_D88E61:
	moveq	#0, d0				; LDA #$0000
	rts

CODE_D88E65:
	LDWB	(W+$0011).w, (W+$0012).w, d0	; LDA $11 (odd) : BEQ
	tst.w	d0
	beq.s	CODE_D88E5D
	rts

CODE_D88E6A:
	LDW	(W+$0012).w, d0			; LDA $12 : BEQ / BMI
	tst.w	d0
	beq.s	CODE_D88E65
	bmi.s	CODE_D88E61
	move.w	#$00FE, d0			; LDA #$00FE
	rts

; ---------------------------------------------------------------------------
; CODE_D88F1D: JSL wrapper around CODE_D88EFB (already ported in unit223.asm)
; ---------------------------------------------------------------------------
CODE_D88F1D:
	move.w	sr, -(sp)			; PHP
	move.l	a5, -(sp)			; PHD
	lea	(W).w, a5			; PEA $0000 : PLD
	jsr	CODE_D88EFB			; JSR CODE_D88EFB
	movea.l	(sp)+, a5			; PLD
	move.w	(sp)+, ccr			; PLP
	rts
