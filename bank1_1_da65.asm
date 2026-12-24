; da65 V2.19 - Git 2fa92f9
; Created:    2026-12-25 03:03:16
; Input file: rom\bank1_1.bin
; Page:       1


        .setcpu "6502"

L0000           := $0000
L0200           := $0200
L0201           := $0201
L028E           := $028E
L2020           := $2020
L2040           := $2040
L20FE           := $20FE
L4B7E           := $4B7E
L6000           := $6000
L6002           := $6002
L600D           := $600D
L600F           := $600F
L6B08           := $6B08
LF303           := $F303
LFEFC           := $FEFC
        sbc     ($0D),y
        lda     #$FE
        sta     $0C25,x
        sec
        rts

        sta     $D9
        jsr     L4B7E
        sta     $0C39,x
        lda     $D9
        sta     $0C2F,x
        sec
        rts

        brk
        bpl     L5033
        plp
        brk
        brk
        asl     a
        asl     a:L0000
        brk
        brk
        .byte   $02
        brk
        ora     $02
        brk
        brk
        .byte   $02
        brk
        inc     a:$02,x
        brk
        .byte   $02
        brk
        sbc     a:L0000,x
        brk
        ora     (L0000,x)
        .byte   $02
        .byte   $02
        brk
        inc     a:$02,x
        .byte   $02
        .byte   $02
        brk
        .byte   $FE
        .byte   $02
L5033:  brk
        .byte   $02
        .byte   $02
        brk
        inc     a:$02,x
        .byte   $02
        .byte   $02
        brk
        inc     a:$02,x
        .byte   $02
        .byte   $02
        brk
        inc     a:$02,x
        .byte   $02
        .byte   $02
        brk
        inc     a:$02,x
        .byte   $02
        .byte   $02
        brk
        inc     a:$02,x
        .byte   $02
        .byte   $02
        brk
        inc     a:$02,x
        .byte   $02
        .byte   $02
        brk
        inc     a:$02,x
        .byte   $02
        .byte   $02
        brk
        inc     a:$02,x
        .byte   $02
        .byte   $02
        brk
        inc     a:$02,x
        .byte   $02
        .byte   $02
        brk
        inc     a:$02,x
        .byte   $02
        .byte   $02
        brk
        inc     a:$02,x
        .byte   $02
        .byte   $02
        brk
        inc     a:$02,x
        .byte   $02
        .byte   $02
        brk
        inc     a:$02,x
        .byte   $02
        .byte   $02
        brk
        inc     a:$02,x
        .byte   $02
        .byte   $02
        brk
        inc     a:$01,x
        .byte   $02
        brk
        brk
        brk
        php
        .byte   $04
        php
        .byte   $FC
L5096:  php
        .byte   $FC
        jsr     LFEFC
        brk
        php
        asl     a
        .byte   $50
L509F:  .byte   $FF
        inc     $0800,x
        brk
        php
        ora     ($18,x)
        .byte   $02
        php
        ora     ($FE,x)
        brk
        php
        .byte   $03
        php
        sbc     $0508,y
        php
        .byte   $FC
        php
        ora     $08
        sbc     $0508,y
        php
        .byte   $FC
        php
        ora     $08
        .byte   $FA
        php
        ora     $08
        .byte   $FC
        php
        ora     $08
        .byte   $FA
        php
        ora     $08
        .byte   $FA
        inc     $0800,x
        php
        jsr     L20FE
        brk
        ora     ($80,x)
        inc     $0800,x
        asl     a
        .byte   $D0
L50DB:  .byte   $FF
        inc     a:L0000,x
        brk
        iny
        cmp     $C8,x
        cmp     #$74
        ldx     $B3C3,y
        ldy     $26A9
        ldy     #$28
        .byte   $97
        ldy     $AA8E
        stx     $1A
        .byte   $7F
        sed
        .byte   $77
        .byte   $3C
        adc     ($E0),y
        ror     a
        cpx     #$64
        .byte   $37
        .byte   $5F
        dec     $D259,x
        .byte   $54
        .byte   $0F
        bvc     L5096
        .byte   $4B
        .byte   $53
        .byte   $47
        eor     ($43),y
        txa
        .byte   $3F
        sed
        .byte   $3B
        txs
        sec
        adc     $6D35
        .byte   $32
        tya
        .byte   $2F
        .byte   $EC
        .byte   $2C
L5118:  ror     $2A
        .byte   $04
        plp
        cmp     $25
        ldx     $23
        lda     $21
        cmp     ($1F,x)
        sbc     $4A1D,y
        .byte   $1C
        .byte   $B3
        .byte   $1A
        .byte   $33
        ora     $17C8,y
        .byte   $72
        asl     $2F,x
        ora     $FF,x
        .byte   $13
        .byte   $DF
        .byte   $12
        .byte   $CF
        ora     ($CF),y
        bpl     L5118
        .byte   $0F
        sbc     $210E,y
        asl     $0D56
        stx     $0C,y
        sbc     ($0B,x)
        rol     $0B,x
        sty     $0A,x
        .byte   $FC
        ora     #$6C
        ora     #$E4
        php
        .byte   $64
        php
        .byte   $EB
        .byte   $07
        adc     $0D07,y
        .byte   $07
        .byte   $A7
        asl     $47
        asl     $ED
        ora     $97
        ora     $47
        ora     $FA
        .byte   $04
        .byte   $B2
        .byte   $04
        .byte   $6F
        .byte   $04
        .byte   $2F
        .byte   $04
        .byte   $F2
        .byte   $03
        lda     $8303,y
        .byte   $03
        bvc     L5175
        jsr     LF303
L5175:  .byte   $02
        iny
        .byte   $02
        ldy     #$02
        .byte   $7A
        .byte   $02
        lsr     $02,x
        .byte   $34
        .byte   $02
        .byte   $14
        .byte   $02
        inc     $01,x
        cmp     $BE01,y
        ora     ($A5,x)
        ora     ($8D,x)
        ora     ($76,x)
        ora     ($61,x)
        ora     ($4C,x)
        ora     ($39,x)
        ora     ($27,x)
        ora     ($16,x)
        ora     ($06,x)
        ora     ($F7,x)
        brk
        sbc     #$00
        .byte   $DC
        brk
        .byte   $CF
        brk
        brk
        brk
        brk
        asl     $0F00,x
        .byte   $80
        .byte   $07
        cpy     #$03
        brk
        asl     a
        brk
        ora     $80
        .byte   $02
        brk
        asl     $E0
        ora     ($F0,x)
        brk
        sei
        brk
        .byte   $3C
        brk
        rti

        ora     ($A0,x)
        brk
        brk
        .byte   $03
        brk
        .byte   $FF
        .byte   $80
        rti

        jsr     L2040
        bpl     L520B
        bpl     L51D5
        .byte   $04
        .byte   $02
        php
        .byte   $04
        jsr     L0000
        brk
