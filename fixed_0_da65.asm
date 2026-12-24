; da65 V2.19 - Git 2fa92f9
; Created:    2026-12-25 03:03:16
; Input file: rom\fixed_0.bin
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
L413B           := $413B
L4142           := $4142
L4150           := $4150
L4200           := $4200
L4292           := $4292
L4345           := $4345
L4353           := $4353
L453B           := $453B
L454C           := $454C
L454E           := $454E
L4553           := $4553
L4554           := $4554
L4555           := $4555
L4645           := $4645
L4843           := $4843
L4857           := $4857
L4B4F           := $4B4F
L4C50           := $4C50
L4E41           := $4E41
L4E45           := $4E45
L4F00           := $4F00
L4F43           := $4F43
L4F46           := $4F46
L4F54           := $4F54
L5015           := $5015
L5017           := $5017
L5420           := $5420
L5441           := $5441
L5445           := $5445
L5941           := $5941
L6C3D           := $6C3D
L6CCD           := $6CCD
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
L8008:  cld
        ldx     #$FF
        txs
        lda     #$00
        sta     $280F
        sta     $281F
L8014:  clc
        adc     #$01
        cmp     #$07
        bne     L8014
        sta     $280F
        sta     $281F
        lda     #$00
        ldy     #$07
L8025:  sta     $2800,y
        sta     $2810,y
        dey
        bpl     L8025
        lda     #$00
        ldx     #$00
L8032:  sta     L0000,x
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
        bne     L8032
        sta     $280B
        bit     $2808
        bmi     L80A8
        jsr     LE649
        jmp     LE661

L80A8:  ldx     #$00
L80AA:  lda     L0000,x
        beq     L80B1
        jsr     L8BE4
L80B1:  ldy     #$00
        sec
L80B4:  tya
        rol     a
        tay
        sta     L0000,x
        eor     L0000,x
        beq     L80C0
        jmp     L8BEC

L80C0:  bcc     L80B4
        ldy     #$FF
        clc
L80C5:  tya
        rol     a
        tay
        sta     L0000,x
        eor     L0000,x
        beq     L80D1
        jmp     L8BF4

L80D1:  bcs     L80C5
        sta     $3000
        inx
        bne     L80AA
L80D9:  inc     L0000,x
        beq     L80E2
        lda     L0000,x
        jmp     L8BFC

L80E2:  inx
        bne     L80D9
        sta     $3000
        ldx     #$FF
        txs
        lda     #$00
        sta     $AF
        sta     $AD
        sta     $AE
L80F3:  inc     $AE
        ldy     #$00
L80F7:  lda     ($AD),y
        beq     L80FE
        jsr     L8BCE
L80FE:  ldx     #$00
        sec
L8101:  txa
        rol     a
        tax
        sta     ($AD),y
        eor     ($AD),y
        beq     L810E
        jsr     L8BCE
        sec
L810E:  bcc     L8101
        ldx     #$FF
        clc
L8113:  txa
        rol     a
        tax
        sta     ($AD),y
        eor     ($AD),y
        beq     L8120
        jsr     L8BCE
        clc
L8120:  bcs     L8113
        sta     $3000
        iny
        bne     L80F7
L8128:  lda     ($AD),y
        clc
        adc     #$01
        sta     ($AD),y
        beq     L8134
        jsr     L8BCE
L8134:  iny
        bne     L8128
        sta     $3000
        lda     $AE
        cmp     #$20
        bcc     L80F3
        jsr     L9290
        lda     #$00
        sta     $B0
        sta     $5E
        lda     $AF
        and     #$03
        beq     L817C
        and     #$02
        beq     L815C
        lda     #$2F
        sta     $5E
        lda     #$03
        clv
        bvc     L815E
L815C:  lda     #$02
L815E:  ldy     #$00
        jsr     L8CBC
        lda     $AF
        and     #$01
        beq     L8172
        lda     #$0F
        sta     $5E
        lda     #$01
        clv
        bvc     L8174
