; ---------------------------------------------------------------------------
; unit111: bank C0 (CODE_C03BEC .. CODE_C03D7B). Translated from
; build/work/unit111.txt.
;  * C03BEC: inner loop of the solid-tile VRAM writer (writes $2118 -> trap).
;  * C03C17 / C03C3C: object animation script stepper (scripts in bank C4).
;  * C03C72 / C03C98 / C03C9E / C03CC4: on-screen test, then register the
;    object (D) in one of six draw lists ($09CA-$09CF counts, $09D0.. lists).
;  * C03D68: clear $0BB3-$1FA0.
;  * C03D7B: OAM buffer build (sets the WRAM port $2181-$2183 -> trap).
; Carry returns follow the convention: 68k C and X = SNES carry.
; ---------------------------------------------------------------------------

; -- CODE_C03BEC: write 8 words of a solid-colour tile row pattern -----------
; Only reached from CODE_C03BDC, which is hand-written in src/c0_misc.asm and
; does not use this code. Writes VRAM through $2118 directly -> trap there.
CODE_C03BEC:
	move.b	d0, -(sp)			; PHA
	move.b	d0, (W+$02).w			; STA $02
	moveq	#$02, d2			; LDY #$02
CODE_C03BF1:
	move.b	#$00, d0			; LDA #$00
	move.b	(W+$02).w, d3			; LSR $02
	lsr.b	#1, d3
	move.b	d3, (W+$02).w
	bcc.s	CODE_C03BF8
	subq.b	#1, d0				; DEC
CODE_C03BF8:
	ror.w	#8, d0				; XBA
	move.b	#$00, d0			; LDA #$00
	move.b	(W+$02).w, d3			; LSR $02
	lsr.b	#1, d3
	move.b	d3, (W+$02).w
	bcc.s	CODE_C03C00
	subq.b	#1, d0				; DEC
CODE_C03C00:
	ror.w	#8, d0				; XBA
	moveq	#$07, d1			; LDX #$07
CODE_C03C05:
	move.l	#$00C03C05, (TRAP_ADDR).l	; STA $2118 (VRAM data port)
	jmp	Trap
CODE_C03C05_tail:				; (unreachable until $2118 is handled)
	subq.b	#1, d1				; DEX : BPL
	bpl.s	CODE_C03C05
	subq.b	#1, d2				; DEY : BNE
	bne	CODE_C03BF1
	move.b	(sp)+, d0			; PLA
	addq.b	#1, d0				; INC
	cmpi.b	#$10, d0			; CMP #$10 : BCC
	blo	CODE_C03BEC
	rts

; -- CODE_C03C17: count down $16; at 0 step the animation script ------------
CODE_C03C17:
	move.w	sr, d4				; keep the caller's C/X/V (SNES DEC keeps C)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	subq.b	#1, $16(a5)			; DEC $16 : BEQ
	beq.s	CODE_C03C1E
	move.w	sr, d3				; N/Z from DEC, C/X/V from entry
	andi.b	#$0C, d3
	andi.b	#$13, d4
	or.b	d4, d3
	move.w	d3, ccr
	rts

CODE_C03C1E:
	move.b	$11(a5), d0			; LDA $10 (16)
	lsl.w	#8, d0
	move.b	$10(a5), d0
	andi.w	#$7FFF, d0			; AND #$7FFF
	addq.w	#3, d0				; ADC #$0003 (carry clear from REP #$21)
	moveq	#0, d4				; d4.b = SNES carry for the return (0)
	move.b	d0, $10(a5)			; STA $10
	ror.w	#8, d0
	move.b	d0, $11(a5)
	ror.w	#8, d0
	move.b	$17(a5), d1			; LDX $17 : BPL
	bpl	CODE_C03C5B
	bsr	CODE_C03C1E_ptr			; LDA ($10) (16, DB=$C4)
	move.b	1(a0), d0
	lsl.w	#8, d0
	move.b	(a0), d0
	move.b	$11(a5), d3			; CLC : ADC $10
	lsl.w	#8, d3
	move.b	$10(a5), d3
	add.w	d3, d0
	scs	d4				; d4.b = SNES carry from this ADC
	move.b	d0, $10(a5)			; STA $10
	ror.w	#8, d0
	move.b	d0, $11(a5)
	ror.w	#8, d0
	bra	CODE_C03C5B

; Local helper: a0 = Genesis address of $C4:($10) (16-bit pointer at $10(a5)).
; Clobbers d3.
CODE_C03C1E_ptr:
	moveq	#0, d3
	move.b	$11(a5), d3
	lsl.w	#8, d3
	move.b	$10(a5), d3
	lea	(SNESROM+$040000).l, a0
	adda.l	d3, a0
	rts

