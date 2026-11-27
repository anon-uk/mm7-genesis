; ---------------------------------------------------------------------------
; unit841: Bank $D8 object code CODE_D8D063..CODE_D8D1E7 (round-2 stubs)
;          jump-table targets (check/set flag pairs) used by the D8CF96 table,
;          plus CODE_D8D155/D17D and the helpers D8D1C9/D1D0/D1DF/D1E7.
; D = object slot (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_D8D063:
	move.b	(W+$0BA4).w, d0
	btst	#5, d0			; BIT #$20 : BEQ
	beq	CODE_D8D06D
	jmp	CODE_D8D1DF
CODE_D8D06D:
	rts

CODE_D8D06E:
	move.b	#$20, d0
	or.b	d0, (W+$0BA4).w			; TSB.w $0BA4
	jmp	CODE_D8D1E7

CODE_D8D076:
	move.b	(W+$0BA4).w, d0
	btst	#7, d0			; BIT #$80 : BEQ
	beq	CODE_D8D080
	jmp	CODE_D8D1DF
CODE_D8D080:
	rts

CODE_D8D081:
	move.b	#$80, d0
	or.b	d0, (W+$0BA4).w			; TSB.w $0BA4
	jmp	CODE_D8D1E7

CODE_D8D089:
	move.b	(W+$0BA3).w, d0
	bmi	CODE_D8D091
	jmp	CODE_D8D1DF
CODE_D8D091:
	rts

CODE_D8D092:
	move.b	(W+$0BA3).w, d0
	andi.b	#$7F, d0
	cmpi.b	#$04, d0
	bhs	CODE_D8D09E			; BCS
	addq.b	#1, (W+$0BA3).w
CODE_D8D09E:
	jmp	CODE_D8D1E7

CODE_D8D0A1:
	move.b	(W+$0BA4).w, d0
	btst	#4, d0			; BIT #$10 : BEQ
	beq	CODE_D8D0AB
	jmp	CODE_D8D1DF
CODE_D8D0AB:
	rts

CODE_D8D0AC:
	move.b	#$10, d0
	or.b	d0, (W+$0BA4).w			; TSB.w $0BA4
	jmp	CODE_D8D1E7

CODE_D8D0B4:
	move.b	(W+$0BA4).w, d0
	btst	#6, d0			; BIT #$40 : BEQ
	beq	CODE_D8D0BE
	jmp	CODE_D8D1DF
CODE_D8D0BE:
	rts

CODE_D8D0BF:
	move.b	#$40, d0
	or.b	d0, (W+$0BA4).w			; TSB.w $0BA4
	jmp	CODE_D8D1E7

CODE_D8D0C7:
	move.b	(W+$0BA4).w, d0
	btst	#0, d0			; BIT #$01 : BEQ
	beq	CODE_D8D0D1
	jmp	CODE_D8D1DF
CODE_D8D0D1:
	rts

CODE_D8D0D2:
	move.b	#$01, d0
	or.b	d0, (W+$0BA4).w			; TSB.w $0BA4
	jsr	CODE_D8D1D0
	jmp	CODE_D8D1E7

CODE_D8D0DD:
	move.b	(W+$0BA4).w, d0
	btst	#1, d0			; BIT #$02 : BEQ
	beq	CODE_D8D0E7
	jmp	CODE_D8D1DF
CODE_D8D0E7:
	rts

CODE_D8D0E8:
	move.b	#$02, d0
	or.b	d0, (W+$0BA4).w			; TSB.w $0BA4
	jsr	CODE_D8D1D0
	jmp	CODE_D8D1E7

CODE_D8D0F3:
	move.b	(W+$0BA4).w, d0
	btst	#2, d0			; BIT #$04 : BEQ
	beq	CODE_D8D0FD
	jmp	CODE_D8D1DF
CODE_D8D0FD:
	rts

CODE_D8D0FE:
	move.b	#$04, d0
	or.b	d0, (W+$0BA4).w			; TSB.w $0BA4
	jsr	CODE_D8D1D0
	jmp	CODE_D8D1E7

CODE_D8D109:
	move.b	(W+$0BA4).w, d0
	btst	#3, d0			; BIT #$08 : BEQ
	beq	CODE_D8D113
	jmp	CODE_D8D1DF
CODE_D8D113:
	rts

CODE_D8D114:
	move.b	#$08, d0
	or.b	d0, (W+$0BA4).w			; TSB.w $0BA4
	jsr	CODE_D8D1D0
	jmp	CODE_D8D1E7


CODE_D8D11F:
	move.b	(W+$0B97).w, d0
	bpl	CODE_D8D127
	jmp	CODE_D8D1DF
CODE_D8D127:
	rts

CODE_D8D128:
	move.b	#$9C, d0
	move.b	d0, (W+$0B97).w
	jmp	CODE_D8D1E7

CODE_D8D130:
	move.b	(W+$0B99).w, d0
	bpl	CODE_D8D138
	jmp	CODE_D8D1DF
CODE_D8D138:
	rts

CODE_D8D139:
	move.b	#$9C, d0
	move.b	d0, (W+$0B99).w
	jmp	CODE_D8D1E7

CODE_D8D155:
	move.b	(W+$0C63).w, d0
	btst	#6, d0				; BIT #$40 : BEQ
	beq	CODE_D8D17C
	move.b	(W+$0C0A).w, d0
	beq	CODE_D8D166
	move.b	(W+$0BC9).w, d0
	bne	CODE_D8D17C
CODE_D8D166:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$13, d0
	jsr	CODE_C03205
	jsr	CODE_C30EE7
	jsr	CODE_C309DC
	move.b	#$70, d0
	move.b	d0, $32(a5)
CODE_D8D17C:
	rts

CODE_D8D17D:
	move.b	(W+$0C17).w, d0
	andi.b	#$7F, d0
	moveq	#0, d1				; TAX
	move.b	d0, d1
	lea	DATA_80BF96, a0			; REP #$21 : LDA.w DATA_80BF96,x (LE word)
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	btst	#6, (W+$0C14).w			; BIT.w $0C14 : (V = bit 6) BVC
	beq	CODE_D8D191
	neg.w	d0				; EOR #$FFFF : INC
CODE_D8D191:
	LDWB	(W+$0C05).w, (W+$0C06).w, d3
	add.w	d3, d0				; CLC : ADC.w $0C05
	STWB	d0, $05(a5), $06(a5)		; STA $05 (odd)
	move.b	3(a0,d1.w), d0			; LDA.w DATA_80BF96+2,x
	lsl.w	#8, d0
	move.b	2(a0,d1.w), d0
	LDW	(W+$0C08).w, d3
	add.w	d3, d0				; CLC : ADC.w $0C08
	STW	d0, $08(a5)			; STA $08
	subq.b	#1, $32(a5)			; SEP #$20 : DEC $32
	bne	CODE_D8D1C8
	move.b	#$04, d0
	move.b	d0, $02(a5)
	move.b	$33(a5), d0
	move.b	d0, (W+$0BCA).w
	jsr	CODE_C30A2F
	subq.b	#1, (W+$0BBF).w
	subq.b	#1, (W+$0BC0).w
	subq.b	#1, (W+$0BC1).w
	subq.b	#1, (W+$0BC2).w
	subq.b	#1, (W+$0BC3).w
	subq.b	#1, (W+$0BC4).w
	subq.b	#1, (W+$0BC5).w
CODE_D8D1C8:
	rts

CODE_D8D1C9:
	jsr	CODE_C108EF
	addq.l	#4, sp				; PLA : PLA (drop one JSR level)
	rts

CODE_D8D1D0:
	move.b	(W+$0BA4).w, d0
	andi.b	#$0F, d0
	cmpi.b	#$0F, d0
	bne	CODE_D8D1DE
	move.b	#$9C, d0
	move.b	d0, (W+$0B9F).w
CODE_D8D1DE:
	rts

CODE_D8D1DF:
	addq.l	#8, sp				; PLA x4 (drop two JSR levels)
	jmp	CODE_C108EF			; JML

CODE_D8D1E7:
	move.b	#$04, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	rts
