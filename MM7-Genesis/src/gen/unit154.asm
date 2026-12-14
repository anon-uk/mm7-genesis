; ---------------------------------------------------------------------------
; unit154: bank C0 pause-screen helpers (CODE_C04A6C .. CODE_C04CCF).
; Translated from build/work3/unit154.txt. DB = $80; D = $0000 or $1F60 as
; noted per routine. A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C04A6C (D=0000): restore Plane A ($C000) & Plane B ($E000) from $7F:8100 --
; Called during forced blank ($AD bit 7 set).
CODE_C04A6C:
	jsr	GenQCacheInv			; Genesis: planes rewritten (tilemap cache)
	movem.l	d1-d5/a0/a6, -(sp)
	move.w	sr, -(sp)
	move.w	#$2700, sr
	lea	(SRAM7F+$8100).l, a0
	move.w	#VRAM_PLANE_A, d0
	move.w	#$1000, d4
	jsr	GenDma
	lea	(SRAM7F+$9100).l, a0
	move.w	#VRAM_PLANE_B, d0
	move.w	#$1000, d4
	jsr	GenDma
	move.w	(sp)+, sr
	movem.l	(sp)+, d1-d5/a0/a6
	move.b	#$01, d0
	rts

; -- CODE_C04A9C (D=1F60): save BG scroll and PPU shadow regs ----------------
CODE_C04A9C:
	LDW	(W+$00AE).w, d0			; REP #$20
	STW	d0, $20(a5)
	LDW	(W+$00B0).w, d0
	STW	d0, $22(a5)
	LDW	(W+$00B2).w, d0
	STW	d0, $24(a5)
	LDW	(W+$00B4).w, d0
	STW	d0, $26(a5)
	move.b	(W+$00BA).w, d0			; SEP #$20
	move.b	d0, $28(a5)
	move.b	(W+$00BB).w, d0
	move.b	d0, $29(a5)
	move.b	(W+$00C1).w, d0
	move.b	d0, (SRAM7F+$B3D0).l
	move.b	(W+$00C2).w, d0
	move.b	d0, (SRAM7F+$B3D1).l
	move.b	(W+$00C3).w, d0
	move.b	d0, (SRAM7F+$B3D2).l
	move.b	(W+$00C5).w, d0
	move.b	d0, (SRAM7F+$B3D3).l
	move.b	(W+$00BC).w, d0
	move.b	d0, (SRAM7F+$B3D4).l
	move.b	(W+$00BD).w, d0
	move.b	d0, (SRAM7F+$B3D5).l
	move.b	(W+$00BE).w, d0
	move.b	d0, (SRAM7F+$B3D6).l
	move.b	(W+$00BF).w, d0
	move.b	d0, (SRAM7F+$B3D7).l
	move.b	(W+$00C0).w, d0
	move.b	d0, (SRAM7F+$B3D8).l
	move.b	(W+$00C7).w, d0
	move.b	d0, (SRAM7F+$B3D9).l
	rts

; -- CODE_C04B05 (D=0000): disable and back up HDMA table ($0920 -> $7FB400) -
CODE_C04B05:
	clr.b	(W+$00C7).w
	moveq	#$3F, d1
	lea	(W+$0920).w, a0
	lea	(SRAM7F+$B400).l, a1
CODE_C04B0A:
	move.b	(a0,d1.w), d0
	move.b	d0, (a1,d1.w)
	clr.b	(a0,d1.w)
	subq.b	#1, d1				; DEX : BPL
	bpl.s	CODE_C04B0A
	rts

; -- CODE_C04B18 (D=1F60): restore BG scroll and PPU shadow regs -------------
CODE_C04B18:
	LDW	$20(a5), d0			; REP #$20
	STW	d0, (W+$00AE).w
	LDW	$22(a5), d0
	STW	d0, (W+$00B0).w
	LDW	$24(a5), d0
	STW	d0, (W+$00B2).w
	LDW	$26(a5), d0
	STW	d0, (W+$00B4).w
	move.b	$28(a5), d0			; SEP #$20
	move.b	d0, (W+$00BA).w
	move.b	$29(a5), d0
	move.b	d0, (W+$00BB).w
	move.b	(SRAM7F+$B3D0).l, d0
	move.b	d0, (W+$00C1).w
	move.b	(SRAM7F+$B3D1).l, d0
	move.b	d0, (W+$00C2).w
	move.b	(SRAM7F+$B3D2).l, d0
	move.b	d0, (W+$00C3).w
	move.b	(SRAM7F+$B3D3).l, d0
	move.b	d0, (W+$00C5).w
	move.b	(SRAM7F+$B3D4).l, d0
	move.b	d0, (W+$00BC).w
	move.b	(SRAM7F+$B3D5).l, d0
	move.b	d0, (W+$00BD).w
	move.b	(SRAM7F+$B3D6).l, d0
	move.b	d0, (W+$00BE).w
	move.b	(SRAM7F+$B3D7).l, d0
	move.b	d0, (W+$00BF).w
	move.b	(SRAM7F+$B3D8).l, d0
	move.b	d0, (W+$00C0).w
	move.b	(SRAM7F+$B3D9).l, d0
	move.b	d0, (W+$00C7).w
	rts

