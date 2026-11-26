; ---------------------------------------------------------------------------
; unit175: Multi-segment projectile/enemy init tail, movement, collision,
; and segment spawner (CODE_C16A86..CODE_C16D2F). DB = $80 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C16A86: Multi-segment object velocity init ------------------------
; D = $1A00 (a5), DB = $80, A8 X8.
CODE_C16A86:
	move.b	$03(a5), d0
	lsl.b	#2, d0				; ASL : ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX
	; REP #$21 (A16 X8)
	lea	(DATA_80E913).l, a0
	LDWB	(a0,d1.w), 1(a0,d1.w), d0	; LDA DATA_80E913,x
	add.w	d0, d0				; ASL
	STWB	d0, $18(a5), $19(a5)
	tst.w	d0
	bpl	CODE_C16A99
	neg.w	d0				; EOR #$FFFF : INC
CODE_C16A99:
	lsr.w	#6, d0				; LSR x6
	STWB	d0, $1D(a5), $1E(a5)		; odd
	moveq	#0, d2
	move.b	$19(a5), d2			; LDY $19 (X8, sets N from bit 7)
	bpl	CODE_C16AAB
	neg.w	d0				; EOR #$FFFF : INC
	STWB	d0, $1D(a5), $1E(a5)
CODE_C16AAB:
	LDWB	2(a0,d1.w), 3(a0,d1.w), d0	; LDA DATA_80E913+$02,x
	add.w	d0, d0				; ASL
	STWB	d0, $1A(a5), $1B(a5)
	neg.w	d0				; EOR #$FFFF : INC
	lsr.w	#6, d0				; LSR x6
	; SEP #$20
	move.b	d0, $1C(a5)
CODE_C16ABF:
	subq.b	#1, $0C(a5)
	bsr	CODE_C16CAB
	bne	CODE_C16ACB
	jsr	CODE_C108EF
	rts

CODE_C16ACB:
	move.b	$03(a5), d0
	cmpi.b	#$10, d0
	bne	CODE_C16AE8
	moveq	#0, d1
	move.b	$0B(a5), d1
	bne	CODE_C16ADF
	move.b	$0C(a5), d0
	bne	CODE_C16ADF
	moveq	#$01, d1
CODE_C16ADF:
	lea	(DATA_80BA98).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
	bra	CODE_C16B03

CODE_C16AE8:
	move.b	$03(a5), d0
	lsr.b	#1, d0
	moveq	#0, d1
	move.b	d0, d1
	lea	(DATA_80BA9B).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, (W+$0000).w
	andi.b	#$40, d0
	beq	CODE_C16AFA
	ori.b	#$40, $14(a5)			; TSB $14
CODE_C16AFA:
	move.b	(W+$0000).w, d0
	andi.b	#$0F, d0
	jsr	CODE_C03C3C
CODE_C16B03:
	; REP #$20
	move.w	#$BA8F, d0			; LDA #DATA_80BA8F
	STWB	d0, $23(a5), $24(a5)
	; SEP #$20
	move.b	#$0B, d0
	moveq	#0, d1
	move.b	$0C(a5), d1
	cmpi.b	#$01, d1
	beq	CODE_C16B16
	move.b	#$11, d0
CODE_C16B16:
	move.b	d0, $2C(a5)
	rts

; -- CODE_C16B19: Multi-segment object state 2 (active) ---------------------
CODE_C16B19:
	move.b	$0B(a5), d0
	bne	CODE_C16B24
	jsr	CODE_C1028F
	jsr	CODE_C16D30
CODE_C16B24:
	move.b	$0D(a5), d0
	bne	CODE_C16B2B
	bra	CODE_C16C01

CODE_C16B2B:
	move.b	$29(a5), d0
	cmpi.b	#$02, d0
	beq	CODE_C16B3C
	move.b	$0B(a5), d0
	beq	CODE_C16B5B
	move.b	$29(a5), d0
	bne	CODE_C16B3C
	bra	CODE_C16C43

CODE_C16B3C:
	move.b	$25(a5), d0			; LDA $25 (8-bit, sets Z)
	; REP #$20 (preserves Z)
	beq	CODE_C16B4D
	LDWB	$05(a5), $06(a5), d0
	LDWB	$3E(a5), $3F(a5), d3
	cmp.w	d3, d0				; CMP $3E : SEP #$20 : BCC
	blo	CODE_C16B58
	bra	CODE_C16C43

CODE_C16B4D:
	LDWB	$08(a5), $09(a5), d0
	LDWB	$3E(a5), $3F(a5), d3
	cmp.w	d3, d0				; CMP $3E : SEP #$20 : BCS
	bhs	CODE_C16B58
	bra	CODE_C16C43

