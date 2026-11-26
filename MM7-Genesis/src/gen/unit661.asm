; ---------------------------------------------------------------------------
; unit661: Bank $C3 Mega Man state/damage helper routines
; (CODE_C30931..CODE_C30C7F). DB = $80, D = object slot (a5), A8 X8.
; ---------------------------------------------------------------------------

CODE_C30931:
	move.b	#$44, d0			; PHP : SEP #$30
	move.b	d0, (W+$0C02).w
	clr.b	(W+$0C03).w
	move.b	d0, (W+$0C29).w
	rts

CODE_C30941:
	move.b	#$0C, (W+$0C54).w		; PHP : SEP #$30
	clr.b	(W+$0C55).w
	move.b	#$10, d0
	move.b	d0, (W+$0C53).w
	rts

CODE_C30953:
	move.b	#$05, d0			; PHP : SEP #$30
	jsr	CODE_C30FBA
	bcs.s	CODE_C30968
	move.b	#$40, d0
	move.b	d0, (W+$0C02).w
	clr.b	(W+$0C03).w
	move.b	d0, (W+$0C29).w
CODE_C30968:
	rts

CODE_C30986:
	move.b	#$05, d0			; PHP : SEP #$30
	jsr	CODE_C30FBA
	bcs.s	CODE_C3099D
	move.b	#$08, d0
	move.b	d0, (W+$0C02).w
	move.b	d0, (W+$0C03).w
	move.b	d0, (W+$0C29).w
CODE_C3099D:
	rts

CODE_C3099F:
	moveq	#0, d1				; PHP : SEP #$30
	move.b	(W+$0C02).w, d1			; LDX $0C02
	move.b	(W+$0C0A).w, d0
	bne.s	CODE_C309BB
	cmpi.b	#$0C, d1
	bne.s	CODE_C309CA
	move.b	#$0E, d0
	move.b	d0, (W+$0C02).w
	clr.b	(W+$0C03).w
	clr.b	(W+$0C29).w
	bra.s	CODE_C309CA

CODE_C309BB:
	cmpi.b	#$0C, d1
	bne.s	CODE_C309CA
	move.b	#$08, d0
	move.b	d0, (W+$0C02).w
	clr.b	(W+$0C03).w
	move.b	d0, (W+$0C29).w
CODE_C309CA:
	rts

CODE_C309CC:
	move.b	#$3C, d0			; PHP : SEP #$30
	move.b	d0, (W+$0C02).w
	clr.b	(W+$0C03).w
	clr.b	(W+$0C29).w
	rts

CODE_C309DC:
	move.b	#$3E, d0			; PHP : SEP #$30
	move.b	d0, (W+$0C02).w
	clr.b	(W+$0C03).w
	clr.b	(W+$0C29).w
	rts

CODE_C30A6F:
	move.b	#$04, d0			; PHP : SEP #$30
	move.b	d0, (W+$0C01).w
	rts

CODE_C30A79:
	move.b	#$18, d0			; PHP : SEP #$30
	move.b	d0, (W+$0C02).w
	clr.b	(W+$0C03).w
	clr.b	(W+$0C29).w
	rts

CODE_C30A89:
	move.b	#$05, d0			; PHP : SEP #$30
	jsr	CODE_C30FBA
	bcs.s	CODE_C30A9E
	move.b	#$08, d0
	move.b	d0, (W+$0C02).w
	clr.b	(W+$0C03).w
	move.b	d0, (W+$0C29).w
CODE_C30A9E:
	rts

CODE_C30AA0:
	moveq	#$15, d2			; PHP : SEP #$30 : LDY #$15
	jsr	CODE_C30FC2
	bcs.s	CODE_C30ABA
	clr.b	(W+$0C60).w
	move.b	#$10, (W+$0C53).w
	move.b	#$06, d0
	move.b	d0, (W+$0C54).w
	clr.b	(W+$0C55).w
CODE_C30ABA:
	rts

CODE_C30ABC:
	move.b	#$05, d0			; PHP : SEP #$30
	bra.s	CODE_C30AC8

CODE_C30AC3:
	move.b	#$07, d0			; PHP : SEP #$30
CODE_C30AC8:
	jsr	CODE_C30FBA
	bcs.s	CODE_C30AD1
	jsr	CODE_C3058C
CODE_C30AD1:
	rts

CODE_C30AF6:
	move.b	d0, (W+$0000).w			; PHP : SEP #$30 : STA $0000
	move.b	#$05, d0
	jsr	CODE_C30FBA
	bcs.s	CODE_C30B1C
	move.b	#$0C, d0
	jsr	CODE_C03205
	move.b	(W+$0C2E).w, d0
	sub.b	(W+$0000).w, d0			; SEC : SBC $0000
	bpl.s	CODE_C30B14
	move.b	#$00, d0
CODE_C30B14:
	move.b	d0, (W+$0C2E).w
	move.b	#$3C, d0
	move.b	d0, (W+$0C2F).w
CODE_C30B1C:
	rts

