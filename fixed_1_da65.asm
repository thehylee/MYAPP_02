; da65 V2.19 - Git 2fa92f9
; Created:    2026-12-25 03:03:16
; Input file: rom\fixed_1.bin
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
L504F           := $504F
L5341           := $5341
L5354           := $5354
L5449           := $5449
L5453           := $5453
L554D           := $554D
L554E           := $554E
L5941           := $5941
L5A49           := $5A49
L6040           := $6040
L8000           := $8000
L829B           := $829B
L8CBC           := $8CBC
L8CFF           := $8CFF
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
        bvc     L9083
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
        .byte   $FF
        sty     $411E
        lsr     $2044
        bvc     L9093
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
L9083:  jsr     L2020
        jsr     L1EFF
        ora     ($41),y
        eor     $44,x
        eor     #$4F
        jsr     L4554
        .byte   $53
L9093:  .byte   $54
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
        bvc     L910B
        .byte   $4B
        eor     $59
        jsr     LFF31
        rol     a
        .byte   $13
        bvc     L9115
        .byte   $4B
        eor     $59
        jsr     LFF32
        rol     a
        .byte   $13
        jsr     L2020
        jsr     L2020
        jsr     L8CFF
        .byte   $17
        bvc     L912F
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
        bpl     L910D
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
L910B:  .byte   $FF
        php
L910D:  ora     $3B50,y
        eor     $53
        .byte   $53
        .byte   $20
        .byte   $50
L9115:  jmp     L5941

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
L912F:  .byte   $1A
        bvc     L9187
        jmp     L204C

        .byte   $53
        .byte   $54
        eor     #$43
        .byte   $4B
        jsr     L2032
        .byte   $44
        .byte   $4F
        .byte   $57
        lsr     $5420
        .byte   $4F
        jsr     L5453
        .byte   $4F
        bvc     L916A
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
L916A:  .byte   $54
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
L9187:  .byte   $9E
        .byte   $17
        bvc     L91D7
        eor     $41
        .byte   $53
        eor     $20
        .byte   $57
        eor     ($49,x)
        .byte   $54
        .byte   $FF
        php
        .byte   $1C
        bvc     L91D4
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
L91D4:  jsr     L2020
L91D7:  .byte   $FF
        sty     $4D1B
        .byte   $4F
        .byte   $3B
        eor     $FF
        sty     $201B
        jsr     L2020
        .byte   $FF
        asl     $1D
        bvc     L9225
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
        bvc     L925F
        .byte   $45
L9225:  .byte   $53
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
L925F:  .byte   $54
        eor     $53
        .byte   $54
        .byte   $FF
        pha
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        cmp     #$0A
        bcc     L9270
        clc
        adc     #$07
L9270:  adc     #$30
        ldy     #$00
        sta     ($02),y
        iny
        lda     #$00
        sta     ($02),y
        iny
        pla
        and     #$0F
        cmp     #$0A
        bcc     L9286
        clc
        adc     #$07
L9286:  adc     #$30
        sta     ($02),y
        iny
        lda     #$00
        sta     ($02),y
        rts

        ldy     #$00
L9292:  lda     L929C,y
        sta     $2000,y
        iny
        bne     L9292
        rts

L929C:  brk
        adc     a:$FF
        .byte   $04
        php
        .byte   $0C
        bpl     L92B9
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
L92B9:  .byte   $14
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
        bpl     L92F6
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
L92F6:  .byte   $02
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
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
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
        bcc     L93A6
        ldy     #$00
L93A6:  sty     $0689
        lda     L93C2,y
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

L93C2:  .byte   $DB
        eor     #$E0
        .byte   $1C
        .byte   $03
        .byte   $C3
L93C8:  pha
        lda     $AD
        clc
        adc     #$01
        sta     $AD
        lda     $AE
        adc     #$00
        sta     $AE
        pla
        rts

L93D8:  lda     $06E8
        sta     $AD
        lda     $06E9
        sta     $AE
        lda     #$00
        sta     $06EE
        tay
L93E8:  lda     ($AD),y
        jsr     L93C8
        and     #$07
        beq     L940A
        tay
        lda     L9443,y
        sta     $1E
        ldy     #$00
