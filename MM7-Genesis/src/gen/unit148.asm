; ---------------------------------------------------------------------------
; unit148: bank D8 object/stage-event state machines (CODE_D8EBE0 .. CODE_D8ED7F).
; Translated from build/work/unit148.txt. D = object (a5), A8 X8 throughout,
; DB = $80 (absolute $0xxx -> (W+$xxxx).w).
; ---------------------------------------------------------------------------

; -- CODE_D8EBE0 (D=1B00) -----------------------------------------------------
CODE_D8EBE0:
	move.b	$17(a5), d0			; LDA $17
	bmi.s	CODE_D8EBF1
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

CODE_D8EBF1:
	jsr	CODE_C10270
	jsr	CODE_C03C9E
	move.b	$0E(a5), d0
	bne.s	CODE_D8EC01
	jsr	CODE_C108EF
CODE_D8EC01:
	rts

; -- CODE_D8EC02 (D=1AC0) -----------------------------------------------------
CODE_D8EC02:
	move.b	$02(a5), d0
	bne.s	CODE_D8EC1C
	move.b	$0E(a5), d0
	beq.s	CODE_D8EC32
	move.b	(W+$0BBF).w, d0
	bne.s	CODE_D8EC32
	addq.b	#1, $02(a5)			; INC $02
	move.b	#$F0, d0
	jsr	CODE_C30EB0
	jsr	CODE_C03C9E
	rts

CODE_D8EC1C:
	move.b	(W+$0C63).w, d0
	andi.b	#$40, d0
	beq.s	CODE_D8EC32
	move.b	#$08, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	move.b	#$A6, d0
	bsr	CODE_D8ED7F
	move.b	#$F0, d0
	move.b	d0, $34(a5)
CODE_D8EC32:
	jsr	CODE_C03C9E
	rts

; -- CODE_D8EC37: dispatch on $02 through DATA_D8EC45 -------------------------
CODE_D8EC37:
	move.b	$02(a5), d1			; LDX $02 (X8: high byte 0)
	move.w	d1, d3
	add.w	d3, d3				; dw index -> dc.l index
	lea	DATA_D8EC45_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D8EC45,x)
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

DATA_D8EC45_68k:
	dc.l	CODE_D8EC4D
	dc.l	CODE_D8EC6B
	dc.l	CODE_D8EC87
	dc.l	CODE_D8ECA9

CODE_D8EC4D:
	bsr	CODE_D8ED48
	move.b	$34(a5), d0
	beq.s	CODE_D8EC57
	subq.b	#1, $34(a5)
	rts

CODE_D8EC57:
	move.b	(W+$0070).w, d0
	bne.s	CODE_D8EC6A
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$04, d0
	jsr	CODE_C03C3C
	move.b	#$78, d0
	move.b	d0, $34(a5)
CODE_D8EC6A:
	rts

CODE_D8EC6B:
	jsr	CODE_C03C17
	subq.b	#1, $34(a5)			; DEC $34
	bne.s	CODE_D8EC86
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$04, d0
	move.b	d0, $02(a5)
	move.b	#$A7, d0
	bsr	CODE_D8ED7F
	move.b	#$78, d0
	move.b	d0, $34(a5)
CODE_D8EC86:
	rts

CODE_D8EC87:
	bsr	CODE_D8ED63
	jsr	CODE_C03C17
	move.b	$34(a5), d0
	beq.s	CODE_D8EC95
	subq.b	#1, $34(a5)
	rts

CODE_D8EC95:
	move.b	(W+$0070).w, d0
	bne.s	CODE_D8ECA8
	move.b	#$06, d0
	move.b	d0, $02(a5)
	move.b	#$40, d0
	or.b	d0, $14(a5)			; TSB $14
	move.b	#$05, d0
	jsr	CODE_C03C3C
CODE_D8ECA8:
	rts

CODE_D8ECA9:
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	bpl.s	CODE_D8ECBC
	move.b	#$0A, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	clr.b	$03(a5)
	addq.b	#1, (W+$0BE8).w			; INC $0BE8
CODE_D8ECBC:
	rts

