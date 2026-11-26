; ---------------------------------------------------------------------------
; unit103: bank C0 script/text command handlers (script pointer [$78]),
; tilemap-row writer into the $7EE000 queue, task launchers, and the
; stage-intro palette/task sequencer CODE_C0174E.
; Translated from build/work/unit103.txt. D = 0 throughout unless noted.
; ---------------------------------------------------------------------------

; Local helper: a0 = Genesis address of the 24-bit SNES pointer at $78-$7A.
; Keeps all data registers.
CODE_C01395_ptr:
	move.l	d0, -(sp)
	moveq	#0, d0
	move.b	(W+$7A).w, d0
	swap	d0
	move.b	(W+$79).w, d0
	lsl.w	#8, d0
	move.b	(W+$78).w, d0
	jsr	GenSnesPtr
	move.l	(sp)+, d0
	rts

; -- CODE_C01395: $F7 = next script byte ----------------------------------------
CODE_C01395:
	bsr	CODE_C01395_ptr
	move.b	(a0), d0			; LDA [$78]
	move.b	d0, (W+$F7).w
	addq.b	#1, (W+$78).w			; INC $78 : BNE
	bne.s	CODE_C0139F
	addq.b	#1, (W+$79).w
CODE_C0139F:
	rts

; -- CODE_C013A0: $F4 = next script byte ----------------------------------------
CODE_C013A0:
	bsr	CODE_C01395_ptr
	move.b	(a0), d0
	move.b	d0, (W+$F4).w
	addq.b	#1, (W+$78).w
	bne.s	CODE_C013AA
	addq.b	#1, (W+$79).w
CODE_C013AA:
	rts

; -- CODE_C013AB: $7B-$7C = next script word; $78 += 2 (16-bit) ----------------
CODE_C013AB:
	bsr	CODE_C01395_ptr
	move.b	1(a0), d0			; LDA [$78] (16, any alignment)
	lsl.w	#8, d0
	move.b	(a0), d0
	STWB	d0, (W+$7B).w, (W+$7C).w	; STA $7B (odd)
	LDW	(W+$78).w, d0			; LDA $78 : INC : INC : STA $78
	addq.w	#2, d0
	STW	d0, (W+$78).w
	rts

; -- CODE_C013FC / C013FF: scroll $B8 by $7C per frame, Y rows ----------------
CODE_C013FC:
	bsr	CODE_C01395_ptr
	move.b	(a0), d0			; LDA [$78]
	moveq	#0, d2				; TAY (X8)
	move.b	d0, d2
CODE_C013FF:
	move.b	(W+$7B).w, d0			; LDA $7B : CLC : ADC $7D
	add.b	(W+$7D).w, d0			; X = carry, kept until ADC $B8
	move.b	d0, (W+$7D).w
	LDW	(W+$B8).w, d0			; (move/ror/andi keep X)
	andi.w	#$01F8, d0
	STW	d0, (W+$00).w
	moveq	#0, d0				; LDA $7C : AND #$00FF (moveq keeps X)
	move.b	(W+$7C).w, d0
	LDW	(W+$B8).w, d3
	addx.w	d3, d0				; ADC $B8 with the carry from ADC $7D
	STW	d0, (W+$B8).w
	andi.w	#$01F8, d0
	LDW	(W+$00).w, d3
	cmp.w	d3, d0				; CMP $00 : BNE
	bne.s	CODE_C01426
	jsr	CODE_C00114
	bra	CODE_C013FF

CODE_C01426:
	move.w	d2, -(sp)			; PHY
	subi.w	#$0008, d0			; SEC : SBC #$0008
	andi.w	#$01F8, d0
	lsl.w	#2, d0				; ASL : ASL
	STW	d0, (W+$00).w
	move.w	d0, d3
	LDW	(W+$7E).w, d0
	andi.w	#$07E0, d0
	add.w	d3, d0				; CLC : ADC $00
	andi.w	#$07FF, d0
	addi.w	#$0800, d0			; CLC : ADC #$0800
	move.w	d0, d2				; REP #$10 : TAY
	move.b	(W+$CE).w, d1			; LDX $CD (16, odd)
	lsl.w	#8, d1
	move.b	(W+$CD).w, d1
	lea	(WRAM7E+$6000).l, a0		; $7EE000
	move.w	#$0080, d0			; STA.l $7EE000,x
	move.b	d0, (a0,d1.w)
	clr.b	1(a0,d1.w)
	move.w	#$0040, d0			; STA.l $7EE003,x
	move.b	d0, 3(a0,d1.w)
	clr.b	4(a0,d1.w)
	move.w	d2, d0				; TYA : STA.l $7EE001,x
	move.b	d0, 1(a0,d1.w)
	move.w	d0, d3
	lsr.w	#8, d3
	move.b	d3, 2(a0,d1.w)
	addq.w	#4, d1				; INX x4
	moveq	#0, d0				; LDA #$0000
	move.w	#$0020, d2			; LDY #$0020
