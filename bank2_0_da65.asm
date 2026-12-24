; da65 V2.19 - Git 2fa92f9
; Created:    2026-12-25 03:03:16
; Input file: rom\bank2_0.bin
; Page:       1


        .setcpu "6502"

L0000           := $0000
L0008           := $0008
L0108           := $0108
L01C0           := $01C0
L01E0           := $01E0
L0208           := $0208
L0308           := $0308
L0408           := $0408
L0508           := $0508
L0608           := $0608
L0708           := $0708
L0808           := $0808
L0810           := $0810
L0908           := $0908
L0A08           := $0A08
L0B08           := $0B08
L0C08           := $0C08
L0D08           := $0D08
L0E08           := $0E08
L0F08           := $0F08
L1008           := $1008
L1108           := $1108
L1208           := $1208
L1308           := $1308
L1408           := $1408
L1508           := $1508
L1608           := $1608
L1708           := $1708
L1808           := $1808
L1908           := $1908
L1A08           := $1A08
L1B08           := $1B08
L1C08           := $1C08
L1D08           := $1D08
L1E08           := $1E08
L1F08           := $1F08
L2001           := $2001
L2031           := $2031
L2032           := $2032
L3033           := $3033
L3034           := $3034
L3100           := $3100
L3533           := $3533
L3534           := $3534
L3B47           := $3B47
L3B4F           := $3B4F
L5015           := $5015
L5017           := $5017
L5420           := $5420
L5441           := $5441
L5445           := $5445
L5941           := $5941
L6C3D           := $6C3D
L6CCD           := $6CCD
L8008           := $8008
L822E           := $822E
L829C           := $829C
L84FF           := $84FF
L8618           := $8618
L870A           := $870A
L878B           := $878B
L883B           := $883B
L88AA           := $88AA
L88C0           := $88C0
L8946           := $8946
L8BCE           := $8BCE
L8BE4           := $8BE4
L8BEC           := $8BEC
L8BF4           := $8BF4
L8BFC           := $8BFC
L8C89           := $8C89
L8CA0           := $8CA0
L8CBC           := $8CBC
L9264           := $9264
L9290           := $9290
L939C           := $939C
L94FD           := $94FD
L952B           := $952B
LC0FF           := $C0FF
LC68F           := $C68F
LC858           := $C858
LC8A1           := $C8A1
LD5B8           := $D5B8
LD5C2           := $D5C2
LD670           := $D670
LE649           := $E649
LE659           := $E659
LE661           := $E661
LEE7C           := $EE7C
LEECE           := $EECE
LF1D4           := $F1D4
        sei
        jmp     L8008

        asl     a:$D7
        .byte   $80
        cld
        ldx     #$FF
        txs
        lda     #$00
        sta     $280F
        sta     $281F
L4014:  clc
        adc     #$01
        cmp     #$07
        bne     L4014
        sta     $280F
        sta     $281F
        lda     #$00
        ldy     #$07
L4025:  sta     $2800,y
        sta     $2810,y
        dey
        bpl     L4025
        lda     #$00
        ldx     #$00
L4032:  sta     L0000,x
        sta     $0100,x
        sta     $0200,x
        sta     $0300,x
        sta     $0400,x
        sta     $0500,x
        sta     $0600,x
        sta     $0700,x
        sta     $0800,x
        sta     $0900,x
        sta     $0A00,x
        sta     $0B00,x
        sta     $0C00,x
        sta     $0D00,x
        sta     $0E00,x
        sta     $0F00,x
        sta     $1000,x
        sta     $1100,x
        sta     $1200,x
        sta     $1300,x
        sta     $1400,x
        sta     $1500,x
        sta     $1600,x
        sta     $1700,x
        sta     $1800,x
        sta     $1900,x
        sta     $1A00,x
        sta     $1B00,x
        sta     $1C00,x
        sta     $1D00,x
        sta     $1E00,x
        sta     $1F00,x
        sta     $2000,x
        sta     $3000
        inx
        bne     L4032
        sta     $280B
        bit     $2808
        bmi     L40A8
        jsr     LE649
        jmp     LE661

L40A8:  ldx     #$00
L40AA:  lda     L0000,x
        beq     L40B1
        jsr     L8BE4
L40B1:  ldy     #$00
        sec
L40B4:  tya
        rol     a
        tay
        sta     L0000,x
        eor     L0000,x
        beq     L40C0
        jmp     L8BEC

L40C0:  bcc     L40B4
        ldy     #$FF
        clc
L40C5:  tya
        rol     a
        tay
        sta     L0000,x
        eor     L0000,x
        beq     L40D1
        jmp     L8BF4

L40D1:  bcs     L40C5
        sta     $3000
        inx
        bne     L40AA
L40D9:  inc     L0000,x
        beq     L40E2
        lda     L0000,x
        jmp     L8BFC

L40E2:  inx
        bne     L40D9
        sta     $3000
        ldx     #$FF
        txs
        lda     #$00
        sta     $AF
        sta     $AD
        sta     $AE
L40F3:  inc     $AE
        ldy     #$00
L40F7:  lda     ($AD),y
        beq     L40FE
        jsr     L8BCE
L40FE:  ldx     #$00
        sec
L4101:  txa
        rol     a
        tax
        sta     ($AD),y
        eor     ($AD),y
        beq     L410E
        jsr     L8BCE
        sec
L410E:  bcc     L4101
        ldx     #$FF
        clc
L4113:  txa
        rol     a
        tax
        sta     ($AD),y
        eor     ($AD),y
        beq     L4120
        jsr     L8BCE
        clc
L4120:  bcs     L4113
        sta     $3000
        iny
        bne     L40F7
L4128:  lda     ($AD),y
        clc
        adc     #$01
        sta     ($AD),y
        beq     L4134
        jsr     L8BCE
L4134:  iny
        bne     L4128
        sta     $3000
        .byte   $A5
L413B:  ldx     $20C9
        bcc     L40F3
        .byte   $20
        .byte   $90
L4142:  .byte   $92
        lda     #$00
        sta     $B0
        sta     $5E
        lda     $AF
        and     #$03
        beq     L417C
        .byte   $29
L4150:  .byte   $02
        beq     L415C
        lda     #$2F
        sta     $5E
        lda     #$03
        clv
        bvc     L415E
L415C:  lda     #$02
L415E:  ldy     #$00
        jsr     L8CBC
        lda     $AF
        and     #$01
        beq     L4172
        lda     #$0F
        sta     $5E
        lda     #$01
        clv
        bvc     L4174
L4172:  lda     #$00
L4174:  ldy     #$00
        jsr     L8CBC
        clv
        bvc     L417E
L417C:  inc     $B0
L417E:  lda     #$17
        ldy     #$00
        jsr     L8CBC
        lda     #$24
        ldy     #$00
        jsr     L8CBC
        ldx     #$0F
        .byte   $A9
L418F:  .byte   $FF
L4190:  sta     $2000,x
        dex
        bpl     L4190
        lda     #$00
        sta     $2000
        inc     $B0
        jmp     L822E

        lda     $5E
        beq     L41C5
        and     #$10
        bne     L41AD
        lda     #$A8
        clv
        bvc     L41AF
L41AD:  lda     #$00
L41AF:  dec     $5E
        bne     L41B5
        lda     #$00
L41B5:  sta     $2800
        sta     $2801
        lda     $5E
        cmp     #$1F
        bne     L41C5
        lda     #$13
        sta     $5E
L41C5:  lda     $B5
        and     #$08
        beq     L41D5
        lda     #$00
        sta     $2800
        sta     $2801
        dec     $B0
L41D5:  jmp     L822E

        lda     #$00
        sta     $2800
        sta     $2801
        lda     #$25
        ldy     #$00
        jsr     L8CBC
        jsr     LD5B8
        lda     #$00
        ldx     #$40
        ldy     #$40
        jsr     L8CA0
        clc
        adc     $6000
        pha
        jsr     LD5C2
        pla
        ldx     #$40
        ldy     #$C0
L4200:  jsr     L8CA0
        clc
        adc     $6000
        cmp     #$FF
        beq     L4223
        ldy     #$24
        sty     $02
        ldy     #$12
        sty     $03
        jsr     L9264
        lda     $AF
        ora     #$04
        sta     $AF
        lda     #$04
        ldy     #$00
L4220:  jsr     L8CBC
L4223:  jsr     LD5C2
        lda     $AF
        and     #$0C
        bne     L422E
        inc     $B0
L422E:  lda     $B2
        sta     $B6
        sta     $280B
        ldx     $2808
        stx     $B2
        eor     #$FF
        and     $B2
        sta     $B4
        lda     $B3
        sta     $B7
        sta     $281B
        ldx     $2818
        stx     $B3
        eor     #$FF
        and     $B3
        sta     $B5
        ldx     #$07
L4254:  lda     $B3
        and     $82F2,x
        bne     L4261
        lda     #$00
        sta     $B8,x
        beq     L427C
L4261:  inc     $B8,x
        lda     $B8,x
        cmp     $82FA,x
        bcc     L4271
        lda     $B5
        ora     $82F2,x
        sta     $B5
L4271:  lda     $B5
        and     $82F2,x
        beq     L427C
        lda     #$00
        sta     $B8,x
L427C:  dex
        bpl     L4254
L427F:  sta     $280B
        bit     $2808
        bvc     L427F
L4287:  lda     $AC
        bne     L4293
        sta     $280B
        bit     $2808
        .byte   $70
L4292:  .byte   $F4
L4293:  lda     #$00
        sta     $AC
        .byte   $A5
L4298:  .byte   $B2
        bmi     L429F
        sei
        jmp     L829C

L429F:  sta     $3000
        lda     $B5
        and     #$01
        beq     L42B5
        lda     $B0
        clc
        adc     #$01
        cmp     #$17
        bcc     L42B3
        lda     #$03
L42B3:  sta     $B0
L42B5:  lda     $B0
        asl     a
        tay
        lda     $82C3,y
        pha
        lda     $82C2,y
        pha
        rts

        .byte   $07
        .byte   $80
        .byte   $9F
        sta     ($D7,x)
        sta     ($01,x)
        .byte   $83
        and     ($83,x)
        .byte   $5C
        .byte   $83
        txa
        .byte   $83
        lda     ($83),y
        rol     $84
        and     $6084,x
        sty     $BE
        sty     $DC
        sty     $0F
        sta     $55
        sta     $67
        sta     $93
        sta     $A7
        sta     $36
        stx     $56
        stx     $E9
        stx     $56
        stx     $0E
        .byte   $8B
        .byte   $5B
        .byte   $8B
        ora     ($02,x)
        .byte   $04
        php
        bpl     L4318
        rti

        .byte   $80
        .byte   $3C
        asl     $1E1E,x
        asl     $1E1E,x
        asl     $2078,x
        bcc     L4298
        jsr     LE649
        lda     #$00
        sta     $5E
        sta     $5F
        .byte   $20
        clc
L4311:  stx     $A9
        asl     $A0,x
        brk
        .byte   $20
        .byte   $BC
L4318:  sty     $17A9
        ldy     #$00
        jsr     L8CBC
        inc     $B0
        lda     $B2
        ldx     #$06
L4326:  asl     a
        bcs     L432E
        ldy     #$00
        clv
        bvc     L4330
L432E:  ldy     #$10
L4330:  pha
        txa
        pha
        jsr     L8CBC
        pla
        tax
        pla
        inx
        cpx     #$0E
        bcc     L4326
        lda     $B3
        ldx     #$0E
L4342:  asl     a
        bcs     L434A
L4345:  ldy     #$00
        clv
        bvc     L434C
L434A:  ldy     #$10
L434C:  pha
        txa
        pha
        jsr     L8CBC
        pla
