; da65 V2.19 - Git 2fa92f9
; Created:    2026-12-25 03:03:16
; Input file: rom\bank3_2.bin
; Page:       1


        .setcpu "6502"

L06E0           := $06E0
L2011           := $2011
L2015           := $2015
L2019           := $2019
L201A           := $201A
L201C           := $201C
L201E           := $201E
L2022           := $2022
L2029           := $2029
L202A           := $202A
L202C           := $202C
L2041           := $2041
L2043           := $2043
L2045           := $2045
L2049           := $2049
L204B           := $204B
L204F           := $204F
L2063           := $2063
L2065           := $2065
L2069           := $2069
L206B           := $206B
L206F           := $206F
L2073           := $2073
L2075           := $2075
L2079           := $2079
L207B           := $207B
L207E           := $207E
L2120           := $2120
L30D0           := $30D0
L4004           := $4004
L402D           := $402D
L4141           := $4141
L4885           := $4885
L4E20           := $4E20
L7000           := $7000
L700F           := $700F
L9A45           := $9A45
LC391           := $C391
LD5C2           := $D5C2
LD670           := $D670
LE29B           := $E29B
LE31D           := $E31D
LE36C           := $E36C
LE428           := $E428
LE585           := $E585
LE629           := $E629
LE659           := $E659
LE6AD           := $E6AD
LE8AC           := $E8AC
LE8CF           := $E8CF
LE90A           := $E90A
LE973           := $E973
LEA24           := $EA24
LEAD0           := $EAD0
LEB28           := $EB28
LEB5C           := $EB5C
LEB6F           := $EB6F
LEB8C           := $EB8C
LEBC0           := $EBC0
LEC45           := $EC45
LEC6E           := $EC6E
LEC96           := $EC96
LED09           := $ED09
LED44           := $ED44
LEE0E           := $EE0E
LEE1B           := $EE1B
LEE23           := $EE23
LEE3B           := $EE3B
LEE7C           := $EE7C
LEECE           := $EECE
LEFA1           := $EFA1
LF010           := $F010
LF02B           := $F02B
LF044           := $F044
LF0ED           := $F0ED
LF1D4           := $F1D4
LF277           := $F277
        ldx     $B7,y
        .byte   $DB
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        .byte   $13
        brk
        brk
        brk
        brk
        brk
L6000:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        cpx     #$A0
        rts

        .byte   $F4
        cpy     $1888
        .byte   $0C
        .byte   $04
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        and     $FF
        brk
        brk
        eor     ($A0,x)
        cpx     #$E9
        .byte   $F7
        .byte   $DB
        brk
L6084:  cpx     $8060
        cpy     #$00
        brk
        .byte   $FF
        brk
        brk
        ora     #$0C
        .byte   $54
L6090:  sta     $DBBE,y
        brk
        brk
        brk
        brk
        brk
        .byte   $1C
        .byte   $92
        .byte   $02
        brk
        brk
        ora     ($06,x)
        .byte   $0B
L60A0:  .byte   $53
        .byte   $B7
        .byte   $DB
        brk
        brk
        brk
        brk
        brk
        .byte   $03
        and     $FF
        .byte   $03
        cpx     #$6D
        bcc     L6084
L60B0:  cmp     $DBFE,y
        brk
        brk
        brk
        brk
        brk
        .byte   $FC
        brk
        cpx     #$00
        brk
        .byte   $42
        .byte   $82
        .byte   $C3
        .byte   $EB
        .byte   $D3
        .byte   $DB
        brk
        brk
        brk
        brk
        brk
        .byte   $E3
        brk
        .byte   $93
        brk
        brk
        asl     a
        .byte   $12
        asl     $5B,x
        .byte   $BB
        .byte   $DB
        brk
        brk
        brk
L60D6:  brk
        brk
        .byte   $17
        and     $E0
        brk
        brk
        eor     $AC
        beq     L60D6
        .byte   $FA
        .byte   $FF
        brk
        brk
        brk
        brk
        brk
        sty     $9325
        brk
        brk
        and     $49
        .byte   $92
        ldx     $B7,y
        .byte   $DB
        brk
        brk
        brk
        brk
        brk
        brk
        lda     $08
        cmp     #$FB
        bne     L6102
        jsr     LC391
L6102:  lda     $08
        cmp     #$EF
        bne     L610B
        jsr     LC391
L610B:  rts

        lda     $0641
        clc
        adc     #$01
        and     #$07
        sta     $0641
        tax
        lda     $E135,x
        sta     $20FB
        lda     $11
        bne     L6134
        lda     $0642
        clc
        adc     #$01
        and     #$07
        sta     $0642
        tax
        lda     $E13D,x
        sta     $20F6
L6134:  rts

        brk
        .byte   $E3
        .byte   $03
        .byte   $FF
        .byte   $1C
        cpx     #$1F
        .byte   $FC
        .byte   $92
        .byte   $B2
        .byte   $D2
        .byte   $F2
        .byte   $F2
        .byte   $D2
        .byte   $B2
        .byte   $92
        ldx     $45
        lda     $E1FD,x
        sta     $0653
        lda     $E200,x
        sta     $0654
        lda     $0670
        beq     L61A9
        ldx     #$00
L615A:  txa
        asl     a
        tay
        lda     $E203,y
        sta     $5A
        lda     $E204,y
        sta     $5B
        cpx     $0670
        bne     L617E
        lda     $0671
        and     #$03
        bne     L6178
        lda     #$FF
        clv
        bvc     L617B
L6178:  lda     $0653
L617B:  clv
        bvc     L6181
