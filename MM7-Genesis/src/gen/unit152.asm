; ---------------------------------------------------------------------------
; unit152: VRAM DMA list uploader (CODE_C03A3E) and pause/weapon-select menu
; dispatcher and open/update routines (CODE_C0441E..CODE_C0459C).
; Note: CODE_C03F63, CODE_C03F80, CODE_C03FD4, CODE_C03FF4 are skipped here
; because they are already translated in src/gen/unit112.asm.
; ---------------------------------------------------------------------------

; -- CODE_C03A3E: queue a VRAM DMA list from DATA_80E0C3[y] -----------------
CODE_C03A3E:
	move.w	sr, -(sp)			; PHP
	move.l	a5, -(sp)			; PHD
	moveq	#0, d0				; REP #$30 : LDA #$0000 : TCD
	lea	(W).w, a5
	lea	(DATA_80E0C3).l, a0		; LDA DATA_80E0C3,y (16)
	move.b	1(a0,d2.w), d0
	lsl.w	#8, d0
	move.b	(a0,d2.w), d0
	STW	d0, (W+$0010).w			; STA $10
	move.l	#$00800000, d0			; a1 = Genesis addr of $80:($10)
	LDW	(W+$0010).w, d0
	jsr	GenSnesPtr
	movea.l	a0, a1
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	moveq	#0, d2				; LDY #$00
	moveq	#0, d1
	move.b	(W+$00CB).w, d1			; LDX $CB
