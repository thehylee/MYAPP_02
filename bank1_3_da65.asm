; da65 V2.19 - Git 2fa92f9
; Created:    2026-12-25 03:03:16
; Input file: rom\bank1_3.bin
; Page:       1


        .setcpu "6502"

L0029           := $0029
L2013           := $2013
L4153           := $4153
L4220           := $4220
L4241           := $4241
L4252           := $4252
L4544           := $4544
L454A           := $454A
L454D           := $454D
L4647           := $4647
L4C4E           := $4C4E
L4D44           := $4D44
L4D4A           := $4D4A
L564C           := $564C
LF0F1           := $F0F1
        .byte   $3A
        ora     #$3A
        ora     #$38
        sty     $3A
        .byte   $14
        .byte   $3B
        .byte   $14
        eor     ($09,x)
        .byte   $44
        ora     #$82
        .byte   $0F
        lsr     $14
        .byte   $44
        .byte   $14
        .byte   $42
        .byte   $14
        eor     ($14,x)
        .byte   $42
        .byte   $14
        .byte   $3F
        .byte   $14
        rol     $3B14,x
        .byte   $14
        .byte   $3A
        .byte   $13
        .byte   $3B
        .byte   $13
        rol     $3813,x
        .byte   $13
        .byte   $3A
        .byte   $13
        brk
        .byte   $44
        rol     $09,x
        rol     $03,x
        brk
        brk
        .byte   $80
        .byte   $14
        rol     $0D82
        .byte   $27
        .byte   $13
        rol     a
        sty     $2E
        .byte   $04
        bit     $2E03
        sty     $2C
        .byte   $04
        .byte   $27
        .byte   $13
        rol     a
        sty     $2E
        .byte   $04
        bit     $2E03
        sty     $2C
        .byte   $04
        .byte   $27
        .byte   $13
        rol     a
        sty     $2E
        .byte   $04
        .byte   $2F
        .byte   $13
        rol     $3284
        .byte   $04
        .byte   $2F
        sty     $2E
        .byte   $14
        rol     a
        .byte   $14
        .byte   $27
        .byte   $14
        rol     $84
        .byte   $27
        .byte   $14
        rol     a
        .byte   $14
        rol     $2F14
        sty     $32
        .byte   $14
        .byte   $33
        sty     $35
        .byte   $14
        .byte   $82
        .byte   $0F
        .byte   $27
        .byte   $13
        and     #$13
        rol     a
        .byte   $13
        bit     $3613
        .byte   $13
        .byte   $33
        .byte   $13
        .byte   $32
        .byte   $13
        rol     $2713
        .byte   $13
        brk
        .byte   $44
        rol     $2E09
        .byte   $03
        brk
        brk
        .byte   $80
        .byte   $14
        rol     $0D82
        .byte   $3F
        .byte   $14
        .byte   $3F
        .byte   $14
        .byte   $3F
        .byte   $14
        .byte   $3F
        .byte   $14
        .byte   $3B
        .byte   $14
        rol     $3E14,x
        .byte   $14
        .byte   $3B
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3A
        .byte   $14
        sec
        .byte   $14
        sec
        .byte   $14
        and     $14,x
        and     $14,x
        .byte   $33
        .byte   $14
        .byte   $33
        .byte   $14
        .byte   $3F
        .byte   $14
        .byte   $3F
        .byte   $14
        rol     $3E14,x
        .byte   $14
        .byte   $3B
        .byte   $14
        .byte   $3B
        .byte   $14
        .byte   $3A
        sty     $3B
        .byte   $14
        .byte   $3A
        .byte   $14
        sec
        .byte   $14
        rol     $84,x
        sec
        .byte   $14
        and     $14,x
        .byte   $32
        .byte   $14
        .byte   $33
        .byte   $14
        .byte   $3F
        .byte   $13
        .byte   $3A
        .byte   $14
        .byte   $3B
        .byte   $14
        rol     $3813,x
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3B
        .byte   $14
        .byte   $3A
        .byte   $14
        sec
        .byte   $14
        rol     $14,x
        sec
        .byte   $14
        rol     $14,x
        and     $14,x
        .byte   $33
        .byte   $14
        .byte   $33
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3A
        .byte   $14
        sec
        .byte   $14
        sec
        .byte   $14
        .byte   $3B
        .byte   $14
        rol     $3F14,x
        .byte   $03
        brk
        brk
        .byte   $80
        .byte   $14
        rol     $0D82
        brk
        ora     ($00,x)
        ora     ($00,x)
        ora     ($36,x)
        sty     $38
        .byte   $14
        rol     $14,x
        and     $14,x
        .byte   $33
        .byte   $14
        and     $14,x
        and     ($14),y
        rol     $8214
        asl     a
        rol     $02,x
        sec
        .byte   $02
        rol     $03,x
        and     $03,x
        .byte   $33
        .byte   $14
        .byte   $33
        .byte   $14
        .byte   $32
        .byte   $14
        .byte   $32
        .byte   $14
        .byte   $82
        ora     $142E
        rol     $3614
        .byte   $14
        rol     $14,x
        and     $14,x
        and     $14,x
        rol     $14,x
        .byte   $3A
        .byte   $14
        rol     $03,x
        brk
        brk
        .byte   $80
        .byte   $14
        rol     $068E
        .byte   $27
        .byte   $13
        and     $2E84
        .byte   $14
        rol     a
        .byte   $04
        .byte   $2F
        .byte   $03
        bit     $8F14
        brk
        rol     a
        .byte   $14
        rol     a
        .byte   $14
        bit     $2C14
        .byte   $14
        .byte   $2F
        .byte   $14
        rol     $2C14
        .byte   $14
        and     #$14
        .byte   $27
        .byte   $03
        brk
        brk
        .byte   $82
        ora     $80
        cpy     #$26
        stx     a:$08
        ora     ($8F,x)
        brk
