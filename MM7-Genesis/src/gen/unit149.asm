; ---------------------------------------------------------------------------
; unit149: player state setters missed by the Milestone-1 coverage (reached when
; sliding etc.). D = object (a5), A8. Disassembly: CODE_C132D2 .. CODE_C132F5.
; ---------------------------------------------------------------------------
CODE_C132D2:
	clr.b	$62(a5)				; STZ $62
CODE_C132D4:
	move.b	#$0C, d0			; LDA #$0C : STA $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)				; STZ $03
	clr.b	$29(a5)				; STZ $29
	rts

CODE_C132E3:
	move.b	#$10, d0			; LDA #$10 : STA $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	clr.b	$29(a5)
	rts

CODE_C132F5:
	move.b	#$14, d0			; LDA #$14 : STA $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	clr.b	$29(a5)
	rts
