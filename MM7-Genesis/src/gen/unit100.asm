; ---------------------------------------------------------------------------
; unit100: bank C0 odds and ends (CODE_C00019 .. CODE_C00AA1).
; Translated from build/work/unit100.txt.
;  - C00019/C0002D/C0003A, C00048, C00113: fragments of the boot code / yield
;    helpers whose surroundings are hand-written in src/sched.asm.
;  - C0076F/C00791/C0079D: HDMA channel table ($0920) setup/clear.
;  - C007B5/C00821/C00876: animated palette cycling ($0BB3-$0BBE).
;  - C0094B..C00AA1: a title/menu style state task (state in $DF, $E0).
; CODE_C00640 (CLC : RTS) is only inlined by unit001, so it is defined here.
; ---------------------------------------------------------------------------

; -- CODE_C00019: boot PPU register init list (DATA_808000) -----------------
; Entries: count*2|wide, 16-bit target address, data bytes. Every target is
; a PPU/CPU hardware register; on the Genesis src/sched.asm replaces this loop
; with VdpInit (it jumps straight to CODE_C00043), so the stores trap.
; DB = $80, X16 = offset into bank $80 ROM (SNESROM + X, unsigned).
; The "wide" carry from LSR lives in bit 0 of d7 (INX/INC/DEC keep it).
CODE_C00019:
	moveq	#0, d3
	move.w	d1, d3
	lea	(SNESROM).l, a0
	move.b	(a0,d3.l), d0			; LDA $0000,x
	bne.s	CODE_C00019_go
	jmp	CODE_C00043			; BEQ CODE_C00043
CODE_C00019_go:
	lsr.b	#1, d0				; LSR : C = two bytes per target
	move.w	sr, d7
	move.b	d0, (W+$00).w			; STA $00
	move.b	2(a0,d3.l), d0			; LDA $0001,x (16): A = B:A
	lsl.w	#8, d0
	move.b	1(a0,d3.l), d0
	move.b	d0, (W+$10).w			; STA $10 (16)
	move.b	2(a0,d3.l), (W+$11).w
	addq.w	#3, d1				; INX x3
CODE_C0002D:
	moveq	#0, d3
	move.w	d1, d3
	lea	(SNESROM).l, a0
	move.b	(a0,d3.l), d0			; LDA $0000,x
	move.l	#$00C00030, (TRAP_ADDR).l	; STA ($10): PPU/CPU register write
	jmp	Trap
	btst	#0, d7				; BCC CODE_C0003A (carry from LSR)
	beq.s	CODE_C0003A
	addq.w	#1, d1				; INX
	moveq	#0, d3
	move.w	d1, d3
	move.b	(a0,d3.l), d0			; LDA $0000,x
	move.l	#$00C00038, (TRAP_ADDR).l	; STA ($10): PPU/CPU register write
	jmp	Trap
CODE_C0003A:
	addq.w	#1, d1				; INX
	addq.b	#1, (W+$10).w			; INC $10
	subq.b	#1, (W+$00).w			; DEC $00
	bne	CODE_C0002D
	bra	CODE_C00019

; -- CODE_C00048: boot RAM clear loop (A16 X16, X = $1FFE down) -------------
CODE_C00048:
	lea	(W).w, a0
	clr.b	(a0,d1.w)			; STZ $00,x (16-bit)
	clr.b	1(a0,d1.w)
	subq.w	#2, d1				; DEX : DEX
	bpl.s	CODE_C00048
	move.w	#$000C, d2			; LDY #$000C
	move.w	#$0090, d1			; LDX #$0090
	lea	(DATA_808067).l, a0		; src/sched.asm's CODE_C00054 expects
	lea	(W).w, a1			; a0 = DATA_808067, a1 = W
	jmp	CODE_C00054

; -- CODE_C00113: PLP then fall into CODE_C00114 (sleep one frame) ---------
; sched.asm's CODE_C00109 pushes nothing, so the PLP has no counterpart.
CODE_C00113:
	jmp	CODE_C00114

