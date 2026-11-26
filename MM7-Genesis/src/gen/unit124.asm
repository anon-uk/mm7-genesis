; ---------------------------------------------------------------------------
; unit124: bank C1 player (D = $0C00) helpers, CODE_C126BA .. CODE_C12972.
; Translated from build/work/unit124.txt. Direct page = a5 (D = $0C00).
; Objects returned by CODE_C10854 / CODE_C1083B are indexed with a0 = W and
; d1.w (X16). CODE_C128EC (never run in the reference, no unit) is
; translated here from the disassembly.
; Carry returns: 68k C = X = SNES carry. Z returns: 68k Z = SNES Z.
; ---------------------------------------------------------------------------

CODE_C126BA:
	andi	#$EE, ccr			; CLC
	rts

; Returns carry set when the special action ran.
CODE_C126BC:
	move.b	$74(a5), d0
	bne	CODE_C126F2
	move.b	(W+$0BC7).w, d0
	cmpi.b	#$05, d0
	bne	CODE_C126F2
	move.b	$75(a5), d0
	bne	CODE_C126DF
	move.b	$45(a5), d0
	btst	#6, d0				; BIT #$40 : BEQ
	beq	CODE_C126EC
	jsr	CODE_C12EF7			; N = sign of 16-bit SBC result
	bmi	CODE_C126EC
	move.b	#$12, d0
	move.b	d0, $75(a5)
	move.b	d1, d0				; TXA (A8)
	jsr	CODE_C03C3C			; JSL
CODE_C126DF:
	subq.b	#1, $75(a5)			; DEC $75
	move.b	$17(a5), d0
	andi.b	#$70, d0
	cmpi.b	#$10, d0
	bne	CODE_C126EC
	jsr	CODE_C12F41
CODE_C126EC:
	jsr	CODE_C03C17			; JSL
	ori	#$11, ccr			; SEC
	rts

CODE_C126F2:
	andi	#$EE, ccr			; CLC
	rts

; Spawn an effect object near the player (A = $0B value on entry).
CODE_C1277B:
	move.b	d0, (W+$0000).w			; STA.w $0000
	move.b	$2E(a5), d0
	beq	CODE_C127E6
	move.b	$46(a5), d0
	andi.b	#$01, d0
	bne	CODE_C127E6
	jsr	CODE_C10854			; Z = found, X16 = object
	bne	CODE_C127E4
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	#$05, d0
	move.b	d0, $0A(a0,d1.w)
	clr.b	$01(a0,d1.w)
	clr.b	$02(a0,d1.w)
	move.b	(W+$0000).w, d0
	move.b	d0, $0B(a0,d1.w)
	move.b	$14(a5), d0
	andi.b	#$30, d0
	move.b	d0, $14(a0,d1.w)
	jsr	CODE_C1023D			; JSL (random)
	andi.b	#$0F, d0
	move.b	d0, (W+$0000).w
	clr.b	(W+$0001).w
	jsr	CODE_C1023D
	andi.b	#$0F, d0
	move.b	d0, (W+$0002).w
	clr.b	(W+$0003).w
	lea	(W).w, a0			; (a0 may be clobbered by the calls)
	move.w	#$FFF6, d0			; REP #$20 : LDA #$FFF6
	btst	#6, $14(a5)			; BIT $14 : BVC
	beq	CODE_C127CD
	move.w	#$FFFA, d0
CODE_C127CD:
	move.b	$06(a5), d3			; CLC : ADC $05 (16, odd)
	lsl.w	#8, d3
	move.b	$05(a5), d3
	add.w	d3, d0
	LDW	(W+$0000).w, d3			; CLC : ADC $0000
	add.w	d3, d0
	move.b	d0, $05(a0,d1.w)		; STA $0005,x (16)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	move.b	$09(a5), d0			; LDA $08 (16)
	lsl.w	#8, d0
	move.b	$08(a5), d0
	subi.w	#$000A, d0			; SEC : SBC #$000A
	LDW	(W+$0002).w, d3			; CLC : ADC $0002
	add.w	d3, d0
	move.b	d0, $08(a0,d1.w)		; STA $0008,x (16)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
CODE_C127E4:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
CODE_C127E6:
	rts

; Decay the player's X push speed $58 toward 0 (table by state).
CODE_C127E7:
	move.b	$58(a5), d0
	or.b	$59(a5), d0
	beq	CODE_C1283D
	clr.w	d1				; LDX #$00
	move.b	$41(a5), d0
	move.b	d0, d3				; BIT #$03 : BEQ
	andi.b	#$03, d3
	beq	CODE_C127FB
	addq.b	#1, d1				; INX
	btst	#1, d0				; BIT #$02 : BEQ
	beq	CODE_C127FB
	addq.b	#1, d1				; INX
