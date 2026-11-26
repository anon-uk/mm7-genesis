; ---------------------------------------------------------------------------
; unit401: Bank $C0 unported routines CODE_C01003 .. CODE_C01559
; Ending/battle-mode loops (CODE_C01003..CODE_C01251) and dialogue engine
; helpers (CODE_C01522, CODE_C01553..CODE_C01559).
; ---------------------------------------------------------------------------

DATA_C0104B_68k:
	dc.l	CODE_C0104F
	dc.l	CODE_C01071

; -- CODE_C01003 (A8 X8, D=0, DB=$80) ---------------------------------------
CODE_C01003:
	clr.w	(W+$09CA).w			; REP #$20 : STZ $09CA..$09CE
	clr.w	(W+$09CC).w
	clr.w	(W+$09CE).w
	jsr	CODE_C20000
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	lea	(W).w, a5			; PEA #$0000 : PLD
	move.b	(W+$0BE8).w, d0
	cmpi.b	#$02, d0
	blo	CODE_C01024
	move.b	#$02, d0
	move.b	d0, (W+$0BEA).w

CODE_C01024:
	jsr	CODE_C021A3
	jsr	CODE_C0243A
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0	; REP #$20 : LDA $1DC5
	STW	d0, (W+$00D8).w			; STA $00D8
	LDW	(W+$1DC8).w, d0			; LDA $1DC8
	STW	d0, (W+$00DA).w			; STA $00DA
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	moveq	#0, d1
	move.b	(W+$0BEA).w, d1			; LDX $0BEA
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C0104B_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_D88BAF
	jsr	CODE_C007B5
	jsr	CODE_C03D7B
	rts

; -- CODE_C0104F (A8 X8 on entry) -------------------------------------------
CODE_C0104F:
	LDW	(W+$0BF0).w, d3			; REP #$20 : INC $0BF0
	addq.w	#1, d3
	STW	d3, (W+$0BF0).w
	move.w	#$0058, d0
	cmp.w	d3, d0				; CMP $0BF0 : BCS
	bhs	CODE_C0105F
	STW	d0, (W+$0BF0).w
CODE_C0105F:
	moveq	#$01, d1			; LDX #$01 (X8)
	LDWB	(W+$00A1).w, (W+$00A2).w, d0	; LDA $00A1
	LDWB	(W+$00A7).w, (W+$00A8).w, d3	; ORA $00A7
	or.w	d3, d0
	andi.w	#$0030, d0
	beq	CODE_C0106E
	moveq	#$04, d1
CODE_C0106E:
	move.w	d1, d0				; TXA (A16, X8 -> high byte 0)
	bra	CODE_C01097

; -- CODE_C01071 (A8 X8 on entry) -------------------------------------------
CODE_C01071:
	LDW	(W+$0BF0).w, d3			; REP #$20 : DEC $0BF0 : DEC $0BF0
	subq.w	#2, d3
	STW	d3, (W+$0BF0).w
	move.w	#$0004, d0
	cmp.w	d3, d0				; CMP $0BF0 : BCC
	blo	CODE_C01097
	STW	d0, (W+$0BF0).w
	moveq	#$04, d1			; LDX #$04 : STX $DF
	move.b	d1, (W+$DF).w
	jsr	CODE_C0079D			; returns A8 X8
	move.b	#$F6, d0
	moveq	#$03, d2
	jsr	CODE_C031B7
	addq.l	#4, sp				; PLA : PLA (drop JSR return addr)
	rts

CODE_C01097:
	LDW	(W+$0BF2).w, d3			; CLC : ADC $0BF2
	add.w	d3, d0
	cmpi.w	#$005A, d0
	blo	CODE_C010A3
	subi.w	#$005A, d0
CODE_C010A3:
	STW	d0, (W+$0BF2).w
	rts

; -- CODE_C010A7 (A8 X8, D=0) -----------------------------------------------
CODE_C010A7:
	move.b	#$06, d0
	move.b	d0, (W+$DF).w
	clr.b	(W+$00D2).w
	move.b	#$0D, d0
	move.b	d0, (W+$0B73).w
	move.b	#$03, d0
	move.b	d0, (W+$0B74).w
	bsr	CODE_C01228
	clr.b	(W+$E0).w
	clr.b	(W+$0BDB).w
	move.b	#$02, d0
	move.b	d0, (W+$0BD0).w
	move.b	(W+$E4).w, d0
	beq	CODE_C010CE
	moveq	#$00, d2
	bsr	CODE_C0120E
CODE_C010CE:
	move.b	(W+$E5).w, d0
	beq	CODE_C010D7
	moveq	#$02, d2
	bsr	CODE_C0120E
CODE_C010D7:
	jsr	CODE_C1023D
	andi.b	#$0F, d0
	moveq	#0, d1
	move.b	d0, d1				; TAX (X8)
	lea	DATA_808D0C+3, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C030C5
	move.b	(W+$E6).w, d0
	move.b	d0, (W+$0C0B).w
	moveq	#$02, d1
	moveq	#$01, d2
	jsr	CODE_C0394E
	rts

