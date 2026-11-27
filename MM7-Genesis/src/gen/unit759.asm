; ---------------------------------------------------------------------------
; unit759: Bank $C3 upper (shard c3b) object/stage routines. D = a5, DB = $80.
; ---------------------------------------------------------------------------

CODE_C3E961:
	; LDA.w $1DC8
	LDW	(W+$1DC8).w, d0
	; STA.w $00B4
	STW	d0, (W+$00B4).w
	move.w	#$071F, d0		; LDA.w #$071F
	; SBC.w $1DC8
	LDW	(W+$1DC8).w, d3
	sub.w	d3, d0
	cmpi.w	#$007F, d0		; CMP.w #$007F
	blo	CODE_C3E99D		; BCC.b CODE_C3E99D
	cmpi.w	#$00E0, d0		; CMP.w #$00E0
	blo	CODE_C3E984		; BCC.b CODE_C3E984
	move.b	#$7F, d1		; LDX.b #$7F
	; STX.w $098A
	move.b	d1, (W+$098A).w
	; STX.w $098D
	move.b	d1, (W+$098D).w
	bra	CODE_C3E9A7		; BRA.b CODE_C3E9A7
CODE_C3E984:
	cmpi.w	#$0071, d0		; CMP.w #$0071
	blo	CODE_C3E99D		; BCC.b CODE_C3E99D
	; STA.w $0000
	STW	d0, (W+$0000).w
	subi.w	#$0070, d0		; SBC.w #$0070
	move.b	d0, d1		; TAX
	; STX.w $098A
	move.b	d1, (W+$098A).w
	move.b	#$70, d1		; LDX.b #$70
	; STX.w $098D
	move.b	d1, (W+$098D).w
	bra	CODE_C3E9A7		; BRA.b CODE_C3E9A7
CODE_C3E99D:
	subq.w	#1, d0		; DEC
	move.b	d0, d1		; TAX
	; STX.w $098A
	move.b	d1, (W+$098A).w
	move.b	#$01, d1		; LDX.b #$01
	; STX.w $098D
	move.b	d1, (W+$098D).w
CODE_C3E9A7:
	; LDA.b $06
	LDW	$06(a5), d0
	; STA.w $099D
	move.b	d0, (W+$099D).w
	ror.w	#8, d0
	move.b	d0, (W+$099E).w
	ror.w	#8, d0
	lsr.w	#1, d0		; LSR
	; STA.w $0997
	move.b	d0, (W+$0997).w
	ror.w	#8, d0
	move.b	d0, (W+$0998).w
	ror.w	#8, d0
	lsr.w	#1, d0		; LSR
	; STA.w $0994
	STW	d0, (W+$0994).w
	; LDA.b $06
	LDW	$06(a5), d0
	lsl.w	#1, d0		; ASL
	; MANUAL: ADC.b $06
	; ADC.b $06
	LDW	$06(a5), d3
	addx.w	d3, d0
	lsr.w	#1, d0		; LSR
	lsr.w	#1, d0		; LSR
	; STA.w $099A
	STW	d0, (W+$099A).w
	lsr.w	#1, d0		; LSR
	; STA.w $0991
	move.b	d0, (W+$0991).w
	ror.w	#8, d0
	move.b	d0, (W+$0992).w
	ror.w	#8, d0
	; LDA.b $06
	LDW	$06(a5), d0
	lsl.w	#1, d0		; ASL
	lsl.w	#1, d0		; ASL
	; MANUAL: ADC.b $06
	; ADC.b $06
	LDW	$06(a5), d3
	addx.w	d3, d0
	lsr.w	#1, d0		; LSR
	lsr.w	#1, d0		; LSR
	lsr.w	#1, d0		; LSR
	; STA.w $098B
	move.b	d0, (W+$098B).w
	ror.w	#8, d0
	move.b	d0, (W+$098C).w
	ror.w	#8, d0
	; STA.w $098E
	STW	d0, (W+$098E).w
	rts		; RTS

CODE_C3EC20:
	; called A16 with N still live from the caller's SBC.w (jsr keeps flags)
	bmi	CODE_C3EC2B		; BMI.b CODE_C3EC2B
	cmpi.w	#$0100, d0		; CMP.w #$0100
	blo	CODE_C3EC2E		; BCC.b CODE_C3EC2E
	move.w	#$00FF, d0		; LDA.w #$00FF
	rts		; RTS
CODE_C3EC2B:
	move.w	#$0000, d0		; LDA.w #$0000