L51D5:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        cpy     #$80
        .byte   $80
        .byte   $80
        .byte   $80
        .byte   $80
        .byte   $80
        .byte   $80
        .byte   $80
        .byte   $80
        brk
        brk
        brk
        cpy     #$80
        .byte   $80
        .byte   $80
        .byte   $80
        .byte   $80
L520B:  .byte   $80
        .byte   $80
        .byte   $80
        .byte   $80
        .byte   $80
        .byte   $80
        .byte   $80
        jsr     L2020
        jsr     L2020
        .byte   $1F
        ora     $161A,x
        .byte   $12
        .byte   $0C
        asl     $03
        ora     (L0000,x)
        jsr     L2020
        ora     $0C16,x
        .byte   $04
        ora     (L0000,x)
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        rti

        rti

        rti

        rti

        rti

        rti

        .byte   $3F
        .byte   $3B
        and     $2D,x
        bit     $18
        .byte   $0C
        .byte   $04
        ora     (L0000,x)
        rti

        rti

        rti

        .byte   $3B
        and     $0418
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
        brk
        brk
        php
        php
        php
        php
        php
        php
        .byte   $04
        php
        php
        php
        php
        php
        php
        php
        php
        php
        php
        php
        php
        php
        php
        php
        php
        php
        php
        php
        brk
        .byte   $3C
        brk
        brk
        ora     ($02,x)
        .byte   $03
        .byte   $04
        ora     $07
        asl     $07
        php
        ora     #$0A
        .byte   $0B
        .byte   $0C
        ora     $0F0E
        bpl     L5296
        .byte   $12
        .byte   $13
        .byte   $14
        ora     $16,x
        .byte   $17
        clc
        bit     a:$40
        brk
        .byte   $04
        brk
        php
        brk
        .byte   $0B
        brk
L5296:  asl     $1200
        brk
        asl     L0000,x
        .byte   $1A
        brk
        ora     $2000,x
        brk
        .byte   $23
        brk
        rol     L0000
        and     #$00
        bit     $2F00
        brk
        bmi     L52AE
L52AE:  .byte   $32
        brk
        .byte   $34
        brk
        and     L0000,x
        .byte   $37
        brk
        and     $3B00,y
        brk
        and     $3E00,x
        brk
        .byte   $3F
        brk
        brk
        brk
        brk
        .byte   $FF
        .byte   $FF
        .byte   $FF
        brk
        brk
        brk
        brk
        .byte   $FF
        .byte   $FF
        .byte   $FF
        .byte   $FF
        .byte   $FF
        .byte   $FF
        .byte   $FF
        .byte   $FF
        .byte   $FF
        .byte   $FF
        .byte   $FF
        .byte   $FF
        .byte   $FF
        .byte   $FF
        .byte   $FF
        php
        php
        php
        php
        php
        php
        php
        php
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
        and     $3D3D,x
        and     $0808,x
        php
        asl     a
        asl     a
        asl     a
        asl     a
        asl     a
        asl     a
        asl     a
        asl     a
        asl     a
        asl     a
        asl     a
        asl     a
        asl     a
        asl     a
        asl     a
        asl     a
        asl     a
        asl     a
        ora     $3F3F,x
        ora     $1D1D,x
        ora     $201D,x
        jsr     L2020
        plp
        plp
        plp
        plp
        plp
        brk
        ora     ($02,x)
        .byte   $03
        .byte   $04
        ora     $06
        .byte   $07
        brk
        .byte   $02
        .byte   $04
        brk
        .byte   $02
        .byte   $04
        brk
        .byte   $02
        .byte   $04
        asl     L0000
        .byte   $02
        .byte   $04
        asl     L0000
        .byte   $02
        .byte   $04
        asl     L0000
        .byte   $02
        .byte   $04
        brk
        .byte   $02
        .byte   $04
        brk
        .byte   $02
        .byte   $04
        brk
        .byte   $02
        .byte   $04
        brk
        .byte   $02
        .byte   $04
        brk
        .byte   $02
        .byte   $04
        brk
        .byte   $02
        .byte   $04
        .byte   $07
        asl     $07
        asl     $07
        asl     $06
        .byte   $07
        asl     $07
        asl     $07
        .byte   $04
        asl     L0000
        .byte   $02
        .byte   $02
        iny
        cli
        sbc     $3258,x
        eor     L5952,y
        iny
        cli
        sbc     $3258,x
        eor     L5952,y
        .byte   $9C
        eor     L5CC5,y
        sec
        .byte   $5F
        lda     $61
        .byte   $73
        adc     $99
        .byte   $67
        and     ($74,x)
        .byte   $BF
        .byte   $74
        sbc     $7374,x
        adc     $5E,x
        adc     ($1A),y
        .byte   $72
        ror     $72,x
        cpy     $73
        ora     $AC6B
        .byte   $6B
        .byte   $67
        jmp     (L6B08)

        .byte   $3F
        ror     a
        .byte   $62
        ror     a
        .byte   $83
        ror     a
        tya
        ror     a
        cpy     #$6A
        inc     $6A
        .byte   $CF
        adc     $FE,x
        adc     $2F,x
        ror     $B9,x
        adc     #$EB
        adc     #$15
        ror     a
        bit     $DD6D
L53A8:  adc     $6E8E
        bit     $6F
        .byte   $A3
        .byte   $6F
        .byte   $22
        bvs     L5431
        bvs     L53A8
        bvs     L53ED
        adc     ($6D),y
        .byte   $54
        dec     $2656
        .byte   $57
        ldy     $55
        eor     $56,x
        .byte   $8F
        .byte   $54
        cmp     $2754,x
        eor     $54,x
        .byte   $57
        sty     $EE57
        .byte   $57
        bvc     L5427
        rts

        cli
        ror     a
        cli
        .byte   $7C
        cli
        .byte   $74
        cli
        ldx     $58
        ora     (L0000,x)
        .byte   $02
        brk
        .byte   $03
        brk
        brk
        brk
        ora     L0000
        asl     L0000
        .byte   $07
        brk
        brk
        brk
        ora     #$00
        asl     a
        brk
L53ED:  brk
        brk
        .byte   $0C
        brk
        ora     a:L0000
        brk
        .byte   $0F
        brk
        bpl     L53F9
L53F9:  ora     (L0000),y
        brk
        brk
        .byte   $13
        brk
        .byte   $14
        brk
        ora     L0000,x
        brk
        brk
        .byte   $17
        brk
        clc
        brk
        ora     L0000,y
        brk
        .byte   $1B
        brk
        .byte   $1C
        brk
        brk
        brk
        asl     $1F00,x
        brk
        brk
        brk
        and     (L0000,x)
        .byte   $22
        brk
        brk
        brk
        bit     L0000
        and     L0000
        brk
        brk
        .byte   $27
        brk
