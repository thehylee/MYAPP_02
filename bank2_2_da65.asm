; da65 V2.19 - Git 2fa92f9
; Created:    2026-12-25 03:03:16
; Input file: rom\bank2_2.bin
; Page:       1


        .setcpu "6502"

L2F28           := $2F28
L4241           := $4241
L7039           := $7039
L8818           := $8818
L8952           := $8952
L89B7           := $89B7
L9C92           := $9C92
L9D8E           := $9D8E
L9DFA           := $9DFA
L9E8F           := $9E8F
L9EC0           := $9EC0
L9EE8           := $9EE8
LA131           := $A131
LA162           := $A162
LA17B           := $A17B
LA213           := $A213
LA217           := $A217
LA26F           := $A26F
LA347           := $A347
LA37D           := $A37D
LA3B3           := $A3B3
LA43A           := $A43A
LA4C0           := $A4C0
LA4C3           := $A4C3
LA52D           := $A52D
LA5AD           := $A5AD
LA609           := $A609
LA6A7           := $A6A7
LA6D0           := $A6D0
LA7AD           := $A7AD
LA7C9           := $A7C9
LA800           := $A800
LA945           := $A945
LA9AB           := $A9AB
LAA01           := $AA01
LAA4B           := $AA4B
LAA8E           := $AA8E
LABC0           := $ABC0
LAC8A           := $AC8A
LADAD           := $ADAD
LADC6           := $ADC6
LAE06           := $AE06
LAEF3           := $AEF3
LAFE8           := $AFE8
LAFF4           := $AFF4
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
        .byte   $51
L6000:  .byte   $52
        eor     $53,x
        .byte   $54
        .byte   $5C
        .byte   $52
        .byte   $53
        bvc     L605A
        .byte   $5B
        bvc     L6069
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

        bvs     L609D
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
        bne     L603D
        lda     #$00
        jsr     LA26F
L603D:  lda     $0679,x
        beq     L604C
        dec     $0679,x
        bne     L604C
        lda     #$00
        jsr     LA26F
L604C:  lda     $93,x
        bne     L6051
        rts

L6051:  lda     $95,x
        beq     L605F
        sec
L6056:  sbc     #$01
        sta     $95,x
L605A:  cmp     #$01
        beq     L605F
        rts

L605F:  stx     $20
        bit     $0B
        bpl     L607B
        txa
        eor     #$01
        tax
L6069:  lda     $8B,x
        beq     L6079
        jsr     L9DFA
        jsr     L9EC0
        jsr     L9E8F
        jsr     L9C92
L6079:  ldx     $20
L607B:  lda     $93,x
        asl     a
        asl     a
        asl     a
L6080:  asl     a
        sta     $1F
        bit     $0B
        bpl     L6089
        ldx     #$00
L6089:  lda     $9E8C,x
        adc     #$00
        ldx     $20
L6090:  sta     $20
        lda     #$00
        sta     $21
        lda     #$1A
        sec
        sbc     $93,x
        cmp     #$08
L609D:  bcc     L60A1
        lda     #$08
L60A1:  sta     $22
L60A3:  ldy     #$0C
L60A5:  lda     ($1F),y
        beq     L60F7
        dey
        bne     L60A5
        tya
        and     #$F0
        tay
L60B0:  lda     #$F1
        sta     ($1F),y
        iny
        iny
        lda     $95,x
        bne     L60DE
        lda     #$0C
        sta     $95,x
        jsr     LA37D
        jsr     LA3B3
        lda     $0677,x
        bne     L60D6
        lda     #$00
        sta     $0679,x
        lda     #$2D
        sta     $0677,x
        jsr     LA213
L60D6:  stx     $21
        jsr     LA43A
        ldx     $21
        rts

L60DE:  jsr     LA347
        lda     $08
        bne     L60EC
        sty     $21
        jsr     LA6D0
        ldy     $21
L60EC:  lda     $20
        lsr     a
        lda     $1F
        ror     a
        sta     $21
        jmp     LA131

L60F7:  lda     $1F
        clc
        adc     #$10
        sta     $1F
        bcc     L6102
        inc     $20
