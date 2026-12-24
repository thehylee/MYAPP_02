; da65 V2.19 - Git 2fa92f9
; Created:    2026-12-25 03:03:16
; Input file: rom\bank2_1.bin
; Page:       1


        .setcpu "6502"

L0045           := $0045
L1EFF           := $1EFF
L2020           := $2020
L2031           := $2031
L2032           := $2032
L2034           := $2034
L2035           := $2035
L2036           := $2036
L2045           := $2045
L204C           := $204C
L2226           := $2226
L2529           := $2529
L3120           := $3120
L3B43           := $3B43
L3B4F           := $3B4F
L4000           := $4000
L4020           := $4020
L4120           := $4120
L413B           := $413B
L4146           := $4146
L4153           := $4153
L4241           := $4241
L4441           := $4441
L453B           := $453B
L4548           := $4548
L454D           := $454D
L454E           := $454E
L4550           := $4550
L4553           := $4553
L4554           := $4554
L4645           := $4645
L4843           := $4843
L493B           := $493B
L4947           := $4947
L4948           := $4948
L4954           := $4954
L4957           := $4957
L4C50           := $4C50
L4E41           := $4E41
L4E4F           := $4E4F
L4F43           := $4F43
L4F47           := $4F47
L4F4D           := $4F4D
L4F54           := $4F54
L6040           := $6040
L8000           := $8000
L829B           := $829B
L8CBC           := $8CBC
L8CFF           := $8CFF
L93C8           := $93C8
L93D8           := $93D8
L93E8           := $93E8
L940E           := $940E
L944B           := $944B
L947B           := $947B
L94DB           := $94DB
L9602           := $9602
L9639           := $9639
L96B7           := $96B7
L96B8           := $96B8
L9732           := $9732
L9742           := $9742
L9752           := $9752
L9756           := $9756
L9A48           := $9A48
L9B2D           := $9B2D
L9BD0           := $9BD0
L9C8F           := $9C8F
L9CA8           := $9CA8
L9CF3           := $9CF3
L9DFA           := $9DFA
L9E8F           := $9E8F
L9EC0           := $9EC0
L9EC3           := $9EC3
L9EE8           := $9EE8
L9EFB           := $9EFB
L9F2A           := $9F2A
L9F31           := $9F31
L9F6C           := $9F6C
LA02E           := $A02E
LA49B           := $A49B
LB2D2           := $B2D2
LB4B2           := $B4B2
LB4F1           := $B4F1
LB5A4           := $B5A4
LB605           := $B605
LB6CE           := $B6CE
LB8BC           := $B8BC
LBBF2           := $BBF2
LBC9E           := $BC9E
LBCD3           := $BCD3
LBD38           := $BD38
LBF41           := $BF41
LBF88           := $BF88
LC15C           := $C15C
LC247           := $C247
LC564           := $C564
LCA8C           := $CA8C
LCB42           := $CB42
LD5E4           := $D5E4
LD670           := $D670
LD6DB           := $D6DB
LE659           := $E659
LF105           := $F105
LFF20           := $FF20
LFF31           := $FF31
LFF32           := $FF32
        lsr     $54
        jsr     L4F54
        jsr     L453B
        .byte   $54
        eor     $53
        .byte   $54
        jsr     L413B
        eor     $02FF
        asl     L2020,x
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     L2020
        .byte   $FF
        asl     $1E
        bvc     L5083
        .byte   $53
        pha
        jsr     L5453
        eor     #$43
        .byte   $4B
        jsr     L2031
        .byte   $3B
        eor     #$47
        pha
        .byte   $54
        jsr     L4E41
        .byte   $44
        jsr     L5453
        eor     #$43
        .byte   $4B
        jsr     L2032
        jmp     L4645

        .byte   $54
L504F:  .byte   $FF
        sty     $411E
        lsr     $2044
        bvc     L5093
        eor     $53
        .byte   $53
        jsr     L4C50
        eor     ($59,x)
        eor     $3B
        jsr     L2032
        .byte   $53
        .byte   $54
        eor     ($3B,x)
        .byte   $54
        jsr     L4F54
        jsr     L453B
        .byte   $53
        eor     $54
        .byte   $FF
        asl     $1A
        .byte   $57
        .byte   $4F
        .byte   $3B
        .byte   $4B
        eor     #$4E
        .byte   $47
        .byte   $FF
        asl     $1A
        jsr     L2020
L5083:  jsr     L2020
        jsr     L1EFF
        ora     ($41),y
        eor     $44,x
        eor     #$4F
        jsr     L4554
        .byte   $53
L5093:  .byte   $54
        .byte   $FF
        asl     a
        .byte   $13
        .byte   $53
        .byte   $4F
        eor     $4E,x
        .byte   $44
        jsr     L554E
        eor     $4542
        .byte   $3B
        .byte   $FF
        rol     a
        .byte   $13
        eor     ($55),y
        eor     #$45
        .byte   $54
        jsr     LFF20
        rol     a
        .byte   $13
        lsr     $494F
        .byte   $53
        eor     L2020,y
        .byte   $FF
        rol     a
        .byte   $13
        bvc     L510B
        .byte   $4B
        eor     $59
        jsr     LFF31
        rol     a
        .byte   $13
        bvc     L5115
        .byte   $4B
        eor     $59
        jsr     LFF32
        rol     a
        .byte   $13
        jsr     L2020
        jsr     L2020
        jsr     L8CFF
        .byte   $17
        bvc     L512F
        .byte   $53
        pha
        jsr     L5453
        eor     #$43
        .byte   $4B
        jsr     L2032
        jmp     L4645

        .byte   $54
        jsr     L3B4F
        jsr     L493B
        .byte   $47
        pha
        .byte   $54
        .byte   $FF
        bpl     L510D
        .byte   $54
        .byte   $4F
        jsr     L4843
        eor     ($4E,x)
        .byte   $47
        eor     $20
        .byte   $53
        .byte   $4F
        eor     $4E,x
        .byte   $44
        jsr     L554E
        eor     $4542
        .byte   $3B