; -- CODE_C00640: CLC : RTS (carry return, 68k C = X = SNES C) -----------
CODE_C00640:
	andi	#$EE, ccr			; CLC
	rts

; -- CODE_C0076F: enable HDMA channel Y (DATA_80809A entry, 7 bytes) --------
CODE_C0076F:
	andi.w	#$00FF, d1			; PHP : SEP #$30
	andi.w	#$00FF, d2
	lea	(DATA_80809A).l, a0
	move.b	(a0,d2.w), d0			; LDA DATA_80809A,y
	move.w	d0, d1				; TAX (X8)
	andi.w	#$00FF, d1
	move.b	#$01, d0
	lea	(W+$0920).w, a1
	move.b	d0, (a1,d1.w)			; STA $0920,x
	move.b	2(a0,d2.w), d0			; LDA DATA_80809A+1,y (16)
	lsl.w	#8, d0
	move.b	1(a0,d2.w), d0
	move.b	d0, 1(a1,d1.w)			; STA $0921,x (16)
	move.b	2(a0,d2.w), 2(a1,d1.w)
	move.b	4(a0,d2.w), d0			; LDA DATA_80809A+3,y
	lsl.w	#8, d0
	move.b	3(a0,d2.w), d0
	move.b	d0, 3(a1,d1.w)			; STA $0923,x
	move.b	4(a0,d2.w), 4(a1,d1.w)
	move.b	6(a0,d2.w), d0			; LDA DATA_80809A+5,y
	lsl.w	#8, d0
	move.b	5(a0,d2.w), d0
	move.b	d0, 5(a1,d1.w)			; STA $0925,x
	move.b	6(a0,d2.w), 6(a1,d1.w)
	rts					; PLP : RTL

; -- CODE_C00791: disable HDMA channel Y -------------------------------------
CODE_C00791:
	andi.w	#$00FF, d1			; PHP : SEP #$30
	andi.w	#$00FF, d2
	lea	(DATA_80809A).l, a0
	move.b	(a0,d2.w), d0			; LDA DATA_80809A,y
	move.w	d0, d1				; TAX
	andi.w	#$00FF, d1
	lea	(W+$0920).w, a1
	clr.b	(a1,d1.w)			; STZ $0920,x
	rts					; PLP : RTL

; -- CODE_C0079D: disable all seven HDMA channels -----------------------------
CODE_C0079D:
	clr.b	(W+$0920).w
	clr.b	(W+$0927).w
	clr.b	(W+$092E).w
	clr.b	(W+$0935).w
	clr.b	(W+$093C).w
	clr.b	(W+$0943).w
	clr.b	(W+$094A).w
	rts

; -- CODE_C007B5: step the three palette-cycle channels ($0BB3/5/7) ---------
CODE_C007B5:
	move.l	a5, -(sp)			; PHD
	lea	(W).w, a5			; PEA $0000 : PLD
	move.b	(W+$0BC5).w, d0		; LDA $0BC5 (A is returned)
	bne	CODE_C0081D
	move.b	(W+$0BB4).w, d1			; LDX $0BB3 (16, odd address)
	lsl.w	#8, d1
	move.b	(W+$0BB3).w, d1
	tst.w	d1
	beq.s	CODE_C007E1
	subq.b	#1, (W+$0BB9).w			; DEC $0BB9
	bne.s	CODE_C007E1
	move.b	(W+$0BBC).w, d0
	addq.b	#1, d0				; INC
	lea	(DATA_80813A).l, a0
	cmp.b	(a0,d1.w), d0			; CMP DATA_80813A,x
	blo.s	CODE_C007D8			; BCC
	move.b	#$00, d0
CODE_C007D8:
	move.b	d0, (W+$0BBC).w
	moveq	#0, d2				; LDY #$0000
	bsr	CODE_C00821
