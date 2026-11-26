; ---------------------------------------------------------------------------
; unit118: bank C1 object slot allocation / clearing helpers
; (CODE_C107BC .. CODE_C10CA5). Translated from build/work/unit118.txt.
; Slot finders (C10831 .. C108C5) return with X16: on success Z=1, C=0,
; A = 0 and d1.w = the free slot's address; on failure Z=0, C=1, A.b = 1.
; Also includes CODE_C10818/C1081A/C1081D (never run in the reference
; playthrough, target of DATA_C10810).
; ---------------------------------------------------------------------------

; -- CODE_C107BC: failure tail of CODE_C1077E (PLP : CLC : RTL) -----------------
CODE_C107BC:
	andi.w	#$00FF, d1			; PLP back to the X8 caller (C1077E is
	andi.w	#$00FF, d2			; only called in X8): clear X/Y high bytes
	andi	#$EE, ccr			; CLC
	rts

; -- CODE_C107BF: A = count class (A8 X8, D = object) --------------------------
; Picks a random entry: A = rand, X = A*8-1 (start index into DATA_809413),
; subtract weights until borrow; Y = picked index (0..6).
CODE_C107BF:
	tst.b	d0				; CMP #$00
	beq	CODE_C107DB
	addq.b	#1, d0				; INC
	lsl.b	#3, d0				; ASL x3
	subq.b	#1, d0				; DEC
	move.b	d0, d1				; TAX (X8, high byte already 0)
	moveq	#0, d2				; LDY #$00
	jsr	CODE_C1023D
CODE_C107CF:
	lea	DATA_809413, a0
	sub.b	(a0,d1.w), d0			; SEC : SBC.w DATA_809413,x
	bcs	CODE_C107DC			; BCC (borrow)
	subq.b	#1, d1				; DEX
	addq.b	#1, d2				; INY
	cmpi.b	#$07, d2			; CPY #$07
	bne	CODE_C107CF
CODE_C107DB:
	rts

CODE_C107DC:
	move.b	d2, (W+$0000).w			; STY.w $0000
	bsr	CODE_C10893			; returns X16
	bne	CODE_C10808
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x
	move.b	#$1F, d0
	move.b	d0, $0A(a0,d1.w)		; STA.w $000A,x
	move.b	(W+$0000).w, d0			; LDA.w $0000
	move.b	d0, $0B(a0,d1.w)		; STA.w $000B,x
	move.w	#$0000, d0			; REP : LDA #$0000
	move.b	d0, $0C(a0,d1.w)		; STA.w $000C,x (16)
	move.b	d0, $0D(a0,d1.w)
	move.b	$06(a5), d0			; LDA $05 (16)
	lsl.w	#8, d0
	move.b	$05(a5), d0
	move.b	d0, $05(a0,d1.w)		; STA.w $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	move.b	$09(a5), d0			; LDA $08 (16)
	lsl.w	#8, d0
	move.b	$08(a5), d0
	move.b	d0, $08(a0,d1.w)		; STA.w $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	STW	d1, (W+$0010).w			; STX.w $0010
CODE_C10808:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C1080B: JMP (DATA_C10810,x) with carry clear, A16 X16 ----------------
CODE_C1080B:
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C10810_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C10810_68k:
	dc.l	CODE_C1081A
	dc.l	CODE_C1083D
	dc.l	CODE_C1086F
	dc.l	CODE_C10895

; -- CODE_C10818: find free slot in $16C0-$19BF (step $30) ---------------------
; Not in any unit (never run); translated from the disassembly.
CODE_C10818:
CODE_C1081A:
	move.w	#$16C0, d1			; LDX #$16C0
	lea	(W).w, a0
CODE_C1081D:
	move.w	(a0,d1.w), d0			; LDA.w $0000,x (zero test only)
	beq	CODE_C10886
	move.w	d1, d0				; TXA : ADC #$0030 (C clear)
	addi.w	#$0030, d0
	move.w	d0, d1
	cmpi.w	#$19C0, d1
	blo	CODE_C1081D
	move.b	#$01, d0			; SEP #$20 : LDA #$01
	ori	#$11, ccr			; C = 1 (CPX), Z = 0 (LDA)
	rts