L617E:  lda     $0654
L6181:  ldy     #$00
        sta     ($5A),y
        inx
        cpx     #$06
        bne     L615A
        dec     $0671
        lda     $0671
        bne     L61A6
        lda     $0670
        cmp     #$01
        bne     L61A1
        lda     #$64
        sta     $0671
        clv
        bvc     L61A6
L61A1:  lda     #$00
        sta     $0670
L61A6:  clv
        bvc     L61FC
L61A9:  lda     $0672
        beq     L61FC
        ldx     #$00
L61B0:  txa
        asl     a
        tay
        lda     $E20F,y
        sta     $5A
        lda     $E210,y
        sta     $5B
        cpx     $0672
        bne     L61D4
        lda     $0673
        and     #$03
        bne     L61CE
        lda     #$FF
        clv
        bvc     L61D1
L61CE:  lda     $0653
L61D1:  clv
        bvc     L61D7
L61D4:  lda     $0654
L61D7:  ldy     #$00
        sta     ($5A),y
        inx
        cpx     #$06
        bne     L61B0
        dec     $0673
        lda     $0673
        bne     L61FC
        lda     $0672
        cmp     #$01
        bne     L61F7
        lda     #$64
        sta     $0673
        clv
        bvc     L61FC
L61F7:  lda     #$00
        sta     $0672
L61FC:  rts

        .byte   $02
        and     $44
        .byte   $92
        adc     $108D
        jsr     L2011
        .byte   $12
        jsr     L2015
        .byte   $17
        jsr     L2019
        jsr     L2120
        jsr     L2022
        and     $20
        .byte   $27
        jsr     L2029
        lda     $06C6
        beq     L6228
        jsr     LE36C
        lda     #$00
        sta     $06C6
L6228:  lda     $08
        beq     L622D
        rts

L622D:  lda     $2D
        beq     L6232
        rts

L6232:  lda     $43
        beq     L6237
        rts

L6237:  lda     $0B
        cmp     #$01
        beq     L623E
        rts

L623E:  clc
        lda     $069B
        adc     $069C
        beq     L6248
        rts

L6248:  lda     $0F
        and     #$0F
        beq     L624F
        rts

L624F:  lda     #$00
        sta     $069A
        lda     $35
        beq     L625B
        jmp     LE29B

L625B:  lda     $36
        beq     L6262
        jmp     LE29B

L6262:  lda     $30
        cmp     $32
        bcs     L626D
        lda     #$01
        sta     $069A
L626D:  lda     $32
        cmp     $30
        bcs     L6278
        lda     #$02
        sta     $069A
L6278:  lda     $069A
        bne     L6293
        lda     $31
        cmp     $33
        bcs     L6288
        lda     #$01
        sta     $069A
L6288:  lda     $33
        cmp     $31
        bcs     L6293
        lda     #$02
        sta     $069A
L6293:  ldx     $45
        lda     $E200,x
        sta     $0654
        lda     $069A
        cmp     #$00
        bne     L62C0
        ldx     #$00
L62A4:  txa
        asl     a
        tax
        lda     $E2FD,x
        sta     $47
        lda     $E2FE,x
        sta     $48
        lda     $0654
        ldy     #$00
        sta     ($47),y
        txa
        lsr     a
        tax
        inx
        cpx     #$0A
        bcc     L62A4
L62C0:  lda     $069A
        cmp     #$01
        bne     L62DE
        lda     #$80
        sta     $0654
        ldx     #$00
L62CE:  txa
        asl     a
        tax
        lda     $E2FD,x
        sta     $47
        lda     $E2FE,x
        jsr     LE31D
        bcc     L62CE
L62DE:  lda     $069A
        cmp     #$02
        bne     L62FC
        lda     #$02
        sta     $0654
        ldx     #$00
L62EC:  txa
        asl     a
        tax
        lda     $E30D,x
        sta     $47
        lda     $E30E,x
        jsr     LE31D
        bcc     L62EC
L62FC:  rts

        .byte   $1A
        jsr     L202A
        .byte   $1C
        jsr     L201E
        .byte   $1F
        jsr     L202C
        rol     $2F20
        jsr     L201A
        rol     a
        jsr     L202C
        rol     $2F20
        jsr     L201C
        asl     $1F20,x
        jsr     L4885
        txa
        lsr     a
        tax
        cpx     #$02
        bcs     L6330
        lda     $0654
        ldy     #$00
        sta     ($47),y
        clv
        bvc     L6368
L6330:  cpx     #$05
        bcc     L6340
        ldy     $45
        lda     $E200,y
        ldy     #$00
        sta     ($47),y
        clv
        bvc     L6368
L6340:  lda     $0F
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        and     #$03
        clc
        adc     #$02
        sta     $0653
        cpx     $0653
        bne     L635B
        lda     $0654
        sta     $49
        clv
        bvc     L6362
L635B:  ldy     $45
        lda     $E200,y
        sta     $49
L6362:  lda     $49
        ldy     #$00
        sta     ($47),y
L6368:  inx
        cpx     #$08
        rts

        txa
        pha
        ldx     $45
        lda     $E200,x
        sta     $06C2
        ldx     #$00
L6378:  txa
        asl     a
        tax
        lda     $E2FD,x
        sta     $47
        lda     $E2FE,x
        sta     $48
        lda     $06C2
        ldy     #$00
        sta     ($47),y
        txa
        lsr     a
        tax
        inx
        cpx     #$0A
        bcc     L6378
        pla
        tax
        lda     $0F
        and     #$01
        bne     L63D1
        lda     $77
        beq     L63CE
        lda     $E40E
        sta     $5A
        lda     $E40F
        sta     $5B
        lda     $0615
        cmp     #$01
        bcc     L63CE
        ldx     #$00
