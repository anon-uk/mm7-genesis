; ---------------------------------------------------------------------------
; unit541: Bank $C2 enemy/boss routines (CODE_C24705..CODE_C24963, unported).
; D = current object (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C24705 ------------------------------------------------------------
CODE_C24705:
	tst.b	$03(a5)
	bne.s	CODE_C24713
	move.b	#$08, d0
	move.b	d0, $32(a5)
	jsr	CODE_C10165
	addq.b	#1, $03(a5)
CODE_C24713:
	subq.b	#1, $32(a5)
	bne.s	CODE_C24727
	; REP #$10
	LDW	$3E(a5), d1			; LDX $3E (even)
	lea	(W).w, a0
	move.b	#$80, d0
	move.b	d0, $35(a0,d1.w)		; STA $0035,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	jsr	CODE_C108EF
	rts

CODE_C24727:
	jsr	CODE_C03C9E
	rts

; -- CODE_C2474A: spawn object type $0C, Z=1 on success ---------------------
CODE_C2474A:
	move.b	d0, -(sp)			; PHA (A8)
	; REP #$10 (A8 X16)
	jsr	CODE_C1083B
	bne.s	CODE_C24772
	move.b	(sp)+, d0			; PLA
	lea	(W).w, a0
	move.b	d0, $0B(a0,d1.w)		; STA $000B,x
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	#$0C, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	; REP #$20 (A16 X16)
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	move.b	d0, $18(a0,d1.w)		; STA $0018,x
	ror.w	#8, d0
	move.b	d0, $19(a0,d1.w)
	ror.w	#8, d0
	LDWB	$05(a5), $06(a5), d0		; LDA $05 (odd)
	move.b	d0, $05(a0,d1.w)		; STA $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0			; LDA $08 (even)
	move.b	d0, $08(a0,d1.w)		; STA $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	andi.w	#$00FF, d1			; SEP #$32 (A8 X8, Z=1)
	andi.w	#$00FF, d2
	ori	#$04, ccr			; set Z=1
	rts

CODE_C24772:
	move.b	(sp)+, d0			; PLA
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$01, d0			; Z=0
	rts

; -- CODE_C24778: spawn object type $1A, Z=1 on success ---------------------
CODE_C24778:
	; REP #$10 (A8 X16)
	jsr	CODE_C10889
	bne.s	CODE_C247A2
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	#$1A, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	move.b	#$80, d0
	move.b	d0, $0B(a0,d1.w)		; STA $000B,x
	STW	d1, $3E(a5)			; STX $3E (even)
	; REP #$20 (A16 X16)
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	move.b	d0, $3E(a0,d1.w)		; STA $003E,x
	ror.w	#8, d0
	move.b	d0, $3F(a0,d1.w)
	ror.w	#8, d0
	LDWB	$05(a5), $06(a5), d0		; LDA $05 (odd)
	move.b	d0, $05(a0,d1.w)		; STA $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0			; LDA $08 (even)
	move.b	d0, $08(a0,d1.w)		; STA $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	move.w	#$0000, d0			; LDA #$0000 (Z=1)
CODE_C247A2:
	move	sr, d7				; preserve Z across SEP #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move	d7, ccr
	rts

; -- CODE_C247A5: enemy state machine ---------------------------------------
CODE_C247A5:
	move.b	$32(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C247E8_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10301
	jsr	CODE_C30450
	jsr	CODE_C15DB5
	bvs.s	CODE_C247E3
	beq.s	CODE_C247D5
	bcs.s	CODE_C247D5
	bpl.s	CODE_C247D1
	jsr	CODE_C10165
	move.b	#$01, d0
	jsr	CODE_C107BF
	jsr	CODE_C108DE
	rts

CODE_C247D1:
	move.b	#$0E, d0
	andi.b	#$F1, $14(a5)			; TRB $14
CODE_C247D5:
	jsr	CODE_C3054F
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcc.s	CODE_C247E7
CODE_C247E3:
	jsr	CODE_C108DE
CODE_C247E7:
	rts

DATA_C247E8_68k:
	dc.l	CODE_C247F2
	dc.l	CODE_C24826
	dc.l	CODE_C24845
	dc.l	CODE_C248B5
	dc.l	CODE_C24904

; -- CODE_C247F2 ------------------------------------------------------------
CODE_C247F2:
	jsr	CODE_C3024A
	move.b	$14(a5), d0
	move.b	d0, $32(a5)
	move.b	$30(a5), d0
	move.b	d0, $37(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	clr.b	$0B(a5)
	jsr	CODE_C24970
	move.b	#$20, d0
	move.b	d0, $1C(a5)
	move.b	#$08, d0
	move.b	d0, $01(a5)
	rts

; -- CODE_C24812 ------------------------------------------------------------
CODE_C24812:
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$3C, d0
	move.b	d0, $33(a5)
	clr.b	$0B(a5)
	jsr	CODE_C24970
	move.b	#$02, d0
	move.b	d0, $01(a5)
	rts

; -- CODE_C24826 ------------------------------------------------------------
CODE_C24826:
	jsr	CODE_C30163
	subq.b	#1, $33(a5)
	bne.s	CODE_C24840
	move.b	#$06, d0
	move.b	d0, $33(a5)
	move.b	#$04, d0
	move.b	d0, $01(a5)
	bsr.w	CODE_C24963
	move.b	#$01, d0
	jsr	CODE_C03C3C
	rts

CODE_C24840:
	jsr	CODE_C03C17
	rts

; -- CODE_C24845 ------------------------------------------------------------
CODE_C24845:
	tst.b	$17(a5)
	bpl.s	CODE_C248AC
	; REP #$20
	LDW	$08(a5), d0
	LDW	(W+$0BE2).w, d3
	cmp.w	d3, d0				; CMP $0BE2
	; SEP #$20
	bhs.s	CODE_C24864			; BCS
	move.b	#$02, d0
	jsr	CODE_C03C3C
	move.b	#$3C, d0
	move.b	d0, $33(a5)
	move.b	#$02, d0
	move.b	d0, $01(a5)
	bra.s	CODE_C24840

CODE_C24864:
	addq.b	#1, $29(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
	; REP #$20
	LDW	$08(a5), d0
	subi.w	#$0008, d0			; SEC : SBC #$0008
	STW	d0, $08(a5)
	; SEP #$20
CODE_C24878:
	jsr	CODE_C30163
	clr.b	$36(a5)
	move.b	#$68, d0
	jsr	CODE_C031DA
	move.b	#$06, d0
	move.b	d0, $01(a5)
	; REP #$20
	move.w	#$0400, d0
	STW	d0, $1A(a5)
	move.w	#$0020, d0
	STW	d0, $1C(a5)
	jsr	CODE_C1023D
	andi.w	#$0001, d0
	beq.s	CODE_C248A7
	move.w	#$0140, d0
	btst	#6, $14(a5)			; A16 BIT $13 : BVS (bit 6 of $14)
	bne.s	CODE_C248A7
	move.w	#$FEC0, d0
CODE_C248A7:
	STW	d0, $18(a5)
	; SEP #$20
	rts

CODE_C248AC:
	jsr	CODE_C30163
	jsr	CODE_C03C17
	rts

; -- CODE_C248B5 ------------------------------------------------------------
CODE_C248B5:
	tst.b	$33(a5)
	beq.s	CODE_C248C0
	subq.b	#1, $33(a5)
	bne.s	CODE_C248C0
	bsr.w	CODE_C24954
CODE_C248C0:
	move.b	$25(a5), d0
	btst	#0, d0				; BIT #$01 : BNE
	bne.s	CODE_C248DD
	; REP #$20
	LDW	$08(a5), d0
	LDW	(W+$0BE2).w, d3
	cmp.w	d3, d0				; CMP $0BE2
	; SEP #$20
	blo.s	CODE_C248DD			; BCC
	jsr	CODE_C2497B
	tst.b	$1B(a5)
	bmi.s	CODE_C248E3
	jsr	CODE_C03C17
	rts

CODE_C248DD:
	; REP #$20
	clr.w	$18(a5)				; STZ $18
	clr.w	$1A(a5)				; STZ $1A
CODE_C248E3:
	; REP #$20
	LDW	$08(a5), d0
	STW	d0, $34(a5)
	; SEP #$20
	move.b	#$08, d0
	move.b	d0, $01(a5)
	jsr	CODE_C1023D
	andi.b	#$01, d0
	move.b	d0, $0B(a5)
	bne.s	CODE_C248FD
	move.b	#$02, d0
	bra.s	CODE_C248FF

CODE_C248FD:
	move.b	#$04, d0
CODE_C248FF:
	jsr	CODE_C03C3C
	rts

; -- CODE_C24904 ------------------------------------------------------------
CODE_C24904:
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq.s	CODE_C2490D
	bra.w	CODE_C24812

CODE_C2490D:
	tst.b	$0B(a5)
	bne.s	CODE_C2491A
	tst.b	$17(a5)
	bpl.s	CODE_C2494A
	jsr	CODE_C24970
	bra.s	CODE_C2494A

CODE_C2491A:
	; REP #$20
	LDW	$08(a5), d0
	LDW	(W+$0BE2).w, d3
	cmp.w	d3, d0				; CMP $0BE2
	; SEP #$20
	bhs.s	CODE_C2492F			; BCS
	clr.b	$0B(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	bra.s	CODE_C2494A

CODE_C2492F:
	tst.b	$36(a5)
	bne.s	CODE_C2494A
	; REP #$20
	LDW	$08(a5), d0
	LDW	$34(a5), d3
	sub.w	d3, d0				; SEC : SBC $34
	bmi.s	CODE_C2494A
	cmpi.w	#$0014, d0
	blo.s	CODE_C2494A			; BCC
	; SEP #$20
	move.b	#$01, d0
	move.b	d0, $36(a5)
	bra.w	CODE_C24878

CODE_C2494A:
	; SEP #$20
	jsr	CODE_C03C17
	jsr	CODE_C2497B
	rts

; -- CODE_C24954 ------------------------------------------------------------
CODE_C24954:
	moveq	#$00, d1			; LDX #$00
	move.b	#$18, d0
	btst	#6, $14(a5)			; BIT $14 : BVC
	beq.s	CODE_C2495E
	move.b	#$08, d0
CODE_C2495E:
	jsr	CODE_C1077E
	rts

; -- CODE_C24963 ------------------------------------------------------------
CODE_C24963:
	move.b	#$DB, d0			; LDA #DATA_80ACDB
	move.b	d0, $23(a5)
	move.b	#$AC, d0			; LDA #DATA_80ACDB>>8
	move.b	d0, $24(a5)
	move.b	$37(a5), d0
	move.b	d0, $30(a5)
	rts
