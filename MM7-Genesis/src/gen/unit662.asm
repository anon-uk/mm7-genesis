; ---------------------------------------------------------------------------
; unit662: Bank $C3 Mega Man status/push helpers & window table init
; (CODE_C30C85..CODE_C31021). DB = $80, D = object slot (a5), A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C30C85:
	move.b	(W+$0C02).w, d0			; PHP : SEP #$30
	cmpi.b	#$28, d0
	beq.s	CODE_C30CAB
	move.b	#$05, d0
	jsr	CODE_C30FBA
	bcs.s	CODE_C30CAB
	move.b	#$28, (W+$0C02).w
	clr.b	(W+$0C03).w
	move.b	#$01, (W+$0C29).w
	move.b	#$FC, d0
	move.b	d0, (W+$0C2F).w
	clr.b	(W+$0C30).w
CODE_C30CAB:
	rts

CODE_C30CAD:
	move.b	(W+$0C02).w, d0			; PHP : SEP #$30
	cmpi.b	#$28, d0
	beq.s	CODE_C30CC7
	move.b	(W+$0C63).w, d0
	btst	#4, d0				; BIT #$10
	bne.s	CODE_C30CC7
	move.b	(W+$0C5E).w, d0
	moveq	#$10, d1
	jsr	CODE_C008F4
CODE_C30CC7:
	rts

CODE_C30CC9:
	move.b	(W+$0C02).w, d0			; PHP : SEP #$30
	cmpi.b	#$28, d0
	beq.s	CODE_C30CE7
	cmpi.b	#$38, d0
	beq.s	CODE_C30CE7
	move.b	(W+$0C63).w, d0
	btst	#4, d0				; BIT #$10
	bne.s	CODE_C30CE7
	move.b	(W+$0C5E).w, d0
	moveq	#$10, d1
	jsr	CODE_C008F4
CODE_C30CE7:
	rts

CODE_C30CE9:
	move.b	#$05, d0			; PHP : SEP #$30
	jsr	CODE_C30FBA
	bcs.s	CODE_C30D12
	move.b	d1, d0				; TXA
	andi.b	#$40, d0
	move.b	d0, (W+$0000).w
	clr.b	(W+$0C30).w
	move.b	(W+$0C14).w, d0
	andi.b	#$BF, d0
	or.b	(W+$0000).w, d0
	move.b	d0, (W+$0C14).w
	move.b	#$26, d0
	move.b	d0, (W+$0C02).w
	clr.b	(W+$0C03).w
	move.b	d0, (W+$0C29).w
CODE_C30D12:
	rts

CODE_C30DB0:
	move.b	#$0D, d0			; PHP : SEP #$20 : LDA #$0D
	jmp	CODE_C30DBC			; BRA CODE_C30DBC (already ported)

CODE_C30DE2:
	move.b	#$0D, d0			; PHP : SEP #$20
	bra.s	CODE_C30DEE

CODE_C30DE9:
	move.b	#$0F, d0			; PHP : SEP #$20
CODE_C30DEE:
	jsr	CODE_C30FBA
	bcs.s	CODE_C30E11
	LDW	(W+$0000).w, d0			; REP #$21 : LDA $0000
	LDWB	(W+$0C07).w, (W+$0C08).w, d3	; odd 16-bit $0C07
	add.w	d3, d0				; ADC $0C07 (sets X = C_out)
	STWB	d0, (W+$0C07).w, (W+$0C08).w	; STA $0C07 (preserves X)
	move.b	#$00, d0			; SEP #$20 : LDA #$00 (preserves X)
	tst.b	(W+$0001).w			; BIT $0001 (preserves X)
	bpl.s	CODE_C30E08
	move.b	#$FF, d0			; DEC (preserve live X!)
CODE_C30E08:
	move.b	(W+$0C09).w, d3
	addx.b	d3, d0				; ADC $0C09 (with X from 16-bit add)
	move.b	d0, (W+$0C09).w
	andi	#$EE, ccr			; PLP : CLC : RTL
	rts

CODE_C30E11:
	ori	#$11, ccr			; PLP : SEC : RTL
	rts

CODE_C30E14:
	move.b	#$0D, d0			; PHP : SEP #$30
	jsr	CODE_C30FBA
	bcs.s	CODE_C30E42
	move.b	(W+$0C02).w, d0
	cmpi.b	#$16, d0
	beq.s	CODE_C30E39
	moveq	#0, d1
	move.b	(W+$0C0A).w, d1			; LDX $0C0A
	beq.s	CODE_C30E2E
	cmpi.b	#$0C, d0
	beq.s	CODE_C30E42
CODE_C30E2E:
	move.b	#$20, d0
	move.b	d0, (W+$0C02).w
	clr.b	(W+$0C03).w
	move.b	d0, (W+$0C29).w
CODE_C30E39:
	clr.b	(W+$0C1C).w
	clr.b	(W+$0C1A).w
	clr.b	(W+$0C1B).w
