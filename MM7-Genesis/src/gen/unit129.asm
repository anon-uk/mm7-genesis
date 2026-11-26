; ---------------------------------------------------------------------------
; unit129: bank C1 camera-column object spawner (CODE_C134AC .. CODE_C13616),
; per-frame object loops over $0C80/$0CC0-$0EBF/$15C0-$16BF with dispatch
; tables (CODE_C13619, CODE_C136C5, CODE_C136E4), and the start of the
; $0A=0 object handler (CODE_C14F36 .. CODE_C14F63).
; Translated from build/work/unit129.txt.
; ---------------------------------------------------------------------------

; -- local helper: a0 = Genesis address of $7E:(word[$10] + Y) ----------------
; ($10),y with DB = $7E (the pointer is a 16-bit address in bank $7E; a carry
; into bank $7F is ignored). Clobbers d4 and flags only.
CODE_C134AC_ind10y:
	move.b	(W+$11).w, d4
	lsl.w	#8, d4
	move.b	(W+$10).w, d4
	add.w	d2, d4				; + Y
	addi.w	#$8000, d4			; bank $7E rotated by $8000
	andi.l	#$FFFF, d4
	addi.l	#WRAM7E, d4
	movea.l	d4, a0
	rts

; -- CODE_C134AC: spawn objects for the column/row that just scrolled in -----
; A16 X16, D = 0 inside. $1DDF/$1DC5 (X camera), $1DE1/$1DC8 (Y camera).
CODE_C134AC:
	move.l	a5, -(sp)			; PHP : PHD
	lea	(W).w, a5			; LDA #$0000 : TCD
	LDWB	(W+$1DDF).w, (W+$1DE0).w, d0	; LDA $1DDF
	move.w	d0, d1				; TAX
	andi.w	#$FFE0, d0
	STW	d0, (W+$00).w
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0	; LDA $1DC5
	andi.w	#$FFE0, d0
	LDW	(W+$00).w, d3
	cmp.w	d3, d0				; CMP $00
	beq	CODE_C13520
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d3	; CPX $1DC5
	cmp.w	d3, d1
	blo	CODE_C134D1			; BCC
	subi.w	#$0020, d0			; SBC #$0020 (C = 1)
	bra	CODE_C134D4

CODE_C134D1:
	addi.w	#$0120, d0			; ADC #$0120 (C = 0)
CODE_C134D4:
	move.w	d0, d3				; BIT #$E000
	andi.w	#$E000, d3
	bne	CODE_C13520
	lsr.w	#4, d0
	move.w	d0, d1				; TAX
	; PEA / PLB: DB = $7E until CODE_C13531 (no code)
	lea	(WRAM7E+$7000).l, a0		; $7EF000
	move.b	1(a0,d1.w), d0			; LDA $7EF000,x
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STW	d0, (W+$10).w
	move.w	d0, d3
	move.b	3(a0,d1.w), d0			; LDA $7EF002,x
	lsl.w	#8, d0
	move.b	2(a0,d1.w), d0
	cmp.w	d3, d0				; CMP $10
	beq	CODE_C13531
	STW	d0, (W+$14).w
	move.w	#$0120, d0
	STW	d0, (W+$02).w
	LDW	(W+$1DC8).w, d0
	subi.w	#$0020, d0			; SEC : SBC #$0020
	bcc	CODE_C13506			; BCS (no borrow)
	move.w	#$0100, d0
	STW	d0, (W+$02).w
	moveq	#0, d0				; LDA #$0000 (16-bit)
CODE_C13506:
	andi.w	#$FFE0, d0
	STW	d0, (W+$00).w
CODE_C1350B:
	move.w	#$0006, d2			; LDY #$0006
	bsr	CODE_C134AC_ind10y
	move.b	1(a0), d0			; LDA ($10),y
	lsl.w	#8, d0
	move.b	(a0), d0
	LDW	(W+$00).w, d3
	sub.w	d3, d0				; SEC : SBC $00
	bcs	CODE_C13525			; BCC (borrow)
	andi.w	#$FFE0, d0
	LDW	(W+$02).w, d3
	cmp.w	d3, d0				; CMP $02
	blo	CODE_C13522
	beq	CODE_C13522
	bra	CODE_C13531

