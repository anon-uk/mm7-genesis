; ---------------------------------------------------------------------------
; unit167: NMI joypad/RTI epilogue, IRQ handler, camera-offset helpers,
; $7EE000 VRAM queue flush, and dynamic level metatile update routines
; (CODE_C0041D..CODE_C02D62). DB = $80 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C0041D: NMI joypad read & RTI epilogue ----------------------------
; D = $0000, DB = $80, A8 X8 -> A16 X16.
CODE_C0041D:
	; LDA $4212 (!REGISTER_HVBlankFlagsAndJoypadStatus) / LSR / BCS loop skipped
	; REP #$30
	move.b	(W+$A1).w, (W+$A3).w		; LDA $A1 : STA $A3 (16-bit LE, odd)
	move.b	(W+$A2).w, (W+$A4).w
	moveq	#0, d0				; LDA $4218 (!REGISTER_Joypad1Lo) skipped (0)
	move.w	d0, d1				; TAX
	andi.w	#$000F, d0
	beq	CODE_C00435
	moveq	#0, d1				; LDX #$0000
CODE_C00435:
	STWB	d1, (W+$A1).w, (W+$A2).w	; STX $A1 (odd)
	move.w	d1, d0				; TXA
	LDWB	(W+$A3).w, (W+$A4).w, d3
	eor.w	d3, d0				; EOR $A3
	and.w	d1, d0				; AND $A1
	STWB	d0, (W+$A5).w, (W+$A6).w	; STA $A5 (odd)
	move.b	(W+$A7).w, (W+$A9).w		; LDA $A7 : STA $A9 (16-bit LE, odd)
	move.b	(W+$A8).w, (W+$AA).w
	moveq	#0, d0				; LDA $421A (!REGISTER_Joypad2Lo) skipped (0)
	move.w	d0, d1				; TAX
	andi.w	#$000F, d0
	beq	CODE_C0044E
	moveq	#0, d1				; LDX #$0000
CODE_C0044E:
	STWB	d1, (W+$A7).w, (W+$A8).w	; STX $A7 (odd)
	move.w	d1, d0				; TXA
	LDWB	(W+$A9).w, (W+$AA).w, d3
	eor.w	d3, d0				; EOR $A9
	and.w	d1, d0				; AND $A7
	STWB	d0, (W+$AB).w, (W+$AC).w	; STA $AB (odd)
	; REP #$30 : PLB : PLD : PLY : PLX : PLA : RTI
	movea.l	(sp)+, a5
	move.w	(sp)+, d2
	move.w	(sp)+, d1
	move.w	(sp)+, d0
	rte

; -- CODE_C0045F: SNES IRQ handler ------------------------------------------
; Entry: A8/16 X8/16 DB=?? D=???? -> D=$0000, DB=$80, A8 X8.
CODE_C0045F:
	move.w	d0, -(sp)			; REP #$38 : PHA
	move.w	d1, -(sp)			; PHX
	move.w	d2, -(sp)			; PHY
	move.l	a5, -(sp)			; PHD (PHB skipped)
	lea	(W).w, a5			; LDA #$0000 : TCD
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	; LDA $4211 (!REGISTER_IRQEnable / TIMEUP ack) skipped
	moveq	#0, d1
	move.b	(W+$00D7).w, d1			; LDX $00D7
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C00479_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C00479_68k:
	dc.l	CODE_C0048D
	dc.l	CODE_C00497
	dc.l	CODE_C00497
	dc.l	CODE_C00497
	dc.l	CODE_C00497
	dc.l	CODE_C00497
	dc.l	CODE_C00497
	dc.l	CODE_C00497
	dc.l	CODE_C00497
	dc.l	CODE_C00499

; -- CODE_C0048D: IRQ handler 0 (clear $D5 and RTI) -------------------------
CODE_C0048D:
	clr.b	(W+$D5).w			; STZ $D5
	; REP #$30 : PLB : PLD : PLY : PLX : PLA : RTI
	movea.l	(sp)+, a5
	move.w	(sp)+, d2
	move.w	(sp)+, d1
	move.w	(sp)+, d0
	rte

