; ---------------------------------------------------------------------------
; unit119: bank C1 player (object at $0C00) state code
; (CODE_C10EF1 .. CODE_C111EA). Translated from build/work/unit119.txt.
; All code runs with DB=$80, D=$0C00: direct-page operands are $xx(a5)
; (a5 = W+$0C00, even, so even offsets may use word access).
; ---------------------------------------------------------------------------

; -- CODE_C10EF1: dispatch on $02 through DATA_C10EF6 ---------------------------
CODE_C10EF1:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C10EF6_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_C10EF6,x)

DATA_C10EF6_68k:
	dc.l	CODE_C10EFC
	dc.l	CODE_C10F61
	dc.l	CODE_C10FA0

CODE_C10EFC:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$01, d0
	move.b	d0, $0E(a5)
	move.b	#$32, d0
	move.b	d0, $14(a5)
	move.w	#$B89B, d0			; LDA.w #DATA_81B89B (low 16 bits)
	move.b	d0, $2C(a5)
	move.b	#$B8, $2D(a5)
	move.w	#$FA00, d0
	move.b	d0, $47(a5)			; STA $47 (odd)
	move.b	#$FA, $48(a5)
	move.b	#$06, d0
	move.b	d0, $5E(a5)
	moveq	#$10, d1			; LDX #$10
	jsr	CODE_C008F4
	move.b	#$3C, d0
	moveq	#$20, d1			; LDX #$20
	jsr	CODE_C008F4
	move.b	#$1C, d0
	move.b	d0, $2E(a5)
	clr.b	(W+$0BC8).w
	clr.b	(W+$0BC7).w
	move.b	#$9C, d0
	move.b	d0, (W+$0B83).w
	move.b	#$FF, d0
	move.b	d0, $4A(a5)
	clr.b	$4B(a5)
	clr.b	$52(a5)
	clr.b	$53(a5)
	clr.b	$74(a5)
	clr.b	$58(a5)
	clr.b	$59(a5)
	clr.b	$4F(a5)
	clr.b	$67(a5)
	jsr	CODE_C1231E
	clr.b	$68(a5)
	clr.b	$69(a5)
	clr.b	$6B(a5)
	clr.b	$60(a5)
	move.b	#$21, d0			; LDA #$9C : LDA #$21
	jsr	CODE_C03C3C
	jmp	CODE_C12539

CODE_C10F61:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	bne	CODE_C10F8A
	addq.b	#1, $03(a5)			; INC $03
	LDWB	$05(a5), $06(a5), d0		; REP #$21 : LDA $05
	STW	d0, $70(a5)
	LDW	$08(a5), d0
	STW	d0, $72(a5)
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0	; LDA.w $1DC5
	addi.w	#$0080, d0			; ADC #$0080 (carry clear)
	STWB	d0, $05(a5), $06(a5)
	LDW	(W+$1DC8).w, d0
	addi.w	#$0070, d0			; CLC : ADC #$0070
	STW	d0, $08(a5)
	move.b	#$21, d0
	jsr	CODE_C03C3C
CODE_C10F8A:
	move.b	$17(a5), d0
	bpl	CODE_C10F97
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	jmp	CODE_C1231E

CODE_C10F97:
	move.b	d0, $0E(a5)
	jsr	CODE_C03C17
	jmp	CODE_C1231E

; -- CODE_C10FA0: dispatch on $03 through DATA_C10FA5 ---------------------------
CODE_C10FA0:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C10FA5_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_C10FA5,x)

DATA_C10FA5_68k:
	dc.l	CODE_C10FAB
	dc.l	CODE_C10FD7
	dc.l	CODE_C10FFA

CODE_C10FAB:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	bclr	#4, $14(a5)			; LDA #$10 : TRB $14
	bset	#6, $14(a5)			; LDA #$40 : TSB $14
	move.b	#$22, d0
	jsr	CODE_C03C3C
	LDW	$70(a5), d0			; REP #$21 : LDA $70
	STWB	d0, $05(a5), $06(a5)
	LDW	$72(a5), d0
	STW	d0, $08(a5)
	move.w	#$F800, d0
	STW	d0, $1A(a5)
	move.b	#$0E, d0
	jsr	CODE_C03205
	jmp	CODE_C1231E