; -- CODE_C03C3C: start animation A of set $12 ------------------------------
CODE_C03C3C:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$C4, d1			; LDX #$C4 : PHX : PLB (DB = $C4)
	moveq	#0, d4				; SNES carry at return: 0 (16-bit ASL of $12&$FF)
	add.b	d0, d0				; ASL
	move.b	d0, -(sp)			; PHA
	moveq	#0, d0				; LDA $12 : AND #$00FF
	move.b	$12(a5), d0
	add.w	d0, d0				; ASL
	move.w	d0, d1				; TAX
	lea	(SNESROM+$040000).l, a0		; LDA.l DATA_C40000,x
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	move.b	d0, $10(a5)			; STA $10
	ror.w	#8, d0
	move.b	d0, $11(a5)
	ror.w	#8, d0
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	(sp)+, d2			; PLY
	bsr	CODE_C03C1E_ptr			; LDA ($10),y (16)
	move.b	1(a0,d2.w), d0
	lsl.w	#8, d0
	move.b	(a0,d2.w), d0
	move.b	d0, $10(a5)			; STA $10
	ror.w	#8, d0
	move.b	d0, $11(a5)
	ror.w	#8, d0
CODE_C03C5B:
	bsr	CODE_C03C1E_ptr			; LDA ($10) (8)
	move.b	(a0), d0
	move.b	d0, $13(a5)			; STA $13
	moveq	#$01, d2			; LDY #$01
	move.b	(a0,d2.w), d0			; LDA ($10),y
	move.b	d0, $16(a5)			; STA $16
	addq.b	#1, d2				; INY
	move.b	(a0,d2.w), d0			; LDA ($10),y
	move.b	d0, $17(a5)			; STA $17
	moveq	#$08, d3			; return flags: N=1 (LDA #$80)
	btst	#7, $11(a5)			; TSB: Z = (old $11 & $80) == 0
	bne.s	CODE_C03C5B_nz
	ori.b	#$04, d3
CODE_C03C5B_nz:
	tst.b	d4				; C = X = carry from the ADC / ASL
	beq.s	CODE_C03C5B_nc
	ori.b	#$11, d3
CODE_C03C5B_nc:
	move.b	#$80, d0			; LDA #$80 : TSB $11
	or.b	d0, $11(a5)
	move.w	d3, ccr
	rts					; PLB : RTL

; -- CODE_C03C72: on-screen test (X window $80/$200, Y window $20/$120) -----
CODE_C03C72:
	andi.w	#$00FF, d1			; SEP #$11 (X8, carry set)
	andi.w	#$00FF, d2
	move.b	$06(a5), d0			; LDA $05 (16)
	lsl.w	#8, d0
	move.b	$05(a5), d0
	move.b	(W+$1DC6).w, d3			; SBC $1DC5 (carry set)
	lsl.w	#8, d3
	move.b	(W+$1DC5).w, d3
	sub.w	d3, d0
	addi.w	#$0080, d0			; CLC : ADC #$0080
	cmpi.w	#$0200, d0			; CMP #$0200 : BCS
	bhs	CODE_C03CBF
	move.b	$09(a5), d0			; LDA $08 (16)
	lsl.w	#8, d0
	move.b	$08(a5), d0
	LDW	(W+$1DC8).w, d3			; SEC : SBC $1DC8
	sub.w	d3, d0
	addi.w	#$0020, d0			; CLC : ADC #$0020
	cmpi.w	#$0120, d0			; CMP #$0120 : BCC
	blo	CODE_C03CE5
	clr.b	$0E(a5)				; SEP #$20 : STZ $0E
	ori	#$11, ccr			; carry still set from CMP
	rts

CODE_C03C98:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	bra	CODE_C03CE5

; -- CODE_C03C9E: on-screen test (X window $20/$140, Y window $20/$120) -----
CODE_C03C9E:
	andi.w	#$00FF, d1			; SEP #$11 (X8, carry set)
	andi.w	#$00FF, d2
	move.b	$06(a5), d0			; LDA $05 (16)
	lsl.w	#8, d0
	move.b	$05(a5), d0
	move.b	(W+$1DC6).w, d3			; SBC $1DC5 (carry set)
	lsl.w	#8, d3
	move.b	(W+$1DC5).w, d3
	sub.w	d3, d0
	addi.w	#$0020, d0			; CLC : ADC #$0020
	cmpi.w	#$0140, d0			; CMP #$0140 : BCS
	bhs	CODE_C03CBF
	move.b	$09(a5), d0			; LDA $08 (16)
	lsl.w	#8, d0
	move.b	$08(a5), d0
	LDW	(W+$1DC8).w, d3			; SEC : SBC $1DC8
	sub.w	d3, d0
	addi.w	#$0020, d0			; CLC : ADC #$0020
	cmpi.w	#$0120, d0			; CMP #$0120 : BCC
	blo	CODE_C03CE5