; -- CODE_C010F1 (A8 X8, D=0) -----------------------------------------------
DATA_C0114B_68k:
	dc.l	CODE_C01151
	dc.l	CODE_C01167
	dc.l	CODE_C01175

CODE_C010F1:
	addq.b	#1, (W+$00D2).w			; INC $00D2
	move.l	a5, -(sp)			; PHD
	clr.w	(W+$09CA).w			; REP #$20 : STZ $09CA..$09CE
	clr.w	(W+$09CC).w
	clr.w	(W+$09CE).w
	lea	(W+$0C00).w, a5			; PEA #$0C00 : PLD
	jsr	CODE_D88F9E
	jsr	CODE_C13619
	jsr	CODE_C136E4
	jsr	CODE_C30694
	jsr	CODE_C021A3
	jsr	CODE_C0243A
	jsr	CODE_C30740
	move.w	#$0C00, d1			; REP #$30 : LDX #$0C00
	bsr	CODE_C01195
	move.w	#$19C0, d1			; LDX #$19C0
	bsr	CODE_C01195
	movea.l	(sp)+, a5			; PLD
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0	; LDA $1DC5 (A16)
	STW	d0, (W+$00D8).w
	LDW	(W+$1DC8).w, d0			; LDA $1DC8
	STW	d0, (W+$00DA).w
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C007B5
	jsr	CODE_C03D7B
	moveq	#0, d1
	move.b	(W+$E0).w, d1			; LDX $E0
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C0114B_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C1023D
	rts

CODE_C01151:
	move.b	(W+$0BDB).w, d0
	beq	CODE_C01166
	move.b	#$F6, d0
	moveq	#$03, d2
	jsr	CODE_C031B7
	move.b	#$F0, d0
	move.b	d0, (W+$E3).w
CODE_C01162:
	addq.b	#1, (W+$E0).w
	addq.b	#1, (W+$E0).w
CODE_C01166:
	rts

CODE_C01167:
	subq.b	#1, (W+$E3).w
	bne	CODE_C01174
	bsr	CODE_C011BD
	move.b	#$FF, d0
	move.b	d0, (W+$E3).w
	bra	CODE_C01162
CODE_C01174:
	rts

CODE_C01175:
	subq.b	#1, (W+$E3).w
	bne	CODE_C01194
	move.b	(W+$E4).w, d0
	cmpi.b	#$02, d0
	bhs	CODE_C01185
	move.b	(W+$E5).w, d0
	cmpi.b	#$02, d0
	blo	CODE_C01190
CODE_C01185:
	move.b	#$4C, d0
	move.b	d0, (W+$2C).w
	move.b	#$0F, d0
	move.b	d0, (W+$2D).w
	jmp	CODE_C00140
CODE_C01190:
	move.b	#$04, d0
	move.b	d0, (W+$DF).w
CODE_C01194:
	rts

; -- CODE_C01195 (A16 X16): clamp object X/Y to camera bounds ---------------
CODE_C01195:
	lea	(W).w, a0
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0	; REP #$31 : LDA $1DC5
	addi.w	#$0010, d0			; ADC #$0010 (carry 0)
	LDWB	$05(a0,d1.w), $06(a0,d1.w), d3	; CMP $0005,x
	cmp.w	d3, d0
	bhs	CODE_C011AA
	addi.w	#$00E0, d0			; ADC #$00E0 (carry 0 since BCC)
	cmp.w	d3, d0
	bhs	CODE_C011AD
CODE_C011AA:
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)	; STA $0005,x
CODE_C011AD:
	LDW	(W+$1DC8).w, d0			; LDA $1DC8
	subi.w	#$0018, d0			; SEC : SBC #$0018
	LDWB	$08(a0,d1.w), $09(a0,d1.w), d3	; CMP $0008,x
	cmp.w	d3, d0
	bmi	CODE_C011BC
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)	; STA $0008,x
CODE_C011BC:
	rts

; -- CODE_C011BD (A8 X8, D=0) -----------------------------------------------
CODE_C011BD:
	move.b	#$00, d0
	moveq	#0, d1
	move.b	(W+$0C2E).w, d1
	beq	CODE_C011C6
	ori.b	#$01, d0
CODE_C011C6:
	move.b	(W+$19EE).w, d1
	beq	CODE_C011CD
	ori.b	#$02, d0
CODE_C011CD:
	move.b	d0, d1				; TAX (X8)
	cmpi.b	#$03, d1
