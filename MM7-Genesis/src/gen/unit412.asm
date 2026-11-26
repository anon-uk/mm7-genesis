; ---------------------------------------------------------------------------
; unit412: bank $C0 -- map/stage-select screen task CODE_C07AA6 .. CODE_C07B72
; (continuation of unit411).  D = current object (a5), DB=$80, A8 X8.
; ".b" on direct-page operands is address mode only; INC/DEC/STZ width follows
; the accumulator width (A16 => 16-bit little-endian).
; ---------------------------------------------------------------------------

CODE_C07AA6:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C07AAB_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C07AAB_68k:
	dc.l	CODE_C07AB1
	dc.l	CODE_C07AFD
	dc.l	CODE_C07B45

CODE_C07AB1:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.w	#$0900, d0			; REP #$20
	STW	d0, (W+$1DFA).w
	STW	d0, (W+$1DFC).w
	STWB	d0, (W+$1DC5).w, (W+$1DC6).w	; odd
	move.w	#$0100, d0
	STW	d0, (W+$1E00).w
	move.w	#$0300, d0
	STW	d0, (W+$1DFE).w
	clr.w	(W+$1DC8).w
	move.b	#$02, d0			; SEP #$20
	move.b	d0, (W+$0B80).w
	jsr	CODE_C00876
	move.b	#$03, d0
	move.b	d0, (W+$0B7F).w
	jsr	CODE_C02594
	jsr	CODE_C025C2
	move.b	#$01, d0
	move.b	d0, (W+$0B7E).w
	move.b	#$F3, d0
	jsr	CODE_C008E8
	clr.b	(W+$0B7D).w
	jsr	CODE_C01739
	rts

CODE_C07AFD:
	LDW	(W+$1E00).w, d0			; REP #$20
	LDW	(W+$1DC8).w, d3
	cmp.w	d3, d0
	bne	CODE_C07B44			; SEP #$20 does not touch flags
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0
	STW	d0, (W+$00D8).w
	LDW	(W+$1DC8).w, d0
	STW	d0, (W+$00DA).w
	jsr	CODE_C03D7B			; SEP #$20
	jsr	CODE_C0397E
	move.w	#$0980, d0			; REP #$20
	STWB	d0, (W+$0C05).w, (W+$0C06).w
	move.w	#$0100, d0
	STW	d0, (W+$0C08).w
	move.b	#$03, d0			; SEP #$20
	move.b	d0, (W+$0C5D).w
	addq.b	#1, (W+$0BD8).w
	move.b	#$02, d0
	move.b	d0, (W+$0B74).w
	move.b	#$04, d0
	move.b	d0, $02(a5)
	jsr	CODE_C30931
CODE_C07B44:
	rts

CODE_C07B45:
	move.b	(W+$0C02).w, d0
	bne	CODE_C07B55
	jsr	CODE_C30EE7
	jsr	CODE_C108EF
	clr.b	(W+$0BCA).w
CODE_C07B55:
	rts

CODE_C07B56:
	move.b	(W+$0C41).w, d0
	btst	#3, d0				; BIT #$08
	beq	CODE_C07B64
	move.b	$0E(a5), d0
	beq	CODE_C07B71
	subq.b	#1, $0E(a5)
	rts
CODE_C07B64:
	btst	#2, d0				; BIT #$04
	beq	CODE_C07B71
	move.b	$0E(a5), d0
	addq.b	#1, d0				; INC
	cmpi.b	#$04, d0
	bhs	CODE_C07B71			; BCS
	move.b	d0, $0E(a5)
CODE_C07B71:
	rts

CODE_C07B72:
	move.b	$0F(a5), d0
	cmpi.b	#$07, d0
	bne	CODE_C07B95
	subq.b	#1, $07(a5)
	bne	CODE_C07B95
	move.b	$08(a5), d0
	addi.b	#$50, d0			; CLC : ADC #$50
	add.b	d0, d0				; ASL
	moveq	#0, d2
	move.b	d0, d2				; TAY
	jsr	CODE_C03A3E
	move.b	#$08, d0
	move.b	d0, $07(a5)
	move.b	$08(a5), d0
	addq.b	#1, d0				; INC
	cmpi.b	#$05, d0
	blo	CODE_C07B93			; BCC
	move.b	#$00, d0
CODE_C07B93:
	move.b	d0, $08(a5)
CODE_C07B95:
	rts