CODE_C30E42:
	rts

CODE_C30E44:
	move.b	#$20, d0			; PHP : SEP #$30
	move.b	d0, (W+$0C1C).w
	rts

CODE_C30F35:
	move.b	#$0D, d0			; PHP : SEP #$30
	jsr	CODE_C30FBA
	bcs.w	CODE_C30FB5
	LDWB	$05(a5), $06(a5), d0		; REP #$31 : LDA $05
	addi.w	#$0015, d0			; ADC #$0015 (C=0)
	LDWB	(W+$0C05).w, (W+$0C06).w, d3
	sub.w	d3, d0				; SEC : SBC $0C05
	cmpi.w	#$002A, d0			; CMP #$002A : BCS
	bhs.w	CODE_C30FB5
	LDW	$08(a5), d0			; LDA $08
	addi.w	#$0028, d0			; CLC : ADC #$0028
	LDW	(W+$0C08).w, d3
	cmp.w	d3, d0				; CMP $0C08 : BCS
	bhs.w	CODE_C30FB5
	LDW	$08(a5), d0			; LDA $08 (C=0 from above)
	addi.w	#$0044, d0			; ADC #$0044
	cmp.w	d3, d0				; CMP $0C08 : BCC
	blo.w	CODE_C30FB1
	LDW	$08(a5), d0			; LDA $08 (C=1 from CMP above!)
	addi.w	#$0029, d0			; ADC #$0028 with C=1 -> +$0029
	cmp.w	d3, d0				; CMP $0C08 : BCS
	bhs.s	CODE_C30F78
	move.w	#$FF00, d0
	STW	d0, (W+$0000).w
	jsr	CODE_C30DE2
CODE_C30F78:
	jsr	CODE_C30E14
	LDWB	$05(a5), $06(a5), d0		; LDA $05
	LDWB	$1F(a5), $20(a5), d3
	sub.w	d3, d0				; SEC : SBC $1F
	andi.w	#$00FF, d0
	ror.w	#8, d0				; XBA
	STW	d0, (W+$0000).w
	jsr	CODE_C30DB0
	LDWB	$05(a5), $06(a5), d0		; LDA $05
	addq.w	#1, d0				; INC
	LDWB	(W+$0C05).w, (W+$0C06).w, d3
	sub.w	d3, d0				; SEC : SBC $0C05
	cmpi.w	#$0003, d0			; CMP #$0003 : BCC
	blo.s	CODE_C30FA5
	move.w	#$FF00, d1			; LDX #$FF00
	LDWB	$05(a5), $06(a5), d0		; LDA $05
	cmp.w	d3, d0				; CMP $0C05 : BCC
	blo.s	CODE_C30FA5
	move.w	#$0100, d1			; LDX #$0100
CODE_C30FA5:
	STW	d1, (W+$0000).w			; STX $0000
	jsr	CODE_C30DB0
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	andi	#$EE, ccr			; PLP : CLC : RTL
	rts

CODE_C30FB1:
	jsr	CODE_C30E44
CODE_C30FB5:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	ori	#$11, ccr			; PLP : SEC : RTL
	rts

CODE_C31016:
	moveq	#0, d1				; REP #$30 : LDX #$0000
	move.w	#$0280, d2			; LDY #$0280
	move.w	#$00FF, d0			; LDA #$00FF
	lea	(SRAM7F+$E000).l, a0
CODE_C31021:
	STW	d0, (a0,d1.w)			; STA $7FE000,x (even X)
	addq.w	#2, d1				; INX : INX
	subq.w	#1, d2				; DEY
	bne.s	CODE_C31021
	move.b	#$F8, d0			; SEP #$20 : LDA #$F8
	move.b	d0, (SRAM7F+$E0C0).l
	move.b	d0, (SRAM7F+$E0C3).l
	move.b	d0, (SRAM7F+$E0D0).l
	move.b	d0, (SRAM7F+$E0D3).l
	clr.b	(SRAM7F+$E0C6).l		; LDA #$00 : STA $7FE0C6 / $7FE0D6
	clr.b	(SRAM7F+$E0D6).l
	move.w	#$E100, d0			; REP #$21 : LDA #$E100 : STA $7FE0C1 (odd!)
	STWB	d0, (SRAM7F+$E0C1).l, (SRAM7F+$E0C2).l
	move.w	#$E1F0, d0			; LDA #$E1F0 : STA $7FE0C4 (even)
	STW	d0, (SRAM7F+$E0C4).l
	move.w	#$E2C0, d0			; LDA #$E2C0 : STA $7FE0D1 (odd!)
	STWB	d0, (SRAM7F+$E0D1).l, (SRAM7F+$E0D2).l
	move.w	#$E3B0, d0			; LDA #$E3B0 : STA $7FE0D4 (even)
	STW	d0, (SRAM7F+$E0D4).l
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts
