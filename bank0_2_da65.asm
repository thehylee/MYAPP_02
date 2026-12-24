; da65 V2.19 - Git 2fa92f9
; Created:    2026-12-25 03:03:16
; Input file: rom\bank0_2.bin
; Page:       1


        .setcpu "6502"

L0018           := $0018
L0055           := $0055
L0080           := $0080
L0101           := $0101
L0381           := $0381
L0581           := $0581
L2014           := $2014
L4D00           := $4D00
L5F80           := $5F80
L5FA0           := $5FA0
L5FC9           := $5FC9
L5FD0           := $5FD0
L8000           := $8000
LA980           := $A980
LD480           := $D480
LE180           := $E180
        .byte   $30
L5FF1:  ora     ($01,x)
L5FF3:  .byte   $80
        brk
        bmi     L5FF7
L5FF7:  brk
        .byte   $80
        brk
        brk
        brk
        .byte   $80
        .byte   $9F
        bvs     L5F80
        .byte   $5C
        adc     (L0080),y
        .byte   $93
        bvs     L600B
        .byte   $03
        .byte   $80
        brk
        brk
        .byte   $7F
L600B:  .byte   $03
L600C:  .byte   $80
        brk
        jsr     LA980
        jsr     L0381
        .byte   $80
        brk
        jsr     L0080
        brk
        .byte   $80
        brk
        bvs     L609D
        bpl     L5FA0
        brk
        brk
        .byte   $80
        .byte   $AD
L6024:  bmi     *-125
        ora     L0080
        brk
        brk
        brk
        brk
        .byte   $80
L602D:  .byte   $9B
L602E:  bvs     L602D
        .byte   $03
        .byte   $04
        sbc     L0080,y
L6035:  brk
        brk
        brk
        .byte   $80
        ldx     $20,y
L603B:  sta     ($04,x)
        .byte   $80
        brk
        jsr     L0080
        brk
        .byte   $80
        brk
        bvs     L60C6
        bpl     L5FC9
        brk
        brk
        .byte   $80
        .byte   $BB
        bmi     L5FD0
        ora     L0080
        brk
        brk
        brk
        .byte   $80
        tya
        bvs     L605F
        .byte   $FC
        brk
        sbc     $3E80,x
        .byte   $71
L605E:  .byte   $01
L605F:  .byte   $80
        brk
        brk
        brk
        .byte   $80
L6064:  .byte   $C3
        jsr     L0581
        .byte   $80
        brk
L606A:  brk
        .byte   $80
        brk
        bvs     L60EE
        bpl     L5FF1
L6071:  brk
        brk
        .byte   $80
        cmp     #$30
        sta     ($05,x)
        .byte   $80
        brk
        brk
        .byte   $80
        .byte   $5C
        adc     ($01),y
        .byte   $80
        tya
        bvs     L6086
        .byte   $04
        .byte   $80
        .byte   $3E
L6086:  adc     ($01),y
        .byte   $80
L6089:  .byte   $9F
        bvs     L600C
        brk
        brk
        brk
        .byte   $80
        brk
        jsr     LD480
        jsr     L0101
        .byte   $80
        brk
        jsr     L8000
        brk
L609D:  brk
        .byte   $80
        brk
        bvs     L6121
        .byte   $10
L60A3:  .byte   $80
        brk
        brk
        .byte   $80
        .byte   $D7
        bmi     L60AB
        .byte   $80
L60AB:  brk
        bmi     L602E
        cmp     $0130,y
        .byte   $80
        brk
        bmi     L6035
L60B5:  brk
        brk
        .byte   $80
        .byte   $9F
        bvs     L603B
        .byte   $5C
        adc     ($01),y
L60BE:  .byte   $80
        .byte   $9F
        bvs     L60B5
        ora     ($0C,x)
        .byte   $F9
        .byte   $80
L60C6:  brk
        brk
        brk
        .byte   $80
        brk
        jsr     LE180
        jsr     L0101
        .byte   $80
        brk
        jsr     L8000
        brk
        brk
        .byte   $80
        brk
        bvs     L615B
        bpl     L605E
        brk
        brk
        .byte   $80
L60E1:  brk
        bmi     L6064
        sbc     $30
        .byte   $80
        brk
        bmi     L606A
        inc     $30
        ora     (L0080,x)
L60EE:  brk
        bmi     L6071
        brk
        brk
        .byte   $80
        tya
        bvs     L60FE
        sbc     $06,x
        ora     ($FD,x)
        .byte   $FC
L60FC:  .byte   $0D
        .byte   $F2
L60FE:  .byte   $80
        brk
        brk
        .byte   $7F
        .byte   $07
        .byte   $80
        brk
        bvs     L6186
        bpl     L6089
        brk
        brk
        .byte   $7F
        asl     L0080
        sty     $70,x
L6110:  ora     $05F2
        .byte   $03
        .byte   $04
        .byte   $FC
        ora     ($01,x)
        .byte   $80
        brk
        brk
        .byte   $7F
        php
        .byte   $80
        brk
        bvs     L61A0
L6121:  .byte   $10
L6122:  .byte   $80
        brk
        brk
        .byte   $7F
        .byte   $07
        .byte   $80
        .byte   $9C
        bvs     L612C
        .byte   $FE
L612C:  .byte   $04
        sbc     $0803,y
        ora     ($F4,x)
        brk
        .byte   $80
        brk
        brk
        .byte   $7F
        asl     L0080
        brk
        bvs     L61BB
        bpl     L60BE
        brk
L613F:  brk
        .byte   $7F
        ora     L0080
        tya
        bvs     L6146
L6146:  .byte   $0B
        ora     ($F7,x)
        sbc     $0403,x
        sbc     $80FC,y
        lda     ($74),y
        ora     (L0080,x)
        sta     $FA70,y
        .byte   $80
        brk
        brk
        .byte   $7F
        .byte   $04
L615B:  .byte   $80
        brk
        bvs     L61DE
        bpl     L60E1
        brk
        brk
        .byte   $7F
        .byte   $03
        .byte   $80
        sty     $70,x
        ora     L0080
        .byte   $B3
        .byte   $74
        .byte   $80
L616D:  sty     $72,x
        .byte   $80
        .byte   $93
        bvs     L6178
        .byte   $07
        .byte   $FC
        .byte   $80
        .byte   $3E
        .byte   $71
L6178:  .byte   $80
        .byte   $93
        bvs     L60FC
        rol     $0171,x
        .byte   $80
L6180:  .byte   $9F
        bvs     L6180
        ora     ($FB,x)
        .byte   $80
L6186:  brk
        brk
        .byte   $7F
        .byte   $04
        .byte   $80
        brk
        bvs     L620D
        bpl     L6110
        brk
        brk
        .byte   $7F
        .byte   $03
        .byte   $80
        tya
        bvs     L619C
        ora     ($02,x)
        .byte   $80
        .byte   $5C
L619C:  adc     ($01),y
        .byte   $80
        .byte   $94
L61A0:  bvs     L6122
        eor     $8071,x
        .byte   $97
        bvs     L61AA
        .byte   $FA
        .byte   $0C
L61AA:  sbc     $010B,y
        .byte   $80
        .byte   $B2
        .byte   $74
        .byte   $80
        sta     $FA70,y
        .byte   $80
        brk
        brk
        brk
        brk
        .byte   $80
        brk
L61BB:  bvs     L623C
        bpl     L613F
        brk
        brk
        brk
        .byte   $80
        tya
        bvs     L6146
        .byte   $5C
        adc     ($01),y
        .byte   $80
        .byte   $A3
        bvs     L61CE
        .byte   $F4
L61CE:  .byte   $07
        sbc     $05,x
        .byte   $FC
        asl     a
        sbc     $02,x
        sbc     $3E80,x
        adc     ($01),y
        .byte   $80
        sty     $70,x
        .byte   $01
L61DE:  .byte   $FF
        ora     (L0080,x)
        brk
        brk
        .byte   $80
        sty     $70,x
        ora     (L0080,x)
        brk
        brk
        .byte   $7F
        bpl     L616D
        sty     $70,x
        ora     $07
        .byte   $FF
        .byte   $F3
        ora     (L0080,x)
        .byte   $5C
        adc     ($01),y
        .byte   $80
        sty     $70,x
        .byte   $02
        sbc     $FD0C,x
        ora     ($02,x)
        sed
        .byte   $FC
        .byte   $0C
        sbc     $F506,y
        .byte   $0B
        sbc     $05,x
        asl     $F5
        .byte   $05
L620D:  .byte   $5A
        .byte   $A7
        .byte   $5A
        lda     $5A
        .byte   $A7
        .byte   $5A
        lda     $5A
        .byte   $A7
        .byte   $5A
        lda     $5A
        .byte   $A7
        .byte   $5A
        lda     ($05,x)
        brk
        .byte   $FA
        php
        sbc     $F507,x
        ora     ($0A,x)
        sbc     $0601,x
        ora     ($F0,x)
        .byte   $0C
        .byte   $F4
        ora     $07
        .byte   $F4
        ora     $00
        .byte   $FA
        .byte   $80
        .byte   $B2
        .byte   $74
        .byte   $80
        sta     $FA70,y
        .byte   $80
        .byte   $B2
L623C:  .byte   $74
        .byte   $80
        sta     $FA70,y
        .byte   $0C
        .byte   $80
        .byte   $B2
        .byte   $74
        .byte   $80
        sta     $FA70,y
        .byte   $0C
        .byte   $80
        .byte   $B2
        .byte   $74
        .byte   $80
        sta     $FA70,y
        .byte   $0C
        .byte   $80
        .byte   $B2
        .byte   $74
        .byte   $80
        sta     $FA70,y
        .byte   $0C
        sbc     $05,x
        brk
        .byte   $FA
        .byte   $0C
        .byte   $FF
        .byte   $FB
        .byte   $FA
L6262:  .byte   $0B
        sbc     $10,x
        ora     (L0080,x)
        ldy     $14,x
        sta     ($03,x)
        .byte   $FF
        ora     ($FF,x)
        ora     ($FF,x)
        ora     ($FF,x)
        ora     ($FF,x)
        ora     ($FF,x)
        sta     ($03,x)
        sbc     $FD01,x
        sta     ($05,x)
        sbc     $FF01,x
        ora     ($FF,x)
        ora     ($FF,x)
        ora     ($FF,x)
        ora     ($FF,x)
        ora     ($FF,x)
        ora     ($FD,x)
        ora     ($05,x)
        sta     ($04,x)
        .byte   $FF
        ora     ($FF,x)
        ora     ($FF,x)
        ora     ($FF,x)
        ora     ($FF,x)
        sta     ($04,x)
        .byte   $FB
        .byte   $03
        .byte   $FB
        ora     ($01,x)
        .byte   $03
        ora     ($01,x)
        .byte   $FB
        ora     ($01,x)
        .byte   $FF
        ora     ($FF,x)
        ora     ($FF,x)
        ora     ($FF,x)
        ora     ($FF,x)
        ora     ($01,x)
        .byte   $FB
        ora     ($07,x)
        ora     (L0080,x)
        brk
        bpl     L6338
        and     L0080
        cpy     $14
        sta     ($03,x)
        .byte   $80
        brk
        bpl     L6342
        ora     #$80
        iny
        .byte   $14
        sta     ($11,x)
        .byte   $80
        brk
        bpl     L634C
        ora     #$80
        .byte   $DA
        .byte   $14
        ora     ($E7,x)
        .byte   $1A
        .byte   $80
        brk
        bpl     L6357
        ora     #$80
        cmp     $8114,x
        .byte   $07
        .byte   $80
        brk
        bpl     L6262
        sbc     $14
        sta     ($08,x)
        .byte   $80
        brk
        bpl     L6369
        ora     #$80
        inc     $D714
        ora     ($01,x)
        .byte   $80
        brk
        bpl     L6374
        and     L0080
        .byte   $DA
        .byte   $14
        ora     ($E7,x)
        .byte   $1A
        .byte   $80
        brk
        bpl     L637F
        and     L0080
        inc     $D714
        ora     ($01,x)
        .byte   $80
        brk
        bpl     L638A
        and     L0080
        .byte   $DA
        .byte   $14
        ora     ($E7,x)
        .byte   $1A
        .byte   $80
        brk
        bpl     L6395
        and     L0080
        inc     $D714
        ora     ($29,x)
        .byte   $80
        brk
        bpl     L63A0
        and     L0080
        beq     L6339
        .byte   $EB
        cmp     $8001,x
        brk
        bpl     L63AB
        and     L0080
        clv
        .byte   $14
        ora     ($07,x)
        ora     (L0080,x)
        brk
        bpl     L63B6
        .byte   $25