L8172:  lda     #$00
L8174:  ldy     #$00
        jsr     L8CBC
        clv
        bvc     L817E
L817C:  inc     $B0
L817E:  lda     #$17
        ldy     #$00
        jsr     L8CBC
        lda     #$24
        ldy     #$00
        jsr     L8CBC
        ldx     #$0F
        lda     #$FF
L8190:  sta     $2000,x
        dex
        bpl     L8190
        lda     #$00
        sta     $2000
        inc     $B0
        jmp     L822E

        lda     $5E
        beq     L81C5
        and     #$10
        bne     L81AD
        lda     #$A8
        clv
        bvc     L81AF
L81AD:  lda     #$00
L81AF:  dec     $5E
        bne     L81B5
        lda     #$00
L81B5:  sta     $2800
        sta     $2801
        lda     $5E
        cmp     #$1F
        bne     L81C5
        lda     #$13
        sta     $5E
L81C5:  lda     $B5
        and     #$08
        beq     L81D5
        lda     #$00
        sta     $2800
        sta     $2801
        dec     $B0
L81D5:  jmp     L822E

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
        jsr     L8CA0
        clc
        adc     $6000
        cmp     #$FF
        beq     L8223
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
        jsr     L8CBC
L8223:  jsr     LD5C2
        lda     $AF
        and     #$0C
        bne     L822E
        inc     $B0
L822E:  lda     $B2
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
L8254:  lda     $B3
        and     L82F2,x
        bne     L8261
        lda     #$00
        sta     $B8,x
        beq     L827C
L8261:  inc     $B8,x
        lda     $B8,x
        cmp     L82FA,x
        bcc     L8271
        lda     $B5
        ora     L82F2,x
        sta     $B5
L8271:  lda     $B5
        and     L82F2,x
        beq     L827C
        lda     #$00
        sta     $B8,x
L827C:  dex
        bpl     L8254
L827F:  sta     $280B
        bit     $2808
        bvc     L827F
L8287:  lda     $AC
        bne     L8293
        sta     $280B
        bit     $2808
        bvs     L8287
L8293:  lda     #$00
        sta     $AC
        .byte   $A5
L8298:  .byte   $B2
        bmi     L829F
        sei
L829C:  jmp     L829C

L829F:  sta     $3000
        lda     $B5
        and     #$01
        beq     L82B5
        lda     $B0
        clc
        adc     #$01
        cmp     #$17
        bcc     L82B3
        lda     #$03
L82B3:  sta     $B0
L82B5:  lda     $B0
        asl     a
        tay
        lda     L82C3,y
        pha
        lda     L82C2,y
        pha
        rts

L82C2:  .byte   $07
L82C3:  .byte   $80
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
L82F2:  ora     ($02,x)
        .byte   $04
        php
        bpl     L8318
        rti

        .byte   $80
L82FA:  .byte   $3C
        asl     $1E1E,x
        .byte   $1E
L82FF:  asl     $1E1E,x
        sei
        jsr     L9290
        jsr     LE649
        lda     #$00
        sta     $5E
        sta     $5F
        jsr     L8618
        lda     #$16
        ldy     #$00
        .byte   $20
        .byte   $BC
L8318:  sty     $17A9
        ldy     #$00
        jsr     L8CBC
        inc     $B0
        lda     $B2
        ldx     #$06
L8326:  asl     a
        bcs     L832E
        ldy     #$00
        clv
        bvc     L8330
L832E:  ldy     #$10
L8330:  pha
        txa
        pha
        jsr     L8CBC
        pla
        tax
        pla
        inx
        cpx     #$0E
        bcc     L8326
        lda     $B3
        ldx     #$0E
L8342:  asl     a
        bcs     L834A
        ldy     #$00
        clv
        bvc     L834C