L6102:  dec     $22
        bne     L60A3
        txa
        asl     a
        tay
        lda     $31,y
        ora     $30,y
        cmp     #$30
        bne     L611F
        txa
        bne     L611C
        jsr     LB83F
        clv
        bvc     L611F
L611C:  jsr     LB86F
L611F:  lda     #$00
        sta     $93,x
        sta     $97,x
        lda     $08
        cmp     #$FC
        bne     L612E
        jsr     LC916
L612E:  jmp     LA162

        lda     #$00
        sta     $95,x
        lda     $21
        beq     L6162
        asl     a
        and     #$F0
        sta     $21
        sta     $1F
        lda     $20
        and     #$FE
        adc     #$00
        sta     $20
        sta     $22
L614A:  jsr     LA17B
        lda     $20
        lsr     a
        lda     $1F
        ror     a
        cmp     #$38
        bcs     L614A
        .byte   $86
L6158:  and     ($20,x)
        .byte   $3A
        ldy     $A6
        and     ($A9,x)
        ora     ($95,x)
        .byte   $97
L6162:  bit     $0B
        bpl     L617A
        txa
        eor     #$01
        tax
        lda     $8B,x
        beq     L617A
        jsr     L9DFA
        jsr     L9EE8
        jsr     L9E8F
        jsr     L9C92
L617A:  rts

        lda     $1F
        sec
        sbc     #$10
        sta     $1F
        bcs     L6186
        dec     $20
L6186:  ldy     #$02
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
        beq     L6212
        cmp     #$F0
        beq     L6212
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
L61F6:  sta     ($21),y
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
        bcs     L6212
        dec     $22
L6212:  rts

        lda     #$01
        sta     $1E
L6217:  dec     $22
        beq     L6234
        lda     $1F
        clc
        adc     #$10
        sta     $1F
        bcc     L6226
        inc     $20
L6226:  ldy     #$0C
L6228:  lda     ($1F),y
        beq     L6217
        dey
        bne     L6228
        inc     $1E
        jmp     LA217

L6234:  ldy     $1E
        lda     $A26B,y
        sta     $0677,x
        lda     $1E
        jsr     LA26F
        lda     $1E
        cmp     #$04
        bne     L624C
        lda     #$0F
        sta     $067B,x
L624C:  lda     $08
        bne     L626A
        lda     $1E
        sec
        sbc     #$01
        and     #$03
        asl     a
        tay
        lda     $A2C0,y
        sta     $1B
        lda     $A2C1,y
        sta     $1C
        lda     #$00
        sta     $1D
        jmp     LB53F

L626A:  rts

        and     $4B3C
        bcc     L61F6
        ora     $1E85,x
        asl     a
        asl     a
        adc     $1E
        asl     a
        asl     a
        asl     a
        tax
        php
        sei
        lda     L6000
        lda     $754E
        lda     L60B0
        lda     $7542
        lda     $7543
        lda     $7556
        lda     L60B0
        plp
        lda     $1D
        asl     a
        tay
        lda     $A2C8,y
        sta     $02
        lda     $A2C9,y
        sta     $03
        ldy     #$00
L62A3:  lda     L657D,x
        sta     ($02),y
        inx
        iny
        cpy     #$14
        bne     L62B9
        lda     $02
        clc
        adc     #$6C
        sta     $02
        bcc     L62B9
        inc     $03
L62B9:  cpy     #$28
        bcc     L62A3
        ldx     $1D
        rts

        brk
        ora     $01
        ora     $04
        brk
        ora     #$00
        dey
        .byte   $1C
        clv
        .byte   $1C
        sty     $1C,x
        cpy     $1C
        stx     $1D
        lda     $1D
        asl     a
        tay
        lda     $A2CC,y
        sta     $02
        lda     $A2CD,y
        sta     $03
        php
        sei
        lda     L6000
        lda     $7542
        lda     L6080
        lda     $7540
        lda     $7556
        lda     L60B0
        plp
        lda     #$00
        sta     $1E
        lda     #$03
        sta     $1F
L62FD:  lda     $068D,x
        and     #$0F
        sta     $20
        beq     L630A
        lda     #$01
        sta     $1E