CODE_C13520:
	bra	CODE_C13532

CODE_C13522:
	bsr	CODE_C135D7
CODE_C13525:
	LDW	(W+$10).w, d0
	addq.w	#8, d0				; CLC : ADC #$0008
	STW	d0, (W+$10).w
	LDW	(W+$14).w, d3
	cmp.w	d3, d0				; CMP $14
	bne	CODE_C1350B
CODE_C13531:
	; PLB: DB = $80
CODE_C13532:
	LDWB	(W+$1DE1).w, (W+$1DE2).w, d0	; LDA $1DE1
	move.w	d0, d1				; TAX
	andi.w	#$FFE0, d0
	STW	d0, (W+$00).w
	LDW	(W+$1DC8).w, d0
	andi.w	#$FFE0, d0
	LDW	(W+$00).w, d3
	cmp.w	d3, d0				; CMP $00
	beq	CODE_C135B6
	LDW	(W+$1DC8).w, d3			; CPX $1DC8
	cmp.w	d3, d1
	bhs	CODE_C1354F			; BCS
	addi.w	#$0100, d0			; ADC #$0100 (C = 0)
	bra	CODE_C13552

CODE_C1354F:
	subi.w	#$0020, d0			; SBC #$0020 (C = 1)
CODE_C13552:
	move.w	d0, d3				; BIT #$E000
	andi.w	#$E000, d3
	bne	CODE_C135D4
	lsr.w	#5, d0
	move.w	d0, d1				; TAX
	; PEA / PLB: DB = $7E until CODE_C135D3 (no code)
	moveq	#0, d0				; LDA #$0000 (A16), then SEP #$21
	lea	(WRAM7E+$7300).l, a0		; $7EF300
	move.b	1(a0,d1.w), d0			; LDA $7EF301,x (8-bit)
	sub.b	(a0,d1.w), d0			; SBC $7EF300,x (C = 1)
	move.b	d0, (W+$06).w			; STA $06 (Z = result)
	beq	CODE_C135D3			; REP #$20 : BEQ
	moveq	#0, d0				; LDA $7EF300,x : AND #$00FF
	move.b	(a0,d1.w), d0
	add.w	d0, d0				; ASL (C = 0 out)
	move.w	d0, d2				; TAY
	lea	(WRAM7E+$7200).l, a0		; $7EF200
	move.b	1(a0,d2.w), d0			; LDA $7EF200,y
	lsl.w	#8, d0
	move.b	(a0,d2.w), d0
	addi.w	#$F500, d0			; ADC #$F500 (C = 0 from ASL)
	STW	d0, (W+$10).w
	move.w	#$0140, d0
	STW	d0, (W+$02).w
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0	; LDA $1DC5
	subi.w	#$0020, d0			; SEC : SBC #$0020
	bcc	CODE_C13598			; BCS
	move.w	#$0120, d0
	STW	d0, (W+$02).w
	moveq	#0, d0
CODE_C13598:
	andi.w	#$FFE0, d0
	STW	d0, (W+$00).w
	STW	d1, (W+$04).w			; STX $04
	STW	d2, (W+$08).w			; STY $08
CODE_C135A1:
	move.w	#$0004, d2			; LDY #$0004
	bsr	CODE_C134AC_ind10y
	move.b	1(a0), d0			; LDA ($10),y
	lsl.w	#8, d0
	move.b	(a0), d0
	LDW	(W+$00).w, d3
	sub.w	d3, d0				; SEC : SBC $00
	bcs	CODE_C135BB			; BCC (borrow)
	andi.w	#$FFE0, d0
	LDW	(W+$02).w, d3
	cmp.w	d3, d0				; CMP $02
	blo	CODE_C135B8
	beq	CODE_C135B8
	bra	CODE_C135D3

CODE_C135B6:
	bra	CODE_C135D4

CODE_C135B8:
	bsr	CODE_C135D7