L510B:  .byte   $FF
        php
L510D:  ora     $3B50,y
        eor     $53
        .byte   $53
        .byte   $20
        .byte   $50
L5115:  jmp     L5941

        eor     $3B
        jsr     L2032
        .byte   $53
        .byte   $54
        eor     ($3B,x)
        .byte   $54
        jsr     L4F54
        jsr     L4548
        eor     ($3B,x)
        jsr     L5449
        .byte   $FF
        php
L512F:  .byte   $1A
        bvc     L5187
        jmp     L204C

        .byte   $53
        .byte   $54
        eor     #$43
        .byte   $4B
        jsr     L2032
        .byte   $44
        .byte   $4F
        .byte   $57
        lsr     L5420
        .byte   $4F
        jsr     L5453
        .byte   $4F
        bvc     L516A
        .byte   $53
        .byte   $4F
        eor     $4E,x
        .byte   $44
        .byte   $53
        .byte   $FF
        asl     $4311,x
        .byte   $4F
        eor     #$4E
        jsr     L504F
        .byte   $54
        eor     #$4F
        lsr     $2953
        .byte   $FF
        asl     $4711,x
        eor     ($4D,x)
        eor     $20
        .byte   $4F
        .byte   $50
L516A:  .byte   $54
        eor     #$4F
        lsr     $2953
        .byte   $FF
        clc
        ora     (L0045),y
        eor     $3B
        .byte   $4F
        eor     $3B20
        eor     $53
        eor     $54
        jsr     L504F
        .byte   $54
        eor     #$4F
        lsr     $FF53
L5187:  .byte   $9E
        .byte   $17
        bvc     L51D7
        eor     $41
        .byte   $53
        eor     $20
        .byte   $57
        eor     ($49,x)
        .byte   $54
        .byte   $FF
        php
        .byte   $1C
        bvc     L51D4
        eor     $53
        .byte   $53
        jsr     L4C50
        eor     ($59,x)
        eor     $3B
        jsr     L2032
        .byte   $53
        .byte   $54
        eor     ($3B,x)
        .byte   $54
        jsr     L4F54
        .byte   $FF
        sty     $3B1C
        eor     $53
        .byte   $54
        .byte   $4F
        .byte   $3B
        eor     $20
        .byte   $4F
        .byte   $3B
        eor     #$47
        eor     #$4E
        eor     ($4C,x)
        jsr     L4553
        .byte   $54
        .byte   $54
        eor     #$4E
        .byte   $47
        .byte   $FF
        .byte   $0C
        ora     ($4D),y
        .byte   $4F
        .byte   $3B
        eor     $FF
        .byte   $0C
        ora     ($20),y
L51D4:  jsr     L2020
L51D7:  .byte   $FF
        sty     $4D1B
        .byte   $4F
        .byte   $3B
        eor     $FF
        sty     $201B
        jsr     L2020
        .byte   $FF
        asl     $1D
        bvc     L5225
        eor     $53
        .byte   $53
        jsr     L4C50
        eor     ($59,x)
        eor     $3B
        jsr     L2031
        .byte   $53
        .byte   $54
        eor     ($3B,x)
        .byte   $54
        jsr     L4F54
        jsr     L4153
        lsr     L0045,x
        .byte   $FF
        stx     $1D
        jsr     L4120
        lsr     $2044
        .byte   $47
        .byte   $4F
        jsr     L4E4F
        jsr     L4F54
        jsr     L454E
        cli
        .byte   $54
        jsr     L4554
        .byte   $53
        .byte   $54
        .byte   $FF
        asl     $1D
        bvc     L525F
        .byte   $45
L5225:  .byte   $53
        .byte   $53
        jsr     L4C50
        eor     ($59,x)
        eor     $3B
        jsr     L2031
        .byte   $53
        .byte   $54
        eor     ($3B,x)
        .byte   $54
        jsr     L4F54
        jsr     L4550
        .byte   $3B
        lsr     $4F
        .byte   $3B
        eor     $86FF
        ora     L2020,x
        .byte   $3B
        eor     $53
        eor     $54
        .byte   $53
        jsr     L4E41
        .byte   $44
        jsr     L4F47
        jsr     L4E4F
        jsr     L4F54
        jsr     L454E
        cli
        .byte   $54
        .byte   $20
L525F:  .byte   $54
        eor     $53
        .byte   $54
        .byte   $FF
        pha
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        cmp     #$0A
        bcc     L5270
        clc
        adc     #$07
L5270:  adc     #$30
        ldy     #$00
        sta     ($02),y
        iny
        lda     #$00
        sta     ($02),y
        iny
        pla
        and     #$0F
        cmp     #$0A
        bcc     L5286
        clc
        adc     #$07
L5286:  adc     #$30
        sta     ($02),y
        iny
        lda     #$00
        sta     ($02),y
        rts

        ldy     #$00
L5292:  lda     $929C,y
        sta     $2000,y
        iny
        bne     L5292
        rts

        brk
        adc     a:$FF
        .byte   $04
        php
        .byte   $0C
        bpl     L52B9
        clc
        .byte   $1C
        .byte   $FF
        .byte   $FF
        .byte   $FF
        .byte   $FF
        .byte   $FF
        ldx     $49,y
        brk
        brk
        .byte   $80
        ldy     #$C0
        cpx     #$00
        .byte   $04
        php
        .byte   $0C
        .byte   $10
L52B9:  .byte   $14
        clc
        .byte   $1C
        brk
        brk
        brk
        brk
        eor     #$49
        eor     #$49
        .byte   $92
        .byte   $92
        .byte   $92
        .byte   $92
        .byte   $DB
        .byte   $DB
        .byte   $DB
        .byte   $DB
        brk
        brk
        jsr     L4020
        rti

        rts

        rts

        .byte   $80
        .byte   $80
        ldy     #$A0
        cpy     #$C0
        cpx     #$E0
        brk
        brk
        .byte   $04
        .byte   $04
        php
        php
        .byte   $0C
        .byte   $0C
        bpl     L52F6
        .byte   $14
        .byte   $14
        clc
        clc
        .byte   $1C
        .byte   $1C
        brk
        brk
        brk
        brk
        ora     ($01,x)
        ora     ($01,x)
        .byte   $02
        .byte   $02
