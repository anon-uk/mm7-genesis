; ---------------------------------------------------------------------------
; unit454: Player ceiling-bonk finish, teleport/cutscene states, stage-clear
; check, Super Adapter weapon spawn & main state dispatcher
; (CODE_C11E73..CODE_C137A5). Hand-translated from Routine_Macros_MM7.asm.
; D = $0C00 (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C11E73:
	jsr	CODE_C102A9
	subq.b	#1, $61(a5)
	bne.s	CODE_C11E88
	subq.b	#1, (W+$0BD8).w
	move.b	#$08, $02(a5)
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	d0, $29(a5)
CODE_C11E88:
	rts

CODE_C11E89:
	move.b	#$02, $03(a5)
	clr.b	$75(a5)
	addq.b	#1, (W+$0BD8).w
	clr.w	$18(a5)				; REP #$20 : STZ $18
	move.w	#$0A00, d0
	STW	d0, $1A(a5)			; STA $1A
	clr.w	$4C(a5)				; STZ $4C : SEP #$20
	rts

CODE_C11EA0:
	jsr	CODE_C12226
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : JMP (DATA_C11EA8,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C11EA8_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C11EA8_68k:
	dc.l	CODE_C11EB0
	dc.l	CODE_C11EC5
	dc.l	CODE_C11EE3
	dc.l	CODE_C11F06

CODE_C11EB0:
	move.b	#$02, $03(a5)
	move.b	#$9B, $2C(a5)			; REP #$20 : LDA #DATA_81B89B : STA $2C
	move.b	#$B8, $2D(a5)
	clr.b	$12(a5)
	move.b	#$24, d0
	jsr	CODE_C03C3C
CODE_C11EC5:
	jsr	CODE_C03C17
	tst.b	$17(a5)				; LDA $17 : BPL
	bpl.s	CODE_C11EE2
	move.b	#$04, $03(a5)
	clr.w	$18(a5)				; REP #$20 : STZ $18
	move.w	#$0800, d0
	STW	d0, $1A(a5)			; STA $1A : SEP #$20
	move.b	#$3C, d0
	jsr	CODE_C03205
CODE_C11EE2:
	rts

CODE_C11EE3:
	jsr	CODE_C10270
	LDW	(W+$1DC8).w, d0			; REP #$20 : LDA $1DC8
	subi.w	#$0018, d0			; SEC : SBC #$0018
	LDW	$08(a5), d3
	cmp.w	d3, d0				; CMP $08 : SEP #$20 : BCS
	bhs.s	CODE_C11EFC
	move.b	$5A(a5), d0
	btst	#0, d0				; BIT #$01 : BEQ
	beq.s	CODE_C11F05
CODE_C11EFC:
	move.b	#$06, $03(a5)
	clr.b	$0E(a5)
	jmp	CODE_C11843

CODE_C11F05:
	rts

CODE_C11F06:
	ori.b	#$08, $63(a5)			; LDA #$08 : TSB $63
	rts

CODE_C11F0B:
	jsr	CODE_C12226
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : JMP (DATA_C11F13,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C11F13_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C11F13_68k:
	dc.l	CODE_C11F19
	dc.l	CODE_C10FD7
	dc.l	CODE_C11F3D

CODE_C11F19:
	move.b	#$02, $03(a5)
	move.b	#$01, $0E(a5)
	move.b	#$22, d0
	jsr	CODE_C03C3C
	ori.b	#$40, $14(a5)			; LDA #$40 : TSB $14
	clr.w	$18(a5)				; REP #$20 : STZ $18
	move.w	#$F800, d0
	STW	d0, $1A(a5)			; STA $1A : SEP #$20
	move.b	#$0E, d0
	jsr	CODE_C03205
	rts

CODE_C11F3D:
	jsr	CODE_C03C17
	tst.b	$17(a5)				; LDA $17 : BPL
	bpl.s	CODE_C11F4E
	move.b	#$70, d0
	jsr	CODE_C30EB0
	jmp	CODE_C13293

CODE_C11F4E:
	rts

CODE_C11F4F:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : BNE
	bne.s	CODE_C11F75
	addq.b	#1, $03(a5)
	move.b	#$0B, d0
	jsr	CODE_C03C3C
	move.w	#$0180, d1			; REP #$10 : LDX #$0180
	btst	#6, $14(a5)			; BIT $14 : BVC
	beq.s	CODE_C11F67
	move.w	#$FE80, d1			; LDX #$FE80
CODE_C11F67:
	STW	d1, $18(a5)			; STX $18
	LDWB	$5B(a5), $5C(a5), d1		; LDX $5B (odd)
	STW	d1, $1A(a5)			; STX $1A
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	#$06, d0
	jsr	CODE_C03205
CODE_C11F75:
	jsr	CODE_C102A9
	jsr	CODE_C3724D
	jsr	CODE_C03C17
	tst.b	$1B(a5)				; LDA $1B : BPL
	bpl.s	CODE_C11F8E
	move.b	$5A(a5), d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq.s	CODE_C11F8E
	jmp	CODE_C13293

CODE_C11F8E:
	rts

CODE_C120C5:
	move.b	$02(a5), d0
	cmpi.b	#$0A, d0
	bne.s	CODE_C120D5
	move.b	#$08, $01(a5)
	clr.b	$02(a5)
	clr.b	$03(a5)
CODE_C120D3:
	addq.l	#4, sp				; PLA : PLA (drop caller's JSR return addr)
CODE_C120D5:
	rts

CODE_C120D6:
	moveq	#0, d1
	move.b	$55(a5), d1			; LDX $55 : JMP (DATA_C120DB,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C120DB_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C120DB_68k:
	dc.l	CODE_C120E1
	dc.l	CODE_C120F0
	dc.l	CODE_C12107

CODE_C120E1:
	move.b	#$02, $55(a5)
	clr.b	$6A(a5)
	jsr	CODE_C12146
	jsr	CODE_C12D16
	jsr	CODE_C12166
CODE_C120F0:
	move.b	$02(a5), d0
	cmpi.b	#$10, d0
	beq.s	CODE_C12107
	tst.b	d0				; CMP #$00 : BEQ
	beq.s	CODE_C120FF
	cmpi.b	#$0A, d0
	beq.s	CODE_C120FF
	rts

CODE_C120FF:
	move.b	#$18, $02(a5)
	clr.b	$03(a5)
	clr.b	$29(a5)
CODE_C12107:
	ori.b	#$60, $4F(a5)			; LDA #$60 : TSB $4F
	rts

CODE_C1210C:
	tst.b	$55(a5)
	bne.s	CODE_C12114
	addq.b	#1, $55(a5)
	clr.b	$6A(a5)
CODE_C12114:
	rts

CODE_C12115:
	move.b	#$40, d0
	move.b	d0, $52(a5)
	move.b	d0, $6A(a5)
	rts

CODE_C1211C:
	move.b	$5A(a5), d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq.s	CODE_C1212C
	move.b	#$42, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	d0, $29(a5)
	clr.b	$53(a5)
CODE_C1212C:
	rts

CODE_C129F2:
	move.b	#$01, d0
	rts

CODE_C12A72:
	jmp	CODE_C12A76			; JSR CODE_C12A76 : RTL

CODE_C12A91:
	jmp	CODE_C12A95			; JSR CODE_C12A95 : RTL

CODE_C12F1A:
	clr.b	$70(a5)				; STZ $70
	moveq	#0, d1
	move.b	$13(a5), d1			; LDX $13
	lea	(DATA_80A0D4).l, a0
	move.b	(a0,d1.w), d0			; LDA DATA_80A0D4,x
	jmp	CODE_C12FA1

CODE_C12F23:
	clr.b	$70(a5)				; LDA #$00 : STA $70
	moveq	#0, d1
	move.b	$13(a5), d1			; LDX $13
	lea	(DATA_80A0D4).l, a0
	move.b	(a0,d1.w), d0			; LDA DATA_80A0D4,x
	move.b	d0, $71(a5)			; STA $71
	move.w	#$0C80, d1			; REP #$10 : LDX #$0C80
	move.b	(W+$0BA4).w, d0
	btst	#6, d0				; BIT #$40 : BEQ CODE_C12FA9
	bne.s	CODE_C12F23_hit
	jmp	CODE_C12FA9
CODE_C12F23_hit:
	move.b	#$01, d0
	lea	(W).w, a0
	move.b	d0, $0B(a0,d1.w)		; STA $000B,x
	jmp	CODE_C12FAC

; -- CODE_C13728: Super Adapter player state dispatcher ----------------------
CODE_C13728:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02 : JSR (DATA_C13738,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C13738_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03A99
	jsr	CODE_C13FF7
	jsr	CODE_C12B56
	rts

DATA_C13738_68k:
	dc.l	CODE_C1377E, CODE_C137F0, CODE_C13879, CODE_C138DA
	dc.l	CODE_C13948, CODE_C139D2, CODE_C13A2D, CODE_C100FF
	dc.l	CODE_C13AA3, CODE_C13BA4, CODE_C13BE2, CODE_C13C20
	dc.l	CODE_C13C93, CODE_C1187D, CODE_C13CB2, CODE_C13CEF
	dc.l	CODE_C13CF0, CODE_C13D0F, CODE_C13D0F, CODE_C13D2A
	dc.l	CODE_C13D4E, CODE_C13D6B, CODE_C13D93, CODE_C13DB7
	dc.l	CODE_C13DDB, CODE_C13E25, CODE_C13E47, CODE_C100FF
	dc.l	CODE_C13E5F, CODE_C13E83, CODE_C13E93, CODE_C13E93
	dc.l	CODE_C13EA4, CODE_C13EE6, CODE_C13F0F

CODE_C1377E:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : BNE
	bne.s	CODE_C13789
	jsr	CODE_C13F42
CODE_C13785:
	addq.b	#1, $03(a5)
	clr.b	$77(a5)
CODE_C13789:
	jsr	CODE_C13F5F
	jsr	CODE_C1291C
	jsr	CODE_C12ADE
	jsr	CODE_C1284C
	jsr	CODE_C10257
	jsr	CODE_C1119A
	move.b	$45(a5), d0
	btst	#7, d0				; BIT #$80 : BEQ
	beq.s	CODE_C137A5
	jmp	CODE_C132B7

CODE_C137A5:
	move.b	$41(a5), d0
	btst	#2, d0				; BIT #$04 : BEQ CODE_C137CC
	bne.s	CODE_C137A5_dn
	jmp	CODE_C137CC
CODE_C137A5_dn:
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 (odd)
	STW	d0, (W+$0000).w			; STA $0000
	LDW	$08(a5), d0			; LDA $08
	addi.w	#$0013, d0			; ADC #$0013 (C=0)
	STW	d0, (W+$0002).w			; STA $0002 : SEP #$20
	tst.b	(W+$0BC9).w			; LDA $0BC9 : BNE CODE_C137CC
	beq.s	CODE_C137A5_chk
	jmp	CODE_C137CC
CODE_C137A5_chk:
	jsr	CODE_C106C4
	cmpi.b	#$0F, d0
	beq.s	CODE_C137A5_lad
	jmp	CODE_C137CC
CODE_C137A5_lad:
	jmp	CODE_C132F5
