; da65 V2.19 - Git 2fa92f9
; Created:    2026-12-25 03:03:16
; Input file: rom\bank0_1.bin
; Page:       1


        .setcpu "6502"

L00FF           := $00FF
L0103           := $0103
L0113           := $0113
L0123           := $0123
L2020           := $2020
L2032           := $2032
L4145           := $4145
L4148           := $4148
L4320           := $4320
L4645           := $4645
L4820           := $4820
L4C20           := $4C20
L4D20           := $4D20
L4F43           := $4F43
L600E           := $600E
L604A           := $604A
L6069           := $6069
LF854           := $F854
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     L00FF
        brk
        dey
        .byte   $1B
        ldy     #$50
        jmp     L4145

        .byte   $53
        eor     $20
        .byte   $57
        eor     ($49,x)
        .byte   $54
        .byte   $FF
        brk
        dey
        .byte   $1B
        ldy     #$20
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     L00FF
        stx     $10
        bcs     L5065
        .byte   $43
        .byte   $43
        .byte   $4F
        eor     $4E,x
        .byte   $54
        eor     #$4E
        .byte   $47
        jsr     L2020
        jsr     L4820
        eor     #$53
        .byte   $54
        .byte   $4F
        .byte   $47
        .byte   $3B
        eor     ($4D,x)
        .byte   $FF
        .byte   $02
        ora     ($B0),y
        jmp     L4320

        .byte   $4F
        eor     #$4E
        .byte   $FF
        .byte   $82
        ora     ($B0),y
        .byte   $3B
        jsr     L4F43
        eor     #$4E
        .byte   $FF
        .byte   $02
        .byte   $12
        bcs     L5086
        and     $4C50
        eor     $FF3B,y
        .byte   $82
        .byte   $12
        bcs     L507E
        jsr     L4145
        .byte   $53
        eor     $02FF,y
L5065:  .byte   $13
        bcs     L5088
        jsr     L4D20
        eor     $44
        .byte   $FF
        .byte   $82
        .byte   $13
        bcs     L5092
        jsr     L4148
        .byte   $3B
        .byte   $44
        .byte   $FF
        .byte   $02
        .byte   $14
        bcs     L50BD
        .byte   $44
        .byte   $44
L507E:  and     $4E43
        .byte   $FF
        .byte   $82
        .byte   $14
        bcs     L50B6
L5086:  bvc     L50A8
L5088:  eor     $4E49
        .byte   $FF
        .byte   $02
        ora     $B0,x
        and     ($50),y
        .byte   $20
L5092:  eor     $4E49
        .byte   $FF
        .byte   $82
        ora     $B0,x
        .byte   $32
        bvc     L50BC
        eor     $4E49
        .byte   $FF
        .byte   $02
        asl     $B0,x
        jsr     L2020
        eor     ($56,x)
L50A8:  .byte   $47
        .byte   $FF
        bit     $11
        bcs     L50DE
        .byte   $FF
        ldy     $11
        bcs     L50E3
        clc
        .byte   $FF
        .byte   $24
L50B6:  .byte   $12
        bcs     L50E9
        .byte   $1A
        .byte   $FF
        .byte   $A4
L50BC:  .byte   $12
L50BD:  bcs     L50EF
        .byte   $1C
        .byte   $FF
        bit     $13
        bcs     L50F6
        .byte   $FF
        ldy     $13
        bcs     L50FB
        clc
        .byte   $FF
        bit     $14
        bcs     L5101
        .byte   $1A
        .byte   $FF
        ldy     $14
        bcs     L5107
        .byte   $1C
        .byte   $FF
        bit     $15
        bcs     L510E
        .byte   $FF
        .byte   $A4
L50DE:  ora     $B0,x
        .byte   $32
        clc
        .byte   $FF
L50E3:  bit     $16
        bcs     L5119
        .byte   $1A
        .byte   $FF
L50E9:  ldy     $16
        bcs     L511F
        .byte   $1C
        .byte   $FF
L50EF:  bit     $17
        bcs     L5126
        .byte   $FF
        ldy     $17
L50F6:  bcs     L512B
        clc
        .byte   $FF
        .byte   $24
L50FB:  clc
        bcs     L5131
        .byte   $1A
        .byte   $FF
        .byte   $A4
L5101:  clc
        bcs     L5137
        .byte   $1C
        .byte   $FF
        .byte   $24
L5107:  ora     $34B0,y
        .byte   $FF
        ldy     $19
        .byte   $B0
L510E:  .byte   $34
        clc
        .byte   $FF
        bit     $1A
        bcs     L5149
        .byte   $1A
        .byte   $FF
        ldy     $1A
L5119:  bcs     L514F
        .byte   $1C
        .byte   $FF
        bit     $1B
L511F:  bcs     L5156
        .byte   $FF
        ldy     $1B
        bcs     L515B
L5126:  clc
        .byte   $FF
        bit     $1C
        .byte   $B0
L512B:  and     $1A,x
        .byte   $FF
        ldy     #$1C
        .byte   $B0
L5131:  rol     $2D,x
        and     ($32),y
        .byte   $FF
        .byte   $22
L5137:  ora     $31B0,x
        .byte   $32
        rol     a:L00FF,x
        sty     $B018
        bvc     L5198
        .byte   $53
        pha
        .byte   $FF
        .byte   $04
        .byte   $19
        .byte   $B0
L5149:  .byte   $53
        .byte   $54
        eor     #$43
        .byte   $4B
        .byte   $20
L514F:  and     ($20),y
        jmp     L4645

        .byte   $54
        .byte   $FF
L5156:  stx     $B019
        eor     ($4E,x)
L515B:  .byte   $44
        .byte   $FF
        .byte   $04
        .byte   $1A
        bcs     L51B4
        .byte   $54
        eor     #$43
        .byte   $4B
        jsr     L2032
        .byte   $52
        eor     #$47
        pha
        .byte   $54
        .byte   $FF
        dey
        .byte   $1A
        bcs     L51C6
        .byte   $4F
        jsr     L4C20
        eor     $41
        lsr     $45,x
        .byte   $FF
        brk
        .byte   $80
        brk
        brk
        .byte   $7F
        .byte   $12
        .byte   $80
        lda     $02
        sta     ($03,x)
        .byte   $80
        brk
        brk
        .byte   $7F
        .byte   $22
        .byte   $80
        lda     #$02
        sta     ($09,x)
        .byte   $80
        brk
        brk
        .byte   $7F
        asl     $B380,x
        .byte   $02
L5198:  sta     ($03,x)
        .byte   $80
        .byte   $0B
        brk
        .byte   $80
        .byte   $B7
        .byte   $02
        ora     ($80,x)
        .byte   $0B
        brk
        .byte   $80
        lda     $8102,y
        .byte   $03
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     $BD80,x
        .byte   $02
        ora     ($01,x)
        .byte   $80
