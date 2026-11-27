; ---------------------------------------------------------------------------
; unit464: stub round-2 routines CODE_C17B15 .. CODE_C0571B (shards c1/c0). D = current object (a5), DB = $80.
; Entry widths follow the shard annotations / callers; see unit464.notes.md.
; ---------------------------------------------------------------------------

CODE_C17B15:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C17B1B,x)
	add.w	d3, d3
	lea	DATA_C17B1B_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	rts			; RTL
CODE_C17C29:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C17C2F,x)
	add.w	d3, d3
	lea	DATA_C17C2F_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	rts			; RTL
CODE_C17CC6:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C17CE7,x)
	add.w	d3, d3
	lea	DATA_C17CE7_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	; LDA.b $0B
	move.b	$0B(a5), d0
	beq	CODE_C17CD9
	cmpi.b	#$04, d0			; CMP.b #$04
	beq	CODE_C17CD9
	jsr	CODE_C03C98			; JSL.l CODE_C03C98
	bra	CODE_C17CDD
CODE_C17CD9:
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
CODE_C17CDD:
	tst.b	(W+$0BEC).w			; BIT.w $0BEC
	bpl	CODE_C17CE6
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
CODE_C17CE6:
	rts			; RTL
CODE_C17D3E:
	; LDA.b $34
	move.b	$34(a5), d0
	; TSB.b $14
	or.b	d0, $14(a5)
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C17D75,x)
	add.w	d3, d3
	lea	DATA_C17D75_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	; LDA.w $0BEA
	move.b	(W+$0BEA).w, d0
	beq	CODE_C17D63
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $30
	move.b	d0, $30(a5)
	jsr	CODE_C30450			; JSL.l CODE_C30450
	beq	CODE_C17D70
	bpl	CODE_C17D6C
	subq.b	#1, (W+$0BEA).w			; DEC.w $0BEA
CODE_C17D63:
	jsr	CODE_C10165			; JSL.l CODE_C10165
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
	rts			; RTL
CODE_C17D6C:
	move.b	#$0E, d0			; LDA.b #$0E
	; TRB.b $14
	move.b	d0, d5
	not.b	d5
	and.b	d5, $14(a5)
CODE_C17D70:
	jsr	CODE_C3054F			; JSL.l CODE_C3054F
	rts			; RTL
CODE_C17E44:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C17E68,x)
	add.w	d3, d3
	lea	DATA_C17E68_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	btst	#6, (W+$0BEC).w			; BIT.w $0BEC
	bne	CODE_C17E5A
	; LDA.b $0B
	move.b	$0B(a5), d0
	cmpi.b	#$0A, d0			; CMP.b #$0A
	beq	CODE_C17E5A
	clr.b	$30(a5)			; STZ.b $30
	jsr	CODE_C30450			; JSL.l CODE_C30450
CODE_C17E5A:
	jsr	CODE_C3054F			; JSL.l CODE_C3054F
	tst.b	(W+$0BEC).w			; BIT.w $0BEC
	bpl	CODE_C17E67
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
CODE_C17E67:
	rts			; RTL
CODE_C056A1:
	move.b	#$C2, d0			; LDA.b #$C2
	bra	CODE_C056AA
CODE_C056A5:
	jsr	CODE_C05AF1			; JSR.w CODE_C05AF1
	move.b	#$42, d0			; LDA.b #$42
CODE_C056AA:
	; STA.w $0000
	move.b	d0, (W+$0000).w
	jsr	CODE_C05A4E			; JSR.w CODE_C05A4E
	subq.b	#1, $33(a5)			; DEC.b $33
	; LDA.b $33
	move.b	$33(a5), d0
	; STA.l $7FC002,x
	lea	(SRAM7F+$C002).l, a1
	move.b	d0, (a1,d1.w)
	; STA.l $7FC005,x
	lea	(SRAM7F+$C005).l, a1
	move.b	d0, (a1,d1.w)
	addq.b	#1, $32(a5)			; INC.b $32
	; LDA.b $32
	move.b	$32(a5), d0
	; STA.l $7FC001,x
	lea	(SRAM7F+$C001).l, a1
	move.b	d0, (a1,d1.w)
	; STA.l $7FC004,x
	lea	(SRAM7F+$C004).l, a1
	move.b	d0, (a1,d1.w)
	; CMP.w $0000
	cmp.b	(W+$0000).w, d0
	beq.s	CODE_C056CB_sk
	jmp	CODE_C05672