CODE_C3EC2E:
	rts		; RTS

CODE_C3EC4E:
	; STZ.w $0BE8
	clr.b	(W+$0BE8).w
	move.b	#$83, d0		; LDA.b #$83
	; STA.w $00BD
	move.b	d0, (W+$00BD).w
	; STZ.w $00BE
	clr.b	(W+$00BE).w
	; STZ.w $00BF
	clr.b	(W+$00BF).w
	; STZ.w $00C0
	clr.b	(W+$00C0).w
	; STZ.b $02
	clr.b	$02(a5)
	; STZ.b $03
	clr.b	$03(a5)
	; INC.b $01
	addq.b	#1, $01(a5)
	; INC.b $01
	addq.b	#1, $01(a5)
	move.b	#$80, d0		; LDA.b #$80
	; STA.b $00
	move.b	d0, $00(a5)
	rts		; RTS

CODE_C3EC6C:
	; INC.w $00BE
	addq.b	#1, (W+$00BE).w
	; INC.w $00BF
	addq.b	#1, (W+$00BF).w
	; INC.w $00C0
	addq.b	#1, (W+$00C0).w
	; LDA.w $00C0
	move.b	(W+$00C0).w, d0
	cmpi.b	#$10, d0		; CMP.b #$10
	bne	CODE_C3EC80		; BNE.b CODE_C3EC80
	; INC.b $01
	addq.b	#1, $01(a5)
	; INC.b $01
	addq.b	#1, $01(a5)
CODE_C3EC80:
	rts		; RTS

CODE_C3EC81:
	; LDA.w $1DC5
	move.b	(W+$1DC6).w, d0
	lsl.w	#8, d0
	move.b	(W+$1DC5).w, d0
	tst.w	d0
	cmpi.w	#$0E00, d0		; CMP.w #$0E00
	blo	CODE_C3EC8F		; BCC.b CODE_C3EC8F
	; INC.b $01
	move.b	$02(a5), d3
	lsl.w	#8, d3
	move.b	$01(a5), d3
	addq.w	#1, d3
	move.b	d3, $01(a5)
	ror.w	#8, d3
	move.b	d3, $02(a5)
	ror.w	#8, d3
	; INC.b $01
	move.b	$02(a5), d3
	lsl.w	#8, d3
	move.b	$01(a5), d3
	addq.w	#1, d3
	move.b	d3, $01(a5)
	ror.w	#8, d3
	move.b	d3, $02(a5)
	ror.w	#8, d3
CODE_C3EC8F:
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
	; LDA.w $00D2
	move.b	(W+$00D2).w, d0
	andi.b	#$01, d0		; AND.b #$01
	bne	CODE_C3ED10		; BNE.b CODE_C3ED10
	; LDA.b $03
	move.b	$03(a5), d0
	; STA.b $02
	move.b	d0, $02(a5)
	; STZ.b $03
	clr.b	$03(a5)
	; LDA.w $0BE8
	move.b	(W+$0BE8).w, d0
	bne	CODE_C3ECD7		; BNE.b CODE_C3ECD7
	; LDA.w $0BC7
	move.b	(W+$0BC7).w, d0
	cmpi.b	#$04, d0		; CMP.b #$04
	bne	CODE_C3ECBB		; BNE.b CODE_C3ECBB
	; LDA.w $0BC8
	move.b	(W+$0BC8).w, d0
	beq	CODE_C3ECC9		; BEQ.b CODE_C3ECC9
	move.b	#$0C, d0		; LDA.b #$0C
	; STA.b $04
	move.b	d0, $04(a5)
	move.b	#$10, d0		; LDA.b #$10
	; STA.b $05
	move.b	d0, $05(a5)
	; STA.b $06
	move.b	d0, $06(a5)
	bra	CODE_C3ECDD		; BRA.b CODE_C3ECDD
CODE_C3ECBB:
	; LDA.w $0BC7
	move.b	(W+$0BC7).w, d0
	cmpi.b	#$02, d0		; CMP.b #$02
	bne	CODE_C3ECC9		; BNE.b CODE_C3ECC9
	; LDA.w $0BC8
	move.b	(W+$0BC8).w, d0
	beq	CODE_C3ECC9		; BEQ.b CODE_C3ECC9
	; INC.b $03
	addq.b	#1, $03(a5)
