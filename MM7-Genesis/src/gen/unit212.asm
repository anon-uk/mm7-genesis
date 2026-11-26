; ---------------------------------------------------------------------------
; unit212: Freeze Cracker / ice projectile states (CODE_C37484..CODE_C376C4)
; and boss door object init/trigger (CODE_C37D5C..CODE_C37DA7).
; DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C37484:
	jsr	CODE_C10270
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

CODE_C37491:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C37496_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C37496_68k:
	dc.l	CODE_C3749A
	dc.l	CODE_C374B0

CODE_C3749A:
	bsr	CODE_C3763B
	move.w	#$00D7, d0			; BIT $14 : REP #$21 : LDA #$00D7
	LDW	(W+$1E00).w, d3
	add.w	d3, d0
	STW	d0, $08(a5)
	move.w	#$C881, d0			; LDA #DATA_80C881
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd) : SEP #$20
CODE_C374B0:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C374EB_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	$00(a5), d0
	beq.s	CODE_C374EA
	move.b	(W+$0C2F).w, d0
	or.b	(W+$0BCA).w, d0
	or.b	(W+$0BCB).w, d0
	bne.s	CODE_C374EA
	move.b	(W+$0C02).w, d0
	cmpi.b	#$3A, d0
	beq.s	CODE_C374EA
	cmpi.b	#$38, d0
	beq.s	CODE_C374EA
	move.w	#$0C00, d1			; REP #$10 : LDX #$0C00
	jsr	CODE_C30371
	move	sr, d7				; preserve carry across SEP #$10
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move	d7, ccr
	bcc.s	CODE_C374EA
	jsr	CODE_C309EC
	move.b	(W+$0C02).w, d0
	cmpi.b	#$3A, d0
	bne.s	CODE_C374EA
	bsr	CODE_C376AD
CODE_C374EA:
	rts

DATA_C374EB_68k:
	dc.l	CODE_C374ED

CODE_C374ED:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C374F3_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts

DATA_C374F3_68k:
	dc.l	CODE_C374F7
	dc.l	CODE_C37517

CODE_C374F7:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$04, d0
	jsr	CODE_C03C3C
	move.w	#$0300, d0			; BIT $14 : REP #$20 : LDA #$0300
	btst	#6, $14(a5)			; BVS
	bne.s	CODE_C3750D
	move.w	#$FD00, d0
CODE_C3750D:
	STW	d0, $18(a5)			; SEP #$20
	move.b	#$36, d0
	jsr	CODE_C031DA
CODE_C37517:
	clr.b	$28(a5)
	move.b	#$00, d0
	jsr	CODE_C106AD
	cmpi.b	#$38, d0
	beq.s	CODE_C37535
	LDWB	$05(a5), $06(a5), d0		; REP #$30 : LDA $05 (odd)
	STW	d0, (W+$0000).w
	LDW	$08(a5), d0
	STW	d0, (W+$0002).w
	jsr	CODE_C02C9C
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
CODE_C37535:
	move.b	#$F0, d0
	move.b	d0, $28(a5)
	move.b	#$F8, d0
	jsr	CODE_C106AD
	cmpi.b	#$00, d0
	beq.s	CODE_C37548
	jsr	CODE_C108EF
	rts

CODE_C37548:
	jsr	CODE_C10257
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

CODE_C37555:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3755A_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3755A_68k:
	dc.l	CODE_C3755E
	dc.l	CODE_C37580

CODE_C3755E:
	bsr	CODE_C3763B
	move.w	#$0003, d0			; BIT $14 : REP #$21
	btst	#6, $14(a5)			; BVS
	bne.s	CODE_C3756D
	move.w	#$FFFD, d0
CODE_C3756D:
	LDWB	$05(a5), $06(a5), d3		; ADC $05 (odd)
	add.w	d3, d0
	STWB	d0, $05(a5), $06(a5)
	move.w	#$FFDC, d0			; CLC : LDA #$FFDC
	LDW	$08(a5), d3
	add.w	d3, d0
	STW	d0, $08(a5)
	move.w	#$C88A, d0			; LDA #DATA_80C88A
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd) : SEP #$20
CODE_C37580:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3758A_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10301
	rts

DATA_C3758A_68k:
	dc.l	CODE_C3758C

CODE_C3758C:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C37591_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C37591_68k:
	dc.l	CODE_C37595
	dc.l	CODE_C375AA

CODE_C37595:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.w	#$0600, d0			; REP #$20 : LDA #$0600
	STW	d0, $1A(a5)			; SEP #$20
	addq.b	#1, $29(a5)
CODE_C375AA:
	move.b	$25(a5), d0
	andi.b	#$01, d0
	beq	CODE_C37601
	move.b	#$04, d0
	move.b	d0, $0C(a5)
CODE_C375B4:
	jsr	CODE_C3B85D
	subq.b	#1, $0C(a5)
	bne.s	CODE_C375B4
	move.b	#$37, d0
	jsr	CODE_C031DA
	move.b	#$02, d0
	move.b	d0, $32(a5)