L7169:  stx     $4102
        .byte   $02
        and     $3F02,x
        .byte   $02
        .byte   $3C
        .byte   $02
        and     $3904,x
        .byte   $04
        .byte   $3A
        .byte   $04
        .byte   $3C
        .byte   $04
        and     $3A04,x
        .byte   $04
        .byte   $3C
        .byte   $04
        and     $3F04,x
        .byte   $02
        and     $4102,y
        .byte   $82
        eor     ($04,x)
        .byte   $3A
        .byte   $04
        .byte   $3C
        .byte   $04
        and     $3F04,x
        .byte   $42
        and     $3C04,x
        .byte   $04
        .byte   $3A
        .byte   $02
        and     $3A02,y
        .byte   $02
        .byte   $37
        .byte   $04
        and     $3A04,y
        .byte   $04
        .byte   $3C
        .byte   $04
        .byte   $8F
        brk
        stx     $4602
        .byte   $02
        lsr     $14
        lsr     $14
        eor     $14
        lsr     $14
        pha
        .byte   $43
        eor     $04
        eor     ($02,x)
        eor     #$03
        lsr     $03
        and     $3F03,x
        .byte   $03
        eor     ($42,x)
        brk
        .byte   $03
        lsr     $43
        pha
        .byte   $14
        eor     #$14
        pha
        .byte   $14
        lsr     $14
        eor     ($14,x)
        .byte   $3F
        .byte   $43
        .byte   $42
        .byte   $04
        lsr     $03
        pha
        .byte   $04
        lsr     $14
        eor     ($43,x)
        .byte   $42
        .byte   $04
        eor     ($14,x)
        .byte   $3F
        .byte   $14
        .byte   $3C
        .byte   $14
        and     $3A14,x
        .byte   $42
        brk
        .byte   $04
        eor     ($04,x)
        .byte   $8F
        brk
        lsr     $43
        pha
        .byte   $14
        eor     #$14
        pha
        .byte   $14
        lsr     $14
        eor     ($14,x)
        .byte   $3F
        .byte   $43
        .byte   $42
        .byte   $04
        lsr     $03
        pha
        .byte   $04
        lsr     $14
        eor     ($43,x)
        .byte   $42
        .byte   $04
        eor     ($14,x)
        .byte   $3F
        .byte   $14
        .byte   $3C
        .byte   $14
        and     $3A14,x
        .byte   $42
        brk
        .byte   $03
        sta     L7169,y
        brk
        brk
        .byte   $82
        ora     $80
        cpy     #$26
        stx     a:$08
        ora     ($8F,x)
        brk
L7225:  stx     a:$08
        ora     ($8F,x)
        brk
        .byte   $3A
        .byte   $13
        .byte   $3A
        .byte   $13
        .byte   $3A
        .byte   $13
        .byte   $3A
        .byte   $13
        and     $13,x
        and     $13,x
        and     $13,x
        and     $13,x
        .byte   $3A
        .byte   $13
        .byte   $3A
        .byte   $13
        rol     $13,x
        rol     $13,x
        and     $13,x
        and     $13,x
        and     $13,x
        and     $13,x
        .byte   $3A
        .byte   $13
        .byte   $3A
        .byte   $13
        .byte   $3A
        .byte   $13
        .byte   $3A
        .byte   $13
        .byte   $33
        .byte   $13
        .byte   $33
        .byte   $13
        .byte   $33
        .byte   $13
        .byte   $33
        .byte   $13
        and     $13,x
        and     $13,x
        and     $13,x
        and     $13,x
        .byte   $3A
        .byte   $13
        .byte   $3A
        .byte   $13
        .byte   $3A
        .byte   $13
        .byte   $3A
        .byte   $13
        stx     a:$14
        ora     ($8F,x)
        brk
        sta     L7225,y
        brk
        brk
        .byte   $82
        ora     $80
        cpy     #$26
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        and     ($04,x)
        and     #$04
        .byte   $27
        .byte   $04
        and     #$04
        and     ($04,x)
        and     #$04
        .byte   $27
        .byte   $04
        and     #$04
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        .byte   $22
        .byte   $04
        rol     a
        .byte   $04
        .byte   $27
        .byte   $04
        rol     a
        .byte   $04
        and     ($04,x)
        and     #$04
        .byte   $27
        .byte   $04
        and     #$04
        and     ($04,x)
        and     #$04
        .byte   $27
        .byte   $04
        and     #$04
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        .byte   $22
        .byte   $04
        rol     a
        .byte   $04
        .byte   $27
        .byte   $04
        rol     a
        .byte   $04
        .byte   $22
        .byte   $04
        rol     a
        .byte   $04
        .byte   $27
        .byte   $04
        rol     a
        .byte   $04
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        and     ($04,x)
        and     #$04
        .byte   $27
        .byte   $04
        and     #$04
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
L72FB:  stx     $2204
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        and     ($04,x)
        and     #$04
        .byte   $27
        .byte   $04
        and     #$04
        and     ($04,x)
        and     #$04
        .byte   $27
        .byte   $04
        and     #$04
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        .byte   $22
        .byte   $04
        rol     a
        .byte   $04
        .byte   $27
        .byte   $04
        rol     a
        .byte   $04
        and     ($04,x)
        and     #$04
        .byte   $27
        .byte   $04
        and     #$04
        and     ($04,x)
        and     #$04
        .byte   $27
        .byte   $04
        and     #$04
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        .byte   $22
        .byte   $04
        rol     a
        .byte   $04
        .byte   $27
        .byte   $04
        rol     a
        .byte   $04
        .byte   $22
        .byte   $04
        rol     a
        .byte   $04
        .byte   $27
        .byte   $04
        rol     a
        .byte   $04
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        and     ($04,x)
        and     #$04
        .byte   $27
        .byte   $04
        and     #$04
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        .byte   $8F
        brk
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        .byte   $22
        .byte   $04
        rol     a
        .byte   $04
        .byte   $27
        .byte   $04
        rol     a
        .byte   $04
        .byte   $22
        .byte   $04
        rol     a
        .byte   $04
        .byte   $27
        .byte   $04
        rol     a
        .byte   $04
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        and     ($04,x)
        and     #$04
        .byte   $27
        .byte   $04
        and     #$04
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        sta     L72FB,y
        brk
        brk
        .byte   $80
        cpy     #$26
        .byte   $87
        sed
        .byte   $73
        stx     $06
        .byte   $74
        .byte   $9C
        brk
        .byte   $82
        brk
        txa
        .byte   $80
        stx     a:$08
        ora     ($8F,x)
        brk
L73D9:  stx     a:$10
        ora     ($8F,x)
        brk
        stx     a:$14
        .byte   $04
        ora     ($04,x)
        brk
        .byte   $04
        ora     ($04,x)
        brk
        .byte   $04
        ora     ($04,x)
        brk
        .byte   $04
        ora     ($04,x)
        .byte   $8F
        brk
        sta     L73D9,y
        brk
        brk
        .byte   $02
        bit     $02
        brk
        .byte   $02
        cpx     $02
        .byte   $FC
        .byte   $04
        sed
        .byte   $04
        .byte   $FC
        brk
        brk
        .byte   $02
        .byte   $80
        ora     ($02,x)
        .byte   $90