CODE_C03A51:
	move.b	1(a1,d2.w), d0			; LDA ($10),y (16)
	lsl.w	#8, d0
	move.b	(a1,d2.w), d0
	btst	#0, d0				; BIT #$0001 : BNE
	bne	CODE_C03A94
	STW	d0, (W+$0000).w			; STA $00
	addq.b	#2, d2				; INY : INY
	move.b	1(a1,d2.w), d0			; LDA ($10),y (16)
	lsl.w	#8, d0
	move.b	(a1,d2.w), d0
	STW	d0, (W+$0018).w			; STA $18
	addq.b	#2, d2				; INY : INY
	move.b	1(a1,d2.w), d0			; LDA ($10),y (16)
	lsl.w	#8, d0
	move.b	(a1,d2.w), d0
	STW	d0, (W+$0014).w			; STA $14
	addq.b	#2, d2				; INY : INY
	move.b	1(a1,d2.w), d0			; LDA ($10),y (16)
	lsl.w	#8, d0
	move.b	(a1,d2.w), d0
	STW	d0, (W+$0016).w			; STA $16
	addq.b	#1, d2				; INY
	move.l	a1, -(sp)
	jsr	CODE_C03B43
	movea.l	(sp)+, a1
	lea	(W+$0500).w, a0
	LDW	(W+$0018).w, d0			; LDA $18 : STA $0501,x
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 2(a0,d1.w)
	ror.w	#8, d0
	LDW	(W+$0000).w, d0			; LDA $00 : STA $0503,x
	move.b	d0, 3(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 4(a0,d1.w)
	ror.w	#8, d0
	LDW	(W+$0014).w, d0			; LDA $14 : STA $0505,x
	move.b	d0, 5(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 6(a0,d1.w)
	ror.w	#8, d0
	move.b	(W+$0016).w, d0			; SEP #$20 : LDA $16 : STA $0507,x
	move.b	d0, 7(a0,d1.w)
	move.b	#$80, d0			; LDA #$80 : STA $0500,x
	move.b	d0, (a0,d1.w)
	move.b	d1, d0				; TXA : CLC : ADC #$08 : TAX
	addq.b	#8, d0
	move.b	d0, d1
	bra	CODE_C03A51

CODE_C03A94:
	move.b	d1, (W+$00CB).w			; STX $CB
	movea.l	(sp)+, a5			; PLD
	move.w	(sp)+, ccr			; PLP
	rts

; -- CODE_C0441E: pause menu state dispatcher (D = $1F60) -------------------
CODE_C0441E:
	move.w	sr, -(sp)			; PHP
	move.l	a5, -(sp)			; PHD
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	lea	(W+$1F60).w, a5			; PEA $1F60 : PLD
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3				; JSR (DATA_C0442E,x)
	add.w	d3, d3
	lea	DATA_C0442E_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	movea.l	(sp)+, a5			; PLD
	move.w	(sp)+, ccr			; PLP
	rts

DATA_C0442E_68k:
	dc.l	CODE_C04434
	dc.l	CODE_C0455E
	dc.l	CODE_C04950

; -- CODE_C04434: pause menu state 0 (open & initialise) --------------------
CODE_C04434:
	move.b	#$02, d0
	move.b	d0, $01(a5)
CODE_C04438:
	move.b	(W+$0050).w, d0
	beq.s	CODE_C04442
	jsr	CODE_C00114
	bra.s	CODE_C04438

CODE_C04442:
	jsr	CODE_C00170
	jsr	CODE_C04A9C
	lea	(W).w, a5			; PEA $0000 : PLD
	move.b	#$03, d0
	jsr	CODE_C03205
	moveq	#$01, d1			; LDX #$01 : TXY
	moveq	#$01, d2
	jsr	CODE_C039A6
	jsr	CODE_C04B05
	jsr	CODE_C00114
	jsr	CODE_C04A39
	move.b	#$03, d0
	move.b	d0, (W+$00BA).w
	clr.b	(W+$00BB).w
	clr.b	(W+$0005).w			; REP #$30 : STZ $05 (odd, 16-bit)
	clr.b	(W+$0006).w
	clr.w	(W+$0008).w			; STZ $08
	clr.w	(W+$00AE).w			; STZ $00AE
	clr.w	(W+$00B0).w			; STZ $00B0
	clr.w	(W+$00B2).w			; STZ $00B2
	clr.w	(W+$00B4).w			; STZ $00B4
	lea	(W+$0300).w, a0			; MVN $7F, $00: $00:0300 -> $7F:A100 ($0200 B)
	lea	(SRAM7F+$A100).l, a1
	move.w	#$01FF, d0
CODE_C04485_mvn:
	move.b	(a0)+, (a1)+
	dbf	d0, CODE_C04485_mvn
	LDW	(W+$0300).w, d0			; LDA $0300 : STA $7FB3E0
	STW	d0, (SRAM7F+$B3E0).l
	clr.w	(W+$0300).w			; STZ $0300
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$23, d0
	jsr	CODE_C008E8
	movem.l	d0-d2/a0-a1, -(sp)		; Genesis: dedicated 4-line palette plan for pause menu
	moveq	#PLAN_PAUSE, d0
	jsr	GenSetPlan
	movem.l	(sp)+, d0-d2/a0-a1
	move.b	#$03, d0			; LDA #$03 : TSB $CA
	or.b	d0, (W+$00CA).w
	moveq	#$10, d2			; LDY #$10
	jsr	CODE_C016D4
	jsr	CODE_C00114
	moveq	#$12, d2			; LDY #$12
	jsr	CODE_C016D4
	jsr	CODE_C00114
	move.b	(W+$0B73).w, d0			; LDA $0B73 : CLC : ADC #$10 : ASL : TAY
	addi.b	#$10, d0
	lsl.b	#1, d0
	moveq	#0, d2
	move.b	d0, d2
	lea	(DATA_80ED2B).l, a0		; REP #$30 : LDA DATA_80ED2B,y : TAY
	move.b	1(a0,d2.w), d0
	lsl.w	#8, d0
	move.b	(a0,d2.w), d0
	move.w	d0, d2
	move.l	#$00800000, d0			; SEP #$20 : LDA $0000,y (DB=80)
	move.w	d2, d0
	jsr	GenSnesPtr
	move.b	(a0), d0
	move.b	d0, (W+$0098).w			; STA $98
	move.w	#$1637, d1			; LDX #$1637 : STX $2C
	STW	d1, (W+$002C).w
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	moveq	#$60, d1			; LDX #$60
	jsr	CODE_C0015B
	jsr	CODE_C04C9A
	jsr	CODE_C00114
	lea	(W+$1F60).w, a5			; PEA $1F60 : PLD
	jsr	CODE_C04DC4
	move.b	#$1E, d0
	jsr	CODE_C04F2B
	move.b	#$20, d0
	jsr	CODE_C04F2B
	move.b	#$22, d0
	jsr	CODE_C04F2B
	move.b	#$24, d0
	jsr	CODE_C04F2B
	move.b	#$26, d0
	jsr	CODE_C04F2B
	move.b	#$28, d0
	jsr	CODE_C04F2B
	jsr	CODE_C04CAD
	jsr	CODE_C04D63
	jsr	CODE_C04D6F
	jsr	CODE_C04E21
	moveq	#$0A, d2			; LDY #$0A
	jsr	CODE_C03A3E
	clr.b	$02(a5)				; STZ $02
	clr.b	$03(a5)				; STZ $03
	clr.b	$33(a5)				; STZ $33
	move.b	#$08, d0
	move.b	d0, $32(a5)
	moveq	#0, d1				; LDX #$00
	move.b	(W+$0BC7).w, d0			; LDA $0BC7 : ASL
	lsl.b	#1, d0
CODE_C0451C:
	lea	(DATA_80966C).l, a0		; CMP DATA_80966C,x
	cmp.b	(a0,d1.w), d0
	beq.s	CODE_C04524
	addq.b	#1, d1				; INX
	bra.s	CODE_C0451C

CODE_C04524:
	move.b	d1, $30(a5)			; STX $30
	clr.b	$31(a5)				; STZ $31
	clr.b	$38(a5)				; STZ $38
	move.b	#$02, d0
	move.b	d0, (W+$00C1).w
	move.b	d0, (W+$00C2).w
	move.b	#$10, d0
	move.b	d0, (W+$00C3).w
	move.b	#$30, d0
	move.b	d0, (W+$00C5).w
	move.b	#$10, d0
	move.b	d0, (W+$00BC).w
	move.b	#$82, d0
	move.b	d0, (W+$00BD).w
	clr.b	(W+$00BE).w
	clr.b	(W+$00BF).w
	clr.b	(W+$00BF).w
	lea	(W).w, a5			; PEA $0000 : PLD
	jsr	CODE_C00114
	moveq	#$01, d1			; LDX #$01
	moveq	#$01, d2			; LDY #$01
	jsr	CODE_C0394E
	rts

; -- CODE_C0455E: pause menu state 2 (active per-frame update) --------------
CODE_C0455E:
	move.b	$38(a5), d0
	bne.s	CODE_C0458C
	move.b	(W+$00AD).w, d0
	andi.b	#$0F, d0
	cmpi.b	#$0F, d0
	bne.s	CODE_C04570
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02 : JSR (DATA_C04598,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C04598_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
CODE_C04570:
	jsr	CODE_C04CAD
	jsr	CODE_C04E21
	moveq	#$0A, d2			; LDY #$0A
	jsr	CODE_C03A3E
	addq.b	#1, $33(a5)			; INC $33
	jsr	CODE_C04BF2
	move.b	$32(a5), d0
	move.b	d0, (W+$00BE).w
	move.b	d0, (W+$00BF).w
	move.b	d0, (W+$00C0).w
	rts

CODE_C0458C:
	move.b	(W+$00AD).w, d0
	andi.b	#$0F, d0
	bne.s	CODE_C04597
	move.b	#$04, d0
	move.b	d0, $01(a5)
CODE_C04597:
	rts

DATA_C04598_68k:
	dc.l	CODE_C0459C
	dc.l	CODE_C04732

; -- CODE_C0459C: pause menu sub-state dispatch on $03 ----------------------
CODE_C0459C:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : JMP (DATA_C045A1,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C045A1_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C045A1_68k:
	dc.l	CODE_C045A7
	dc.l	CODE_C045AE
	dc.l	CODE_C04703
