; ---------------------------------------------------------------------------
; unit773: Bank $C3 callees (shard c3b): CODE_C3E25E, CODE_C3E292,
;   CODE_C3E565 (+C3E567), CODE_C3E598 (+C3E5A2), CODE_C3E5B7, CODE_C3E5DE.
; D = current object (a5), DB = $80, A8 X8 at entry.
; ---------------------------------------------------------------------------

; Two CODE_C02CB5 calls ($0000 = X, $0002 = Y, $0004 = 7), second at X+$10; then $08 -= $10.
CODE_C3E25E:
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA.b $05
	STW	d0, (W+$0000).w
	LDW	$08(a5), d0
	STW	d0, (W+$0002).w
	move.w	#$0007, d0
	STW	d0, (W+$0004).w
	jsr	CODE_C02CB5
	LDWB	$05(a5), $06(a5), d0
	addi.w	#$0010, d0			; CLC : ADC #$0010
	STW	d0, (W+$0000).w
	move.w	#$0007, d0
	STW	d0, (W+$0004).w
	jsr	CODE_C02CB5
	LDW	$08(a5), d0
	subi.w	#$0010, d0			; SEC : SBC #$0010
	STW	d0, $08(a5)
	rts					; SEP #$20

CODE_C3E292:
	LDWB	$05(a5), $06(a5), d0
	STW	d0, (W+$0000).w
	LDW	$08(a5), d0
	STW	d0, (W+$0002).w
	move.w	#$0003, d0
	STW	d0, (W+$0004).w
	jsr	CODE_C02CB5
	LDWB	$05(a5), $06(a5), d0
	addi.w	#$0010, d0
	STW	d0, (W+$0000).w
	move.w	#$0003, d0
	STW	d0, (W+$0004).w
	jsr	CODE_C02CB5
	LDW	$08(a5), d0
	addi.w	#$0010, d0			; CLC : ADC #$0010
	STW	d0, $08(a5)
	rts

; $0B = 0, 8: queue two items, table DATA_80DC69 indexed by (($0B>>3)|($0F<<1))&7.
CODE_C3E565:
	clr.b	$0B(a5)
CODE_C3E567:
	move.b	$0B(a5), d0
	lsr.b	#3, d0				; LSR x3
	move.b	d0, (W+$0000).w
	move.b	$0F(a5), d3
	add.b	d3, d3				; LDA $0F : ASL
	or.b	(W+$0000).w, d3			; ORA.w $0000
	andi.b	#$07, d3
	add.b	d3, d3				; ASL
	moveq	#0, d1
	move.b	d3, d1				; TAX
	lea	(SNESROM+$00DC69), a1		; DATA_80DC69
	move.b	(a1,d1.w), d0
	move.b	d0, $04(a5)
	move.b	1(a1,d1.w), d0
	move.b	d0, $05(a5)
	clr.b	(W+$0001).w
	move.b	$0B(a5), d0
	move.b	d0, (W+$0000).w
	jsr	CODE_C3E5B7
	move.b	#$08, d0			; CLC : LDA #$08
	move.b	$0B(a5), d3
	eor.b	d3, d0				; EOR.b $0B
	move.b	d0, $0B(a5)
	bne	CODE_C3E567
	andi	#$EE, ccr			; carry clear (CLC)
	rts

CODE_C3E598:
	clr.b	$0B(a5)
	move.b	#$26, d0
	move.b	d0, $04(a5)
	move.b	#$01, d0
	move.b	d0, $05(a5)
CODE_C3E5A2:
	clr.b	(W+$0001).w
	move.b	$0B(a5), d0
	move.b	d0, (W+$0000).w
	jsr	CODE_C3E5B7
	move.b	#$08, d0			; CLC : LDA #$08
	move.b	$0B(a5), d3
	eor.b	d3, d0
	move.b	d0, $0B(a5)
	bne	CODE_C3E5A2
	andi	#$EE, ccr
	rts

; $0002 = $0F*16 + $0888 ; $0000 += $0DF8 ; $0004 = word at $04 ; CODE_C02CB5.
CODE_C3E5B7:
	moveq	#0, d0
	move.b	$0F(a5), d0			; LDA.b $0F : AND #$00FF
	lsl.w	#4, d0				; ASL x4 (carry out is 0)
	addi.w	#$0888, d0			; ADC.w #$0888 (carry from the last ASL = 0)
	STW	d0, (W+$0002).w
	LDW	(W+$0000).w, d0
	addi.w	#$0DF8, d0			; CLC : ADC
	STW	d0, (W+$0000).w
	LDW	$04(a5), d0
	STW	d0, (W+$0004).w
	jsr	CODE_C02CB5
	rts

; Spawn object $04 at ($0E80,$08CF). Z set = spawned (LDA #$00), clear = no slot.
CODE_C3E5DE:
	jsr	CODE_C10818			; X16, Z = found, d1 = slot
	bne	CODE_C3E603
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x
	move.b	#$04, d0
	move.b	d0, $0A(a0,d1.w)
	clr.b	$0B(a0,d1.w)
	move.w	#$0E80, d0
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)
	move.w	#$08CF, d0
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)
	move.b	#$00, d0			; SEP #$30 : LDA #$00 (Z = 1)
CODE_C3E603:
	move	sr, d4				; SEP #$10 must not change Z
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move.w	d4, ccr
	rts
