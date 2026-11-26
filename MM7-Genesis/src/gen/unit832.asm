; ---------------------------------------------------------------------------
; unit832: Bank $D8 object code CODE_D8CB9F..CODE_D8D141 (round-2 stubs)
; D = object slot (a5), DB = $80, A8 X8 unless REP.
; ---------------------------------------------------------------------------

CODE_D8CB9F:
	move.b	(W+$0BE0).w, d1			; REP #$10 : LDX.w $0BDF (odd address)
	lsl.w	#8, d1
	move.b	(W+$0BDF).w, d1
	LDW	$18(a5), d0			; BIT.w $0014,x is done at CBB0 (nothing between changes it)
	bne	CODE_D8CBB7
	move.w	#$0040, d0
	lea	(W).w, a0
	btst	#6, $14(a0,d1.w)		; BIT.w $0014,x : BVC (V = bit 6)
	beq	CODE_D8CBB5
	move.w	#$FFC0, d0
CODE_D8CBB5:
	move.b	d0, $1D(a5)			; STA.b $1D (odd)
	ror.w	#8, d0
	move.b	d0, $1E(a5)
	ror.w	#8, d0
CODE_D8CBB7:
	LDW	$18(a5), d0
	neg.w	d0				; EOR #$FFFF : INC
	STW	d0, $18(a5)
	move.b	$1E(a5), d0
	lsl.w	#8, d0
	move.b	$1D(a5), d0
	neg.w	d0
	move.b	d0, $1D(a5)
	ror.w	#8, d0
	move.b	d0, $1E(a5)
	ror.w	#8, d0
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$02, d0
	move.b	d0, $03(a5)
	rts

CODE_D8CBCE:
	move.b	$34(a5), d0
	beq	CODE_D8CBD5
	subq.b	#1, $34(a5)
	rts

CODE_D8CBD5:
	jsr	CODE_C1028F
	jsr	CODE_C10301
	rts

CODE_D8CE4F:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$59, d0
	move.b	d0, $12(a5)
	move.b	#$E0, d0
	move.b	d0, $15(a5)
	move.b	#$06, d0
	move.b	d0, $0F(a5)
	move.b	#$2F, d0
	move.b	d0, $14(a5)
	move.b	#$7C, d0
	moveq	#$70, d1
	jsr	CODE_C008F4
	move.w	#$C2EF, d0			; REP #$20 : LDA #DATA_81C2EF : STA $2C
	STW	d0, $2C(a5)
	move.b	#$01, d0			; SEP #$20
	jsr	CODE_C03C3C
	clr.b	$34(a5)
