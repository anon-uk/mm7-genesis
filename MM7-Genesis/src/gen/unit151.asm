; ---------------------------------------------------------------------------
; unit151: routines reached by the broader intro-stage coverage (ref/cov_m2.bin,
; build/work2/unit152-153.txt): player states, item/energy objects, meters.
; D = object (a5), A8 X8 unless noted. CODE_C162B9 (third DATA_C16251 entry) was
; never reached and stays a stub.
; ---------------------------------------------------------------------------

; -- CODE_C06845 (D=1DC0) -----------------------------------------------------
CODE_C06845:
	move.b	(W+$00AD).w, d0			; LDA.w $00AD : BPL
	bpl.s	CODE_C0684C
	addq.b	#1, $45(a5)			; INC $45
CODE_C0684C:
	rts

; -- CODE_C1154D: player state $0E -------------------------------------------
CODE_C1154D:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	bne.s	CODE_C11560
	addq.b	#1, $03(a5)			; INC $03
	move.b	#$15, d0
	jsr	CODE_C03C3C
	move.b	#$05, d0
	move.b	d0, $61(a5)
	jsr	CODE_C12ACD
CODE_C11560:
	jsr	CODE_C12ADE
	jsr	CODE_C1284C
	jsr	CODE_C10257
	jsr	CODE_C1291C
	move.b	$45(a5), d0
	btst	#7, d0				; BIT #$80
	beq.s	CODE_C11584
	move.b	$41(a5), d0
	btst	#2, d0				; BIT #$04
	bne.s	CODE_C1157C
	jmp	CODE_C132B7

CODE_C1157C:
	jsr	CODE_C12BD5
	bcs.s	CODE_C11584
	jmp	CODE_C132DD

CODE_C11584:
	jsr	CODE_C13063
	beq.s	CODE_C1158C
	jmp	CODE_C132A5

CODE_C1158C:
	subq.b	#1, $61(a5)			; DEC $61
	bne.s	CODE_C11593
	jmp	CODE_C13293

CODE_C11593:
	jsr	CODE_C1326E
	rts

; -- CODE_C132DD: like CODE_C132D2 with $62 = $80 ----------------------------
CODE_C132DD:
	move.b	#$80, d0
	move.b	d0, $62(a5)
	bra	CODE_C132D4

; -- CODE_C11895 / CODE_C118AA: DATA_C1188D states ----------------------------
CODE_C11895:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$07, d0
	jsr	CODE_C03C3C
CODE_C1189F:
	move.b	#$28, d0
	move.b	d0, $61(a5)
	move.b	#$01, d0
	move.b	d0, (W+$0BCB).w
	move.b	d0, $0E(a5)
CODE_C118AA:
	move.b	$61(a5), d0
	cmpi.b	#$0A, d0
	bne.s	CODE_C118BB
	move.b	#$0D, d0
	jsr	CODE_C03205
	move.b	#$08, d0
	jsr	CODE_C12A95
CODE_C118BB:
	subq.b	#1, $61(a5)			; DEC $61
	bne.s	CODE_C118CC
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$38, d0
	move.b	d0, $61(a5)
	move.b	#$88, d0
	jmp	CODE_C12A95

CODE_C118CC:
	jsr	CODE_C03C17
	rts

; -- CODE_C12A95: spawn (A & $7F) objects of type 5 at the player -------------
CODE_C12A95:
	andi.w	#$00FF, d0			; REP #$20 : AND #$00FF : STA $70
	move.b	d0, $70(a5)
	clr.b	$71(a5)
CODE_C12A9C:
	jsr	CODE_C1083B			; Z = found, X16 = object
	bne.s	CODE_C12ACA
	lea	(W).w, a0
	move.b	#$01, (a0,d1.w)			; STA.w $0000,x
	move.b	#$05, $0A(a0,d1.w)
	move.b	$70(a5), d0			; LDA $70 : DEC : STA $000B,x
	subq.b	#1, d0
	move.b	d0, $0B(a0,d1.w)
	move.b	$05(a5), $05(a0,d1.w)		; REP #$21 : LDA $05 : STA $0005,x
	move.b	$06(a5), $06(a0,d1.w)
	move.b	$09(a5), d0			; LDA $08 : SBC #$0007 (carry 0: - 8)
	lsl.w	#8, d0
	move.b	$08(a5), d0
	subq.w	#8, d0
	move.b	d0, $08(a0,d1.w)
	lsr.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	move.b	$71(a5), d0			; DEC $70 (16)
	lsl.w	#8, d0
	move.b	$70(a5), d0
	subq.w	#1, d0
	move.b	d0, $70(a5)
	move.w	d0, d3
	lsr.w	#8, d3
	move.b	d3, $71(a5)
	andi.w	#$007F, d0			; LDA $70 : AND #$007F : BNE
	bne.s	CODE_C12A9C
CODE_C12ACA:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C1624C: object, dispatch on $01 -------------------------------------
CODE_C1624C:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01 : JMP (DATA_C16251,x)
	add.w	d1, d1
	lea	DATA_C16251_68k, a0
	movea.l	(a0,d1.w), a0
	moveq	#0, d1
	move.b	$01(a5), d1
	jmp	(a0)

DATA_C16251_68k:
	dc.l	CODE_C16257
	dc.l	CODE_C16284
	dc.l	CODE_C162B9

CODE_C16257:
	move.b	$02(a5), d0
	bne.s	CODE_C16273
	addq.b	#1, $02(a5)			; INC $02
	ori.b	#$02, $14(a5)			; LDA #$02 : TSB $14
	move.b	#$10, $12(a5)
	move.b	#$20, $15(a5)
	move.b	#$06, $0F(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
