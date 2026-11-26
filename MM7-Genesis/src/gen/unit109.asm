; ---------------------------------------------------------------------------
; unit109: bank C0 stage tilemap block copy (CODE_C02E46 .. CODE_C03008) and
; the SPC700 program upload CODE_C03015 .. CODE_C030A7.
; Translated from build/work/unit109.txt. Bank C0 code here runs with DB=$81,
; D=0000, A16 X16 (except C03015). DATA_81ADBA is read byte-wise (little-endian).
; CODE_C02EC2/C02EE2 and CODE_C02FEF/C02FFB/C03008 are not in any unit (never
; run in the reference playthrough); they are translated here from the disasm.
; ---------------------------------------------------------------------------

; -- CODE_C02E46: horizontal run copy, then next entry -------------------------
CODE_C02E46:
	bsr	CODE_C02E91
	addq.w	#2, d1				; INX : INX
	lea	(DATA_81ADBA).l, a4
	clr.w	d0
	move.b	1(a4,d1.w), d0			; LDA.w DATA_81ADBA+$01,x : AND #$00FF
	beq.s	CODE_C02E53
	jmp	CODE_C02DED
CODE_C02E53:
	rts

; -- CODE_C02E54: vertical run, split at 16-row boundaries (not run) ----------
CODE_C02E54:
	move.b	(W+$02).w, d0			; SEP #$20 : LDA $02
	lsr.b	#4, d0
	move.b	d0, (W+$0E).w
	move.b	#$10, d0
	sub.b	(W+$0E).w, d0			; SEC : SBC $0E
	move.b	d0, (W+$0E).w
	sub.b	(W+$04).w, d0			; SEC : SBC $04
	bcc	CODE_C02E81			; BCS (no borrow)
	LDW	(W+$04).w, d0			; REP : LDA $04
	LDW	(W+$0E).w, d3
	sub.w	d3, d0				; SEC : SBC $0E
	move.w	d0, -(sp)			; PHA
	LDW	(W+$0E).w, d0
	andi.w	#$00FF, d0
	STW	d0, (W+$04).w
	bsr	CODE_C02EC2
	move.w	(sp)+, d0			; PLA
	STW	d0, (W+$04).w
	bra	CODE_C02E54

CODE_C02E81:
	bsr	CODE_C02EC2
	addq.w	#2, d1
	lea	(DATA_81ADBA).l, a4
	clr.w	d0
	move.b	1(a4,d1.w), d0			; LDA.w DATA_81ADBA+$01,x : AND #$00FF
	beq	CODE_C02E53
	jmp	CODE_C02DED

; Local helper: STA.l $7E2800,x (16-bit, little-endian). X is always even.
; Keeps d0-d2; clobbers d3, a0.
CODE_C02E91_st:
	moveq	#0, d3
	move.w	d1, d3
	addi.w	#$2800+$8000, d3		; $7E:xxxx -> WRAM7E + ((xxxx+$8000)&$FFFF)
	lea	(WRAM7E).l, a0
	move.b	d0, (a0,d3.l)
	ror.w	#8, d0
	move.b	d0, 1(a0,d3.l)
	ror.w	#8, d0
	rts

; -- CODE_C02E91: copy $04 words into a tilemap row ----------------------------
CODE_C02E91:
	move.w	d1, -(sp)			; PHX
	move.w	d1, -(sp)			; PHX
	bsr	CODE_C02EF7
	move.w	(sp)+, d2			; PLY
	lea	(DATA_81ADBA).l, a4
	move.b	2(a4,d2.w), d0			; LDA.w DATA_81ADBA+$01,y
	lsl.w	#8, d0
	move.b	1(a4,d2.w), d0
	LDW	(W+$0C).w, d3
	add.w	d3, d0				; CLC : ADC $0C
	move.w	d0, d2				; TAY
	LDW	(W+$04).w, d0
	add.w	d0, d0				; ASL
	LDW	(W+$0C).w, d3
	add.w	d3, d0				; CLC : ADC $0C
	STW	d0, (W+$0C).w
	LDW	(W+$04).w, d0
	lsl.w	#4, d0
	LDW	(W+$00).w, d3
	add.w	d3, d0				; CLC : ADC $00
	STW	d0, (W+$00).w
CODE_C02EB1:
	move.b	2(a4,d2.w), d0			; LDA.w DATA_81ADBA+$01,y
	lsl.w	#8, d0
	move.b	1(a4,d2.w), d0
	bsr	CODE_C02E91_st			; STA.l $7E2800,x
	addq.w	#2, d2
	addq.w	#2, d1
	LDW	(W+$04).w, d3			; DEC $04 (16)
	subq.w	#1, d3
	STW	d3, (W+$04).w
	tst.w	d3
	bne	CODE_C02EB1
	move.w	(sp)+, d1			; PLX
	rts

