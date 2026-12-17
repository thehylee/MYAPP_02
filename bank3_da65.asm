; da65 V2.19 - Git 2fa92f9
; Created:    2026-12-17 23:36:46
; Input file: bank3.bin
; Page:       1


        .setcpu "6502"

L0000           := $0000
L0020           := $0020
L0100           := $0100
L06E0           := $06E0
L2010           := $2010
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
L2080           := $2080
L2120           := $2120
L2126           := $2126
L30D0           := $30D0
L829B           := $829B
L8818           := $8818
L9A45           := $9A45
L9DFA           := $9DFA
L9E8F           := $9E8F
L9EC0           := $9EC0
L9EE8           := $9EE8
L9F2A           := $9F2A
LA02E           := $A02E
LA3B3           := $A3B3
LA43A           := $A43A
LA4E0           := $A4E0
LA5AD           := $A5AD
LA864           := $A864
LA88F           := $A88F
LA8E9           := $A8E9
LA945           := $A945
LAC1B           := $AC1B
LAD62           := $AD62
LAFF4           := $AFF4
LBC16           := $BC16
LBCD3           := $BCD3
LC1AB           := $C1AB
LC1BA           := $C1BA
LC228           := $C228
LC2EA           := $C2EA
LC2EB           := $C2EB
LC310           := $C310
LC391           := $C391
LC3E5           := $C3E5
LC436           := $C436
LC453           := $C453
LC4E9           := $C4E9
LC528           := $C528
LC543           := $C543
LC5EF           := $C5EF
LC60E           := $C60E
LC66B           := $C66B
LC779           := $C779
LC858           := $C858
LC8A1           := $C8A1
LC8D0           := $C8D0
LC90F           := $C90F
LC96D           := $C96D
LCA1A           := $CA1A
LCA8C           := $CA8C
LCAA9           := $CAA9
LCAF3           := $CAF3
LCB05           := $CB05
LCB98           := $CB98
LCBBE           := $CBBE
LCBC0           := $CBC0
LCC7C           := $CC7C
LCD50           := $CD50
LD552           := $D552
LD55B           := $D55B
LD5C2           := $D5C2
LD64A           := $D64A
LD65C           := $D65C
LD670           := $D670
LD696           := $D696
LD7D4           := $D7D4
LD810           := $D810
LD85D           := $D85D
LD8CA           := $D8CA
LE0F9           := $E0F9
LE10C           := $E10C
LE145           := $E145
LE21B           := $E21B
LE29B           := $E29B
LE31D           := $E31D
LE36C           := $E36C
LE396           := $E396
LE412           := $E412
LE41D           := $E41D
LE428           := $E428
LE4EE           := $E4EE
LE56F           := $E56F
LE57A           := $E57A
LE585           := $E585
LE629           := $E629
LE649           := $E649
LE651           := $E651
LE659           := $E659
LE6AD           := $E6AD
LE7E4           := $E7E4
LE8AC           := $E8AC
LE8CF           := $E8CF
LE90A           := $E90A
LE973           := $E973
LEA24           := $EA24
LEAD0           := $EAD0
LEB1D           := $EB1D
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
LF058           := $F058
LF0ED           := $F0ED
LF0F9           := $F0F9
LF14C           := $F14C
LF160           := $F160
LF17D           := $F17D
LF1B8           := $F1B8
LF1D4           := $F1D4
LF254           := $F254
LF277           := $F277
LF2CF           := $F2CF
LF2DD           := $F2DD
LF37E           := $F37E
LF3E1           := $F3E1
L4000:  .byte   $64
        bcs     L4008
        .byte   $A9
L4004:  .byte   $64
        sta     $06B9,x
L4008:  clv
        bvc     L4017
        lda     $06B9,x
        cmp     #$8C
        bcs     L4017
        lda     #$8C
        sta     $06B9,x
L4017:  lda     $35,x
        beq     L4027
        lda     $06B9,x
        cmp     #$46
        bcs     L4027
        lda     #$46
        sta     $06B9,x
L4027:  rts

        .byte   $2F
        .byte   $7C
        .byte   $9B
        .byte   $AB
        dex
L402D:  cmp     $F8,y
        bit     $60
        sei
        sty     $9C
        tay
        cpy     #$00
        and     ($58,x)
        ror     $8F79
        txs
        bcs     L4040
L4040:  .byte   $1A
L4041:  .byte   $44
        eor     $5E,x
        .byte   $6F
        .byte   $77
        dey
        brk
        .byte   $12
        bmi     L4087
        .byte   $42
        lsr     L6054
        brk
        asl     $2A,x
        .byte   $32
        rol     $3E,x
        .byte   $42
        lsr     a
        brk
        .byte   $13
        .byte   $22
        plp
        .byte   $2B
        and     ($34),y
        .byte   $3A
        brk
        .byte   $13
        .byte   $22
        plp
        .byte   $2B
        and     ($34),y
        .byte   $3A
        brk
        .byte   $12
        asl     $2623,x
        .byte   $2B
        and     a:$32
        .byte   $12
        asl     $2623,x
        .byte   $2B
        and     a:$32
        bpl     L4094
        asl     $2420,x
        rol     $2A
        brk
        bpl     L409C
        asl     $2420,x
        rol     $2A
L4087:  brk
        .byte   $0F
        asl     $19,x
        .byte   $1B
        asl     $221F,x
        brk
        .byte   $0F
        asl     $19,x
        .byte   $1B
L4094:  asl     $221F,x
        brk
        .byte   $0F
        asl     $19,x
        .byte   $1B
L409C:  asl     $221F,x
        brk
        .byte   $0F
        asl     $19,x
        .byte   $1B
        asl     $221F,x
        brk
        brk
        ora     ($02,x)
        .byte   $03
        .byte   $04
        ora     $15
        .byte   $14
        .byte   $0B
        asl     $290B
        and     #$3C
        and     #$29
        and     #$3C
        and     #$29
        and     #$29
        eor     $45
        and     $3D3C,x
        eor     $3D
        eor     $3D
        eor     $3D
        eor     $29
        and     #$29
        .byte   $3C
        and     #$29
        and     #$3C
        and     #$29
        eor     $46
        lsr     $46
        lsr     $46
        lsr     $46
        eor     $3D
        eor     $3D
        eor     $3D
        eor     $3D
        eor     $3D
        eor     $3D
        eor     $46
        lsr     $46
        lsr     $46
        and     #$11
        bpl     L4105
        bpl     L4107
        bpl     L4109
        bpl     L410B
        bpl     L410D
        bpl     L410D
        .byte   $0B
        .byte   $14
        ora     $05,x
        .byte   $04
        .byte   $03
        .byte   $02
        ora     (L0000,x)
L4105:  brk
        brk
L4107:  brk
L4108:  brk
L4109:  brk
        brk
L410B:  brk
        .byte   $29
L410D:  and     #$47
        .byte   $47
        pha
        eor     #$67
        pla
        adc     #$6A
        adc     #$6B
        jmp     (L6D6C)

        .byte   $6F
        ror     L706F
        .byte   $6F
        ror     L706F
        .byte   $6F
        ror     L706F
        adc     ($71),y
        .byte   $72
        adc     ($73),y
        .byte   $74
        adc     $05,x
        .byte   $04
        .byte   $03
        .byte   $02
        ora     (L0000,x)
        and     #$29
        .byte   $47
        .byte   $47
        pha
        eor     #$67
        pla
        adc     #$6A
        adc     #$6B
        .byte   $6C
L4141:  jmp     (L6F6D)

        ror     L706F
        .byte   $6F
        ror     L706F
        .byte   $6F
L414C:  ror     L706F
        adc     ($71),y
        .byte   $72
        adc     ($76),y
        .byte   $77
        sei
        ora     $04
        .byte   $03
        .byte   $02
        ora     (L0000,x)
        ldx     #$00
        lda     $08
        beq     L41C9
        cmp     #$FC
        beq     L41D5
        cmp     #$FB
        beq     L417A
        cmp     #$EF
        beq     L417A
        cmp     #$EE
        beq     L417A
        cmp     #$F0
        bne     L4179
        jmp     LC3E5

L4179:  rts

L417A:  jsr     LD552
        lda     $067D
        beq     L4196
        lda     $0F
        and     #$3F
        bne     L4193
        dec     $067D
        lda     $067D
        bne     L4193
        jmp     LC1BA

L4193:  clv
        bvc     L41AB
L4196:  lda     $14
        cmp     #$04
        bne     L41AB
        lda     $13
        cmp     #$20
        beq     L41A8
        jmp     LC1AB

        clv
        bvc     L41AB
L41A8:  jmp     LC1BA

L41AB:  jsr     LC228
        cmp     #$00
        beq     L41B9
        lda     #$00
        sta     $067D
        beq     L41BA
L41B9:  rts

L41BA:  lda     $08
        cmp     #$FB
        bne     L41C6
        jmp     LA88F

        clv
        bvc     L41C9
L41C6:  jmp     LA864

L41C9:  lda     $0619
        cmp     #$03
        bcc     L4227
        inx
        lda     $77,x
        beq     L4227
L41D5:  jsr     LD552
        jsr     LC228
        cmp     #$00
        bne     L41E8
        lda     $0F
        bne     L41FD
        dec     $0681
        bne     L41FD
L41E8:  lda     #$00
        sta     $77
        sta     $78
        sta     $0677
        sta     $0678
        sta     $0679
        sta     $067A
        jmp     LCA8C

L41FD:  ldy     #$00
        lda     $0F
        and     #$07
        bne     L4213
        lda     $0630
        sec
        sbc     $89,x
        beq     L4213
        ldy     #$04
        bcs     L4213
        ldy     #$08
L4213:  lda     $0F
        and     #$07
        bne     L4225
        lda     $0631
        sec
        sbc     $8F,x
        beq     L4225
        tya
        ora     #$01
        tay
L4225:  sty     $29,x
L4227:  rts

        lda     $066F
        beq     L4235
        dec     $066F
        lda     #$00
        clv
        bvc     L4246
L4235:  lda     $27
        and     #$08
        beq     L4246
        lda     $28
        and     #$04
        beq     L4246
        lda     #$28
        sta     $066F
L4246:  rts

        ldx     #$00
        lda     $08
        cmp     #$00
        bne     L4251
        ldx     #$01
L4251:  lda     $08
        cmp     #$F7
        bne     L4259
        ldx     #$01
L4259:  cpx     #$01
        beq     L4260
        jmp     LC2EA

L4260:  lda     $0F
        and     #$7F
        bne     L42A5
        ldx     #$00
L4268:  lda     $77,x
        bne     L42A0
        lda     $4E,x
        bne     L42A0
        stx     $1B
        lda     #$01
        sec
        sbc     $064B
        sta     $064B
        bne     L4298
        lda     a:$C1
        bne     L428D
        clc
        lda     #$40
        adc     $1B
        jsr     LD670
        clv
        bvc     L4295
L428D:  clc
        lda     #$44
        adc     $1B
        jsr     LD670
L4295:  clv
        bvc     L42A0
L4298:  clc
        lda     #$42
        adc     $1B
        jsr     LD670