L63B3:  stx     $47
        lda     $0615
        sec
        sbc     #$01
        tay
        lda     $E404,x
        cpy     $47
        bcs     L63C5
        lda     #$00
L63C5:  ldy     $47
        sta     ($5A),y
        inx
        cpx     #$09
        bcc     L63B3
L63CE:  clv
        bvc     L6403
L63D1:  lda     $78
        beq     L6403
        lda     $0617
        cmp     #$01
        bcc     L6403
        lda     $E410
        sta     $5A
        lda     $E411
        sta     $5B
        ldx     #$00
L63E8:  stx     $47
        lda     $0617
        sec
        sbc     #$01
        tay
        lda     $E404,x
L63F4:  cpy     $47
        bcs     L63FA
        lda     #$00
L63FA:  ldy     $47
        sta     ($5A),y
        inx
        cpx     #$09
        bcc     L63E8
L6403:  rts

        .byte   $03
        .byte   $1F
        .byte   $1C
        .byte   $5C
        .byte   $FC
        sed
        beq     L63F4
        cpx     #$E0
        and     ($20),y
        eor     ($20,x)
        lda     #$00
        sta     $064C
        ldx     #$00
        jsr     LE428
        rts

        lda     #$18
        sta     $064C
        ldx     #$01
        jsr     LE428
        rts

        lda     $0F
        lsr     a
        lsr     a
        and     #$07
        tay
        lda     $E4E0,y
        sta     $49
        ldy     $45
        lda     $E4E8,y
        sta     $4C
        ldy     $45
        lda     $E4EB,y
        sta     $4D
        lda     $77,x
        beq     L648B
        lda     $35,x
        cmp     #$02
        bne     L648B
        inc     $0674
        lda     $0674
        cmp     #$0C
        bcc     L645B
        lda     #$00
        sta     $0674
L645B:  tay
        lda     $E4D4,y
        sta     $47
        ldx     #$00
L6463:  txa
        asl     a
        clc
        adc     $064C
        tay
        lda     $E48C,y
        sta     $5A
        lda     $E48D,y
        sta     $5B
        lda     $4C
        cpx     #$06
        bcc     L647C
        lda     $4D
L647C:  cpx     $47
        bne     L6482
        lda     $49
L6482:  ldy     #$00
        sta     ($5A),y
        inx
        cpx     #$0C
        bcc     L6463
L648B:  rts

        adc     ($20,x)
        .byte   $62
        jsr     L2063
        .byte   $64
        jsr     L2065
        pla
        jsr     L2069
        ror     a
        jsr     L206B
        jmp     (L6E20)

        jsr     L206F
        adc     ($20),y
        .byte   $72
        jsr     L2073
        .byte   $74
        jsr     L2075
        sei
        jsr     L2079
        .byte   $7A
        jsr     L207B
        .byte   $7C
        jsr     L207E
        .byte   $7F
        jsr     L2041
        .byte   $42
        jsr     L2043
        .byte   $44
        jsr     L2045
        pha
        jsr     L2049
        lsr     a
        jsr     L204B
        jmp     L4E20

        jsr     L204F
        ora     $04
        .byte   $03
        .byte   $02
        ora     ($00,x)
        asl     $07
        php
        ora     #$0A
        .byte   $0B
        .byte   $1C
        .byte   $1F
        .byte   $03
        .byte   $E3
        cpx     #$F0
        .byte   $FC
        .byte   $FF
        lsr     a
        sty     $2569
        pha
        eor     #$A5
        php
        cmp     #$FE
        bne     L6569
        lda     $0F
        lsr     a
        lsr     a
        and     #$07
        tay
        lda     $E4E0,y
        sta     $49
        inc     $0674
        lda     $0674
        cmp     #$0C
        bcc     L650F
        lda     #$00
        sta     $0674
L650F:  tay
        lda     $E4D4,y
        sta     $47
        ldx     #$00
L6517:  txa
        asl     a
        tay
        lda     $E48C,y
        sta     $5A
        lda     $E48D,y
        sta     $5B
        lda     $068C
        cmp     #$01
        bne     L6538
        lda     $E4A4,y
        sta     $5A
        lda     $E4A5,y
        sta     $5B
        clv
        bvc     L6549
L6538:  lda     $068C
        cmp     #$02
        bne     L6549
        lda     $E4BC,y
        sta     $5A
        lda     $E4BD,y
        sta     $5B
L6549:  lda     $E4E8
        cpx     #$06
        bcc     L6553
        lda     $E4EB
L6553:  ldy     $46
        cpy     $068C
        bne     L6560
        cpx     $47
        bne     L6560
        lda     $49
L6560:  ldy     #$00
        sta     ($5A),y
        inx
        cpx     #$0C
        bcc     L6517
L6569:  lda     $46
        sta     $068C
        rts

        lda     #$00
        sta     $064C
        ldx     #$00
        jsr     LE585
        rts

        lda     #$18
        sta     $064C
        ldx     #$01
        jsr     LE585
        rts

        lda     $0F
        lsr     a
        lsr     a
        and     #$07
        tay
        lda     $E4E0,y
        sta     $49
        ldy     $45
        lda     $E4E8,y
        sta     $4C
        ldy     $45
        lda     $E4EB,y
        sta     $4D
        lda     $77
        beq     L661C
        lda     #$00
        sta     $4A
        sta     $4B
        lda     $43
        beq     L65B3
        lda     #$01
        sta     $4A
        sta     $4B