L5427:  plp
        brk
        brk
        brk
        rol     a
        brk
        .byte   $2B
        brk
        brk
        brk
L5431:  and     $2E00
        brk
        brk
        brk
        brk
        brk
        and     (L0000),y
        brk
        brk
        .byte   $33
        brk
        brk
        brk
        brk
        brk
        rol     L0000,x
        brk
        brk
        sec
        brk
        brk
        brk
        .byte   $3A
        brk
        brk
        brk
        .byte   $3C
        brk
        brk
        brk
        brk
        brk
        brk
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
        plp
        php
        brk
        .byte   $02
        .byte   $FC
        php
        sed
        .byte   $02
        bvs     L546B
        .byte   $12
L546B:  brk
        brk
        .byte   $87
        .byte   $5F
        .byte   $54
        stx     $67
        .byte   $54
        bcc     L5475
L5475:  .byte   $82
        brk
        txa
        brk
        brk
        asl     a
        brk
        brk
        .byte   $02
        bmi     L5482
        brk
        .byte   $02
L5482:  sed
        asl     L0000
        php
        .byte   $FC
        .byte   $04
        sed
        .byte   $02
        brk
        .byte   $02
        asl     L0000,x
        brk
        .byte   $87
        adc     $8654,x
        .byte   $89
        .byte   $54
        bcc     L5497
L5497:  .byte   $82
        brk
        txa
        ldy     #$00
        .byte   $0C
        brk
        brk
        .byte   $02
        plp
        .byte   $12
        brk
        .byte   $02
        .byte   $FC
        .byte   $02
        sed
        .byte   $02
        .byte   $FC
        .byte   $02
        sed
        .byte   $04
        .byte   $FC
        .byte   $02
        beq     L54B2
        .byte   $02
        .byte   $B0
L54B2:  .byte   $FF
        .byte   $02
        jsr     L0200
        .byte   $B0
L54B8:  .byte   $FF
        .byte   $02
        jsr     L0200
        .byte   $90
L54BE:  .byte   $FF
        .byte   $02
        bvc     L54C2
L54C2:  .byte   $02
        rts

        .byte   $FF
        .byte   $02
        bvc     L54C8
L54C8:  .byte   $02
        .byte   $70
L54CA:  .byte   $FF
        .byte   $02
        rti

        brk
        .byte   $02
        .byte   $70
L54D0:  .byte   $FF
        .byte   $02
        bvc     L54D4
L54D4:  .byte   $02
        .byte   $70
L54D6:  .byte   $FF
        .byte   $02
        bvc     L54DA
L54DA:  .byte   $02
        .byte   $70
L54DC:  .byte   $FF
        .byte   $87
        .byte   $9F
        .byte   $54
        stx     $AD
        .byte   $54
        bcc     L54E5
L54E5:  .byte   $82
        brk
        txa
        ldy     #$00
        bpl     L54EC
L54EC:  brk
        .byte   $02
        plp
        .byte   $12
        brk
        .byte   $02
        .byte   $FC
        .byte   $04
        sed
        asl     $FC
        .byte   $02
        beq     L54FC
        .byte   $02
        rts

L54FC:  brk
        .byte   $02
        cpy     #$FF
        .byte   $02
        .byte   $80
        brk
        .byte   $02
        ldy     #$FF
        .byte   $02
        .byte   $80
        brk
        .byte   $02
        .byte   $B0
L550B:  .byte   $FF
        .byte   $02
        .byte   $80
        brk
        .byte   $02
        cpy     #$FF
        .byte   $02
        ldy     #$00
        .byte   $02
        .byte   $B0
L5517:  .byte   $FF
        .byte   $02
        cpy     #$00
        .byte   $02
        .byte   $90
L551D:  .byte   $FF
        .byte   $02
        bpl     L5522
        .byte   $02
L5522:  rts

        .byte   $FF
        .byte   $02
        bvs     L5528
        .byte   $87
L5528:  sbc     $8654
        .byte   $F7
        .byte   $54
        bcc     L552F
L552F:  .byte   $82
        brk
        txa
        ldy     #$00
        bpl     L5536
L5536:  brk
        .byte   $02
        .byte   $0C
        .byte   $02
        brk
        .byte   $02
        .byte   $04
        php
        brk
        .byte   $02
        .byte   $04
        asl     a
        brk
        .byte   $02
        .byte   $04
        asl     L0000
        .byte   $02
        .byte   $04
        asl     L0000
        .byte   $02
        .byte   $04
        .byte   $04
        brk
        .byte   $02
        .byte   $04
        php
        brk
        .byte   $02
        bmi     L5559
        .byte   $02
        brk
        brk
L5559:  .byte   $02
        rts

        brk
        .byte   $02
        brk
        brk
        .byte   $02
        ldy     #$00
        .byte   $02
        brk
        brk
        .byte   $02
        bvs     L5568
L5568:  .byte   $02
L5569:  bvc     L5569
        .byte   $02
        brk
        brk
        .byte   $02
        rti

        brk
        .byte   $02
        brk
        brk
        .byte   $02
        bcc     L5577
L5577:  .byte   $02
        brk
        brk
        .byte   $02
        cpx     #$FE
        .byte   $02
        brk
        brk
        .byte   $04
        rts

        brk
        .byte   $02
L5584:  bcs     L5584
        .byte   $02
        brk
        brk
        .byte   $04
        bvs     L558C
L558C:  .byte   $02
        ldy     #$FE
        .byte   $02
        ldy     #$00
        .byte   $02
        brk
        brk
        .byte   $02
        rts

        brk
        .byte   $02
        rts

        inc     $B002,x
        brk
        .byte   $02
        bcc     L55A1
L55A1:  .byte   $02
        brk
        brk
        .byte   $87
        .byte   $37
        eor     $86,x
        .byte   $53
        eor     $90,x
        brk
        .byte   $82
        brk
        txa
        ldy     #$00
        ora     a:L0000,x
        asl     L0000
        .byte   $02
        .byte   $0C
        .byte   $02
        .byte   $04
        php
        brk
        .byte   $02
        .byte   $04
        asl     a
        brk
        .byte   $02
        .byte   $04
        asl     L0000
        .byte   $02
        .byte   $04
        asl     L0000
        .byte   $02
        .byte   $04
        .byte   $04
        brk
        .byte   $02
        .byte   $04
        .byte   $14
        brk
        .byte   $02
        .byte   $04
        .byte   $12
        brk
        .byte   $02
        bmi     L55DA
        asl     L0000
        brk
L55DA:  .byte   $02
        rts

        brk
        .byte   $02
        brk
        brk
        .byte   $02
        ldy     #$00
        .byte   $02
        brk
        brk
        .byte   $02
        bvs     L55E9
