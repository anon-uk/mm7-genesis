; ---------------------------------------------------------------------------
; unit153: pause/weapon-select menu cursor navigation (CODE_C045A7..CODE_C046C7),
; pause close/restore (CODE_C04950..CODE_C04A38), and VRAM backup DMA
; (CODE_C04A39).
; ---------------------------------------------------------------------------

; -- CODE_C045A7: pause sub-state 0 (init cursor state) ---------------------
CODE_C045A7:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	clr.b	$34(a5)
	rts

; -- CODE_C045AE: pause sub-state 2 (handle input & weapon cursor) ----------
CODE_C045AE:
	move.b	(W+$0C45).w, d0
	btst	#6, d0				; BIT #$40
	beq.s	CODE_C045BB
	move.b	$30(a5), d0
	cmpi.b	#$0F, d0
	bne.s	CODE_C045C2
CODE_C045BB:
	move.b	(W+$0C45).w, d0
	move.b	d0, d3
	andi.b	#$90, d3			; BIT #$90
	beq.s	CODE_C045CE
CODE_C045C2:
	move.b	#$01, d0
	move.b	d0, $38(a5)
	moveq	#$01, d1			; LDX #$01
	moveq	#$01, d2			; LDY #$01
	jsr	CODE_C03969
	rts

CODE_C045CE:
	move.b	(W+$0C40).w, d0
	btst	#4, d0				; BIT #$10
	beq.s	CODE_C045DB
	move.b	#$0F, d0
	move.b	d0, $30(a5)
	bra.s	CODE_C045E8

CODE_C045DB:
	move.b	(W+$0C45).w, d0
	btst	#6, d0				; BIT #$40
	beq.s	CODE_C045F1
	move.b	$30(a5), d0
	cmpi.b	#$0F, d0
	bne.s	CODE_C045F1
CODE_C045E8:
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$83, d0
	move.b	d0, $34(a5)
	rts

CODE_C045F1:
	moveq	#0, d1
	move.b	$30(a5), d1			; LDX $30
	cmpi.b	#$08, d1			; CPX #$08 : BCS
	bhs	CODE_C04644
	move.b	(W+$0C45).w, d0
	move.b	d0, d3
	andi.b	#$0F, d3			; BIT #$0F
	beq.s	CODE_C04604
	move.b	#$14, d0
	jsr	CODE_C03205
CODE_C04604:
	move.b	(W+$0C45).w, d0
	btst	#3, d0				; BIT #$08
	beq.s	CODE_C0461E
CODE_C0460B:
	moveq	#0, d1
	move.b	$30(a5), d1			; LDX $30 : DEX : BPL
	subq.b	#1, d1
	bpl.s	CODE_C04612
	moveq	#$07, d1			; LDX #$07
CODE_C04612:
	move.b	d1, $30(a5)			; STX $30
	lea	(DATA_80966C).l, a0		; LDY DATA_80966C,x
	moveq	#0, d2
	move.b	(a0,d1.w), d2
	lea	(W+$0B83).w, a0			; LDA $0B83,y : BPL
	move.b	(a0,d2.w), d0
	bpl.s	CODE_C0460B
	bra.s	CODE_C04643

CODE_C0461E:
	btst	#2, d0				; BIT #$04
	beq.s	CODE_C04637
CODE_C04622:
	moveq	#0, d1
	move.b	$30(a5), d1			; LDX $30 : INX
	addq.b	#1, d1
	cmpi.b	#$08, d1			; CPX #$08 : BCC
	blo.s	CODE_C0462B
	moveq	#0, d1				; LDX #$00
CODE_C0462B:
	move.b	d1, $30(a5)			; STX $30
	lea	(DATA_80966C).l, a0		; LDY DATA_80966C,x
	moveq	#0, d2
	move.b	(a0,d1.w), d2
	lea	(W+$0B83).w, a0			; LDA $0B83,y : BPL
	move.b	(a0,d2.w), d0
	bpl.s	CODE_C04622
	bra.s	CODE_C04643

