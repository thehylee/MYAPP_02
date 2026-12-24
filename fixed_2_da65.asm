; da65 V2.19 - Git 2fa92f9
; Created:    2026-12-25 03:03:16
; Input file: rom\fixed_2.bin
; Page:       1


        .setcpu "6502"

L2F28           := $2F28
L4241           := $4241
L656D           := $656D
L8818           := $8818
L8952           := $8952
L89B7           := $89B7
L9C92           := $9C92
L9D8E           := $9D8E
L9DFA           := $9DFA
L9E8F           := $9E8F
L9EC0           := $9EC0
L9EE8           := $9EE8
LB039           := $B039
LB53F           := $B53F
LB605           := $B605
LB69C           := $B69C
LB81C           := $B81C
LB83F           := $B83F
LB86F           := $B86F
LBC16           := $BC16
LBCD3           := $BCD3
LC228           := $C228
LC916           := $C916
LCA62           := $CA62
LD552           := $D552
LD633           := $D633
LD64A           := $D64A
LD670           := $D670
LE659           := $E659
LE77E           := $E77E
LEA15           := $EA15
LF11B           := $F11B
        eor     $4A45
        .byte   $42
        .byte   $44
        eor     $43
        jmp     L4241

        .byte   $43
        .byte   $44
        rti

        .byte   $4B
        .byte   $5A
        eor     ($52),y
        eor     $53,x
        .byte   $54
        .byte   $5C
        .byte   $52
        .byte   $53
        bvc     LA05A
        .byte   $5B
        bvc     LA069
        .byte   $54
        eor     $6A,x
        .byte   $62
        rts

        .byte   $6B
        .byte   $63
        jmp     (L656D)

        ror     a
        .byte   $62
        rts

        .byte   $6B
        .byte   $63
        jmp     (L656D)

        bvs     LA09D
        .byte   $7C
        .byte   $72
        .byte   $73
        .byte   $7A
        .byte   $7B
        adc     $70,x
        adc     $727C,x
        .byte   $73
        .byte   $7A
        .byte   $7B
        adc     $BD,x
        .byte   $77
        asl     $F0
        asl     a
        dec     $0677,x
        bne     LA03D
        lda     #$00
        jsr     LA26F
LA03D:  lda     $0679,x
        beq     LA04C
        dec     $0679,x
        bne     LA04C
        lda     #$00
        jsr     LA26F
LA04C:  lda     $93,x
        bne     LA051
        rts

LA051:  lda     $95,x
        beq     LA05F
        sec
        sbc     #$01
        sta     $95,x
LA05A:  cmp     #$01
        beq     LA05F
        rts

LA05F:  stx     $20
        bit     $0B
        bpl     LA07B
        txa
        eor     #$01
        tax
LA069:  lda     $8B,x
        beq     LA079
        jsr     L9DFA
        jsr     L9EC0
        jsr     L9E8F
        jsr     L9C92
LA079:  ldx     $20
LA07B:  lda     $93,x
        asl     a
        asl     a
        asl     a
        asl     a
        sta     $1F
        bit     $0B
        bpl     LA089
        ldx     #$00
LA089:  lda     $9E8C,x
        adc     #$00
        ldx     $20
        sta     $20
        lda     #$00
        sta     $21
        lda     #$1A
        sec
        sbc     $93,x
        cmp     #$08
LA09D:  bcc     LA0A1
        lda     #$08
LA0A1:  sta     $22
LA0A3:  ldy     #$0C
LA0A5:  lda     ($1F),y
        beq     LA0F7
        dey
        bne     LA0A5
        tya
        and     #$F0
        tay
        lda     #$F1
        sta     ($1F),y
        iny
        iny
        lda     $95,x
        bne     LA0DE
        lda     #$0C
        sta     $95,x
        jsr     LA37D
        jsr     LA3B3
        lda     $0677,x
        bne     LA0D6
        lda     #$00
        sta     $0679,x
        lda     #$2D
        sta     $0677,x
        jsr     LA213
LA0D6:  stx     $21
        jsr     LA43A
        ldx     $21
        rts

LA0DE:  jsr     LA347
        lda     $08
        bne     LA0EC
        sty     $21
        jsr     LA6D0
        ldy     $21
LA0EC:  lda     $20
        lsr     a
        lda     $1F
        ror     a
        sta     $21
        jmp     LA131

LA0F7:  lda     $1F
        clc
        adc     #$10
        sta     $1F
        bcc     LA102
        inc     $20
LA102:  dec     $22
        bne     LA0A3
        txa
        asl     a
        tay
        lda     $31,y
        ora     $30,y
        cmp     #$30
        bne     LA11F
        txa
        bne     LA11C
        jsr     LB83F
        clv
        bvc     LA11F
LA11C:  jsr     LB86F
LA11F:  lda     #$00
        sta     $93,x
        sta     $97,x
        lda     $08
        cmp     #$FC
        bne     LA12E
        jsr     LC916
LA12E:  jmp     LA162

LA131:  lda     #$00
        sta     $95,x
        lda     $21
        beq     LA162
        asl     a
        and     #$F0
        sta     $21
        sta     $1F
        lda     $20
        and     #$FE
        adc     #$00
        sta     $20
        sta     $22
LA14A:  jsr     LA17B
        lda     $20
        lsr     a
        lda     $1F
        ror     a
        cmp     #$38
        bcs     LA14A
        stx     $21
        jsr     LA43A
        ldx     $21
        lda     #$01
        sta     $97,x
LA162:  bit     $0B
        bpl     LA17A
        txa
        eor     #$01
        tax
        lda     $8B,x
        beq     LA17A
        jsr     L9DFA
        jsr     L9EE8
        jsr     L9E8F
        jsr     L9C92
LA17A:  rts