CODE_C011D0:
	beq.s	CODE_C011D0
	tst.b	d1				; CPX #$00
	beq	CODE_C011F5
	move.w	d1, -(sp)			; PHX
	move.b	d1, d0				; TXA
	andi.b	#$02, d0
	lea	(W+$E3).w, a0
	add.b	(a0,d1.w), d0			; CLC : ADC $E3,x
	moveq	#0, d2
	move.b	d0, d2				; TAY (X8)
	addq.b	#1, (a0,d1.w)			; INC $E3,x
	move.b	(a0,d1.w), d0			; LDA $E3,x
	move.b	d0, (W+$00).w			; STA $00
	bsr	CODE_C0120E
	move.b	#$2D, d0
	moveq	#0, d1
	move.b	(W+$00).w, d1			; LDX $00
	cmpi.b	#$02, d1
	blo	CODE_C011F1
	move.b	#$2E, d0
CODE_C011F1:
	jsr	CODE_C030C5
	move.w	(sp)+, d1			; PLX
CODE_C011F5:
	lea	DATA_808D0C, a0
	move.b	(a0,d1.w), d0
	move.b	d0, (W+$00).w
	jsr	CODE_C1083B			; returns Z=1 if slot found, X16 in d1.w
	bne	CODE_C0120D
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	#$3C, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	(W+$00).w, d0
	move.b	d0, $0B(a0,d1.w)
CODE_C0120D:
	rts

CODE_C0120E:
	jsr	CODE_C1083B			; returns Z=1 if slot found, X16 in d1.w
	bne	CODE_C01225
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)
	move.b	#$3C, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$01, d0
	move.b	d0, $0B(a0,d1.w)
	move.b	d2, d0				; TYA
	move.b	d0, $0C(a0,d1.w)
CODE_C01225:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C01228 (A8 X8, D=0) -----------------------------------------------
CODE_C01228:
	moveq	#$01, d1
	moveq	#$01, d2
	jsr	CODE_C039A6
	jsr	CODE_C0079D
	jsr	CODE_C03D68
	move.b	#$07, d0
	or.b	d0, (W+$00CA).w			; TSB $00CA
	jsr	CODE_C00E75
	clr.w	(W+$0BE8).w			; REP #$30 : STZ $0BE8..$0BEE
	clr.w	(W+$0BEA).w
	clr.w	(W+$0BEC).w
	clr.w	(W+$0BEE).w
	move.w	#$19C0, d1
	STW	d1, (W+$0BD4).w			; STX $0BD4
	lea	(W).w, a0
CODE_C01251:
	clr.w	(a0,d1.w)			; STZ $0000,x (16, even)
	addq.w	#2, d1
	cmpi.w	#$1DC0, d1
	blo	CODE_C01251
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C01522: dialogue engine cursor positioning (A8 X8, D=0) -----------
CODE_C01522:
	moveq	#0, d0				; REP #$20 : LDA [$78]
	move.b	(W+$7A).w, d0
	swap	d0
	move.b	(W+$79).w, d0
	lsl.w	#8, d0
	move.b	(W+$78).w, d0
	jsr	GenSnesPtr
	LDWB	(a0), 1(a0), d0
	STW	d0, (W+$00).w			; STA $00
	LDW	(W+$B8).w, d0			; LDA $B8
	andi.w	#$01F8, d0
	lsl.w	#2, d0				; ASL : ASL
	LDW	(W+$7E).w, d3			; CLC : ADC $7E
	add.w	d3, d0
	LDW	(W+$00).w, d3			; CLC : ADC $00
	add.w	d3, d0
	andi.w	#$07FF, d0
	STWB	d0, (W+$F5).w, (W+$F6).w	; STA $F5 (odd)
	LDW	(W+$78).w, d3			; INC $78 : INC $78 (16)
	addq.w	#2, d3
	STW	d3, (W+$78).w
	rts

; -- CODE_C01553 / C01557 / C01559: dialogue engine $7E:E000 tilemap entry --
CODE_C01553:
	move.b	#$C9, d0
	bra.s	CODE_C01559
CODE_C01557:
	move.b	#$C7, d0
CODE_C01559:
	moveq	#0, d1				; REP #$10 : LDX $CD
	LDW	(W+$CD).w, d1
	lea	(WRAM7E+$6000).l, a0		; $7E:E000
	move.b	d0, 4(a0,d1.l)			; STA $7EE004,x
	move.b	(W+$F7).w, d0
	move.b	d0, 5(a0,d1.l)			; STA $7EE005,x
	move.b	#$80, d0
	move.b	d0, 0(a0,d1.l)			; STA $7EE000,x
	move.b	#$02, d0
	move.b	d0, 3(a0,d1.l)			; STA $7EE003,x
	LDWB	(W+$F5).w, (W+$F6).w, d0	; REP #$20 : LDA $F5
	addi.w	#$07E0, d0			; CLC : ADC #$07E0
	STWB	d0, 1(a0,d1.l), 2(a0,d1.l)	; STA $7EE001,x
	move.w	d1, d0				; TXA
	addi.w	#$0006, d0			; CLC : ADC #$0006
	STW	d0, (W+$CD).w			; STA $CD
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts
