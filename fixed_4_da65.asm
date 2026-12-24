; da65 V2.19 - Git 2fa92f9
; Created:    2026-12-25 03:03:16
; Input file: rom\fixed_4.bin
; Page:       1


        .setcpu "6502"

L0000           := $0000
L2010           := $2010
L2080           := $2080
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
LBF8F           := $BF8F
LD007           := $D007
LD552           := $D552
LD64A           := $D64A
LD670           := $D670
LE649           := $E649
LE659           := $E659
LE7E4           := $E7E4
LF14C           := $F14C
        beq     LBF8F
        .byte   $BB
        asl     $B5
        .byte   $77
        bne     LC017
        cpx     #$00
        bne     LC00B
        lda     $06B9,x
        cmp     #$64
        bcs     LC008
        lda     #$64
        sta     $06B9,x
LC008:  clv
        bvc     LC017
LC00B:  lda     $06B9,x
        cmp     #$8C
        bcs     LC017
        lda     #$8C
        sta     $06B9,x
LC017:  lda     $35,x
        beq     LC027
        lda     $06B9,x
        cmp     #$46
        bcs     LC027
        lda     #$46
        sta     $06B9,x
LC027:  rts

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
        bcs     LC040
LC040:  .byte   $1A
        .byte   $44
        eor     $5E,x
        .byte   $6F
        .byte   $77
        dey
        brk
        .byte   $12
        bmi     LC087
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
        bpl     LC094
        asl     $2420,x
        rol     $2A
        brk
        bpl     LC09C
        asl     $2420,x
        rol     $2A
LC087:  brk
        .byte   $0F
        asl     $19,x
        .byte   $1B
        asl     $221F,x
        brk
        .byte   $0F
        asl     $19,x
        .byte   $1B
LC094:  asl     $221F,x
        brk
        .byte   $0F
        asl     $19,x
        .byte   $1B
LC09C:  asl     $221F,x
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
        bpl     LC105
        bpl     LC107
        bpl     LC109
        bpl     LC10B
        bpl     LC10D
        bpl     LC10D
        .byte   $0B
        .byte   $14
        ora     $05,x
        .byte   $04
        .byte   $03
        .byte   $02
        ora     (L0000,x)
LC105:  brk
        brk
LC107:  brk
        brk
LC109:  brk
        brk
LC10B:  brk
        .byte   $29
LC10D:  and     #$47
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
        beq     LC1C9
        cmp     #$FC
        beq     LC1D5
        cmp     #$FB
        beq     LC17A
        cmp     #$EF
        beq     LC17A
        cmp     #$EE
        beq     LC17A
        cmp     #$F0
        bne     LC179
        jmp     LC3E5

LC179:  rts

LC17A:  jsr     LD552
        lda     $067D
        beq     LC196
        lda     $0F
        and     #$3F
        bne     LC193
        dec     $067D
        lda     $067D
        bne     LC193
        jmp     LC1BA

LC193:  clv
        bvc     LC1AB
LC196:  lda     $14
        cmp     #$04
        bne     LC1AB
        lda     $13
        cmp     #$20
        beq     LC1A8
        jmp     LC1AB

        clv
        bvc     LC1AB
LC1A8:  jmp     LC1BA

LC1AB:  jsr     LC228
        cmp     #$00
        beq     LC1B9
        lda     #$00
        sta     $067D
        beq     LC1BA
LC1B9:  rts

LC1BA:  lda     $08
        cmp     #$FB
        bne     LC1C6
        jmp     LA88F

        clv
        bvc     LC1C9
LC1C6:  jmp     LA864

LC1C9:  lda     $0619
        cmp     #$03
        bcc     LC227
        inx
        lda     $77,x
        beq     LC227
LC1D5:  jsr     LD552
        jsr     LC228
        cmp     #$00
        bne     LC1E8
        lda     $0F
        bne     LC1FD
        dec     $0681
        bne     LC1FD
LC1E8:  lda     #$00
        sta     $77
        sta     $78
        sta     $0677
        sta     $0678
        sta     $0679
        sta     $067A
        jmp     LCA8C

LC1FD:  ldy     #$00
        lda     $0F
        and     #$07
        bne     LC213
        lda     $0630
        sec
        sbc     $89,x
        beq     LC213
        ldy     #$04
        bcs     LC213
        ldy     #$08