CODE_D8CE7C:
	moveq	#0, d1
	move.b	(W+$0BEF).w, d1			; LDX.w $0BEF
	cmpi.b	#$02, d1
	bne	CODE_D8CEA3
	move.b	#$04, d0
	move.b	d0, $01(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	move.b	#$84, d0
	move.b	d0, (W+$0BA3).w
	move.b	6(a5), d0			; REP #$20 : LDA $05 : STA $35
	lsl.w	#8, d0
	move.b	5(a5), d0
	move.b	d0, $35(a5)
	ror.w	#8, d0
	move.b	d0, $36(a5)
	ror.w	#8, d0
	LDW	$08(a5), d0			; LDA $08 : STA $37
	move.b	d0, $37(a5)
	ror.w	#8, d0
	move.b	d0, $38(a5)
	ror.w	#8, d0
	move.b	#$B4, d0			; SEP #$20
	move.b	d0, $32(a5)
	rts

CODE_D8CEA3:
	cmp.b	$34(a5), d1			; CPX.b $34
	beq	CODE_D8CEB0
	move.b	d1, $34(a5)			; STX.b $34
	lea	(DATA_80BF51).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
CODE_D8CEB0:
	jsr	CODE_C03C17
	jsr	CODE_C30163
	LDW	$32(a5), d1			; REP #$10 : LDX.b $32
	lea	(W).w, a0
	move.b	$0A(a0,d1.w), d0
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	cmpi.b	#$51, d0
	beq	CODE_D8CEC9
	jsr	CODE_C108EF
CODE_D8CEC9:
	rts

CODE_D8CECA:
	subq.b	#1, $32(a5)
	bne	CODE_D8CEEB
	move.b	#$06, d0
	move.b	d0, $01(a5)
	move.w	#$00B4, d0			; REP #$20
	move.b	d0, $39(a5)			; STA.b $39 (odd)
	ror.w	#8, d0
	move.b	d0, $3A(a5)
	ror.w	#8, d0
	move.w	#$2000, d0
	move.b	d0, $3B(a5)
	ror.w	#8, d0
	move.b	d0, $3C(a5)
	ror.w	#8, d0
	move.w	#$0C00, d0
	move.b	d0, $3D(a5)
	ror.w	#8, d0
	move.b	d0, $3E(a5)
	ror.w	#8, d0
	clr.b	$3F(a5)				; SEP #$20 : STZ.b $3F
	move.b	#$00, d0
	move.b	d0, $1C(a5)
CODE_D8CEEB:
	jsr	CODE_C03C17
	jsr	CODE_C30163
	rts

CODE_D8CEF4:
	move.b	$1C(a5), d0
	cmpi.b	#$F8, d0
	bhs	CODE_D8CEFE
	addq.b	#1, d0				; ADC #$01 (C=0: CMP not-taken BCS)
	move.b	d0, $1C(a5)
CODE_D8CEFE:
	move.b	$3F(a5), d0
	sub.b	$1C(a5), d0			; SEC : SBC $1C  (X flag = borrow)
	move.b	d0, $3F(a5)
	move	sr, d7				; keep the borrow across the loads below
	move.b	$38(a5), d0			; REP #$20 : LDA $37 (odd address)
	lsl.w	#8, d0
	move.b	$37(a5), d0
	move	d7, ccr
	moveq	#0, d3
	subx.w	d3, d0				; SBC #$0000 with the carry from the byte SBC above
	move.b	d0, $37(a5)			; STA $37
	ror.w	#8, d0
	move.b	d0, $38(a5)
	ror.w	#8, d0
	move.b	$3C(a5), d0			; LDA $3B : CLC : ADC #$0004 : STA $3B
	lsl.w	#8, d0
	move.b	$3B(a5), d0
	addq.w	#4, d0
	move.b	d0, $3B(a5)
	ror.w	#8, d0
	move.b	d0, $3C(a5)
	ror.w	#8, d0
	move.b	$3E(a5), d0			; LDA $3D : CLC : ADC #$0002 : STA $3D
	lsl.w	#8, d0
	move.b	$3D(a5), d0
	addq.w	#2, d0
	move.b	d0, $3D(a5)
	ror.w	#8, d0
	move.b	d0, $3E(a5)
	ror.w	#8, d0
	jsr	CODE_D8CF3D			; SEP #$20
	jsr	CODE_D8CF5F
	jsr	CODE_C102CD
	jsr	CODE_C03C17
CODE_D8CF31:
	move.b	$0E(a5), d0
	bne	CODE_D8CF3C
	jsr	CODE_C108EF
	addq.l	#4, sp				; PLA : PLA : RTL
	rts

CODE_D8CF3C:
	rts

CODE_D8CF3D:
	move.b	$3A(a5), d0			; REP #$20 : LDA $39 (odd)
	lsl.w	#8, d0
	move.b	$39(a5), d0
	addi.w	#$0003, d0			; CLC : ADC #$0003
	cmpi.w	#$0168, d0
	blo	CODE_D8CF4D
	move.w	#$0000, d0
CODE_D8CF4D:
	move.b	d0, $39(a5)			; STA $39
	ror.w	#8, d0
	move.b	d0, $3A(a5)
	ror.w	#8, d0
	andi.b	#$BF, $14(a5)			; LDA #$40 : TRB $14 (done first: andi clobbers C)
	cmpi.w	#$00B4, d0			; CMP #$00B4 : BCC (SNES carry only through TRB)
	blo	CODE_D8CF5E_a
	ori.b	#$40, $14(a5)			; TSB $14
CODE_D8CF5E_a:
	move.b	#$40, d0			; A = $40 after LDA #$40 (both paths)
CODE_D8CF5E:
	rts

CODE_D8CF5F:
	clr.b	$04(a5)
	clr.b	$07(a5)
	move.b	$36(a5), d0			; REP #$20 : LDA $35 : STA $05
	lsl.w	#8, d0
	move.b	$35(a5), d0
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	move.b	$38(a5), d0			; LDA $37 : SEC : SBC #$000C : STA $08
	lsl.w	#8, d0
	move.b	$37(a5), d0
	subi.w	#$000C, d0
	STW	d0, $08(a5)
	move.b	$3A(a5), d0			; LDA $39 : STA.w $0000
	lsl.w	#8, d0
	move.b	$39(a5), d0
	STW	d0, (W+$0000).w
	clr.w	(W+$0002).w
	move.b	$3C(a5), d0			; LDA $3B : STA.w $0008
	lsl.w	#8, d0
	move.b	$3B(a5), d0
	STW	d0, (W+$0008).w
	move.b	$3E(a5), d0			; LDA $3D : STA.w $000A
	lsl.w	#8, d0
	move.b	$3D(a5), d0
	STW	d0, (W+$000A).w
	jsr	CODE_C16384
	rts

CODE_D8CFC6:
	move.b	$0B(a5), d0
	add.b	d0, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8CFAE_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D8CFAE,x)
	clr.b	$02(a5)
	jsr	CODE_C3024A
	ori.b	#$21, d0			; ORA #$21
	move.b	d0, $14(a5)
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDX $0B
	lea	(DATA_80BF5D).l, a0
	moveq	#0, d2
	move.b	(a0,d1.w), d2			; LDY.w DATA_80BF5D,x (X8: 8-bit)
	lea	(DATA_80BF69).l, a0		; REP #$20 : LDA.w DATA_80BF69,y
	move.b	1(a0,d2.w), d0
	lsl.w	#8, d0
	move.b	(a0,d2.w), d0
	move.b	d0, $23(a5)			; STA.b $23
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	moveq	#0, d1				; SEP #$20 : LDX $0B
	move.b	$0B(a5), d1
	lea	(DATA_80BF8A).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
	move.b	$0D(a5), d0
	bmi	CODE_D8CFFC
	move.b	#$05, d0
	move.b	d0, $1B(a5)
	clr.b	$1A(a5)