L630A:  lda     $1E
        beq     L6337
        lda     $20
        asl     a
        asl     a
        sta     $20
        tay
        lda     L653D,y
        ldy     #$00
        sta     ($02),y
        ldy     $20
        lda     L653E,y
        ldy     #$01
        sta     ($02),y
        ldy     $20
        lda     L653F,y
        ldy     #$80
        sta     ($02),y
        ldy     $20
        lda     L6540,y
        ldy     #$81
        sta     ($02),y
L6337:  lda     $02
        clc
        adc     #$02
        sta     $02
        inx
        inx
        dec     $1F
        bpl     L62FD
        ldx     $1D
        rts

        lda     #$F0
        bit     $0B
        bpl     L634F
        lda     #$00
L634F:  sta     ($1F),y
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
        bpl     L6379
        lda     #$00
L6379:  iny
        sta     ($1F),y
        rts

        lda     #$F0
        bit     $0B
        bpl     L6385
        lda     #$08
L6385:  sta     ($1F),y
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
        bpl     L63AF
        lda     #$08
L63AF:  iny
        sta     ($1F),y
        rts

        txa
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
L63C9:  lda     ($1D),y
        tax
        and     #$F0
        sta     $1B
        beq     L63E1
        txa
        cmp     #$80
        bcs     L63E1
        and     #$0F
        tax
        lda     $A41A,x
        ora     $1B
        sta     ($1D),y
L63E1:  iny
        cpy     #$10
        bcc     L63C9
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
L63FA:  lda     ($1D),y
        tax
        and     #$F0
        sta     $1B
        beq     L6412
        txa
        cmp     #$80
        bcs     L6412
        and     #$0F
        tax
        lda     $A42A,x
        ora     $1B
        sta     ($1D),y
L6412:  iny
        cpy     #$10
        bcc     L63FA
        pla
        tax
        rts

        brk
        ora     ($02,x)
        .byte   $03
        .byte   $03
        asl     $0A01
        php
        ora     $020A
        brk
        ora     $0E0E
        brk
        ora     ($02,x)
        asl     $0505
        asl     $0C
        ora     ($0B,x)
        brk
        .byte   $0B
        .byte   $0C
        .byte   $02
        asl     $A90E
        brk
        sta     $1F
        lda     $20
        and     #$FE
        sta     $20
        bit     $0B
        bpl     L644A
        ldx     #$02
L644A:  lda     $9E86,x
        sta     $9D
        lda     $9E89,x
        sta     $9E
        ldy     #$60
L6456:  lda     ($1F),y
        cmp     #$F1
        bne     L647B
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
L647B:  lda     $9D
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
        bcc     L6491
        inc     $20
L6491:  lda     $20
        lsr     a
        tya
        ror     a
        cmp     #$D0
        bcc     L6456
        rts

        ldy     $08
        cpy     #$F8
        bne     L64BF
        jsr     LD552
        jsr     LC228
        cmp     #$00
        beq     L64AE
        jmp     LA4C0

L64AE:  lda     $0F
        and     #$01
        bne     L64BF
        dec     $066E
        lda     $066E
        bne     L64BF
        jmp     LA4C0

L64BF:  rts

        jmp     LCA62

        jsr     LBCD3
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
L64E2:  stx     $0650
        lda     $0F
        and     #$3F
        bne     L64EE
        jsr     LA52D
L64EE:  ldx     $0650
        lda     $4E,x
        beq     L6527
        lda     $0618
        cmp     $50
        beq     L6515
        sta     $50
        lda     $4E,x
        cmp     #$09
        bcc     L6507
        jsr     LA4C3
L6507:  ldy     #$09
        lda     $4E
        beq     L650F
        sty     $4E
L650F:  lda     $4F
        beq     L6515
        sty     $4F
L6515:  lda     a:$C1
        beq     L6527
        lda     $4E,x
        cmp     #$0A
        bcs     L6527
        txa
        clc
        adc     #$3D
        jsr     LD670