LC213:  lda     $0F
        and     #$07
        bne     LC225
        lda     $0631
        sec
        sbc     $8F,x
        beq     LC225
        tya
        ora     #$01
        tay
LC225:  sty     $29,x
LC227:  rts

LC228:  lda     $066F
        beq     LC235
        dec     $066F
        lda     #$00
        clv
        bvc     LC246
LC235:  lda     $27
        and     #$08
        beq     LC246
        lda     $28
        and     #$04
        beq     LC246
        lda     #$28
        sta     $066F
LC246:  rts

        ldx     #$00
        lda     $08
        cmp     #$00
        bne     LC251
        ldx     #$01
LC251:  lda     $08
        cmp     #$F7
        bne     LC259
        ldx     #$01
LC259:  cpx     #$01
        beq     LC260
        jmp     LC2EA

LC260:  lda     $0F
        and     #$7F
        bne     LC2A5
        ldx     #$00
LC268:  lda     $77,x
        bne     LC2A0
        lda     $4E,x
        bne     LC2A0
        stx     $1B
        lda     #$01
        sec
        sbc     $064B
        sta     $064B
        bne     LC298
        lda     a:$C1
        bne     LC28D
        clc
        lda     #$40
        adc     $1B
        jsr     LD670
        clv
        bvc     LC295
LC28D:  clc
        lda     #$44
        adc     $1B
        jsr     LD670
LC295:  clv
        bvc     LC2A0
LC298:  clc
        lda     #$42
        adc     $1B
        jsr     LD670
LC2A0:  inx
        cpx     #$02
        bcc     LC268
LC2A5:  ldx     #$00
LC2A7:  lda     $0663,x
        bmi     LC2D9
        jsr     LE7E4
        lda     $0663,x
        bpl     LC2D9
        jsr     LAFF4
        lda     $77
        ora     $78
        bne     LC2D9
        lda     $4E
        ora     $4F
        bne     LC2D9
        ldy     $BA76,x
        lda     $0663,y
        bpl     LC2D9
        lda     #$00
        sta     $066D
        sta     a:$C2
        sta     a:$C3
        jmp     LA5AD

LC2D9:  inx
        cpx     #$02
        bcc     LC2A7
        jsr     LC2EB
        lda     $4E
        ora     $4F
        beq     LC2EA
        jsr     LA4E0
LC2EA:  rts

LC2EB:  ldx     #$00
LC2ED:  lda     $77,x
        bne     LC30A
        lda     $0663,x
        bpl     LC30A
        lda     $4E,x
        cmp     #$0A
        bcs     LC30A
        lda     a:$C1
        beq     LC30A
        lda     $29,x
        and     #$01
        beq     LC30A
        jsr     LC310
LC30A:  inx
        cpx     #$02
        bcc     LC2ED
        rts

LC310:  lda     #$16
        jsr     LE659
        lda     $0618
        sec
        sbc     LCB3E
        cmp     #$30
        bcs     LC325
        lda     #$14
        jmp     LE659

LC325:  sta     $0618
        sei
        lda     a:$C1
        sec
        sbc     LCB3E
        sta     a:$C1
        cli
        jsr     LBC16
        lda     #$00
        sta     $0B
        sta     $0619
        lda     $77
        beq     LC34D
        lda     $78
        beq     LC34D
        lda     #$01
        sta     $0B
        sta     $0619
LC34D:  stx     $1C
        lda     #$48
        clc
        adc     $1C
        jsr     LD670
        jsr     LBCD3
        lda     $4E,x
        bne     LC382
        txa
        eor     #$01
        tay
        lda     $2F,y
        cmp     #$06
        bcc     LC36D
        lda     #$02
        bne     LC377
LC36D:  cmp     #$03
        bcc     LC375
        lda     #$01
        bne     LC377
LC375:  lda     #$00
LC377:  sta     $75,x
        jsr     LAC1B
        jsr     LAFF4
        clv
        bvc     LC390
LC382:  lda     #$03
        sta     $75,x
        lda     #$00
        sta     $4E,x
        jsr     LAD62
        jsr     LAFF4
LC390:  rts

        lda     $14
        cmp     #$01
        bcc     LC3E4
        lda     $0645
        cmp     #$14
        bne     LC3A4
        jsr     LCC7C
        jsr     LCD50
