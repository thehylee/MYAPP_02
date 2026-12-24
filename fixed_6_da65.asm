; da65 V2.19 - Git 2fa92f9
; Created:    2026-12-25 03:03:16
; Input file: rom\fixed_6.bin
; Page:       1


        .setcpu "6502"

L00A9           := $00A9
L2011           := $2011
L2015           := $2015
L2019           := $2019
L201E           := $201E
L2021           := $2021
L2025           := $2025
L2029           := $2029
L202A           := $202A
L202C           := $202C
L202F           := $202F
L2041           := $2041
L2043           := $2043
L2045           := $2045
L2049           := $2049
L204B           := $204B
L204F           := $204F
L2062           := $2062
L2064           := $2064
L2069           := $2069
L206B           := $206B
L206F           := $206F
L2073           := $2073
L2075           := $2075
L2079           := $2079
L207B           := $207B
L207E           := $207E
L30D0           := $30D0
L4004           := $4004
L402D           := $402D
L4141           := $4141
L4E20           := $4E20
L6E20           := $6E20
L9A45           := $9A45
LC391           := $C391
LD5C2           := $D5C2
LD670           := $D670
LF000           := $F000
LF00F           := $F00F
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
LE084:  cpx     $8060
        cpy     #$00
        brk
        .byte   $FF
        brk
        brk
        ora     #$0C
        .byte   $54
        sta     $DBBE,y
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
        .byte   $53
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
        bcc     LE084
        cmp     $DBFE,y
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
LE0D6:  brk
        brk
        .byte   $17
        and     $E0
        brk
        brk
        eor     $AC
        beq     LE0D6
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
        bne     LE102
        jsr     LC391
LE102:  lda     $08
        cmp     #$EF
        bne     LE10B
        jsr     LC391
LE10B:  rts

        lda     $0641
        clc
        adc     #$01
        and     #$07
        sta     $0641
        tax
        lda     LE135,x
        sta     $20FB
        lda     $11
        bne     LE134
        lda     $0642
        clc
        adc     #$01
        and     #$07
        sta     $0642
        tax
        lda     LE13D,x
        sta     $20F6
LE134:  rts

LE135:  brk
        .byte   $E3
        .byte   $03
        .byte   $FF
        .byte   $1C
        cpx     #$1F
        .byte   $FC
LE13D:  .byte   $92
        .byte   $B2
        .byte   $D2
        .byte   $F2
        .byte   $F2
        .byte   $D2
        .byte   $B2
        .byte   $92
        ldx     $45
        lda     LE1FD,x
        sta     $0653
        lda     LE200,x
        sta     $0654
        lda     $0670
        beq     LE1A9
        ldx     #$00
LE15A:  txa
        asl     a
        tay
        lda     LE203,y
        sta     $5A
        lda     LE204,y
        sta     $5B
        cpx     $0670
        bne     LE17E
        lda     $0671
        and     #$03
        bne     LE178
        lda     #$FF
        clv
        bvc     LE17B
LE178:  lda     $0653
LE17B:  clv
        bvc     LE181
LE17E:  lda     $0654
LE181:  ldy     #$00
        sta     ($5A),y
        inx
        cpx     #$06
        bne     LE15A
        dec     $0671
        lda     $0671
        bne     LE1A6
        lda     $0670
        cmp     #$01
        bne     LE1A1
        lda     #$64
        sta     $0671
        clv
        bvc     LE1A6
LE1A1:  lda     #$00
        sta     $0670
LE1A6:  clv
        bvc     LE1FC
LE1A9:  lda     $0672
        beq     LE1FC
        ldx     #$00
LE1B0:  txa
        asl     a
        tay
        lda     LE20F,y
        sta     $5A
        lda     LE210,y
        sta     $5B
        cpx     $0672
        bne     LE1D4
        lda     $0673
        and     #$03
        bne     LE1CE
        lda     #$FF
        clv
        bvc     LE1D1
LE1CE:  lda     $0653
LE1D1:  clv
        bvc     LE1D7
LE1D4:  lda     $0654
LE1D7:  ldy     #$00
        sta     ($5A),y
        inx
        cpx     #$06
        bne     LE1B0
        dec     $0673
        lda     $0673
        bne     LE1FC
        lda     $0672
        cmp     #$01
        bne     LE1F7
        lda     #$64
        sta     $0673
        clv
        bvc     LE1FC
LE1F7:  lda     #$00
        sta     $0672
LE1FC:  rts

LE1FD:  .byte   $02
        and     $44
LE200:  .byte   $92
        .byte   $6D
        .byte   $8D
LE203:  .byte   $10
LE204:  jsr     L2011
        .byte   $12
        jsr     L2015
        .byte   $17
        jsr     L2019