L52F6:  .byte   $02
        .byte   $02
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        brk
        rts

        ldy     #$E0
        cpx     $0604
        lsr     a
        stx     $B141
        dec     $49,x
        .byte   $92
        brk
        brk
        brk
        jsr     L6040
        .byte   $80
        ldy     #$C0
        cpx     #$00
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
L5341:  brk
        brk
        brk
        brk
L5345:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
L5354:  brk
L5355:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        cpy     #$00
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        .byte   $4B
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        dec     $A0,x
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        dec     $02,x
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        ldy     $0689
        iny
        cpy     #$06
        bcc     L53A6
        ldy     #$00
L53A6:  sty     $0689
        lda     $93C2,y
        sta     $200F
        sta     $2061
        sta     $2062
        sta     $2063
        tya
        clc
        adc     #$1C
        ldy     #$60
        jsr     L8CBC
        rts

        .byte   $DB
        eor     #$E0
        .byte   $1C
        .byte   $03
        .byte   $C3
        pha
        lda     $AD
        clc
        adc     #$01
        sta     $AD
        lda     $AE
        adc     #$00
        sta     $AE
        pla
        rts

        lda     $06E8
        sta     $AD
        lda     $06E9
        sta     $AE
        lda     #$00
        sta     $06EE
        tay
        lda     ($AD),y
        jsr     L93C8
        and     #$07
        beq     L540A
        tay
        lda     $9443,y
        sta     $1E
        ldy     #$00
L53F9:  lda     ($AD),y
        jsr     L93C8
        bne     L53F9
        dec     $1E
        bpl     L53F9
        inc     $06EE
        jmp     L93E8

L540A:  dec     $06EE
        rts

        sta     $1D
        lda     $06E8
        sta     $AD
        lda     $06E9
        sta     $AE
        lda     $1D
        beq     L5440
        ldy     #$00
L5420:  lda     ($AD),y
        jsr     L93C8
        and     #$07
        beq     L5442
        tay
        lda     $9443,y
        sta     $1E
        ldy     #$00
L5431:  lda     ($AD),y
        jsr     L93C8
        bne     L5431
        dec     $1E
        bpl     L5431
        dec     $1D
        bne     L5420
L5440:  lda     #$01
L5442:  rts

        ora     ($02,x)
        .byte   $04
        php
        bpl     L5469
L5449:  rti

        .byte   $80
        ldy     #$00
        lda     ($AD),y
        sta     $1F
        lsr     a
        lsr     a
L5453:  lsr     a
        sta     $21
        lda     $1F
        and     #$07
        beq     L54D6
        tay
        lda     $9443,y
        sec
        sbc     #$01
        sta     $22
        lda     $06E4
        .byte   $85
L5469:  .byte   $1B
        lda     $06E5
        sta     $1C
        lda     $06E6
        sta     $1D
        lda     $06E7
        sta     $1E
        ldy     #$00
        dec     $21
        bmi     L548A
        lsr     $1B
        ror     $1C
        lsr     $1D
        ror     $1E
        jmp     L947B

L548A:  lda     $22
        and     $1C
        sta     $1C
        lda     $22
        and     $1E
        sta     $1E
        jsr     L93C8
        jsr     L9732
        lda     $1C
        sta     $20
        ldy     #$00
L54A2:  lda     ($AD),y
        jsr     L93C8
        bne     L54A2
        dec     $20
        bpl     L54A2
        lda     $1C
        cmp     $1E
        bne     L54B9
        lda     $05
        ora     #$10
        sta     $05
L54B9:  jsr     L9742
        lda     $05
        and     #$EF
        sta     $05
        lda     $22
        sec
        sbc     $1C
        sta     $20
        ldy     #$00
L54CB:  lda     ($AD),y
        jsr     L93C8
        bne     L54CB
        dec     $20
        bpl     L54CB
L54D6:  ldy     #$00
        lda     ($AD),y
        rts

        jsr     L940E
        beq     L54F7
        lda     #$03
        sta     $068B
L54E5:  jsr     L944B
        beq     L54F7
        lda     $068B
        clc
        adc     #$03
        sta     $068B
        cmp     #$18
        bcc     L54E5
L54F7:  lda     #$03
        sta     $068B
        rts

        jsr     L93D8
        lda     #$00
        sta     $06EF
        sta     $B1
        sta     $05
        jsr     L94DB
        lda     $B1
        jsr     L940E
        beq     L552A
        lda     #$20
        sta     $05
        jsr     L944B
        lda     #$00
        sta     $05
        lda     $06E8
        sta     $06EA
        lda     $06E9
        sta     $06EB
L552A:  rts

        lda     $06E4
        sta     $06E2
        lda     $06E5
        sta     $06E3
        lda     $B5
        and     #$08
        beq     L5548
        dec     $B1
        bpl     L5545
L5541:  lda     #$00
        sta     $B1
L5545:  clv
        bvc     L5557
L5548:  lda     $B5
        and     #$06
        .byte   $F0
L554D:  .byte   $09
L554E:  lda     $B1
        cmp     $06EE
        bcs     L5557
        inc     $B1
L5557:  lda     $B5
        and     #$1E
        beq     L55A6
        lda     #$01
        sta     $05
        lda     $06EF
        jsr     L94DB
        lda     #$00
        sta     $05
        lda     $B5
        and     #$10
        beq     L5581
        lda     $05C0
        sta     $06E4
        lda     $05C1
        sta     $06E5
        lda     #$00
        sta     $B1
