; ---------------------------------------------------------------------------
; unit126: bank C1 (CODE_C12C77 .. CODE_C1307B). Translated from
; build/work/unit126.txt. All code runs with D = $0C00 (player object):
; direct-page operands use a5 (= W+D). DB = $80. A8 X8 unless noted.
; Also translates the jump-table targets CODE_C12D50 / C12D76 / C12DF7
; (never run, not in any unit) so the DATA_C12D46 dispatch is complete.
; ---------------------------------------------------------------------------

; -- CODE_C12C77: advance $0BC7 to the next owned weapon -----------------------
CODE_C12C77:
	move.b	(W+$0BC7).w, d2			; LDY $0BC7
CODE_C12C7A:
	move.b	(W+$0BC7).w, d0
	addq.b	#1, d0				; INC
	cmpi.b	#$09, d0
	blo.s	CODE_C12C84
	move.b	#$00, d0
CODE_C12C84:
	move.b	d0, (W+$0BC7).w
	add.b	d0, d0				; ASL
	move.b	d0, d1				; TAX (X8)
	lea	(W+$0B83).w, a0
	move.b	(a0,d1.w), d0			; LDA $0B83,x
	bpl.s	CODE_C12C7A
	cmp.b	(W+$0BC7).w, d2			; CPY $0BC7
	beq.s	CODE_C12C9A
	jsr	CODE_C12C9B
	bra	CODE_C12D16

CODE_C12C9A:
	rts

; -- CODE_C12D16 ----------------------------------------------------------------
CODE_C12D16:
	move.b	#$03, d0
	jsr	CODE_C03205
	clr.b	$5F(a5)
	clr.b	$77(a5)
	clr.b	$76(a5)
	addq.b	#1, $74(a5)			; INC $74
	clr.b	$79(a5)
	move.b	$02(a5), d0
	cmpi.b	#$10, d0
	bne.s	CODE_C12D36
	move.b	$75(a5), d0
	beq.s	CODE_C12D36
	move.b	#$17, d0
	jsr	CODE_C03C3C
CODE_C12D36:
	clr.b	$75(a5)
	rts

; -- CODE_C12D39: dispatch on DATA_809FB0[$0BC7] ------------------------------
CODE_C12D39:
	clr.b	$76(a5)
	clr.b	$77(a5)
	move.b	(W+$0BC7).w, d2			; LDY $0BC7
	lea	DATA_809FB0, a0
	move.b	(a0,d2.w), d1			; LDX DATA_809FB0,y
	move.w	d1, d3				; JMP (DATA_C12D46,x)
	add.w	d3, d3
	lea	DATA_C12D46_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C12D46_68k:
	dc.l	CODE_C12ED7
	dc.l	CODE_C12E41
	dc.l	CODE_C12DF7
	dc.l	CODE_C12D76
	dc.l	CODE_C12D50

; -- CODE_C12D50 (table entry 4; not run) ---------------------------------------
CODE_C12D50:
	move.b	$45(a5), d0
	btst	#6, d0				; BIT #$40
	beq.s	CODE_C12D75
	move.b	$41(a5), d0
	btst	#2, d0				; BIT #$04
	beq.s	CODE_C12D63
	move.b	$5A(a5), d0
	btst	#1, d0				; BIT #$02
	beq.s	CODE_C12D63
	rts

CODE_C12D63:
	move.b	#$40, d0
	bclr	#6, $45(a5)			; TRB $45
	move.b	(W+$0BC9).w, d0
	bne.s	CODE_C12D75
	bsr	CODE_C12EF7
	bmi.s	CODE_C12D75
	move.b	#$01, d0
	move.b	d0, $76(a5)
CODE_C12D75:
	rts

; -- CODE_C12D76 (table entry 3; not run) ---------------------------------------
CODE_C12D76:
	move.b	$79(a5), d0
	beq.s	CODE_C12D7D
	subq.b	#1, $79(a5)			; DEC $79
	rts