LE20F:  .byte   $20
LE210:  jsr     L2021
        .byte   $22
        jsr     L2025
        .byte   $27
        jsr     L2029
        lda     $06C6
        beq     LE228
        jsr     LE36C
        lda     #$00
        sta     $06C6
LE228:  lda     $08
        beq     LE22D
        rts

LE22D:  lda     $2D
        beq     LE232
        rts

LE232:  lda     $43
        beq     LE237
        rts

LE237:  lda     $0B
        cmp     #$01
        beq     LE23E
        rts

LE23E:  clc
        lda     $069B
        adc     $069C
        beq     LE248
        rts

LE248:  lda     $0F
        and     #$0F
        beq     LE24F
        rts

LE24F:  lda     #$00
        sta     $069A
        lda     $35
        beq     LE25B
        jmp     LE29B

LE25B:  lda     $36
        beq     LE262
        jmp     LE29B

LE262:  lda     $30
        cmp     $32
        bcs     LE26D
        lda     #$01
        sta     $069A
LE26D:  lda     $32
        cmp     $30
        bcs     LE278
        lda     #$02
        sta     $069A
LE278:  lda     $069A
        bne     LE293
        lda     $31
        cmp     $33
        bcs     LE288
        lda     #$01
        sta     $069A
LE288:  lda     $33
        cmp     $31
        bcs     LE293
        lda     #$02
        sta     $069A
LE293:  ldx     $45
        lda     LE200,x
        sta     $0654
LE29B:  lda     $069A
        cmp     #$00
        bne     LE2C0
        ldx     #$00
LE2A4:  txa
        asl     a
        tax
        lda     LE2FD,x
        sta     $47
        lda     LE2FE,x
        sta     $48
        lda     $0654
        ldy     #$00
        sta     ($47),y
        txa
        lsr     a
        tax
        inx
        cpx     #$0A
        bcc     LE2A4
LE2C0:  lda     $069A
        cmp     #$01
        bne     LE2DE
        lda     #$80
        sta     $0654
        ldx     #$00
LE2CE:  txa
        asl     a
        tax
        lda     LE2FD,x
        sta     $47
        lda     LE2FE,x
        jsr     LE31D
        bcc     LE2CE
LE2DE:  lda     $069A
        cmp     #$02
        bne     LE2FC
        lda     #$02
        sta     $0654
        ldx     #$00
LE2EC:  txa
        asl     a
        tax
        lda     LE30D,x
        sta     $47
        lda     LE30E,x
        jsr     LE31D
        bcc     LE2EC
LE2FC:  rts

LE2FD:  .byte   $1A
LE2FE:  jsr     L202A
        .byte   $1C
        jsr     L201E
        .byte   $1F
        jsr     L202C
        rol     $2F20
        .byte   $20
LE30D:  .byte   $1A
LE30E:  jsr     L202A
        bit     $2E20
        jsr     L202F
        .byte   $1C
        jsr     L201E
        .byte   $1F
        .byte   $20
LE31D:  sta     $48
        txa
        lsr     a
        tax
        cpx     #$02
        bcs     LE330
        lda     $0654
        ldy     #$00
        sta     ($47),y
        clv
        bvc     LE368
LE330:  cpx     #$05
        bcc     LE340
        ldy     $45
        lda     LE200,y
        ldy     #$00
        sta     ($47),y
        clv
        bvc     LE368
LE340:  lda     $0F
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        and     #$03
        clc
        adc     #$02
        sta     $0653
        cpx     $0653
        bne     LE35B
        lda     $0654
        sta     $49
        clv
        bvc     LE362
LE35B:  ldy     $45
        lda     LE200,y
        sta     $49
LE362:  lda     $49
        ldy     #$00
        sta     ($47),y
LE368:  inx
        cpx     #$08
        rts

LE36C:  txa
        pha
        ldx     $45
        lda     LE200,x
        sta     $06C2
        ldx     #$00
LE378:  txa
        asl     a
        tax
        lda     LE2FD,x
        sta     $47
        lda     LE2FE,x
        sta     $48
        lda     $06C2
        ldy     #$00
        sta     ($47),y
        txa
        lsr     a
        tax
        inx
        cpx     #$0A
        bcc     LE378
        pla
        tax
        lda     $0F
        and     #$01
        bne     LE3D1
        lda     $77
        beq     LE3CE
        lda     LE40E
        sta     $5A
        lda     LE40F
        sta     $5B
        lda     $0615
        cmp     #$01
        bcc     LE3CE
        ldx     #$00
LE3B3:  stx     $47
        lda     $0615
        sec
        sbc     #$01
        tay
        lda     LE404,x
        cpy     $47
        bcs     LE3C5
        lda     #$00