L42A0:  inx
        cpx     #$02
        bcc     L4268
L42A5:  ldx     #$00
L42A7:  lda     $0663,x
        bmi     L42D9
        jsr     LE7E4
        lda     $0663,x
        bpl     L42D9
        jsr     LAFF4
        lda     $77
        ora     $78
        bne     L42D9
        lda     $4E
        ora     $4F
        bne     L42D9
        ldy     $BA76,x
        lda     $0663,y
        bpl     L42D9
        lda     #$00
        sta     $066D
        sta     a:$C2
        sta     a:$C3
        jmp     LA5AD

L42D9:  inx
        cpx     #$02
        bcc     L42A7
        jsr     LC2EB
        lda     $4E
        ora     $4F
        beq     L42EA
        jsr     LA4E0
L42EA:  rts

        ldx     #$00
L42ED:  lda     $77,x
        bne     L430A
        lda     $0663,x
        bpl     L430A
        lda     $4E,x
        cmp     #$0A
        bcs     L430A
        lda     a:$C1
        beq     L430A
        lda     $29,x
        and     #$01
        beq     L430A
        jsr     LC310
L430A:  inx
        cpx     #$02
        bcc     L42ED
        rts

        lda     #$16
        jsr     LE659
        lda     $0618
        sec
        sbc     $CB3E
        cmp     #$30
        bcs     L4325
L4320:  lda     #$14
        jmp     LE659

L4325:  sta     $0618
L4328:  sei
        lda     a:$C1
        sec
        sbc     $CB3E
        sta     a:$C1
        cli
        jsr     LBC16
        lda     #$00
        sta     $0B
        sta     $0619
        lda     $77
        beq     L434D
        lda     $78
        beq     L434D
        lda     #$01
        sta     $0B
        sta     $0619
L434D:  stx     $1C
        lda     #$48
        clc
        adc     $1C
        jsr     LD670
        jsr     LBCD3
        lda     $4E,x
        bne     L4382
        txa
        eor     #$01
        tay
        lda     $2F,y
        cmp     #$06
        bcc     L436D
        lda     #$02
        bne     L4377
L436D:  cmp     #$03
        bcc     L4375
        lda     #$01
        bne     L4377
L4375:  lda     #$00
L4377:  sta     $75,x
        jsr     LAC1B
        jsr     LAFF4
        clv
        bvc     L4390
L4382:  lda     #$03
        sta     $75,x
        lda     #$00
        sta     $4E,x
        jsr     LAD62
        jsr     LAFF4
L4390:  rts

        lda     $14
        cmp     #$01
        bcc     L43E4
        lda     $0645
        cmp     #$14
        bne     L43A4
        jsr     LCC7C
        jsr     LCD50
L43A4:  inc     $0644
        lda     $0644
        cmp     #$08
        bcc     L43E4
        lda     #$00
        sta     $0644
        lda     $0645
        cmp     #$14
        beq     L43E4
        lda     $0645
        asl     a
        tay
        lda     $CF9E,y
        sta     $47
        lda     $CF9F,y
        sta     $48
        ldy     #$00
L43CB:  lda     ($47),y
        sta     $2000,y
        iny
        cpy     #$8F
        bcc     L43CB
        inc     $0645
        lda     $0645
        cmp     #$0A
        bne     L43E4
        lda     #$14
        sta     $0645
L43E4:  rts

        jsr     LD552
        lda     $08
        cmp     #$F0
        beq     L43EF
        rts

L43EF:  jsr     LC228
        cmp     #$00
        beq     L43FB
        lda     #$3B
        sta     $067F
L43FB:  dec     $067E
        lda     $067E
        cmp     #$00
        beq     L4408
        jmp     LC453

L4408:  ldx     #$00
        lda     #$1D
        sta     $067E
        inc     $067F
        ldy     $067F
        cpy     #$27
        bcc     L441C
        jmp     LC436

L441C:  ldy     $067F
        lda     $C471,y
        bne     L4427
        jmp     LC453

L4427:  jsr     L9DFA
        jsr     L9EC0
        ldy     $067F
        lda     $C471,y
        jsr     LC4E9
        ldy     $067F
        lda     $C471,y
        bne     L4441
        jmp     LC453

L4441:  ldy     $067F
        lda     $C471,y
        jsr     LC528
        ldy     $067F
        lda     $C471,y
        jsr     LC543
        ldy     $067F
        lda     $C4AD,y
        cmp     #$00
        beq     L4460
        jsr     LD670
L4460:  lda     $067F
        cmp     #$3B
        bcc     L4470
        lda     #$00
        sta     $77
        sta     $78
        jsr     LA5AD
L4470:  rts

        brk
        brk
        ora     (L0000,x)
        brk
        brk
        ora     ($02,x)
        brk
        brk
        .byte   $02
        brk
        ora     ($02,x)
        brk
        brk
        brk
        brk
        ora     ($02,x)
        brk
        brk
        .byte   $04
        .byte   $02
        .byte   $04
        .byte   $02
        .byte   $04
        .byte   $02
        .byte   $04
        .byte   $02
        .byte   $04
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        brk
        brk
        brk
        brk
        brk
        brk
        bpl     L449F
L449F:  brk
        brk
        brk
        brk
        jsr     L0000
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        bit     $2C2C
        bit     $2C2C
        and     $2D2D
        and     $2D2D
        and     $2E2E
        rol     $2E2E
        rol     $2E2E
        rol     $2F2F
        .byte   $2F
        .byte   $2F
        .byte   $2F
        .byte   $2F
        .byte   $2F
        .byte   $2F
        and     ($31),y
        .byte   $32
        .byte   $32
        .byte   $32
        sec
        sec
        sec
        sec
        sec
        .byte   $33
        .byte   $33
        .byte   $33
        .byte   $33
        .byte   $33
        .byte   $33
        .byte   $34
        .byte   $34
        .byte   $34
        .byte   $34
        and     $35,x
        and     $35,x
        and     $35,x
        and     $35,x
        and     $35,x
        cmp     #$08
        bne     L44EF
        dec     $89
L44EF:  cmp     #$04
        bne     L44FC
        inc     $89
        jsr     L9F2A
        bcs     L44FC
        dec     $89
L44FC:  cmp     #$02
        bne     L4509
        inc     $87
        jsr     L9F2A
        bcs     L4509
        dec     $87
L4509:  cmp     #$01
        bne     L4521
        lda     $8F
        sta     $1B
        clc
        adc     #$01
        and     #$03
        sta     $8F
        jsr     L9F2A
        bcs     L4521
        lda     $1B
        sta     $8F
L4521:  jsr     L9EE8
        jsr     L9E8F
        rts

        cmp     #$10
        bne     L4542
        lda     #$90
        sta     $1F
        lda     #$03
        sta     L0020
        ldy     #$03
        lda     #$08
L4538:  sta     ($1F),y
        iny
        cpy     #$0D
        bcc     L4538
        jsr     LA3B3
L4542:  rts

        cmp     #$20
        bne     L4560
        lda     #$19
        sta     $93
        lda     #$00
        sta     $95
        ldx     #$00
        jsr     LA02E
        lda     #$01
        sta     $95
        ldx     #$00
        jsr     LA02E
        jsr     LA02E
L4560:  jsr     LC66B
        rts

        lda     $08
        cmp     #$EC
        beq     L456B
        rts

L456B:  lda     $0F
        and     #$1F
        bne     L4586
        lda     #$01
        sec
        sbc     $0650
        sta     $0650
        bne     L4581
        lda     #$0B
        clv
        bvc     L4583
L4581:  lda     #$37
L4583:  jsr     LD670
L4586:  lda     $29
        ora     $2A
        and     #$01
        beq     L45AF
        lda     $0655
        bne     L45AC
        inc     $0656
        lda     $0656
        cmp     #$03
        bcc     L45A7
        lda     #$01
        sta     $067E
        lda     #$24
        sta     $067F
L45A7:  lda     #$01
        sta     $0655
L45AC:  clv
        bvc     L45B4
L45AF:  lda     #$00
        sta     $0655
L45B4:  dec     $067E
        lda     $067E
        cmp     #$00
        beq     L45C1
        jmp     LC60E

L45C1:  ldx     #$00
        lda     #$1D
        sta     $067E
        inc     $067F
        ldy     $067F
        cpy     #$15
        bcc     L45D5
        jmp     LC5EF

L45D5:  ldy     $067F
        lda     $C61E,y
        bne     L45E0
        jmp     LC60E

L45E0:  jsr     L9DFA
        jsr     L9EC0
        ldy     $067F
        lda     $C61E,y
        jsr     LC4E9
        ldy     $067F
        lda     $C61E,y
        jsr     LC528
        ldy     $067F
        lda     $C61E,y
        jsr     LC543
        ldy     $067F
        lda     $C645,y
        cmp     #$00
        beq     L460E
        jsr     LD670
L460E:  lda     $067F
        cmp     #$25
        bcc     L461D
        lda     $064F
        sta     $0B
        jsr     LA945
L461D:  rts

        brk
        brk
        brk
        .byte   $04
        brk
        .byte   $02
        brk
        ora     (L0000,x)
        .byte   $02
        brk
        .byte   $04
        .byte   $02
        brk
        .byte   $04
        .byte   $02
        brk
        .byte   $02
        .byte   $02
        brk
        .byte   $02
        brk
        brk
        brk
        brk
        bpl     L4639
L4639:  brk
        brk
        brk
        brk
        jsr     L0000
        brk
        brk
        brk
        brk
        brk
        lsr     L4E4E
        lsr     L4E4E
        lsr     L4E4E
        lsr     L4E4E
        lsr     L4E4E
        lsr     L4E4E
        lsr     L4E4E
        .byte   $33
        .byte   $33
        .byte   $33
        .byte   $33
        .byte   $33
        .byte   $34
        .byte   $34
        .byte   $34
        .byte   $34
        and     $35,x
        and     $35,x
        and     $35,x
        and     $35,x
        lda     #$00
        sta     $1B
        lda     #$02
        sta     $1C
        ldy     #$60
        ldx     #$00
L4677:  lda     #$F1
        sta     ($1B),y
        tya
        clc
        adc     #$10
        tay
        bcc     L4684
        inc     $1C
L4684:  inx
        cpx     #$14
        bcc     L4677
        ldx     #$00
        jsr     LA43A
        rts

        lda     #$B0
        sta     $05
        lda     #$5D
        jsr     LD670
        lda     #$10
        sta     $1B
        lda     #$11
        sta     $1C
        ldx     #$00
L46A2:  lda     $08AA,x
        sta     $1E
        lda     $08AB,x
        sta     $1F
        ldy     #$02
        jsr     LC858
        lda     #$01
        jsr     LC8A1
        lda     $1B
        clc
        adc     #$80
        sta     $1B
        lda     $1C
        adc     #$00
        sta     $1C
        inx
        inx
        cpx     #$0E
        bcc     L46A2
        lda     #$90
        sta     $1B
        lda     #$14
        sta     $1C
        ldx     #$14
L46D3:  lda     $08AA,x
        sta     $1F
        lda     $08AB,x
        sta     $1E
        lda     $08AC,x
        sta     $1D
        ldy     #$03
        jsr     LC858
        lda     #$00
        jsr     LC8A1
        lda     $1B
        clc
        adc     #$80
        sta     $1B
        lda     $1C
        adc     #$00
        sta     $1C
        inx
        inx
        inx
        cpx     #$1D
        bcc     L46D3
        lda     #$10
        sta     $1B
        lda     #$16
        sta     $1C
        lda     #$00
        sta     L06E0
        sta     $06E1
        ldx     #$06
L4712:  lda     L06E0
        clc
        adc     $08AA,x
        sta     L06E0
        lda     $06E1
        adc     $08AB,x
        sta     $06E1
        bcc     L4731
        lda     #$FF
        sta     $06E1
        sta     L06E0
        bne     L4737
L4731:  inx
        inx
        cpx     #$0E
        bcc     L4712
L4737:  lda     L06E0
        ora     $06E1
        bne     L4744
        lda     #$01
        sta     L06E0
L4744:  jsr     LC779
        lda     #$2A
        sta     $1B
        lda     #$11
        sta     $1C
        ldx     #$1E
L4751:  lda     $08AA,x
        sta     $1E
        lda     $08AB,x
        sta     $1F
        ldy     #$02
        jsr     LC858
        lda     #$01
        jsr     LC8A1
        lda     $1B
        clc
        adc     #$80
        sta     $1B
        lda     $1C
        adc     #$00
        sta     $1C
        inx
        inx
        cpx     #$50
        bcc     L4751
        rts

        lda     $08C6
        asl     a
        sta     $06DC
        lda     $08C5
        rol     a
        sta     $06DD
        lda     $08C4
        rol     a
        sta     $06DE
        lda     #$00
        rol     a
        sta     $06DF
        lda     $06DC
        clc
        adc     $08C3
        sta     $06DC
        lda     $06DD
        adc     $08C2
        sta     $06DD
        lda     $06DE
        adc     $08C1
        sta     $06DE
        lda     $06DF
        adc     #$00
        sta     $06DF
        jsr     LC8D0
        lda     $06DC
        sta     $1E
        lda     $06DD
        sta     $1F
        ldy     #$02
        jsr     LC858
        lda     #$03
        jsr     LC8A1
        lda     $06DE
        sta     $1F
        sta     $06DD
        lda     $06DF
        sta     L0020
        sta     $06DE
        lda     #$00
        sta     $06DF
        sta     $06DC
        lsr     $06DE
        ror     $06DD
        ror     $06DC
        lsr     $06DE
        ror     $06DD
        ror     $06DC
        lda     #$00
        sta     $21
        asl     $1F
        .byte   $26
L4800:  jsr     L2126
        asl     $1F
        rol     L0020
        rol     $21
        lda     $06DC
        sec
        sbc     $1F
        sta     $06DC
        lda     $06DD
        sbc     L0020
        sta     $06DD
        lda     $06DE
        sbc     $21
        sta     $06DE
        lda     $06DF
L4825:  sbc     #$00
        sta     $06DF
        jsr     LC8D0
        lda     $06DC
        cmp     #$3C
        bcc     L4836
        lda     #$3B
L4836:  sta     $1F
        ldy     #$01
        jsr     LC858
        lda     $1B
        clc
        adc     #$04
        sta     $1B
        lda     #$3A
        ldy     #$00
        sta     ($1B),y
        iny
        lda     #$B0
        sta     ($1B),y
        inc     $1B
        inc     $1B
        lda     #$03
        jmp     LC8A1

        txa
        pha
        lda     #$00
        sta     $06D7
        sta     $06D8
        sta     $06D9
        sta     $06DA
        ldx     $C89D,y
        sed
L486C:  asl     $1D
        rol     $1E
        rol     $1F
        lda     $06DA
        adc     $06DA
        sta     $06DA
        lda     $06D9
        adc     $06D9
        sta     $06D9
        .byte   $AD
L4885:  cld
        asl     $6D
        cld
        asl     $8D
        cld
L488C:  asl     $AD
        .byte   $D7
        asl     $6D
        .byte   $D7
        asl     $8D
        .byte   $D7
        asl     $CA
        bpl     L486C
        cld
        pla
        tax
        rts

        brk
        .byte   $07
        .byte   $0F
        .byte   $17
        tay
        txa
        pha
        tya
        tax
        ldy     #$00
L48A8:  lda     $06D7,x
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        ora     #$30
        sta     ($1B),y
        iny
        lda     $05
        sta     ($1B),y
        iny
        lda     $06D7,x
        and     #$0F
        ora     #$30
        sta     ($1B),y
        iny
        lda     $05
        sta     ($1B),y
        iny
        inx
        cpx     #$04
        bcc     L48A8
        pla
        tax
        rts

        ldy     #$10
L48D2:  asl     $06DC
        rol     $06DD
        rol     $06DE
        rol     $06DF
        bcc     L48F5
        lda     $06DE
        sbc     L06E0
        sta     $06DE
        lda     $06DF
        sbc     $06E1
        sta     $06DF
        jmp     LC90F

L48F5:  lda     $06DE
        cmp     L06E0
        lda     $06DF
        .byte   $ED
        .byte   $E1
L4900:  asl     $90
        .byte   $0F
        sta     $06DF
        lda     $06DE
        sbc     L06E0
        sta     $06DE
        inc     $06DC
L4912:  dey
        bne     L48D2
        rts

        jsr     LCA1A
        lda     #$00
        sta     $21
        sta     $22
        .byte   $A2
L4920:  .byte   $02
L4921:  ldy     $1B
        jsr     LC96D
        lda     $1B
        clc
        adc     #$04
        tay
        jsr     LC96D
        lda     $1B
        clc
        adc     #$08
        tay
        jsr     LC96D
        lda     $1B
        clc
        adc     #$0C
        tay
        jsr     LC96D
        inx
        cpx     #$0E
        bcc     L4921
        ldx     $1F
        ldy     $1D
        lda     $21
        clc
        adc     #$0C
        cmp     $22
        bcs     L4957
        ldx     L0020
        ldy     $1E
L4957:  stx     $0631
        lda     $1B
        cmp     #$10
        bne     L4969
        cpx     #$01
        beq     L4968
        cpx     #$03
        bne     L4969
L4968:  dey
L4969:  sty     $0630
        rts

        lda     $CBFD,y
        cmp     #$80
        beq     L497D
        clc
        adc     $05C0,x
        cmp     $05C1,x
        bne     L49B4
L497D:  lda     $CBFE,y
        cmp     #$80
        beq     L498D
        clc
        adc     $05C0,x
        cmp     $05C2,x
        bne     L49B4
L498D:  .byte   $B9
L498E:  .byte   $FF
        .byte   $CB
        cmp     #$80
        beq     L499D
        clc
        adc     $05C0,x
        cmp     $05C3,x
        bne     L49B4
L499D:  lda     $05C0,x
        clc
        adc     $CBFC,y
        cmp     $21
        bcc     L49B3
        sta     $21
        stx     $1D
        tya
        lsr     a
        lsr     a
        and     #$03
        sta     $1F
L49B3:  rts

L49B4:  lda     $05C0,x
        sta     $1C
        lda     $CBFD,y
        cmp     #$80
        beq     L49D2
        cpx     #$0C
        bcs     L4A19
        adc     $1C
        sec
        sbc     $05C1,x
        .byte   $90
L49CB:  asl     $49
        .byte   $FF
        adc     $1C
        sta     $1C
L49D2:  lda     $CBFE,y
        cmp     #$80
        beq     L49EB
        cpx     #$0C
        bcs     L4A19
        adc     $1C
        sec
        sbc     $05C2,x
        bcc     L49EB
        eor     #$FF
        adc     $1C
        sta     $1C
L49EB:  lda     $CBFF,y
        cmp     #$80
        beq     L4A04
        cpx     #$0C
        bcs     L4A19
        adc     $1C
        sec
        sbc     $05C3,x
        bcc     L4A04
        eor     #$FF
L4A00:  adc     $1C
L4A02:  sta     $1C
L4A04:  lda     $1C
        clc
        adc     $CBFC,y
        cmp     $22
        bcc     L4A19
        sta     $22
        stx     $1E
        tya
        lsr     a
        lsr     a
        and     #$03
        sta     L0020
L4A19:  rts

        lda     $8B,x
        asl     a
        asl     a
        asl     a
        asl     a
        sta     $1B
        lda     #$50
        sta     $1F
        bit     $0B
        bpl     L4A2C
        ldx     #$02
L4A2C:  lda     $9E8C,x
        sta     L0020
        ldx     #$00
        ldy     #$00
        sty     $05D0
L4A38:  lda     L0020
        sta     $1E
        lda     $1F
        sta     $1D
L4A40:  .byte   $A5
L4A41:  ora     L6918,x
        bpl     L49CB
        ora     $0290,x
        inc     $1E
L4A4B:  lda     ($1D),y
        beq     L4A40
        lda     $1E
        lsr     a
        lda     $1D
        ror     a
        and     #$F8
        sta     $05C0,x
        inc     $1F
        inx
        cpx     #$10
        bcc     L4A38
        rts

        lda     $06A8
        and     #$01
        bne     L4A75
        lda     #$EF
        sta     $08
        lda     #$FB
        jmp     LCAA9

        clv
        bvc     L4A8C
L4A75:  lda     #$EE
        sta     $08
        lda     #$0F
        sta     $067D
        lda     #$08
        sta     $07
        lda     #$0C
        jsr     L8818
        lda     #$54
        jmp     LD670

L4A8C:  jsr     LE649
        inc     $06A8
        lda     $08BB
        and     #$04
        beq     L4AA5
        lda     $06A8
        and     #$03
        bne     L4AA5
        lda     #$0A
        jsr     LE659
L4AA5:  lda     #$FB
        sta     $08
        lda     #$02
        sta     $07
        sta     $06AC
        lda     #$F0
        sta     $06BB
        sta     $06BC
        lda     #$00
        sta     $06B5
        sta     $06B6
        sta     $067D
        sta     $0644
        sta     $0645
        sta     $0646
        sta     $0647
        sta     $06AB
        sta     $0659
        sta     $065A
        sta     $0637
        sta     $13
        sta     $14
        sta     $09
        sta     $93
        sta     $94
        sta     $95
        sta     $96
        sta     $4E
        sta     $4F
        lda     #$08
        jsr     L8818
        rts

        lda     $0618
        cmp     #$31
        bne     L4AFF
        lda     #$29
        clv
        bvc     L4B01
L4AFF:  lda     #$2A
L4B01:  jsr     LD670
        rts

        lda     #$FE
        sta     $08
        lda     #$00
        sta     $46
        jsr     LE659
        lda     #$14
        sta     $06B4
        lda     #$06
        sta     $07
        lda     #$06
        jsr     L8818
        lda     #$3E
        ldy     #$01
        jsr     LCBC0
        ldy     $0619
        lda     $CB3A,y
        sta     $0B
        sta     $91
        lda     #$02
        jsr     LE659
        lda     #$3F
        jsr     LD670
        rts

        brk
        ora     ($FF,x)
        .byte   $FF
        ora     ($02,x)
        .byte   $02
        ora     ($A5,x)
        php
        cmp     #$FE
        beq     L4B49