CODE_C135BB:
	subq.b	#1, (W+$06).w			; SEP #$20 : DEC $06
	beq	CODE_C135D3			; REP #$21 : BEQ
	LDW	(W+$08).w, d2			; INC $08 : INC $08
	addq.w	#2, d2
	STW	d2, (W+$08).w
	; LDY $08 (d2 already holds it)
	lea	(WRAM7E+$7200).l, a0		; LDA $7EF200,y
	move.b	1(a0,d2.w), d0
	lsl.w	#8, d0
	move.b	(a0,d2.w), d0
	addi.w	#$F500, d0			; ADC #$F500 (C = 0)
	STW	d0, (W+$10).w
	bra	CODE_C135A1

CODE_C135D3:
	; PLB: DB = $80
CODE_C135D4:
	movea.l	(sp)+, a5			; PLD
	andi.w	#$00FF, d1			; PLP: both callers end up in X8
	andi.w	#$00FF, d2			; (see notes)
	rts					; PLP : RTL

; -- CODE_C135D7: spawn the object described by the 8-byte entry at ($10) ----
; Entry: +0 spawned flag, +1 type (C1080B slot finder index/2), +2 -> $0A,
; +3 -> $0B, +4 (16) -> $05, +6 (16) -> $08; $0C = entry pointer.
; A16 X16 in, D = 0, DB = $7E. Returns A16; Z from C1080B / the flag byte.
CODE_C135D7:
	moveq	#0, d2				; LDY #$0000
	moveq	#0, d0				; TYA (A16 = 0)
	bsr	CODE_C134AC_ind10y
	move.b	(a0), d0			; SEP #$20 : LDA ($10),y
	bne	CODE_C13616
	move.b	1(a0), d0			; INY : LDA ($10),y
	addq.w	#1, d2
	add.b	d0, d0				; ASL
	move.w	d0, d1				; TAX (16-bit, B = 0)
	jsr	CODE_C1080B
	bne	CODE_C13616
	moveq	#0, d2				; DEY (Y = 0)
	move.b	#$01, d0			; LDA #$01
	bsr	CODE_C134AC_ind10y
	move.b	d0, (a0)			; STA ($10),y
	moveq	#2, d2				; INY : INY
	lea	(W).w, a4
	addq.b	#1, (a4,d1.w)			; INC $0000,x
	move.b	2(a0), d0			; LDA ($10),y
	move.b	d0, $0A(a4,d1.w)		; STA $000A,x
	move.b	3(a0), d0			; INY : LDA ($10),y
	move.b	d0, $0B(a4,d1.w)		; STA $000B,x
	moveq	#4, d2				; INY
	move.b	5(a0), d0			; REP #$21 : LDA ($10),y (16)
	lsl.w	#8, d0
	move.b	4(a0), d0
	move.b	d0, $05(a4,d1.w)		; STA $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a4,d1.w)
	ror.w	#8, d0
	moveq	#6, d2				; INY : INY
	move.b	7(a0), d0			; LDA ($10),y
	lsl.w	#8, d0
	move.b	6(a0), d0
	move.b	d0, $08(a4,d1.w)		; STA $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a4,d1.w)
	ror.w	#8, d0
	LDW	(W+$10).w, d0			; LDA $10
	move.b	d0, $0C(a4,d1.w)		; STA $000C,x
	ror.w	#8, d0
	move.b	d0, $0D(a4,d1.w)
	ror.w	#8, d0
	rts

CODE_C13616:
	rts					; REP #$20 : RTS

; -- CODE_C13619: run objects $0CC0-$0E80 (step $40), dispatch on $0A -------
; Entry A16 X8 (D = $0C80 from caller). Leaves D = $0E80.
CODE_C13619:
	moveq	#2, d1				; LDX #$02
	move.b	d1, (W+$0BD7).w			; STX $0BD7
	move.w	#$0CC0, d0
