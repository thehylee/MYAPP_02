; da65 V2.19 - Git 2fa92f9
; Created:    2026-12-25 03:03:16
; Input file: rom\fixed_3.bin
; Page:       1


        .setcpu "6502"

L1A20           := $1A20
L1D18           := $1D18
L2020           := $2020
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
LC00B           := $C00B
LC017           := $C017
LC916           := $C916
LCA1A           := $CA1A
LD5CC           := $D5CC
LD633           := $D633
LD670           := $D670
LE659           := $E659
        jsr     LAFF4
        rts

LAFF4:  lda     #$00
        sta     $05
        txa
        asl     a
        tay
LAFFB:  lda     $E756,y
        beq     LB039
        sta     $1D
        lda     $E757,y
        sta     $1E
        lda     $E74E,y
        sta     $1F
        lda     $E74F,y
        sta     $20
LB011:  lda     #$62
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
        bne     LB011
        iny
        iny
        iny
        iny
        bne     LAFFB
LB039:  rts

        tay
        stx     $1D
        ldx     $1D
        inc     $79,x
        lda     LB0B5,y
        sta     $93,x
LB046:  stx     $1D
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
LB05D:  lda     #$00
        tay
        sta     $1C
        lda     #$F1
        sta     ($1F),y
        iny
        iny
        ldx     #$17
LB06A:  lda     ($1F),y
        bne     LB07B
        lda     $281A
        and     #$70
        beq     LB079
        inc     $1C
        ora     #$0E
LB079:  sta     ($1F),y
LB07B:  iny
        tya
        and     #$0F
        bne     LB06A
        lda     $1C
        cmp     #$07
        bcc     LB094
        lda     $281A
        and     #$07
        clc
        adc     #$04
        tay
        lda     #$00
        sta     ($1F),y
LB094:  lda     $1F
        clc
        adc     #$10
        sta     $1F
        bcc     LB09F
        inc     $20
LB09F:  lda     $20
        lsr     a
        lda     $1F
        ror     a
        cmp     #$D0
        bcc     LB05D
        ldx     $1D
        jmp     LA43A

        bmi     LB0E0
        and     ($32),y
        .byte   $32
        and     $30,x
LB0B5:  bmi     LB0CF
        asl     $14,x
        .byte   $12
        beq     LB0CB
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
LB0CB:  php
        .byte   $0B
        .byte   $0E
        .byte   $01
LB0CF:  .byte   $02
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
LB0E0:  brk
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
        beq     LB12E
        inc     $1C
LB12E:  rts

LB12F:  txa
        tay
        bit     $0B
        bpl     LB137
        ldy     #$02
LB137:  lda     $9E8C,y
        sta     $03
        lda     $9E86,y
        sta     $9D
        lda     $9E89,y
        sta     $9E
        jsr     LCA1A
        lda     #$D0
        sta     $1B
        ldx     #$03
LB14F:  lda     $05C0,x
        cmp     $1B
        bcs     LB158
        sta     $1B
LB158:  inx
        cpx     #$0D
        bcc     LB14F
        lda     $1B
        cmp     #$80
        bcs     LB164
        rts

LB164:  lda     $280A
        and     #$0F
        clc
        adc     #$03
        cmp     #$0D
        bcc     LB172
        sbc     #$08
LB172:  tax
        sta     $1B
        lda     $05C0,x
        sta     $1C
        ldy     #$03
LB17C:  cpy     $1B
        beq     LB187
        lda     $05C0,y
        cmp     $1C
        bcs     LB194
LB187:  iny
        cpy     #$0D
        bcc     LB17C
        cpx     #$0C
        bne     LB193
        dex
        bne     LB194
LB193:  inx
LB194:  lda     $05C0,x
        sec
        sbc     #$08
        sta     $1C
        asl     a
        sta     $02
        bcc     LB1A3
        inc     $03
LB1A3:  txa
        clc
        adc     $02
        sta     $02
        lda     #$09
        ldy     #$00
        sta     ($02),y
        php
        sei
        lda     $6000
        lda     $754B
        lda     $6090
        lda     $7542
        lda     $7543
        lda     $7554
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

LB20D:  lda     $9E8C,x
        sta     $20
        lda     #$60
        sta     $1F
LB216:  lda     $1F
        clc
        adc     #$10
        sta     $1F
        bcc     LB221
        inc     $20
LB221:  ldy     #$03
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
        beq     LB216
        lda     $20
        lsr     a
        lda     $1F
        ror     a
        cmp     #$80
        bcc     LB294
        cmp     #$D0
        bcs     LB28A