L4B48:  rts

L4B49:  lda     $0F
        and     #$3F
        bne     L4B5A
        dec     $06B4
        bne     L4B5A
        lda     #$01
        sta     $29
        sta     $2A
L4B5A:  lda     $29
        ldy     $0619
        cpy     #$01
        bne     L4B65
        lda     $2A
L4B65:  and     #$0E
        beq     L4B71
        jsr     LCB98
        lda     #$15
        jsr     LE659
L4B71:  lda     $29
        ldy     $0619
        cpy     #$01
        bne     L4B7C
        lda     $2A
L4B7C:  and     #$01
        bne     L4B81
        rts

L4B81:  lda     $46
        sta     $75
        ldy     $0B
        beq     L4B90
        sta     $76
        ldy     #$04
        jsr     LF14C
L4B90:  lda     #$16
        jsr     LE659
        jmp     LA8E9

        pha
        lda     #$00
        jsr     LCBC0
        pla
        and     #$04
        beq     L4BB3
        lda     $46
        clc
        adc     #$01
        cmp     #$03
        bne     L4BAE
        lda     #$02
L4BAE:  sta     $46
        jmp     LCBBE

L4BB3:  lda     $46
        cmp     #$00
        beq     L4BBE
        sec
        sbc     #$01
        sta     $46
L4BBE:  lda     #$01
        sta     $1D
        pha
        lda     $46
        asl     a
        tay
        lda     $CBF6,y
        sta     $02
        lda     $CBF7,y
        sta     $03
        lda     #$B0
        sta     $05
        pla
        beq     L4BDA
        lda     #$3E
L4BDA:  jsr     LD64A
        lda     $CBFC,y
        sta     $02
        lda     $CBFD,y
        sta     $03
        lda     $1D
        beq     L4BED
        lda     #$3F
L4BED:  jsr     LD64A
        rts

        rol     $3F3E,x
        rol     $083F,x
        .byte   $12
        .byte   $22
        .byte   $12
        rti

        .byte   $12
        .byte   $12
        .byte   $12
        bmi     L4C12
        lsr     a
        .byte   $12
        brk
        .byte   $04
        asl     $1006
        .byte   $03
        .byte   $03
        .byte   $03
        ora     $05
        brk
        brk
        brk
        brk
        sbc     ($80),y
L4C12:  .byte   $80
        .byte   $80
        inc     a:L0000,x
        brk
        .byte   $EF
        .byte   $80
        .byte   $80
        .byte   $80
        ora     #$08
        brk
        .byte   $80
        brk
        sed
        .byte   $80
        .byte   $80
        .byte   $02
        brk
        brk
        .byte   $80
        php
        php
        .byte   $80
        .byte   $80
        brk
        brk
        .byte   $80
        .byte   $80
        brk
        brk
        .byte   $80
        .byte   $80
        brk
        brk
        .byte   $80
        .byte   $80
        brk
        brk
        .byte   $80
        .byte   $80
        .byte   $07
        brk
        php
        .byte   $80
        inc     $80F0,x
        .byte   $80
        ora     (L0000,x)
        brk
        .byte   $80
        brk
        brk
        .byte   $80
        .byte   $80
        .byte   $FF
        sed
        sed
        .byte   $80
        brk
        brk
        .byte   $80
        .byte   $80
        ora     (L0000,x)
        brk
        .byte   $80
        asl     $8010
        .byte   $80
        ora     (L0000,x)
        sed
        .byte   $80
        php
        php
        .byte   $80
        .byte   $80
        .byte   $FF
        brk
        sed
        .byte   $80
        asl     $08
        .byte   $80
        .byte   $80
        ora     #$08
        php
        .byte   $80
        brk
        sed
        .byte   $80
        .byte   $80
        .byte   $07
        php
        php
        .byte   $80
        inc     $80F8,x
        .byte   $80
        inc     $06A9
        lda     $06A9
        cmp     #$07
        beq     L4C87
        rts

L4C87:  lda     #$00
        sta     $06A9
        lda     #$00
        sta     $19
        lda     $0647
        and     #$01
        beq     L4C9B
        lda     #$01
        sta     $19
L4C9B:  lda     $06AD
        bne     L4CEF
        lda     $0647
        asl     a
        tay
        lda     $CE4E,y
        sta     $47
        lda     $CE4F,y
        sta     $48
        lda     $0646
        asl     a
        asl     a
        asl     a
        asl     a
        tax
        ldy     #$00
L4CB9:  lda     $19
        bne     L4CC3
        lda     $CEFE,x
        clv
        bvc     L4CD4
L4CC3:  stx     $064D
        lda     $CE62,x
        clc
        adc     $0659
        tax
        lda     $CEE2,x
        ldx     $064D
L4CD4:  sta     ($47),y
        inx
        iny
        cpy     #$0F
        bne     L4CB9
        lda     $19
        beq     L4CEF
        lda     $0659
        clc
        adc     #$07
        cmp     #$1C
        bcc     L4CEC
        lda     #$00
L4CEC:  sta     $0659
L4CEF:  inc     $0646
        lda     $19
        bne     L4D24
        lda     $0646
        cmp     #$0A
        bne     L4D21
        lda     #$00
        sta     $0646
        sta     $06AD
        inc     $0647
        lda     $0647
        cmp     #$04
        bne     L4D14
        lda     #$00
        sta     $0647
L4D14:  lda     $0647
        cmp     $06AC
        bne     L4D21
        lda     #$01
        sta     $06AD
L4D21:  clv
        bvc     L4D4F
L4D24:  lda     $0646
        cmp     #$08
        bne     L4D4F
        lda     #$00
        sta     $0646
        sta     $06AD
        inc     $0647
        lda     $0647
        cmp     #$04
        bne     L4D42
        lda     #$00
        sta     $0647
L4D42:  lda     $0647
        cmp     $06AC
        bne     L4D4F
        lda     #$01
        sta     $06AD
L4D4F:  rts

        inc     $06AA
        lda     $06AA
        cmp     #$05
        beq     L4D5B
        rts

L4D5B:  lda     #$00
        sta     $06AA
        lda     #$00
        sta     $19
        lda     $06AC
        and     #$01
        beq     L4D6F
        lda     #$01
        sta     $19
L4D6F:  lda     $06AE
        bne     L4DC3
        lda     $06AC
        asl     a
        tay
        lda     $CE56,y
        sta     $47
        lda     $CE57,y
        sta     $48
        lda     $06AB
        asl     a
        asl     a
        asl     a
        asl     a
        tax
        ldy     #$00
L4D8D:  lda     $19
        bne     L4D97
        lda     $CEFE,x
        clv
        bvc     L4DA8
L4D97:  stx     $064D
        lda     $CE62,x
        clc
        adc     $0659
        tax
        lda     $CEE2,x
        ldx     $064D
L4DA8:  sta     ($47),y
        inx
        iny
        cpy     #$0F
        bne     L4D8D
        lda     $19
        beq     L4DC3
        lda     $0659
        clc
        adc     #$07
        cmp     #$1C
        bcc     L4DC0
        lda     #$00
L4DC0:  sta     $0659
L4DC3:  inc     $06AB
        lda     $19
        bne     L4E0D
        lda     $06AB
        cmp     #$0A
        bne     L4E0A
        lda     #$00
        sta     $06AB
        sta     $06AE
        inc     $06AC
        lda     $08
        cmp     #$F8
        beq     L4DF1
        lda     $06AC
        cmp     #$04
        bne     L4DEE
        lda     #$00
        sta     $06AC
L4DEE:  clv
        bvc     L4DFD
L4DF1:  lda     $06AC
        cmp     #$06
        bne     L4DFD
        lda     #$00
        sta     $06AC
L4DFD:  lda     $06AC
        cmp     $0647
        bne     L4E0A
        lda     #$01
        sta     $06AE
L4E0A:  clv
        bvc     L4E4D
L4E0D:  lda     $06AB
        cmp     #$08
        bne     L4E4D
        lda     #$00
        sta     $06AB
        sta     $06AE
        inc     $06AC
        .byte   $A5
L4E20:  php
        cmp     #$F8
        beq     L4E34
        lda     $06AC
        cmp     #$04
        bne     L4E31
        lda     #$00
        sta     $06AC
L4E31:  clv
        bvc     L4E40
L4E34:  lda     $06AC
        cmp     #$06
        bne     L4E40
        lda     #$00
        sta     $06AC
L4E40:  lda     $06AC
        cmp     $0647
        bne     L4E4D
        lda     #$01
        sta     $06AE
L4E4D:  rts

L4E4E:  brk
        jsr     L2010
        rti

        jsr     L2080
        brk
        jsr     L2010
        rti

        jsr     L2080
        bvc     L4E80
        jsr     L0020
        brk
        .byte   $02
        .byte   $03
        .byte   $04
        ora     L0000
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
        ora     ($02,x)
        .byte   $03
        .byte   $04
        ora     L0000
        brk
        brk
        brk
        brk
        brk
        brk
L4E80:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        .byte   $03
        .byte   $04
        ora     $06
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
        .byte   $02
        .byte   $03
        .byte   $04
        ora     $06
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
        ora     ($02,x)
        .byte   $03
        .byte   $04
        ora     L0000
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
        ora     ($02,x)
        .byte   $03
        .byte   $04
        ora     L0000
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
        ora     ($02,x)
        .byte   $03
        ora     $06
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
        cpx     #$EC
        .byte   $F4
        .byte   $FF
        .byte   $D7
L4EE8:  .byte   $62
        brk
        bpl     L4F08
        .byte   $F4
        .byte   $DB
        .byte   $D7
        .byte   $62
        brk
        .byte   $03
        bpl     L4EE8
        sbc     L62B3,x
        brk
        .byte   $C3
        .byte   $D3
        .byte   $F2
        inc     L62B3,x
        brk
        brk
        .byte   $12
        .byte   $F4
        .byte   $FF
        .byte   $D7
        brk
        brk
        brk
        brk
L4F08:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        .byte   $03
        .byte   $12
        .byte   $F4
        .byte   $FF
        .byte   $D7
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
        .byte   $12
        .byte   $F4
        .byte   $FF
        .byte   $D7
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
        .byte   $03
        .byte   $12
        .byte   $F4
        .byte   $FF
        .byte   $D7
        .byte   $62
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
        .byte   $03
        .byte   $12
        .byte   $F4
        .byte   $FF
        .byte   $D7
        .byte   $62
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
        .byte   $03
        .byte   $12
        .byte   $F4
        .byte   $FF
        .byte   $D7
        .byte   $62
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
        .byte   $03
        .byte   $12
        .byte   $F4
        .byte   $FF
        .byte   $D7
        .byte   $62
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
L4F75:  brk
        .byte   $03
        .byte   $12
        .byte   $F4
        .byte   $FF
        .byte   $D7
        .byte   $62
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
        .byte   $03
        .byte   $12
        .byte   $F4
        .byte   $FF
        .byte   $D7
        .byte   $62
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
        .byte   $B2
        .byte   $CF
        .byte   $42
        bne     L4F75
        bne     L5007
        cmp     ($F2),y
        cmp     ($82),y
        .byte   $D2
        .byte   $12
        .byte   $D3
        ldx     #$D3
        .byte   $32
        .byte   $D4
        .byte   $C2
        .byte   $D4
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        brk
        brk
        ldy     #$01
        cpx     $0302
        lsr     a
        stx     $0741
        .byte   $80
        rts

        .byte   $0B
        .byte   $D2
        .byte   $0F
        .byte   $B7
        .byte   $0F
        ldy     #$E0
        cpx     $0204
        lsr     a
        stx     $9341
        .byte   $80
        rts

        rti

        .byte   $D2
        .byte   $73
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        brk
        .byte   $04
        .byte   $41
