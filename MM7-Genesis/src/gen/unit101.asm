; ---------------------------------------------------------------------------
; unit101: CODE_C00AD1-CODE_C00D7A (bank $C0 stage / menu state machine).
; CODE_C00AD1: per-frame pause/option handling, then CODE_C30740 and
;   CODE_C03D7B; on Start ($A6 bit 4) hands the task over to CODE_C00BC2.
; CODE_C00B7D: Select/abort handler.
; CODE_C00BC2: task main loop dispatching on $DF via DATA_C00BDC.
; CODE_C00C94 / CODE_C00CCF: sub-dispatchers on $E0 / $E1.
; Gap entries (not in any work unit) translated here because they are jump
; table targets / callees of this unit: CODE_C00BB3, CODE_C00D27 (+D41/D42/D58),
;   CODE_C00D8F (+D9D..E08), CODE_C00E33.
; All code runs A8 X8, DB=$80, D=$0000 unless noted.
; ---------------------------------------------------------------------------

CODE_C00AD1:
	move.b	(W+$A6).w, d0			; LDA.w $00A6
	andi.b	#$0C, d0
	beq	CODE_C00AF6
	andi.b	#$08, d0
	beq	CODE_C00AE3
	move.b	(W+$39).w, d0
	beq	CODE_C00AF6
	subq.b	#1, d0				; DEC
	bra	CODE_C00AEA

CODE_C00AE3:
	move.b	(W+$39).w, d0
	cmpi.b	#$02, d0
	bhs	CODE_C00AF6			; BCS
	addq.b	#1, d0				; INC
CODE_C00AEA:
	move.b	d0, (W+$39).w
	move.b	#$14, d0
	jsr	CODE_C03205			; JSL
	move.b	#$F0, d0
	move.b	d0, (W+$E3).w
CODE_C00AF6:
	move.b	(W+$39).w, d0
	cmpi.b	#$02, d0
	bne	CODE_C00B17
	move.b	(W+$A6).w, d0			; LDA.w $00A6
	andi.b	#$03, d0
	beq	CODE_C00B17
	move.b	(WRAM7E+$7FFB).l, d0		; LDA.l $7EFFFB
	eori.b	#$0F, d0
	move.b	d0, (WRAM7E+$7FFB).l		; STA.l $7EFFFB
	jsr	CODE_C031C3
	jsr	CODE_C00BB3
	move.b	#$F0, d0
	move.b	d0, (W+$E3).w
CODE_C00B17:
	clr.b	(W+$09CA).w			; STZ.w $09CA
	move.l	a5, -(sp)			; PHP : PHD (widths: no code)
	jsr	CODE_C30740			; JSL (changes D)
	movea.l	(sp)+, a5			; PLD : PLP (back to A8 X8, D=0)
	jsr	CODE_C03D7B
	move.b	(W+$A6).w, d0
	andi.b	#$10, d0
	beq	CODE_C00B66
	clr.b	(W+$0B76).w
	clr.b	(W+$0BB2).w
	move.b	(W+$39).w, d0
	cmpi.b	#$02, d0
	beq	CODE_C00B66
	jsr	CODE_C039A0
	move.b	(W+$39).w, d0
	beq	CODE_C00B5C
	jsr	CODE_C0684D
	move.b	(W+$0B76).w, d0
	bne	CODE_C00B4D
	move.b	#$08, d0
	move.b	d0, (W+$DF).w
	clr.b	(W+$E0).w
	rts

CODE_C00B4D:
	move.b	(W+$0BB2).w, d0
	beq	CODE_C00B5C
	; REP #$20
	move.w	#$0F4C, d0
	STW	d0, (W+$2C).w			; STA.b $2C: next task entry
	jmp	CODE_C00140

CODE_C00B5C:
	; REP #$20
	move.w	#$0BC2, d0
	STW	d0, (W+$2C).w			; STA.b $2C: next task entry
	jmp	CODE_C00140

CODE_C00B66:
	; SEP #$30 (already X8: X/Y high bytes are 0)
	subq.b	#1, (W+$E3).w			; DEC.b $E3
	bne	CODE_C00B7C
	jsr	CODE_C039A0
	move.b	#$07, d0
	or.b	d0, (W+$CA).w			; TSB.b $CA
	jsr	CODE_C03A25
	move.b	#$02, d0
	move.b	d0, (W+$DF).w
	clr.b	(W+$E0).w
CODE_C00B7C:
	rts

