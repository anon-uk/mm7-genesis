; ---------------------------------------------------------------------------
; unit774: Bank $C3 callees (shard c3b): CODE_C3F185 (+C3F187), CODE_C3F1BD
;   (+C3F1C7), CODE_C3F1E2, CODE_C3F361, CODE_C3F370, CODE_C3F38D, CODE_C3F3BD,
;   CODE_C3F3DC.  D = current object (a5), DB = $80, A8 X8 at entry.
; ---------------------------------------------------------------------------

CODE_C3F185:
	clr.b	$0B(a5)
CODE_C3F187:
	move.b	$0B(a5), d0
	lsr.b	#3, d0				; LSR x3
	move.b	d0, (W+$0000).w
	move.b	$0F(a5), d3
	andi.b	#$01, d3
	or.b	(W+$0000).w, d3			; ORA.w $0000
	add.b	d3, d3				; ASL
	moveq	#0, d1
	move.b	d3, d1				; TAX
	lea	(SNESROM+$00DE10), a1		; DATA_80DE10
	move.b	(a1,d1.w), d0
	move.b	d0, $04(a5)
	move.b	1(a1,d1.w), d0
	move.b	d0, $05(a5)
	clr.b	(W+$0001).w
	move.b	$0B(a5), d0
	move.b	d0, (W+$0000).w
	move.b	#$5B, d0
	jsr	CODE_C031DA
	jsr	CODE_C3F1E2
	move.b	#$08, d0			; CLC : LDA #$08
	move.b	$0B(a5), d3
	eor.b	d3, d0
	move.b	d0, $0B(a5)
	bne	CODE_C3F187
	andi	#$EE, ccr			; carry clear (CLC)
	rts

CODE_C3F1BD:
	clr.b	$0B(a5)
	move.b	#$26, d0
	move.b	d0, $04(a5)
	move.b	#$01, d0
	move.b	d0, $05(a5)
CODE_C3F1C7:
	clr.b	(W+$0001).w
	move.b	$0B(a5), d0
	move.b	d0, (W+$0000).w
	move.b	#$5B, d0
	jsr	CODE_C031DA
	jsr	CODE_C3F1E2
	move.b	#$08, d0			; CLC : LDA #$08
	move.b	$0B(a5), d3
	eor.b	d3, d0
	move.b	d0, $0B(a5)
	bne	CODE_C3F1C7
	andi	#$EE, ccr
	rts

; $0002 = $0F*16 + $0498 ; $0000 += $09F8 ; $0004 = word at $04 ; CODE_C02CB5.
CODE_C3F1E2:
	moveq	#0, d0
	move.b	$0F(a5), d0			; LDA.b $0F : AND #$00FF
	lsl.w	#4, d0				; ASL x4 (carry out is 0)
	addi.w	#$0498, d0			; ADC.w #$0498 (carry from the last ASL = 0)
	STW	d0, (W+$0002).w
	LDW	(W+$0000).w, d0
	addi.w	#$09F8, d0			; CLC : ADC
	STW	d0, (W+$0000).w
	LDW	$04(a5), d0
	STW	d0, (W+$0004).w
	jsr	CODE_C02CB5
	rts

CODE_C3F361:
	jsr	CODE_C3F38D			; REP #$30
	jsr	CODE_C3F3BD
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C02CB5
	rts

CODE_C3F370:
	jsr	CODE_C3F38D			; REP #$30
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDA.b $0B : AND #$00FF
	add.w	d1, d1				; ASL
	lea	(SNESROM+$00DE18), a1		; DATA_80DE18
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0			; LDA.w DATA_80DE18,x
	move.w	d0, d1				; TAX
	move.w	d1, d3				; x = ROM record pointer (DATA_80DE18)
	jsr	CODE_C3D861_db80		; a0 = $80:d3
	LDWB	$10(a0), $11(a0), d0		; LDA.w $0010,x
	STW	d0, (W+$0004).w
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C02CB5
	rts