L5005:  ora     ($02,x)
L5007:  .byte   $03
        .byte   $07
        .byte   $0B
        .byte   $0F
        .byte   $0F
        .byte   $73
        .byte   $93
        .byte   $B7
        .byte   $D2
        cpx     a:$4A
        .byte   $0F
        ldy     #$E0
        cpx     $0204
        lsr     a
        stx     $FA41
        .byte   $80
        rts

        rti

        .byte   $D2
        beq     L5023
L5023:  bpl     L5005
        .byte   $92
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        eor     #$25
        ora     ($10,x)
        bpl     L5042
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
L5042:  .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        brk
        brk
        ldy     #$00
        cpx     $0202
        lsr     a
        stx     $0341
        .byte   $80
        rts

        .byte   $07
        .byte   $D2
        .byte   $0B
        .byte   $93
        .byte   $0B
        ldy     #$E0
        cpx     $0204
        lsr     a
        stx     L6F41
        .byte   $80
        rts

        rti

        .byte   $D2
        .byte   $4F
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        brk
        .byte   $04
        .byte   $41
L5095:  brk
        ora     ($02,x)
        .byte   $03
        .byte   $07
        .byte   $0B
        .byte   $0B
        .byte   $4F
        .byte   $6F
        .byte   $93
        .byte   $D2
        cpx     a:$4A
        .byte   $0B
        ldy     #$E0
        cpx     $0204
        lsr     a
        stx     $FA41
        .byte   $80
        rts

        rti

        .byte   $D2
        beq     L50B3
L50B3:  bpl     L5095
        .byte   $92
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        eor     #$25
        ora     ($10,x)
        bpl     L50CE
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
L50CE:  .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        brk
        brk
        ldy     #$00
        cpx     $0201
        lsr     a
        stx     $0720
        .byte   $80
        rts

        .byte   $07
        .byte   $D2
        .byte   $07
        .byte   $8F
        .byte   $07
        ldy     #$E0
        cpx     $0204
        lsr     a
        stx     L6B20
        .byte   $80
        rts

        rti

        .byte   $D2
        .byte   $2B
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        brk
        .byte   $04
        .byte   $20
L5125:  brk
        ora     ($02,x)
        .byte   $03
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $2B
        .byte   $6B
        .byte   $8F
        .byte   $D2
        cpx     a:$4A
        .byte   $07
        ldy     #$E0
        cpx     $0204
        lsr     a
        stx     $FA20
        .byte   $80
        rts

        rti

        .byte   $D2
        beq     L5143
L5143:  bpl     L5125
        .byte   $92
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        eor     #$25
        ora     ($10,x)
        bpl     L515A
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
L515A:  .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        brk
        brk
        ldy     #$00
        cpx     $0202
        lsr     a
        stx     $0320
        .byte   $80
        rts

        .byte   $03
        .byte   $D2
        .byte   $03
        .byte   $6B
        .byte   $03
        ldy     #$E0
        cpx     $0204
        lsr     a
        stx     L6720
        .byte   $80
        rts

        rti

        .byte   $D2
        .byte   $07
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        brk
        .byte   $04
        .byte   $20
L51B5:  brk
        ora     ($02,x)
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $07
        .byte   $67
        .byte   $6B
        .byte   $D2
        cpx     a:$4A
        .byte   $03
        ldy     #$E0
        cpx     $0204
        lsr     a
        stx     $FA20
        .byte   $80
        rts

        rti

        .byte   $D2
        beq     L51D3
L51D3:  bpl     L51B5
        .byte   $92
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        eor     #$25
        ora     ($10,x)
        bpl     L51E6
        .byte   $03
        .byte   $03
        .byte   $03
L51E6:  .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        brk
        brk
        ldy     #$00
        cpx     $0202
        lsr     a
        stx     $0220
        .byte   $80
        rts

        .byte   $02
        .byte   $D2
        .byte   $02
        .byte   $67
        .byte   $02
        ldy     #$E0
        cpx     $0204
        lsr     a
        stx     L4320
        .byte   $80
        rts

        rti

        .byte   $D2
        .byte   $03
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        brk
        .byte   $04
        .byte   $20
L5245:  brk
        ora     ($02,x)
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $03
        .byte   $43
        .byte   $67
        .byte   $D2
        cpx     a:$4A
        .byte   $02
        ldy     #$E0
L5256:  cpx     $0204
        lsr     a
        stx     $FA20
        .byte   $80
        rts

        rti

        .byte   $D2
        beq     L5263
L5263:  bpl     L5245
        .byte   $92
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        eor     #$25
        ora     ($10,x)
        bpl     L5275
        .byte   $02
        .byte   $02
L5275:  .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        brk
        brk
        ldy     #$00
        cpx     $0102
        lsr     a
        stx     $0120
        .byte   $80
        rts

        ora     ($D2,x)
        ora     ($63,x)
        ora     ($A0,x)
        cpx     #$EC
        .byte   $04
        .byte   $02
        lsr     a
        stx     $0320
        .byte   $80
        rts

        rti

        .byte   $D2
        .byte   $02
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        brk
        .byte   $04
        .byte   $20
L52D5:  brk
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        .byte   $02
        .byte   $03
        .byte   $63
        .byte   $D2
        cpx     a:$4A
        ora     ($A0,x)
        cpx     #$EC
        .byte   $04
        .byte   $02
        lsr     a
        stx     $FA20
        .byte   $80
        rts

        rti

        .byte   $D2
        beq     L52F3
L52F3:  bpl     L52D5
        .byte   $92
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        eor     #$25
        ora     ($10,x)
        bpl     L5304
        .byte   $01
L5304:  ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        brk
        brk
        ldy     #$00
        cpx     $0102
        lsr     a
        stx     $0120
        .byte   $80
        rts

        ora     ($D2,x)
        ora     ($23,x)
        ora     ($A0,x)
        cpx     #$EC
        .byte   $04
        .byte   $02
        lsr     a
        stx     $0220
        .byte   $80
        rts

        rti

        .byte   $D2
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     (L0000,x)
        .byte   $04
        .byte   $20
L5365:  brk
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($02,x)
        .byte   $23
        .byte   $D2
        cpx     a:$4A
        ora     ($A0,x)
        cpx     #$EC
        .byte   $04
        .byte   $02
        lsr     a
        stx     $FA20
        .byte   $80
        rts

        rti

        .byte   $D2
        beq     L5383
L5383:  bpl     L5365
        .byte   $92
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        eor     #$25
        ora     ($10,x)
        bpl     L5394
        .byte   $01
L5394:  ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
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
        ldy     #$00
        cpx     a:$02
        lsr     a
        stx     a:L0020
        .byte   $80
        rts

        brk
        .byte   $D2
        brk
        .byte   $02
        brk
        ldy     #$E0
        cpx     $0204
        lsr     a
        stx     $0120
        .byte   $80
        rts

        rti

        .byte   $D2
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
        .byte   $04
        .byte   $20
L53F5:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        ora     ($02,x)
        .byte   $D2
        cpx     a:$4A
        brk
        ldy     #$E0
        cpx     $0204
        lsr     a
        stx     $FA20
        .byte   $80
        rts

        rti

        .byte   $D2
        beq     L5413
L5413:  bpl     L53F5
        .byte   $92
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        eor     #$25
        ora     ($10,x)
        bpl     L5423
L5423:  brk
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
L5441:  brk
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
        ldy     #$00
        cpx     a:$02
        lsr     a
        stx     a:L0020
        .byte   $80
        rts

        brk
        .byte   $D2
        brk
        and     (L0000,x)
        ldy     #$E0
        cpx     $0204
        lsr     a
        stx     a:L0020
        .byte   $80
        rts

        rti

        .byte   $D2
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
        .byte   $04
        .byte   $20
L5485:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        and     ($D2,x)
        cpx     a:$4A
        brk
        ldy     #$E0
        cpx     $0204
        lsr     a
        stx     $FA20
        .byte   $80
        rts

        rti

        .byte   $D2
        beq     L54A3
L54A3:  bpl     L5485
        .byte   $92
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        eor     #$25
        ora     ($10,x)
        bpl     L54B3
L54B3:  brk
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
        ldy     #$00
        cpx     a:$02
        lsr     a
        stx     a:L0020
        .byte   $80
        rts

        brk
        .byte   $D2
        brk
        brk
        brk
        ldy     #$E0
        cpx     $0204
        lsr     a
        stx     a:L0020
        .byte   $80
        rts

        rti

        .byte   $D2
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
        .byte   $04
        .byte   $20
L5515:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        .byte   $D2
        cpx     a:$4A
        brk
        ldy     #$E0
        cpx     $0204
        lsr     a
        stx     $FA20
        .byte   $80
        rts

        rti

        .byte   $D2
        beq     L5533
L5533:  bpl     L5515
        .byte   $92
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        eor     #$25
        ora     ($10,x)
        bpl     L5543
L5543:  brk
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
        lda     a:$C1
        beq     L555A
        jsr     LD55B
L555A:  rts

        jsr     LCAF3
        lda     $29
        ora     $2A
        and     #$01
        bne     L5567
        rts

L5567:  lda     #$16
        jsr     LE659
        lda     $29
        and     #$01
        beq     L557A
        lda     #$00
        sta     $0619
        clv
        bvc     L557F
L557A:  lda     #$01
        sta     $0619
L557F:  lda     #$00
        sta     $77
        sta     $78
        ldy     $0619
        lda     $0618
        sec
        sbc     $CB3E,y
        cmp     #$30
        bcs     L5598
        lda     #$14
        jmp     LE659

L5598:  sta     $0618
        sei
        lda     a:$C1
        sec
        sbc     $CB3E,y
        sta     a:$C1
        cli
        lda     $CB3A,y
        sta     $0B
        lda     $4E
        ora     $4F
        bne     L55B5
        jmp     LCB05

L55B5:  jmp     LA945

        php
        sei
        lda     L6000
        lda     L6080
        plp
        rts

        php
        sei
        lda     L6000
        lda     L6090
        plp
        rts

        sta     $04
        sty     $06
        ldy     #$00
L55D2:  lda     (L0000),y
        sta     ($02),y
        inc     $02
        lda     $05
        sta     ($02),y
        iny
        cpy     $04
        bcc     L55D2
        ldy     $06
        rts

        sta     $04
        sty     $06
        php
        sei
        lda     L6000
        lda     L754F
        lda     L60B0
        lda     L7540
        lda     L7541
        lda     L7551
        lda     L6090
        plp
        ldy     #$00