CODE_C127FB:
	move.b	$5A(a5), d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq	CODE_C12804
	addq.b	#3, d1				; INX x3
CODE_C12804:
	move.b	d1, d0				; TXA : ASL : TAX
	add.b	d0, d0
	move.b	d0, d1
	move.b	$59(a5), d0			; REP #$20 : LDA $58 (16)
	lsl.w	#8, d0
	move.b	$58(a5), d0
	tst.w	d0
	bmi	CODE_C12818
	lea	DATA_80A0AC, a0			; SEC : SBC.w DATA_80A0AC,x
	move.b	1(a0,d1.w), d3
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	sub.w	d3, d0
	bpl	CODE_C12821
	clr.w	d0				; LDA #$0000
	bra	CODE_C12821

CODE_C12818:
	lea	DATA_80A0A0, a0			; CLC : ADC.w DATA_80A0A0,x
	move.b	1(a0,d1.w), d3
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	add.w	d3, d0
	bmi	CODE_C12821
	clr.w	d0				; LDA #$0000
CODE_C12821:
	move.b	d0, $58(a5)			; STA $58 (16)
	ror.w	#8, d0
	move.b	d0, $59(a5)
	ror.w	#8, d0
	tst.w	d0				; BEQ (Z from the value)
	beq	CODE_C1283B
	move.b	$5A(a5), d0			; SEP #$20 : LDA $5A
	move.b	$59(a5), d1			; LDX $59 : BPL
	bpl	CODE_C12833
	btst	#2, d0				; BIT #$04 : BEQ
	beq	CODE_C1283B
	bra	CODE_C12837

CODE_C12833:
	btst	#3, d0				; BIT #$08 : BEQ
	beq	CODE_C1283B
CODE_C12837:
	clr.b	$58(a5)
	clr.b	$59(a5)
CODE_C1283B:
CODE_C1283D:
	rts

CODE_C1283E:
	move.b	$4B(a5), d0
	lsr.b	#1, d0				; LSR : BCS
	bcs	CODE_C1284B
	move.b	$18(a5), d0
	or.b	$19(a5), d0
	beq	CODE_C12851
	bra	CODE_C1285A

CODE_C1284B:
	rts

CODE_C1284C:
	move.b	$4B(a5), d0
	lsr.b	#1, d0				; LSR : BCS
	bcs	CODE_C12859
CODE_C12851:
	move.b	$58(a5), d0
	move.b	d0, $18(a5)
	move.b	$59(a5), d0
	move.b	d0, $19(a5)
CODE_C12859:
	rts

; $18 = $58 clamped to at least |$18| in its direction (16-bit).
CODE_C1285A:
	move.b	$59(a5), d0			; REP #$20 : LDA $58 (16)
	lsl.w	#8, d0
	move.b	$58(a5), d0
	tst.w	d0
	beq	CODE_C12884
	move.b	$19(a5), d0			; LDA $18 (16)
	lsl.w	#8, d0
	move.b	$18(a5), d0
	tst.w	d0
	bpl	CODE_C12868
	neg.w	d0				; EOR #$FFFF : INC
CODE_C12868:
	move.b	d0, $70(a5)			; STA $70 (16)
	ror.w	#8, d0
	move.b	d0, $71(a5)
	ror.w	#8, d0
	neg.w	d0				; EOR #$FFFF : INC
	move.b	d0, $72(a5)			; STA $72 (16)
	ror.w	#8, d0
	move.b	d0, $73(a5)
	ror.w	#8, d0
	move.b	$59(a5), d0			; LDA $58 (16)
	lsl.w	#8, d0
	move.b	$58(a5), d0
	tst.w	d0
	bpl	CODE_C1287C
	move.b	$73(a5), d3			; CMP $72 : BCC
	lsl.w	#8, d3
	move.b	$72(a5), d3
	cmp.w	d3, d0
	blo	CODE_C12882
	move.w	d3, d0				; LDA $72
	bra	CODE_C12882

CODE_C1287C:
	move.b	$71(a5), d3			; CMP $70 : BCS
	lsl.w	#8, d3
	move.b	$70(a5), d3
	cmp.w	d3, d0
	bhs	CODE_C12882
	move.w	d3, d0				; LDA $70
CODE_C12882:
	move.b	d0, $18(a5)			; STA $18 (16)
	ror.w	#8, d0
	move.b	d0, $19(a5)
	ror.w	#8, d0
CODE_C12884:
	rts

CODE_C12887:
	move.b	$59(a5), d0			; REP #$20 : LDA $58 (16)
	lsl.w	#8, d0
	move.b	$58(a5), d0
	tst.w	d0
	beq	CODE_C1288F
	move.b	d0, $18(a5)			; STA $18 (16)
	ror.w	#8, d0
	move.b	d0, $19(a5)
	ror.w	#8, d0
