; ---------------------------------------------------------------------------
; unit668: Bank $C3 object routines, C36034..C376C5 (unported stubs of shard c3a).
; D = current object (a5), DB = $80. A8 X8 unless noted.
; ---------------------------------------------------------------------------

JMPTBL668	macro	tbl			; JMP (tbl,x): d1.w = byte offset into dw table
	move.w	d1, d3
	add.w	d3, d3
	lea	\tbl, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)
	endm
JSRTBL668	macro	tbl
	move.w	d1, d3
	add.w	d3, d3
	lea	\tbl, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	endm

CODE_C36034:
	rts

; -- CODE_C36035 ------------------------------------------------------------
CODE_C36035:
	moveq	#0, d1
	move.b	$01(a5), d1
	JSRTBL668	DATA_C3606D_68k
	andi	#$EE, ccr			; CLC
	jsr	CODE_C3054F
	bcs.s	CODE_C36045
	move.b	$2E(a5), d0
	bne.s	CODE_C3604B
CODE_C36045:
	jsr	CODE_C10165
	bra.s	CODE_C36059
CODE_C3604B:
	jsr	CODE_C03C17
	jsr	CODE_C03C72
	jsr	CODE_C100F0
	bcc.s	CODE_C3606C			; SNES carry in 68k C
CODE_C36059:
	move.b	$0B(a5), d0
	bmi.s	CODE_C36068
	; REP #$10
	LDW	$36(a5), d1			; LDX $36
	tst.w	d1
	beq.s	CODE_C36066
	lea	(W).w, a0
	subq.b	#1, $3D(a0,d1.w)		; DEC.w $003D,x
CODE_C36066:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
CODE_C36068:
	jsr	CODE_C108EF
CODE_C3606C:
	rts

; -- CODE_C362A5 / C363EA / C36867 / C36C2D / C3706C / C376C5: JMP ($01) dispatch
CODE_C362A5:
	moveq	#0, d1
	move.b	$01(a5), d1
	JMPTBL668	DATA_C362AA_68k
CODE_C363EA:
	moveq	#0, d1
	move.b	$01(a5), d1
	JMPTBL668	DATA_C363EF_68k

; -- CODE_C36424 ------------------------------------------------------------
CODE_C36424:
	moveq	#0, d1
	move.b	$01(a5), d1
	JSRTBL668	DATA_C3643D_68k
	jsr	CODE_C3054F
	jsr	CODE_C100F0
	bcc.s	CODE_C36438			; SNES carry in 68k C
	jsr	CODE_C108EF
	rts
CODE_C36438:
	jsr	CODE_C03C9E
	rts

; -- CODE_C36526 (A8 -> A16 X16) --------------------------------------------
CODE_C36526:
	clr.b	$0F(a5)				; STZ.b $0F (A8)
	; REP #$30
	LDW	$08(a5), d0
	LDW	(W+$0C08).w, d3
	sub.w	d3, d0				; SEC : SBC.w $0C08
	addq.w	#4, d0				; CLC : ADC #$0004
	cmpi.w	#$0002, d0
	blo.s	CODE_C36545			; BCC
	bpl.s	CODE_C36541
	LDW	$08(a5), d3			; INC.b $08 : INC.b $08 (16-bit)
	addq.w	#2, d3
	STW	d3, $08(a5)
	bra.s	CODE_C36545
CODE_C36541:
	LDW	$08(a5), d3			; DEC.b $08 : DEC.b $08 (16-bit)
	subq.w	#2, d3
	STW	d3, $08(a5)
CODE_C36545:
	LDW	$18(a5), d0
	LDWB	$1D(a5), $1E(a5), d3
	add.w	d3, d0				; CLC : ADC $1D
	STW	d0, $18(a5)
	tst.w	d0				; BMI uses ADC result (STW clobbers flags)
	bmi.s	CODE_C36561
	cmpi.w	#$0400, d0
	bhs.s	CODE_C36558			; BCS
	move.w	#$0400, d0
	STW	d0, $18(a5)