L93F9:  lda     ($AD),y
        jsr     L93C8
        bne     L93F9
        dec     $1E
        bpl     L93F9
        inc     $06EE
        jmp     L93E8

L940A:  dec     $06EE
        rts

L940E:  sta     $1D
        lda     $06E8
        sta     $AD
        lda     $06E9
        sta     $AE
        lda     $1D
        beq     L9440
        ldy     #$00
L9420:  lda     ($AD),y
        jsr     L93C8
        and     #$07
        beq     L9442
        tay
        lda     L9443,y
        sta     $1E
        ldy     #$00
L9431:  lda     ($AD),y
        jsr     L93C8
        bne     L9431
        dec     $1E
        bpl     L9431
        dec     $1D
        bne     L9420
L9440:  lda     #$01
L9442:  rts

L9443:  ora     ($02,x)
        .byte   $04
        php
        bpl     L9469
        rti

        .byte   $80
L944B:  ldy     #$00
        lda     ($AD),y
        sta     $1F
        lsr     a
        lsr     a
        lsr     a
        sta     $21
        lda     $1F
        and     #$07
        beq     L94D6
        tay
        lda     L9443,y
        sec
        sbc     #$01
        sta     $22
        lda     $06E4
        .byte   $85
L9469:  .byte   $1B
        lda     $06E5
        sta     $1C
        lda     $06E6
        sta     $1D
        lda     $06E7
        sta     $1E
        ldy     #$00
L947B:  dec     $21
        bmi     L948A
        lsr     $1B
        ror     $1C
        lsr     $1D
        ror     $1E
        jmp     L947B

L948A:  lda     $22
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
L94A2:  lda     ($AD),y
        jsr     L93C8
        bne     L94A2
        dec     $20
        bpl     L94A2
        lda     $1C
        cmp     $1E
        bne     L94B9
        lda     $05
        ora     #$10
        sta     $05
L94B9:  jsr     L9742
        lda     $05
        and     #$EF
        sta     $05
        lda     $22
        sec
        sbc     $1C
        sta     $20
        ldy     #$00
L94CB:  lda     ($AD),y
        jsr     L93C8
        bne     L94CB
        dec     $20
        bpl     L94CB
L94D6:  ldy     #$00
        lda     ($AD),y
        rts

L94DB:  jsr     L940E
        beq     L94F7
        lda     #$03
        sta     $068B
L94E5:  jsr     L944B
        beq     L94F7
        lda     $068B
        clc
        adc     #$03
        sta     $068B
        cmp     #$18
        bcc     L94E5
L94F7:  lda     #$03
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
        beq     L952A
        lda     #$20
        sta     $05
        jsr     L944B
        lda     #$00
        sta     $05
        lda     $06E8
        sta     $06EA
        lda     $06E9
        sta     $06EB
L952A:  rts

        lda     $06E4
        sta     $06E2
        lda     $06E5
        sta     $06E3
        lda     $B5
        and     #$08
        beq     L9548
        dec     $B1
        bpl     L9545
        lda     #$00
        sta     $B1
L9545:  clv
        bvc     L9557
L9548:  lda     $B5
        and     #$06
        beq     L9557
        lda     $B1
        cmp     $06EE
        bcs     L9557
        inc     $B1
L9557:  lda     $B5
        and     #$1E
        beq     L95A6
        lda     #$01
        sta     $05
        lda     $06EF
        jsr     L94DB
        lda     #$00
        sta     $05
        lda     $B5
        and     #$10
        beq     L9581
        lda     $05C0
        sta     $06E4
        lda     $05C1
        sta     $06E5
        lda     #$00
        sta     $B1
L9581:  lda     $B1
        cmp     $06EF
        bcs     L958E
        sta     $06EF
        clv
        bvc     L95A0
L958E:  lda     $06EF
        clc
        adc     #$06
        cmp     $B1
        bcs     L95A0
        lda     $B1
        sec
        sbc     #$06
        sta     $06EF
L95A0:  lda     $06EF
        jsr     L94DB
L95A6:  lda     $06EF
        bne     L95AF
        lda     #$3D
        bne     L95B1
L95AF:  lda     #$3C
L95B1:  ldy     #$00
        jsr     L8CBC
        lda     $06EE
        sec
        sbc     $06EF
        cmp     #$07
        bcc     L95C5
        lda     #$3E
        bne     L95C7