L834A:  ldy     #$10
L834C:  pha
        txa
        pha
        jsr     L8CBC
        pla
        tax
        pla
        inx
        cpx     #$16
        bcc     L8342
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
        bne     L83AF
        lda     $B5
        and     #$10
        beq     L83AF
        lda     #$29
        ldy     #$00
        jsr     L8CBC
        lda     #$02
        jsr     LF1D4
        lda     #$2A
        ldy     #$00
        jsr     L8CBC
        jsr     LC68F
L83AF:  jmp     L822E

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
        jsr     L94FD
        inc     $B0
        jmp     L822E

        lda     $08BC
        sta     $06E5
        lda     #$00
        sta     $06E4
        jsr     L952B
        lda     $06E5
        sta     $08BC
        jmp     L822E

        lda     $08BC
        cmp     $05C1
        beq     L845C
        lda     #$01
        jsr     LEE7C
        cli
L844C:  sta     $3000
        lda     $6C
        cmp     $6D
        bne     L8459
        lda     $6E
        cmp     #$FF
L8459:  bne     L844C
        sei
L845C:  inc     $B0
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
        bne     L84ED
        lda     $08BB
        cmp     $05C1
        beq     L8503
L84ED:  lda     #$01
        jsr     LEE7C
        cli
L84F3:  sta     $3000
        lda     $6C
        cmp     $6D
        bne     L8500
        lda     $6E
        .byte   $C9
L84FF:  .byte   $FF
L8500:  bne     L84F3
        sei
L8503:  inc     $B0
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
        sta     $06E5
        sta     $06E6
        sta     $06E7
        lda     #$BA
        sta     $06E8
        lda     #$99
        sta     $06E9
        jsr     L94FD
        inc     $B0
        jmp     L822E

        lda     $08FA
        sta     $06E5
        jsr     L952B
        lda     $06E5
        sta     $08FA
        jmp     L822E

        lda     $08FA
        and     #$07
        beq     L858F
        lda     #$39
        ldy     #$B0
        jsr     L8CBC
        lda     $08FA
        and     #$07
        jsr     LF1D4
        cli
L857F:  sta     $3000
        lda     $6C
        cmp     $6D
        bne     L858C
        lda     $6E
        cmp     #$FF
L858C:  bne     L857F
        sei
L858F:  inc     $B0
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
        beq     L85B6
        dec     $9B
        bpl     L85B6
        lda     #$08
        sta     $9B
L85B6:  lda     $B5
        and     #$04
        beq     L85C8
        inc     $9B
        lda     $9B
        cmp     #$09
        bcc     L85C8
        lda     #$00
        sta     $9B
L85C8:  lda     $B5
        and     #$10
        beq     L85D1
        jsr     L939C
L85D1:  lda     $B5
        and     #$0C
        beq     L860C
        ldy     $9B
        lda     L860F,y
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
L860C:  jmp     L822E

L860F:  bpl     L8690
        adc     $797E,x
        .byte   $7A
        .byte   $7B
        .byte   $7C
        .byte   $0F
L8618:  lda     #$00
        sta     $AA
        lda     #$10
        sta     $AB
L8620:  ldy     #$00
L8622:  lda     $5E
        sta     ($AA),y
        iny
        lda     $5F
        sta     ($AA),y
        iny
        bne     L8622
        inc     $AB
        lda     $AB
        cmp     #$20
        bcc     L8620
        rts

        jsr     L9290
        lda     #$00
        sta     $5E
        sta     $5F
        jsr     L8618
        lda     #$5A
        sta     $AD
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
        bpl     L869D
        .byte   $FF
        bpl     L8690
        .byte   $FF
        bpl     L86A3
        .byte   $FF
        bpl     L8696
        .byte   $FF
        bpl     L86A9
        .byte   $FF
        bpl     L869C
        .byte   $FF
        bpl     L86AF
        .byte   $FF
        bpl     L86A2
        .byte   $FF
        bpl     L86B5
        .byte   $FF
        bpl     L86A8
        .byte   $FF
        bpl     L86BB
        .byte   $FF
        bpl     L86AE
        .byte   $FF
        bpl     L86C1
        .byte   $FF
        bpl     L86B4
        .byte   $FF
        bpl     L86C7
        .byte   $FF
        bpl     L86BA
        .byte   $FF
        .byte   $10