L65B3:  lda     $067B,x
        beq     L65BB
        dec     $067B,x
L65BB:  lda     $067B,x
        beq     L65C4
        lda     #$01
        sta     $4B
L65C4:  lda     $067B,x
        cmp     #$01
        bne     L65CF
        lda     #$01
        sta     $4A
L65CF:  lda     $35,x
        cmp     #$04
        bcc     L65DB
        lda     #$01
        sta     $4A
        sta     $4B
L65DB:  lda     $35,x
        cmp     #$03
        bne     L65E3
        sta     $4B
L65E3:  lda     $4B
        beq     L661C
        inc     $0675,x
        lda     $0675,x
        cmp     #$06
        bcc     L65F6
        lda     #$00
        sta     $0675,x
L65F6:  asl     a
        tay
        lda     $E61D,y
        sta     $47
        lda     $E61E,y
        sta     $48
        ldx     #$00
L6604:  txa
        asl     a
        clc
        adc     $064C
        tay
        lda     $E48C,y
        sta     $5A
        lda     $E48D,y
        sta     $5B
        jsr     LE629
        cpx     #$0C
        bcc     L6604
L661C:  rts

        ora     $0B
        .byte   $04
        asl     a
        .byte   $03
        ora     #$02
        php
        ora     ($07,x)
        brk
        asl     $A5
        jmp     L06E0

        bcc     L6631
        lda     $4D
L6631:  ldy     $4A
        cpy     #$00
        bne     L6643
        cpx     $47
        bne     L663D
        lda     $49
L663D:  cpx     $48
        bne     L6643
        lda     $49
L6643:  ldy     #$00
        sta     ($5A),y
        inx
        rts

        pha
        jsr     LD5C2
        pla
        jmp     L402D

        pha
        jsr     LD5C2
        pla
        jmp     L4004

        pha
        jsr     LD5C2
        pla
        jmp     L4141

        sei
        cld
        ldx     #$FF
        txs
        inx
        lda     L6000
        lda     $754F
        lda     L6090
        lda     $7541
        lda     $7543
        lda     $7552
        lda     L6090
        ldy     #$18
        lda     #$30
L6680:  sta     $0600,y
        dey
        bpl     L6680
        lda     #$20
        sta     $065B
        sta     $065C
        sta     $065D
        sta     $065E
        sta     $065F
        sta     $0660
        sta     $0661
        sta     $0662
        inx
        stx     $17
        jsr     LEECE
        jsr     LE6AD
        cli
        jmp     L9A45

        ldy     #$00
L66AF:  lda     $0979,y
        cmp     #$30
        bcc     L66F9
        cmp     #$3A
        bcs     L66F9
        iny
        cpy     #$24
        bcc     L66AF
        ldy     #$00
L66C1:  lda     $0979,y
        cmp     #$30
        bne     L66D6
        lda     $097A,y
        cmp     #$30
        bne     L66D6
        lda     $097B,y
        cmp     #$37
        bcc     L66F9
L66D6:  tya
        clc
        adc     #$06
        tay
        cpy     #$24
        bcc     L66C1
        ldy     #$00
L66E1:  lda     $09D9,y
        cmp     #$20
        beq     L66F0
        cmp     #$41
        bcc     L66F9
        cmp     #$5B
        bcs     L66F9
L66F0:  iny
        cpy     #$12
        bcc     L66E1
        ldy     #$24
        bne     L6700
L66F9:  lda     #$01
        jsr     LF1D4
        ldy     #$00
L6700:  sty     $1D
        ldx     $1D
        lda     #$03
        sta     $1B
L6708:  lda     $F2FA,y
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        ora     #$30
        sta     $0979,x
        inx
        lda     $F2FA,y
        and     #$0F
        ora     #$30
        sta     $0979,x
        inx
        iny
        dec     $1B
        bne     L6708
        lda     $1D
        lsr     a
        tax
        lda     $F2FA,y
        sta     $09D9,x
        iny
        inx
        lda     $F2FA,y
        sta     $09D9,x
        iny
        inx
        lda     $F2FA,y
        sta     $09D9,x
        iny
        inx
        cpy     #$60
        bcc     L6700
        lda     #$80
        sta     $0663
        sta     $0664
        rts

        .byte   $82
        ora     ($B6),y
        ora     ($88),y
        .byte   $12
        clv
        .byte   $12
        .byte   $02
        ora     $1102
        .byte   $14
        asl     a
        .byte   $14
        asl     a
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        bpl     L6790
        rti

        clc
        bpl     L6798
        rti

        .byte   $1C
        stx     $1B
        txa
        asl     a
        asl     a
        tay
        lda     $065B,y
        ora     $065C,y
        ora     $065D,y
        beq     L6793
        .byte   $C9
L6790:  jsr     L30D0
L6793:  lda     $280A
        and     #$3C
L6798:  tax
        php
        sei
        lda     L6000
        lda     $754F
        lda     L60B0
        lda     $7540
        lda     $7542
        lda     $7554
        lda     L60A0
        plp
        lda     $765C,x
        sta     $065B,y
        lda     $765D,x
        sta     $065C,y
        lda     $765E,x
        sta     $065D,y
        ldx     $1B
        lda     #$01
        sta     $0665,x
        lda     #$00
        sta     $0667,x
        sta     $0669,x
        lda     #$50
        sta     $066B,x
        txa
        clc
        adc     #$52
        jsr     LD670
        lda     #$0D
        jsr     LE659
        rts

        stx     $1B
        lda     $066B,x
        beq     L67F5
        ldy     $12
        bne     L67F5
        dec     $066B,x
        jsr     LE90A