L6527:  inx
        cpx     #$02
        bcc     L64E2
        rts

        ldy     $4E,x
        cpy     #$01
        bcc     L65AC
        dey
        sty     $4E,x
        stx     $064D
        cpy     #$09
        bne     L6540
L653D:  .byte   $20
L653E:  .byte   $C3
L653F:  .byte   $A4
L6540:  ldx     $064D
        lda     $4E,x
        cmp     #$0A
        bcs     L65AC
        cpx     #$00
        bne     L6551
        lda     #$92
        bne     L6553
L6551:  lda     #$C2
L6553:  sta     $02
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
        .byte   $20
        .byte   $70
L656D:  dec     $B5,x
        lsr     $3AD0
        clc
        txa
        adc     #$4A
        jsr     LD670
        jsr     LBCD3
        .byte   $20
L657D:  .byte   $F4
        .byte   $AF
        jsr     LEA15
        lda     $0663,x
        bmi     L658A
        jsr     LE77E
L658A:  lda     $77
        ora     $78
        bne     L65AC
        lda     $4E
        ora     $4F
        bne     L65AC
        lda     $0663
        and     $0664
        bpl     L65AC
        lda     #$00
        sta     $066D
        sta     a:$C2
        sta     a:$C3
        jmp     LA5AD

L65AC:  rts

        lda     $066D
        bne     L65B8
        jsr     LF11B
        clv
        bvc     L65DA
L65B8:  lda     #$20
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
L65DA:  lda     $066D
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
        lda     #$B0
        sta     $05
        txa
        lsr     a
        sta     $1D
        lda     $0663
        bpl     L6624
        cmp     #$80
        beq     L6624
        eor     #$FF
        cmp     $1D
        bne     L6624
        lda     #$E0
        sta     $05
L6624:  lda     $0664
        bpl     L6637
        cmp     #$80
        beq     L6637
        eor     #$FF
        cmp     $1D
        bne     L6637
        lda     #$F0
        sta     $05
L6637:  jsr     LA6A7
        lda     #$00
        sta     $1D
        lda     #$05
        sta     $1E
L6642:  lda     $0979,x
        cmp     #$30
        beq     L664D
        dec     $1D
        bmi     L6657
L664D:  bit     $1D
        bmi     L6657
        cpy     #$12
        bcs     L6657
        lda     #$00
L6657:  sta     ($02),y
        iny
        lda     $05
        sta     ($02),y
        iny
        inx
        dec     $1E
        bpl     L6642
        iny
        iny
        txa
        lsr     a
        sec
        sbc     #$03
        tax
        lda     #$02
        sta     $1E
L6670:  lda     $09D9,x
        sta     ($02),y
        iny
        lda     $05
        sta     ($02),y
        iny
        inx
        dec     $1E
        bpl     L6670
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
        bcc     L669D
        inc     $20
        lda     #$30
L669D:  sta     $1F
        cpx     #$60
        bcs     L66A6
        jmp     LA609

L66A6:  rts

        ldy     #$00
        lda     $20
        cmp     #$30
        bne     L66B1
        lda     #$00
L66B1:  sta     ($02),y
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

        jsr     LA7C9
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
        bcc     L66EC
        sbc     #$0A
        sec
L66EC:  sta     $060F,y
        lda     $060E,y
        adc     #$00
        cmp     #$3A
        bcc     L66FB
        sbc     #$0A
        sec
L66FB:  sta     $060E,y
        lda     $060D,y
        adc     #$00
        cmp     #$3A
        bcc     L670A
        sbc     #$0A
        sec
L670A:  sta     $060D,y
        lda     $060C,y
        adc     #$00
        cmp     #$3A
        bcc     L6718
        lda     #$39
L6718:  sta     $060C,y
        tya
        lsr     a
        tay
        sty     $1B
        lda     #$0F
        jsr     LA7AD
        lda     $0649,x
        cmp     $06AF
        bcc     L6732
        lda     #$0F
        sta     $0615,y
L6732:  lda     $0615,y
        sta     $06B0
        cmp     #$0F
        bcs     L6768
        lda     $0649,x
        clc
        adc     #$01
        cmp     #$78
        bcc     L6748
        lda     #$78
