; ===========================================================================
; unit226.asm — Mega Man ladder states ($10, $12, $14) + ladder weapon helpers
; Ported from build/work_ladder/unit226.txt + unit227.txt (cov_ladder.bin).
; Labels: CODE_C11597..CODE_C1178A, CODE_C126F4..CODE_C12779, CODE_C132EC.
; D = $0C00 (player object, a5), A8, X8 unless noted.
; ===========================================================================

; -- CODE_C11597: player state $10 (on ladder) ------------------------------
CODE_C11597:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	bne	CODE_C115BF
	addq.b	#1, $03(a5)			; INC $03
	moveq	#$32, d1
	jsr	CODE_C125F0
	bcs	CODE_C115B7			; carry return
	moveq	#$2C, d1
	jsr	CODE_C12603
	bcs	CODE_C115B7			; carry return
	move.b	#$02, d0
	moveq	#0, d1
	move.b	$75(a5), d1			; LDX $75
	beq.s	CODE_C115B3
	move.b	#$04, d0
CODE_C115B3:
	jsr	CODE_C03C3C
CODE_C115B7:
	clr.w	$4C(a5)				; REP #$20 : STZ $4C
	clr.w	$58(a5)				; STZ $58 : SEP #$20
CODE_C115BF:
	move.b	$54(a5), d0
	cmpi.b	#$06, d0
	bne.s	CODE_C115D2
	move.b	(W+$0C80).w, d0
	beq.s	CODE_C115D0
	move.b	(W+$0C8A).w, d0
	subq.b	#1, d0				; DEC
	beq.s	CODE_C115D2
CODE_C115D0:
	clr.b	$53(a5)				; STZ $53
CODE_C115D2:
	bsr	CODE_C126F4
	bcs	CODE_C1162D			; carry return
	bsr	CODE_C12741
	bcs	CODE_C1162D			; carry return
	move.b	$74(a5), d0
	bne	CODE_C1162D
	move.b	(W+$0BC9).w, d0
	bne.s	CODE_C11602
	move.b	$76(a5), d0
	beq.s	CODE_C11602
	jsr	CODE_C13063
	move.b	#$0E, d0
	move.b	d0, $75(a5)
	move.b	#$04, d0
	jsr	CODE_C03C3C
	jsr	CODE_C12F41
	bcs.s	CODE_C1162D			; carry return
	move.b	#$01, d0
	move.b	d0, (W+$0BC9).w
	bra.s	CODE_C1162D

CODE_C11602:
	move.b	$45(a5), d0
	btst	#6, d0				; BIT #$40
	beq.s	CODE_C1162D
	jsr	CODE_C12EF7
	bmi.s	CODE_C1162D			; N-flag return
	move.b	(W+$0BC8).w, d0
	moveq	#0, d2
	move.b	(W+$0BC7).w, d2			; LDY $0BC7
	lea	DATA_809FBF, a0
	cmp.b	(a0,d2.w), d0			; CMP DATA_809FBF,y
	bhs.s	CODE_C1162D			; BCS
	jsr	CODE_C13063
	jsr	CODE_C12A59
	beq.s	CODE_C1162A			; Z-flag return
	move.b	#$04, d0
	jsr	CODE_C03C3C
	move.b	#$0E, d0
	move.b	d0, $75(a5)
CODE_C1162A:
	jsr	CODE_C12F41
CODE_C1162D:
	LDWB	$05(a5), $06(a5), d0		; REP #$21 : LDA $05 (odd)
	andi.w	#$FFF0, d0
	addq.w	#8, d0				; ADC #$0008 (C=0)
	STWB	d0, $05(a5), $06(a5)		; STA $05 : SEP #$20
	move.b	$75(a5), d0
	bne	CODE_C11695
	move.b	$41(a5), d0
	move.b	d0, d3
	andi.b	#$0C, d3			; BIT #$0C
	beq	CODE_C11695
	clr.b	$27(a5)				; STZ $27
	btst	#3, d0				; BIT #$08
	beq.s	CODE_C11666
	move.b	#$80, d0
	move.b	d0, $1A(a5)
	move.b	#$01, d0
	move.b	d0, $1B(a5)
	jsr	CODE_C10270
	move.b	#$08, d0
	move.b	d0, $28(a5)
	jsr	CODE_C106D4
	cmpi.b	#$0F, d0
	bne.s	CODE_C1167B
	bra	CODE_C132EC