LB250:  lda     $1F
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
LB264:  lda     ($1F),y
        sta     ($21),y
        iny
        cpy     #$10
        bcc     LB264
        lda     $20
        lsr     a
        lda     $1F
        ror     a
        cmp     #$C8
        bcs     LB285
        lda     $1F
        adc     #$10
        sta     $1F
        lda     $20
        adc     #$00
        sta     $20
        bne     LB250
LB285:  ldy     #$02
        jsr     LA347
LB28A:  lda     #$18
        jsr     LE659
        lda     #$19
        jmp     LB046

LB294:  rts

LB295:  sta     $1C
        ldy     #$00
LB299:  lsr     $1C
        bcc     LB2A4
        tya
        clc
        adc     $1B
        bcs     LB2B2
        tay
LB2A4:  lda     $1C
        beq     LB2AE
        asl     $1B
        bcc     LB299
        bcs     LB2B2
LB2AE:  cpy     #$FA
        bcc     LB2B4
LB2B2:  ldy     #$FA
LB2B4:  lda     #$00
        sta     $1B
        sta     $1C
        tya
LB2BB:  cmp     #$64
        bcc     LB2C5
        sbc     #$64
        inc     $1B
        bne     LB2BB
LB2C5:  cmp     #$0A
        bcc     LB2CF
        sbc     #$0A
        inc     $1C
        bne     LB2C5
LB2CF:  sta     $1D
        rts

        lda     $97,x
        bne     LB30E
        lda     $063C,x
        beq     LB2F2
        clc
        adc     #$01
        sta     $063C,x
        cmp     $063B
        bcc     LB2F2
        lda     #$01
        sta     $063C,x
        txa
        pha
        jsr     LB12F
        pla
        tax
LB2F2:  lda     $063F,x
        beq     LB30E
        clc
        adc     #$01
        sta     $063F,x
        cmp     $063E
        bcc     LB30E
        lda     #$01
        sta     $063F,x
        txa
        pha
        jsr     LB20D
        pla
        tax
LB30E:  lda     #$14
        sta     $91,x
        sta     $062C,x
        lda     $0B
        bpl     LB320
        lda     LB458,x
        ldy     #$01
        bne     LB325
LB320:  lda     LB45A,x
        ldy     #$04
LB325:  sty     $87,x
        sta     $89,x
        lda     #$00
        sta     $8F,x
        lda     $8D,x
        pha
        sta     $8B,x
        jsr     L9DFA
        lda     $0B
        bpl     LB341
        lda     $9D
        clc
        adc     LB45C,x
        sta     $9D
LB341:  jsr     L9EC0
        stx     $1B
        txa
        asl     a
        adc     #$83
        tax
LB34B:  jsr     LB4AC
        and     #$07
        beq     LB34B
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
        lda     LB45A,x
        clc
        adc     #$40
        sta     $02
        ldy     #$00
LB374:  lda     ($02),y
        bne     LB37C
        lda     #$F0
        sta     ($02),y
LB37C:  iny
        cpy     #$03
        bcc     LB374
        ldy     #$10
LB383:  lda     ($02),y
        bne     LB38B
        lda     #$F0
        sta     ($02),y
LB38B:  iny
        cpy     #$13
        bcc     LB383
        lda     #$04
        sta     $87,x
        ldy     $0B
        bpl     LB39D
        lda     LB458,x
        bne     LB39F
LB39D:  lda     #$07
LB39F:  sta     $89,x
        pla
        sta     $8B,x
        jsr     L9DFA
        jsr     L9EE8
        jsr     L9E8F
        stx     $20
        jsr     L9C92
        ldx     $20
        lda     $8B,x
        beq     LB3C9
        lda     $08
        cmp     #$FC
        bne     LB3C4
        jsr     LC916
        jmp     LB3CA

LB3C4:  lda     $0619
        beq     LB3CA
LB3C9:  rts

LB3CA:  lda     $77
        beq     LB3C9
        lda     $4F
        bne     LB3C9
        lda     $0664
        bpl     LB3C9
        ldx     $8B
        lda     $A0,x
        cmp     #$7F
        bcs     LB3C9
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
        beq     LB410
        lda     #$80
LB410:  sta     $1B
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
        bcc     LB453
        and     #$07
        bne     LB453
        lda     $02
        clc
        adc     #$80
        sta     $02
        bcc     LB446
        inc     $03
LB446:  ldy     #$00
        lda     $652D
        sta     ($02),y
        iny
        lda     $0101
        sta     ($02),y
LB453:  inc     $A0,x
        inc     $A0,x
        rts