CODE_C00B7D:
	move.b	(W+$A2).w, d0
	andi.b	#$10, d0
	beq	CODE_C00BB2
	move.b	(W+$DF).w, d0
	cmpi.b	#$08, d0
	beq	CODE_C00BB2
	move.w	#$0008, d2			; LDY.b #$08
	jsr	CODE_C031AB
	jsr	CODE_C00170
	jsr	CODE_C039A0
	jsr	CODE_C031B1
	move.b	#$08, d0
	move.b	d0, (W+$DF).w
	clr.b	(W+$E0).w
	clr.b	(W+$E1).w
	clr.b	(W+$E2).w
	jsr	CODE_C039EB
	jsr	CODE_C03A25
	jsr	CODE_C0079D			; JSL
	move.b	#$07, d0
	or.b	d0, (W+$CA).w			; TSB.b $CA
	jsr	CODE_C00114
CODE_C00BB2:
	rts

; gap (not in any work unit): called from CODE_C00B10 and unit100
CODE_C00BB3:
	move.b	(WRAM7E+$7FFB).l, d0		; LDA.l $7EFFFB
	move.w	#$000E, d2			; LDY.b #$0E
	cmpi.b	#$F7, d0
	beq	CODE_C00BBF
	move.w	#$0010, d2			; LDY.b #$10
CODE_C00BBF:
	jmp	CODE_C03B83

; Task entry: main loop of the state machine on $DF.
CODE_C00BC2:
	; REP #$20
	clr.b	(W+$DF).w			; STZ.b $DF (16-bit)
	clr.b	(W+$E0).w
	clr.b	(W+$E1).w			; STZ.b $E1 (16-bit)
	clr.b	(W+$E2).w
	; SEP #$20
CODE_C00BCA:
	move.b	(W+$DF).w, d1			; LDX.b $DF (X8: high byte stays 0)
	move.w	d1, d3				; JSR (DATA_C00BDC,x)
	add.w	d3, d3
	lea	DATA_C00BDC_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	#$04, d0
	; STA.l CODE_C00BD5+$01: write to ROM, ignored by the SNES -> no code
CODE_C00BD5:
	move.b	#$01, d0
	jsr	CODE_C00121
	bra	CODE_C00BCA

CODE_C00BE8:
	move.b	#$02, d0
	move.b	d0, (W+$DF).w
	clr.b	(W+$0B78).w
	clr.b	(W+$0BB1).w
	move.b	#$02, d0
	move.b	d0, (W+$0B81).w
	move.b	#$FE, d0
	andi.b	#$01, (W+$0B77).w		; TRB.w $0B77 (A=$FE)
	move.b	#$80, d0
	move.b	d0, (W+$0B9B).w
	move.b	(W+$0B76).w, d0
	beq	CODE_C00C0B
	move.b	#$04, d0
	move.b	d0, (W+$DF).w
	rts

CODE_C00C0B:
	; REP #$20
	move.w	#$001C, d1			; LDX.b #$1C
	lea	(W+$0B82).w, a0
CODE_C00C0F:
	clr.w	(a0,d1.w)			; STZ.w $0B82,x (16-bit; even address)
	subq.b	#2, d1				; DEX : DEX
	bpl	CODE_C00C0F
	; SEP #$20
	move.b	#$80, d0
	move.b	d0, (W+$0B9B).w
	rts

CODE_C00C1E:
	move.b	#$04, d0
	move.b	d0, (W+$DF).w
	move.b	#$01, d0
	move.b	d0, (W+$0B79).w
	clr.b	(W+$0B7A).w
	clr.b	(W+$0B7B).w
	clr.b	(W+$0B7C).w
	clr.b	(W+$0BA0).w
	clr.b	(W+$0BA1).w
	clr.b	(W+$0BA2).w
	clr.b	(W+$0BA3).w
	clr.b	(W+$0BA4).w
	clr.b	(W+$0B77).w
	clr.b	(W+$0BA6).w
	clr.b	(W+$0BA7).w
	rts

CODE_C00C49:
	jsr	CODE_C03D68
	clr.b	(W+$0BB0).w
	move.b	(W+$0B79).w, d0
	beq	CODE_C00C59
	clr.b	(W+$0B73).w
	if DEBUG
	jsr	GenDebugStage		; debug build: chosen stage
	endif
	bra	CODE_C00C81

CODE_C00C59:
	move.b	(W+$0B7A).w, d0
	bne	CODE_C00C7E
	move.b	(W+$0B85).w, d0
	bpl	CODE_C00C7E
	move.b	(W+$0B87).w, d0
	bpl	CODE_C00C7E
	move.b	(W+$0B89).w, d0
	bpl	CODE_C00C7E
	move.b	(W+$0B91).w, d0
	bpl	CODE_C00C7E
	move.b	#$01, d0
	jsr	CODE_C05B30
	move.b	#$09, d0
	move.b	d0, (W+$0B73).w
	bra	CODE_C00C81

CODE_C00C7E:
	jsr	CODE_C03235