CODE_C10FD7:
	move.b	$5D(a5), d0
	beq	CODE_C10FEA
	subq.b	#1, $5D(a5)			; DEC $5D
	bne	CODE_C10FF5
	clr.b	(W+$0BD8).w
	move.b	(W+$1FEC).w, d0
	bpl	CODE_C10FEA
	addq.b	#1, (W+$0BD8).w			; INC.w $0BD8
CODE_C10FEA:
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02
	beq	CODE_C10FF5
	move.b	#$04, d0
	move.b	d0, $03(a5)
	rts

CODE_C10FF5:
	jsr	CODE_C10270
	rts

CODE_C10FFA:
	move.b	$17(a5), d0
	bpl	CODE_C11009
	move.b	#$02, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	clr.b	$03(a5)
	subq.b	#1, (W+$0BC6).w			; DEC.w $0BC6
CODE_C11009:
	jsr	CODE_C03C17
	rts

; -- CODE_C1106D: player main update --------------------------------------------
CODE_C1106D:
	clr.b	$49(a5)
	move.b	$25(a5), d0
	or.b	$26(a5), d0
	move.b	d0, $5A(a5)
	jsr	CODE_C13158
	jsr	CODE_C1324F
	jsr	CODE_C12972
	move.b	$65(a5), d0
	btst	#0, d0				; BIT #$01
	bne	CODE_C1109C
	btst	#1, d0				; BIT #$02
	beq	CODE_C11098
	subq.b	#1, (W+$0BFB).w			; DEC.w $0BFB
	move.b	(W+$0BC7).w, d0
	cmpi.b	#$0E, d0
	bne	CODE_C11098
	moveq	#0, d2				; LDY #$00
	jsr	CODE_C03A3A
CODE_C11098:
	move.b	$53(a5), d0
	beq	CODE_C110B1
CODE_C1109C:
	jsr	CODE_C11F8F
	move.b	$41(a5), d0
	move.b	d0, $64(a5)
	move.b	$52(a5), d0
	move.b	d0, $41(a5)
	move.b	$6A(a5), d3
	eor.b	d3, d0				; EOR $6A
	and.b	$41(a5), d0			; AND $41
	move.b	d0, $45(a5)
	move.b	$52(a5), d0
	move.b	d0, $6A(a5)
CODE_C110B1:
	move.b	$4F(a5), d0
	btst	#3, d0				; BIT #$08
	beq	CODE_C110BF
	move.b	#$C0, d0
	andi.b	#$3F, $41(a5)			; TRB $41
	andi.b	#$3F, $43(a5)			; TRB $43
	andi.b	#$3F, $45(a5)			; TRB $45
CODE_C110BF:
	move.b	$0A(a5), d0
	beq	CODE_C110C6
	jmp	CODE_C13728

CODE_C110C6:
	jsr	CODE_C12BF7
	jsr	CODE_C12D39
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C110D7_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_C110D7,x)
	clr.b	$74(a5)
	jsr	CODE_C12B56
	rts

DATA_C110D7_68k:
	dc.l	CODE_C1111F, CODE_C111BA, CODE_C11239, CODE_C112A1
	dc.l	CODE_C1131C, CODE_C113B5, CODE_C1143B, CODE_C1154D
	dc.l	CODE_C11597, CODE_C116BD, CODE_C11724, CODE_C117AC
	dc.l	CODE_C11852, CODE_C1187D, CODE_C11888, CODE_C118E0
	dc.l	CODE_C118F5, CODE_C11948, CODE_C11949, CODE_C119B2
	dc.l	CODE_C11A05, CODE_C11A78, CODE_C11ABC, CODE_C11ADE
	dc.l	CODE_C11B28, CODE_C11CB9, CODE_C11CCA, CODE_C11CF8
	dc.l	CODE_C11D1C, CODE_C11D67, CODE_C11D96, CODE_C11DA9
	dc.l	CODE_C11DBC, CODE_C11EA0, CODE_C11F0B, CODE_C11F4F

; -- CODE_C1111F: state 0 handler -------------------------------------------------
CODE_C1111F:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	bne	CODE_C11126
	jsr	CODE_C12466