CODE_C3ECC9:
	move.b	#$14, d0		; LDA.b #$14
	; STA.b $04
	move.b	d0, $04(a5)
	move.b	#$12, d0		; LDA.b #$12
	; STA.b $05
	move.b	d0, $05(a5)
	move.b	#$1A, d0		; LDA.b #$1A
	; STA.b $06
	move.b	d0, $06(a5)
	bra	CODE_C3ECDD		; BRA.b CODE_C3ECDD
CODE_C3ECD7:
	; STZ.b $04
	clr.b	$04(a5)
	; STZ.b $05
	clr.b	$05(a5)
	; STZ.b $06
	clr.b	$06(a5)
CODE_C3ECDD:
	; LDA.b $04
	move.b	$04(a5), d0
	; CMP.w $00BE
	cmp.b	(W+$00BE).w, d0
	beq	CODE_C3ECEE		; BEQ.b CODE_C3ECEE
	bhs	CODE_C3ECEB		; BCS.b CODE_C3ECEB
	; DEC.w $00BE
	subq.b	#1, (W+$00BE).w
	bra	CODE_C3ECEE		; BRA.b CODE_C3ECEE
CODE_C3ECEB:
	; INC.w $00BE
	addq.b	#1, (W+$00BE).w
CODE_C3ECEE:
	; LDA.b $05
	move.b	$05(a5), d0
	; CMP.w $00BF
	cmp.b	(W+$00BF).w, d0
	beq	CODE_C3ECFF		; BEQ.b CODE_C3ECFF
	bhs	CODE_C3ECFC		; BCS.b CODE_C3ECFC
	; DEC.w $00BF
	subq.b	#1, (W+$00BF).w
	bra	CODE_C3ECFF		; BRA.b CODE_C3ECFF
CODE_C3ECFC:
	; INC.w $00BF
	addq.b	#1, (W+$00BF).w
CODE_C3ECFF:
	; LDA.b $06
	move.b	$06(a5), d0
	; CMP.w $00C0
	cmp.b	(W+$00C0).w, d0
	beq	CODE_C3ED10		; BEQ.b CODE_C3ED10
	bhs	CODE_C3ED0D		; BCS.b CODE_C3ED0D
	; DEC.w $00C0
	subq.b	#1, (W+$00C0).w
	bra	CODE_C3ED10		; BRA.b CODE_C3ED10
CODE_C3ED0D:
	; INC.w $00C0
	addq.b	#1, (W+$00C0).w
CODE_C3ED10:
	rts		; RTS
CODE_C3ED11:
	; STZ.b $03
	clr.b	$03(a5)
	; STZ.b $02
	clr.b	$02(a5)
	move.b	#$00, d1		; LDX.b #$00
	; DEC.w $00BE
	subq.b	#1, (W+$00BE).w
	bpl	CODE_C3ED20		; BPL.b CODE_C3ED20
	; STZ.w $00BE
	clr.b	(W+$00BE).w
	addq.b	#1, d1		; INX
CODE_C3ED20:
	; DEC.w $00BF
	subq.b	#1, (W+$00BF).w
	bpl	CODE_C3ED29		; BPL.b CODE_C3ED29
	; STZ.w $00BF
	clr.b	(W+$00BF).w
	addq.b	#1, d1		; INX
CODE_C3ED29:
	; DEC.w $00C0
	subq.b	#1, (W+$00C0).w
	bpl	CODE_C3ED32		; BPL.b CODE_C3ED32
	; STZ.w $00C0
	clr.b	(W+$00C0).w
	addq.b	#1, d1		; INX
CODE_C3ED32:
	cmpi.b	#$03, d1		; CPX.b #$03
	bne	CODE_C3ED10		; BNE.b CODE_C3ED10
	; STZ.w $00BE
	clr.b	(W+$00BE).w
	; STZ.w $00BF
	clr.b	(W+$00BF).w
	; STZ.w $00C0
	clr.b	(W+$00C0).w
	; STZ.w $00BD
	clr.b	(W+$00BD).w
	jsr	CODE_C108DE		; JSL.l CODE_C108DE
	rts		; RTS

CODE_C3EFD2:
	jsr	CODE_C3EFD6		; JSR.w CODE_C3EFD6
	rts		; RTL

