; ---------------------------------------------------------------------------
; unit426: bank C0 - Dr. Light lab / weapon-get cutscene states and dialogue
; script reader (CODE_C05CA6 .. CODE_C05F4C).
; Hand-translated from MM7-Disasm/MM7/Routine_Macros_MM7.asm (lines 12388-12768).
; Entered with D=$1DC0 (a5 = W+$1DC0), A8 X8, DB=$80 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C05CA6 (A8 X8, D=$1DC0) -------------------------------------------
CODE_C05CA6:
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3				; JMP (DATA_C05CAB,x)
	add.w	d3, d3
	lea	DATA_C05CAB_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C05CAB_68k:
	dc.l	CODE_C05CB1
	dc.l	CODE_C05D54
	dc.l	CODE_C05D66

; -- CODE_C05CB1 (A8 X8, D=$1DC0) -------------------------------------------
CODE_C05CB1:
	move.b	#$02, d0			; LDA #$02
	move.b	d0, $02(a5)			; STA $02
	move.w	#$00FF, d0			; LDA #$FF : REP #$30 : AND #$00FF
	move.w	#$9CDA, d1			; LDX #$9CDA
	move.w	#$0000, d2			; LDY #$0000
	cmpi.w	#$0050, d0			; CMP #$0050
	blo	CODE_C05CD8			; BCC
	move.w	#$9D32, d1			; LDX #$9D32
	move.w	#$0002, d2			; LDY #$0002
	cmpi.w	#$00A0, d0			; CMP #$00A0
	blo	CODE_C05CD8			; BCC
	move.w	#$9D8A, d1			; LDX #$9D8A
	move.w	#$0004, d2			; LDY #$0004
CODE_C05CD8:
	STW	d1, (W+$0000).w			; STX $0000
	moveq	#0, d0
	move.b	(W+$0B73).w, d0			; LDA $0B73 : AND #$00FF
	subq.w	#1, d0				; DEC
	LDW	(W+$0000).w, d3
	add.w	d3, d0				; CLC : ADC $0000
	move.w	d0, d1				; TAX
	lea	(SNESROM).l, a0			; DB=$80, X in $9CDA..$9DFF
	moveq	#0, d3
	move.w	d1, d3
	moveq	#0, d0
	move.b	(a0,d3.l), d0			; LDA $0000,x : AND #$00FF
	LDW	(W+$0000).w, d3
	add.w	d3, d0				; CLC : ADC $0000
	STWB	d0, $3D(a5), $3E(a5)		; STA $3D
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	(W+$0B73).w, d1			; LDX $0B73 (X8)
	lea	DATA_809FEC, a0
	move.b	(a0,d1.w), d0			; LDA DATA_809FEC,x
	move.b	d0, (W+$0BEC).w			; STA $0BEC
	move.b	#$40, d0			; LDA #$40
	move.b	d0, $38(a5)			; STA $38
	move.b	d2, d1				; TYX (X8)
	move.w	d1, d3				; JMP (DATA_C05D06,x)
	add.w	d3, d3
	lea	DATA_C05D06_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C05D06_68k:
	dc.l	CODE_C05D0C
	dc.l	CODE_C05D24
	dc.l	CODE_C05D3C

; -- CODE_C05D0C (A8 X8, D=$1DC0) -------------------------------------------
CODE_C05D0C:
	move.b	#$80, d0			; LDA #$80
	move.b	d0, (W+$0BE8).w			; STA $0BE8
	move.b	#$01, d0			; LDA #$01
	move.b	d0, (W+$0BEA).w			; STA $0BEA
	move.b	#$02, d0			; LDA #$02
	move.b	d0, $3F(a5)			; STA $3F
	jsr	CODE_C061C3			; LDA #$02 : JSR CODE_C061C3
	move.b	#$06, d0			; LDA #$06
	jmp	CODE_C061C3

; -- CODE_C05D24 (A8 X8, D=$1DC0) -------------------------------------------
CODE_C05D24:
	move.b	#$80, d0			; LDA #$80
	move.b	d0, (W+$0BE8).w			; STA $0BE8
	move.b	#$01, d0			; LDA #$01
	move.b	d0, (W+$0BEB).w			; STA $0BEB
	move.b	#$03, d0			; LDA #$03
	move.b	d0, $3F(a5)			; STA $3F
	move.b	#$02, d0			; LDA #$02
	jsr	CODE_C061C3
	move.b	#$08, d0			; LDA #$08
	jmp	CODE_C061C3