L5581:  lda     $B1
        cmp     $06EF
        bcs     L558E
        sta     $06EF
        clv
        bvc     L55A0
L558E:  lda     $06EF
        clc
        adc     #$06
        cmp     $B1
        bcs     L55A0
        lda     $B1
        sec
        sbc     #$06
        sta     $06EF
L55A0:  lda     $06EF
        jsr     L94DB
L55A6:  lda     $06EF
        bne     L55AF
        lda     #$3D
        bne     L55B1
L55AF:  lda     #$3C
L55B1:  ldy     #$00
        jsr     L8CBC
        lda     $06EE
        sec
        sbc     $06EF
        cmp     #$07
        bcc     L55C5
        lda     #$3E
        bne     L55C7
L55C5:  lda     #$3F
L55C7:  ldy     #$00
        jsr     L8CBC
        lda     $B1
        jsr     L940E
        lda     $AD
        sta     $06EA
        lda     $AE
        sta     $06EB
        ldy     #$00
        lda     ($AD),y
        sta     $1F
        lsr     a
        lsr     a
        lsr     a
        sta     $21
        lda     $1F
        and     #$07
        bne     L55EF
        jmp     L96B7

L55EF:  tay
        lda     $9443,y
        sta     $1F
        sec
        sbc     #$01
        sta     $06ED
        lda     #$00
        sta     $06EC
        ldy     $21
        dey
        bmi     L560E
        asl     $06ED
        rol     $06EC
        jmp     L9602

L560E:  lda     $21
        and     #$0F
        asl     a
        tay
        lda     $977A,y
        sta     $1E
        lda     $977B,y
        sta     $1D
        lda     $B5
        and     #$C0
        beq     L5654
        jsr     L96B8
        lda     $06EC
        and     $06E4
        sta     $1D
        lda     $06ED
        and     $06E5
        sta     $1E
        ldy     $21
        dey
        bmi     L5643
        lsr     $1D
        ror     $1E
        jmp     L9639

L5643:  ldy     #$00
L5645:  lda     ($AD),y
        jsr     L93C8
        bne     L5645
        dec     $1E
        bpl     L5645
        lda     ($AD),y
        beq     L560E
L5654:  lda     $B5
        and     #$DE
        beq     L56B7
        lda     $B1
        sec
        sbc     $06EF
        clc
        adc     #$01
        sta     $068B
        asl     a
        adc     $068B
        sta     $068B
        lda     $06E4
        sta     $05C2
        lda     $06E5
        sta     $05C3
        lda     $06E2
        sta     $06E4
        lda     $06E3
        sta     $06E5
        lda     $06EA
        sta     $AD
        lda     $06EB
        sta     $AE
        lda     #$01
        sta     $05
        jsr     L944B
        lda     $05C2
        sta     $06E4
        lda     $05C3
        sta     $06E5
        lda     $06EA
        sta     $AD
        lda     $06EB
        sta     $AE
        lda     #$20
        sta     $05
        jsr     L944B
        lda     #$00
        sta     $05
L56B7:  rts

        and     #$80
        beq     L56F5
        lda     $06EC
        and     $06E4
        bne     L56E1
        lda     $06ED
        and     $06E5
        bne     L56E1
        lda     $06E4
        ora     $06EC
        sta     $06E4
        lda     $06E5
        ora     $06ED
        sta     $06E5
        clv
        bvc     L56F2
L56E1:  lda     $06E5
        sec
        sbc     $1E
        sta     $06E5
        lda     $06E4
        sbc     $1D
        sta     $06E4
L56F2:  clv
        bvc     L5731
L56F5:  lda     $06E4
        and     $06EC
        cmp     $06EC
        bne     L5720
        lda     $06E5
        and     $06ED
        cmp     $06ED
        bne     L5720
        lda     $06E5
        eor     $06ED
        sta     $06E5
        lda     $06E4
        eor     $06EC
        sta     $06E4
        clv
        bvc     L5731
L5720:  lda     $06E5
        clc
        adc     $1E
        sta     $06E5
        lda     $06E4
        adc     $1D
        sta     $06E4
L5731:  rts

        lda     $068B
        lsr     a
        ora     #$10
        sta     $AB
        lda     #$08
        ror     a
        sta     $AA
        jmp     L9752

        lda     $068B
        clc
        adc     #$01
        lsr     a
        ora     #$10
        sta     $AB
        lda     #$0C
        ror     a
        sta     $AA
        ldy     #$00
        ldx     #$00
        lda     ($AD),y
        beq     L5779
        lda     $05
        and     #$01
        beq     L5769
        lda     #$00
        sta     ($AA,x)
        inc     $AA
        clv
        bvc     L5771
L5769:  lda     ($AD),y
        sta     ($AA,x)
        inc     $AA
        lda     $05
L5771:  sta     ($AA,x)
        inc     $AA
        iny
        jmp     L9756

L5779:  rts

        ora     ($00,x)
        .byte   $02
        brk
        .byte   $04
        brk
        php
        brk
        bpl     L5784
L5784:  jsr     L4000
        brk
        .byte   $80
        brk
        brk
        ora     ($00,x)
        .byte   $02
        brk
        .byte   $04
        brk
        php
        brk
        bpl     L5795