L740B:  .byte   $FF
        .byte   $02
        .byte   $D0
L740E:  .byte   $FF
        .byte   $02
        .byte   $F0
L7411:  .byte   $FF
        .byte   $02
        cpx     #$FF
        .byte   $02
        brk
        brk
        .byte   $02
        cpx     #$FF
        .byte   $02
        .byte   $F0
L741D:  .byte   $FF
        brk
        brk
        brk
        .byte   $82
        ora     $80
        cpy     #$26
        .byte   $3F
        .byte   $03
        and     $3A02,x
        .byte   $04
        and     $3B04,x
        .byte   $04
        .byte   $3A
        ora     #$38
        ora     #$36
        .byte   $03
        and     ($03),y
        .byte   $3A
        .byte   $04
        and     $3804,x
        .byte   $04
        .byte   $3A
        .byte   $04
        rol     $03,x
        and     ($03),y
        .byte   $33
        .byte   $03
        .byte   $33
        .byte   $04
        and     $04,x
        sec
        .byte   $04
        rol     $04,x
        and     $04,x
        .byte   $33
        .byte   $04
        and     ($03),y
        and     ($03),y
        and     ($03),y
        and     $3A03,x
        .byte   $04
        and     $3B04,x
        .byte   $04
        .byte   $3A
        ora     #$38
        ora     #$36
        .byte   $03
        and     ($03),y
        .byte   $3A
        .byte   $04
        and     $3804,x
        .byte   $04
        .byte   $3A
        .byte   $04
        rol     $03,x
        and     ($03),y
        .byte   $33
        .byte   $03
        .byte   $33
        .byte   $04
        and     $04,x
        sec
        .byte   $04
        rol     $04,x
        and     $04,x
        .byte   $33
        .byte   $04
        and     $3B03,x
        .byte   $03
        .byte   $3A
        ora     ($38,x)
        .byte   $03
        and     $04,x
        rol     $04,x
        sec
        .byte   $03
        and     $04,x
        rol     $04,x
        sec
        .byte   $03
        rol     $04,x
        and     $04,x
        .byte   $33
        .byte   $03
        .byte   $33
        .byte   $04
        .byte   $33
        .byte   $04
        sec
        .byte   $44
        rol     $09,x
        and     $04,x
        rol     $04,x
        sec
        .byte   $03
        and     $04,x
        rol     $04,x
        sec
        .byte   $03
        rol     $04,x
        and     $04,x
        .byte   $33
        .byte   $13
        .byte   $3F
        .byte   $03
        and     $9902,x
        rol     a
        .byte   $74
        brk
        brk
        .byte   $82
        .byte   $03
        .byte   $80
        cpy     #$26
        brk
        .byte   $42
L74C6:  stx     a:$03
        ora     ($8F,x)
        brk
        brk
        .byte   $04
        sec
        .byte   $04
        brk
        .byte   $04
        sec
        .byte   $04
        sec
        .byte   $03
        brk
        .byte   $03
        stx     a:$03
        ora     ($8F,x)
        brk
        brk
        .byte   $02
        and     $01,x
        .byte   $3B
        .byte   $12
        .byte   $3B
        .byte   $12
        .byte   $3B
        .byte   $12
        .byte   $3A
        .byte   $03
        and     $3D04,x
        .byte   $04
        .byte   $3B
        .byte   $12
        .byte   $3B
        .byte   $12
        .byte   $3B
        .byte   $12
        .byte   $3A
        .byte   $13
        brk
        .byte   $42
        sta     L74C6,y
        brk
        brk
        .byte   $82
        ora     $80
        cpy     #$26
        brk
        .byte   $42
L7504:  rol     a
        .byte   $13
        and     $13
        rol     a
        .byte   $13
        rol     a
        .byte   $13
        rol     a
        .byte   $13
        and     $13
        asl     $2213,x
        .byte   $13
        .byte   $23
        .byte   $13
        .byte   $23
        .byte   $13
        jsr     L2013
        .byte   $13
        and     $13
        and     $13
        and     $13
        brk
        .byte   $03
        rol     a
        .byte   $13
        and     $13
        rol     a
        .byte   $13
        rol     a
        .byte   $13
        rol     a
        .byte   $13
        and     $13
        asl     $2213,x
        .byte   $13
        .byte   $23
        .byte   $13
        .byte   $23
        .byte   $13
        bit     $13
        bit     $13
        and     $13
        and     $13
        .byte   $22
        ora     ($22,x)
        .byte   $13
        .byte   $22
        .byte   $04
        rol     $2204
        .byte   $13
        .byte   $22
        .byte   $04
        rol     $2204
        .byte   $13
        rol     $2204
        .byte   $04
        .byte   $27
        .byte   $13
        .byte   $27
        .byte   $13
        .byte   $22
        .byte   $44
        rol     $2209
        .byte   $04
        rol     $2204
        .byte   $03
        .byte   $22
        .byte   $04
        rol     $2204
        .byte   $13
        rol     $2204
        .byte   $04
        .byte   $27
        .byte   $13
        brk
        .byte   $42
        sta     L7504,y
        .byte   $80
        cpy     #$26
        .byte   $87
        sed
        .byte   $73
        stx     $06
        .byte   $74
        .byte   $9C
        brk
        .byte   $82
        brk
        txa
        .byte   $80
        brk
        .byte   $42