L6338:  .byte   $80
L6339:  cpy     #$14
        sta     ($03,x)
        .byte   $80
        brk
        bpl     L63C0
        .byte   $25
L6342:  .byte   $80
        cpy     $14
        ora     ($01,x)
        and     #$80
        brk
        bpl     L63CB
L634C:  and     L0080
        beq     L6364
        .byte   $EB
        cmp     $8001,y
        brk
        bpl     L63D6
L6357:  and     L0080
        ldy     $14,x
        ora     ($05,x)
        ora     (L0080,x)
        brk
        bpl     L63E1
        and     L0080
L6364:  tsx
        .byte   $14
        ora     ($07,x)
        .byte   $01
L6369:  .byte   $80
        brk
        bpl     L63EC
        and     L0080
        cpy     $14
        ora     ($01,x)
        .byte   $29
L6374:  .byte   $80
        brk
        bpl     L63F7
        and     L0080
        beq     L6390
        .byte   $EB
        .byte   $DD
        .byte   $01
L637F:  .byte   $80
        brk
        bpl     L6402
        and     L0080
        clv
        .byte   $14
        ora     ($07,x)
        .byte   $01
L638A:  .byte   $80
        brk
        bpl     L640D
        and     L0080
L6390:  cpy     #$14
        sta     ($03,x)
        .byte   $80
L6395:  brk
        bpl     L6417
        and     L0080
        cpy     $14
        sta     ($03,x)
        .byte   $80
        brk
L63A0:  bpl     L6421
        and     L0080
        .byte   $DA
        .byte   $14
        ora     ($E7,x)
        .byte   $1A
        .byte   $80
        brk
L63AB:  bpl     L642C
        and     L0080
        inc     $D714
        ora     ($01,x)
        .byte   $80
        brk
L63B6:  bpl     L6437
        and     L0080
        .byte   $DA
        .byte   $14
        ora     ($E7,x)
        .byte   $1A
        .byte   $80
L63C0:  brk
        bpl     L6442
        and     L0080
        inc     $D714
        ora     ($01,x)
        .byte   $80
L63CB:  brk
        bpl     L644D
        and     L0080
        .byte   $DA
        .byte   $14
        ora     ($E7,x)
        .byte   $1A
        .byte   $80
L63D6:  brk
        bpl     L6458
        and     L0080
        inc     $D714
        ora     ($29,x)
        .byte   $80
L63E1:  brk
        bpl     L6463
        and     L0080
        beq     L63FC
        .byte   $EB
        cmp     $3C01,y
L63EC:  ora     ($01,x)
        .byte   $FF
        ora     ($FF,x)
        ora     ($FF,x)
        ora     ($FF,x)
        .byte   $02
        .byte   $FE
L63F7:  .byte   $02
        ora     ($C3,x)
        ora     ($3D,x)
L63FC:  .byte   $FF
        .byte   $BF
        ora     ($41,x)
        .byte   $FF
        .byte   $C3
L6402:  ora     ($3D,x)
        .byte   $FC
        ora     ($FF,x)
        ora     ($FF,x)
        ora     ($FF,x)
        ora     ($FF,x)
L640D:  ora     ($FF,x)
        ora     ($02,x)
        .byte   $BF
        ora     ($05,x)
        ora     ($3C,x)
        .byte   $01
L6417:  .byte   $FF
        ora     ($FF,x)
        ora     ($FF,x)
        ora     ($FF,x)
        ora     ($FF,x)
        .byte   $01
L6421:  .byte   $FF
        ora     ($C8,x)
        ora     ($36,x)
        ora     ($C2,x)
        ora     ($3C,x)
        ora     ($C8,x)
L642C:  ora     ($36,x)
        ora     ($FF,x)
        ora     ($FF,x)
        ora     ($FF,x)
        ora     ($FF,x)
        .byte   $01
L6437:  .byte   $FF
        ora     ($FF,x)
        ora     ($C2,x)
        ora     ($00,x)
        brk
        ora     ($00,x)
        .byte   $02
L6442:  brk
        .byte   $03
        brk
        .byte   $04
        brk
        ora     $00
        asl     $00
        .byte   $07
        brk
L644D:  php
        brk
        ora     #$00
        asl     a
        brk
        .byte   $0B
        brk
        .byte   $0C
        brk
        .byte   $0D
L6458:  brk
        asl     $0F00
        brk
        bpl     L645F
L645F:  ora     ($20),y
        .byte   $12
        .byte   $20
L6463:  .byte   $13
        jsr     L2014
        ora     $20,x
        asl     $20,x
        .byte   $17
        jsr     L0018
        ora     $1A00,y
        brk
        .byte   $1B
        brk
        .byte   $1C
        brk
        ora     $1E00,x
        bvs     L649B
        bvs     L649E
        brk
        and     ($70,x)
        .byte   $22
        bvs     L64A7
        brk
        bit     $00
        and     $40
        rol     $40
        .byte   $27
        rti

        plp
        rti

        and     #$40
        rol     a
        rti

        .byte   $2B
        rti

        bit     $2D40
        brk
        .byte   $2E
        brk
L649B:  .byte   $2F
        brk
        .byte   $30
L649E:  brk
        and     ($00),y
        .byte   $32
        brk
        .byte   $33
        brk
        .byte   $34
        brk
