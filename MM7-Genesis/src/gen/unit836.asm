; ---------------------------------------------------------------------------
; unit836: Bank $D8 object code CODE_D8A620..CODE_D8A9F2 (round-2 stubs)
;          jump-table targets of CODE_D8A564 / CODE_D8A7E2 / CODE_D8A947 /
;          CODE_D8A999.
; D = object slot (a5), DB = $80, A8 X8 unless noted.
; Helper CODE_D8AB24 (defined in unit837) returns d0.b = parent's $37 byte;
; callers here test N/V on d0 (BPL -> tst.b/bpl, BVS -> btst #6).
; ---------------------------------------------------------------------------

CODE_D8A620:
	move.b	$03(a5), d0
	bne	CODE_D8A652
	move.b	#$05, d0
	jsr	CODE_D8AAC7
	move.w	#$BC45, d0			; REP #$20 : LDA #DATA_80BC45 : STA $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	jsr	CODE_C03C17			; SEP #$20
	jsr	CODE_C03A99
	btst	#6, $17(a5)			; BIT $17 : BVS
	bne	CODE_D8A63F
	rts

CODE_D8A63F:
	move.b	#$10, d0
	move.b	d0, $32(a5)
	move.b	#$0E, d0
	move.b	d0, $30(a5)
	jsr	CODE_C1023D
	andi.b	#$01, d0
	addq.b	#1, d0				; INC A
	move.b	d0, $39(a5)
	addq.b	#1, $03(a5)
CODE_D8A652:
	bmi	CODE_D8A67A			; N from LDA $03 / INC $03
	subq.b	#1, $32(a5)
	bne	CODE_D8A679
	move.b	#$40, d0
	move.b	d0, $32(a5)
	move.w	#$FFC4, d0			; REP #$20
	STW	d0, (W+$0000).w
	move.w	#$FFFC, d0
	STW	d0, (W+$0002).w
	move.b	#$00, d0			; SEP #$20
	jsr	CODE_D8AB70
	subq.b	#1, $39(a5)
	bne	CODE_D8A679
	move.b	#$80, d0
	move.b	d0, $03(a5)
CODE_D8A679:
	rts

CODE_D8A67A:
	jsr	CODE_C03C17
	btst	#7, $17(a5)			; BIT $17 : BPL
	beq	CODE_D8A685
	jsr	CODE_D8ABA3
CODE_D8A685:
	rts

CODE_D8A686:
	move.b	$03(a5), d0
	bne	CODE_D8A6AB
	move.w	#$0100, d0			; REP #$20
	STW	d0, $1A(a5)
	clr.w	$18(a5)
	clr.b	$35(a5)				; SEP #$20
	move.b	#$32, d0
	jsr	CODE_C031DA
	move.b	#$20, d0
	move.b	d0, $32(a5)
	move.b	#$14, d0
	move.b	d0, $39(a5)
	move.b	#$D0, d0
	move.b	d0, $37(a5)
	addq.b	#1, $03(a5)
CODE_D8A6AB:
	move.b	$32(a5), d0
	bne	CODE_D8A6BA
	jsr	CODE_C102CD
	subq.b	#1, $39(a5)
	bne	CODE_D8A6BC
	jsr	CODE_D8ABA3
CODE_D8A6BA:
	subq.b	#1, $32(a5)
CODE_D8A6BC:
	rts

CODE_D8A6BD:
	move.b	$03(a5), d0
	bne	CODE_D8A6E2
	move.w	#$0400, d0			; REP #$20
	STW	d0, $1A(a5)
	clr.w	$18(a5)
	move.b	#$40, d0			; SEP #$20
	move.b	d0, $32(a5)
	move.b	#$32, d0
	jsr	CODE_C031DA
	move.b	#$C0, d0
	move.b	d0, $37(a5)
	clr.b	$25(a5)
	move.b	#$80, d0
	move.b	d0, $38(a5)
	addq.b	#1, $03(a5)
CODE_D8A6E2:
	move.b	$32(a5), d0
	bne	CODE_D8A708
	move.b	#$D0, d0
	move.b	d0, $37(a5)
	jsr	CODE_C102CD
	LDW	(W+$1DC8).w, d0			; REP #$20 : LDA $1DC8
	subi.w	#$0040, d0			; SEC : SBC #$0040
	LDW	$08(a5), d3
	cmp.w	d3, d0				; CMP $08
	blo	CODE_D8A714			; SEP #$20 : BCC
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	move.b	$38(a5), d0
	bne	CODE_D8A714
	jsr	CODE_D8ABA3
CODE_D8A708:
	subq.b	#1, $32(a5)
	move.b	$32(a5), d0
	cmpi.b	#$20, d0
	bne	CODE_D8A714
	move.b	#$D0, d0
	move.b	d0, $37(a5)
CODE_D8A714:
	rts

CODE_D8A715:
	move.b	$03(a5), d0
	bne	CODE_D8A734
	move.w	#$FFE0, d0			; REP #$20 : LDA #$FFE0 : STA $1D (odd)
	move.b	d0, $1D(a5)
	ror.w	#8, d0
	move.b	d0, $1E(a5)
	ror.w	#8, d0
	clr.w	$1A(a5)
	clr.w	$18(a5)
	clr.b	$1C(a5)				; SEP #$20
	move.b	#$32, d0
	jsr	CODE_C031DA
	move.b	#$D1, d0
	move.b	d0, $37(a5)
	addq.b	#1, $03(a5)
CODE_D8A734:
	jsr	CODE_C1028F
	move.b	$19(a5), d0
	cmpi.b	#$04, d0
	bne	CODE_D8A742
	clr.b	$1D(a5)
	clr.b	$1E(a5)
CODE_D8A742:
	jsr	CODE_C10301
	move.b	$25(a5), d0
	andi.b	#$04, d0
	beq	CODE_D8A75D
	move.b	#$20, d0
	moveq	#4, d1				; LDX #$04
	jsr	CODE_C0266F
	move.b	#$31, d0
	jsr	CODE_C031DA
	jsr	CODE_D8ABA3
CODE_D8A75D:
	rts

CODE_D8A75E:
	move.b	$03(a5), d0
	bne	CODE_D8A771
	move.w	#$0280, d0			; REP #$20
	STW	d0, $18(a5)
	move.b	#$D0, d0			; SEP #$20
	move.b	d0, $37(a5)
	addq.b	#1, $03(a5)
CODE_D8A771:
	jsr	CODE_C102CD
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0	; REP #$21 : LDA $1DC5 (odd)
	addi.w	#$00B0, d0			; ADC #$00B0 (carry cleared by REP #$21)
	LDWB	$05(a5), $06(a5), d3
	cmp.w	d3, d0				; CMP $05
	bhs	CODE_D8A7A2			; SEP #$20 : BCS
	jsr	CODE_C1023D
	andi.b	#$01, d0
	beq	CODE_D8A79F
	addq.b	#1, $35(a5)
	move.b	$35(a5), d0
	cmpi.b	#$04, d0
	bhs	CODE_D8A79F			; BCS
	subq.b	#1, $3B(a5)
	subq.b	#1, $3B(a5)
	move.b	#$0A, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	bra	CODE_D8A7A2
CODE_D8A79F:
	jsr	CODE_D8ABA3
CODE_D8A7A2:
	rts

CODE_D8A7A3:
	move.b	$03(a5), d0
	bne	CODE_D8A7BC
	clr.w	$18(a5)				; REP #$20 : STZ $18
	move.w	#$FC80, d0
	STW	d0, $1A(a5)
	addq.b	#1, $29(a5)			; SEP #$20
	move.b	#$32, d0
	jsr	CODE_C031DA
	addq.b	#1, $03(a5)
CODE_D8A7BC:
	jsr	CODE_C10270
	jsr	CODE_C10301
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_D8A7E1
	jsr	CODE_D8ABA3
	clr.b	$29(a5)
	move.b	#$20, d0
	moveq	#2, d1				; LDX #$02
	jsr	CODE_C0265B
	move.b	#$31, d0
	jsr	CODE_C031DA
	move.b	#$C0, d0
	move.b	d0, $37(a5)
CODE_D8A7E1:
	rts

CODE_D8A801:
	move.b	$03(a5), d0
	bne	CODE_D8A80C
	move.b	#$0B, d0
	jsr	CODE_D8AAC7
	addq.b	#1, $03(a5)
CODE_D8A80C:
	moveq	#0, d1				; REP #$10 : LDX $34
	LDW	$34(a5), d1
	lea	(W).w, a0
	move.b	$38(a0,d1.w), d0		; LDA.w $0038,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	d0, $38(a5)			; STA $38 (N from the move = N from LDA)
	bpl	CODE_D8A81F
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_D8A81F:
	jsr	CODE_D8AB31
	rts

CODE_D8A823:
	move.b	$03(a5), d0
	bne	CODE_D8A850
	jsr	CODE_C1023D
	andi.b	#$03, d0
	bne	CODE_D8A831
	move.b	#$02, d0
CODE_D8A831:
	move.b	d0, $1C(a5)
	addi.b	#$12, d0			; CLC : ADC #$12
	move.b	d0, $3A(a5)
	move.b	#$0A, d0
	move.b	d0, $0B(a5)
	move.b	#$06, d0
	move.b	d0, $32(a5)
	jsr	CODE_D8AB42
	move.w	#$FF80, d0			; REP #$20
	STW	d0, $1A(a5)
	clr.w	$18(a5)
	addq.b	#1, $03(a5)			; SEP #$20
CODE_D8A850:
	jsr	CODE_C102CD
	jsr	CODE_C10301
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_D8A864
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_D8A864:
	rts

CODE_D8A865:
	move.b	$03(a5), d0
	bne	CODE_D8A878
	move.b	#$0B, d0
	jsr	CODE_D8AAC7
	jsr	CODE_C03C17
	btst	#7, $17(a5)			; BIT $17 : BPL
	beq	CODE_D8A884
	addq.b	#1, $03(a5)
CODE_D8A878:
	move.b	#$06, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$5C, d0
	jsr	CODE_C031DA
CODE_D8A884:
	rts

CODE_D8A885:
	move.b	$03(a5), d0
	bne	CODE_D8A893
	move.b	#$03, d0
	move.b	d0, $39(a5)
	move.b	#$40, d0
	move.b	d0, $32(a5)
	addq.b	#1, $03(a5)
CODE_D8A893:
	subq.b	#1, $32(a5)
	bne	CODE_D8A8BD
	move.b	#$80, d0
	move.b	d0, $32(a5)
	move.w	#$000C, d0			; REP #$20
	STW	d0, (W+$0000).w
	move.w	#$FFEE, d0
	STW	d0, (W+$0002).w
	move.b	$1C(a5), d0			; SEP #$20
	subq.b	#1, d0				; DEC A
	ori.b	#$80, d0
	jsr	CODE_D8AB70
	subq.b	#1, $39(a5)
	bne	CODE_D8A8BD
	move.b	#$08, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_D8A8BD:
	rts

CODE_D8A8BE:
	move.w	#$0E80, d1			; REP #$30 : LDX #$0E80
CODE_D8A8C3:
	move.w	d1, d0				; TXA
	addi.w	#$0040, d0			; CLC : ADC #$0040
	move.w	d0, d1				; TAX
	cmpi.w	#$10C0, d0
	bhs	CODE_D8A8D9			; BCS
	lea	(W).w, a0
	move.w	(a0,d1.w), d0			; LDA.w $0000,x (even: slots are $40 aligned)
	ror.w	#8, d0
	andi.w	#$00FF, d0
	beq	CODE_D8A8C3
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_D8A8D9:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$0A, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	rts

CODE_D8A8E2:
	move.b	$03(a5), d0
	bne	CODE_D8A906
	move.b	#$0C, d0
	jsr	CODE_D8AAC7
	jsr	CODE_C03C17
	btst	#7, $17(a5)			; BIT $17 : BPL
	beq	CODE_D8A919
	moveq	#0, d1				; REP #$10 : LDX $34
	LDW	$34(a5), d1
	lea	(W).w, a0
	move.b	#$00, d0
	move.b	d0, $38(a0,d1.w)		; STA.w $0038,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	#$5C, d0
	jsr	CODE_C031DA
	addq.b	#1, $03(a5)
CODE_D8A906:
	moveq	#0, d1				; REP #$10 : LDX $34
	LDW	$34(a5), d1
	lea	(W).w, a0
	move.b	$25(a0,d1.w), d0		; LDA.w $0025,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	andi.b	#$02, d0
	beq	CODE_D8A919
	move.b	#$0C, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_D8A919:
	rts

CODE_D8A91A:
	move.b	$03(a5), d0
	bne	CODE_D8A92B
	move.w	#$00C0, d0			; REP #$20
	STW	d0, $1A(a5)
	clr.w	$18(a5)
	addq.b	#1, $03(a5)			; SEP #$20
CODE_D8A92B:
	jsr	CODE_C102CD
	moveq	#0, d1				; REP #$30 : LDX $34
	LDW	$34(a5), d1
	lea	(W).w, a0
	LDW	$08(a0,d1.w), d0		; LDA.w $0008,x
	LDW	$08(a5), d3
	andi.w	#$00FF, d1			; SEP #$30 (before CMP, so flags survive)
	andi.w	#$00FF, d2
	cmp.w	d3, d0				; CMP $08
	blo	CODE_D8A946			; BCC
	move.b	#$80, d0
	move.b	d0, $3A(a5)
	move.b	#$00, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_D8A946:
	rts

CODE_D8A957:
	move.b	#$04, d0
	jsr	CODE_D8AAC7
	jsr	CODE_D8AB24
	tst.b	d0				; BPL on N of parent's $37
	bpl	CODE_D8A965
	move.b	#$02, d0
	move.b	d0, $02(a5)
CODE_D8A965:
	btst	#7, $17(a5)			; BIT $17 : BMI
	bne	CODE_D8A971
	jsr	CODE_C03C17
	jsr	CODE_C03A99
CODE_D8A971:
	jsr	CODE_C03C9E
	rts

CODE_D8A976:
	move.b	#$03, d0
	jsr	CODE_D8AAC7
	jsr	CODE_D8AB24
	tst.b	d0				; BMI on N of parent's $37
	bmi	CODE_D8A984
	move.b	#$00, d0
	move.b	d0, $02(a5)
CODE_D8A984:
	move.b	$17(a5), d0
	or.b	$16(a5), d0			; ORA $16
	cmpi.b	#$81, d0
	beq	CODE_D8A998
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
CODE_D8A998:
	rts

CODE_D8A9B3:
	move.b	#$00, d0
	jsr	CODE_D8AAC7
	moveq	#0, d1				; REP #$31 : LDX $34 (C=0)
	LDW	$34(a5), d1
	move.b	$17(a5), d0			; LDA $17 : AND #$0001
	andi.w	#$0001, d0
	lea	(W).w, a0
	LDW	$08(a0,d1.w), d3		; ADC $0008,x
	add.w	d3, d0
	STW	d0, $08(a0,d1.w)		; STA $0008,x
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_D8AB24
	move.b	d0, $37(a5)
	btst	#6, d0				; BVS (V = bit 6 of parent's $37)
	bne	CODE_D8A9D6
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_D8A9D6:
	btst	#7, $17(a5)			; BIT $17 : BMI
	bne	CODE_D8A9E2
	jsr	CODE_C03C17
	btst	#6, $17(a5)			; BIT $17 : BVS
	bne	CODE_D8A9F2
CODE_D8A9E2:
	jsr	CODE_C03C9E
	move.b	$37(a5), d0
	andi.b	#$10, d0
	beq	CODE_D8A9F2
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_D8A9F2:
	rts