L55E9:  .byte   $02
L55EA:  bvc     L55EA
        .byte   $02
        brk
        brk
        .byte   $02
        rti

        brk
        .byte   $02
        brk
        brk
        .byte   $02
        bcc     L55F8
L55F8:  .byte   $02
        brk
        brk
        .byte   $02
        cpx     #$FE
        .byte   $02
        brk
        brk
        .byte   $04
        rts

        brk
        .byte   $02
L5605:  bcs     L5605
        .byte   $02
        brk
        brk
        .byte   $04
        bvs     L560D
L560D:  .byte   $02
        rti

        .byte   $FF
        .byte   $02
        bvs     L5613
L5613:  .byte   $02
        rts

        brk
        .byte   $02
        beq     L5619
L5619:  .byte   $02
L561A:  bcc     L561A
        .byte   $02
        cpx     #$00
        .byte   $02
        brk
        brk
        .byte   $02
        bne     L5625
L5625:  .byte   $02
L5626:  beq     L5626
        .byte   $02
        bne     L562C
        .byte   $02
L562C:  bcs     L562C
        .byte   $02
        brk
        brk
        .byte   $02
        cpy     #$00
        .byte   $02
        bpl     L5638
        .byte   $02
L5638:  cpy     #$FE
        .byte   $02
        brk
        brk
        .byte   $02
        bpl     L5641
        .byte   $02
L5641:  cpx     #$01
        .byte   $02
        brk
        brk
        .byte   $02
        cpx     #$FD
        .byte   $02
        bmi     L564F
        .byte   $02
        brk
        brk
L564F:  .byte   $02
        jsr     L0201
        brk
        brk
        .byte   $87
        ldy     $55,x
        stx     $D4
        eor     $90,x
        brk
        .byte   $82
        brk
        txa
        ldy     #$00
        .byte   $2F
        brk
        brk
        .byte   $02
        .byte   $34
        .byte   $02
        .byte   $FC
        .byte   $02
        .byte   $FC
        .byte   $04
        brk
        asl     $FC
        .byte   $02
        beq     L5675
        asl     a:L0000
L5675:  .byte   $87
        adc     $56
        stx     $6F
        lsr     $90,x
        brk
        .byte   $82
        brk
        txa
        rts

        brk
        .byte   $02
        txa
        brk
        brk
        stx     L0000
        brk
        .byte   $02
        .byte   $3C
        .byte   $02
        brk
        .byte   $02
        sed
        .byte   $02
        brk
        .byte   $02
        .byte   $FC
        .byte   $02
        sed
        .byte   $04
        .byte   $FC
        .byte   $02
        .byte   $0C
        .byte   $02
        brk
        php
        .byte   $FC
        .byte   $02
        sed
        .byte   $02
        .byte   $FC
        .byte   $02
        bvc     L56AB
        .byte   $02
        .byte   $90
L56A6:  .byte   $FF
        .byte   $02
        ldy     #$FF
        .byte   $02
L56AB:  cpy     #$FF
        .byte   $02
        ldy     #$FF
        .byte   $04
        .byte   $B0
L56B2:  .byte   $FF
        .byte   $02
        ldy     #$FF
        .byte   $02
        rti

        .byte   $03
        .byte   $02
        bne     L56BC
L56BC:  .byte   $02
        jsr     L0201
        beq     L56C2
L56C2:  .byte   $02
        bne     L56C5
L56C5:  .byte   $02
        bvc     L56C9
        .byte   $02
L56C9:  bmi     L56CC
        .byte   $02
L56CC:  bvs     L56CF
        .byte   $87
L56CF:  .byte   $89
        lsr     $86,x
        lda     ($56,x)
        bcc     L56D6
L56D6:  .byte   $82
        brk
        txa
        ldy     #$00
        bpl     L56DD
L56DD:  brk
        .byte   $02
        .byte   $3C
        asl     L0000
        .byte   $02
        sed
        .byte   $02
        brk
        .byte   $02
        .byte   $FC
        .byte   $02
        sed
        .byte   $04
        .byte   $FC
        .byte   $02
        .byte   $0C
        .byte   $02
        brk
        php
        .byte   $FC
        .byte   $02
        sed
        .byte   $02
        .byte   $FC
        .byte   $02
        bvc     L5700
        .byte   $04
        brk
        brk
        .byte   $02
        .byte   $90
L56FE:  .byte   $FF
        .byte   $02
L5700:  ldy     #$FF
        .byte   $02
        cpy     #$FF
        .byte   $02
        ldy     #$FF
        .byte   $04
        .byte   $B0
L570A:  .byte   $FF
        .byte   $02
        ldy     #$FF
        .byte   $02
        rti

        .byte   $03
        .byte   $02
        bne     L5714
L5714:  .byte   $02
        jsr     L0201
        beq     L571A
L571A:  .byte   $02
        bne     L571D
L571D:  .byte   $02
        bvc     L5721
        .byte   $02
L5721:  bmi     L5724
        .byte   $02
L5724:  bvs     L5727
        .byte   $87
L5727:  dec     $8656,x
        inc     $56,x
        bcc     L572E
L572E:  .byte   $82
        brk
        txa
        ldy     #$00
        .byte   $12
        brk
        brk
        .byte   $02
        .byte   $1C
        .byte   $02
        brk
        asl     $0204
        bvs     L5744
        .byte   $02
L5740:  bne     L5740
        .byte   $02
        .byte   $90
L5744:  brk
        .byte   $02
        bvc     L5748
L5748:  .byte   $02
L5749:  bne     L5749
        .byte   $04
        bvs     L574E
L574E:  .byte   $02
        .byte   $80
        inc     $B002,x
        brk
        .byte   $87
        rol     $57,x
        stx     $3C
        .byte   $57
        bcc     L575C
L575C:  .byte   $82
        brk
        txa
        ldy     #$00
        php
        brk
        brk
        .byte   $02
        .byte   $1C
        .byte   $02
        brk
        .byte   $02
        .byte   $04
        .byte   $02
        brk
        .byte   $02
        .byte   $04
        .byte   $02
        brk
        .byte   $02
        .byte   $04
        .byte   $02
        brk
        .byte   $02
        cpx     #$02
        .byte   $02
        bne     L577A
L577A:  .byte   $02
        bpl     L577E
        .byte   $02
L577E:  .byte   $80
        brk
        .byte   $02
        bvs     L5783
L5783:  .byte   $02
        bmi     L5787
        .byte   $02
L5787:  beq     L5789
L5789:  .byte   $02
        rti

        ora     ($87,x)
        .byte   $64
        .byte   $57
        stx     $74
        .byte   $57
        bcc     L5794