L868D:  .byte   $4F
        .byte   $FF
        .byte   $10
L8690:  .byte   $2F
        .byte   $FF
        bpl     L86E3
        .byte   $FF
        .byte   $10
L8696:  .byte   $2F
        .byte   $FF
        bpl     L86E9
        .byte   $FF
        .byte   $10
L869C:  .byte   $2F
L869D:  .byte   $FF
        bpl     L86EF
        .byte   $FF
        .byte   $10
L86A2:  .byte   $2F
L86A3:  .byte   $FF
        bpl     L86F5
        .byte   $FF
        .byte   $10
L86A8:  .byte   $2F
L86A9:  .byte   $FF
        bpl     L86FB
        .byte   $FF
        .byte   $10
L86AE:  .byte   $2F
L86AF:  .byte   $FF
        bpl     L8701
        .byte   $FF
        .byte   $10
L86B4:  .byte   $2F
L86B5:  .byte   $FF
        bpl     L8707
        .byte   $FF
        .byte   $10
L86BA:  .byte   $2F
L86BB:  .byte   $FF
        bpl     L871D
        .byte   $FF
        bpl     L86F0
L86C1:  .byte   $FF
        bpl     L8723
        .byte   $FF
        bpl     L86F6
L86C7:  .byte   $FF
        bpl     L8729
        .byte   $FF
        bpl     L86FC
        .byte   $FF
        bpl     L872F
        .byte   $FF
        bpl     L8702
        .byte   $FF
        bpl     L8735
        .byte   $FF
        bpl     L8708
        .byte   $FF
        bpl     L873B
        .byte   $FF
L86DD:  bpl     L870E
        .byte   $FF
        bpl     L8741
        .byte   $FF
L86E3:  bpl     L8714
        .byte   $FF
        bpl     L8747
        .byte   $FF
L86E9:  bpl     L868D
        brk
L86EC:  txa
        .byte   $9D
        brk
L86EF:  .byte   $20
L86F0:  inx
        bne     L86EC
        lda     #$97
L86F5:  .byte   $85
L86F6:  lda     L87A9
        sta     $AE
L86FB:  .byte   $20
L86FC:  asl     a
        .byte   $87
        lda     #$22
        .byte   $A0
L8701:  brk
L8702:  jsr     L8CBC
        inc     $B0
L8707:  .byte   $4C
L8708:  .byte   $2E
        .byte   $82
L870A:  lda     #$00
        sta     $5E
L870E:  sta     $5F
        jsr     L8618
        .byte   $A9
L8714:  dey
        sta     $AA
        lda     #$11
        sta     $AB
        ldx     #$00
L871D:  lda     #$01
        sta     $068B
L8722:  .byte   $A0
L8723:  brk
L8724:  dec     $068B
        bne     L874F
L8729:  lda     ($AD,x)
        sta     $5E
        .byte   $20
        .byte   $8B
L872F:  .byte   $87
        lda     ($AD,x)
        sta     $068A
L8735:  jsr     L878B
        lda     ($AD,x)
        .byte   $8D
L873B:  .byte   $8B
        asl     $20
        .byte   $8B
        .byte   $87
        .byte   $A5
L8741:  lsr     $F029,x
        sta     $5F
        .byte   $A5
L8747:  lsr     $0F29,x
        sta     $5E
        clv
        bvc     L8764
L874F:  lda     $5E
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
L8764:  lda     $5E
        sta     ($AA),y
        iny
        lda     $5F
        sta     ($AA),y
        iny
        cpy     #$40
        bcc     L8724
        lda     $AA
        clc
        adc     #$80
        sta     $AA
        lda     $AB
        adc     #$00
        sta     $AB
        cmp     #$1E
        bcc     L8722
        lda     #$17
        ldy     #$00
        jsr     L8CBC
        rts