L51B4:  .byte   $0B
        brk
        brk
        .byte   $80
        cpy     #$02
        ora     ($80,x)
        .byte   $0B
        brk
        brk
        .byte   $80
        .byte   $C2
        .byte   $02
        ora     ($01,x)
        .byte   $80
        brk
L51C6:  brk
        .byte   $7F
        ora     $C580,x
        .byte   $02
        ora     ($80,x)
        .byte   $C7
        .byte   $52
        sta     ($07,x)
        .byte   $80
        .byte   $CF
        .byte   $02
        ora     ($80,x)
        brk
        brk
        .byte   $7F
        asl     a:$08
        .byte   $80
        cmp     ($02),y
        ora     ($80,x)
        brk
        brk
        .byte   $7F
        ora     #$80
        .byte   $D3
        .byte   $02
        ora     ($01,x)
        .byte   $80
        dec     $52,x
        sta     ($07,x)
        .byte   $80
        dec     $0102,x
        .byte   $F3
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        .byte   $D3
        .byte   $02
        ora     $0880
        brk
        brk
        .byte   $80
        sbc     ($02,x)
        brk
        ora     ($01,x)
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        cpx     $02
        ora     ($01,x)
        .byte   $80
        .byte   $E7
        .byte   $52
        sta     ($03,x)
        sbc     $0381,x
        .byte   $80
        .byte   $EB
        .byte   $02
        ora     ($01,x)
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        inc     $0102
        .byte   $F2
        brk
        .byte   $80
        .byte   $0B
        brk
        brk
        brk
        .byte   $80
        beq     L5294
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        sbc     ($62),y
        .byte   $80
        .byte   $F2
        .byte   $02
        ora     ($80,x)
        .byte   $F4
        .byte   $52
        sta     ($03,x)
        sbc     $0381,x
        .byte   $80
        sed
        .byte   $02
        ora     ($80,x)
        beq     L52BF
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        .byte   $FA
        .byte   $72
        .byte   $80
        .byte   $0B
        brk
        brk
        brk
        .byte   $80
L525B:  .byte   $FB
        .byte   $12
        ora     ($01,x)
        .byte   $80
        inc     $8062,x
        brk
        brk
        .byte   $7F
        ora     #$80
        .byte   $FF
        .byte   $62
        .byte   $80
        .byte   $F2
        .byte   $02
        asl     $0180
        .byte   $53
        sta     ($03,x)
        sbc     $0381,x
        .byte   $80
        sed
        .byte   $02
        ora     ($80,x)
        inc     $8072,x
        brk
        brk
        .byte   $7F
        ora     #$80
        ora     $73
        .byte   $80
        .byte   $FB
        .byte   $22
        ora     ($01,x)
        .byte   $80
        asl     $13
        ora     ($01,x)
        .byte   $80
        ora     #$63
        .byte   $80
        brk
L5294:  brk
        .byte   $7F
        ora     #$80
        asl     a
        .byte   $63
        .byte   $80
        .byte   $F2
        .byte   $02
        asl     $0B80
        .byte   $53
        ora     ($01,x)
        .byte   $F7
        .byte   $07
        ora     ($01,x)
        .byte   $F7
        .byte   $80
        sed
        .byte   $02
        ora     ($80,x)
        ora     #$73
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        asl     $8073
        asl     $23
        ora     ($01,x)
        .byte   $80
        .byte   $0F
        .byte   $13
L52BF:  ora     ($01,x)
        .byte   $80
        beq     L5326
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        sbc     ($62),y
        .byte   $80
        .byte   $F2
        .byte   $02
        asl     $1280
        .byte   $53
        ora     ($01,x)
        beq     L52E5
        ora     ($01,x)
        beq     L525B
        sed
        .byte   $02
        ora     ($80,x)
        beq     L5353
        .byte   $80
        brk
        brk
        .byte   $7F
L52E5:  ora     #$80
        .byte   $FA
        .byte   $72
        .byte   $80
        .byte   $0F
        .byte   $23
        ora     ($01,x)
        .byte   $80
        ora     $13,x
        ora     ($01,x)
        .byte   $80
        clc
        .byte   $63
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        ora     $8063,y
        .byte   $1A
        .byte   $03
        ora     ($80,x)
        .byte   $1C
        .byte   $53
        sta     ($03,x)
        sbc     $0381,x
        .byte   $80
        jsr     L0103
        .byte   $80
        clc
        .byte   $73
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        .byte   $22
        .byte   $73
        .byte   $80
        ora     $23,x
        ora     ($01,x)
        .byte   $80
        .byte   $23
        .byte   $13
        ora     ($01,x)
        .byte   $80
        rol     $63
L5326:  .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        .byte   $27
        .byte   $63
        .byte   $80
        plp
        .byte   $03
        .byte   $80
        ora     $7F00
        ora     #$80
        and     #$03
        .byte   $80
        rol     $73
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        rol     a
        .byte   $73
        .byte   $80
        .byte   $23
        .byte   $23
        ora     ($01,x)
        .byte   $80
        .byte   $2B
        .byte   $13
        ora     ($01,x)
        .byte   $80
        beq     L53B3
        .byte   $80
        brk
L5353:  brk
        .byte   $7F
        ora     #$80
        sbc     ($62),y
        .byte   $80
        plp
        .byte   $03
        .byte   $80
        ora     $7F00
        ora     #$80
        and     #$03
        .byte   $80
        beq     L53D9
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        .byte   $FA
        .byte   $72
        .byte   $80
        .byte   $2B
        .byte   $23
        ora     ($01,x)
        .byte   $80
        rol     L0113
        ora     ($80,x)
        and     ($63),y
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        .byte   $32
        .byte   $63
        .byte   $80
        plp
        .byte   $03
        .byte   $80
        ora     $7F00
        ora     #$80
        and     #$03
        .byte   $80
        and     ($73),y
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        .byte   $33
        .byte   $73
        .byte   $80
        rol     L0123
        ora     ($80,x)
        .byte   $34
        .byte   $13
        ora     ($01,x)
        .byte   $80
        .byte   $37
        .byte   $63
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        sec
        .byte   $63
        .byte   $80
        plp
        .byte   $03
        .byte   $80
L53B3:  ora     $7F00
        ora     #$80
        and     #$03
        .byte   $80
        .byte   $37
        .byte   $73
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        and     $8073,y
        .byte   $34
        .byte   $23
        ora     ($01,x)
        .byte   $80
        .byte   $3A
        .byte   $13
        ora     ($01,x)
        .byte   $80
        beq     L5434
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        .byte   $F1
L53D9:  .byte   $62
        .byte   $80
        plp
        .byte   $03
        .byte   $80
        ora     $7F00
        ora     #$80
        and     #$03
        .byte   $80
        beq     L545A
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        .byte   $FA
        .byte   $72
        .byte   $80
        .byte   $3A
        .byte   $23
        ora     ($01,x)
        .byte   $80
        and     L0113,x
        ora     ($80,x)
        rti

        .byte   $63
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        eor     ($63,x)
        .byte   $80
        plp
        .byte   $03
        .byte   $80
        ora     $7F00
        ora     #$80
        and     #$03
        .byte   $80
        rti

        .byte   $73
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        .byte   $42
        .byte   $73
        .byte   $80
        and     L0123,x
        ora     ($80,x)
        .byte   $43
        .byte   $13
        ora     ($01,x)
        .byte   $80
        lsr     $63
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        .byte   $47
        .byte   $63
        .byte   $80
        plp
        .byte   $03
        .byte   $80