; -- CODE_C02EC2: copy $04 words into a tilemap column (not run) ---------------
CODE_C02EC2:
	move.w	d1, -(sp)			; PHX
	move.w	d1, -(sp)			; PHX
	bsr	CODE_C02EF7
	move.w	(sp)+, d2			; PLY
	lea	(DATA_81ADBA).l, a4
	move.b	2(a4,d2.w), d0			; LDA.w DATA_81ADBA+$01,y
	lsl.w	#8, d0
	move.b	1(a4,d2.w), d0
	LDW	(W+$0C).w, d3
	add.w	d3, d0
	move.w	d0, d2				; TAY
	LDW	(W+$04).w, d0
	add.w	d0, d0
	LDW	(W+$0C).w, d3
	add.w	d3, d0
	STW	d0, (W+$0C).w
	LDW	(W+$04).w, d0
	lsl.w	#4, d0
	LDW	(W+$02).w, d3
	add.w	d3, d0				; CLC : ADC $02
	STW	d0, (W+$02).w
CODE_C02EE2:
	move.b	2(a4,d2.w), d0
	lsl.w	#8, d0
	move.b	1(a4,d2.w), d0
	bsr	CODE_C02E91_st			; STA.l $7E2800,x
	addq.w	#2, d2
	move.w	d1, d0				; TXA : CLC : ADC #$0020 : TAX
	addi.w	#$0020, d0
	move.w	d0, d1
	LDW	(W+$04).w, d3			; DEC $04 (16)
	subq.w	#1, d3
	STW	d3, (W+$04).w
	tst.w	d3
	bne	CODE_C02EE2
	move.w	(sp)+, d1			; PLX
	rts

; -- CODE_C02EF7: tilemap offset of the 16x16 cell at ($00,$02) -> X ---------
; Y = ($00>>8) + (($02&$FF00)>>3) indexes the screen layout at [$10]; the
; screen byte read there selects a $200-byte block of $7E2800.
CODE_C02EF7:
	LDW	(W+$00).w, d0
	andi.w	#$FF00, d0
	ror.w	#8, d0				; XBA
	STW	d0, (W+$0E).w
	LDW	(W+$02).w, d0
	andi.w	#$FF00, d0
	lsr.w	#3, d0				; carry out = 0
	LDW	(W+$0E).w, d3
	add.w	d3, d0				; ADC $0E (C=0)
	move.w	d0, d2				; TAY
	LDW	(W+$10).w, d0			; LDA [$10],y : AND #$00FF
	andi.l	#$0000FFFF, d0
	moveq	#0, d3
	move.b	(W+$12).w, d3
	swap	d3
	or.l	d3, d0
	moveq	#0, d3
	move.w	d2, d3
	add.l	d3, d0				; 24-bit pointer + Y
	andi.l	#$00FFFFFF, d0
	jsr	GenSnesPtr
	moveq	#0, d0
	move.b	(a0), d0
	lsl.w	#8, d0				; XBA
	add.w	d0, d0				; ASL
	STW	d0, (W+$0E).w
	LDW	(W+$00).w, d0
	andi.w	#$00F0, d0
	lsr.w	#3, d0				; carry out = 0
	LDW	(W+$0E).w, d3
	add.w	d3, d0				; ADC $0E (C=0)
	STW	d0, (W+$0E).w
	LDW	(W+$02).w, d0
	andi.w	#$00F0, d0
	add.w	d0, d0				; ASL (carry out = 0)
	LDW	(W+$0E).w, d3
	add.w	d3, d0				; ADC $0E (C=0)
	move.w	d0, d1				; TAX
	rts

; -- CODE_C02F29: walk the tile-run list for the visible area ----------------
CODE_C02F29:
	lea	(DATA_81ADBA).l, a4
	move.b	1(a4,d1.w), d0			; LDA.w DATA_81ADBA,x
	lsl.w	#8, d0
	move.b	(a4,d1.w), d0
	addq.w	#1, d1				; INX
	andi.w	#$FF00, d0
	STW	d0, (W+$14).w
	btst	#11, d0				; BIT #$0800
	bne	CODE_C02F43
	move.b	(W+$1DC6).w, d0			; LDA.w $1DC5 (odd)
	lsl.w	#8, d0
	move.b	(W+$1DC5).w, d0
	STW	d0, (W+$24).w
	LDW	(W+$1DC8).w, d0
	STW	d0, (W+$26).w
	bra	CODE_C02F56

CODE_C02F43:
	move.b	(W+$1E16).w, d0			; LDA.w $1E15 (odd)
	lsl.w	#8, d0
	move.b	(W+$1E15).w, d0
	STW	d0, (W+$24).w
	LDW	(W+$1E18).w, d0
	STW	d0, (W+$26).w
	bra	CODE_C02F56