CODE_C01463:
	clr.b	(a0,d1.w)			; STA.l $7EE000,x (16)
	clr.b	1(a0,d1.w)
	addq.w	#2, d1
	subq.w	#1, d2
	bne.s	CODE_C01463
	move.b	d1, (W+$CD).w			; STX $CD (16, odd)
	move.w	d1, d3
	lsr.w	#8, d3
	move.b	d3, (W+$CE).w
	andi.w	#$00FF, d1			; SEP #$10
	move.w	(sp)+, d2			; PLY
	subq.b	#1, d2				; DEY : BEQ
	beq.s	CODE_C01479
	jsr	CODE_C00114
	bra	CODE_C013FF

CODE_C01479:
	LDW	(W+$B8).w, d0
	andi.w	#$01F8, d0
	STW	d0, (W+$B8).w
	LDW	(W+$78).w, d3			; INC.b $78 (A16: 16-bit)
	addq.w	#1, d3
	STW	d3, (W+$78).w
	rts

; -- CODE_C014E9: wait $F8 frames (next script byte) unless skipped ----------
CODE_C014E9:
	bsr	CODE_C01395_ptr
	move.b	(a0), d0
	move.b	d0, (W+$F8).w
	addq.b	#1, (W+$78).w
	bne.s	CODE_C014F3
	addq.b	#1, (W+$79).w
CODE_C014F3:
	bsr	CODE_C01611
	bne.s	CODE_C01504
	bsr	CODE_C0161B
	bne.s	CODE_C01504
	jsr	CODE_C00114
	subq.b	#1, (W+$F8).w			; DEC $F8 : BNE
	bne.s	CODE_C014F3
CODE_C01504:
	rts

; -- CODE_C01505: $F5 = next text row ----------------------------------------
CODE_C01505:
	LDW	(W+$7E).w, d0
	andi.w	#$001F, d0
	STW	d0, (W+$00).w
	move.w	d0, d3
	move.b	(W+$F6).w, d0			; LDA $F5 (16, odd)
	lsl.w	#8, d0
	move.b	(W+$F5).w, d0
	andi.w	#$07E0, d0
	addi.w	#$0020, d0
	add.w	d3, d0				; CLC : ADC $00
	andi.w	#$07FF, d0
	STWB	d0, (W+$F5).w, (W+$F6).w
	rts

; -- CODE_C01541: $7E = $F5 = next script word -------------------------------
CODE_C01541:
	bsr	CODE_C01395_ptr
	move.b	1(a0), d0			; LDA [$78] (16)
	lsl.w	#8, d0
	move.b	(a0), d0
	STW	d0, (W+$7E).w
	STWB	d0, (W+$F5).w, (W+$F6).w
	LDW	(W+$78).w, d3			; INC $78 : INC $78 (16-bit)
	addq.w	#2, d3
	STW	d3, (W+$78).w
	rts

CODE_C01550:
	addq.b	#1, (W+$F2).w
	rts

CODE_C01589:
	clr.b	(W+$F3).w
	rts

; -- CODE_C01591: $F9 = next script byte ---------------------------------------
CODE_C01591:
	bsr	CODE_C01395_ptr
	move.b	(a0), d0
	move.b	d0, (W+$F9).w
	addq.b	#1, (W+$78).w
	bne.s	CODE_C0159B
	addq.b	#1, (W+$79).w
CODE_C0159B:
	rts

; -- CODE_C015A9: sound command = next script byte, then wait a frame ---------
CODE_C015A9:
	bsr	CODE_C01395_ptr
	move.b	(a0), d0
	jsr	CODE_C030B7
	addq.b	#1, (W+$78).w
	bne.s	CODE_C015B5
	addq.b	#1, (W+$79).w
CODE_C015B5:
	jsr	CODE_C00114
	rts

CODE_C01606:
	clr.w	(W+$B8).w			; STZ $B8 (16)
	LDW	(W+$7E).w, d0
	STWB	d0, (W+$F5).w, (W+$F6).w
	rts

; Z = 1 when $F3 == 0 or no button bit $10 in $0C41 (Z-flag return).
CODE_C01611:
	move.b	(W+$F3).w, d0
	beq.s	CODE_C0161A
	move.b	(W+$0C41).w, d0
	andi.b	#$10, d0
CODE_C0161A:
	rts

CODE_C0161B:
	move.b	(W+$F3).w, d0
	beq.s	CODE_C01624
	move.b	(W+$0C41).w, d0
	andi.b	#$C0, d0
CODE_C01624:
	rts