L5795:  jsr     L4000
        brk
        .byte   $80
        .byte   $02
        .byte   $43
        .byte   $4F
        eor     #$4E
        jsr     L4F4D
        .byte   $44
        eor     $00
        and     ($20),y
        .byte   $43
        .byte   $4F
        eor     #$4E
        jsr     L3120
        jsr     L3B43
        eor     $44
        eor     #$54
        brk
        .byte   $32
        jsr     L4F43
        eor     #$4E
        .byte   $53
        jsr     L2031
        .byte   $43
        .byte   $3B
        eor     $44
        eor     #$54
        brk
        .byte   $33
        jsr     L4F43
        eor     #$4E
        .byte   $53
        jsr     L2031
        .byte   $43
        .byte   $3B
        eor     $44
        eor     #$54
        brk
        .byte   $34
        jsr     L4F43
        eor     #$4E
        .byte   $53
        jsr     L2031
        .byte   $43
        .byte   $3B
        eor     $44
        eor     #$54
        brk
        .byte   $12
        .byte   $3B
        eor     #$47
        pha
        .byte   $54
        jsr     L454D
        .byte   $43
        pha
        jsr     L554D
        jmp     L4954

        bvc     L5848
        eor     #$45
        .byte   $3B
        brk
        and     ($20),y
        .byte   $43
        .byte   $4F
        eor     #$4E
        jsr     L4F43
        eor     $4E,x
        .byte   $54
        .byte   $53
        jsr     L5341
        jsr     L2031
        .byte   $43
        .byte   $4F
        eor     #$4E
        brk
        and     ($20),y
        .byte   $43
        .byte   $4F
        eor     #$4E
        jsr     L4F43
        eor     $4E,x
        .byte   $54
        .byte   $53
        jsr     L5341
        jsr     L2034
        .byte   $43
        .byte   $4F
        eor     #$4E
        .byte   $53
        brk
        and     ($20),y
        .byte   $43
        .byte   $4F
        eor     #$4E
        jsr     L4F43
        eor     $4E,x
        .byte   $54
        .byte   $53
        jsr     L5341
        jsr     L2035
        .byte   $43
        .byte   $4F
        eor     #$4E
L5848:  .byte   $53
        brk
        and     ($20),y
        .byte   $43
        .byte   $4F
        eor     #$4E
        jsr     L4F43
        eor     $4E,x
        .byte   $54
        .byte   $53
        jsr     L5341
        jsr     L2036
        .byte   $43
        .byte   $4F
        eor     #$4E
        .byte   $53
        brk
        and     ($4C,x)
        eor     $46
        .byte   $54
        jsr     L454D
        .byte   $43
        pha
        jsr     L554D
        jmp     L4954

        bvc     L58C1
        eor     #$45
        .byte   $3B
        brk
        and     ($20),y
        .byte   $43
        .byte   $4F
        eor     #$4E
        jsr     L4F43
        eor     $4E,x
        .byte   $54
        .byte   $53
        jsr     L5341
        jsr     L2031
        .byte   $43
        .byte   $4F
        eor     #$4E
        brk
        and     ($20),y
        .byte   $43
        .byte   $4F
        eor     #$4E
        jsr     L4F43
        eor     $4E,x
        .byte   $54
        .byte   $53
        jsr     L5341
        jsr     L2032
        .byte   $43
        .byte   $4F
        eor     #$4E
        .byte   $53
        brk
        .byte   $2B
        .byte   $42
        .byte   $4F
        lsr     L5355
        jsr     L4441
        .byte   $44
        eor     $3B
        brk
        lsr     $204F
        .byte   $42
        .byte   $4F
        lsr     L5355
        .byte   $20
        .byte   $41
L58C1:  .byte   $44
        .byte   $44
        eor     $3B
        brk
        .byte   $32
        jsr     L4F43
        eor     #$4E
        .byte   $53
        jsr     L4947
        lsr     L0045,x
        .byte   $53
        jsr     L2031
        eor     $58
        .byte   $54
        .byte   $3B
        eor     ($20,x)
        .byte   $43
        .byte   $4F
        eor     #$4E
        brk
        .byte   $34
        jsr     L4F43
        eor     #$4E
        .byte   $53
        jsr     L4947
        lsr     L0045,x
        .byte   $53
        jsr     L2031
        eor     $58
        .byte   $54
        .byte   $3B
        eor     ($20,x)
        .byte   $43
        .byte   $4F
        eor     #$4E
        brk
        .byte   $34
        jsr     L4F43
        eor     #$4E
        .byte   $53
        jsr     L4947
        lsr     L0045,x
        .byte   $53
        jsr     L2032
        eor     $58
        .byte   $54
        .byte   $3B
        eor     ($20,x)
        .byte   $43
        .byte   $4F
        eor     #$4E
        .byte   $53
        brk
        and     $20,x
        .byte   $43
        .byte   $4F
        eor     #$4E
        .byte   $53
        jsr     L4947
        lsr     L0045,x
        .byte   $53
        jsr     L2031
        eor     $58
        .byte   $54
        .byte   $3B
        eor     ($20,x)
        .byte   $43
        .byte   $4F
        eor     #$4E
        brk
        .byte   $33
        jsr     L4F43
        eor     #$4E
        .byte   $53
        jsr     L4947
        lsr     L0045,x
        .byte   $53
        .byte   $20