CODE_D8CFFC:
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	clr.b	$29(a5)
CODE_D8D002:
	jsr	CODE_C102A9
	jsr	CODE_C3724D
	jsr	CODE_C10301
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq	CODE_D8D018
	clr.b	$1A(a5)
	clr.b	$1B(a5)
CODE_D8D018:
	move.b	(W+$0C30).w, d0
	bne	CODE_D8D05A
	move.w	#$0C00, d1			; REP #$10 : LDX #$0C00
	jsr	CODE_C30371
	move	sr, d7				; SEP #$10 clears X/Y high bytes, C must survive for BCC
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move	d7, ccr
	bcc	CODE_D8D05A
	move.b	(W+$0BCA).w, d0
	move.b	d0, $33(a5)
	move.b	#$01, d0
	move.b	d0, (W+$0BCA).w
	move.b	#$34, d0
	jsr	CODE_C30EB0
	addq.b	#1, (W+$0BBF).w
	addq.b	#1, (W+$0BC0).w
	addq.b	#1, (W+$0BC1).w
	addq.b	#1, (W+$0BC2).w
	addq.b	#1, (W+$0BC3).w
	addq.b	#1, (W+$0BC4).w
	addq.b	#1, (W+$0BC5).w
	move.b	#$80, d0
	move.b	d0, $00(a5)
	move.b	$0B(a5), d0
	add.b	d0, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8CF96_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D8CF96,x)
CODE_D8D05A:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

DATA_D8CFAE_68k:
	dc.l	CODE_D8D063
	dc.l	CODE_D8D076
	dc.l	CODE_D8D089
	dc.l	CODE_D8D089
	dc.l	CODE_D8D0A1
	dc.l	CODE_D8D0B4
	dc.l	CODE_D8D0C7
	dc.l	CODE_D8D0DD
	dc.l	CODE_D8D0F3
	dc.l	CODE_D8D109
	dc.l	CODE_D8D11F
	dc.l	CODE_D8D130

DATA_D8CF96_68k:
	dc.l	CODE_D8D06E
	dc.l	CODE_D8D081
	dc.l	CODE_D8D092
	dc.l	CODE_D8D089
	dc.l	CODE_D8D0AC
	dc.l	CODE_D8D0BF
	dc.l	CODE_D8D0D2
	dc.l	CODE_D8D0E8
	dc.l	CODE_D8D0FE
	dc.l	CODE_D8D114
	dc.l	CODE_D8D128
	dc.l	CODE_D8D139

CODE_D8D141:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8D14F_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D8D14F,x)
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

DATA_D8D14F_68k:
	dc.l	CODE_D8D155
	dc.l	CODE_D8D17D
	dc.l	CODE_D8D1C9