LA17B:  lda     $1F
        sec
        sbc     #$10
        sta     $1F
        bcs     LA186
        dec     $20
LA186:  ldy     #$02
        lda     ($1F),y
        iny
        ora     ($1F),y
        iny
        ora     ($1F),y
        iny
        ora     ($1F),y
        iny
        ora     ($1F),y
        iny
        ora     ($1F),y
        iny
        ora     ($1F),y
        iny
        ora     ($1F),y
        iny
        ora     ($1F),y
        iny
        ora     ($1F),y
        iny
        ora     ($1F),y
        iny
        ora     ($1F),y
        beq     LA212
        cmp     #$F0
        beq     LA212
        ldy     #$00
        lda     #$F1
        sta     ($1F),y
        iny
        lda     ($1F),y
        sta     ($21),y
        iny
        lda     ($1F),y
        sta     ($21),y
        iny
        lda     ($1F),y
        sta     ($21),y
        iny
        lda     ($1F),y
        sta     ($21),y
        iny
        lda     ($1F),y
        sta     ($21),y
        iny
        lda     ($1F),y
        sta     ($21),y
        iny
        lda     ($1F),y
        sta     ($21),y
        iny
        lda     ($1F),y
        sta     ($21),y
        iny
        lda     ($1F),y
        sta     ($21),y
        iny
        lda     ($1F),y
        sta     ($21),y
        iny
        lda     ($1F),y
        sta     ($21),y
        iny
        lda     ($1F),y
        sta     ($21),y
        iny
        lda     ($1F),y
        sta     ($21),y
        iny
        lda     ($1F),y
        sta     ($21),y
        iny
        lda     ($1F),y
        sta     ($21),y
        ldy     #$02
        jsr     LA347
        lda     $21
        sec
        sbc     #$10
        sta     $21
        bcs     LA212
        dec     $22
LA212:  rts

LA213:  lda     #$01
        sta     $1E
LA217:  dec     $22
        beq     LA234
        lda     $1F
        clc
        adc     #$10
        sta     $1F
        bcc     LA226
        inc     $20
LA226:  ldy     #$0C
LA228:  lda     ($1F),y
        beq     LA217
        dey
        bne     LA228
        inc     $1E
        jmp     LA217

LA234:  ldy     $1E
        lda     LA26B,y
        sta     $0677,x
        lda     $1E
        jsr     LA26F
        lda     $1E
        cmp     #$04
        bne     LA24C
        lda     #$0F
        sta     $067B,x
LA24C:  lda     $08
        bne     LA26A
        lda     $1E
        sec
        sbc     #$01
        and     #$03
        asl     a
        tay
        lda     LA2C0,y
        sta     $1B
        lda     LA2C1,y
        sta     $1C
        lda     #$00
        sta     $1D
        jmp     LB53F

LA26A:  rts

LA26B:  and     $4B3C
        .byte   $90
LA26F:  stx     $1D
        sta     $1E
        asl     a
        asl     a
        adc     $1E
        asl     a
        asl     a
        asl     a
        tax
        php
        sei
        lda     $6000
        lda     $754E
        lda     $60B0
        lda     $7542
        lda     $7543
        lda     $7556
        lda     $60B0
        plp
        lda     $1D
        asl     a
        tay
        lda     LA2C8,y
        sta     $02
        lda     LA2C9,y
        sta     $03
        ldy     #$00
LA2A3:  lda     $657D,x
        sta     ($02),y
        inx
        iny
        cpy     #$14
        bne     LA2B9
        lda     $02
        clc
        adc     #$6C
        sta     $02
        bcc     LA2B9
        inc     $03
LA2B9:  cpy     #$28
        bcc     LA2A3
        ldx     $1D
        rts

LA2C0:  brk
LA2C1:  ora     $01
        ora     $04
        brk
        ora     #$00
LA2C8:  dey
LA2C9:  .byte   $1C
        clv
        .byte   $1C
LA2CC:  .byte   $94
LA2CD:  .byte   $1C
        cpy     $1C
        stx     $1D
        lda     $1D
        asl     a
        tay
        lda     LA2CC,y
        sta     $02
        lda     LA2CD,y
        sta     $03
        php
        sei
        lda     $6000
        lda     $7542
        lda     $6080
        lda     $7540
        lda     $7556
        lda     $60B0
        plp
        lda     #$00
        sta     $1E
        lda     #$03
        sta     $1F
LA2FD:  lda     $068D,x
        and     #$0F
        sta     $20
        beq     LA30A
        lda     #$01
        sta     $1E
LA30A:  lda     $1E
        beq     LA337
        lda     $20
        asl     a
        asl     a
        sta     $20
        tay
        lda     $653D,y
        ldy     #$00
        sta     ($02),y
        ldy     $20
        lda     $653E,y
        ldy     #$01
        sta     ($02),y
        ldy     $20
        lda     $653F,y
        ldy     #$80
        sta     ($02),y
        ldy     $20
        lda     $6540,y
        ldy     #$81
        sta     ($02),y
LA337:  lda     $02
        clc
        adc     #$02
        sta     $02
        inx
        inx
        dec     $1F
        bpl     LA2FD
        ldx     $1D
        rts

LA347:  lda     #$F0
        bit     $0B
        bpl     LA34F
        lda     #$00
LA34F:  sta     ($1F),y
        iny
        lda     #$00
        sta     ($1F),y
        iny
        sta     ($1F),y
        iny
        sta     ($1F),y
        iny
        sta     ($1F),y
        iny
        sta     ($1F),y
        iny
        sta     ($1F),y
        iny
        sta     ($1F),y
        iny
        sta     ($1F),y
        iny
        sta     ($1F),y
        iny
        sta     ($1F),y
        lda     #$F0
        bit     $0B
        bpl     LA379
        lda     #$00