; -- CODE_C05D3C (A8 X8, D=$1DC0) -------------------------------------------
CODE_C05D3C:
	move.b	#$80, d0			; LDA #$80
	move.b	d0, (W+$0BE8).w			; STA $0BE8
	move.b	#$01, d0			; LDA #$01
	move.b	d0, (W+$0BE9).w			; STA $0BE9
	move.b	#$01, d0			; LDA #$01
	move.b	d0, $3F(a5)			; STA $3F
	move.b	#$02, d0			; LDA #$02
	jsr	CODE_C061C3
	move.b	#$04, d0			; LDA #$04
	jmp	CODE_C061C3

; -- CODE_C05D54 (A8 X8, D=$1DC0) -------------------------------------------
CODE_C05D54:
	move.b	#$40, d0			; LDA #$40
	move.b	d0, (W+$0BE8).w			; STA $0BE8
	addq.b	#2, $02(a5)			; INC $02 : INC $02
	move.b	#$30, d0			; LDA #$30
	move.b	d0, $38(a5)			; STA $38
	move.b	#$FF, d0			; LDA #$FF
	move.b	d0, $40(a5)			; STA $40
	rts

; -- CODE_C05D66 (A8 X8, D=$1DC0) -------------------------------------------
CODE_C05D66:
	move.b	$03(a5), d0			; LDA $03
	bne	CODE_C05DA6
	addq.b	#1, $03(a5)			; INC $03
	moveq	#0, d3				; LDA ($3D) (DB=$80 ROM)
	LDWB	$3D(a5), $3E(a5), d3
	lea	(SNESROM).l, a0
	move.b	(a0,d3.l), d0
	addq.b	#1, d0				; INC
	bne	CODE_C05D81
	moveq	#$01, d2			; LDY #$01
	jsr	CODE_C031AB
	move.b	#$10, d0			; LDA #$10
	move.b	d0, $38(a5)			; STA $38
	addq.b	#2, $01(a5)			; INC $01 : INC $01
	clr.b	$02(a5)				; STZ $02
	rts

CODE_C05D81:
	addq.b	#1, d0				; INC
	bne	CODE_C05D8C
	LDWB	$3D(a5), $3E(a5), d3		; REP #$20 : INC $3D : SEP #$20
	addq.w	#1, d3
	STWB	d3, $3D(a5), $3E(a5)
	bra	CODE_C05D66

CODE_C05D8C:
	bsr	CODE_C05DCF
	jsr	CODE_C2CE03
	bsr	CODE_C05DCF
	cmpi.b	#$80, d0			; CMP #$80
	blo	CODE_C05DA0			; BCC
	andi.b	#$7F, d0			; AND #$7F
	move.b	d0, (W+$0BE8).w			; STA $0BE8
	rts

CODE_C05DA0:
	move.b	$3F(a5), d1			; LDX $3F (X8)
	lea	(W+$0BE8).w, a0
	move.b	d0, (a0,d1.w)			; STA $0BE8,x
	rts

CODE_C05DA6:
	move.b	(W+$00F2).w, d0			; LDA $00F2
	cmp.b	$40(a5), d0			; CMP $40
	beq	CODE_C05DCE
	move.b	d0, $40(a5)			; STA $40
	subq.b	#1, d0				; DEC
	bne	CODE_C05DC5
	bsr	CODE_C05DCF
	cmpi.b	#$80, d0			; CMP #$80
	blo	CODE_C05DBF			; BCC
	andi.b	#$7F, d0			; AND #$7F
	move.b	d0, (W+$0BE8).w			; STA $0BE8
	rts

CODE_C05DBF:
	move.b	$3F(a5), d1			; LDX $3F (X8)
	lea	(W+$0BE8).w, a0
	move.b	d0, (a0,d1.w)			; STA $0BE8,x
	rts

CODE_C05DC5:
	subq.b	#1, d0				; DEC
	bne	CODE_C05DCE
	move.b	#$20, d0			; LDA #$20
	move.b	d0, $38(a5)			; STA $38
	clr.b	$03(a5)				; STZ $03
CODE_C05DCE:
	rts

; -- CODE_C05DCF (A8, D=$1DC0): fetch byte at ($3D) in bank $80 and inc $3D -
CODE_C05DCF:
	moveq	#0, d3
	LDWB	$3D(a5), $3E(a5), d3
	lea	(SNESROM).l, a0
	move.b	(a0,d3.l), d0			; LDA ($3D)
	addq.w	#1, d3				; REP #$20 : INC $3D : SEP #$20
	STWB	d3, $3D(a5), $3E(a5)
	rts

; -- CODE_C05DD8 (A8 X8, D=$1DC0) -------------------------------------------
CODE_C05DD8:
	lea	(W).w, a5			; PEA $0000 : PLD
	move.w	#$0000, d0			; REP #$30 : LDA #$0000
	move.w	#$00FE, d1			; LDX #$00FE
	lea	(SRAM7F+$C000).l, a0