CODE_C04637:
	move.b	d0, d3
	andi.b	#$03, d3			; BIT #$03
	beq.s	CODE_C04643
	move.b	$30(a5), d0			; LDA $30 : CLC : ADC #$08
	addq.b	#8, d0
	jsr	CODE_C046CA
CODE_C04643:
	rts

CODE_C04644:
	move.b	(W+$0C45).w, d0
	move.b	d0, d3
	andi.b	#$0F, d3			; BIT #$0F
	beq.s	CODE_C04651
	move.b	#$14, d0
	jsr	CODE_C03205
CODE_C04651:
	move.b	(W+$0C45).w, d0
	btst	#3, d0				; BIT #$08
	beq.s	CODE_C04671
CODE_C04658:
	moveq	#0, d1
	move.b	$30(a5), d1			; LDX $30 : DEX
	subq.b	#1, d1
	cmpi.b	#$08, d1			; CPX #$08 : BCS
	bhs.s	CODE_C04661
	moveq	#$0F, d1			; LDX #$0F
CODE_C04661:
	move.b	d1, $30(a5)			; STX $30
	cmpi.b	#$0F, d1			; CPX #$0F : BEQ
	beq.s	CODE_C04643
	lea	(DATA_80966C).l, a0		; LDY DATA_80966C,x
	moveq	#0, d2
	move.b	(a0,d1.w), d2
	lea	(W+$0B83).w, a0			; LDA $0B83,y : BPL
	move.b	(a0,d2.w), d0
	bpl.s	CODE_C04658
	bra.s	CODE_C04643

CODE_C04671:
	btst	#2, d0				; BIT #$04
	beq.s	CODE_C0468E
CODE_C04675:
	moveq	#0, d1
	move.b	$30(a5), d1			; LDX $30 : INX
	addq.b	#1, d1
	cmpi.b	#$10, d1			; CPX #$10 : BCC
	blo.s	CODE_C0467E
	moveq	#$08, d1			; LDX #$08
CODE_C0467E:
	move.b	d1, $30(a5)			; STX $30
	cmpi.b	#$0F, d1			; CPX #$0F : BEQ
	beq	CODE_C04643
	lea	(DATA_80966C).l, a0		; LDY DATA_80966C,x
	moveq	#0, d2
	move.b	(a0,d1.w), d2
	lea	(W+$0B83).w, a0			; LDA $0B83,y : BPL
	move.b	(a0,d2.w), d0
	bpl.s	CODE_C04675
	bra	CODE_C04643

CODE_C0468E:
	move.b	d0, d3
	andi.b	#$03, d3			; BIT #$03
	beq	CODE_C04643
	move.b	$30(a5), d0			; LDA $30 : SEC : SBC #$08 : TAX
	subq.b	#8, d0
	moveq	#0, d1
	move.b	d0, d1
	addq.b	#1, d0				; INC : STA $2A
	move.b	d0, $2A(a5)
	subq.b	#2, d0				; DEC : DEC : STA $2B
	move.b	d0, $2B(a5)
	lea	(DATA_80966C).l, a0		; LDY DATA_80966C,x
	moveq	#0, d2
	move.b	(a0,d1.w), d2
	lea	(W+$0B83).w, a0			; LDA $0B83,y : BMI
	move.b	(a0,d2.w), d0
	bmi.s	CODE_C046C7
CODE_C046A7:
	moveq	#0, d1
	move.b	$2A(a5), d1			; LDX $2A
	cmpi.b	#$08, d1			; CPX.b #$08 : BCS $C046B5 (disasm had CPX.w #$B008 / PHP)
	bhs.s	CODE_C046A7_check_b
	lea	(DATA_80966C).l, a0		; LDY DATA_80966C,x
	moveq	#0, d2
	move.b	(a0,d1.w), d2
	lea	(W+$0B83).w, a0			; LDA $0B83,y : BMI
	move.b	(a0,d2.w), d0
	bmi.s	CODE_C046C7