LA379:  iny
        sta     ($1F),y
        rts

LA37D:  lda     #$F0
        bit     $0B
        bpl     LA385
        lda     #$08
LA385:  sta     ($1F),y
        iny
        lda     #$08
        sta     ($1F),y
        iny
        sta     ($1F),y
        iny
        sta     ($1F),y
        iny
        sta     ($1F),y
        iny
        sta     ($1F),y
        iny
        sta     ($1F),y
        iny
        sta     ($1F),y
        iny
        sta     ($1F),y
        iny
        sta     ($1F),y
        iny
        sta     ($1F),y
        lda     #$F0
        bit     $0B
        bpl     LA3AF
        lda     #$08
LA3AF:  iny
        sta     ($1F),y
        rts

LA3B3:  txa
        pha
        lda     $1F
        clc
        adc     #$10
        sta     $1D
        lda     $20
        adc     #$00
        sta     $1E
        ldy     #$00
        lda     #$F1
        sta     ($1D),y
        iny
LA3C9:  lda     ($1D),y
        tax
        and     #$F0
        sta     $1B
        beq     LA3E1
        txa
        cmp     #$80
        bcs     LA3E1
        and     #$0F
        tax
        lda     LA41A,x
        ora     $1B
        sta     ($1D),y
LA3E1:  iny
        cpy     #$10
        bcc     LA3C9
        lda     $1F
        sec
        sbc     #$10
        sta     $1D
        lda     $20
        sbc     #$00
        sta     $1E
        ldy     #$00
        lda     #$F1
        sta     ($1D),y
        iny
LA3FA:  lda     ($1D),y
        tax
        and     #$F0
        sta     $1B
        beq     LA412
        txa
        cmp     #$80
        bcs     LA412
        and     #$0F
        tax
        lda     LA42A,x
        ora     $1B
        sta     ($1D),y
LA412:  iny
        cpy     #$10
        bcc     LA3FA
        pla
        tax
        rts

LA41A:  brk
        ora     ($02,x)
        .byte   $03
        .byte   $03
        asl     $0A01
        php
        ora     $020A
        brk
        ora     $0E0E
LA42A:  brk
        ora     ($02,x)
        asl     $0505
        asl     $0C
        ora     ($0B,x)
        brk
        .byte   $0B
        .byte   $0C
        .byte   $02
        .byte   $0E
        .byte   $0E
LA43A:  lda     #$00
        sta     $1F
        lda     $20
        and     #$FE
        sta     $20
        bit     $0B
        bpl     LA44A
        ldx     #$02
LA44A:  lda     $9E86,x
        sta     $9D
        lda     $9E89,x
        sta     $9E
        ldy     #$60
LA456:  lda     ($1F),y
        cmp     #$F1
        bne     LA47B
        lda     #$F0
        sta     ($1F),y
        sty     $1E
        jsr     L9D8E
        ldy     $1E
        lda     #$00
        sta     $00
        lda     #$01
        sta     $01
        lda     $9D
        sta     $02
        lda     $9E
        sta     $03
        txa
        jsr     LD633
LA47B:  lda     $9D
        clc
        adc     #$80
        sta     $9D
        lda     $9E
        adc     #$00
        sta     $9E
        tya
        clc
        adc     #$10
        tay
        bcc     LA491
        inc     $20
LA491:  lda     $20
        lsr     a
        tya
        ror     a
        cmp     #$D0
        bcc     LA456
        rts

        ldy     $08
        cpy     #$F8
        bne     LA4BF
        jsr     LD552
        jsr     LC228
        cmp     #$00
        beq     LA4AE
        jmp     LA4C0

LA4AE:  lda     $0F
        and     #$01
        bne     LA4BF
        dec     $066E
        lda     $066E
        bne     LA4BF
        jmp     LA4C0

LA4BF:  rts

LA4C0:  jmp     LCA62

LA4C3:  jsr     LBCD3
        txa
        clc
        adc     #$4A
        jsr     LD670
        jsr     LAFF4
        lda     #$3B
        stx     $1B
        clc
        adc     $1B
        jsr     LD670
        lda     $0618
        sta     $50
        rts

        ldx     #$00
LA4E2:  stx     $0650
        lda     $0F
        and     #$3F
        bne     LA4EE
        jsr     LA52D
LA4EE:  ldx     $0650
        lda     $4E,x
        beq     LA527
        lda     $0618
        cmp     $50
        beq     LA515
        sta     $50
        lda     $4E,x
        cmp     #$09
        bcc     LA507
        jsr     LA4C3
LA507:  ldy     #$09
        lda     $4E
        beq     LA50F
        sty     $4E
LA50F:  lda     $4F
        beq     LA515
        sty     $4F
LA515:  lda     a:$C1
        beq     LA527
        lda     $4E,x
        cmp     #$0A
        bcs     LA527
        txa
        clc
        adc     #$3D
        jsr     LD670
LA527:  inx
        cpx     #$02
        bcc     LA4E2
        rts

LA52D:  ldy     $4E,x
        cpy     #$01
        bcc     LA5AC
        dey
        sty     $4E,x
        stx     $064D
        cpy     #$09
        bne     LA540
        jsr     LA4C3
LA540:  ldx     $064D
        lda     $4E,x
        cmp     #$0A
        bcs     LA5AC
        cpx     #$00
        bne     LA551
        lda     #$92
        bne     LA553
LA551:  lda     #$C2
LA553:  sta     $02
        lda     #$1B
        sta     $03
        ldy     #$00
        clc
        lda     $4E,x
        adc     #$30
        sta     ($02),y
        iny
        lda     #$90
        sta     ($02),y
        txa
        clc
        adc     #$3B
        jsr     LD670
        lda     $4E,x
        bne     LA5AC
        clc
        txa
        adc     #$4A
        jsr     LD670
        jsr     LBCD3
        jsr     LAFF4
        jsr     LEA15
        lda     $0663,x
        bmi     LA58A
        jsr     LE77E
