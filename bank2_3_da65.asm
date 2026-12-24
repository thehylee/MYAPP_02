; da65 V2.19 - Git 2fa92f9
; Created:    2026-12-25 03:03:16
; Input file: rom\bank2_3.bin
; Page:       1


        .setcpu "6502"

L1820           := $1820
L1920           := $1920
L201A           := $201A
L2020           := $2020
L800B           := $800B
L8017           := $8017
L8952           := $8952
L89B7           := $89B7
L9C92           := $9C92
L9DFA           := $9DFA
L9E8F           := $9E8F
L9EC0           := $9EC0
L9EE8           := $9EE8
LA26F           := $A26F
LA2D0           := $A2D0
LA347           := $A347
LA43A           := $A43A
LA7C9           := $A7C9
LAB34           := $AB34
LAD4E           := $AD4E
LAFF4           := $AFF4
LB046           := $B046
LB12F           := $B12F
LB20D           := $B20D
LB295           := $B295
LB3CA           := $B3CA
LB45E           := $B45E
LB4AC           := $B4AC
LB4B2           := $B4B2
LB4C5           := $B4C5
LB53F           := $B53F
LB7FB           := $B7FB
LB81C           := $B81C
LBA80           := $BA80
LBAA9           := $BAA9
LBB8A           := $BB8A
LBB90           := $BB90
LBCC0           := $BCC0
LBCD3           := $BCD3
LBE3B           := $BE3B
LBEEB           := $BEEB
LC916           := $C916
LCA1A           := $CA1A
LD5CC           := $D5CC
LD633           := $D633
LD670           := $D670
LE659           := $E659
        jsr     LAFF4
        rts

        lda     #$00
        sta     $05
        txa
        asl     a
        tay
L6FFB:  lda     $E756,y
        beq     L7039
        sta     $1D
        lda     $E757,y
        sta     $1E
        lda     $E74E,y
        sta     $1F
        lda     $E74F,y
        sta     $20
L7011:  lda     #$62
        sta     $00
        lda     #$E7
        sta     $01
        lda     $1F
        sta     $02
        clc
        adc     #$80
        sta     $1F
        lda     $20
        sta     $03
        adc     #$00
        sta     $20
        lda     $1E
        jsr     LD5CC
        dec     $1D
        bne     L7011
        iny
        iny
        iny
        iny
        bne     L6FFB
L7039:  rts

        tay
        stx     $1D
        ldx     $1D
        inc     $79,x
        lda     $B0B5,y
        sta     $93,x
        stx     $1D
        asl     a
        asl     a
        asl     a
        asl     a
        sta     $1F
        lda     $9E8C,x
        adc     #$00
        sta     $20
        lda     $81
        sta     $17
        lda     $82
        sta     $18
L705D:  lda     #$00
        tay
        sta     $1C
        lda     #$F1
        sta     ($1F),y
        iny
        iny
        ldx     #$17
L706A:  lda     ($1F),y
        bne     L707B
        lda     $281A
        and     #$70
        beq     L7079
        inc     $1C
        ora     #$0E
L7079:  sta     ($1F),y
L707B:  iny
        tya
        and     #$0F
        bne     L706A
        lda     $1C
        cmp     #$07
        bcc     L7094
        lda     $281A
        and     #$07
        clc
        adc     #$04
        tay
        lda     #$00
        sta     ($1F),y
L7094:  lda     $1F
        clc
        adc     #$10
        sta     $1F
        bcc     L709F
        inc     $20
L709F:  lda     $20
        lsr     a
        lda     $1F
        ror     a
        cmp     #$D0
        bcc     L705D
        ldx     $1D
        jmp     LA43A

        bmi     L70E0
        and     ($32),y
        .byte   $32
        and     $30,x
        bmi     L70CF
        asl     $14,x
        .byte   $12
        beq     L70CB
        brk
        brk
        brk
        ora     ($02,x)
        .byte   $03
        brk
        brk
        brk
        brk
        brk
        brk
        ora     $06
        .byte   $07
L70CB:  php
        .byte   $0B
        .byte   $0E
        .byte   $01
L70CF:  .byte   $02
        .byte   $03
        ora     ($02,x)
        .byte   $03
        brk
        brk
        brk
        brk
        brk
        brk
        .byte   $04
        brk
        brk
        brk
        brk
        brk
L70E0:  brk
        ora     #$07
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
        ora     #$07
        .byte   $04
        brk
        brk
        brk
        ora     #$07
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
        ora     #$07
        ora     $00
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        ora     #$07
        ora     $09
        .byte   $07
        ora     $00
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        lda     $281A
        and     #$07
        beq     L712E
        inc     $1C
L712E:  rts

        txa
        tay
        bit     $0B
        bpl     L7137
        ldy     #$02
L7137:  lda     $9E8C,y
        sta     $03
        lda     $9E86,y
        sta     $9D
        lda     $9E89,y
        sta     $9E
        jsr     LCA1A
        lda     #$D0
        sta     $1B
        ldx     #$03
L714F:  lda     $05C0,x
        cmp     $1B
        bcs     L7158
        sta     $1B
L7158:  inx
        cpx     #$0D
        bcc     L714F
        lda     $1B
        cmp     #$80
        bcs     L7164
        rts

L7164:  lda     $280A
        and     #$0F
        clc
        adc     #$03
        cmp     #$0D
        bcc     L7172
        sbc     #$08
L7172:  tax
        sta     $1B
        lda     $05C0,x
        sta     $1C
        ldy     #$03
L717C:  cpy     $1B
        beq     L7187
        lda     $05C0,y
        cmp     $1C
        bcs     L7194
L7187:  iny
        cpy     #$0D
        bcc     L717C
        cpx     #$0C
        bne     L7193
        dex
        bne     L7194
L7193:  inx
L7194:  lda     $05C0,x
        sec
        sbc     #$08
        sta     $1C
        asl     a
        sta     $02
        bcc     L71A3
        inc     $03
L71A3:  txa
        clc
        adc     $02
        sta     $02
        lda     #$09
        ldy     #$00
        sta     ($02),y
        php
        sei
        lda     $6000
        lda     L754B
        lda     $6090
        lda     L7542
        lda     L7543
        lda     L7554
        lda     $60A0
        plp
        lda     $6521
        sta     $0100
        lda     #$00
        sta     $1E
        lda     $1C
        sec
        sbc     #$30
        asl     a
        rol     $1E
        asl     a
        rol     $1E
        asl     a
        rol     $1E
        asl     a
        rol     $1E
        adc     $9D
        sta     $02
        lda     $1E
        adc     $9E
        sta     $03
        txa
        asl     a
        adc     $02
        sec
        sbc     #$06
        sta     $02
        lda     #$01
        sta     $01
        lda     #$00
        sta     $00
        lda     #$F0
        sta     $0101
        lda     #$01
        jsr     LD633
        lda     #$17
        jsr     LE659
        rts

        lda     $9E8C,x
        sta     $20
        lda     #$60
        sta     $1F
L7216:  lda     $1F
        clc
        adc     #$10
        sta     $1F
        bcc     L7221
        inc     $20
L7221:  ldy     #$03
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
        beq     L7216
        lda     $20
        lsr     a
        lda     $1F
        ror     a
        cmp     #$80
        bcc     L7294
        cmp     #$D0
        bcs     L728A
L7250:  lda     $1F
        sec
        sbc     #$10
        sta     $21
        lda     $20
        sbc     #$00
        sta     $22
        ldy     #$00
        lda     #$F1
        sta     ($21),y
        iny
L7264:  lda     ($1F),y
        sta     ($21),y
        iny
        cpy     #$10
        bcc     L7264
        lda     $20
        lsr     a
        lda     $1F
        ror     a
        cmp     #$C8
        bcs     L7285
        lda     $1F
        adc     #$10
        sta     $1F
        lda     $20
        adc     #$00
        sta     $20
        bne     L7250
L7285:  ldy     #$02
        jsr     LA347
L728A:  lda     #$18
        jsr     LE659
        lda     #$19
        jmp     LB046

L7294:  rts

        sta     $1C
        ldy     #$00
L7299:  lsr     $1C
        bcc     L72A4
        tya
        clc
        adc     $1B
        bcs     L72B2
        tay
L72A4:  lda     $1C
        beq     L72AE
        asl     $1B
        bcc     L7299
        bcs     L72B2
L72AE:  cpy     #$FA
        bcc     L72B4
L72B2:  ldy     #$FA
L72B4:  lda     #$00
        sta     $1B
        sta     $1C
        tya
L72BB:  cmp     #$64
        bcc     L72C5
        sbc     #$64
        inc     $1B
        bne     L72BB
L72C5:  cmp     #$0A
        bcc     L72CF
        sbc     #$0A
        inc     $1C
        bne     L72C5
L72CF:  sta     $1D
        rts

        lda     $97,x
        bne     L730E
        lda     $063C,x
        beq     L72F2
        clc
        adc     #$01
        sta     $063C,x
        cmp     $063B
        bcc     L72F2
        lda     #$01
        sta     $063C,x
        txa
        pha
        jsr     LB12F
        pla
        tax
L72F2:  lda     $063F,x
        beq     L730E
        clc
        adc     #$01
        sta     $063F,x
        cmp     $063E
        bcc     L730E
        lda     #$01
        sta     $063F,x
        txa
        pha
        jsr     LB20D
        pla
        tax
L730E:  lda     #$14
        sta     $91,x
        sta     $062C,x
        lda     $0B
        bpl     L7320
        lda     $B458,x
        ldy     #$01
        bne     L7325
L7320:  lda     $B45A,x
        ldy     #$04
L7325:  sty     $87,x
        sta     $89,x
        lda     #$00
        sta     $8F,x
        lda     $8D,x
        pha
        sta     $8B,x
        jsr     L9DFA
        lda     $0B
        bpl     L7341
        lda     $9D
        clc
        adc     $B45C,x
        sta     $9D
L7341:  jsr     L9EC0
        stx     $1B
        txa
        asl     a
        adc     #$83
        tax
L734B:  jsr     LB4AC
        and     #$07
        beq     L734B
        ldx     $1B
        sta     $8B,x
        sta     $8D,x
        jsr     L9EE8
        jsr     L9E8F
        stx     $20
        jsr     L9C92
        ldx     $20
        lda     $9E8C,x
        sta     $03
        lda     $B45A,x
        clc
        adc     #$40
        sta     $02
        ldy     #$00
L7374:  lda     ($02),y
        bne     L737C
        lda     #$F0
        sta     ($02),y
L737C:  iny
        cpy     #$03
        bcc     L7374
        ldy     #$10
L7383:  lda     ($02),y
        bne     L738B
        lda     #$F0
        sta     ($02),y
L738B:  iny
        cpy     #$13
        bcc     L7383
        lda     #$04
        sta     $87,x
        ldy     $0B
        bpl     L739D
        lda     $B458,x
        bne     L739F
L739D:  lda     #$07
L739F:  sta     $89,x
        pla
        sta     $8B,x
        jsr     L9DFA
        jsr     L9EE8
        jsr     L9E8F
        stx     $20
        jsr     L9C92
        ldx     $20
        lda     $8B,x
        beq     L73C9
        lda     $08
        cmp     #$FC
        bne     L73C4
        jsr     LC916
        jmp     LB3CA