L64A7:  and     $00,x
        rol     $00,x
        .byte   $37
        brk
        sec
        brk
        and     $3A00,y
        brk
        .byte   $3B
        brk
        .byte   $3C
        brk
        and     $3E00,x
        brk
        .byte   $3F
        brk
        rti

        brk
        eor     ($00,x)
        .byte   $42
        brk
        .byte   $43
        brk
        .byte   $44
        brk
        eor     $00
        lsr     $00
        .byte   $47
        brk
        pha
        brk
        eor     #$00
        lsr     a
        brk
        .byte   $4B
        brk
        jmp     L4D00

        brk
        lsr     $4F00
        brk
        bvc     L64DF
L64DF:  eor     ($00),y
        .byte   $52
        brk
        .byte   $53
        brk
        .byte   $54
        brk
        eor     $00,x
        lsr     $00,x
        .byte   $57
        brk
        cli
        brk
        eor     $5A00,y
        brk
        .byte   $5B
        brk
        .byte   $5C
        brk
        eor     $5E00,x
        brk
        .byte   $5F
        brk
        rts

        brk
        adc     ($00,x)
        .byte   $62
        brk
        .byte   $63
        bmi     L656A
        brk
        adc     $00
        ror     $00
        .byte   $67
        brk
        pla
        brk
        adc     #$00
        ror     a
        brk
        .byte   $6B
        brk
        jmp     (L6D00)

        brk
        ror     L6F00
        brk
        bvs     L651F
L651F:  adc     ($00),y
        .byte   $72
        brk
        .byte   $73
        brk
        .byte   $74
        bmi     L659D
        bmi     L65A0
        bmi     L65A3
        bmi     L65A6
        bmi     L65A9
        brk
        .byte   $7A
        brk
        .byte   $7B
        brk
        .byte   $7C
        brk
        adc     $7E00,x
        brk
        .byte   $7F
        brk
        .byte   $80
        brk
        sta     ($00,x)
        .byte   $82
        brk
        .byte   $83
        brk
        sty     $00
        sta     $00
        stx     $00
        .byte   $87
        brk
        dey
        brk
        .byte   $89
        brk
        txa
        brk
        .byte   $87
        brk
        .byte   $8B
        brk
        .byte   $87
        brk
        sty     $8D00
        brk
        stx     $8F00
        brk
        bcc     L6563
L6563:  sta     ($00),y
        .byte   $14
        .byte   $04
        ora     $04,x
        .byte   $16
L656A:  .byte   $04
        .byte   $17
        .byte   $04
        clc
        .byte   $04
        ora     $1A04,y
        .byte   $04
        .byte   $1B
        .byte   $04
        .byte   $1C
        .byte   $04
        ora     $1E04,x
        .byte   $04
        .byte   $1F
        .byte   $04
        .byte   $80
        .byte   $03
        .byte   $80
        .byte   $03
        .byte   $80
        .byte   $03
        .byte   $80
        .byte   $03
        .byte   $80
        .byte   $03
        .byte   $80
        .byte   $03
        .byte   $80
        .byte   $03
        .byte   $80
        .byte   $03
        .byte   $80
        .byte   $03
        .byte   $80
        .byte   $03
        .byte   $87
        .byte   $03
        .byte   $87
        .byte   $03
        .byte   $87
        .byte   $03
        .byte   $87
        .byte   $03
        .byte   $87
        .byte   $03
        .byte   $87
        .byte   $03
L659D:  .byte   $87
        .byte   $03
        .byte   $87
L65A0:  .byte   $03
        .byte   $87
        .byte   $03
L65A3:  .byte   $87
        .byte   $03
        .byte   $20
L65A6:  .byte   $04
        and     ($04,x)
L65A9:  .byte   $22
        .byte   $04
        .byte   $23
        .byte   $04
        bit     $04
        and     $04
        .byte   $80
        .byte   $03
        txa
        brk
        .byte   $80
        brk
        .byte   $80
        .byte   $03
        .byte   $87
        brk
        .byte   $83
        brk
        rol     $04
        .byte   $27
        .byte   $04
        plp
        .byte   $04
        and     #$04
        .byte   $87
        .byte   $03
        .byte   $87
        brk
        sta     ($00,x)
        .byte   $87
        .byte   $03
        rol     a
        .byte   $04
        .byte   $2B
        .byte   $04
        bit     $2D04
        .byte   $04
        bit     $04
        and     $04
        .byte   $80
        .byte   $03
        .byte   $82
        brk
        txa
        brk
        .byte   $80
        brk
        rol     $8704
        brk
        .byte   $87
        brk
        .byte   $2F
        .byte   $04
        plp
        .byte   $04
        and     #$04
        .byte   $87
        .byte   $03
        .byte   $83
        brk
        .byte   $87
        brk
        sta     ($00,x)
        and     ($04,x)
        bmi     L65FD
        and     ($04,x)
        and     ($04),y
L65FD:  bit     $04
        and     $04
        .byte   $80
        .byte   $03
        dey
        brk
        .byte   $80
        brk
        .byte   $80
        brk
        sta     $3200
        .byte   $04
        .byte   $83
        brk
        .byte   $33
        .byte   $04
        plp
        .byte   $04
        and     #$04
        .byte   $87
        .byte   $03
        .byte   $89
        brk
        sta     ($00,x)
        sta     ($00,x)
        .byte   $34
        .byte   $04
        and     $04,x
        .byte   $34
        .byte   $04
        rol     $04,x
        .byte   $34
        .byte   $04
        .byte   $37
        .byte   $04
        .byte   $80
        .byte   $03
        sec
        .byte   $04
        and     $3904,y
        .byte   $04
        .byte   $3A
        .byte   $04
        .byte   $3B
        .byte   $04
        .byte   $3A
        .byte   $04
        .byte   $3C
        .byte   $04
        and     $3E04,x
        .byte   $04
        .byte   $87
        .byte   $03
        .byte   $3F
        .byte   $04
        rti

        .byte   $04
        rti

        .byte   $04
        and     $2B04
        .byte   $04
        .byte   $22
        .byte   $04
        bit     $2004
        .byte   $04
        .byte   $80
        .byte   $03
        .byte   $80
        .byte   $03
        .byte   $80
        .byte   $03
        .byte   $80
        .byte   $03
        .byte   $80
        .byte   $03
        .byte   $2F
        .byte   $04
        .byte   $87
        brk
        rol     $04
        .byte   $87
        brk
        .byte   $87
        brk
        .byte   $87
        .byte   $03
        .byte   $87
        .byte   $03
        .byte   $87
        .byte   $03
        .byte   $87
        .byte   $03
        .byte   $87
        .byte   $03
        .byte   $E7
        .byte   $52
        inx
        .byte   $52
        sbc     #$52
        nop
        .byte   $52
        .byte   $F4
        .byte   $52
        sbc     $52,x
        inc     $52,x
        .byte   $F7
        .byte   $52
        ora     ($53,x)
        .byte   $02
        .byte   $53
        .byte   $03
        .byte   $53
        .byte   $04
        .byte   $53
        .byte   $0B
        .byte   $53
        .byte   $0C
        .byte   $53
        ora     $0453
        .byte   $53
        .byte   $12
        .byte   $53
        .byte   $13
        .byte   $53
        .byte   $14
        .byte   $53
        .byte   $04
        .byte   $53
        .byte   $1C
        .byte   $53
        ora     $1E53,x
        .byte   $53
        .byte   $1F
        .byte   $53
        .byte   $E7
        .byte   $52
        inx
        .byte   $52
        sbc     #$52
        nop
        .byte   $52
        .byte   $F4
        .byte   $52
        sbc     $52,x
        inc     $52,x
        .byte   $F7
        .byte   $52
        ora     ($53,x)
        .byte   $02
        .byte   $53
        sbc     $0454,y
        .byte   $53
        .byte   $0B
        .byte   $53
        .byte   $FA
        .byte   $54
        ora     $0453
        .byte   $53
        .byte   $12
        .byte   $53
        .byte   $13
        .byte   $53
        .byte   $14
        .byte   $53
        .byte   $04
        .byte   $53
        .byte   $1C
        .byte   $53
        ora     $1E53,x
        .byte   $53
        .byte   $1F
        .byte   $53
        .byte   $E7
        .byte   $52
        .byte   $FB
        .byte   $54
        .byte   $FC
        .byte   $54
        nop
        .byte   $52
        sbc     $FE54,x
        .byte   $54
        .byte   $FF
        .byte   $54
        .byte   $F7
        .byte   $52
        brk
        eor     $01,x
        eor     $02,x
        eor     $03,x
        eor     $04,x
        eor     $05,x
        eor     $06,x
        eor     $07,x
        eor     $08,x
        eor     $09,x
        eor     $0A,x
        eor     $07,x
        eor     $0B,x
        eor     $0C,x
        eor     $0D,x
        eor     $0E,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        ora     (L0055),y
        .byte   $12
        eor     $13,x
        eor     $F7,x
        .byte   $52
        .byte   $14
        eor     $12,x
        eor     $15,x
        eor     $03,x
        eor     $16,x
        eor     $12,x
        eor     $17,x
        eor     $07,x
        eor     L0018,x
        eor     $12,x
        eor     $19,x
        eor     $07,x
        eor     $1A,x
        eor     $1B,x
        eor     $1C,x
        eor     $1D,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        asl     a:L0055,x
        bvc     L6759
        eor     $F7,x
        .byte   $52
        jsr     L0055
        bvc     L6742
L6742:  bvc     L6747
        eor     $21,x
        .byte   $55
L6747:  brk
        bvc     L674A
L674A:  bvc     L6753
        eor     $21,x
        eor     $00,x
        bvc     L6752
L6752:  .byte   $50
L6753:  .byte   $07
        eor     $22,x
        eor     $1B,x
        .byte   $55
L6759:  .byte   $1B
        eor     $23,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L6789
        eor     $25,x
        eor     $26,x
        eor     $00,x
        bvc     L6772
L6772:  bvc     L679B
        eor     $28,x
        eor     $00,x
        bvc     L677A
L677A:  bvc     L67A3
        eor     $28,x
        eor     $00,x
        bvc     L6782
L6782:  bvc     L67AB
        eor     $29,x
        eor     $1B,x
        .byte   $55
L6789:  .byte   $1B
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L67B9
        .byte   $55
L679B:  and     L0055
        rol     L0055
        .byte   $2B
        eor     $00,x
        .byte   $50
L67A3:  .byte   $27
        eor     $2C,x
        eor     $2D,x
        eor     $2E,x
        .byte   $55
L67AB:  .byte   $27
        eor     $2F,x
        eor     $30,x
        eor     $31,x
        eor     $32,x
        eor     $33,x
        eor     $34,x
        .byte   $55
L67B9:  .byte   $1B
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L67E9
        eor     $25,x
        eor     $26,x
        eor     $35,x
        eor     $36,x
        eor     $27,x
        eor     $28,x
        eor     $37,x
        eor     $38,x
        eor     $27,x
        eor     $39,x
        eor     $3A,x
        eor     $3B,x
        eor     $3C,x
        eor     $29,x
        eor     $1B,x
        .byte   $55
L67E9:  .byte   $1B
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L6819
        eor     $25,x
        eor     $3D,x
        eor     $3E,x
        eor     $3F,x
        eor     $27,x
        eor     $40,x
        eor     $41,x
        eor     $42,x
        eor     $27,x
        eor     $43,x
        eor     $44,x
        eor     $45,x
        eor     $27,x
        eor     $46,x
        eor     $1B,x
        .byte   $55
L6819:  .byte   $47
        eor     $48,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L6849
        eor     $25,x
        eor     $26,x
        eor     $49,x
        eor     $4A,x
        eor     $27,x
        eor     $28,x
        eor     $4B,x
        eor     $4C,x
        eor     $27,x
        eor     $4D,x
        eor     $4E,x
        eor     $4F,x
        eor     $3C,x
        eor     $29,x
        eor     $1B,x
        .byte   $55
L6849:  .byte   $1B
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L6879
        eor     $25,x
        eor     $26,x
        eor     $00,x
        bvc     L68B2
        eor     $27,x
        eor     $28,x
        eor     $51,x
        eor     $52,x
        eor     $53,x
        eor     $54,x
        eor     L0055,x
        eor     $56,x
        eor     $57,x
        eor     $29,x
        eor     $1B,x
        .byte   $55
L6879:  cli
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L68A9
        eor     $25,x
        eor     $26,x
        eor     $59,x
        eor     $5A,x
        eor     $27,x
        eor     $28,x
        eor     $5B,x
        eor     $5C,x
        eor     $27,x
        eor     $5D,x
        eor     $5E,x
        eor     $5F,x
        eor     $27,x
        eor     $29,x
        eor     $1B,x
        .byte   $55
L68A9:  .byte   $1B
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
L68B2:  eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L68D9
        eor     $25,x
        eor     $26,x
        eor     $60,x
        eor     $61,x
        eor     $27,x
        eor     $28,x
        eor     $62,x
        eor     $63,x
        eor     $27,x
        eor     $28,x
        eor     $64,x
        eor     $65,x
        eor     $27,x
        eor     $29,x
        eor     $66,x
        .byte   $55
L68D9:  .byte   $67
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L6909
        eor     $25,x
        eor     $26,x
        eor     $68,x
        eor     $69,x
        eor     $27,x
        eor     $28,x
        eor     $6A,x
        eor     $6B,x
        eor     $27,x
        eor     $28,x
        eor     $6C,x
        eor     $6D,x
        eor     $27,x
        eor     $29,x
        eor     $6E,x
        .byte   $55
L6909:  .byte   $6F
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L6939
        eor     $25,x
        eor     $26,x
        eor     $00,x
        bvc     L6922
L6922:  bvc     L694B
        eor     $28,x
        eor     $70,x
        eor     $71,x
        eor     $27,x
        eor     $72,x
        eor     $73,x
        eor     $74,x
        eor     $27,x
        eor     $29,x
        eor     $75,x
        .byte   $55
L6939:  ror     L0055,x
        rol     a
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        .byte   $77
        eor     $78,x
        .byte   $55
L694B:  and     L0055
        adc     $7A55,y
        eor     $7B,x
        eor     $7C,x
        eor     $7D,x
        eor     $7E,x
        eor     $7F,x
        eor     L0080,x
        eor     $28,x
        eor     $00,x
        bvc     L6962
L6962:  bvc     L698B
        eor     $29,x
        eor     $1B,x
        eor     $1B,x
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L6999
        eor     $25,x
        eor     $26,x
        eor     $81,x
        eor     $82,x
        eor     $27,x
        eor     $28,x
        eor     $83,x
        eor     $84,x
        .byte   $55
L698B:  .byte   $27
        eor     $28,x
        eor     $85,x
        eor     $86,x
        eor     $27,x
        eor     $29,x
        eor     $87,x
        .byte   $55
L6999:  dey
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L69C9
        eor     $25,x
        eor     $26,x
        eor     $89,x
        eor     $8A,x
        eor     $27,x
        eor     $28,x
        eor     $8B,x
        eor     $8C,x
        eor     $27,x
        eor     $8D,x
        eor     $8E,x
        eor     $8F,x
        eor     $27,x
        eor     $33,x
        eor     $90,x
        .byte   $55
L69C9:  sta     (L0055),y
        rol     a
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L69F9
        eor     $25,x
        eor     $26,x
        eor     $92,x
        eor     $69,x
        eor     $27,x
        eor     $28,x
        eor     $93,x
        eor     $6B,x
        eor     $27,x
        eor     $28,x
        eor     $6C,x
        eor     $6D,x
        eor     $27,x
        eor     $29,x
        eor     $6E,x
        .byte   $55
L69F9:  .byte   $6F
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L6A29
        eor     $25,x
        eor     $26,x
        eor     $94,x
        eor     $95,x
        eor     $27,x
        eor     $28,x
        eor     $96,x
        eor     $97,x
        eor     $27,x
        eor     $28,x
        eor     $85,x
        eor     $86,x
        eor     $27,x
        eor     $29,x
        eor     $87,x
        .byte   $55
L6A29:  dey
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        tya
        eor     $99,x
        eor     $25,x
        eor     $26,x
        eor     $9A,x
        eor     $9B,x
        eor     $27,x
        eor     $28,x
        eor     $9C,x
        eor     $9D,x
        eor     $27,x
        eor     $28,x
        eor     $9E,x
        eor     $9F,x
        eor     $27,x
        eor     $29,x
        eor     $1B,x
        eor     $1B,x
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        ldy     #$55
        lda     (L0055,x)
        nop
        .byte   $52
        bit     L0055
        ldx     #$55
        .byte   $A3
        eor     $25,x
        eor     $26,x
        eor     $A4,x
        eor     $A5,x
        eor     $27,x
        eor     $28,x
        eor     $00,x
        bvc     L6A7A
L6A7A:  bvc     L6AA3
        eor     $28,x
        eor     $00,x
        bvc     L6A82
L6A82:  bvc     L6AAB
        eor     $29,x
        eor     $1B,x
        eor     $1B,x
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L6AB9
        eor     $25,x
        eor     $26,x
        eor     $A6,x
        eor     $A7,x
        .byte   $55
L6AA3:  .byte   $27
        eor     $A8,x
        eor     $A9,x
        eor     $AA,x
        .byte   $55
L6AAB:  .byte   $27
        eor     $AB,x
        eor     $AC,x
        eor     $AD,x
        eor     $27,x
        eor     $33,x
        eor     $34,x
        .byte   $55
L6AB9:  ldx     $2A55
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L6AE9
        eor     $25,x
        eor     $26,x
        eor     $AF,x
        eor     $B0,x
        eor     $27,x
        eor     $28,x
        eor     $B1,x
        eor     $B2,x
        eor     $B3,x
        eor     $B4,x
        eor     $B5,x
        eor     $B6,x
        eor     $27,x
        eor     $29,x
        eor     $B7,x
        .byte   $55