CODE_C00C81:
	move.b	#$06, d0
	move.b	d0, (W+$DF).w
	clr.b	(W+$E0).w
	clr.b	(W+$E1).w
	clr.b	(W+$E2).w
	clr.b	(W+$0B74).w
	if DEBUG
	jsr	GenDebugCp		; debug build: chosen checkpoint
	endif
	move.b	#$01, d0
	move.b	d0, (W+$0B75).w
	rts

CODE_C00C94:
	move.b	(W+$E0).w, d1			; LDX.b $E0
	move.w	d1, d3				; JMP (DATA_C00C99,x)
	add.w	d3, d3
	lea	DATA_C00C99_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C00CA1:
	move.b	#$02, d0
	move.b	d0, (W+$E0).w
	clr.b	(W+$E1).w
	clr.b	(W+$E2).w
	jsr	CODE_C03D68
	jsr	CODE_C00E75
	; SEP #$20
	move.b	(W+$0B73).w, d1		; LDX.w $0B73
	cmpi.b	#$06, d1
	bne	CODE_C00CC1
	move.b	(W+$0BB0).w, d0
	beq	CODE_C00CC1
	move.b	#$34, d0
	bra	CODE_C00CC4

CODE_C00CC1:
	lea	(DATA_808CFE).l, a0
	move.b	(a0,d1.w), d0			; LDA.w DATA_808CFE,x
CODE_C00CC4:
	jsr	CODE_C030C5
	move.w	#$0002, d1			; LDX.b #$02
	move.w	#$0001, d2			; LDY.b #$01
	jsr	CODE_C0394E
	rts

; ROM-mirror check: the four long reads below ($00/$40/$80/$C0:8000+X)
; all map to the same HiROM byte, so on real hardware they always match.
CODE_C00CCF:
	addq.b	#1, (W+$D2).w			; INC.w $00D2
	jsr	CODE_C1023D			; JSL
	move.b	d0, d1				; TAX (X8: high byte stays 0)
	move.w	#$0000, d2			; LDY.b #$00
	lea	(SNESROM+$008000).l, a0		; $00:8000 / $40:8000 / $80:8000 / $C0:8000
	move.b	(a0,d1.w), d0			; LDA.l $008000,x
	cmp.b	(a0,d1.w), d0			; CMP.l $408000,x
	beq	CODE_C00CE4
	addq.b	#1, d2				; INY
CODE_C00CE4:
	cmp.b	(a0,d1.w), d0			; CMP.l $808000,x
	beq	CODE_C00CEB
	addq.b	#1, d2				; INY
CODE_C00CEB:
	cmp.b	(a0,d1.w), d0			; CMP.l $C08000,x
	beq	CODE_C00CF2
	addq.b	#1, d2				; INY
CODE_C00CF2:
	subq.b	#1, d2				; DEY
	bmi	CODE_C00CF8
	addq.b	#1, (W+$0BFF).w			; INC.w $0BFF
CODE_C00CF8:
	jsr	CODE_C0671F
	move.b	(W+$E1).w, d1			; LDX.b $E1
	move.w	d1, d3				; JMP (DATA_C00D00,x)
	add.w	d3, d3
	lea	DATA_C00D00_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C00D08:
	jsr	CODE_C00E40
	move.b	(W+$0BCB).w, d0
	beq	CODE_C00D1B
	move.b	#$06, d0
	move.b	d0, (W+$E1).w
	clr.b	(W+$E2).w
	move.b	#$3C, d0
	move.b	d0, (W+$E3).w
	rts

CODE_C00D1B:
	move.b	(W+$0BDB).w, d0
	beq	CODE_C00D26
	move.b	#$04, d0
	move.b	d0, (W+$E1).w
	clr.b	(W+$E2).w
CODE_C00D26:
	rts

; gap (not in any work unit): DATA_C00D00 entry 2
CODE_C00D27:
	jsr	CODE_C00E40
	move.b	(W+$E2).w, d0
	bne	CODE_C00D42
	move.b	(W+$0BDB).w, d0
	bpl	CODE_C00D41
	addq.b	#1, (W+$E2).w			; INC.b $E2
	move.w	#$0002, d1			; LDX.b #$02
	move.w	#$0001, d2			; LDY.b #$01
	jsr	CODE_C03969
	move.w	#$0008, d2			; LDY.b #$08
	jsr	CODE_C031AB
CODE_C00D41:
	rts

CODE_C00D42:
	move.b	(W+$AD).w, d0			; LDA.w $00AD
	andi.b	#$0F, d0
	bne	CODE_C00D58
	jsr	CODE_C0079D			; JSL
	jsr	CODE_C00170
	move.b	#$04, d0
	move.b	d0, (W+$E0).w
	clr.b	(W+$E1).w
	clr.b	(W+$E2).w