CODE_C007E1:
	move.b	(W+$0BB6).w, d1			; LDX $0BB5
	lsl.w	#8, d1
	move.b	(W+$0BB5).w, d1
	tst.w	d1
	beq.s	CODE_C007FF
	subq.b	#1, (W+$0BBA).w			; DEC $0BBA
	bne.s	CODE_C007FF
	move.b	(W+$0BBD).w, d0
	addq.b	#1, d0
	lea	(DATA_80813A).l, a0
	cmp.b	(a0,d1.w), d0
	blo.s	CODE_C007F6
	move.b	#$00, d0
CODE_C007F6:
	move.b	d0, (W+$0BBD).w
	moveq	#1, d2				; LDY #$0001
	bsr	CODE_C00821
CODE_C007FF:
	move.b	(W+$0BB8).w, d1			; LDX $0BB7
	lsl.w	#8, d1
	move.b	(W+$0BB7).w, d1
	tst.w	d1
	beq.s	CODE_C0081D
	subq.b	#1, (W+$0BBB).w			; DEC $0BBB
	bne.s	CODE_C0081D
	move.b	(W+$0BBE).w, d0
	addq.b	#1, d0
	lea	(DATA_80813A).l, a0
	cmp.b	(a0,d1.w), d0
	blo.s	CODE_C00814
	move.b	#$00, d0
CODE_C00814:
	move.b	d0, (W+$0BBE).w
	moveq	#2, d2				; LDY #$0002
	bsr	CODE_C00821
CODE_C0081D:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.l	(sp)+, a5			; PLD
	rts

; -- CODE_C00821: load cycle frame $0BBC,y of channel table X ----------------
; Sets the frame delay $0BB9,y and copies 16 colours (32 bytes) from bank C4
; to the CGRAM buffer $0300, then flags it ($C9 |= 1).
CODE_C00821:
	move.w	d2, -(sp)			; PHY
	move.w	d1, -(sp)			; PHX
	move.b	d1, (W+$00).w			; STX $00 (16)
	ror.w	#8, d1
	move.b	d1, (W+$01).w
	ror.w	#8, d1
	lea	(W+$0BBC).w, a1
	moveq	#0, d0
	move.b	(a1,d2.w), d0			; LDA $0BBC,y : AND #$00FF
	move.b	(W+$01).w, d3			; CLC : ADC $00
	lsl.w	#8, d3
	move.b	(W+$00).w, d3
	add.w	d3, d0
	move.w	d0, d1				; TAX
	lea	(DATA_80813A).l, a0
	move.b	4(a0,d1.w), d0			; LDA DATA_80813A+4,x (8)
	lea	(W+$0BB9).w, a1
	move.b	d0, (a1,d2.w)			; STA $0BB9,y
	move.b	(W+$01).w, d1			; LDX $00
	lsl.w	#8, d1
	move.b	(W+$00).w, d1
	lea	(W+$0BBC).w, a1
	moveq	#0, d0
	move.b	(a1,d2.w), d0			; LDA $0BBC,y : AND #$00FF
	lsl.w	#5, d0				; ASL x5 (C out = 0: value <= $1FE0)
	move.b	3(a0,d1.w), d3			; ADC DATA_80813A+2,x (carry in 0)
	lsl.w	#8, d3
	move.b	2(a0,d1.w), d3
	add.w	d3, d0
	move.w	d0, d2				; TAY
	moveq	#0, d0
	move.b	1(a0,d1.w), d0			; LDA DATA_80813A+1,x : AND #$00FF
	move.w	d0, d1				; TAX
	move.b	#$10, (W+$00).w			; LDA #$0010 : STA $00
	clr.b	(W+$01).w
	lea	(SNESROM+$040000).l, a2		; DB = $C4
	lea	(W+$0300).w, a3