L6748:  sta     $0649,x
        ldy     #$00
L674D:  tya
        jsr     LA7AD
        lda     $0649,x
        cmp     $06AF
        bne     L6763
        sty     $1E
        tya
        ldy     $1B
        sta     $0615,y
        ldy     $1E
L6763:  iny
        cpy     #$10
        bcc     L674D
L6768:  lda     #$16
        jmp     LE659

        ora     ($04,x)
        ora     #$0E
        .byte   $12
        .byte   $1B
        bit     $2C
        and     $3E,x
        .byte   $47
        bvc     L67D3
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
        eor     L6056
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
        lsr     L6158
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
        sta     $064D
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
        lda     $A76D,y
        sta     $06AF
        pla
        tay
        rts

        lda     $069B,x
        beq     L67CF
        rts

L67CF:  txa
        lsr     a
        bcs     L67D7
L67D3:  lda     #$C0
        bne     L67D9
L67D7:  lda     #$D0
L67D9:  sta     $05
        txa
        asl     a
        tay
        lda     $31,y
        cmp     #$30
        bne     L67FA
        lda     $30,y
        cmp     #$30
        beq     L67F7
        sec
        sbc     #$01
        sta     $30,y
        lda     #$39
        sta     $31,y
L67F7:  clv
        bvc     L6800
L67FA:  sec
        sbc     #$01
        sta     $31,y
L6800:  lda     $77,x
        bne     L6805
        rts

L6805:  cpx     #$00
        bne     L680E
        lda     #$E0
        clv
        bvc     L6810
L680E:  lda     #$F0
L6810:  sta     $05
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
        bne     L6863
        lda     $31,y
        cmp     #$36
        bcs     L6863
        sec
        sbc     #$30
        cpx     #$00
        bne     L685B
        sta     $0670
        lda     #$1E
        sta     $0671
        clv
        bvc     L6863
L685B:  sta     $0672
        lda     #$1E
        sta     $0673
L6863:  rts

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
        beq     L68F0
        jmp     LA945

L68F0:  lda     $0B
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

        lda     #$00
        sta     $08
        sta     $44
        sta     $064B
        ldy     $46
        sty     $06A7
        lda     $AB31,y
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
L696B:  sta     $0600,x
        sta     $0606,x
        sta     $060C,x
        sta     $0612,x
        dex
        bpl     L696B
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
        beq     L699D
        ldx     #$00
        jsr     LA9AB
L699D:  lda     $78
        beq     L69A6
        ldx     #$01
        jsr     LA9AB
L69A6:  lda     #$F7
        sta     $08
        rts

        lda     $2F
        cmp     #$03
        bcc     L69D1
        ldy     #$32
        lda     #$0A
        sta     $0649,x
        sta     $79,x
        cpx     #$00
        bne     L69C9
        sty     $0601
        lda     #$02
        sta     $0615
        clv
        bvc     L69D1
L69C9:  sty     $0607
        lda     #$02
        sta     $0617
L69D1:  lda     $2F
        cmp     #$06
        bcc     L69F7
        ldy     #$34
        lda     #$14
        sta     $0649,x
        sta     $79,x
        cpx     #$00
        bne     L69EF
        sty     $0601
        lda     #$04
        sta     $0615
        clv
        bvc     L69F7
L69EF:  sty     $0607
        lda     #$04
        sta     $0617
L69F7:  stx     $064E
        jsr     LB605
        ldx     $064E
        rts

        cpx     #$00
        bne     L6A29
        lda     $0615
        cmp     #$03
        bcc     L6A18
        sec
        sbc     #$02
        cmp     #$08
        bcc     L6A15
        lda     #$08
L6A15:  clv
        bvc     L6A1A
L6A18:  lda     #$00
L6A1A:  sta     $0615
        jsr     LA7AD
        lda     $06AF
        sta     $0649
        clv
        bvc     L6A4A
L6A29:  lda     $0617
        cmp     #$03
        bcc     L6A3C
        sec
        sbc     #$02
        cmp     #$08
        bcc     L6A39
        lda     #$08
L6A39:  clv
        bvc     L6A3E