L4353:  tax
        pla
        inx
        cpx     #$16
        bcc     L4342
        jmp     L822E

        lda     #$00
        sta     $5E
        sta     $5F
        jsr     L8618
        jsr     LEECE
        lda     #$17
        ldy     #$00
        jsr     L8CBC
        lda     #$27
        ldy     #$00
        jsr     L8CBC
        lda     #$28
        ldy     #$00
        jsr     L8CBC
        jsr     LC68F
        lda     #$03
        sta     $20B1
        inc     $B0
        jmp     L822E

        lda     $B3
        and     #$84
        cmp     #$84
        bne     L43AF
        lda     $B5
        and     #$10
        beq     L43AF
        lda     #$29
        ldy     #$00
        jsr     L8CBC
        lda     #$02
        jsr     LF1D4
        lda     #$2A
        ldy     #$00
        jsr     L8CBC
        jsr     LC68F
L43AF:  jmp     L822E

        lda     #$00
        sta     $B1
        sta     $5E
        sta     $5F
        jsr     L8618
        lda     #$00
        sta     $2010
        lda     #$10
        sta     $2011
        lda     #$C0
        sta     $2020
        lda     #$DB
        sta     $2021
        lda     #$C0
        sta     $2030
        lda     #$18
        sta     L2031
        lda     #$36
        ldy     #$B0
        jsr     L8CBC
        lda     #$3A
        ldy     #$00
        jsr     L8CBC
        lda     #$3B
        ldy     #$00
        jsr     L8CBC
        lda     #$40
        ldy     #$00
        jsr     L8CBC
        lda     #$41
        ldy     #$00
        jsr     L8CBC
        lda     $08BC
        sta     $05C1
        sta     $06E5
        lda     $EB25
        sta     $06E7
        lda     #$00
        sta     $06E4
        sta     $06E6
        lda     #$9A
        sta     $06E8
        lda     #$97
        sta     $06E9
        .byte   $20
L4420:  sbc     $E694,x
        bcs     *+78
        rol     $AD82
        ldy     $8D08,x
        sbc     $06
        lda     #$00
        sta     $06E4
        jsr     L952B
        lda     $06E5
        sta     $08BC
        jmp     L822E

        lda     $08BC
        cmp     $05C1
        beq     L445C
        lda     #$01
        jsr     LEE7C
        cli
L444C:  sta     $3000
        lda     $6C
        cmp     $6D
        bne     L4459
        lda     $6E
        cmp     #$FF
L4459:  bne     L444C
        sei
L445C:  inc     $B0
        jmp     L822E

        lda     #$00
        sta     $B1
        sta     $5E
        sta     $5F
        jsr     L8618
        lda     #$37
        ldy     #$B0
        jsr     L8CBC
        lda     #$3A
        ldy     #$00
        jsr     L8CBC
        lda     #$3B
        ldy     #$00
        jsr     L8CBC
        lda     #$40
        ldy     #$00
        jsr     L8CBC
        lda     #$41
        ldy     #$00
        jsr     L8CBC
        lda     $08BA
        sta     $05C0
        sta     $06E4
        lda     $08BB
        sta     $05C1
        sta     $06E5
        lda     $EB26
        sta     $06E6
        lda     $EB27
        sta     $06E7
        lda     #$5A
        sta     $06E8
        lda     #$99
        sta     $06E9
        jsr     L94FD
        inc     $B0
        jmp     L822E

        lda     $08BA
        sta     $06E4
        lda     $08BB
        sta     $06E5
        jsr     L952B
        lda     $06E5
        sta     $08BB
        lda     $06E4
        sta     $08BA
        jmp     L822E

        lda     $08BA
        cmp     $05C0
        bne     L44ED
        lda     $08BB
        cmp     $05C1
        beq     L4503
L44ED:  lda     #$01
        jsr     LEE7C
        cli
L44F3:  sta     $3000
        lda     $6C
        cmp     $6D
        bne     L4500
        lda     $6E
        cmp     #$FF
L4500:  bne     L44F3
        sei
L4503:  inc     $B0
        jmp     L822E

        .byte   $80
        rti

        jsr     L0810
        .byte   $04
        .byte   $02
        ora     ($A9,x)
        brk
        sta     $B1
        sta     $5E
        sta     $5F
        jsr     L8618
        lda     #$38
        ldy     #$B0
        jsr     L8CBC
        lda     #$42
        ldy     #$00
        jsr     L8CBC
        lda     #$43
        ldy     #$00
        jsr     L8CBC
        lda     #$00
        sta     $05C1
        sta     $08FA
        sta     $06E4
L453B:  sta     $06E5
        sta     $06E6
        sta     $06E7
        lda     #$BA
        sta     $06E8
        lda     #$99
        .byte   $8D
L454C:  sbc     #$06
L454E:  jsr     L94FD
        inc     $B0
L4553:  .byte   $4C
L4554:  .byte   $2E
L4555:  .byte   $82
        lda     $08FA
        sta     $06E5
        jsr     L952B
        lda     $06E5
        sta     $08FA
        jmp     L822E

        lda     $08FA
        and     #$07
        beq     L458F
        lda     #$39
        ldy     #$B0
        jsr     L8CBC
        lda     $08FA
        and     #$07
        jsr     LF1D4
        cli
L457F:  sta     $3000
        lda     $6C
        cmp     $6D
        bne     L458C
        lda     $6E
        cmp     #$FF
L458C:  bne     L457F
        sei
L458F:  inc     $B0
        jmp     L822E

        lda     #$FF
        sta     $0689
        jsr     L939C
        lda     $B5
        ora     #$04
        sta     $B5
        lda     #$FF
        sta     $9B
        inc     $B0
        lda     $B5
        and     #$08
        beq     L45B6
        dec     $9B
        bpl     L45B6
        lda     #$08
        sta     $9B
L45B6:  lda     $B5
        and     #$04
        beq     L45C8
        inc     $9B
        lda     $9B
        cmp     #$09
        bcc     L45C8
        lda     #$00
        sta     $9B
L45C8:  lda     $B5
        and     #$10
        beq     L45D1
        jsr     L939C
L45D1:  lda     $B5
        and     #$0C
        beq     L460C
        ldy     $9B
        lda     $860F,y
        sta     $5E
        lda     #$00
        sta     $5F
        jsr     L8618
        lda     #$17
        ldy     #$00
        jsr     L8CBC
        lda     #$18
        ldy     #$00
        jsr     L8CBC
        lda     #$19
        ldy     #$00
        jsr     L8CBC
        lda     #$1A
        ldy     #$00
        jsr     L8CBC
        lda     $0689
        clc
        adc     #$1C
        ldy     #$60
        jsr     L8CBC