CODE_C36558:
	LDWB	$05(a5), $06(a5), d0
	LDWB	(W+$0C05).w, (W+$0C06).w, d3
	cmp.w	d3, d0
	blo.s	CODE_C36572			; BCC
	bra.s	CODE_C36577
CODE_C36561:
	cmpi.w	#$FC00, d0
	blo.s	CODE_C3656B			; BCC
	move.w	#$FC00, d0
	STW	d0, $18(a5)
CODE_C3656B:
	LDWB	$05(a5), $06(a5), d0
	LDWB	(W+$0C05).w, (W+$0C06).w, d3
	cmp.w	d3, d0
	blo.s	CODE_C36577			; BCC
CODE_C36572:
	jsr	CODE_C10257
	rts
CODE_C36577:
	LDWB	$01(a5), $02(a5), d3		; INC.b $01 : INC.b $01 (16-bit, odd)
	addq.w	#2, d3
	STWB	d3, $01(a5), $02(a5)
	clr.w	$18(a5)				; STZ $18
	clr.w	$1A(a5)				; STZ $1A
	move.w	#$0004, d0
	jsr	CODE_C03C3C
	rts

; -- CODE_C36587 (A16 X16 -> A8 X8 on the exit path) ------------------------
CODE_C36587:
	LDW	(W+$00D2).w, d0
	andi.w	#$0003, d0
	bne	CODE_C365D4
	LDWB	$05(a5), $06(a5), d0
	STW	d0, (W+$0000).w
	LDW	$08(a5), d0
	STW	d0, (W+$0002).w
	LDWB	$02(a5), $03(a5), d1		; LDX $02
	lea	(W).w, a0
	move.b	6(a0,d1.w), d0			; LDA.w $0005,x
	lsl.w	#8, d0
	move.b	5(a0,d1.w), d0
	STW	d0, (W+$0004).w
	move.b	9(a0,d1.w), d0			; LDA.w $0008,x
	lsl.w	#8, d0
	move.b	8(a0,d1.w), d0
	subi.w	#$0004, d0			; SEC : SBC #$0004
	STW	d0, (W+$0006).w
	jsr	CODE_C30020
	andi.w	#$001F, d0
	add.w	d0, d0
	add.w	d0, d0
	move.w	d0, d1				; TAX
	lea	(DATA_80E913).l, a1
	move.b	1(a1,d1.w), d0			; LDA.w DATA_80E913,x
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	STW	d0, $18(a5)
	move.b	3(a1,d1.w), d0			; LDA.w DATA_80E913+2,x
	lsl.w	#8, d0
	move.b	2(a1,d1.w), d0
	STW	d0, $1A(a5)
	LDWB	$0D(a5), $0E(a5), d0
	tst.w	d0
	bmi.s	CODE_C365C9
	LDW	$18(a5), d3			; ASL.b $18 (16-bit)
	add.w	d3, d3
	STW	d3, $18(a5)
	LDW	$1A(a5), d3			; ASL.b $1A (16-bit)
	add.w	d3, d3
	STW	d3, $1A(a5)
CODE_C365C9:
	move.w	#$4000, d0
	andi.b	#$BF, $14(a5)			; TRB $13 (bit 14 = bit 6 of $14)
	tst.b	$19(a5)				; BIT $18 : BMI (bit 15)
	bmi.s	CODE_C365D4
	ori.b	#$40, $14(a5)			; TSB $13
CODE_C365D4:
	jsr	CODE_C102CD
	LDWB	$02(a5), $03(a5), d1		; LDX $02
	jsr	CODE_C30371
	bcc.s	CODE_C365F2			; SNES carry in 68k C
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	clr.b	(W+$0BEA).w
	move.b	#$5C, d0
	jsr	CODE_C031DA
	jsr	CODE_C108EF
	addq.l	#4, sp				; PLA : PLA (drop JSR return)
