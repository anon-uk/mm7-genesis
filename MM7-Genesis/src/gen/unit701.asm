; ---------------------------------------------------------------------------
; unit701: Bank $C3 boss/enemy routines (CODE_C34647..CODE_C34942).
; DB = $80, D = object slot (a5), A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C34647:
	move.b	#$0E, d0			; LDA #$0E / TRB $14
	andi.b	#$F1, $14(a5)
	move.b	$34(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C346FC_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	$01(a5), d0
	cmpi.b	#$04, d0
	beq.s	CODE_C3465E
	jsr	CODE_C03C9E
CODE_C3465E:
	moveq	#0, d1
	move.b	$35(a5), d1
	lea	(DATA_80BD81).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $30(a5)
	move.b	$2E(a5), d0
	move.b	d0, $37(a5)
	move.b	(W+$0C2E).w, d0
	beq	CODE_C346E1
	jsr	CODE_C30450
	beq	CODE_C346E1
	bcs	CODE_C346E1
	bpl.s	CODE_C34698
	move.b	$36(a5), d0
	bne	CODE_C346E5
	move.b	#$04, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	move.b	$14(a5), d0
	andi.b	#$0E, d0
	move.b	d0, (W+$0000).w
	jsr	CODE_C2108C
	move.b	#$0A, d0
	jsr	CODE_C03C3C
	jsr	CODE_C03A99
	rts

CODE_C34698:
	move.b	$36(a5), d0
	bne.w	CODE_C346E5
	addq.b	#1, $3D(a5)
	move.b	#$0E, d0			; LDA #$0E / TRB $14
	andi.b	#$F1, $14(a5)
	move.b	#$40, d0
	move.b	d0, $36(a5)
	move.b	(W+$0BDE).w, d0
	cmpi.b	#$03, d0
	beq.s	CODE_C346B1
	cmpi.b	#$0C, d0
	bne.s	CODE_C346D1
CODE_C346B1:
	move.b	#$02, d0
CODE_C346B3:
	move.b	d0, $02(a5)
	move.b	#$04, d0
	move.b	d0, $01(a5)
	clr.b	$03(a5)
	move.b	#$40, d0
	ori.b	#$40, $14(a5)			; TSB $14
	LDWB	(W+$0BDF).w, (W+$0BE0).w, d1	; REP #$10 : LDX $0BDF (odd)
	lea	(W+$0014).w, a0
	move.b	(a0,d1.w), d0			; LDA $0014,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	andi.b	#$40, d0
	move.b	$14(a5), d3
	eor.b	d3, d0
	move.b	d0, $14(a5)
	bra.s	CODE_C346F5

CODE_C346D1:
	cmpi.b	#$06, d0
	beq.s	CODE_C346DD
	move.b	#$19, d0
	jsr	CODE_C031DA
	bra.s	CODE_C346F5

CODE_C346DD:
	move.b	#$04, d0
	bra.s	CODE_C346B3

CODE_C346E1:
	move.b	$36(a5), d0
	beq.s	CODE_C346F5
CODE_C346E5:
	move.b	$37(a5), d0
	move.b	d0, $2E(a5)
	subq.b	#1, $36(a5)
	move.b	$36(a5), d0
	andi.b	#$01, d0
	beq.s	CODE_C346F5
	move.b	#$0E, d0			; LDA #$0E / TRB $14
	andi.b	#$F1, $14(a5)
CODE_C346F5:
	jsr	CODE_C3054F
	beq.w	CODE_C346FB
CODE_C346FB:
	rts

DATA_C346FC_68k:
	dc.l	CODE_C34702
	dc.l	CODE_C3475E
	dc.l	CODE_C34D53

CODE_C34702:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	d0, $2F(a5)
	move.b	#$60, d0
	move.b	d0, $12(a5)
	move.b	#$06, d0
	move.b	d0, $0F(a5)
	move.b	#$40, d0
	move.b	d0, $15(a5)
	move.w	#$CD27, d0			; REP #$20 : LDA #DATA_81CD27
	STW	d0, $2C(a5)
	move.w	#$BD1E, d0			; LDA #DATA_80BD1E
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	LDW	(W+$1DFA).w, d0			; SEC : LDA $1DFA : SBC #$0018
	subi.w	#$0018, d0
	STWB	d0, $05(a5), $06(a5)		; STA $05 (odd)
	LDW	(W+$1DFE).w, d0			; CLC : LDA $1DFE : ADC #$0058
	addi.w	#$0058, d0
	STW	d0, $08(a5)			; STA $08 : SEP #$20
	move.b	#$8B, d0
	moveq	#$50, d1
	jsr	CODE_C008F4
	move.b	#$2A, d0			; LDA #$0A / ORA #$20
	move.b	d0, $14(a5)
	move.b	#$0A, d0
	move.b	d0, $34(a5)
	move.b	#$1C, d0
	move.b	d0, $2E(a5)
	move.b	#$04, d0
	move.b	d0, $31(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	jsr	CODE_C03A99
	clr.b	$29(a5)
	clr.b	$35(a5)
	clr.b	$36(a5)
CODE_C3475E:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3476C_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	rts

DATA_C3476C_68k:
	dc.l	CODE_C3477A
	dc.l	CODE_C347B7
	dc.l	CODE_C34943
	dc.l	CODE_C34A72
	dc.l	CODE_C34B3E
	dc.l	CODE_C34C27
	dc.l	CODE_C34CEC

CODE_C3477A:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3477F_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3477F_68k:
	dc.l	CODE_C34785
	dc.l	CODE_C347A1
	dc.l	CODE_C347AA

CODE_C34785:
	move.b	#$F6, d0
	moveq	#3, d2
	jsr	CODE_C031B7
	jsr	CODE_C30353
	bcs.s	CODE_C347A9
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$40, d0
	move.b	d0, $32(a5)
	move.b	#$F0, d0
	jsr	CODE_C30EB0
CODE_C347A1:
	subq.b	#1, $32(a5)
	bne.s	CODE_C347A9
	move.b	#$04, d0
	move.b	d0, $03(a5)
CODE_C347A9:
	rts

CODE_C347AA:
	jsr	CODE_C302EB
	bcs.s	CODE_C347B6
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C347B6:
	rts

CODE_C347B7:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C347BC_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C347BC_68k:
	dc.l	CODE_C347D6
	dc.l	CODE_C347FC
	dc.l	CODE_C3480B
	dc.l	CODE_C34830
	dc.l	CODE_C34843
	dc.l	CODE_C34866
	dc.l	CODE_C3488F
	dc.l	CODE_C348B2
	dc.l	CODE_C348D5
	dc.l	CODE_C348EF
	dc.l	CODE_C34918
	dc.l	CODE_C3492B
	dc.l	CODE_C34934

CODE_C347D6:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	d0, $29(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
	move.b	#$40, d0
	ori.b	#$40, $14(a5)			; TSB $14
	move.w	#$07F0, d0			; REP #$20
	STW	d0, $18(a5)
	move.w	#$FE00, d0
	STW	d0, $1A(a5)			; SEP #$20
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	move.b	#$10, d0
	move.b	d0, $32(a5)
CODE_C347FC:
	subq.b	#1, $32(a5)
	bne.s	CODE_C34806
	move.b	#$04, d0
	move.b	d0, $03(a5)
	clr.b	$25(a5)
CODE_C34806:
	jsr	CODE_C102A9
	rts

CODE_C3480B:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq.s	CODE_C34827
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	clr.b	$29(a5)
	move.b	#$04, d0
	move.b	d0, $32(a5)
	move.b	#$4E, d0
	jsr	CODE_C031DA
CODE_C34827:
	jsr	CODE_C102A9
	jsr	CODE_C10301
	rts

CODE_C34830:
	subq.b	#1, $32(a5)
	bne.s	CODE_C34842
	move.b	#$08, d0
	move.b	d0, $03(a5)
	move.b	#$0E, d0
	jsr	CODE_C03C3C
	move.b	#$06, d0
	move.b	d0, $32(a5)
CODE_C34842:
	rts

CODE_C34843:
	subq.b	#1, $32(a5)
	bne.s	CODE_C34842
	move.b	#$0A, d0
	move.b	d0, $03(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
	move.w	#$0600, d0			; REP #$20
	STW	d0, $18(a5)
	move.w	#$0900, d0
	STW	d0, $1A(a5)			; SEP #$20
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	addq.b	#1, $29(a5)
	rts

CODE_C34866:
	move.b	$25(a5), d0
	andi.b	#$08, d0
	beq.s	CODE_C34886
	move.b	#$0C, d0
	move.b	d0, $03(a5)
	move.b	#$05, d0
	jsr	CODE_C03C3C
	move.b	#$40, d0			; TRB $14
	andi.b	#$BF, $14(a5)
	move.b	#$08, d0
	move.b	d0, $32(a5)
	clr.b	$29(a5)
	move.b	#$4E, d0
	jsr	CODE_C031DA
CODE_C34886:
	jsr	CODE_C102A9
	jsr	CODE_C10301
	rts

CODE_C3488F:
	subq.b	#1, $32(a5)
	bne.s	CODE_C348B1
	move.b	#$0E, d0
	move.b	d0, $03(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
	addq.b	#1, $29(a5)
	move.w	#$FA00, d0			; REP #$20
	STW	d0, $18(a5)
	move.w	#$0900, d0
	STW	d0, $1A(a5)			; SEP #$20
	move.b	#$40, d0
	move.b	d0, $1C(a5)
CODE_C348B1:
	rts

CODE_C348B2:
	LDW	(W+$1E00).w, d0			; REP #$20 : LDA $1E00
	LDW	$08(a5), d3
	cmp.w	d3, d0				; CMP $08 / BCC
	blo.s	CODE_C348CE
	STW	d0, $08(a5)
	LDW	(W+$1DFC).w, d0			; CLC : LDA $1DFC : ADC #$00C0
	addi.w	#$00C0, d0
	STWB	d0, $05(a5), $06(a5)		; STA $05 (odd)
	moveq	#$10, d1
	move.b	d1, $03(a5)
	moveq	#$40, d1
	move.b	d1, $32(a5)
CODE_C348CE:
	jsr	CODE_C102A9			; SEP #$20
	rts

CODE_C348D5:
	subq.b	#1, $32(a5)
	bne.s	CODE_C348EE
	move.b	#$12, d0
	move.b	d0, $03(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	move.w	#$F800, d0			; REP #$20
	STW	d0, $1A(a5)
	clr.w	$18(a5)				; SEP #$20
CODE_C348EE:
	rts

CODE_C348EF:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq.s	CODE_C3490F
	move.b	#$14, d0
	move.b	d0, $03(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	move.b	#$08, d0
	move.b	d0, $32(a5)
	clr.b	$29(a5)
	jsr	CODE_C302C0
	move.b	#$4E, d0
	jsr	CODE_C031DA
CODE_C3490F:
	jsr	CODE_C10270
	jsr	CODE_C10301
	rts

CODE_C34918:
	subq.b	#1, $32(a5)
	bne.s	CODE_C3492A
	move.b	#$16, d0
	move.b	d0, $03(a5)
	move.b	#$0D, d0
	jsr	CODE_C03C3C
	move.b	#$60, d0
	move.b	d0, $32(a5)
CODE_C3492A:
	rts

CODE_C3492B:
	subq.b	#1, $32(a5)
	bne.s	CODE_C34933
	move.b	#$18, d0
	move.b	d0, $03(a5)
CODE_C34933:
	rts

CODE_C34934:
	jsr	CODE_C302D0
	bcc.s	CODE_C34942
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	clr.b	$2F(a5)
CODE_C34942:
	rts
