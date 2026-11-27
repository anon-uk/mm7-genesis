; ---------------------------------------------------------------------------
; unit681: Bank $C3 state routines (shard c3a): C3259B..C328F4 (Wily-machine-like boss states).
; D = current object (a5), DB = $80. A8 X8. See unit681.notes.md.
; ---------------------------------------------------------------------------

CODE_C3259B:
	jsr	CODE_C10270
	jsr	CODE_C10301
	move.b	$25(a5), d0
	btst	#1, d0				; BIT.b #$02
	beq	CODE_C3259B_rts
	move.b	#$4E, d0
	jsr	CODE_C031DA
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$40, d0
	move.b	d0, $34(a5)
	clr.b	$29(a5)
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$08, d0
	move.b	d0, $3A(a5)
CODE_C3259B_rts:
	rts

CODE_C32600:
	jsr	CODE_C32A20
	bne	CODE_C32600_rts
	jsr	CODE_C10270
	jsr	CODE_C32A38
	jsr	CODE_C32A6A
	LDW	(W+$1DC8).w, d0			; REP #$20: ADC w/o CLC, carry from C32A6A (ADC.w #8) assumed clear
	addi.w	#$0040, d0
	LDWB	$08(a5), $09(a5), d3
	cmp.w	d3, d0
	bne	CODE_C32625
	clr.b	$18(a5)				; STZ.b $18 (16-bit)
	clr.b	$19(a5)
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	move.b	#$14, d0			; SEP #$20
	move.b	d0, $03(a5)
CODE_C32625:
CODE_C32600_rts:
	rts

CODE_C32628:
	jsr	CODE_C32A20
	bne	CODE_C32625
	jsr	CODE_C32A38
	jmp	CODE_C32A6A

CODE_C3264E:
	clr.b	$29(a5)
	move.b	#$03, d0
	move.b	$3B(a5), d1			; LDX.b $3B
	beq	CODE_C3265C
	move.b	#$10, d0
	move.b	d0, $29(a5)
	clr.b	$3D(a5)
CODE_C3265C:
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	d0, $3F(a5)
	rts

CODE_C32667:
	btst	#6, $17(a5)			; BIT.b $17 / BVC
	beq	CODE_C32680
	move.b	$16(a5), d0
	subq.b	#1, d0				; DEC
	bne	CODE_C32680
	move.b	#$04, d1			; LDX.b #$04
	move.b	$3B(a5), d0
	bne	CODE_C32678
	move.b	#$00, d1
CODE_C32678:
	move.b	d1, $0B(a5)
	jsr	CODE_C32951
	clr.b	$3F(a5)
	rts
CODE_C32680:
	jsr	CODE_C32A11
	bne	CODE_C32699
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$30, d0
	move.b	$3B(a5), d1			; LDX.b $3B
	beq	CODE_C32691
	move.b	#$0A, d0