CODE_C046A7_check_b:
	moveq	#0, d1
	move.b	$2B(a5), d1			; LDX $2B : BMI
	bmi.s	CODE_C046C1
	lea	(DATA_80966C).l, a0		; LDY DATA_80966C,x
	moveq	#0, d2
	move.b	(a0,d1.w), d2
	lea	(W+$0B83).w, a0			; LDA $0B83,y : BMI
	move.b	(a0,d2.w), d0
	bmi.s	CODE_C046C7
CODE_C046C1:
	addq.b	#1, $2A(a5)			; INC $2A
	subq.b	#1, $2B(a5)			; DEC $2B
	bra.s	CODE_C046A7

CODE_C046C7:
	move.b	d1, $30(a5)			; STX $30
	rts

; -- CODE_C04950: pause menu state 4 (close & restore gameplay) -------------
CODE_C04950:
	moveq	#0, d1
	move.b	$30(a5), d1			; LDX $30
	cmpi.b	#$0F, d1			; CPX #$0F : BEQ
	beq.s	CODE_C04969
	lea	(DATA_80966C).l, a0		; LDA DATA_80966C,x : LSR
	move.b	(a0,d1.w), d0
	lsr.b	#1, d0
	cmp.b	(W+$0BC7).w, d0			; CMP $0BC7 : BEQ
	beq.s	CODE_C04969
	jsr	CODE_C12D08
	jsr	CODE_C04BA3
	bra.s	CODE_C049A0

CODE_C04969:
	move.b	(W+$0BC7).w, d0
	bne.s	CODE_C04977
	move.b	(W+$0C5F).w, d0
	cmpi.b	#$BC, d0			; CMP #$BC : BCC
	blo.s	CODE_C049A0
	bra.s	CODE_C0499A

CODE_C04977:
	cmpi.b	#$0E, d0
	bne.s	CODE_C04984
	move.b	(W+$0C5F).w, d0
	cmpi.b	#$88, d0			; CMP #$88 : BCC
	blo.s	CODE_C049A0
	bra.s	CODE_C0499A

CODE_C04984:
	cmpi.b	#$06, d0
	bne.s	CODE_C0498F
	move.b	(W+$0C5F).w, d0
	beq.s	CODE_C049A0
	bra.s	CODE_C0499A

CODE_C0498F:
	cmpi.b	#$08, d0
	bne.s	CODE_C049A0
	move.b	(W+$0C5F).w, d0
	cmpi.b	#$BC, d0			; CMP #$BC : BCC
	blo.s	CODE_C049A0
CODE_C0499A:
	move.b	#$2A, d0
	jsr	CODE_C03205
CODE_C049A0:
	lea	(SRAM7F+$A100).l, a0		; REP #$30 : MVN $00, $7F: $7F:A100 -> $00:0300 ($0200 B)
	lea	(W+$0300).w, a1
	move.w	#$01FF, d0
CODE_C049AC_mvn:
	move.b	(a0)+, (a1)+
	dbf	d0, CODE_C049AC_mvn
	LDW	(SRAM7F+$B3E0).l, d0		; LDA $7FB3E0 : STA $0300
	STW	d0, (W+$0300).w
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$01, d0			; LDA #$01 : TSB $00C9
	or.b	d0, (W+$00C9).w
	moveq	#0, d1
	move.b	$30(a5), d1			; LDX $30 : CPX #$0F : BEQ
	cmpi.b	#$0F, d1
	beq.s	CODE_C049F2
	lea	(DATA_80966C).l, a0		; LDA DATA_80966C,x : CMP #$1C : BEQ
	move.b	(a0,d1.w), d0
	cmpi.b	#$1C, d0
	beq.s	CODE_C049E0
	move.b	(W+$0BC7).w, d0			; LDA $0BC7 : CMP #$0E : BNE
	cmpi.b	#$0E, d0
	bne.s	CODE_C049E0
	move.b	(W+$0C0A).w, d0			; LDA $0C0A : BEQ
	beq.s	CODE_C049E0
	move.b	#$06, d0
	move.b	d0, (W+$0C01).w
	jsr	CODE_C10CA5