; -- CODE_C024E7: set object X/Y = camera ($1DC5/$1DC8) + offset ($27/$29) --
; D = $1E10 (a5), DB = $80, A16 X8.
CODE_C024E7:
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0	; LDA $1DC5 (odd)
	LDWB	$27(a5), $28(a5), d3
	add.w	d3, d0				; CLC : ADC $27
	STWB	d0, $05(a5), $06(a5)		; STA $05
	LDW	(W+$1DC8).w, d0			; LDA $1DC8 (even)
	LDWB	$29(a5), $2A(a5), d3
	add.w	d3, d0				; CLC : ADC $29
	STWB	d0, $08(a5), $09(a5)		; STA $08
	rts

; -- CODE_C02561: set object X/Y = (cameraX>>1, cameraY) + offset ($27/$29) -
; D = $1E10 (a5), DB = $80, A16 X8.
CODE_C02561:
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0	; LDA $1DC5 (odd)
	lsr.w	#1, d0				; LSR
	LDWB	$27(a5), $28(a5), d3
	add.w	d3, d0				; CLC : ADC $27
	STWB	d0, $05(a5), $06(a5)		; STA $05
	LDW	(W+$1DC8).w, d0			; LDA $1DC8 (even)
	LDWB	$29(a5), $2A(a5), d3
	add.w	d3, d0				; CLC : ADC $29
	STWB	d0, $08(a5), $09(a5)		; STA $08
	rts

; -- CODE_C0258B: copy object offset ($27/$29) to position ($05/$08) --------
; D = $1E10 (a5), DB = $80, A16 X8.
CODE_C0258B:
	LDWB	$27(a5), $28(a5), d0		; LDA $27
	STWB	d0, $05(a5), $06(a5)		; STA $05
	LDWB	$29(a5), $2A(a5), d0		; LDA $29
	STWB	d0, $08(a5), $09(a5)		; STA $08
	rts

; -- CODE_C02669 / CODE_C0266F: trigger screen shake ($1DE9/$1DEA/$1DEC) ----
; D = $1A00, DB = $80, A8 X8.
CODE_C02669:
	move.b	#$3C, d0			; LDA #$3C
	moveq	#$02, d1			; LDX #$02
CODE_C0266F:
	move.b	d0, (W+$1DE9).w			; STA $1DE9
	move.b	#$01, d0
	move.b	d0, (W+$1DEC).w			; STA $1DEC
	move.b	d1, (W+$1DEA).w			; STX $1DEA
	rts					; RTL

; -- CODE_C02BC8: flush $7EE000 inline VRAM DMA queue ($CD) -----------------
; D = $0000, DB = $80, A8 X8 -> X16 -> A8 X8.
CODE_C02BC8:
	LDWB	(W+$CD).w, (W+$CE).w, d1	; REP #$10 : LDX $CD (odd)
	beq	CODE_C02C1D
	; DMA0 param=$01, dest=$18 skipped
	moveq	#0, d1				; LDX #$0000
	lea	(WRAM7E+$6000).l, a0		; $7EE000
CODE_C02BDB:
	; VRAM/DMA register writes ($2115-$2117, $4302-$4306, $420B) skipped
	moveq	#0, d3
	move.b	3(a0,d1.w), d3			; LDA $7EE003,x : AND #$00FF
	addq.w	#4, d1				; INX x4
	add.w	d3, d1				; TXA : CLC : ADC size : TAX
	LDWB	(W+$CD).w, (W+$CE).w, d4
	cmp.w	d4, d1				; CPX $CD
	bne	CODE_C02BDB
	clr.b	(W+$CD).w			; STZ $CD (16-bit)
	clr.b	(W+$CE).w
