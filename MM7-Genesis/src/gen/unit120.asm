; ---------------------------------------------------------------------------
; unit120: bank C1 Mega Man (object $0C00) state handlers
; (CODE_C11201 .. CODE_C117D4). Translated from build/work/unit120.txt.
; All code runs with DB=$80, D=$0C00: direct-page accesses use $xx(a5),
; a5 = W+$0C00 (set by the caller). 16-bit direct-page values are accessed
; byte-wise (LDWB/STWB).
; Called routines return SNES carry in 68k C/X and SNES Z in 68k Z.
; ---------------------------------------------------------------------------

CODE_C11201:
	jmp	CODE_C132B7

CODE_C11204:
	jsr	CODE_C12B98
	bcs	CODE_C1121B
	jsr	CODE_C1326E
	jsr	CODE_C12B11
	jsr	CODE_C1283E
	jsr	CODE_C10257
	jsr	CODE_C13063			; Z = result
	bne	CODE_C1121E
CODE_C1121B:
	jmp	CODE_C13293

CODE_C1121E:
	move.b	$17(a5), d0
	andi.b	#$8F, d0
	beq	CODE_C11238
	move.b	$17(a5), d3			; BIT $17 (V = bit 6, used by BVC below)
	move.b	$17(a5), d0
	andi.b	#$0F, d0
	subq.b	#1, d0				; DEC
	move.b	d0, $17(a5)
	moveq	#$09, d1			; LDX #$09 (X8)
	btst	#6, d3				; BVC
	beq.s	CODE_C11232
	addq.b	#1, d1				; INX
CODE_C11232:
	jsr	CODE_C130CD
	jmp	CODE_C132AE

CODE_C11238:
	rts

; -- CODE_C11239: dispatch on $03 through DATA_C1123E -----------------------
CODE_C11239:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C1123E_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_C1123E,x)

DATA_C1123E_68k:
	dc.l	CODE_C11244
	dc.l	CODE_C1124D
	dc.l	CODE_C11249

CODE_C11244:
	move.b	#$09, d0
	jsr	CODE_C13115
CODE_C11249:
	move.b	#$02, d0
	move.b	d0, $03(a5)
CODE_C1124D:
	jsr	CODE_C125B3
	bcs	CODE_C1125C
	moveq	#$0A, d1
	jsr	CODE_C1307B
	moveq	#$09, d1
	jsr	CODE_C1311F
CODE_C1125C:
	jsr	CODE_C1291C
	move.b	$45(a5), d0
	btst	#7, d0				; BIT #$80
	beq	CODE_C11276
	move.b	$41(a5), d0
	btst	#2, d0				; BIT #$04
	beq	CODE_C11273
	jsr	CODE_C12BD5
	bcs	CODE_C1127B
	jmp	CODE_C132D2

CODE_C11273:
	jmp	CODE_C132B7

CODE_C11276:
	jsr	CODE_C13063
	bne	CODE_C1127E
CODE_C1127B:
	jmp	CODE_C1328D

CODE_C1127E:
	move.w	#$FE80, d1			; REP #$10 : LDX #$FE80
	btst	#1, d0				; BIT #$02 (A from CODE_C13063)
	bne.s	CODE_C1128A
	move.w	#$0180, d1
CODE_C1128A:
	STWB	d1, $18(a5), $19(a5)		; STX $18 (16)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	jsr	CODE_C12B98
	bcs	CODE_C1127B
	jsr	CODE_C1326E
	jsr	CODE_C12B11
	jsr	CODE_C1285A
	jsr	CODE_C10257
	rts

CODE_C112A1:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	bne	CODE_C112CA
	LDWB	$5B(a5), $5C(a5), d0		; REP #$20 : LDA $5B
	STWB	d0, $1A(a5), $1B(a5)		; STA $1A
	clr.b	$4C(a5)				; STZ $4C (16)
	clr.b	$4D(a5)
	addq.b	#1, $03(a5)			; SEP #$20 : INC $03
	moveq	#$2F, d1
	jsr	CODE_C125F0
	bcs	CODE_C112C4
	moveq	#$29, d1
	jsr	CODE_C12603
	bcs	CODE_C112C4
	move.b	#$0B, d0
	jsr	CODE_C13115