CODE_C13623:
	lea	(W).w, a5			; TCD (D < $8000)
	adda.w	d0, a5
	move.b	(a5), d1			; LDX $00
	beq	CODE_C13651
	move.b	$06(a5), d0			; LDA $05 : STA $1F
	lsl.w	#8, d0
	move.b	$05(a5), d0
	move.b	d0, $1F(a5)
	ror.w	#8, d0
	move.b	d0, $20(a5)
	move.b	$09(a5), d0			; LDA $08 : STA $21
	lsl.w	#8, d0
	move.b	$08(a5), d0
	move.b	d0, $21(a5)
	ror.w	#8, d0
	move.b	d0, $22(a5)
	ror.w	#8, d0
	move.b	(W+$0BC0).w, d0			; SEP #$30 : LDA $0BC0
	beq	CODE_C13645
	move.b	(a5), d0			; LDA $00
	bmi	CODE_C13645
	move.b	$0E(a5), d0			; LDA $0E
	beq	CODE_C1364C
	jsr	CODE_C03C9E
	bra	CODE_C1364C

CODE_C13645:
	move.b	$0A(a5), d0			; LDA $0A : ASL : TAX
	add.b	d0, d0
	moveq	#0, d1
	move.b	d0, d1
	move.w	d1, d3				; JSR (DATA_C1365F,x)
	add.w	d3, d3
	lea	DATA_C1365F_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
CODE_C1364C:
	andi.w	#$00FF, d1			; REP #$21 : SEP #$10
	andi.w	#$00FF, d2
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
CODE_C13651:
	addi.w	#$0040, d0			; ADC #$0040 (C = 0 on every path)
	cmpi.w	#$0EC0, d0
	blo	CODE_C13623
	moveq	#0, d1				; LDX #$00
	move.b	d1, (W+$0BD7).w			; STX $0BD7
	rts

DATA_C1365F_68k:
	dc.l	CODE_C14F36
	dc.l	CODE_C1508A
	dc.l	CODE_C1508A
	dc.l	CODE_C15160
	dc.l	CODE_C1534B
	dc.l	CODE_C154EA
	dc.l	CODE_C156C5
	dc.l	CODE_C15AF9
	dc.l	CODE_C15AFC
	dc.l	CODE_C15C37
	dc.l	CODE_C15F66
	dc.l	CODE_C14F36
	dc.l	CODE_C152DB
	dc.l	CODE_C15462
	dc.l	CODE_C15673
	dc.l	CODE_C15AFC
	dc.l	CODE_C160E0
	dc.l	CODE_C15E49
	dc.l	CODE_C15F66
	dc.l	CODE_C161A6
	dc.l	CODE_C14F36
	dc.l	CODE_C14F36
	dc.l	CODE_C14F36
	dc.l	CODE_C1369D
	dc.l	CODE_C136A2
	dc.l	CODE_C136A7
	dc.l	CODE_C136AC
	dc.l	CODE_C136B1
	dc.l	CODE_C136B6
	dc.l	CODE_C136BB
	dc.l	CODE_C136C0

; -- dispatch wrappers (never run in the reference; from the disassembly) ----
CODE_C1369D:
	jmp	CODE_D89ACE			; JSL : RTS
CODE_C136A2:
	jmp	CODE_D89B71
CODE_C136A7:
	jmp	CODE_D89BE7
CODE_C136AC:
	jmp	CODE_D89CDE
CODE_C136B1:
	jmp	CODE_D89CEA
CODE_C136B6:
CODE_C136BB:
CODE_C136C0:
	jmp	CODE_D89C8A

; -- CODE_C136C5: run the object at $0C80 (dispatch on $0A) -----------------
CODE_C136C5:
	move.w	#$0C80, d0			; REP #$21 : LDA #$0C80 : TCD
	lea	(W+$0C80).w, a5
	move.b	(a5), d1			; LDX $00
	beq	CODE_C136DD
	move.b	#$01, d0			; SEP #$30 : LDA #$01
	move.b	d0, (W+$0BD7).w
	move.b	$0A(a5), d0			; LDA $0A : ASL : TAX
	add.b	d0, d0
	moveq	#0, d1
	move.b	d0, d1
	move.w	d1, d3				; JSR (DATA_C136DE,x)
	add.w	d3, d3
	lea	DATA_C136DE_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
CODE_C136DD:
	rts

DATA_C136DE_68k:
	dc.l	CODE_C14127
	dc.l	CODE_C14398
	dc.l	CODE_C14EB4