L878B:  lda     $AD
        clc
        adc     #$01
        sta     $AD
        bcc     L8796
        inc     $AE
L8796:  rts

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
L87A9:  ldy     #$01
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
L8825:  lda     $06A3
        beq     L8825
        lda     $06A1
        jsr     L883B
        lda     #$03
        sta     $06A2
L8835:  lda     $06A3
        bne     L8835
        rts

L883B:  sta     $0651
        tay
        cmp     #$08
        bne     L8849
        jsr     LD5C2
        clv
        bvc     L884C
L8849:  jsr     LD5B8
L884C:  lda     L889C,y
        sta     $5C
        lda     L889D,y
        sta     $5D
        lda     #$02
        sta     $0682
        lda     #$00
        sta     $0683
        sta     $0684
        sta     $AA
        lda     #$10
        sta     $AB
L8869:  ldy     #$00
L886B:  jsr     L88AA
        lda     $0685
        sta     ($AA),y
        iny
        lda     $0686
        sta     ($AA),y
        iny
        cpy     #$54
        bcc     L886B
        lda     $AA
        clc
        adc     #$80
        sta     $AA
        lda     $AB
        adc     #$00
        sta     $AB
        cmp     #$1F
        bcc     L8869
        lda     $0651
        cmp     #$05
        bcs     L889B
        lda     #$36
        jsr     LD670
L889B:  rts

L889C:  .byte   $7C
L889D:  eor     ($7C),y
        eor     ($7C),y
        eor     ($22),y
        .byte   $57
        .byte   $1C
        .byte   $7A
        cmp     ($5C,x)
        ror     $62
L88AA:  ldx     #$00
        lda     $0682
        bne     L88BC
        dec     $0684
        bne     L88BB
        lda     #$02
        sta     $0682
L88BB:  rts

L88BC:  cmp     #$01
        bne     L88DA
L88C0:  clc
        lda     $0685
        adc     #$01
        sta     $0685
        bcc     L88CE
        inc     $0686
L88CE:  dec     $0683
        bne     L88D8
        lda     #$02
        sta     $0682
L88D8:  bne     L8945
L88DA:  lda     ($5C,x)
        sta     $0687
        bpl     L88E5
        lda     #$FF
        bne     L88E7
L88E5:  lda     #$00
L88E7:  sta     $0688
        jsr     L8946
        lda     $0687
        cmp     #$80
        bne     L8907
        lda     ($5C,x)
        sta     $0685
        jsr     L8946
        lda     ($5C,x)
        sta     $0686
        jsr     L8946
        clv
        bvc     L8945
L8907:  cmp     #$81
        bne     L891E
        lda     #$01
        sta     $0682
        lda     ($5C,x)
        sta     $0683
        jsr     L8946
        jmp     L88C0

        clv
        bvc     L8945
L891E:  cmp     #$7F
        bne     L8935
        lda     #$00
        sta     $0682
        lda     ($5C,x)
        sec
        sbc     #$01
        sta     $0684
        jsr     L8946
        clv
        bvc     L8945
L8935:  clc
        adc     $0685
        sta     $0685
        lda     $0688
        adc     $0686
        sta     $0686
L8945:  rts

L8946:  lda     $5C
        clc
        adc     #$01
        sta     $5C
        bcc     L8951
        inc     $5D
L8951:  rts

        lda     #$02
        sta     $0682
        lda     #$00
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
        lda     L89AB,y
        sta     $5C
        lda     L89AC,y
        sta     $5D
L897A:  ldy     #$00
L897C:  jsr     L88AA
        lda     $0685
        sta     ($AA),y
        iny
        lda     $0686
        and     #$0F
        ora     #$80
        sta     ($AA),y
        iny
        cpy     #$14
        bcc     L897C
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
        bcc     L897A
        rts