LE3C5:  ldy     $47
        sta     ($5A),y
        inx
        cpx     #$09
        bcc     LE3B3
LE3CE:  clv
        bvc     LE403
LE3D1:  lda     $78
        beq     LE403
        lda     $0617
        cmp     #$01
        bcc     LE403
        lda     LE410
        sta     $5A
        lda     LE411
        sta     $5B
        ldx     #$00
LE3E8:  stx     $47
        lda     $0617
        sec
        sbc     #$01
        tay
        lda     LE404,x
LE3F4:  cpy     $47
        bcs     LE3FA
        lda     #$00
LE3FA:  ldy     $47
        sta     ($5A),y
        inx
        cpx     #$09
        bcc     LE3E8
LE403:  rts

LE404:  .byte   $03
        .byte   $1F
        .byte   $1C
        .byte   $5C
        .byte   $FC
        sed
        beq     LE3F4
        cpx     #$E0
LE40E:  .byte   $31
LE40F:  .byte   $20
LE410:  .byte   $41
LE411:  jsr     L00A9
        sta     $064C
        ldx     #$00
        jsr     LE428
        rts

        lda     #$18
        sta     $064C
        ldx     #$01
        jsr     LE428
        rts

LE428:  lda     $0F
        lsr     a
        lsr     a
        and     #$07
        tay
        lda     LE4E0,y
        sta     $49
        ldy     $45
        lda     LE4E8,y
        sta     $4C
        ldy     $45
        lda     LE4EB,y
        sta     $4D
        lda     $77,x
        beq     LE48B
        lda     $35,x
        cmp     #$02
        bne     LE48B
        inc     $0674
        lda     $0674
        cmp     #$0C
        bcc     LE45B
        lda     #$00
        sta     $0674
LE45B:  tay
        lda     LE4D4,y
        sta     $47
        ldx     #$00
LE463:  txa
        asl     a
        clc
        adc     $064C
        tay
        lda     LE48C,y
        sta     $5A
        lda     LE48D,y
        sta     $5B
        lda     $4C
        cpx     #$06
        bcc     LE47C
        lda     $4D
LE47C:  cpx     $47
        bne     LE482
        lda     $49
LE482:  ldy     #$00
        sta     ($5A),y
        inx
        cpx     #$0C
        bcc     LE463
LE48B:  rts

LE48C:  .byte   $61
LE48D:  jsr     L2062
        .byte   $63
        jsr     L2064
        adc     $20
        pla
        jsr     L2069
        ror     a
        jsr     L206B
        jmp     (L6E20)

        jsr     L206F
LE4A4:  .byte   $71
LE4A5:  jsr     $2072
        .byte   $73
        jsr     $2074
        adc     $20,x
        sei
        jsr     L2079
        .byte   $7A
        jsr     L207B
        .byte   $7C
        jsr     L207E
        .byte   $7F
        .byte   $20
LE4BC:  .byte   $41
LE4BD:  jsr     $2042
        .byte   $43
        jsr     $2044
        eor     $20
        pha
        jsr     L2049
        lsr     a
        jsr     L204B
        jmp     L4E20

        jsr     L204F
LE4D4:  ora     $04
        .byte   $03
        .byte   $02
        ora     ($00,x)
        asl     $07
        php
        ora     #$0A
        .byte   $0B
LE4E0:  .byte   $1C
        .byte   $1F
        .byte   $03
        .byte   $E3
        cpx     #$F0
        .byte   $FC
        .byte   $FF
LE4E8:  lsr     a
        .byte   $8C
        .byte   $69
LE4EB:  and     $48
        eor     #$A5
        php
        cmp     #$FE
        bne     LE569
        lda     $0F
        lsr     a
        lsr     a
        and     #$07
        tay
        lda     LE4E0,y
        sta     $49
        inc     $0674
        lda     $0674
        cmp     #$0C
        bcc     LE50F
        lda     #$00
        sta     $0674
LE50F:  tay
        lda     LE4D4,y
        sta     $47
        ldx     #$00
LE517:  txa
        asl     a
        tay
        lda     LE48C,y
        sta     $5A
        lda     LE48D,y
        sta     $5B
        lda     $068C
        cmp     #$01
        bne     LE538
        lda     LE4A4,y
        sta     $5A
        lda     LE4A5,y
        sta     $5B
        clv
        bvc     LE549
LE538:  lda     $068C
        cmp     #$02
        bne     LE549
        lda     LE4BC,y
        sta     $5A
        lda     LE4BD,y
        sta     $5B
LE549:  lda     LE4E8
        cpx     #$06
        bcc     LE553
        lda     LE4EB