CODE_C1288F:
	rts

; Probe tiles above the player; on special tiles $3A/$34 play sound $42
; and return to the caller's caller (PLA : PLA).
CODE_C12892:
	move.b	$4F(a5), d0
	btst	#5, d0				; BIT #$20 : BNE
	bne	CODE_C128E2
	move.b	$5A(a5), d0
	btst	#0, d0				; BIT #$01 : BEQ
	beq	CODE_C128E2
	move.b	#$E8, d0
	move.b	d0, $28(a5)
	clr.b	$27(a5)
	jsr	CODE_C106D4			; JSL
	cmpi.b	#$3A, d0
	beq	CODE_C128E3
	cmpi.b	#$34, d0
	beq	CODE_C128D0
	move.b	#$07, d0
	move.b	d0, $27(a5)
	jsr	CODE_C106D4
	cmpi.b	#$3A, d0
	beq	CODE_C128E3
	cmpi.b	#$34, d0
	beq	CODE_C128D0
	move.b	#$F9, d0
	move.b	d0, $27(a5)
	jsr	CODE_C106D4
	cmpi.b	#$3A, d0
	beq	CODE_C128E3
	cmpi.b	#$34, d0
	bne	CODE_C128E2
CODE_C128D0:
	move.b	#$42, d0
	jsr	CODE_C03205			; JSL (sound)
	move.b	#$08, d0
	move.b	d0, $02(a5)
	move.b	#$08, d0
	move.b	d0, $03(a5)
	move.b	d0, $29(a5)
	addq.l	#4, sp				; PLA : PLA (drop the JSR return)
CODE_C128E2:
	rts

CODE_C128E3:
	move.b	#$01, d0
	move.b	d0, $70(a5)
	bsr	CODE_C128EC
	bra	CODE_C128D0

; (not run in the reference; not in any unit) spawn object type $02 at the
; tile coordinates in $0000/$0002, subtype $70.
CODE_C128EC:
	jsr	CODE_C1083B			; Z = found, X16 = object
	bne	CODE_C12919
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	#$02, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	$70(a5), d0
	move.b	d0, $0B(a0,d1.w)
	LDW	(W+$0000).w, d0			; REP #$20 : LDA $0000
	andi.w	#$1FF0, d0
	ori.w	#$0008, d0
	move.b	d0, $05(a0,d1.w)		; STA $0005,x (16)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	(W+$0002).w, d0			; LDA $0002
	andi.w	#$1FF0, d0
	ori.w	#$0007, d0
	move.b	d0, $08(a0,d1.w)		; STA $0008,x (16)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
CODE_C12919:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; Same probe, below the player.
CODE_C1291C:
	move.b	$4F(a5), d0
	btst	#5, d0				; BIT #$20 : BNE
	bne	CODE_C1296A
	move.b	$5A(a5), d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq	CODE_C1296A
	move.b	#$10, d0
	move.b	d0, $28(a5)
	clr.b	$27(a5)
	jsr	CODE_C106D4			; JSL
	cmpi.b	#$3A, d0
	beq	CODE_C1296B
	cmpi.b	#$34, d0
	beq	CODE_C1295A
	move.b	#$07, d0
	move.b	d0, $27(a5)
	jsr	CODE_C106D4
	cmpi.b	#$3A, d0
	beq	CODE_C1296B
	cmpi.b	#$34, d0
	beq	CODE_C1295A
	move.b	#$F9, d0
	move.b	d0, $27(a5)
	jsr	CODE_C106D4
	cmpi.b	#$3A, d0
	beq	CODE_C1296B
	cmpi.b	#$34, d0
	bne	CODE_C1296A
CODE_C1295A:
	move.b	#$24, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	d0, $29(a5)
	move.b	#$42, d0
	jsr	CODE_C03205			; JSL (sound)
	addq.l	#4, sp				; PLA : PLA (drop the JSR return)
CODE_C1296A:
	rts

CODE_C1296B:
	clr.b	$70(a5)
	bsr	CODE_C128EC
	bra	CODE_C1295A

CODE_C12972:
	move.b	$4F(a5), d0
	btst	#5, d0				; BIT #$20 : BNE
	beq.s	CODE_C12972_n1
	jmp	CODE_C129BC
CODE_C12972_n1:
	move.b	#$03, d0
	move.b	d0, $70(a5)
	move.b	#$08, d0
	move.b	d0, $27(a5)
	jsr	CODE_C129BD			; Z return
	beq.s	CODE_C12972_n2
	jmp	CODE_C1298F
CODE_C12972_n2:
	clr.w	d1				; LDX #$00
	move.w	#$00FB, d2			; LDY #$FB
	jsr	CODE_C30D9E			; JSL
	jmp	CODE_C129A4			; BRA (rest of routine in unit125)