CODE_C375C5:
	subq.b	#1, $32(a5)
	bmi.s	CODE_C375FC
	move.b	$32(a5), d0
	move.b	d0, (W+$0000).w
	clr.b	(W+$0001).w
	jsr	CODE_C1083B
	bne.s	CODE_C375F8
	lea	(W).w, a1
	move.b	#$01, d0
	move.b	d0, (a1,d1.w)
	move.b	#$25, d0
	move.b	d0, $0A(a1,d1.w)
	move.b	#$0A, d0
	move.b	d0, $0B(a1,d1.w)
	move.b	$32(a5), d0
	move.b	d0, $14(a1,d1.w)
	LDWB	$05(a5), $06(a5), d0		; REP #$21 : LDA $05 (odd)
	andi.w	#$FFFE, d0
	LDW	(W+$0000).w, d3
	add.w	d3, d0
	STWB	d0, $05(a1,d1.w), $06(a1,d1.w)
CODE_C375F8:
	bra.s	CODE_C375C5			; SEP #$20

CODE_C375FC:
	jsr	CODE_C108EF
	rts

CODE_C37601:
	jsr	CODE_C10270
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

CODE_C3760E:
	bsr.s	CODE_C37612
	rts

CODE_C37612:
	jsr	CODE_C1083B
	bne.s	CODE_C37638
	lea	(W).w, a1
	move.b	#$01, d0
	move.b	d0, (a1,d1.w)
	move.b	#$25, d0
	move.b	d0, $0A(a1,d1.w)
	move.b	#$02, d0
	move.b	d0, $0B(a1,d1.w)
	move.b	$32(a5), d0
	move.b	d0, $14(a1,d1.w)
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 (odd)
	STWB	d0, $05(a1,d1.w), $06(a1,d1.w)
	LDW	$08(a5), d0
	STWB	d0, $08(a1,d1.w), $09(a1,d1.w)
CODE_C37638:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_C3763B:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	d0, $29(a5)
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D5B).l, d0		; LDA.l $7EFD5B
	move.b	d0, $15(a5)
	move.b	$14(a5), d0
	andi.b	#$40, d0
	move.b	d0, (W+$0000).w
	move.b	(WRAM7E+$7E5B).l, d0		; LDA.l $7EFE5B
	andi.b	#$B1, d0
	ori.b	#$2A, d0
	or.b	(W+$0000).w, d0
	move.b	d0, $14(a5)
	move.b	#$56, d0
	move.b	d0, $12(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	clr.b	$2E(a5)
	move.b	#$04, d0
	move.b	d0, $31(a5)
	move.b	#$01, d0
	move.b	d0, $2F(a5)
	clr.b	$30(a5)
	clr.b	$25(a5)
	rts

CODE_C37678:
	moveq	#0, d1
	move.b	$32(a5), d0
	beq.s	CODE_C37680
	moveq	#$40, d1
CODE_C37680:
	move.b	d1, (W+$0000).w
	jsr	CODE_C108C5
	bne.s	CODE_C376AA
	lea	(W).w, a1
	move.b	#$01, d0
	move.b	d0, (a1,d1.w)
	move.b	#$14, d0
	move.b	d0, $0A(a1,d1.w)
	move.b	#$04, d0
	move.b	d0, $0B(a1,d1.w)
	move.b	(W+$0000).w, d0
	move.b	d0, $14(a1,d1.w)
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 (odd)
	STWB	d0, $05(a1,d1.w), $06(a1,d1.w)
	LDW	$08(a5), d0
	STWB	d0, $08(a1,d1.w), $09(a1,d1.w)
CODE_C376AA:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_C376AD:
	jsr	CODE_C1083B
	bne.s	CODE_C376C2
	lea	(W).w, a1
	move.b	#$01, d0
	move.b	d0, (a1,d1.w)
	move.b	#$25, d0
	move.b	d0, $0A(a1,d1.w)
	move.b	#$04, d0
	move.b	d0, $0B(a1,d1.w)
CODE_C376C2:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

CODE_C37D5C:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C37D61_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C37D61_68k:
	dc.l	CODE_C37D6B
	dc.l	CODE_C37D95
	dc.l	CODE_C37DEE
	dc.l	CODE_C37E1B
	dc.l	CODE_C37E57

CODE_C37D6B:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	(WRAM7E+$7D44).l, d0		; LDA.l $7EFD44
	move.b	d0, $15(a5)
	move.b	(WRAM7E+$7E44).l, d0		; LDA.l $7EFE44
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	#$36, d0
	move.b	d0, $12(a5)
	move.b	#$08, d0
	move.b	d0, $0F(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.w	#$C8BA, d0			; REP #$20 : LDA #DATA_80C8BA
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd) : SEP #$20
	rts

CODE_C37D95:
	move.b	(W+$0C30).w, d0
	bne.s	CODE_C37DA7
	move.w	#$0C00, d1			; REP #$10 : LDX #$0C00
	jsr	CODE_C10AC2
	move	sr, d7				; preserve carry across SEP #$30
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move	d7, ccr
	bcs.s	CODE_C37DA7
	jmp	CODE_C37DA8
CODE_C37DA7:
	rts