CODE_C02C1D:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C02C83: decrement level metatile at ($00,$02) and queue VRAM ------
; D = ???? -> $0000, DB = $80, A16 X16.
CODE_C02C83:
	move.l	a5, -(sp)			; PHP : PHD
	lea	(W).w, a5			; REP #$30 : LDA #$0000 : TCD
	bsr	CODE_C02D62			; JSL CODE_C02D62
	moveq	#0, d3
	move.w	d1, d3
	lea	(W+$2800).w, a0			; $7E:2800
	adda.l	d3, a0
	LDWB	(a0), 1(a0), d0			; LDA $7E2800,x
	subq.w	#1, d0				; DEC
	STWB	d0, (a0), 1(a0)			; STA $7E2800,x
	STW	d0, (W+$04).w			; STA $04 (even)
	bra	CODE_C02CC7

; -- CODE_C02C9C: increment level metatile at ($00,$02) and queue VRAM ------
CODE_C02C9C:
	move.l	a5, -(sp)			; PHP : PHD
	lea	(W).w, a5			; REP #$30 : LDA #$0000 : TCD
	bsr	CODE_C02D62			; JSL CODE_C02D62
	moveq	#0, d3
	move.w	d1, d3
	lea	(W+$2800).w, a0			; $7E:2800
	adda.l	d3, a0
	LDWB	(a0), 1(a0), d0			; LDA $7E2800,x
	addq.w	#1, d0				; INC
	STWB	d0, (a0), 1(a0)			; STA $7E2800,x
	STW	d0, (W+$04).w			; STA $04 (even)
	bra	CODE_C02CC7

; -- CODE_C02CB5: set level metatile at ($00,$02) to $04 and queue VRAM -----
CODE_C02CB5:
	move.l	a5, -(sp)			; PHP : PHD
	lea	(W).w, a5			; REP #$30 : LDA #$0000 : TCD
	bsr	CODE_C02D62			; JSL CODE_C02D62
	LDW	(W+$04).w, d0			; LDA $04 (even)
	moveq	#0, d3
	move.w	d1, d3
	lea	(W+$2800).w, a0			; $7E:2800
	adda.l	d3, a0
	STWB	d0, (a0), 1(a0)			; STA $7E2800,x

; -- CODE_C02CC7: queue 16x16 metatile VRAM update if onscreen --------------
CODE_C02CC7:
	lsl.w	#3, d0				; ASL x3
	move.w	d0, d2				; TAY
	LDWB	(W+$CD).w, (W+$CE).w, d1	; LDX $CD (odd)
	LDW	(W+$00).w, d0			; LDA $00
	andi.w	#$1FF0, d0
	addi.w	#$0010, d0			; CLC : ADC #$0010
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d3
	sub.w	d3, d0				; SEC : SBC $1DC5
	blo	CODE_C02CEE			; BCC CODE_C02CEE
	cmpi.w	#$0111, d0
	bhs	CODE_C02D5F			; BCS CODE_C02D5F
	LDW	(W+$02).w, d0			; LDA $02
	andi.w	#$1FF0, d0
	addi.w	#$0010, d0			; CLC : ADC #$0010
	LDW	(W+$1DC8).w, d3
	sub.w	d3, d0				; SEC : SBC $1DC8