CODE_C11666:
	move.b	#$80, d0
	move.b	d0, $1A(a5)
	move.b	#$FE, d0
	move.b	d0, $1B(a5)
	jsr	CODE_C10270
	move.b	$5A(a5), d0
	btst	#1, d0				; BIT #$02
	beq.s	CODE_C1167B
	jmp	CODE_C13293

CODE_C1167B:
	clr.b	$28(a5)				; STZ $28
	jsr	CODE_C106D4
	cmpi.b	#$0E, d0
	beq.s	CODE_C1168C
	cmpi.b	#$0F, d0
	beq.s	CODE_C1168C
CODE_C11689:
	jmp	CODE_C132C0

CODE_C1168C:
	jsr	CODE_C03C17
	move.b	#$01, d0
	move.b	d0, $49(a5)
	rts

CODE_C11695:
	clr.b	$27(a5)				; STZ $27
	clr.b	$28(a5)				; STZ $28
	jsr	CODE_C106D4
	tst.b	d0				; CMP #$00
	beq.s	CODE_C11689
	move.b	$75(a5), d0
	beq.s	CODE_C116AF
	subq.b	#1, $75(a5)			; DEC $75
	bne.s	CODE_C116AF
	move.b	#$17, d0
	jsr	CODE_C03C3C
CODE_C116AF:
	move.b	$45(a5), d0
	btst	#7, d0				; BIT #$80
	beq.s	CODE_C116B8
	jmp	CODE_C132C0

CODE_C116B8:
	move.b	#$01, d0
	move.b	d0, $49(a5)
	rts

; -- CODE_C116BD: player state $12 (climbing off top of ladder) -------------
CODE_C116BD:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C116C2_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C116C2_68k:
	dc.l	CODE_C116C8, CODE_C116D7, CODE_C116EC