CODE_C112C4:
	move.b	#$06, d0
	jsr	CODE_C03205
CODE_C112CA:
	moveq	#$2F, d1
	jsr	CODE_C1265D
	bcs	CODE_C112E2
	moveq	#$29, d1
	jsr	CODE_C126BC
	bcs	CODE_C112E2
	moveq	#$0C, d1
	jsr	CODE_C1307B
	moveq	#$0B, d1
	jsr	CODE_C1311F
CODE_C112E2:
	move.b	$41(a5), d0
	btst	#7, d0				; BIT #$80
	beq	CODE_C11318
CODE_C112E8:
	jsr	CODE_C12892
	move.b	$5A(a5), d0
	btst	#0, d0				; BIT #$01
	bne	CODE_C11318
	clr.b	$18(a5)
	clr.b	$19(a5)
	jsr	CODE_C13063
	beq	CODE_C1130A
	move.w	#$FE80, d1			; REP #$10 : LDX #$FE80
	btst	#1, d0				; BIT #$02
	bne.s	CODE_C11306
	move.w	#$0180, d1
CODE_C11306:
	STWB	d1, $18(a5), $19(a5)		; STX $18 (16)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
CODE_C1130A:
	jsr	CODE_C12887
	jsr	CODE_C102A9
	jsr	CODE_C1119A
	move.b	$1B(a5), d0
	bpl	CODE_C1131B
CODE_C11318:
	jmp	CODE_C132C0

CODE_C1131B:
	rts

; -- CODE_C1131C: dispatch on $03 through DATA_C11321 -----------------------
CODE_C1131C:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C11321_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_C11321,x)

DATA_C11321_68k:
	dc.l	CODE_C11343
	dc.l	CODE_C11362
	dc.l	CODE_C1134B
	dc.l	CODE_C11338
	dc.l	CODE_C1132B

; Not in the reference run and in no unit; translated from the disassembly.
CODE_C1132B:
	move.w	#$0400, d0			; REP #$20 : LDA #$0400
	STWB	d0, $1A(a5), $1B(a5)		; STA $1A
	clr.b	$4C(a5)				; STZ $4C (16)
	clr.b	$4D(a5)
	bra	CODE_C1134B			; SEP #$20 : BRA

CODE_C11338:
	LDWB	$08(a5), $09(a5), d0		; REP #$21 : LDA $08
	addi.w	#$0009, d0			; ADC #$0009 (carry clear)
	STWB	d0, $08(a5), $09(a5)		; STA $08
CODE_C11343:
	clr.b	$1A(a5)				; REP #$20 : STZ $1A (16)
	clr.b	$1B(a5)
	clr.b	$4C(a5)				; STZ $4C (16)
	clr.b	$4D(a5)
CODE_C1134B:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	moveq	#$30, d1
	jsr	CODE_C125F0
	bcs	CODE_C11362
	moveq	#$2A, d1
	jsr	CODE_C12603
	bcs	CODE_C11362
	move.b	#$11, d0
	jsr	CODE_C13115
CODE_C11362:
	moveq	#$30, d1
	jsr	CODE_C1265D
	bcs	CODE_C1137A
	moveq	#$2A, d1
	jsr	CODE_C126BC
	bcs	CODE_C1137A
	moveq	#$12, d1
	jsr	CODE_C1307B
	moveq	#$11, d1
	jsr	CODE_C1311F
CODE_C1137A:
	LDWB	$1A(a5), $1B(a5), d0		; REP #$20 : LDA $1A
	tst.w	d0
	beq	CODE_C11388
	LDWB	$47(a5), $48(a5), d3
	cmp.w	d3, d0				; CMP $47
	bhs	CODE_C11388			; BCS
	move.w	d3, d0				; LDA $47
	STWB	d0, $1A(a5), $1B(a5)		; STA $1A
CODE_C11388:
	clr.b	$18(a5)				; STZ $18 (16)
	clr.b	$19(a5)
	jsr	CODE_C13063			; SEP #$20 : JSR
	beq	CODE_C113A1
	move.w	#$FE80, d1			; REP #$10 : LDX #$FE80
	btst	#1, d0				; BIT #$02
	bne.s	CODE_C1139D
	move.w	#$0180, d1