; -- CODE_C01625: start task $C0125E in slot $40 -------------------------------
CODE_C01625:
	move.w	#$125E, d0
	STW	d0, (W+$2C).w			; STA.w $002C
	move.w	#$0040, d1			; LDX #$40 (X8)
	jsr	CODE_C0015B
	rts					; PLP : RTL

; -- CODE_C01739: start task $C0174E in slot $20 -------------------------------
CODE_C01739:
	move.l	a5, -(sp)			; PHD
	moveq	#0, d0				; LDA #$0000 : TCD
	lea	(W).w, a5
	move.w	#$174E, d0
	STW	d0, (W+$2C).w
	move.w	#$0020, d1			; LDX #$20 (X8)
	jsr	CODE_C0015B
	movea.l	(sp)+, a5			; PLD
	rts					; PLP : RTL

; -- CODE_C0174E: task: palette/sub-task sequence from DATA_80EF48 -----------
; DATA_80EF48[$0B73*2] + $0B7D*2 -> word -> list offset (bank $80 ROM).
CODE_C0174E:
	moveq	#0, d0				; Genesis: per-stage palette plan
	move.b	(W+$0B73).w, d0
	andi.w	#$0F, d0
	lea	GenStagePlanTab, a0
	move.b	(a0,d0.w), d0
	jsr	GenSetPlan
	moveq	#0, d0
	move.b	(W+$0B7D).w, d0			; LDA $0B7D : AND #$FF : ASL
	add.w	d0, d0
	STW	d0, (W+$00).w
	moveq	#0, d0
	move.b	(W+$0B73).w, d0
	add.w	d0, d0
	move.w	d0, d1				; TAX
	lea	(DATA_80EF48).l, a4
	move.b	1(a4,d1.w), d0			; LDA DATA_80EF48,x (16)
	lsl.w	#8, d0
	move.b	(a4,d1.w), d0
	LDW	(W+$00).w, d3
	add.w	d3, d0				; CLC : ADC $00
	move.w	d0, d1
	move.b	1(a4,d1.w), d0
	lsl.w	#8, d0
	move.b	(a4,d1.w), d0
	move.w	d0, d1				; TAX
CODE_C0176E:
	lea	(DATA_80EF48).l, a4
	move.b	(a4,d1.w), d0			; LDA DATA_80EF48,x (8)
	cmpi.b	#$FF, d0
	bne.s	CODE_C0176E_go
	jmp	CODE_C017E0
CODE_C0176E_go:
	move.b	d0, (W+$98).w
	move.w	d1, -(sp)			; PHX
	move.w	d1, d2				; TXY
	andi.w	#$00FF, d0
	move.w	d0, d1				; TAX
	move.b	2(a4,d2.w), d0			; LDA DATA_80EF48+1,y (16)
	lsl.w	#8, d0
	move.b	1(a4,d2.w), d0
	lsr.w	#4, d0
	lea	(WRAM7E+$7D00).l, a0		; STA.l $7EFD00,x
	move.b	d0, (a0,d1.w)
	move.b	2(a4,d2.w), d3			; LDA +2 : ASL x4 -> carry = bit 4
	move.b	3(a4,d2.w), d0			; LDA +3
	btst	#4, d3				; BCC
	beq.s	CODE_C0179A
	ori.b	#$08, d0
CODE_C0179A:
	lsr.b	#3, d0
	lea	(WRAM7E+$7E00).l, a0		; STA.l $7EFE00,x
	move.b	d0, (a0,d1.w)
	move.w	#$1637, d0
	STW	d0, (W+$2C).w
	move.w	#$0060, d1
	jsr	CODE_C0015B
	move.w	(sp)+, d1			; PLX
	addq.w	#1, d1
CODE_C017B2:
	jsr	CODE_C00114
	move.b	(W+$90).w, d0
	bne.s	CODE_C017B2
	lea	(DATA_80EF48).l, a4
	move.b	1(a4,d1.w), d0			; LDA DATA_80EF48,x (16)
	lsl.w	#8, d0
	move.b	(a4,d1.w), d0
	STWB	d0, (W+$EF).w, (W+$F0).w	; STA $EF (odd)
	addq.w	#2, d1
	jsr	CODE_C017E3
	move.w	#$0000, d0			; LDA #$0000
	lea	(DATA_80EF48).l, a4
	move.b	(a4,d1.w), d0			; LDA DATA_80EF48,x (8)
	move.w	d0, d2				; TAY (X16: all 16 bits)
	move.b	1(a4,d1.w), d0
	addq.w	#2, d1
	move.w	d1, -(sp)			; PHX
	move.w	d2, d1				; TYX
	jsr	CODE_C008F4
	move.w	(sp)+, d1			; PLX
	jsr	CODE_C00114
	bra	CODE_C0176E