CODE_C116C8:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	clr.b	$75(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
	bsr.s	CODE_C11710
CODE_C116D7:
	subq.b	#1, $56(a5)			; DEC $56
	bne.s	CODE_C116E9
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$06, d0
	move.b	d0, $56(a5)
	move.b	#$18, d0
	jsr	CODE_C03C3C
CODE_C116E9:
	bra	CODE_C11750

CODE_C116EC:
	subq.b	#1, $56(a5)			; DEC $56
	bne.s	CODE_C1170D
	move.b	#$00, d0
	jsr	CODE_C03C3C
CODE_C116F6:
	LDW	$08(a5), d0			; REP #$20 : LDA $08
	subi.w	#$000F, d0			; SEC : SBC #$000F
	STW	d0, $08(a5)			; STA $08
	STWB	d0, $21(a5), $22(a5)		; STA $21 (odd) : SEP #$20
	move.b	#$FF, d0
	move.b	d0, $1B(a5)
	jmp	CODE_C13293

CODE_C1170D:
	bra	CODE_C11750

CODE_C11710:
	LDW	$08(a5), d0			; REP #$21 : LDA $08
	andi.w	#$FFF0, d0
	STW	d0, $08(a5)
	clr.w	$4C(a5)				; STZ $4C
	clr.w	$58(a5)				; STZ $58 : SEP #$20
	move.b	#$06, d0
	move.b	d0, $56(a5)
	rts

; -- CODE_C11724: player state $14 (climbing onto top of ladder) ------------
CODE_C11724:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C11729_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C11729_68k:
	dc.l	CODE_C1172F, CODE_C1173E, CODE_C11769

CODE_C1172F:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	clr.b	$75(a5)
	move.b	#$18, d0
	jsr	CODE_C03C3C
	bsr	CODE_C1178A
CODE_C1173E:
	subq.b	#1, $56(a5)			; DEC $56
	bne.s	CODE_C11750
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$06, d0
	move.b	d0, $56(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
CODE_C11750:
	move.b	$45(a5), d0
	btst	#7, d0				; BIT #$80
	beq.s	CODE_C11764
	LDW	$08(a5), d0			; REP #$21 : LDA $08
	addq.w	#8, d0				; ADC #$0008 (C=0)
	STW	d0, $08(a5)			; STA $08 : SEP #$20
	jmp	CODE_C132C0

CODE_C11764:
	move.b	#$01, d0
	move.b	d0, $49(a5)
CODE_C11768:
	rts

CODE_C11769:
	subq.b	#1, $56(a5)			; DEC $56
	bne.s	CODE_C11750
	move.b	#$02, d0
	jsr	CODE_C03C3C
CODE_C11773:
	LDW	$08(a5), d0			; REP #$21 : LDA $08
	addq.w	#8, d0				; ADC #$0008 (C=0)
	STW	d0, $08(a5)			; STA $08 : SEP #$20
	jsr	CODE_C132E3
	move.b	$45(a5), d0
	btst	#7, d0				; BIT #$80
	beq.s	CODE_C11768
	jmp	CODE_C132C0

CODE_C1178A:
	LDWB	$05(a5), $06(a5), d0		; REP #$21 : LDA $05 (odd)
	andi.w	#$FFF0, d0
	addq.w	#8, d0				; ADC #$0008 (C=0)
	STWB	d0, $05(a5), $06(a5)
	LDW	$08(a5), d0
	addi.w	#$0013, d0			; CLC : ADC #$0013
	andi.w	#$FFF0, d0
	STW	d0, $08(a5)
	clr.w	$4C(a5)				; STZ $4C
	clr.w	$58(a5)				; STZ $58 : SEP #$20
	move.b	#$06, d0
	move.b	d0, $56(a5)
	rts

; -- CODE_C126F4: special weapon on ladder (weapons $03/$04/$08) ------------
CODE_C126F4:
	move.b	$74(a5), d0
	bne.s	CODE_C1273F
	move.b	(W+$0BC7).w, d0
	cmpi.b	#$08, d0
	beq.s	CODE_C12707
	cmpi.b	#$03, d0
	beq.s	CODE_C12707
	cmpi.b	#$04, d0
	bne.s	CODE_C1273F
CODE_C12707:
	move.b	$75(a5), d0
	bne.s	CODE_C1272E
	move.b	$45(a5), d0
	btst	#6, d0				; BIT #$40
	beq.s	CODE_C1273D
	jsr	CODE_C13063
	jsr	CODE_C12EF7
	bmi.s	CODE_C1273D			; N-flag return
	move.b	(W+$0BC8).w, d0
	moveq	#0, d2
	move.b	(W+$0BC7).w, d2			; LDY $0BC7
	lea	DATA_809FBF, a0
	cmp.b	(a0,d2.w), d0			; CMP DATA_809FBF,y
	bhs.s	CODE_C1273D			; BCS
	move.b	#$12, d0
	move.b	d0, $75(a5)
	move.b	#$32, d0
	jsr	CODE_C03C3C
CODE_C1272E:
	move.b	$17(a5), d0
	andi.b	#$70, d0
	cmpi.b	#$20, d0
	bne.s	CODE_C12739
	jsr	CODE_C12F41
CODE_C12739:
	jsr	CODE_C03C17
CODE_C1273D:
	ori	#$11, ccr			; SEC
	rts

CODE_C1273F:
	andi	#$EE, ccr			; CLC
	rts

; -- CODE_C12741: special weapon on ladder (weapon $05) ---------------------
CODE_C12741:
	move.b	$74(a5), d0
	bne.s	CODE_C12779
	move.b	(W+$0BC7).w, d0
	cmpi.b	#$05, d0
	bne.s	CODE_C12779
	move.b	$75(a5), d0
	bne.s	CODE_C12768
	move.b	$45(a5), d0
	btst	#6, d0				; BIT #$40
	beq.s	CODE_C12777
	jsr	CODE_C13063
	jsr	CODE_C12EF7
	bmi.s	CODE_C12777			; N-flag return
	move.b	#$12, d0
	move.b	d0, $75(a5)
	move.b	#$2C, d0
	jsr	CODE_C03C3C
CODE_C12768:
	move.b	$17(a5), d0
	andi.b	#$70, d0
	cmpi.b	#$10, d0
	bne.s	CODE_C12773
	jsr	CODE_C12F41
CODE_C12773:
	jsr	CODE_C03C17
CODE_C12777:
	ori	#$11, ccr			; SEC
	rts

CODE_C12779:
	andi	#$EE, ccr			; CLC
	rts

; -- CODE_C132EC: enter state $12 (climb off top of ladder) -----------------
CODE_C132EC:
	move.b	#$12, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	clr.b	$29(a5)
	rts