LE553:  ldy     $46
        cpy     $068C
        bne     LE560
        cpx     $47
        bne     LE560
        lda     $49
LE560:  ldy     #$00
        sta     ($5A),y
        inx
        cpx     #$0C
        bcc     LE517
LE569:  lda     $46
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

LE585:  lda     $0F
        lsr     a
        lsr     a
        and     #$07
        tay
        lda     LE4E0,y
        sta     $49
        ldy     $45
        lda     LE4E8,y
        sta     $4C
        ldy     $45
        lda     LE4EB,y
        sta     $4D
        lda     $77
        beq     LE61C
        lda     #$00
        sta     $4A
        sta     $4B
        lda     $43
        beq     LE5B3
        lda     #$01
        sta     $4A
        sta     $4B
LE5B3:  lda     $067B,x
        beq     LE5BB
        dec     $067B,x
LE5BB:  lda     $067B,x
        beq     LE5C4
        lda     #$01
        sta     $4B
LE5C4:  lda     $067B,x
        cmp     #$01
        bne     LE5CF
        lda     #$01
        sta     $4A
LE5CF:  lda     $35,x
        cmp     #$04
        bcc     LE5DB
        lda     #$01
        sta     $4A
        sta     $4B
LE5DB:  lda     $35,x
        cmp     #$03
        bne     LE5E3
        sta     $4B
LE5E3:  lda     $4B
        beq     LE61C
        inc     $0675,x
        lda     $0675,x
        cmp     #$06
        bcc     LE5F6
        lda     #$00
        sta     $0675,x
LE5F6:  asl     a
        tay
        lda     LE61D,y
        sta     $47
        lda     LE61E,y
        sta     $48
        ldx     #$00
LE604:  txa
        asl     a
        clc
        adc     $064C
        tay
        lda     LE48C,y
        sta     $5A
        lda     LE48D,y
        sta     $5B
        jsr     LE629
        cpx     #$0C
        bcc     LE604
LE61C:  rts

LE61D:  .byte   $05
LE61E:  .byte   $0B
        .byte   $04
        asl     a
        .byte   $03
        ora     #$02
        php
        ora     ($07,x)
        brk
        .byte   $06
LE629:  lda     $4C
        cpx     #$06
        bcc     LE631
        lda     $4D
LE631:  ldy     $4A
        cpy     #$00
        bne     LE643
        cpx     $47
        bne     LE63D
        lda     $49
LE63D:  cpx     $48
        bne     LE643
        lda     $49
LE643:  ldy     #$00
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

LE659:  pha
        jsr     LD5C2
        pla
        jmp     L4141

        sei
        cld
        ldx     #$FF
        txs
        inx
        lda     $6000
        lda     $754F
        lda     $6090
        lda     $7541
        lda     $7543
        lda     $7552
        lda     $6090
        ldy     #$18
        lda     #$30
LE680:  sta     $0600,y
        dey
        bpl     LE680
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

LE6AD:  ldy     #$00
LE6AF:  lda     $0979,y
        cmp     #$30
        bcc     LE6F9
        cmp     #$3A
        bcs     LE6F9
        iny
        cpy     #$24
        bcc     LE6AF
        ldy     #$00
LE6C1:  lda     $0979,y
        cmp     #$30
        bne     LE6D6
        lda     $097A,y
        cmp     #$30
        bne     LE6D6
        lda     $097B,y
        cmp     #$37
        bcc     LE6F9
LE6D6:  tya
        clc
        adc     #$06
        tay
        cpy     #$24
        bcc     LE6C1
        ldy     #$00
LE6E1:  lda     $09D9,y
        cmp     #$20
        beq     LE6F0
        cmp     #$41
        bcc     LE6F9
        cmp     #$5B
        bcs     LE6F9
LE6F0:  iny
        cpy     #$12
        bcc     LE6E1
        ldy     #$24
        bne     LE700
LE6F9:  lda     #$01
        jsr     LF1D4
        ldy     #$00
LE700:  sty     $1D
        ldx     $1D
        lda     #$03
        sta     $1B
LE708:  lda     $F2FA,y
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
        bne     LE708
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
        bcc     LE700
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
LE776:  .byte   $10
LE777:  clc
        rti

        clc
LE77A:  .byte   $10
LE77B:  .byte   $1C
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
        beq     LE793
        .byte   $C9
LE790:  jsr     L30D0
LE793:  lda     $280A
        and     #$3C
LE798:  tax
        php
        sei
        lda     $6000
        lda     $754F
        lda     $60B0
        lda     $7540
        lda     $7542
        lda     $7554
        lda     $60A0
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
        beq     LE7F5
        ldy     $12
        bne     LE7F5
        dec     $066B,x
        jsr     LE90A