L5602:  lda     (L0000),y
        beq     L5614
        cmp     #$F0
        bcc     L560E
        lda     #$00
        beq     L5614
L560E:  and     #$0F
        clc
        adc     L6505
L5614:  sta     ($02),y
        inc     $02
        lda     (L0000),y
        beq     L5629
        cmp     #$F0
        bcc     L5624
        lda     #$00
        beq     L5629
L5624:  and     #$70
        clc
        adc     #$70
L5629:  sta     ($02),y
        iny
        cpy     $04
        bcc     L5602
        ldy     $06
        rts

        sta     $04
        sty     $06
        ldy     #$00
L5639:  lda     (L0000),y
        sta     ($02),y
        iny
        lda     (L0000),y
        sta     ($02),y
        iny
        dec     $04
        bne     L5639
        ldy     $06
        rts

        sta     $04
        sty     $06
        ldy     #$00
        lda     $04
        sta     ($02),y
        iny
        lda     $05
        sta     ($02),y
        ldy     $06
        rts

        ldy     #$00
        lda     (L0000),y
L5660:  sta     ($02),y
        inc     $02
        lda     $05
        sta     ($02),y
        iny
        lda     (L0000),y
        cmp     #$FF
        bne     L5660
        rts

        asl     a
        tay
        php
        sei
        lda     L6000
        lda     L754F
        lda     L6090
        lda     L7541
        lda     L7543
        lda     L7552
        lda     L6090
        plp
        lda     L4040,y
        sta     L0000
        lda     L4041,y
        sta     $01
        ldy     #$00
        lda     (L0000),y
        beq     L56B9
        sta     $02
        iny
        lda     (L0000),y
        sta     $03
        iny
        lda     (L0000),y
        sta     $05
        tya
        sec
        adc     L0000
        sta     L0000
        lda     $01
        adc     #$00
        sta     $01
        jsr     LD65C
        iny
        jmp     LD696

L56B9:  rts

        bpl     L56C1
        eor     #$FF
        clc
        adc     #$01
L56C1:  rts

        lda     #$10
        sta     $1C
        lda     #$00
        sta     $1B
        lda     #$00
        tax
        tay
L56CE:  sta     ($1B),y
        iny
        bne     L56CE
        inc     $1C
        inx
        cpx     #$10
        bne     L56CE
        rts

        lda     $25
        sta     $23
        lda     $26
        sta     $24
        sta     $281B
        lda     $2818
        sta     $25
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        sta     $26
        lda     $27
        eor     #$FF
        and     $25
        sta     $29
        lda     $28
        eor     #$FF
        and     $26
        sta     $2A
        lda     $23
        ora     $25
        sta     $27
        lda     $24
        ora     $26
        sta     $28
        rts

        pha
        txa
        pha
        tya
        pha
        lda     L4000
        sta     $0D
        cld
        sta     $280B
        lda     $2808
        sta     $0700
        bpl     L5745
        and     #$40
        bne     L5742
        inc     $AC
        inc     $09
        inc     $13
        bne     L5732
        inc     $14
L5732:  inc     $0F
        bne     L5738
        inc     $10
L5738:  lda     $0F
        and     #$07
        sta     $12
        and     #$03
        sta     $11
L5742:  jmp     LD7D4

L5745:  and     #$40
        bne     L576C
        lda     $09
        bpl     L5750
        jmp     L829B

L5750:  sta     $3000
        inc     $09
        jsr     LD810
        inc     $13
        inc     $0F
        bne     L5762
        inc     $14
        inc     $10
L5762:  lda     $0F
        and     #$07
        sta     $12
        and     #$03
        sta     $11
L576C:  lda     $08BC
        sta     a:$C0
        jsr     LF37E
        lda     a:$C1
        cmp     #$0A
        bcc     L5788
        lda     #$09
        sta     a:$C1
        sta     $51
        lda     #$39
        clv
        bvc     L578A
L5788:  ora     #$30
L578A:  sta     $0618
        lda     a:$C1
        cmp     $51
        beq     L57A0
        sta     $51
        bcc     L57A0
        jsr     LBC16
        lda     #$13
        jsr     LE659
L57A0:  lda     $52
        eor     #$80
        and     a:$C7
        bpl     L57B1
        ldy     #$00
        jsr     LF14C
        jsr     LBC16
L57B1:  lda     $53
        eor     #$80
        and     a:$C8
        bpl     L57C2
        ldy     #$02
        jsr     LF14C
        jsr     LBC16
L57C2:  lda     a:$C7
        sta     $52
        asl     a
        lda     a:$C8
        sta     $53
        ror     a
        lsr     a
        lsr     a
        and     #$30
        sta     $0E
        jsr     LE651
        jsr     LEB1D
        lda     $0D
        bne     L57F6
        php
        sei
        lda     L6000
        lda     L754F
        lda     L60B0
        lda     L7542
        lda     L7543
        lda     L7553
        lda     L60B0
        plp
L57F6:  lda     $0E
        sta     $3C00
L57FB:  sta     $280B
        lda     $2808
        sta     $58
        and     #$40
        beq     L57FB
        sta     $3800
        pla
        tay
        pla
        tax
        pla
        rti

        lda     L6000
        lda     $06A2
        bne     L581E
        jsr     LD85D
        clv
        bvc     L585C
L581E:  cmp     #$03
        bne     L5841
        lda     L754F
        lda     L6090
        lda     L7541
        lda     L7543
        lda     L7552
        lda     L6090
        jsr     LD8CA
        lda     #$00
        sta     $06A2
        lda     #$00
        sta     $06A3
L5841:  lda     $06A2
        cmp     #$01
        bne     L585C
        ldy     #$00
L584A:  lda     #$00
        sta     $2000,y
        iny
        bne     L584A
        lda     #$01
        sta     $06A3
        lda     #$02
        sta     $06A2
L585C:  rts

        lda     L754F
        sta     $B8
        lda     L6090
        sta     $BC
        lda     L7541
        sta     $BA
        lda     L7543
        sta     $BB
        lda     L7553
        sta     $B9
        lda     L6090
        sta     $BD
        jsr     LE0F9
        jsr     LD8CA
        lda     $08
        cmp     #$FB
        beq     L58BD
        cmp     #$EF
        beq     L58BD
        jsr     LE145
        jsr     LE396
        jsr     LE21B
        lda     $0F
        and     #$03
        bne     L58A0
        jsr     LE412
        clv
        bvc     L58B7
L58A0:  cmp     #$01
        bne     L58AA
        jsr     LE41D
        clv
        bvc     L58B7
L58AA:  cmp     #$02
        bne     L58B4
        jsr     LE56F
        clv
        bvc     L58B7
L58B4:  jsr     LE57A
L58B7:  jsr     LE4EE
        jsr     LE10C
L58BD:  lda     $08
        cmp     #$F8
        bne     L58C9
        jsr     LCC7C
        jsr     LCD50
L58C9:  rts

        lda     $07
        beq     L58E8
        asl     a
        tay
        lda     $D8E7,y
        sta     $5A
        lda     $D8E8,y
        sta     $5B
        ldy     #$00
L58DC:  lda     ($5A),y
        sta     $2000,y
        iny
        bne     L58DC
        lda     #$00
        sta     $07
L58E8:  rts

        sbc     $F9D8,y
        cmp     $DAF9,y
        sbc     $F9DB,y
        .byte   $DC
        sbc     $F9DD,y
        dec     $DFF9,x
        brk
        cpx     #$1C
        .byte   $03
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
        brk
        brk
        cpx     #$A0
        dec     $DB,x
        asl     $8D
        eor     #$42
        eor     #$49
        .byte   $92
        eor     ($F4,x)
        cpx     #$00
        cpx     $C3
        .byte   $03
        .byte   $17
        clc
        sed
        cpx     #$8D
        eor     (L0000,x)
        brk
        brk
        brk
        .byte   $92
        eor     #$00
        .byte   $03
        jsr     L6040
        ldy     #$64
        sty     $8E
        eor     ($B1,x)
        dec     $49,x
        dey
        .byte   $DB
L5938:  brk
        brk
        cpx     $C3
        .byte   $03
        .byte   $17
        bpl     L5938
        cpx     #$8D
        .byte   $64
        ldy     L4108
        sta     ($60,x)
        ldy     #$00
        .byte   $FF
        cpx     #$A0
        .byte   $FA
        dec     $06,x
        eor     #$8D
        eor     ($8D,x)
        sta     $9249
        .byte   $DB
        brk
        brk
        brk
        ldy     #$E0
        cpx     $0604
        lsr     a
        stx     $B249
        dec     $49,x
        .byte   $92
        .byte   $FF
        .byte   $80
        brk
        jsr     L6000
        .byte   $80
        ldy     #$C0
        cpx     #$00
        eor     ($6A,x)
        stx     a:L0000
        .byte   $03
        .byte   $02
        and     $FF
        brk
        brk
        eor     ($A0,x)
        cpx     #$E9
        .byte   $F7
        .byte   $DB
        brk
L5984:  brk
        brk
        brk
        brk
        cpx     #$00
        cpx     #$00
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
        brk
        .byte   $4B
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
        brk
        .byte   $FF
        .byte   $03
        cpx     #$6D
        bcc     L5984
        cmp     $DBFE,y
        brk
        brk
        brk
        brk
        brk
        .byte   $FC
        brk
        cpy     #$00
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
        .byte   $4B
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
L59D6:  brk
        brk
        .byte   $17
        dec     $A0,x
        brk
        brk
        eor     $AC
        beq     L59D6
        .byte   $FA
        .byte   $FF
        brk
        brk
        brk
        brk
        brk
        sty     $02D6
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
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        brk
        brk
        ldy     #$01
        cpx     $0302
        lsr     a
        stx     $0741
        .byte   $80
        rts

        .byte   $0B
        .byte   $D2
        .byte   $0F
        .byte   $FF
        .byte   $13
        ldy     #$E0
        cpx     $0204
        lsr     a
        stx     $DB41
        .byte   $80
        rts

        rti

        .byte   $D2
        .byte   $97
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        brk
        .byte   $04
        .byte   $41
L5A4C:  ora     ($02,x)
        .byte   $03
        .byte   $07
        .byte   $0B
        .byte   $0F
        .byte   $13
        .byte   $97
        .byte   $DB
        .byte   $FF
        .byte   $D2
        cpx     a:$4A
        .byte   $13
        ldy     #$E0
        cpx     $0204
        lsr     a
        stx     $FA41
        .byte   $80
        rts

        rti

        .byte   $D2
        beq     L5A6A
L5A6A:  bpl     L5A4C
        .byte   $92
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        eor     #$25
        ora     ($10,x)
        bpl     L5A8D
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
L5A84:  .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        brk
        cpx     #$00
        brk