CODE_C365F2:
	rts

; -- CODE_C365F3 (A8, X16 -> X8) --------------------------------------------
CODE_C365F3:
	LDWB	$33(a5), $34(a5), d1		; LDX $33
	lea	(W).w, a0
	move.b	$2E(a0,d1.w), d0		; LDA.w $002E,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	tst.b	d0
	bne.s	CODE_C36603
	jsr	CODE_C108EF
	rts
CODE_C36603:
	moveq	#0, d1
	move.b	$0B(a5), d1
	JMPTBL668	DATA_C36608_68k

CODE_C36867:
	moveq	#0, d1
	move.b	$01(a5), d1
	JMPTBL668	DATA_C3686C_68k

; -- CODE_C36A86 (A8, X16 inside) -------------------------------------------
CODE_C36A86:
	; REP #$10
	LDW	$34(a5), d1			; LDX $34
	lea	(W).w, a0
	move.b	$2E(a0,d1.w), d0
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	tst.b	d0
	beq.s	CODE_C36AB3
	moveq	#0, d1
	move.b	$01(a5), d1
	JSRTBL668	DATA_C36AE2_68k
	move.b	$32(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	jsr	CODE_C03C17
	jsr	CODE_C30450			; N/Z return
	beq.s	CODE_C36AC0
	bpl.s	CODE_C36ABC
	; REP #$10
	LDW	$34(a5), d1
	lea	(W).w, a0
	move.b	$37(a0,d1.w), d0
	subq.b	#1, d0				; DEC
	move.b	d0, $37(a0,d1.w)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
CODE_C36AB3:
	jsr	CODE_C10165
	jsr	CODE_C108EF
	rts
CODE_C36ABC:
	move.b	#$0E, d0
	andi.b	#$F1, $14(a5)			; TRB $14
CODE_C36AC0:
	; REP #$10 (X stays 16-bit on return, as on the SNES)
	LDW	$34(a5), d1
	lea	(W).w, a0
	move.b	$02(a0,d1.w), d0
	cmpi.b	#$08, d0
	bne.s	CODE_C36AD2
	move.b	$03(a0,d1.w), d0
	cmpi.b	#$06, d0
	bpl.s	CODE_C36ADD
CODE_C36AD2:
	move.b	(W+$0C02).w, d0
	cmpi.b	#$2E, d0
	beq.s	CODE_C36ADD
	jsr	CODE_C3054F
CODE_C36ADD:
	jsr	CODE_C03C9E
	rts

; -- CODE_C36B7B (A8 X8) ----------------------------------------------------
CODE_C36B7B:
	; REP #$10
	LDW	$38(a5), d1			; LDX $38
	tst.w	d1
	beq.s	CODE_C36B8B
	lea	(W).w, a0
	move.b	$34(a0,d1.w), d0
	beq.s	CODE_C36B8B
	moveq	#0, d1				; LDX #$0000
	clr.w	$38(a5)				; STX $38
CODE_C36B8B:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	moveq	#0, d1
	move.b	$01(a5), d1
	JSRTBL668	DATA_C36BC5_68k
	jsr	CODE_C3054F
	bcs.s	CODE_C36BB3
	beq.s	CODE_C36BA9
	bvs.s	CODE_C36BA9
	; REP #$10
	LDW	$38(a5), d1
	tst.w	d1
	beq.s	CODE_C36BA5
	lea	(W).w, a0
	addq.b	#1, $35(a0,d1.w)		; INC.w $0035,x
CODE_C36BA5:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	bra.s	CODE_C36BB3
CODE_C36BA9:
	jsr	CODE_C03C17
	jsr	CODE_C15013
	bcs.s	CODE_C36BB8			; SNES carry in 68k C
CODE_C36BB3:
	jsr	CODE_C108EF
	rts
CODE_C36BB8:
	move.b	$3B(a5), d0
	bne.s	CODE_C36BC4
	addq.b	#1, $3B(a5)
	move.b	$3A(a5), d0
	jsr	CODE_C031DA
CODE_C36BC4:
	rts

CODE_C36C2D:
	moveq	#0, d1
	move.b	$01(a5), d1
	JMPTBL668	DATA_C36C32_68k

; -- CODE_C36F06 (A8 X8, A16 at the end) ------------------------------------
CODE_C36F06:
	moveq	#0, d1
	move.b	$01(a5), d1
	JSRTBL668	DATA_C36F41_68k
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	move.b	$03(a5), d0
	bne.s	CODE_C36F23
	addq.b	#1, $03(a5)
	move.b	$0E(a5), d0
	beq.s	CODE_C36F23
	move.b	#$5A, d0
CODE_C36F1F:
	jsr	CODE_C031DA
CODE_C36F23:
	move.b	$17(a5), d0
	bmi.s	CODE_C36F40
	beq.s	CODE_C36F40
	; REP #$20
	andi.w	#$000F, d0
	cmpi.w	#$0007, d0
	bhs.s	CODE_C36F40			; BCS
	subq.w	#1, d0				; DEC
	add.w	d0, d0				; ASL
	add.w	d0, d0				; ASL
	addi.w	#$C80A, d0			; CLC : ADC #DATA_80C80A (16-bit part)
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	jsr	CODE_C3054F
CODE_C36F40:
	rts

CODE_C3706C:
	moveq	#0, d1
	move.b	$01(a5), d1
	JMPTBL668	DATA_C37071_68k

; -- CODE_C3724D (A16 -> A8) ------------------------------------------------
CODE_C3724D:
	LDW	$1A(a5), d0
	cmpi.w	#$FA00, d0
	bpl.s	CODE_C37259
	move.w	#$FA00, d0
CODE_C37259:
	STW	d0, $1A(a5)
	rts					; RTL

; -- CODE_C37321 (A8) -------------------------------------------------------
CODE_C37321:
	move.b	$03(a5), d0
	bne.s	CODE_C3732D
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$08, d0
	move.b	d0, $32(a5)
CODE_C3732D:
	subq.b	#1, $32(a5)
	bne.s	CODE_C37337
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C37337:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

CODE_C376C5:
	moveq	#0, d1
	move.b	$01(a5), d1
	JMPTBL668	DATA_C376CA_68k

DATA_C3606D_68k:
	dc.l	CODE_C36071, CODE_C36162
DATA_C362AA_68k:
	dc.l	CODE_C362AE, CODE_C36309
DATA_C363EF_68k:
	dc.l	CODE_C363F3, CODE_C36402
DATA_C3643D_68k:
	dc.l	CODE_C36441, CODE_C36484
DATA_C36608_68k:
	dc.l	CODE_C36618, CODE_C36618, CODE_C36618, CODE_C36618
	dc.l	CODE_C36618, CODE_C3671D, CODE_C3671D, CODE_C3671D
DATA_C3686C_68k:
	dc.l	CODE_C36876, CODE_C36895, CODE_C368FD, CODE_C368FE, CODE_C3693F
DATA_C36AE2_68k:
	dc.l	CODE_C36AE6, CODE_C36B38
DATA_C36BC5_68k:
	dc.l	CODE_C36BC9, CODE_C36C28
DATA_C36C32_68k:
	dc.l	CODE_C36C38, CODE_C36C84, CODE_C36D53
DATA_C36F41_68k:
	dc.l	CODE_C36F45, CODE_C36FA0
DATA_C37071_68k:
	dc.l	CODE_C37077, CODE_C370C3, CODE_C3714A
DATA_C376CA_68k:
	dc.l	CODE_C376D2, CODE_C3774F, CODE_C377D3, CODE_C37B81