L89AB:  .byte   $04
L89AC:  lsr     $3B,x
        lsr     $83,x
        lsr     $BF,x
        lsr     $F7,x
        lsr     $11,x
        .byte   $57
        lda     #$00
        sta     $068B
        lda     $06A4
        bne     L89CC
        lda     #$22
        sta     $AA
        lda     #$13
        sta     $AB
        clv
        bvc     L89D4
L89CC:  lda     #$2A
        sta     $AA
        lda     #$13
        sta     $AB
L89D4:  jsr     LD5B8
        tya
        asl     a
        tay
        lda     L8A1D,y
        sta     $5A
        lda     L8A1E,y
        sta     $5B
L89E4:  ldy     #$00
L89E6:  lda     ($5A),y
        sta     ($AA),y
        iny
        lda     ($5A),y
        and     #$0F
        ora     #$50
        sta     ($AA),y
        iny
        cpy     #$08
        bcc     L89E6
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
L8A17:  asl     $C9
        asl     $90
        iny
        rts

L8A1D:  .byte   $6D
L8A1E:  ror     $9D
        ror     $CD
        ror     $FD
        ror     $2D
        .byte   $67
        eor     L8D67,x
        .byte   $67
        lda     $ED67,x
        .byte   $67
        ora     $4D68,x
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
L8A49:  sta     $BD6A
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
L8A7B:  and     $6D6F,x
        .byte   $6F
        sta     $CD6F,x
        .byte   $6F
        sbc     $2D6F,x
        bvs     L8AE5
        bvs     L8A17
        bvs     L8A49
        bvs     L8A7B
        bvs     L8AAD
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
        eor     L8D73,x
        .byte   $73
        .byte   $BD
        .byte   $73
L8AAD:  sbc     $1D73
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
L8AE5:  and     $5D79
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
        jsr     L8CBC
        lda     #$02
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
        beq     L8B85
        lda     $9B
        sec
        sbc     #$01
        bne     L8B77
        lda     #$1C
L8B77:  sta     $9B
        sta     $1F
        ldy     #$01
        jsr     LC858
        lda     #$03
        jsr     LC8A1
L8B85:  lda     $B5
        and     #$40
        beq     L8BA4
        lda     $9B
        clc
        adc     #$01
        cmp     #$1D
        bcc     L8B96
        lda     #$01
L8B96:  sta     $9B
        sta     $1F
        ldy     #$01
        jsr     LC858
        lda     #$03
        jsr     LC8A1
L8BA4:  lda     $B5
        and     #$10
        beq     L8BAF
        lda     $9B
        jsr     LE659
L8BAF:  lda     $B5
        and     #$22
        beq     L8BBA
        lda     #$00
        jsr     LE659
L8BBA:  lda     $9B
        cmp     #$05
        bcs     L8BC4
        adc     #$2C
        bne     L8BC6
L8BC4:  lda     #$31
L8BC6:  ldy     #$00
        jsr     L8CBC
        jmp     L822E

L8BCE:  lda     $AE
        cmp     #$01
        beq     L8C52
        cmp     #$20
        bcs     L8BDD
        lda     #$01
        clv
        bvc     L8BDF
L8BDD:  lda     #$02
L8BDF:  ora     $AF
        sta     $AF
        rts

L8BE4:  sta     $3000
        tay
        lda     #$5A
        bne     L8C02
L8BEC:  sta     $3000
        tay
        lda     #$31
        bne     L8C02
L8BF4:  sta     $3000
        tay
        lda     #$30
        bne     L8C02
L8BFC:  sta     $3000
        tay
        lda     #$49
L8C02:  sta     $11AC
        txa
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        ora     #$30
        cmp     #$3A
        bcc     L8C12
        adc     #$07
L8C12:  sta     $11A0
        txa
        and     #$0F
        ora     #$30
        cmp     #$3A
        bcc     L8C20
        adc     #$07
L8C20:  sta     $11A2
        tya
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        ora     #$30
        cmp     #$3A
        bcc     L8C30
        adc     #$07
L8C30:  sta     $11A6
        tya
        and     #$0F
        ora     #$30
        cmp     #$3A
        bcc     L8C3E
        adc     #$07