CODE_C1139D:
	STWB	d1, $18(a5), $19(a5)		; STX $18 (16)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
CODE_C113A1:
	jsr	CODE_C12887
	jsr	CODE_C102A9
	jsr	CODE_C1119A
	move.b	$5A(a5), d0
	btst	#1, d0				; BIT #$02
	beq	CODE_C113B4
	jmp	CODE_C132C9

CODE_C113B4:
	rts

CODE_C113B5:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	bne	CODE_C113DC
	addq.b	#1, $03(a5)			; INC $03
	moveq	#$31, d1
	jsr	CODE_C125F0
	bcs	CODE_C113CE
	moveq	#$2B, d1
	jsr	CODE_C12603
	bcs	CODE_C113CE
	move.b	#$13, d0
	jsr	CODE_C13115
CODE_C113CE:
	move.b	#$05, d0
	move.b	d0, $61(a5)
	clr.b	$4C(a5)
	clr.b	$4D(a5)
	move.b	#$07, d0
	jsr	CODE_C03205
CODE_C113DC:
	moveq	#$31, d1
	jsr	CODE_C1265D
	bcs	CODE_C113F4
	moveq	#$2B, d1
	jsr	CODE_C126BC
	bcs	CODE_C113F4
	moveq	#$14, d1
	jsr	CODE_C1307B
	moveq	#$13, d1
	jsr	CODE_C1311F
CODE_C113F4:
	jsr	CODE_C1291C
	jsr	CODE_C1284C
	jsr	CODE_C10257
	jsr	CODE_C12594
	bcc	CODE_C1142A
	move.b	$45(a5), d0
	btst	#7, d0				; BIT #$80
	beq	CODE_C1141A
	move.b	$41(a5), d0
	btst	#2, d0				; BIT #$04
	beq	CODE_C11417
	jsr	CODE_C12BD5
	bcs	CODE_C1141A
	jmp	CODE_C132D2

CODE_C11417:
	jmp	CODE_C132B7

CODE_C1141A:
	jsr	CODE_C13063
	beq	CODE_C1142A
	jsr	CODE_C12B98
	bcs	CODE_C1142A
	jsr	CODE_C12ACD
	jmp	CODE_C132A5

CODE_C1142A:
	subq.b	#1, $61(a5)			; DEC $61
	bne	CODE_C11431
	jmp	CODE_C13293

CODE_C11431:
	move.b	$5A(a5), d0
	btst	#1, d0				; BIT #$02
	bne	CODE_C1143A
	jmp	CODE_C132C0

CODE_C1143A:
	rts

; -- CODE_C117AC: dispatch on $03 through DATA_C117B1 -----------------------
CODE_C117AC:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C117B1_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_C117B1,x)

DATA_C117B1_68k:
	dc.l	CODE_C117B9
	dc.l	CODE_C117C6
	dc.l	CODE_C1180C
	dc.l	CODE_C117FF

CODE_C117B9:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$0D, d0
	jsr	CODE_C03C3C
	jsr	CODE_C11843
CODE_C117C6:
	move.b	$4E(a5), d0
	beq.s	CODE_C117CC
	subq.b	#1, $4E(a5)			; DEC $4E
CODE_C117CC:
	btst	#6, $17(a5)			; BIT $17 : BVS
	bne.s	CODE_C117D4
	move.b	#$04, d0
	move.b	d0, $03(a5)
CODE_C117D4:
	move.b	$41(a5), d0			; REP #$10 : LDA $41
	btst	#6, $14(a5)			; BIT $14 : BVS
	beq.s	CODE_C117D4_nov
	jmp	CODE_C117E8			; (X16 path continues in unit121)
CODE_C117D4_nov:
	move.w	#$0080, d1			; LDX #$0080
	btst	#1, d0				; BIT #$02
	bne.s	CODE_C117D4_b1
	jmp	CODE_C117F2
CODE_C117D4_b1:
	move.w	#$0040, d1			; LDX #$0040
	jmp	CODE_C117F2			; BRA