LE7F5:  lda     $0669,x
        cmp     #$03
        bcs     LE801
        lda     $066B,x
        bne     LE804
LE801:  jmp     LE973

LE804:  txa
        asl     a
        asl     a
        adc     $0669,x
        tay
        lda     $29,x
        and     #$01
        beq     LE82D
        lda     $065B,y
        cmp     #$3F
        beq     LE81D
        inc     $0669,x
        bne     LE82A
LE81D:  lda     $0669,x
        beq     LE82A
        lda     #$20
        sta     $065B,y
        dec     $0669,x
LE82A:  clv
        bvc     LE879
LE82D:  lda     $29,x
        and     #$0C
        beq     LE84A
        lda     #$00
        sta     $0667,x
        lda     $29,x
        and     #$04
        beq     LE844
        jmp     LE8AC

        clv
        bvc     LE847
LE844:  jmp     LE8CF

LE847:  clv
        bvc     LE879
LE84A:  lda     $27,x
        and     #$0E
        beq     LE874
        lda     $0667,x
        clc
        adc     #$01
        sta     $0667,x
        cmp     #$0C
        bcc     LE871
        lda     #$00
        sta     $0667,x
        lda     $27,x
        and     #$04
        beq     LE86E
        jmp     LE8AC

        clv
        bvc     LE871
LE86E:  jmp     LE8CF

LE871:  clv
        bvc     LE879
LE874:  lda     #$00
        sta     $0667,x
LE879:  lda     $0669,x
        sta     $1C
        txa
        asl     a
        tay
        lda     LE776,y
        sta     $02
        lda     LE777,y
        sta     $03
        tya
        asl     a
        tax
        ldy     #$00
LE890:  lda     $065B,x
        sta     ($02),y
        inc     $02
        cpy     $1C
        bne     LE89F
        lda     #$80
        bne     LE8A1
LE89F:  lda     #$90
LE8A1:  sta     ($02),y
        inx
        iny
        cpy     #$03
        bcc     LE890
        ldx     $1B
        rts

LE8AC:  lda     $065B,y
        cmp     #$5A
        bcc     LE8B7
        lda     #$3F
        bne     LE8CA
LE8B7:  cmp     #$3F
        bne     LE8BF
        lda     #$20
        bne     LE8CA
LE8BF:  cmp     #$20
        bne     LE8C7
        lda     #$41
        bne     LE8CA
LE8C7:  clc
        adc     #$01
LE8CA:  sta     $065B,y
        bne     LE8F0
LE8CF:  lda     $065B,y
        cmp     #$41
        bne     LE8DA
        lda     #$20
        bne     LE8ED
LE8DA:  cmp     #$20
        bne     LE8E2
        lda     #$3F
        bne     LE8ED
LE8E2:  cmp     #$3F
        bne     LE8EA
        lda     #$5A
        bne     LE8ED
LE8EA:  sec
        sbc     #$01
LE8ED:  sta     $065B,y
LE8F0:  ldx     $1B
        lda     $0665,x
        beq     LE905
        lda     #$00
        sta     $0665,x
        lda     $066B,x
        clc
        adc     #$A0
        sta     $066B,x
LE905:  lda     #$15
        jmp     LE659

LE90A:  cpx     #$00
        bne     LE912
        lda     #$C0
        bne     LE914
LE912:  lda     #$D0
LE914:  sta     $05
        txa
        asl     a
        tay
        lda     LE77A,y
        sta     $02
        lda     LE77B,y
        sta     $03
        ldy     #$00
        lda     $066B,x
        lsr     a
        lsr     a
        lsr     a
        cmp     #$1E
        bcc     LE938
        lda     #$33
        sta     ($02),y
        lda     #$1E
        clv
        bvc     LE958
LE938:  cmp     #$14
        bcc     LE945
        lda     #$32
        sta     ($02),y
        lda     #$14
        clv
        bvc     LE958
LE945:  cmp     #$0A
        bcc     LE952
        lda     #$31
        sta     ($02),y
        lda     #$0A
        clv
        bvc     LE958
LE952:  lda     #$20
        sta     ($02),y
        lda     #$00
LE958:  sta     $1F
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

LE973:  jsr     LEAD0
        lda     $0663,x
        bpl     LE97C
        rts

LE97C:  tay
        txa
        asl     a
        asl     a
        tax
        lda     $065B,x
        cmp     #$3F
        bne     LE98D
        lda     #$20
        sta     $065B,x
LE98D:  sta     $09D9,y
        sta     $0803
        lda     $065C,x
        cmp     #$3F
        bne     LE99F
        lda     #$20
        sta     $065C,x
