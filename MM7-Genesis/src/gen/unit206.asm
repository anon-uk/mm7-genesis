; ---------------------------------------------------------------------------
; unit206: Boss/enemy AI states (CODE_C2E5B9..CODE_C2EB90).
; D = $19C0 (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C2E5B9:
	jsr	CODE_C2EC5E
	move.b	$13(a5), d0
	cmpi.b	#$16, d0
	beq.s	CODE_C2E5B9_1
	jmp	CODE_C2E5B8
CODE_C2E5B9_1:
	move.b	$16(a5), d0
	subq.b	#1, d0
	beq.s	CODE_C2E5B9_2
	jmp	CODE_C2E5B8
CODE_C2E5B9_2:
	move.b	#$01, d0
	move.b	d0, $3A(a5)
	move.b	$3B(a5), d0
	cmpi.b	#$02, d0
	bne.s	CODE_C2E5D3
	bra.s	CODE_C2E5D6

CODE_C2E5D3:
	jsr	CODE_C2EC98
CODE_C2E5D6:
	move.b	#$0A, d0
	move.b	d0, $03(a5)
	rts

CODE_C2E5DB:
	jsr	CODE_C2EC5E
	bsr	CODE_C2EB90
	bne.s	CODE_C2E5F1
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$40, d0
	move.b	d0, $34(a5)
	move.b	#$0C, d0
	move.b	d0, $03(a5)
CODE_C2E5F1:
	rts

CODE_C2E5F2:
	jsr	CODE_C2EC5E
	move.b	$3B(a5), d0
	bne.s	CODE_C2E5FD
	move.b	#$0E, d0
	move.b	d0, $03(a5)
CODE_C2E5FD:
	subq.b	#1, $34(a5)
	bne.s	CODE_C2E609
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$30, d0
	move.b	d0, $34(a5)
CODE_C2E609:
	rts

CODE_C2E735:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2E73A_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C2E73A_68k:
	dc.l	CODE_C2E74C
	dc.l	CODE_C2E76C
	dc.l	CODE_C2E79E
	dc.l	CODE_C2E7E1
	dc.l	CODE_C2E80E
	dc.l	CODE_C2E84D
	dc.l	CODE_C2E8EB
	dc.l	CODE_C2E902
	dc.l	CODE_C2E919

CODE_C2E74C:
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.w	#$0100, d0			; REP #$20 : LDA #$0100
	STW	d0, $1A(a5)
	clr.w	$18(a5)				; STZ $18
	clr.b	$1D(a5)				; STZ $1D (odd)
	clr.b	$1E(a5)
	move.b	#$20, d0			; SEP #$20
	move.b	d0, $1C(a5)
	move.b	#$02, d0
	move.b	d0, $03(a5)
	jsr	CODE_C30163
	rts

CODE_C2E76C:
	jsr	CODE_C102BD
	LDWB	$37(a5), $38(a5), d0		; REP #$21 : LDA $37 (odd)
	addi.w	#$FF8E, d0
	STW	d0, (W+$0000).w
	LDW	$08(a5), d3			; CMP $08 : BCC
	cmp.w	d3, d0
	blo.s	CODE_C2E78B
	LDW	(W+$0000).w, d0
	STW	d0, $08(a5)
	moveq	#$04, d1
	move.b	d1, $03(a5)
	moveq	#$30, d1
	move.b	d1, $34(a5)
CODE_C2E78B:
	LDW	$1A(a5), d0
	cmpi.w	#$0400, d0			; CMP #$0400 : BMI
	bmi.s	CODE_C2E797
	move.w	#$0400, d0
	STW	d0, $1A(a5)
CODE_C2E797:
	jsr	CODE_C30163			; SEP #$20
	rts

CODE_C2E79E:
	jsr	CODE_C2ED1E
	move.b	$34(a5), d0
	cmpi.b	#$28, d0			; CMP #$28 : BPL
	bpl.s	CODE_C2E7B2
	cmpi.b	#$08, d0			; CMP #$08 : BMI
	bmi.s	CODE_C2E7B2
	andi.b	#$04, d0
	beq.s	CODE_C2E7B2
	jsr	CODE_C2ECF2
CODE_C2E7B2:
	subq.b	#1, $34(a5)
	bne.s	CODE_C2E7DC
	LDW	(W+$1DC8).w, d0			; REP #$21 : LDA $1DC8
	addi.w	#$FFE0, d0
	STW	d0, (W+$0002).w
	LDWB	$05(a5), $06(a5), d0		; LDA $05 (odd)
	STW	d0, (W+$0000).w
	move.b	#$10, d0			; SEP #$20
	move.b	d0, (W+$0004).w
	clr.b	(W+$0006).w
	move.b	#$04, d0
	move.b	d0, (W+$0008).w
	jsr	CODE_C2EBB4
	move.b	#$06, d0
	move.b	d0, $03(a5)
CODE_C2E7DC:
	jsr	CODE_C30163
	rts

CODE_C2E7E1:
	move.b	$35(a5), d0
	beq.s	CODE_C2E809
	move.b	#$06, d0
	move.b	d0, $36(a5)
	move.b	#$06, d0
	move.b	d0, (W+$0008).w
	clr.w	(W+$000A).w			; REP #$20 : STZ $000A
	clr.w	(W+$000C).w			; STZ $000C : SEP #$20
	jsr	CODE_C2EC2D
	move.b	#$07, d0
	jsr	CODE_C03C3C
	clr.b	$30(a5)
	clr.b	$3E(a5)
	move.b	#$08, d0
	move.b	d0, $03(a5)
CODE_C2E809:
	jsr	CODE_C30163
	rts

CODE_C2E80E:
	jsr	CODE_C30163
	bsr	CODE_C2EB90
	bne.s	CODE_C2E809
	subq.b	#1, $36(a5)
	beq.s	CODE_C2E83A
	move.b	$36(a5), d0
	andi.b	#$01, d0
	bne.s	CODE_C2E833
	move.b	#$06, d0
	move.b	d0, (W+$0008).w
	clr.w	(W+$000A).w			; REP #$20 : STZ $000A
	clr.w	(W+$000C).w			; STZ $000C : SEP #$20
	jsr	CODE_C2EC2D
CODE_C2E833:
	move.b	#$07, d0
	jsr	CODE_C03C3C
	rts

CODE_C2E83A:
	move.b	#$05, d0
	move.b	d0, $30(a5)
	move.b	#$0A, d0
	move.b	d0, $03(a5)
	move.b	#$06, d0
	jsr	CODE_C03C3C
	move.b	#$08, d0
	move.b	d0, $34(a5)
CODE_C2E84C:
	rts

CODE_C2E84D:
	subq.b	#1, $34(a5)
	bne.s	CODE_C2E84C
	LDW	$08(a5), d0			; REP #$21 : LDA $08
	addi.w	#$0020, d0
	STW	d0, $08(a5)
	jsr	CODE_C30000			; SEP #$20
	cmpi.b	#$08, d0
	beq.s	CODE_C2E8A8
	cmpi.b	#$10, d0
	beq.s	CODE_C2E8A8
	cmpi.b	#$18, d0
	beq.s	CODE_C2E8A8
	cmpi.b	#$10, d0
	bpl.s	CODE_C2E88D
	cmpi.b	#$08, d0
	bpl.s	CODE_C2E878
	move.b	#$08, d0
	bra.s	CODE_C2E8A8

CODE_C2E878:
	cmpi.b	#$0F, d0
	bne.s	CODE_C2E880
	move.b	#$10, d0
	bra.s	CODE_C2E8A8

CODE_C2E880:
	move.b	d0, (W+$0004).w
	andi.b	#$01, d0
	beq.s	CODE_C2E8AB
	move.b	(W+$0004).w, d0
	addq.b	#1, d0
	bra.s	CODE_C2E8A8

CODE_C2E88D:
	cmpi.b	#$19, d0
	bmi.s	CODE_C2E895
	move.b	#$18, d0
	bra.s	CODE_C2E8A8

CODE_C2E895:
	cmpi.b	#$11, d0
	bne.s	CODE_C2E89D
	move.b	#$10, d0
	bra.s	CODE_C2E8A8

CODE_C2E89D:
	move.b	d0, (W+$0004).w
	andi.b	#$01, d0
	beq.s	CODE_C2E8AB
	move.b	(W+$0004).w, d0
	subq.b	#1, d0
CODE_C2E8A8:
	move.b	d0, (W+$0004).w
CODE_C2E8AB:
	move.b	#$01, d0
	move.b	d0, (W+$0006).w
	LDW	$08(a5), d0			; REP #$21 : LDA $08
	STW	d0, (W+$0002).w
	LDW	$08(a5), d0
	addi.w	#$FFE0, d0
	STW	d0, $08(a5)
	LDWB	$05(a5), $06(a5), d0		; LDA $05 (odd)
	STW	d0, (W+$0000).w
	move.b	#$08, d0			; SEP #$20
	move.b	d0, (W+$0008).w
	jsr	CODE_C2EBB4
	move.b	#$08, d0
	move.b	d0, (W+$0008).w
	clr.w	(W+$000A).w			; REP #$20 : STZ $000A
	move.w	#$0022, d0
	STW	d0, (W+$000C).w			; STA $000C : SEP #$20
	jsr	CODE_C2EC2D
	move.b	#$0C, d0
	move.b	d0, $03(a5)
	move.b	#$10, d0
	move.b	d0, $34(a5)
	rts

CODE_C2E8EB:
	subq.b	#1, $34(a5)
	bne.s	CODE_C2E901
	move.b	#$0E, d0
	move.b	d0, $03(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$00, d0
	move.b	d0, $1A(a5)
	move.b	#$FE, d0
	move.b	d0, $1B(a5)
CODE_C2E901:
	rts

CODE_C2E902:
	jsr	CODE_C10270
	move.b	#$27, d0
	move.b	d0, $28(a5)
	move.b	#$00, d0
	jsr	CODE_C106AD
	cmpi.b	#$00, d0
	beq.s	CODE_C2E918
	move.b	#$10, d0
	move.b	d0, $03(a5)
CODE_C2E918:
	rts

CODE_C2E919:
	move.b	#$04, d0
	move.b	d0, $33(a5)
	jmp	CODE_C2EB9D

CODE_C2EB90:
	move.b	$17(a5), d0
	bmi.s	CODE_C2EB90_1
	jmp	CODE_C2EB9A
CODE_C2EB90_1:
	move.b	$16(a5), d0
	subq.b	#1, d0
	beq.s	CODE_C2EB90_2
	jmp	CODE_C2EB9A
CODE_C2EB90_2:
	rts