L5A8D:  ora     #$0C
        .byte   $54
        sta     $DBBE,y
        brk
        brk
        brk
        brk
        brk
        .byte   $1C
        brk
        .byte   $4B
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
        brk
        .byte   $FF
        .byte   $03
        cpx     #$6D
        bcc     L5A84
        cmp     $DBFE,y
        brk
        brk
        brk
        brk
        brk
        .byte   $FC
        brk
        cpy     #$00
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
        .byte   $4B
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
L5AD6:  brk
        brk
        .byte   $17
        brk
        ldy     #$00
        brk
        eor     $AC
        beq     L5AD6
        .byte   $FA
        .byte   $FF
        brk
        brk
        brk
        brk
        brk
        sty     $0200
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
        brk
        beq     L5B66
        .byte   $DA
        .byte   $DB
        cpy     L4A02
        stx     L4A41
        .byte   $92
        stx     $D625
        beq     L5B0A
L5B0A:  .byte   $92
        .byte   $92
        ldx     $DB,y
        .byte   $92
        .byte   $02
        .byte   $92
        stx     $9292
        .byte   $92
        .byte   $92
        and     $92
        .byte   $92
        brk
        .byte   $92
        .byte   $92
        ldx     $DB,y
        .byte   $92
        .byte   $02
        .byte   $92
        stx     $9292
        .byte   $92
        .byte   $92
        and     $92
        .byte   $92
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
        .byte   $92
        brk
        and     L0000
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
        .byte   $92
        brk
        and     L0000
        brk
        brk
        lda     ($E0),y
        ldx     $DB,y
        eor     #$A0
        pla
        .byte   $DB
        .byte   $44
        lsr     a
        .byte   $92
        .byte   $02
        and     $E0
        lda     L4A00
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        .byte   $02
        lsr     a
        lsr     a
        and     $25
        and     $25
L5B66:  and     $25
        and     L0000
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        .byte   $02
        lsr     a
        lsr     a
        and     $25
        and     $25
        and     $25
        and     $25
        .byte   $FF
        brk
        brk
        eor     ($A0,x)
        cpx     #$E9
        .byte   $F7
        .byte   $DB
        brk
L5B84:  cpx     $8060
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
        bcc     L5B84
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
L5BD6:  brk
        brk
        .byte   $17
        and     $E0
        brk
        brk
        eor     $AC
        beq     L5BD6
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
        brk
        beq     L5C65
        lda     ($DA),y
        cpy     $8C25
        cmp     $09,x
        pla
        adc     L4825
        .byte   $DA
        beq     L5C0A
L5C0A:  adc     $B16D
        .byte   $DA
        adc     L6D25
        cmp     $6D,x
        adc     L6D6D
        pha
        adc     a:$6D
        adc     $B16D
        .byte   $DA
        adc     L6D25
        cmp     $6D,x
        adc     L6D6D
        pha
        adc     a:$6D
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
        adc     L4800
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
        adc     L4800
        brk
        brk
        brk
        .byte   $4B
        cpx     #$B6
        .byte   $DA
        eor     #$A0
        ora     $DB
        .byte   $44
        pla
        adc     $2825
        cpx     #$AD
        brk
        sty     $8C8C
        sty     $258C
        sty     L488C
        pha
        pha
L5C65:  pha
        pha
        pha
        pha
        brk
        sty     $8C8C
        sty     $258C
        sty     L488C
        pha
        pha
        pha
        pha
        pha
        pha
        pha
        .byte   $FF
        brk
        brk
        eor     ($A0,x)
        cpx     #$E9
        .byte   $F7
        .byte   $DB
        brk
L5C84:  cpx     $8060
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
        adc     a:$25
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
        pha
        .byte   $FF
        .byte   $03
        cpx     #$6D
        bcc     L5C84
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
        .byte   $4B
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
L5CD6:  brk
        brk
        .byte   $17
        pha
        cpx     #$00
        brk
        eor     $AC
        beq     L5CD6
        .byte   $FA
        .byte   $FF
        brk
        brk
        brk
        brk
        brk
        sty     L4B48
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
        brk
        beq     L5D66
        dec     $DB,x
        cpy     L6944
        .byte   $92
        eor     ($44,x)
        sta     L498E
        .byte   $D7
        beq     L5D0A
L5D0A:  sta     $D68D
        .byte   $DB
        sta     $8D44
        .byte   $92
        sta     $8D8D
        sta     $8D49
        sta     $8D00
        sta     $DBD6
        sta     $8D44
        .byte   $92
        sta     $8D8D
        sta     $8D49
        sta     a:L0000
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        sta     L4900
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
        sta     L4900
        brk
        brk
        brk
        iny
        cpx     #$B6
        .byte   $DB
        eor     #$A0
        sty     $DB
        .byte   $44
        .byte   $44
        sta     $2544
        cpx     #$AD
        brk
        adc     #$69
        adc     #$69
        adc     #$44
        adc     #$69
        eor     #$49
        eor     #$49
L5D66:  eor     #$49
        eor     #$00
        adc     #$69
        adc     #$69
        adc     #$44
        adc     #$69
        eor     #$49
        eor     #$49
        eor     #$49
        eor     #$49
        .byte   $FF
        brk
        brk
        eor     ($A0,x)
        cpx     #$E9
        .byte   $F7
        .byte   $DB
        brk
L5D84:  cpx     $8060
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
        sta     a:$93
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
        eor     #$FF
        .byte   $03
        cpx     #$6D
        bcc     L5D84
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
L5DD6:  brk
        brk
        .byte   $17
        eor     #$E0
        brk
        brk
        eor     $AC
        beq     L5DD6
        .byte   $FA
        .byte   $FF
        brk
        brk
        brk
        brk
        brk
        sty     $9349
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
        brk
        beq     L5E66
        .byte   $DA
        .byte   $DB
        cpy     L4A02
        stx     L4A41
        .byte   $92
        stx     $D625
        beq     L5E0A
L5E0A:  adc     $D490
        cmp     $DBFE,y
        brk
        ora     #$0C
        .byte   $54
        sta     $DBBE,y
        brk
        brk
        brk
        .byte   $64
        tay
        cpx     $F5F0
        .byte   $DB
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
        .byte   $42
        .byte   $82
        .byte   $C3
        .byte   $EB
        .byte   $D3
        .byte   $DB
        brk
        asl     a
        .byte   $12
        asl     $5B,x
        .byte   $BB
        .byte   $DB
        brk
        brk
        brk
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        .byte   $02
        lsr     a
        lsr     a
        and     $25
        and     $25
        and     $25
        and     L0000
        lda     ($E0),y
        ldx     $DB,y
        lda     ($8D),y
        pla
        pla
        .byte   $44
        rol     $92
        and     $25
        cpy     a:$F0
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        .byte   $02
        lsr     a
        lsr     a
        and     $25
        and     $25
L5E66:  and     $25
        and     L0000
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        .byte   $02
        lsr     a
        lsr     a
        and     $25
        and     $25
        and     $25
        and     $25
        .byte   $FF
        brk
        brk
        eor     ($A0,x)
        cpx     #$E9
        .byte   $F7
        .byte   $DB
        brk
L5E84:  brk
        brk
        brk
        brk
        cpx     #$00
        cpx     #$00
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
        brk
        .byte   $4B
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
        brk
        .byte   $FF
        .byte   $03
        cpx     #$6D
        bcc     L5E84
        cmp     $DBFE,y
        brk
        brk
        brk
        brk
        brk
        .byte   $FC
        brk
        cpy     #$00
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
        .byte   $4B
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
L5ED6:  brk
        brk
        .byte   $17
        .byte   $92
        .byte   $FF
        brk
        brk
        eor     $AC
        beq     L5ED6
        .byte   $FA
        .byte   $FF
        brk
        brk
        brk
        brk
        brk
        sty     $02D6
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
L5F4C:  brk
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
        bpl     L5F4C
        .byte   $92
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        eor     #$25
        ora     ($10,x)
        bpl     L5F8D
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
L5F84:  .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        brk
        cpx     #$00
        brk
L5F8D:  ora     #$0C
        .byte   $54
        sta     $DBBE,y
        brk
        brk
        brk
        brk
        brk
        .byte   $1C
        brk
        .byte   $4B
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
        brk
        .byte   $FF
        .byte   $03
        cpx     #$6D
        bcc     L5F84
        cmp     $DBFE,y
        brk
        brk
        brk
        brk
        brk
        .byte   $FC
        brk
        cpy     #$00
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
        .byte   $4B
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
L5FD6:  brk
        brk
        .byte   $17
        brk
        ldy     #$00
        brk
        eor     $AC
        beq     L5FD6
        .byte   $FA
        .byte   $FF
        brk
        brk
        brk
        brk
        brk
        sty     $0200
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
L6040:  brk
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
L6054:  brk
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
        .byte   $E0
L6080:  sbc     #$F7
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
        and     L0020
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
        .byte   $AD
        .byte   $54
L62B3:  asl     $A0
        brk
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
        and     (L0020),y
        eor     (L0020,x)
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

        adc     (L0020,x)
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
        adc     (L0020),y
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
        ora     (L0000,x)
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
        .byte   $AD
        .byte   $74
L6505:  asl     $C9
        .byte   $0C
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
        lda     L754F
        lda     L6090
        lda     L7541
        lda     L7543
        lda     L7552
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
L6720:  iny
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
        lda     L754F
        lda     L60B0
        lda     L7540
        lda     L7542
        lda     L7554
        lda     L60A0
        plp
        lda     L765C,x
        sta     $065B,y
        lda     L765D,x
        sta     $065C,y
        lda     L765E,x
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
L6918:  tay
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
        .byte   $50
L6944:  .byte   $13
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
L6B20:  jsr     LEB8C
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
L6D24:  .byte   $46
L6D25:  pla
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
L6D6B:  .byte   $B9
L6D6C:  .byte   $F9
L6D6D:  cpx     $BDAA
        .byte   $FB
        php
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
        .byte   $99
        .byte   $A2
L6F41:  php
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
        .byte   $BD
        tax
L6F6D:  php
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
L7000:  ldx     #$00
        ldy     $61
L7004:  lda     $0800,x
        jsr     LF1B8
        inx
        cpx     #$05
        bne     L7004
L700F:  rts

        lda     $0848,y
        cmp     $0848,x
        bne     L702A
        inx
        iny
        lda     $0848,y
        cmp     $0848,x
        bne     L702A
        inx
        iny
        lda     $0848,y
        cmp     $0848,x
L702A:  rts

        lda     $0800
        cmp     $0848,x
        bne     L7043
        inx
        lda     $0801
        cmp     $0848,x
        bne     L7043
        inx
        lda     $0802
        cmp     $0848,x
L7043:  rts

        ldy     #$1E
L7046:  lda     $0847,y
        sta     $0865,y
        dey
        bne     L7046
        lda     #$00
        sta     $0669
        lda     #$06
        sta     $63
        lda     #$00
        sta     $61
        clc
        adc     #$19
        tay
L7060:  ldx     $61
        sty     $62
        lda     $0866,x
        cmp     $0866,y
        bne     L707E
        inx
        iny
        .byte   $BD
L706F:  ror     $08
        cmp     $0866,y
        bne     L707E
        inx
        iny
        lda     $0866,x
        cmp     $0866,y