LA58A:  lda     $77
        ora     $78
        bne     LA5AC
        lda     $4E
        ora     $4F
        bne     LA5AC
        lda     $0663
        and     $0664
        bpl     LA5AC
        lda     #$00
        sta     $066D
        sta     a:$C2
        sta     a:$C3
        jmp     LA5AD

LA5AC:  rts

LA5AD:  lda     $066D
        bne     LA5B8
        jsr     LF11B
        clv
        bvc     LA5DA
LA5B8:  lda     #$20
        sta     $065B
        sta     $065C
        sta     $065D
        sta     $065E
        sta     $065F
        sta     $0660
        sta     $0661
        sta     $0662
        lda     #$80
        sta     $0663
        sta     $0664
LA5DA:  lda     $066D
        clc
        adc     #$01
        and     #$03
        sta     $066D
        lda     #$07
        sta     $07
        lda     #$0A
        jsr     L8818
        lda     #$F8
        sta     $08
        lda     #$9C
        sta     $02
        lda     #$15
        sta     $03
        lda     #$96
        sta     $066E
        lda     #$31
        sta     $1F
        lda     #$30
        sta     $20
        ldx     #$00
LA609:  lda     #$B0
        sta     $05
        txa
        lsr     a
        sta     $1D
        lda     $0663
        bpl     LA624
        cmp     #$80
        beq     LA624
        eor     #$FF
        cmp     $1D
        bne     LA624
        lda     #$E0
        sta     $05
LA624:  lda     $0664
        bpl     LA637
        cmp     #$80
        beq     LA637
        eor     #$FF
        cmp     $1D
        bne     LA637
        lda     #$F0
        sta     $05
LA637:  jsr     LA6A7
        lda     #$00
        sta     $1D
        lda     #$05
        sta     $1E
LA642:  lda     $0979,x
        cmp     #$30
        beq     LA64D
        dec     $1D
        bmi     LA657
LA64D:  bit     $1D
        bmi     LA657
        cpy     #$12
        bcs     LA657
        lda     #$00
LA657:  sta     ($02),y
        iny
        lda     $05
        sta     ($02),y
        iny
        inx
        dec     $1E
        bpl     LA642
        iny
        iny
        txa
        lsr     a
        sec
        sbc     #$03
        tax
        lda     #$02
        sta     $1E
LA670:  lda     $09D9,x
        sta     ($02),y
        iny
        lda     $05
        sta     ($02),y
        iny
        inx
        dec     $1E
        bpl     LA670
        txa
        asl     a
        tax
        lda     $02
        clc
        adc     #$80
        sta     $02
        lda     $03
        adc     #$00
        sta     $03
        lda     $1F
        clc
        adc     #$01
        cmp     #$3A
        bcc     LA69D
        inc     $20
        lda     #$30
LA69D:  sta     $1F
        cpx     #$60
        bcs     LA6A6
        jmp     LA609

LA6A6:  rts

LA6A7:  ldy     #$00
        lda     $20
        cmp     #$30
        bne     LA6B1
        lda     #$00
LA6B1:  sta     ($02),y
        iny
        lda     $05
        sta     ($02),y
        iny
        lda     $1F
        sta     ($02),y
        iny
        lda     $05
        sta     ($02),y
        iny
        lda     #$2E
        sta     ($02),y
        iny
        lda     $05
        sta     ($02),y
        iny
        iny
        iny
        rts

LA6D0:  jsr     LA7C9
        lda     #$30
        sta     $1B
        lda     #$01
        sta     $7B,x
        txa
        asl     a
        asl     a
        tay
        lda     $060F,y
        clc
        adc     #$01
        cmp     #$3A
        bcc     LA6EC
        sbc     #$0A
        sec
LA6EC:  sta     $060F,y
        lda     $060E,y
        adc     #$00
        cmp     #$3A
        bcc     LA6FB
        sbc     #$0A
        sec
LA6FB:  sta     $060E,y
        lda     $060D,y
        adc     #$00
        cmp     #$3A
        bcc     LA70A
        sbc     #$0A
        sec
LA70A:  sta     $060D,y
        lda     $060C,y
        adc     #$00
        cmp     #$3A
        bcc     LA718
        lda     #$39
LA718:  sta     $060C,y
        tya
        lsr     a
        tay
        sty     $1B
        lda     #$0F
        jsr     LA7AD
        lda     $0649,x
        cmp     $06AF
        bcc     LA732
        lda     #$0F
        sta     $0615,y
LA732:  lda     $0615,y
        sta     $06B0
        cmp     #$0F
        bcs     LA768
        lda     $0649,x
        clc
        adc     #$01
        cmp     #$78
        bcc     LA748
        lda     #$78
LA748:  sta     $0649,x
        ldy     #$00
LA74D:  tya
        jsr     LA7AD
        lda     $0649,x
        cmp     $06AF
        bne     LA763
        sty     $1E
        tya
        ldy     $1B
        sta     $0615,y
        ldy     $1E
LA763:  iny
        cpy     #$10
        bcc     LA74D
LA768:  lda     #$16
        jmp     LE659

