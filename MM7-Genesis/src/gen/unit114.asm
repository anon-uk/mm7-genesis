; ---------------------------------------------------------------------------
; unit114: bank $C0 pieces.
; CODE_C04312..C0441D: OAM sprite-strip builder (X = OAM offset into $0700,
;   Y = sprite counter up to 8, $00 = length, $02 = X position).
; CODE_C050BD: start task $C0:1637 in slot $60 and wait until it ends.
; CODE_C050E2: $EF = X << 8 then CODE_C017E3.
; CODE_C062BE: state dispatcher on $E0 via DATA_C062E4 (+ its handlers).
; Gap entries (jump table targets not in any work unit, never run in the
; reference): CODE_C06559, CODE_C06590, CODE_C065BA, CODE_C065EB.
; All code runs A8 X8, DB=$80, D=$0000 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C04312 --------------------------------------------------------------
CODE_C04312:
	lea	(W+$0700).w, a0
	cmpi.b	#$18, d0
	blo	CODE_C04368			; BCC
	move.b	(W+$02).w, d0
	move.b	d0, $00(a0,d1.w)
	move.b	d0, $04(a0,d1.w)
	move.b	d0, $08(a0,d1.w)
	move.b	d0, $0C(a0,d1.w)
	move.b	#$82, d0
	move.b	d0, $02(a0,d1.w)
	move.b	d0, $06(a0,d1.w)
	move.b	d0, $0A(a0,d1.w)
	move.b	d0, $0E(a0,d1.w)
	move.b	#$38, d0
	move.b	d0, $01(a0,d1.w)
	move.b	#$28, d0
	move.b	d0, $05(a0,d1.w)
	move.b	#$18, d0
	move.b	d0, $09(a0,d1.w)
	move.b	d1, d0				; TXA : CLC : ADC #$0C : TAX
	addi.b	#$0C, d0
	move.b	d0, d1
	addq.b	#3, d2				; INY x3
	move.b	(W+$00).w, d0
	cmpi.b	#$18, d0
	bne	CODE_C04352
	bra	CODE_C043D5

CODE_C04352:
	lea	(W+$0700).w, a0
	subi.b	#$18, d0			; SEC : SBC #$18
	add.b	d0, d0				; ASL
	move.b	d0, (W+$04).w
	move.b	#$18, d0
	sub.b	(W+$04).w, d0			; SEC : SBC $04
	move.b	d0, $01(a0,d1.w)
	move.b	d1, d0
	addq.b	#4, d0
	move.b	d0, d1
	addq.b	#1, d2				; INY
	bra	CODE_C043D5

CODE_C04368:
	move.b	#$38, d0
	move.b	d0, (W+$04).w
CODE_C0436C:
	lea	(W+$0700).w, a0
	move.b	(W+$00).w, d0
	subq.b	#8, d0				; SEC : SBC #$08
	bcs	CODE_C04391			; BCC (borrow)
	move.b	d0, (W+$00).w
	move.b	(W+$02).w, d0
	move.b	d0, $00(a0,d1.w)
	move.b	#$82, d0
	move.b	d0, $02(a0,d1.w)
	move.b	(W+$04).w, d0
	move.b	d0, $01(a0,d1.w)
	subi.b	#$10, d0
	move.b	d0, (W+$04).w
	move.b	d1, d0
	addq.b	#4, d0
	move.b	d0, d1
	addq.b	#1, d2
	bra	CODE_C0436C

CODE_C04391:
	lea	(W+$0700).w, a0
	move.b	(W+$00).w, d0
	beq	CODE_C043B3
	add.b	d0, d0				; ASL
	move.b	d0, (W+$00).w
	move.b	(W+$04).w, d0
	addi.b	#$10, d0			; CLC : ADC #$10
	sub.b	(W+$00).w, d0			; SEC : SBC $00
	move.b	d0, $01(a0,d1.w)
	move.b	(W+$02).w, d0
	move.b	d0, $00(a0,d1.w)
	move.b	#$82, d0
	move.b	d0, $02(a0,d1.w)
	move.b	d1, d0
	addq.b	#4, d0
	move.b	d0, d1
	addq.b	#1, d2