; -- CODE_C04B81 (D=1F60): restore HDMA table ($7FB400 -> $0920) -------------
CODE_C04B81:
	moveq	#$3F, d1
	lea	(SRAM7F+$B400).l, a0
	lea	(W+$0920).w, a1
CODE_C04B83:
	move.b	(a0,d1.w), d0
	move.b	d0, (a1,d1.w)
	subq.b	#1, d1				; DEX : BPL
	bpl.s	CODE_C04B83
	moveq	#0, d1
CODE_C04B8F:
	move.b	(a1,d1.w), d0
	bpl.s	CODE_C04B99
	move.b	#$01, d0
	move.b	d0, (a1,d1.w)
CODE_C04B99:
	move.b	d1, d0				; TXA : CLC : ADC #$07 : TAX
	addq.b	#7, d0
	move.b	d0, d1
	cmpi.b	#$2A, d1			; CPX #$2A : BCC
	blo.s	CODE_C04B8F
	rts

; -- CODE_C04BA3 (D=1F60): clear object ranges on pause exit -----------------
CODE_C04BA3:
	move.l	a5, -(sp)			; PHD (PHP is width-only; restores A8 X8)
	lea	(W).w, a5			; REP #$30 : LDA #$0000 : TCD
	move.w	#$0CC0, d1
CODE_C04BAE:
	bsr.s	CODE_C04BE1
	move.w	d1, d0				; TXA : CLC : ADC #$0040 : TAX
	addi.w	#$0040, d0
	move.w	d0, d1
	cmpi.w	#$0EC0, d0			; CMP #$0EC0 : BCC
	blo.s	CODE_C04BAE
	move.w	#$15C0, d1
CODE_C04BBF:
	bsr.s	CODE_C04BE1
	move.w	d1, d0				; TXA : CLC : ADC #$0020 : TAX
	addi.w	#$0020, d0
	move.w	d0, d1
	cmpi.w	#$16C0, d0			; CMP #$16C0 : BCC
	blo.s	CODE_C04BBF
	move.w	#$0C80, d1
	bsr.s	CODE_C04BE1
	clr.b	(W+$0BFA).w			; SEP #$20
	clr.b	(W+$0BC8).w
	clr.b	(W+$0BC9).w
	movea.l	(sp)+, a5			; PLD
	andi.w	#$00FF, d1			; PLP (restores X8)
	andi.w	#$00FF, d2
	rts

CODE_C04BE1:
	clr.w	(a5,d1.w)			; STZ $00,x (A16 X16, D=0000, X even)
	clr.w	$02(a5,d1.w)
	clr.w	$0E(a5,d1.w)
	clr.w	$0C(a5,d1.w)
	LDW	$08(a5,d1.w), d0
	addi.w	#$1000, d0
	STW	d0, $08(a5,d1.w)
	rts

; -- CODE_C04BF2 (D=1F60): build pause cursor window HDMA table ($7F:B300) ---
CODE_C04BF2:
	moveq	#0, d2
	jsr	CODE_C0076F
	moveq	#0, d1
	move.b	$33(a5), d0
	lsr.b	#1, d0				; LSR : BCS
	bcs.s	CODE_C04C07
	moveq	#$07, d2
	jsr	CODE_C0076F
	moveq	#$10, d1
CODE_C04C07:
	move.b	$34(a5), d0
	bmi	CODE_C04C6C
	subq.b	#1, d0				; DEC : BNE
	bne.s	CODE_C04C15
	move.b	$31(a5), d0
	addi.b	#$10, d0
	bra.s	CODE_C04C17

CODE_C04C15:
	move.b	$30(a5), d0