L460C:  jmp     L822E

        bpl     L4690
        adc     $797E,x
        .byte   $7A
        .byte   $7B
        .byte   $7C
        .byte   $0F
        lda     #$00
        sta     $AA
        lda     #$10
        sta     $AB
L4620:  ldy     #$00
L4622:  lda     $5E
        sta     ($AA),y
        iny
        lda     $5F
        sta     ($AA),y
        iny
        bne     L4622
        inc     $AB
        lda     $AB
        cmp     #$20
        bcc     L4620
        rts

        jsr     L9290
        lda     #$00
        sta     $5E
        sta     $5F
        jsr     L8618
        lda     #$5A
L4645:  sta     $AD
        lda     #$86
        sta     $AE
        jsr     L870A
        lda     #$1B
        ldy     #$00
        jsr     L8CBC
        inc     $B0
        jmp     L822E

        .byte   $2F
        .byte   $FF
        bpl     L469D
        .byte   $FF
        bpl     L4690
        .byte   $FF
        bpl     L46A3
        .byte   $FF
        bpl     L4696
        .byte   $FF
        bpl     L46A9
        .byte   $FF
        bpl     L469C
        .byte   $FF
        bpl     L46AF
        .byte   $FF
        bpl     L46A2
        .byte   $FF
        bpl     L46B5
        .byte   $FF
        bpl     L46A8
        .byte   $FF
        bpl     L46BB
        .byte   $FF
        bpl     L46AE
        .byte   $FF
        bpl     L46C1
        .byte   $FF
        bpl     L46B4
        .byte   $FF
        bpl     L46C7
        .byte   $FF
        bpl     L46BA
        .byte   $FF
        .byte   $10
L468D:  .byte   $4F
        .byte   $FF
        .byte   $10
L4690:  .byte   $2F
        .byte   $FF
        bpl     L46E3
        .byte   $FF
        .byte   $10
L4696:  .byte   $2F
        .byte   $FF
        bpl     L46E9
        .byte   $FF
        .byte   $10
L469C:  .byte   $2F
L469D:  .byte   $FF
        bpl     L46EF
        .byte   $FF
        .byte   $10
L46A2:  .byte   $2F
L46A3:  .byte   $FF
        bpl     L46F5
        .byte   $FF
        .byte   $10
L46A8:  .byte   $2F
L46A9:  .byte   $FF
        bpl     L46FB
        .byte   $FF
        .byte   $10
L46AE:  .byte   $2F
L46AF:  .byte   $FF
        bpl     L4701
        .byte   $FF
        .byte   $10
L46B4:  .byte   $2F
L46B5:  .byte   $FF
        bpl     L4707
        .byte   $FF
        .byte   $10
L46BA:  .byte   $2F
L46BB:  .byte   $FF
        bpl     L471D
        .byte   $FF
        bpl     L46F0
L46C1:  .byte   $FF
        bpl     L4723
        .byte   $FF
        bpl     L46F6
L46C7:  .byte   $FF
        bpl     L4729
        .byte   $FF
        bpl     L46FC
        .byte   $FF
        bpl     L472F
        .byte   $FF
        bpl     L4702
        .byte   $FF
        bpl     L4735
        .byte   $FF
        bpl     L4708
        .byte   $FF
        bpl     L473B
        .byte   $FF
L46DD:  bpl     L470E
        .byte   $FF
        bpl     L4741
        .byte   $FF
L46E3:  bpl     L4714
        .byte   $FF
        bpl     L4747
        .byte   $FF
L46E9:  bpl     L468D
        brk
L46EC:  txa
        .byte   $9D
        brk
L46EF:  .byte   $20
L46F0:  inx
        bne     L46EC
        lda     #$97
L46F5:  .byte   $85
L46F6:  lda     $87A9
        sta     $AE
L46FB:  .byte   $20
L46FC:  asl     a
        .byte   $87
        lda     #$22
        .byte   $A0
L4701:  brk
L4702:  jsr     L8CBC
        inc     $B0
L4707:  .byte   $4C
L4708:  rol     $A982
        brk
        sta     $5E
L470E:  sta     $5F
        jsr     L8618
        .byte   $A9
L4714:  dey
        sta     $AA
        lda     #$11
        sta     $AB
        ldx     #$00
L471D:  lda     #$01
        .byte   $8D
L4720:  .byte   $8B
        .byte   $06
L4722:  .byte   $A0
L4723:  brk
L4724:  dec     $068B
        bne     L474F
L4729:  lda     ($AD,x)
        sta     $5E
        .byte   $20
        .byte   $8B
L472F:  .byte   $87
        lda     ($AD,x)
        sta     $068A
L4735:  jsr     L878B
        lda     ($AD,x)
        .byte   $8D
L473B:  .byte   $8B
        asl     $20
        .byte   $8B
        .byte   $87
        .byte   $A5
L4741:  lsr     $F029,x
        sta     $5F
        .byte   $A5
L4747:  lsr     $0F29,x
        sta     $5E
        clv
        bvc     L4764
L474F:  lda     $5E
        clc
        adc     $068A
        sta     $5E
        and     #$F0
        clc
        adc     $5F
        sta     $5F
        lda     $5E
        and     #$0F
        sta     $5E
L4764:  lda     $5E
        sta     ($AA),y
        iny
        lda     $5F
        sta     ($AA),y
        iny
        cpy     #$40
        bcc     L4724
        lda     $AA
        clc
        adc     #$80
        sta     $AA
        lda     $AB
        adc     #$00
        sta     $AB
        cmp     #$1E
        bcc     L4722
        lda     #$17
        ldy     #$00
        jsr     L8CBC
        rts

        lda     $AD
        clc
        adc     #$01
        sta     $AD
        bcc     L4796
        inc     $AE