L5941:  and     ($20),y
        eor     $58
        .byte   $54
        .byte   $3B
        eor     ($20,x)
        .byte   $43
        .byte   $4F
        eor     #$4E
        brk
        brk
        lsr     $3B
        eor     L0045
        jsr     L4C50
        eor     ($59,x)
        brk
        brk
        .byte   $02
        .byte   $44
        eor     #$46
        lsr     $49
        .byte   $43
        eor     $4C,x
        .byte   $54
        eor     $4500,y
        eor     ($53,x)
        eor     $4D00,y
        eor     $44
        eor     #$55
        eor     $4800
        eor     ($3B,x)
        .byte   $44
        brk
        pha
        eor     ($3B,x)
        .byte   $44
        eor     $53
        .byte   $54
        brk
        ora     ($41),y
        .byte   $54
        .byte   $54
        .byte   $3B
        eor     ($43,x)
        .byte   $54
        jsr     L554D
        .byte   $53
        eor     #$43
        brk
        lsr     a:$4F
        eor     L5345,y
        brk
        adc     L5541,y
        .byte   $54
        .byte   $4F
        jsr     L4948
        .byte   $47
        pha
        and     $4353
        .byte   $4F
        .byte   $3B
        eor     $2D
        .byte   $54
        eor     ($42,x)
        jmp     L2045

        .byte   $3B
        eor     $53
        eor     $54
        brk
        lsr     a:$4F
        eor     L5345,y
        brk
        brk
        ora     ($3B,x)
        eor     $53
        eor     $54
        jsr     L4948
        .byte   $47
        pha
        and     $4353
        .byte   $4F
        .byte   $3B
        eor     $20
        .byte   $54
        eor     ($42,x)
        jmp     L0045

        lsr     a:$4F
        eor     L5345,y
        brk
        ora     ($53),y
        eor     $54
        jsr     L504F
        .byte   $54
        eor     #$4F
        lsr     $2053
        .byte   $54
        .byte   $4F
        jsr     L4146
        .byte   $43
        .byte   $54
        .byte   $4F
        .byte   $3B
        eor     $4420,y
        eor     $46
        eor     ($55,x)
        jmp     L5354

        brk
        lsr     a:$4F
        eor     L5345,y
        brk
        ora     #$49
        lsr     L5449
        eor     #$41
        jmp     L5A49

        eor     $20
        eor     L0045
        .byte   $3B
        .byte   $4F
        eor     L2020
        and     $202D
        .byte   $42
        eor     $57
        eor     ($3B,x)
        eor     $00
        lsr     a:$4F
        eor     L5345,y
        bit     $20
        .byte   $54
        pha
        eor     #$53
        jsr     L4957
        jmp     L204C

        eor     $3B
        eor     ($53,x)
        eor     $20
        .byte   $53
        .byte   $54
        eor     ($54,x)
        eor     #$53
        .byte   $54
        eor     #$43
        .byte   $53
        brk
        brk
        jmp     L8000

        jsr     LCA8C
L5A48:  .byte   $A2
L5A49:  .byte   $17
        jsr     LB4B2
        lda     $09
        beq     L5A48
        lda     #$00
        sta     $09
        lda     $08BC
        and     #$E0
        cmp     #$E0
        bne     L5A63
        lda     #$02
        sta     a:$C1
L5A63:  lda     $08
        beq     L5A80
        lda     $55
        cmp     $54
        bne     L5A80
        lda     $6E
        cmp     #$FF
        bne     L5A80
        lda     $6D
        cmp     $6C
        bne     L5A80
        lda     $58
        bpl     L5A80
        jmp     L829B

L5A80:  lda     $58
        and     #$0C
        cmp     #$0C
        beq     L5A90
        lda     #$01
        sta     $15
        lda     #$10
        sta     $16
L5A90:  lda     $58
        and     #$04
        beq     L5AAA
        dec     $15
        bpl     L5A48
        lda     $16
        sta     $15
        cmp     #$03
        bcc     L5AA6
        sbc     #$02
        bne     L5AA8
L5AA6:  lda     #$01
L5AA8:  sta     $16
L5AAA:  jsr     LD6DB
        jsr     LC247
        lda     $06A2
        bne     L5B2A
        lda     $43
        bne     L5B24
        lda     $06A5
        bne     L5B1E
        jsr     LCB42
        jsr     LA49B
        jsr     LC15C
        jsr     LC564
        lda     $08
        cmp     #$FE
        beq     L5B1B
        ldx     #$00
        jsr     LBF41
        ldx     #$01
        jsr     LBF41
        ldx     #$00
        jsr     LBF88
        ldx     #$01
        jsr     LBF88
        jsr     LB6CE
        ldx     #$00
        jsr     LBC9E
        jsr     LB8BC
        ldx     #$01
        jsr     LBC9E
        jsr     LB8BC
        lda     $35
        bne     L5B00
        ldx     #$00
        jsr     LA02E
L5B00:  lda     $36
        bne     L5B09
        ldx     #$01
        jsr     LA02E
L5B09:  lda     $35
        bne     L5B12
        ldx     #$00
        jsr     L9BD0
L5B12:  lda     $36
        bne     L5B1B
        ldx     #$01
        jsr     L9BD0
L5B1B:  clv
        bvc     L5B21
L5B1E:  jsr     LBD38
L5B21:  clv
        bvc     L5B27
L5B24:  jsr     LBBF2
L5B27:  jsr     LB605
L5B2A:  jmp     L9A48

        lda     $29,x
        and     #$FD
        cpx     #$00
        beq     L5B3C
        ldy     $0619
        cpy     #$03
        bcs     L5B40
L5B3C:  ldy     $08
        beq     L5B41
L5B40:  rts

L5B41:  tay
        lda     $27,x
        sta     $1B
        and     #$08
        beq     L5B5B
        lda     $0622,x
        clc
        adc     #$01
        sta     $0622,x
        cmp     #$0B
        bcc     L5B60
        tya
        ora     #$08
        tay
L5B5B:  lda     #$00
        sta     $0622,x
L5B60:  lda     $1B
        and     #$04
        beq     L5B77
        lda     $0624,x
        clc
        adc     #$01
        sta     $0624,x
        cmp     #$0B
        bcc     L5B7C
        tya
        ora     #$04
        tay
L5B77:  lda     #$00
        sta     $0624,x
L5B7C:  lda     $1B
        and     #$01
        beq     L5B93
        lda     $0626,x
        clc
        adc     #$01
        sta     $0626,x
        cmp     #$1D
        bcc     L5B98
        tya
        ora     #$01
        tay
L5B93:  lda     #$00
        sta     $0626,x
L5B98:  lda     $1B
        and     #$0E
        cmp     #$02
        bne     L5BC9
        lda     $062A,x
        clc
        adc     #$01
        sta     $062A,x
        cmp     $062C,x
        bcc     L5BC7
        tya
        ora     #$02
        sta     $1B
        lda     $062C,x
        cmp     #$02
        bcc     L5BBD
        dec     $062C,x
L5BBD:  jsr     LB5A4
        ldy     $1B
L5BC2:  lda     #$00
        sta     $062A,x
L5BC7:  tya
        rts

L5BC9:  lda     #$06
        sta     $062C,x
        bne     L5BC2
        ldy     $08
        beq     L5BD9
        cpy     #$FC
        beq     L5BD9