L5434:  ora     $7F00
        ora     #$80
        and     #$03
        .byte   $80
        lsr     $73
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        pha
        .byte   $73
        .byte   $80
        .byte   $43
        .byte   $23
        ora     ($01,x)
        .byte   $80
        eor     #$13
        ora     ($01,x)
        .byte   $80
        beq     L54B5
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        .byte   $F1
L545A:  .byte   $62
        .byte   $80
        plp
        .byte   $03
        .byte   $80
        ora     $7F00
        ora     #$80
        and     #$03
        .byte   $80
        beq     L54DB
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        .byte   $FA
        .byte   $72
        .byte   $80
        eor     #$23
        ora     ($01,x)
        .byte   $80
        jmp     L0113

        ora     ($80,x)
        .byte   $4F
        .byte   $63
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        bvc     L54E9
        .byte   $80
        eor     ($03),y
        .byte   $80
        .byte   $52
        .byte   $13
        sta     ($04,x)
        .byte   $80
        .byte   $57
        .byte   $23
        sta     ($04,x)
        .byte   $80
        .byte   $5C
        .byte   $03
        .byte   $80
        .byte   $4F
        .byte   $73
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        eor     $8073,x
        jmp     L0123

        ora     ($80,x)
        lsr     L0113,x
        ora     ($80,x)
        adc     ($63,x)
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        .byte   $62
L54B5:  .byte   $63
        .byte   $80
        .byte   $F2
        .byte   $02
        .byte   $80
        .byte   $63
        .byte   $13
        sta     ($04,x)
        .byte   $80
        pla
        .byte   $23
        sta     ($04,x)
        .byte   $80
        sbc     $8002,y
        adc     ($73,x)
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        adc     $8073
        lsr     L0123,x
        ora     ($80,x)
        eor     #$13
        and     $01
L54DB:  .byte   $80
        beq     L5540
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        sbc     ($62),y
        .byte   $80
        bvs     L54FC
L54E9:  ora     ($7F,x)
        ora     #$01
        .byte   $80
        beq     L5562
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        .byte   $FA
        .byte   $72
        .byte   $80
        eor     #$23
        .byte   $25
L54FC:  ora     ($80,x)
        eor     #$13
        rol     a
        .byte   $FC
        .byte   $80
        .byte   $74
        .byte   $63
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        adc     $63,x
        .byte   $80
        ror     $13,x
        .byte   $80
        .byte   $0B
        bpl     L5593
        ora     #$80
        .byte   $77
        .byte   $13
        .byte   $80
        .byte   $74
        .byte   $73
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        sei
        .byte   $73
        .byte   $80
        eor     #$23
        rol     a
        .byte   $FC
        .byte   $80
        adc     L0113,y
        ora     ($80,x)
        .byte   $7C
        .byte   $63
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        adc     $8063,x
        ror     $13,x
        .byte   $80
        .byte   $0B
        bpl     L55BE
        .byte   $09
L5540:  .byte   $80
        .byte   $77
        .byte   $13
        .byte   $80
        .byte   $7C
        .byte   $73
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        ror     $8073,x
        adc     L0123,y
        ora     ($80,x)
        .byte   $0B
        brk
        brk
        brk
        .byte   $80
        .byte   $7F
        .byte   $03
        ora     ($7F,x)
        ora     #$01
        .byte   $80
        ror     $13,x
L5562:  .byte   $80
        .byte   $0B
        bpl     L55E5
        ora     #$80
        .byte   $77
        .byte   $13
        .byte   $80
        .byte   $7F
        .byte   $03
        ora     ($7F,x)
        ora     #$02
        .byte   $80
        .byte   $0B
        brk
        brk
        brk
        .byte   $80
        .byte   $83
        .byte   $03
        .byte   $80
        sty     $33
        .byte   $80
        sta     $13
        .byte   $80
        stx     $03
        .byte   $80
        .byte   $87
        .byte   $13
        .byte   $7F
        ora     #$01
        ora     ($80,x)
        .byte   $0B
        bpl     L560C
        ora     #$80
        txa
        .byte   $13
        .byte   $80
        .byte   $86
L5593:  .byte   $03
        .byte   $80
        .byte   $87
        .byte   $13
        .byte   $7F
        ora     #$04
        ora     ($80,x)
        sty     $43
        .byte   $80
        sta     $EA03
        .byte   $80
        stx     $8033
        .byte   $8F
        .byte   $13
        .byte   $80
        ora     $7F10
        .byte   $0B
        .byte   $80
        bcc     L55C3
        .byte   $80
        .byte   $0B
        bpl     L5633
        ora     #$80
        .byte   $77
        .byte   $13
        .byte   $80
        ora     $7F10
        .byte   $0B
        .byte   $80
L55BE:  .byte   $8F
        .byte   $13
        .byte   $80
        .byte   $8E
        .byte   $43
L55C3:  .byte   $80
        sta     ($03),y
        inc     $80
        .byte   $92
        .byte   $33
        .byte   $80
        .byte   $8F
        .byte   $13
        .byte   $80
        ora     $7F10
        .byte   $0B
        .byte   $80
        bcc     L55E8
        .byte   $80
        .byte   $0B
        bpl     L5658
        ora     #$80
        .byte   $77
        .byte   $13
        .byte   $80
        ora     $7F10
        .byte   $0B
        .byte   $80
        .byte   $8F
        .byte   $13
L55E5:  .byte   $80
        .byte   $92
        .byte   $43
L55E8:  .byte   $80
        sta     ($03),y
        .byte   $02
        dec     $9480,x
        .byte   $13
        ora     ($7F,x)
        .byte   $0B
        ora     ($80,x)
        .byte   $0B
        bpl     L5677
        ora     #$80
        .byte   $97
        .byte   $13
        inc     $0B7F,x
        .byte   $03
        .byte   $80
        adc     ($03),y
        plp
        .byte   $80
        txs
        .byte   $03
        ora     ($01,x)
        .byte   $FF
        sta     ($03,x)
L560C:  .byte   $FF
        sta     ($04,x)
        .byte   $FF
        ora     (L00FF,x)
        .byte   $02
        ora     (L00FF,x)
        ora     (L00FF,x)
        .byte   $02
        .byte   $7F
        .byte   $04
        ora     ($7F,x)
        .byte   $04
        .byte   $FF
        .byte   $7F
        .byte   $04
        ora     ($7F,x)
        .byte   $04
        .byte   $FF
        .byte   $7F
        .byte   $04
        ora     ($7F,x)
        .byte   $04
        .byte   $FF
        .byte   $7F
        .byte   $04
        ora     ($7F,x)
        .byte   $04
        .byte   $FF
        .byte   $7F
        .byte   $04
        .byte   $01
