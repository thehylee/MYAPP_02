; da65 V2.19 - Git 2fa92f9
; Created:    2026-12-25 03:03:16
; Input file: rom\bank3_0.bin
; Page:       1


        .setcpu "6502"

L0000           := $0000
L0020           := $0020
L2010           := $2010
L2080           := $2080
L5007           := $5007
L6D6C           := $6D6C
L8818           := $8818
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
LCB98           := $CB98
LCBBE           := $CBBE
LCBC0           := $CBC0
LCC7C           := $CC7C
LCD50           := $CD50
LD552           := $D552
LD64A           := $D64A
LD670           := $D670
LE649           := $E649
LE659           := $E659
LE7E4           := $E7E4
LF14C           := $F14C
        .byte   $64
        bcs     L4008
        lda     #$64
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
        cmp     $F8,y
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
        .byte   $44
        eor     $5E,x
        .byte   $6F
        .byte   $77
        dey
        brk
        .byte   $12
        bmi     L4087
        .byte   $42
        lsr     $6054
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
        brk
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
        ror     $706F
        .byte   $6F
        ror     $706F
        .byte   $6F
        ror     $706F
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
        jmp     (L6D6C)

        .byte   $6F
        ror     $706F
        .byte   $6F
        ror     $706F
        .byte   $6F
        ror     $706F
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
        lda     #$14
        jmp     LE659

L4325:  sta     $0618
        sei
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
        sta     $06E0
        sta     $06E1
        ldx     #$06
L4712:  lda     $06E0
        clc
        adc     $08AA,x
        sta     $06E0
        lda     $06E1
        adc     $08AB,x
        sta     $06E1
        bcc     L4731
        lda     #$FF
        sta     $06E1
        sta     $06E0
        bne     L4737
L4731:  inx
        inx
        cpx     #$0E
        bcc     L4712
L4737:  lda     $06E0
        ora     $06E1
        bne     L4744
        lda     #$01
        sta     $06E0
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
        rol     L0020
        rol     $21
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
        sbc     #$00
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
        lda     $06D8
        adc     $06D8
        sta     $06D8
        lda     $06D7
        adc     $06D7
        sta     $06D7
        dex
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
        sbc     $06E0
        sta     $06DE
        lda     $06DF
        sbc     $06E1
        sta     $06DF
        jmp     LC90F

L48F5:  lda     $06DE
        cmp     $06E0
        lda     $06DF
        sbc     $06E1
        bcc     L4912
        sta     $06DF
        lda     $06DE
        sbc     $06E0
        sta     $06DE
        inc     $06DC
L4912:  dey
        bne     L48D2
        rts

        jsr     LCA1A
        lda     #$00
        sta     $21
        sta     $22
        ldx     #$02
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
L498D:  lda     $CBFF,y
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
        bcc     L49D2
        eor     #$FF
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
        adc     $1C
        sta     $1C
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
L4A40:  lda     $1D
        clc
        adc     #$10
        sta     $1D
        bcc     L4A4B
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
        rts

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
        lda     $08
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
        sbc     $62B3,x
        brk
        .byte   $C3
        .byte   $D3
        .byte   $F2
        inc     $62B3,x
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