CODE_C00D58:
	rts

CODE_C00D59:
	move.b	(W+$E3).w, d0
	beq	CODE_C00D60
	subq.b	#1, (W+$E3).w			; DEC.b $E3
	rts

CODE_C00D60:
	jsr	CODE_C00E40
	move.b	(W+$E2).w, d0
	beq	CODE_C00D60_e2zero
	jmp	CODE_C00D7B			; BNE CODE_C00D7B (unit102)
CODE_C00D60_e2zero:
	move.b	(W+$0BCB).w, d0
	bmi	CODE_C00D60_neg
	jmp	CODE_C00D8E			; BPL CODE_C00D8E (unit102: RTS)
CODE_C00D60_neg:
	move.w	#$0002, d1			; LDX.b #$02
	move.w	#$0001, d2			; LDY.b #$01
	jsr	CODE_C03969
	addq.b	#1, (W+$E2).w			; INC.b $E2
	move.w	#$0008, d2			; LDY.b #$08
	jsr	CODE_C031AB
	rts

; gap (not in any work unit): DATA_C00C99 entry 2
CODE_C00D8F:
	; LDA $213F : AND #$10 : BEQ CODE_C00D9D -- PPU region bit. The port runs
	; as NTSC (bit clear), so the PAL path (STZ $4200 : JML CODE_C00006) is
	; never taken and the hardware read is dropped.
CODE_C00D9D:
	clr.b	(W+$E0).w
	clr.b	(W+$E1).w
	clr.b	(W+$E2).w
	move.b	(W+$0B73).w, d0
	bne	CODE_C00DB2
	clr.b	(W+$0B79).w
	move.b	#$04, d0
	move.b	d0, (W+$DF).w
	jmp	CODE_C06739

CODE_C00DB2:
	cmpi.b	#$09, d0
	beq	CODE_C00DD2
	cmpi.b	#$0A, d0
	bhs	CODE_C00DF8			; BCS
	add.b	d0, d0				; ASL
	move.b	d0, d1				; TAX (X8: high byte stays 0)
	lea	(W+$0B83).w, a0
	move.b	(a0,d1.w), d0			; LDA.w $0B83,x
	bmi	CODE_C00DDC
	move.b	#$00, d0
	jsr	CODE_C05B30
	move.b	(W+$0B73).w, d0
	add.b	d0, d0				; ASL
	move.b	d0, d1				; TAX
	move.b	#$80, d0
	lea	(W+$0B83).w, a0
	move.b	d0, (a0,d1.w)			; STA.w $0B83,x
	bra	CODE_C00DDC

CODE_C00DD2:
	move.b	#$02, d0
	jsr	CODE_C05B30
	addq.b	#1, (W+$0B7A).w			; INC.w $0B7A
	bra	CODE_C00E08

CODE_C00DDC:
	move.b	(W+$0B7C).w, d0
	bne	CODE_C00E08
	move.w	#$0010, d1			; LDX.b #$10
	lea	(W+$0B83).w, a0
CODE_C00DE3:
	move.b	(a0,d1.w), d0			; LDA.w $0B83,x
	bpl	CODE_C00E08
	subq.b	#2, d1				; DEX : DEX
	bne	CODE_C00DE3
	move.b	#$03, d0
	jsr	CODE_C05B30
	move.b	#$01, d0
	move.b	d0, (W+$0B7C).w
	bra	CODE_C00E08

CODE_C00DF8:
	move.b	(W+$0B7C).w, d0
	addq.b	#1, d0				; INC
	move.b	d0, (W+$0B7C).w
	cmpi.b	#$05, d0
	blo	CODE_C00E08			; BCC
	move.b	#$0A, d0
	move.b	d0, (W+$DF).w
	rts

CODE_C00E08:
	move.b	#$04, d0
	move.b	d0, (W+$DF).w
	jmp	CODE_C06739

; gap (not in any work unit): DATA_C00BDC entry 5
CODE_C00E33:
	jsr	CODE_C0526B
	; REP #$20
	move.w	#$04B5, d0
	STW	d0, (W+$2C).w			; STA.b $2C: next task entry
	jmp	CODE_C00140

; 68k copies of the code-pointer tables (originals stay in ROM for data reads)
	even
DATA_C00BDC_68k:
	dc.l	CODE_C00BE8, CODE_C00C1E, CODE_C00C49, CODE_C00C94
	dc.l	CODE_C00E26, CODE_C00E33
DATA_C00C99_68k:
	dc.l	CODE_C00CA1, CODE_C00CCF, CODE_C00D8F, CODE_C00E0F
DATA_C00D00_68k:
	dc.l	CODE_C00D08, CODE_C00D08, CODE_C00D27, CODE_C00D59