L7584:  stx     a:$03
        .byte   $04
        ora     ($04,x)
        brk
        .byte   $04
        ora     ($04,x)
        brk
        .byte   $04
        ora     ($04,x)
        brk
        .byte   $04
        ora     ($04,x)
        .byte   $8F
        brk
        brk
        .byte   $04
        ora     ($04,x)
        brk
        .byte   $04
        ora     ($04,x)
        ora     ($04,x)
        brk
        .byte   $43
        stx     $8E02
        .byte   $03
        brk
        .byte   $04
        ora     ($04,x)
        brk
        .byte   $04
        ora     ($04,x)
        brk
        .byte   $04
        ora     ($04,x)
        brk
        .byte   $04
        ora     ($04,x)
        .byte   $8F
        brk
        brk
        .byte   $04
        ora     ($04,x)
        brk
        .byte   $04
        ora     ($04,x)
        ora     ($04,x)
        brk
        .byte   $04
        brk
        .byte   $42
        .byte   $8F
        brk
        sta     L7584,y
        brk
        brk
        .byte   $80
        clv
        asl     $0D82,x
        stx     $4203
        .byte   $14
        .byte   $42
        ora     $0D42
        .byte   $42
        ora     $1742
        .byte   $42
        .byte   $17
        .byte   $42
        .byte   $17
        .byte   $8F
        brk
        .byte   $80
        and     #$1C
        .byte   $42
        .byte   $14
        .byte   $42
        ora     $0D42
        .byte   $42
        ora     $9A80
        ora     $1742,y
        .byte   $44
        .byte   $17
        lsr     $17
        .byte   $47
        .byte   $02
        brk
        brk
        .byte   $80
        clv
        asl     $0D82,x
        brk
        .byte   $02
        stx     $3E02
        .byte   $14
        rol     $3E0D,x
        ora     $0D3E
        rol     $3E17,x
        .byte   $17
        rol     $8F17,x
        brk
        .byte   $80
        and     #$1C
        rol     $3E14,x
        ora     $0D3E
        rol     $800D,x
        txs
        ora     $173E,y
        .byte   $3F
        .byte   $17
        and     $4717,x
        .byte   $02
        brk
        brk
        .byte   $80
        clv
        asl     $0D82,x
        brk
        ora     ($3A,x)
        .byte   $14
        .byte   $3A
        ora     $0D3A
        .byte   $3A
        ora     $173A
        sec
        .byte   $17
        rol     $17,x
        .byte   $80
        and     #$1C
        .byte   $32
        .byte   $14
        .byte   $2F
        ora     $0D2C
        rol     a
        ora     $9A80
        ora     $1728,y
        .byte   $27
        .byte   $17
        and     $17
        .byte   $23
        .byte   $02
        brk
        brk
        .byte   $4B
        lsr     $54
        jsr     L4C4E
        eor     ($20,x)
        .byte   $4B
        eor     $4D
        jsr     L4544
        .byte   $53
        jsr     L4647
        eor     $4520
        .byte   $44
        jsr     L4220
        eor     ($46,x)
        jsr     L4D4A
        .byte   $52
        jsr     L4252
        .byte   $44
        jsr     L4153
        .byte   $53
        jsr     L4D44
        .byte   $53
        jsr     L454A
        .byte   $53
        jsr     L564C
        .byte   $52
        jsr     L454D
        eor     ($20,x)
        eor     ($20,x)
        bvc     L76B8
        lsr     $20,x
        .byte   $47
        jsr     LF0F1
L769E:  .byte   $F0
L769F:  asl     a:$00,x
        brk
        brk
        brk
        brk
        brk
        brk
        rol     $F0F0
        beq     L769E
        .byte   $F0
L76AE:  beq     L76EE
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
L76B8:  lsr     $F0F0
        beq     L76AE
        .byte   $F0
L76BE:  .byte   $F0
L76BF:  lsr     a:$00,x
        brk
        brk
        brk
        brk
        brk
        brk
        ror     $F0F0
        beq     L76BE
        .byte   $F0
L76CE:  .byte   $F0
L76CF:  ror     a:$00,x
        brk
        brk
        brk
        brk
        brk
        brk
        asl     $F0F0,x
        beq     L76CE
        .byte   $F0
L76DE:  .byte   $F0
L76DF:  rol     a:$00
        brk
        brk
        brk
        brk
        brk
        brk
        rol     $F0F0,x
        beq     L76DE
        .byte   $F0
L76EE:  .byte   $F0
L76EF:  lsr     a:$00
        brk
        brk
        brk
        brk
        brk
        brk
        lsr     $F0F0,x
        beq     L76EE
        .byte   $F0
L76FE:  .byte   $F0
L76FF:  ror     a:$00
        brk
        brk
        brk
        brk
        brk
        brk
        ror     $F0F0,x
        beq     L76FE
        .byte   $F0
L770E:  beq     L772E
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        rol     $F0F0
L771B:  beq     L770E
        .byte   $F0
L771E:  .byte   $F0
L771F:  brk
L7720:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L771B
L772B:  beq     L771E
        .byte   $F0
L772E:  .byte   $F0
L772F:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L772B
L773B:  beq     L772E
        .byte   $F0
L773E:  .byte   $F0
L773F:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L773B
L774B:  beq     L773E
        .byte   $F0
L774E:  .byte   $F0
L774F:  asl     a:$00,x
        brk
        rol     a:$00
        brk
        brk
        brk
        beq     L774B
L775B:  beq     L774E
        .byte   $F0
L775E:  .byte   $F0
L775F:  brk
        brk
        rol     a:$00,x
        brk
        lsr     a:$5E
        brk
        beq     L775B
L776B:  beq     L775E
        .byte   $F0
L776E:  .byte   $F0
L776F:  brk
        brk
        brk
        brk
        brk
        ror     a:$00
        brk
        brk
        beq     L776B
        .byte   $F0
L777C:  sbc     ($F0),y
        beq     *+2
        brk
        brk
        ror     a:$00,x
        brk
        brk
        asl     $F000,x
        .byte   $F0
L778B:  beq     *-13
        .byte   $F0
L778E:  .byte   $F0
L778F:  brk
L7790:  rol     a:$00
        brk
        brk
        rol     a:$00,x
        brk
        beq     L778B
L779B:  beq     L778E
        .byte   $F0
L779E:  .byte   $F0
L779F:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L779B
L77AB:  beq     L779E
        .byte   $F0
L77AE:  .byte   $F0
L77AF:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L77AB
L77BB:  beq     L77AE
        .byte   $F0
L77BE:  .byte   $F0
L77BF:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L77BB
L77CB:  beq     L77BE
        .byte   $F0
L77CE:  .byte   $F0
L77CF:  brk
        brk
        brk
        brk
        asl     a:$2E,x
        brk
        brk
        brk
        beq     L77CB
L77DB:  beq     L77CE
        .byte   $F0
L77DE:  .byte   $F0
L77DF:  brk
        brk
        brk
        rol     $5E4E,x
        ror     a:$00
        brk
        beq     L77DB
L77EB:  beq     L77DE
        .byte   $F0
L77EE:  .byte   $F0
L77EF:  brk
        brk
        ror     a:$1E,x
        brk
        rol     a:$3E
        brk
        beq     L77EB
L77FB:  beq     L77EE
        .byte   $F0
L77FE:  .byte   $F0
L77FF:  brk
        lsr     a:$5E
        ror     a:$7E
        asl     a:$2E,x
        beq     L77FB
        beq     L77FE
        .byte   $F0
L780E:  .byte   $F0
L780F:  rol     a:$4E,x
        lsr     L7E6E,x
        asl     $2E00,x
        rol     $F0F0,x