CODE_C0085C:
	moveq	#0, d3
	move.w	d2, d3				; Y (unsigned)
	move.b	1(a2,d3.l), d0			; LDA $0000,y (16)
	lsl.w	#8, d0
	move.b	(a2,d3.l), d0
	move.b	d0, (a3,d1.w)			; STA $7E0300,x (16)
	ror.w	#8, d0
	move.b	d0, 1(a3,d1.w)
	ror.w	#8, d0
	addq.w	#2, d1				; INX : INX
	addq.w	#2, d2				; INY : INY
	move.b	(W+$01).w, d3			; DEC $00 (16)
	lsl.w	#8, d3
	move.b	(W+$00).w, d3
	subq.w	#1, d3
	move.b	d3, (W+$00).w
	ror.w	#8, d3
	move.b	d3, (W+$01).w
	ror.w	#8, d3
	tst.w	d3
	bne.s	CODE_C0085C
	move.w	(sp)+, d1			; PLB : PLX
	move.w	(sp)+, d2			; PLY
	move.b	#$01, d0			; LDA #$01
	or.b	d0, (W+$C9).w			; TSB $00C9
	rts

; -- CODE_C00876: select palette-cycle channels for stage $0B73 / $0B80 -----
CODE_C00876:
	moveq	#0, d0
	move.b	(W+$0B73).w, d0			; LDA $0B73 : AND #$00FF
	add.w	d0, d0				; ASL
	move.w	d0, d1				; TAX
	moveq	#0, d0
	move.b	(W+$0B80).w, d0			; LDA $0B80 : AND #$00FF
	add.w	d0, d0				; ASL
	lea	(DATA_80813A).l, a0
	move.b	1(a0,d1.w), d3			; CLC : ADC DATA_80813A,x
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	add.w	d3, d0
	move.w	d0, d1				; TAX
	move.b	1(a0,d1.w), d0			; LDA DATA_80813A,x
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	move.w	d0, d1				; TAX
	move.b	1(a0,d1.w), d0			; LDA DATA_80813A,x
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	move.b	(W+$0BB4).w, d3			; CMP $0BB3 (16, odd address)
	lsl.w	#8, d3
	move.b	(W+$0BB3).w, d3
	cmp.w	d3, d0
	beq.s	CODE_C008A9
	move.b	d0, (W+$0BB3).w			; STA $0BB3
	ror.w	#8, d0
	move.b	d0, (W+$0BB4).w
	ror.w	#8, d0
	move.b	#$01, d0
	move.b	d0, (W+$0BB9).w
	move.b	#$FF, d0
	move.b	d0, (W+$0BBC).w
CODE_C008A9:
	lea	(DATA_80813A).l, a0
	move.b	3(a0,d1.w), d0			; LDA DATA_80813A+2,x
	lsl.w	#8, d0
	move.b	2(a0,d1.w), d0
	move.b	(W+$0BB6).w, d3			; CMP $0BB5
	lsl.w	#8, d3
	move.b	(W+$0BB5).w, d3
	cmp.w	d3, d0
	beq.s	CODE_C008C2
	move.b	d0, (W+$0BB5).w			; STA $0BB5
	ror.w	#8, d0
	move.b	d0, (W+$0BB6).w
	ror.w	#8, d0
	move.b	#$01, d0
	move.b	d0, (W+$0BBA).w
	move.b	#$FF, d0
	move.b	d0, (W+$0BBD).w
CODE_C008C2:
	lea	(DATA_80813A).l, a0
	move.b	5(a0,d1.w), d0			; LDA DATA_80813A+4,x
	lsl.w	#8, d0
	move.b	4(a0,d1.w), d0
	move.b	(W+$0BB8).w, d3			; CMP $0BB7
	lsl.w	#8, d3
	move.b	(W+$0BB7).w, d3
	cmp.w	d3, d0
	beq.s	CODE_C008D9
	move.b	d0, (W+$0BB7).w			; STA $0BB7
	ror.w	#8, d0
	move.b	d0, (W+$0BB8).w
	ror.w	#8, d0
	move.b	#$01, d0
	move.b	d0, (W+$0BBB).w
	move.b	#$FF, d0
	move.b	d0, (W+$0BBE).w