CODE_C12D7D:
	addq.b	#1, $76(a5)			; INC $76
	bsr	CODE_C12EF7
	move	sr, d7				; STZ $76 keeps N
	clr.b	$76(a5)
	move	d7, ccr
	bmi	CODE_C12DDD
	move.b	(W+$0BC9).w, d0
	bne	CODE_C12DDD
	move.b	$5F(a5), d0
	bmi.s	CODE_C12D9B
	move.b	$41(a5), d0
	btst	#6, d0				; BIT #$40
	beq	CODE_C12DDD
	clr.b	$79(a5)
	move.b	#$80, d0
	move.b	d0, $5F(a5)
CODE_C12D9B:
	move.b	$02(a5), d0
	cmpi.b	#$1A, d0
	beq.s	CODE_C12DB7
	cmpi.b	#$1E, d0
	beq.s	CODE_C12DB7
	move.b	$53(a5), d0
	bmi.s	CODE_C12DB7
	move.b	$41(a5), d0
	btst	#6, d0				; BIT #$40
	beq	CODE_C12DDE
	move.b	$5F(a5), d0
	cmpi.b	#$BD, d0
	bhs.s	CODE_C12DB7			; BCS
	addq.b	#1, $5F(a5)
CODE_C12DB7:
	move.b	$5F(a5), d0
	cmpi.b	#$BC, d0
	blo.s	CODE_C12DDD			; BCC
	bne.s	CODE_C12DC5
	move.b	#$02, d0
	jsr	CODE_C03205
CODE_C12DC5:
	move.b	#$01, d0
	jsr	CODE_C1277B
	move.b	#$10, d0
	or.b	d0, $63(a5)			; TSB $63
	move.b	#$7A, d0			; LDA $46 : LSR : LDA #$7A : BCS
	btst	#0, $46(a5)
	bne.s	CODE_C12DD7
	move.b	$5E(a5), d0
CODE_C12DD7:
	moveq	#$10, d1			; LDX #$10
	jsr	CODE_C008F4
CODE_C12DDD:
	rts

CODE_C12DDE:
	move.b	$5F(a5), d0
	cmpi.b	#$BC, d0
	move	sr, d7				; STZ $5F keeps C
	clr.b	$5F(a5)
	move	d7, ccr
	blo.s	CODE_C12DDD			; BCC
	move.b	#$08, d0
	move.b	d0, $79(a5)
	move.b	#$40, d0
	or.b	d0, $45(a5)			; TSB $45
	move.b	#$03, d0
	jsr	CODE_C03205
	jmp	CODE_C12166

; -- CODE_C12DF7 (table entry 2; not run) ---------------------------------------
CODE_C12DF7:
	move.b	$5F(a5), d0
	beq	CODE_C12E3D
	cmpi.b	#$01, d0
	bne.s	CODE_C12E10
	addq.b	#1, $76(a5)			; INC $76
	bsr	CODE_C12EF7
	move	sr, d7				; STZ $76 keeps N
	clr.b	$76(a5)
	move	d7, ccr
	bmi	CODE_C12E3E
	addq.b	#1, $5F(a5)
	move.b	#$02, d0
	jsr	CODE_C03205
CODE_C12E10:
	move.b	#$01, d0
	jsr	CODE_C1277B
	move.b	#$10, d0
	or.b	d0, $63(a5)			; TSB $63
	move.b	#$7A, d0			; LDA $46 : LSR : LDA #$7A : BCC
	btst	#0, $46(a5)
	beq.s	CODE_C12E22
	move.b	$5E(a5), d0
CODE_C12E22:
	moveq	#$10, d1			; LDX #$10
	jsr	CODE_C008F4
	move.b	$45(a5), d0
	btst	#6, d0				; BIT #$40
	beq.s	CODE_C12E3D
	move.b	#$01, d0
	move.b	d0, $76(a5)
	move.b	#$03, d0
	jsr	CODE_C03205
	clr.b	$5F(a5)
	jmp	CODE_C12166