L6A3C:  lda     #$00
L6A3E:  sta     $0617
        jsr     LA7AD
        lda     $06AF
        sta     $064A
L6A4A:  rts

        lda     $45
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
L6A67:  sta     $00,x
        inx
        cpx     #$AC
        bne     L6A67
        lda     #$01
        sta     $77
        sta     $79
        sta     $7B
        ldx     $0B
        beq     L6A80
        sta     $78
        sta     $7A
        sta     $7C
L6A80:  lda     #$01
        sta     $7F
        lda     $0619
        cmp     #$02
        bcc     L6A8B
L6A8B:  jsr     LB605
        lda     $17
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
        sta     $93
        sta     $94
        sta     $063C
        sta     $063D
        sta     $063F
        sta     $0640
        lda     $08
        bne     L6ACA
        lda     $0B
        cmp     #$01
        bne     L6ACA
        jsr     LAE06
        lda     #$00
        sta     $36
L6ACA:  ldx     #$00
        stx     $29
        stx     $2A
        lda     $08
        bne     L6AD8
        lda     #$F7
        sta     $08
L6AD8:  ldx     #$00
        jsr     LADAD
        ldx     #$01
        jsr     LADAD
        lda     $0B
        beq     L6B00
        lda     $77
        bne     L6AF3
        lda     $4E
        bne     L6AF3
        ldx     #$00
        jsr     LAFF4
L6AF3:  lda     $78
        bne     L6B00
        lda     $4F
        bne     L6B00
        ldx     #$01
        jsr     LAFF4
L6B00:  lda     #$2C
        sta     $02
        lda     #$1D
        sta     $03
        ldy     #$00
        lda     $0657
        cmp     #$30
        beq     L6B19
        sta     ($02),y
        iny
        lda     #$A0
        sta     ($02),y
        iny
L6B19:  lda     $0658
        sta     ($02),y
        iny
        lda     #$A0
        sta     ($02),y
        lda     $78
        bne     L6B30
        lda     $4F
        bne     L6B30
        lda     #$28
        jsr     LD670
L6B30:  rts

        brk
        .byte   $03
        asl     $A5
        .byte   $2F
        clc
        adc     #$01
        cmp     #$1B
        bcc     L6B3F
        lda     #$0F
L6B3F:  sta     $2F
        lda     #$07
        sta     $0670
        sta     $0672
        inc     $0658
        lda     $0658
        cmp     #$3A
        bne     L6B6A
        lda     #$30
        sta     $0658
        inc     $0657
        lda     $0657
        cmp     #$3A
        bne     L6B6A
        lda     #$39
        sta     $0657
        sta     $0658
L6B6A:  inc     $44
        lda     $44
        cmp     #$03
        bcc     L6B91
        lda     #$00
        sta     $44
        inc     $45
        lda     $45
        cmp     #$03
        bcc     L6B82
        lda     #$00
        sta     $45
L6B82:  lda     #$0E
        jsr     LE659
        lda     $45
        clc
        adc     #$03
        sta     $07
        jsr     LABC0
L6B91:  ldx     #$00
        lda     $4E,x
        bne     L6B9A
        jsr     LBCD3
L6B9A:  ldx     #$01
        lda     $4E,x
        bne     L6BA3
        jsr     LBCD3
L6BA3:  lda     $77
        beq     L6BAC
        lda     #$09
        jsr     LD670
L6BAC:  lda     $78
        beq     L6BB5
        lda     #$0A
        clv
        bvc     L6BB7
L6BB5:  lda     #$28
L6BB7:  jsr     LD670
        jsr     LAA8E
        jmp     LB69C

        lda     $45
        asl     a
        jsr     L8818
        ldy     #$00
        jsr     L8952
        lda     #$01
        sta     $80
        lda     $77
        beq     L6BDE
        lda     #$09
        sta     $79
        sta     $7B
        sta     $7F
        jsr     LD670
L6BDE:  lda     $78
        beq     L6BEB
        lda     #$0A
        sta     $7A
        sta     $7C
        clv
        bvc     L6BED
