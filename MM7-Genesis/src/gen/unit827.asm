; ---------------------------------------------------------------------------
; unit827: Bank $D8 dispatchers and boss/enemy state helpers
;          (CODE_D8CF8A, D8D3FE..D8D61C, D8DA66, D8E082..D8E09B, D8E7B1,
;           D8ED98, D8EE70).
; D = current object (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_D8CF8A:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8CF90_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D8CF90,x)
	rts

DATA_D8CF90_68k:
	dc.l	CODE_D8CFC6
	dc.l	CODE_D8D002
	dc.l	CODE_D8D141

CODE_D8D3FE:
	subq.b	#1, $32(a5)
	bne	CODE_D8D411
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$20, d0
	or.b	d0, (W+$0BEE).w			; TSB.w $0BEE
	move.b	#$00, d0
	jsr	CODE_C03C3C
CODE_D8D411:
	rts

CODE_D8D412:
	subq.b	#1, $32(a5)
	bne	CODE_D8D420
	move.b	#$08, d0
	move.b	d0, $02(a5)
	move.b	#$43, d0
	jsr	CODE_C03C3C
CODE_D8D420:
	rts

CODE_D8D421:
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	andi.b	#$7F, d0
	beq	CODE_D8D443
	jsr	CODE_C1083B
	bne	CODE_D8D441
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x
	move.b	#$32, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$12, d0
	move.b	d0, $01(a0,d1.w)
	clr.b	$02(a0,d1.w)
CODE_D8D441:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
CODE_D8D443:
	move.b	$17(a5), d0
	bpl	CODE_D8D453
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$40, d0
	andi.b	#$BF, (W+$0BE8).w		; TRB.w $0BE8 (A = $40)
	jmp	CODE_D8D3CC
CODE_D8D453:
	rts

CODE_D8D514:
	moveq	#0, d1
	move.b	$33(a5), d1			; LDX $33 : BNE CODE_D8D4F9
	beq	CODE_D8D514_go
	jmp	CODE_D8D4F9
CODE_D8D514_go:
	addq.b	#1, $33(a5)
	moveq	#$0C, d1			; LDX #$0C
	jsr	CODE_D8D9EC
	move.b	#$23, d0
	jsr	CODE_C2CE03
	rts

CODE_D8D526:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8D52B_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_D8D52B,x)

DATA_D8D52B_68k:
	dc.l	CODE_D8D543
	dc.l	CODE_D8D54E
	dc.l	CODE_D8D55F
	dc.l	CODE_D8D574
	dc.l	CODE_D8D583
	dc.l	CODE_D8D58F
	dc.l	CODE_D8D594
	dc.l	CODE_D8D599
	dc.l	CODE_D8D5AA
	dc.l	CODE_D8D5D8
	dc.l	CODE_D8D5ED
	dc.l	CODE_D8D5FC

CODE_D8D61C:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8D621_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_D8D621,x)

DATA_D8D621_68k:
	dc.l	CODE_D8D637
	dc.l	CODE_D8D646
	dc.l	CODE_D8D673
	dc.l	CODE_D8D742
	dc.l	CODE_D8D749
	dc.l	CODE_D8D799
	dc.l	CODE_D8D7EF
	dc.l	CODE_D8D827
	dc.l	CODE_D8D880
	dc.l	CODE_D8D8B1
	dc.l	CODE_D8D8F6

; -- CODE_D8DA66: enemy main routine (JSL) -----------------------------------
CODE_D8DA66:
	jsr	CODE_C30CC9
	move.b	$34(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8DB0F_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D8DB0F,x)
	move.b	$00(a5), d0
	beq	CODE_D8DA81
	move.b	$01(a5), d0
	cmpi.b	#$04, d0
	bne	CODE_D8DA82
	move.b	$02(a5), d0
	bne	CODE_D8DA82
CODE_D8DA81:
	rts
CODE_D8DA82:
	move.b	$39(a5), d0
	bne	CODE_D8DA8C
	jsr	CODE_C03C9E
	bra	CODE_D8DA8E
CODE_D8DA8C:
	clr.b	$0E(a5)
CODE_D8DA8E:
	moveq	#0, d1
	move.b	$35(a5), d1			; LDX $35
	lea	DATA_80C174, a1
	move.b	(a1,d1.w), d0
	move.b	d0, $30(a5)
	move.b	$2E(a5), d0
	move.b	d0, $37(a5)
	move.b	(W+$0C2E).w, d0
	beq	CODE_D8DAF2
	jsr	CODE_C30450			; returns N/Z/C
	beq	CODE_D8DAF2
	bcs	CODE_D8DAC1
	bpl	CODE_D8DADA
	move.b	$36(a5), d0
	bne	CODE_D8DAF6
	move.b	#$04, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	clr.b	$03(a5)
	addq.b	#1, (W+$0BCA).w
	move.b	#$08, d0
	jsr	CODE_C03C3C
	addq.b	#1, (W+$0BED).w
	rts
CODE_D8DAC1:
	move.b	(W+$0BDE).w, d0
	cmpi.b	#$04, d0
	beq	CODE_D8DACC
	cmpi.b	#$0D, d0
	bne	CODE_D8DAF2
CODE_D8DACC:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$04, d0
	move.b	d0, $01(a5)
	clr.b	$03(a5)
	clr.b	$36(a5)
	bra	CODE_D8DAF2