LC3A4:  inc     $0644
        lda     $0644
        cmp     #$08
        bcc     LC3E4
        lda     #$00
        sta     $0644
        lda     $0645
        cmp     #$14
        beq     LC3E4
        lda     $0645
        asl     a
        tay
        lda     LCF9E,y
        sta     $47
        lda     LCF9F,y
        sta     $48
        ldy     #$00
LC3CB:  lda     ($47),y
        sta     $2000,y
        iny
        cpy     #$8F
        bcc     LC3CB
        inc     $0645
        lda     $0645
        cmp     #$0A
        bne     LC3E4
        lda     #$14
        sta     $0645
LC3E4:  rts

LC3E5:  jsr     LD552
        lda     $08
        cmp     #$F0
        beq     LC3EF
        rts

LC3EF:  jsr     LC228
        cmp     #$00
        beq     LC3FB
        lda     #$3B
        sta     $067F
LC3FB:  dec     $067E
        lda     $067E
        cmp     #$00
        beq     LC408
        jmp     LC453

LC408:  ldx     #$00
        lda     #$1D
        sta     $067E
        inc     $067F
        ldy     $067F
        cpy     #$27
        bcc     LC41C
        jmp     LC436

LC41C:  ldy     $067F
        lda     LC471,y
        bne     LC427
        jmp     LC453

LC427:  jsr     L9DFA
        jsr     L9EC0
        ldy     $067F
        lda     LC471,y
        jsr     LC4E9
LC436:  ldy     $067F
        lda     LC471,y
        bne     LC441
        jmp     LC453

LC441:  ldy     $067F
        lda     LC471,y
        jsr     LC528
        ldy     $067F
        lda     LC471,y
        jsr     LC543
LC453:  ldy     $067F
        lda     LC4AD,y
        cmp     #$00
        beq     LC460
        jsr     LD670
LC460:  lda     $067F
        cmp     #$3B
        bcc     LC470
        lda     #$00
        sta     $77
        sta     $78
        jsr     LA5AD
LC470:  rts

LC471:  brk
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
        bpl     LC49F
LC49F:  brk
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
LC4AD:  bit     $2C2C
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
LC4E9:  cmp     #$08
        bne     LC4EF
        dec     $89
LC4EF:  cmp     #$04
        bne     LC4FC
        inc     $89
        jsr     L9F2A
        bcs     LC4FC
        dec     $89
LC4FC:  cmp     #$02
        bne     LC509
        inc     $87
        jsr     L9F2A
        bcs     LC509
        dec     $87
LC509:  cmp     #$01
        bne     LC521
        lda     $8F
        sta     $1B
        clc
        adc     #$01
        and     #$03
        sta     $8F
        jsr     L9F2A
        bcs     LC521
        lda     $1B
        sta     $8F
LC521:  jsr     L9EE8
        jsr     L9E8F
        rts

LC528:  cmp     #$10
        bne     LC542
        lda     #$90
        sta     $1F
        lda     #$03
        sta     $20
        ldy     #$03
        lda     #$08
LC538:  sta     ($1F),y
        iny
        cpy     #$0D
        bcc     LC538
        jsr     LA3B3
LC542:  rts

LC543:  cmp     #$20
        bne     LC560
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
LC560:  jsr     LC66B
        rts

        lda     $08
        cmp     #$EC
        beq     LC56B
        rts

LC56B:  lda     $0F
        and     #$1F
        bne     LC586
        lda     #$01
        sec
        sbc     $0650
        sta     $0650
        bne     LC581
        lda     #$0B
        clv
        bvc     LC583
LC581:  lda     #$37
LC583:  jsr     LD670
LC586:  lda     $29
        ora     $2A
        and     #$01
        beq     LC5AF
        lda     $0655
        bne     LC5AC
        inc     $0656
        lda     $0656
        cmp     #$03
        bcc     LC5A7
        lda     #$01
        sta     $067E
        lda     #$24
        sta     $067F
LC5A7:  lda     #$01
        sta     $0655
LC5AC:  clv
        bvc     LC5B4
LC5AF:  lda     #$00
        sta     $0655
LC5B4:  dec     $067E
        lda     $067E
        cmp     #$00
        beq     LC5C1
        jmp     LC60E