L95C5:  lda     #$3F
L95C7:  ldy     #$00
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
        bne     L95EF
        jmp     L96B7

L95EF:  tay
        lda     L9443,y
        sta     $1F
        sec
        sbc     #$01
        sta     $06ED
        lda     #$00
        sta     $06EC
        ldy     $21
L9602:  dey
        bmi     L960E
        asl     $06ED
        rol     $06EC
        jmp     L9602

L960E:  lda     $21
        and     #$0F
        asl     a
        tay
        lda     L977A,y
        sta     $1E
        lda     L977B,y
        sta     $1D
        lda     $B5
        and     #$C0
        beq     L9654
        jsr     L96B8
        lda     $06EC
        and     $06E4
        sta     $1D
        lda     $06ED
        and     $06E5
        sta     $1E
        ldy     $21
L9639:  dey
        bmi     L9643
        lsr     $1D
        ror     $1E
        jmp     L9639

L9643:  ldy     #$00
L9645:  lda     ($AD),y
        jsr     L93C8
        bne     L9645
        dec     $1E
        bpl     L9645
        lda     ($AD),y
        beq     L960E
L9654:  lda     $B5
        and     #$DE
        beq     L96B7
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
L96B7:  rts

L96B8:  and     #$80
        beq     L96F5
        lda     $06EC
        and     $06E4
        bne     L96E1
        lda     $06ED
        and     $06E5
        bne     L96E1
        lda     $06E4
        ora     $06EC
        sta     $06E4
        lda     $06E5
        ora     $06ED
        sta     $06E5
        clv
        bvc     L96F2
L96E1:  lda     $06E5
        sec
        sbc     $1E
        sta     $06E5
        lda     $06E4
        sbc     $1D
        sta     $06E4
L96F2:  clv
        bvc     L9731
L96F5:  lda     $06E4
        and     $06EC
        cmp     $06EC
        bne     L9720
        lda     $06E5
        and     $06ED
        cmp     $06ED
        bne     L9720
        lda     $06E5
        eor     $06ED
        sta     $06E5
        lda     $06E4
        eor     $06EC
        sta     $06E4
        clv
        bvc     L9731
L9720:  lda     $06E5
        clc
        adc     $1E
        sta     $06E5
        lda     $06E4
        adc     $1D
        sta     $06E4
L9731:  rts

L9732:  lda     $068B
        lsr     a
        ora     #$10
        sta     $AB
        lda     #$08
        ror     a
        sta     $AA
        jmp     L9752

L9742:  lda     $068B
        clc
        adc     #$01
        lsr     a
        ora     #$10
        sta     $AB
        lda     #$0C
        ror     a
        sta     $AA
L9752:  ldy     #$00
        ldx     #$00
L9756:  lda     ($AD),y
        beq     L9779
        lda     $05
        and     #$01
        beq     L9769
        lda     #$00
        sta     ($AA,x)
        inc     $AA
        clv
        bvc     L9771
L9769:  lda     ($AD),y
        sta     ($AA,x)
        inc     $AA
        lda     $05
L9771:  sta     ($AA,x)
        inc     $AA
        iny
        jmp     L9756

L9779:  rts

L977A:  .byte   $01
L977B:  brk
        .byte   $02
        brk
        .byte   $04
        brk
        php
        brk
        bpl     L9784
L9784:  jsr     L4000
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
        bpl     L9795
L9795:  jsr     L4000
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

        bvc     L9848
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
L9848:  .byte   $53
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

        bvc     L98C1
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
        lsr     $5355
        jsr     L4441
        .byte   $44
        eor     $3B
        brk
        lsr     $204F
        .byte   $42
        .byte   $4F
        lsr     $5355
        .byte   $20
        .byte   $41
L98C1:  .byte   $44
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
        jsr     L2031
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
        eor     $5345,y
        brk
        adc     $5541,y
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
        eor     $5345,y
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
        eor     $5345,y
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
        eor     $5345,y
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
        eor     $5345,y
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
L9A48:  ldx     #$17
        jsr     LB4B2
        lda     $09
        beq     L9A48
        lda     #$00
        sta     $09
        lda     $08BC
        and     #$E0
        cmp     #$E0
        bne     L9A63
        lda     #$02
        sta     a:$C1