LB458:  .byte   $03
        .byte   $09
LB45A:  brk
        .byte   $0D
LB45C:  .byte   $EE
        .byte   $12
LB45E:  lda     $0B
        bpl     LB469
        lda     LB458,x
        ldy     #$01
        bne     LB46E
LB469:  lda     LB45A,x
        ldy     #$04
LB46E:  sty     $87,x
        sta     $89,x
        lda     #$00
        sta     $8F,x
        stx     $1B
        txa
        asl     a
        adc     #$83
        tax
LB47D:  jsr     LB4AC
        and     #$07
        beq     LB47D
        ldx     $1B
        sta     $8B,x
        sta     $8D,x
        jsr     L9DFA
        lda     $0B
        bpl     LB499
        lda     $9D
        clc
        adc     LB45C,x
        sta     $9D
LB499:  jsr     L9EE8
        jsr     L9E8F
        stx     $20
        jsr     L9C92
        ldx     $20
        lda     #$00
        sta     $8B,x
        rts

        rts

LB4AC:  jsr     LB4B2
        jsr     LB4B2
LB4B2:  lda     $00,x
        eor     $01,x
        bne     LB4BC
        cmp     $01,x
        beq     LB4BE
LB4BC:  asl     a
        asl     a
LB4BE:  rol     $00,x
        rol     $01,x
        lda     $00,x
        rts

LB4C5:  lda     $062C,x
        cmp     #$02
        bcs     LB4F0
        lda     $1D
        adc     $1D
        cmp     #$0A
        bcc     LB4D6
        sbc     #$0A
LB4D6:  sta     $1D
        lda     $1C
        adc     $1C
        cmp     #$0A
        bcc     LB4E2
        sbc     #$0A
LB4E2:  sta     $1C
        lda     $1B
        adc     $1B
        cmp     #$0A
        bcc     LB4EE
        sbc     #$0A
LB4EE:  sta     $1B
LB4F0:  rts

        txa
        asl     a
        tay
        lda     $0615,y
        clc
        adc     #$01
        bit     $0B
        bpl     LB501
        clc
        adc     #$03
LB501:  sta     $1B
        lda     $0614,y
        cmp     #$01
        bcc     LB510
        lda     $1B
        adc     #$09
        sta     $1B
LB510:  lda     $1B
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
        bne     LB536
        jsr     LB53F
LB536:  jsr     LA2D0
        lda     #$1E
        sta     $0679,x
        rts

LB53F:  txa
        sta     $1E
        asl     a
        adc     $1E
        asl     a
        tay
        lda     $1D
        clc
        adc     $0605,y
        cmp     #$3A
        bcc     LB554
        sbc     #$0A
        sec
LB554:  sta     $0605,y
        lda     $0604,y
        adc     $1C
        cmp     #$3A
        bcc     LB563
        sbc     #$0A
        sec
LB563:  sta     $0604,y
        lda     $0603,y
        adc     $1B
        cmp     #$3A
        bcc     LB572
        sbc     #$0A
        sec
LB572:  sta     $0603,y
        lda     $0602,y
        adc     #$00
        cmp     #$3A
        bcc     LB581
        sbc     #$0A
        sec
LB581:  sta     $0602,y
        lda     $0601,y
        adc     #$00
        cmp     #$3A
        bcc     LB590
        sbc     #$0A
        sec
LB590:  sta     $0601,y
        lda     $0600,y
        adc     #$00
        cmp     #$3A
        bcc     LB59E
        sbc     #$0A
LB59E:  sta     $0600,y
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
        lda     LB5C5,y
        sta     $91,x
        rts

LB5C5:  asl     $1419,x
        bpl     LB5D6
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
LB5D6:  .byte   $14
        bpl     LB5E5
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
LB5E5:  .byte   $14
        bpl     LB5F6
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
LB5F6:  bpl     LB605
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
LB605:  ldx     #$07
LB607:  lda     $79,x
        beq     LB666
        lda     #$00
        sta     $79,x
        stx     $1D
        txa
        asl     a
        tay
        lda     LB672,y
        sta     $00
        sta     $1B
        lda     LB673,y
        sta     $01
        sta     $1C
        bit     $0B
        bpl     LB634
        lda     $08
        bmi     LB634
        cpy     #$08
        bcc     LB634
        cpy     #$0C
        bcs     LB634
        ldy     #$10
LB634:  lda     LB682,y
        sta     $02
        lda     LB683,y
        sta     $03
        sty     $1F
        ldy     $1D
        lda     LB66A,y
        sta     $1E
        ldy     #$00