L67F5:  lda     $0669,x
        cmp     #$03
        bcs     L6801
        lda     $066B,x
        bne     L6804
L6801:  jmp     LE973

L6804:  txa
        asl     a
        asl     a
        adc     $0669,x
        tay
        lda     $29,x
        and     #$01
        beq     L682D
        lda     $065B,y
        cmp     #$3F
        beq     L681D
        inc     $0669,x
        bne     L682A
L681D:  lda     $0669,x
        beq     L682A
        lda     #$20
        sta     $065B,y
        dec     $0669,x
L682A:  clv
        bvc     L6879
L682D:  lda     $29,x
        and     #$0C
        beq     L684A
        lda     #$00
        sta     $0667,x
        lda     $29,x
        and     #$04
        beq     L6844
        jmp     LE8AC

        clv
        bvc     L6847
L6844:  jmp     LE8CF

L6847:  clv
        bvc     L6879
L684A:  lda     $27,x
        and     #$0E
        beq     L6874
        lda     $0667,x
        clc
        adc     #$01
        sta     $0667,x
        cmp     #$0C
        bcc     L6871
        lda     #$00
        sta     $0667,x
        lda     $27,x
        and     #$04
        beq     L686E
        jmp     LE8AC

        clv
        bvc     L6871
L686E:  jmp     LE8CF

L6871:  clv
        bvc     L6879
L6874:  lda     #$00
        sta     $0667,x
L6879:  lda     $0669,x
        sta     $1C
        txa
        asl     a
        tay
        lda     $E776,y
        sta     $02
        lda     $E777,y
        sta     $03
        tya
        asl     a
        tax
        ldy     #$00
L6890:  lda     $065B,x
        sta     ($02),y
        inc     $02
        cpy     $1C
        bne     L689F
        lda     #$80
        bne     L68A1
L689F:  lda     #$90
L68A1:  sta     ($02),y
        inx
        iny
        cpy     #$03
        bcc     L6890
        ldx     $1B
        rts

        lda     $065B,y
        cmp     #$5A
        bcc     L68B7
        lda     #$3F
        bne     L68CA
L68B7:  cmp     #$3F
        bne     L68BF
        lda     #$20
        bne     L68CA
L68BF:  cmp     #$20
        bne     L68C7
        lda     #$41
        bne     L68CA
L68C7:  clc
        adc     #$01
L68CA:  sta     $065B,y
        bne     L68F0
        lda     $065B,y
        cmp     #$41
        bne     L68DA
        lda     #$20
        bne     L68ED
L68DA:  cmp     #$20
        bne     L68E2
        lda     #$3F
        bne     L68ED
L68E2:  cmp     #$3F
        bne     L68EA
        lda     #$5A
        bne     L68ED
L68EA:  sec
        sbc     #$01
L68ED:  sta     $065B,y
L68F0:  ldx     $1B
        lda     $0665,x
        beq     L6905
        lda     #$00
        sta     $0665,x
        lda     $066B,x
        clc
        adc     #$A0
        sta     $066B,x
L6905:  lda     #$15
        jmp     LE659

        cpx     #$00
        bne     L6912
        lda     #$C0
        bne     L6914
L6912:  lda     #$D0
L6914:  sta     $05
        txa
        asl     a
        tay
        lda     $E77A,y
        sta     $02
        lda     $E77B,y
        sta     $03
        ldy     #$00
        lda     $066B,x
        lsr     a
        lsr     a
        lsr     a
        cmp     #$1E
        bcc     L6938
        lda     #$33
        sta     ($02),y
        lda     #$1E
        clv
        bvc     L6958
L6938:  cmp     #$14
        bcc     L6945
        lda     #$32
        sta     ($02),y
        lda     #$14
        clv
        bvc     L6958
L6945:  cmp     #$0A
        bcc     L6952
        lda     #$31
        sta     ($02),y
        lda     #$0A
        clv
        bvc     L6958
L6952:  lda     #$20
        sta     ($02),y
        lda     #$00
L6958:  sta     $1F
        iny
        lda     $05
        sta     ($02),y
        iny
        lda     $066B,x
        lsr     a
        lsr     a
        lsr     a
        sec
        sbc     $1F
        ora     #$30
        sta     ($02),y
        iny
        lda     $05
        sta     ($02),y
        rts

        jsr     LEAD0
        lda     $0663,x
        bpl     L697C
        rts

L697C:  tay
        txa
        asl     a
        asl     a
        tax
        lda     $065B,x
        cmp     #$3F
        bne     L698D
        lda     #$20
        sta     $065B,x
L698D:  sta     $09D9,y
        sta     $0803
        lda     $065C,x
        cmp     #$3F
        bne     L699F
        lda     #$20
        sta     $065C,x
L699F:  sta     $09DA,y
        sta     $0804
        lda     $065D,x
        cmp     #$3F
        bne     L69B1
        lda     #$20
        sta     $065D,x
L69B1:  sta     $09DB,y
        sta     $0805
        txa
        lsr     a
        lsr     a
        tay
        lda     $0663,y
        eor     #$FF
        sta     $0663,y
        eor     #$FF
        cmp     #$24
        bcs     L69F1
        txa
        sta     $1B
        lsr     a
        adc     $1B
        tax
        ldy     #$00