CODE_C11126:
	jsr	CODE_C1248C
	jsr	CODE_C1291C
	jsr	CODE_C12ADE
	jsr	CODE_C1284C
	jsr	CODE_C10257
	jsr	CODE_C12594
	bcs	CODE_C1113E			; carry return
	jmp	CODE_C1326E

CODE_C1113E:
	bsr	CODE_C1119A
	move.b	$41(a5), d0
	btst	#2, d0				; BIT #$04
	beq	CODE_C11171
	LDWB	$05(a5), $06(a5), d0		; REP #$21 : LDA $05
	STW	d0, (W+$0000).w
	LDW	$08(a5), d0
	addi.w	#$0013, d0			; ADC #$0013 (carry clear)
	STW	d0, (W+$0002).w
	jsr	CODE_C106C4
	cmpi.b	#$0F, d0
	bne	CODE_C11163
	jmp	CODE_C132F5

CODE_C11163:
	move.b	$45(a5), d0
	btst	#7, d0				; BIT #$80
	beq	CODE_C1117A
	jsr	CODE_C12BD5
	bcs	CODE_C1117A			; carry return
	jmp	CODE_C132D2

CODE_C11171:
	move.b	$45(a5), d0
	btst	#7, d0				; BIT #$80
	beq	CODE_C1117A
	jmp	CODE_C132B7

CODE_C1117A:
	jsr	CODE_C13063
	beq	CODE_C11190			; zero-flag return
	jsr	CODE_C12B98
	bcs	CODE_C11190			; carry return
	move.b	$62(a5), d0
	beq	CODE_C1118B
	jmp	CODE_C132A5

CODE_C1118B:
	clr.b	$62(a5)
	jmp	CODE_C1329C

CODE_C11190:
	move.b	$62(a5), d0
	beq	CODE_C11196
	subq.b	#1, $62(a5)			; DEC $62
CODE_C11196:
	jsr	CODE_C1326E
	rts

CODE_C1119A:
	move.b	$41(a5), d0
	btst	#3, d0				; BIT #$08
	beq	CODE_C111B9
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05
	STW	d0, (W+$0000).w
	LDW	$08(a5), d0
	STW	d0, (W+$0002).w
	jsr	CODE_C106C4
	cmpi.b	#$0E, d0
	bne	CODE_C111B9
	jmp	CODE_C132E3

CODE_C111B9:
	rts

; -- CODE_C111BA: state 2 handler -------------------------------------------------
CODE_C111BA:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	bne	CODE_C111D7
	addq.b	#1, $03(a5)			; INC $03
	move.b	#$1E, d0
	jsr	CODE_C13115
	move.w	#$FF00, d1			; REP #$10 : LDX #$FF00
	btst	#6, $14(a5)			; BIT $14 : BVC
	beq	CODE_C111D1
	move.w	#$0100, d1
CODE_C111D1:
	STW	d1, $18(a5)			; STX $18 (16)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	bra	CODE_C111DB

CODE_C111D7:
	clr.b	$18(a5)
	clr.b	$19(a5)
CODE_C111DB:
	jsr	CODE_C125B3
	bcs	CODE_C111EA			; carry return
	moveq	#$1F, d1			; LDX #$1F
	jsr	CODE_C1307B
	moveq	#$1E, d1			; LDX #$1E
	jsr	CODE_C1311F
CODE_C111EA:
	jsr	CODE_C1291C
	move.b	$45(a5), d0
	btst	#7, d0				; BIT #$80
	bne.s	CODE_C111EA_n1
	jmp	CODE_C11204			; BEQ CODE_C11204 (unit120)
CODE_C111EA_n1:
	move.b	$41(a5), d0
	btst	#2, d0				; BIT #$04
	bne.s	CODE_C111EA_n2
	jmp	CODE_C11201			; BEQ CODE_C11201 (unit120)
CODE_C111EA_n2:
	jsr	CODE_C12B98
	bcc.s	CODE_C111EA_n3
	jmp	CODE_C1121B			; BCS CODE_C1121B (unit120)
CODE_C111EA_n3:
	jmp	CODE_C132D2