L6BEB:  lda     #$28
L6BED:  jsr     LD670
        lda     #$00
        sta     $A1
        sta     $A2
        sta     $A3
        sta     $A4
        sta     $A5
        sta     $A6
        sta     $A7
        lda     $0663
        bmi     L6C0A
        lda     #$52
        jsr     LD670
L6C0A:  lda     $0664
        bmi     L6C14
        lda     #$53
        jsr     LD670
L6C14:  jsr     LB605
        jsr     LBC16
        rts

        stx     $1B
        jsr     LAC8A
        lda     #$07
        cpx     #$00
        bne     L6C2C
        sta     $0670
        clv
        bvc     L6C2F
L6C2C:  sta     $0672
L6C2F:  ldy     #$05
L6C31:  cpx     #$00
        bne     L6C4C
        lda     #$30
        sta     $0600,y
        cpy     #$04
        bcs     L6C41
        sta     $060C,y
L6C41:  lda     #$00
        sta     $0614
        sta     $0615
        clv
        bvc     L6C60
L6C4C:  lda     #$30
        sta     $0606,y
        cpy     #$04
        bcs     L6C58
        sta     $0610,y
L6C58:  lda     #$00
        sta     $0616
        sta     $0617
L6C60:  dey
        bpl     L6C31
        lda     #$00
        sta     $0649,x
        cpx     #$00
        bne     L6C71
        lda     $78
        clv
        bvc     L6C73
L6C71:  lda     $77
L6C73:  beq     L6C7A
        lda     #$01
        clv
        bvc     L6C7C
L6C7A:  lda     #$00
L6C7C:  sta     $0B
        sta     $0619
        jsr     LA9AB
        jsr     LADAD
        rts

        ora     #$0A
        lda     #$30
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
        bne     L6CE6
        lda     $BA76,x
        tay
        lda     $77,y
        bne     L6CB5
        jsr     LB81C
        clv
        bvc     L6CE6
L6CB5:  tya
        asl     a
        tay
        lda     $30,y
        cmp     #$30
        bne     L6CD2
        lda     $31,y
        cmp     #$35
        bcs     L6CD2
        lda     #$04
        sta     $35,x
        lda     #$4C
        sta     $069F,x
        sta     $064D
L6CD2:  tya
        lsr     a
        tay
        lda     $35,y
        beq     L6CE6
        lda     #$04
        sta     $35,x
        lda     #$4C
        sta     $069F,x
        sta     $064D
L6CE6:  lda     $064D
        bne     L6D47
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
        bne     L6D1C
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
        bvc     L6D30
L6D1C:  sta     $06BC
        lda     $0617
        asl     a
        asl     a
        asl     a
        clc
        adc     $06BC
        tay
        lda     $C028,y
        sta     $06BC
L6D30:  ldx     $1B
        lda     $069B,x
        bne     L6D47
        txa
        tay
        ldx     $BA76,y
        jsr     LA800
        txa
        tay
        ldx     $BA76,y
        jsr     LA7C9
L6D47:  lda     $AC88,x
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
        beq     L6D94
        lda     #$01
        sta     $064E
L6D94:  lda     $064E
        sta     $0619
        sta     $0B
        ldx     $1B
        lda     #$07
        cpx     #$00
        bne     L6DAA
        sta     $0670
        clv
        bvc     L6DAD
L6DAA:  sta     $0672
L6DAD:  jsr     LAFE8
        lda     #$00
        sta     $8D,x
        sta     $8B,x
        sta     $29,x
        lda     $77,x
        beq     L6DC2
        lda     $AC88,x
        jsr     LD670
L6DC2:  cpx     #$00
        bne     L6E06
        lda     #$00
        sta     $1F
        lda     #$02
        sta     $20
        lda     #$1C
        sta     $1D
L6DD2:  lda     $1D
        cmp     #$03
        bcs     L6DDC
        ldx     #$20
        bne     L6DE6
L6DDC:  ldx     $0B
        bmi     L6DE4
        ldx     #$00
        beq     L6DE6
L6DE4:  ldx     #$10
L6DE6:  ldy     #$00
L6DE8:  lda     $AEC3,x
        sta     ($1F),y
        inx
        iny
        cpy     #$10
        bcc     L6DE8
        lda     $1F
        clc
        adc     #$10
        sta     $1F
        bcc     L6DFE
        inc     $20
