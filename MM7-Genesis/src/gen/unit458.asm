; ---------------------------------------------------------------------------
; unit458: Bank $C1 object routines: CODE_C105C8, CODE_C13E46..CODE_C14127
;          (Dr. Wily-type scripted object state handlers, dispatch tables).
; D = current object (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C105C8: A16: A = 9 - $0E + word[$08,x] ; store back; return A=1 ----
CODE_C105C8:
	moveq	#0, d1
	move.b	$2C(a5), d1			; LDX $2C (X8)
	move.w	#$0009, d0
	LDW	$0E(a5), d3
	sub.w	d3, d0				; SEC : SBC $0E
	lea	8(a5), a0
	adda.w	d1, a0				; DP,x : D+$08+X
	move.b	1(a0), d3
	lsl.w	#8, d3
	move.b	(a0), d3
	add.w	d3, d0				; CLC : ADC $08,x
	move.b	d0, (a0)			; STA $08,x
	ror.w	#8, d0
	move.b	d0, 1(a0)
	ror.w	#8, d0
	move.b	#$01, d0			; SEP #$20 : LDA #$01
	rts

; -- CODE_C13E46 ------------------------------------------------------------
CODE_C13E46:
	rts

CODE_C13E47:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : BNE
	bne	CODE_C13E54
	move.b	#$31, d0
	jsr	CODE_C03C3C
	jsr	CODE_C11CE3
CODE_C13E54:
	move.b	(W+$0BC9).w, d0
	bpl	CODE_C13E5C
	clr.b	(W+$0BC9).w
CODE_C13E5C:
	jmp	CODE_C11CD7

CODE_C13E5F:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : BNE
	bne	CODE_C13E73
	move.b	#$2F, d0
	moveq	#0, d1
	move.b	(W+$0BC9).w, d1			; LDX $0BC9 : BEQ
	beq	CODE_C13E6C
	move.b	#$30, d0
CODE_C13E6C:
	jsr	CODE_C03C3C
	jsr	CODE_C11D53
CODE_C13E73:
	move.b	(W+$0BC9).w, d0
	bpl	CODE_C13E80
	clr.b	(W+$0BC9).w
	moveq	#$2F, d1			; LDX #$2F
	jsr	CODE_C130CD
CODE_C13E80:
	jmp	CODE_C11D29

CODE_C13E83:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : BNE
	bne	CODE_C13E8D
	jsr	CODE_C13F42
	jsr	CODE_C11D81
CODE_C13E8D:
	jsr	CODE_C13F5F
	jmp	CODE_C11D74

CODE_C13E93:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : BNE
	bne	CODE_C13E9F
	addq.b	#1, $03(a5)			; INC $03
	move.b	#$32, d0
	jsr	CODE_C03C3C
CODE_C13E9F:
	jsr	CODE_C03C17
	rts

; -- CODE_C13EA4: dispatch on $03 (4 entries) --------------------------------
CODE_C13EA4:
	move.b	#$3C, d0
	move.b	d0, $2F(a5)
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C13EAD_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C13EAD_68k:
	dc.l	CODE_C13EB5
	dc.l	CODE_C13EC5
	dc.l	CODE_C13ECB
	dc.l	CODE_C13ED1

CODE_C13EB5:
	move.b	#$2F, d0
	moveq	#0, d1
	move.b	(W+$0BC9).w, d1			; LDX $0BC9 : BEQ
	beq	CODE_C13EBE
	move.b	#$30, d0
CODE_C13EBE:
	jsr	CODE_C03C3C
	jsr	CODE_C11E89
CODE_C13EC5:
	jsr	CODE_C13ED7
	jmp	CODE_C11DD6

CODE_C13ECB:
	jsr	CODE_C13ED7
	jmp	CODE_C11E33

CODE_C13ED1:
	jsr	CODE_C13ED7
	jmp	CODE_C11E73

CODE_C13ED7:
	move.b	(W+$0BC9).w, d0
	bpl	CODE_C13EE5
	clr.b	(W+$0BC9).w
	move.b	#$2F, d0
	jsr	CODE_C03C3C
CODE_C13EE5:
	rts

; -- CODE_C13EE6: JSR C12226 then dispatch on $03 (4 entries) -----------------
CODE_C13EE6:
	jsr	CODE_C12226
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C13EEE_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C13EEE_68k:
	dc.l	CODE_C13EF6
	dc.l	CODE_C13F04
	dc.l	CODE_C13F07
	dc.l	CODE_C13F0A

CODE_C13EF6:
	move.b	(W+$0BC9).w, d0
	beq	CODE_C13F01
	bpl	CODE_C13F00
	clr.b	(W+$0BC9).w
CODE_C13F00:
	rts

CODE_C13F01:
	jmp	CODE_C11EB0

CODE_C13F04:
	jmp	CODE_C11EC5

CODE_C13F07:
	jmp	CODE_C11EE3

CODE_C13F0A:
	move.b	#$08, d0
	or.b	d0, $63(a5)			; TSB $63
	rts

; -- CODE_C13F0F: JSR C12226 then dispatch on $03 (3 entries) -----------------
CODE_C13F0F:
	jsr	CODE_C12226
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C13F17_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C13F17_68k:
	dc.l	CODE_C11F19
	dc.l	CODE_C10FD7
	dc.l	CODE_C13F1D

CODE_C13F1D:
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	bpl	CODE_C13F41
	move.w	#$BD6A, d0			; LDA #DATA_81BD6A (A16)
	STW	d0, $2C(a5)
	move.b	#$01, d0
	move.b	d0, $12(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$70, d0
	jsr	CODE_C30EB0
	jmp	CODE_C13293

CODE_C13F41:
	rts

; -- CODE_C13F42: pick animation A (X reloaded several times) ----------------
CODE_C13F42:
	move.b	#$1C, d0
	moveq	#0, d1
	move.b	(W+$0BC9).w, d1			; LDX $0BC9 : BNE
	bne	CODE_C13F5A
	move.b	#$1B, d0
	moveq	#0, d1
	move.b	$75(a5), d1			; LDX $75 : BNE
	bne	CODE_C13F5A
	move.b	#$00, d0
	moveq	#0, d1
	move.b	$53(a5), d1			; LDX $53 : BEQ
	beq	CODE_C13F5A
	moveq	#0, d1
	move.b	$60(a5), d1			; LDX $60
	lea	DATA_80A0C0, a0
	move.b	1(a0,d1.w), d0			; LDA DATA_80A0C0+$01,x
CODE_C13F5A:
	jsr	CODE_C03C3C
	rts

; -- CODE_C13F5F -------------------------------------------------------------
CODE_C13F5F:
	move.b	(W+$0BC9).w, d0
	bne	CODE_C13F94
	move.b	$76(a5), d0
	beq	CODE_C13F7A
	clr.b	$75(a5)
	move.b	#$08, d0
	jsr	CODE_C03C3C
	move.b	#$01, d0
	move.b	d0, (W+$0BC9).w
	jsr	CODE_C12F23
	bra	CODE_C13F94

CODE_C13F7A:
	move.b	$45(a5), d0
	btst	#6, d0				; BIT #$40 : BEQ
	beq	CODE_C13F94
	move.b	(W+$0BC8).w, d0
	cmpi.b	#$03, d0
	bhs	CODE_C13F94			; BCS
	move.b	#$0E, d0
	move.b	d0, $75(a5)
	move.b	#$07, d0
	jsr	CODE_C03C3C
	jsr	CODE_C12F1A
CODE_C13F94:
	moveq	#0, d1
	move.b	(W+$0BC9).w, d1			; LDX $0BC9 : BMI : BNE
	bmi	CODE_C13FA3
	bne	CODE_C13FB5
	moveq	#0, d1
	move.b	$75(a5), d1			; LDX $75 : BEQ
	beq	CODE_C13FB5
	subq.b	#1, $75(a5)			; DEC $75 : BNE
	bne	CODE_C13FB5
CODE_C13FA3:
	clr.b	(W+$0BC9).w
	move.b	#$00, d0
	moveq	#0, d1
	move.b	$53(a5), d1			; LDX $53 : BEQ
	beq	CODE_C13FB1
	moveq	#0, d1
	move.b	$60(a5), d1			; LDX $60
	lea	DATA_80A0C0, a0
	move.b	1(a0,d1.w), d0			; LDA DATA_80A0C0+$01,x
CODE_C13FB1:
	jsr	CODE_C03C3C
CODE_C13FB5:
	jsr	CODE_C03C17
	rts

; -- CODE_C13FBA: spawn a projectile every 4th call --------------------------
CODE_C13FBA:
	subq.b	#1, $79(a5)			; DEC $79 : BNE
	bne	CODE_C13FF6
	move.b	#$04, d0
	move.b	d0, $79(a5)
	jsr	CODE_C10854			; returns X (16-bit slot address), Z = ok, C = 0
	bne	CODE_C13FF4
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)			; STA $0000,x
	clr.b	$0A(a0,d1.w)			; STZ $000A,x
	clr.b	$01(a0,d1.w)			; STZ $0001,x
	move.b	$14(a5), d0
	andi.b	#$F0, d0
	move.b	d0, $14(a0,d1.w)		; STA $0014,x
	move.w	#$000A, d0			; REP #$20 : LDA #$000A
	btst	#6, $14(a5)			; BIT $13 (A16): V = bit 14 = bit 6 of $14
	beq	CODE_C13FE6			; BVC
	move.w	#$FFF6, d0
CODE_C13FE6:
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; ADC $05 (carry = 0 from CODE_C10854 success)
	move.b	d0, $05(a0,d1.w)		; STA $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0
	addi.w	#$FFF9, d0			; CLC : ADC #$FFF9
	move.b	d0, $08(a0,d1.w)		; STA $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
CODE_C13FF4:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
CODE_C13FF6:
	rts

; -- CODE_C13FF7 -------------------------------------------------------------
CODE_C13FF7:
	clr.b	$76(a5)
	move.b	(W+$0BC9).w, d0
	bne	CODE_C1407D
	moveq	#0, d1
	move.b	$5F(a5), d1			; LDX $5F : BMI
	bmi	CODE_C1400C
	move.b	$41(a5), d0
	btst	#6, d0				; BIT #$40 : BEQ
	beq	CODE_C1407D
	move.b	#$80, d0
	move.b	d0, $5F(a5)
CODE_C1400C:
	move.b	$02(a5), d0
	cmpi.b	#$1A, d0
	beq	CODE_C14028
	cmpi.b	#$1E, d0
	beq	CODE_C14028
	move.b	$53(a5), d0
	bmi	CODE_C14028
	move.b	$41(a5), d0
	btst	#6, d0
	beq	CODE_C1407E
	move.b	$5F(a5), d0
	cmpi.b	#$FF, d0
	beq	CODE_C14028
	addq.b	#1, $5F(a5)			; INC $5F
CODE_C14028:
	move.b	$5F(a5), d0
	cmpi.b	#$BC, d0
	bhs	CODE_C14056			; BCS
	cmpi.b	#$88, d0
	beq	CODE_C14035
	bhs	CODE_C1403D			; BCS
	rts

CODE_C14035:
	move.b	#$02, d0
	jsr	CODE_C03205
	clr.b	$7A(a5)
CODE_C1403D:
	move.b	#$00, d0
	jsr	CODE_C1277B
	move.b	#$10, d0
	or.b	d0, $63(a5)			; TSB $63
	move.b	#$78, d0			; LDA $46 : LSR : LDA #$78 : BCS (C = bit 0 of $46)
	btst	#0, $46(a5)
	bne	CODE_C1404F
	move.b	$5E(a5), d0
CODE_C1404F:
	moveq	#$10, d1			; LDX #$10
	jsr	CODE_C008F4
	rts

CODE_C14056:
	move.b	#$01, d0
	jsr	CODE_C1277B
	move.b	#$10, d0
	or.b	d0, $63(a5)			; TSB $63
	move.b	$7A(a5), d0
	addq.b	#1, d0				; INC A
	cmpi.b	#$03, d0
	blo	CODE_C14068			; BCC
	move.b	#$00, d0
CODE_C14068:
	move.b	d0, $7A(a5)
	move.b	$5E(a5), d0
	moveq	#0, d1
	move.b	$7A(a5), d1			; LDX $7A : BEQ
	beq	CODE_C14077
	move.b	#$79, d0
	subq.b	#1, d1				; DEX : BEQ
	beq	CODE_C14077
	move.b	#$7A, d0
CODE_C14077:
	moveq	#$10, d1			; LDX #$10
	jsr	CODE_C008F4
CODE_C1407D:
	rts

CODE_C1407E:
	move.b	$5F(a5), d0
	cmpi.b	#$BC, d0
	blo	CODE_C14088			; BCC
	move.b	#$01, d0
	move.b	d0, $76(a5)
CODE_C14088:
	move.b	$5F(a5), d0
	cmpi.b	#$88, d0
	blo	CODE_C14094			; BCC
	move.b	#$03, d0
	jsr	CODE_C03205
CODE_C14094:
	clr.b	$5F(a5)
	jmp	CODE_C12166

; -- CODE_C14099: A (in) += (X-flag adjustments) then C03C3C ----------------
CODE_C14099:
	moveq	#0, d1
	move.b	(W+$0BC9).w, d1			; LDX $0BC9 : BEQ
	beq	CODE_C140AA
	moveq	#0, d1
	move.b	$78(a5), d1			; LDX $78 : BEQ
	beq	CODE_C140A3
	addq.b	#1, d0				; INC
CODE_C140A3:
	addq.b	#2, d0				; INC : INC
	jsr	CODE_C03C3C
	rts

CODE_C140AA:
	moveq	#0, d1
	move.b	$75(a5), d1			; LDX $75 : BEQ
	beq	CODE_C140AF
	addq.b	#1, d0				; INC
CODE_C140AF:
	jsr	CODE_C03C3C
	rts

; -- CODE_C140B4 -------------------------------------------------------------
CODE_C140B4:
	move.b	(W+$0BC9).w, d0
	bmi	CODE_C140C3
	bne	CODE_C140CE
	move.b	$75(a5), d0
	beq	CODE_C140C9
	subq.b	#1, $75(a5)			; DEC $75 : BNE
	bne	CODE_C140C9
CODE_C140C3:
	clr.b	(W+$0BC9).w
	jsr	CODE_C130CD
CODE_C140C9:
	jsr	CODE_C03C17
	rts

CODE_C140CE:
	move.b	$78(a5), d0
	beq	CODE_C140DB
	subq.b	#1, $78(a5)			; DEC $78 : BNE
	bne	CODE_C140DB
	addq.b	#2, d1				; INX : INX
	jsr	CODE_C130CD
CODE_C140DB:
	jsr	CODE_C03C17
	rts

; -- CODE_C140E0 -------------------------------------------------------------
CODE_C140E0:
	move.b	(W+$0BC9).w, d0
	bne	CODE_C14117
	move.b	$76(a5), d0
	beq	CODE_C140FC
	clr.b	$75(a5)
	move.b	#$06, d0
	move.b	d0, $78(a5)
	addq.b	#2, d1				; INX : INX
	jsr	CODE_C130CD
	move.b	#$01, d0
	move.b	d0, (W+$0BC9).w
	jmp	CODE_C12F23

CODE_C140FC:
	move.b	$45(a5), d0
	btst	#6, d0				; BIT #$40 : BEQ
	beq	CODE_C14117
	move.b	(W+$0BC8).w, d0
	cmpi.b	#$03, d0
	bhs	CODE_C14117			; BCS
	move.b	$75(a5), d0
	bne	CODE_C14110
	jsr	CODE_C130CD
CODE_C14110:
	move.b	#$0E, d0
	move.b	d0, $75(a5)
	jmp	CODE_C12F1A

CODE_C14117:
	rts

CODE_C14118:
	move.b	(W+$0BC9).w, d0
	beq	CODE_C140FC
	rts

CODE_C1411E:
	move.b	#$0C, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	d0, $29(a5)
	rts

; -- CODE_C14127: dispatch on $01 (5 entries), then finish ------------------
CODE_C14127:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C14139_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	clr.b	$36(a5)
	move.b	$3C(a5), d0
	move.b	d0, $2F(a5)
	jsr	CODE_C03C9E
	rts

DATA_C14139_68k:
	dc.l	CODE_C14143
	dc.l	CODE_C141EA
	dc.l	CODE_C14226
	dc.l	CODE_C14293
	dc.l	CODE_C1431A