L73C4:  lda     $0619
        beq     L73CA
L73C9:  rts

L73CA:  lda     $77
        beq     L73C9
        lda     $4F
        bne     L73C9
        lda     $0664
        bpl     L73C9
        ldx     $8B
        lda     $A0,x
        cmp     #$7F
        bcs     L73C9
        and     #$07
        tay
        lda     $6525,y
        sta     $0100
        lda     $8B
        asl     a
        asl     a
        asl     a
        asl     a
        adc     #$70
        sta     $0101
        lda     #$1C
        sta     $03
        ldy     $8B
        lda     $A0,y
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        eor     #$FF
        sec
        adc     $03
        sta     $03
        lda     $A0,y
        and     #$08
        beq     L7410
        lda     #$80
L7410:  sta     $1B
        lda     $8B
        asl     a
        adc     #$38
        sec
        sbc     $1B
        sta     $02
        lda     $03
        sbc     #$00
        sta     $03
        ldy     #$00
        lda     $0100
        sta     ($02),y
        iny
        lda     $0101
        sta     ($02),y
        ldx     $8B
        lda     $A0,x
        cmp     #$07
        bcc     L7453
        and     #$07
        bne     L7453
        lda     $02
        clc
        adc     #$80
        sta     $02
        bcc     L7446
        inc     $03
L7446:  ldy     #$00
        lda     $652D
        sta     ($02),y
        iny
        lda     $0101
        sta     ($02),y
L7453:  inc     $A0,x
        inc     $A0,x
        rts

        .byte   $03
        ora     #$00
        ora     $12EE
        lda     $0B
        bpl     L7469
        lda     $B458,x
        ldy     #$01
        bne     L746E
L7469:  lda     $B45A,x
        ldy     #$04
L746E:  sty     $87,x
        sta     $89,x
        lda     #$00
        sta     $8F,x
        stx     $1B
        txa
        asl     a
        adc     #$83
        tax
L747D:  jsr     LB4AC
        and     #$07
        beq     L747D
        ldx     $1B
        sta     $8B,x
        sta     $8D,x
        jsr     L9DFA
        lda     $0B
        bpl     L7499
        lda     $9D
        clc
        adc     $B45C,x
        sta     $9D
L7499:  jsr     L9EE8
        jsr     L9E8F
        stx     $20
        jsr     L9C92
        ldx     $20
        lda     #$00
        sta     $8B,x
        rts

        rts

        jsr     LB4B2
        jsr     LB4B2
        lda     $00,x
        eor     $01,x
        bne     L74BC
        cmp     $01,x
        beq     L74BE
L74BC:  asl     a
        asl     a
L74BE:  rol     $00,x
        rol     $01,x
        lda     $00,x
        rts

        lda     $062C,x
        cmp     #$02
        bcs     L74F0
        lda     $1D
        adc     $1D
        cmp     #$0A
        bcc     L74D6
        sbc     #$0A
L74D6:  sta     $1D
        lda     $1C
        adc     $1C
        cmp     #$0A
        bcc     L74E2
        sbc     #$0A
L74E2:  sta     $1C
        lda     $1B
        adc     $1B
        cmp     #$0A
        bcc     L74EE
        sbc     #$0A
L74EE:  sta     $1B
L74F0:  rts

        txa
        asl     a
        tay
        lda     $0615,y
        clc
        adc     #$01
        bit     $0B
        bpl     L7501
        clc
        adc     #$03
L7501:  sta     $1B
        lda     $0614,y
        cmp     #$01
        bcc     L7510
        lda     $1B
        adc     #$09
        sta     $1B
L7510:  lda     $1B
        clc
        adc     $0A
        jsr     LB295
        jsr     LB4C5
        lda     #$00
        sta     $068D,x
        lda     $1B
        sta     $068F,x
        lda     $1C
        sta     $0691,x
        lda     $1D
        sta     $0693,x
        lda     $08
        bne     L7536
        jsr     LB53F
L7536:  jsr     LA2D0
        lda     #$1E
        sta     $0679,x
        rts

        txa
L7540:  .byte   $85
L7541:  .byte   $1E
L7542:  asl     a
L7543:  adc     $1E
L7545:  asl     a
        tay
L7547:  lda     $1D
L7549:  clc
        .byte   $79
L754B:  ora     $06
        cmp     #$3A
        bcc     L7554
        .byte   $E9
L7552:  asl     a
        sec
L7554:  .byte   $99
L7555:  ora     $06
        lda     $0604,y
        adc     $1C
        cmp     #$3A
L755E:  bcc     L7563
        sbc     #$0A
        sec
L7563:  sta     $0604,y
        lda     $0603,y
        adc     $1B
        cmp     #$3A
        bcc     L7572
        sbc     #$0A
        sec
L7572:  sta     $0603,y
        lda     $0602,y
        adc     #$00
        cmp     #$3A
        bcc     L7581
        sbc     #$0A
        sec
L7581:  sta     $0602,y
        lda     $0601,y
        adc     #$00
        cmp     #$3A
        bcc     L7590
        sbc     #$0A
        sec
L7590:  sta     $0601,y
        lda     $0600,y
        adc     #$00
        cmp     #$3A
        bcc     L759E
        sbc     #$0A