L69D2:  lda     $0600,x
        asl     a
        asl     a
        asl     a
        asl     a
        sta     $1C
        lda     $0601,x
        and     #$0F
        ora     $1C
        sta     $0800,y
        iny
        inx
        inx
        cpy     #$03
        bcc     L69D2
        jsr     LEFA1
        ldx     $1B
L69F1:  txa
        lsr     a
        lsr     a
        tax
        eor     #$01
        tay
        lda     $0663,y
        bpl     L6A14
        cmp     #$80
        beq     L6A14
        cmp     $0663,x
        beq     L6A08
        bcs     L6A14
L6A08:  sec
        sbc     #$03
        cmp     #$A5
        bcs     L6A11
        lda     #$80
L6A11:  sta     $0663,y
L6A14:  rts

        bit     $0B
        bpl     L6A24
        txa
        eor     #$01
        tax
        jsr     LEA24
        txa
        eor     #$01
        tax
L6A24:  stx     $1B
        txa
        asl     a
        adc     $1B
        asl     a
        tay
        lda     $0619
        cmp     #$03
        bcc     L6A3E
        tya
        beq     L6A3E
        ldx     $1B
        lda     #$80
        sta     $0663,x
        rts

L6A3E:  ldx     #$5A
L6A40:  lda     $0605,y
        cmp     $097E,x
        lda     $0604,y
        sbc     $097D,x
        lda     $0603,y
        sbc     $097C,x
        lda     $0602,y
        sbc     $097B,x
        lda     $0601,y
        sbc     $097A,x
        lda     $0600,y
        sbc     $0979,x
        bcc     L6A6C
        txa
        sbc     #$06
        tax
        bcs     L6A40
L6A6C:  txa
        clc
        adc     #$06
        cmp     #$60
        beq     L6AC8
        sta     $1C
        ldx     #$5A
        cpx     $1C
        beq     L6A9C
L6A7C:  dex
        lda     $0979,x
        sta     $097F,x
        cpx     $1C
        bne     L6A7C
        lda     $1C
        lsr     a
        sta     $1C
        ldx     #$2D
L6A8E:  dex
        lda     $09D9,x
        sta     $09DC,x
        cpx     $1C
        bne     L6A8E
        txa
        asl     a
        tax
L6A9C:  lda     $0605,y
        sta     $097E,x
        lda     $0604,y
        sta     $097D,x
        lda     $0603,y
        sta     $097C,x
        lda     $0602,y
        sta     $097B,x
        lda     $0601,y
        sta     $097A,x
        lda     $0600,y
        sta     $0979,x
        txa
        lsr     a
        ldx     $1B
        sta     $0663,x
        rts

L6AC8:  ldx     $1B
        lda     #$80
        sta     $0663,x
        rts

        stx     $1B
        txa
        asl     a
        adc     $1B
        asl     a
        tay
        ldx     #$5A
L6ADA:  lda     $0605,y
        cmp     $097E,x
        lda     $0604,y
        sbc     $097D,x
        lda     $0603,y
        sbc     $097C,x
        lda     $0602,y
        sbc     $097B,x
        lda     $0601,y
        sbc     $097A,x
        lda     $0600,y
        sbc     $0979,x
        bcc     L6B06
        txa
        sbc     #$06
        tax
        bcs     L6ADA
L6B06:  txa
        clc
        adc     #$06
        cmp     #$60
        beq     L6B15
        ldx     $1B
        lsr     a
        sta     $0663,x
        rts

L6B15:  ldx     $1B
        lda     #$80
        sta     $0663,x
        rts

        jsr     LEB28
        jsr     LEB8C
        clc
        rts

        brk
        .byte   $80
        ora     $C6
        rts

        bne     L6B5B
        lda     #$FA
        sta     $60
        lda     $08
        bne     L6B42
        ldx     #$00
L6B36:  lda     $77,x
        beq     L6B3D
        jsr     LEB5C
L6B3D:  inx
        cpx     #$02
        bne     L6B36
L6B42:  ldx     #$00
        lda     $08
        bne     L6B58
        lda     $77
        ora     $78
        beq     L6B58
        ldx     #$04
        lda     $77
        and     $78
        beq     L6B58
        ldx     #$08
L6B58:  jsr     LEB6F
L6B5B:  rts

        clc
        lda     $06C7,x
        adc     #$01
        cmp     #$3C
        bcc     L6B6B
        inc     $06C9,x
        lda     #$00
L6B6B:  sta     $06C7,x
        rts

        lda     $06CE,x
        clc
        adc     #$01
        cmp     #$3C
        bcc     L6B88
        inc     $06CD,x
        bne     L6B86
        inc     $06CC,x
        bne     L6B86
        inc     $06CB,x
L6B86:  lda     #$00
L6B88:  sta     $06CE,x
        rts

        lda     $0643
        beq     L6B96
        dec     $0643
        bne     L6BBF
L6B96:  jsr     LEBC0
        bcs     L6BBA
        ldx     $55
        cpx     $54
        beq     L6BBA
        lda     $0820,x
        inx
        pha
        lda     $0820,x
        inx
        tay
        pla
        sta     $3400
        sta     $25E0,y
        cpx     #$28
        bcc     L6BB8
        ldx     #$00
L6BB8:  stx     $55
L6BBA:  lda     #$04
        sta     $0643
L6BBF:  rts

        ldy     $6E
        cpy     #$FF
        beq     L6BFC
        lda     $08FB,y
        cmp     ($72),y
        beq     L6BE7
        inc     $6F
        lda     $6F
        cmp     #$0A
        bcc     L6BF2
        ldx     $70
        lda     $0884,x
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        sta     $74
        lda     #$FF
        sta     $0884,x
        bne     L6C1F