L5BD8:  rts

L5BD9:  lda     $95,x
        bne     L5BD8
        lda     $77,x
        beq     L5BE8
        lda     $8B,x
        bne     L5BE9
        jmp     LB2D2

L5BE8:  rts

L5BE9:  jsr     L9B2D
        sta     $20
        dec     $91,x
        bne     L5BF9
        ora     #$02
        sta     $20
        jsr     LB5A4
L5BF9:  lda     $20
        and     #$0F
        beq     L5BD8
        jsr     L9DFA
        jsr     L9EC0
        lda     $20
        and     #$08
        beq     L5C19
        dec     $89,x
        jsr     L9F2A
        bcs     L5C19
        lda     #$09
        sta     $0622,x
        inc     $89,x
L5C19:  lda     $20
        and     #$04
        beq     L5C2D
        inc     $89,x
        jsr     L9F2A
        bcs     L5C2D
        lda     #$09
        sta     $0624,x
        dec     $89,x
L5C2D:  lda     $20
        and     #$01
        beq     L5C50
        lda     $8F,x
        sta     $1F
        clc
        adc     #$01
        and     #$03
        sta     $8F,x
        jsr     L9F2A
        bcs     L5C50
        dec     $89,x
        jsr     L9F2A
        bcs     L5C50
        inc     $89,x
        lda     $1F
        sta     $8F,x
L5C50:  lda     $20
        and     #$02
        beq     L5C8C
        inc     $87,x
        jsr     L9F2A
        bcs     L5C8C
        dec     $87,x
        jsr     L9EE8
        jsr     LB4F1
        lda     #$00
        sta     $8B,x
        lda     $87,x
        cmp     #$06
        bcs     L5C78
        stx     $064D
        jsr     L9CF3
        jmp     L9C8F

L5C78:  lda     #$12
        jsr     LE659
        lda     $99
        clc
        adc     #$01
        sta     $93,x
        jmp     L9C8F

        lda     #$07
        sta     $062C,x
L5C8C:  jsr     L9EE8
        jsr     L9E8F
        ldy     #$00
        sty     $05
        lda     #$07
        sta     $1B
L5C9A:  ldx     #$08
L5C9C:  lda     $0110,y
        cmp     $0148,y
        bne     L5CB8
        iny
        dex
        bne     L5C9C
        lda     $9D
        clc
        adc     #$80
        sta     $9D
        bcc     L5CB3
        inc     $9E
L5CB3:  dec     $1B
        bne     L5C9A
        rts

L5CB8:  sty     $1D
        stx     $1C
L5CBC:  sty     $1E
L5CBE:  iny
        dex
        beq     L5CCC
        lda     $0110,y
        cmp     $0148,y
        beq     L5CBE
        bne     L5CBC
L5CCC:  lda     #$48
        clc
        adc     $1D
        sta     $00
        lda     #$01
        sta     $01
        lda     $1D
        and     #$07
        asl     a
        adc     $9D
        sta     $02
        lda     $9E
        adc     #$00
        sta     $03
        lda     $1E
        sec
        sbc     $1D
        adc     #$00
        jsr     LD5E4
        jmp     L9CA8

        stx     $064D
        lda     $069B,x
        beq     L5D0A
        lda     #$18
        sta     $069F,x
        lda     #$00
        sta     $069B,x
        lda     #$04
        sta     $35,x
        rts

L5D0A:  lda     #$00
        bit     $0B
        bpl     L5D1A
        sta     $77
        sta     $78
        lda     #$0C
        sta     $4E
        sta     $4F
L5D1A:  lda     #$00
        sta     $77,x
        lda     #$0C
        sta     $4E,x
        cpx     #$01
        bne     L5D36
        lda     #$00
        sta     $A1
        sta     $A2
        sta     $A3
        sta     $A4
        sta     $A5
        sta     $A6
        sta     $A7
L5D36:  lda     #$07
        cpx     #$00
        bne     L5D42
        sta     $0670
        clv
        bvc     L5D45
L5D42:  sta     $0672
L5D45:  lda     $0618
        sta     $50
        lda     $08
        bne     L5D51
        jsr     LF105
L5D51:  lda     $77
        ora     $78
        bne     L5D5F
        lda     #$09
        jsr     LE659
        clv
        bvc     L5D66
L5D5F:  lda     #$00
        sta     $0619
        sta     $0B
L5D66:  lda     #$01
        sta     $06C6
        ldx     $064D
        txa
        asl     a
        tay
        lda     #$00
        sta     $30,y
        sta     $31,y
        ldx     $064D
        jsr     LBCD3
        lda     #$46
        clc
        adc     $064D
        jsr     LD670
        lda     #$0B
        jsr     LE659
        rts

        ldx     #$00
        iny
        iny
        lda     #$0C
        sta     $1B
L5D96:  php
        sei
        lda     $6000
        lda     $7546
        lda     $6090
        lda     $7542
        lda     $7543
        lda     $7554
        lda     $60B0
        plp
        lda     ($1F),y
        cmp     #$80
        bcs     L5DF1
        sta     $1C
        and     #$F0
        bne     L5DD8
        lda     $1C
        bne     L5DC4
        sta     $0100,x
        clv
        bvc     L5DD5
L5DC4:  cmp     #$08
        bne     L5DCD
        lda     $6523
        bne     L5DD0
L5DCD:  lda     $6521
L5DD0:  sta     $0100,x
        lda     #$F0
L5DD5:  clv
        bvc     L5DEC
L5DD8:  lda     $1C
        and     #$0F
        clc
        adc     $6505
        sta     $0100,x
        lda     $1C
        beq     L5DEC
        and     #$70
        clc
        adc     #$70
L5DEC:  inx
        sta     $0100,x
        inx
L5DF1:  iny
        dec     $1B
        bne     L5D96
        txa
        lsr     a
        tax
        rts

        stx     $1E
        bit     $0B
        bpl     L5E02
        ldx     #$02