L4796:  rts

        brk
        brk
        rti

        brk
        ora     ($20,x)
        jsr     L2001
        rti

        ora     ($20,x)
        rts

        ora     ($20,x)
        .byte   $80
        ora     ($20,x)
        ldy     #$01
        jsr     L01C0
        jsr     L01E0
        jsr     L0000
        .byte   $80
        brk
        jsr     L0108
        jsr     L0208
        jsr     L0308
        jsr     L0408
        jsr     L0508
        jsr     L0608
        jsr     L0708
        jsr     L0808
        jsr     L0908
        jsr     L0A08
        jsr     L0B08
        jsr     L0C08
        jsr     L0D08
        jsr     L0E08
        jsr     L0F08
        jsr     L1008
        jsr     L1108
        jsr     L1208
        jsr     L1308
        jsr     L1408
        jsr     L1508
        jsr     L1608
        jsr     L1708
        jsr     L1808
        jsr     L1908
        jsr     L1A08
        jsr     L1B08
        jsr     L1C08
        jsr     L1D08
        jsr     L1E08
        jsr     L1F08
        jsr     L0008
        brk
        rti

        sta     $06A1
        lda     #$01
        sta     $06A2
        lda     #$00
        sta     $06A3
L4825:  lda     $06A3
        beq     L4825
        lda     $06A1
        jsr     L883B
        lda     #$03
        sta     $06A2
L4835:  lda     $06A3
        bne     L4835
        rts

        sta     $0651
        tay
        cmp     #$08
        bne     L4849
L4843:  jsr     LD5C2
        clv
        bvc     L484C
L4849:  jsr     LD5B8
L484C:  lda     $889C,y
        sta     $5C
        lda     $889D,y
        sta     $5D
        .byte   $A9
L4857:  .byte   $02
        sta     $0682
        lda     #$00
        sta     $0683
        sta     $0684
        sta     $AA
        lda     #$10
        sta     $AB
L4869:  ldy     #$00
L486B:  jsr     L88AA
        lda     $0685
        sta     ($AA),y
        iny
        lda     $0686
        sta     ($AA),y
        iny
        cpy     #$54
        bcc     L486B
        lda     $AA
        clc
        adc     #$80
        sta     $AA
        lda     $AB
        adc     #$00
        sta     $AB
        cmp     #$1F
        bcc     L4869
        lda     $0651
        cmp     #$05
        bcs     L489B
        lda     #$36
        jsr     LD670
L489B:  rts

        .byte   $7C
        eor     ($7C),y
        eor     ($7C),y
        eor     ($22),y
        .byte   $57
        .byte   $1C
        .byte   $7A
        cmp     ($5C,x)
        ror     $62
        ldx     #$00
        lda     $0682
        bne     L48BC
        dec     $0684
        bne     L48BB
        lda     #$02
        sta     $0682
L48BB:  rts

L48BC:  cmp     #$01
        bne     L48DA
        clc
        lda     $0685
        adc     #$01
        sta     $0685
        bcc     L48CE
        inc     $0686
L48CE:  dec     $0683
        bne     L48D8
        lda     #$02
        sta     $0682
L48D8:  bne     L4945
L48DA:  lda     ($5C,x)
        sta     $0687
        bpl     L48E5
        lda     #$FF
        bne     L48E7
L48E5:  lda     #$00
L48E7:  sta     $0688
        jsr     L8946
        lda     $0687
        cmp     #$80
        bne     L4907
        lda     ($5C,x)
        sta     $0685
        jsr     L8946
        lda     ($5C,x)
        sta     $0686
        jsr     L8946
        clv
        bvc     L4945
L4907:  cmp     #$81
        bne     L491E
        lda     #$01
        sta     $0682
        lda     ($5C,x)
        sta     $0683
        jsr     L8946
        jmp     L88C0

        clv
        bvc     L4945
L491E:  cmp     #$7F
        bne     L4935
        lda     #$00
        sta     $0682
        lda     ($5C,x)
        sec
        sbc     #$01
        sta     $0684
        jsr     L8946
        clv
        bvc     L4945
L4935:  clc
        adc     $0685
        .byte   $8D
        .byte   $85
L493B:  asl     $AD
        dey
        asl     $6D
        stx     $06
        sta     $0686
L4945:  rts

        lda     $5C
        clc
        adc     #$01
        sta     $5C
        bcc     L4951
        inc     $5D
L4951:  rts

        lda     #$02
        .byte   $8D
        .byte   $82
L4956:  asl     $A9
        brk
        sta     $0683
        sta     $0684
        sta     $068B
        lda     #$20
        sta     $AA
        lda     #$16
        sta     $AB
        tya
        asl     a
        tay
        jsr     LD5B8
        lda     $89AB,y
        sta     $5C
        lda     $89AC,y
        sta     $5D
L497A:  ldy     #$00
L497C:  jsr     L88AA
        lda     $0685
        sta     ($AA),y
        iny
        lda     $0686
        and     #$0F
        ora     #$80
        sta     ($AA),y
        iny
        cpy     #$14
        bcc     L497C
        lda     $AA
        clc
        adc     #$80
        sta     $AA
        lda     $AB
        adc     #$00
        sta     $AB
        inc     $068B
        lda     $068B
        cmp     #$08
        bcc     L497A
        rts

        .byte   $04
        lsr     $3B,x
        lsr     $83,x
        lsr     $BF,x
        lsr     $F7,x
        lsr     $11,x
        .byte   $57
        lda     #$00
        sta     $068B
        lda     $06A4
        bne     L49CC
        lda     #$22
        sta     $AA
        lda     #$13
        sta     $AB
        clv
        bvc     L49D4
L49CC:  lda     #$2A
        sta     $AA
        lda     #$13
        sta     $AB
L49D4:  jsr     LD5B8
        tya
        asl     a
        tay
        lda     $8A1D,y
        sta     $5A
        lda     $8A1E,y
        sta     $5B