CODE_C16273:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	move.b	$17(a5), d0			; LDA $17 : BPL
	bpl.s	CODE_C16283
	jsr	CODE_C108EF
CODE_C16283:
	rts

CODE_C16284:
	move.b	$02(a5), d0
	bne.s	CODE_C162B2
	addq.b	#1, $02(a5)
	ori.b	#$06, $14(a5)			; LDA #$06 : TSB $14
	move.b	#$09, $12(a5)
	clr.b	$15(a5)
	move.b	#$02, $0F(a5)
	move.b	#$16, d0
	jsr	CODE_C03C3C
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDX $0B
	lea	(DATA_80A6CE).l, a0
	move.b	(a0,d1.w), $1C(a5)
	lea	(DATA_80A6D1).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $1A(a5)
	clr.b	$1B(a5)
	clr.b	$18(a5)
	clr.b	$19(a5)
CODE_C162B2:
	jsr	CODE_C102A9
	jmp	CODE_C16273

; -- CODE_C254E9: energy refill tick ------------------------------------------
CODE_C254E9:
	subq.b	#1, $33(a5)			; DEC $33
	bne.s	CODE_C25510
	move.b	$32(a5), d0
	beq.s	CODE_C25509
	move.b	(W+$0C2E).w, d0			; LDA $0C2E : INC : CMP #$1D : BCS
	addq.b	#1, d0
	cmpi.b	#$1D, d0
	bhs.s	CODE_C25509
	move.b	d0, (W+$0C2E).w
	move.b	#$04, d0
	move.b	d0, $33(a5)
	subq.b	#1, $32(a5)			; DEC $32
	move.b	#$10, d0
	jsr	CODE_C03205
	rts

CODE_C25509:
	jsr	CODE_C2571A
	jsr	CODE_C108EF
CODE_C25510:
	rts

; -- CODE_C256F6 / CODE_C2571A: pause / resume counters -----------------------
CODE_C256F6:
	addq.b	#1, (W+$0BBF).w
	addq.b	#1, (W+$0BC0).w
	addq.b	#1, (W+$0BC1).w
	addq.b	#1, (W+$0BC2).w
	addq.b	#1, (W+$0BC3).w
	addq.b	#1, (W+$0BC4).w
	addq.b	#1, (W+$0BC5).w
	addq.b	#1, (W+$0BC6).w
	addq.b	#1, (W+$0BD8).w
	move.b	#$80, d0
	move.b	d0, $00(a5)			; STA $00
	jsr	CODE_C30F12
	rts

CODE_C2571A:
	subq.b	#1, (W+$0BBF).w
	subq.b	#1, (W+$0BC0).w
	subq.b	#1, (W+$0BC1).w
	subq.b	#1, (W+$0BC2).w
	subq.b	#1, (W+$0BC3).w
	subq.b	#1, (W+$0BC4).w
	subq.b	#1, (W+$0BC5).w
	subq.b	#1, (W+$0BC6).w
	subq.b	#1, (W+$0BD8).w
	jsr	CODE_C30EE7
	rts

; -- CODE_C30F12: put the player in state $1E (PHP/PLP keep the caller's flags)
CODE_C30F12:
	move.w	sr, -(sp)			; PHP
	move.b	#$45, d0
	jsr	CODE_C30FBA
	bcs.s	CODE_C30F33
	move.b	(W+$0C02).w, d0
	cmpi.b	#$1E, d0
	beq.s	CODE_C30F33
	cmpi.b	#$1A, d0
	beq.s	CODE_C30F2E
	cmpi.b	#$30, d0
	beq.s	CODE_C30F2E
	move.b	d0, (W+$0C4A).w
CODE_C30F2E:
	move.b	#$1E, d0
	move.b	d0, (W+$0C02).w
CODE_C30F33:
	move.w	(sp)+, ccr			; PLP
	rts

; -- CODE_C39290: object state 1 (DATA_C39xxx) --------------------------------
CODE_C39290:
	move.b	$01(a5), d0
	bne	CODE_C392D4
	addq.b	#1, $01(a5)			; INC $01
	move.b	#$09, $12(a5)
	clr.b	$15(a5)
	move.b	#$15, d0
	jsr	CODE_C03C3C
	move.b	#$02, $0F(a5)
	move.b	#$36, $14(a5)
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDA $0B : ASL x4 : TAX (X8)
	lsl.b	#4, d1
	tst.b	$0B(a5)				; REP #$21 : LDA $0A (16) : BMI = bit 7 of $0B
	bmi.s	CODE_C392C8
	addq.b	#8, d1				; TXA : ADC #$0008 : TAX (X8)
	lea	(DATA_80E813).l, a0
	bra.s	CODE_C392CC
CODE_C392C8:
	lea	(DATA_80E893).l, a0
CODE_C392CC:
	move.b	(a0,d1.w), $18(a5)		; LDA table,x : STA $18 (16)
	move.b	1(a0,d1.w), $19(a5)
	move.b	2(a0,d1.w), $1A(a5)		; LDA table+2,x : STA $1A (16)
	move.b	3(a0,d1.w), $1B(a5)
CODE_C392D2:
CODE_C392D4:
	jsr	CODE_C03C17
	jsr	CODE_C102CD
	jsr	CODE_C03C9E
	move.b	$0E(a5), d0
	bne.s	CODE_C392E8
	jsr	CODE_C108EF
CODE_C392E8:
	rts