CODE_C043B3:
	lea	(W+$0700).w, a0
	move.b	(W+$04).w, d0
	cmpi.b	#$08, d0
	beq	CODE_C043D5
	move.b	(W+$02).w, d0
	move.b	d0, $00(a0,d1.w)
	move.b	#$84, d0
	move.b	d0, $02(a0,d1.w)
	move.b	(W+$04).w, d0
	move.b	d0, $01(a0,d1.w)
	subi.b	#$10, d0
	move.b	d0, (W+$04).w
	move.b	d1, d0
	addq.b	#4, d0
	move.b	d0, d1
	addq.b	#1, d2
	bra	CODE_C043B3

CODE_C043D5:
	lea	(W+$0700).w, a0
	move.b	#$10, d0
	move.b	d0, $01(a0,d1.w)
	move.b	d0, $05(a0,d1.w)
	move.b	(W+$02).w, d0
CODE_C043DF:
	lea	(W+$0700).w, a0
	move.b	d0, $00(a0,d1.w)
	addi.b	#$08, d0			; CLC : ADC #$08
	move.b	d0, $04(a0,d1.w)
	move.b	#$84, d0
	move.b	d0, $02(a0,d1.w)
	addq.b	#1, d0				; INC
	move.b	d0, $06(a0,d1.w)
	move.w	d2, -(sp)			; PHY
	move.w	d1, -(sp)			; PHX
	move.b	d2, d0				; TYA : SEC : SBC #$04 : TAY
	subq.b	#4, d0
	move.b	d0, d2
	move.b	(W+$01).w, d0
	lsr.b	#2, d0				; LSR : LSR
	move.b	d0, d1				; TAX
	lea	DATA_809669, a1
	move.b	(a1,d2.w), d0			; LDA DATA_809669,y
	lea	(W+$0901).w, a1
	move.b	d0, (a1,d1.w)			; STA $0901,x
	move.w	(sp)+, d1			; PLX
	move.w	(sp)+, d2			; PLY
	move.b	d1, d0
	addq.b	#8, d0
	move.b	d0, d1
	addq.b	#2, d2				; INY x2
CODE_C0440C:
	cmpi.b	#$08, d2			; CPY #$08
	beq	CODE_C0441D
	lea	(W+$0700).w, a0
	move.b	#$E0, d0
	move.b	d0, $01(a0,d1.w)
	move.b	d1, d0
	addq.b	#4, d0
	move.b	d0, d1
	addq.b	#1, d2
	bra	CODE_C0440C

CODE_C0441D:
	rts

; -- CODE_C050BD: start task $C0:1637 in slot $60, wait for it ---------------
CODE_C050BD:
	move.l	a5, -(sp)			; PHD
	moveq	#0, d1				; LDX #$00 : PHX : PHX : PLD
	lea	(W).w, a5
	move.b	d0, (W+$98).w
	moveq	#$60, d1			; LDX #$60
	move.w	#$1637, d0			; REP #$30 : LDA #$1637
	STW	d0, (W+$2C).w
	jsr	CODE_C0015B
CODE_C050D2:
	jsr	CODE_C00114
	LDW	(W+$90).w, d0			; LDA.w $0090 (16)
	bne	CODE_C050D2
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	movea.l	(sp)+, a5			; PLD
	rts

; -- CODE_C050E2: $EF/$F0 = X << 8, then CODE_C017E3 (A16 X16, D=0) ------------
CODE_C050E2:
	move.l	a5, -(sp)			; PHD
	lea	(W).w, a5			; LDA #$0000 : TCD
	move.w	d1, d0				; TXA
	ror.w	#8, d0				; XBA
	move.b	d0, (W+$EF).w			; STA $EF (16, odd address)
	ror.w	#8, d0
	move.b	d0, (W+$F0).w
	ror.w	#8, d0
	jsr	CODE_C017E3
	movea.l	(sp)+, a5			; PLD
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C062BE: dispatcher on $E0 -------------------------------------------
CODE_C062BE:
	moveq	#0, d1
	move.b	(W+$E0).w, d1			; LDX $E0
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C062E4_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_C062E4,x)
	jsr	CODE_C007B5
	move.l	a5, -(sp)			; PHP : PHD
	jsr	CODE_C30740			; JSL (changes D, returns A16)
	movea.l	(sp)+, a5			; PLD : PLP (A8 X8, D=0)
	jsr	CODE_C03D7B
	clr.b	(W+$09CA).w
	clr.b	(W+$09CB).w
	clr.b	(W+$09CC).w
	clr.b	(W+$09CD).w
	clr.b	(W+$09CE).w
	clr.b	(W+$09CF).w
	rts