L49E4:  ldy     #$00
L49E6:  lda     ($5A),y
        sta     ($AA),y
        iny
        lda     ($5A),y
        and     #$0F
        ora     #$50
        sta     ($AA),y
        iny
        cpy     #$08
        bcc     L49E6
        lda     $AA
        clc
        adc     #$80
        sta     $AA
        lda     $AB
        adc     #$00
        sta     $AB
        lda     $5A
        clc
        adc     #$08
        sta     $5A
        lda     $5B
        adc     #$00
        sta     $5B
        inc     $068B
        .byte   $AD
        .byte   $8B
L4A17:  asl     $C9
        asl     $90
        iny
        rts

        adc     $9D66
        ror     $CD
        ror     $FD
        ror     $2D
        .byte   $67
        eor     $8D67,x
        .byte   $67
        lda     $ED67,x
        .byte   $67
        ora     L4D68,x
        pla
        adc     $AD68,x
        pla
        cmp     $0D68,x
        adc     #$3D
        adc     #$6D
        adc     #$9D
        adc     #$CD
        adc     #$FD
        adc     #$2D
        ror     a
        .byte   $5D
        ror     a
L4A49:  sta     $BD6A
        ror     a
        sbc     $1D6A
        .byte   $6B
        eor     $7D6B
        .byte   $6B
        lda     $DD6B
        .byte   $6B
        ora     $3D6C
        jmp     ($6C6D)

        sta     $CD6C,x
        jmp     ($6CFD)

        and     $5D6D
        adc     $6D8D
        lda     $ED6D,x
        adc     $6E1D
        eor     $7D6E
        ror     $6EAD
        cmp     $0D6E,x
        .byte   $6F
L4A7B:  and     $6D6F,x
        .byte   $6F
        sta     $CD6F,x
        .byte   $6F
        sbc     $2D6F,x
        bvs     L4AE5
        bvs     L4A17
        bvs     L4A49
        bvs     L4A7B
        bvs     L4AAD
        adc     ($4D),y
        adc     ($7D),y
        adc     ($AD),y
        adc     ($DD),y
        adc     ($0D),y
        .byte   $72
        and     $6D72,x
        .byte   $72
        sta     $CD72,x
        .byte   $72
        sbc     $2D72,x
        .byte   $73
        eor     $8D73,x
        .byte   $73
        .byte   $BD
        .byte   $73
L4AAD:  sbc     $1D73
        .byte   $74
        eor     $7D74
        .byte   $74
        lda     $DD74
        .byte   $74
        ora     $3D75
        adc     $6D,x
        adc     $9D,x
        adc     $CD,x
        adc     $FD,x
        adc     $2D,x
        ror     $5D,x
        ror     $8D,x
        ror     $BD,x
        ror     $ED,x
        ror     $1D,x
        .byte   $77
        eor     $7D77
        .byte   $77
        lda     $DD77
        .byte   $77
        ora     $3D78
        sei
        adc     $9D78
        sei
        cmp     $FD78
        sei
L4AE5:  and     $5D79
        adc     $798D,y
        lda     $ED79,x
        adc     $7A1D,y
        eor     $7D7A
        .byte   $7A
        lda     $DD7A
        .byte   $7A
        ora     $3D7B
        .byte   $7B
        adc     $9D7B
        .byte   $7B
        cmp     $FD7B
        .byte   $7B
        and     $5D7C
        .byte   $7C
        sta     $BD7C
        .byte   $7C
        sbc     $207C
        eor     #$E6
        cli
        jsr     L9290
        lda     #$00
        sta     $5E
        sta     $5F
        jsr     L8618
        lda     #$2B
        ldy     #$00
        jsr     L8CBC
        lda     #$2C
        ldy     #$00
        jsr     L8CBC
        lda     #$32
        ldy     #$00
        jsr     L8CBC
        lda     #$33
        ldy     #$00
        jsr     L8CBC
        lda     #$34
        ldy     #$00
        jsr     L8CBC
        lda     #$35
        ldy     #$00
        jsr     L8CBC
        lda     #$17
        ldy     #$00
        .byte   $20
        .byte   $BC
L4B4F:  sty     $02A9
        sta     $9B
        lda     $B5
        ora     #$40
        sta     $B5
        inc     $B0
        lda     #$00
        sta     $05
        lda     #$13
        sta     $1C
        lda     #$24
        sta     $1B
        lda     $B5
        and     #$80
        beq     L4B85
        lda     $9B
        sec
        sbc     #$01
        bne     L4B77
        lda     #$1C
L4B77:  sta     $9B
        sta     $1F
        ldy     #$01
        jsr     LC858
        lda     #$03
        jsr     LC8A1
L4B85:  lda     $B5
        and     #$40
        beq     L4BA4
        lda     $9B
        clc
        adc     #$01
        cmp     #$1D
        bcc     L4B96
        lda     #$01
L4B96:  sta     $9B
        sta     $1F
        ldy     #$01
        jsr     LC858
        lda     #$03
        jsr     LC8A1
L4BA4:  lda     $B5
        and     #$10
        beq     L4BAF
        lda     $9B
        jsr     LE659
L4BAF:  lda     $B5
        and     #$22
        beq     L4BBA
        lda     #$00
        jsr     LE659
L4BBA:  lda     $9B
        cmp     #$05
        bcs     L4BC4
        adc     #$2C
        bne     L4BC6
L4BC4:  lda     #$31
L4BC6:  ldy     #$00
        jsr     L8CBC
        jmp     L822E

        lda     $AE
        cmp     #$01
        beq     L4C52
        cmp     #$20
        bcs     L4BDD
        lda     #$01
        clv
        bvc     L4BDF
L4BDD:  lda     #$02
L4BDF:  ora     $AF
        sta     $AF
        rts

        sta     $3000
        tay
        lda     #$5A
        bne     L4C02
        sta     $3000
        tay
        lda     #$31
        bne     L4C02
        sta     $3000
        tay
        lda     #$30
        bne     L4C02
        sta     $3000
        tay
        lda     #$49
L4C02:  sta     $11AC
        txa
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        ora     #$30
        cmp     #$3A
        bcc     L4C12
        adc     #$07
L4C12:  sta     $11A0
        txa
        and     #$0F
        ora     #$30
        cmp     #$3A
        bcc     L4C20
        adc     #$07