LC5C1:  ldx     #$00
        lda     #$1D
        sta     $067E
        inc     $067F
        ldy     $067F
        cpy     #$15
        bcc     LC5D5
        jmp     LC5EF

LC5D5:  ldy     $067F
        lda     LC61E,y
        bne     LC5E0
        jmp     LC60E

LC5E0:  jsr     L9DFA
        jsr     L9EC0
        ldy     $067F
        lda     LC61E,y
        jsr     LC4E9
LC5EF:  ldy     $067F
        lda     LC61E,y
        jsr     LC528
        ldy     $067F
        lda     LC61E,y
        jsr     LC543
        ldy     $067F
        lda     LC645,y
        cmp     #$00
        beq     LC60E
        jsr     LD670
LC60E:  lda     $067F
        cmp     #$25
        bcc     LC61D
        lda     $064F
        sta     $0B
        jsr     LA945
LC61D:  rts

LC61E:  brk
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
        bpl     LC639
LC639:  brk
        brk
        brk
        brk
        jsr     L0000
        brk
        brk
        brk
        brk
        brk
LC645:  lsr     $4E4E
        lsr     $4E4E
        lsr     $4E4E
        lsr     $4E4E
        lsr     $4E4E
        lsr     $4E4E
        lsr     $4E4E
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
LC66B:  lda     #$00
        sta     $1B
        lda     #$02
        sta     $1C
        ldy     #$60
        ldx     #$00
LC677:  lda     #$F1
        sta     ($1B),y
        tya
        clc
        adc     #$10
        tay
        bcc     LC684
        inc     $1C
LC684:  inx
        cpx     #$14
        bcc     LC677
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
LC6A2:  lda     $08AA,x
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
        bcc     LC6A2
        lda     #$90
        sta     $1B
        lda     #$14
        sta     $1C
        ldx     #$14
LC6D3:  lda     $08AA,x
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
        bcc     LC6D3
        lda     #$10
        sta     $1B
        lda     #$16
        sta     $1C
        lda     #$00
        sta     $06E0
        sta     $06E1
        ldx     #$06
LC712:  lda     $06E0
        clc
        adc     $08AA,x
        sta     $06E0
        lda     $06E1
        adc     $08AB,x
        sta     $06E1
        bcc     LC731
        lda     #$FF
        sta     $06E1
        sta     $06E0
        bne     LC737
LC731:  inx
        inx
        cpx     #$0E
        bcc     LC712
LC737:  lda     $06E0
        ora     $06E1
        bne     LC744
        lda     #$01
        sta     $06E0
LC744:  jsr     LC779
        lda     #$2A
        sta     $1B
        lda     #$11
        sta     $1C
        ldx     #$1E
LC751:  lda     $08AA,x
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
        bcc     LC751
        rts

LC779:  lda     $08C6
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
        sta     $20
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
        rol     $20
        rol     $21
        asl     $1F
        rol     $20
        rol     $21
        lda     $06DC
        sec
        sbc     $1F
        sta     $06DC
        lda     $06DD
        sbc     $20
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
        bcc     LC836
        lda     #$3B
LC836:  sta     $1F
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

LC858:  txa
        pha
        lda     #$00
        sta     $06D7
        sta     $06D8
        sta     $06D9
        sta     $06DA
        ldx     LC89D,y
        sed
LC86C:  asl     $1D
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
        bpl     LC86C
        cld
        pla
        tax
        rts

LC89D:  brk
        .byte   $07
        .byte   $0F
        .byte   $17
LC8A1:  tay
        txa
        pha
        tya
        tax
        ldy     #$00
LC8A8:  lda     $06D7,x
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
        bcc     LC8A8
        pla
        tax
        rts

LC8D0:  ldy     #$10
LC8D2:  asl     $06DC
        rol     $06DD
        rol     $06DE
        rol     $06DF
        bcc     LC8F5
        lda     $06DE
        sbc     $06E0
        sta     $06DE
        lda     $06DF
        sbc     $06E1
        sta     $06DF
        jmp     LC90F

LC8F5:  lda     $06DE
        cmp     $06E0
        lda     $06DF
        sbc     $06E1
        bcc     LC912
        sta     $06DF
        lda     $06DE
        sbc     $06E0
        sta     $06DE
LC90F:  inc     $06DC
LC912:  dey
        bne     LC8D2
        rts

        jsr     LCA1A
        lda     #$00
        sta     $21
        sta     $22
        ldx     #$02