DATA_C062E4_68k:
	dc.l	CODE_C062FC
	dc.l	CODE_C0632E
	dc.l	CODE_C0637A
	dc.l	CODE_C0632E
	dc.l	CODE_C06410
	dc.l	CODE_C0634B
	dc.l	CODE_C064D6
	dc.l	CODE_C06559
	dc.l	CODE_C06590
	dc.l	CODE_C065BA
	dc.l	CODE_C0634B
	dc.l	CODE_C065EB

; -- state 0 ------------------------------------------------------------------
CODE_C062FC:
	move.b	(W+$E1).w, d0
	bne	CODE_C0630C
	move.b	#$12, d0
	jsr	CODE_C030B7			; JSL
	addq.b	#1, (W+$E1).w
	move.b	#$78, d0
	move.b	d0, (W+$E4).w
CODE_C0630C:
	subq.b	#1, (W+$E4).w
	bne	CODE_C0632D
	jsr	CODE_C039A0
	clr.b	(W+$E3).w
	move.b	#$02, d0
	move.b	d0, (W+$E0).w
	clr.b	(W+$E1).w
	clr.b	(W+$E2).w
	move.b	#$04, d0
	jsr	CODE_C008E8			; JSL
	jsr	CODE_C06633
	moveq	#$05, d1
	moveq	#$01, d2
	jsr	CODE_C0394E
CODE_C0632D:
	rts

; -- states 1 / 3 -------------------------------------------------------------
CODE_C0632E:
	move.b	(W+$0BE8).w, d0
	beq	CODE_C0634A
	moveq	#$05, d1
	moveq	#$01, d2
	jsr	CODE_C039A6
	addq.b	#1, (W+$E3).w
	jsr	CODE_C06633
	addq.b	#1, (W+$E0).w
	addq.b	#1, (W+$E0).w
	moveq	#$05, d1
	moveq	#$01, d2
	jsr	CODE_C0394E
CODE_C0634A:
	rts

; -- states 5 / 10 ------------------------------------------------------------
CODE_C0634B:
	move.b	(W+$0BE9).w, d0
	bne	CODE_C06362
	move.b	(W+$0BE8).w, d0
	beq	CODE_C06361
	moveq	#$05, d1
	moveq	#$01, d2
	jsr	CODE_C039A6
	move.b	#$78, d0
	move.b	d0, (W+$0BE9).w
CODE_C06361:
	rts

CODE_C06362:
	subq.b	#1, (W+$0BE9).w
	bne	CODE_C06379
	addq.b	#1, (W+$E3).w
	jsr	CODE_C06633
	moveq	#$05, d1
	moveq	#$01, d2
	jsr	CODE_C0394E
	addq.b	#1, (W+$E0).w
	addq.b	#1, (W+$E0).w
	clr.b	(W+$E1).w
CODE_C06379:
	rts

; -- state 2 ------------------------------------------------------------------
CODE_C0637A:
	move.b	(W+$E1).w, d0
	bne	CODE_C06389
	addq.b	#1, (W+$E1).w
	move.b	#$F0, d0
	move.b	d0, (W+$E4).w
	move.b	#$33, d0
	move.b	d0, (W+$BD).w
CODE_C06389:
	move.b	(W+$BE).w, d0
	beq	CODE_C06399
	subq.b	#2, d0				; DEC : DEC
	move.b	d0, (W+$BE).w
	move.b	d0, (W+$BF).w
	move.b	d0, (W+$C0).w
CODE_C06399:
	move.b	(W+$AD).w, d0
	cmpi.b	#$0F, d0
	bne	CODE_C0640F
	move.b	(W+$E4).w, d0
	andi.b	#$03, d0
	bne	CODE_C063C8
	move.b	(W+$0BEF).w, d0
	cmpi.b	#$10, d0
	bhs	CODE_C063C8			; BCS
	addq.b	#1, d0				; INC
	move.b	d0, (W+$0BEF).w
	andi.w	#$00FF, d0			; REP #$20 : AND #$00FF
	STW	d0, (W+$B4).w
	cmpi.w	#$0018, d0
	bhs	CODE_C063C6			; BCS
	not.w	d0				; EOR #$FFFF : INC
	addq.w	#1, d0
	STW	d0, (W+$B0).w
