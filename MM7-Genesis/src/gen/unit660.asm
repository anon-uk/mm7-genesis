; ---------------------------------------------------------------------------
; unit660: Bank $C3 lower utility routines (CODE_C30086..CODE_C3091F).
; DB = $80, D = object slot (a5) unless noted, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; Euclidean distance: sqrt((W[$00]-W[$04])^2 + (W[$02]-W[$06])^2) -> W[$00]
CODE_C30086:
	move.l	a5, -(sp)			; PHP : PHD
	lea	(W).w, a5			; REP #$30 : LDA #$0000 : TCD
	LDW	(W+$0000).w, d0			; LDA $00
	LDW	(W+$0004).w, d3
	sub.w	d3, d0				; SEC : SBC $04
	bhs.s	CODE_C3009A			; BCS CODE_C3009A
	neg.w	d0				; EOR #$FFFF : INC
CODE_C3009A:
	STW	d0, (W+$0000).w			; STA $00
	LDW	(W+$0002).w, d0			; LDA $02
	LDW	(W+$0006).w, d3
	sub.w	d3, d0				; (C=1) SBC $06
	bhs.s	CODE_C300A6			; BCS CODE_C300A6
	neg.w	d0				; EOR #$FFFF : INC
CODE_C300A6:
	STW	d0, (W+$0002).w			; STA $02
	LDW	(W+$0000).w, d3
	cmp.w	d3, d0				; CMP $00
	blo.s	CODE_C300B3			; BCC CODE_C300B3
	move.w	d0, d1				; TAX
	move.w	d3, d0				; LDA $00
	STW	d0, (W+$0002).w			; STA $02
	STW	d1, (W+$0000).w			; STX $00
CODE_C300B3:
	moveq	#0, d1				; LDX #$0000
	LDW	(W+$0000).w, d0			; LDA $00
CODE_C300B8:
	move.w	d0, d3
	andi.w	#$FF00, d3			; BIT #$FF00
	beq.s	CODE_C300C3
	LDW	(W+$0002).w, d3			; LSR $02 (16-bit)
	lsr.w	#1, d3
	STW	d3, (W+$0002).w
	lsr.w	#1, d0				; LSR
	addq.w	#1, d1				; INX
	bra.s	CODE_C300B8

CODE_C300C3:
	STW	d0, (W+$0000).w			; STA $00
	STW	d1, (W+$0008).w			; STX $08
	move.b	(W+$0000).w, d0			; SEP #$20 : LDA $00
	move.b	d0, (HW_4202).l			; STA $4202
	jsr	HwMul				; STA $4203
	move.b	(W+$0002).w, d0			; LDA $02
	move.w	(HW_4216).l, d1			; LDX $4216 (16-bit)
	STW	d1, (W+$0004).w			; STX $04
	move.b	d0, (HW_4202).l			; STA $4202
	jsr	HwMul				; STA $4203
	move.w	(HW_4216).l, d0			; REP #$31 : LDA $4216
	LDW	(W+$0004).w, d3
	add.w	d3, d0				; ADC $04 (C=0)
	STW	d0, (W+$0006).w			; STA $06
	move.w	d3, d0				; LDA $04 : CLC
CODE_C300F0:
	LDW	(W+$0000).w, d3
	add.w	d3, d0				; ADC $00 (C=0 in)
	addx.w	d3, d0				; ADC $00 (with carry from above)
	addq.w	#1, d0				; INC
	addq.w	#1, d3				; INC $00
	STW	d3, (W+$0000).w
	LDW	(W+$0006).w, d4
	cmp.w	d4, d0				; CMP $06
	blo.s	CODE_C300F0			; BCC CODE_C300F0
	beq.s	CODE_C300FF
	subq.w	#1, d3				; DEC $00
	STW	d3, (W+$0000).w
CODE_C300FF:
	LDW	(W+$0000).w, d0			; LDA $00
	LDW	(W+$0008).w, d1			; LDX $08
	beq.s	CODE_C3010B
CODE_C30105:
	lsl.w	#1, d0				; ASL
	subq.w	#1, d1				; DEX
	bne.s	CODE_C30105
	STW	d0, (W+$0000).w			; STA $00
CODE_C3010B:
	movea.l	(sp)+, a5			; PLD : PLP : RTL (d1.w = 0 here)
	rts

CODE_C3010E:
	move.b	$17(a5), d0
	bmi.s	CODE_C30115
	ori	#$04, ccr			; SEP #$22 (set Z=1)
	rts