L8C3E:  sta     $11A8
        lda     #$00
        sta     $11A1
        sta     $11A3
        sta     $11A7
        sta     $11A9
        sta     $11AD
L8C52:  ldx     #$00
L8C54:  lda     L8C8C,x
        sta     $118A,x
        inx
        cpx     #$14
        bcc     L8C54
        ldx     #$0F
        lda     #$FF
L8C63:  sta     $2000,x
        dex
        bpl     L8C63
        lda     #$00
        tax
        tay
        sta     $2000
        lda     #$A8
        sta     $2800
        sta     $2801
L8C78:  sta     $3000
L8C7B:  iny
        bne     L8C7B
        inx
        bne     L8C78
        lda     #$00
        sta     $2800
        sta     $2801
L8C89:  jmp     L8C89

L8C8C:  bmi     L8C8E
L8C8E:  jsr     L4F00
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
L8CA0:  sty     $67
L8CA2:  ldy     #$00
        sty     $AD
        stx     $AE
        cpx     #$60
        bne     L8CAD
        iny
L8CAD:  clc
        adc     ($AD),y
        iny
        bne     L8CAD
        sta     $3000
        inx
        dec     $67
        bne     L8CA2
        rts

L8CBC:  sty     $21
        asl     a
        tay
        lda     L8CEC,y
        sta     $A8
        lda     L8CED,y
        sta     $A9
        .byte   $A0
L8CCB:  brk
        ldx     #$00
        lda     ($A8),y
        sta     $AA
        iny
        lda     ($A8),y
        sta     $AB
        iny
        lda     ($A8),y
L8CDA:  sta     ($AA,x)
        inc     $AA
        lda     $21
        sta     ($AA,x)
        inc     $AA
        iny
        lda     ($A8),y
        cmp     #$FF
        bne     L8CDA
L8CEB:  rts

L8CEC:  .byte   $74
L8CED:  sta     L8D84
        sta     $8D,x
        .byte   $AB
        sta     L8DC2
        .byte   $D4
L8CF7:  sta     L8DE6
        sbc     ($8D),y
        .byte   $FA
        sta     L8E03
        .byte   $0C
        .byte   $8E
        .byte   $1A
L8D03:  stx     $8E23
        .byte   $2F
        stx     $8E3C
        jmp     $5D8E

        .byte   $8E
        .byte   $6D
L8D0F:  stx     L8E85
        sta     $8E,x
        ldx     $8E
        ldx     $8E,y
        dec     $DD8E
L8D1B:  stx     L8F02
        ora     $418F,y
        .byte   $8F
        .byte   $62
        .byte   $8F
        .byte   $6F
        .byte   $8F
        sei
L8D27:  .byte   $8F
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
        bcc     L8D65
        bcc     L8D8D
        bcc     L8DB3
        bcc     L8DBF
        bcc     L8CCB
        bcc     L8CDA
        .byte   $90
L8D46:  ldy     $90
        ldx     $B890
        bcc     L8D0F
        bcc     L8D1B
        bcc     L8D27
        bcc     L8D46
        bcc     L8D61
        sta     ($2E),y
        sta     ($51),y
        sta     ($61),y
        sta     ($71),y
        sta     ($87),y
        sta     ($95),y
L8D61:  sta     ($AF),y
        sta     ($CA),y
L8D65:  sta     ($D1),y
L8D67:  sta     ($D8),y
        .byte   $91
L8D6A:  .byte   $DF
        sta     ($E6),y
        sta     ($05),y
        .byte   $92
        jsr     L4292
L8D73:  .byte   $92
        .byte   $04
        ora     ($3B),y
        eor     ($4D,x)
        jsr     L5441
        jsr     L3034
        .byte   $42
        jsr     L4B4F
        .byte   $FF
L8D84:  .byte   $04
        ora     ($3B),y
        eor     ($4D,x)
        jsr     L5441
        .byte   $20