; -- CODE_C136E4: run objects $15C0-$16A0 (step $20), dispatch on $0A -------
CODE_C136E4:
	moveq	#2, d1				; LDX #$02
	move.b	d1, (W+$0BD7).w			; STX $0BD7
	move.w	#$15C0, d0
CODE_C136EE:
	lea	(W).w, a5			; TCD (D < $8000)
	adda.w	d0, a5
	move.b	(a5), d1			; LDX $00
	beq	CODE_C13701
	move.b	$0A(a5), d0			; SEP #$30 : LDA $0A : ASL : TAX
	add.b	d0, d0
	moveq	#0, d1
	move.b	d0, d1
	move.w	d1, d3				; JSR (DATA_C1370A,x)
	add.w	d3, d3
	lea	DATA_C1370A_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	andi.w	#$00FF, d1			; REP #$21 : SEP #$10
	andi.w	#$00FF, d2
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
CODE_C13701:
	addi.w	#$0020, d0			; ADC #$0020 (C = 0 on every path)
	cmpi.w	#$16C0, d0
	blo	CODE_C136EE
	rts

DATA_C1370A_68k:
	dc.l	CODE_C1624C
	dc.l	CODE_C164E8
	dc.l	CODE_C16534
	dc.l	CODE_C165C3
	dc.l	CODE_C164F1
	dc.l	CODE_C16727
	dc.l	CODE_C166D6
	dc.l	CODE_C167AC
	dc.l	CODE_C167D8
	dc.l	CODE_C16855
	dc.l	CODE_C16A0D
	dc.l	CODE_C1685A
	dc.l	CODE_C16899
	dc.l	CODE_C169F6
	dc.l	CODE_C16855

; -- CODE_C14F36: object type 0 handler (D = object), sub-state in $01 -------
CODE_C14F36:
	moveq	#0, d1				; LDX $01 (X8)
	move.b	$01(a5), d1
	move.w	d1, d3				; JSR (DATA_C14F5D,x)
	add.w	d3, d3
	lea	DATA_C14F5D_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C15017
	bcc	CODE_C14F49			; carry-return convention
	rts

DATA_C14F5D_68k:
	dc.l	CODE_C14F63
	dc.l	CODE_C14FA6
	dc.l	CODE_C14FB5

; Reached by a branch from inside a DATA_C14F5D handler (CODE_C14FA6):
; PLA : PLA drops the handler's return into CODE_C14F36.
CODE_C14F41:
	jsr	CODE_C10222
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	addq.l	#4, sp				; PLA : PLA (drop return address)
CODE_C14F49:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	subq.b	#1, (W+$0BC8).w			; DEC $0BC8
CODE_C14F4E:
	clr.b	$37(a5)
	clr.b	$14(a5)
	clr.b	$15(a5)
	clr.b	$2F(a5)
	clr.b	$0B(a5)
	jsr	CODE_C108EF
	rts

; -- CODE_C14F63: sub-state 0 init (A8 X8, D = object) ----------------------
CODE_C14F63:
	move.b	#$01, d0
	jsr	CODE_C031DA
	clr.b	$15(a5)				; STZ $15
	move.b	(W+$0C14).w, d0
	andi.b	#$F0, d0
	ori.b	#$06, d0
	move.b	d0, $14(a5)
	move.b	#$02, d0
	move.b	d0, $0F(a5)
	clr.b	$36(a5)
	clr.b	$2F(a5)
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$09, d0
	move.b	d0, $12(a5)
	move.b	#$12, d0
	jsr	CODE_C03C3C
	clr.b	$1C(a5)
	clr.b	$18(a5)				; REP #$30 : STZ $18 (16)
	clr.b	$19(a5)
	clr.b	$1A(a5)				; STZ $1A
	clr.b	$1B(a5)
	clr.b	$1D(a5)				; STZ $1D
	clr.b	$1E(a5)
	move.w	#$9F82, d0			; LDA #DATA_809F82 (16-bit SNES address)
	jsr	CODE_C15055
	move.w	#$0400, d0
	jsr	CODE_C1504A
	move.w	#$A552, d0			; LDA #DATA_80A552
	move.b	d0, $23(a5)			; STA $23 (16)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	rts