CODE_D8DADA:
	move.b	$36(a5), d0
	bne	CODE_D8DAF6
	move.b	#$01, d0
	move.b	d0, $38(a5)
	move.b	#$0E, d0
	andi.b	#$F1, $14(a5)			; TRB $14
	move.b	#$40, d0
	move.b	d0, $36(a5)
	move.b	#$19, d0
	jsr	CODE_C031DA
	bra	CODE_D8DB06
CODE_D8DAF2:
	move.b	$36(a5), d0
	beq	CODE_D8DB06
CODE_D8DAF6:
	move.b	$37(a5), d0
	move.b	d0, $2E(a5)
	subq.b	#1, $36(a5)
	move.b	$36(a5), d0
	andi.b	#$01, d0
	beq	CODE_D8DB06
	move.b	#$0E, d0
	andi.b	#$F1, $14(a5)			; TRB $14
CODE_D8DB06:
	move.b	$2F(a5), d0
	bne	CODE_D8DB0E
	jsr	CODE_C3054F
CODE_D8DB0E:
	rts

DATA_D8DB0F_68k:
	dc.l	CODE_D8DB15
	dc.l	CODE_D8DB5F
	dc.l	CODE_D8DE6F

CODE_D8E082:
	jsr	CODE_D8E086
	rts

; -- CODE_D8E09B: enemy main routine (JSL) -----------------------------------
CODE_D8E09B:
	move.b	$34(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8E156_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D8E156,x)
	jsr	CODE_C03C9E
	move.b	$2F(a5), d0
	bne	CODE_D8E120
	moveq	#0, d1
	move.b	$35(a5), d1			; LDX $35
	lea	DATA_80C213, a1
	move.b	(a1,d1.w), d0
	move.b	d0, $30(a5)
	move.b	$2E(a5), d0
	move.b	d0, $37(a5)
	move.b	(W+$0C2E).w, d0
	beq	CODE_D8E120
	jsr	CODE_C30450			; returns N/Z/C
	beq	CODE_D8E120
	bcc	CODE_D8E0C7
	jmp	CODE_D8E14C
CODE_D8E0C7:
	bpl	CODE_D8E104
	move.b	$36(a5), d0
	bne	CODE_D8E134
	move.b	#$04, d0
	move.b	d0, $01(a5)
	move.b	#$0F, d0
	jsr	CODE_C03C3C
	clr.b	(W+$0BEA).w
	move.b	#$40, d0
	or.b	d0, (W+$0BEC).w			; TSB.w $0BEC
	addq.b	#1, (W+$0BCA).w
	move.b	#$80, d0
	move.b	d0, $32(a5)
	jsr	CODE_C1083B
	bne	CODE_D8E101
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)
	move.b	#$38, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$04, d0
	move.b	d0, $0B(a0,d1.w)
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	move.b	d0, $0C(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $0D(a0,d1.w)
CODE_D8E101:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts
CODE_D8E104:
	move.b	$36(a5), d0
	bne	CODE_D8E134
	move.b	#$0E, d0
	andi.b	#$F1, $14(a5)			; TRB $14
	move.b	#$40, d0
	move.b	d0, $36(a5)
	move.b	#$0E, d0
	move.b	d0, $3E(a5)
	jsr	CODE_C03C3C
	move.b	#$19, d0
	jsr	CODE_C031DA
	bra	CODE_D8E144
CODE_D8E120:
	move.b	$36(a5), d0
	bne	CODE_D8E134
	move.b	$3E(a5), d0
	cmpi.b	#$0E, d0
	bne	CODE_D8E132
	move.b	#$0C, d0
	move.b	d0, $3E(a5)
	jsr	CODE_C03C3C
CODE_D8E132:
	bra	CODE_D8E144
CODE_D8E134:
	move.b	$37(a5), d0
	move.b	d0, $2E(a5)
	subq.b	#1, $36(a5)
	move.b	$36(a5), d0
	andi.b	#$01, d0
	beq	CODE_D8E144
	move.b	#$0E, d0
	andi.b	#$F1, $14(a5)			; TRB $14
CODE_D8E144:
	move.b	$2F(a5), d0
	bne	CODE_D8E14C
	jsr	CODE_C3054F
CODE_D8E14C:
	tst.b	(W+$0BEC).w			; BIT.w $0BEC : BPL
	bpl	CODE_D8E155
	jsr	CODE_C108EF
CODE_D8E155:
	rts

DATA_D8E156_68k:
	dc.l	CODE_D8E15C
	dc.l	CODE_D8E1F0
	dc.l	CODE_D8E6B4

CODE_D8E7B1:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8E7B7_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D8E7B7,x)
	rts

DATA_D8E7B7_68k:
	dc.l	CODE_D8E7C3
	dc.l	CODE_D8E81B
	dc.l	CODE_D8E94A
	dc.l	CODE_D8E9C4
	dc.l	CODE_D8EA49
	dc.l	CODE_D8EAAC

CODE_D8ED98:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8EDA9_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D8EDA9,x)
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	jmp	CODE_C03C9E			; JML

DATA_D8EDA9_68k:
	dc.l	CODE_D8EDB1
	dc.l	CODE_D8EDFB
	dc.l	CODE_D8EE36
	dc.l	CODE_D8EE53

CODE_D8EE70:
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDX $0B
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8EE79_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D8EE79,x)
	jmp	CODE_C03C9E			; JML

DATA_D8EE79_68k:
	dc.l	CODE_D8EEC1
	dc.l	CODE_D8EE93
	dc.l	CODE_D8EE9F
	dc.l	CODE_D8EE87
	dc.l	CODE_D8EE87
	dc.l	CODE_D8EE93
	dc.l	CODE_D8EEC1