L8D8D:  .byte   $34
        bmi     L8DD2
        jsr     L4142
        .byte   $44
        .byte   $FF
        bit     $4311
        .byte   $4F
        jmp     L3B4F

        jsr     L413B
        eor     $4120
        .byte   $54
        jsr     L3033
        lsr     $20
        .byte   $4F
        .byte   $4B
        .byte   $FF
        bit     $4311
        .byte   $4F
        jmp     L3B4F

        .byte   $20
L8DB3:  .byte   $3B
        eor     ($4D,x)
        jsr     L5441
        jsr     L3033
        lsr     $20
        .byte   $42
L8DBF:  eor     ($44,x)
        .byte   $FF
L8DC2:  .byte   $04
        .byte   $12
        .byte   $3B
        .byte   $4F
        eor     $4120
        .byte   $54
        jsr     L3534
        lsr     $20
        .byte   $42
        eor     ($44,x)
L8DD2:  jsr     L84FF
        .byte   $12
        .byte   $3B
        .byte   $4F
        eor     $4120
        .byte   $54
        jsr     L3533
        lsr     $20
        .byte   $42
        eor     ($44,x)
        .byte   $20
        .byte   $FF
L8DE6:  sty     $14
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
        bvc     L8E40
        .byte   $3B
        eor     $31
        .byte   $FF
L8E03:  .byte   $04
        asl     $53,x
        bvc     L8E49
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
L8E1A:  .byte   $04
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
L8E2F:  .byte   $04
        clc
        .byte   $3B
        eor     #$47
        pha
        .byte   $54
        jsr     L4F43
        eor     #$4E
        .byte   $FF
        ldy     #$14
        bvc     L8E8C
L8E40:  eor     ($59,x)
        eor     $3B
        jsr     L2032
        .byte   $4C
        .byte   $45
L8E49:  lsr     $54
        .byte   $FF
L8E4C:  jsr     L5015
        jmp     L5941

        eor     $3B
        jsr     L2032
        .byte   $3B
        eor     #$47
        pha
        .byte   $54
        .byte   $FF
        ldy     #$15
        bvc     L8EAD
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
L8E85:  ldy     #$16
        bvc     L8ED5
        eor     ($59,x)
        .byte   $45
L8E8C:  .byte   $3B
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
        bvc     L8EF6
        eor     ($59,x)
        .byte   $45
L8EAD:  .byte   $3B
        jsr     L2031
        .byte   $44
        .byte   $4F
        .byte   $57
        lsr     $20FF
        clc
        bvc     L8F06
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
L8ED5:  pha
        jsr     L5420
        eor     $53
        .byte   $54
        .byte   $FF
        stx     $1D
        bvc     L8F1C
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
L8EF6:  .byte   $3B
        jsr     L454E
        cli
        .byte   $54
        jsr     L4554
        .byte   $53
        .byte   $54
        .byte   $FF
L8F02:  .byte   $14
        .byte   $13
        .byte   $53
        .byte   $43
L8F06:  .byte   $3B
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
L8F1C:  jmp     L5941

        eor     $3B
        jsr     L2031
        jmp     L4645

        .byte   $54
        and     $493B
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
        lsr     L82FF
        asl     L4C50,x
        eor     ($59,x)
        eor     $3B
        jsr     L2032
        .byte   $53
        .byte   $54
        eor     ($3B,x)
        .byte   $54
        jsr     L4F54
        jsr     L4843
        eor     ($4E,x)
        .byte   $47
        eor     $20
        .byte   $43
        .byte   $4F
        jmp     L3B4F

        .byte   $FF
        asl     $4311,x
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
        asl     $4720,x
        .byte   $3B
        eor     $45
        lsr     LC0FF
        asl     $4220,x
        jmp     L4555

        jsr     LC0FF
        asl     $4956,x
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
        bpl     L8FF5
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
        lsr     $4420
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
L8FF5:  jsr     L453B
        .byte   $54
        eor     $53
        .byte   $54
        jsr     L413B
        .byte   $4D