CODE_C32691:
	move.b	d0, $34(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
CODE_C32699:
	rts

CODE_C3269A:
	subq.b	#1, $34(a5)
	bne	CODE_C326A8
	move.b	#$06, d0
	jsr	CODE_C03C3C
	move.b	#$06, d0
	move.b	d0, $03(a5)
CODE_C326A8:
	rts

CODE_C326A9:
	jsr	CODE_C32A11
	bne	CODE_C326C6
	move.b	#$07, d0
	jsr	CODE_C03C3C
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	move.b	#$00, d0
	move.b	d0, $1A(a5)
	move.b	#$02, d0
	move.b	d0, $1B(a5)
	move.b	#$08, d0
	move.b	d0, $03(a5)
	move.b	d0, $29(a5)
CODE_C326C6:
	rts

CODE_C326C7:
	jsr	CODE_C102A9
	LDWB	$1A(a5), $1B(a5), d0		; REP #$20
	cmpi.w	#$0100, d0
	bpl	CODE_C326E0			; N of CMP result (SEP does not change flags)
	move.b	#$08, d0
	jsr	CODE_C03C3C
	move.b	#$0A, d0
	move.b	d0, $03(a5)
CODE_C326E0:
	rts

CODE_C326E1:
	move.b	$3B(a5), d0
	cmpi.b	#$01, d0
	beq	CODE_C326EB
	jsr	CODE_C102A9
CODE_C326EB:
	move.b	$1B(a5), d0
	bpl	CODE_C3270B
	move.b	$3B(a5), d0
	beq	CODE_C326F7
	cmpi.b	#$02, d0
	bne	CODE_C3270B
CODE_C326F7:
	move.b	#$0A, d0
	move.b	$3B(a5), d1			; LDX.b $3B
	cmpi.b	#$02, d1
	bne	CODE_C32703
	clr.b	$3D(a5)
	move.b	#$11, d0
CODE_C32703:
	jsr	CODE_C03C3C
	move.b	#$0C, d0
	move.b	d0, $03(a5)
CODE_C3270B:
	rts

CODE_C3270C:
	btst	#6, $17(a5)
	beq	CODE_C32722
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne	CODE_C32722
	move.b	#$06, d1			; LDX.b #$06
	move.b	$3B(a5), d0
	bne	CODE_C3271D
	move.b	#$02, d1
CODE_C3271D:
	move.b	d1, $0B(a5)
	jmp	CODE_C32951
CODE_C32722:
	jsr	CODE_C32A11
	bne	CODE_C32731
	move.b	#$0E, d0
	move.b	d0, $03(a5)
	move.b	#$08, d0
	jsr	CODE_C03C3C
CODE_C32731:
	rts

CODE_C32732:
	jsr	CODE_C102A9
	jsr	CODE_C10301
	move.b	$25(a5), d0
	btst	#1, d0
	beq	CODE_C32752
	move.b	#$4E, d0
	jsr	CODE_C031DA
	move.b	#$10, d0
	move.b	d0, $03(a5)
	clr.b	$29(a5)
	move.b	#$09, d0
	jsr	CODE_C03C3C
CODE_C32752:
	rts

CODE_C32753:
	jsr	CODE_C32A11
	bne	CODE_C32762
	move.b	#$12, d0
	move.b	d0, $03(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
CODE_C32762:
	rts

CODE_C32763:
	move.b	$3B(a5), d0
	beq	CODE_C32772
	cmpi.b	#$02, d0
	bne	CODE_C32770
	move.b	#$14, d0
	move.b	d0, $03(a5)
	rts
CODE_C32770:
	clr.b	$03(a5)
CODE_C32772:
	rts

CODE_C32773:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$04, d0
	move.b	d0, $3A(a5)
	clr.b	$3B(a5)
	move.b	#$01, d0
	move.b	d0, $34(a5)
	rts

CODE_C32795:
	move.b	#$0E, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$01, d0
	move.b	d0, $3E(a5)
	rts

CODE_C327A4:
	jsr	CODE_C32A11
	bne	CODE_C327B3
	move.b	#$0F, d0
	jsr	CODE_C03C3C
	move.b	#$04, d0
	move.b	d0, $03(a5)
CODE_C327B3:
	rts

CODE_C327B4:
	btst	#6, $17(a5)
	beq	CODE_C327C3
	jsr	CODE_C329CD
	move.b	#$20, d0
	move.b	d0, $34(a5)
	move.b	#$06, d0
	move.b	d0, $03(a5)
CODE_C327C3:
	rts

CODE_C327C4:
	subq.b	#1, $34(a5)
	bne	CODE_C327D2
	move.b	#$0E, d0
	jsr	CODE_C03C3C
	move.b	#$08, d0
	move.b	d0, $03(a5)
CODE_C327D2:
	rts

CODE_C327D3:
	jsr	CODE_C32A11
	bne	CODE_C327FB
	move.b	$3E(a5), d0
	beq	CODE_C327E7
	subq.b	#1, $3E(a5)
	move.b	#$0A, d0
	move.b	d0, $03(a5)
	move.b	#$04, d0
	move.b	d0, $34(a5)
	rts
CODE_C327E7:
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$20, d0
	move.b	d0, $34(a5)
	move.b	#$06, d0
	move.b	d0, $3A(a5)
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C327FB:
	rts

CODE_C327FC:
	subq.b	#1, $34(a5)
	bne	CODE_C3280A
	move.b	#$0E, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $03(a5)
CODE_C3280A:
	rts

CODE_C3285A:
	clr.b	$3D(a5)
	move.b	#$10, d0
	move.b	#$01, d2			; LDY.b #$01
	move.b	$29(a5), d1			; LDX.b $29
	beq	CODE_C32868
	move.b	#$11, d0
	move.b	#$02, d2
CODE_C32868:
	move.b	d2, $3B(a5)			; STY.b $3B
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	d0, $3F(a5)
	clr.b	$30(a5)
	rts

CODE_C32877:
	btst	#6, $17(a5)
	beq	CODE_C32896
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne	CODE_C32896
	move.b	#$06, d0
	move.b	$29(a5), d1			; LDX.b $29
	bne	CODE_C32888
	move.b	#$04, d0
CODE_C32888:
	move.b	d0, $0B(a5)
	jsr	CODE_C32951
	clr.b	$3B(a5)
	clr.b	$3F(a5)
	move.b	#$09, d0
	move.b	d0, $30(a5)
	rts
CODE_C32896:
	jsr	CODE_C32A11
	bne	CODE_C328C1
	jsr	CODE_C10301
	move.b	$25(a5), d0
	btst	#1, d0
	beq	CODE_C328C2
	move.b	#$4E, d0
	jsr	CODE_C031DA
	move.b	#$08, d0
	move.b	d0, $34(a5)
	clr.b	$29(a5)
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$04, d0
	move.b	d0, $3A(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
CODE_C328C1:
	rts
CODE_C328C2:
	move.b	#$40, d0
	move.b	d0, $29(a5)
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$04, d0
	jsr	CODE_C03C3C
	rts

CODE_C328D3:
	jsr	CODE_C102A9
	jsr	CODE_C10301
	move.b	$25(a5), d0
	btst	#1, d0
	beq	CODE_C328F3
	move.b	#$4E, d0
	jsr	CODE_C031DA
	clr.b	$29(a5)
	move.b	#$09, d0
	jsr	CODE_C03C3C
	move.b	#$06, d0
	move.b	d0, $03(a5)
CODE_C328F3:
	rts

CODE_C328F4:
	jsr	CODE_C32A11
	bne	CODE_C3290D
	move.b	#$08, d0
	move.b	d0, $34(a5)
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$04, d0
	move.b	d0, $3A(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
CODE_C3290D:
	rts
