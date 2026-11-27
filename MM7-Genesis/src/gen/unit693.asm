; ---------------------------------------------------------------------------
; unit693: Bank $C3 routines CODE_C378B6 .. CODE_C378B6 (shard c3a). D = current object (a5), DB = $80.
; ---------------------------------------------------------------------------

CODE_C378B6:
	; LDA.b $03
	move.b	$03(a5), d0
	beq.s	CODE_C378B8_sk
	jmp	CODE_C378D7
CODE_C378B8_sk:
	; REP.b #$20
	; DEC.b $08
	move.w	$08(a5), d3
	ror.w	#8, d3
	subq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, $08(a5)
	ror.w	#8, d3
	; DEC.b $08
	move.w	$08(a5), d3
	ror.w	#8, d3
	subq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, $08(a5)
	ror.w	#8, d3
	move.w	#$0080, d0			; LDA.w #$0080
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$40, d0			; LDA.b #$40
	; ORA.b $14
	or.b	$14(a5), d0
	; STA.b $14
	move.b	d0, $14(a5)
	move.b	#$6E, d0			; LDA.b #$6E
	; STA.b $32
	move.b	d0, $32(a5)
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $0F
	move.b	d0, $0F(a5)
	addq.b	#1, $03(a5)			; INC.b $03
	jmp	CODE_C378D7			; shard ends here: falls into CODE_C378D7 (unit740)