CODE_C05DE4:
	move.w	d0, (a0,d1.w)			; STA $7FC000,x (0 -> even addr)
	subq.w	#2, d1				; DEX : DEX
	bpl	CODE_C05DE4
	move.w	#$00BE, d1			; LDX #$00BE
	lea	(W+$0300).w, a0
	lea	(SRAM7F+$C100).l, a1
CODE_C05DEF:
	move.w	(a0,d1.w), (a1,d1.w)		; LDA $0300,x : STA $7FC100,x
	subq.w	#2, d1				; DEX : DEX
	bpl	CODE_C05DEF
	moveq	#0, d0
	move.b	(W+$0B73).w, d0			; LDA $0B73 : AND #$00FF
	addi.w	#$0109, d0			; CLC : ADC #$0109
	jsr	CODE_C008DC
	move.w	#$0109, d0			; LDA #$0109
	jsr	CODE_C008DC
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$01, d0			; LDA #$01 : TSB $00BA
	or.b	d0, (W+$00BA).w
	move.b	#$2B, d0			; LDA #$2B
	jsr	CODE_C030B7
	lea	(W+$1DC0).w, a5			; PEA $1DC0 : PLD
	addq.b	#2, $01(a5)			; INC $01 : INC $01
	; fall through to CODE_C05E24

; -- CODE_C05E24 (A8 X8, D=$1DC0) -------------------------------------------
CODE_C05E24:
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3				; JSR (DATA_C05E2C,x)
	add.w	d3, d3
	lea	DATA_C05E2C_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jmp	CODE_C06274

DATA_C05E2C_68k:
	dc.l	CODE_C05E3A
	dc.l	CODE_C05E5D
	dc.l	CODE_C05E84
	dc.l	CODE_C05E99
	dc.l	CODE_C05EC6
	dc.l	CODE_C05ED7
	dc.l	CODE_C05EE9

; -- CODE_C05E3A (A8 X8, D=$1DC0) -------------------------------------------
CODE_C05E3A:
	addq.b	#2, $02(a5)			; INC $02 : INC $02
	move.w	#$0100, d0			; REP #$20 : LDA #$0100
	STW	d0, $34(a5)			; STA $34
	move.w	#$FF00, d0			; LDA #$FF00
	STW	d0, $36(a5)			; STA $36
	clr.b	$39(a5)				; SEP #$20 : STZ $39
	clr.b	$3A(a5)				; STZ $3A
	clr.b	$3B(a5)				; STZ $3B
	move.b	#$02, d0			; LDA #$02
	move.b	d0, (W+$00BC).w			; STA $00BC
	move.b	#$20, d0			; LDA #$20
	move.b	d0, (W+$00BD).w			; STA $00BD
	rts

; -- CODE_C05E5D (A8 X8, D=$1DC0) -------------------------------------------
CODE_C05E5D:
	LDW	$36(a5), d0			; REP #$21 : LDA $36
	addq.w	#7, d0				; ADC #$0007 (C=0)
	STW	d0, $36(a5)			; STA $36
	tst.w	d0				; SEP #$20 : BMI (16-bit N flag)
	bmi	CODE_C05E83
	addq.b	#2, $02(a5)			; INC $02 : INC $02
	move.b	#$FF, d0			; LDA #$FF
	move.b	d0, (W+$0BE8).w			; STA $0BE8
	move.b	d0, (W+$0BEA).w			; STA $0BEA
	move.b	d0, (W+$0BE9).w			; STA $0BE9
	move.b	d0, (W+$0BEB).w			; STA $0BEB
	clr.b	$36(a5)				; STZ $36 (8-bit)
	move.b	#$00, d0			; LDA #$00
	jsr	CODE_C061C3
CODE_C05E83:
	rts

; -- CODE_C05E84 (A8 X8, D=$1DC0) -------------------------------------------
CODE_C05E84:
	LDW	$34(a5), d0			; REP #$20 : LDA $34
	subi.w	#$0010, d0			; SEC : SBC #$0010
	STW	d0, $34(a5)			; STA $34
	tst.w	d0
	bpl	CODE_C05E96
	addq.b	#2, $02(a5)			; INC $02 : INC $02
	clr.w	$34(a5)				; STZ $34 (16-bit)
CODE_C05E96:
	rts					; SEP #$20 : RTS