CODE_C12E3D:
	rts

CODE_C12E3E:
	clr.b	$5F(a5)
CODE_C12E40:
	rts

; -- CODE_C12E41 (table entry 1): charge-up handling ---------------------------
CODE_C12E41:
	move.b	(W+$0BC9).w, d0
	bne.s	CODE_C12E40
	move.b	$5F(a5), d1			; LDX $5F
	bmi.s	CODE_C12E54
	move.b	$41(a5), d0
	btst	#6, d0				; BIT #$40
	beq.s	CODE_C12E40
	move.b	#$80, d0
	move.b	d0, $5F(a5)
CODE_C12E54:
	move.b	$02(a5), d0
	cmpi.b	#$1A, d0
	beq.s	CODE_C12E70
	cmpi.b	#$1E, d0
	beq.s	CODE_C12E70
	move.b	$53(a5), d0
	bmi.s	CODE_C12E70
	move.b	$41(a5), d0
	btst	#6, d0				; BIT #$40
	beq	CODE_C12ED8
	move.b	$5F(a5), d0
	cmpi.b	#$EF, d0
	bhs.s	CODE_C12E70			; BCS
	addq.b	#1, $5F(a5)
CODE_C12E70:
	move.b	$5F(a5), d0
	cmpi.b	#$EF, d0
	bhs.s	CODE_C12EA7			; BCS
	cmpi.b	#$BC, d0
	beq.s	CODE_C12E7D
	bhs.s	CODE_C12E85			; BCS
	rts

CODE_C12E7D:
	move.b	#$02, d0
	jsr	CODE_C03205
	clr.b	$78(a5)
CODE_C12E85:
	move.b	(W+$0BC7).w, d0
	cmpi.b	#$09, d0
	beq.s	CODE_C12E8E
	addq.b	#1, $77(a5)
CODE_C12E8E:
	move.b	#$00, d0
	jsr	CODE_C1277B
	move.b	#$10, d0
	or.b	d0, $63(a5)			; TSB $63
	move.b	#$78, d0			; LDA $46 : LSR : LDA #$78 : BCS
	btst	#0, $46(a5)
	bne.s	CODE_C12EA0
	move.b	$5E(a5), d0
CODE_C12EA0:
	moveq	#$10, d1			; LDX #$10
	jsr	CODE_C008F4
	rts

CODE_C12EA7:
	move.b	(W+$0BC7).w, d0
	cmpi.b	#$09, d0
	beq.s	CODE_C12EB0
	addq.b	#1, $77(a5)
CODE_C12EB0:
	move.b	#$01, d0
	jsr	CODE_C1277B
	move.b	#$10, d0
	or.b	d0, $63(a5)			; TSB $63
	move.b	$78(a5), d0
	addq.b	#1, d0				; INC
	cmpi.b	#$03, d0
	blo.s	CODE_C12EC2			; BCC
	move.b	#$00, d0
CODE_C12EC2:
	move.b	d0, $78(a5)
	move.b	$5E(a5), d0
	move.b	$78(a5), d1			; LDX $78
	beq.s	CODE_C12ED1
	move.b	#$79, d0
	subq.b	#1, d1				; DEX
	beq.s	CODE_C12ED1
	move.b	#$7A, d0
CODE_C12ED1:
	moveq	#$10, d1			; LDX #$10
	jsr	CODE_C008F4
CODE_C12ED7:
	rts

CODE_C12ED8:
	bsr	CODE_C12EF7
	bmi.s	CODE_C12EF2
	move.b	$5F(a5), d1			; LDX $5F
	cmpi.b	#$BC, d1
	blo.s	CODE_C12EF2			; BCC
	move.b	#$01, d0
	cmpi.b	#$EE, d1
	blo.s	CODE_C12EEA			; BCC
	addq.b	#1, d0				; INC
CODE_C12EEA:
	move.b	d0, $76(a5)
	move.b	#$03, d0
	jsr	CODE_C03205