CODE_C30B1E:
	move.b	d0, (W+$0000).w			; PHP : SEP #$30 : STA $0000
	move.b	#$07, d0
	jsr	CODE_C30FBA
	bcs.s	CODE_C30B47
	move.b	#$0C, d0
	jsr	CODE_C03205
	move.b	(W+$0C2E).w, d0
	sub.b	(W+$0000).w, d0			; SEC : SBC $0000
	bpl.s	CODE_C30B3C
	move.b	#$00, d0
CODE_C30B3C:
	move.b	d0, (W+$0C2E).w
	addq.b	#1, (W+$0C30).w			; INC $0C30
	move.b	#$3C, d0
	move.b	d0, (W+$0C2F).w
CODE_C30B47:
	rts

CODE_C30B49:
	move.b	#$0F, d0			; PHP : SEP #$30
	jsr	CODE_C30FBA
	bcs.s	CODE_C30B60
	move.b	#$24, (W+$0C02).w
	move.b	#$06, d0
	move.b	d0, (W+$0C03).w
	move.b	d0, (W+$0C29).w
CODE_C30B60:
	rts

CODE_C30B62:
	move.b	#$2D, d0			; PHP : SEP #$30
	jsr	CODE_C30FBA
	bcs.s	CODE_C30B7E
	bsr.s	CODE_C30B9C
	beq.s	CODE_C30B7E
	move.b	#$24, (W+$0C02).w
	move.b	#$04, d0
	move.b	d0, (W+$0C03).w
	move.b	d0, (W+$0C29).w
CODE_C30B7E:
	rts

CODE_C30B80:
	move.b	#$2D, d0			; PHP : SEP #$30
	jsr	CODE_C30FBA
	bcs.s	CODE_C30B9A
	bsr.s	CODE_C30B9C
	beq.s	CODE_C30B9A
	move.b	#$24, d0
	move.b	d0, (W+$0C02).w
	clr.b	(W+$0C03).w
	move.b	d0, (W+$0C29).w
CODE_C30B9A:
	rts

CODE_C30B9C:
	move.b	(W+$0C02).w, d0
	beq.s	CODE_C30BBA			; CMP #$00 : BEQ
	cmpi.b	#$02, d0
	beq.s	CODE_C30BBA
	cmpi.b	#$04, d0
	beq.s	CODE_C30BBA
	cmpi.b	#$0A, d0
	beq.s	CODE_C30BBA
	cmpi.b	#$0C, d0
	beq.s	CODE_C30BBA
	cmpi.b	#$0E, d0
	beq.s	CODE_C30BBA
	move.b	#$00, d0			; Z=1
	rts

CODE_C30BBA:
	move.b	(W+$0C03).w, d0			; Z from $0C03
	rts

CODE_C30BBE:
	move.b	#$05, d0			; PHP : SEP #$30
	jsr	CODE_C30FBA
	bcs.s	CODE_C30BD3
	move.b	#$32, d0
	move.b	d0, (W+$0C02).w
	clr.b	(W+$0C03).w
	move.b	d0, (W+$0C29).w
CODE_C30BD3:
	rts

CODE_C30BD5:
	move.b	#$05, d0			; PHP : SEP #$30
	jsr	CODE_C30FBA
	bcs.s	CODE_C30BEA
	move.b	#$2E, d0
	move.b	d0, (W+$0C02).w
	clr.b	(W+$0C03).w
	move.b	d0, (W+$0C29).w
CODE_C30BEA:
	rts

CODE_C30C15:
	move.b	(W+$0C02).w, d0			; PHP : SEP #$30
	cmpi.b	#$2A, d0
	beq.s	CODE_C30C37
	move.b	#$07, d0
	jsr	CODE_C30FBA
	bcs.s	CODE_C30C37
	move.b	#$2A, d0
	move.b	d0, (W+$0C02).w
	clr.b	(W+$0C03).w
	move.b	d0, (W+$0C29).w
	clr.b	(W+$0C30).w
	clr.b	(W+$0C2F).w
CODE_C30C37:
	rts

CODE_C30C59:
	move.b	(W+$0C02).w, d0			; PHP : SEP #$30
	cmpi.b	#$26, d0
	beq.s	CODE_C30C7F
	cmpi.b	#$28, d0
	beq.s	CODE_C30C7F
	cmpi.b	#$2A, d0
	beq.s	CODE_C30C7F
	cmpi.b	#$2C, d0
	beq.s	CODE_C30C7F
	cmpi.b	#$32, d0
	beq.s	CODE_C30C7F
	cmpi.b	#$38, d0
	beq.s	CODE_C30C7F
	cmpi.b	#$3A, d0
	beq.s	CODE_C30C7F
	cmpi.b	#$40, d0
	bne.s	CODE_C30C59_ret			; BNE CODE_C30C57 (PLP/RTL)
CODE_C30C7F:
	jsr	CODE_C30A2F
	jmp	CODE_C30C4E			; BRA CODE_C30C4E (already ported)
CODE_C30C59_ret:
	rts