LA76D:  ora     ($04,x)
        ora     #$0E
        .byte   $12
        .byte   $1B
        bit     $2C
        and     $3E,x
        .byte   $47
        bvc     LA7D3
        .byte   $62
        .byte   $6B
        .byte   $73
        ora     ($04,x)
        php
        .byte   $0C
        ora     ($15),y
        ora     $2C22,y
        .byte   $34
        .byte   $43
        eor     $6056
        adc     #$6E
        ora     ($04,x)
        .byte   $07
        .byte   $0B
        .byte   $0F
        .byte   $13
        .byte   $17
        jsr     L2F28
        .byte   $3A
        .byte   $44
        lsr     $6158
        adc     #$01
        .byte   $03
        asl     $09
        .byte   $0C
        .byte   $0F
        .byte   $12
        .byte   $1A
        bit     $2A
        .byte   $32
        .byte   $3C
        lsr     $50
        .byte   $5A
        .byte   $64
LA7AD:  sta     $064D
        tya
        pha
        lda     $08BB
        and     #$03
        asl     a
        asl     a
        asl     a
        asl     a
        clc
        adc     $064D
        tay
        lda     LA76D,y
        sta     $06AF
        pla
        tay
        rts

LA7C9:  lda     $069B,x
        beq     LA7CF
        rts

LA7CF:  txa
        lsr     a
        bcs     LA7D7
LA7D3:  lda     #$C0
        bne     LA7D9
LA7D7:  lda     #$D0
LA7D9:  sta     $05
        txa
        asl     a
        tay
        lda     $31,y
        cmp     #$30
        bne     LA7FA
        lda     $30,y
        cmp     #$30
        beq     LA7F7
        sec
        sbc     #$01
        sta     $30,y
        lda     #$39
        sta     $31,y
LA7F7:  clv
        bvc     LA800
LA7FA:  sec
        sbc     #$01
        sta     $31,y
LA800:  lda     $77,x
        bne     LA805
        rts

LA805:  cpx     #$00
        bne     LA80E
        lda     #$E0
        clv
        bvc     LA810
LA80E:  lda     #$F0
LA810:  sta     $05
        txa
        asl     a
        tay
        sta     $34
        asl     a
        adc     $34
        sta     $34
        asl     $34
        clc
        lda     #$22
        adc     $34
        sta     $02
        lda     #$17
        sta     $03
        lda     $30,y
        jsr     LD64A
        lda     #$24
        adc     $34
        sta     $02
        lda     $31,y
        jsr     LD64A
        lda     $30,y
        cmp     #$30
        bne     LA863
        lda     $31,y
        cmp     #$36
        bcs     LA863
        sec
        sbc     #$30
        cpx     #$00
        bne     LA85B
        sta     $0670
        lda     #$1E
        sta     $0671
        clv
        bvc     LA863
LA85B:  sta     $0672
        lda     #$1E
        sta     $0673
LA863:  rts

        lda     #$FC
        sta     $08
        lda     #$00
        sta     $0B
        sta     $45
        lda     #$0F
        sta     $2F
        lda     #$30
        sta     $0657
        lda     #$31
        sta     $0658
        lda     #$01
        jsr     LE659
        jsr     LAA4B
        lda     #$09
        sta     $0615
        lda     #$0A
        sta     $0681
        rts

        lda     #$F0
        sta     $08
        lda     #$00
        sta     $0B
        lda     #$01
        jsr     LE659
        lda     #$03
        sta     $07
        lda     $45
        asl     a
        jsr     L8818
        lda     #$00
        tax
        lda     #$01
        sta     $77
        lda     #$1E
        sta     $2F
        jsr     LADAD
        lda     #$03
        sta     $8F
        lda     #$00
        sta     $77
        sta     $067F
        lda     #$08
        sta     $87
        lda     #$07
        sta     $89
        lda     #$02
        sta     $8B
        sta     $067E
        lda     #$37
        jsr     LD670
        lda     #$09
        jsr     LD670
        lda     #$01
        sta     $79
        sta     $7B
        sta     $80
        sta     $78
        jsr     LB605
        jsr     LBC16
        rts

        ldy     $46
        beq     LA8F0
        jmp     LA945

LA8F0:  lda     $0B
        sta     $064F
        lda     #$EC
        sta     $08
        lda     #$00
        sta     $0650
        sta     $0655
        sta     $0656
        sta     $0B
        lda     #$03
        sta     $07
        lda     $45
        asl     a
        jsr     L8818
        lda     #$00
        tax
        lda     #$01
        sta     $77
        lda     #$1E
        sta     $2F
        jsr     LADAD
        lda     #$00
        sta     $77
        lda     #$02
        sta     $8F
        sta     $067F
        lda     #$11
        sta     $87
        lda     #$08
        sta     $89
        lda     #$02
        sta     $8B
        sta     $067E
        lda     #$37
        jsr     LD670
        lda     #$01
        sta     $78
        jsr     LBC16
        rts

LA945:  lda     #$00
        sta     $08
        sta     $44
        sta     $064B
        ldy     $46
        sty     $06A7
        lda     LAB31,y
        sta     $2F
        clc
        adc     #$31
        sta     $0658
        lda     #$30
        sta     $0657
        lda     $46
        sta     $45
        ldx     #$05
        lda     #$30
LA96B:  sta     $0600,x
        sta     $0606,x
        sta     $060C,x
        sta     $0612,x
        dex
        bpl     LA96B
        lda     #$00
        sta     $0614
        sta     $0616
        sta     $0615
        sta     $0617
        sta     $0649
        sta     $064A
        jsr     LAA4B
        jsr     LB69C
        lda     $77
        beq     LA99D
        ldx     #$00
        jsr     LA9AB
LA99D:  lda     $78
        beq     LA9A6
        ldx     #$01
        jsr     LA9AB
LA9A6:  lda     #$F7
        sta     $08
        rts

LA9AB:  lda     $2F
        cmp     #$03
        bcc     LA9D1
        ldy     #$32
        lda     #$0A
        sta     $0649,x
        sta     $79,x
        cpx     #$00
        bne     LA9C9
        sty     $0601
        lda     #$02
        sta     $0615
        clv
        bvc     LA9D1