CODE_C02CEE:
	blo	CODE_C02D5F			; BCC CODE_C02D5F
	cmpi.w	#$00F1, d0
	bhs	CODE_C02D5F			; BCS CODE_C02D5F
	LDW	(W+$00).w, d0			; LDA $00
	andi.w	#$00F0, d0
	lsr.w	#3, d0				; LSR x3
	STW	d0, (W+$04).w			; STA $04
	LDW	(W+$00).w, d0			; LDA $00
	andi.w	#$0100, d0
	lsl.w	#2, d0				; ASL x2 (C=0)
	LDW	(W+$04).w, d3
	add.w	d3, d0				; ADC $04
	STW	d0, (W+$04).w			; STA $04
	LDW	(W+$02).w, d0			; LDA $02
	andi.w	#$00F0, d0
	lsl.w	#2, d0				; ASL x2 (C=0)
	LDW	(W+$04).w, d3
	add.w	d3, d0				; ADC $04
	addi.w	#$5000, d0			; ADC #$5000
	lea	(WRAM7E+$6000).l, a1		; $7EE000
	moveq	#0, d3
	move.w	d1, d3
	adda.l	d3, a1
	STWB	d0, 1(a1), 2(a1)		; STA $7EE001,x
	addi.w	#$0020, d0			; CLC : ADC #$0020
	STWB	d0, 9(a1), 10(a1)		; STA $7EE009,x
	; Resolve [$E7] + Y -> a0
	moveq	#0, d0
	move.b	(W+$E9).w, d0
	swap	d0
	move.b	(W+$E8).w, d0
	lsl.w	#8, d0
	move.b	(W+$E7).w, d0
	jsr	GenSnesPtr			; a0 = [$E7]
	moveq	#0, d3
	move.w	d2, d3
	adda.l	d3, a0				; a0 = [$E7] + Y
	move.b	(a0)+, 4(a1)			; LDA [$E7],y : STA $7EE004,x
	move.b	(a0)+, 5(a1)
	move.b	(a0)+, 6(a1)			; INY x2 : LDA [$E7],y : STA $7EE006,x
	move.b	(a0)+, 7(a1)
	move.b	(a0)+, 12(a1)			; INY x2 : LDA [$E7],y : STA $7EE00C,x
	move.b	(a0)+, 13(a1)
	move.b	(a0)+, 14(a1)			; INY x2 : LDA [$E7],y : STA $7EE00E,x
	move.b	(a0)+, 15(a1)
	addq.w	#6, d2				; 3x (INY : INY)
	move.b	#$80, (a1)			; STA $7EE000,x
	move.b	#$80, 8(a1)			; STA $7EE008,x
	move.b	#$04, 3(a1)			; STA $7EE003,x
	move.b	#$04, 11(a1)			; STA $7EE00B,x
	move.w	d1, d0				; REP #$20 : TXA
	addi.w	#$0010, d0			; CLC : ADC #$0010
	STWB	d0, (W+$CD).w, (W+$CE).w	; STA $CD (odd)
CODE_C02D5F:
	movea.l	(sp)+, a5			; PLD : PLP
	rts					; RTL

; -- CODE_C02D62: compute level metatile RAM offset X from ($00,$02) --------
; D = $0000, DB = $80, A16 X16.
CODE_C02D62:
	LDW	(W+$00).w, d0			; LDA $00
	andi.w	#$1F00, d0
	ror.w	#8, d0				; XBA
	STW	d0, (W+$06).w			; STA $06
	LDW	(W+$02).w, d0			; LDA $02
	andi.w	#$1F00, d0
	lsr.w	#3, d0				; LSR x3 (C=0)
	LDW	(W+$06).w, d3
	add.w	d3, d0				; ADC $06
	move.w	d0, d1				; TAX
	lea	(W+$2000).w, a0			; $7E:2000
	moveq	#0, d0
	move.b	(a0,d1.w), d0			; LDA $7E2000,x : AND #$00FF
	lsl.w	#8, d0				; XBA
	add.w	d0, d0				; ASL
	STW	d0, (W+$06).w			; STA $06
	LDW	(W+$00).w, d0			; LDA $00
	andi.w	#$00F0, d0
	lsr.w	#3, d0				; LSR x3 (C=0)
	LDW	(W+$06).w, d3
	add.w	d3, d0				; ADC $06
	STW	d0, (W+$06).w			; STA $06
	LDW	(W+$02).w, d0			; LDA $02
	andi.w	#$00F0, d0
	add.w	d0, d0				; ASL (C=0)
	LDW	(W+$06).w, d3
	add.w	d3, d0				; ADC $06
	move.w	d0, d1				; TAX
	rts					; RTL
