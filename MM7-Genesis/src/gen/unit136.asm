; ---------------------------------------------------------------------------
; unit136: bank C2 object state routines (CODE_C29C39 .. CODE_C29E9D).
; Translated from build/work/unit136.txt. D = the current object, so all
; direct-page accesses go through a5. 16-bit direct-page values are read and
; written byte-wise (D may be anything). X16 indexed reads off `$2C` use
; a0 = W (SNES $0000) with d1.w as the index.
; ---------------------------------------------------------------------------

CODE_C29C39:
	clr.b	$38(a5)				; STZ $38
	move.b	#$15, d0
	move.b	d0, (W+$BA).w			; STA.w $00BA
	rts

CODE_C29C41:
	move.b	$03(a5), d0
	bne	CODE_C29C80
	move.b	#$80, d0
	move.b	d0, $36(a5)
	clr.b	$38(a5)
	; STZ $2132 / $2133 / $2134 / $2131: colour math (no Genesis equivalent, skipped)
CODE_C29C41_hw:					; continuation after the PPU writes
	addq.b	#1, $39(a5)			; INC $39
	move.w	#$01C0, d0			; REP : LDA #$01C0 : STA.w $1E37 (odd)
	move.b	d0, (W+$1E37).w
	move.b	#$01, (W+$1E38).w
	move.w	#$0100, d0			; LDA #$0100 : STA.w $1E39 (odd)
	move.b	d0, (W+$1E39).w
	move.b	#$01, (W+$1E3A).w
	move.b	#$02, d0			; SEP : LDA #$02
	move.b	d0, (W+$1E11).w
	clr.b	(W+$1E12).w
	jsr	CODE_C025C2
	move.b	#$15, d0
	move.b	d0, (W+$BA).w
	move.b	#$40, d0
	move.b	d0, $32(a5)
	addq.b	#1, $03(a5)
CODE_C29C80:
	subq.b	#1, $32(a5)			; DEC $32 : BNE
	bne	CODE_C29C95
	move.b	#$17, d0
	move.b	d0, (W+$BA).w
	move.b	#$11, d0
	move.b	d0, (W+$1DFB).w
	clr.b	(W+$1DFA).w
	jsr	CODE_C108EF
CODE_C29C95:
	rts

CODE_C29C96:
	jsr	CODE_C2A01E			; Z returned as SNES Z
	bne	CODE_C29CA0
	jsr	CODE_C108EF
	rts

CODE_C29CA0:
	move.b	(W+$00).w, d0			; LDA.w $0000
	bne	CODE_C29CAD
	move.b	#$15, d0
	jsr	CODE_C03C3C
	bra	CODE_C29CE1

CODE_C29CAD:
	move.b	$2D(a5), d1			; REP #$30 : LDX $2C (16)
	lsl.w	#8, d1
	move.b	$2C(a5), d1
	move.b	$06(a5), d3			; INC $05 (16)
	lsl.w	#8, d3
	move.b	$05(a5), d3
	addq.w	#1, d3
	move.b	d3, $05(a5)
	lsr.w	#8, d3
	move.b	d3, $06(a5)
	lea	(W).w, a0
	move.b	$36(a0,d1.w), d0		; SEP #$20 : LDA.w $0036,x
	andi.w	#$00FF, d1			; SEP #$10 (Y high already 0)
	tst.b	d0
	beq	CODE_C29CE1
	move.b	$03(a5), d0
	bne	CODE_C29CCC
	move.b	#$15, d0
	jsr	CODE_C03C3C
	move.b	#$30, d0
	move.b	d0, $32(a5)
	addq.b	#1, $03(a5)
CODE_C29CCC:
	subq.b	#1, $32(a5)
	bne	CODE_C29CE1
	move.b	$2D(a5), d1			; REP #$10 : LDX $2C (16)
	lsl.w	#8, d1
	move.b	$2C(a5), d1
	lea	(W).w, a0
	clr.b	$36(a0,d1.w)			; STZ.w $0036,x
	andi.w	#$00FF, d1			; SEP #$10
	clr.b	$03(a5)
	move.b	#$14, d0
	jsr	CODE_C03C3C
CODE_C29CE1:
	jsr	CODE_C2A00E
	rts

CODE_C29CE5:
	jsr	CODE_C2A01E
	bne	CODE_C29CEF
	jsr	CODE_C108EF
	rts

CODE_C29CEF:
	move.b	$0B(a5), d0			; LDA $0B : TAX (X8, d1 high = 0)
	move.b	d0, d1
	bne	CODE_C29CFE			; REP #$20 : BNE (Z from TAX)
	move.b	$09(a5), d0			; LDA #$FFFC : CLC : ADC $08 : STA $08
	lsl.w	#8, d0
	move.b	$08(a5), d0
	addi.w	#$FFFC, d0
	move.b	d0, $08(a5)
	ror.w	#8, d0
	move.b	d0, $09(a5)
	ror.w	#8, d0