L6AE9:  cli
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L6B19
        eor     $25,x
        eor     $B8,x
        eor     $B9,x
        eor     $BA,x
        eor     $27,x
        eor     $BB,x
        eor     $BC,x
        eor     $BD,x
        eor     $27,x
        eor     $AB,x
        eor     $AC,x
        eor     $AD,x
        eor     $27,x
        eor     $33,x
        eor     $34,x
        .byte   $55
L6B19:  ldx     $2A55
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L6B49
        eor     $25,x
        eor     $26,x
        eor     $BE,x
        eor     $61,x
        eor     $BF,x
        eor     $28,x
        eor     $C0,x
        eor     $C1,x
        eor     $C2,x
        eor     $B4,x
        eor     $B5,x
        eor     $B6,x
        eor     $27,x
        eor     $29,x
        eor     $B7,x
        .byte   $55
L6B49:  cli
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        .byte   $C3
        eor     $C4,x
        eor     $25,x
        eor     $C5,x
        eor     $C6,x
        eor     $C7,x
        eor     $C8,x
        eor     $28,x
        eor     $C9,x
        eor     $CA,x
        eor     $27,x
        eor     $28,x
        eor     $CB,x
        eor     $CC,x
        eor     $27,x
        eor     $29,x
        eor     $1B,x
        eor     $1B,x
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L6BA9
        eor     $25,x
        eor     $26,x
        eor     $CD,x
        eor     $00,x
        bvc     L6BBB
        eor     $CE,x
        eor     $CF,x
        eor     $D0,x
        eor     $27,x
        eor     $D1,x
        eor     $D2,x
        eor     $AD,x
        eor     $27,x
        eor     $33,x
        eor     $34,x
        .byte   $55
L6BA9:  ldx     $2A55
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L6BD9
        .byte   $55
L6BBB:  and     L0055
        rol     L0055
        .byte   $D3
        eor     $D4,x
        eor     $27,x
        eor     $28,x
        eor     $D5,x
        eor     $D6,x
        eor     $D7,x
        eor     $B4,x
        eor     $D8,x
        eor     $D9,x
        eor     $27,x
        eor     $29,x
        eor     $B7,x
        .byte   $55
L6BD9:  cli
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        .byte   $C3
        eor     $C4,x
        eor     $25,x
        eor     $26,x
        eor     $DA,x
        eor     $DB,x
        eor     $27,x
        eor     $28,x
        eor     $DC,x
        eor     $DD,x
        eor     $27,x
        eor     $28,x
        eor     $CB,x
        eor     $CC,x
        eor     $27,x
        eor     $29,x
        eor     $1B,x
        eor     $1B,x
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L6C39
        eor     $25,x
        eor     $26,x
        eor     $DE,x
        eor     $69,x
        eor     $27,x
        eor     $28,x
        eor     $DF,x
        eor     $E0,x
        eor     $E1,x
        eor     $28,x
        eor     $E2,x
        eor     $E3,x
        eor     $27,x
        eor     $29,x
        eor     $1B,x
        .byte   $55
L6C39:  cpx     L0055
        rol     a
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L6C69
        eor     $25,x
        eor     $26,x
        eor     $E5,x
        eor     $00,x
        bvc     L6C7B
        eor     $E6,x
        eor     $E7,x
        eor     $E8,x
        eor     $27,x
        eor     $8D,x
        eor     $E9,x
        eor     $EA,x
        eor     $27,x
        eor     $33,x
        eor     $EB,x
        .byte   $55
L6C69:  .byte   $1B
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L6C99
        .byte   $55
L6C7B:  and     L0055
        rol     L0055
        cpx     $ED55
        eor     $27,x
        eor     $28,x
        eor     $EE,x
        eor     $EF,x
        eor     $27,x
        eor     $28,x
        eor     $F0,x
        eor     $F1,x
        eor     $27,x
        eor     $29,x
        eor     $1B,x
        .byte   $55
L6C99:  sta     (L0055),y
        rol     a
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L6CC9
        eor     $25,x
L6CAC:  eor     $26,x
        eor     $00,x
        bvc     L6CB2
L6CB2:  bvc     L6CDB
        eor     $28,x
        eor     $00,x
        bvc     L6CAC
        eor     $F3,x
        eor     $28,x
        eor     $F4,x
        eor     $F5,x
        eor     $F6,x
        eor     $29,x
        eor     $1B,x
        .byte   $55
L6CC9:  sta     (L0055),y
        rol     a
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L6CF9
        .byte   $55
L6CDB:  and     L0055
        .byte   $F7
        eor     $F8,x
        eor     $F9,x
        eor     $27,x
        eor     $FA,x
        eor     $FB,x
        eor     $FC,x
        eor     $27,x
        eor     $28,x
        .byte   $55
L6CEF:  brk
        bvc     L6CEF
        eor     $27,x
        eor     $29,x
        eor     $1B,x
        .byte   $55
L6CF9:  .byte   $1B
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
L6D00:  eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L6D29
        eor     $25,x
        eor     $FE,x
        eor     $FF,x
        eor     $00,x
        lsr     $01,x
        lsr     $02,x
        lsr     $03,x
        lsr     $00,x
        bvc     L6D43
        eor     $28,x
        eor     $00,x
        bvc     L6D22
L6D22:  bvc     L6D4B
        eor     $29,x
        eor     $1B,x
        .byte   $55
L6D29:  .byte   $1B
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        .byte   $04
        lsr     $1F,x
        eor     $25,x
        eor     $05,x
        lsr     $06,x
        lsr     $00,x
        .byte   $50
L6D43:  .byte   $27
        eor     $07,x
        lsr     $08,x
        lsr     $00,x
        .byte   $50
L6D4B:  .byte   $27
        eor     $28,x
        eor     $00,x
        bvc     L6D52
L6D52:  bvc     L6D7B
        eor     $29,x
        eor     $1B,x
        eor     $1B,x
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L6D89
        eor     $25,x
        eor     $09,x
        lsr     $0A,x
        lsr     $0B,x
        lsr     $27,x
        eor     $0C,x
        lsr     $0D,x
        lsr     $0E,x
        .byte   $56