CODE_C063C6:					; SEP #$20
CODE_C063C8:
	move.b	(W+$E4).w, d0
	andi.b	#$03, d0
	bne	CODE_C063E1
	jsr	CODE_C1083B			; JSL; returns Z (68k Z = SNES Z), X16 = object
	bne	CODE_C063E1
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	#$3A, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$05, d0
	move.b	d0, $0B(a0,d1.w)
CODE_C063E1:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	subq.b	#1, (W+$E4).w
	bne	CODE_C0640F
	move.b	#$06, d0
	move.b	d0, (W+$E0).w
	clr.b	(W+$E1).w
	moveq	#$05, d1
	moveq	#$01, d2
	jsr	CODE_C039A6
	addq.b	#1, (W+$E3).w
	move.b	#$04, d0
	jsr	CODE_C008E8			; JSL
	jsr	CODE_C06633
	moveq	#$05, d1
	moveq	#$01, d2
	jsr	CODE_C0394E
	move.b	#$A0, d0
	move.b	d0, (W+$F1).w
	jsr	CODE_C01625			; JSL
CODE_C0640F:
	rts

; -- gap entries (from ../MM7-Disasm, not run in the reference) ---------------
; state 7
CODE_C06559:
	move.b	(W+$E4).w, d0
	bne	CODE_C06567
	move.b	(W+$0BE8).w, d0
	beq	CODE_C0658F
	move.b	#$78, d0
	move.b	d0, (W+$E4).w
	rts

CODE_C06567:
	subq.b	#1, (W+$E4).w
	bne	CODE_C0658F
	moveq	#$05, d1
	moveq	#$01, d2
	jsr	CODE_C039A6
	addq.b	#1, (W+$E3).w
	jsr	CODE_C06633
	move.b	#$10, d0
	move.b	d0, (W+$E0).w
	clr.b	(W+$E1).w
	clr.b	(W+$E4).w
	moveq	#$05, d1
	moveq	#$01, d2
	jsr	CODE_C0394E
	move.b	#$A4, d0
	move.b	d0, (W+$F1).w
	jsr	CODE_C01625			; JSL
CODE_C0658F:
	rts

; state 8
CODE_C06590:
	move.b	(W+$0BE8).w, d0
	beq	CODE_C065B9
	move.b	#$12, d0
	move.b	d0, (W+$E0).w
	clr.b	(W+$E1).w
	clr.b	(W+$E4).w
	moveq	#$05, d1
	moveq	#$01, d2
	jsr	CODE_C039A6
	addq.b	#1, (W+$E3).w
	jsr	CODE_C06633
	moveq	#$05, d1
	moveq	#$01, d2
	jsr	CODE_C0394E
	move.b	#$A5, d0
	move.b	d0, (W+$F1).w
	jsr	CODE_C01625			; JSL
CODE_C065B9:
	rts

; state 9
CODE_C065BA:
	move.b	(W+$E4).w, d0
	bne	CODE_C065C7
	move.b	(W+$0BE8).w, d0
	beq	CODE_C065EA
	move.b	#$F0, d0
	move.b	d0, (W+$E4).w
CODE_C065C7:
	subq.b	#1, (W+$E4).w
	bne	CODE_C065EA
	move.b	#$14, d0
	move.b	d0, (W+$E0).w
	clr.b	(W+$E1).w
	moveq	#$05, d1
	moveq	#$01, d2
	jsr	CODE_C039A6
	addq.b	#1, (W+$E3).w
	jsr	CODE_C06633
	moveq	#$05, d1
	moveq	#$01, d2
	jsr	CODE_C0394E
	move.b	#$33, d0
	jsr	CODE_C030B7			; JSL
CODE_C065EA:
	rts

; state 11
CODE_C065EB:
	move.b	(W+$E1).w, d0
	bne	CODE_C065FB
	move.b	(W+$0BE8).w, d0
	beq	CODE_C06616
	addq.b	#1, (W+$E1).w
	move.b	#$3C, d0
	move.b	d0, (W+$E4).w
	rts

CODE_C065FB:
	subq.b	#1, (W+$E4).w
	bne	CODE_C06616
	move.b	#$04, d0
	move.b	d0, (W+$DF).w
	clr.b	(W+$E0).w
	clr.b	(W+$E1).w
	clr.b	(W+$E2).w
	moveq	#$03, d1
	moveq	#$01, d2
	jsr	CODE_C039A6
	jsr	CODE_C03D68
	jsr	CODE_C039EB
CODE_C06616:
	rts
