; ---------------------------------------------------------------------------
; unit756: Bank $C3 upper (shard c3b) object/stage routines. D = a5, DB = $80.
; ---------------------------------------------------------------------------

CODE_C3B810:
	move.w	#$0010, d0		; LDA.w #$0010
	; ADC.b $0C  (REP #$21 cleared carry: plain add)
	LDW	$0C(a5), d3
	add.w	d3, d0
	move	sr, -(sp)		; carry out of this ADC is still live at the ADC.w $0002 below (C3B8DE does PHP/PLP)
	andi.w	#$01FF, d0		; AND.w #$01FF
	; STA.b $0C
	STW	d0, $0C(a5)
	move.b	#$20, d0		; LDA.b #$20
	; STA.w $0006
	move.b	d0, (W+$0006).w
	move.b	#$20, d0		; LDA.b #$20
	; STA.w $0007
	move.b	d0, (W+$0007).w
	jsr	CODE_C3B8DE		; JSR.w CODE_C3B8DE
	move	(sp)+, d7		; saved carry
	; LDX.b $18
	LDW	$18(a5), d1
	; LDA.w $0005,x
	lea	(W+$0005).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; ADC.w $0002  (carry = carry of the first ADC above)
	LDW	(W+$0002).w, d3
	move	d7, ccr
	addx.w	d3, d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; LDA.w $0008,x
	lea	(W+$0008).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; CLC / ADC.w $0004
	LDW	(W+$0004).w, d3
	add.w	d3, d0
	; STA.b $08
	STW	d0, $08(a5)
	; LDA.w $0002,x
	lea	(W+$0002).w, a0
	move.b	(a0,d1.w), d0
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
	cmpi.b	#$14, d0		; CMP.b #$14
	beq	CODE_C3B854		; BEQ.b CODE_C3B854
	jsr	CODE_C10165		; JSL.l CODE_C10165
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
	rts		; RTS
CODE_C3B854:
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	rts		; RTS

CODE_C3B9B4:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C3B9B9,x)
	add.w	d3, d3
	lea	DATA_C3B9B9_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C3BA63:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C3BA68,x)
	add.w	d3, d3
	lea	DATA_C3BA68_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C3BD32:
	move.b	#$3C, d0		; LDA.b #$3C
	; STA.b $12
	move.b	d0, $12(a5)
	; LDA.l $7EFE49
	move.b	(WRAM7E+$7E49).l, d0
	ori.b	#$20, d0		; ORA.b #$20
	; STA.b $14
	move.b	d0, $14(a5)
	; LDA.l $7EFD49
	move.b	(WRAM7E+$7D49).l, d0
	; STA.b $15
	move.b	d0, $15(a5)
	; LDA.b $0B
	move.b	$0B(a5), d0
	cmpi.b	#$02, d0		; CMP.b #$02
	bhs	CODE_C3BD5C		; BCS.b CODE_C3BD5C
	andi.b	#$01, d0		; AND.b #$01
	beq	CODE_C3BD52		; BEQ.b CODE_C3BD52
	move.b	#$40, d0		; LDA.b #$40
	; TSB.b $14
	or.b	d0, $14(a5)		; TSB (Z flag not preserved)
CODE_C3BD52:
	move.b	#$06, d0		; LDA.b #$06
	; STA.b $0F
	move.b	d0, $0F(a5)
	move.b	#$04, d2		; LDY.b #$04
	move.b	#$02, d0		; LDA.b #$02
	bra	CODE_C3BD64		; BRA.b CODE_C3BD64
CODE_C3BD5C:
	move.b	#$0A, d0		; LDA.b #$0A
	; STA.b $0F
	move.b	d0, $0F(a5)
	move.b	#$07, d2		; LDY.b #$07
	move.b	#$04, d0		; LDA.b #$04
CODE_C3BD64:
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	d2, d0		; TYA
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
	rts		; RTS

CODE_C3BD6C:
	; LDX.b $02
	LDW	$02(a5), d1
	; LDA.w $0000,x
	lea	(W+$0000).w, a0
	move.b	(a0,d1.w), d0
	beq	CODE_C3BD9A		; BEQ.b CODE_C3BD9A
	; LDA.w $000A,x
	lea	(W+$000A).w, a0
	move.b	(a0,d1.w), d0
	cmpi.b	#$0A, d0		; CMP.b #$0A
	bne	CODE_C3BD9A		; BNE.b CODE_C3BD9A
	; LDA.w $0001,x
	lea	(W+$0001).w, a0
	move.b	(a0,d1.w), d0
	cmpi.b	#$04, d0		; CMP.b #$04
	beq	CODE_C3BD9A		; BEQ.b CODE_C3BD9A
	; LDA.w $0005,x
	lea	(W+$0005).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; LDA.w $0008,x
	lea	(W+$0008).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; STA.b $08
	STW	d0, $08(a5)
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
CODE_C3BD91:
	jsr	CODE_C03C17		; JSL.l CODE_C03C17
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	rts		; RTS
CODE_C3BD9A:
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
	rts		; RTS
CODE_C3BDA1:
	; LDA.b $17
	move.b	$17(a5), d0
	bpl	CODE_C3BD91		; BPL.b CODE_C3BD91
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
	rts		; RTS

CODE_C3BDC5:
	; LDA.l $7EFE99
	move.b	(WRAM7E+$7E99).l, d0
	ori.b	#$20, d0		; ORA.b #$20
	; STA.b $14
	move.b	d0, $14(a5)
	; LDA.l $7EFD99
	move.b	(WRAM7E+$7D99).l, d0
	; STA.b $15
	move.b	d0, $15(a5)
	move.b	#$90, d0		; LDA.b #$90
	; STA.b $12
	move.b	d0, $12(a5)
	move.b	#$06, d0		; LDA.b #$06
	; STA.b $0F
	move.b	d0, $0F(a5)
	move.b	#$02, d0		; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$01, d0		; LDA.b #$01
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
	rts		; RTS

DATA_C3B9B9_68k:
	dc.l	CODE_C3B9BF
	dc.l	CODE_C3B9EC
	dc.l	CODE_C3BA20

DATA_C3BA68_68k:
	dc.l	CODE_C3BA6E
	dc.l	CODE_C3BA84
	dc.l	CODE_C3BA9D