CODE_C30115:
	move.b	#$01, d0			; Z=0
	rts

CODE_C30118:
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	move.w	#$0140, d0			; BIT $14 : REP #$20 : LDA #$0140
	btst	#6, $14(a5)
	beq.s	CODE_C30128			; BVC CODE_C30128
	move.w	#$FEC0, d0
CODE_C30128:
	STW	d0, $18(a5)			; STA $18
	move.w	#$0500, d0
	STW	d0, $1A(a5)			; STA $1A
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_C30132:
	jsr	CODE_C102A9
	LDW	$1A(a5), d0			; REP #$20 : LDA $1A
	tst.w	d0
	bpl.s	CODE_C30146
	cmpi.w	#$FA00, d0			; CMP #$FA00 : BCS
	bhs.s	CODE_C30146
	move.w	#$FA00, d0
	STW	d0, $1A(a5)
CODE_C30146:
	jsr	CODE_C10301			; SEP #$20 : JSL CODE_C10301
	move.b	$25(a5), d0
	btst	#0, d0				; BIT #$01
	beq.s	CODE_C30156
	clr.b	$1A(a5)
	clr.b	$1B(a5)
CODE_C30156:
	move.b	d0, d3
	andi.b	#$0C, d3			; BIT #$0C
	beq.s	CODE_C3015E
	clr.b	$18(a5)
	clr.b	$19(a5)
CODE_C3015E:
	btst	#1, d0				; BIT #$02
	beq.w	CODE_C30162
CODE_C30162:
	rts

CODE_C30176:
	andi.w	#$00FF, d1			; SEP #$30 (pre-clear; CMP doesn't use X/Y)
	andi.w	#$00FF, d2
	LDWB	$05(a5), $06(a5), d0		; REP #$30 : LDA $05
	LDWB	(W+$0C05).w, (W+$0C06).w, d3	; CMP $0C05
	cmp.w	d3, d0
	bhs.s	CODE_C30186			; BCS CODE_C30186
	move.b	#$40, d0			; LDA #$40 : TRB $14
	andi.b	#$BF, $14(a5)
	rts

CODE_C30186:
	move.b	#$40, d0			; LDA #$40 : TSB $14
	ori.b	#$40, $14(a5)
	ori	#$01, ccr			; SNES carry still set from the CMP
	rts

CODE_C30189:
	LDWB	$05(a5), $06(a5), d0		; REP #$30 : LDA $05
	LDWB	(W+$0C05).w, (W+$0C06).w, d3
	sub.w	d3, d0				; SEC : SBC $0C05
	bhs.s	CODE_C30197			; BCS CODE_C30197
	neg.w	d0				; EOR #$FFFF : INC
CODE_C30197:
	STW	d0, (W+$0000).w			; STA $0000
	cmp.w	d0, d1				; CPX $0000
	blo.s	CODE_C301B1_cc			; BCC CODE_C301B1 (C=0)
	LDWB	$08(a5), $09(a5), d0		; LDA $08
	LDWB	(W+$0C08).w, (W+$0C09).w, d3
	sub.w	d3, d0				; SEC : SBC $0C08
	bhs.s	CODE_C301AB			; BCS CODE_C301AB
	neg.w	d0				; EOR #$FFFF : INC
CODE_C301AB:
	STW	d0, (W+$0002).w			; STA $0002
	cmp.w	d0, d2				; CPY $0002
	blo.s	CODE_C301B1_cc
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	ori	#$11, ccr			; return C=1
	rts
CODE_C301B1:
CODE_C301B1_cc:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	andi	#$EE, ccr			; return C=0
	rts

CODE_C30203:
	andi.w	#$00FF, d0			; REP #$20 : AND #$00FF
	STW	d0, (W+$0000).w			; STA $0000
	lsl.w	#1, d0				; ASL (C=0 since d0 <= $00FF)
	addi.w	#$0100, d0			; ADC #$0100
	STW	d0, (W+$0002).w			; STA $0002
	LDWB	$05(a5), $06(a5), d0		; LDA $05
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d3
	sub.w	d3, d0				; SEC : SBC $1DC5
	LDW	(W+$0000).w, d3
	add.w	d3, d0				; CLC : ADC $0000
	LDW	(W+$0002).w, d4
	cmp.w	d4, d0				; CMP $0002
	bhs.s	CODE_C3022E_cs			; BCS CODE_C3022E (C=1)
	LDWB	$08(a5), $09(a5), d0		; LDA $08
	LDW	(W+$1DC8).w, d3
	sub.w	d3, d0				; SEC : SBC $1DC8
	LDW	(W+$0000).w, d3
	add.w	d3, d0				; CLC : ADC $0000
	cmp.w	d4, d0				; CMP $0002
	bhs.s	CODE_C3022E_cs
	andi	#$EE, ccr			; SEP #$20 : return C=0
	rts