L6BE7:  dey
        sty     $6E
        cpy     #$FF
        beq     L6BFC
        lda     #$00
        sta     $6F
L6BF2:  lda     $08FB,y
        sta     $3400
        sta     ($72),y
        sec
        rts

L6BFC:  ldx     $6D
        cpx     $6C
        bne     L6C04
        clc
        rts

L6C04:  lda     $090B,x
        sta     $74
        jsr     LEC96
        lda     #$0F
        sta     $6E
        lda     #$00
        sta     $6F
        ldx     $6D
        inx
        cpx     #$09
        bcc     L6C1D
        ldx     #$00
L6C1D:  stx     $6D
L6C1F:  jsr     LEE3B
        cpx     #$FF
        beq     L6C45
        ldy     $74
        lda     $0884,x
        and     #$0F
        sta     $69
        lda     $08A2,y
        sec
        sbc     $69
        bcs     L6C3E
        lda     $08A2,y
        ora     #$10
        sbc     $69
L6C3E:  cmp     #$06
        bcc     L6C45
        jmp     LEC6E

L6C45:  ldy     $71
        lda     $0884,y
        cmp     #$FF
        beq     L6C67
        and     #$0F
        sta     $69
        lda     $0884,y
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        tax
        lda     $08A2,x
        cmp     $69
        bne     L6C67
        jsr     LEE0E
        jmp     LEC45

L6C67:  tya
        pha
        jsr     LEE0E
        pla
        tax
        ldy     $ED03
        lda     $08FB,y
        sta     $0884,x
        txa
        sta     $70
        jsr     LEE23
        ldy     $74
        lda     $08A2,y
        clc
        adc     #$01
        and     #$0F
        sta     $08A2,y
        ldy     $6E
        lda     $08FB,y
        sta     $3400
        sta     ($72),y
        sec
        rts

        stx     $67
        lda     #$00
        sta     $08FB
        sta     $08FC
        sta     $08FD
        sta     $08FF
        sta     $0903
        ldy     $74
        tya
        asl     a
        asl     a
        asl     a
        asl     a
        sta     $68
        lda     $08A2,y
        clc
        adc     #$01
        and     #$0F
        ora     $68
        ldx     $ED03
        sta     $08FB,x
        jsr     LED09
        lda     $67
        jsr     LEE1B
        tay
        ldx     #$00
L6CCD:  lda     $ECF9,x
        stx     $67
        tax
        lda     $0914,y
        sta     $08FB,x
        jsr     LED09
        ldx     $67
        iny
        inx
        cpx     #$0A
        bne     L6CCD
        lda     $08FB
        eor     $08FC
        eor     $08FD
        eor     $08FF
        eor     $0903
        eor     #$FF
        sta     $08FB
        rts

        .byte   $03
        ora     $06
        .byte   $07
        ora     #$0A
        .byte   $0B
        .byte   $0C
        ora     $0F0E
        brk
        ora     ($02,x)
        .byte   $04
        php
        pha
        stx     $68
        lsr     $68
        bcc     L6D18
        pla
        pha
        eor     $08FC
        sta     $08FC
L6D18:  lsr     $68
        bcc     L6D24
        pla
        pha
        eor     $08FD
        sta     $08FD
L6D24:  lsr     $68
        bcc     L6D30
        pla
        pha
        eor     $08FF
        sta     $08FF
L6D30:  lsr     $68
        bcc     L6D3C
        pla
        pha
        eor     $0903
        sta     $0903
L6D3C:  pla
        eor     $08FB
        sta     $08FB
        rts

        txa
        pha
        jsr     LEE23
        ldy     #$00
L6D4B:  lda     ($72),y
        sta     $08FB,y
        iny
        cpy     #$10
        bne     L6D4B
        lda     $08FB
        eor     #$FF
        eor     $08FC
        eor     $08FD
        eor     $08FF
        eor     $0903
        sta     $08FB
        ldy     #$00
L6D6B:  lda     $ECF9,y
        tax
        lda     $08FB,x
        sta     $096E,y
        jsr     LED09
        iny
        cpy     #$0B
        bne     L6D6B
        lda     $08FB
        ora     $08FC
        ora     $08FD
        ora     $08FF
        ora     $0903
        beq     L6DEA
        lda     $08FB
        beq     L6DF7
        lda     #$01
        sta     $68
L6D97:  lda     #$00
        sta     $67
        lda     $0903
        and     $68
        beq     L6DA8
        lda     #$08
        ora     $67
        sta     $67
L6DA8:  lda     $08FF
        and     $68
        beq     L6DB5
        lda     #$04
        ora     $67
        sta     $67
L6DB5:  lda     $08FD
        and     $68
        beq     L6DC2
        lda     #$02
        ora     $67
        sta     $67
L6DC2:  lda     $08FC
        and     $68
        beq     L6DCF
        lda     #$01
        ora     $67
        sta     $67
L6DCF:  lda     $08FB
        and     $68
        beq     L6DE6
        ldx     $67
        lda     $EDFE,x
        bmi     L6DF3
        tax
        lda     $096E,x
        eor     $68
        sta     $096E,x
L6DE6:  asl     $68
        bcc     L6D97
L6DEA:  pla
        tax
        lda     $0978
        sta     $0884,x
        rts

L6DF3:  lda     $67
        beq     L6DE6