LA9C9:  sty     $0607
        lda     #$02
        sta     $0617
LA9D1:  lda     $2F
        cmp     #$06
        bcc     LA9F7
        ldy     #$34
        lda     #$14
        sta     $0649,x
        sta     $79,x
        cpx     #$00
        bne     LA9EF
        sty     $0601
        lda     #$04
        sta     $0615
        clv
        bvc     LA9F7
LA9EF:  sty     $0607
        lda     #$04
        sta     $0617
LA9F7:  stx     $064E
        jsr     LB605
        ldx     $064E
        rts

LAA01:  cpx     #$00
        bne     LAA29
        lda     $0615
        cmp     #$03
LAA0A:  bcc     LAA18
LAA0C:  sec
        sbc     #$02
        cmp     #$08
        bcc     LAA15
        lda     #$08
LAA15:  clv
        bvc     LAA1A
LAA18:  lda     #$00
LAA1A:  sta     $0615
        jsr     LA7AD
        lda     $06AF
        sta     $0649
        clv
        bvc     LAA4A
LAA29:  lda     $0617
        cmp     #$03
        bcc     LAA3C
        sec
        sbc     #$02
        cmp     #$08
        bcc     LAA39
        lda     #$08
LAA39:  clv
        bvc     LAA3E
LAA3C:  lda     #$00
LAA3E:  sta     $0617
        jsr     LA7AD
        lda     $06AF
        sta     $064A
LAA4A:  rts

LAA4B:  lda     $45
        clc
        adc     #$03
        sta     $07
        jsr     LABC0
        sei
        lda     #$00
        sta     $06C7
        sta     $06C8
        sta     $06C9
        sta     $06CA
        cli
        ldx     #$78
LAA67:  sta     $00,x
        inx
        cpx     #$AC
        bne     LAA67
        lda     #$01
        sta     $77
        sta     $79
        sta     $7B
        ldx     $0B
        beq     LAA80
        sta     $78
        sta     $7A
        sta     $7C
LAA80:  lda     #$01
        sta     $7F
        lda     $0619
        cmp     #$02
        bcc     LAA8B
LAA8B:  jsr     LB605
LAA8E:  lda     $17
        sta     $83
        sta     $85
        sta     $81
        lda     $18
        sta     $84
        sta     $86
        sta     $82
        jsr     LADC6
        lda     #$00
        sta     $35
        sta     $95
        sta     $96
        .byte   $85
LAAAA:  .byte   $93
        sta     $94
        sta     $063C
        sta     $063D
        sta     $063F
        sta     $0640
        lda     $08
        bne     LAACA
        lda     $0B
        cmp     #$01
        bne     LAACA
        jsr     LAE06
        lda     #$00
        sta     $36
LAACA:  ldx     #$00
        stx     $29
        stx     $2A
        lda     $08
        bne     LAAD8
        lda     #$F7
        sta     $08
LAAD8:  ldx     #$00
        jsr     LADAD
        ldx     #$01
        jsr     LADAD
        lda     $0B
        beq     LAB00
        lda     $77
        bne     LAAF3
        lda     $4E
        bne     LAAF3
        ldx     #$00
        jsr     LAFF4
LAAF3:  lda     $78
        bne     LAB00
        lda     $4F
        bne     LAB00
        ldx     #$01
        jsr     LAFF4
LAB00:  lda     #$2C
        sta     $02
        lda     #$1D
        sta     $03
        ldy     #$00
        lda     $0657
        cmp     #$30
        beq     LAB19
        sta     ($02),y
        iny
        lda     #$A0
        sta     ($02),y
        iny
LAB19:  lda     $0658
        sta     ($02),y
        iny
        lda     #$A0
        sta     ($02),y
        lda     $78
        bne     LAB30
        lda     $4F
        bne     LAB30
        lda     #$28
        jsr     LD670
LAB30:  rts

LAB31:  brk
        .byte   $03
        asl     $A5
        .byte   $2F
        clc
        adc     #$01
        cmp     #$1B
        bcc     LAB3F
        lda     #$0F
LAB3F:  sta     $2F
        lda     #$07
        sta     $0670
        sta     $0672
        inc     $0658
        lda     $0658
        cmp     #$3A
        bne     LAB6A
        lda     #$30
        sta     $0658
        inc     $0657
        lda     $0657
        cmp     #$3A
        bne     LAB6A
        lda     #$39
        sta     $0657
        sta     $0658
LAB6A:  inc     $44
        lda     $44
        cmp     #$03
        bcc     LAB91
        lda     #$00
        sta     $44
        inc     $45
        lda     $45
        cmp     #$03
        bcc     LAB82
        lda     #$00
        sta     $45
LAB82:  lda     #$0E
        jsr     LE659
        lda     $45
        clc
        adc     #$03
        sta     $07
        jsr     LABC0
LAB91:  ldx     #$00
        lda     $4E,x
        bne     LAB9A
        jsr     LBCD3
LAB9A:  ldx     #$01
        lda     $4E,x
        bne     LABA3
        jsr     LBCD3
LABA3:  lda     $77
        beq     LABAC
        lda     #$09
        jsr     LD670
LABAC:  lda     $78
        beq     LABB5
        lda     #$0A
        clv
        bvc     LABB7
LABB5:  lda     #$28
LABB7:  jsr     LD670
        jsr     LAA8E
        jmp     LB69C

LABC0:  lda     $45
        asl     a
        jsr     L8818
        ldy     #$00
        jsr     L8952
        lda     #$01
        sta     $80
        lda     $77
        beq     LABDE
        lda     #$09
        sta     $79
        sta     $7B
        sta     $7F
        jsr     LD670