L9A63:  lda     $08
        beq     L9A80
        lda     $55
        cmp     $54
        bne     L9A80
        lda     $6E
        cmp     #$FF
        bne     L9A80
        lda     $6D
        cmp     $6C
        bne     L9A80
        lda     $58
        bpl     L9A80
        jmp     L829B

L9A80:  lda     $58
        and     #$0C
        cmp     #$0C
        beq     L9A90
        lda     #$01
        sta     $15
        lda     #$10
        sta     $16
L9A90:  lda     $58
        and     #$04
        beq     L9AAA
        dec     $15
        bpl     L9A48
        lda     $16
        sta     $15
        cmp     #$03
        bcc     L9AA6
        sbc     #$02
        bne     L9AA8
L9AA6:  lda     #$01
L9AA8:  sta     $16
L9AAA:  jsr     LD6DB
        jsr     LC247
        lda     $06A2
        bne     L9B2A
        lda     $43
        bne     L9B24
        lda     $06A5
        bne     L9B1E
        jsr     LCB42
        jsr     LA49B
        jsr     LC15C
        jsr     LC564
        lda     $08
        cmp     #$FE
        beq     L9B1B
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
        bne     L9B00
        ldx     #$00
        jsr     LA02E
L9B00:  lda     $36
        bne     L9B09
        ldx     #$01
        jsr     LA02E
L9B09:  lda     $35
        bne     L9B12
        ldx     #$00
        jsr     L9BD0
L9B12:  lda     $36
        bne     L9B1B
        ldx     #$01
        jsr     L9BD0
L9B1B:  clv
        bvc     L9B21
L9B1E:  jsr     LBD38
L9B21:  clv
        bvc     L9B27
L9B24:  jsr     LBBF2
L9B27:  jsr     LB605
L9B2A:  jmp     L9A48

L9B2D:  lda     $29,x
        and     #$FD
        cpx     #$00
        beq     L9B3C
        ldy     $0619
        cpy     #$03
        bcs     L9B40
L9B3C:  ldy     $08
        beq     L9B41
L9B40:  rts

L9B41:  tay
        lda     $27,x
        sta     $1B
        and     #$08
        beq     L9B5B
        lda     $0622,x
        clc
        adc     #$01
        sta     $0622,x
        cmp     #$0B
        bcc     L9B60
        tya
        ora     #$08
        tay
L9B5B:  lda     #$00
        sta     $0622,x
L9B60:  lda     $1B
        and     #$04
        beq     L9B77
        lda     $0624,x
        clc
        adc     #$01
        sta     $0624,x
        cmp     #$0B
        bcc     L9B7C
        tya
        ora     #$04
        tay
L9B77:  lda     #$00
        sta     $0624,x
L9B7C:  lda     $1B
        and     #$01
        beq     L9B93
        lda     $0626,x
        clc
        adc     #$01
        sta     $0626,x
        cmp     #$1D
        bcc     L9B98
        tya
        ora     #$01
        tay
L9B93:  lda     #$00
        sta     $0626,x
L9B98:  lda     $1B
        and     #$0E
        cmp     #$02
        bne     L9BC9
        lda     $062A,x
        clc
        adc     #$01
        sta     $062A,x
        cmp     $062C,x
        bcc     L9BC7
        tya
        ora     #$02
        sta     $1B
        lda     $062C,x
        cmp     #$02
        bcc     L9BBD
        dec     $062C,x
L9BBD:  jsr     LB5A4
        ldy     $1B
L9BC2:  lda     #$00
        sta     $062A,x
L9BC7:  tya
        rts

L9BC9:  lda     #$06
        sta     $062C,x
        bne     L9BC2
L9BD0:  ldy     $08
        beq     L9BD9
        cpy     #$FC
        beq     L9BD9
L9BD8:  rts

L9BD9:  lda     $95,x
        bne     L9BD8
        lda     $77,x
        beq     L9BE8
        lda     $8B,x
        bne     L9BE9
        jmp     LB2D2

L9BE8:  rts

L9BE9:  jsr     L9B2D
        sta     $20
        dec     $91,x
        bne     L9BF9
        ora     #$02
        sta     $20
        jsr     LB5A4