; -- CODE_C05E99 (A8 X8, D=$1DC0) -------------------------------------------
CODE_C05E99:
	move.b	$39(a5), d0			; LDA $39
	addq.b	#4, d0				; CLC : ADC #$04
	cmpi.b	#$1F, d0			; CMP #$1F : BEQ / BCC
	bls	CODE_C05EBB
	addq.b	#2, $02(a5)			; INC $02 : INC $02
	move.b	#$15, d0			; LDA #$15
	move.b	d0, (W+$00BA).w			; STA $00BA
	move.b	#$40, d0			; LDA #$40
	jsr	CODE_C03205
	moveq	#$7E, d2			; LDY #$7E
	jsr	CODE_C0076F
	move.b	#$1F, d0			; LDA #$1F
CODE_C05EBB:
	move.b	d0, $39(a5)			; STA $39
	move.b	d0, $3A(a5)			; STA $3A
	move.b	d0, $3B(a5)			; STA $3B
	jsr	CODE_C061FF
	rts

; -- CODE_C05EC6 (A8 X8, D=$1DC0) -------------------------------------------
CODE_C05EC6:
	subq.b	#1, $39(a5)			; DEC $39
	subq.b	#1, $3A(a5)			; DEC $3A
	subq.b	#1, $3B(a5)			; DEC $3B
	bne	CODE_C05ED2
	addq.b	#2, $02(a5)			; INC $02 : INC $02
CODE_C05ED2:
	jsr	CODE_C061FF
	rts

; -- CODE_C05ED7 (A8 X8, D=$1DC0) -------------------------------------------
CODE_C05ED7:
	move.b	(W+$0B73).w, d0			; LDA $0B73
	addi.b	#$4B, d0			; CLC : ADC #$4B
	move.b	d0, (W+$00F1).w			; STA $00F1
	jsr	CODE_C01625
	addq.b	#2, $02(a5)			; INC $02 : INC $02
	rts

; -- CODE_C05EE9 (A8 X8, D=$1DC0) -------------------------------------------
CODE_C05EE9:
	move.b	(W+$0070).w, d0			; LDA $0070
	bne	CODE_C05EFE
	moveq	#$08, d2			; LDY #$08
	jsr	CODE_C031AB
	moveq	#$02, d1			; LDX #$02
	moveq	#$01, d2			; LDY #$01
	jsr	CODE_C039A6
	move.b	#$01, d0			; LDA #$01
	move.b	d0, $32(a5)			; STA $32
CODE_C05EFE:
	rts

; -- CODE_C05EFF (A8 X8, D=$1DC0) -------------------------------------------
CODE_C05EFF:
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3				; JMP (DATA_C05F04,x)
	add.w	d3, d3
	lea	DATA_C05F04_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C05F04_68k:
	dc.l	CODE_C05F18
	dc.l	CODE_C05F40
	dc.l	CODE_C05F4C
	dc.l	CODE_C05F73
	dc.l	CODE_C05F9A
	dc.l	CODE_C05FC1
	dc.l	CODE_C05FD1
	dc.l	CODE_C05FDB
	dc.l	CODE_C0600C
	dc.l	CODE_C06016

; -- CODE_C05F18 (A8 X8, D=$1DC0) -------------------------------------------
CODE_C05F18:
	move.b	#$50, d0			; LDA #$50
	jsr	CODE_C061BA
	move.b	#$80, d0			; LDA #$80
	move.b	d0, (W+$0BE8).w			; STA $0BE8
	move.b	#$06, d0			; LDA #$06
	move.b	d0, (W+$0BEC).w			; STA $0BEC
	move.b	#$01, d0			; LDA #$01
	move.b	d0, (W+$0BE9).w			; STA $0BE9
	move.b	#$00, d0			; LDA #$00
	move.b	d0, (W+$0BED).w			; STA $0BED
	move.b	#$02, d0			; LDA #$02
	jsr	CODE_C061C3
	move.b	#$04, d0			; LDA #$04
	jsr	CODE_C061C3
	move.b	#$0A, d0			; LDA #$0A
	jmp	CODE_C061C3

; -- CODE_C05F40 (A8 X8, D=$1DC0) -------------------------------------------
CODE_C05F40:
	move.b	#$40, d0			; LDA #$40
	move.b	d0, (W+$0BE8).w			; STA $0BE8
	move.b	#$30, d0			; LDA #$02 : LDA #$30
	jmp	CODE_C061BA

; -- CODE_C05F4C (A8 X8, D=$1DC0) -------------------------------------------
CODE_C05F4C:
	move.b	$03(a5), d1			; LDX $03
	bne	CODE_C05F4C_far
	addq.b	#1, $03(a5)			; INC $03
	move.b	#$54, d0			; LDA #$54
	jsr	CODE_C2CE03
	move.b	#$02, d0			; LDA #$02
	move.b	d0, (W+$0BE9).w			; STA $0BE9
	rts
CODE_C05F4C_far:
	jmp	CODE_C05F5E