L781B:  beq     L780E
        .byte   $F0
L781E:  .byte   $F0
L781F:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L781B
L782B:  beq     L781E
        .byte   $F0
L782E:  .byte   $F0
L782F:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L782B
L783B:  beq     L782E
        .byte   $F0
L783E:  .byte   $F0
L783F:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L783B
L784B:  beq     L783E
        .byte   $F0
L784E:  .byte   $F0
L784F:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L784B
L785B:  beq     L784E
        .byte   $F0
L785E:  .byte   $F0
L785F:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L785B
L786B:  beq     L785E
        .byte   $F0
L786E:  .byte   $F0
L786F:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        .byte   $23
        brk
        brk
        beq     L786B
L787B:  beq     L786E
        .byte   $F0
L787E:  .byte   $F0
L787F:  .byte   $3A
        and     a:$43,x
        bvs     L7902
        jsr     L0029
        brk
        beq     L787B
L788B:  beq     L787E
        .byte   $F0
L788E:  .byte   $F0
L788F:  .byte   $3C
        .byte   $3B
        jmp     L4241

        .byte   $7C
        .byte   $72
        and     $1E
        brk
        beq     L788B
L789B:  beq     L788E
        .byte   $F0
L789E:  .byte   $F0
L789F:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L789B
L78AB:  beq     L789E
        .byte   $F0
L78AE:  .byte   $F0
L78AF:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L78AB
L78BB:  beq     L78AE
        .byte   $F0
L78BE:  .byte   $F0
L78BF:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L78BB
        beq     L78BE
        .byte   $F0
L78CE:  .byte   $F0
L78CF:  asl     a:$00,x
        brk
        brk
        brk
        brk
        brk
        brk
        rol     $F0F0,x
        .byte   $F0
L78DC:  sbc     ($F0),y
        beq     L790E
        rol     a:$00,x
        brk
        brk
        brk
        brk
        lsr     $F07E,x
        .byte   $F0
L78EB:  beq     *-13
        .byte   $F0
L78EE:  .byte   $F0
L78EF:  lsr     $6E5E
        brk
        brk
        brk
        brk
        rol     $6E4E
        beq     L78EB
        .byte   $F0
L78FC:  sbc     ($F0),y
        beq     L797E
        .byte   $1E
        brk
L7902:  brk
        brk
        brk
        brk
        brk
        asl     $F03E,x
        beq     L78FC
        sbc     ($F0),y
L790E:  .byte   $F0
L790F:  rol     a:$00
        brk
        brk
        brk
        brk
        brk
        brk
        lsr     $F0F0,x
L791B:  beq     L790E
        .byte   $F0
L791E:  .byte   $F0
L791F:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L791B
L792B:  beq     L791E
        .byte   $F0
L792E:  beq     *+2
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L792B
L793B:  beq     L792E
        .byte   $F0
L793E:  .byte   $F0
L793F:  brk
L7940:  brk
        brk
        brk
        rol     a:$4E
        brk
        brk
        brk
        beq     L793B
L794B:  beq     L793E
        .byte   $F0
L794E:  .byte   $F0
L794F:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L794B
L795B:  beq     L794E
        .byte   $F0
L795E:  .byte   $F0
L795F:  brk
        brk
        ror     a:$00
        brk
        brk
        asl     a:$00,x
        beq     L795B
L796B:  beq     L795E
        .byte   $F0
L796E:  .byte   $F0
L796F:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L796B
L797B:  beq     L796E
        .byte   $F0
L797E:  .byte   $F0
L797F:  brk
        brk
        brk
        brk
        rol     a:$5E,x
        brk
        brk
        brk
        beq     L797B
L798B:  beq     L797E
        .byte   $F0
L798E:  .byte   $F0
L798F:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L798B
L799B:  beq     L798E
L799D:  .byte   $F0
L799E:  .byte   $F0
L799F:  brk
        brk
L79A1:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L799B
L79AB:  beq     L799E
        .byte   $F0
L79AE:  .byte   $F0
L79AF:  brk
        asl     a:$00,x
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L79AB
        .byte   $F0
L79BC:  sbc     ($F0),y
        beq     L79DE
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        rol     $F000
        .byte   $F0
L79CB:  beq     *-13
        .byte   $F0
L79CE:  .byte   $F0
L79CF:  brk
L79D0:  brk
        brk
        brk
        brk
        brk
        brk
        rol     a:$00
        beq     L79CB
L79DB:  beq     L79CE
        .byte   $F0
L79DE:  .byte   $F0
L79DF:  brk
        brk
        brk
        rol     a:$00,x
        rol     a:$00
        brk
        beq     L79DB
        beq     L79DE
        .byte   $F0
L79EE:  .byte   $F0
L79EF:  brk
        brk
        rol     a:$00,x
        brk
        brk
        brk
        brk
        lsr     $F0F0
        .byte   $F0
L79FC:  sbc     ($F0),y
        beq     *+2
        rol     a:$00,x
        brk
        brk
        brk
        brk
        lsr     $F000
        .byte   $F0
L7A0B:  beq     *-13
        beq     *-14
        rol     a:$00,x
        brk
        brk
        brk
        brk
        lsr     a:$00
        beq     L7A0B
        beq     L799D
        .byte   $92
        bvs     L79A1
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
        ora     ($FF,x)
        .byte   $02
        sbc     $FC05,x
        .byte   $02
        sbc     $0201,x
        sbc     $FC04,x
        ora     ($06,x)
        sta     ($04,x)
        sbc     $0C,x
        sbc     $0201,x
L7A4E:  sbc     $0C,x
        .byte   $F4
        ora     $0CF2
        sbc     $0C,x
        .byte   $F4
        .byte   $0C
        .byte   $80
        ora     #$50
        brk
        .byte   $80
L7A5D:  ldx     #$60
        .byte   $80
        ora     #$50
        brk
        brk
        .byte   $80
        .byte   $9E
        bvs     L7A5D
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
        .byte   $FA
        bpl     L7A80
        .byte   $80
L7A80:  lda     $00
        ora     ($01,x)
        .byte   $80
        brk
        brk
        brk
        brk
        .byte   $80
        ora     #$50
        .byte   $7F
        ora     $80
        ora     ($60,x)
        .byte   $80
        tay
        rts

        .byte   $80
        ora     ($60,x)
        .byte   $80
        brk
        .byte   $80
        .byte   $80
        lda     #$80