LB649:  lda     ($1B),y
        cmp     #$30
        bne     LB65A
        inc     $00
        dec     $1E
        iny
        lda     $1E
        cmp     #$02
        bcs     LB649
LB65A:  lda     LB694,x
        sta     $05
        lda     $1E
        jsr     LD5CC
        ldx     $1D
LB666:  dex
        bpl     LB607
        rts

LB66A:  asl     $06
        .byte   $04
        .byte   $04
        .byte   $02
        .byte   $02
        asl     $06
LB672:  brk
LB673:  asl     $06
        asl     $0C
        asl     $10
        asl     $14
        asl     $16
        asl     $79
        ora     #$79
        .byte   $09
LB682:  .byte   $92
LB683:  ora     $1DC2,x
        .byte   $12
        asl     $1E42,x
        bit     $2C1E
        asl     $1C24,x
        bit     $1C
        php
        .byte   $16
LB694:  cpx     #$F0
        cpx     #$F0
        cpx     #$F0
        ldy     #$A0
        lda     #$03
        sta     $2B
        lda     #$00
        sta     $2E
        lda     #$16
        sta     $2D
        ldx     $2F
        lda     LB6B0,x
        sta     $2C
        rts

LB6B0:  .byte   $0C
        .byte   $0C
        .byte   $0C
        .byte   $17
        .byte   $0F
        bpl     LB6D2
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
LB6D2:  bne     LB729
        ldy     $2E
        jsr     L8952
        lda     $11
        bne     LB729
        lda     $2E
        bne     LB6F3
        lda     $77
        beq     LB6EA
        ldx     #$00
        jsr     LB45E
LB6EA:  lda     $78
        beq     LB6F3
        ldx     #$01
        jsr     LB45E
LB6F3:  inc     $2E
        lda     $2E
        cmp     #$06
        bne     LB729
        lda     #$05
        sta     $2E
        lda     #$01
        sta     $2B
        lda     $2C
        jsr     LD670
        lda     $2C
        cmp     #$0C
        bne     LB729
        ldx     $2F
        lda     LB7AA,x
        sta     $17A2
        lda     #$B0
        sta     $17A3
        lda     LB7C5,x
        sec
        sbc     #$01
        sta     $17A4
        lda     #$B0
        sta     $17A5
LB729:  lda     $2B
        cmp     #$01
        beq     LB730
        rts

LB730:  lda     $29
        ora     $2A
        and     #$01
        beq     LB73C
        lda     #$01
        sta     $2D
LB73C:  lda     $12
        bne     LB7A9
        dec     $2D
        lda     $2D
        bne     LB7A9
        lda     #$0B
        jsr     LD670
        lda     #$0E
        jsr     LD670
        lda     #$00
        sta     $08
        sta     $2B
        ldx     $2F
        lda     LB7AA,x
        sta     $30
        sta     $32
        lda     LB7C5,x
        sta     $31
        sta     $33
        lda     LB7E0,x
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
        beq     LB79D
        jsr     LA7C9
LB79D:  ldx     #$01
        lda     $77,x
        beq     LB7A6
        jsr     LA7C9
LB7A6:  jsr     LB81C
LB7A9:  rts

LB7AA:  bmi     LB7DD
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
        .byte   $31
LB7C5:  rol     $31,x
        .byte   $33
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
LB7DD:  .byte   $33
        rol     $39,x
LB7E0:  brk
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
        .byte   $06
LB7FB:  lda     #$00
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

LB81C:  lda     $2F
        and     #$03
        bne     LB827
        lda     #$05
        clv
        bvc     LB83B
LB827:  cmp     #$01
        bne     LB830
        lda     #$06
        clv
        bvc     LB83B
LB830:  cmp     #$02
        bne     LB839
        lda     #$07
        clv
        bvc     LB83B
LB839:  lda     #$08
LB83B:  jsr     LE659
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
        lda     LB7AA,y
        sta     $30
        lda     LB7C5,y
        sta     $31
        lda     #$1A
        jsr     LE659
        lda     #$01
        sta     $35
        sta     $37
        lda     #$78
        sta     $41
        sta     $0670
        bne     LB89D
        lda     #$04
        sta     $3C
        lda     #$63
        sta     $3B
        lda     #$B8
        sta     $3F
        lda     #$12
        sta     $40
        ldy     $2F
        lda     LB7AA,y
        sta     $32
        lda     LB7C5,y
        sta     $33
        lda     #$1A
        jsr     LE659
        lda     #$01
        sta     $36
        sta     $37
        lda     #$78
        sta     $0672
        sta     $42