CODE_C03CBF:
	clr.b	$0E(a5)				; SEP #$20 : STZ $0E
	ori	#$11, ccr			; carry set (from CMP / BCS taken)
	rts

; -- CODE_C03CC4: on-screen test (X window $40/$180, Y window $60/$1A0) -----
CODE_C03CC4:
	andi.w	#$00FF, d1			; SEP #$11 (X8, carry set)
	andi.w	#$00FF, d2
	move.b	$06(a5), d0			; LDA $05 (16)
	lsl.w	#8, d0
	move.b	$05(a5), d0
	move.b	(W+$1DC6).w, d3			; SBC $1DC5 (carry set)
	lsl.w	#8, d3
	move.b	(W+$1DC5).w, d3
	sub.w	d3, d0
	addi.w	#$0040, d0			; CLC : ADC #$0040
	cmpi.w	#$0180, d0			; CMP #$0180 : BCS
	bhs	CODE_C03CBF
	move.b	$09(a5), d0			; LDA $08 (16)
	lsl.w	#8, d0
	move.b	$08(a5), d0
	LDW	(W+$1DC8).w, d3			; SEC : SBC $1DC8
	sub.w	d3, d0
	addi.w	#$0060, d0			; CLC : ADC #$0060
	cmpi.w	#$01A0, d0			; CMP #$01A0 : BCS
	bhs	CODE_C03CBF