L7A9D:  sta     ($03,x)
        .byte   $80
        brk
        .byte   $80
        .byte   $80
        ora     #$50
L7AA5:  .byte   $7F
        .byte   $04
        .byte   $80
        .byte   $A3
        bvs     L7AAC
        .byte   $F0
L7AAC:  ora     $FC
        asl     $FB01
        sed
        .byte   $02
        .byte   $FA
        .byte   $0C
        sed
        .byte   $FC
        .byte   $80
        ora     #$50
        brk
        .byte   $80
        lda     $8100
        ora     $80
        ora     #$50
        .byte   $7F
        ora     $80
        .byte   $B3
        rts

        ora     ($01,x)
        .byte   $80
        ldx     $80,y
        sta     ($04,x)
        .byte   $80
        brk
L7AD1:  .byte   $80
        .byte   $80
        lda     $40
        ora     ($01,x)
        .byte   $80
        brk
        rti

        brk
        brk
        .byte   $80
        ora     #$50
        .byte   $80
        sty     $70,x
        ora     ($0A,x)
L7AE4:  sbc     $05,x
        .byte   $FC
        asl     a
        sed
        .byte   $FC
        ora     ($0C,x)
        .byte   $80
        ora     #$50
        brk
        brk
        .byte   $80
        .byte   $BB
        brk
        sta     ($05,x)
        .byte   $80
        ora     #$50
        .byte   $7F
        ora     $80
        ora     ($60,x)
        .byte   $80
        cmp     ($60,x)
        ora     ($80,x)
        .byte   $C3
        .byte   $80
        sta     ($05,x)
        .byte   $80
        .byte   $AD
L7B09:  rti

        sta     ($05,x)
        .byte   $80
        ora     #$50
        brk
        .byte   $80
        .byte   $9E
        bvs     L7B09
        ora     ($01,x)
        asl     a
        sbc     $0C,x
        .byte   $80
        brk
        bpl     L7A9D
        lda     #$10
        sta     ($03,x)
        .byte   $80
        brk
        .byte   $10
L7B24:  .byte   $80
        cmp     #$00
        sta     ($05,x)
        .byte   $80
        ora     #$50
        .byte   $80
        .byte   $CF
        bvc     L7B31
        .byte   $01
L7B31:  .byte   $80
        ora     #$50
        brk
        .byte   $80
        ora     ($60,x)
        .byte   $80
L7B39:  .byte   $D2
        rts

        ora     ($80,x)
        brk
        .byte   $80
        .byte   $80
        .byte   $D4
        .byte   $80
        ora     ($01,x)
        .byte   $80
        brk
        .byte   $80
        brk
        .byte   $80
        .byte   $BB
        rti

        sta     ($05,x)
        .byte   $80
L7B4E:  brk
        bpl     L7AD1
        lda     #$10
        sta     ($03,x)
        .byte   $80
        .byte   $9E
        bvs     L7B4E
        ora     #$01
        .byte   $80
        ldx     $10,y
        sta     ($04,x)
        .byte   $80
L7B61:  brk
        bpl     L7AE4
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
        .byte   $80
        ora     #$50
        .byte   $80
        .byte   $DB
        bvc     L7B79
        .byte   $01
L7B79:  .byte   $80
L7B7A:  ora     #$50
        brk
        .byte   $80
        .byte   $DE
L7B7F:  rts

        ora     ($01,x)
        .byte   $80
        brk
        .byte   $80
        .byte   $80
        sbc     ($80,x)
        ora     ($01,x)
        .byte   $80
        brk
        .byte   $80
        brk
        .byte   $80
        cmp     #$40
        sta     ($05,x)
        .byte   $80
        ldx     $10,y
        sta     ($03,x)
        .byte   $2B
        .byte   $80
        .byte   $9C
        bvs     L7B9E
        .byte   $06
L7B9E:  ora     ($80,x)
        .byte   $C3
        bpl     L7B24
        ora     $80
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
        inx
        bvc     L7B39
        ora     $80
        inc     $0160
        ora     ($80,x)
        ora     ($60,x)
        .byte   $80
        ora     ($30,x)
        .byte   $80
        sbc     ($30),y
        .byte   $80
        ora     ($30,x)
        brk
        .byte   $80
        ora     #$50
        .byte   $80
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
        bpl     L7B61
        .byte   $04
        .byte   $80
        .byte   $A3
        bvs     L7BE6
        .byte   $4E
L7BE6:  .byte   $A7
        .byte   $5A
        .byte   $80
        .byte   $D4
        bpl     L7BED
        .byte   $01
L7BED:  .byte   $80
        brk
        .byte   $10
L7BF0:  brk
L7BF1:  .byte   $80
        ora     #$50
        brk
        .byte   $80
        .byte   $F4
        bvc     L7B7A
        ora     $80
        .byte   $FA
        bmi     L7B7F
        .byte   $04
        .byte   $80
        .byte   $FF
        rts

        ora     ($01,x)
        .byte   $80
        .byte   $02
        and     ($81),y
        .byte   $03
        .byte   $80
        ora     #$50
        .byte   $80
        brk
        rti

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
        ora     #$50
        .byte   $80
        .byte   $D4
        bpl     L7C24
        .byte   $01
L7C24:  .byte   $80
        .byte   $97
        bvs     L7C2A
        .byte   $FA
        .byte   $01
L7C2A:  ora     ($0A,x)
        .byte   $80
        sbc     ($10,x)
        ora     ($01,x)
        .byte   $80
        brk
        bpl     L7C35
L7C35:  .byte   $80
        ora     #$50
        .byte   $80
        asl     $51
        sta     ($06,x)
        .byte   $80
        ora     $8131
        .byte   $03
        .byte   $80
        ora     ($61),y
        ora     ($01,x)
        .byte   $80
        .byte   $14
        and     ($81),y
        .byte   $04
        .byte   $80
        ora     $8051,y
        ora     #$50
        brk
        .byte   $80
        .byte   $1A
        eor     ($81),y
        .byte   $04
        .byte   $80