LB89D:  ldy     LBA76,x
        lda     $77,y
        bne     LB8AD
        lda     #$09
        jsr     LE659
        clv
        bvc     LB8B7
LB8AD:  lda     $35,y
        beq     LB8B7
        lda     #$09
        jsr     LE659
LB8B7:  lda     #$0C
        jmp     LE659

        lda     $35,x
        bne     LB8C1
        rts

LB8C1:  lda     $35,x
        cmp     #$01
        bne     LB93C
        lda     $41,x
        cmp     #$78
        bne     LB8ED
        ldy     LBA76,x
        lda     $77,y
        bne     LB8E4
        lda     #$09
        jsr     LE659
        lda     #$0B
        jsr     LD670
        lda     #$21
        clv
        bvc     LB8EA
LB8E4:  jsr     LBCD3
        lda     LBA78,x
LB8EA:  jsr     LD670
LB8ED:  dec     $41,x
        bne     LB93C
        ldy     LBA76,x
        lda     $77,y
        bne     LB902
        lda     #$03
        sta     $35,x
        lda     #$1E
        clv
        bvc     LB921
LB902:  lda     $35,x
        cmp     $35,y
        bcc     LB91B
        jsr     LBCD3
        lda     LBA7A,x
        jsr     LD670
        lda     #$02
        sta     $35,x
        lda     #$C8
        clv
        bvc     LB921
LB91B:  lda     #$03
        sta     $35,x
        lda     #$1E
LB921:  sta     $41,x
        lda     #$00
        sta     $068D,x
        sta     $068F,x
        sta     $0691,x
        sta     $0693,x
        sta     $0695,x
        sta     $0697,x
        lda     #$05
        jsr     LA26F
LB93C:  lda     $35,x
        cmp     #$02
        bne     LB9A3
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
        bcc     LB95B
        lda     #$00
LB95B:  sta     $0691,x
        lda     $068F,x
        adc     #$00
        cmp     #$0A
        bcc     LB969
        lda     #$00
LB969:  sta     $068F,x
        lda     $068D,x
        adc     #$00
        cmp     #$0A
        bcc     LB977
        lda     #$00
LB977:  sta     $068D,x
        jsr     LA2D0
        dec     $41,x
        bne     LB9A3
        lda     LBA7E,x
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
LB9A3:  lda     $35,x
        cmp     #$03
        bne     LB9E7
        lda     $41,x
        cmp     #$1E
        bne     LB9CD
        ldy     LBA76,x
        lda     $77,y
        bne     LB9C1
        lda     #$0B
        jsr     LD670
        lda     #$0D
        clv
        bvc     LB9C7
LB9C1:  jsr     LBCD3
        lda     LBA7C,x
LB9C7:  jsr     LD670
        clv
        bvc     LB9DA
LB9CD:  lda     $41,x
        bne     LB9DA
        lda     $0F
        and     #$03
        bne     LB9DA
        jsr     LBAA9
LB9DA:  lda     $41,x
        beq     LB9E7
        dec     $41,x
        bne     LB9E7
        lda     #$05
        jsr     LA26F
LB9E7:  lda     $35,x
        cmp     #$04
        bne     LBA40
        ldy     LBA76,x
        lda     $77,y
        bne     LBA13
        lda     $44
        cmp     #$02
        bne     LBA01
        jsr     LBA80
        clv
        bvc     LBA10
LBA01:  lda     #$1E
        sta     $43
        lda     #$09
        jsr     LE659
        lda     #$00
        sta     $35
        sta     $36
LBA10:  clv
        bvc     LBA40
LBA13:  lda     $35,y
        cmp     #$04
        bne     LBA38
        lda     $44
        cmp     #$02
        bne     LBA26
        jsr     LBA80
        clv
        bvc     LBA35
LBA26:  lda     #$1E
        sta     $43
        lda     #$09
        jsr     LE659
        lda     #$00
        sta     $35
        sta     $36
LBA35:  clv
        bvc     LBA40
LBA38:  txa
        clc
        adc     $069F,x
        jsr     LD670
LBA40:  lda     $35,x
        cmp     #$05
        bne     LBA75
        dec     $069D,x
        lda     $069D,x
        lsr     a
        lsr     a
        lsr     a
        and     #$01
        bne     LBA5D
        txa
        clc
        adc     #$11
        jsr     LD670
        clv
        bvc     LBA64
LBA5D:  txa
        clc
        adc     #$14
        jsr     LD670
LBA64:  lda     $069D,x
        bne     LBA75
        lda     #$00
        sta     $35,x
        lda     #$01
        sta     $069B,x
        jmp     LAD4E