CODE_C04C17:
	lsl.b	#2, d0				; ASL : ASL : TAY
	moveq	#0, d2
	move.b	d0, d2
	lea	(DATA_80969A).l, a0
	lea	(SRAM7F+$B300).l, a1
	move.b	(a0,d2.w), d0
	cmpi.b	#$80, d0			; CMP #$80 : BCC
	blo.s	CODE_C04C3C
	andi.b	#$7F, d0
	move.b	d0, -(sp)			; PHA
	move.b	#$7F, (a1,d1.w)
	move.b	#$FF, 1(a1,d1.w)
	clr.b	2(a1,d1.w)
	addq.b	#3, d1				; TXA : CLC : ADC #$03 : TAX
	move.b	(sp)+, d0			; PLA
CODE_C04C3C:
	move.b	d0, (a1,d1.w)
	move.b	#$FF, 1(a1,d1.w)		; REP #$20 : LDA #$00FF : STA $7FB301,x
	clr.b	2(a1,d1.w)
	move.b	#$FF, 7(a1,d1.w)		; STA $7FB307,x
	clr.b	8(a1,d1.w)
	move.b	#$FF, 10(a1,d1.w)		; STA $7FB30A,x
	clr.b	11(a1,d1.w)
	move.b	2(a0,d2.w), d0			; LDA DATA_80969A+1,y (16 LE)
	lsl.w	#8, d0
	move.b	1(a0,d2.w), d0
	STWB	d0, 4(a1,d1.w), 5(a1,d1.w)	; STA $7FB304,x
	move.b	3(a0,d2.w), d0			; SEP #$20 : LDA DATA_80969A+3,y
	move.b	d0, 3(a1,d1.w)
	move.b	#$7F, d0
	move.b	d0, 6(a1,d1.w)
	move.b	d0, 9(a1,d1.w)
	rts

CODE_C04C6C:
	andi.b	#$7F, d0
	lsl.b	#1, d0
	moveq	#0, d2
	move.b	d0, d2
	move.w	d1, -(sp)			; REP #$10 : PHX : TYX
	move.w	d2, d1
	lea	(DATA_8096EE).l, a0
	move.b	1(a0,d1.w), d2			; LDY DATA_8096EE,x (16 LE)
	lsl.w	#8, d2
	move.b	(a0,d1.w), d2
	move.w	(sp)+, d1			; PLX
	lea	(SNESROM).l, a0			; DB=$80 ROM pointer in Y
	lea	(SRAM7F+$B300).l, a1
CODE_C04C78:
	moveq	#0, d3
	move.w	d2, d3
	move.b	(a0,d3.l), d0
	beq.s	CODE_C04C97
	move.b	d0, (a1,d1.w)
	move.b	1(a0,d3.l), d0
	move.b	d0, 1(a1,d1.w)
	move.b	2(a0,d3.l), d0
	move.b	d0, 2(a1,d1.w)
	addq.w	#3, d1				; INX x3
	addq.w	#3, d2				; INY x3
	bra.s	CODE_C04C78

CODE_C04C97:					; local exit from disasm ($C04C97)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

; -- CODE_C04C9A (D=0000): clear pause tilemap buffer ($7F:A300..$7F:B2FF) ---
CODE_C04C9A:
	move.w	#$0FFE, d1			; REP #$30
	move.w	#$2000, d0
	lea	(SRAM7F+$A300).l, a0
CODE_C04CA2:
	move.w	#$0020, (a0,d1.w)		; STA $7FA300,x ($2000 LE)
	subq.w	#2, d1				; DEX : DEX : BPL
	bpl.s	CODE_C04CA2
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C04CAD (D=1F60): draw player HP and unlocked weapon meters/icons ---
CODE_C04CAD:
	move.b	(W+$0C2E).w, d0
	moveq	#0, d2
	jsr	CODE_C04CDA
	move.b	#$00, d0
	jsr	CODE_C04F2B
	move.b	#$02, d0
	move.b	d0, $2C(a5)
CODE_C04CBE:
	moveq	#0, d2
	move.b	$2C(a5), d2
	lea	(W+$0B83).w, a0
	move.b	(a0,d2.w), d0
	bpl.s	CODE_C04CCF
	andi.b	#$7F, d0
	jsr	CODE_C04CDA
	move.b	$2C(a5), d0
	jsr	CODE_C04F2B
CODE_C04CCF:
	addq.b	#2, $2C(a5)			; INC $2C : INC $2C
	move.b	$2C(a5), d0
	cmpi.b	#$20, d0
	bne.s	CODE_C04CBE
	rts