L5633:  .byte   $7F
        .byte   $04
        .byte   $FF
        .byte   $7F
        .byte   $04
        ora     ($7F,x)
        .byte   $04
        .byte   $80
        txs
        .byte   $03
        ora     ($01,x)
        .byte   $FF
        sta     ($03,x)
        .byte   $FF
        sta     ($04,x)
        .byte   $FF
L5647:  ora     (L00FF,x)
        .byte   $02
        ora     (L00FF,x)
        ora     (L00FF,x)
        .byte   $02
        .byte   $7F
        .byte   $04
        ora     ($7F,x)
        .byte   $04
        .byte   $FF
        brk
        brk
        .byte   $02
L5658:  sta     ($03,x)
        .byte   $FC
        brk
        brk
        .byte   $FF
        asl     $81
        .byte   $07
        .byte   $F4
        .byte   $FF
        asl     $0781
        cpx     $16FF
        ora     ($01,x)
        .byte   $80
        brk
        brk
        brk
        .byte   $80
        lda     L0103,x
        ora     ($E6,x)
        .byte   $FF
        .byte   $1C
L5677:  ora     ($01,x)
        .byte   $80
        brk
        brk
        brk
        .byte   $80
        .byte   $C3
        .byte   $03
        ora     ($01,x)
        cpx     #$80
        txs
        .byte   $03
        ora     ($01,x)
        .byte   $FF
        sta     ($03,x)
        .byte   $FF
        sta     ($04,x)
        .byte   $FF
        ora     (L00FF,x)
        .byte   $02
        ora     (L00FF,x)
        ora     (L00FF,x)
        bit     $81
        .byte   $17
        .byte   $80
        brk
        brk
        brk
        .byte   $80
        dec     $8103,x
        ora     $80
        brk
        brk
        .byte   $7F
        ora     $80
        cpx     $03
        ora     ($01,x)
        .byte   $80
        brk
        brk
        .byte   $7F
        .byte   $07
        .byte   $80
        .byte   $E7
        .byte   $03
        ora     ($01,x)
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     $80
        nop
L56BD:  .byte   $03
        ora     ($80,x)
        txs
        .byte   $03
        ora     ($01,x)
        bvc     L5647
        .byte   $03
        ldx     $0101
        .byte   $51
L56CB:  sta     ($0D,x)
        .byte   $80
        brk
        brk
        brk
        .byte   $80
        inc     $8103,x
        asl     $80
        brk
        brk
        .byte   $7F
        .byte   $03
        .byte   $80
        ora     $04
        sta     ($04,x)
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     $80
        asl     a
        .byte   $04
        ora     ($F2,x)
        .byte   $80
        brk
        brk
        .byte   $7F
        .byte   $07
        .byte   $80
        inc     $8003,x
        brk
        brk
        .byte   $7F
        .byte   $13
        .byte   $80
        .byte   $0C
        .byte   $04
        cpx     #$01
        .byte   $FF
        sta     ($03,x)
        .byte   $FF
        ora     ($1E,x)
        .byte   $E7
        .byte   $1A
        inc     $01
        .byte   $FF
        ora     (L00FF,x)
        ora     (L00FF,x)
        ora     ($80,x)
        brk
        brk
        .byte   $7F
        .byte   $3B
        .byte   $80
        .byte   $0F
        .byte   $04
        ora     (L00FF,x)
        .byte   $02
        inc     L0103,x
        .byte   $FF
        ora     (L00FF,x)
        .byte   $80
        brk
        brk
        .byte   $7F
        eor     $80
        brk
        brk
        .byte   $7F
        asl     a
        .byte   $80
        eor     ($54,x)
        sta     ($06,x)
        .byte   $FF
        sbc     $0105,x
        sbc     $FF00,y
        ora     #$FF
        .byte   $02
        sta     ($03,x)
        .byte   $FB
        .byte   $80
        brk
        bvc     L56BD
        brk
        brk
        .byte   $7F
        .byte   $13
        .byte   $80
        .byte   $4F
        .byte   $54
        sta     ($13,x)
        .byte   $F7
        .byte   $80
        brk
        bvc     L56CB
        brk
        brk
        .byte   $7F
        .byte   $13
        .byte   $80
        brk
        bvc     L57D2
        ora     $80,x
        brk
        brk
        .byte   $7F
        ora     $80,x
        .byte   $B3
        .byte   $02
        ora     ($80,x)
        brk
        brk
        .byte   $7F
        .byte   $0B
        .byte   $80
        .byte   $B3
        .byte   $02
        ora     ($80,x)
        brk
        brk
        .byte   $7F
        ora     ($80),y
        .byte   $63
        .byte   $54
        sta     ($03,x)
        .byte   $80
        brk
        brk
        .byte   $7F
        .byte   $03
        .byte   $80
        lda     $8002,x
        .byte   $67
        .byte   $04
        .byte   $80
        brk
        brk
        brk
        brk
        .byte   $80
        pla
        .byte   $54
        .byte   $FB
        asl     $01
        ora     ($FD,x)
        .byte   $80
        brk
        brk
        brk
        brk
        .byte   $80
        lda     $8002,x
        .byte   $67
        .byte   $04
        .byte   $80
        brk
        brk
        .byte   $7F
        .byte   $03
        .byte   $80
        jmp     (LF854)

        ora     #$FC
        .byte   $80
        brk
        brk
        .byte   $7F
        .byte   $04
        .byte   $80
        cmp     ($02),y
        ora     ($80,x)
        brk
        brk
        .byte   $7F
        ora     #$80
        .byte   $D3
        .byte   $02
        .byte   $80
        ror     $0104
        .byte   $80
        .byte   $D2
        .byte   $02
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        .byte   $D3
        .byte   $02
        .byte   $80
        ror     $0104
        .byte   $80
        .byte   $D2
        .byte   $02
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        .byte   $D3
        .byte   $02
        ora     $0102
        .byte   $80
        brk
L57D2:  brk
        .byte   $7F
        ora     #$80
        inc     $8002
        bvs     L57DF
        ora     ($80,x)
        .byte   $E3
        .byte   $02
L57DF:  .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        inc     $8002
        bvs     L57EE
        ora     ($80,x)
        .byte   $E3
        .byte   $02
L57EE:  .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        inc     $0102
        .byte   $80
        .byte   $0B
        brk
        .byte   $80
        beq     L585F
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        sbc     ($62),y
        .byte   $80
        .byte   $72
        .byte   $04
        .byte   $80
        cpx     $8002
        beq     L5880
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        sbc     ($72),y
        .byte   $80
        .byte   $72
        .byte   $04
        .byte   $80
        .byte   $EC
        .byte   $02