L707E:  bcs     L7084
        lda     $62
        sta     $61
L7084:  lda     $62
        sec
        sbc     #$05
        tay
        bne     L7060
        lda     #$03
        sta     $64
        ldx     $61
        ldy     $0669
L7095:  lda     $0866,x
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        ora     #$30
        sta     $0979,y
        iny
        lda     $0866,x
        and     #$0F
        ora     #$30
        sta     $0979,y
        lda     #$00
        sta     $0866,x
        iny
        inx
        dec     $64
        bne     L7095
        lda     $0669
        sty     $0669
        lsr     a
        tay
        lda     $0867,x
        jsr     LF0F9
        sta     $09DB,y
        lda     $0867,x
        lsr     $0866,x
        ror     a
        lsr     $0866,x
        ror     a
        lsr     a
        lsr     a
        lsr     a
        jsr     LF0F9
        sta     $09DA,y
        lda     $0866,x
        jsr     LF0F9
        sta     $09D9,y
        dec     $63
        beq     L70EC
        jmp     LF058

L70EC:  rts

        cmp     #$5F
        bcs     L70F6
        sec
        sbc     #$41
        bcs     L70F8
L70F6:  lda     #$1F
L70F8:  rts

        and     #$1F
        clc
        adc     #$41
        cmp     #$5F
        bcc     L7104
        lda     #$20
L7104:  rts

        lda     $75,x
        asl     a
        adc     #$06
        tay
        jsr     LF14C
        jsr     LF17D
        lda     #$00
        jsr     LEE7C
        lda     #$01
        jsr     LEE7C
        ldy     #$00
        ldx     #$14
L711F:  lda     $06CE,y
        cmp     #$1E
        lda     $06CD,y
        adc     #$00
        sta     $08AC,x
        lda     $06CC,y
        adc     #$00
        sta     $08AB,x
        lda     $06CB,y
        adc     #$00
        sta     $08AA,x
        inx
        inx
        inx
        iny
        iny
        iny
        iny
        cpy     #$0C
        bcc     L711F
        lda     #$02
        jmp     LEE7C

        lda     $08AA,y
        clc
        adc     #$01
        sta     $08AA,y
        bcc     L715F
        lda     $08AB,y
        adc     #$00
        sta     $08AB,y
L715F:  rts

        txa
        pha
        sty     $65
        ldx     #$00
        lda     #$0A
L7168:  cmp     $65
        beq     L716E
        bcs     L7176
L716E:  clc
        adc     #$0A
        inx
        cpx     #$07
        bne     L7168
L7176:  txa
        jsr     LEE7C
        pla
        tax
        rts

        txa
        ldy     #$1E
        tax
        sty     $63
        lda     $06C9,x
        sta     $62
        lda     $06C7,x
        cmp     #$1E
        bcc     L7196
        rol     $62
        cmp     #$2D
        clv
        bvc     L719A
L7196:  rol     $62
        cmp     #$0F
L719A:  rol     $62
        asl     $62
        lda     $62
        cmp     #$2E
        bcc     L71AE
        cmp     #$60
        bcc     L71AC
        lda     #$30
        bne     L71AE
L71AC:  lda     #$2E
L71AE:  clc
        adc     $63
        tay
        jsr     LF14C
        jmp     LF160

        stx     $66
        sta     $0848,y
        ldx     $54
        sta     $0820,x
        inx
        tya
        sta     $0820,x
        inx
        cpx     #$28
        bcc     L71CE
        ldx     #$00
L71CE:  stx     $54
        iny
        ldx     $66
        rts

        pha
        lsr     a
        bcc     L71DB
        jsr     LF277
L71DB:  pla
        pha
        and     #$02
        bne     L71E4
        jmp     LF254

L71E4:  ldx     #$00
        txa
L71E7:  sta     $08AA,x
        sta     $0914,x
        inx
        cpx     #$0E
        bcc     L71E7
L71F2:  lda     $08AA,x
        sta     $0914,x
        inx
        cpx     #$14
        bcc     L71F2
        lda     #$00
L71FF:  sta     $08AA,x
        sta     $0914,x
        inx
        cpx     #$50
        bcc     L71FF
        ldx     #$00
L720C:  lda     #$FF
        sta     $08A2,x
        stx     $74
        jsr     LEC96
        lda     $74
        jsr     LEE23
        ldx     $74
        ldy     #$00
L721F:  lda     $08FB,y
        sta     $3400
        sta     ($72),y
        jsr     LF2DD
        iny
        cpy     #$10
        bcc     L721F
        inx
        cpx     #$08
        bcc     L720C
L7234:  txa
        pha
        jsr     LEE23
        pla
        tax
        ldy     #$00
L723D:  lda     #$FF
        sta     $3400
        sta     ($72),y
        jsr     LF2DD
        iny
        cpy     #$10
        bcc     L723D
        inx
        cpx     #$1E
        bcc     L7234
        jsr     LEECE
        pla
        pha
        and     #$04
        beq     L726C
        lda     $EB25
        sta     $08BC
        lda     $EB26
        sta     $08BA
        lda     $EB27
        sta     $08BB
L726C:  pla
        and     #$05
        beq     L7276
        lda     #$01
        jsr     LEE7C
L7276:  rts

        lda     #$07
        sta     $08B9
        lda     #$D0
        sta     $08B8
        ldx     #$00
        ldy     #$00
L7285:  lda     $F2FA,x
        inx
        jsr     LF2CF
        lda     $F2FA,x
        inx
        jsr     LF2CF
        lda     $F2FA,x
        inx
        jsr     LF2CF
        lda     $F2FA,x
        inx
        jsr     LF0ED
        sta     $61
        lda     $F2FA,x
        inx
        jsr     LF0ED
        asl     a
        asl     a
        asl     a
        asl     a
        rol     $61
        asl     a
        rol     $61
        sta     $62
        lda     $F2FA,x
        inx
        jsr     LF0ED
        ora     $62
        sta     $62
        lda     $61
        jsr     LF2CF
        lda     $62
        jsr     LF2CF
        cpy     #$1E
        bne     L7285
        rts

        sta     $3400
        sta     $25E0,y
        sta     $0848,y
        iny
        jsr     LF2DD
        rts

        pha
        txa
        pha
        lda     #$0F
L72E2:  pha
        sec
        lda     #$08
L72E6:  ldx     #$BB
L72E8:  dex
        bne     L72E8
        sbc     #$01
        bne     L72E6
        pla
        lsr     a
        bne     L72E2
        pla
        tax
        pla
        sta     $3000
        rts

        ora     (L0000,x)
        brk
        .byte   $54
        eor     $54
        brk
        sta     L0000,x
        .byte   $52
        eor     #$53
        brk
        bcc     L7309
L7309:  .byte   $54
        eor     $54
        brk
        sta     L0000
        .byte   $52
        eor     #$53
        brk
        .byte   $80
        brk
        .byte   $54
        eor     $54
        brk
        adc     L0000,x
        .byte   $52
        eor     #$53
        brk
        bvs     L7321
L7321:  .byte   $4B
        lsr     $54
        brk
        adc     L0000
        lsr     L414C
        brk
        rts

        brk
        .byte   $4B
        eor     $4D
        brk
        eor     L0000,x
        .byte   $44
        eor     $53
        brk
        bvc     L7339
L7339:  .byte   $47
        lsr     $4D
        brk
        eor     L0000
        eor     $44
        jsr     L4000
        brk
        .byte   $42
        eor     ($46,x)
        brk
        and     L0000,x
        lsr     a
        eor     a:$52
        bmi     L7351
L7351:  .byte   $52
        .byte   $42
        .byte   $44
        brk
        and     L0000
        jmp     L5256

        .byte   $43
        .byte   $4F
        bvc     L73B7
        .byte   $52
        eor     #$47
        pha
        .byte   $54
        jsr     L4328
        and     #$20
        and     ($39),y
        sec
        sec
        jsr     L5441
        eor     ($52,x)
        eor     #$20
        .byte   $47
        eor     ($4D,x)
        eor     $53
        bit     L4920
        lsr     $2E43
        ldy     #$00
        ldx     #$01
L7382:  lda     $0700
        cpx     #$01
        beq     L738A
        lsr     a
L738A:  lsr     a
        lda     $C5,x
        and     #$1F
        bcc     L73A8
        beq     L73A3
        cmp     #$1B
        bcs     L73A1
        pha
        lda     $C9
        and     #$07
        cmp     #$07
        pla
        bcc     L73A3
L73A1:  sbc     #$01
L73A3:  sta     $C5,x
        jmp     LF3E1

L73A8:  cmp     #$1B
        bcs     L73B5
        lda     $C5,x
        adc     #$20
        bcc     L73A3
        beq     L73B5
        clc
L73B5:  lda     #$1F
L73B7:  sta     $C5,x
        bcs     L73E1
        iny
        txa
        beq     L73CB
        lda     $C0
        and     #$0C
        lsr     a
        lsr     a
        beq     L73D3
        adc     #$02
        bne     L73D3
L73CB:  lda     $C0
        and     #$10
        beq     L73D3
        lda     #$01
L73D3:  sec
        pha
        adc     $C2
        sta     $C2
        pla
        sec
        adc     $C4
        sta     $C4
        inc     $C7,x
L73E1:  dex
        bpl     L7382
        tya
        beq     L7428
        lda     $C0
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        eor     #$07
        beq     L7424
        tay
        lda     $C2
L73F5:  sec
L73F6:  sbc     $F407,y
        bmi     L740F
        sta     $C2
        inc     $C3
        cpy     #$04
        bne     L73F5
        inc     $C3
        bcs     L73F6
        .byte   $7F
        .byte   $7F
        .byte   $03
        ora     $04
        .byte   $04
        .byte   $02
        .byte   $7F
L740F:  lda     $C0
        and     #$03
        eor     #$FF
        clc
        adc     $C4
        bcs     L7422
        adc     $C3
        bmi     L7428
        sta     $C3
        lda     #$00
L7422:  inc     $C1
L7424:  sta     $C4
        bne     L740F
L7428:  inc     $C9
        lda     $C9
        lsr     a
        bcs     L745C
        lda     $C7
        ora     $C8
        beq     L745C
        cmp     #$10
        bcc     L744C
        ldx     #$01
L743B:  lda     $C7,x
        beq     L7447
        cmp     #$10
        bcc     L7447
        adc     #$EF
        sta     $C7,x
L7447:  dex
        bpl     L743B
        bmi     L745C
L744C:  ldx     #$01
L744E:  lda     $C7,x
        beq     L7459
        clc
        adc     #$EF
        sta     $C7,x
        bmi     L745C
L7459:  dex
        bpl     L744E
L745C:  rts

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
L7540:  brk
L7541:  brk
L7542:  brk
L7543:  brk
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
L754F:  brk
        brk
L7551:  brk
L7552:  brk
L7553:  brk
L7554:  brk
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
L765C:  brk
L765D:  brk
L765E:  brk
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
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        .byte   $B7
        brk
        brk
        .byte   $80
        brk
        .byte   $80
        .byte   $0E
        .byte   $D7