L759E:  sta     $0600,y
        inc     $79,x
        rts

        txa
        asl     a
        tay
        lda     $0615,y
        sta     $91,x
        tay
        lda     $08BB
        and     #$03
        asl     a
        asl     a
        asl     a
        asl     a
        sta     $064D
        tya
        clc
        adc     $064D
        tay
        lda     $B5C5,y
        sta     $91,x
        rts

        asl     $1419,x
        bpl     L75D6
        .byte   $0B
        asl     a
        ora     #$08
        .byte   $07
        asl     $05
        .byte   $04
        .byte   $04
        .byte   $04
        .byte   $03
        .byte   $19
L75D6:  .byte   $14
        bpl     L75E5
        asl     a
        .byte   $0B
        ora     #$08
        .byte   $07
        asl     $05
        .byte   $04
        .byte   $04
        .byte   $04
        .byte   $03
        .byte   $03
L75E5:  .byte   $14
        bpl     L75F6
        .byte   $0C
        asl     a
        ora     #$08
        .byte   $07
        asl     $05
        .byte   $04
        .byte   $04
        .byte   $04
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $12
L75F6:  bpl     L7605
        .byte   $0B
        ora     #$07
        asl     $05
        .byte   $04
        .byte   $04
        .byte   $04
        .byte   $04
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
L7605:  ldx     #$07
L7607:  lda     $79,x
        beq     L7666
        lda     #$00
        sta     $79,x
        stx     $1D
        txa
        asl     a
        tay
        lda     $B672,y
        sta     $00
        sta     $1B
        lda     $B673,y
        sta     $01
        sta     $1C
        bit     $0B
        bpl     L7634
        lda     $08
        bmi     L7634
        cpy     #$08
        bcc     L7634
        cpy     #$0C
        bcs     L7634
        ldy     #$10
L7634:  lda     $B682,y
        sta     $02
        .byte   $B9
        .byte   $83
L763B:  ldx     $85,y
        .byte   $03
        sty     $1F
        ldy     $1D
        lda     $B66A,y
        sta     $1E
        ldy     #$00
L7649:  lda     ($1B),y
        cmp     #$30
        bne     L765A
        inc     $00
        dec     $1E
        iny
        lda     $1E
        cmp     #$02
        bcs     L7649
L765A:  lda     $B694,x
        sta     $05
        lda     $1E
        jsr     LD5CC
        ldx     $1D
L7666:  dex
        bpl     L7607
        rts

        asl     $06
        .byte   $04
        .byte   $04
        .byte   $02
        .byte   $02
        asl     $06
        brk
        asl     $06
        asl     $0C
L7677:  asl     $10
L7679:  asl     $14
        asl     $16
        asl     $79
        ora     #$79
        ora     #$92
        ora     $1DC2,x
        .byte   $12
        asl     $1E42,x
        bit     $2C1E
        asl     $1C24,x
        bit     $1C
        php
        asl     $E0,x
        beq     L7677
        beq     L7679
        beq     L763B
        ldy     #$A9
        .byte   $03
        sta     $2B
        lda     #$00
        sta     $2E
        lda     #$16
        sta     $2D
        ldx     $2F
        lda     $B6B0,x
        sta     $2C
        rts

        .byte   $0C
        .byte   $0C
        .byte   $0C
        .byte   $17
        .byte   $0F
        bpl     L76D2
        .byte   $0C
        .byte   $0C
        .byte   $1C
        .byte   $0C
        .byte   $0C
        .byte   $17
        .byte   $0C
        .byte   $0C
        ora     $1F1E,x
        .byte   $0C
        .byte   $0C
        .byte   $0C
        .byte   $0C
        .byte   $0C
        .byte   $0C
        .byte   $0C
        .byte   $0C
        .byte   $0C
        .byte   $0C
        .byte   $0C
        .byte   $0C
        lda     $2B
        cmp     #$03
L76D2:  bne     L7729
        ldy     $2E
        jsr     L8952
        lda     $11
        bne     L7729
        lda     $2E
        bne     L76F3
        lda     $77
        beq     L76EA
        ldx     #$00
        jsr     LB45E
L76EA:  lda     $78
        beq     L76F3
        ldx     #$01
        jsr     LB45E
L76F3:  inc     $2E
        lda     $2E
        cmp     #$06
        bne     L7729
        lda     #$05
        sta     $2E
        lda     #$01
        sta     $2B
        lda     $2C
        jsr     LD670
        lda     $2C
        cmp     #$0C
        bne     L7729
        ldx     $2F
        lda     $B7AA,x
        sta     $17A2
        lda     #$B0
        sta     $17A3
        lda     $B7C5,x
        sec
        sbc     #$01
        sta     $17A4
        lda     #$B0
        sta     $17A5
L7729:  lda     $2B
        cmp     #$01
        beq     L7730
        rts

L7730:  lda     $29
        ora     $2A
        and     #$01
        beq     L773C
        lda     #$01
        sta     $2D
L773C:  lda     $12
        bne     L77A9
        dec     $2D
        lda     $2D
        bne     L77A9
        lda     #$0B
        jsr     LD670
        lda     #$0E
        jsr     LD670
        lda     #$00
        sta     $08
        sta     $2B
        ldx     $2F
        lda     $B7AA,x
        sta     $30
        sta     $32
        lda     $B7C5,x
        sta     $31
        sta     $33
        lda     $B7E0,x
        sta     $06BB
        sta     $06BC
        lda     $0615
        asl     a
        asl     a
        asl     a
        clc
        adc     $06BB
        tay
        lda     $C028,y
        sta     $06BB
        lda     $0617
        asl     a
        asl     a
        asl     a
        clc
        adc     $06BC
        tay
        lda     $C028,y
        sta     $06BC
        jsr     LB7FB
        ldx     #$00
        lda     $77,x
        beq     L779D
        jsr     LA7C9