LBA75:  rts

LBA76:  ora     ($00,x)
LBA78:  .byte   $22
        .byte   $23
LBA7A:  bit     $25
LBA7C:  rol     $27
LBA7E:  eor     $56,x
LBA80:  lda     #$01
        sta     $06A5
        lda     #$00
        sta     $06B1
        sta     $06B2
        sta     $06B3
        lda     $06A7
        bne     LBA9A
        lda     #$10
        clv
        bvc     LBAA5
LBA9A:  cmp     #$01
        bne     LBAA3
        lda     #$11
        clv
        bvc     LBAA5
LBAA3:  lda     #$0F
LBAA5:  jsr     LE659
        rts

LBAA9:  txa
        asl     a
        tay
        lda     $39,y
        sta     $1D
        lda     $3A,y
        sta     $1E
        ldy     #$00
        tya
LBAB9:  ora     ($1D),y
        iny
        cpy     #$0A
        bcc     LBAB9
        cmp     #$00
        bne     LBB3A
        php
        sei
        lda     $6000
        lda     $7547
        lda     $60B0
        lda     $7541
        lda     $7543
        lda     $7555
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
LBAF2:  lda     $6507
        sta     $0102,y
        iny
        lda     #$F0
        sta     $0102,y
        iny
        cpy     #$10
        bcc     LBAF2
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
        bcc     LBB26
        inc     $3A,x
LBB26:  lda     $3D,x
        clc
        adc     #$80
        sta     $3D,x
        bcc     LBB31
        inc     $3E,x
LBB31:  txa
        lsr     a
        tax
        jsr     LBB90
        clv
        bvc     LBB8A
LBB3A:  lda     #$04
        sta     $35,x
        lda     #$2D
        sta     $0677,x
        lda     #$00
        sta     $0679,x
        lda     LBA76,x
        tay
        lda     $77,y
        beq     LBB7F
        lda     $35,y
        bne     LBB7F
        tya
        asl     a
        tay
        lda     $30,y
        cmp     #$30
        bne     LBB73
        lda     $31,y
        cmp     #$35
        bcs     LBB73
        lda     #$04
        sta     $35,x
        lda     #$4C
        sta     $069F,x
        jmp     LBB8A

LBB73:  jsr     LBCD3
        lda     #$05
        sta     $35,x
        lda     #$7D
        sta     $069D,x
LBB7F:  lda     $35,x
        cmp     #$04
        bne     LBB8A
        lda     #$4C
        sta     $069F,x
LBB8A:  lda     #$1B
        jsr     LE659
        rts

LBB90:  lda     $0697,x
        clc
        adc     #$01
        cmp     #$0A
        bcc     LBB9C
        lda     #$00
LBB9C:  sta     $0697,x
        sta     $1C
        lda     $0695,x
        adc     #$00
        cmp     #$0A
        bcc     LBBAC
        lda     #$00
LBBAC:  sta     $0695,x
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
        bcc     LBBCC
        and     #$0F
        sec
LBBCC:  sta     $0691,x
        lda     $068F,x
        adc     $0695,x
        cmp     #$0A
        bcc     LBBDC
        and     #$0F
        sec
LBBDC:  sta     $068F,x
        lda     $068D,x
        adc     #$00
        cmp     #$0A
        bcc     LBBEB
        and     #$0F
        sec
LBBEB:  sta     $068D,x
        cld
        jmp     LA2D0

        lda     $43
        cmp     #$0A
        bcc     LBBFD
        dec     $43
        clv
        bvc     LBC15
LBBFD:  ldy     $2E
        jsr     L8952
        lda     $11
        bne     LBC15
        dec     $2E
        lda     $2E
        cmp     #$00
        bne     LBC15
        lda     #$00
        sta     $43
        jsr     LAB34
LBC15:  rts

        lda     #$20
        sta     $AD
        lda     #$1E
        sta     $AE
        ldy     #$00
        lda     $08BC
        and     #$E0
        cmp     #$E0
        bne     LBC36
LBC29:  lda     LBC7A,y
        sta     ($AD),y
        iny
        cpy     #$14
        bcc     LBC29
        clv
        bvc     LBC6B
LBC36:  lda     LBC6C,y
        sta     ($AD),y
        iny
        cpy     #$0E
        bcc     LBC36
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
        beq     LBC69
        asl     a
        asl     a
        adc     a:$C3
        adc     a:$C4
        tax
        lda     LBC8E,x
        sta     ($AD),y
        iny
        lda     #$A0
        sta     ($AD),y