L581C:  .byte   $80
        beq     L5861
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        sbc     ($42),y
        .byte   $80
        .byte   $0B
        brk
        brk
        .byte   $80
        inc     $8062,x
        brk
        brk
        .byte   $7F
        ora     #$80
        .byte   $FF
        .byte   $62
        .byte   $80
        .byte   $73
        .byte   $04
        .byte   $80
        sbc     $8002,y
        inc     $8072,x
        brk
        brk
        .byte   $7F
        ora     #$80
        .byte   $FF
        .byte   $72
        .byte   $80
        .byte   $73
        .byte   $04
        .byte   $80
        sbc     $8002,y
        inc     $8042,x
        brk
        brk
        .byte   $7F
        ora     #$80
        .byte   $FF
        .byte   $42
        .byte   $80
        .byte   $0B
        brk
        brk
        .byte   $80
        ora     #$63
L585F:  .byte   $80
        brk
L5861:  brk
        .byte   $7F
        .byte   $04
        .byte   $80
        .byte   $74
        .byte   $14
        .byte   $80
        brk
        brk
        .byte   $7F
        .byte   $03
        .byte   $80
        asl     a
        .byte   $63
        .byte   $80
        .byte   $73
        .byte   $04
        .byte   $80
L5873:  sbc     $8002,y
        ora     #$73
        .byte   $80
        brk
        brk
        .byte   $7F
        .byte   $03
        .byte   $80
        adc     $34,x
L5880:  ora     ($01,x)
        .byte   $80
        brk
        brk
        brk
        brk
        .byte   $80
        asl     a
        .byte   $73
        .byte   $80
        .byte   $73
        .byte   $04
        .byte   $80
        sbc     $8002,y
        ora     #$43
        .byte   $80
        brk
        brk
        brk
        brk
        .byte   $80
        .byte   $07
        bmi     L581C
        sei
        .byte   $34
        ora     ($80,x)
        brk
        brk
        .byte   $7F
        .byte   $03
        .byte   $80
        asl     a
        .byte   $43
        .byte   $80
        .byte   $0B
        brk
        brk
        .byte   $80
        beq     L5910
        .byte   $80
        brk
        brk
        .byte   $7F
        .byte   $03
        .byte   $80
        .byte   $7A
        .byte   $14
        ora     ($FE,x)
        .byte   $80
        brk
        brk
        brk
        brk
        .byte   $80
        sbc     ($62),y
        .byte   $80
        .byte   $73
        .byte   $04
        .byte   $80
        sbc     $8002,y
        beq     L593B
        .byte   $80
        brk
        brk
        .byte   $7F
        .byte   $03
        .byte   $80
        .byte   $7C
        .byte   $34
        .byte   $80
        .byte   $07
        bmi     L58D5
L58D5:  .byte   $80
        brk
        brk
        brk
        brk
        .byte   $80
        sbc     ($72),y
        .byte   $80
        .byte   $73
        .byte   $04
        .byte   $80
        sbc     $8002,y
        beq     L5928
        .byte   $80
        brk
        brk
        brk
        brk
        .byte   $80
        .byte   $7A
        .byte   $34
        .byte   $03
        .byte   $80
        .byte   $07
        bmi     L5873
        brk
        brk
        .byte   $7F
        .byte   $03
        .byte   $80
        sbc     ($42),y
        .byte   $80
        .byte   $0B
        brk
        brk
        .byte   $80
        clc
        .byte   $63
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        ora     $8063,y
        .byte   $73
        .byte   $04
        .byte   $80
        sbc     $8002,y
L5910:  clc
        .byte   $73
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        ora     $8073,y
        .byte   $73
        .byte   $04
        .byte   $80
        sbc     $8002,y
        clc
        .byte   $43
        .byte   $80
        brk
        brk
        .byte   $7F
        .byte   $09
L5928:  .byte   $80
        ora     $8043,y
        .byte   $0B
        brk
        brk
        .byte   $80
        rol     $63
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        .byte   $27
        .byte   $63
        .byte   $80
L593B:  .byte   $73
        .byte   $04
        .byte   $80
        sbc     $8002,y
        rol     $73
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        .byte   $27
        .byte   $73
        .byte   $80
        .byte   $73
        .byte   $04
        .byte   $80
        sbc     $8002,y
        rol     $43
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        .byte   $27
        .byte   $43
        .byte   $80
        .byte   $0B
        brk
        brk
        .byte   $80
        beq     L59C5
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        sbc     ($62),y
        .byte   $80
        .byte   $73
        .byte   $04
        .byte   $80
        sbc     $8002,y
        beq     L59E6
        .byte   $80
        brk
        brk
        .byte   $80
        ror     $8154,x
        ora     $FC
        ora     $80
        brk
        brk
        .byte   $80
        sbc     ($72),y
        .byte   $80
        .byte   $73
        .byte   $04
        .byte   $80
        sbc     $8002,y
        beq     L59CF
        .byte   $80
        brk
        brk
        brk
        .byte   $80
        sta     $54
        .byte   $FA
        ora     ($01,x)
        ora     $01
        .byte   $80
        brk
        brk
        brk
        .byte   $80
        sbc     ($42),y
        .byte   $80
        .byte   $0B
        brk
        brk
        .byte   $80
        and     ($63),y
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        .byte   $32
        .byte   $63
        .byte   $80
        .byte   $73
        .byte   $04
        .byte   $80
        sbc     $8002,y
        and     ($73),y
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        .byte   $32
        .byte   $73
        .byte   $80
        .byte   $73
        .byte   $04
        .byte   $80
        .byte   $F9
L59C5:  .byte   $02
        .byte   $80
        and     ($43),y
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
L59CF:  .byte   $32
        .byte   $43
        .byte   $80
        .byte   $0B
        brk
        brk
        .byte   $80
        .byte   $37
        .byte   $63
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        sec
        .byte   $63
        .byte   $80
        .byte   $73
        .byte   $04
        .byte   $80
        .byte   $F9
        .byte   $02
L59E6:  .byte   $80
        .byte   $37
        .byte   $73
        .byte   $80
        brk
        brk
        brk
        brk
        .byte   $80
        dey
        .byte   $54
        ora     ($F6,x)
        asl     $04
        .byte   $80
        brk
        brk
        brk
        .byte   $80
        sec
        .byte   $73
        .byte   $80
        .byte   $73
        .byte   $04
        .byte   $80
        sbc     $8002,y
        .byte   $37
        .byte   $43
        .byte   $80
        brk
        brk
        brk
        brk
        .byte   $80
        txa
        .byte   $54
        ora     ($FB,x)
        sbc     $FC09,x
        .byte   $80
        brk
        brk
        .byte   $80
        sec
        .byte   $43
        .byte   $80
        .byte   $0B
        brk
        brk
        .byte   $80
        beq     L5A81
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        sbc     ($62),y
        .byte   $80
        .byte   $73
        .byte   $04
        .byte   $80
        sbc     $8002,y
        beq     L5AA2
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        sbc     ($72),y
        .byte   $80
        .byte   $73
        .byte   $04
        .byte   $80
        sbc     $8002,y
        beq     L5A83
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        sbc     ($42),y
        .byte   $80
        .byte   $0B
        brk
        brk
        .byte   $80
        rti

        .byte   $63
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        eor     ($63,x)
        .byte   $80
        .byte   $73
        .byte   $04
        .byte   $80
        sbc     $8002,y
        rti

        .byte   $73
        .byte   $80
        sta     $8024
        brk
        brk
        .byte   $7F
        .byte   $07
        .byte   $80
        sta     $8024
        eor     ($73,x)
        .byte   $80
        .byte   $73
        .byte   $04
        .byte   $80
        sbc     $8002,y
        rti

        .byte   $43
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        eor     ($43,x)
        .byte   $80