CODE_C056CB_sk:
	; LDA.w $0000
	move.b	(W+$0000).w, d0
	cmpi.b	#$42, d0			; CMP.b #$42
	bne	CODE_C05702
	; LDA.b $0B
	move.b	$0B(a5), d0
	cmpi.b	#$08, d0			; CMP.b #$08
	beq	CODE_C05702
	cmpi.b	#$09, d0			; CMP.b #$09
	bne	CODE_C056E3
	move.b	#$0B, d0			; LDA.b #$0B
	; STA.b $02
	move.b	d0, $02(a5)
	rts			; RTS
CODE_C056E3:
	addq.b	#1, $02(a5)			; INC.b $02
	; LDA.b $0B
	move.b	$0B(a5), d0
	lsl.b	#1, d0			; ASL
	; CLC
	; ADC.b $0B
	add.b	$0B(a5), d0
	move.b	d0, d2			; TAY
	; LDA.w DATA_809BFE,y
	lea	DATA_809BFE, a1
	move.b	(a1,d2.w), d0
	; STA.w $00BE
	move.b	d0, (W+$00BE).w
	; LDA.w DATA_809BFE+$01,y
	lea	DATA_809BFE+1, a1
	move.b	(a1,d2.w), d0
	; STA.w $00BF
	move.b	d0, (W+$00BF).w
	; LDA.w DATA_809BFE+$02,y
	lea	DATA_809BFE+2, a1
	move.b	(a1,d2.w), d0
	; STA.w $00C0
	move.b	d0, (W+$00C0).w
	move.b	#$C2, d0			; LDA.b #$C2
	bra	CODE_C0571B
CODE_C05702:
	clr.b	(W+$00BE).w			; STZ.w $00BE
	clr.b	(W+$00BF).w			; STZ.w $00BF
	clr.b	(W+$00C0).w			; STZ.w $00C0
	addq.b	#1, $0B(a5)			; INC.b $0B
	; LDA.b $0B
	move.b	$0B(a5), d0
	cmpi.b	#$08, d0			; CMP.b #$08
	bne	CODE_C05717
	addq.b	#1, $02(a5)			; INC.b $02
	bra	CODE_C05719
CODE_C05717:
	clr.b	$02(a5)			; STZ.b $02
CODE_C05719:
	move.b	#$42, d0			; LDA.b #$42
CODE_C0571B:
	; STA.b $32
	move.b	d0, $32(a5)
	; STA.l $7FC001,x
	lea	(SRAM7F+$C001).l, a1
	move.b	d0, (a1,d1.w)
	; STA.l $7FC004,x
	lea	(SRAM7F+$C004).l, a1
	move.b	d0, (a1,d1.w)
	subq.b	#1, d0			; DEC
	subq.b	#1, d0			; DEC
	subq.b	#1, d0			; DEC
	subq.b	#1, d0			; DEC
	; STA.b $33
	move.b	d0, $33(a5)
	; STA.l $7FC002,x
	lea	(SRAM7F+$C002).l, a1
	move.b	d0, (a1,d1.w)
	; STA.l $7FC005,x
	lea	(SRAM7F+$C005).l, a1
	move.b	d0, (a1,d1.w)
	rts			; RTS
	even
DATA_C17B1B_68k:
	dc.l	CODE_C17B1F
	dc.l	CODE_C17B39
	even
DATA_C17C2F_68k:
	dc.l	CODE_C17C31
	even
DATA_C17CE7_68k:
	dc.l	CODE_C17D2F
	dc.l	CODE_C17D32
	even
DATA_C17D75_68k:
	dc.l	CODE_C17D79
	dc.l	CODE_C17DA0
	even
DATA_C17E68_68k:
	dc.l	CODE_C17E6C
	dc.l	CODE_C17E8A