L6D7B:  .byte   $27
        eor     $28,x
        eor     $00,x
        bvc     L6D82
L6D82:  bvc     L6DAB
        eor     $29,x
        eor     $1B,x
        .byte   $55
L6D89:  .byte   $1B
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L6DB9
        eor     $25,x
        eor     $26,x
        eor     $0F,x
        lsr     $00,x
        bvc     L6DCB
        eor     $28,x
        eor     $10,x
        lsr     $11,x
        .byte   $56
L6DAB:  .byte   $27
        eor     $28,x
        eor     $12,x
        lsr     $13,x
        lsr     $27,x
        eor     $29,x
        eor     $1B,x
        .byte   $55
L6DB9:  .byte   $1B
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L6DE9
        .byte   $55
L6DCB:  and     L0055
        rol     L0055
        brk
        bvc     L6DD2
L6DD2:  bvc     L6DFB
        eor     $28,x
        eor     $14,x
        lsr     $15,x
        lsr     $27,x
        eor     $28,x
        eor     $16,x
        lsr     $17,x
        lsr     $27,x
        eor     $29,x
        eor     $1B,x
        .byte   $55
L6DE9:  sta     (L0055),y
        rol     a
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L6E19
        .byte   $55
L6DFB:  .byte   $25
L6DFC:  eor     $26,x
        eor     $00,x
        bvc     L6E02
L6E02:  bvc     L6E2B
        eor     $28,x
        eor     $00,x
        bvc     L6DFC
        eor     $F3,x
        eor     $28,x
        eor     $F4,x
        eor     $F5,x
        eor     $F6,x
        eor     $29,x
        eor     $1B,x
        .byte   $55
L6E19:  sta     (L0055),y
        rol     a
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L6E49
        .byte   $55
L6E2B:  and     L0055
        rol     L0055
        clc
        lsr     $19,x
        lsr     $27,x
        eor     $28,x
        eor     $1A,x
        lsr     $1B,x
        lsr     $27,x
        eor     $28,x
        eor     $1C,x
        lsr     $1D,x
        lsr     $27,x
        eor     $29,x
        eor     $1E,x
        .byte   $56
L6E49:  .byte   $1F
        lsr     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L6E79
        eor     $25,x
        eor     $26,x
        eor     $20,x
        lsr     $21,x
        lsr     $27,x
        eor     $28,x
        eor     $22,x
        lsr     $23,x
        lsr     $27,x
        eor     $28,x
        eor     $24,x
        lsr     $25,x
        lsr     $27,x
        eor     $29,x
        eor     $26,x
        .byte   $56
L6E79:  .byte   $27
        lsr     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L6EA9
        eor     $25,x
        eor     $26,x
        eor     $28,x
        lsr     $29,x
        lsr     $27,x
        eor     $28,x
        eor     $2A,x
        lsr     $2B,x
        lsr     $27,x
        eor     $28,x
        eor     $2C,x
        lsr     $2D,x
        lsr     $27,x
        eor     $29,x
        eor     $1B,x
        .byte   $55
L6EA9:  .byte   $27
        lsr     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L6ED9
        eor     $25,x
        eor     $26,x
        eor     $28,x
        lsr     $2E,x
        lsr     $27,x
        eor     $28,x
        eor     $2F,x
        lsr     $30,x
        lsr     $27,x
        eor     $28,x
        eor     $31,x
        lsr     $32,x
        lsr     $27,x
        eor     $29,x
        eor     $1B,x
        .byte   $55
L6ED9:  .byte   $27
        lsr     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L6F09
        eor     $25,x
        eor     $26,x
        eor     $20,x
        lsr     $33,x
        lsr     $27,x
        eor     $28,x
        eor     $22,x
        lsr     $34,x
        lsr     $27,x
        eor     $28,x
        eor     $24,x
L6F00:  lsr     $35,x
        lsr     $27,x
        eor     $29,x
        eor     $26,x
        .byte   $56
L6F09:  .byte   $27
        lsr     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L6F39
        eor     $25,x
        eor     $36,x
        lsr     $37,x
        lsr     $33,x
        lsr     $27,x
        eor     $28,x
        eor     $38,x
        lsr     $39,x
        lsr     $27,x
        eor     $28,x
        eor     $3A,x
        lsr     $3B,x
        lsr     $27,x
        eor     $29,x
        eor     $3C,x
        .byte   $56
L6F39:  and     $2A56,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L6F69
        eor     $25,x
        eor     $26,x
        eor     $3E,x
        lsr     $3F,x
        lsr     $27,x
        eor     $28,x
        eor     $40,x
        lsr     $41,x
        lsr     $27,x
        eor     $28,x
        eor     $42,x
        lsr     $43,x
        lsr     $27,x
        eor     $29,x
        eor     $3C,x
        .byte   $56
L6F69:  .byte   $1B
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L6F99
        eor     $25,x
        eor     $26,x
        eor     $44,x
        lsr     $3F,x
        lsr     $27,x
        eor     $28,x
        eor     $45,x
        lsr     $46,x
        lsr     $27,x
        eor     $28,x
        eor     $47,x
        lsr     $48,x
        lsr     $27,x
        eor     $29,x
        eor     $3C,x
        .byte   $56
L6F99:  .byte   $1B
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L6FC9
        eor     $25,x
        eor     $26,x
        eor     $20,x
        lsr     $33,x
        lsr     $27,x
        eor     $28,x
        eor     $49,x
        lsr     $39,x
        lsr     $27,x
        eor     $28,x
        eor     $4A,x
        lsr     $3B,x
        lsr     $27,x
        eor     $29,x
        eor     $3C,x
        .byte   $56
L6FC9:  and     $2A56,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L6FF9
        eor     $25,x
        eor     $26,x
        eor     $98,x
        eor     $4B,x
        lsr     $27,x
        eor     $28,x
        eor     $4C,x
        lsr     $4D,x
        lsr     $27,x
        eor     $28,x
        eor     $1C,x
        lsr     $1D,x
        lsr     $27,x
        eor     $29,x
        eor     $1E,x
        .byte   $56
L6FF9:  .byte   $1F
        lsr     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