L5A81:  .byte   $0B
        brk
L5A83:  brk
        .byte   $80
        lsr     $63
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        .byte   $47
        .byte   $63
        .byte   $80
        .byte   $73
        .byte   $04
        .byte   $80
        sbc     $8002,y
        lsr     $73
        .byte   $80
        stx     $8014
        brk
        brk
        .byte   $7F
        .byte   $07
        .byte   $80
        .byte   $8E
L5AA2:  .byte   $14
        .byte   $80
        .byte   $47
        .byte   $73
        .byte   $80
        .byte   $73
        .byte   $04
        .byte   $80
        sbc     $8002,y
        lsr     $43
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        .byte   $47
        .byte   $43
        .byte   $80
        .byte   $0B
        brk
        brk
        .byte   $80
        beq     L5B20
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        sbc     ($62),y
        .byte   $80
        .byte   $73
        .byte   $04
        .byte   $80
        sbc     $8002,y
        beq     L5B41
        .byte   $80
        sta     $8014
        brk
        brk
        .byte   $7F
        .byte   $07
        .byte   $80
        sta     $8014
        sbc     ($72),y
        .byte   $80
        .byte   $73
        .byte   $04
        .byte   $80
        sbc     $8002,y
        beq     L5B28
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        sbc     ($42),y
        .byte   $80
        .byte   $0B
        brk
        brk
        .byte   $80
        .byte   $4F
        .byte   $63
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        bvc     L5B60
        .byte   $80
        .byte   $73
        .byte   $04
        .byte   $80
        sbc     $8002,y
        .byte   $4F
        .byte   $73
        .byte   $80
        stx     $8034
        brk
        brk
        .byte   $7F
        .byte   $07
        .byte   $80
        stx     $8034
        bvc     L5B87
        .byte   $80
        .byte   $73
        .byte   $04
        .byte   $80
        sbc     $8002,y
        .byte   $4F
        .byte   $43
        .byte   $80
        brk
        brk
L5B20:  .byte   $7F
        ora     #$80
        bvc     L5B68
        .byte   $80
        .byte   $0B
        brk
L5B28:  brk
        .byte   $80
        adc     ($63,x)
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        .byte   $62
        .byte   $63
        .byte   $80
        .byte   $73
        .byte   $04
        .byte   $80
        sbc     $8002,y
        adc     ($73,x)
        .byte   $80
        sta     $8034
L5B41:  brk
        brk
        .byte   $7F
        .byte   $07
        .byte   $80
        sta     $8034
        .byte   $62
        .byte   $73
        .byte   $80
        .byte   $73
        .byte   $04
        .byte   $80
        sbc     $8002,y
        adc     ($43,x)
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        .byte   $62
        .byte   $43
        .byte   $80
        .byte   $0B
        brk
        brk
L5B60:  .byte   $80
        beq     L5BC5
        .byte   $80
        brk
        brk
        .byte   $7F
        .byte   $09
L5B68:  .byte   $80
        sbc     ($62),y
        .byte   $80
        .byte   $73
        .byte   $04
        .byte   $80
        sbc     $8002,y
        beq     L5BE6
        .byte   $80
        sta     $8024
        brk
        brk
        .byte   $7F
        .byte   $07
        .byte   $80
        sta     $8024
        sbc     ($72),y
        .byte   $80
        .byte   $73
        .byte   $04
        .byte   $80
        .byte   $F9
L5B87:  .byte   $02
        .byte   $80
        beq     L5BCD
        .byte   $80
        brk
        brk
        .byte   $7F
        .byte   $04
        .byte   $80
        .byte   $8F
        .byte   $14
        .byte   $80
        brk
        brk
        .byte   $80
        bcc     L5BBD
        .byte   $80
        brk
        brk
        .byte   $80
        sta     ($04),y
        .byte   $80
        sbc     ($42),y
        .byte   $80
        .byte   $0B
        brk
        brk
        .byte   $80
        .byte   $74
        .byte   $63
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        adc     $63,x
        .byte   $80
        .byte   $73
        .byte   $04
        .byte   $80
        sbc     $8002,y
        .byte   $74
        .byte   $73
        .byte   $80
        .byte   $8E
        .byte   $14
L5BBD:  .byte   $80
        brk
        brk
        .byte   $7F
        .byte   $07
        .byte   $80
        .byte   $8E
        .byte   $14
L5BC5:  .byte   $80
        adc     $73,x
        .byte   $80
        .byte   $73
        .byte   $04
        .byte   $80
        .byte   $F9
L5BCD:  .byte   $02
        .byte   $80
        .byte   $74
        .byte   $43
        .byte   $80
        sta     ($04),y
        .byte   $80
        .byte   $74
        .byte   $14
        .byte   $80
        brk
        brk
        brk
        .byte   $80
        sta     ($04),y
        .byte   $80
        .byte   $92
        .byte   $14
        .byte   $80
        .byte   $93
        bit     $01
        .byte   $80
L5BE6:  brk
        brk
        .byte   $80
        bcc     L5C1F
        .byte   $80
        adc     $43,x
        .byte   $80
        .byte   $0B
        brk
        brk
        .byte   $80
        .byte   $7C
        .byte   $63
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        adc     $8063,x
        .byte   $73
        .byte   $04
        .byte   $80
        sbc     $8002,y
        .byte   $7C
        .byte   $73
        .byte   $80
        sta     $8014
        brk
        brk
        .byte   $7F
        .byte   $07
        .byte   $80
        sta     $8014
        adc     $8073,x
        .byte   $73
        .byte   $04
        .byte   $80
        sbc     $8002,y
        .byte   $7C
        .byte   $43
        .byte   $80
        .byte   $7A
L5C1F:  .byte   $14
        ora     ($FE,x)
        .byte   $80
        brk
        brk
        .byte   $80
        sta     $14,x
        ora     ($80,x)
        .byte   $7C
        bit     $80
        .byte   $97
        .byte   $34
        .byte   $DF
        .byte   $22
        .byte   $80
        adc     $8043,x
        .byte   $0B
        brk
        brk
        .byte   $80
        .byte   $7F
        .byte   $03
        ora     ($7F,x)
        ora     #$01
        .byte   $80
        .byte   $73
        .byte   $04
        .byte   $80
        sbc     $8002,y