CODE_C03CE5:
	move.b	#$81, d1			; LDX #$81 : STX $0E
	move.b	d1, $0E(a5)
	move.b	$0F(a5), d1			; LDX $0F : JMP (DATA_C03CEE,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C03CEE_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C03CEE_68k:
	dc.l	CODE_C03CFA
	dc.l	CODE_C03D0C
	dc.l	CODE_C03D1E
	dc.l	CODE_C03D30
	dc.l	CODE_C03D42
	dc.l	CODE_C03D54

; -- draw-list append: list[count] = D; count += 2 (unless count = $40) -----
CODE_C03CFA:
	move.b	(W+$09CA).w, d1			; LDX $09CA
	cmpi.b	#$40, d1			; CPX #$40 : BEQ
	beq	CODE_C03D64
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	lea	(W+$09D0).w, a0			; STA $09D0,x (16)
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	addq.b	#2, d1				; INX : INX
	move.b	d1, (W+$09CA).w			; STX $09CA
	bra	CODE_C03D64

CODE_C03D0C:
	move.b	(W+$09CB).w, d1
	cmpi.b	#$40, d1
	beq	CODE_C03D64
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	lea	(W+$0A10).w, a0			; STA $0A10,x (16)
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	addq.b	#2, d1
	move.b	d1, (W+$09CB).w
	bra	CODE_C03D64

CODE_C03D1E:
	move.b	(W+$09CC).w, d1
	cmpi.b	#$40, d1
	beq	CODE_C03D64
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	lea	(W+$0A50).w, a0			; STA $0A50,x (16)
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	addq.b	#2, d1
	move.b	d1, (W+$09CC).w
	bra	CODE_C03D64

CODE_C03D30:
	move.b	(W+$09CD).w, d1
	cmpi.b	#$40, d1
	beq	CODE_C03D64
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	lea	(W+$0A90).w, a0			; STA $0A90,x (16)
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	addq.b	#2, d1
	move.b	d1, (W+$09CD).w
	bra	CODE_C03D64

CODE_C03D42:
	move.b	(W+$09CE).w, d1
	cmpi.b	#$40, d1
	beq	CODE_C03D64
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	lea	(W+$0AD0).w, a0			; STA $0AD0,x (16)
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	addq.b	#2, d1
	move.b	d1, (W+$09CE).w
	bra	CODE_C03D64

CODE_C03D54:
	move.b	(W+$09CF).w, d1
	cmpi.b	#$40, d1
	beq	CODE_C03D64
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	lea	(W+$0B10).w, a0			; STA $0B10,x (16)
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	addq.b	#2, d1
	move.b	d1, (W+$09CF).w
CODE_C03D64:
	andi	#$EE, ccr			; SEP #$20 : CLC
	rts

; -- CODE_C03D68: clear $0BB3-$1FA0 ($9F7 words) ----------------------------
CODE_C03D68:
	lea	(W+$0BB3).w, a0			; STZ $0BB3,x (odd base: byte stores)
	move.w	#$09F7-1, d3
CODE_C03D70:
	clr.b	(a0)+
	clr.b	(a0)+
	dbf	d3, CODE_C03D70
	move.w	#$00EE, d1			; X ends at $13EE; SEP #$30 keeps $EE
	moveq	#0, d2				; Y ends at 0
	rts

; -- CODE_C03D7B: build the OAM buffer ($0700/$0900) ------------------------
CODE_C03D7B:
	move.l	a5, -(sp)			; PHP : PHD : PHB
	lea	(W).w, a5			; PEA $0000 : PLD
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	clr.b	(W+$DC).w			; STZ $DC
	jsr	CODE_C04155
	jsr	CODE_C041B5
	jsr	CODE_C0422E
	clr.b	(W+$15).w			; STZ $15
	clr.b	(W+$1C).w			; STZ $1C
	move.b	#$18, d0			; LDA #$18 : STA $DC
	move.b	d0, (W+$DC).w
	jsr	GenFuseBegin			; Genesis: objects go straight to GEN_SPRLIST
	lsl.b	#2, d0				; ASL : ASL (carry out 0)
	addi.b	#$00, d0			; ADC #<$7E0700 (+ carry 0) = $60
	; STA $2181/$2182/$2183: WRAM port address = $7E0700 + $60. The port's
	; users (CODE_C04106) write $0700 + 4*$DC directly, so nothing to set up.
CODE_C03D7B_wram:
	move.b	#$7E, d0			; (A after LDA #$7E : STA $2183)
	lea	(W).w, a5			; PEA $0000 : PLD ; DB = $C7
	jsr	CODE_C03E18
	jsr	CODE_C03E03
	jsr	CODE_C03E7C
	andi.w	#$00FF, d1			; PLB : SEP #$30
	andi.w	#$00FF, d2
	move.b	(W+$DC).w, d0			; LDA $DC : BMI
	bmi	CODE_C03DF4
	andi.b	#$03, d0			; AND #$03 : BEQ
	beq	CODE_C03DD7
CODE_C03DC4:
	move.b	(W+$15).w, d3			; LSR $15 : LSR $15
	lsr.b	#2, d3
	move.b	d3, (W+$15).w
	addq.b	#1, d0				; INC
	cmpi.b	#$04, d0			; CMP #$04 : BNE
	bne	CODE_C03DC4
	move.b	(W+$DC).w, d0			; LDA $DC
	lsr.b	#2, d0				; LSR : LSR
	move.b	d0, d1				; TAX (X8)
	move.b	(W+$15).w, d0			; LDA $15
	lea	(W+$0900).w, a0			; STA $0900,x
	move.b	d0, (a0,d1.w)
CODE_C03DD7:
	move.b	(W+$DC).w, d0			; LDA $DC
	move.b	d0, (GEN_OAMEND).l		; Genesis: early-stop hint for GenSprites / GenTilePass
	if FUSE
	tst.b	(GEN_FBUILD).l			; fused build: no object entries in OAM;
	beq.s	CODE_C03DD7_old			; hide slots $18+ once, then they stay hidden
	tst.b	(GEN_OAMCLEAN).l
	beq.s	CODE_C03DD7_hide
	move.w	#$0900, d1			; (X after the loop)
	move.b	#$E0, d0
	bra.s	CODE_C03DF4
CODE_C03DD7_hide:
	st	(GEN_OAMCLEAN).l
	moveq	#$18, d0
CODE_C03DD7_old:
	endif
	andi.w	#$007F, d0			; REP #$30 : AND #$007F
	add.w	d0, d0				; ASL : ASL
	add.w	d0, d0
	addi.w	#$0700, d0			; CLC : ADC #$0700
	move.w	d0, d1				; TAX
	move.b	#$E0, d0			; SEP #$20 : LDA #$E0
	lea	(W).w, a0
	lea	(a0,d1.w), a0
	bra.s	CODE_C03DE9_chk4
CODE_C03DE9_u4:
	move.b	d0, 1(a0)
	move.b	d0, 5(a0)
	move.b	d0, 9(a0)
	move.b	d0, 13(a0)
	lea	16(a0), a0
	addi.w	#16, d1
CODE_C03DE9_chk4:
	cmpi.w	#$08F0, d1
	bls.s	CODE_C03DE9_u4
CODE_C03DE9:
	cmpi.w	#$0900, d1
	bhs.s	CODE_C03DF4
	move.b	d0, 1(a0)
	addq.l	#4, a0
	addq.w	#4, d1
	bra.s	CODE_C03DE9
CODE_C03DF4:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$30, d0			; LDA #$30 : STA $08FF
	move.b	d0, (W+$08FF).w
	move.b	#$E0, d0			; LDA #$E0 : STA $08FD
	move.b	d0, (W+$08FD).w
	movea.l	(sp)+, a5			; PLD : PLP
	rts
