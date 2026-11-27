; ---------------------------------------------------------------------------
; unit770: Bank $C3 routines CODE_C3F25C .. CODE_C3FAEA (shard c3b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit770.notes.md.
; ---------------------------------------------------------------------------

CODE_C3F25C:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C3F286
	; REP.b #$30
	; LDA.b $0B
	move.b	$0C(a5), d0
	lsl.w	#8, d0
	move.b	$0B(a5), d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	lsl.w	#1, d0			; ASL
	move.w	d0, d1			; TAX
	; LDA.w DATA_80DE18,x
	lea	DATA_80DE18, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	move.w	d0, d1			; TAX
	; LDA.w $0019,x : x = ROM record pointer (DATA_80DE18), read through bank $80
	move.w	d1, d3
	jsr	CODE_C3D861_db80
	move.b	$1A(a0), d0
	lsl.w	#8, d0
	move.b	$19(a0), d0
	tst.w	d0
	; SEP.b #$30
	move	sr, d6			; save flags across X truncation
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move	d6, ccr
	bmi	CODE_C3F27B
	; STA.w $0B7D
	move.b	d0, (W+$0B7D).w
	jsr	CODE_C01739			; JSL.l CODE_C01739
CODE_C3F27B:
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $0E
	move.b	d0, $0E(a5)
	move.b	#$07, d0			; LDA.b #$07
	; STA.b $0F
	move.b	d0, $0F(a5)
	addq.b	#1, $03(a5)			; INC.b $03
	rts			; RTS
CODE_C3F286:
	; LDA.w $0050
	move.b	(W+$0050).w, d0
	bne	CODE_C3F2AB
	subq.b	#1, $0E(a5)			; DEC.b $0E
	bne	CODE_C3F2AB
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $0E
	move.b	d0, $0E(a5)
	jsr	CODE_C3F361			; JSR.w CODE_C3F361
	subq.b	#1, $0F(a5)			; DEC.b $0F
	jsr	CODE_C3F361			; JSR.w CODE_C3F361
	move.b	#$5B, d0			; LDA.b #$5B
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
	subq.b	#1, $0F(a5)			; DEC.b $0F
	bpl	CODE_C3F2AB
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
CODE_C3F2AB:
	rts			; RTS
CODE_C3F2AC:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C3F2E6
	jsr	CODE_C3F427			; JSR.w CODE_C3F427
	move	sr, d7
	; REP.b #$30
	; CLC
	move.w	#$0100, d0			; LDA.w #$0100
	move	d7, ccr		; restore saved flags
	bvc	CODE_C3F2BD
	move.w	#$FF00, d0			; LDA.w #$FF00
CODE_C3F2BD:
	; ADC.w $1DFA
	move.w	(W+$1DFA).w, d3
	ror.w	#8, d3
	add.w	d3, d0
	; STA.w $1DFA
	ror.w	#8, d0
	move.w	d0, (W+$1DFA).w
	ror.w	#8, d0
	; STA.w $1DFC
	ror.w	#8, d0
	move.w	d0, (W+$1DFC).w
	ror.w	#8, d0
	move.w	#$0008, d0			; LDA.w #$0008
	; STA.w $1E02
	ror.w	#8, d0
	move.w	d0, (W+$1E02).w
	ror.w	#8, d0
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	clr.b	(W+$0BBF).w			; STZ.w $0BBF
	clr.b	(W+$0BC0).w			; STZ.w $0BC0
	clr.b	(W+$0BC1).w			; STZ.w $0BC1
	clr.b	(W+$0BC2).w			; STZ.w $0BC2
	clr.b	(W+$0BC3).w			; STZ.w $0BC3
	jsr	CODE_C3F3DC			; JSR.w CODE_C3F3DC
	jsr	CODE_C30EC4			; JSL.l CODE_C30EC4
	addq.b	#1, $03(a5)			; INC.b $03
CODE_C3F2E6:
	jsr	CODE_C3F427			; JSR.w CODE_C3F427
	move	sr, d7
	; REP.b #$30
	; CLC
	move.w	#$0180, d0			; LDA.w #$0180
	move	d7, ccr		; restore saved flags
	bvc	CODE_C3F2F3
	move.w	#$FE80, d0			; LDA.w #$FE80
CODE_C3F2F3:
	; STA.w $0000
	ror.w	#8, d0
	move.w	d0, (W+$0000).w
	ror.w	#8, d0
	; ADC.w $0C04
	move.w	(W+$0C04).w, d3
	ror.w	#8, d3
	add.w	d3, d0
	; STA.w $0C04
	ror.w	#8, d0
	move.w	d0, (W+$0C04).w
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$00, d0			; LDA.b #$00
	tst.b	(W+$0001).w		; BIT.w $0001 (A8): N = bit 7 (X keeps the carry from add.w)
	bpl	CODE_C3F306
	move.b	#$FF, d0		; DEC of 0 (move keeps the carry in X)
CODE_C3F306:
	move.b	(W+$0C06).w, d3
	addx.b	d3, d0		; ADC.w $0C06 with carry from the 16-bit ADC at C3F2F6
	; STA.w $0C06
	move.b	d0, (W+$0C06).w
	; REP.b #$20
	; LDA.w $1DC5
	move.b	(W+$1DC6).w, d0
	lsl.w	#8, d0
	move.b	(W+$1DC5).w, d0
	; CMP.w $1DFA
	move.w	(W+$1DFA).w, d3
	ror.w	#8, d3
	cmp.w	d3, d0
	bne	CODE_C3F32B
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	jsr	CODE_C3F427			; JSR.w CODE_C3F427
	move	sr, d7
	move.b	#$F0, d0			; LDA.b #$F0
	move	d7, ccr		; restore saved flags
	bvc	CODE_C3F321
	move.b	#$B0, d0			; LDA.b #$B0
CODE_C3F321:
	jsr	CODE_C30EB0			; JSL.l CODE_C30EB0
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
CODE_C3F32B:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
CODE_C3F32E:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C3F33A
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $0E
	move.b	d0, $0E(a5)
	clr.b	$0F(a5)			; STZ.b $0F
	addq.b	#1, $03(a5)			; INC.b $03
CODE_C3F33A:
	subq.b	#1, $0E(a5)			; DEC.b $0E
	bne	CODE_C3F360
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $0E
	move.b	d0, $0E(a5)
	jsr	CODE_C3F370			; JSR.w CODE_C3F370
	addq.b	#1, $0F(a5)			; INC.b $0F
	jsr	CODE_C3F370			; JSR.w CODE_C3F370
	move.b	#$5B, d0			; LDA.b #$5B
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
	addq.b	#1, $0F(a5)			; INC.b $0F
	; LDA.b $0F
	move.b	$0F(a5), d0
	cmpi.b	#$08, d0			; CMP.b #$08
	bne	CODE_C3F360
	jsr	CODE_C30EE7			; JSL.l CODE_C30EE7
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
CODE_C3F360:
	rts			; RTS
CODE_C3F427:
	; LDA.b $0B
	move.b	$0B(a5), d0
	lsl.b	#1, d0			; ASL
	move.b	d0, d2			; TAY
	; REP.b #$10
	; LDX.w DATA_80DE18,y
	lea	DATA_80DE18, a1
	move.b	1(a1,d2.w), d1
	lsl.w	#8, d1
	move.b	(a1,d2.w), d1
	move.w	d1, d3			; BIT.w $001A,x : x = ROM record pointer (DATA_80DE18)
	jsr	CODE_C3D861_db80	; a0 = $80:d3 (ROM)
	move.b	$1A(a0), d3		; BIT.w $001A,x (A8): V = bit 6 -> returned in 68k V
	andi.w	#$00FF, d1		; SEP #$10 (done before building V; andi would clear V)
	andi.w	#$00FF, d2
	btst	#6, d3
	bne.s	CODE_C3F427_vset
	andi	#$FD, ccr		; V = 0
	rts
CODE_C3F427_vset:
	ori	#$02, ccr		; V = 1
	rts			; RTS
CODE_C3F48B:
	; REP.b #$30
	; LDA.b $0B
	move.b	$0C(a5), d0
	lsl.w	#8, d0
	move.b	$0B(a5), d0
	andi.w	#$003F, d0			; AND.w #$003F
	lsl.w	#1, d0			; ASL
	move.w	d0, d1			; TAX
	; LDA.w DATA_80DE8C,x
	lea	DATA_80DE8C, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	move.w	d0, d2			; TAY
CODE_C3F498:
	; LDA.w $0001,y : y = record-list pointer (DATA_80DE8C: ROM $DExx, or RAM): resolve through bank $80
	move.w	d2, d3
	jsr	CODE_C3D861_db80		; a0 = $80:d2
	move.b	$02(a0), d0
	lsl.w	#8, d0
	move.b	$01(a0), d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	btst	#7, d0			; BIT.w #$0080
	bne	CODE_C3F4CD
	; CMP.w $0004
	move.w	(W+$0004).w, d3
	ror.w	#8, d3
	cmp.w	d3, d0
	bne	CODE_C3F4C5
	jsr	CODE_C10818			; JSL.l CODE_C10818
	bne	CODE_C3F4C5
	; REP.b #$30
	; INC.w $0000,x : x = new object slot (work RAM)
	lea	(W).w, a1
	move.b	$01(a1,d1.w), d3
	lsl.w	#8, d3
	move.b	$00(a1,d1.w), d3
	addq.w	#1, d3
	move.b	d3, $00(a1,d1.w)
	ror.w	#8, d3
	move.b	d3, $01(a1,d1.w)
	ror.w	#8, d3
	move.w	d2, d3
	jsr	CODE_C3D861_db80		; a0 = $80:d2 again (the callee may have clobbered it)
	; LDA.w $0000,y
	move.b	$01(a0), d0
	lsl.w	#8, d0
	move.b	$00(a0), d0
	; STA.w $000A,x
	move.b	d0, $0A(a1,d1.w)
	ror.w	#8, d0
	move.b	d0, $0B(a1,d1.w)
	ror.w	#8, d0
	; LDA.w $0002,y
	move.b	$03(a0), d0
	lsl.w	#8, d0
	move.b	$02(a0), d0
	; STA.w $0005,x
	move.b	d0, $05(a1,d1.w)
	ror.w	#8, d0
	move.b	d0, $06(a1,d1.w)
	ror.w	#8, d0
	; LDA.w $0004,y
	move.b	$05(a0), d0
	lsl.w	#8, d0
	move.b	$04(a0), d0
	; STA.w $0008,x
	move.b	d0, $08(a1,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a1,d1.w)
	ror.w	#8, d0
CODE_C3F4C5:
	move.w	d2, d0			; TYA
	; CLC
	addi.w	#$0006, d0			; ADC.w #$0006
	move.w	d0, d2			; TAY
	bra	CODE_C3F498
CODE_C3F4CD:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
CODE_C3F4D0:
	; REP.b #$10
	clr.b	$0F(a5)			; STZ.b $0F
	move.w	#$1E60, d1			; LDX.w #$1E60
CODE_C3F4D7:
	; SEP.b #$20
	; LDA.w $000A,x
	lea	(W).w, a0
	move.b	$0A(a0,d1.w), d0
	cmpi.b	#$1E, d0			; CMP.b #$1E
	bne	CODE_C3F512
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$3F, d0			; AND.b #$3F
	; CMP.w $000E,x
	cmp.b	$0E(a0,d1.w), d0
	bne	CODE_C3F512
	; LDA.b $0B
	move.b	$0B(a5), d0
	btst	#6, d0			; BIT.b #$40
	bne	CODE_C3F4F3
	addq.b	#1, $0F(a5)			; INC.b $0F
	bra	CODE_C3F512
CODE_C3F4F3:
	; REP.b #$20
	lea	(W).w, a0
	clr.b	$00(a0,d1.w)			; STZ.w $0000,x
	clr.b	$01(a0,d1.w)
	clr.b	$02(a0,d1.w)			; STZ.w $0002,x
	clr.b	$03(a0,d1.w)
	clr.b	$0A(a0,d1.w)			; STZ.w $000A,x
	clr.b	$0B(a0,d1.w)
	clr.b	$0E(a0,d1.w)			; STZ.w $000E,x
	clr.b	$0F(a0,d1.w)
	; LDA.w $000C,x
	move.b	$0D(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	$0C(a0,d1.w), d0
	clr.b	$0C(a0,d1.w)			; STZ.w $000C,x
	clr.b	$0D(a0,d1.w)
	move.w	d1, d2			; TXY
	move.w	d0, d1			; TAX
	; SEP.b #$20
	move.b	#$00, d0			; LDA.b #$00
	; STA.l $7E0000,x
	move.b	d0, $00(a0,d1.w)
	move.w	d2, d1			; TYX
CODE_C3F512:
	; REP.b #$20
	move.w	d1, d0			; TXA
	; CLC
	addi.w	#$0010, d0			; ADC.w #$0010
	move.w	d0, d1			; TAX
	cmpi.w	#$1F60, d1			; CPX.w #$1F60
	blo	CODE_C3F4D7
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	; LDA.b $0F
	move.b	$0F(a5), d0
	cmpi.b	#$01, d0			; CMP.b #$01
	rts			; RTS
CODE_C3FAAE:
	; REP.b #$10
	clr.b	(W+$0000).w			; STZ.w $0000
CODE_C3FAB3:
	jsr	CODE_C10818			; JSL.l CODE_C10818
	bne	CODE_C3FAD4
	lea	(W).w, a0
	addq.b	#1, $00(a0,d1.w)			; INC.w $0000,x
	clr.b	$01(a0,d1.w)			; STZ.w $0001,x
	move.b	#$0B, d0			; LDA.b #$0B
	; STA.w $000A,x
	move.b	d0, $0A(a0,d1.w)
	; LDA.w $0000
	move.b	(W+$0000).w, d0
	; STA.w $000B,x
	move.b	d0, $0B(a0,d1.w)
	addq.b	#1, (W+$0000).w			; INC.w $0000
	; LDA.w $0000
	move.b	(W+$0000).w, d0
	cmpi.b	#$05, d0			; CMP.b #$05
	blo	CODE_C3FAB3
CODE_C3FAD4:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
CODE_C3FAD7:
	; REP.b #$30
	move.w	#$0000, d2			; LDY.w #$0000
	; LDA.w $0BE9
	move.b	(W+$0BEA).w, d0
	lsl.w	#8, d0
	move.b	(W+$0BE9).w, d0
	andi.w	#$007F, d0			; AND.w #$007F
	beq	CODE_C3FAE7
	move.w	#$0006, d2			; LDY.w #$0006
CODE_C3FAE7:
	; STY.w $0000
	ror.w	#8, d2
	move.w	d2, (W+$0000).w
	ror.w	#8, d2
CODE_C3FAEA:
	; LDY.w $0000
	move.w	(W+$0000).w, d2
	ror.w	#8, d2
	; LDA.w DATA_80DF29,y
	lea	DATA_80DF29, a1
	move.b	1(a1,d2.w), d0
	lsl.w	#8, d0
	move.b	(a1,d2.w), d0
	tst.w	d0
	bne.s	CODE_C3FAF0_sk
	jmp	CODE_C3FB29
CODE_C3FAF0_sk:
	; SEP.b #$20
	jsr	CODE_C10893			; JSL.l CODE_C10893
	beq.s	CODE_C3FAF8_sk
	jmp	CODE_C3FB29
CODE_C3FAF8_sk:
	move.b	#$01, d0			; LDA.b #$01
	; STA.w $000B,x
	lea	(W).w, a0
	move.b	d0, $0B(a0,d1.w)
	addq.b	#1, (W+$0BE8).w			; INC.w $0BE8
	addq.b	#1, $00(a0,d1.w)			; INC.w $0000,x
	clr.b	$01(a0,d1.w)			; STZ.w $0001,x
	move.b	#$53, d0			; LDA.b #$53
	; STA.w $000A,x
	move.b	d0, $0A(a0,d1.w)
	; REP.b #$20
	; LDY.w $0000
	move.w	(W+$0000).w, d2
	ror.w	#8, d2
	; LDA.w DATA_80DF29,y
	lea	DATA_80DF29, a1
	move.b	1(a1,d2.w), d0
	lsl.w	#8, d0
	move.b	(a1,d2.w), d0
	; STA.w $0005,x
	move.b	d0, $05(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	addq.w	#1, d2			; INY
	addq.w	#1, d2			; INY
	; STY.w $0000
	ror.w	#8, d2
	move.w	d2, (W+$0000).w
	ror.w	#8, d2
	move.w	#$0100, d0			; LDA.w #$0100
	; STA.w $0008,x
	move.b	d0, $08(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	move.w	a5, d0			; TDC
	subi.w	#$8000, d0
	; STA.w $0032,x
	move.b	d0, $32(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $33(a0,d1.w)
	ror.w	#8, d0
	bra	CODE_C3FAEA