CODE_C29CFE:
	move.b	$06(a5), d3			; INC $05 (16)
	lsl.w	#8, d3
	move.b	$05(a5), d3
	addq.w	#1, d3
	move.b	d3, $05(a5)
	lsr.w	#8, d3
	move.b	d3, $06(a5)
	move.b	$1E(a5), d0			; LDA $1D (16)
	lsl.w	#8, d0
	move.b	$1D(a5), d0
	move.b	$06(a5), d3			; SEC : SBC $05
	lsl.w	#8, d3
	move.b	$05(a5), d3
	sub.w	d3, d0
	move.b	d0, (W+$00).w			; STA.w $0000
	ror.w	#8, d0
	move.b	d0, (W+$01).w
	ror.w	#8, d0
	tst.w	d0				; BPL (N from SBC)
	bpl	CODE_C29D0E
	neg.w	d0				; EOR #$FFFF : INC
CODE_C29D0E:
	lea	DATA_80B29C, a0			; CMP.w DATA_80B29C,x (16)
	move.b	1(a0,d1.w), d3
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	cmp.w	d3, d0
	blo	CODE_C29D42			; BCC
	move.b	$06(a5), d0			; LDA $05 : STA $1D (16)
	lsl.w	#8, d0
	move.b	$05(a5), d0
	move.b	d0, $1D(a5)
	ror.w	#8, d0
	move.b	d0, $1E(a5)
	ror.w	#8, d0
	tst.b	(W+$01).w			; SEP #$20 : BIT.w $0001 : BPL
	bpl	CODE_C29D2E
	addq.b	#1, $3A(a5)			; INC $3A
	lea	DATA_80B29C, a0
	move.b	3(a0,d1.w), d0			; LDA.w DATA_80B29C+$03,x
	cmp.b	$3A(a5), d0			; CMP $3A : BCS
	bhs	CODE_C29D3C
	move.b	2(a0,d1.w), d0			; LDA.w DATA_80B29C+$02,x
	move.b	d0, $3A(a5)
	bra	CODE_C29D3C

CODE_C29D2E:
	subq.b	#1, $3A(a5)			; DEC $3A
	move.b	$3A(a5), d0
	lea	DATA_80B29C, a0
	cmp.b	2(a0,d1.w), d0			; CMP.w DATA_80B29C+$02,x : BCS
	bhs	CODE_C29D3C
	move.b	3(a0,d1.w), d0
	move.b	d0, $3A(a5)
CODE_C29D3C:
	move.b	$3A(a5), d0
	jsr	CODE_C03C3C
CODE_C29D42:
	move.b	$0B(a5), d0			; SEP #$20 : LDA $0B
	bne	CODE_C29D5B
	move.b	$2D(a5), d1			; REP #$10 : LDX $2C (16)
	lsl.w	#8, d1
	move.b	$2C(a5), d1
	lea	(W).w, a0
	move.b	$2E(a0,d1.w), d0		; LDA.w $002E,x
	andi.w	#$00FF, d1			; SEP #$10
	tst.b	d0
	beq	CODE_C29D5B
	jsr	CODE_C3054F
	jsr	CODE_C30450
CODE_C29D5B:
	jsr	CODE_C2A00E
	rts

CODE_C29D5F:
	move.b	$02(a5), d1			; LDX $02 (X8, d1 high = 0)
	move.w	d1, d3				; JSR (DATA_C29D8F,x)
	add.w	d3, d3
	lea	DATA_C29D8F_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	$2D(a5), d1			; REP #$10 : LDX $2C (16)
	lsl.w	#8, d1
	move.b	$2C(a5), d1
	lea	(W).w, a0
	move.b	(a0,d1.w), d0			; LDA.w $0000,x
	bne	CODE_C29D74
	andi.w	#$00FF, d1			; SEP #$10
	jsr	CODE_C108EF
	rts

CODE_C29D74:					; X16 here
	lea	(W).w, a0
	move.b	$2E(a0,d1.w), d0		; LDA.w $002E,x
	andi.w	#$00FF, d1			; SEP #$10
	tst.b	d0
	beq	CODE_C29D8B
	move.b	$02(a5), d0
	cmpi.b	#$03, d0			; CMP #$03 : BMI
	bmi	CODE_C29D8B
	jsr	CODE_C30450
	jsr	CODE_C3054F
CODE_C29D8B:
	jsr	CODE_C2A00E
	rts

; 68k copy of the state table DATA_C29D8F (X = $02 = 0,2,..,10)
DATA_C29D8F_68k:
	dc.l	CODE_C29D9B
	dc.l	CODE_C29DC4
	dc.l	CODE_C29DDF
	dc.l	CODE_C29E2D
	dc.l	CODE_C29E66
	dc.l	CODE_C29EA1

CODE_C29D9B:
	move.b	$03(a5), d0
	bne	CODE_C29DA7
	move.b	#$0D, d0
	jsr	CODE_C03C3C
	addq.b	#1, $03(a5)