L779D:  ldx     #$01
        lda     $77,x
        beq     L77A6
        jsr     LA7C9
L77A6:  jsr     LB81C
L77A9:  rts

        bmi     L77DD
        and     ($31),y
        and     ($31),y
        and     ($31),y
        and     ($31),y
        and     ($31),y
        and     ($31),y
        and     ($31),y
        and     ($31),y
        and     ($31),y
        and     ($31),y
        and     ($31),y
        and     ($31),y
        and     ($36),y
        and     ($33),y
        and     ($34),y
        .byte   $37
        .byte   $33
        rol     $39,x
        .byte   $33
        rol     $39,x
        .byte   $33
        rol     $39,x
        .byte   $33
        rol     $39,x
        .byte   $33
        rol     $39,x
        .byte   $33
        rol     $39,x
L77DD:  .byte   $33
        rol     $39,x
        brk
        ora     ($02,x)
        ora     ($03,x)
        ora     $02
        .byte   $04
        asl     $02
        .byte   $04
        asl     $02
        .byte   $04
        asl     $02
        .byte   $04
        asl     $02
        .byte   $04
        asl     $02
        .byte   $04
        asl     $02
        .byte   $04
        asl     $A9
        brk
        sta     $06B5
        sta     $06B6
        sta     $06B7
        sta     $06B8
        ldy     #$00
        sty     $06A4
        jsr     L89B7
        ldy     #$01
        sty     $06A4
        ldy     #$00
        jsr     L89B7
        rts

        lda     $2F
        and     #$03
        bne     L7827
        lda     #$05
        clv
        bvc     L783B
L7827:  cmp     #$01
        bne     L7830
        lda     #$06
        clv
        bvc     L783B
L7830:  cmp     #$02
        bne     L7839
        lda     #$07
        clv
        bvc     L783B
L7839:  lda     #$08
L783B:  jsr     LE659
        rts

        lda     #$02
        sta     $3A
        lda     #$63
        sta     $39
        lda     #$88
        sta     $3D
        lda     #$12
        sta     $3E
        ldy     $2F
        lda     $B7AA,y
        sta     $30
        lda     $B7C5,y
        sta     $31
        lda     #$1A
        jsr     LE659
        lda     #$01
        sta     $35
        sta     $37
        lda     #$78
        sta     $41
        sta     $0670
        bne     L789D
        lda     #$04
        sta     $3C
        lda     #$63
        sta     $3B
        lda     #$B8
        sta     $3F
        lda     #$12
        sta     $40
        ldy     $2F
        lda     $B7AA,y
        sta     $32
        lda     $B7C5,y
        sta     $33
        lda     #$1A
        jsr     LE659
        lda     #$01
        sta     $36
        sta     $37
        lda     #$78
        sta     $0672
        sta     $42
L789D:  ldy     $BA76,x
        lda     $77,y
        bne     L78AD
        lda     #$09
        jsr     LE659
        clv
        bvc     L78B7
L78AD:  lda     $35,y
        beq     L78B7
        lda     #$09
        jsr     LE659
L78B7:  lda     #$0C
        jmp     LE659

        lda     $35,x
        bne     L78C1
        rts

L78C1:  lda     $35,x
        cmp     #$01
        bne     L793C
        lda     $41,x
        cmp     #$78
        bne     L78ED
        ldy     $BA76,x
        lda     $77,y
        bne     L78E4
        lda     #$09
        jsr     LE659
        lda     #$0B
        jsr     LD670
        lda     #$21
        clv
        bvc     L78EA
L78E4:  jsr     LBCD3
        lda     $BA78,x
L78EA:  jsr     LD670
L78ED:  dec     $41,x
        bne     L793C
        ldy     $BA76,x
        lda     $77,y
        bne     L7902
        lda     #$03
        sta     $35,x
        lda     #$1E
        clv
        bvc     L7921
L7902:  lda     $35,x
        cmp     $35,y
        bcc     L791B
        jsr     LBCD3
        lda     $BA7A,x
        jsr     LD670
        lda     #$02
        sta     $35,x
        lda     #$C8
        clv
        bvc     L7921
L791B:  lda     #$03
        sta     $35,x
        lda     #$1E
L7921:  sta     $41,x
        lda     #$00
        sta     $068D,x
        sta     $068F,x
        sta     $0691,x
        sta     $0693,x
        sta     $0695,x
        sta     $0697,x
        lda     #$05
        jsr     LA26F
L793C:  lda     $35,x
        cmp     #$02
        bne     L79A3
        lda     #$00
        sta     $1B
        sta     $1D
        lda     #$01
        sta     $1C
        jsr     LB53F
        lda     $0691,x
        clc
        adc     #$01
        cmp     #$0A
        bcc     L795B
        lda     #$00
L795B:  sta     $0691,x
        lda     $068F,x
        adc     #$00
        cmp     #$0A
        bcc     L7969
        lda     #$00
L7969:  sta     $068F,x
        lda     $068D,x
        adc     #$00
        cmp     #$0A
        bcc     L7977
        lda     #$00
L7977:  sta     $068D,x
        jsr     LA2D0
        dec     $41,x
        bne     L79A3
        lda     $BA7E,x
        jsr     LD670
        lda     #$03
        sta     $35,x
        lda     #$1E
        sta     $41,x
        lda     #$00
        sta     $068D,x
        sta     $068F,x
        sta     $0691,x
        sta     $0693,x
        sta     $0695,x
        sta     $0697,x
L79A3:  lda     $35,x
        cmp     #$03
        bne     L79E7
        lda     $41,x
        cmp     #$1E
        bne     L79CD
        ldy     $BA76,x
        lda     $77,y
        bne     L79C1
        lda     #$0B
        jsr     LD670
        lda     #$0D
        clv
        bvc     L79C7
