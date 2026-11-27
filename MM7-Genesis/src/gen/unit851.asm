; ---------------------------------------------------------------------------
; unit851: CODE_C05673 (entry 12 of DATA_C054C3, dispatcher in unit407). A8 X8, D = object (a5).
; ---------------------------------------------------------------------------
CODE_C05673:
	jsr	CODE_C05A4E			; returns X (d1) = HDMA table offset
	subq.b	#1, $32(a5)			; DEC.b $32 : BPL
	bpl	CODE_C0567C
	clr.b	$32(a5)				; STZ.b $32
CODE_C0567C:
	move.b	$32(a5), d0
	lea	(SRAM7F+$C001).l, a1
	move.b	d0, (a1,d1.w)			; STA.l $7FC001,x
	lea	(SRAM7F+$C004).l, a1
	move.b	d0, (a1,d1.w)			; STA.l $7FC004,x
	addq.b	#1, $33(a5)			; INC.b $33
	move.b	$33(a5), d0
	lea	(SRAM7F+$C002).l, a1
	move.b	d0, (a1,d1.w)			; STA.l $7FC002,x
	lea	(SRAM7F+$C005).l, a1
	move.b	d0, (a1,d1.w)			; STA.l $7FC005,x
	cmpi.b	#$FF, d0
	bne	CODE_C056A0
	move.b	#$08, d0
	move.b	d0, (W+$0301).w
	addq.b	#1, (W+$00C9).w			; INC.w $00C9
	addq.b	#1, $02(a5)			; INC.b $02
CODE_C056A0:
	rts