LBC69:  pla
        tax
LBC6B:  rts

LBC6C:  .byte   $43
        ldy     #$52
        ldy     #$45
        ldy     #$44
        ldy     #$49
        ldy     #$54
        ldy     #$53
        .byte   $A0
LBC7A:  lsr     $A0
        .byte   $52
        ldy     #$45
        ldy     #$45
        ldy     #$20
        ldy     #$20
        ldy     #$50
        ldy     #$4C
        ldy     #$41
        ldy     #$59
        .byte   $A0
LBC8E:  jsr     L2020
        jsr     L1A20
        jsr     L2020
        ora     $201B,y
        jsr     L1D18
        .byte   $1C
        lda     $069B,x
        bne     LBCA4
        rts

LBCA4:  lda     LBA76,x
LBCA7:  tay
        lda     $35,y
        beq     LBCB0
        jmp     LBCC0

LBCB0:  lda     $77,y
        bne     LBCBF
        txa
        clc
        adc     #$18
        jsr     LD670
        jmp     LBCC0

LBCBF:  rts

LBCC0:  lda     #$00
        sta     $069B,x
        sta     $95,x
        sta     $93,x
        lda     #$04
        sta     $35,x
        lda     #$18
        sta     $069F,x
        rts

LBCD3:  stx     $05C0
        txa
        asl     a
        asl     a
        asl     a
        adc     $05C0
        adc     $05C0
        tax
        ldy     #$00
LBCE3:  lda     LBD24,x
        sta     $02
        inx
        lda     LBD24,x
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
        bne     LBCE3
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
        brk
        brk
        brk
        brk
        brk
        brk
        brk
LBD24:  brk
        bpl     LBCA7
        bpl     LBD29
LBD29:  ora     ($80),y
        ora     ($00),y
        .byte   $12
        rol     $10,x
        ldx     $10,y
        rol     $11,x
        ldx     $11,y
        rol     $12,x
        lda     $06B1
        bne     LBD6D
        lda     $29
        ora     $2A
        and     #$01
        beq     LBD6D
        inc     $06B3
        lda     $06B3
        cmp     #$02
        bcc     LBD6D
        lda     #$01
        sta     $06B1
        sta     $06B2
        lda     #$00
        sta     $06C0
        sta     $06C1
        lda     $0F
        and     #$03
        bne     LBD6D
        lda     #$01
        sta     $06C0
        sta     $06C1
LBD6D:  inc     $06A6
        lda     $06A6
        cmp     #$05
        bcs     LBD78
        rts

LBD78:  lda     #$00
        sta     $06A6
        lda     $06A5
        bne     LBD83
        rts

LBD83:  lda     #$00
        sta     $06BF
        lda     #$00
        sta     $06A4
        lda     $77
        bne     LBD94
        jmp     LBE3B

LBD94:  php
        sei
        lda     $6000
        lda     $7545
        lda     $60B0
        lda     $7543
        lda     $7543
        lda     $7543
        lda     $7541
        lda     $7540
        lda     $7552
        lda     $60B0
        plp
        ldy     $06A5
        lda     $06A7
        bne     LBDC3
        lda     $7DE0,y
        clv
        bvc     LBDD0
LBDC3:  cmp     #$01
        bne     LBDCD
        lda     $7E5C,y
        clv
        bvc     LBDD0
LBDCD:  lda     $7D1D,y
LBDD0:  sta     $064D
        lda     $06B1
        cmp     #$01
        bne     LBDFE
        lda     $064D
        cmp     #$0B
        bne     LBDE9
        lda     #$02
        sta     $06B1
        clv
        bvc     LBDFE
LBDE9:  cmp     #$1D
        bne     LBDF5
        lda     #$02
        sta     $06B1
        clv
        bvc     LBDFE
LBDF5:  cmp     #$29
        bne     LBDFE
        lda     #$02
        sta     $06B1
LBDFE:  lda     $06B1
        cmp     #$02
        bcc     LBE34
        lda     $06C0
        bne     LBE1F
        ldy     $06B1
        cpy     #$0E
        bne     LBE16
        lda     #$01
        sta     $06BF
LBE16:  lda     $7F6C,y
        inc     $06B1
        clv
        bvc     LBE31
LBE1F:  ldy     $06B1
        cpy     #$17
        bne     LBE2B
        lda     #$01
        sta     $06BF
LBE2B:  lda     $7F54,y
        inc     $06B1
LBE31:  clv
        bvc     LBE37
LBE34:  lda     $064D
LBE37:  tay
        jsr     L89B7