CODE_C049E0:
	moveq	#0, d1
	move.b	$30(a5), d1			; LDX $30
	lea	(DATA_80966C).l, a0		; LDA DATA_80966C,x : LSR
	move.b	(a0,d1.w), d0
	lsr.b	#1, d0
	cmp.b	(W+$0BC7).w, d0			; CMP $0BC7 : BEQ
	beq.s	CODE_C049F2
	move.b	d0, (W+$0BC7).w
	jsr	CODE_C12C9B
CODE_C049F2:
	lea	(W).w, a5			; PEA $0000 : PLD
CODE_C049F6:
	move.b	(W+$0090).w, d0
	beq.s	CODE_C04A00
	jsr	CODE_C00114
	bra.s	CODE_C049F6

CODE_C04A00:
	moveq	#$02, d2			; LDY #$02
	move.b	(W+$0B73).w, d0
	cmpi.b	#$08, d0
	bne.s	CODE_C04A0B
	moveq	#0, d2				; LDY #$9E (X8, zero-extended!)
	move.b	#$9E, d2
CODE_C04A0B:
	jsr	CODE_C03A3E
	move.b	#$03, d0			; LDA #$03 : TSB $CA
	or.b	d0, (W+$00CA).w
	jsr	CODE_C03D7B
	jsr	CODE_C00114
	jsr	CODE_C04A6C
	jsr	GenSetStagePlan			; Genesis: restore stage palette plan + TileLines
	lea	(W+$1F60).w, a5			; PEA $1F60 : PLD
	jsr	CODE_C04B18
	jsr	CODE_C04B81
	lea	(W).w, a5			; PEA $0000 : PLD
	moveq	#$01, d1			; LDX #$01 : TXY
	moveq	#$01, d2
	jsr	CODE_C03984
	lea	(W+$1F60).w, a5			; PEA $1F60 : PLD
	clr.b	$01(a5)				; STZ $01
	clr.b	(W+$0BD9).w			; STZ $0BD9
	rts

; -- CODE_C04A39: backup Genesis Plane A ($C000) & Plane B ($E000) -> $7F:8100 --
; Called during forced blank ($AD bit 7 set). Preserves all regs except d0 = $01.
CODE_C04A39:
	jsr	GenQCacheInv			; Genesis: planes rewritten (tilemap cache)
	movem.l	d1-d3/a0-a1/a6, -(sp)
	move.w	sr, -(sp)
	move.w	#$2700, sr
	lea	(VDP_CTRL).l, a6
	lea	(VDP_DATA).l, a1
	move.w	#$8F02, (a6)
	; Plane A ($C000, $1000 bytes) -> SRAM7F+$8100
	move.l	#$00000003, (a6)		; VRAM read @ $C000
	lea	(SRAM7F+$8100).l, a0
	move.w	#1024-1, d1
CODE_C04A39_a:
	move.l	(a1), (a0)+
	dbf	d1, CODE_C04A39_a
	; Plane B ($E000, $1000 bytes) -> SRAM7F+$9100
	move.l	#$20000003, (a6)		; VRAM read @ $E000
	lea	(SRAM7F+$9100).l, a0
	move.w	#1024-1, d1
CODE_C04A39_b:
	move.l	(a1), (a0)+
	dbf	d1, CODE_C04A39_b
	move.w	(sp)+, sr
	movem.l	(sp)+, d1-d3/a0-a1/a6
	move.b	#$01, d0
	rts