L5794:  .byte   $82
        brk
        txa
        ldy     #$00
        .byte   $07
        brk
        brk
        .byte   $02
        .byte   $14
        .byte   $04
        brk
        .byte   $02
        .byte   $04
        asl     L0000
        .byte   $02
        .byte   $04
        .byte   $02
        brk
        .byte   $02
        .byte   $04
        .byte   $02
        brk
        .byte   $02
        .byte   $04
        .byte   $02
        brk
        .byte   $02
        .byte   $04
        .byte   $02
        brk
        .byte   $04
        .byte   $04
        .byte   $02
        brk
        .byte   $02
        bne     L57C2
        .byte   $02
        brk
        brk
        .byte   $02
L57BF:  beq     L57BF
        .byte   $02
L57C2:  brk
        brk
        .byte   $02
L57C5:  bne     L57C5
        .byte   $02
        brk
        brk
        .byte   $02
        bcs     L57CE
        .byte   $02
L57CE:  brk
        brk
        .byte   $02
        cpx     #$FE
        .byte   $02
        brk
        brk
        .byte   $02
        .byte   $10
L57D8:  .byte   $FF
        .byte   $02
        brk
        brk
        .byte   $02
        rts

        ora     ($02,x)
        brk
        brk
        .byte   $02
        cpx     #$FE
        .byte   $02
        brk
        brk
        .byte   $02
L57E9:  bcs     L57E9
        .byte   $02
        brk
        brk
        .byte   $87
        .byte   $9C
        .byte   $57
        stx     $B8
        .byte   $57
        bcc     L57F6
L57F6:  .byte   $82
        brk
        txa
        ldy     #$00
        .byte   $12
        brk
        brk
        .byte   $02
        .byte   $14
        asl     a
        brk
        .byte   $02
        .byte   $04
        asl     L0000
        .byte   $02
        .byte   $04
        .byte   $02
        brk
        .byte   $02
        .byte   $04
        .byte   $02
        brk
        .byte   $02
        .byte   $04
        .byte   $02
        brk
        .byte   $02
        .byte   $04
        .byte   $02
        brk
        .byte   $04
        .byte   $04
        .byte   $02
        brk
        .byte   $02
        bne     L5824
        php
        brk
        brk
        .byte   $02
L5821:  beq     L5821
        .byte   $02
L5824:  brk
        brk
        .byte   $02
L5827:  bne     L5827
        .byte   $02
        brk
        brk
        .byte   $02
        bcs     L5830
        .byte   $02
L5830:  brk
        brk
        .byte   $02
        cpx     #$FE
        .byte   $02
        brk
        brk
        .byte   $02
        .byte   $10
L583A:  .byte   $FF
        .byte   $02
        brk
        brk
        .byte   $02
        rts

        ora     ($02,x)
        brk
        brk
        .byte   $02
        cpx     #$FE
        .byte   $02
        brk
        brk
        .byte   $02
L584B:  bcs     L584B
        .byte   $02
        brk
        brk
        .byte   $87
        inc     $8657,x
        .byte   $1A
        cli
        bcc     L5858
L5858:  .byte   $82
        brk
        txa
        ldy     #$00
        ora     L0000,x
        brk
        .byte   $82
        asl     a
        .byte   $B2
        .byte   $07
        bcs     L5868
        .byte   $2C
        asl     a
L5868:  brk
        brk
        .byte   $82
        asl     a
        .byte   $B2
        .byte   $07
        bcs     L5872
        and     #$0A
L5872:  brk
        brk
        .byte   $B2
        .byte   $07
        lda     #$01
        bcs     L5881
        brk
        brk
        .byte   $AB
        brk
        bcs     L5886
        .byte   $B0
L5881:  .byte   $07
        .byte   $02
        .byte   $3C
        .byte   $02
        brk
L5886:  .byte   $02
        cpx     $02
        .byte   $FC
        .byte   $04
        sed
        .byte   $04
        .byte   $FC
        .byte   $02
        bvc     L5893
        .byte   $02
        .byte   $70
L5893:  inc     $D002,x
        .byte   $FF
        .byte   $02
        .byte   $F0
L5899:  .byte   $FF
        .byte   $02
        cpx     #$FF
        .byte   $02
        brk
        brk
        .byte   $02
        cpx     #$FF
        .byte   $02
        .byte   $F0
L58A5:  .byte   $FF
        .byte   $87
        .byte   $82
        cli
        stx     $8E
        cli
        bcc     L58AE
L58AE:  .byte   $82
        brk
        txa
        brk
        brk
        .byte   $02
        txa
        .byte   $80
        brk
        stx     L0000
        brk
        .byte   $02
        .byte   $3C
        asl     L0200,x
        cpy     $9E
        brk
        .byte   $02
        bcc     L58CC
        ldx     a:L0000,y
        .byte   $87
        tsx
        cli
        .byte   $86
L58CC:  .byte   $C2
        cli
        bcc     L58D0
L58D0:  .byte   $82
        brk
        txa
        ldy     #$00
        rts

        .byte   $87
        .byte   $62
        eor     $6686,y
        eor     $90,y
        .byte   $82
        brk
        txa
        ldy     #$00
        adc     $A08A,x
        brk
        adc     $E499,x
        cli
        brk
        brk
        bmi     L58EF
L58EF:  .byte   $02
        .byte   $3C
        asl     L0200,x
        cpy     $6E
        brk
        .byte   $02
        brk
        asl     $BE
        brk
        brk
        .byte   $87
        sbc     $8658
        .byte   $F7
        cli
        bcc     L5905
L5905:  .byte   $82
        brk
        txa
        ldy     #$00
        rts

        .byte   $87
        .byte   $7C
        eor     $8386,y
        eor     $90,y
        .byte   $82
        brk
        txa
        ldy     #$00
        adc     $A08A,x
        brk
        adc     $1999,x
        eor     L0000,y
        lsr     L0200,x
        .byte   $3C
        asl     L0200,x
        cpy     $0C
        brk
        .byte   $02
        bpl     L5934
        dey
        brk
        brk
        .byte   $87
        .byte   $22
L5934:  eor     $2C86,y
        eor     $90,y
        .byte   $82
        brk
        txa
        ldy     #$00
        eor     L0000
        brk
        sty     L0200
        .byte   $3C
        rol     L0000
        .byte   $02
        cpy     $0C
        brk
        .byte   $02
        cpy     #$03
        ldx     a:L0000,y
L5952:  .byte   $87
        .byte   $42
        eor     $4C86,y
        eor     $90,y
        .byte   $82
        brk
        txa
        ldy     #$00
        rts

        brk
        brk
        .byte   $02
        .byte   $3C
        .byte   $FC
        brk
        .byte   $02
        bcc     L5970
        .byte   $FC
        brk
        brk
        .byte   $87
        .byte   $62
        .byte   $59
        .byte   $86
L5970:  ror     $59
        bcc     L5974