L6DF7:  lda     #$FF
        sta     $0978
        bne     L6DEA
        .byte   $FF
        inc     a:$FD,x
        .byte   $FC
        ora     ($02,x)
        .byte   $03
        .byte   $FB
        .byte   $04
        ora     $06
        .byte   $07
        php
        ora     #$0A
        inc     $71
        lda     $71
        cmp     #$1E
        bcc     L6E1A
        lda     #$00
        sta     $71
L6E1A:  rts

        asl     a
        sta     $6A
        asl     a
        asl     a
L6E20:  adc     $6A
        rts

        ldx     #$00
        stx     $6A
        asl     a
        asl     a
        asl     a
        rol     $6A
        asl     a
        rol     $6A
        clc
        adc     #$00
        sta     $72
        lda     $6A
        adc     #$24
        sta     $73
        rts

        ldx     #$1D
        lda     #$FF
        sta     $69
L6E41:  lda     $0884,x
        cmp     #$FF
        beq     L6E76
        sta     $68
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        cmp     $74
        bne     L6E76
        ldy     $69
        cpy     #$FF
        beq     L6E74
        lda     $68
        and     #$0F
        sta     $68
        lda     $0884,y
        and     #$0F
        sec
        sbc     $68
        bcs     L6E70
        eor     #$FF
        cmp     #$08
        bcs     L6E74
        bcc     L6E76
L6E70:  cmp     #$08
        bcs     L6E76
L6E74:  stx     $69
L6E76:  dex
        bpl     L6E41
        ldx     $69
        rts

        sta     $66
        txa
        pha
        tya
        pha
        ldx     $6D
        cpx     $6C
        beq     L6E9E
L6E88:  lda     $090B,x
        cmp     $66
        bne     L6E93
        cpx     $6D
        bne     L6EAE
L6E93:  inx
        cpx     #$09
        bcc     L6E9A
        ldx     #$00
L6E9A:  cpx     $6C
        bne     L6E88
L6E9E:  lda     $66
        sta     $090B,x
        txa
        inx
        cpx     #$09
        bcc     L6EAB
        ldx     #$00
L6EAB:  stx     $6C
        tax
L6EAE:  lda     $66
        jsr     LEE1B
        tay
        txa
        jsr     LEE1B
        tax
        lda     #$09
        sta     $66
L6EBD:  lda     $08AA,y
        sta     $0914,x
        inx
        iny
        dec     $66
        bpl     L6EBD
        pla
        tay
        pla
        tax
        rts

        ldx     #$1F
L6ED0:  lda     $25DF,x
        sta     $0847,x
        dex
        bne     L6ED0
        jsr     LF044
        lda     #$FF
        sta     $6E
        ldx     #$08
L6EE2:  sta     $08A2,x
        dex
        bpl     L6EE2
        ldx     #$4F
        lda     #$00
L6EEC:  sta     $08AA,x
        dex
        bpl     L6EEC
        lda     $EB25
        sta     $08BC
        lda     $EB26
        sta     $08BA
        lda     $EB27
        sta     $08BB
        lda     #$00
        tax
        sta     $6C
        sta     $6D
        sta     $6F
        sta     $71
L6F0F:  jsr     LED44
        cmp     #$FF
        beq     L6F5A
        sta     $67
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        sta     $68
        tay
        lda     $67
        and     #$0F
        sta     $67
        lda     $08A2,y
        cmp     #$FF
        beq     L6F3D
        sec
        sbc     $67
        bcs     L6F39
        eor     #$FF
        cmp     #$08
        bcs     L6F5A
        bcc     L6F3D
L6F39:  cmp     #$08
        bcc     L6F5A
L6F3D:  lda     $67
        sta     $08A2,y
        stx     $67
        lda     $68
        jsr     LEE1B
        tax
        ldy     #$00
L6F4C:  lda     $096E,y
        sta     $08AA,x
        iny
        inx
        cpy     #$0A
        bne     L6F4C
        ldx     $67
L6F5A:  inx
        cpx     #$1E
        bne     L6F0F
        ldy     #$00
        ldx     #$14
L6F63:  lda     $08AA,x
        sta     $06CB,y
        inx
        iny
        lda     $08AA,x
        sta     $06CB,y
        inx
        iny
        lda     $08AA,x
        sta     $06CB,y
        inx
        iny
        lda     #$00
        sta     $06CB,y
        iny
        cpy     #$0C
        bcc     L6F63
        lda     #$00
        sta     $54
        sta     $55
        lda     $08BA
        bpl     L6FA0
        lda     $08B8
        ora     $08B9
        bne     L6FA0
        jsr     LF277
        lda     #$01
        jsr     LEE7C
L6FA0:  rts

        lda     $0803
        jsr     LF0ED
        sta     $0803
        lda     $0804
        jsr     LF0ED
        asl     a
        asl     a
        asl     a
        asl     a
        rol     $0803
        asl     a
        rol     $0803
        sta     $0804
        lda     $0805
        jsr     LF0ED
        ora     $0804
        sta     $0804
        lda     #$00
        sta     $61
        ldy     #$19
L6FD0:  sty     $62
        ldx     $61
        jsr     LF010
        bcs     L6FDD
        lda     $62
        sta     $61
L6FDD:  lda     $62
        sec
        sbc     #$05
        tay
        bpl     L6FD0
        ldx     $61
        jsr     LF02B
        bcc     L700F
        lda     $08B9
        bne     L7000
        lda     #$C8
        cmp     $08B8
        bcc     L7000
        sta     $08B8
        lda     #$01
        jsr     LEE7C