L7C59:  sbc     ($10,x)
        ora     ($01,x)
        .byte   $80
        .byte   $9F
        bvs     L7C59
        .byte   $FC
        ora     $06
        sbc     $80,x
        .byte   $1F
        eor     ($FC),y
        ora     ($04,x)
        inc     $0980,x
        bvc     L7BF0
        and     ($51,x)
        sta     ($05,x)
        .byte   $80
        .byte   $27
        and     ($81),y
        .byte   $04
        .byte   $80
        bit     $8161
        .byte   $03
        .byte   $80
        bmi     L7CB2
        sta     ($03,x)
        .byte   $80
        .byte   $34
        eor     ($81),y
        ora     #$80
        ora     #$50
        .byte   $80
        sty     $70,x
        .byte   $0C
        sed
        .byte   $80
        rol     $0171,x
        .byte   $80
        rol     $51,x
        sta     ($07,x)
        .byte   $03
        sta     ($04,x)
        .byte   $80
        eor     $31
        .byte   $80
        lsr     $61
        sta     ($07,x)
        .byte   $80
        lsr     $8131
        .byte   $03
        .byte   $80
        .byte   $52
        eor     ($81),y
        ora     #$DB
        ora     ($80,x)
        .byte   $5C
L7CB2:  adc     ($01),y
        .byte   $80
        tya
        bvs     L7CBF
        .byte   $80
        .byte   $54
        eor     ($81),y
        .byte   $07
        .byte   $03
        .byte   $81
L7CBF:  .byte   $04
        .byte   $80
        .byte   $63
L7CC2:  and     ($80),y
        .byte   $64
        adc     ($81,x)
        asl     a
        .byte   $80
        .byte   $6F
        and     ($80),y
        .byte   $70
L7CCD:  eor     ($81),y
        .byte   $0B
        .byte   $80
        .byte   $9F
        bvs     L7CCD
        .byte   $03
        sbc     $3F80,y
        adc     ($80),y
        .byte   $73
        eor     ($81),y
        .byte   $0B
        .byte   $80
        .byte   $7F
        adc     ($81,x)
        .byte   $0B
        .byte   $80
        .byte   $8B
        and     ($80),y
        sty     $8151
        ora     $ED
        .byte   $14
        ora     ($01,x)
        .byte   $80
        ora     #$50
        .byte   $80
        .byte   $5C
        adc     ($80),y
        .byte   $93
        bvs     L7D01
        .byte   $80
        .byte   $3E
        .byte   $71
L7CFC:  .byte   $80
        .byte   $93
        bvs     L7D08
        .byte   $80
L7D01:  .byte   $8F
        eor     ($01),y
        ora     ($ED,x)
        .byte   $14
        .byte   $81
L7D08:  asl     $80
        ora     #$50
        .byte   $80
        sta     $8161,y
        php
        .byte   $80
        ldx     #$31
        .byte   $80
        .byte   $A3
        adc     ($01,x)
        .byte   $80
        lda     $31
        .byte   $80
        ldx     $51
        .byte   $80
L7D1F:  ora     #$50
        .byte   $7F
        .byte   $03
        .byte   $80
        .byte   $A7
        eor     ($01),y
        .byte   $80
        ora     #$50
        .byte   $80
        tya
        eor     ($80),y
L7D2E:  ora     #$50
        brk
        .byte   $80
        .byte   $9B
        bvs     L7D2E
        .byte   $80
        eor     $8071,x
        sty     $70,x
        .byte   $80
        .byte   $3F
        adc     ($80),y
        .byte   $9F
        bvs     L7CC2
        lda     #$51
        .byte   $80
        ora     #$50
        brk
        brk
        .byte   $80
        tax
        eor     ($01),y
        .byte   $80
        ora     #$50
        brk
        .byte   $80
        ldy     $0151
        ora     ($80,x)
        .byte   $AF
        adc     ($81,x)
        ora     #$80
        lda     $8031,y
        tsx
        adc     ($01,x)
        ora     ($80,x)
        ora     #$50
        brk
        .byte   $80
        tax
        eor     ($01),y
        .byte   $80
        ora     #$50
        brk
        .byte   $80
        lda     $0151,x
        sbc     $80FE
        ora     #$50
        .byte   $80
        .byte   $9F
        bvs     L7CFC
        .byte   $5C
        adc     ($80),y
        .byte   $93
        bvs     L7D87
        .byte   $03
        .byte   $80
        .byte   $BF
        eor     ($81),y
L7D87:  .byte   $0B
        .byte   $80
        .byte   $CB
        adc     ($81,x)
        .byte   $0D
        .byte   $80
L7D8E:  cmp     $EA51,y
        sta     ($03,x)
        .byte   $14
        ora     ($01,x)
        .byte   $E3
        ora     ($01,x)
        .byte   $80
        ora     #$50
        .byte   $80
L7D9D:  .byte   $9B
        bvs     L7D9D
        .byte   $03
        .byte   $04
        sbc     $0980,y
        bvc     L7E26
        asl     $80
        cmp     $8051,x
        ora     #$50
        brk
        .byte   $80
        dec     $8161,x
        .byte   $0F
        .byte   $80
        ora     #$50
        brk
        brk
        .byte   $80
        inc     $8051
        ora     #$50
        .byte   $7F
        ora     $80
        tya
        bvs     L7DCC
        .byte   $FC
        brk
        sbc     $3E80,x
        adc     ($01),y
L7DCC:  .byte   $80
        .byte   $EF
        eor     ($7F),y
        php
        .byte   $80
        beq     L7DF5
        ora     ($80,x)
        .byte   $F2
        adc     ($81,x)
        asl     a
        .byte   $FA
        .byte   $07
        .byte   $80
        inc     $0121,x
        .byte   $80
        .byte   $EF
        eor     ($7F),y
        .byte   $07
        .byte   $80
        .byte   $5C
        adc     ($01),y
        .byte   $80
        tya
        bvs     L7DF0
        .byte   $04
        .byte   $80
        .byte   $3E
L7DF0:  adc     ($01),y
        .byte   $80
        .byte   $9F
        .byte   $70
L7DF5:  .byte   $80
        brk
        .byte   $52
        .byte   $7F
        php
        .byte   $80
        ora     ($22,x)
        .byte   $80
        .byte   $02
        .byte   $62
        sta     ($0E,x)
        .byte   $80
        ora     ($22),y
        .byte   $80
        brk
        .byte   $52
L7E08:  .byte   $7F
        .byte   $07
        .byte   $80
        .byte   $9F
        bvs     L7D8E
        .byte   $5C
        adc     ($01),y
        .byte   $80
        .byte   $9F
        bvs     L7E08
        ora     ($0C,x)
        sbc     $1280,y
        .byte   $52
        .byte   $7F
        php
        .byte   $80
        .byte   $13
        .byte   $22
        .byte   $80
        .byte   $14
        .byte   $62
        sta     ($0E,x)
        .byte   $80