LC921:  ldy     $1B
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
        bcc     LC921
        ldx     $1F
        ldy     $1D
        lda     $21
        clc
        adc     #$0C
        cmp     $22
        bcs     LC957
        ldx     $20
        ldy     $1E
LC957:  stx     $0631
        lda     $1B
        cmp     #$10
        bne     LC969
        cpx     #$01
        beq     LC968
        cpx     #$03
        bne     LC969
LC968:  dey
LC969:  sty     $0630
        rts

LC96D:  lda     LCBFD,y
        cmp     #$80
        beq     LC97D
        clc
        adc     $05C0,x
        cmp     $05C1,x
        bne     LC9B4
LC97D:  lda     LCBFE,y
        cmp     #$80
        beq     LC98D
        clc
        adc     $05C0,x
        cmp     $05C2,x
        bne     LC9B4
LC98D:  lda     LCBFF,y
        cmp     #$80
        beq     LC99D
        clc
        adc     $05C0,x
        cmp     $05C3,x
        bne     LC9B4
LC99D:  lda     $05C0,x
        clc
        adc     LCBFC,y
        cmp     $21
        bcc     LC9B3
        sta     $21
        stx     $1D
        tya
        lsr     a
        lsr     a
        and     #$03
        sta     $1F
LC9B3:  rts

LC9B4:  lda     $05C0,x
        sta     $1C
        lda     LCBFD,y
        cmp     #$80
        beq     LC9D2
        cpx     #$0C
        bcs     LCA19
        adc     $1C
        sec
        sbc     $05C1,x
        bcc     LC9D2
        eor     #$FF
        adc     $1C
        sta     $1C
LC9D2:  lda     LCBFE,y
        cmp     #$80
        beq     LC9EB
        cpx     #$0C
        bcs     LCA19
        adc     $1C
        sec
        sbc     $05C2,x
        bcc     LC9EB
        eor     #$FF
        adc     $1C
        sta     $1C
LC9EB:  lda     LCBFF,y
        cmp     #$80
        beq     LCA04
        cpx     #$0C
        bcs     LCA19
        adc     $1C
        sec
        sbc     $05C3,x
        bcc     LCA04
        eor     #$FF
        adc     $1C
        sta     $1C
LCA04:  lda     $1C
        clc
        adc     LCBFC,y
        cmp     $22
        bcc     LCA19
        sta     $22
        stx     $1E
        tya
        lsr     a
        lsr     a
        and     #$03
        sta     $20
LCA19:  rts

LCA1A:  lda     $8B,x
        asl     a
        asl     a
        asl     a
        asl     a
        sta     $1B
        lda     #$50
        sta     $1F
        bit     $0B
        bpl     LCA2C
        ldx     #$02
LCA2C:  lda     $9E8C,x
        sta     $20
        ldx     #$00
        ldy     #$00
        sty     $05D0
LCA38:  lda     $20
        sta     $1E
        lda     $1F
        sta     $1D
LCA40:  lda     $1D
        clc
        adc     #$10
        sta     $1D
        bcc     LCA4B
        inc     $1E
LCA4B:  lda     ($1D),y
        beq     LCA40
        lda     $1E
        lsr     a
        lda     $1D
        ror     a
        and     #$F8
        sta     $05C0,x
        inc     $1F
        inx
        cpx     #$10
        bcc     LCA38
        rts

        lda     $06A8
        and     #$01
        bne     LCA75
        lda     #$EF
        sta     $08
        lda     #$FB
        jmp     LCAA9

        clv
        bvc     LCA8C
LCA75:  lda     #$EE
        sta     $08
        lda     #$0F
        sta     $067D
        lda     #$08
        sta     $07
        lda     #$0C
        jsr     L8818
        lda     #$54
        jmp     LD670

LCA8C:  jsr     LE649
        inc     $06A8
        lda     $08BB
        and     #$04
        beq     LCAA5
        lda     $06A8
        and     #$03
        bne     LCAA5
        lda     #$0A
        jsr     LE659
LCAA5:  lda     #$FB
        sta     $08
LCAA9:  lda     #$02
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
        bne     LCAFF
        lda     #$29
        clv
        bvc     LCB01