CODE_C008D9:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts					; RTL

; -- CODE_C0094B: state-machine task (state $DF, substate $E0) --------------
CODE_C0094B:
	clr.b	(W+$DF).w			; STZ $DF (16)
	clr.b	(W+$E0).w
	clr.b	(W+$E1).w			; STZ $E1 (16)
	clr.b	(W+$E2).w
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
CODE_C00953:
	moveq	#0, d1
	move.b	(W+$DF).w, d1			; LDX $DF
	move.w	d1, d3				; JSR (DATA_C00960,x)
	add.w	d3, d3
	lea	DATA_C00960_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C00B7D
	jsr	CODE_C00114
	bra.s	CODE_C00953

DATA_C00960_68k:				; X = 0,2,4,6,8 (word index * 2)
	dc.l	CODE_C0096A
	dc.l	CODE_C062BE
	dc.l	CODE_C00983
	dc.l	CODE_C009DC
	dc.l	CODE_C00A42

; -- CODE_C0096A: state 0 init ------------------------------------------------
CODE_C0096A:
	move.b	#$04, d0
	jsr	CODE_C008E8
	moveq	#$02, d2			; LDY #$02
	jsr	CODE_C016D4
	move.b	#$02, d0
	move.b	d0, (W+$DF).w
	clr.b	(W+$E0).w
	move.b	#$07, d0
	or.b	d0, (W+$CA).w			; TSB $CA
	jsr	CODE_C03A25
	rts

; -- CODE_C00A42: state 8 ----------------------------------------------------
CODE_C00A42:
	move.b	(W+$E0).w, d0			; LDA $E0 (A = 0 on the BEQ path too)
	beq.s	CODE_C00A49
	jmp	CODE_C00AD1

CODE_C00A49:
	moveq	#PLAN_TITLE, d0			; Genesis: dedicated Title Screen palette plan
	jsr	GenSetPlan
	jsr	CODE_C03D68
	move.b	#$07, d0
	or.b	d0, (W+$CA).w			; TSB $CA
	move.b	#$04, d0
	jsr	CODE_C008E8
	moveq	#$02, d2
	jsr	CODE_C016D4
	jsr	CODE_C00114
	moveq	#$16, d2
	jsr	CODE_C016D4
	jsr	CODE_C00114
	moveq	#$18, d2
	jsr	CODE_C016D4
	jsr	CODE_C00114
	moveq	#$48, d2
	jsr	CODE_C016D4
	move.b	#$DA, d0
	jsr	CODE_C008E8
	move.b	#$42, d0
	jsr	CODE_C008E8
	moveq	#$0A, d2
	jsr	CODE_C03B83
	moveq	#$06, d2
	jsr	CODE_C03B83
	jsr	CODE_C00BB3
	clr.b	(W+$39).w			; STZ $39
	jsr	CODE_C1083B			; returns Z (68k Z = SNES Z), X = object
	bne.s	CODE_C00AA1
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	#$0E, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	move.b	#$01, d0
	move.b	d0, $0B(a0,d1.w)		; STA $000B,x
CODE_C00AA1:
	andi.w	#$00FF, d1			; REP #$20 : SEP #$10
	andi.w	#$00FF, d2
	clr.w	(W+$09CA).w			; STZ (16)
	clr.w	(W+$09CC).w
	clr.w	(W+$09CE).w
	clr.w	(W+$00D8).w
	clr.w	(W+$00DA).w
	move.l	a5, -(sp)			; PHP : PHD
	jsr	CODE_C30740
	move.l	(sp)+, a5			; PLD : PLP
	move.w	#$0C01, d0			; LDA #$0C01
	STW	d0, (W+$0300).w
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C03D7B
	jsr	CODE_C0397E
	addq.b	#1, (W+$E0).w			; INC $E0
	move.b	#$F0, d0
	move.b	d0, (W+$E3).w
	rts