L4C20:  sta     $11A2
        tya
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        ora     #$30
        cmp     #$3A
        bcc     L4C30
        adc     #$07
L4C30:  sta     $11A6
        tya
        and     #$0F
        ora     #$30
        cmp     #$3A
        bcc     L4C3E
        adc     #$07
L4C3E:  sta     $11A8
        lda     #$00
        sta     $11A1
        sta     $11A3
        sta     $11A7
        sta     $11A9
        .byte   $8D
L4C50:  .byte   $AD
        .byte   $11
L4C52:  ldx     #$00
L4C54:  lda     $8C8C,x
        sta     $118A,x
        inx
        cpx     #$14
        bcc     L4C54
        ldx     #$0F
        lda     #$FF
L4C63:  sta     $2000,x
        dex
        bpl     L4C63
        lda     #$00
        tax
        tay
        sta     $2000
        lda     #$A8
        sta     $2800
        sta     $2801
L4C78:  sta     $3000
L4C7B:  iny
        bne     L4C7B
        inx
        bne     L4C78
        lda     #$00
        sta     $2800
        sta     $2801
        jmp     L8C89

        bmi     L4C8E
L4C8E:  jsr     L4F00
        brk
        .byte   $52
        brk
        jsr     L3100
        brk
        jsr     L4200
        brk
        eor     (L0000,x)
        .byte   $44
        brk
        sty     $67
L4CA2:  ldy     #$00
        sty     $AD
        stx     $AE
        cpx     #$60
        bne     L4CAD
        iny
L4CAD:  clc
        adc     ($AD),y
        iny
        bne     L4CAD
        sta     $3000
        inx
        dec     $67
        bne     L4CA2
        rts

        sty     $21
        asl     a
        tay
        lda     $8CEC,y
        sta     $A8
        lda     $8CED,y
        sta     $A9
        .byte   $A0
L4CCB:  brk
        ldx     #$00
        lda     ($A8),y
        sta     $AA
        iny
        lda     ($A8),y
        sta     $AB
        iny
        lda     ($A8),y
L4CDA:  sta     ($AA,x)
        inc     $AA
        lda     $21
        sta     ($AA,x)
        inc     $AA
        iny
        lda     ($A8),y
        cmp     #$FF
        bne     L4CDA
L4CEB:  rts

        .byte   $74
        sta     $8D84
        sta     $8D,x
        .byte   $AB
        sta     $8DC2
        .byte   $D4
L4CF7:  sta     $8DE6
        sbc     ($8D),y
        .byte   $FA
        sta     $8E03
        .byte   $0C
        .byte   $8E
        .byte   $1A
L4D03:  stx     $8E23
        .byte   $2F
        stx     $8E3C
        jmp     $5D8E

        .byte   $8E
        .byte   $6D
L4D0F:  stx     $8E85
        sta     $8E,x
        ldx     $8E
        ldx     $8E,y
        dec     $DD8E
L4D1B:  stx     $8F02
        ora     L418F,y
        .byte   $8F
        .byte   $62
        .byte   $8F
        .byte   $6F
        .byte   $8F
        sei
L4D27:  .byte   $8F
        sta     ($8F,x)
        txa
        .byte   $8F
        .byte   $93
        .byte   $8F
        .byte   $9C
        .byte   $8F
        lda     $8F
        .byte   $B7
        .byte   $8F
        cld
        .byte   $8F
        ora     ($90,x)
        rol     a
        bcc     L4D65
        bcc     L4D8D
        bcc     L4DB3
        bcc     L4DBF
        bcc     L4CCB
        bcc     L4CDA
        .byte   $90
L4D46:  ldy     $90
        ldx     $B890
        bcc     L4D0F
        bcc     L4D1B
        bcc     L4D27
        bcc     L4D46
        bcc     L4D61
        sta     ($2E),y
        sta     ($51),y
        sta     ($61),y
        sta     ($71),y
        sta     ($87),y
        sta     ($95),y
L4D61:  sta     ($AF),y
        sta     ($CA),y
L4D65:  sta     ($D1),y
        .byte   $91
L4D68:  cld
        sta     ($DF),y
L4D6B:  sta     ($E6),y
        .byte   $91
L4D6E:  ora     $92
        jsr     L4292
        .byte   $92
        .byte   $04
        ora     ($3B),y
        eor     ($4D,x)
        jsr     L5441
        jsr     L3034
        .byte   $42
        jsr     L4B4F
        .byte   $FF
        .byte   $04
        ora     ($3B),y
        eor     ($4D,x)
        jsr     L5441
        .byte   $20
L4D8D:  .byte   $34
        bmi     L4DD2
        jsr     L4142
        .byte   $44
        .byte   $FF
        bit     L4311
        .byte   $4F
        jmp     L3B4F

        jsr     L413B
        eor     L4120
        .byte   $54
        jsr     L3033
        lsr     $20
        .byte   $4F
        .byte   $4B
        .byte   $FF
        bit     L4311
        .byte   $4F
        jmp     L3B4F

        .byte   $20
L4DB3:  .byte   $3B
        eor     ($4D,x)
        jsr     L5441
        jsr     L3033
        lsr     $20
        .byte   $42
L4DBF:  eor     ($44,x)
        .byte   $FF
        .byte   $04
        .byte   $12
        .byte   $3B
        .byte   $4F
        eor     L4120
        .byte   $54
        jsr     L3534
        lsr     $20
        .byte   $42
        eor     ($44,x)