LABDE:  lda     $78
        beq     LABEB
        lda     #$0A
        sta     $7A
        sta     $7C
        clv
        bvc     LABED
LABEB:  lda     #$28
LABED:  jsr     LD670
        lda     #$00
        sta     $A1
        sta     $A2
        sta     $A3
        sta     $A4
        sta     $A5
        sta     $A6
        sta     $A7
        lda     $0663
        bmi     LAC0A
        lda     #$52
        jsr     LD670
LAC0A:  lda     $0664
        bmi     LAC14
        lda     #$53
        jsr     LD670
LAC14:  jsr     LB605
        jsr     LBC16
        rts

        stx     $1B
        jsr     LAC8A
        lda     #$07
        cpx     #$00
        bne     LAC2C
        sta     $0670
        clv
        bvc     LAC2F
LAC2C:  sta     $0672
LAC2F:  ldy     #$05
LAC31:  cpx     #$00
        bne     LAC4C
        lda     #$30
        sta     $0600,y
        cpy     #$04
        bcs     LAC41
        sta     $060C,y
LAC41:  lda     #$00
        sta     $0614
        sta     $0615
        clv
        bvc     LAC60
LAC4C:  lda     #$30
        sta     $0606,y
        cpy     #$04
        bcs     LAC58
        sta     $0610,y
LAC58:  lda     #$00
        sta     $0616
        sta     $0617
LAC60:  dey
        bpl     LAC31
        lda     #$00
        sta     $0649,x
        cpx     #$00
        bne     LAC71
        lda     $78
        clv
        bvc     LAC73
LAC71:  lda     $77
LAC73:  beq     LAC7A
        lda     #$01
        clv
        bvc     LAC7C
LAC7A:  lda     #$00
LAC7C:  sta     $0B
        sta     $0619
        jsr     LA9AB
        jsr     LADAD
        rts

LAC88:  ora     #$0A
LAC8A:  lda     #$30
        sta     $77,x
        sta     $79,x
        sta     $7B,x
        sei
        lda     #$00
        sta     $06C7,x
        sta     $06C9,x
        cli
        lda     #$00
        sta     $064D
        lda     $069B,x
        bne     LACE6
        lda     $BA76,x
        tay
        lda     $77,y
        bne     LACB5
        jsr     LB81C
        clv
        bvc     LACE6
LACB5:  tya
        asl     a
        tay
        lda     $30,y
        cmp     #$30
        bne     LACD2
        lda     $31,y
        cmp     #$35
        bcs     LACD2
        lda     #$04
        sta     $35,x
        lda     #$4C
        sta     $069F,x
        sta     $064D
LACD2:  tya
        lsr     a
        tay
        lda     $35,y
        beq     LACE6
        lda     #$04
        sta     $35,x
        lda     #$4C
        sta     $069F,x
        sta     $064D
LACE6:  lda     $064D
        bne     LAD47
        lda     #$00
        sta     $35,x
        txa
        asl     a
        tax
        ldy     $2F
        lda     $B7AA,y
        sta     $30,x
        lda     $B7C5,y
        sta     $31,x
        lda     $B7E0,y
        cpx     #$00
        bne     LAD1C
        sta     $06BB
        lda     $0615
        asl     a
        asl     a
        asl     a
        clc
        adc     $06BB
        tay
        lda     $C028,y
        sta     $06BB
        clv
        bvc     LAD30
LAD1C:  sta     $06BC
        lda     $0617
        asl     a
        asl     a
        asl     a
        clc
        adc     $06BC
        tay
        lda     $C028,y
        sta     $06BC
LAD30:  ldx     $1B
        lda     $069B,x
        bne     LAD47
        txa
        tay
        ldx     $BA76,y
        jsr     LA800
        txa
        tay
        ldx     $BA76,y
        jsr     LA7C9
LAD47:  lda     LAC88,x
        jsr     LD670
        rts

        stx     $1B
        lda     #$01
        sta     $069B,x
        clc
        txa
        adc     #$4A
        jsr     LD670
        jsr     LAC8A
        jmp     LADAD

        stx     $1B
        clc
        txa
        adc     #$4A
        jsr     LD670
        lda     #$00
        sta     $06B5,x
        sta     $06B7,x
        stx     $06A4
        ldy     #$00
        jsr     L89B7
        jsr     LAC8A
        jsr     LAA01
        lda     #$00
        sta     $064E
        txa
        tay
        ldx     $BA76,y
        lda     $77,x
        beq     LAD94
        lda     #$01
        sta     $064E
LAD94:  lda     $064E
        sta     $0619
        sta     $0B
        ldx     $1B
        lda     #$07
        cpx     #$00
        bne     LADAA
        sta     $0670
        clv
        bvc     LADAD
LADAA:  sta     $0672
LADAD:  jsr     LAFE8
        lda     #$00
        sta     $8D,x
        sta     $8B,x
        sta     $29,x
        lda     $77,x
        beq     LADC2
        lda     LAC88,x
        jsr     LD670
LADC2:  cpx     #$00
        bne     LAE06
LADC6:  lda     #$00
        sta     $1F
        lda     #$02
        sta     $20
        lda     #$1C
        sta     $1D
LADD2:  lda     $1D
        cmp     #$03
        bcs     LADDC
        ldx     #$20
        bne     LADE6
LADDC:  ldx     $0B
        bmi     LADE4
        ldx     #$00
        beq     LADE6
LADE4:  ldx     #$10
LADE6:  ldy     #$00
LADE8:  lda     LAEC3,x
        sta     ($1F),y
        inx
        iny
        cpy     #$10
        bcc     LADE8
        lda     $1F
        clc
        adc     #$10
        sta     $1F
        bcc     LADFE
        inc     $20
LADFE:  dec     $1D
        bne     LADD2
        ldx     #$00
        beq     LAE44