CODE_C3F064:
	; LDA.w $0C05
	move.b	(W+$0C06).w, d0
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	tst.w	d0
	cmpi.w	#$09E8, d0		; CMP.w #$09E8
	bne	CODE_C3F0A6		; BNE.b CODE_C3F0A6
	; LDA.w $0C25
	move.b	(W+$0C25).w, d0
	andi.b	#$02, d0		; AND.b #$02
	beq	CODE_C3F0A6		; BEQ.b CODE_C3F0A6
	jsr	CODE_C30F12		; JSL.l CODE_C30F12
	; INC.w $0BBF
	addq.b	#1, (W+$0BBF).w
	; INC.w $0BC0
	addq.b	#1, (W+$0BC0).w
	; INC.w $0BC1
	addq.b	#1, (W+$0BC1).w
	; INC.w $0BC2
	addq.b	#1, (W+$0BC2).w
	; INC.w $0BC3
	addq.b	#1, (W+$0BC3).w
	jsr	CODE_C109CF		; JSL.l CODE_C109CF
	jsr	CODE_C10A0A		; JSL.l CODE_C10A0A
	jsr	CODE_C109AE		; JSL.l CODE_C109AE
	move.b	#$02, d0		; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	; STZ.b $02
	clr.b	$02(a5)
	jsr	CODE_C100F0		; JSL.l CODE_C100F0
	bcc	CODE_C3F0A6		; BCC.b CODE_C3F0A6
	jsr	CODE_C108DE		; JSL.l CODE_C108DE
CODE_C3F0A6:
	rts		; RTS

CODE_C3F0A7:
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C3F0AC,x)
	add.w	d3, d3
	lea	DATA_C3F0AC_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C3F212:
	move.b	#$18, d1		; LDX.b #$18
	jsr	CODE_C301B4		; JSL.l CODE_C301B4
	bcc	CODE_C3F246		; BCC.b CODE_C3F246
	; LDA.w $0C25
	move.b	(W+$0C25).w, d0
	andi.b	#$02, d0		; AND.b #$02
	beq	CODE_C3F246		; BEQ.b CODE_C3F246
	jsr	CODE_C30F12		; JSL.l CODE_C30F12
	; INC.w $0BBF
	addq.b	#1, (W+$0BBF).w
	; INC.w $0BC0
	addq.b	#1, (W+$0BC0).w
	; INC.w $0BC1
	addq.b	#1, (W+$0BC1).w
	; INC.w $0BC2
	addq.b	#1, (W+$0BC2).w
	; INC.w $0BC3
	addq.b	#1, (W+$0BC3).w
	jsr	CODE_C109CF		; JSL.l CODE_C109CF
	jsr	CODE_C10A0A		; JSL.l CODE_C10A0A
	jsr	CODE_C109AE		; JSL.l CODE_C109AE
	move.b	#$02, d0		; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	; STZ.b $02
	clr.b	$02(a5)
CODE_C3F246:
	jsr	CODE_C100F0		; JSL.l CODE_C100F0
	bcc	CODE_C3F250		; BCC.b CODE_C3F250
	jsr	CODE_C108DE		; JSL.l CODE_C108DE
CODE_C3F250:
	rts		; RTS

CODE_C3F251:
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C3F256,x)
	add.w	d3, d3
	lea	DATA_C3F256_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C3F43F:
	move.b	#$40, d0		; LDA.b #$40
	; TRB.b $0B (clear bit 6)
	andi.b	#$BF, $0B(a5)
	; LDA.b $0B
	move.b	$0B(a5), d0
	bpl	CODE_C3F457		; BPL.b CODE_C3F457
	andi.b	#$3F, d0		; AND.b #$3F
	; STA.b $0E
	move.b	d0, $0E(a5)
	jsr	CODE_C3F4D0		; JSR.w CODE_C3F4D0
	beq	CODE_C3F465		; BEQ.b CODE_C3F465
	move.b	#$40, d0		; LDA.b #$40
	; TSB.b $0B
	or.b	d0, $0B(a5)		; TSB (Z flag not preserved)
	jmp	CODE_C3F4D0		; JMP.w CODE_C3F4D0
CODE_C3F457:
	andi.b	#$3F, d0		; AND.b #$3F
	; STA.b $0E
	move.b	d0, $0E(a5)
	jsr	CODE_C3F4D0		; JSR.w CODE_C3F4D0
	beq	CODE_C3F465		; BEQ.b CODE_C3F465
	jsr	CODE_C108DE		; JSL.l CODE_C108DE
	rts		; RTS
CODE_C3F465:
	move.b	#$B4, d0		; LDA.b #$B4
	; STA.b $03
	move.b	d0, $03(a5)
	; STZ.b $02
	clr.b	$02(a5)
	move.b	#$02, d0		; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	rts		; RTS