; -- CODE_C10831: find free slot after D (D+$20 ..), step $20 to $15C0 --------
CODE_C10831:
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	addi.w	#$0020, d0			; ADC #$0020 (REP #$31: C clear)
	move.w	d0, d1				; TAX
	bra	CODE_C10840			; CLC : BRA

CODE_C1083B:
CODE_C1083D:
	move.w	#$10C0, d1			; LDX #$10C0
CODE_C10840:
	lea	(W).w, a0
CODE_C10840_lp:
	move.b	1(a0,d1.w), d0			; LDA.w $0000,x (X may be odd: bytes)
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	beq	CODE_C10886
	move.w	d1, d0				; TXA : ADC #$0020
	addi.w	#$0020, d0
	move.w	d0, d1
	cmpi.w	#$15C0, d1
	blo	CODE_C10840_lp
	move.b	#$01, d0
	ori	#$11, ccr
	rts

; -- CODE_C10854: $15C0-$16BF step $20 ----------------------------------------
CODE_C10854:
	move.w	#$15C0, d1
	lea	(W).w, a0
CODE_C10859:
	move.w	(a0,d1.w), d0
	beq	CODE_C10886
	move.w	d1, d0
	addi.w	#$0020, d0
	move.w	d0, d1
	cmpi.w	#$16C0, d1
	blo	CODE_C10859
	move.b	#$01, d0
	ori	#$11, ccr
	rts

; -- CODE_C1086D: $1E60-$1F5F step $10 ----------------------------------------
CODE_C1086D:
CODE_C1086F:
	move.w	#$1E60, d1
	lea	(W).w, a0
CODE_C10872:
	move.w	(a0,d1.w), d0
	beq	CODE_C10886
	move.w	d1, d0
	addi.w	#$0010, d0
	move.w	d0, d1
	cmpi.w	#$1F60, d1
	blo	CODE_C10872
	move.b	#$01, d0
	ori	#$11, ccr
	rts

; Found: SEP #$22 (A8, Z = 1); carry is clear here on the SNES.
CODE_C10886:
	andi	#$EE, ccr
	ori	#$04, ccr
	rts

; -- CODE_C10889: find free slot after D (D+$40 ..), step $40 to $1DC0 --------
CODE_C10889:
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	addi.w	#$0040, d0			; ADC #$0040
	move.w	d0, d1
	bra	CODE_C10898

CODE_C10893:
CODE_C10895:
	move.w	#$19C0, d1
CODE_C10898:
	lea	(W).w, a0
CODE_C10898_lp:
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	beq	CODE_C10886
	move.w	d1, d0
	addi.w	#$0040, d0
	move.w	d0, d1
	cmpi.w	#$1DC0, d1
	blo	CODE_C10898_lp
	move.b	#$01, d0
	ori	#$11, ccr
	rts

; -- CODE_C108AC: $0CC0-$0EBF step $40 ----------------------------------------
CODE_C108AC:
	move.w	#$0CC0, d1
	lea	(W).w, a0
CODE_C108B1:
	move.w	(a0,d1.w), d0
	beq	CODE_C10886
	move.w	d1, d0
	addi.w	#$0040, d0
	move.w	d0, d1
	cmpi.w	#$0EC0, d1
	blo	CODE_C108B1
	move.b	#$01, d0
	ori	#$11, ccr
	rts

; -- CODE_C108C5: $0EC0-$10BF step $40 ----------------------------------------
CODE_C108C5:
	move.w	#$0EC0, d1
	lea	(W).w, a0
CODE_C108CA:
	move.w	(a0,d1.w), d0
	beq	CODE_C10886
	move.w	d1, d0
	addi.w	#$0040, d0
	move.w	d0, d1
	cmpi.w	#$10C0, d1
	blo	CODE_C108CA
	move.b	#$01, d0
	ori	#$11, ccr
	rts

; -- CODE_C108DE / C108EF: free the object at D --------------------------------
; C108DE first clears the byte at $7E:($0C) if $0C is negative (a link back).
CODE_C108DE:
	move.b	$0D(a5), d1			; REP #$10 : LDX $0C (16)
	lsl.w	#8, d1
	move.b	$0C(a5), d1
	tst.w	d1
	bpl.s	CODE_C108DE_pos
	move.b	#$00, d0			; LDA #$00
	lea	(W).w, a0			; STA.l $7E0000,x (signed index reaches
	move.b	d0, (a0,d1.w)			;  $7E:8000-FFFF at $FF0000+)