CODE_C02F4F:
	LDW	(W+$2C).w, d0
	addq.w	#7, d0				; CLC : ADC #$0007
	move.w	d0, d1				; TAX
CODE_C02F56:
	STW	d1, (W+$2C).w
	lea	(DATA_81ADBA).l, a4
	move.b	3(a4,d1.w), d0			; LDA.w DATA_81ADBA+$02,x
	lsl.w	#8, d0
	move.b	2(a4,d1.w), d0
	LDW	(W+$08).w, d3
	add.w	d3, d0
	andi.w	#$1FF0, d0
	STW	d0, (W+$00).w
	move.b	5(a4,d1.w), d0			; LDA.w DATA_81ADBA+$04,x
	lsl.w	#8, d0
	move.b	4(a4,d1.w), d0
	LDW	(W+$0A).w, d3
	add.w	d3, d0
	andi.w	#$1FF0, d0
	STW	d0, (W+$02).w
	move.b	2(a4,d1.w), d0			; LDA.w DATA_81ADBA+$01,x
	lsl.w	#8, d0
	move.b	1(a4,d1.w), d0
	andi.w	#$007F, d0
	bne	CODE_C02F77
	rts

CODE_C02F77:
	move.w	d0, d3				; keep bit 0 (LSR carry) across STA
	lsr.w	#1, d0
	STW	d0, (W+$04).w
	btst	#0, d3
	bne	CODE_C02FC8			; BCS
	LDW	(W+$02).w, d0
	addi.w	#$0010, d0
	LDW	(W+$26).w, d3
	sub.w	d3, d0				; SEC : SBC $26
	bcs	CODE_C02F4F			; BCC (borrow)
	cmpi.w	#$00F1, d0
	bhs	CODE_C02F4F
	LDW	(W+$04).w, d0
	STW	d0, (W+$0E).w
	moveq	#0, d2				; LDY #$0000
	LDW	(W+$00).w, d0
CODE_C02F95:
	addi.w	#$0010, d0
	LDW	(W+$24).w, d3
	cmp.w	d3, d0				; CMP $24
	bhs	CODE_C02FA3			; BCS
	LDW	(W+$0E).w, d3			; DEC $0E (16)
	subq.w	#1, d3
	STW	d3, (W+$0E).w
	tst.w	d3
	bne	CODE_C02F95
	bra	CODE_C02F4F

CODE_C02FA3:
	subi.w	#$0010, d0
	STW	d0, (W+$00).w
	LDW	(W+$24).w, d0
	addi.w	#$0100, d0
CODE_C02FAF:
	LDW	(W+$00).w, d3
	cmp.w	d3, d0				; CMP $00
	blo	CODE_C02FBC			; BCC
	addq.w	#1, d2				; INY
	subi.w	#$0010, d0
	LDW	(W+$0E).w, d3			; DEC $0E (16)
	subq.w	#1, d3
	STW	d3, (W+$0E).w
	tst.w	d3
	bne	CODE_C02FAF
CODE_C02FBC:
	tst.w	d2				; CPY #$0000
	beq	CODE_C02F4F
	STW	d2, (W+$04).w
	jsr	CODE_C02B0A
CODE_C02FC6:
	bra	CODE_C02F4F

CODE_C02FC8:
	LDW	(W+$00).w, d0
	addi.w	#$0010, d0
	LDW	(W+$24).w, d3
	sub.w	d3, d0				; SEC : SBC $24
	bcs	CODE_C02FC6			; BCC (borrow)
	cmpi.w	#$0111, d0
	bhs	CODE_C02FC6
	LDW	(W+$04).w, d0
	STW	d0, (W+$0E).w
	moveq	#0, d2				; LDY #$0000
	LDW	(W+$02).w, d0
CODE_C02FE1:
	addi.w	#$0010, d0
	LDW	(W+$26).w, d3
	cmp.w	d3, d0				; CMP $26
	bhs	CODE_C02FEF			; BCS
	LDW	(W+$0E).w, d3			; DEC $0E (16)
	subq.w	#1, d3
	STW	d3, (W+$0E).w
	tst.w	d3
	bne	CODE_C02FE1
	bra	CODE_C02FC6

CODE_C02FEF:
	subi.w	#$0010, d0
	STW	d0, (W+$02).w
	LDW	(W+$26).w, d0
	addi.w	#$00E0, d0
CODE_C02FFB:
	LDW	(W+$02).w, d3
	cmp.w	d3, d0				; CMP $02
	blo	CODE_C03008			; BCC
	addq.w	#1, d2				; INY
	subi.w	#$0010, d0
	LDW	(W+$0E).w, d3			; DEC $0E (16)
	subq.w	#1, d3
	STW	d3, (W+$0E).w
	tst.w	d3
	bne	CODE_C02FFB