L6DFE:  dec     $1D
        bne     L6DD2
        ldx     #$00
        beq     L6E44
L6E06:  lda     #$00
        sta     $1F
        lda     #$04
        sta     $20
        lda     #$1C
        sta     $1D
L6E12:  lda     $1D
        cmp     #$03
        bcs     L6E1C
        ldx     #$20
        bne     L6E26
L6E1C:  ldx     $0B
        bmi     L6E24
        ldx     #$00
        beq     L6E26
L6E24:  ldx     #$10
L6E26:  ldy     #$00
L6E28:  lda     $AEC3,x
        sta     ($1F),y
        inx
        iny
        cpy     #$10
        bcc     L6E28
        lda     $1F
        clc
        adc     #$10
        sta     $1F
        bcc     L6E3E
        inc     $20
L6E3E:  dec     $1D
        bne     L6E12
        ldx     #$01
L6E44:  lda     $77,x
        bne     L6E49
        rts

L6E49:  lda     $069B,x
        beq     L6E4F
        rts

L6E4F:  ldy     $2F
        lda     $B0DB,y
        sta     $063B
        beq     L6E5B
        lda     #$01
L6E5B:  sta     $063C,x
        lda     $B100,y
        sta     $063E
        beq     L6E68
        lda     #$01
L6E68:  sta     $063F,x
        lda     $B0BC,y
        sta     $061C
        bne     L6E74
        rts

L6E74:  cmp     #$08
        bcc     L6E7B
        jmp     LAEF3

L6E7B:  sec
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
        php
        sei
        lda     L6000
        lda     $754C
        lda     L6090
        lda     $7541
        lda     $7551
        lda     L6090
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
L6EB5:  ldy     #$00
L6EB7:  lda     ($21),y
        sta     ($1F),y
        iny
        cpy     #$80
        bcc     L6EB7
        .byte   $4C
        .byte   $3A
L6EC2:  ldy     $F0
L6EC4:  beq     *-14
        brk
L6EC7:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L6EC2
        .byte   $F0
L6ED3:  beq     *-14
L6ED5:  brk
L6ED6:  brk
L6ED7:  brk
        brk
L6ED9:  brk
        brk
L6EDB:  brk
        brk
L6EDD:  brk
        brk
L6EDF:  brk
        brk
L6EE1:  beq     L6ED3
L6EE3:  beq     L6ED5
        beq     L6ED7
        beq     L6ED9
        beq     L6EDB
        beq     L6EDD
        beq     L6EDF
        beq     L6EE1
        beq     L6EE3
        sec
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
L6F0D:  lda     #$F1
        sta     ($1F),y
        lda     $1F
        adc     #$10
        sta     $1F
        cmp     #$A0
        bcc     L6F0D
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
L6F35:  ldy     #$00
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
L6F4D:  pla
        asl     a
        pha
        bcc     L6F56
        lda     $5E
        sta     ($1F),y
L6F56:  iny
        tya
        and     #$03
        bne     L6F63
        lda     $1F
        clc
        adc     #$0C
        sta     $1F
L6F63:  tya
        and     #$07
        bne     L6F79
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
L6F79:  cpy     #$18
        bcc     L6F4D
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
        bcc     L6F35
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
        stx     $AA0C
        ldy     $8C0E
        stx     $8C0E
        dey
        asl     $AE8E
        asl     a
        ldx     $0EAA
        .byte   $44
        lsr     $2202
        ldy     $0A
        ldy     $08AA
        dey
        stx     $EA0A
        tax
        asl     $AAAA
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
        ldx     $AA0A
        ldy     $0A
        tax
        nop
        asl     a
        ldy     $AA
        asl     a
        ldy     $44
        asl     $8E24
        lda     #$00
        sta     $05
        lda     $77,x
        beq     L6FF3
        jsr     LAFF4
L6FF3:  rts

        lda     #$00
        sta     $05
        txa
        asl     a
        tay
        lda     $E756,y
        beq     L7039