CODE_C108DE_pos:
	andi.w	#$00FF, d1			; final PLP back to X8 (see notes)
	bra	CODE_C108F0

CODE_C108EF:
CODE_C108F0:
	clr.b	$00(a5)				; STZ $00 (16)
	clr.b	$01(a5)
	clr.b	$02(a5)				; STZ $02
	clr.b	$03(a5)
	clr.b	$0E(a5)				; STZ $0E
	clr.b	$0F(a5)
	clr.b	$0C(a5)				; STZ $0C
	clr.b	$0D(a5)
	rts					; PLP : RTL

; -- CODE_C109AE: clear slots $0EC0-$10BF (step $40) ---------------------------
CODE_C109AE:
	move.l	a5, -(sp)			; PHD
	move.w	#$0000, d0			; LDA #$0000
	lea	(W).w, a5			; TCD
	move.w	#$0EC0, d1
CODE_C109B9:
	clr.b	$00(a5,d1.w)
	clr.b	$01(a5,d1.w)
	clr.b	$02(a5,d1.w)
	clr.b	$03(a5,d1.w)
	clr.b	$0E(a5,d1.w)
	clr.b	$0F(a5,d1.w)
	clr.b	$0C(a5,d1.w)
	clr.b	$0D(a5,d1.w)
	move.w	d1, d0				; TXA : CLC : ADC #$0040
	addi.w	#$0040, d0
	move.w	d0, d1
	cmpi.w	#$10C0, d0
	blo	CODE_C109B9
	movea.l	(sp)+, a5			; PLD
	andi.w	#$00FF, d1			; PLP (X8)
	andi.w	#$00FF, d2
	rts

; -- CODE_C109CF: free active, non-bit7 objects in $19C0-$1DBF (step $40) ------
CODE_C109CF:
	move.l	a5, -(sp)
	move.w	#$0000, d0
	lea	(W).w, a5
	move.w	#$19C0, d1
CODE_C109DA:
	move.b	$01(a5,d1.w), d0		; LDA $00,x (16)
	lsl.w	#8, d0
	move.b	$00(a5,d1.w), d0
	tst.w	d0
	beq	CODE_C109FC
	andi.w	#$0080, d0
	bne	CODE_C109FC
	move.b	$0D(a5,d1.w), d0		; LDA $0C,x (16)
	lsl.w	#8, d0
	move.b	$0C(a5,d1.w), d0
	tst.w	d0
	bpl	CODE_C109F4
	move.w	d1, d2				; TXY
	move.w	d0, d1				; TAX
	move.b	#$00, d0			; SEP : LDA #$00
	move.b	d0, (a5,d1.w)			; STA.l $7E0000,x (a5 = W, signed index)
	move.w	d2, d1				; REP : TYX
CODE_C109F4:
	clr.b	$00(a5,d1.w)
	clr.b	$01(a5,d1.w)
	clr.b	$02(a5,d1.w)
	clr.b	$03(a5,d1.w)
	clr.b	$0E(a5,d1.w)
	clr.b	$0F(a5,d1.w)
	clr.b	$0C(a5,d1.w)
	clr.b	$0D(a5,d1.w)
CODE_C109FC:
	move.w	d1, d0
	addi.w	#$0040, d0
	move.w	d0, d1
	cmpi.w	#$1DC0, d0
	blo	CODE_C109DA
	movea.l	(sp)+, a5
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts

; -- CODE_C10A0A: same for $10C0-$15BF (step $20) ------------------------------
CODE_C10A0A:
	move.l	a5, -(sp)
	move.w	#$0000, d0
	lea	(W).w, a5
	move.w	#$10C0, d1
CODE_C10A15:
	move.b	$01(a5,d1.w), d0
	lsl.w	#8, d0
	move.b	$00(a5,d1.w), d0
	tst.w	d0
	beq	CODE_C10A37
	andi.w	#$0080, d0
	bne	CODE_C10A37
	move.b	$0D(a5,d1.w), d0
	lsl.w	#8, d0
	move.b	$0C(a5,d1.w), d0
	tst.w	d0
	bpl	CODE_C10A2F
	move.w	d1, d2				; TXY
	move.w	d0, d1				; TAX
	move.b	#$00, d0
	move.b	d0, (a5,d1.w)			; STA.l $7E0000,x
	move.w	d2, d1				; TYX