L5974:  .byte   $82
        brk
        txa
        ldy     #$00
        .byte   $7F
        brk
        brk
        .byte   $02
        .byte   $3C
        .byte   $FC
        brk
        .byte   $FF
        .byte   $FF
        ora     $02
        bpl     L598B
        .byte   $FC
        brk
        brk
        .byte   $FF
        .byte   $FF
L598B:  asl     $87
        .byte   $7C
        eor     $8386,y
        eor     $90,y
        .byte   $82
        brk
        txa
        ldy     #$00
        .byte   $7F
        brk
        brk
        .byte   $82
        .byte   $03
        .byte   $80
        .byte   $80
        .byte   $20
L59A1:  stx     $4302
        .byte   $13
        .byte   $44
        .byte   $14
        brk
        .byte   $04
        .byte   $44
        .byte   $02
        .byte   $43
        .byte   $13
        .byte   $44
        .byte   $13
        .byte   $44
        .byte   $02
        .byte   $43
        sty     $44
        sty     $43
        sty     $44
        .byte   $04
        lsr     $84
        .byte   $44
        .byte   $04
        .byte   $43
        sty     $41
        .byte   $04
        .byte   $43
        .byte   $03
        .byte   $44
        .byte   $14
        brk
        .byte   $04
        .byte   $44
        .byte   $02
        eor     ($13,x)
        .byte   $42
        .byte   $14
        brk
        .byte   $04
        .byte   $42
        .byte   $02
        eor     ($13,x)
        .byte   $42
        .byte   $13
        .byte   $42
        .byte   $02
        eor     ($84,x)
        .byte   $42
        sty     $41
        sty     $42
        .byte   $04
        .byte   $44
        sty     $42
        sty     $41
        sty     $3F
        .byte   $04
        sta     (L0000,x)
        inc     $843D,x
        .byte   $3F
        sty     $81
        brk
        inc     $843D,x
        .byte   $3F
        .byte   $04
        sta     (L0000,x)
        inc     $8441,x
        .byte   $3F
        sty     $81
        brk
        inc     $843D,x
        .byte   $3C
        sty     $81
        brk
        asl     a:$8F
        .byte   $80
        brk
        .byte   $2B
        stx     $4802
        .byte   $14
        pha
        .byte   $14
        lsr     $14
        lsr     $14
        .byte   $44
        .byte   $14
        .byte   $44
        .byte   $14
        lsr     $14
        lsr     $14
        .byte   $8F
        brk
        pha
        .byte   $14
        pha
        .byte   $14
        lsr     $14
        lsr     $14
        .byte   $44
        .byte   $14
        .byte   $44
        .byte   $14
        .byte   $43
        .byte   $14
        .byte   $43
        .byte   $14
        eor     ($13,x)
        brk
        .byte   $42
        .byte   $3C
        .byte   $14
        .byte   $3C
        .byte   $14
        and     $3C84,x
        .byte   $14
        .byte   $3C
        .byte   $14
        .byte   $3C
        .byte   $14
        and     $3C84,x
        .byte   $14
        .byte   $3C
        .byte   $14
        .byte   $3C
        .byte   $14
        and     $3C84,x
        .byte   $14
        .byte   $3C
        .byte   $14
        .byte   $3C
        .byte   $14
        and     $3C84,x
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3C
        sty     $3A
        .byte   $14
        sec
        .byte   $14
        sec
        .byte   $14
        .byte   $3A
        sty     $38
        .byte   $14
        .byte   $37
        .byte   $14
        .byte   $37
        .byte   $14
        sec
        sty     $37
        .byte   $04
        sec
        .byte   $14
        sec
        .byte   $14
        sec
        .byte   $14
        brk
        .byte   $04
        .byte   $3C
        .byte   $14
        .byte   $3C
        .byte   $14
        and     $3C84,x
        .byte   $14
        .byte   $3C
        .byte   $14
        .byte   $3C
        .byte   $14
        and     $3C84,x
        .byte   $14
        .byte   $3C
        .byte   $14
        .byte   $3C
        .byte   $14
        and     $3C84,x
        .byte   $14
        .byte   $3C
        .byte   $14
        .byte   $3C
        .byte   $14
        and     $3C84,x
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3C
        sty     $3A
        .byte   $14
        sec
        .byte   $14
        sec
        .byte   $14
        .byte   $3A
        sty     $38
        .byte   $14
        .byte   $37
        .byte   $14
        .byte   $37
        .byte   $14
        sec
        sty     $37
        .byte   $14
        sec
        .byte   $14
        sec
        .byte   $14
        .byte   $3A
        sty     $38
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3C
        sty     $3A
        .byte   $14
        sec
        .byte   $14
        sec
        .byte   $14
        .byte   $3A
        sty     $38
        .byte   $14
        .byte   $37
        .byte   $14
        .byte   $37
        .byte   $14
        sec
        sty     $37
        .byte   $14
        sec
        .byte   $14
        sec
        .byte   $14
        sec
        .byte   $14
        brk
        .byte   $04
        .byte   $3C
        .byte   $14
        .byte   $3C
        .byte   $14
        and     $3C09,x
        ora     #$3C
        .byte   $14
        .byte   $3C
        .byte   $14
        .byte   $3C
        .byte   $14
        and     $3C09,x
        ora     #$3C
        .byte   $14
        .byte   $3C
        .byte   $14
        .byte   $3C
        .byte   $14
        and     $3C09,x
        ora     #$3C
        .byte   $14
        .byte   $3C
        .byte   $14
        .byte   $3C
        .byte   $14
        and     $3C09,x
        ora     #$3C
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3C
        ora     #$3A
        ora     #$3A
        .byte   $14
        sec
        .byte   $14
        sec
        .byte   $14
        .byte   $3A
        ora     #$38
        ora     #$38
        .byte   $14
        .byte   $37
        .byte   $14
        .byte   $37
        .byte   $14
        sec
        ora     #$37
        ora     #$37
        .byte   $14
        sec
        .byte   $14
        sec
        .byte   $14
        .byte   $3A
        ora     #$38
        ora     #$38
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3C
        ora     #$3A
        ora     #$3A
        .byte   $14
        sec
        .byte   $14
        sec
        .byte   $14
        .byte   $3A
        ora     #$38
        ora     #$38
        .byte   $14
        .byte   $37
        .byte   $14
        .byte   $37
        .byte   $14
        sec
        ora     #$37
        ora     #$37
        .byte   $14
        sec
        .byte   $14
        sec
        .byte   $14
        sec
        .byte   $14
        brk
        .byte   $04
        .byte   $3C
        .byte   $14
        .byte   $3C
        .byte   $14
        and     $3C09,x
        ora     #$3A
        ora     #$3C
        ora     #$3C
        .byte   $14
        .byte   $3C
        .byte   $14
        and     $3C09,x
        ora     #$3A
        ora     #$3C
        ora     #$3C
        .byte   $14
        .byte   $3C
        .byte   $14
        and     $3C09,x
        ora     #$3A
        ora     #$3C
        ora     #$3C
        .byte   $14
        .byte   $3C
        .byte   $14
        and     $3C09,x
        ora     #$3A
        ora     #$3C
        ora     #$3A
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3C
        ora     #$3A
        ora     #$38
        ora     #$3A
        ora     #$38
        .byte   $14
        sec
        .byte   $14
        .byte   $3A
        ora     #$38
        ora     #$37
        ora     #$38
        ora     #$37
        .byte   $14
        .byte   $37
        .byte   $14
        sec
        ora     #$37
        .byte   $09