L9BF9:  lda     $20
        and     #$0F
        beq     L9BD8
        jsr     L9DFA
        jsr     L9EC0
        lda     $20
        and     #$08
        beq     L9C19
        dec     $89,x
        jsr     L9F2A
        bcs     L9C19
        lda     #$09
        sta     $0622,x
        inc     $89,x
L9C19:  lda     $20
        and     #$04
        beq     L9C2D
        inc     $89,x
        jsr     L9F2A
        bcs     L9C2D
        lda     #$09
        sta     $0624,x
        dec     $89,x
L9C2D:  lda     $20
        and     #$01
        beq     L9C50
        lda     $8F,x
        sta     $1F
        clc
        adc     #$01
        and     #$03
        sta     $8F,x
        jsr     L9F2A
        bcs     L9C50
        dec     $89,x
        jsr     L9F2A
        bcs     L9C50
        inc     $89,x
        lda     $1F
        sta     $8F,x
L9C50:  lda     $20
        and     #$02
        beq     L9C8C
        inc     $87,x
        jsr     L9F2A
        bcs     L9C8C
        dec     $87,x
        jsr     L9EE8
        jsr     LB4F1
        lda     #$00
        sta     $8B,x
        lda     $87,x
        cmp     #$06
        bcs     L9C78
        stx     $064D
        jsr     L9CF3
        jmp     L9C8F

L9C78:  lda     #$12
        jsr     LE659
        lda     $99
        clc
        adc     #$01
        sta     $93,x
        jmp     L9C8F

        lda     #$07
        sta     $062C,x
L9C8C:  jsr     L9EE8
L9C8F:  jsr     L9E8F
        ldy     #$00
        sty     $05
        lda     #$07
        sta     $1B
L9C9A:  ldx     #$08
L9C9C:  lda     $0110,y
        cmp     $0148,y
        bne     L9CB8
        iny
        dex
        bne     L9C9C
L9CA8:  lda     $9D
        clc
        adc     #$80
        sta     $9D
        bcc     L9CB3
        inc     $9E
L9CB3:  dec     $1B
        bne     L9C9A
        rts

L9CB8:  sty     $1D
        stx     $1C
L9CBC:  sty     $1E
L9CBE:  iny
        dex
        beq     L9CCC
        lda     $0110,y
        cmp     $0148,y
        beq     L9CBE
        bne     L9CBC
L9CCC:  lda     #$48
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

L9CF3:  stx     $064D
        lda     $069B,x
        beq     L9D0A
        lda     #$18
        sta     $069F,x
        lda     #$00
        sta     $069B,x
        lda     #$04
        sta     $35,x
        rts

L9D0A:  lda     #$00
        bit     $0B
        bpl     L9D1A
        sta     $77
        sta     $78
        lda     #$0C
        sta     $4E
        sta     $4F
L9D1A:  lda     #$00
        sta     $77,x
        lda     #$0C
        sta     $4E,x
        cpx     #$01
        bne     L9D36
        lda     #$00
        sta     $A1
        sta     $A2
        sta     $A3
        sta     $A4
        sta     $A5
        sta     $A6
        sta     $A7
L9D36:  lda     #$07
        cpx     #$00
        bne     L9D42
        sta     $0670
        clv
        bvc     L9D45
L9D42:  sta     $0672
L9D45:  lda     $0618
        sta     $50
        lda     $08
        bne     L9D51
        jsr     LF105
L9D51:  lda     $77
        ora     $78
        bne     L9D5F
        lda     #$09
        jsr     LE659
        clv
        bvc     L9D66
L9D5F:  lda     #$00
        sta     $0619
        sta     $0B
L9D66:  lda     #$01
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
L9D96:  php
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
        bcs     L9DF1
        sta     $1C
        and     #$F0
        bne     L9DD8
        lda     $1C
        bne     L9DC4
        sta     $0100,x
        clv
        bvc     L9DD5
L9DC4:  cmp     #$08
        bne     L9DCD
        lda     $6523
        bne     L9DD0
L9DCD:  lda     $6521
L9DD0:  sta     $0100,x
        lda     #$F0
L9DD5:  clv
        bvc     L9DEC
L9DD8:  lda     $1C
        and     #$0F
        clc
        adc     $6505
        sta     $0100,x
        lda     $1C
        beq     L9DEC
        and     #$70
        clc
        adc     #$70