CODE_C10A2F:
	clr.b	$00(a5,d1.w)
	clr.b	$01(a5,d1.w)
	clr.b	$02(a5,d1.w)
	clr.b	$03(a5,d1.w)
	clr.b	$0E(a5,d1.w)
	clr.b	$0F(a5,d1.w)
	clr.b	$0C(a5,d1.w)
	clr.b	$0D(a5,d1.w)
CODE_C10A37:
	move.w	d1, d0
	addi.w	#$0020, d0
	move.w	d0, d1
	cmpi.w	#$15C0, d0
	blo	CODE_C10A15
	movea.l	(sp)+, a5
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts

; -- CODE_C10CA5: player (D = $0C00) init / respawn (A16 X8 on entry) ---------
CODE_C10CA5:
	move.l	a5, -(sp)			; PHD
	move.w	#$0C00, d0			; LDA #$0C00
	lea	(W+$0C00).w, a5			; TCD
	move.b	$06(a5), d0			; LDA $05 (16)
	lsl.w	#8, d0
	move.b	$05(a5), d0
	move.b	d0, $1F(a5)			; STA $1F
	ror.w	#8, d0
	move.b	d0, $20(a5)
	ror.w	#8, d0
	move.b	$09(a5), d0			; LDA $08 (16)
	lsl.w	#8, d0
	move.b	$08(a5), d0
	move.b	d0, $21(a5)			; STA $21
	ror.w	#8, d0
	move.b	d0, $22(a5)
	ror.w	#8, d0
	jsr	CODE_C1023D
	move.b	(W+$1FEC).w, d1			; LDX.w $1FEC (X8)
	bpl.s	CODE_C10CBF
	STW	d0, $40(a5)			; STA $40 (16)
CODE_C10CBF:
	LDW	$40(a5), d0			; LDA $40 : PHA
	move.w	d0, -(sp)
	LDW	$42(a5), d0			; LDA $42 : PHA
	move.w	d0, -(sp)
	LDW	$44(a5), d0			; LDA $44 : PHA
	move.w	d0, -(sp)
	clr.b	$63(a5)				; SEP : STZ $63
	move.b	#$00, d0
	move.b	d0, (W+$0BD7).w			; STA.w $0BD7
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3				; JSR (DATA_C10D21,x)
	add.w	d3, d3
	lea	DATA_C10D21_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03A99
	jsr	CODE_C1250D
	move.b	$65(a5), d3			; ASL $65
	lsl.b	#1, d3
	move.b	d3, $65(a5)
	move.b	$6C(a5), d3			; ASL $6C
	lsl.b	#1, d3
	move.b	d3, $6C(a5)
	move.b	#$40, d0
	move.b	d0, $1C(a5)			; STA $1C
	move.w	#$05F4, d0			; REP : LDA #$05F4 : STA $5B
	move.b	d0, $5B(a5)
	ror.w	#8, d0
	move.b	d0, $5C(a5)
	ror.w	#8, d0
	move.w	#$FA00, d0			; LDA #$FA00 : STA $47
	move.b	d0, $47(a5)
	ror.w	#8, d0
	move.b	d0, $48(a5)
	ror.w	#8, d0
	move.b	(W+$0BFF).w, d0			; SEP : LDA.w $0BFF
	bpl.s	CODE_C10CFC
	move.b	#$FF, d0
	move.b	d0, $1C(a5)
CODE_C10CFC:
	clr.b	$26(a5)				; STZ $26
	jsr	CODE_C12323
	jsr	CODE_C122AF
	jsr	CODE_C1223C
	clr.b	$4F(a5)
	clr.b	$52(a5)
	clr.b	$57(a5)
	jsr	CODE_C127E7
	addq.b	#1, $46(a5)			; INC $46
	move.w	(sp)+, d0			; REP : PLA : STA $44
	STW	d0, $44(a5)
	move.w	(sp)+, d0			; PLA : STA $42
	STW	d0, $42(a5)
	move.w	(sp)+, d0			; PLA : STA $40
	STW	d0, $40(a5)
	movea.l	(sp)+, a5			; PLD
	rts

DATA_C10D21_68k:
	dc.l	CODE_C10EF1
	dc.l	CODE_C1106D
	dc.l	CODE_C10E8F
	dc.l	CODE_C10D2B
	dc.l	CODE_C1100E