LE99F:  sta     $09DA,y
        sta     $0804
        lda     $065D,x
        cmp     #$3F
        bne     LE9B1
        lda     #$20
        sta     $065D,x
LE9B1:  sta     $09DB,y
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
        bcs     LE9F1
        txa
        sta     $1B
        lsr     a
        adc     $1B
        tax
        ldy     #$00
LE9D2:  lda     $0600,x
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
        bcc     LE9D2
        jsr     LEFA1
        ldx     $1B
LE9F1:  txa
        lsr     a
        lsr     a
        tax
        eor     #$01
        tay
        lda     $0663,y
        bpl     LEA14
        cmp     #$80
        beq     LEA14
        cmp     $0663,x
        beq     LEA08
        bcs     LEA14
LEA08:  sec
        sbc     #$03
        cmp     #$A5
        bcs     LEA11
        lda     #$80
LEA11:  sta     $0663,y
LEA14:  rts

        bit     $0B
        bpl     LEA24
        txa
        eor     #$01
        tax
        jsr     LEA24
        txa
        eor     #$01
        tax
LEA24:  stx     $1B
        txa
        asl     a
        adc     $1B
        asl     a
        tay
        lda     $0619
        cmp     #$03
        bcc     LEA3E
        tya
        beq     LEA3E
        ldx     $1B
        lda     #$80
        sta     $0663,x
        rts

LEA3E:  ldx     #$5A
LEA40:  lda     $0605,y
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
        bcc     LEA6C
        txa
        sbc     #$06
        tax
        bcs     LEA40
LEA6C:  txa
        clc
        adc     #$06
        cmp     #$60
        beq     LEAC8
        sta     $1C
        ldx     #$5A
        cpx     $1C
        beq     LEA9C
LEA7C:  dex
        lda     $0979,x
        sta     $097F,x
        cpx     $1C
        bne     LEA7C
        lda     $1C
        lsr     a
        sta     $1C
        ldx     #$2D
LEA8E:  dex
        lda     $09D9,x
        sta     $09DC,x
        cpx     $1C
        bne     LEA8E
        txa
        asl     a
        tax
LEA9C:  lda     $0605,y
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

LEAC8:  ldx     $1B
        lda     #$80
        sta     $0663,x
        rts

LEAD0:  stx     $1B
        txa
        asl     a
        adc     $1B
        asl     a
        tay
        ldx     #$5A
LEADA:  lda     $0605,y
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
        bcc     LEB06
        txa
        sbc     #$06
        tax
        bcs     LEADA
LEB06:  txa
        clc
        adc     #$06
        cmp     #$60
        beq     LEB15
        ldx     $1B
        lsr     a
        sta     $0663,x
        rts

LEB15:  ldx     $1B
        lda     #$80
        sta     $0663,x
        rts

        jsr     LEB28
        jsr     LEB8C
        clc
        rts

LEB25:  brk
LEB26:  .byte   $80
LEB27:  .byte   $05
LEB28:  dec     $60
        bne     LEB5B
        lda     #$FA
        sta     $60
        lda     $08
        bne     LEB42
        ldx     #$00
LEB36:  lda     $77,x
        beq     LEB3D
        jsr     LEB5C
LEB3D:  inx
        cpx     #$02
        bne     LEB36
LEB42:  ldx     #$00
        lda     $08
        bne     LEB58
        lda     $77
        ora     $78
        beq     LEB58
        ldx     #$04
        lda     $77
        and     $78
        beq     LEB58
        ldx     #$08
LEB58:  jsr     LEB6F
LEB5B:  rts

LEB5C:  clc
        lda     $06C7,x
        adc     #$01
        cmp     #$3C
        bcc     LEB6B
        inc     $06C9,x
        lda     #$00
LEB6B:  sta     $06C7,x
        rts

LEB6F:  lda     $06CE,x
        clc
        adc     #$01
        cmp     #$3C
        bcc     LEB88
        inc     $06CD,x
        bne     LEB86
        inc     $06CC,x
        bne     LEB86
        inc     $06CB,x
LEB86:  lda     #$00
LEB88:  sta     $06CE,x
        rts

LEB8C:  lda     $0643
        beq     LEB96
        dec     $0643
        bne     LEBBF
LEB96:  jsr     LEBC0
        bcs     LEBBA
        ldx     $55
        cpx     $54
        beq     LEBBA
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
        bcc     LEBB8
        ldx     #$00
LEBB8:  stx     $55
LEBBA:  lda     #$04
        sta     $0643
LEBBF:  rts