L5C46:  .byte   $7F
        .byte   $03
        ora     ($7F,x)
        ora     #$01
        .byte   $80
        .byte   $73
        .byte   $04
        .byte   $80
        sbc     $8002,y
        .byte   $7F
        .byte   $03
        ora     ($7F,x)
        ora     #$01
        .byte   $80
        .byte   $0B
        brk
        brk
        .byte   $80
        sta     $0104,y
        .byte   $7F
        ora     #$01
        cld
        .byte   $80
        sbc     $8002,y
        sta     $0104,y
        .byte   $7F
        ora     #$01
        cld
        .byte   $80
        sbc     $8002,y
        sta     $0104,y
        .byte   $7F
        ora     #$01
        .byte   $80
        .byte   $0B
        brk
        .byte   $7F
        ora     $7380
        .byte   $04
        .byte   $80
        sbc     $8002,y
        .byte   $0B
        brk
        .byte   $7F
        .byte   $0B
        .byte   $80
        .byte   $73
        .byte   $04
        .byte   $80
        sbc     $8002,y
        .byte   $0B
        brk
        .byte   $7F
        ora     $7380,y
        .byte   $04
        .byte   $80
        sbc     $8002,y
        .byte   $0B
        brk
        .byte   $7F
        .byte   $0B
        .byte   $80
        .byte   $73
        .byte   $04
        .byte   $80
        sbc     $8002,y
        .byte   $0B
        brk
        .byte   $7F
        ora     $7380,y
        .byte   $04
        .byte   $80
        sbc     $8002,y
        .byte   $0B
L5CB3:  brk
        .byte   $7F
        .byte   $0B
        .byte   $80
        .byte   $73
        .byte   $04
        .byte   $80
        .byte   $F9
L5CBB:  .byte   $02
        .byte   $80
        .byte   $0B
        brk
        .byte   $7F
        .byte   $0C
        .byte   $80
        .byte   $92
        bvs     L5C46
        .byte   $03
        .byte   $FF
        .byte   $02
        sbc     $0201,x
        sbc     $FC04,x
        ora     $FC
        .byte   $02
        sbc     $FC04,x
        .byte   $04
        .byte   $FC
        ora     ($05,x)
        brk
        .byte   $FA
        ora     ($01,x)
        .byte   $FF
        ora     (L00FF,x)
        .byte   $02
        sbc     $FC05,x
        .byte   $02
        sbc     $0201,x
        sbc     $FC04,x
        ora     ($06,x)
        sta     ($04,x)
        .byte   $F5
L5CEF:  .byte   $0C
        sbc     $0201,x
        sbc     $0C,x
        .byte   $F4
        ora     $0CF2
        sbc     $0C,x
L5CFB:  .byte   $F4
        .byte   $0C
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     $80
        .byte   $9E
        bvs     L5CFB
        .byte   $0B
        sbc     $0C,x
        sbc     $0D,x
        .byte   $F2
        .byte   $0C
        sbc     $0201,x
        sbc     $0C,x
        .byte   $FC
        ora     ($FE,x)
        .byte   $04
        .byte   $04
        ora     ($F3,x)
        .byte   $02
L5D1A:  .byte   $FA
        bpl     L5D1E
        .byte   $80
L5D1E:  brk
        brk
        .byte   $7F
        .byte   $07
L5D22:  .byte   $80
        lda     $30
        ora     ($01,x)
        .byte   $80
        brk
        bmi     L5D2B
L5D2B:  brk
        .byte   $80
        brk
        brk
        .byte   $80
        brk
        bvc     L5CB3
        lda     #$50
        sta     ($03,x)
        .byte   $80
L5D38:  brk
        bvc     L5CBB
        brk
        brk
        .byte   $7F
        .byte   $04
        .byte   $80
L5D40:  .byte   $A3
        bvs     L5D44
        .byte   $F0
L5D44:  ora     $FC
        asl     $FB01
        sed
        .byte   $02
        .byte   $FA
        .byte   $0C
        sed
        .byte   $FC
        .byte   $80
        brk
        brk
        brk
        brk
        .byte   $80
        .byte   $A5
L5D56:  brk
        ora     ($01,x)
        .byte   $80
        brk
        brk
        .byte   $7F
        .byte   $03
        .byte   $80
        lda     $8130
        ora     $80
        brk
        brk
        .byte   $80
L5D67:  ldx     $50,y
        sta     ($04,x)
        .byte   $80
        brk
        bvc     L5CEF
        lda     $40
        ora     ($01,x)
        .byte   $80
        brk
        rti

        brk
        brk
        .byte   $80
        brk
L5D7A:  brk
        .byte   $80
        sty     $70,x
        ora     ($0A,x)
        sbc     $05,x
        .byte   $FC
        asl     a
        sed
        .byte   $FC
        ora     ($0C,x)
        .byte   $80
        brk
        brk
        .byte   $7F
L5D8C:  .byte   $03
        .byte   $80
        lda     $8100
        ora     $80
L5D93:  brk
        brk
        .byte   $80
        .byte   $BB
        bmi     L5D1A
L5D99:  ora     $80
        brk
        brk
        .byte   $80
        .byte   $C3
        bvc     L5D22
        ora     $80
        .byte   $AD
L5DA4:  rti

        sta     ($05,x)
        .byte   $80
        brk
        brk
        brk
        .byte   $80
        .byte   $9E
        bvs     L5DA4
        ora     ($01,x)
        asl     a
        sbc     $0C,x
        .byte   $80
        brk
        .byte   $10
L5DB7:  .byte   $80
        lda     #$10
        sta     ($03,x)
        .byte   $80
        brk
        bpl     L5D40
        brk
        brk
        .byte   $80
        .byte   $BB
        brk
        sta     ($05,x)
        .byte   $80
        brk
        brk
        .byte   $80
        cmp     #$30
L5DCD:  sta     ($05,x)
        .byte   $80
        brk
        brk
        .byte   $80
L5DD3:  brk
        bvc     L5D56
        .byte   $D4
        bvc     L5DDA
        .byte   $01
L5DDA:  .byte   $80
        brk
        bvc     L5DDE
L5DDE:  .byte   $80
        .byte   $BB
        rti

        sta     ($05,x)
        .byte   $80
L5DE4:  brk
        bpl     L5D67
        lda     #$10
        sta     ($03,x)
        .byte   $80
        .byte   $9E
        bvs     L5DE4
        ora     #$01
L5DF1:  .byte   $80
        ldx     $10,y
        sta     ($04,x)
        .byte   $80
        brk
        bpl     L5D7A
        brk
        brk
        .byte   $80
        cmp     #$00
        sta     ($05,x)
        .byte   $80
        brk
        brk
        .byte   $80
        .byte   $D7
        bmi     L5E09
        .byte   $80
L5E09:  brk
        bmi     L5D8C
        cmp     $0130,y
        .byte   $80
        brk
        bmi     L5D93
        brk
        brk
        .byte   $80
        brk
        bvc     L5D99
        sbc     ($50,x)
        ora     ($01,x)
        .byte   $80
        brk
        bvc     L5E21