CODE_C03008:
	tst.w	d2				; CPY #$0000
	beq	CODE_C02FC6
	STW	d2, (W+$04).w
	jsr	CODE_C02A42
	bra	CODE_C02F4F

; -- CODE_C03015: upload SPC700 program/data set A (IPL transfer) --------------
; The APU is silent on the Genesis: port writes are dropped and every wait loop
; is treated as satisfied (port echoes match). The data walk is kept so the
; registers, $00, $10-$12, $0B50/$0B51 and $7EFFFE end as on the SNES.
; Entry: A8 X8, d0.b = upload set index. Exit: A8 X8, A = 1.
CODE_C03015:
	andi.w	#$00FF, d0			; REP #$30 : AND #$00FF
	STW	d0, (W+$00).w
	move.w	d0, d3
	add.w	d0, d0				; ASL (bit 15 clear -> C = 0)
	add.w	d3, d0				; ADC $00
	move.w	d0, d1				; TAX
	lea	(DATA_C50000).l, a0
	move.b	1(a0,d1.w), d0			; LDA.l DATA_C50000,x (16)
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STW	d0, (W+$10).w
	move.b	2(a0,d1.w), d0			; SEP #$20 : LDA.l DATA_C50000+$02,x
	addi.b	#$C5, d0			; CLC : ADC #DATA_C50000>>16 (SNES bank $C5; the Genesis equate>>16 would be $15)
	move.b	d0, (W+$12).w
	move.b	d1, d0				; TXA (8-bit)
	beq	CODE_C03047
	clr.b	(W+$0B50).w
	clr.b	(W+$0B51).w
	move.b	(WRAM7E+$7FFE).l, d0		; LDA.l $7EFFFE
CODE_C0303E:					; CMP APUPort2 / BNE: wait dropped
CODE_C03043:
	move.b	d2, d0				; TYA : STA APUPort0 (dropped)
CODE_C03047:
	move.w	#$BBAA, d0			; REP : LDA #$BBAA : CMP APUPort0 -> equal
	moveq	#0, d2				; LDY #$0000 (upper word kept 0 for (a1,d2.l))
	move.b	#$CC, d0			; LDA #$CC
	; a1 = Genesis address of [$10] (bank $C5+ ROM, linear in SNESROM)
	move.l	d0, d4
	LDW	(W+$10).w, d0
	andi.l	#$0000FFFF, d0
	moveq	#0, d3
	move.b	(W+$12).w, d3
	swap	d3
	or.l	d3, d0
	jsr	GenSnesPtr
	movea.l	a0, a1
	move.l	d4, d0
	bra	CODE_C03080

CODE_C0305A:
	move.b	(a1,d2.l), d0			; LDA [$10],y
	addq.w	#1, d2
	ror.w	#8, d0				; XBA
	move.b	#$00, d0
	bra	CODE_C0306D

CODE_C03062:
	ror.w	#8, d0				; XBA
	move.b	(a1,d2.l), d0			; LDA [$10],y
	addq.w	#1, d2
	ror.w	#8, d0				; XBA
CODE_C03067:					; CMP APUPort0 / BNE: wait dropped
	addq.b	#1, d0				; INC
CODE_C0306D:					; STA APUPort0 (16): dropped
	subq.w	#1, d1				; DEX
	bne	CODE_C03062
CODE_C03077:					; CMP APUPort0 / BNE: wait dropped (C = 1)
CODE_C0307C:
	addq.b	#4, d0				; ADC #$03 with C = 1
	beq	CODE_C0307C			; (wrapped to 0 -> C = 1 again)
CODE_C03080:
	move.b	d0, -(sp)			; PHA
	move.b	(a1,d2.l), d0			; LDA [$10],y
	ror.w	#8, d0				; XBA
	addq.w	#1, d2
	move.b	(a1,d2.l), d0
	ror.w	#8, d0				; XBA
	move.w	d0, d1				; TAX (16): block size
	addq.w	#1, d2
	move.b	(a1,d2.l), d0
	ror.w	#8, d0				; XBA
	addq.w	#1, d2
	move.b	(a1,d2.l), d0			; STA APUPort3 (dropped)
	addq.w	#1, d2
	ror.w	#8, d0				; XBA : STA APUPort2 (dropped)
	; CPX #$0001 : LDA #$00 : ROL : STA APUPort1 : ADC #$7F -> V = (X >= 1)
	move.b	(sp)+, d0			; PLA : STA APUPort0 (dropped)
CODE_C030A7:					; CMP APUPort0 / BNE: wait dropped
	tst.w	d1				; BVS: V set iff X != 0
	bne	CODE_C0305A
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$01, d0
	move.b	d0, (WRAM7E+$7FFE).l		; STA.l $7EFFFE
	rts