; -- CODE_D8ECBD: dispatch on $02 through DATA_D8ECCB -------------------------
CODE_D8ECBD:
	move.b	$02(a5), d1			; LDX $02 (X8: high byte 0)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8ECCB_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D8ECCB,x)
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

DATA_D8ECCB_68k:
	dc.l	CODE_D8ECD5
	dc.l	CODE_D8ECEB
	dc.l	CODE_D8ED07
	dc.l	CODE_D8ED23
	dc.l	CODE_D8ED43

CODE_D8ECD5:
	move.b	(W+$0BE8).w, d0
	cmpi.b	#$02, d0
	blo.s	CODE_D8ECEA			; BCC
	move.b	#$00, d0
	jsr	CODE_C03C3C
	jsr	CODE_C3096A
	move.b	#$02, d0
	move.b	d0, $02(a5)
CODE_D8ECEA:
	rts

CODE_D8ECEB:
	move.b	(W+$0BE8).w, d0
	cmpi.b	#$03, d0
	blo.s	CODE_D8ED06			; BCC
	move.b	#$A8, d0
	bsr	CODE_D8ED7F
	move.b	#$28, d0
	move.b	d0, $34(a5)
	move.b	#$40, d0
	andi.b	#$BF, $14(a5)			; TRB $14
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	(W+$0BE9).w
CODE_D8ED06:
	rts

CODE_D8ED07:
	move.b	$34(a5), d0
	beq.s	CODE_D8ED0E
	subq.b	#1, $34(a5)
	rts

CODE_D8ED0E:
	bsr	CODE_D8ED63
	jsr	CODE_C03C17
	move.b	(W+$0070).w, d0
	bne.s	CODE_D8ED22
	move.b	#$3C, d0
	move.b	d0, $34(a5)
	move.b	#$06, d0
	move.b	d0, $02(a5)
CODE_D8ED22:
	rts

CODE_D8ED23:
	subq.b	#1, $34(a5)			; DEC $34
	bne.s	CODE_D8ED42
	move.b	#$08, d0
	move.b	d0, $02(a5)
	move.b	#$01, d0
	move.b	d0, $00(a5)
	move.b	#$50, d0
	jsr	CODE_C30E73
	move.w	#$0A30, d0			; REP : LDA #$0A30
	STW	d0, (W+$0C50).w
	addq.b	#1, (W+$0BE8).w			; SEP : INC $0BE8
CODE_D8ED42:
	rts

CODE_D8ED43:
	jsr	CODE_C30163
	rts

; -- CODE_D8ED48 / CODE_D8ED63: toggle $32 when $00F2 changes ----------------
CODE_D8ED48:
	move.b	(W+$00F2).w, d0
	cmp.b	$33(a5), d0
	beq.s	CODE_D8ED62
	move.b	d0, $33(a5)
	move.b	$32(a5), d0
	eori.b	#$01, d0
	move.b	d0, $32(a5)
	beq.s	CODE_D8ED5E
	jsr	CODE_C30971
	rts

CODE_D8ED5E:
	jsr	CODE_C3096A
CODE_D8ED62:
	rts

CODE_D8ED63:
	move.b	(W+$00F2).w, d0
	cmp.b	$33(a5), d0
	beq.s	CODE_D8ED7E
	move.b	d0, $33(a5)
	move.b	$32(a5), d0
	eori.b	#$01, d0
	move.b	d0, $32(a5)
	beq.s	CODE_D8ED78
	move.b	#$02, d0
	bra.s	CODE_D8ED7A

CODE_D8ED78:
	move.b	#$00, d0
CODE_D8ED7A:
	jsr	CODE_C03C3C
CODE_D8ED7E:
	rts

; -- CODE_D8ED7F: spawn object (A = id into $00F1) ----------------------------
CODE_D8ED7F:
	move.b	d0, (W+$00F1).w
	jsr	CODE_C1083B			; Z = found, X16 = object
	bne.s	CODE_D8ED90
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	#$1A, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
CODE_D8ED90:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	clr.b	(W+$00F2).w
	clr.b	$33(a5)
	rts