L5B99:  and     $09,x
        .byte   $37
        ora     #$38
        .byte   $14
        sec
        .byte   $14
        .byte   $3A
        ora     #$38
        ora     #$37
        ora     #$38
        ora     #$3A
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3C
        ora     #$3A
        ora     #$38
        ora     #$3A
        ora     #$38
        .byte   $14
        sec
        .byte   $14
        .byte   $3A
        ora     #$38
        ora     #$37
        ora     #$38
        ora     #$37
        .byte   $14
        .byte   $37
        .byte   $14
        sec
        ora     #$37
        ora     #$35
        ora     #$37
        ora     #$38
        ora     #$37
        ora     #$35
        ora     #$37
        ora     #$38
        ora     #$37
        ora     #$35
        ora     #$37
        ora     #$3F
        ora     #$3D
        ora     #$3C
        ora     #$3A
        ora     #$3D
        ora     #$3C
        ora     #$3A
        ora     #$38
        ora     #$3C
        ora     #$3A
        ora     #$38
        ora     #$37
        ora     #$3A
        ora     #$38
        ora     #$37
        ora     #$3A
        ora     #$38
        .byte   $14
        sec
        .byte   $14
        sec
        .byte   $14
        brk
        .byte   $04
        brk
        .byte   $02
        .byte   $80
        .byte   $80
        bmi     L5B99
        .byte   $02
        pha
        .byte   $43
        .byte   $44
        .byte   $04
        .byte   $3F
        .byte   $13
        .byte   $3F
        .byte   $13
        eor     #$43
        lsr     $04
        .byte   $43
        .byte   $13
        eor     ($13,x)
        .byte   $3F
        .byte   $13
        .byte   $3F
        .byte   $13
        eor     ($13,x)
        .byte   $43
        .byte   $13
        lsr     $04
        .byte   $44
        .byte   $03
        .byte   $43
        ora     #$44
        ora     #$46
        ora     #$44
        ora     #$43
        ora     #$46
        ora     #$44
        .byte   $13
        .byte   $8F
        brk
        pha
        .byte   $13
        pha
        .byte   $13
        .byte   $4B
        .byte   $13
        .byte   $4B
        .byte   $13
        eor     #$04
        eor     #$03
        pha
        .byte   $04
        eor     #$04
        eor     #$53
        lsr     $13
        lsr     $13
        eor     #$13
        eor     #$13
        pha
        .byte   $04
        pha
        .byte   $03
        lsr     $04
        pha
        .byte   $04
        pha
        .byte   $03
        lsr     $04
        .byte   $44
        .byte   $13
        .byte   $44
        .byte   $13
        pha
        .byte   $13
        pha
        .byte   $13
        lsr     $04
        lsr     $03
        eor     $04
        lsr     $04
        lsr     $03
        .byte   $43
        .byte   $04
        .byte   $3F
        .byte   $13
        brk
        .byte   $04
        .byte   $3F
        .byte   $04
        eor     ($13,x)
        .byte   $43
        .byte   $13
        lsr     $04
        .byte   $44
        .byte   $03
        .byte   $43
        ora     #$44
        ora     #$46
        ora     #$44
        ora     #$43
        ora     #$46
        ora     #$44
        .byte   $13
        stx     $4802
        .byte   $43
        .byte   $44
        .byte   $04
        .byte   $3F
        .byte   $13
        .byte   $3F
        .byte   $13
        eor     #$43
        lsr     $04
        .byte   $43
        .byte   $13
        eor     ($13,x)
        .byte   $3F
        .byte   $13
        .byte   $3F
        .byte   $13
        eor     ($13,x)
        .byte   $43
        .byte   $13
        lsr     $04
        .byte   $44
        .byte   $03
        .byte   $43
        ora     #$44
        ora     #$46
        ora     #$44
        ora     #$43
        ora     #$46
        ora     #$44
        .byte   $13
        .byte   $8F
        brk
        brk
        .byte   $02
        sty     L0000
        sta     L59A1,y
        brk
        brk
L5CC5:  .byte   $82
        .byte   $03
        .byte   $80
        .byte   $80
        .byte   $20
L5CCA:  stx     a:$02
        .byte   $03
        .byte   $3C
        .byte   $14
        brk
        .byte   $04
        brk
        .byte   $03
        .byte   $3C
        .byte   $03
        brk
        .byte   $03
        .byte   $3C
        .byte   $13
        brk
        .byte   $03
        .byte   $3C
        .byte   $03
        brk
        .byte   $03
        .byte   $3C
        .byte   $03
        brk
        .byte   $03
        .byte   $3C
        .byte   $03
        brk
        .byte   $03
        .byte   $3C
        .byte   $14
        brk
        .byte   $04
        brk
        .byte   $03
        .byte   $3C
        .byte   $03
        brk
        .byte   $03
        .byte   $3A
        .byte   $14
        brk
        .byte   $04
        brk
        .byte   $03
        .byte   $3A
        .byte   $03
        brk
        .byte   $03
        .byte   $3A
        .byte   $13
        brk
        .byte   $03
        .byte   $3A
        .byte   $03
        brk
        .byte   $03
        .byte   $3A
        .byte   $03
        brk
        .byte   $03
        .byte   $3A
        .byte   $03
        sta     (L0000,x)
        inc     $8438,x
        .byte   $3A
        sty     $81
        brk
        inc     $8438,x
        .byte   $3A
        .byte   $04
        sta     (L0000,x)
        inc     $843C,x
        .byte   $3A
        sty     $81
        brk
        inc     $8438,x
        .byte   $37
        sty     $81
        brk
        asl     a:$8F
        .byte   $80
        brk
        .byte   $2B
        stx     $3502
        .byte   $13
        .byte   $33
        .byte   $13
        and     ($13),y
        .byte   $33
        .byte   $13
        .byte   $8F
        brk
        and     $13,x
        .byte   $33
        .byte   $13
        and     ($13),y
        bmi     L5D55
        bmi     L5D57
        brk
        .byte   $42
        stx     $3303
        .byte   $03
        brk
        .byte   $03
        .byte   $33
        .byte   $03
        brk
        .byte   $03
        .byte   $8F
        brk
        .byte   $33
        .byte   $03
        brk
L5D55:  .byte   $03
        .byte   $33