L79C1:  jsr     LBCD3
        lda     $BA7C,x
L79C7:  jsr     LD670
        clv
        bvc     L79DA
L79CD:  lda     $41,x
        bne     L79DA
        lda     $0F
        and     #$03
        bne     L79DA
        jsr     LBAA9
L79DA:  lda     $41,x
        beq     L79E7
        dec     $41,x
        bne     L79E7
        lda     #$05
        jsr     LA26F
L79E7:  lda     $35,x
        cmp     #$04
        bne     L7A40
        ldy     $BA76,x
        lda     $77,y
        bne     L7A13
        lda     $44
        cmp     #$02
        bne     L7A01
        jsr     LBA80
        clv
        bvc     L7A10
L7A01:  lda     #$1E
        sta     $43
        lda     #$09
        jsr     LE659
        lda     #$00
        sta     $35
        sta     $36
L7A10:  clv
        bvc     L7A40
L7A13:  lda     $35,y
        cmp     #$04
        bne     L7A38
        lda     $44
        cmp     #$02
        bne     L7A26
        jsr     LBA80
        clv
        bvc     L7A35
L7A26:  lda     #$1E
        sta     $43
        lda     #$09
        jsr     LE659
        lda     #$00
        sta     $35
        sta     $36
L7A35:  clv
        bvc     L7A40
L7A38:  txa
        clc
        adc     $069F,x
        jsr     LD670
L7A40:  lda     $35,x
        cmp     #$05
        bne     L7A75
        dec     $069D,x
        lda     $069D,x
        lsr     a
        lsr     a
        lsr     a
        and     #$01
        bne     L7A5D
        txa
        clc
        adc     #$11
        jsr     LD670
        clv
        bvc     L7A64
L7A5D:  txa
        clc
        adc     #$14
        jsr     LD670
L7A64:  lda     $069D,x
        bne     L7A75
        lda     #$00
        sta     $35,x
        lda     #$01
        sta     $069B,x
        jmp     LAD4E

L7A75:  rts

        ora     ($00,x)
        .byte   $22
        .byte   $23
        bit     $25
        rol     $27
        eor     $56,x
        lda     #$01
        sta     $06A5
        lda     #$00
        sta     $06B1
        sta     $06B2
        sta     $06B3
        lda     $06A7
        bne     L7A9A
        lda     #$10
        clv
        bvc     L7AA5
L7A9A:  cmp     #$01
        bne     L7AA3
        lda     #$11
        clv
        bvc     L7AA5
L7AA3:  lda     #$0F
L7AA5:  jsr     LE659
        rts

        txa
        asl     a
        tay
        lda     $39,y
        sta     $1D
        lda     $3A,y
        sta     $1E
        ldy     #$00
        tya
L7AB9:  ora     ($1D),y
        iny
        cpy     #$0A
        bcc     L7AB9
        cmp     #$00
        bne     L7B3A
        php
        sei
        lda     $6000
        lda     L7547
        lda     $60B0
        lda     L7541
        lda     L7543
        lda     L7555
        lda     $6090
        plp
        lda     $6505
        sta     $0100
        lda     #$F0
        sta     $0101
        sta     $0113
        lda     $6509
        sta     $0112
        ldy     #$00
L7AF2:  lda     $6507
        sta     $0102,y
        iny
        lda     #$F0
        sta     $0102,y
        iny
        cpy     #$10
        bcc     L7AF2
        txa
        asl     a
        tax
        lda     #$00
        sta     $00
        lda     #$01
        sta     $01
        lda     $3D,x
        sta     $02
        lda     $3E,x
        sta     $03
        lda     #$0A
        jsr     LD633
        lda     $39,x
        clc
        adc     #$10
        sta     $39,x
        bcc     L7B26
        inc     $3A,x
L7B26:  lda     $3D,x
        clc
        adc     #$80
        sta     $3D,x
        bcc     L7B31
        inc     $3E,x
L7B31:  txa
        lsr     a
        tax
        jsr     LBB90
        clv
        bvc     L7B8A
L7B3A:  lda     #$04
        sta     $35,x
        lda     #$2D
        sta     $0677,x
        lda     #$00
        sta     $0679,x
        lda     $BA76,x
        tay
        lda     $77,y
        beq     L7B7F
        lda     $35,y
        bne     L7B7F
        tya
        asl     a
        tay
        lda     $30,y
        cmp     #$30
        bne     L7B73
        lda     $31,y
        cmp     #$35
        bcs     L7B73
        lda     #$04
        sta     $35,x
        lda     #$4C
        sta     $069F,x
        jmp     LBB8A

L7B73:  jsr     LBCD3
        lda     #$05
        sta     $35,x
        lda     #$7D
        sta     $069D,x
L7B7F:  lda     $35,x
        cmp     #$04
        bne     L7B8A
        lda     #$4C
        sta     $069F,x
L7B8A:  lda     #$1B
        jsr     LE659
        rts

        lda     $0697,x
        clc
        adc     #$01
        cmp     #$0A
        bcc     L7B9C
        lda     #$00
L7B9C:  sta     $0697,x
        sta     $1C
        lda     $0695,x
        adc     #$00
        cmp     #$0A
        bcc     L7BAC
        lda     #$00
L7BAC:  sta     $0695,x
        sta     $1B
        lda     #$00
        sta     $1D
        jsr     LB53F
        lda     #$19
        jsr     LE659
        sed
        lda     $0691,x
        clc
        adc     $0697,x
        cmp     #$0A
        bcc     L7BCC
        and     #$0F
        sec