CODE_C12EF2:
	clr.b	$5F(a5)
	jmp	CODE_C12166

; -- CODE_C12EF7: d0.w = ($0B82[2*$0BC7] & $7FFF) - DATA_80A072[...] ----------
; Returns N from the 16-bit subtraction (callers BMI).
CODE_C12EF7:
	move.b	(W+$0BC7).w, d0
	move.b	d0, d2				; TAY
	add.b	d0, d0				; ASL
	move.b	d0, $70(a5)
	move.b	$76(a5), d0
	add.b	d0, d0				; ASL
	lea	DATA_80A063, a0
	add.b	(a0,d2.w), d0			; CLC : ADC DATA_80A063,y
	move.b	d0, $71(a5)
	move.b	$70(a5), d2			; LDY $70
	lea	(W+$0B82).w, a0
	move.b	1(a0,d2.w), d0			; LDA $0B82,y (16)
	lsl.w	#8, d0
	move.b	(a0,d2.w), d0
	andi.w	#$7FFF, d0
	move.b	$71(a5), d2			; LDY $71
	lea	DATA_80A072, a0
	move.b	1(a0,d2.w), d3			; SEC : SBC DATA_80A072,y (16)
	lsl.w	#8, d3
	move.b	(a0,d2.w), d3
	sub.w	d3, d0
	rts

; -- CODE_C12F41: spawn the weapon's object; returns carry (1 = failed) --------
CODE_C12F41:
	move	sr, d7				; RTS path keeps the caller's carry
	move.b	(W+$0BFF).w, d0
	bpl.s	CODE_C12F47
	move	d7, ccr
	rts

CODE_C12F47:
	move.b	(W+$0BC7).w, d1			; LDX $0BC7
	cmpi.b	#$0E, d1
	bne.s	CODE_C12F54
	move.b	#$00, d0
	jsr	CODE_C13040			; (may drop its return address)
	rts

CODE_C12F54:
	cmpi.b	#$0A, d1
	bne.s	CODE_C12F62
	move.b	#$06, d0
	jsr	CODE_C13040
	clr.b	$70(a5)
	bra	CODE_C12F9C

CODE_C12F62:
	cmpi.b	#$0B, d1
	bne.s	CODE_C12F70
	move.b	#$04, d0
	jsr	CODE_C13040
	clr.b	$70(a5)
	bra	CODE_C12F9C

CODE_C12F70:
	cmpi.b	#$0C, d1
	bne.s	CODE_C12F7E
	move.b	#$02, d0
	jsr	CODE_C13040
	clr.b	$70(a5)
	bra	CODE_C12F9C

CODE_C12F7E:
	cmpi.b	#$0D, d1
	bne.s	CODE_C12F87
	clr.b	$70(a5)
	bra	CODE_C12F9C

CODE_C12F87:
	lea	DATA_80A03E, a0
	move.b	(a0,d1.w), d0			; LDA DATA_80A03E,x
	add.b	$76(a5), d0			; CLC : ADC $76
	move.b	d0, d1				; TAX
	lea	DATA_80A04D, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $70(a5)
	jsr	CODE_C12A59
	bne.s	CODE_C12F9C
	move.b	#$13, d0
	bra.s	CODE_C12FA1

CODE_C12F9C:
	move.b	$13(a5), d1			; LDX $13
	lea	DATA_809F14, a0
	move.b	(a0,d1.w), d0
CODE_C12FA1:
	move.b	d0, $71(a5)
	jsr	CODE_C108AC			; returns X16 d1.w = free object
	bne	CODE_C12FFE
CODE_C12FA9:
	lea	(W).w, a0
	clr.b	$0B(a0,d1.w)			; STZ $000B,x