LBE3B:  lda     #$01
        sta     $06A4
        lda     $78
        bne     LBE47
        jmp     LBEEB

LBE47:  php
        sei
        lda     $6000
        lda     $7549
        lda     $6080
        lda     $7540
        lda     $755E
        lda     $6090
        plp
        ldy     $06A5
        lda     $06A7
        bne     LBE6A
        lda     $7DE0,y
        clv
        bvc     LBE80
LBE6A:  cmp     #$01
        bne     LBE74
        lda     $7ED8,y
        clv
        bvc     LBE80
LBE74:  tya
        cmp     #$AC
        bcc     LBE7C
        clc
        adc     #$0C
LBE7C:  tay
        lda     $7D1D,y
LBE80:  sta     $064D
        lda     $06B2
        cmp     #$01
        bne     LBEAE
        lda     $064D
        cmp     #$0B
        bne     LBE96
        lda     #$02
        sta     $06B2
LBE96:  lda     $064D
        cmp     #$1D
        bne     LBEA2
        lda     #$02
        sta     $06B2
LBEA2:  lda     $064D
        cmp     #$29
        bne     LBEAE
        lda     #$02
        sta     $06B2
LBEAE:  lda     $06B2
        cmp     #$02
        bcc     LBEE4
        lda     $06C1
        bne     LBECF
        ldy     $06B2
        cpy     #$0E
        bne     LBEC6
        lda     #$01
        sta     $06BF
LBEC6:  lda     $7F7C,y
        inc     $06B2
        clv
        bvc     LBEE1
LBECF:  ldy     $06B2
        cpy     #$17
        bne     LBEDB
        lda     #$01
        sta     $06BF
LBEDB:  lda     $7F8C,y
        inc     $06B2
LBEE1:  clv
        bvc     LBEE7
LBEE4:  lda     $064D
LBEE7:  tay
        jsr     L89B7
LBEEB:  lda     $06BF
        bne     LBF18
        inc     $06A5
        lda     $06A7
        bne     LBF00
        lda     $06A5
        cmp     #$7C
        clv
        bvc     LBF11
LBF00:  cmp     #$01
        bne     LBF0C
        lda     $06A5
        cmp     #$7C
        clv
        bvc     LBF11
LBF0C:  lda     $06A5
        cmp     #$B6
LBF11:  bcc     LBF18
        lda     #$01
        sta     $06BF
LBF18:  lda     $06BF
        beq     LBF40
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
        bcc     LBF40
        lda     #$00
        sta     $06A7
LBF40:  rts

        lda     $069B,x
        beq     LBF47
        rts

LBF47:  lda     $08
        bne     LBF87
        lda     $77,x
        beq     LBF87
        lda     $35,x
        bne     LBF87
        lda     $0F
        and     #$7F
        bne     LBF87
        lda     $06B5,x
        bne     LBF87
        inc     $06B7,x
        lda     $06B7,x
        cmp     $06BB,x
        bcc     LBF87
        txa
        asl     a
        tay
        lda     $30,y
        cmp     #$30
        bne     LBF87
        lda     $31,y
        cmp     #$32
        bcc     LBF87
        lda     #$01
        sta     $06B5,x
        lda     #$00
        sta     $06B9,x
        sta     $06BD,x
LBF87:  rts

        lda     $06B5,x
        bne     LBF8E
        rts

LBF8E:  inc     $06BD,x
        lda     $06BD,x
        cmp     #$07
        bcs     LBF99
        rts

LBF99:  lda     #$00
        sta     $06BD,x
        lda     $06B9,x
        cmp     #$44
        beq     LBFF4
        cpx     #$00
        bne     LBFAE
        lda     #$00
        clv
        bvc     LBFB0
LBFAE:  lda     #$01
LBFB0:  sta     $06A4
        inc     $06B9,x
        lda     $06B9,x
        tay
        lda     $C0A8,y
        tay
        jsr     L89B7
        lda     $06B9,x
        cmp     #$63
        bne     LBFD2
        lda     #$00
        sta     $06B5,x
        lda     #$F0
        sta     $06BB,x
LBFD2:  lda     $06B9,x
        cmp     #$8B
        bne     LBFE3
        lda     #$00
        sta     $06B5,x
        lda     #$F0
        sta     $06BB,x
LBFE3:  lda     $06B9,x
        cmp     #$B3
        bne     LBFF4
        lda     #$00
        sta     $06B5,x
        lda     #$F0
        sta     $06BB,x
LBFF4:  lda     $77,x
        bne     LC017
        cpx     #$00
        bne     LC00B
        lda     $06B9,x
        .byte   $C9