CODE_C16B58:
	bra	CODE_C16C39

CODE_C16B5B:
	move.b	$29(a5), d0
	beq	CODE_C16B71
	; REP #$20
	LDWB	$3E(a5), $3F(a5), d0
	STW	d0, (W+$0004).w
	; SEP #$20
	move.b	$25(a5), d0
	move.b	d0, (W+$0006).w
	addq.b	#1, $29(a5)
	bra	CODE_C16BD6

CODE_C16B71:
	move.b	$0C(a5), d0
	bne	CODE_C16B78
	bra	CODE_C16C43

CODE_C16B78:
	clr.b	$28(a5)
	move.b	#$00, d0
	jsr	CODE_C106AD
	tst.b	d0
	bne	CODE_C16B89
	bra	CODE_C16C43

CODE_C16B89:
	move.b	#$18, d0
	moveq	#$04, d1
	jsr	CODE_C0265B
	; REP #$21
	LDW	(W+$1DFC).w, d0
	addi.w	#$0020, d0			; ADC #$0020 (C=0 from REP #$21)
	LDWB	$05(a5), $06(a5), d3
	cmp.w	d3, d0				; CMP $05 : BCC
	blo	CODE_C16BAF
	LDWB	$05(a5), $06(a5), d0
	STW	d0, (W+$0004).w
	LDWB	$08(a5), $09(a5), d0
	STW	d0, (W+$0002).w
	move.w	#$0001, d0
	STW	d0, (W+$0006).w
	bra	CODE_C16BC1

CODE_C16BAF:
	LDWB	$08(a5), $09(a5), d0
	andi.w	#$FFF0, d0
	addi.w	#$FFF8, d0			; CLC : ADC #$FFF8
	STW	d0, (W+$0002).w
	STW	d0, (W+$0004).w
	clr.w	(W+$0006).w
CODE_C16BC1:
	moveq	#0, d1
	move.b	$03(a5), d1
	lea	(DATA_80BAFB).l, a0
	LDWB	(a0,d1.w), 1(a0,d1.w), d0	; LDA DATA_80BAFB,x
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; CLC : ADC $05
	STW	d0, (W+$0000).w
	; SEP #$20
	move.b	(W+$0006).w, d0
	bne	CODE_C16BD6
	jsr	CODE_C16EA7
CODE_C16BD6:
	; REP #$30
	moveq	#8, d1				; LDX #$0008
	lea	(W).w, a0
CODE_C16BDB:
	; REP #$20
	LDWB	$34(a5,d1.w), $35(a5,d1.w), d2	; LDA $34,x : TAY
	LDW	(W+$0004).w, d0
	STWB	d0, $3E(a0,d2.w), $3F(a0,d2.w)	; STA $003E,y
	LDW	(W+$0006).w, d0
	STWB	d0, $25(a0,d2.w), $26(a0,d2.w)	; STA $0025,y (odd)
	; SEP #$20
	move.b	#$01, d0
	move.b	d0, $29(a0,d2.w)		; STA $0029,y
	subq.w	#2, d1				; DEX : DEX : BPL
	bpl	CODE_C16BDB
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	$0C(a5), d0
	cmpi.b	#$01, d0
	bne	CODE_C16C43
	bra	CODE_C16C23

CODE_C16C01:
	LDWB	$32(a5), $33(a5), d1		; REP #$10 : LDX $32
	jsr	CODE_C30371			; returns carry
	move	sr, d7				; preserve carry across SEP #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move	d7, ccr
	bcc	CODE_C16C43
	; REP #$30
	LDWB	$32(a5), $33(a5), d2		; LDY $32
	lea	(W).w, a0
	adda.w	d2, a0
	LDWB	5(a0), 6(a0), d0		; LDA $0005,y
	STW	d0, (W+$0000).w
	LDWB	8(a0), 9(a0), d0		; LDA $0008,y
	addi.w	#$FFE6, d0			; CLC : ADC #$FFE6
	STW	d0, (W+$0002).w
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
CODE_C16C23:
	move.b	$0B(a5), d0
	bne	CODE_C16C39
	move.b	$0C(a5), d0
	cmpi.b	#$01, d0
	bne	CODE_C16C39
	bsr	CODE_C16C80
	LDWB	$32(a5), $33(a5), d1		; REP #$10 : LDX $32
	lea	(W).w, a0
	addq.b	#1, $35(a0,d1.w)		; INC $0035,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
CODE_C16C39:
	move.b	#$20, $2D(a5)
	move.b	#$04, $01(a5)
	bra	CODE_C16C6C

