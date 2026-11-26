; ---------------------------------------------------------------------------
; unit667: Bank $C3 object routines, C35098..C35C54 (unported stubs of shard c3a).
; D = current object (a5), DB = $80. A8 X8 unless noted.
; ---------------------------------------------------------------------------

JMPTBL667	macro	tbl			; JMP (tbl,x): d1.w = byte offset into dw table
	move.w	d1, d3
	add.w	d3, d3
	lea	\tbl, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)
	endm
JSRTBL667	macro	tbl
	move.w	d1, d3
	add.w	d3, d3
	lea	\tbl, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	endm

; -- CODE_C35098 ------------------------------------------------------------
CODE_C35098:
	moveq	#0, d1
	move.b	$0B(a5), d1
	JSRTBL667	DATA_C3509E_68k
	rts					; RTL

; -- CODE_C35321 ------------------------------------------------------------
CODE_C35321:
	move.b	$34(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01 : BEQ
	beq.s	CODE_C3533F
	move.b	$0B(a5), d0
	bpl.s	CODE_C3533F
	; REP #$10
	LDW	$32(a5), d1			; LDX $32
	tst.w	d1
	beq.s	CODE_C3533F
	lea	(W).w, a0
	move.b	1(a0,d1.w), d0			; LDA.w $0001,x
	cmpi.b	#$04, d0
	bne.s	CODE_C3533F
	moveq	#0, d1				; LDX #$0000
	clr.w	$32(a5)				; STX $32 (X = 0)
CODE_C3533F:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	moveq	#0, d1
	move.b	$01(a5), d1
	JSRTBL667	DATA_C35347_68k
	rts					; RTL

; -- CODE_C35574 ------------------------------------------------------------
CODE_C35574:
	moveq	#0, d1
	move.b	$01(a5), d1
	JSRTBL667	DATA_C3557A_68k
	rts					; RTL

; -- CODE_C356B4 ------------------------------------------------------------
CODE_C356B4:
	clr.b	$0E(a5)
	moveq	#0, d1
	move.b	$01(a5), d1
	JSRTBL667	DATA_C356BE_68k
	rts					; RTL

; -- CODE_C35896 ------------------------------------------------------------
CODE_C35896:
	moveq	#0, d1
	move.b	$01(a5), d1
	JMPTBL667	DATA_C3589B_68k

; -- CODE_C3596F ------------------------------------------------------------
CODE_C3596F:
	rts

; -- CODE_C35970 ------------------------------------------------------------
CODE_C35970:
	move.b	$01(a5), d0
	cmpi.b	#$02, d0
	bne.s	CODE_C3597C
	move.b	$02(a5), d0
	cmpi.b	#$02, d0
	beq	CODE_C359A8
CODE_C3597C:
	move.b	$01(a5), d0
	cmpi.b	#$04, d0
	beq	CODE_C359A8
	move.b	$02(a5), d0
	cmpi.b	#$02, d0
	beq	CODE_C359A8
	; REP #$30
	LDW	$34(a5), d1			; LDX $34
	lea	(W).w, a0
	move.b	6(a0,d1.w), d0			; LDA.w $0005,x (16-bit, odd)
	lsl.w	#8, d0
	move.b	5(a0,d1.w), d0
	STWB	d0, $05(a5), $06(a5)
	; SEP #$20
	move.b	$14(a0,d1.w), d0
	andi.b	#$40, d0
	move.b	d0, (W+$0000).w
	move.b	(WRAM7E+$7E2E).l, d0		; LDA.l $7EFE2E
	ori.b	#$20, d0
	or.b	(W+$0000).w, d0
	move.b	d0, $14(a5)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
CODE_C359A8:
	moveq	#0, d1
	move.b	$01(a5), d1
	JSRTBL667	DATA_C35A23_68k
	move.b	$37(a5), d0
	bne	CODE_C35A1E
	move.b	$32(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	jsr	CODE_C30450			; N/Z return
	beq	CODE_C359E0
	bpl	CODE_C359DC
	jsr	CODE_C10165
	move.b	$01(a5), d0
	cmpi.b	#$02, d0
	bne	CODE_C35A1E
	move.b	$02(a5), d0
	bne	CODE_C35A1E
	move.b	$36(a5), d0
	bne	CODE_C35A1E
	; REP #$10
	LDW	$34(a5), d1			; LDX $34
	move.b	#$00, d0
	lea	(W).w, a0
	move.b	d0, $36(a0,d1.w)		; STA.w $0036,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	bra	CODE_C35A1E
CODE_C359DC:
	move.b	#$0E, d0
	andi.b	#$F1, $14(a5)			; TRB $14
CODE_C359E0:
	move.b	$01(a5), d0
	cmpi.b	#$04, d0
	beq	CODE_C35A01
	move.b	$02(a5), d0
	cmpi.b	#$02, d0
	bne	CODE_C35A01
	move.b	(W+$0C2E).w, d0
	move.b	d0, $33(a5)
	jsr	CODE_C3054F
	move.b	(W+$0C2E).w, d0
	cmp.b	$33(a5), d0
	beq	CODE_C35A01
	jsr	CODE_C35ACC
	bra	CODE_C35A1E
CODE_C35A01:
	jsr	CODE_C03C17
	move.b	$01(a5), d0
	cmpi.b	#$04, d0
	bne	CODE_C35A19
	subq.b	#1, $38(a5)
	beq	CODE_C35A1E
	move.b	$38(a5), d0
	cmpi.b	#$20, d0
	bpl	CODE_C35A19
	andi.b	#$01, d0
	beq	CODE_C35A22
CODE_C35A19:
	jsr	CODE_C03C9E
	rts
CODE_C35A1E:
	jsr	CODE_C108EF
CODE_C35A22:
	rts

; -- CODE_C35C49 ------------------------------------------------------------
CODE_C35C49:
	jsr	CODE_C100F0
	bcc	CODE_C35C54			; SNES carry in 68k C
CODE_C35C4F:
	jsr	CODE_C108EF
	rts
CODE_C35C54:
	; REP #$10
	LDW	$38(a5), d1			; LDX $38
	lea	(W).w, a0
	move.b	1(a0,d1.w), d0			; LDA.w $0001,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	cmpi.b	#$06, d0
	beq	CODE_C35C4F
	moveq	#0, d1
	move.b	$01(a5), d1
	JMPTBL667	DATA_C35C66_68k

DATA_C3509E_68k:
	dc.l	CODE_C350A2, CODE_C3510E
DATA_C35347_68k:
	dc.l	CODE_C3534D, CODE_C35390, CODE_C353CE
DATA_C3557A_68k:
	dc.l	CODE_C3557E, CODE_C355B1
DATA_C356BE_68k:
	dc.l	CODE_C356C6, CODE_C356F6, CODE_C35856, CODE_C3585D
DATA_C3589B_68k:
	dc.l	CODE_C3589F, CODE_C358C1
DATA_C35A23_68k:
	dc.l	CODE_C35A29, CODE_C35A5F, CODE_C35AC4
DATA_C35C66_68k:
	dc.l	CODE_C35C6C, CODE_C35D03, CODE_C35D60