CODE_C3022E:
CODE_C3022E_cs:
	ori	#$11, ccr			; SEP #$20 : return C=1
	rts

CODE_C30231:
	move.b	#$15, (W+$00BA).w		; PHP : SEP #$30
	move.b	#$02, (W+$00BB).w
	move.b	#$02, (W+$00BC).w
	move.b	#$20, d0
	move.b	d0, (W+$00BD).w
	rts

CODE_C30312:
	clr.b	(W+$0BEF).w
	move.b	(W+$0C02).w, d0
	tst.b	d0				; CMP #$00
	bne.s	CODE_C30337
	move.b	(W+$0C03).w, d0
	beq.s	CODE_C30337
	move.b	(W+$0C67).w, d0
	btst	#1, d0				; BIT #$02
	bne.s	CODE_C3032F
	move.b	#$02, d0			; LDA #$02 : TSB $0C67
	ori.b	#$02, (W+$0C67).w
	bra.s	CODE_C30337

CODE_C3032F:
	move.b	#$24, d0
	jsr	CODE_C030B7
	andi	#$EE, ccr			; CLC : RTL
	rts

CODE_C30337:
	ori	#$11, ccr			; SEC : RTL
	rts

CODE_C30339:
	move.b	(W+$0C02).w, d0			; PHP : SEP #$30
	tst.b	d0				; CMP #$00
	bne.s	CODE_C30350
	move.b	(W+$0C03).w, d0
	beq.s	CODE_C30350
	move.b	d1, d0				; TXA
	jsr	CODE_C030B7
	ori	#$11, ccr			; PLP : SEC : RTL
	rts

CODE_C30350:
	andi	#$EE, ccr			; PLP : CLC : RTL
	rts

CODE_C30602:
	jmp	CODE_C30606			; JSR CODE_C30606 : RTL

CODE_C30718:
	jmp	CODE_D89ACE			; JSL CODE_D89ACE : RTS

CODE_C3071D:
	jmp	CODE_D89B71			; JSL CODE_D89B71 : RTS

CODE_C30722:
	jmp	CODE_D89BE7			; JSL CODE_D89BE7 : RTS

CODE_C30727:
	jmp	CODE_D89C8A			; JSL CODE_D89C8A : RTS

CODE_C3072C:
	jmp	CODE_D89CDE			; JSL CODE_D89CDE : RTS

CODE_C30731:
	jmp	CODE_D89CEA			; JSL CODE_D89CEA : RTS

CODE_C30736:
	jmp	CODE_D89C8A			; JSL CODE_D89C8A : RTS

CODE_C3073B:
	jmp	CODE_D89C8A			; JSL CODE_D89C8A : RTS

CODE_C30877:
	jmp	CODE_C076BF			; JSL CODE_C076BF : RTS

CODE_C308DB:
	move.b	(W+$0C0A).w, d0			; PHP : SEP #$30
	beq.s	CODE_C308EE
	move.b	#$06, d0
	move.b	d0, (W+$0C01).w
	clr.b	(W+$0C02).w
	clr.b	(W+$0C03).w
CODE_C308EE:
	clr.b	(W+$0BC7).w
	jsr	CODE_C12C9B
	jmp	CODE_C12D08			; JSL CODE_C12D08 : PLP : RTL

CODE_C308FB:
	move.b	#$46, d0			; PHP : SEP #$30
	move.b	d0, (W+$0C02).w
	clr.b	(W+$0C03).w
	move.b	d0, (W+$0C29).w
	rts

CODE_C3090B:
	jsr	CODE_C30A2F			; PHP : SEP #$30 : JSL CODE_C30A2F
	clr.b	(W+$0C74).w
	move.b	#$B4, d0
	moveq	#6, d1
	move.b	d1, (W+$0C60).w
	jmp	CODE_C30EB6			; tail jump (CODE_C30EB6 ends with PLP/RTL)

CODE_C3091F:
	move.b	#$0A, (W+$0C54).w		; PHP : SEP #$30
	clr.b	(W+$0C55).w
	move.b	#$10, d0
	move.b	d0, (W+$0C53).w
	rts