CODE_C12FAC:
	lea	(W).w, a0
	move.b	$70(a5), d0
	move.b	d0, $0A(a0,d1.w)
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	$71(a5), d0
	move.b	d0, $37(a0,d1.w)
	move.b	$14(a5), d0
	andi.b	#$F0, d0
	move.b	d0, $14(a0,d1.w)
	addq.b	#1, (W+$0BC8).w			; INC $0BC8
	move.b	$06(a5), d0			; LDA $05 (16)
	lsl.w	#8, d0
	move.b	$05(a5), d0
	move.b	d0, $05(a0,d1.w)		; STA $0005,x (16)
	move.w	d0, d3
	lsr.w	#8, d3
	move.b	d3, $06(a0,d1.w)
	move.b	$09(a5), d0			; LDA $08 (16)
	lsl.w	#8, d0
	move.b	$08(a5), d0
	move.b	d0, $08(a0,d1.w)		; STA $0008,x (16)
	move.w	d0, d3
	lsr.w	#8, d3
	move.b	d3, $09(a0,d1.w)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	(W+$0BC7).w, d0
	move.b	d0, d1				; TAX
	add.b	d0, d0				; ASL
	move.b	d0, d2				; TAY
	lea	DATA_80A019, a0
	move.b	(a0,d1.w), d0
	add.b	$76(a5), d0			; CLC : ADC $76
	add.b	d0, d0				; ASL
	move.b	d0, d1				; TAX
	lea	(W+$0B82).w, a1
	move.b	1(a1,d2.w), d0			; LDA $0B82,y (16)
	lsl.w	#8, d0
	move.b	(a1,d2.w), d0
	andi.w	#$7FFF, d0
	lea	DATA_80A072, a0
	move.b	1(a0,d1.w), d3			; SEC : SBC DATA_80A072,x (16)
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	sub.w	d3, d0
	bpl.s	CODE_C12FF0
	move.w	#$0000, d0
CODE_C12FF0:
	ori.w	#$8000, d0
	move.b	d0, (a1,d2.w)			; STA $0B82,y (16)
	move.w	d0, d3
	lsr.w	#8, d3
	move.b	d3, 1(a1,d2.w)
	move.b	#$80, d0			; SEP #$30 : LDA #$80
	or.b	d0, $63(a5)			; TSB $63
	andi	#$EE, ccr			; CLC
	rts

CODE_C12FFE:
	andi.w	#$00FF, d1			; SEP #$31: X8, carry set
	andi.w	#$00FF, d2
	ori	#$11, ccr
	rts

; -- CODE_C13063: d-pad left/right -> facing bit $40 of $14; A = 0/1/2 ----------
CODE_C13063:
	move.b	$41(a5), d0
	andi.b	#$03, d0
	beq.s	CODE_C1307A
	btst	#1, d0				; BIT #$02
	beq.s	CODE_C13074
	move.b	#$40, d0
	bclr	#6, $14(a5)			; TRB $14
	move.b	#$02, d0
	rts

CODE_C13074:
	move.b	#$40, d0
	bset	#6, $14(a5)			; TSB $14
	move.b	#$01, d0
CODE_C1307A:
	rts

; -- CODE_C1307B ------------------------------------------------------------------
CODE_C1307B:
	move.b	$74(a5), d0
	beq.s	CODE_C1307B_n1
	jmp	CODE_C130CC
CODE_C1307B_n1:
	move.b	(W+$0BC9).w, d0
	beq.s	CODE_C1307B_n2
	jmp	CODE_C1309A
CODE_C1307B_n2:
	move.b	$76(a5), d0
	bne.s	CODE_C1307B_n3
	jmp	CODE_C1309A
CODE_C1307B_n3:
	jsr	CODE_C130CD
	move	sr, d7				; LDA/STA keep the carry from C130CD
	move.b	#$0E, d0
	move.b	d0, $75(a5)
	move	d7, ccr
	bsr	CODE_C12F41
	bcc.s	CODE_C1307B_n4
	jmp	CODE_C130CC
CODE_C1307B_n4:
	move.b	#$01, d0
	move.b	d0, (W+$0BC9).w
	rts