LCAFF:  lda     #$2A
LCB01:  jsr     LD670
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
        lda     LCB3A,y
        sta     $0B
        sta     $91
        lda     #$02
        jsr     LE659
        lda     #$3F
        jsr     LD670
        rts

LCB3A:  brk
        ora     ($FF,x)
        .byte   $FF
LCB3E:  ora     ($02,x)
        .byte   $02
        ora     ($A5,x)
        php
        cmp     #$FE
        beq     LCB49
        rts

LCB49:  lda     $0F
        and     #$3F
        bne     LCB5A
        dec     $06B4
        bne     LCB5A
        lda     #$01
        sta     $29
        sta     $2A
LCB5A:  lda     $29
        ldy     $0619
        cpy     #$01
        bne     LCB65
        lda     $2A
LCB65:  and     #$0E
        beq     LCB71
        jsr     LCB98
        lda     #$15
        jsr     LE659
LCB71:  lda     $29
        ldy     $0619
        cpy     #$01
        bne     LCB7C
        lda     $2A
LCB7C:  and     #$01
        bne     LCB81
        rts

LCB81:  lda     $46
        sta     $75
        ldy     $0B
        beq     LCB90
        sta     $76
        ldy     #$04
        jsr     LF14C
LCB90:  lda     #$16
        jsr     LE659
        jmp     LA8E9

LCB98:  pha
        lda     #$00
        jsr     LCBC0
        pla
        and     #$04
        beq     LCBB3
        lda     $46
        clc
        adc     #$01
        cmp     #$03
        bne     LCBAE
        lda     #$02
LCBAE:  sta     $46
        jmp     LCBBE

LCBB3:  lda     $46
        cmp     #$00
        beq     LCBBE
        sec
        sbc     #$01
        sta     $46
LCBBE:  lda     #$01
LCBC0:  sta     $1D
        pha
        lda     $46
        asl     a
        tay
        lda     LCBF6,y
        sta     $02
        lda     LCBF7,y
        sta     $03
        lda     #$B0
        sta     $05
        pla
        beq     LCBDA
        lda     #$3E
LCBDA:  jsr     LD64A
        lda     LCBFC,y
        sta     $02
        lda     LCBFD,y
        sta     $03
        lda     $1D
        beq     LCBED
        lda     #$3F
LCBED:  jsr     LD64A
        rts

        rol     $3F3E,x
        .byte   $3E
        .byte   $3F
LCBF6:  php
LCBF7:  .byte   $12
        .byte   $22
        .byte   $12
        rti

        .byte   $12
LCBFC:  .byte   $12
LCBFD:  .byte   $12
LCBFE:  .byte   $30
LCBFF:  .byte   $12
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
        .byte   $80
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
LCC7C:  inc     $06A9
        lda     $06A9
        cmp     #$07
        beq     LCC87
        rts

LCC87:  lda     #$00
        sta     $06A9
        lda     #$00
        sta     $19
        lda     $0647
        and     #$01
        beq     LCC9B
        lda     #$01
        sta     $19
LCC9B:  lda     $06AD
        bne     LCCEF
        lda     $0647
        asl     a
        tay
        lda     LCE4E,y
        sta     $47
        lda     LCE4F,y
        sta     $48
        lda     $0646
        asl     a
        asl     a
        asl     a
        asl     a
        tax
        ldy     #$00
LCCB9:  lda     $19
        bne     LCCC3
        lda     LCEFE,x
        clv
        bvc     LCCD4
LCCC3:  stx     $064D
        lda     LCE62,x
        clc
        adc     $0659
        tax
        lda     LCEE2,x
        ldx     $064D
LCCD4:  sta     ($47),y
        inx
        iny
        cpy     #$0F
        bne     LCCB9
        lda     $19
        beq     LCCEF
        lda     $0659
        clc
        adc     #$07
        cmp     #$1C
        bcc     LCCEC
        lda     #$00
LCCEC:  sta     $0659
LCCEF:  inc     $0646
        lda     $19
        bne     LCD24
        lda     $0646
        cmp     #$0A
        bne     LCD21
        lda     #$00
        sta     $0646
        sta     $06AD
        inc     $0647
        lda     $0647
        cmp     #$04
        bne     LCD14
        lda     #$00
        sta     $0647
LCD14:  lda     $0647
        cmp     $06AC
        bne     LCD21
        lda     #$01
        sta     $06AD