L7E26:  .byte   $23
        .byte   $22
        .byte   $80
        .byte   $12
        .byte   $52
        .byte   $7F
        .byte   $07
        .byte   $80
        tya
        bvs     L7E38
        sbc     $06,x
        ora     ($FD,x)
        .byte   $FC
        .byte   $0D
        .byte   $F2
L7E38:  ora     $80
        bit     $62
        ora     ($7F,x)
        .byte   $03
        ora     ($00,x)
        sta     ($11,x)
        .byte   $EF
        .byte   $7F
        .byte   $05
L7E46:  .byte   $80
        tya
L7E48:  bvs     L7E46
        ora     $05F2
        .byte   $03
        .byte   $04
        .byte   $FC
        ora     ($01,x)
        .byte   $FB
        .byte   $80
        rol     $0171,x
        .byte   $80
        sec
        .byte   $62
        sta     ($0C,x)
L7E5C:  .byte   $FA
        ora     ($06,x)
        sta     ($0B,x)
        cpx     $5C80
        adc     ($01),y
        .byte   $80
        tya
        bvs     L7E6E
        ora     ($FE,x)
        .byte   $04
        .byte   $F9
L7E6E:  .byte   $03
        php
        ora     ($80,x)
L7E72:  rol     $0171,x
        .byte   $80
        .byte   $9F
        bvs     L7E72
        .byte   $80
        eor     ($62),y
        sta     ($16,x)
        sbc     $2CE8
        .byte   $80
        tya
        bvs     L7E8C
        .byte   $80
        .byte   $5C
        adc     ($01),y
        .byte   $80
        .byte   $A3
        .byte   $70
L7E8C:  ora     ($F7,x)
        .byte   $FD
L7E8F:  .byte   $03
        .byte   $04
        sbc     $80FC,y
        adc     #$72
        ora     ($80,x)
        sty     $70,x
        ora     $05F2
        .byte   $80
        .byte   $6B
        .byte   $62
        sbc     #$00
        clc
        ora     ($E7,x)
        .byte   $1A
        ora     ($01,x)
        cpx     $1D
        sta     ($06,x)
        .byte   $FF
        .byte   $02
        ora     ($01,x)
        .byte   $DA
L7EB1:  .byte   $80
        tya
        bvs     L7EB1
        ora     $0CF2
        .byte   $80
        .byte   $7B
        .byte   $72
        .byte   $80
        .byte   $93
        bvs     L7EC4
        .byte   $07
        .byte   $FC
        .byte   $80
        .byte   $3E
        .byte   $71
L7EC4:  .byte   $80
        .byte   $93
        bvs     L7E48
        rol     $0171,x
        .byte   $80
        .byte   $7C
        .byte   $72
L7ECE:  .byte   $80
        .byte   $93
        bvs     L7ED7
        .byte   $FC
        asl     $01
        .byte   $80
        .byte   $6B
L7ED7:  .byte   $62
        .byte   $80
        tya
        bvs     L7E5C
        .byte   $54
        .byte   $62
        and     #$01
        dec     $2B,x
        sta     ($09,x)
L7EE4:  .byte   $FF
        .byte   $02
        sta     ($03,x)
        iny
        .byte   $80
        .byte   $9B
        bvs     L7EE4
        ora     ($05,x)
        .byte   $FC
        .byte   $80
        sta     $8072
        .byte   $5C
        adc     ($01),y
        .byte   $80
        sty     $70,x
        .byte   $80
        eor     $8071,x
        .byte   $97
        bvs     L7F03
        .byte   $FA
        .byte   $0C
L7F03:  sbc     $0DFC,y
        .byte   $F2
        php
        .byte   $80
        stx     $8072
        .byte   $93
        bvs     L7E8F
        rol     $0171,x
        .byte   $80
        .byte   $54
        .byte   $62
        .byte   $7F
        ora     ($80),y
        sty     $70,x
L7F1A:  .byte   $80
        .byte   $8F
        .byte   $72
        .byte   $80
        .byte   $9B
        bvs     L7F1A
        ora     $05F2
        .byte   $07
        sbc     $05,x
        .byte   $FC
        asl     a
        sbc     $02,x
        sbc     $3E80,x
        adc     ($01),y
        .byte   $80
        .byte   $94
L7F32:  bvs     *+3
        asl     a
        sbc     $FB01,x
L7F38:  .byte   $07
        sbc     $5480,y
        .byte   $62
        .byte   $80
        sty     $70,x
L7F40:  .byte   $02
        sbc     $A75F,x
        .byte   $5A
        lda     #$01
        .byte   $80
        bcc     L7FAC
        .byte   $80
        tya
        bvs     L7ECE
        bcc     L7FB2
        .byte   $80
        tya
        .byte   $70
L7F53:  .byte   $FF
        .byte   $02
        .byte   $80
        sta     ($72),y
        ora     ($80,x)
        .byte   $9C
        bvs     L7F5E
        .byte   $02
L7F5E:  sed
        .byte   $FC
        .byte   $80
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
        bpl     L7F76
        .byte   $F7
L7F76:  sbc     $9380,y
        .byte   $72
        .byte   $80
        .byte   $9C
        bvs     L7F7F
        .byte   $02
L7F7F:  sbc     $01FC,y
        asl     a
        .byte   $04
        ora     ($F4,x)
        .byte   $80
        sty     $72,x
        .byte   $80
        .byte   $93
        bvs     L7F95
        .byte   $04
        sed
        .byte   $80
        sta     ($72),y
        .byte   $04
        .byte   $80
        .byte   $A3
L7F95:  bvs     L7F98
        .byte   $F0
L7F98:  .byte   $0C
        sed
        .byte   $07
        sbc     $01,x
        asl     a
        sbc     $0601,x
        ora     ($F0,x)
        .byte   $0C
        .byte   $F4
        ora     $07
        .byte   $F4
        ora     $00
        .byte   $FA
        .byte   $80
L7FAC:  rol     $8071,x
        .byte   $93
        bvs     L7F32
L7FB2:  stx     $72,y
        .byte   $80
        .byte   $A3
        bvs     L7F38
        .byte   $97
        .byte   $72
        sta     ($03,x)
        .byte   $80
        .byte   $9E
        bvs     L7F40
        .byte   $9B
        .byte   $72
        sta     ($04,x)
        .byte   $80
        sty     $70,x
        .byte   $80
        ldy     #$72
        sta     ($04,x)
        .byte   $80
        sty     $70,x
        ora     $00
        .byte   $FA
        .byte   $0B
        .byte   $FB
        .byte   $FA
        .byte   $0B
        sbc     $10,x
        ora     ($00,x)
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