L5E02:  lda     $9E8C,x
        sta     $1C
        lda     $9E83,x
        sta     $9E
        ldx     $1E
        lda     $87,x
        sec
        sbc     #$01
        sta     $99
        asl     a
        asl     a
        asl     a
        asl     a
        sta     $1B
        bcc     L5E1F
        inc     $1C
L5E1F:  lda     $89,x
        sec
        sbc     #$02
        bpl     L5E28
        lda     #$00
L5E28:  sta     $9A
        asl     a
        sta     $1F
        lsr     a
        ora     $1B
        sta     $1B
        sta     $9B
        lda     $1C
        sta     $9C
        lda     $99
        lsr     a
        clc
        adc     $9E
        sta     $9E
        lda     $99
        lsr     a
        lda     #$00
        ror     a
        adc     $9E80,x
        bcc     L5E4D
        inc     $9E
L5E4D:  clc
        adc     $1F
        sta     $9D
        bcc     L5E56
        inc     $9E
L5E56:  ldx     #$00
        ldy     #$00
L5E5A:  lda     ($1B),y
        sta     $0110,x
        sta     $0148,x
        inc     $1B
        bne     L5E68
        inc     $1C
L5E68:  inx
        txa
        and     #$07
        bne     L5E79
        lda     $1B
        clc
        adc     #$08
        sta     $1B
        bcc     L5E79
        inc     $1C
L5E79:  cpx     #$38
        bcc     L5E5A
        ldx     $1E
        rts

        .byte   $82
        .byte   $B2
        bpl     L5E93
        .byte   $0F
        ora     ($88),y
        clv
        .byte   $14
        .byte   $12
        .byte   $12
        .byte   $14
        .byte   $02
        .byte   $04
        .byte   $02
        lda     $9B
        sta     $1B
L5E93:  lda     $9C
        sta     $1C
        stx     $1E
        ldx     #$00
        ldy     #$00
L5E9D:  lda     $0148,x
        sta     ($1B),y
        inc     $1B
        bne     L5EA8
        inc     $1C
L5EA8:  inx
        txa
        and     #$07
        bne     L5EB9
        lda     $1B
        clc
        adc     #$08
        sta     $1B
        bcc     L5EB9
        inc     $1C
L5EB9:  cpx     #$38
        bcc     L5E9D
        ldx     $1E
        rts

        jsr     L9F6C
L5EC3:  asl     $1B
        bcc     L5ECC
        lda     #$00
        sta     $0148,x
L5ECC:  inx
        dey
        beq     L5EE5
        tya
        and     #$03
        bne     L5EC3
        txa
        clc
        adc     #$04
        tax
        cpy     #$08
        bne     L5EE2
        lda     $1C
        sta     $1B
L5EE2:  jmp     L9EC3

L5EE5:  ldx     $1D
        rts

        jsr     L9F6C
        lda     $1E
        stx     $1E
        ldx     $1D
        asl     a
        asl     a
        ora     $8F,x
        asl     a
        asl     a
        ldx     $1E
        sta     $1E
L5EFB:  asl     $1B
        bcc     L5F0E
        sty     $59
        ldy     $1E
        lda     $9FAE,y
        sta     $0148,x
        iny
        sty     $1E
        ldy     $59
L5F0E:  inx
        dey
        beq     L5F27
        tya
        and     #$03
        bne     L5EFB
        txa
        clc
        adc     #$04
        tax
        cpy     #$08
        bne     L5F24
        lda     $1C
        sta     $1B
L5F24:  jmp     L9EFB

L5F27:  ldx     $1D
        rts

        jsr     L9F6C
        lda     #$FF
        sta     $0A
L5F31:  asl     $1B
        bcc     L5F3C
        lda     $0148,x
        beq     L5F3C
        stx     $0A
L5F3C:  inx
        dey
        beq     L5F55
        tya
        and     #$03
        bne     L5F31
        txa
        clc
        adc     #$04
        tax
        cpy     #$08
        bne     L5F52
        lda     $1C
        sta     $1B
L5F52:  jmp     L9F31

L5F55:  ldx     $1D
        lda     $0A
        bpl     L5F5E
        sec
        bcs     L5F6B
L5F5E:  lsr     a
        lsr     a
        lsr     a
        clc
        adc     $99
        sbc     #$1A
        eor     #$FF
        sta     $0A
        clc
L5F6B:  rts

        lda     $8B,x
        sta     $1E
        asl     a
        asl     a
        ora     $8F,x
        asl     a
        tay
        php
        sei
        lda     $6000
        lda     $7549
        lda     $60A0
        lda     $7543
        lda     $7543
        lda     $7542
        lda     $7554
        lda     $60B0
        plp
        lda     L4000,y
        sta     $1B
        lda     $4001,y
        sta     $1C
        lda     $87,x
        sec
        sbc     $99
        asl     a
        asl     a
        asl     a
        adc     $89,x
        sec
        sbc     $9A
        stx     $1D
        tax
        ldy     #$10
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
        bpl     L5FD1
        ora     ($12),y
        .byte   $13
        .byte   $14
        .byte   $14
        ora     $10,x
        ora     ($11),y
        .byte   $12
        .byte   $13
        .byte   $14
        .byte   $14
        ora     $20,x
        plp
        .byte   $22
L5FD1:  and     $23
        .byte   $27
        .byte   $22
        and     $23
        jsr     L2226
        .byte   $23
        jsr     L2529
        .byte   $3A
        and     $3B3C,x
        .byte   $3A
        and     $3B3C,x
        .byte   $3A
        and     $3B3C,x
        .byte   $3A
        and     $3B3C,x
        rti

        eor     ($4D,x)
        eor     $4A
        .byte   $42
        .byte   $44
        eor     $43
        jmp     L4241

        .byte   $43
        .byte   $44
        rti

        .byte   $4B
        .byte   $5A
        .byte   $51