L4DD2:  jsr     L84FF
        .byte   $12
        .byte   $3B
        .byte   $4F
        eor     L4120
        .byte   $54
        jsr     L3533
        lsr     $20
        .byte   $42
        eor     ($44,x)
        jsr     L84FF
        .byte   $14
        .byte   $53
        eor     $4C
        lsr     $54
        eor     $53
        .byte   $54
        .byte   $FF
        .byte   $04
        ora     $56,x
        .byte   $42
        jmp     L4E41

        .byte   $4B
        .byte   $FF
        sty     $15
        .byte   $53
        bvc     L4E40
        .byte   $3B
        eor     $31
        .byte   $FF
        .byte   $04
        asl     $53,x
        bvc     L4E49
        .byte   $3B
        eor     $32
        .byte   $FF
        sty     $16
        lsr     $3B
        eor     $45
        .byte   $5A
        eor     $20
        .byte   $53
        .byte   $54
        eor     $50
        .byte   $FF
        .byte   $04
        .byte   $17
        lsr     $3B
        eor     $45
        .byte   $5A
        eor     $FF
        sty     $17
        jmp     L4645

        .byte   $54
        jsr     L4F43
        eor     #$4E
        .byte   $FF
        .byte   $04
        clc
        .byte   $3B
        eor     #$47
        pha
        .byte   $54
        jsr     L4F43
        eor     #$4E
        .byte   $FF
        ldy     #$14
        bvc     L4E8C
L4E40:  .byte   $41
L4E41:  eor     $3B45,y
        .byte   $20
L4E45:  .byte   $32
        jsr     L454C
L4E49:  lsr     $54
        .byte   $FF
        jsr     L5015
        jmp     L5941

        eor     $3B
        jsr     L2032
        .byte   $3B
        eor     #$47
        pha
        .byte   $54
        .byte   $FF
        ldy     #$15
        bvc     L4EAD
        eor     ($59,x)
        eor     $3B
        jsr     L2032
        .byte   $44
        .byte   $4F
        .byte   $57
        lsr     $20FF
        asl     $50,x
        jmp     L5941

        eor     $3B
        jsr     L2032
        .byte   $3B
        .byte   $4F
        .byte   $54
        eor     ($54,x)
        eor     $2D
        .byte   $53
        .byte   $54
        eor     ($3B,x)
        .byte   $54
        .byte   $FF
        ldy     #$16
        bvc     L4ED5
        eor     ($59,x)
        .byte   $45
L4E8C:  .byte   $3B
        jsr     L2031
        jmp     L4645

        .byte   $54
        .byte   $FF
        jsr     L5017
        jmp     L5941

        eor     $3B
        jsr     L2031
        .byte   $3B
        eor     #$47
        pha
        .byte   $54
        .byte   $FF
        ldy     #$17
        bvc     L4EF6
        eor     ($59,x)
        .byte   $45
L4EAD:  .byte   $3B
        jsr     L2031
        .byte   $44
        .byte   $4F
        .byte   $57
        lsr     $20FF
        clc
        bvc     L4F06
        eor     ($59,x)
        eor     $3B
        jsr     L2031
        .byte   $3B
        .byte   $4F
        .byte   $54
        eor     ($54,x)
        eor     $2D
        .byte   $53
        .byte   $54
        eor     ($3B,x)
        .byte   $54
        .byte   $FF
        txs
        .byte   $13
        .byte   $53
        .byte   $57
        eor     #$54
        .byte   $43
L4ED5:  pha
        jsr     L5420
        eor     $53
        .byte   $54
        .byte   $FF
        stx     $1D
        bvc     L4F1C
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
        jsr     L4F46
L4EF6:  .byte   $3B
        jsr     L454E
        cli
        .byte   $54
        jsr     L4554
        .byte   $53
L4F00:  .byte   $54
        .byte   $FF
        .byte   $14
        .byte   $13
        .byte   $53
        .byte   $43
L4F06:  .byte   $3B
        eor     $45
        lsr     $5020
        eor     ($54,x)
        .byte   $54
        eor     $3B
        lsr     L5420
        eor     $53
        .byte   $54
        .byte   $53
        .byte   $FF
        .byte   $02
        .byte   $1E
        .byte   $50
L4F1C:  jmp     L5941

        eor     $3B
        jsr     L2031
        jmp     L4645

        .byte   $54
        and     L493B
        .byte   $47
        pha
        .byte   $54
        jsr     L4F54
        jsr     L4553
        jmp     L4345

        .byte   $54
        jsr     L4150
        .byte   $54
        .byte   $54
        eor     $3B
        lsr     $82FF
        .byte   $1E
L4F43:  bvc     L4F91
        .byte   $41
L4F46:  eor     $3B45,y
        jsr     L2032
        .byte   $53
        .byte   $54
        eor     ($3B,x)
        .byte   $54
        jsr     L4F54
L4F54:  jsr     L4843
        eor     ($4E,x)
        .byte   $47
        eor     $20
        .byte   $43
        .byte   $4F
        jmp     L3B4F

        .byte   $FF
        asl     L4311,x
        .byte   $4F
        jmp     L3B4F

        jsr     L4554
        .byte   $53
        .byte   $54
        .byte   $FF
        cpy     #$1E
        jsr     L4857
        eor     #$54
        eor     $FF
        cpy     #$1E
        jsr     L3B47
        eor     $59
        jsr     LC0FF
        asl     $2020,x
        .byte   $3B
        eor     $44
        jsr     LC0FF
        asl     L4720,x
        .byte   $3B
        eor     $45
L4F91:  lsr     LC0FF
        asl     L4220,x
        jmp     L4555

        jsr     LC0FF
        asl     L4956,x
        .byte   $4F
        jmp     L5445

        .byte   $FF
        .byte   $14
        ora     ($32),y
        and     $36,x
        and     L4F43
        jmp     L3B4F

        jsr     L4554
        .byte   $53
        .byte   $54
        .byte   $53
        .byte   $FF
        asl     a
        bpl     L4FF5
        eor     $4E,x
        jsr     L454C
        lsr     $5447
        pha
        jsr     L4E45
        .byte   $43
        .byte   $4F
        .byte   $44
        eor     $44
        jsr     L4353
        .byte   $3B
        eor     $45
        lsr     L4420
        .byte   $3B
        eor     ($57,x)
        .byte   $FF
        .byte   $02
        asl     $5550,x
        .byte   $53
        pha
        jsr     L4C50
        eor     ($59,x)
        eor     $3B
        jsr     L2031
        .byte   $53
        .byte   $54
        eor     #$43
        .byte   $4B
        jsr     L454C
        lsr     $54
        jsr     L4F54
L4FF5:  jsr     L453B
        .byte   $54
        eor     $53
        .byte   $54
        jsr     L413B
        .byte   $4D