LEBC0:  ldy     $6E
        cpy     #$FF
        beq     LEBFC
        lda     $08FB,y
        cmp     ($72),y
        beq     LEBE7
        inc     $6F
        lda     $6F
        cmp     #$0A
        bcc     LEBF2
        ldx     $70
        lda     $0884,x
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        sta     $74
        lda     #$FF
        sta     $0884,x
        bne     LEC1F
LEBE7:  dey
        sty     $6E
        cpy     #$FF
        beq     LEBFC
        lda     #$00
        sta     $6F
LEBF2:  lda     $08FB,y
        sta     $3400
        sta     ($72),y
        sec
        rts

LEBFC:  ldx     $6D
        cpx     $6C
        bne     LEC04
        clc
        rts

LEC04:  lda     $090B,x
        sta     $74
        jsr     LEC96
        lda     #$0F
        sta     $6E
        lda     #$00
        sta     $6F
        ldx     $6D
        inx
        cpx     #$09
        bcc     LEC1D
        ldx     #$00
LEC1D:  stx     $6D
LEC1F:  jsr     LEE3B
        cpx     #$FF
        beq     LEC45
        ldy     $74
        lda     $0884,x
        and     #$0F
        sta     $69
        lda     $08A2,y
        sec
        sbc     $69
        bcs     LEC3E
        lda     $08A2,y
        ora     #$10
        sbc     $69
LEC3E:  cmp     #$06
        bcc     LEC45
        jmp     LEC6E

LEC45:  ldy     $71
        lda     $0884,y
        cmp     #$FF
        beq     LEC67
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
        bne     LEC67
        jsr     LEE0E
        jmp     LEC45

LEC67:  tya
        pha
        jsr     LEE0E
        pla
        tax
LEC6E:  ldy     LED03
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

LEC96:  stx     $67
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
        ldx     LED03
        sta     $08FB,x
        jsr     LED09
        lda     $67
        jsr     LEE1B
        tay
        ldx     #$00
LECCD:  lda     LECF9,x
        stx     $67
        tax
        lda     $0914,y
        sta     $08FB,x
        jsr     LED09
        ldx     $67
        iny
        inx
        cpx     #$0A
        bne     LECCD
        lda     $08FB
        eor     $08FC
        eor     $08FD
        eor     $08FF
        eor     $0903
        eor     #$FF
        sta     $08FB
        rts

LECF9:  .byte   $03
        ora     $06
        .byte   $07
        ora     #$0A
        .byte   $0B
        .byte   $0C
        .byte   $0D
        .byte   $0E
LED03:  .byte   $0F
        brk
        ora     ($02,x)
        .byte   $04
        php
LED09:  pha
        stx     $68
        lsr     $68
        bcc     LED18
        pla
        pha
        eor     $08FC
        sta     $08FC
LED18:  lsr     $68
        bcc     LED24
        pla
        pha
        eor     $08FD
        sta     $08FD
LED24:  lsr     $68
        bcc     LED30
        pla
        pha
        eor     $08FF
        sta     $08FF
LED30:  lsr     $68
        bcc     LED3C
        pla
        pha
        eor     $0903
        sta     $0903
LED3C:  pla
        eor     $08FB
        sta     $08FB
        rts

LED44:  txa
        pha
        jsr     LEE23
        ldy     #$00
LED4B:  lda     ($72),y
        sta     $08FB,y
        iny
        cpy     #$10
        bne     LED4B
        lda     $08FB
        eor     #$FF
        eor     $08FC
        eor     $08FD
        eor     $08FF
        eor     $0903
        sta     $08FB
        ldy     #$00
LED6B:  lda     LECF9,y
        tax
        lda     $08FB,x
        sta     $096E,y
        jsr     LED09
        iny
        cpy     #$0B
        bne     LED6B
        lda     $08FB
        ora     $08FC
        ora     $08FD
        ora     $08FF
        ora     $0903
        beq     LEDEA
        lda     $08FB
        beq     LEDF7
        lda     #$01
        sta     $68
LED97:  lda     #$00
        sta     $67
        lda     $0903
        and     $68
        beq     LEDA8
        lda     #$08
        ora     $67
        sta     $67
LEDA8:  lda     $08FF
        and     $68
        beq     LEDB5
        lda     #$04
        ora     $67
        sta     $67
LEDB5:  lda     $08FD
        and     $68
        beq     LEDC2
        lda     #$02
        ora     $67
        sta     $67
LEDC2:  lda     $08FC
        and     $68
        beq     LEDCF
        lda     #$01
        ora     $67
        sta     $67
LEDCF:  lda     $08FB
        and     $68
        beq     LEDE6
        ldx     $67
        lda     LEDFE,x
        bmi     LEDF3
        tax
        lda     $096E,x
        eor     $68
        sta     $096E,x