L7BCC:  sta     $0691,x
        lda     $068F,x
        adc     $0695,x
        cmp     #$0A
        bcc     L7BDC
        and     #$0F
        sec
L7BDC:  sta     $068F,x
        lda     $068D,x
        adc     #$00
        cmp     #$0A
        bcc     L7BEB
        and     #$0F
        sec
L7BEB:  sta     $068D,x
        cld
        jmp     LA2D0

        lda     $43
        cmp     #$0A
        bcc     L7BFD
        dec     $43
        clv
        bvc     L7C15
L7BFD:  ldy     $2E
        jsr     L8952
        lda     $11
        bne     L7C15
        dec     $2E
        lda     $2E
        cmp     #$00
        bne     L7C15
        lda     #$00
        sta     $43
        jsr     LAB34
L7C15:  rts

        lda     #$20
        sta     $AD
        lda     #$1E
        sta     $AE
        ldy     #$00
        lda     $08BC
        and     #$E0
        cmp     #$E0
        bne     L7C36
L7C29:  lda     $BC7A,y
        sta     ($AD),y
        iny
        cpy     #$14
        bcc     L7C29
        clv
        bvc     L7C6B
L7C36:  lda     $BC6C,y
        sta     ($AD),y
        iny
        cpy     #$0E
        bcc     L7C36
        iny
        iny
        lda     $0618
        sta     ($AD),y
        iny
        lda     #$A0
        sta     ($AD),y
        iny
        txa
        pha
        lda     a:$C0
        and     #$03
        beq     L7C69
        asl     a
        asl     a
        adc     a:$C3
        adc     a:$C4
        tax
        lda     $BC8E,x
        sta     ($AD),y
        iny
        lda     #$A0
        sta     ($AD),y
L7C69:  pla
        tax
L7C6B:  rts

        .byte   $43
        ldy     #$52
        ldy     #$45
        ldy     #$44
        ldy     #$49
        ldy     #$54
        ldy     #$53
        ldy     #$46
        ldy     #$52
        ldy     #$45
        ldy     #$45
        ldy     #$20
        ldy     #$20
        ldy     #$50
        ldy     #$4C
        ldy     #$41
        ldy     #$59
        ldy     #$20
        jsr     L2020
        jsr     L201A
        jsr     L1920
        .byte   $1B
        jsr     L1820
        ora     $BD1C,x
        .byte   $9B
        asl     $D0
        ora     ($60,x)
        lda     $BA76,x
L7CA7:  tay
        lda     $35,y
        beq     L7CB0
        jmp     LBCC0

L7CB0:  lda     $77,y
        bne     L7CBF
        txa
        clc
        adc     #$18
        jsr     LD670
        jmp     LBCC0

L7CBF:  rts

        lda     #$00
        sta     $069B,x
        sta     $95,x
        sta     $93,x
        lda     #$04
        sta     $35,x
        lda     #$18
        sta     $069F,x
        rts

        stx     $05C0
        txa
        asl     a
        asl     a
        asl     a
        adc     $05C0
        adc     $05C0
        tax
        ldy     #$00
L7CE3:  lda     $BD24,x
        sta     $02
        inx
        lda     $BD24,x
        sta     $03
        inx
        lda     #$0A
        sta     $00
        lda     #$BD
        sta     $01
        lda     #$50
        sta     $05
        lda     #$0F
        jsr     LD5CC
        iny
        tya
        cmp     #$05
        bne     L7CE3
        ldx     $05C0
        rts

        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
L7D1D:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        bpl     L7CA7
        bpl     L7D29
L7D29:  ora     ($80),y
        ora     ($00),y
        .byte   $12
        rol     $10,x
        ldx     $10,y
        rol     $11,x
        ldx     $11,y
        rol     $12,x
        lda     $06B1
        bne     L7D6D
        lda     $29
        ora     $2A
        and     #$01
        beq     L7D6D
        inc     $06B3
        lda     $06B3
        cmp     #$02
        bcc     L7D6D
        lda     #$01
        sta     $06B1
        sta     $06B2
        lda     #$00
        sta     $06C0
        sta     $06C1
        lda     $0F
        and     #$03
        bne     L7D6D
        lda     #$01
        sta     $06C0
        sta     $06C1
L7D6D:  inc     $06A6
        lda     $06A6
        cmp     #$05
        bcs     L7D78
        rts

L7D78:  lda     #$00
        sta     $06A6
        lda     $06A5
        bne     L7D83
        rts

L7D83:  lda     #$00
        sta     $06BF
        lda     #$00
        sta     $06A4
        lda     $77
        bne     L7D94
        jmp     LBE3B

L7D94:  php
        sei
        lda     $6000
        lda     L7545
        lda     $60B0
        lda     L7543
        lda     L7543
        lda     L7543
        lda     L7541
        lda     L7540
        lda     L7552
        lda     $60B0
        plp
        ldy     $06A5
        lda     $06A7
        bne     L7DC3
        lda     L7DE0,y
        clv
        bvc     L7DD0
L7DC3:  cmp     #$01
        bne     L7DCD
        lda     L7E5C,y
        clv
        bvc     L7DD0
L7DCD:  lda     L7D1D,y
L7DD0:  sta     $064D
        lda     $06B1
        cmp     #$01
        bne     L7DFE
        lda     $064D
        cmp     #$0B
        .byte   $D0
L7DE0:  php
        lda     #$02
        sta     $06B1
        clv
        bvc     L7DFE
        cmp     #$1D
        bne     L7DF5
        lda     #$02
        sta     $06B1
        clv
        bvc     L7DFE
L7DF5:  cmp     #$29
        bne     L7DFE
        lda     #$02
        sta     $06B1