L5D57:  .byte   $14
        .byte   $33
        .byte   $14
        .byte   $33
        .byte   $14
        brk
        .byte   $04
        stx     $3305
        .byte   $13
        .byte   $33
        .byte   $13
        .byte   $33
        .byte   $13
        .byte   $33
        .byte   $13
        .byte   $8F
        brk
        .byte   $33
        .byte   $13
        .byte   $33
        .byte   $13
        .byte   $33
        .byte   $13
        .byte   $33
        .byte   $14
        brk
        .byte   $04
        stx     $3305
        .byte   $13
        .byte   $33
        .byte   $13
        .byte   $33
        .byte   $13
L5D7C:  .byte   $33
        .byte   $14
        .byte   $33
        .byte   $14
        .byte   $8F
        brk
        .byte   $33
        .byte   $13
        .byte   $33
        .byte   $13
        .byte   $33
        .byte   $13
        .byte   $33
        .byte   $14
        brk
        .byte   $04
        stx     $2C02
        .byte   $07
        bmi     L5D99
        .byte   $33
        .byte   $07
        sec
        .byte   $07
        .byte   $33
        .byte   $07
        .byte   $30
L5D99:  .byte   $07
        bit     $3007
        .byte   $07
        .byte   $33
        .byte   $07
        sec
        .byte   $07
        .byte   $33
        .byte   $07
        bmi     L5DAD
        .byte   $8F
        brk
        stx     $2B03
        .byte   $07
        .byte   $31
L5DAD:  .byte   $07
        .byte   $33
        .byte   $07
        .byte   $37
        .byte   $07
        .byte   $33
        .byte   $07
        and     ($07),y
        bit     $3007
        .byte   $07
        .byte   $33
        .byte   $07
        sec
        .byte   $07
        .byte   $33
        .byte   $07
        bmi     L5DC9
        .byte   $8F
        brk
        stx     $2B02
        .byte   $07
        .byte   $31
L5DC9:  .byte   $07
        .byte   $33
        .byte   $07
        .byte   $37
        .byte   $07
        .byte   $33
        .byte   $07
        and     ($07),y
        .byte   $2B
        .byte   $07
        and     ($07),y
        .byte   $33
        .byte   $07
        .byte   $37
        .byte   $07
        .byte   $33
        .byte   $07
        and     ($07),y
        .byte   $8F
        brk
        .byte   $33
        .byte   $14
        .byte   $33
        .byte   $14
        .byte   $33
        .byte   $14
        brk
        .byte   $04
        brk
        .byte   $02
        .byte   $80
        .byte   $80
        bmi     L5D7C
        .byte   $02
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        and     $04,x
        brk
        .byte   $04
        and     $04,x
        brk
        .byte   $04
        and     $04,x
        brk
        .byte   $04
        and     $04,x
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        .byte   $8F
        brk
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        and     $04,x
        brk
        .byte   $04
        and     $04,x
        brk
        .byte   $04
        and     $04,x
        brk
        .byte   $04
        and     $04,x
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        bmi     L5E79
        brk
        .byte   $04
        bmi     L5E7D
L5E79:  brk
        .byte   $04
        bmi     L5E81
L5E7D:  brk
        .byte   $04
        bmi     L5E85
L5E81:  brk
        .byte   $04
        and     $04,x
L5E85:  brk
        .byte   $04
        and     $04,x
        brk
        .byte   $04
        and     $04,x
        brk
        .byte   $04
        and     $04,x
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        and     $04,x
        brk
        .byte   $04
        and     $04,x
        brk
        .byte   $04
        and     $04,x
        brk
        .byte   $04
        and     $04,x
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        and     $04,x
        brk
        .byte   $04
        and     $04,x
        brk
        .byte   $04
        and     $04,x
        brk
        .byte   $04
        and     $04,x
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        and     ($04),y
        bmi     L5F42
        brk
        .byte   $02
        sty     L0000
        sta     L5CCA,y
        brk
        brk
        .byte   $82
        .byte   $03
        .byte   $80
        .byte   $80
        jsr     L028E
        and     #$03
        sec
L5F42:  .byte   $14
        brk
        .byte   $04
        bit     $03
        sec
        .byte   $03
        and     #$03
        sec
        .byte   $13
        bit     $03
        sec
        .byte   $03
        and     #$03
        sec
        .byte   $03
        bit     $03
        sec
        .byte   $03
        and     #$03
        sec
        .byte   $14
        brk
        .byte   $04
        bit     $03
        sec
        .byte   $03
        .byte   $27
        .byte   $03
        rol     $14,x
        brk
        .byte   $04
        .byte   $22
        .byte   $03
        rol     $03,x
        .byte   $27
        .byte   $03
        rol     $13,x
        .byte   $22
        .byte   $03
        rol     $03,x
        .byte   $27
        .byte   $03
        rol     $03,x
        .byte   $22
        .byte   $03
        rol     $03,x
        sta     (L0000,x)
        inc     $0300,x
        sta     (L0000,x)
        inc     $0300,x
        sta     (L0000,x)
        inc     $0300,x
        sta     (L0000,x)
        inc     $0300,x
        sta     (L0000,x)
        asl     a:$8F
        .byte   $80
        brk
        .byte   $2B
        stx     $3102
        .byte   $13
        bmi     L5FB2
        rol     $3013
        .byte   $13
        .byte   $8F
        brk
        and     ($13),y
        bmi     L5FBC
        rol     $2E13
        .byte   $13
        bit     a:$13
        .byte   $03
        .byte   $1D
L5FB2:  .byte   $13
        brk
        .byte   $03
        bmi     L5FBA
        brk
        .byte   $03
        .byte   $30
L5FBA:  .byte   $03
        brk
L5FBC:  .byte   $03
        bmi     L5FC2
        brk
        .byte   $03
        .byte   $30
L5FC2:  .byte   $03
        brk
        .byte   $03
        and     ($03),y
        brk
        .byte   $03
        bmi     L5FCE
        brk
        .byte   $03
        .byte   $31
L5FCE:  .byte   $03
        brk
        .byte   $03
        bmi     L5FE7
        bmi     L5FE9
        bmi     L5FEB
        brk
        .byte   $04
        stx     $3002
        .byte   $13
        bmi     L5FF2
        bmi     L5FF4
        bmi     L5FF6
        .byte   $8F
        brk
        .byte   $8E
        .byte   $03
L5FE7:  and     ($13),y
L5FE9:  and     ($13),y
L5FEB:  bmi     L6000
        bmi     L6002
        .byte   $8F
        brk
        .byte   $31
L5FF2:  .byte   $13
        .byte   $31
L5FF4:  .byte   $13
        .byte   $30
L5FF6:  .byte   $14
        bmi     L600D
        bmi     L600F
        brk
        .byte   $04
        stx     $3002