L5E21:  .byte   $80
        cmp     #$40
        sta     ($05,x)
        .byte   $80
        ldx     $10,y
        sta     ($03,x)
        .byte   $2B
        .byte   $80
        .byte   $9C
        bvs     L5E31
        .byte   $06
L5E31:  ora     ($80,x)
        .byte   $C3
        bpl     L5DB7
        ora     $80
        brk
        brk
        .byte   $80
        .byte   $D7
        brk
        ora     ($80,x)
        brk
        brk
        .byte   $80
        cmp     $0100,y
        .byte   $80
        brk
        brk
        brk
        .byte   $80
        brk
        bmi     L5DCD
        sbc     $30
        .byte   $80
        brk
        bmi     L5DD3
        inc     $30
        ora     ($80,x)
        brk
        bmi     L5DDA
        brk
        brk
        .byte   $7F
        asl     $80
        .byte   $D7
        rti

        ora     ($80,x)
        brk
        rti

        .byte   $80
        cmp     $0140,y
        .byte   $80
        brk
        rti

        .byte   $80
        .byte   $C3
        bpl     L5DF1
        .byte   $04
        .byte   $80
        .byte   $A3
        bvs     L5E76
        .byte   $4E
L5E76:  .byte   $A7
        .byte   $5A
        .byte   $80
        .byte   $D4
        bpl     L5E7D
        .byte   $01
L5E7D:  .byte   $80
        brk
        bpl     L5E81
L5E81:  .byte   $80
        brk
        brk
        brk
        .byte   $80
        sbc     $00
        .byte   $80
        brk
        brk
        .byte   $80
        inc     $00
        ora     ($80,x)
        brk
        brk
        .byte   $80
        .byte   $43
        .byte   $74
        eor     $0481,y
        ldx     #$05
        lsr     $04,x
        .byte   $A3
        ora     ($5D,x)
        ora     ($80,x)
        brk
        brk
        .byte   $80
        sbc     $40
        .byte   $80
        brk
        rti

        .byte   $80
        inc     $40
        ora     ($80,x)
        brk
        rti

        .byte   $80
        brk
        brk
        .byte   $80
        .byte   $D4
        bpl     L5EB8
        .byte   $01
L5EB8:  .byte   $80
        .byte   $97
        bvs     L5EBE
        .byte   $FA
        .byte   $01
L5EBE:  ora     ($0A,x)
        .byte   $80
        sbc     ($10,x)
        ora     ($01,x)
        .byte   $80
        lda     $40
        ora     ($01,x)
        .byte   $80
        brk
        rti

        brk
        brk
        .byte   $80
        brk
        brk
        .byte   $80
        brk
        bvs     L5ED6
L5ED6:  .byte   $80
        ldy     $74
        sta     ($06,x)
        .byte   $AB
L5EDC:  lsr     $81,x
        ora     $80
        brk
        brk
        .byte   $80
        brk
        rts

        .byte   $80
        lda     #$60
        sta     ($03,x)
        .byte   $80
        brk
        rts

        .byte   $80
L5EEE:  sbc     ($10,x)
        ora     ($01,x)
        .byte   $80
        .byte   $9F
        bvs     L5EEE
        .byte   $FC
        ora     $06
        sbc     $80,x
        brk
        brk
        brk
        brk
        .byte   $80
        lda     $8140
        ora     $80
        brk
        brk
        .byte   $80
        brk
        bvs     L5F8A
        .byte   $0F
        .byte   $80
        brk
        brk
        .byte   $80
        .byte   $B6
L5F11:  rts

        sta     ($04,x)
        .byte   $80
        brk
        rts

        .byte   $80
        brk
        brk
        brk
        brk
        .byte   $80
        sty     $70,x
        .byte   $0C
        sed
        .byte   $80
        rol     $0171,x
        .byte   $80
        brk
        brk
        .byte   $7F
        .byte   $03
        .byte   $80
        .byte   $BB
        rti

        sta     ($05,x)
        .byte   $80
        brk
        brk
        .byte   $80
        brk
        bvs     L5FB5
        bpl     L5EB8
        .byte   $C3
        rts

        sta     ($05,x)
        .byte   $80
        brk
        brk
        .byte   $7F
        .byte   $03
        .byte   $80
        .byte   $5C
        adc     ($01),y
        .byte   $80
        tya
        bvs     L5F50
        .byte   $80
        brk
        brk
        .byte   $7F
L5F4D:  .byte   $03
        .byte   $80
        .byte   $C9
L5F50:  rti

        sta     ($05,x)
        .byte   $80
        brk
        brk
        .byte   $80
        brk
        bvs     L5FD9
        bpl     L5EDC
        brk
        rts

        .byte   $80
        .byte   $D4
        rts

        .byte   $01
L5F62:  ora     ($80,x)
        brk
        rts

        brk
        .byte   $80
        brk
L5F69:  brk
        .byte   $7F
        .byte   $03
L5F6C:  .byte   $80
        .byte   $9F
        bvs     L5F69
        .byte   $03
        sbc     $3F80,y
        adc     ($80),y
        brk
        brk
        brk
        brk
        .byte   $80
        .byte   $D7
        rti

        ora     ($80,x)
        brk
L5F80:  rti

        .byte   $80
        cmp     $0140,y
        .byte   $80
        brk
        rti

        .byte   $80
        brk
L5F8A:  brk
        .byte   $80
        brk
        bvs     L600E
        bpl     L5F11
        brk
        rts

        .byte   $80
        sbc     ($60,x)
        ora     ($01,x)
        .byte   $80
        brk
        rts

        brk
        .byte   $80
        brk
        brk
        brk
        brk
        .byte   $80
        .byte   $5C
        adc     ($80),y
        .byte   $93
        bvs     L5FB0
        .byte   $80
        rol     $8071,x
        .byte   $93
        bvs     L5FB7
        .byte   $80
L5FB0:  brk
        brk
        brk
        brk
        .byte   $80
L5FB5:  brk
        rti

L5FB7:  .byte   $80
        sbc     $40
        .byte   $80
        brk
        rti

        .byte   $80
        inc     $40
        ora     ($80,x)
        brk
        rti

        .byte   $80
        brk
        brk
        .byte   $80
        brk
        bvs     L604A
        bpl     L5F4D
        brk
L5FCE:  brk
        .byte   $7F
        php
        .byte   $80
        .byte   $9B
        bvs     L5FCE
        .byte   $80
        eor     $8071,x
L5FD9:  sty     $70,x
        .byte   $80
        .byte   $3F
        adc     ($80),y
        .byte   $9F
        bvs     L5F62
        brk
        brk
        .byte   $7F
        ora     #$80
        brk
        bvs     L6069
        bpl     L5F6C
        brk
        brk
        .byte   $80
        lda     $30
        ora     ($01,x)
        .byte   $80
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