LCD21:  clv
        bvc     LCD4F
LCD24:  lda     $0646
        cmp     #$08
        bne     LCD4F
        lda     #$00
        sta     $0646
        sta     $06AD
        inc     $0647
        lda     $0647
        cmp     #$04
        bne     LCD42
        lda     #$00
        sta     $0647
LCD42:  lda     $0647
        cmp     $06AC
        bne     LCD4F
        lda     #$01
        sta     $06AD
LCD4F:  rts

LCD50:  inc     $06AA
        lda     $06AA
        cmp     #$05
        beq     LCD5B
        rts

LCD5B:  lda     #$00
        sta     $06AA
        lda     #$00
        sta     $19
        lda     $06AC
        and     #$01
        beq     LCD6F
        lda     #$01
        sta     $19
LCD6F:  lda     $06AE
        bne     LCDC3
        lda     $06AC
        asl     a
        tay
        lda     LCE56,y
        sta     $47
        lda     LCE57,y
        sta     $48
        lda     $06AB
        asl     a
        asl     a
        asl     a
        asl     a
        tax
        ldy     #$00
LCD8D:  lda     $19
        bne     LCD97
        lda     LCEFE,x
        clv
        bvc     LCDA8
LCD97:  stx     $064D
        lda     LCE62,x
        clc
        adc     $0659
        tax
        lda     LCEE2,x
        ldx     $064D
LCDA8:  sta     ($47),y
        inx
        iny
        cpy     #$0F
        bne     LCD8D
        lda     $19
        beq     LCDC3
        lda     $0659
        clc
        adc     #$07
        cmp     #$1C
        bcc     LCDC0
        lda     #$00
LCDC0:  sta     $0659
LCDC3:  inc     $06AB
        lda     $19
        bne     LCE0D
        lda     $06AB
        cmp     #$0A
        bne     LCE0A
        lda     #$00
        sta     $06AB
        sta     $06AE
        inc     $06AC
        lda     $08
        cmp     #$F8
        beq     LCDF1
        lda     $06AC
        cmp     #$04
        bne     LCDEE
        lda     #$00
        sta     $06AC
LCDEE:  clv
        bvc     LCDFD
LCDF1:  lda     $06AC
        cmp     #$06
        bne     LCDFD
        lda     #$00
        sta     $06AC
LCDFD:  lda     $06AC
        cmp     $0647
        bne     LCE0A
        lda     #$01
        sta     $06AE
LCE0A:  clv
        bvc     LCE4D
LCE0D:  lda     $06AB
        cmp     #$08
        bne     LCE4D
        lda     #$00
        sta     $06AB
        sta     $06AE
        inc     $06AC
        lda     $08
        cmp     #$F8
        beq     LCE34
        lda     $06AC
        cmp     #$04
        bne     LCE31
        lda     #$00
        sta     $06AC
LCE31:  clv
        bvc     LCE40
LCE34:  lda     $06AC
        cmp     #$06
        bne     LCE40
        lda     #$00
        sta     $06AC
LCE40:  lda     $06AC
        cmp     $0647
        bne     LCE4D
        lda     #$01
        sta     $06AE
LCE4D:  rts

LCE4E:  brk
LCE4F:  jsr     L2010
        rti

        jsr     L2080
LCE56:  brk
LCE57:  jsr     L2010
        rti

        jsr     L2080
        bvc     LCE80
        .byte   $20
        .byte   $20
LCE62:  brk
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
LCE80:  brk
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
LCEE2:  brk
        cpx     #$EC
        .byte   $F4
        .byte   $FF
        .byte   $D7
LCEE8:  .byte   $62
        brk
        bpl     LCF08
        .byte   $F4
        .byte   $DB
        .byte   $D7
        .byte   $62
        brk
        .byte   $03
        bpl     LCEE8
        sbc     $62B3,x
        brk
        .byte   $C3
        .byte   $D3
        .byte   $F2
        inc     $62B3,x
LCEFE:  brk
        brk
        .byte   $12
        .byte   $F4
        .byte   $FF
        .byte   $D7
        brk
        brk
        brk
        brk
LCF08:  brk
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
LCF75:  brk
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
LCF9E:  .byte   $B2
LCF9F:  .byte   $CF
        .byte   $42
        bne     LCF75
        bne     LD007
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