LAE06:  lda     #$00
        sta     $1F
        lda     #$04
        sta     $20
        lda     #$1C
        sta     $1D
LAE12:  lda     $1D
        cmp     #$03
        bcs     LAE1C
        ldx     #$20
        bne     LAE26
LAE1C:  ldx     $0B
        bmi     LAE24
        ldx     #$00
        beq     LAE26
LAE24:  ldx     #$10
LAE26:  ldy     #$00
LAE28:  lda     LAEC3,x
        sta     ($1F),y
        inx
        iny
        cpy     #$10
        bcc     LAE28
        lda     $1F
        clc
        adc     #$10
        sta     $1F
        bcc     LAE3E
        inc     $20
LAE3E:  dec     $1D
        bne     LAE12
        ldx     #$01
LAE44:  lda     $77,x
        bne     LAE49
        rts

LAE49:  lda     $069B,x
        beq     LAE4F
        rts

LAE4F:  ldy     $2F
        lda     $B0DB,y
        sta     $063B
        beq     LAE5B
        lda     #$01
LAE5B:  sta     $063C,x
        lda     $B100,y
        sta     $063E
        beq     LAE68
        lda     #$01
LAE68:  sta     $063F,x
        lda     $B0BC,y
        sta     $061C
        bne     LAE74
        rts

LAE74:  cmp     #$08
        bcc     LAE7B
        jmp     LAEF3

LAE7B:  sec
        sbc     #$01
        lsr     a
        sta     $22
        lda     #$00
        ror     a
        adc     #$9C
        sta     $21
        lda     $22
        adc     #$76
        sta     $22
LAE8E:  php
        sei
        lda     $6000
        lda     $754C
        lda     $6090
        lda     $7541
        lda     $7551
        lda     $6090
        plp
        inc     $79,x
        lda     #$12
        sta     $93,x
        lda     #$20
        sta     $1F
        lda     $9E8C,x
        clc
        adc     #$01
        sta     $20
LAEB5:  ldy     #$00
LAEB7:  lda     ($21),y
        sta     ($1F),y
        iny
        cpy     #$80
        bcc     LAEB7
        .byte   $4C
        .byte   $3A
LAEC2:  .byte   $A4
LAEC3:  .byte   $F0
LAEC4:  beq     *-14
        brk
LAEC7:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     LAEC2
        .byte   $F0
LAED3:  beq     *-14
LAED5:  brk
LAED6:  brk
LAED7:  brk
        brk
LAED9:  brk
        brk
LAEDB:  brk
        brk
LAEDD:  brk
        brk
LAEDF:  brk
        brk
LAEE1:  beq     LAED3
LAEE3:  beq     LAED5
        beq     LAED7
        beq     LAED9
        beq     LAEDB
        beq     LAEDD
        beq     LAEDF
        beq     LAEE1
        beq     LAEE3
LAEF3:  sec
        sbc     #$08
        clc
        adc     #$D9
        sta     $1D
        lda     #$09
        sta     $1E
        lda     #$40
        sta     $1F
        lda     $9E8C,x
        clc
        adc     #$01
        sta     $20
        ldy     #$00
LAF0D:  lda     #$F1
        sta     ($1F),y
        lda     $1F
        adc     #$10
        sta     $1F
        cmp     #$A0
        bcc     LAF0D
        inc     $79,x
        lda     #$14
        sta     $93,x
        lda     #$43
        sta     $1F
        lda     $9E8C,x
        clc
        adc     #$01
        sta     $20
        txa
        pha
        ldx     #$00
        lda     #$1E
        sta     $5E
LAF35:  ldy     #$00
        lda     ($1D),y
        and     #$1F
        sta     $21
        asl     a
        adc     $21
        adc     #$97
        sta     $21
        lda     #$AF
        adc     #$00
        sta     $22
        lda     ($21),y
        pha
LAF4D:  pla
        asl     a
        pha
        bcc     LAF56
        lda     $5E
        sta     ($1F),y
LAF56:  iny
        tya
        and     #$03
        bne     LAF63
        lda     $1F
        clc
        adc     #$0C
        sta     $1F
LAF63:  tya
        and     #$07
        bne     LAF79
        lda     $21
        clc
        adc     #$01
        sta     $21
        lda     $22
        adc     #$00
        sta     $22
        pla
        lda     ($21,x)
        pha
LAF79:  cpy     #$18
        bcc     LAF4D
        pla
        inc     $1D
        lda     $5E
        clc
        adc     #$10
        sta     $5E
        lda     $1F
        sec
        sbc     #$45
        sta     $1F
        cmp     #$4A
        bcc     LAF35
        pla
        tax
        jmp     LA43A

        asl     a
        lsr     a
        lsr     a
        .byte   $04
        ldx     $0CAA
        ldx     $0EAC
        dey
        stx     LAA0C
        ldy     $8C0E
        stx     $8C0E
        dey
        asl     LAE8E
        asl     a
        ldx     $0EAA
        .byte   $44
        lsr     $2202
        ldy     $0A
        ldy     $08AA
        dey
        stx     $EA0A
        tax
        asl     LAAAA
        .byte   $04
        tax
        ldy     $0E
        ldx     $0488
        tax
        inc     $0E
        ldx     $06CA
        sty     $2C
        asl     $4444
        asl     a
        tax
        ldx     LAA0A
        ldy     $0A
        tax
        nop
        asl     a
        ldy     $AA
        asl     a
        ldy     $44
        asl     $8E24
LAFE8:  lda     #$00
        sta     $05
        lda     $77,x
        beq     LAFF3
        jsr     LAFF4
LAFF3:  rts

LAFF4:  lda     #$00
        sta     $05
        txa
        asl     a
        tay
        lda     $E756,y
        beq     LB039