CODE_C29DA7:
	move.b	$2D(a5), d1			; REP #$30 : LDX $2C (16)
	lsl.w	#8, d1
	move.b	$2C(a5), d1
	lea	(W).w, a0
	move.b	$06(a0,d1.w), d0		; LDA.w $0005,x (16) : INC : STA $05
	lsl.w	#8, d0
	move.b	$05(a0,d1.w), d0
	addq.w	#1, d0
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	move.b	$09(a0,d1.w), d0		; LDA.w $0008,x (16) : STA $08
	lsl.w	#8, d0
	move.b	$08(a0,d1.w), d0
	move.b	d0, $08(a5)
	ror.w	#8, d0
	move.b	d0, $09(a5)
	ror.w	#8, d0
	move.b	$33(a0,d1.w), d3		; BIT.w $0032,x (16): N = bit 15
	andi.w	#$00FF, d1			; SEP #$30 (Y high already 0)
	tst.b	d3
	bpl	CODE_C29DC3
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C29DC3:
	rts

CODE_C29DC4:
	move.b	$03(a5), d0
	bne	CODE_C29DD0
	move.b	#$0F, d0
	jsr	CODE_C03C3C
	addq.b	#1, $03(a5)
CODE_C29DD0:
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	bpl	CODE_C29DDE
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C29DDE:
	rts

CODE_C29DDF:
	move.b	$03(a5), d0
	bne	CODE_C29E11
	move.b	#$10, d0
	jsr	CODE_C03C3C
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	move.b	#$15, d0
	move.b	d0, $28(a5)
	move.w	#$FD00, d0			; REP : LDA #$FD00 : STA $18
	move.b	d0, $18(a5)
	move.b	#$FD, $19(a5)
	move.w	#$0200, d0			; LDA #$0200 : STA $1A
	move.b	d0, $1A(a5)
	move.b	#$02, $1B(a5)
	move.b	$06(a5), d0			; LDA #$FFDF : CLC : ADC $05 : STA $05
	lsl.w	#8, d0
	move.b	$05(a5), d0
	addi.w	#$FFDF, d0
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	move.b	$09(a5), d0			; LDA #$FFE0 : CLC : ADC $08 : STA $08
	lsl.w	#8, d0
	move.b	$08(a5), d0
	addi.w	#$FFE0, d0
	move.b	d0, $08(a5)
	ror.w	#8, d0
	move.b	d0, $09(a5)
	ror.w	#8, d0
	addq.b	#1, $03(a5)			; SEP : INC $03
CODE_C29E11:
	move.b	#$00, d0
	jsr	CODE_C106AD
	move.b	d0, d1				; TAX (X8, d1 high = 0) : BEQ
	beq	CODE_C29E21
	move.b	#$06, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	rts

CODE_C29E21:
	jsr	CODE_C102A9
	jsr	CODE_C03C17
	jsr	CODE_C2A05A
	rts

CODE_C29E2D:
	move.b	$03(a5), d0
	bne	CODE_C29E46
	clr.b	$18(a5)				; REP : STZ $18 (16)
	clr.b	$19(a5)
	clr.b	$1A(a5)				; STZ $1A (16)
	clr.b	$1B(a5)
	move.w	#$FFD0, d0			; LDA #$FFD0 : STA $1D (16)
	move.b	d0, $1D(a5)
	move.b	#$FF, $1E(a5)
	clr.b	$1C(a5)				; SEP : STZ $1C
	move.b	#$20, d0
	move.b	d0, $32(a5)
	addq.b	#1, $03(a5)
CODE_C29E46:
	jsr	CODE_C03C17
	jsr	CODE_C1028F
	move.b	$19(a5), d0
	cmpi.b	#$03, d0
	bne	CODE_C29E58
	clr.b	$1D(a5)				; (not run in the reference)
	clr.b	$1E(a5)
CODE_C29E58:
	subq.b	#1, $32(a5)
	bne	CODE_C29E62
	move.b	#$08, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C29E62:
	jsr	CODE_C2A05A
	rts

CODE_C29E66:
	move.b	$03(a5), d0
	bne	CODE_C29E7E
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	move.w	#$0800, d0			; REP : LDA #$0800 : STA $1A
	move.b	d0, $1A(a5)
	move.b	#$08, $1B(a5)
	move.w	#$03F0, d0			; LDA #$03F0 : STA $18
	move.b	d0, $18(a5)
	move.b	#$03, $19(a5)
	addq.b	#1, $03(a5)			; SEP : INC $03
CODE_C29E7E:
	jsr	CODE_C03C17
	jsr	CODE_C102A9
	move.b	$2D(a5), d1			; REP #$30 : LDX $2C (16)
	lsl.w	#8, d1
	move.b	$2C(a5), d1
	lea	(W).w, a0
	move.b	$06(a0,d1.w), d0		; LDA.w $0005,x (16)
	lsl.w	#8, d0
	move.b	$05(a0,d1.w), d0
	andi.w	#$00FF, d1			; SEP #$30 (moved up: flags come from CMP)
	addi.w	#$FFE7, d0			; CLC : ADC #$FFE7
	move.b	$06(a5), d3			; CMP $05 (16)
	lsl.w	#8, d3
	move.b	$05(a5), d3
	cmp.w	d3, d0
	bhs	CODE_C29E9D			; BCS
	move.b	#$0A, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C29E9D:
	jsr	CODE_C2A05A
	rts