CODE_C3F470:
	; DEC.b $03
	subq.b	#1, $03(a5)
	bne	CODE_C3F48A		; BNE.b CODE_C3F48A
	move.b	#$3C, d0		; LDA.b #$3C
	; STA.b $03
	move.b	d0, $03(a5)
	; LDA.b $02
	move.b	$02(a5), d0
	; STA.w $0004
	move.b	d0, (W+$0004).w
	; STZ.w $0005
	clr.b	(W+$0005).w
	jsr	CODE_C3F48B		; JSR.w CODE_C3F48B
	; LDA.b $02
	move.b	$02(a5), d0
	addq.b	#1, d0		; INC
	andi.b	#$03, d0		; AND.b #$03
	; STA.b $02
	move.b	d0, $02(a5)
CODE_C3F48A:
	rts		; RTS

CODE_C3F53F:
	jsr	CODE_C1000F		; JSL.l CODE_C1000F
	cmpi.b	#$00, d1		; CPX.b #$00
	beq	CODE_C3F54C		; BEQ.b CODE_C3F54C
	jsr	CODE_C108DE		; JSL.l CODE_C108DE
	rts		; RTS
CODE_C3F54C:
	; STZ.w $0BE8
	clr.b	(W+$0BE8).w
	move.b	#$02, d0		; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	rts		; RTS

CODE_C3F554:
	; LDA.b $04
	move.b	$04(a5), d0
	beq	CODE_C3F565		; BEQ.b CODE_C3F565
	move.b	#$06, d0		; LDA.b #$06
	; STA.b $01
	move.b	d0, $01(a5)
	; STZ.b $05
	clr.b	$05(a5)
	move.b	#$01, d0		; LDA.b #$01
	; STA.b $06
	move.b	d0, $06(a5)
	; INC.w $0BC5
	addq.b	#1, (W+$0BC5).w
CODE_C3F565:
	rts		; RTS

CODE_C3F566:
	; DEC.b $06
	subq.b	#1, $06(a5)
	beq	CODE_C3F58A		; BEQ.b CODE_C3F58A
	; DEC.b $05
	subq.b	#1, $05(a5)
	; LDA.b $05
	move.b	$05(a5), d0
	addi.b	#$DD, d0		; ADC.b #$DD
	jsr	CODE_C008E8		; JSL.l CODE_C008E8
	move.b	#$04, d0		; LDA.b #$04
	; STA.b $06
	move.b	d0, $06(a5)
	; LDA.b $05
	move.b	$05(a5), d0
	bne	CODE_C3F58A		; BNE.b CODE_C3F58A
	; DEC.w $0BC5
	subq.b	#1, (W+$0BC5).w
	bpl	CODE_C3F585		; BPL.b CODE_C3F585
	; STZ.w $0BC5
	clr.b	(W+$0BC5).w
CODE_C3F585:
	move.b	#$02, d0		; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	rts		; RTS
CODE_C3F58A:
	; LDA.b $04
	move.b	$04(a5), d0
	beq	CODE_C3F592		; BEQ.b CODE_C3F592
	move.b	#$06, d0		; LDA.b #$06
	; STA.b $01
	move.b	d0, $01(a5)
CODE_C3F592:
	rts		; RTS

CODE_C3F593:
	; LDA.b $05
	move.b	$05(a5), d0
	cmpi.b	#$04, d0		; CMP.b #$04
	bhs	CODE_C3F5AC		; BCS.b CODE_C3F5AC
	; DEC.b $06
	subq.b	#1, $06(a5)
	bne	CODE_C3F5AC		; BNE.b CODE_C3F5AC
	; INC.b $05
	addq.b	#1, $05(a5)
	; LDA.b $05
	move.b	$05(a5), d0
	addi.b	#$DD, d0		; ADC.b #$DD
	jsr	CODE_C008E8		; JSL.l CODE_C008E8
	move.b	#$04, d0		; LDA.b #$04
	; STA.b $06
	move.b	d0, $06(a5)
CODE_C3F5AC:
	; LDA.b $04
	move.b	$04(a5), d0
	bne	CODE_C3F5B4		; BNE.b CODE_C3F5B4
	move.b	#$04, d0		; LDA.b #$04
	; STA.b $01
	move.b	d0, $01(a5)
CODE_C3F5B4:
	rts		; RTS

DATA_C3F0AC_68k:
	dc.l	CODE_C3F0B4
	dc.l	CODE_C3F0D2
	dc.l	CODE_C3F0FB
	dc.l	CODE_C3F148

DATA_C3F256_68k:
	dc.l	CODE_C3F25C
	dc.l	CODE_C3F2AC
	dc.l	CODE_C3F32E