LEDE6:  asl     $68
        bcc     LED97
LEDEA:  pla
        tax
        lda     $0978
        sta     $0884,x
        rts

LEDF3:  lda     $67
        beq     LEDE6
LEDF7:  lda     #$FF
        sta     $0978
        bne     LEDEA
LEDFE:  .byte   $FF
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
LEE0E:  inc     $71
        lda     $71
        cmp     #$1E
        bcc     LEE1A
        lda     #$00
        sta     $71
LEE1A:  rts

LEE1B:  asl     a
        sta     $6A
        asl     a
        asl     a
        adc     $6A
        rts

LEE23:  ldx     #$00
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

LEE3B:  ldx     #$1D
        lda     #$FF
        sta     $69
LEE41:  lda     $0884,x
        cmp     #$FF
        beq     LEE76
        sta     $68
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        cmp     $74
        bne     LEE76
        ldy     $69
        cpy     #$FF
        beq     LEE74
        lda     $68
        and     #$0F
        sta     $68
        lda     $0884,y
        and     #$0F
        sec
        sbc     $68
        bcs     LEE70
        eor     #$FF
        cmp     #$08
        bcs     LEE74
        bcc     LEE76
LEE70:  cmp     #$08
        bcs     LEE76
LEE74:  stx     $69
LEE76:  dex
        bpl     LEE41
        ldx     $69
        rts

LEE7C:  sta     $66
        txa
        pha
        tya
        pha
        ldx     $6D
        cpx     $6C
        beq     LEE9E
LEE88:  lda     $090B,x
        cmp     $66
        bne     LEE93
        cpx     $6D
        bne     LEEAE
LEE93:  inx
        cpx     #$09
        bcc     LEE9A
        ldx     #$00
LEE9A:  cpx     $6C
        bne     LEE88
LEE9E:  lda     $66
        sta     $090B,x
        txa
        inx
        cpx     #$09
        bcc     LEEAB
        ldx     #$00
LEEAB:  stx     $6C
        tax
LEEAE:  lda     $66
        jsr     LEE1B
        tay
        txa
        jsr     LEE1B
        tax
        lda     #$09
        sta     $66
LEEBD:  lda     $08AA,y
        sta     $0914,x
        inx
        iny
        dec     $66
        bpl     LEEBD
        pla
        tay
        pla
        tax
        rts

LEECE:  ldx     #$1F
LEED0:  lda     $25DF,x
        sta     $0847,x
        dex
        bne     LEED0
        jsr     LF044
        lda     #$FF
        sta     $6E
        ldx     #$08
LEEE2:  sta     $08A2,x
        dex
        bpl     LEEE2
        ldx     #$4F
        lda     #$00
LEEEC:  sta     $08AA,x
        dex
        bpl     LEEEC
        lda     LEB25
        sta     $08BC
        lda     LEB26
        sta     $08BA
        lda     LEB27
        sta     $08BB
        lda     #$00
        tax
        sta     $6C
        sta     $6D
        sta     $6F
        sta     $71
LEF0F:  jsr     LED44
        cmp     #$FF
        beq     LEF5A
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
        beq     LEF3D
        sec
        sbc     $67
        bcs     LEF39
        eor     #$FF
        cmp     #$08
        bcs     LEF5A
        bcc     LEF3D
LEF39:  cmp     #$08
        bcc     LEF5A
LEF3D:  lda     $67
        sta     $08A2,y
        stx     $67
        lda     $68
        jsr     LEE1B
        tax
        ldy     #$00
LEF4C:  lda     $096E,y
        sta     $08AA,x
        iny
        inx
        cpy     #$0A
        bne     LEF4C
        ldx     $67
LEF5A:  inx
        cpx     #$1E
        bne     LEF0F
        ldy     #$00
        ldx     #$14
LEF63:  lda     $08AA,x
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
        bcc     LEF63
        lda     #$00
        sta     $54
        sta     $55
        lda     $08BA
        bpl     LEFA0
        lda     $08B8
        ora     $08B9
        bne     LEFA0
        jsr     LF277
        lda     #$01
        jsr     LEE7C
LEFA0:  rts

LEFA1:  lda     $0803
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
LEFD0:  sty     $62
        ldx     $61
        jsr     LF010
        bcs     LEFDD
        lda     $62
        sta     $61
LEFDD:  lda     $62
        sec
        sbc     #$05
        tay
        bpl     LEFD0
        ldx     $61
        jsr     LF02B
        bcc     LF00F
        lda     $08B9
        bne     LF000
        lda     #$C8
        cmp     $08B8
        bcc     LF000
        sta     $08B8
        lda     #$01
        jsr     LEE7C