L7DFE:  lda     $06B1
        cmp     #$02
        bcc     L7E34
        lda     $06C0
        bne     L7E1F
        ldy     $06B1
        cpy     #$0E
        bne     L7E16
        lda     #$01
        sta     $06BF
L7E16:  lda     L7F6C,y
        inc     $06B1
        clv
        bvc     L7E31
L7E1F:  ldy     $06B1
        cpy     #$17
        bne     L7E2B
        lda     #$01
        sta     $06BF
L7E2B:  lda     L7F54,y
        inc     $06B1
L7E31:  clv
        bvc     L7E37
L7E34:  lda     $064D
L7E37:  tay
        jsr     L89B7
        lda     #$01
        sta     $06A4
        lda     $78
        bne     L7E47
        jmp     LBEEB

L7E47:  php
        sei
        lda     $6000
        lda     L7549
        lda     $6080
        lda     L7540
        lda     L755E
        lda     $6090
        plp
L7E5C:  ldy     $06A5
        lda     $06A7
        bne     L7E6A
        lda     L7DE0,y
        clv
        bvc     L7E80
L7E6A:  cmp     #$01
        bne     L7E74
        lda     L7ED8,y
        clv
        bvc     L7E80
L7E74:  tya
        cmp     #$AC
        bcc     L7E7C
        clc
        adc     #$0C
L7E7C:  tay
        lda     L7D1D,y
L7E80:  sta     $064D
        lda     $06B2
        cmp     #$01
        bne     L7EAE
        lda     $064D
        cmp     #$0B
        bne     L7E96
        lda     #$02
        sta     $06B2
L7E96:  lda     $064D
        cmp     #$1D
        bne     L7EA2
        lda     #$02
        sta     $06B2
L7EA2:  lda     $064D
        cmp     #$29
        bne     L7EAE
        lda     #$02
        sta     $06B2
L7EAE:  lda     $06B2
        cmp     #$02
        bcc     L7EE4
        lda     $06C1
        bne     L7ECF
        ldy     $06B2
        cpy     #$0E
        bne     L7EC6
        lda     #$01
        sta     $06BF
L7EC6:  lda     L7F7C,y
        inc     $06B2
        clv
        bvc     L7EE1
L7ECF:  ldy     $06B2
        cpy     #$17
        bne     L7EDB
        lda     #$01
L7ED8:  sta     $06BF
L7EDB:  lda     L7F8C,y
        inc     $06B2
L7EE1:  clv
        bvc     L7EE7
L7EE4:  lda     $064D
L7EE7:  tay
        jsr     L89B7
        lda     $06BF
        bne     L7F18
        inc     $06A5
        lda     $06A7
        bne     L7F00
        lda     $06A5
        cmp     #$7C
        clv
        bvc     L7F11
L7F00:  cmp     #$01
        bne     L7F0C
        lda     $06A5
        cmp     #$7C
        clv
        bvc     L7F11
L7F0C:  lda     $06A5
        cmp     #$B6
L7F11:  bcc     L7F18
        lda     #$01
        sta     $06BF
L7F18:  lda     $06BF
        beq     L7F40
        lda     #$00
        sta     $06A5
        lda     #$1E
        sta     $43
        lda     #$00
        jsr     LE659
        lda     #$00
        sta     $35
        sta     $36
        inc     $06A7
        lda     $06A7
        cmp     #$03
        bcc     L7F40
        lda     #$00
        sta     $06A7
L7F40:  rts

        lda     $069B,x
        beq     L7F47
        rts

L7F47:  lda     $08
        bne     L7F87
        lda     $77,x
        beq     L7F87
        lda     $35,x
        bne     L7F87
        .byte   $A5
L7F54:  .byte   $0F
        and     #$7F
        bne     L7F87
        lda     $06B5,x
        bne     L7F87
        inc     $06B7,x
        lda     $06B7,x
        cmp     $06BB,x
        bcc     L7F87
        txa
        asl     a
        tay
L7F6C:  lda     $30,y
        cmp     #$30
        bne     L7F87
        lda     $31,y
        cmp     #$32
        bcc     L7F87
        lda     #$01
L7F7C:  sta     $06B5,x
        lda     #$00
        sta     $06B9,x
        sta     $06BD,x
L7F87:  rts

        lda     $06B5,x
        .byte   $D0
L7F8C:  ora     ($60,x)
        inc     $06BD,x
        lda     $06BD,x
        cmp     #$07
        bcs     L7F99
        rts

L7F99:  lda     #$00
        sta     $06BD,x
        lda     $06B9,x
        cmp     #$44
        beq     L7FF4
        cpx     #$00
        bne     L7FAE
        lda     #$00
        clv
        bvc     L7FB0
L7FAE:  lda     #$01
L7FB0:  sta     $06A4
        inc     $06B9,x
        lda     $06B9,x
        tay
        lda     $C0A8,y
        tay
        jsr     L89B7
        lda     $06B9,x
        cmp     #$63
        bne     L7FD2
        lda     #$00
        sta     $06B5,x
        lda     #$F0
        sta     $06BB,x
L7FD2:  lda     $06B9,x
        cmp     #$8B
        bne     L7FE3
        lda     #$00
        sta     $06B5,x
        lda     #$F0
        sta     $06BB,x
L7FE3:  lda     $06B9,x
        cmp     #$B3
        bne     L7FF4
        lda     #$00
        sta     $06B5,x
        lda     #$F0
        sta     $06BB,x
L7FF4:  lda     $77,x
        bne     L8017
        cpx     #$00
        bne     L800B
        lda     $06B9,x
        .byte   $C9