L9DEC:  inx
        sta     $0100,x
        inx
L9DF1:  iny
        dec     $1B
        bne     L9D96
        txa
        lsr     a
        tax
        rts

L9DFA:  stx     $1E
        bit     $0B
        bpl     L9E02
        ldx     #$02
L9E02:  lda     L9E8C,x
        sta     $1C
        lda     L9E83,x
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
        bcc     L9E1F
        inc     $1C
L9E1F:  lda     $89,x
        sec
        sbc     #$02
        bpl     L9E28
        lda     #$00
L9E28:  sta     $9A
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
        adc     L9E80,x
        bcc     L9E4D
        inc     $9E
L9E4D:  clc
        adc     $1F
        sta     $9D
        bcc     L9E56
        inc     $9E
L9E56:  ldx     #$00
        ldy     #$00
L9E5A:  lda     ($1B),y
        sta     $0110,x
        sta     $0148,x
        inc     $1B
        bne     L9E68
        inc     $1C
L9E68:  inx
        txa
        and     #$07
        bne     L9E79
        lda     $1B
        clc
        adc     #$08
        sta     $1B
        bcc     L9E79
        inc     $1C
L9E79:  cpx     #$38
        bcc     L9E5A
        ldx     $1E
        rts

L9E80:  .byte   $82
        .byte   $B2
        .byte   $10
L9E83:  .byte   $0F
        .byte   $0F
        ora     ($88),y
        clv
        .byte   $14
        .byte   $12
        .byte   $12
        .byte   $14
L9E8C:  .byte   $02
        .byte   $04
        .byte   $02
L9E8F:  lda     $9B
        sta     $1B
        lda     $9C
        sta     $1C
        stx     $1E
        ldx     #$00
        ldy     #$00
L9E9D:  lda     $0148,x
        sta     ($1B),y
        inc     $1B
        bne     L9EA8
        inc     $1C
L9EA8:  inx
        txa
        and     #$07
        bne     L9EB9
        lda     $1B
        clc
        adc     #$08
        sta     $1B
        bcc     L9EB9
        inc     $1C
L9EB9:  cpx     #$38
        bcc     L9E9D
        ldx     $1E
        rts

L9EC0:  jsr     L9F6C
L9EC3:  asl     $1B
        bcc     L9ECC
        lda     #$00
        sta     $0148,x
L9ECC:  inx
        dey
        beq     L9EE5
        tya
        and     #$03
        bne     L9EC3
        txa
        clc
        adc     #$04
        tax
        cpy     #$08
        bne     L9EE2
        lda     $1C
        sta     $1B
L9EE2:  jmp     L9EC3

L9EE5:  ldx     $1D
        rts

L9EE8:  jsr     L9F6C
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
L9EFB:  asl     $1B
        bcc     L9F0E
        sty     $59
        ldy     $1E
        lda     L9FAE,y
        sta     $0148,x
        iny
        sty     $1E
        ldy     $59
L9F0E:  inx
        dey
        beq     L9F27
        tya
        and     #$03
        bne     L9EFB
        txa
        clc
        adc     #$04
        tax
        cpy     #$08
        bne     L9F24
        lda     $1C
        sta     $1B
L9F24:  jmp     L9EFB

L9F27:  ldx     $1D
        rts

L9F2A:  jsr     L9F6C
        lda     #$FF
        sta     $0A
L9F31:  asl     $1B
        bcc     L9F3C
        lda     $0148,x
        beq     L9F3C
        stx     $0A
L9F3C:  inx
        dey
        beq     L9F55
        tya
        and     #$03
        bne     L9F31
        txa
        clc
        adc     #$04
        tax
        cpy     #$08
        bne     L9F52
        lda     $1C
        sta     $1B
L9F52:  jmp     L9F31

L9F55:  ldx     $1D
        lda     $0A
        bpl     L9F5E
        sec
        bcs     L9F6B
L9F5E:  lsr     a
        lsr     a
        lsr     a
        clc
        adc     $99
        sbc     #$1A
        eor     #$FF
        sta     $0A
        clc
L9F6B:  rts

L9F6C:  lda     $8B,x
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

L9FAE:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        bpl     L9FD1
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
L9FD1:  and     $23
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
