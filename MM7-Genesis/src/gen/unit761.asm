; ---------------------------------------------------------------------------
; unit761: Bank $C3 upper (shard c3b) object/stage routines. D = a5, DB = $80.
; ---------------------------------------------------------------------------

CODE_C3FD05:
	move.b	#$5B, d0		; LDA.b #$5B
	jsr	CODE_C031DA		; JSL.l CODE_C031DA
	; LDX.b $04
	move.b	$04(a5), d1
	; LDA.w DATA_80DF6B,x
	lea	(DATA_80DF6B).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; STA.w $0004
	STW	d0, (W+$0004).w
	; LDA.w DATA_80DF6B+$02,x
	lea	(DATA_80DF6B+$02).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; STA.w $0002
	STW	d0, (W+$0002).w
	move.w	#$11F0, d0		; LDA.w #$11F0
	; STA.w $0000
	STW	d0, (W+$0000).w
	jsr	CODE_C02CB5		; JSL.l CODE_C02CB5
	move.b	#$05, d0		; LDA.b #$05
	; STA.b $05
	move.b	d0, $05(a5)
	; INC.b $01
	addq.b	#1, $01(a5)
	; INC.b $01
	addq.b	#1, $01(a5)
	; LDA.b $04
	move.b	$04(a5), d0
	addi.b	#$04, d0		; ADC.b #$04
	; STA.b $04
	move.b	d0, $04(a5)
	cmpi.b	#$10, d0		; CMP.b #$10
	blo	CODE_C3FD69		; BCC.b CODE_C3FD69
	; LDA.w $1DFA
	LDW	(W+$1DFA).w, d0
	addi.w	#$0100, d0		; ADC.w #$0100
	; STA.w $1DFC
	STW	d0, (W+$1DFC).w
	move.w	#$1400, d0		; LDA.w #$1400
	; STA.w $1DFA
	STW	d0, (W+$1DFA).w
	move.w	#$0008, d0		; LDA.w #$0008
	; STA.w $1E02
	STW	d0, (W+$1E02).w
	move.w	#$1220, d0		; LDA.w #$1220
	; STA.w $0C50
	STW	d0, (W+$0C50).w
	move.w	#$0014, d0		; LDA.w #$0014
	jsr	CODE_C30E73		; JSL.l CODE_C30E73
	move.w	#$00FF, d0		; LDA.w #$00FF
	; TRB.w $0BC6 with A=$00FF: clears the low byte only
	clr.b	(W+$0BC6).w
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
CODE_C3FD69:
	rts		; RTS

CODE_C3FD8F:
	jsr	CODE_C10893		; JSL.l CODE_C10893
	bne	CODE_C3FDB7		; BNE.b CODE_C3FDB7
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$FF, d0		; AND.b #$FF
	; TAY with X16 (set by CODE_C10893): copies the full 16-bit accumulator.
	; B byte is 0 here (C10893 found a free slot because the 16-bit LDA was 0).
	andi.w	#$00FF, d0
	move.w	d0, d2		; TAY
	; INC.w $0000,x
	lea	(W+$0000).w, a0
	move.b	1(a0,d1.w), d3
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	addq.w	#1, d3
	lea	(W+$0000).w, a0
	move.b	d3, (a0,d1.w)
	ror.w	#8, d3
	move.b	d3, 1(a0,d1.w)
	ror.w	#8, d3
	; LDA.w DATA_80E00B,y
	lea	(DATA_80E00B).l, a0
	move.b	1(a0,d2.w), d0
	lsl.w	#8, d0
	move.b	(a0,d2.w), d0
	tst.w	d0
	; STA.w $0032,x
	lea	(W+$0032).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	; LDA.w DATA_80E00B+$02,y
	lea	(DATA_80E00B+$02).l, a0
	move.b	1(a0,d2.w), d0
	lsl.w	#8, d0
	move.b	(a0,d2.w), d0
	tst.w	d0
	; STA.w $000A,x
	lea	(W+$000A).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	; LDA.w DATA_80E00B+$04,y
	lea	(DATA_80E00B+$04).l, a0
	move.b	1(a0,d2.w), d0
	lsl.w	#8, d0
	move.b	(a0,d2.w), d0
	tst.w	d0
	; STA.w $0005,x
	lea	(W+$0005).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	; LDA.w DATA_80E00B+$06,y
	lea	(DATA_80E00B+$06).l, a0
	move.b	1(a0,d2.w), d0
	lsl.w	#8, d0
	move.b	(a0,d2.w), d0
	tst.w	d0
	; STA.w $0008,x
	lea	(W+$0008).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
CODE_C3FDB7:
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
	move.b	d2, d0		; TYA
	addi.b	#$08, d0		; ADC.b #$08
	; STA.b $0B
	move.b	d0, $0B(a5)
	rts		; RTS

CODE_C3FE77:
	jsr	CODE_C1000F		; JSL.l CODE_C1000F
	move.b	d1, d0		; TXA
	beq	CODE_C3FEA7		; BEQ.b CODE_C3FEA7
	andi.w	#$00FF, d0		; AND.w #$00FF
	; STA.w $0000
	STW	d0, (W+$0000).w
	; LDX.w $0000
	LDW	(W+$0000).w, d1
CODE_C3FE89:
	subq.w	#1, d1		; DEX
	subq.w	#1, d1		; DEX
	; LDA.l $7F8000,x
	lea	(SRAM7F+$8000).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	move.w	d0, d2		; TAY
	; LDA.w $000B,y
	lea	(W+$000B).w, a0
	move.b	(a0,d2.w), d0
	; CMP.b $0B
	cmp.b	$0B(a5), d0
	beq	CODE_C3FEA0		; BEQ.b CODE_C3FEA0
	move.w	d1, d0		; TXA
	beq	CODE_C3FEA7		; BEQ.b CODE_C3FEA7
	bra	CODE_C3FE89		; BRA.b CODE_C3FE89
CODE_C3FEA0:
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
	jsr	CODE_C108DE		; JSL.l CODE_C108DE
	rts		; RTS
CODE_C3FEA7:
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
	; LDA.b $0B
	move.b	$0B(a5), d0
	move.b	d0, d1		; TAX
	; LDA.w DATA_80E085,x
	lea	(DATA_80E085).l, a0
	move.b	(a0,d1.w), d0
	; STA.b $02
	move.b	d0, $02(a5)
	; LDA.w DATA_80E085+$01,x
	lea	(DATA_80E085+$01).l, a0
	move.b	(a0,d1.w), d0
	; STA.b $03
	move.b	d0, $03(a5)
	jsr	CODE_C3FEBE		; JSR.w CODE_C3FEBE
	move.b	#$02, d0		; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	rts		; RTS

CODE_C3FEE4:
	; LDA.b $0B
	move.b	$0B(a5), d0
	lsl.b	#1, d0		; ASL
	move.b	d0, d1		; TAX
	move.w	d1, d3		; JMP.w (DATA_C3FEED,x)
	add.w	d3, d3
	lea	DATA_C3FEED_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C3FF66:
	jsr	CODE_C108DE		; JSL.l CODE_C108DE
	rts		; RTS

DATA_C3FEED_68k:
	dc.l	CODE_C3FEF3
	dc.l	CODE_C3FF04
	dc.l	CODE_C3FF0D