CODE_C16C43:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	; REP #$21
	LDW	(W+$1DFC).w, d0
	LDWB	$05(a5), $06(a5), d3
	cmp.w	d3, d0				; CMP $05 : BCS
	bhs	CODE_C16C61
	LDW	(W+$1DFA).w, d0
	addi.w	#$0100, d0			; CLC : ADC #$0100
	LDWB	$05(a5), $06(a5), d3
	cmp.w	d3, d0				; CMP $05 : SEP #$20 : BCS
	bhs	CODE_C16C67
CODE_C16C61:
	; SEP #$20
	move.b	$0D(a5), d0
	bne	CODE_C16C39
CODE_C16C67:
	jsr	CODE_C3054F
	rts

; -- CODE_C16C6C: Multi-segment object state 4 (dying timer) ----------------
CODE_C16C6C:
	move.b	$0B(a5), d0
	bne	CODE_C16C77
	jsr	CODE_C1028F
	jsr	CODE_C16D30
CODE_C16C77:
	subq.b	#1, $2D(a5)
	bne	CODE_C16C7F
	jsr	CODE_C108EF
CODE_C16C7F:
	rts

; -- CODE_C16C80: Spawn impact effect ($22/$04) at ($0000,$0002) ------------
CODE_C16C80:
	jsr	CODE_C1083B
	bne	CODE_C16CA8
	lea	(W).w, a0
	adda.w	d1, a0
	addq.b	#1, (a0)			; INC $0000,x
	move.b	#$22, $0A(a0)
	move.b	#$04, $0B(a0)
	move.b	$14(a5), d0
	andi.b	#$C0, d0
	move.b	d0, $14(a0)
	; REP #$20
	move.b	(W+$0000).w, 5(a0)		; LDA $0000 : STA $0005,x
	move.b	(W+$0001).w, 6(a0)
	move.b	(W+$0002).w, 8(a0)		; LDA $0002 : STA $0008,x
	move.b	(W+$0003).w, 9(a0)
CODE_C16CA8:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C16CAB: Spawn 5 trailing segments ($43) stored at $34..$3D --------
; Returns A=$01 (Z=0) in A8 X8.
CODE_C16CAB:
	; REP #$10
	moveq	#8, d2				; LDY #$0008
CODE_C16CB0:
	jsr	CODE_C10889
	lea	(W).w, a0
	adda.w	d1, a0
	addq.b	#1, (a0)			; INC $0000,x
	move.b	#$43, $0A(a0)
	move.b	$0C(a5), $0C(a0)
	move.b	$0D(a5), $0D(a0)
	move.b	$03(a5), $03(a0)
	clr.b	$29(a0)
	clr.b	$25(a0)
	move.w	d1, -(sp)			; PHX
	move.w	d2, -(sp)			; PHY
	move.b	$03(a5), d0
	lsr.b	#1, d0
	moveq	#0, d1
	move.b	d0, d1				; TAX (B=0)
	lea	(DATA_80BAEB).l, a1
	move.b	(a1,d1.w), (W+$0000).w
	move.w	(sp)+, d2			; PLY
	move.w	(sp)+, d1			; PLX
	clr.b	$0B(a0)
	move.b	d2, d0				; TYA (A8)
	cmp.b	(W+$0000).w, d0
	beq	CODE_C16CED
	move.b	#$01, $0B(a0)
CODE_C16CED:
	move.b	$15(a5), $15(a0)
	move.b	$14(a5), $14(a0)
	move.b	#$03, $31(a0)
	move.b	#$01, $2E(a0)
	move.b	#$06, $0F(a0)
	; REP #$20
	move.b	$05(a5), 5(a0)			; LDA $05 : STA $0005,x
	move.b	$06(a5), 6(a0)
	move.b	$08(a5), 8(a0)			; LDA $08 : STA $0008,x
	move.b	$09(a5), 9(a0)
	move.b	$32(a5), $32(a0)		; LDA $32 : STA $0032,x
	move.b	$33(a5), $33(a0)
	clr.b	$18(a0)				; STZ $0018,x (16-bit)
	clr.b	$19(a0)
	clr.b	$1A(a0)				; STZ $001A,x (16-bit)
	clr.b	$1B(a0)
	clr.b	$1D(a0)				; STZ $001D,x (16-bit, odd)
	clr.b	$1E(a0)
	; SEP #$20
	clr.b	$1C(a0)				; STZ $001C,x (8-bit)
	STWB	d1, $34(a5,d2.w), $35(a5,d2.w)	; STX $34,y (16-bit LE)
	subq.w	#2, d2				; DEY : DEY : BPL
	bpl	CODE_C16CB0
	andi.w	#$00FF, d1			; SEP #$10 (before LDA #$01 so Z=0)
	andi.w	#$00FF, d2
	move.b	#$01, d0			; LDA #$01 (Z=0)
	rts