; $0002 = $08 - $18 + (($0F&6)<<3) ; $0000 = $05 - $10 + (($0F&1)<<4)
CODE_C3F38D:
	LDW	$08(a5), d0
	subi.w	#$0018, d0			; SEC : SBC #$0018
	STW	d0, (W+$0002).w
	moveq	#0, d3
	move.b	$0F(a5), d3			; LDA.b $0F : AND #$0006
	andi.w	#$0006, d3
	lsl.w	#3, d3				; ASL x3 (carry out is 0)
	LDW	(W+$0002).w, d0
	add.w	d3, d0				; ADC.w $0002 (carry 0)
	STW	d0, (W+$0002).w
	LDWB	$05(a5), $06(a5), d0
	subi.w	#$0010, d0			; SEC : SBC #$0010
	STW	d0, (W+$0000).w
	moveq	#0, d3
	move.b	$0F(a5), d3
	andi.w	#$0001, d3
	lsl.w	#4, d3				; ASL x4 (carry out is 0)
	LDW	(W+$0000).w, d0
	add.w	d3, d0				; ADC.w $0000 (carry 0)
	STW	d0, (W+$0000).w
	rts

; $0004 = word at (DATA_80DE18[$0B] + ($0F&3)*2)
CODE_C3F3BD:
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDA.b $0B : AND #$00FF
	add.w	d1, d1				; ASL
	lea	(SNESROM+$00DE18), a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0			; LDA.w DATA_80DE18,x
	STW	d0, (W+$0006).w
	moveq	#0, d3
	move.b	$0F(a5), d3
	andi.w	#$0003, d3
	add.w	d3, d3				; ASL
	LDW	(W+$0006).w, d0
	add.w	d3, d0				; CLC : ADC.w $0006
	move.w	d0, d1				; TAX
	lea	(W).w, a0
	LDWB	(a0,d1.w), 1(a0,d1.w), d0	; LDA.w $0000,x
	STW	d0, (W+$0004).w
	rts

; Spawn from the table at DATA_80DE18[$0B]. Flags (Z/N) kept across the final SEP #$10.
CODE_C3F3DC:
	moveq	#0, d1
	move.b	$0B(a5), d1			; REP #$30 : LDA.b $0B : AND #$00FF
	add.w	d1, d1				; ASL
	lea	(SNESROM+$00DE18), a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0			; LDA.w DATA_80DE18,x
	move.w	d0, d1				; TAX
	move.w	d1, d3				; x = ROM record pointer (DATA_80DE18)
	jsr	CODE_C3D861_db80		; a0 = $80:d3
	move.b	$12(a0), d0			; SEP #$20 : LDA.w $0012,x
	bmi	CODE_C3F424
	move.b	#$00, d0			; LDA #$00 : XBA
	ror.w	#8, d0
	move.b	$13(a0), d0			; LDA.w $0013,x
	STW	d1, (W+$0000).w			; STX.w $0000
	move.w	d0, d1				; TAX
	jsr	CODE_C1080B			; Z = found, d1 = slot
	bne	CODE_C3F424
	lea	(W).w, a1			; new object slot (d1) lives in work RAM
	LDW	(W+$0000).w, d2			; LDY.w $0000 = ROM record pointer
	addq.b	#1, (a1,d1.w)			; INC.w $0000,x
	move.w	d2, d3
	jsr	CODE_C3D861_db80		; a0 = $80:d2 (record, ROM)
	move.b	$12(a0), d0			; LDA.w $0012,y
	move.b	d0, $0A(a1,d1.w)
	move.b	$18(a0), d0
	move.b	d0, $0B(a1,d1.w)
	LDWB	$14(a0), $15(a0), d0		; REP #$20 : LDA.w $0014,y
	STWB	d0, $05(a1,d1.w), $06(a1,d1.w)
	LDWB	$16(a0), $17(a0), d0
	STWB	d0, $08(a1,d1.w), $09(a1,d1.w)
	move.b	#$00, d0			; SEP #$30 : LDA #$00 (Z = 1)
CODE_C3F424:
	move	sr, d4				; SEP #$10 does not change flags
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move.w	d4, ccr
	rts
