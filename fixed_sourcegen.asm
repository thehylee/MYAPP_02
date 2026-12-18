; 6502bench SourceGen v1.10.3-dev1
                .addrs  $8000
                sei
                jmp     L8008

                .dd1    $0e
                .dd1    $d7
                .dd1    $00
                .dd1    $80

L8008           cld
                ldx     #$ff
                txs
                lda     #$00
                sta     $280f
                sta     $281f
L8014           clc
                adc     #$01
                cmp     #$07
                bne     L8014
                sta     $280f
                sta     $281f
                lda     #$00
                ldy     #$07
L8025           sta     $2800,y
                sta     $2810,y
                dey
                bpl     L8025
                lda     #$00
                ldx     #$00
L8032           sta     $00,x
                sta     $0100,x
                sta     $0200,x
                sta     $0300,x
                sta     $0400,x
                sta     $0500,x
                sta     $0600,x
                sta     $0700,x
                sta     $0800,x
                sta     $0900,x
                sta     $0a00,x
                sta     $0b00,x
                sta     $0c00,x
                sta     $0d00,x
                sta     $0e00,x
                sta     $0f00,x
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
                sta     $1a00,x
                sta     $1b00,x
                sta     $1c00,x
                sta     $1d00,x
                sta     $1e00,x
                sta     $1f00,x
                sta     $2000,x
                sta     $3000
                inx
                bne     L8032
                sta     $280b
                bit     $2808
                bmi     L80A8
                jsr     LE649
                jmp     LE661

L80A8           ldx     #$00
L80AA           lda     $00,x
                beq     L80B1
                jsr     L8BE4
L80B1           ldy     #$00
                sec
L80B4           tya
                rol     A
                tay
                sta     $00,x
                eor     $00,x
                beq     L80C0
                jmp     L8BEC

L80C0           bcc     L80B4
                ldy     #$ff
                clc
L80C5           tya
                rol     A
                tay
                sta     $00,x
                eor     $00,x
                beq     L80D1
                jmp     L8BF4

L80D1           bcs     L80C5
                sta     $3000
                inx
                bne     L80AA
L80D9           inc     $00,x
                beq     L80E2
                lda     $00,x
                jmp     L8BFC

L80E2           inx
                bne     L80D9
                sta     $3000
                ldx     #$ff
                txs
                lda     #$00
                sta     $af
                sta     $ad
                sta     $ae
L80F3           inc     $ae
                ldy     #$00
L80F7           lda     ($ad),y
                beq     L80FE
                jsr     L8BCE
L80FE           ldx     #$00
                sec
L8101           txa
                rol     A
                tax
                sta     ($ad),y
                eor     ($ad),y
                beq     L810E
                jsr     L8BCE
                sec
L810E           bcc     L8101
                ldx     #$ff
                clc
L8113           txa
                rol     A
                tax
                sta     ($ad),y
                eor     ($ad),y
                beq     L8120
                jsr     L8BCE
                clc
L8120           bcs     L8113
                sta     $3000
                iny
                bne     L80F7
L8128           lda     ($ad),y
                clc
                adc     #$01
                sta     ($ad),y
                beq     L8134
                jsr     L8BCE
L8134           iny
                bne     L8128
                sta     $3000
                lda     $ae
                cmp     #$20
                bcc     L80F3
                jsr     L9290
                lda     #$00
                sta     $b0
                sta     $5e
                lda     $af
                and     #$03
                beq     L817C
                and     #$02
                beq     L815C
                lda     #$2f
                sta     $5e
                lda     #$03
                clv
                bvc     L815E

L815C           lda     #$02
L815E           ldy     #$00
                jsr     L8CBC
                lda     $af
                and     #$01
                beq     L8172
                lda     #$0f
                sta     $5e
                lda     #$01
                clv
                bvc     L8174

L8172           lda     #$00
L8174           ldy     #$00
                jsr     L8CBC
                clv
                bvc     L817E

L817C           inc     $b0
L817E           lda     #$17
                ldy     #$00
                jsr     L8CBC
                lda     #$24
                ldy     #$00
                jsr     L8CBC
                ldx     #$0f
                lda     #$ff
L8190           sta     $2000,x
                dex
                bpl     L8190
                lda     #$00
                sta     $2000
                inc     $b0
                jmp     L822E

                .dd1    $a5
                .dd1    $5e
                .dd1    $f0
                .dd1    $21
                .dd1    $29
                .dd1    $10
                .dd1    $d0
                .dd1    $05
                .dd1    $a9
                .dd1    $a8
                .dd1    $b8
                .dd1    $50
                .dd1    $02
                .dd1    $a9
                .dd1    $00
                .dd1    $c6
                .dd1    $5e
                .dd1    $d0
                .dd1    $02
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $00
                .dd1    $28
                .dd1    $8d
                .dd1    $01
                .dd1    $28
                .dd1    $a5
                .dd1    $5e
                .dd1    $c9
                .dd1    $1f
                .dd1    $d0
                .dd1    $04
                .dd1    $a9
                .dd1    $13
                .dd1    $85
                .dd1    $5e
                .dd1    $a5
                .dd1    $b5
                .dd1    $29
                .dd1    $08
                .dd1    $f0
                .dd1    $0a
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $00
                .dd1    $28
                .dd1    $8d
                .dd1    $01
                .dd1    $28
                .dd1    $c6
                .dd1    $b0
                .dd1    $4c
                .dd1    $2e
                .dd1    $82
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $00
                .dd1    $28
                .dd1    $8d
                .dd1    $01
                .dd1    $28
                .dd1    $a9
                .dd1    $25
                .dd1    $a0
                .dd1    $00
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $20
                .dd1    $b8
                .dd1    $d5
                .dd1    $a9
                .dd1    $00
                .dd1    $a2
                .dd1    $40
                .dd1    $a0
                .dd1    $40
                .dd1    $20
                .dd1    $a0
                .dd1    $8c
                .dd1    $18
                .dd1    $6d
                .dd1    $00
                .dd1    $60
                .dd1    $48
                .dd1    $20
                .dd1    $c2
                .dd1    $d5
                .dd1    $68
                .dd1    $a2
                .dd1    $40
                .dd1    $a0
                .dd1    $c0
                .dd1    $20
                .dd1    $a0
                .dd1    $8c
                .dd1    $18
                .dd1    $6d
                .dd1    $00
                .dd1    $60
                .dd1    $c9
                .dd1    $ff
                .dd1    $f0
                .dd1    $18
                .dd1    $a0
                .dd1    $24
                .dd1    $84
                .dd1    $02
                .dd1    $a0
                .dd1    $12
                .dd1    $84
                .dd1    $03
                .dd1    $20
                .dd1    $64
                .dd1    $92
                .dd1    $a5
                .dd1    $af
                .dd1    $09
                .dd1    $04
                .dd1    $85
                .dd1    $af
                .dd1    $a9
                .dd1    $04
                .dd1    $a0
                .dd1    $00
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $20
                .str    ↑“BU%/”
                .dd1    $29
                .dd1    $0c
                .dd1    $d0
                .dd1    $02
                .dd1    $e6
                .dd1    $b0

L822E           lda     $b2
                sta     $b6
                sta     $280b
                ldx     $2808
                stx     $b2
                eor     #$ff
                and     $b2
                sta     $b4
                lda     $b3
                sta     $b7
                sta     $281b
                ldx     $2818
                stx     $b3
                eor     #$ff
                and     $b3
                sta     $b5
                ldx     #$07
L8254           lda     $b3
                and     L82F2,x
                bne     L8261
                lda     #$00
                sta     $b8,x
                beq     L827C

L8261           inc     $b8,x
                lda     $b8,x
                cmp     L82FA,x
                bcc     L8271
                lda     $b5
                ora     L82F2,x
                sta     $b5
L8271           lda     $b5
                and     L82F2,x
                beq     L827C
                lda     #$00
                sta     $b8,x
L827C           dex
                bpl     L8254
L827F           sta     $280b
                bit     $2808
                bvc     L827F
L8287           lda     $ac
                bne     L8293
                sta     $280b
                bit     $2808
                bvs     L8287
L8293           lda     #$00
                sta     $ac
                lda     $b2
                bmi     L829F
L829B           sei
L829C           jmp     L829C

L829F           sta     $3000
                lda     $b5
                and     #$01
                beq     L82B5
                lda     $b0
                clc
                adc     #$01
                cmp     #$17
                bcc     L82B3
                lda     #$03
L82B3           sta     $b0
L82B5           lda     $b0
                asl     A
                tay
                lda     L82C3,y
                pha
                lda     L82C2,y
                pha
                rts

L82C2           .dd1    $07
L82C3           .dd1    $80
                .dd1    $9f
                .dd1    $81
                .dd1    $d7
                .dd1    $81
                .dd1    $01
                .dd1    $83
                .dd1    $21
                .dd1    $83
                .dd1    $5c
                .dd1    $83
                .dd1    $8a
                .dd1    $83
                .dd1    $b1
                .dd1    $83
                .dd1    $26
                .dd1    $84
                .dd1    $3d
                .dd1    $84
                .dd1    $60
                .dd1    $84
                .dd1    $be
                .dd1    $84
                .dd1    $dc
                .dd1    $84
                .dd1    $0f
                .dd1    $85
                .dd1    $55
                .dd1    $85
                .dd1    $67
                .dd1    $85
                .dd1    $93
                .dd1    $85
                .dd1    $a7
                .dd1    $85
                .dd1    $36
                .dd1    $86
                .dd1    $56
                .dd1    $86
                .dd1    $e9
                .dd1    $86
                .dd1    $56
                .dd1    $86
                .dd1    $0e
                .dd1    $8b
                .dd1    $5b
                .dd1    $8b
L82F2           .dd1    $01
                .dd1    $02
                .dd1    $04
                .dd1    $08
                .dd1    $10
                .dd1    $20
                .dd1    $40
                .dd1    $80
L82FA           .dd1    $3c
                .fill   7,$1e
                .dd1    $78
                .dd1    $20
                .dd1    $90
                .dd1    $92
                .dd1    $20
                .dd1    $49
                .dd1    $e6
                .dd1    $a9
                .dd1    $00
                .dd1    $85
                .dd1    $5e
                .dd1    $85
                .dd1    $5f
                .dd1    $20
                .dd1    $18
                .dd1    $86
                .dd1    $a9
                .dd1    $16
                .dd1    $a0
                .dd1    $00
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $a9
                .dd1    $17
                .dd1    $a0
                .dd1    $00
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .str    ↑“f0%2"”
                .dd1    $06
                .dd1    $0a
                .dd1    $b0
                .dd1    $05
                .dd1    $a0
                .dd1    $00
                .dd1    $b8
                .dd1    $50
                .dd1    $02
                .dd1    $a0
                .dd1    $10
                .dd1    $48
                .dd1    $8a
                .dd1    $48
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $68
                .dd1    $aa
                .dd1    $68
                .dd1    $e8
                .dd1    $e0
                .dd1    $0e
                .dd1    $90
                .str    ↑“h%3"”
                .dd1    $0e
                .dd1    $0a
                .dd1    $b0
                .dd1    $05
                .dd1    $a0
                .dd1    $00
                .dd1    $b8
                .dd1    $50
                .dd1    $02
                .dd1    $a0
                .dd1    $10
                .dd1    $48
                .dd1    $8a
                .dd1    $48
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $68
                .dd1    $aa
                .dd1    $68
                .dd1    $e8
                .dd1    $e0
                .dd1    $16
                .dd1    $90
                .dd1    $e8
                .dd1    $4c
                .dd1    $2e
                .dd1    $82
                .dd1    $a9
                .dd1    $00
                .dd1    $85
                .dd1    $5e
                .dd1    $85
                .dd1    $5f
                .dd1    $20
                .dd1    $18
                .dd1    $86
                .dd1    $20
                .dd1    $ce
                .dd1    $ee
                .dd1    $a9
                .dd1    $17
                .dd1    $a0
                .dd1    $00
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $a9
                .dd1    $27
                .dd1    $a0
                .dd1    $00
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $a9
                .dd1    $28
                .dd1    $a0
                .dd1    $00
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $20
                .dd1    $8f
                .dd1    $c6
                .dd1    $a9
                .dd1    $03
                .dd1    $8d
                .dd1    $b1
                .dd1    $20
                .dd1    $e6
                .dd1    $b0
                .dd1    $4c
                .dd1    $2e
                .dd1    $82
                .dd1    $a5
                .dd1    $b3
                .dd1    $29
                .dd1    $84
                .dd1    $c9
                .dd1    $84
                .dd1    $d0
                .dd1    $1c
                .dd1    $a5
                .dd1    $b5
                .dd1    $29
                .dd1    $10
                .dd1    $f0
                .dd1    $16
                .dd1    $a9
                .dd1    $29
                .dd1    $a0
                .dd1    $00
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $a9
                .dd1    $02
                .dd1    $20
                .dd1    $d4
                .dd1    $f1
                .dd1    $a9
                .dd1    $2a
                .dd1    $a0
                .dd1    $00
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $20
                .dd1    $8f
                .dd1    $c6
                .dd1    $4c
                .dd1    $2e
                .dd1    $82
                .dd1    $a9
                .dd1    $00
                .dd1    $85
                .dd1    $b1
                .dd1    $85
                .dd1    $5e
                .dd1    $85
                .dd1    $5f
                .dd1    $20
                .dd1    $18
                .dd1    $86
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $10
                .dd1    $20
                .dd1    $a9
                .dd1    $10
                .dd1    $8d
                .dd1    $11
                .dd1    $20
                .dd1    $a9
                .dd1    $c0
                .dd1    $8d
                .dd1    $20
                .dd1    $20
                .dd1    $a9
                .dd1    $db
                .dd1    $8d
                .dd1    $21
                .dd1    $20
                .dd1    $a9
                .dd1    $c0
                .dd1    $8d
                .dd1    $30
                .dd1    $20
                .dd1    $a9
                .dd1    $18
                .dd1    $8d
                .dd1    $31
                .dd1    $20
                .dd1    $a9
                .dd1    $36
                .dd1    $a0
                .dd1    $b0
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $a9
                .dd1    $3a
                .dd1    $a0
                .dd1    $00
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $a9
                .dd1    $3b
                .dd1    $a0
                .dd1    $00
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $a9
                .dd1    $40
                .dd1    $a0
                .dd1    $00
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $a9
                .dd1    $41
                .dd1    $a0
                .dd1    $00
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $ad
                .dd1    $bc
                .dd1    $08
                .dd1    $8d
                .dd1    $c1
                .dd1    $05
                .dd1    $8d
                .dd1    $e5
                .dd1    $06
                .dd1    $ad
                .dd1    $25
                .dd1    $eb
                .dd1    $8d
                .dd1    $e7
                .dd1    $06
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $e4
                .dd1    $06
                .dd1    $8d
                .dd1    $e6
                .dd1    $06
                .dd1    $a9
                .dd1    $9a
                .dd1    $8d
                .dd1    $e8
                .dd1    $06
                .dd1    $a9
                .dd1    $97
                .dd1    $8d
                .dd1    $e9
                .dd1    $06
                .dd1    $20
                .dd1    $fd
                .dd1    $94
                .dd1    $e6
                .dd1    $b0
                .dd1    $4c
                .dd1    $2e
                .dd1    $82
                .dd1    $ad
                .dd1    $bc
                .dd1    $08
                .dd1    $8d
                .dd1    $e5
                .dd1    $06
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $e4
                .dd1    $06
                .dd1    $20
                .dd1    $2b
                .dd1    $95
                .dd1    $ad
                .dd1    $e5
                .dd1    $06
                .dd1    $8d
                .dd1    $bc
                .dd1    $08
                .dd1    $4c
                .dd1    $2e
                .dd1    $82
                .dd1    $ad
                .dd1    $bc
                .dd1    $08
                .dd1    $cd
                .dd1    $c1
                .dd1    $05
                .dd1    $f0
                .dd1    $16
                .dd1    $a9
                .dd1    $01
                .dd1    $20
                .dd1    $7c
                .dd1    $ee
                .dd1    $58
                .dd1    $8d
                .dd1    $00
                .dd1    $30
                .dd1    $a5
                .dd1    $6c
                .dd1    $c5
                .dd1    $6d
                .dd1    $d0
                .dd1    $04
                .dd1    $a5
                .dd1    $6e
                .dd1    $c9
                .dd1    $ff
                .dd1    $d0
                .dd1    $f1
                .dd1    $78
                .dd1    $e6
                .dd1    $b0
                .dd1    $4c
                .dd1    $2e
                .dd1    $82
                .dd1    $a9
                .dd1    $00
                .dd1    $85
                .dd1    $b1
                .dd1    $85
                .dd1    $5e
                .dd1    $85
                .dd1    $5f
                .dd1    $20
                .dd1    $18
                .dd1    $86
                .dd1    $a9
                .dd1    $37
                .dd1    $a0
                .dd1    $b0
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $a9
                .dd1    $3a
                .dd1    $a0
                .dd1    $00
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $a9
                .dd1    $3b
                .dd1    $a0
                .dd1    $00
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $a9
                .dd1    $40
                .dd1    $a0
                .dd1    $00
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $a9
                .dd1    $41
                .dd1    $a0
                .dd1    $00
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $ad
                .dd1    $ba
                .dd1    $08
                .dd1    $8d
                .dd1    $c0
                .dd1    $05
                .dd1    $8d
                .dd1    $e4
                .dd1    $06
                .dd1    $ad
                .dd1    $bb
                .dd1    $08
                .dd1    $8d
                .dd1    $c1
                .dd1    $05
                .dd1    $8d
                .dd1    $e5
                .dd1    $06
                .dd1    $ad
                .dd1    $26
                .dd1    $eb
                .dd1    $8d
                .dd1    $e6
                .dd1    $06
                .dd1    $ad
                .dd1    $27
                .dd1    $eb
                .dd1    $8d
                .dd1    $e7
                .dd1    $06
                .dd1    $a9
                .dd1    $5a
                .dd1    $8d
                .dd1    $e8
                .dd1    $06
                .dd1    $a9
                .dd1    $99
                .dd1    $8d
                .dd1    $e9
                .dd1    $06
                .dd1    $20
                .dd1    $fd
                .dd1    $94
                .dd1    $e6
                .dd1    $b0
                .dd1    $4c
                .dd1    $2e
                .dd1    $82
                .dd1    $ad
                .dd1    $ba
                .dd1    $08
                .dd1    $8d
                .dd1    $e4
                .dd1    $06
                .dd1    $ad
                .dd1    $bb
                .dd1    $08
                .dd1    $8d
                .dd1    $e5
                .dd1    $06
                .dd1    $20
                .dd1    $2b
                .dd1    $95
                .dd1    $ad
                .dd1    $e5
                .dd1    $06
                .dd1    $8d
                .dd1    $bb
                .dd1    $08
                .dd1    $ad
                .dd1    $e4
                .dd1    $06
                .dd1    $8d
                .dd1    $ba
                .dd1    $08
                .dd1    $4c
                .dd1    $2e
                .dd1    $82
                .dd1    $ad
                .dd1    $ba
                .dd1    $08
                .dd1    $cd
                .dd1    $c0
                .dd1    $05
                .dd1    $d0
                .dd1    $08
                .dd1    $ad
                .dd1    $bb
                .dd1    $08
                .dd1    $cd
                .dd1    $c1
                .dd1    $05
                .dd1    $f0
                .dd1    $16
                .dd1    $a9
                .dd1    $01
                .dd1    $20
                .dd1    $7c
                .dd1    $ee
                .dd1    $58
                .dd1    $8d
                .dd1    $00
                .dd1    $30
                .dd1    $a5
                .dd1    $6c
                .dd1    $c5
                .dd1    $6d
                .dd1    $d0
                .dd1    $04
                .dd1    $a5
                .dd1    $6e
                .dd1    $c9
                .dd1    $ff
                .dd1    $d0
                .dd1    $f1
                .dd1    $78
                .dd1    $e6
                .dd1    $b0
                .dd1    $4c
                .dd1    $2e
                .dd1    $82
                .dd1    $80
                .dd1    $40
                .dd1    $20
                .dd1    $10
                .dd1    $08
                .dd1    $04
                .dd1    $02
                .dd1    $01
                .dd1    $a9
                .dd1    $00
                .dd1    $85
                .dd1    $b1
                .dd1    $85
                .dd1    $5e
                .dd1    $85
                .dd1    $5f
                .dd1    $20
                .dd1    $18
                .dd1    $86
                .dd1    $a9
                .dd1    $38
                .dd1    $a0
                .dd1    $b0
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $a9
                .dd1    $42
                .dd1    $a0
                .dd1    $00
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $a9
                .dd1    $43
                .dd1    $a0
                .dd1    $00
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $c1
                .dd1    $05
                .dd1    $8d
                .dd1    $fa
                .dd1    $08
                .dd1    $8d
                .dd1    $e4
                .dd1    $06
                .dd1    $8d
                .dd1    $e5
                .dd1    $06
                .dd1    $8d
                .dd1    $e6
                .dd1    $06
                .dd1    $8d
                .dd1    $e7
                .dd1    $06
                .str    ↑“):”,$8d,“h”
                .dd1    $06
                .dd1    $a9
                .dd1    $99
                .dd1    $8d
                .dd1    $e9
                .dd1    $06
                .dd1    $20
                .dd1    $fd
                .dd1    $94
                .dd1    $e6
                .dd1    $b0
                .dd1    $4c
                .dd1    $2e
                .dd1    $82
                .dd1    $ad
                .dd1    $fa
                .dd1    $08
                .dd1    $8d
                .dd1    $e5
                .dd1    $06
                .dd1    $20
                .dd1    $2b
                .dd1    $95
                .dd1    $ad
                .dd1    $e5
                .dd1    $06
                .dd1    $8d
                .dd1    $fa
                .dd1    $08
                .dd1    $4c
                .dd1    $2e
                .dd1    $82
                .dd1    $ad
                .dd1    $fa
                .dd1    $08
                .dd1    $29
                .dd1    $07
                .dd1    $f0
                .dd1    $20
                .dd1    $a9
                .dd1    $39
                .dd1    $a0
                .dd1    $b0
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $ad
                .dd1    $fa
                .dd1    $08
                .dd1    $29
                .dd1    $07
                .dd1    $20
                .dd1    $d4
                .dd1    $f1
                .dd1    $58
                .dd1    $8d
                .dd1    $00
                .dd1    $30
                .dd1    $a5
                .dd1    $6c
                .dd1    $c5
                .dd1    $6d
                .dd1    $d0
                .dd1    $04
                .dd1    $a5
                .dd1    $6e
                .dd1    $c9
                .dd1    $ff
                .dd1    $d0
                .dd1    $f1
                .dd1    $78
                .dd1    $e6
                .dd1    $b0
                .dd1    $4c
                .dd1    $2e
                .dd1    $82
                .dd1    $a9
                .dd1    $ff
                .dd1    $8d
                .dd1    $89
                .dd1    $06
                .dd1    $20
                .dd1    $9c
                .dd1    $93
                .dd1    $a5
                .dd1    $b5
                .dd1    $09
                .dd1    $04
                .dd1    $85
                .dd1    $b5
                .dd1    $a9
                .dd1    $ff
                .dd1    $85
                .dd1    $9b
                .str    ↑“f0%5”
                .dd1    $29
                .dd1    $08
                .dd1    $f0
                .dd1    $08
                .dd1    $c6
                .dd1    $9b
                .dd1    $10
                .dd1    $04
                .dd1    $a9
                .dd1    $08
                .dd1    $85
                .dd1    $9b
                .dd1    $a5
                .dd1    $b5
                .dd1    $29
                .dd1    $04
                .dd1    $f0
                .dd1    $0c
                .dd1    $e6
                .dd1    $9b
                .dd1    $a5
                .dd1    $9b
                .dd1    $c9
                .dd1    $09
                .dd1    $90
                .dd1    $04
                .dd1    $a9
                .dd1    $00
                .dd1    $85
                .dd1    $9b
                .dd1    $a5
                .dd1    $b5
                .dd1    $29
                .dd1    $10
                .dd1    $f0
                .dd1    $03
                .dd1    $20
                .dd1    $9c
                .dd1    $93
                .dd1    $a5
                .dd1    $b5
                .dd1    $29
                .dd1    $0c
                .dd1    $f0
                .dd1    $35
                .dd1    $a4
                .dd1    $9b
                .dd1    $b9
                .dd1    $0f
                .dd1    $86
                .dd1    $85
                .dd1    $5e
                .dd1    $a9
                .dd1    $00
                .dd1    $85
                .dd1    $5f
                .dd1    $20
                .dd1    $18
                .dd1    $86
                .dd1    $a9
                .dd1    $17
                .dd1    $a0
                .dd1    $00
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $a9
                .dd1    $18
                .dd1    $a0
                .dd1    $00
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $a9
                .dd1    $19
                .dd1    $a0
                .dd1    $00
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $a9
                .dd1    $1a
                .dd1    $a0
                .dd1    $00
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $ad
                .dd1    $89
                .dd1    $06
                .dd1    $18
                .dd1    $69
                .dd1    $1c
                .dd1    $a0
                .dd1    $60
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $4c
                .dd1    $2e
                .dd1    $82
                .dd1    $10
                .dd1    $7f
                .str    “}~yz{|”
                .dd1    $0f
                .dd1    $a9
                .dd1    $00
                .dd1    $85
                .dd1    $aa
                .dd1    $a9
                .dd1    $10
                .dd1    $85
                .dd1    $ab
                .dd1    $a0
                .dd1    $00
                .dd1    $a5
                .dd1    $5e
                .dd1    $91
                .dd1    $aa
                .dd1    $c8
                .dd1    $a5
                .dd1    $5f
                .dd1    $91
                .str    ↑“*HPtf+%+I”
                .dd1    $20
                .dd1    $90
                .dd1    $ea
                .dd1    $60
                .dd1    $20
                .dd1    $90
                .dd1    $92
                .dd1    $a9
                .dd1    $00
                .dd1    $85
                .dd1    $5e
                .dd1    $85
                .dd1    $5f
                .dd1    $20
                .dd1    $18
                .dd1    $86
                .dd1    $a9
                .dd1    $5a
                .dd1    $85
                .dd1    $ad
                .dd1    $a9
                .dd1    $86
                .dd1    $85
                .dd1    $ae
                .dd1    $20
                .dd1    $0a
                .dd1    $87
                .dd1    $a9
                .dd1    $1b
                .dd1    $a0
                .dd1    $00
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $e6
                .dd1    $b0
                .dd1    $4c
                .dd1    $2e
                .dd1    $82
                .dd1    $2f
                .dd1    $ff
                .dd1    $10
                .dd1    $3f
                .dd1    $ff
                .dd1    $10
                .dd1    $2f
                .dd1    $ff
                .dd1    $10
                .dd1    $3f
                .dd1    $ff
                .dd1    $10
                .dd1    $2f
                .dd1    $ff
                .dd1    $10
                .dd1    $3f
                .dd1    $ff
                .dd1    $10
                .dd1    $2f
                .dd1    $ff
                .dd1    $10
                .dd1    $3f
                .dd1    $ff
                .dd1    $10
                .dd1    $2f
                .dd1    $ff
                .dd1    $10
                .dd1    $3f
                .dd1    $ff
                .dd1    $10
                .dd1    $2f
                .dd1    $ff
                .dd1    $10
                .dd1    $3f
                .dd1    $ff
                .dd1    $10
                .dd1    $2f
                .dd1    $ff
                .dd1    $10
                .dd1    $3f
                .dd1    $ff
                .dd1    $10
                .dd1    $2f
                .dd1    $ff
                .dd1    $10
                .dd1    $3f
                .dd1    $ff
                .dd1    $10
                .dd1    $2f
                .dd1    $ff
                .dd1    $10
                .dd1    $4f
                .dd1    $ff
                .dd1    $10
                .dd1    $2f
                .dd1    $ff
                .dd1    $10
                .dd1    $4f
                .dd1    $ff
                .dd1    $10
                .dd1    $2f
                .dd1    $ff
                .dd1    $10
                .dd1    $4f
                .dd1    $ff
                .dd1    $10
                .dd1    $2f
                .dd1    $ff
                .dd1    $10
                .dd1    $4f
                .dd1    $ff
                .dd1    $10
                .dd1    $2f
                .dd1    $ff
                .dd1    $10
                .dd1    $4f
                .dd1    $ff
                .dd1    $10
                .dd1    $2f
                .dd1    $ff
                .dd1    $10
                .dd1    $4f
                .dd1    $ff
                .dd1    $10
                .dd1    $2f
                .dd1    $ff
                .dd1    $10
                .dd1    $4f
                .dd1    $ff
                .dd1    $10
                .dd1    $2f
                .dd1    $ff
                .dd1    $10
                .dd1    $4f
                .dd1    $ff
                .dd1    $10
                .dd1    $2f
                .dd1    $ff
                .dd1    $10
                .dd1    $5f
                .dd1    $ff
                .dd1    $10
                .dd1    $2f
                .dd1    $ff
                .dd1    $10
                .dd1    $5f
                .dd1    $ff
                .dd1    $10
                .dd1    $2f
                .dd1    $ff
                .dd1    $10
                .dd1    $5f
                .dd1    $ff
                .dd1    $10
                .dd1    $2f
                .dd1    $ff
                .dd1    $10
                .dd1    $5f
                .dd1    $ff
                .dd1    $10
                .dd1    $2f
                .dd1    $ff
                .dd1    $10
                .dd1    $5f
                .dd1    $ff
                .dd1    $10
                .dd1    $2f
                .dd1    $ff
                .dd1    $10
                .dd1    $5f
                .dd1    $ff
                .dd1    $10
                .dd1    $2f
                .dd1    $ff
                .dd1    $10
                .dd1    $5f
                .dd1    $ff
                .dd1    $10
                .dd1    $2f
                .dd1    $ff
                .dd1    $10
                .dd1    $5f
                .dd1    $ff
                .dd1    $10
                .dd1    $a2
                .dd1    $00
                .dd1    $8a
                .dd1    $9d
                .dd1    $00
                .dd1    $20
                .str    ↑“hPy)”
                .dd1    $97
                .dd1    $85
                .dd1    $ad
                .dd1    $a9
                .dd1    $87
                .dd1    $85
                .dd1    $ae
                .dd1    $20
                .dd1    $0a
                .dd1    $87
                .dd1    $a9
                .dd1    $22
                .dd1    $a0
                .dd1    $00
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $e6
                .dd1    $b0
                .dd1    $4c
                .dd1    $2e
                .dd1    $82
                .dd1    $a9
                .dd1    $00
                .dd1    $85
                .dd1    $5e
                .dd1    $85
                .dd1    $5f
                .dd1    $20
                .dd1    $18
                .dd1    $86
                .dd1    $a9
                .dd1    $88
                .dd1    $85
                .dd1    $aa
                .dd1    $a9
                .dd1    $11
                .dd1    $85
                .dd1    $ab
                .dd1    $a2
                .dd1    $00
                .dd1    $a9
                .dd1    $01
                .dd1    $8d
                .dd1    $8b
                .dd1    $06
                .dd1    $a0
                .dd1    $00
                .dd1    $ce
                .dd1    $8b
                .dd1    $06
                .dd1    $d0
                .dd1    $26
                .dd1    $a1
                .dd1    $ad
                .dd1    $85
                .dd1    $5e
                .dd1    $20
                .dd1    $8b
                .str    ↑$87,“!-”,$8d,$8a
                .dd1    $06
                .dd1    $20
                .dd1    $8b
                .str    ↑$87,“!-”,$8d
                .dd1    $8b
                .dd1    $06
                .dd1    $20
                .dd1    $8b
                .dd1    $87
                .dd1    $a5
                .dd1    $5e
                .dd1    $29
                .dd1    $f0
                .dd1    $85
                .dd1    $5f
                .dd1    $a5
                .dd1    $5e
                .dd1    $29
                .dd1    $0f
                .dd1    $85
                .dd1    $5e
                .dd1    $b8
                .dd1    $50
                .dd1    $15
                .dd1    $a5
                .dd1    $5e
                .dd1    $18
                .dd1    $6d
                .dd1    $8a
                .dd1    $06
                .dd1    $85
                .dd1    $5e
                .dd1    $29
                .dd1    $f0
                .dd1    $18
                .dd1    $65
                .dd1    $5f
                .dd1    $85
                .dd1    $5f
                .dd1    $a5
                .dd1    $5e
                .dd1    $29
                .dd1    $0f
                .dd1    $85
                .dd1    $5e
                .dd1    $a5
                .dd1    $5e
                .dd1    $91
                .dd1    $aa
                .dd1    $c8
                .dd1    $a5
                .dd1    $5f
                .dd1    $91
                .dd1    $aa
                .dd1    $c8
                .dd1    $c0
                .dd1    $40
                .dd1    $90
                .dd1    $b2
                .dd1    $a5
                .dd1    $aa
                .dd1    $18
                .dd1    $69
                .dd1    $80
                .dd1    $85
                .dd1    $aa
                .dd1    $a5
                .dd1    $ab
                .dd1    $69
                .dd1    $00
                .dd1    $85
                .dd1    $ab
                .dd1    $c9
                .dd1    $1e
                .dd1    $90
                .dd1    $9f
                .dd1    $a9
                .dd1    $17
                .dd1    $a0
                .dd1    $00
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $60
                .dd1    $a5
                .dd1    $ad
                .dd1    $18
                .dd1    $69
                .dd1    $01
                .dd1    $85
                .dd1    $ad
                .dd1    $90
                .dd1    $02
                .dd1    $e6
                .dd1    $ae
                .dd1    $60
                .dd1    $00
                .dd1    $00
                .dd1    $40
                .dd1    $00
                .dd1    $01
                .dd1    $20
                .dd1    $20
                .dd1    $01
                .dd1    $20
                .dd1    $40
                .dd1    $01
                .dd1    $20
                .dd1    $60
                .dd1    $01
                .dd1    $20
                .dd1    $80
                .dd1    $01
                .dd1    $20
                .dd1    $a0
                .dd1    $01
                .dd1    $20
                .dd1    $c0
                .dd1    $01
                .dd1    $20
                .dd1    $e0
                .dd1    $01
                .dd1    $20
                .dd1    $00
                .dd1    $00
                .dd1    $80
                .dd1    $00
                .dd1    $20
                .dd1    $08
                .dd1    $01
                .dd1    $20
                .dd1    $08
                .dd1    $02
                .dd1    $20
                .dd1    $08
                .dd1    $03
                .dd1    $20
                .dd1    $08
                .dd1    $04
                .dd1    $20
                .dd1    $08
                .dd1    $05
                .dd1    $20
                .dd1    $08
                .dd1    $06
                .dd1    $20
                .dd1    $08
                .dd1    $07
                .dd1    $20
                .dd1    $08
                .dd1    $08
                .dd1    $20
                .dd1    $08
                .dd1    $09
                .dd1    $20
                .dd1    $08
                .dd1    $0a
                .dd1    $20
                .dd1    $08
                .dd1    $0b
                .dd1    $20
                .dd1    $08
                .dd1    $0c
                .dd1    $20
                .dd1    $08
                .dd1    $0d
                .dd1    $20
                .dd1    $08
                .dd1    $0e
                .dd1    $20
                .dd1    $08
                .dd1    $0f
                .dd1    $20
                .dd1    $08
                .dd1    $10
                .dd1    $20
                .dd1    $08
                .dd1    $11
                .dd1    $20
                .dd1    $08
                .dd1    $12
                .dd1    $20
                .dd1    $08
                .dd1    $13
                .dd1    $20
                .dd1    $08
                .dd1    $14
                .dd1    $20
                .dd1    $08
                .dd1    $15
                .dd1    $20
                .dd1    $08
                .dd1    $16
                .dd1    $20
                .dd1    $08
                .dd1    $17
                .dd1    $20
                .dd1    $08
                .dd1    $18
                .dd1    $20
                .dd1    $08
                .dd1    $19
                .dd1    $20
                .dd1    $08
                .dd1    $1a
                .dd1    $20
                .dd1    $08
                .dd1    $1b
                .dd1    $20
                .dd1    $08
                .dd1    $1c
                .dd1    $20
                .dd1    $08
                .dd1    $1d
                .dd1    $20
                .dd1    $08
                .dd1    $1e
                .dd1    $20
                .dd1    $08
                .dd1    $1f
                .dd1    $20
                .dd1    $08
                .dd1    $00
                .dd1    $00
                .dd1    $40

L8818           sta     $06a1
                lda     #$01
                sta     $06a2
                lda     #$00
                sta     $06a3
L8825           lda     $06a3
                beq     L8825
                lda     $06a1
                jsr     L883B
                lda     #$03
                sta     $06a2
L8835           lda     $06a3
                bne     L8835
                rts

L883B           sta     $0651
                tay
                cmp     #$08
                bne     L8849
                jsr     LD5C2
                clv
                bvc     L884C

L8849           jsr     LD5B8
L884C           lda     L889C,y
                sta     $5c
                lda     L889D,y
                sta     $5d
                lda     #$02
                sta     $0682
                lda     #$00
                sta     $0683
                sta     $0684
                sta     $aa
                lda     #$10
                sta     $ab
L8869           ldy     #$00
L886B           jsr     L88AA
                lda     $0685
                sta     ($aa),y
                iny
                lda     $0686
                sta     ($aa),y
                iny
                cpy     #$54
                bcc     L886B
                lda     $aa
                clc
                adc     #$80
                sta     $aa
                lda     $ab
                adc     #$00
                sta     $ab
                cmp     #$1f
                bcc     L8869
                lda     $0651
                cmp     #$05
                bcs     L889B
                lda     #$36
                jsr     LD670
L889B           rts

L889C           .dd1    $7c
L889D           .str    “Q|Q|Q"W”
                .dd1    $1c
                .dd1    $7a
                .dd1    $c1
                .dd1    $5c
                .dd1    $66
                .dd1    $62

L88AA           ldx     #$00
                lda     $0682
                bne     L88BC
                dec     $0684
                bne     L88BB
                lda     #$02
                sta     $0682
L88BB           rts

L88BC           cmp     #$01
                bne     L88DA
L88C0           clc
                lda     $0685
                adc     #$01
                sta     $0685
                bcc     L88CE
                inc     $0686
L88CE           dec     $0683
                bne     L88D8
                lda     #$02
                sta     $0682
L88D8           bne     L8945

L88DA           lda     ($5c,x)
                sta     $0687
                bpl     L88E5
                lda     #$ff
                bne     L88E7

L88E5           lda     #$00
L88E7           sta     $0688
                jsr     L8946
                lda     $0687
                cmp     #$80
                bne     L8907
                lda     ($5c,x)
                sta     $0685
                jsr     L8946
                lda     ($5c,x)
                sta     $0686
                jsr     L8946
                clv
                bvc     L8945

L8907           cmp     #$81
                bne     L891E
                lda     #$01
                sta     $0682
                lda     ($5c,x)
                sta     $0683
                jsr     L8946
                jmp     L88C0

                .dd1    $b8
                .dd1    $50
                .dd1    $27

L891E           cmp     #$7f
                bne     L8935
                lda     #$00
                sta     $0682
                lda     ($5c,x)
                sec
                sbc     #$01
                sta     $0684
                jsr     L8946
                clv
                bvc     L8945

L8935           clc
                adc     $0685
                sta     $0685
                lda     $0688
                adc     $0686
                sta     $0686
L8945           rts

L8946           lda     $5c
                clc
                adc     #$01
                sta     $5c
                bcc     L8951
                inc     $5d
L8951           rts

L8952           lda     #$02
                sta     $0682
                lda     #$00
                sta     $0683
                sta     $0684
                sta     $068b
                lda     #$20
                sta     $aa
                lda     #$16
                sta     $ab
                tya
                asl     A
                tay
                jsr     LD5B8
                lda     L89AB,y
                sta     $5c
                lda     L89AC,y
                sta     $5d
L897A           ldy     #$00
L897C           jsr     L88AA
                lda     $0685
                sta     ($aa),y
                iny
                lda     $0686
                and     #$0f
                ora     #$80
                sta     ($aa),y
                iny
                cpy     #$14
                bcc     L897C
                lda     $aa
                clc
                adc     #$80
                sta     $aa
                lda     $ab
                adc     #$00
                sta     $ab
                inc     $068b
                lda     $068b
                cmp     #$08
                bcc     L897A
                rts

L89AB           .dd1    $04
L89AC           .dd1    $56
                .dd1    $3b
                .dd1    $56
                .dd1    $83
                .dd1    $56
                .dd1    $bf
                .dd1    $56
                .dd1    $f7
                .dd1    $56
                .dd1    $11
                .dd1    $57

L89B7           lda     #$00
                sta     $068b
                lda     $06a4
                bne     L89CC
                lda     #$22
                sta     $aa
                lda     #$13
                sta     $ab
                clv
                bvc     L89D4

L89CC           lda     #$2a
                sta     $aa
                lda     #$13
                sta     $ab
L89D4           jsr     LD5B8
                tya
                asl     A
                tay
                lda     L8A1D,y
                sta     $5a
                lda     L8A1E,y
                sta     $5b
L89E4           ldy     #$00
L89E6           lda     ($5a),y
                sta     ($aa),y
                iny
                lda     ($5a),y
                and     #$0f
                ora     #$50
                sta     ($aa),y
                iny
                cpy     #$08
                bcc     L89E6
                lda     $aa
                clc
                adc     #$80
                sta     $aa
                lda     $ab
                adc     #$00
                sta     $ab
                lda     $5a
                clc
                adc     #$08
                sta     $5a
                lda     $5b
                adc     #$00
                sta     $5b
                inc     $068b
                lda     $068b
                cmp     #$06
                bcc     L89E4
                rts

L8A1D           .dd1    $6d
L8A1E           .dd1    $66
                .dd1    $9d
                .dd1    $66
                .dd1    $cd
                .dd1    $66
                .dd1    $fd
                .str    “f-g]g”
                .dd1    $8d
                .dd1    $67
                .dd1    $bd
                .dd1    $67
                .dd1    $ed
                .dd1    $67
                .dd1    $1d
                .str    “hMh}h”
                .dd1    $ad
                .dd1    $68
                .dd1    $dd
                .str    “h”,$0d,“i=imi”
                .dd1    $9d
                .dd1    $69
                .dd1    $cd
                .dd1    $69
                .dd1    $fd
                .str    “i-j]j”
                .dd1    $8d
                .dd1    $6a
                .dd1    $bd
                .dd1    $6a
                .dd1    $ed
                .dd1    $6a
                .dd1    $1d
                .str    “kMk}k”
                .dd1    $ad
                .dd1    $6b
                .dd1    $dd
                .str    “k”,$0d,“l=lml”
                .dd1    $9d
                .dd1    $6c
                .dd1    $cd
                .dd1    $6c
                .dd1    $fd
                .str    “l-m]m”
                .dd1    $8d
                .dd1    $6d
                .dd1    $bd
                .dd1    $6d
                .dd1    $ed
                .dd1    $6d
                .dd1    $1d
                .str    “nMn}n”
                .dd1    $ad
                .dd1    $6e
                .dd1    $dd
                .str    “n”,$0d,“o=omo”
                .dd1    $9d
                .dd1    $6f
                .dd1    $cd
                .dd1    $6f
                .dd1    $fd
                .str    “o-p]p”
                .dd1    $8d
                .dd1    $70
                .dd1    $bd
                .dd1    $70
                .dd1    $ed
                .dd1    $70
                .dd1    $1d
                .str    “qMq}q”
                .dd1    $ad
                .dd1    $71
                .dd1    $dd
                .str    “q”,$0d,“r=rmr”
                .dd1    $9d
                .dd1    $72
                .dd1    $cd
                .dd1    $72
                .dd1    $fd
                .str    “r-s]s”
                .dd1    $8d
                .dd1    $73
                .dd1    $bd
                .dd1    $73
                .dd1    $ed
                .dd1    $73
                .dd1    $1d
                .str    “tMt}t”
                .dd1    $ad
                .dd1    $74
                .dd1    $dd
                .str    “t”,$0d,“u=umu”
                .dd1    $9d
                .dd1    $75
                .dd1    $cd
                .dd1    $75
                .dd1    $fd
                .str    “u-v]v”
                .dd1    $8d
                .dd1    $76
                .dd1    $bd
                .dd1    $76
                .dd1    $ed
                .dd1    $76
                .dd1    $1d
                .str    “wMw}w”
                .dd1    $ad
                .dd1    $77
                .dd1    $dd
                .str    “w”,$0d,“x=xmx”
                .dd1    $9d
                .dd1    $78
                .dd1    $cd
                .dd1    $78
                .dd1    $fd
                .str    “x-y]y”
                .dd1    $8d
                .dd1    $79
                .dd1    $bd
                .dd1    $79
                .dd1    $ed
                .dd1    $79
                .dd1    $1d
                .str    “zMz}z”
                .dd1    $ad
                .dd1    $7a
                .dd1    $dd
                .str    “z”,$0d,“{={m{”
                .dd1    $9d
                .dd1    $7b
                .dd1    $cd
                .dd1    $7b
                .dd1    $fd
                .str    “{-|]|”
                .dd1    $8d
                .dd1    $7c
                .dd1    $bd
                .dd1    $7c
                .dd1    $ed
                .dd1    $7c
                .dd1    $20
                .dd1    $49
                .dd1    $e6
                .dd1    $58
                .dd1    $20
                .dd1    $90
                .dd1    $92
                .dd1    $a9
                .dd1    $00
                .dd1    $85
                .dd1    $5e
                .dd1    $85
                .dd1    $5f
                .dd1    $20
                .dd1    $18
                .dd1    $86
                .dd1    $a9
                .dd1    $2b
                .dd1    $a0
                .dd1    $00
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $a9
                .dd1    $2c
                .dd1    $a0
                .dd1    $00
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $a9
                .dd1    $32
                .dd1    $a0
                .dd1    $00
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $a9
                .dd1    $33
                .dd1    $a0
                .dd1    $00
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $a9
                .dd1    $34
                .dd1    $a0
                .dd1    $00
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $a9
                .dd1    $35
                .dd1    $a0
                .dd1    $00
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $a9
                .dd1    $17
                .dd1    $a0
                .dd1    $00
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $a9
                .dd1    $02
                .dd1    $85
                .dd1    $9b
                .dd1    $a5
                .dd1    $b5
                .dd1    $09
                .dd1    $40
                .dd1    $85
                .str    ↑“5f0)”
                .dd1    $00
                .dd1    $85
                .dd1    $05
                .dd1    $a9
                .dd1    $13
                .dd1    $85
                .dd1    $1c
                .dd1    $a9
                .dd1    $24
                .dd1    $85
                .dd1    $1b
                .dd1    $a5
                .dd1    $b5
                .dd1    $29
                .dd1    $80
                .dd1    $f0
                .dd1    $17
                .dd1    $a5
                .dd1    $9b
                .dd1    $38
                .dd1    $e9
                .dd1    $01
                .dd1    $d0
                .dd1    $02
                .dd1    $a9
                .dd1    $1c
                .dd1    $85
                .dd1    $9b
                .dd1    $85
                .dd1    $1f
                .dd1    $a0
                .dd1    $01
                .dd1    $20
                .dd1    $58
                .dd1    $c8
                .dd1    $a9
                .dd1    $03
                .dd1    $20
                .str    ↑“!H%5”
                .dd1    $29
                .dd1    $40
                .dd1    $f0
                .dd1    $19
                .dd1    $a5
                .dd1    $9b
                .dd1    $18
                .dd1    $69
                .dd1    $01
                .dd1    $c9
                .dd1    $1d
                .dd1    $90
                .dd1    $02
                .dd1    $a9
                .dd1    $01
                .dd1    $85
                .dd1    $9b
                .dd1    $85
                .dd1    $1f
                .dd1    $a0
                .dd1    $01
                .dd1    $20
                .dd1    $58
                .dd1    $c8
                .dd1    $a9
                .dd1    $03
                .dd1    $20
                .str    ↑“!H%5”
                .dd1    $29
                .dd1    $10
                .dd1    $f0
                .dd1    $05
                .dd1    $a5
                .dd1    $9b
                .dd1    $20
                .dd1    $59
                .dd1    $e6
                .dd1    $a5
                .dd1    $b5
                .dd1    $29
                .dd1    $22
                .dd1    $f0
                .dd1    $05
                .dd1    $a9
                .dd1    $00
                .dd1    $20
                .dd1    $59
                .dd1    $e6
                .dd1    $a5
                .dd1    $9b
                .dd1    $c9
                .dd1    $05
                .dd1    $b0
                .dd1    $04
                .dd1    $69
                .dd1    $2c
                .dd1    $d0
                .dd1    $02
                .dd1    $a9
                .dd1    $31
                .dd1    $a0
                .dd1    $00
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $4c
                .dd1    $2e
                .dd1    $82

L8BCE           lda     $ae
                cmp     #$01
                beq     L8C52
                cmp     #$20
                bcs     L8BDD
                lda     #$01
                clv
                bvc     L8BDF

L8BDD           lda     #$02
L8BDF           ora     $af
                sta     $af
                rts

L8BE4           sta     $3000
                tay
                lda     #$5a
                bne     L8C02

L8BEC           sta     $3000
                tay
                lda     #$31
                bne     L8C02

L8BF4           sta     $3000
                tay
                lda     #$30
                bne     L8C02

L8BFC           sta     $3000
                tay
                lda     #$49
L8C02           sta     $11ac
                txa
                lsr     A
                lsr     A
                lsr     A
                lsr     A
                ora     #$30
                cmp     #$3a
                bcc     L8C12
                adc     #$07
L8C12           sta     $11a0
                txa
                and     #$0f
                ora     #$30
                cmp     #$3a
                bcc     L8C20
                adc     #$07
L8C20           sta     $11a2
                tya
                lsr     A
                lsr     A
                lsr     A
                lsr     A
                ora     #$30
                cmp     #$3a
                bcc     L8C30
                adc     #$07
L8C30           sta     $11a6
                tya
                and     #$0f
                ora     #$30
                cmp     #$3a
                bcc     L8C3E
                adc     #$07
L8C3E           sta     $11a8
                lda     #$00
                sta     $11a1
                sta     $11a3
                sta     $11a7
                sta     $11a9
                sta     $11ad
L8C52           ldx     #$00
L8C54           lda     L8C8C,x
                sta     $118a,x
                inx
                cpx     #$14
                bcc     L8C54
                ldx     #$0f
                lda     #$ff
L8C63           sta     $2000,x
                dex
                bpl     L8C63
                lda     #$00
                tax
                tay
                sta     $2000
                lda     #$a8
                sta     $2800
                sta     $2801
L8C78           sta     $3000
L8C7B           iny
                bne     L8C7B
                inx
                bne     L8C78
                lda     #$00
                sta     $2800
                sta     $2801
L8C89           jmp     L8C89

L8C8C           .dd1    $30
                .dd1    $00
                .dd1    $20
                .dd1    $00
                .dd1    $4f
                .dd1    $00
                .dd1    $52
                .dd1    $00
                .dd1    $20
                .dd1    $00
                .dd1    $31
                .dd1    $00
                .dd1    $20
                .dd1    $00
                .dd1    $42
                .dd1    $00
                .dd1    $41
                .dd1    $00
                .dd1    $44
                .dd1    $00
                .dd1    $84
                .dd1    $67
                .dd1    $a0
                .dd1    $00
                .dd1    $84
                .dd1    $ad
                .dd1    $86
                .dd1    $ae
                .dd1    $e0
                .dd1    $60
                .dd1    $d0
                .dd1    $01
                .dd1    $c8
                .dd1    $18
                .dd1    $71
                .str    ↑“-HPz”,$8d
                .dd1    $00
                .dd1    $30
                .dd1    $e8
                .dd1    $c6
                .dd1    $67
                .dd1    $d0
                .dd1    $e7
                .dd1    $60

L8CBC           sty     $21
                asl     A
                tay
                lda     L8CEC,y
                sta     $a8
                lda     L8CED,y
                sta     $a9
                ldy     #$00
                ldx     #$00
                lda     ($a8),y
                sta     $aa
                iny
                lda     ($a8),y
                sta     $ab
                iny
                lda     ($a8),y
L8CDA           sta     ($aa,x)
                inc     $aa
                lda     $21
                sta     ($aa,x)
                inc     $aa
                iny
                lda     ($a8),y
                cmp     #$ff
                bne     L8CDA
                rts

L8CEC           .dd1    $74
L8CED           .dd1    $8d
                .dd1    $84
                .dd1    $8d
                .dd1    $95
                .str    ↑$8d,“+”,$8d,“B”,$8d,“T”,$8d,“f”,$8d,“q”,$8d,“z”,$8d
                .dd1    $03
                .dd1    $8e
                .dd1    $0c
                .dd1    $8e
                .dd1    $1a
                .dd1    $8e
                .dd1    $23
                .dd1    $8e
                .dd1    $2f
                .dd1    $8e
                .dd1    $3c
                .dd1    $8e
                .dd1    $4c
                .dd1    $8e
                .dd1    $5d
                .dd1    $8e
                .dd1    $6d
                .dd1    $8e
                .dd1    $85
                .dd1    $8e
                .dd1    $95
                .dd1    $8e
                .dd1    $a6
                .dd1    $8e
                .dd1    $b6
                .dd1    $8e
                .dd1    $ce
                .dd1    $8e
                .dd1    $dd
                .dd1    $8e
                .dd1    $02
                .dd1    $8f
                .dd1    $19
                .dd1    $8f
                .dd1    $41
                .dd1    $8f
                .dd1    $62
                .dd1    $8f
                .dd1    $6f
                .dd1    $8f
                .dd1    $78
                .dd1    $8f
                .dd1    $81
                .dd1    $8f
                .dd1    $8a
                .dd1    $8f
                .dd1    $93
                .dd1    $8f
                .dd1    $9c
                .dd1    $8f
                .dd1    $a5
                .dd1    $8f
                .dd1    $b7
                .dd1    $8f
                .dd1    $d8
                .dd1    $8f
                .dd1    $01
                .dd1    $90
                .dd1    $2a
                .dd1    $90
                .dd1    $2a
                .dd1    $90
                .dd1    $50
                .dd1    $90
                .dd1    $74
                .dd1    $90
                .dd1    $7e
                .dd1    $90
                .dd1    $88
                .dd1    $90
                .dd1    $95
                .dd1    $90
                .dd1    $a4
                .dd1    $90
                .dd1    $ae
                .dd1    $90
                .dd1    $b8
                .dd1    $90
                .dd1    $c2
                .dd1    $90
                .dd1    $cc
                .dd1    $90
                .dd1    $d6
                .dd1    $90
                .dd1    $f3
                .dd1    $90
                .dd1    $0c
                .dd1    $91
                .dd1    $2e
                .dd1    $91
                .dd1    $51
                .dd1    $91
                .dd1    $61
                .dd1    $91
                .dd1    $71
                .dd1    $91
                .dd1    $87
                .dd1    $91
                .dd1    $95
                .dd1    $91
                .dd1    $af
                .dd1    $91
                .dd1    $ca
                .dd1    $91
                .dd1    $d1
                .dd1    $91
                .dd1    $d8
                .dd1    $91
                .dd1    $df
                .dd1    $91
                .dd1    $e6
                .dd1    $91
                .dd1    $05
                .dd1    $92
                .dd1    $20
                .dd1    $92
                .dd1    $42
                .dd1    $92
                .dd1    $04
                .dd1    $11
                .str    “;AM AT 40B OK”
                .dd1    $ff
                .dd1    $04
                .dd1    $11
                .str    “;AM AT 40B BAD”
                .dd1    $ff
                .dd1    $2c
                .dd1    $11
                .str    “COLO; ;AM AT 30F OK”
                .dd1    $ff
                .dd1    $2c
                .dd1    $11
                .str    “COLO; ;AM AT 30F BAD”
                .dd1    $ff
                .dd1    $04
                .dd1    $12
                .str    “;OM AT 45F BAD ”
                .dd1    $ff
                .dd1    $84
                .dd1    $12
                .str    “;OM AT 35F BAD ”
                .dd1    $ff
                .dd1    $84
                .dd1    $14
                .str    “SELFTEST”
                .dd1    $ff
                .dd1    $04
                .dd1    $15
                .str    “VBLANK”
                .dd1    $ff
                .dd1    $84
                .dd1    $15
                .str    “SPA;E1”
                .dd1    $ff
                .dd1    $04
                .dd1    $16
                .str    “SPA;E2”
                .dd1    $ff
                .dd1    $84
                .dd1    $16
                .str    “F;EEZE STEP”
                .dd1    $ff
                .dd1    $04
                .dd1    $17
                .str    “F;EEZE”
                .dd1    $ff
                .dd1    $84
                .dd1    $17
                .str    “LEFT COIN”
                .dd1    $ff
                .dd1    $04
                .dd1    $18
                .str    “;IGHT COIN”
                .dd1    $ff
                .dd1    $a0
                .dd1    $14
                .str    “PLAYE; 2 LEFT”
                .dd1    $ff
                .dd1    $20
                .dd1    $15
                .str    “PLAYE; 2 ;IGHT”
                .dd1    $ff
                .dd1    $a0
                .dd1    $15
                .str    “PLAYE; 2 DOWN”
                .dd1    $ff
                .dd1    $20
                .dd1    $16
                .str    “PLAYE; 2 ;OTATE-STA;T”
                .dd1    $ff
                .dd1    $a0
                .dd1    $16
                .str    “PLAYE; 1 LEFT”
                .dd1    $ff
                .dd1    $20
                .dd1    $17
                .str    “PLAYE; 1 ;IGHT”
                .dd1    $ff
                .dd1    $a0
                .dd1    $17
                .str    “PLAYE; 1 DOWN”
                .dd1    $ff
                .dd1    $20
                .dd1    $18
                .str    “PLAYE; 1 ;OTATE-STA;T”
                .dd1    $ff
                .dd1    $9a
                .dd1    $13
                .str    “SWITCH  TEST”
                .dd1    $ff
                .dd1    $86
                .dd1    $1d
                .str    “P;ESS PLAYE; 1 STA;T FO; NEXT TEST”
                .dd1    $ff
                .dd1    $14
                .dd1    $13
                .str    “SC;EEN PATTE;N TESTS”
                .dd1    $ff
                .dd1    $02
                .dd1    $1e
                .str    “PLAYE; 1 LEFT-;IGHT TO SELECT PATTE;N”
                .dd1    $ff
                .dd1    $82
                .dd1    $1e
                .str    “PLAYE; 2 STA;T TO CHANGE COLO;”
                .dd1    $ff
                .dd1    $1e
                .dd1    $11
                .str    “COLO; TEST”
                .dd1    $ff
                .dd1    $c0
                .dd1    $1e
                .str    “ WHITE”
                .dd1    $ff
                .dd1    $c0
                .dd1    $1e
                .str    “ G;EY ”
                .dd1    $ff
                .dd1    $c0
                .dd1    $1e
                .str    “  ;ED ”
                .dd1    $ff
                .dd1    $c0
                .dd1    $1e
                .str    “ G;EEN”
                .dd1    $ff
                .dd1    $c0
                .dd1    $1e
                .str    “ BLUE ”
                .dd1    $ff
                .dd1    $c0
                .dd1    $1e
                .str    “VIOLET”
                .dd1    $ff
                .dd1    $14
                .dd1    $11
                .str    “256-COLO; TESTS”
                .dd1    $ff
                .dd1    $0a
                .dd1    $10
                .str    “;UN LENGTH ENCODED SC;EEN D;AW”
                .dd1    $ff
                .dd1    $02
                .dd1    $1e
                .str    “PUSH PLAYE; 1 STICK LEFT TO ;ETEST ;AM”
                .dd1    $ff
                .dd1    $02
                .dd1    $1e
                .str    “                                      ”
                .dd1    $ff
                .dd1    $06
                .dd1    $1e
                .str    “PUSH STICK 1 ;IGHT AND STICK 2 LEFT”
                .dd1    $ff
                .dd1    $8c
                .dd1    $1e
                .str    “AND P;ESS PLAYE; 2 STA;T TO ;ESET”
                .dd1    $ff
                .dd1    $06
                .dd1    $1a
                .str    “WO;KING”
                .dd1    $ff
                .dd1    $06
                .dd1    $1a
                .str    “       ”
                .dd1    $ff
                .dd1    $1e
                .dd1    $11
                .str    “AUDIO TEST”
                .dd1    $ff
                .dd1    $0a
                .dd1    $13
                .str    “SOUND NUMBE;”
                .dd1    $ff
                .dd1    $2a
                .dd1    $13
                .str    “QUIET  ”
                .dd1    $ff
                .dd1    $2a
                .dd1    $13
                .str    “NOISY  ”
                .dd1    $ff
                .dd1    $2a
                .dd1    $13
                .str    “POKEY 1”
                .dd1    $ff
                .dd1    $2a
                .dd1    $13
                .str    “POKEY 2”
                .dd1    $ff
                .dd1    $2a
                .dd1    $13
                .str    “       ”
                .dd1    $ff
                .dd1    $8c
                .dd1    $17
                .str    “PUSH STICK 2 LEFT O; ;IGHT”
                .dd1    $ff
                .dd1    $10
                .dd1    $18
                .str    “TO CHANGE SOUND NUMBE;”
                .dd1    $ff
                .dd1    $08
                .dd1    $19
                .str    “P;ESS PLAYE; 2 STA;T TO HEA; IT”
                .dd1    $ff
                .dd1    $08
                .dd1    $1a
                .str    “PULL STICK 2 DOWN TO STOP SOUNDS”
                .dd1    $ff
                .dd1    $1e
                .dd1    $11
                .str    “COIN OPTIONS)”
                .dd1    $ff
                .dd1    $1e
                .dd1    $11
                .str    “GAME OPTIONS)”
                .dd1    $ff
                .dd1    $18
                .dd1    $11
                .str    “EE;OM ;ESET OPTIONS”
                .dd1    $ff
                .dd1    $9e
                .dd1    $17
                .str    “PLEASE WAIT”
                .dd1    $ff
                .dd1    $08
                .dd1    $1c
                .str    “P;ESS PLAYE; 2 STA;T TO”
                .dd1    $ff
                .dd1    $8c
                .dd1    $1c
                .str    “;ESTO;E O;IGINAL SETTING”
                .dd1    $ff
                .dd1    $0c
                .dd1    $11
                .str    “MO;E”
                .dd1    $ff
                .dd1    $0c
                .dd1    $11
                .str    “    ”
                .dd1    $ff
                .dd1    $8c
                .dd1    $1b
                .str    “MO;E”
                .dd1    $ff
                .dd1    $8c
                .dd1    $1b
                .str    “    ”
                .dd1    $ff
                .dd1    $06
                .dd1    $1d
                .str    “P;ESS PLAYE; 1 STA;T TO SAVE”
                .dd1    $ff
                .dd1    $86
                .dd1    $1d
                .str    “  AND GO ON TO NEXT TEST”
                .dd1    $ff
                .dd1    $06
                .dd1    $1d
                .str    “P;ESS PLAYE; 1 STA;T TO PE;FO;M”
                .dd1    $ff
                .dd1    $86
                .dd1    $1d
                .str    “  ;ESETS AND GO ON TO NEXT TEST”
                .dd1    $ff
                .str    “HJJJJ”
                .dd1    $c9
                .dd1    $0a
                .dd1    $90
                .dd1    $03
                .dd1    $18
                .str    “i”,$07,“i0”
                .dd1    $a0
                .dd1    $00
                .dd1    $91
                .dd1    $02
                .dd1    $c8
                .dd1    $a9
                .dd1    $00
                .dd1    $91
                .dd1    $02
                .dd1    $c8
                .dd1    $68
                .dd1    $29
                .dd1    $0f
                .dd1    $c9
                .dd1    $0a
                .dd1    $90
                .dd1    $03
                .dd1    $18
                .str    “i”,$07,“i0”
                .dd1    $91
                .dd1    $02
                .dd1    $c8
                .dd1    $a9
                .dd1    $00
                .dd1    $91
                .dd1    $02
                .dd1    $60

L9290           ldy     #$00
L9292           lda     L929C,y
                sta     $2000,y
                iny
                bne     L9292
                rts

L929C           .dd1    $00
                .dd1    $6d
                .dd1    $ff
                .dd1    $00
                .dd1    $04
                .dd1    $08
                .dd1    $0c
                .dd1    $10
                .dd1    $14
                .dd1    $18
                .dd1    $1c
                .fill   5,$ff
                .dd1    $b6
                .dd1    $49
                .dd1    $00
                .dd1    $00
                .dd1    $80
                .dd1    $a0
                .dd1    $c0
                .dd1    $e0
                .dd1    $00
                .dd1    $04
                .dd1    $08
                .dd1    $0c
                .dd1    $10
                .dd1    $14
                .dd1    $18
                .dd1    $1c
                .dd1    $00
                .dd1    $00
                .dd1    $00
                .dd1    $00
                .str    “IIII”
                .dd1    $92
                .dd1    $92
                .dd1    $92
                .dd1    $92
                .str    ↑“[[[[”
                .dd1    $00
                .dd1    $00
                .str    “  @@``”
                .dd1    $80
                .dd1    $80
                .str    ↑“  @@``”
                .dd1    $00
                .dd1    $00
                .dd1    $04
                .dd1    $04
                .dd1    $08
                .dd1    $08
                .dd1    $0c
                .dd1    $0c
                .dd1    $10
                .dd1    $10
                .dd1    $14
                .dd1    $14
                .dd1    $18
                .dd1    $18
                .dd1    $1c
                .dd1    $1c
                .dd1    $00
                .dd1    $00
                .dd1    $00
                .dd1    $00
                .dd1    $01
                .dd1    $01
                .dd1    $01
                .dd1    $01
                .dd1    $02
                .dd1    $02
                .dd1    $02
                .dd1    $02
                .dd1    $03
                .dd1    $03
                .dd1    $03
                .dd1    $03
                .dd1    $00
                .dd1    $60
                .dd1    $a0
                .dd1    $e0
                .dd1    $ec
                .dd1    $04
                .dd1    $06
                .dd1    $4a
                .dd1    $8e
                .dd1    $41
                .dd1    $b1
                .dd1    $d6
                .dd1    $49
                .dd1    $92
                .dd1    $00
                .dd1    $00
                .dd1    $00
                .dd1    $20
                .dd1    $40
                .dd1    $60
                .dd1    $80
                .dd1    $a0
                .dd1    $c0
                .dd1    $e0
                .fill   73,$00
                .dd1    $c0
                .fill   15,$00
                .dd1    $4b
                .fill   14,$00
                .dd1    $d6
                .dd1    $a0
                .fill   14,$00
                .dd1    $d6
                .dd1    $02
                .fill   14,$00
                .dd1    $ac
                .dd1    $89
                .dd1    $06
                .dd1    $c8
                .dd1    $c0
                .dd1    $06
                .dd1    $90
                .dd1    $02
                .dd1    $a0
                .dd1    $00
                .dd1    $8c
                .dd1    $89
                .dd1    $06
                .dd1    $b9
                .dd1    $c2
                .dd1    $93
                .dd1    $8d
                .dd1    $0f
                .dd1    $20
                .dd1    $8d
                .dd1    $61
                .dd1    $20
                .dd1    $8d
                .dd1    $62
                .dd1    $20
                .dd1    $8d
                .dd1    $63
                .dd1    $20
                .dd1    $98
                .dd1    $18
                .dd1    $69
                .dd1    $1c
                .dd1    $a0
                .dd1    $60
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $60
                .dd1    $db
                .dd1    $49
                .dd1    $e0
                .dd1    $1c
                .dd1    $03
                .dd1    $c3
                .dd1    $48
                .dd1    $a5
                .dd1    $ad
                .dd1    $18
                .dd1    $69
                .dd1    $01
                .dd1    $85
                .dd1    $ad
                .dd1    $a5
                .dd1    $ae
                .dd1    $69
                .dd1    $00
                .dd1    $85
                .dd1    $ae
                .dd1    $68
                .dd1    $60
                .dd1    $ad
                .dd1    $e8
                .dd1    $06
                .dd1    $85
                .dd1    $ad
                .dd1    $ad
                .dd1    $e9
                .dd1    $06
                .dd1    $85
                .dd1    $ae
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $ee
                .dd1    $06
                .dd1    $a8
                .dd1    $b1
                .dd1    $ad
                .dd1    $20
                .dd1    $c8
                .dd1    $93
                .dd1    $29
                .dd1    $07
                .dd1    $f0
                .dd1    $19
                .dd1    $a8
                .dd1    $b9
                .dd1    $43
                .dd1    $94
                .dd1    $85
                .dd1    $1e
                .dd1    $a0
                .dd1    $00
                .dd1    $b1
                .dd1    $ad
                .dd1    $20
                .dd1    $c8
                .dd1    $93
                .dd1    $d0
                .dd1    $f9
                .dd1    $c6
                .dd1    $1e
                .dd1    $10
                .dd1    $f5
                .dd1    $ee
                .dd1    $ee
                .dd1    $06
                .dd1    $4c
                .dd1    $e8
                .dd1    $93
                .dd1    $ce
                .dd1    $ee
                .dd1    $06
                .dd1    $60
                .dd1    $85
                .dd1    $1d
                .dd1    $ad
                .dd1    $e8
                .dd1    $06
                .dd1    $85
                .dd1    $ad
                .dd1    $ad
                .dd1    $e9
                .dd1    $06
                .dd1    $85
                .dd1    $ae
                .dd1    $a5
                .dd1    $1d
                .dd1    $f0
                .dd1    $22
                .dd1    $a0
                .dd1    $00
                .dd1    $b1
                .dd1    $ad
                .dd1    $20
                .dd1    $c8
                .dd1    $93
                .dd1    $29
                .dd1    $07
                .dd1    $f0
                .dd1    $19
                .dd1    $a8
                .dd1    $b9
                .dd1    $43
                .dd1    $94
                .dd1    $85
                .dd1    $1e
                .dd1    $a0
                .dd1    $00
                .dd1    $b1
                .dd1    $ad
                .dd1    $20
                .dd1    $c8
                .dd1    $93
                .dd1    $d0
                .dd1    $f9
                .dd1    $c6
                .dd1    $1e
                .dd1    $10
                .dd1    $f5
                .dd1    $c6
                .dd1    $1d
                .dd1    $d0
                .dd1    $e0
                .dd1    $a9
                .dd1    $01
                .dd1    $60
                .dd1    $01
                .dd1    $02
                .dd1    $04
                .dd1    $08
                .dd1    $10
                .dd1    $20
                .dd1    $40
                .dd1    $80
                .dd1    $a0
                .dd1    $00
                .dd1    $b1
                .dd1    $ad
                .dd1    $85
                .dd1    $1f
                .dd1    $4a
                .dd1    $4a
                .dd1    $4a
                .dd1    $85
                .dd1    $21
                .dd1    $a5
                .dd1    $1f
                .dd1    $29
                .dd1    $07
                .dd1    $f0
                .dd1    $7a
                .dd1    $a8
                .dd1    $b9
                .dd1    $43
                .dd1    $94
                .dd1    $38
                .dd1    $e9
                .dd1    $01
                .dd1    $85
                .dd1    $22
                .dd1    $ad
                .dd1    $e4
                .dd1    $06
                .dd1    $85
                .dd1    $1b
                .dd1    $ad
                .dd1    $e5
                .dd1    $06
                .dd1    $85
                .dd1    $1c
                .dd1    $ad
                .dd1    $e6
                .dd1    $06
                .dd1    $85
                .dd1    $1d
                .dd1    $ad
                .dd1    $e7
                .dd1    $06
                .dd1    $85
                .dd1    $1e
                .dd1    $a0
                .dd1    $00
                .dd1    $c6
                .dd1    $21
                .dd1    $30
                .dd1    $0b
                .dd1    $46
                .dd1    $1b
                .dd1    $66
                .dd1    $1c
                .dd1    $46
                .dd1    $1d
                .dd1    $66
                .dd1    $1e
                .dd1    $4c
                .dd1    $7b
                .dd1    $94
                .dd1    $a5
                .dd1    $22
                .dd1    $25
                .dd1    $1c
                .dd1    $85
                .dd1    $1c
                .dd1    $a5
                .dd1    $22
                .dd1    $25
                .dd1    $1e
                .dd1    $85
                .dd1    $1e
                .dd1    $20
                .dd1    $c8
                .dd1    $93
                .dd1    $20
                .dd1    $32
                .dd1    $97
                .dd1    $a5
                .dd1    $1c
                .dd1    $85
                .dd1    $20
                .dd1    $a0
                .dd1    $00
                .dd1    $b1
                .dd1    $ad
                .dd1    $20
                .dd1    $c8
                .dd1    $93
                .dd1    $d0
                .dd1    $f9
                .dd1    $c6
                .dd1    $20
                .dd1    $10
                .dd1    $f5
                .dd1    $a5
                .dd1    $1c
                .dd1    $c5
                .dd1    $1e
                .dd1    $d0
                .dd1    $06
                .dd1    $a5
                .dd1    $05
                .dd1    $09
                .dd1    $10
                .dd1    $85
                .dd1    $05
                .dd1    $20
                .dd1    $42
                .dd1    $97
                .dd1    $a5
                .dd1    $05
                .dd1    $29
                .dd1    $ef
                .dd1    $85
                .dd1    $05
                .dd1    $a5
                .dd1    $22
                .dd1    $38
                .dd1    $e5
                .dd1    $1c
                .dd1    $85
                .dd1    $20
                .dd1    $a0
                .dd1    $00
                .dd1    $b1
                .dd1    $ad
                .dd1    $20
                .dd1    $c8
                .dd1    $93
                .dd1    $d0
                .dd1    $f9
                .dd1    $c6
                .dd1    $20
                .dd1    $10
                .dd1    $f5
                .dd1    $a0
                .dd1    $00
                .dd1    $b1
                .dd1    $ad
                .dd1    $60
                .dd1    $20
                .dd1    $0e
                .dd1    $94
                .dd1    $f0
                .dd1    $17
                .dd1    $a9
                .dd1    $03
                .dd1    $8d
                .dd1    $8b
                .dd1    $06
                .dd1    $20
                .dd1    $4b
                .dd1    $94
                .dd1    $f0
                .dd1    $0d
                .dd1    $ad
                .dd1    $8b
                .dd1    $06
                .dd1    $18
                .dd1    $69
                .dd1    $03
                .dd1    $8d
                .dd1    $8b
                .dd1    $06
                .dd1    $c9
                .dd1    $18
                .dd1    $90
                .dd1    $ee
                .dd1    $a9
                .dd1    $03
                .dd1    $8d
                .dd1    $8b
                .dd1    $06
                .dd1    $60
                .dd1    $20
                .dd1    $d8
                .dd1    $93
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $ef
                .dd1    $06
                .dd1    $85
                .dd1    $b1
                .dd1    $85
                .dd1    $05
                .dd1    $20
                .dd1    $db
                .dd1    $94
                .dd1    $a5
                .dd1    $b1
                .dd1    $20
                .dd1    $0e
                .dd1    $94
                .dd1    $f0
                .dd1    $17
                .dd1    $a9
                .dd1    $20
                .dd1    $85
                .dd1    $05
                .dd1    $20
                .dd1    $4b
                .dd1    $94
                .dd1    $a9
                .dd1    $00
                .dd1    $85
                .dd1    $05
                .dd1    $ad
                .dd1    $e8
                .dd1    $06
                .dd1    $8d
                .dd1    $ea
                .dd1    $06
                .dd1    $ad
                .dd1    $e9
                .dd1    $06
                .dd1    $8d
                .dd1    $eb
                .dd1    $06
                .dd1    $60
                .dd1    $ad
                .dd1    $e4
                .dd1    $06
                .dd1    $8d
                .dd1    $e2
                .dd1    $06
                .dd1    $ad
                .dd1    $e5
                .dd1    $06
                .dd1    $8d
                .dd1    $e3
                .dd1    $06
                .dd1    $a5
                .dd1    $b5
                .dd1    $29
                .dd1    $08
                .dd1    $f0
                .dd1    $0b
                .dd1    $c6
                .dd1    $b1
                .dd1    $10
                .dd1    $04
                .dd1    $a9
                .dd1    $00
                .dd1    $85
                .dd1    $b1
                .dd1    $b8
                .dd1    $50
                .dd1    $0f
                .dd1    $a5
                .dd1    $b5
                .dd1    $29
                .dd1    $06
                .dd1    $f0
                .dd1    $09
                .str    ↑“%1Mn”
                .dd1    $06
                .dd1    $b0
                .dd1    $02
                .str    ↑“f1%5”
                .dd1    $29
                .dd1    $1e
                .dd1    $f0
                .dd1    $49
                .dd1    $a9
                .dd1    $01
                .dd1    $85
                .dd1    $05
                .dd1    $ad
                .dd1    $ef
                .dd1    $06
                .dd1    $20
                .dd1    $db
                .dd1    $94
                .dd1    $a9
                .dd1    $00
                .dd1    $85
                .dd1    $05
                .dd1    $a5
                .dd1    $b5
                .dd1    $29
                .dd1    $10
                .dd1    $f0
                .dd1    $10
                .dd1    $ad
                .dd1    $c0
                .dd1    $05
                .dd1    $8d
                .dd1    $e4
                .dd1    $06
                .dd1    $ad
                .dd1    $c1
                .dd1    $05
                .dd1    $8d
                .dd1    $e5
                .dd1    $06
                .dd1    $a9
                .dd1    $00
                .dd1    $85
                .str    ↑“1%1Mo”
                .dd1    $06
                .dd1    $b0
                .dd1    $06
                .dd1    $8d
                .dd1    $ef
                .dd1    $06
                .dd1    $b8
                .dd1    $50
                .dd1    $12
                .dd1    $ad
                .dd1    $ef
                .dd1    $06
                .dd1    $18
                .dd1    $69
                .dd1    $06
                .dd1    $c5
                .dd1    $b1
                .dd1    $b0
                .dd1    $08
                .dd1    $a5
                .dd1    $b1
                .dd1    $38
                .dd1    $e9
                .dd1    $06
                .dd1    $8d
                .dd1    $ef
                .dd1    $06
                .dd1    $ad
                .dd1    $ef
                .dd1    $06
                .dd1    $20
                .dd1    $db
                .dd1    $94
                .dd1    $ad
                .dd1    $ef
                .dd1    $06
                .dd1    $d0
                .dd1    $04
                .dd1    $a9
                .dd1    $3d
                .dd1    $d0
                .dd1    $02
                .dd1    $a9
                .dd1    $3c
                .dd1    $a0
                .dd1    $00
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $ad
                .dd1    $ee
                .dd1    $06
                .dd1    $38
                .dd1    $ed
                .dd1    $ef
                .dd1    $06
                .dd1    $c9
                .dd1    $07
                .dd1    $90
                .dd1    $04
                .dd1    $a9
                .dd1    $3e
                .dd1    $d0
                .dd1    $02
                .dd1    $a9
                .dd1    $3f
                .dd1    $a0
                .dd1    $00
                .dd1    $20
                .dd1    $bc
                .dd1    $8c
                .dd1    $a5
                .dd1    $b1
                .dd1    $20
                .dd1    $0e
                .dd1    $94
                .str    ↑“%-”,$8d,“j”
                .dd1    $06
                .str    ↑“%.”,$8d,“k”
                .dd1    $06
                .dd1    $a0
                .dd1    $00
                .dd1    $b1
                .dd1    $ad
                .dd1    $85
                .dd1    $1f
                .dd1    $4a
                .dd1    $4a
                .dd1    $4a
                .dd1    $85
                .dd1    $21
                .dd1    $a5
                .dd1    $1f
                .dd1    $29
                .dd1    $07
                .dd1    $d0
                .dd1    $03
                .dd1    $4c
                .dd1    $b7
                .dd1    $96
                .dd1    $a8
                .dd1    $b9
                .dd1    $43
                .dd1    $94
                .dd1    $85
                .dd1    $1f
                .dd1    $38
                .dd1    $e9
                .dd1    $01
                .dd1    $8d
                .dd1    $ed
                .dd1    $06
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $ec
                .dd1    $06
                .dd1    $a4
                .dd1    $21
                .dd1    $88
                .dd1    $30
                .dd1    $09
                .dd1    $0e
                .dd1    $ed
                .dd1    $06
                .dd1    $2e
                .dd1    $ec
                .dd1    $06
                .dd1    $4c
                .dd1    $02
                .dd1    $96
                .dd1    $a5
                .dd1    $21
                .dd1    $29
                .dd1    $0f
                .dd1    $0a
                .dd1    $a8
                .dd1    $b9
                .dd1    $7a
                .dd1    $97
                .dd1    $85
                .dd1    $1e
                .dd1    $b9
                .dd1    $7b
                .dd1    $97
                .dd1    $85
                .dd1    $1d
                .dd1    $a5
                .dd1    $b5
                .dd1    $29
                .dd1    $c0
                .dd1    $f0
                .dd1    $30
                .dd1    $20
                .dd1    $b8
                .dd1    $96
                .dd1    $ad
                .dd1    $ec
                .dd1    $06
                .dd1    $2d
                .dd1    $e4
                .dd1    $06
                .dd1    $85
                .dd1    $1d
                .dd1    $ad
                .dd1    $ed
                .dd1    $06
                .dd1    $2d
                .dd1    $e5
                .dd1    $06
                .dd1    $85
                .dd1    $1e
                .dd1    $a4
                .dd1    $21
                .dd1    $88
                .dd1    $30
                .dd1    $07
                .dd1    $46
                .dd1    $1d
                .dd1    $66
                .dd1    $1e
                .dd1    $4c
                .dd1    $39
                .dd1    $96
                .dd1    $a0
                .dd1    $00
                .dd1    $b1
                .dd1    $ad
                .dd1    $20
                .dd1    $c8
                .dd1    $93
                .dd1    $d0
                .dd1    $f9
                .dd1    $c6
                .dd1    $1e
                .dd1    $10
                .str    ↑“u1-p:%5”
                .dd1    $29
                .dd1    $de
                .dd1    $f0
                .dd1    $5d
                .dd1    $a5
                .dd1    $b1
                .dd1    $38
                .dd1    $ed
                .dd1    $ef
                .dd1    $06
                .dd1    $18
                .dd1    $69
                .dd1    $01
                .dd1    $8d
                .dd1    $8b
                .dd1    $06
                .dd1    $0a
                .dd1    $6d
                .dd1    $8b
                .dd1    $06
                .dd1    $8d
                .dd1    $8b
                .dd1    $06
                .dd1    $ad
                .dd1    $e4
                .dd1    $06
                .dd1    $8d
                .dd1    $c2
                .dd1    $05
                .dd1    $ad
                .dd1    $e5
                .dd1    $06
                .dd1    $8d
                .dd1    $c3
                .dd1    $05
                .dd1    $ad
                .dd1    $e2
                .dd1    $06
                .dd1    $8d
                .dd1    $e4
                .dd1    $06
                .dd1    $ad
                .dd1    $e3
                .dd1    $06
                .dd1    $8d
                .dd1    $e5
                .dd1    $06
                .dd1    $ad
                .dd1    $ea
                .dd1    $06
                .dd1    $85
                .dd1    $ad
                .dd1    $ad
                .dd1    $eb
                .dd1    $06
                .dd1    $85
                .dd1    $ae
                .dd1    $a9
                .dd1    $01
                .dd1    $85
                .dd1    $05
                .dd1    $20
                .dd1    $4b
                .dd1    $94
                .dd1    $ad
                .dd1    $c2
                .dd1    $05
                .dd1    $8d
                .dd1    $e4
                .dd1    $06
                .dd1    $ad
                .dd1    $c3
                .dd1    $05
                .dd1    $8d
                .dd1    $e5
                .dd1    $06
                .dd1    $ad
                .dd1    $ea
                .dd1    $06
                .dd1    $85
                .dd1    $ad
                .dd1    $ad
                .dd1    $eb
                .dd1    $06
                .dd1    $85
                .dd1    $ae
                .dd1    $a9
                .dd1    $20
                .dd1    $85
                .dd1    $05
                .dd1    $20
                .dd1    $4b
                .dd1    $94
                .dd1    $a9
                .dd1    $00
                .dd1    $85
                .dd1    $05
                .dd1    $60
                .dd1    $29
                .dd1    $80
                .dd1    $f0
                .dd1    $39
                .dd1    $ad
                .dd1    $ec
                .dd1    $06
                .dd1    $2d
                .dd1    $e4
                .dd1    $06
                .dd1    $d0
                .dd1    $1d
                .dd1    $ad
                .dd1    $ed
                .dd1    $06
                .dd1    $2d
                .dd1    $e5
                .dd1    $06
                .dd1    $d0
                .dd1    $15
                .dd1    $ad
                .dd1    $e4
                .dd1    $06
                .dd1    $0d
                .dd1    $ec
                .dd1    $06
                .dd1    $8d
                .dd1    $e4
                .dd1    $06
                .dd1    $ad
                .dd1    $e5
                .dd1    $06
                .dd1    $0d
                .dd1    $ed
                .dd1    $06
                .dd1    $8d
                .dd1    $e5
                .dd1    $06
                .dd1    $b8
                .dd1    $50
                .dd1    $11
                .dd1    $ad
                .dd1    $e5
                .dd1    $06
                .dd1    $38
                .dd1    $e5
                .dd1    $1e
                .dd1    $8d
                .dd1    $e5
                .dd1    $06
                .dd1    $ad
                .dd1    $e4
                .dd1    $06
                .dd1    $e5
                .dd1    $1d
                .dd1    $8d
                .dd1    $e4
                .dd1    $06
                .dd1    $b8
                .dd1    $50
                .dd1    $3c
                .dd1    $ad
                .dd1    $e4
                .dd1    $06
                .dd1    $2d
                .dd1    $ec
                .dd1    $06
                .dd1    $cd
                .dd1    $ec
                .dd1    $06
                .dd1    $d0
                .dd1    $20
                .dd1    $ad
                .dd1    $e5
                .dd1    $06
                .dd1    $2d
                .dd1    $ed
                .dd1    $06
                .dd1    $cd
                .dd1    $ed
                .dd1    $06
                .dd1    $d0
                .dd1    $15
                .dd1    $ad
                .dd1    $e5
                .dd1    $06
                .dd1    $4d
                .dd1    $ed
                .dd1    $06
                .dd1    $8d
                .dd1    $e5
                .dd1    $06
                .dd1    $ad
                .dd1    $e4
                .dd1    $06
                .dd1    $4d
                .dd1    $ec
                .dd1    $06
                .dd1    $8d
                .dd1    $e4
                .dd1    $06
                .dd1    $b8
                .dd1    $50
                .dd1    $11
                .dd1    $ad
                .dd1    $e5
                .dd1    $06
                .dd1    $18
                .dd1    $65
                .dd1    $1e
                .dd1    $8d
                .dd1    $e5
                .dd1    $06
                .dd1    $ad
                .dd1    $e4
                .dd1    $06
                .dd1    $65
                .dd1    $1d
                .dd1    $8d
                .dd1    $e4
                .dd1    $06
                .dd1    $60
                .dd1    $ad
                .dd1    $8b
                .dd1    $06
                .dd1    $4a
                .dd1    $09
                .dd1    $10
                .dd1    $85
                .dd1    $ab
                .dd1    $a9
                .dd1    $08
                .dd1    $6a
                .dd1    $85
                .dd1    $aa
                .dd1    $4c
                .dd1    $52
                .dd1    $97
                .dd1    $ad
                .dd1    $8b
                .dd1    $06
                .dd1    $18
                .dd1    $69
                .dd1    $01
                .dd1    $4a
                .dd1    $09
                .dd1    $10
                .dd1    $85
                .dd1    $ab
                .dd1    $a9
                .dd1    $0c
                .dd1    $6a
                .dd1    $85
                .dd1    $aa
                .dd1    $a0
                .dd1    $00
                .dd1    $a2
                .dd1    $00
                .dd1    $b1
                .dd1    $ad
                .dd1    $f0
                .dd1    $1f
                .dd1    $a5
                .dd1    $05
                .dd1    $29
                .dd1    $01
                .dd1    $f0
                .dd1    $09
                .dd1    $a9
                .dd1    $00
                .dd1    $81
                .str    ↑“*f*8”
                .dd1    $50
                .dd1    $08
                .dd1    $b1
                .dd1    $ad
                .dd1    $81
                .str    ↑“*f*%”
                .dd1    $05
                .dd1    $81
                .str    ↑“*f*H”
                .dd1    $4c
                .dd1    $56
                .dd1    $97
                .dd1    $60
                .dd1    $01
                .dd1    $00
                .dd1    $02
                .dd1    $00
                .dd1    $04
                .dd1    $00
                .dd1    $08
                .dd1    $00
                .dd1    $10
                .dd1    $00
                .dd1    $20
                .dd1    $00
                .dd1    $40
                .dd1    $00
                .dd1    $80
                .dd1    $00
                .dd1    $00
                .dd1    $01
                .dd1    $00
                .dd1    $02
                .dd1    $00
                .dd1    $04
                .dd1    $00
                .dd1    $08
                .dd1    $00
                .dd1    $10
                .dd1    $00
                .dd1    $20
                .dd1    $00
                .dd1    $40
                .dd1    $00
                .dd1    $80
                .dd1    $02
                .str    “COIN MODE”
                .dd1    $00
                .str    “1 COIN  1 C;EDIT”
                .dd1    $00
                .str    “2 COINS 1 C;EDIT”
                .dd1    $00
                .str    “3 COINS 1 C;EDIT”
                .dd1    $00
                .str    “4 COINS 1 C;EDIT”
                .dd1    $00
                .dd1    $12
                .str    “;IGHT MECH MULTIPLIE;”
                .dd1    $00
                .str    “1 COIN COUNTS AS 1 COIN”
                .dd1    $00
                .str    “1 COIN COUNTS AS 4 COINS”
                .dd1    $00
                .str    “1 COIN COUNTS AS 5 COINS”
                .dd1    $00
                .str    “1 COIN COUNTS AS 6 COINS”
                .dd1    $00
                .str    “!LEFT MECH MULTIPLIE;”
                .dd1    $00
                .str    “1 COIN COUNTS AS 1 COIN”
                .dd1    $00
                .str    “1 COIN COUNTS AS 2 COINS”
                .dd1    $00
                .str    “+BONUS ADDE;”
                .dd1    $00
                .str    “NO BONUS ADDE;”
                .dd1    $00
                .str    “2 COINS GIVES 1 EXT;A COIN”
                .dd1    $00
                .str    “4 COINS GIVES 1 EXT;A COIN”
                .dd1    $00
                .str    “4 COINS GIVES 2 EXT;A COINS”
                .dd1    $00
                .str    “5 COINS GIVES 1 EXT;A COIN”
                .dd1    $00
                .str    “3 COINS GIVES 1 EXT;A COIN”
                .dd1    $00
                .dd1    $00
                .str    “F;EE PLAY”
                .dd1    $00
                .dd1    $00
                .dd1    $02
                .str    “DIFFICULTY”
                .dd1    $00
                .str    “EASY”
                .dd1    $00
                .str    “MEDIUM”
                .dd1    $00
                .str    “HA;D”
                .dd1    $00
                .str    “HA;DEST”
                .dd1    $00
                .dd1    $11
                .str    “ATT;ACT MUSIC”
                .dd1    $00
                .dd1    $4e
                .dd1    $4f
                .dd1    $00
                .dd1    $59
                .dd1    $45
                .dd1    $53
                .dd1    $00
                .str    “yAUTO HIGH-SCO;E-TABLE ;ESET”
                .dd1    $00
                .dd1    $4e
                .dd1    $4f
                .dd1    $00
                .dd1    $59
                .dd1    $45
                .dd1    $53
                .dd1    $00
                .dd1    $00
                .dd1    $01
                .str    “;ESET HIGH-SCO;E TABLE”
                .dd1    $00
                .dd1    $4e
                .dd1    $4f
                .dd1    $00
                .dd1    $59
                .dd1    $45
                .dd1    $53
                .dd1    $00
                .dd1    $11
                .str    “SET OPTIONS TO FACTO;Y DEFAULTS”
                .dd1    $00
                .dd1    $4e
                .dd1    $4f
                .dd1    $00
                .dd1    $59
                .dd1    $45
                .dd1    $53
                .dd1    $00
                .dd1    $09
                .str    “INITIALIZE EE;OM  -- BEWA;E”
                .dd1    $00
                .dd1    $4e
                .dd1    $4f
                .dd1    $00
                .str    “YES$ THIS WILL E;ASE STATISTICS”
                .dd1    $00
                .dd1    $00
                .dd1    $4c
                .dd1    $00
                .dd1    $80

L9A45           jsr     LCA8C
L9A48           ldx     #$17
                jsr     LB4B2
                lda     $09
                beq     L9A48
                lda     #$00
                sta     $09
                lda     $08bc
                and     #$e0
                cmp     #$e0
                bne     L9A63
                lda     #$02
                sta     a:$00c1
L9A63           lda     $08
                beq     L9A80
                lda     $55
                cmp     $54
                bne     L9A80
                lda     $6e
                cmp     #$ff
                bne     L9A80
                lda     $6d
                cmp     $6c
                bne     L9A80
                lda     $58
                bpl     L9A80
                jmp     L829B

L9A80           lda     $58
                and     #$0c
                cmp     #$0c
                beq     L9A90
                lda     #$01
                sta     $15
                lda     #$10
                sta     $16
L9A90           lda     $58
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
L9AA6           lda     #$01
L9AA8           sta     $16
L9AAA           jsr     LD6DB
                jsr     LC247
                lda     $06a2
                bne     L9B2A
                lda     $43
                bne     L9B24
                lda     $06a5
                bne     L9B1E
                jsr     LCB42
                jsr     LA49B
                jsr     LC15C
                jsr     LC564
                lda     $08
                cmp     #$fe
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
L9B00           lda     $36
                bne     L9B09
                ldx     #$01
                jsr     LA02E
L9B09           lda     $35
                bne     L9B12
                ldx     #$00
                jsr     L9BD0
L9B12           lda     $36
                bne     L9B1B
                ldx     #$01
                jsr     L9BD0
L9B1B           clv
                bvc     L9B21

L9B1E           jsr     LBD38
L9B21           clv
                bvc     L9B27

L9B24           jsr     LBBF2
L9B27           jsr     LB605
L9B2A           jmp     L9A48

L9B2D           lda     $29,x
                and     #$fd
                cpx     #$00
                beq     L9B3C
                ldy     $0619
                cpy     #$03
                bcs     L9B40
L9B3C           ldy     $08
                beq     L9B41
L9B40           rts

L9B41           tay
                lda     $27,x
                sta     $1b
                and     #$08
                beq     L9B5B
                lda     $0622,x
                clc
                adc     #$01
                sta     $0622,x
                cmp     #$0b
                bcc     L9B60
                tya
                ora     #$08
                tay
L9B5B           lda     #$00
                sta     $0622,x
L9B60           lda     $1b
                and     #$04
                beq     L9B77
                lda     $0624,x
                clc
                adc     #$01
                sta     $0624,x
                cmp     #$0b
                bcc     L9B7C
                tya
                ora     #$04
                tay
L9B77           lda     #$00
                sta     $0624,x
L9B7C           lda     $1b
                and     #$01
                beq     L9B93
                lda     $0626,x
                clc
                adc     #$01
                sta     $0626,x
                cmp     #$1d
                bcc     L9B98
                tya
                ora     #$01
                tay
L9B93           lda     #$00
                sta     $0626,x
L9B98           lda     $1b
                and     #$0e
                cmp     #$02
                bne     L9BC9
                lda     $062a,x
                clc
                adc     #$01
                sta     $062a,x
                cmp     $062c,x
                bcc     L9BC7
                tya
                ora     #$02
                sta     $1b
                lda     $062c,x
                cmp     #$02
                bcc     L9BBD
                dec     $062c,x
L9BBD           jsr     LB5A4
                ldy     $1b
L9BC2           lda     #$00
                sta     $062a,x
L9BC7           tya
                rts

L9BC9           lda     #$06
                sta     $062c,x
                bne     L9BC2

L9BD0           ldy     $08
                beq     L9BD9
                cpy     #$fc
                beq     L9BD9
L9BD8           rts

L9BD9           lda     $95,x
                bne     L9BD8
                lda     $77,x
                beq     L9BE8
                lda     $8b,x
                bne     L9BE9
                jmp     LB2D2

L9BE8           rts

L9BE9           jsr     L9B2D
                sta     $20
                dec     $91,x
                bne     L9BF9
                ora     #$02
                sta     $20
                jsr     LB5A4
L9BF9           lda     $20
                and     #$0f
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
L9C19           lda     $20
                and     #$04
                beq     L9C2D
                inc     $89,x
                jsr     L9F2A
                bcs     L9C2D
                lda     #$09
                sta     $0624,x
                dec     $89,x
L9C2D           lda     $20
                and     #$01
                beq     L9C50
                lda     $8f,x
                sta     $1f
                clc
                adc     #$01
                and     #$03
                sta     $8f,x
                jsr     L9F2A
                bcs     L9C50
                dec     $89,x
                jsr     L9F2A
                bcs     L9C50
                inc     $89,x
                lda     $1f
                sta     $8f,x
L9C50           lda     $20
                and     #$02
                beq     L9C8C
                inc     $87,x
                jsr     L9F2A
                bcs     L9C8C
                dec     $87,x
                jsr     L9EE8
                jsr     LB4F1
                lda     #$00
                sta     $8b,x
                lda     $87,x
                cmp     #$06
                bcs     L9C78
                stx     $064d
                jsr     L9CF3
                jmp     L9C8F

L9C78           lda     #$12
                jsr     LE659
                lda     $99
                clc
                adc     #$01
                sta     $93,x
                jmp     L9C8F

                .dd1    $a9
                .dd1    $07
                .dd1    $9d
                .dd1    $2c
                .dd1    $06

L9C8C           jsr     L9EE8
L9C8F           jsr     L9E8F
L9C92           ldy     #$00
                sty     $05
                lda     #$07
                sta     $1b
L9C9A           ldx     #$08
L9C9C           lda     $0110,y
                cmp     $0148,y
                bne     L9CB8
                iny
                dex
                bne     L9C9C
L9CA8           lda     $9d
                clc
                adc     #$80
                sta     $9d
                bcc     L9CB3
                inc     $9e
L9CB3           dec     $1b
                bne     L9C9A
                rts

L9CB8           sty     $1d
                stx     $1c
L9CBC           sty     $1e
L9CBE           iny
                dex
                beq     L9CCC
                lda     $0110,y
                cmp     $0148,y
                beq     L9CBE
                bne     L9CBC

L9CCC           lda     #$48
                clc
                adc     $1d
                sta     $00
                lda     #$01
                sta     $01
                lda     $1d
                and     #$07
                asl     A
                adc     $9d
                sta     $02
                lda     $9e
                adc     #$00
                sta     $03
                lda     $1e
                sec
                sbc     $1d
                adc     #$00
                jsr     LD5E4
                jmp     L9CA8

L9CF3           stx     $064d
                lda     $069b,x
                beq     L9D0A
                lda     #$18
                sta     $069f,x
                lda     #$00
                sta     $069b,x
                lda     #$04
                sta     $35,x
                rts

L9D0A           lda     #$00
                bit     $0b
                bpl     L9D1A
                sta     $77
                sta     $78
                lda     #$0c
                sta     $4e
                sta     $4f
L9D1A           lda     #$00
                sta     $77,x
                lda     #$0c
                sta     $4e,x
                cpx     #$01
                bne     L9D36
                lda     #$00
                sta     $a1
                sta     $a2
                sta     $a3
                sta     $a4
                sta     $a5
                sta     $a6
                sta     $a7
L9D36           lda     #$07
                cpx     #$00
                bne     L9D42
                sta     $0670
                clv
                bvc     L9D45

L9D42           sta     $0672
L9D45           lda     $0618
                sta     $50
                lda     $08
                bne     L9D51
                jsr     LF105
L9D51           lda     $77
                ora     $78
                bne     L9D5F
                lda     #$09
                jsr     LE659
                clv
                bvc     L9D66

L9D5F           lda     #$00
                sta     $0619
                sta     $0b
L9D66           lda     #$01
                sta     $06c6
                ldx     $064d
                txa
                asl     A
                tay
                lda     #$00
                sta     $0030,y
                sta     $0031,y
                ldx     $064d
                jsr     LBCD3
                lda     #$46
                clc
                adc     $064d
                jsr     LD670
                lda     #$0b
                jsr     LE659
                rts

L9D8E           ldx     #$00
                iny
                iny
                lda     #$0c
                sta     $1b
L9D96           php
                sei
                lda     $6000
                lda     $7546
                lda     $6090
                lda     $7542
                lda     $7543
                lda     $7554
                lda     $60b0
                plp
                lda     ($1f),y
                cmp     #$80
                bcs     L9DF1
                sta     $1c
                and     #$f0
                bne     L9DD8
                lda     $1c
                bne     L9DC4
                sta     $0100,x
                clv
                bvc     L9DD5

L9DC4           cmp     #$08
                bne     L9DCD
                lda     $6523
                bne     L9DD0
L9DCD           lda     $6521
L9DD0           sta     $0100,x
                lda     #$f0
L9DD5           clv
                bvc     L9DEC

L9DD8           lda     $1c
                and     #$0f
                clc
                adc     $6505
                sta     $0100,x
                lda     $1c
                beq     L9DEC
                and     #$70
                clc
                adc     #$70
L9DEC           inx
                sta     $0100,x
                inx
L9DF1           iny
                dec     $1b
                bne     L9D96
                txa
                lsr     A
                tax
                rts

L9DFA           stx     $1e
                bit     $0b
                bpl     L9E02
                ldx     #$02
L9E02           lda     L9E8C,x
                sta     $1c
                lda     L9E83,x
                sta     $9e
                ldx     $1e
                lda     $87,x
                sec
                sbc     #$01
                sta     $99
                asl     A
                asl     A
                asl     A
                asl     A
                sta     $1b
                bcc     L9E1F
                inc     $1c
L9E1F           lda     $89,x
                sec
                sbc     #$02
                bpl     L9E28
                lda     #$00
L9E28           sta     $9a
                asl     A
                sta     $1f
                lsr     A
                ora     $1b
                sta     $1b
                sta     $9b
                lda     $1c
                sta     $9c
                lda     $99
                lsr     A
                clc
                adc     $9e
                sta     $9e
                lda     $99
                lsr     A
                lda     #$00
                ror     A
                adc     L9E80,x
                bcc     L9E4D
                inc     $9e
L9E4D           clc
                adc     $1f
                sta     $9d
                bcc     L9E56
                inc     $9e
L9E56           ldx     #$00
                ldy     #$00
L9E5A           lda     ($1b),y
                sta     $0110,x
                sta     $0148,x
                inc     $1b
                bne     L9E68
                inc     $1c
L9E68           inx
                txa
                and     #$07
                bne     L9E79
                lda     $1b
                clc
                adc     #$08
                sta     $1b
                bcc     L9E79
                inc     $1c
L9E79           cpx     #$38
                bcc     L9E5A
                ldx     $1e
                rts

L9E80           .dd1    $82
                .dd1    $b2
                .dd1    $10
L9E83           .dd1    $0f
                .dd1    $0f
                .dd1    $11
L9E86           .dd1    $88
                .dd1    $b8
                .dd1    $14
L9E89           .dd1    $12
                .dd1    $12
                .dd1    $14
L9E8C           .dd1    $02
                .dd1    $04
                .dd1    $02

L9E8F           lda     $9b
                sta     $1b
                lda     $9c
                sta     $1c
                stx     $1e
                ldx     #$00
                ldy     #$00
L9E9D           lda     $0148,x
                sta     ($1b),y
                inc     $1b
                bne     L9EA8
                inc     $1c
L9EA8           inx
                txa
                and     #$07
                bne     L9EB9
                lda     $1b
                clc
                adc     #$08
                sta     $1b
                bcc     L9EB9
                inc     $1c
L9EB9           cpx     #$38
                bcc     L9E9D
                ldx     $1e
                rts

L9EC0           jsr     L9F6C
L9EC3           asl     $1b
                bcc     L9ECC
                lda     #$00
                sta     $0148,x
L9ECC           inx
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
                lda     $1c
                sta     $1b
L9EE2           jmp     L9EC3

L9EE5           ldx     $1d
                rts

L9EE8           jsr     L9F6C
                lda     $1e
                stx     $1e
                ldx     $1d
                asl     A
                asl     A
                ora     $8f,x
                asl     A
                asl     A
                ldx     $1e
                sta     $1e
L9EFB           asl     $1b
                bcc     L9F0E
                sty     $59
                ldy     $1e
                lda     L9FAE,y
                sta     $0148,x
                iny
                sty     $1e
                ldy     $59
L9F0E           inx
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
                lda     $1c
                sta     $1b
L9F24           jmp     L9EFB

L9F27           ldx     $1d
                rts

L9F2A           jsr     L9F6C
                lda     #$ff
                sta     $0a
L9F31           asl     $1b
                bcc     L9F3C
                lda     $0148,x
                beq     L9F3C
                stx     $0a
L9F3C           inx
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
                lda     $1c
                sta     $1b
L9F52           jmp     L9F31

L9F55           ldx     $1d
                lda     $0a
                bpl     L9F5E
                sec
                bcs     L9F6B

L9F5E           lsr     A
                lsr     A
                lsr     A
                clc
                adc     $99
                sbc     #$1a
                eor     #$ff
                sta     $0a
                clc
L9F6B           rts

L9F6C           lda     $8b,x
                sta     $1e
                asl     A
                asl     A
                ora     $8f,x
                asl     A
                tay
                php
                sei
                lda     $6000
                lda     $7549
                lda     $60a0
                lda     $7543
                lda     $7543
                lda     $7542
                lda     $7554
                lda     $60b0
                plp
                lda     $4000,y
                sta     $1b
                lda     $4001,y
                sta     $1c
                lda     $87,x
                sec
                sbc     $99
                asl     A
                asl     A
                asl     A
                adc     $89,x
                sec
                sbc     $9a
                stx     $1d
                tax
                ldy     #$10
                rts

L9FAE           .fill   16,$00
                .dd1    $10
                .dd1    $11
                .dd1    $11
                .dd1    $12
                .dd1    $13
                .dd1    $14
                .dd1    $14
                .dd1    $15
                .dd1    $10
                .dd1    $11
                .dd1    $11
                .dd1    $12
                .dd1    $13
                .dd1    $14
                .dd1    $14
                .dd1    $15
                .str    “ ("%#'"%# &"# )%:=<;:=<;:=<;:=<;@AMEJBDECLABCD@KZQRUST\RSPQ[P]”
                 +      “TUjb`kclmejb`kclmep}|rsz{up}|rsz{u”

LA02E           lda     $0677,x
                beq     LA03D
                dec     $0677,x
                bne     LA03D
                lda     #$00
                jsr     LA26F
LA03D           lda     $0679,x
                beq     LA04C
                dec     $0679,x
                bne     LA04C
                lda     #$00
                jsr     LA26F
LA04C           lda     $93,x
                bne     LA051
                rts

LA051           lda     $95,x
                beq     LA05F
                sec
                sbc     #$01
                sta     $95,x
                cmp     #$01
                beq     LA05F
                rts

LA05F           stx     $20
                bit     $0b
                bpl     LA07B
                txa
                eor     #$01
                tax
                lda     $8b,x
                beq     LA079
                jsr     L9DFA
                jsr     L9EC0
                jsr     L9E8F
                jsr     L9C92
LA079           ldx     $20
LA07B           lda     $93,x
                asl     A
                asl     A
                asl     A
                asl     A
                sta     $1f
                bit     $0b
                bpl     LA089
                ldx     #$00
LA089           lda     L9E8C,x
                adc     #$00
                ldx     $20
                sta     $20
                lda     #$00
                sta     $21
                lda     #$1a
                sec
                sbc     $93,x
                cmp     #$08
                bcc     LA0A1
                lda     #$08
LA0A1           sta     $22
LA0A3           ldy     #$0c
LA0A5           lda     ($1f),y
                beq     LA0F7
                dey
                bne     LA0A5
                tya
                and     #$f0
                tay
                lda     #$f1
                sta     ($1f),y
                iny
                iny
                lda     $95,x
                bne     LA0DE
                lda     #$0c
                sta     $95,x
                jsr     LA37D
                jsr     LA3B3
                lda     $0677,x
                bne     LA0D6
                lda     #$00
                sta     $0679,x
                lda     #$2d
                sta     $0677,x
                jsr     LA213
LA0D6           stx     $21
                jsr     LA43A
                ldx     $21
                rts

LA0DE           jsr     LA347
                lda     $08
                bne     LA0EC
                sty     $21
                jsr     LA6D0
                ldy     $21
LA0EC           lda     $20
                lsr     A
                lda     $1f
                ror     A
                sta     $21
                jmp     LA131

LA0F7           lda     $1f
                clc
                adc     #$10
                sta     $1f
                bcc     LA102
                inc     $20
LA102           dec     $22
                bne     LA0A3
                txa
                asl     A
                tay
                lda     $0031,y
                ora     $0030,y
                cmp     #$30
                bne     LA11F
                txa
                bne     LA11C
                jsr     LB83F
                clv
                bvc     LA11F

LA11C           jsr     LB86F
LA11F           lda     #$00
                sta     $93,x
                sta     $97,x
                lda     $08
                cmp     #$fc
                bne     LA12E
                jsr     LC916
LA12E           jmp     LA162

LA131           lda     #$00
                sta     $95,x
                lda     $21
                beq     LA162
                asl     A
                and     #$f0
                sta     $21
                sta     $1f
                lda     $20
                and     #$fe
                adc     #$00
                sta     $20
                sta     $22
LA14A           jsr     LA17B
                lda     $20
                lsr     A
                lda     $1f
                ror     A
                cmp     #$38
                bcs     LA14A
                stx     $21
                jsr     LA43A
                ldx     $21
                lda     #$01
                sta     $97,x
LA162           bit     $0b
                bpl     LA17A
                txa
                eor     #$01
                tax
                lda     $8b,x
                beq     LA17A
                jsr     L9DFA
                jsr     L9EE8
                jsr     L9E8F
                jsr     L9C92
LA17A           rts

LA17B           lda     $1f
                sec
                sbc     #$10
                sta     $1f
                bcs     LA186
                dec     $20
LA186           ldy     #$02
                lda     ($1f),y
                iny
                ora     ($1f),y
                iny
                ora     ($1f),y
                iny
                ora     ($1f),y
                iny
                ora     ($1f),y
                iny
                ora     ($1f),y
                iny
                ora     ($1f),y
                iny
                ora     ($1f),y
                iny
                ora     ($1f),y
                iny
                ora     ($1f),y
                iny
                ora     ($1f),y
                iny
                ora     ($1f),y
                beq     LA212
                cmp     #$f0
                beq     LA212
                ldy     #$00
                lda     #$f1
                sta     ($1f),y
                iny
                lda     ($1f),y
                sta     ($21),y
                iny
                lda     ($1f),y
                sta     ($21),y
                iny
                lda     ($1f),y
                sta     ($21),y
                iny
                lda     ($1f),y
                sta     ($21),y
                iny
                lda     ($1f),y
                sta     ($21),y
                iny
                lda     ($1f),y
                sta     ($21),y
                iny
                lda     ($1f),y
                sta     ($21),y
                iny
                lda     ($1f),y
                sta     ($21),y
                iny
                lda     ($1f),y
                sta     ($21),y
                iny
                lda     ($1f),y
                sta     ($21),y
                iny
                lda     ($1f),y
                sta     ($21),y
                iny
                lda     ($1f),y
                sta     ($21),y
                iny
                lda     ($1f),y
                sta     ($21),y
                iny
                lda     ($1f),y
                sta     ($21),y
                iny
                lda     ($1f),y
                sta     ($21),y
                ldy     #$02
                jsr     LA347
                lda     $21
                sec
                sbc     #$10
                sta     $21
                bcs     LA212
                dec     $22
LA212           rts

LA213           lda     #$01
                sta     $1e
LA217           dec     $22
                beq     LA234
                lda     $1f
                clc
                adc     #$10
                sta     $1f
                bcc     LA226
                inc     $20
LA226           ldy     #$0c
LA228           lda     ($1f),y
                beq     LA217
                dey
                bne     LA228
                inc     $1e
                jmp     LA217

LA234           ldy     $1e
                lda     LA26B,y
                sta     $0677,x
                lda     $1e
                jsr     LA26F
                lda     $1e
                cmp     #$04
                bne     LA24C
                lda     #$0f
                sta     $067b,x
LA24C           lda     $08
                bne     LA26A
                lda     $1e
                sec
                sbc     #$01
                and     #$03
                asl     A
                tay
                lda     LA2C0,y
                sta     $1b
                lda     LA2C1,y
                sta     $1c
                lda     #$00
                sta     $1d
                jmp     LB53F

LA26A           rts

LA26B           .dd1    $2d
                .dd1    $3c
                .dd1    $4b
                .dd1    $90

LA26F           stx     $1d
                sta     $1e
                asl     A
                asl     A
                adc     $1e
                asl     A
                asl     A
                asl     A
                tax
                php
                sei
                lda     $6000
                lda     $754e
                lda     $60b0
                lda     $7542
                lda     $7543
                lda     $7556
                lda     $60b0
                plp
                lda     $1d
                asl     A
                tay
                lda     LA2C8,y
                sta     $02
                lda     LA2C9,y
                sta     $03
                ldy     #$00
LA2A3           lda     $657d,x
                sta     ($02),y
                inx
                iny
                cpy     #$14
                bne     LA2B9
                lda     $02
                clc
                adc     #$6c
                sta     $02
                bcc     LA2B9
                inc     $03
LA2B9           cpy     #$28
                bcc     LA2A3
                ldx     $1d
                rts

LA2C0           .dd1    $00
LA2C1           .dd1    $05
                .dd1    $01
                .dd1    $05
                .dd1    $04
                .dd1    $00
                .dd1    $09
                .dd1    $00
LA2C8           .dd1    $88
LA2C9           .dd1    $1c
                .dd1    $b8
                .dd1    $1c
LA2CC           .dd1    $94
LA2CD           .dd1    $1c
                .dd1    $c4
                .dd1    $1c

LA2D0           stx     $1d
                lda     $1d
                asl     A
                tay
                lda     LA2CC,y
                sta     $02
                lda     LA2CD,y
                sta     $03
                php
                sei
                lda     $6000
                lda     $7542
                lda     $6080
                lda     $7540
                lda     $7556
                lda     $60b0
                plp
                lda     #$00
                sta     $1e
                lda     #$03
                sta     $1f
LA2FD           lda     $068d,x
                and     #$0f
                sta     $20
                beq     LA30A
                lda     #$01
                sta     $1e
LA30A           lda     $1e
                beq     LA337
                lda     $20
                asl     A
                asl     A
                sta     $20
                tay
                lda     $653d,y
                ldy     #$00
                sta     ($02),y
                ldy     $20
                lda     $653e,y
                ldy     #$01
                sta     ($02),y
                ldy     $20
                lda     $653f,y
                ldy     #$80
                sta     ($02),y
                ldy     $20
                lda     $6540,y
                ldy     #$81
                sta     ($02),y
LA337           lda     $02
                clc
                adc     #$02
                sta     $02
                inx
                inx
                dec     $1f
                bpl     LA2FD
                ldx     $1d
                rts

LA347           lda     #$f0
                bit     $0b
                bpl     LA34F
                lda     #$00
LA34F           sta     ($1f),y
                iny
                lda     #$00
                sta     ($1f),y
                iny
                sta     ($1f),y
                iny
                sta     ($1f),y
                iny
                sta     ($1f),y
                iny
                sta     ($1f),y
                iny
                sta     ($1f),y
                iny
                sta     ($1f),y
                iny
                sta     ($1f),y
                iny
                sta     ($1f),y
                iny
                sta     ($1f),y
                lda     #$f0
                bit     $0b
                bpl     LA379
                lda     #$00
LA379           iny
                sta     ($1f),y
                rts

LA37D           lda     #$f0
                bit     $0b
                bpl     LA385
                lda     #$08
LA385           sta     ($1f),y
                iny
                lda     #$08
                sta     ($1f),y
                iny
                sta     ($1f),y
                iny
                sta     ($1f),y
                iny
                sta     ($1f),y
                iny
                sta     ($1f),y
                iny
                sta     ($1f),y
                iny
                sta     ($1f),y
                iny
                sta     ($1f),y
                iny
                sta     ($1f),y
                iny
                sta     ($1f),y
                lda     #$f0
                bit     $0b
                bpl     LA3AF
                lda     #$08
LA3AF           iny
                sta     ($1f),y
                rts

LA3B3           txa
                pha
                lda     $1f
                clc
                adc     #$10
                sta     $1d
                lda     $20
                adc     #$00
                sta     $1e
                ldy     #$00
                lda     #$f1
                sta     ($1d),y
                iny
LA3C9           lda     ($1d),y
                tax
                and     #$f0
                sta     $1b
                beq     LA3E1
                txa
                cmp     #$80
                bcs     LA3E1
                and     #$0f
                tax
                lda     LA41A,x
                ora     $1b
                sta     ($1d),y
LA3E1           iny
                cpy     #$10
                bcc     LA3C9
                lda     $1f
                sec
                sbc     #$10
                sta     $1d
                lda     $20
                sbc     #$00
                sta     $1e
                ldy     #$00
                lda     #$f1
                sta     ($1d),y
                iny
LA3FA           lda     ($1d),y
                tax
                and     #$f0
                sta     $1b
                beq     LA412
                txa
                cmp     #$80
                bcs     LA412
                and     #$0f
                tax
                lda     LA42A,x
                ora     $1b
                sta     ($1d),y
LA412           iny
                cpy     #$10
                bcc     LA3FA
                pla
                tax
                rts

LA41A           .dd1    $00
                .dd1    $01
                .dd1    $02
                .dd1    $03
                .dd1    $03
                .dd1    $0e
                .dd1    $01
                .dd1    $0a
                .dd1    $08
                .dd1    $0d
                .dd1    $0a
                .dd1    $02
                .dd1    $00
                .dd1    $0d
                .dd1    $0e
                .dd1    $0e
LA42A           .dd1    $00
                .dd1    $01
                .dd1    $02
                .dd1    $0e
                .dd1    $05
                .dd1    $05
                .dd1    $06
                .dd1    $0c
                .dd1    $01
                .dd1    $0b
                .dd1    $00
                .dd1    $0b
                .dd1    $0c
                .dd1    $02
                .dd1    $0e
                .dd1    $0e

LA43A           lda     #$00
                sta     $1f
                lda     $20
                and     #$fe
                sta     $20
                bit     $0b
                bpl     LA44A
                ldx     #$02
LA44A           lda     L9E86,x
                sta     $9d
                lda     L9E89,x
                sta     $9e
                ldy     #$60
LA456           lda     ($1f),y
                cmp     #$f1
                bne     LA47B
                lda     #$f0
                sta     ($1f),y
                sty     $1e
                jsr     L9D8E
                ldy     $1e
                lda     #$00
                sta     $00
                lda     #$01
                sta     $01
                lda     $9d
                sta     $02
                lda     $9e
                sta     $03
                txa
                jsr     LD633
LA47B           lda     $9d
                clc
                adc     #$80
                sta     $9d
                lda     $9e
                adc     #$00
                sta     $9e
                tya
                clc
                adc     #$10
                tay
                bcc     LA491
                inc     $20
LA491           lda     $20
                lsr     A
                tya
                ror     A
                cmp     #$d0
                bcc     LA456
                rts

LA49B           ldy     $08
                cpy     #$f8
                bne     LA4BF
                jsr     LD552
                jsr     LC228
                cmp     #$00
                beq     LA4AE
                jmp     LA4C0

LA4AE           lda     $0f
                and     #$01
                bne     LA4BF
                dec     $066e
                lda     $066e
                bne     LA4BF
                jmp     LA4C0

LA4BF           rts

LA4C0           jmp     LCA62

LA4C3           jsr     LBCD3
                txa
                clc
                adc     #$4a
                jsr     LD670
                jsr     LAFF4
                lda     #$3b
                stx     $1b
                clc
                adc     $1b
                jsr     LD670
                lda     $0618
                sta     $50
                rts

LA4E0           ldx     #$00
LA4E2           stx     $0650
                lda     $0f
                and     #$3f
                bne     LA4EE
                jsr     LA52D
LA4EE           ldx     $0650
                lda     $4e,x
                beq     LA527
                lda     $0618
                cmp     $50
                beq     LA515
                sta     $50
                lda     $4e,x
                cmp     #$09
                bcc     LA507
                jsr     LA4C3
LA507           ldy     #$09
                lda     $4e
                beq     LA50F
                sty     $4e
LA50F           lda     $4f
                beq     LA515
                sty     $4f
LA515           lda     a:$00c1
                beq     LA527
                lda     $4e,x
                cmp     #$0a
                bcs     LA527
                txa
                clc
                adc     #$3d
                jsr     LD670
LA527           inx
                cpx     #$02
                bcc     LA4E2
                rts

LA52D           ldy     $4e,x
                cpy     #$01
                bcc     LA5AC
                dey
                sty     $4e,x
                stx     $064d
                cpy     #$09
                bne     LA540
                jsr     LA4C3
LA540           ldx     $064d
                lda     $4e,x
                cmp     #$0a
                bcs     LA5AC
                cpx     #$00
                bne     LA551
                lda     #$92
                bne     LA553

LA551           lda     #$c2
LA553           sta     $02
                lda     #$1b
                sta     $03
                ldy     #$00
                clc
                lda     $4e,x
                adc     #$30
                sta     ($02),y
                iny
                lda     #$90
                sta     ($02),y
                txa
                clc
                adc     #$3b
                jsr     LD670
                lda     $4e,x
                bne     LA5AC
                clc
                txa
                adc     #$4a
                jsr     LD670
                jsr     LBCD3
                jsr     LAFF4
                jsr     LEA15
                lda     $0663,x
                bmi     LA58A
                jsr     LE77E
LA58A           lda     $77
                ora     $78
                bne     LA5AC
                lda     $4e
                ora     $4f
                bne     LA5AC
                lda     $0663
                and     $0664
                bpl     LA5AC
                lda     #$00
                sta     $066d
                sta     a:$00c2
                sta     a:$00c3
                jmp     LA5AD

LA5AC           rts

LA5AD           lda     $066d
                bne     LA5B8
                jsr     LF11B
                clv
                bvc     LA5DA

LA5B8           lda     #$20
                sta     $065b
                sta     $065c
                sta     $065d
                sta     $065e
                sta     $065f
                sta     $0660
                sta     $0661
                sta     $0662
                lda     #$80
                sta     $0663
                sta     $0664
LA5DA           lda     $066d
                clc
                adc     #$01
                and     #$03
                sta     $066d
                lda     #$07
                sta     $07
                lda     #$0a
                jsr     L8818
                lda     #$f8
                sta     $08
                lda     #$9c
                sta     $02
                lda     #$15
                sta     $03
                lda     #$96
                sta     $066e
                lda     #$31
                sta     $1f
                lda     #$30
                sta     $20
                ldx     #$00
LA609           lda     #$b0
                sta     $05
                txa
                lsr     A
                sta     $1d
                lda     $0663
                bpl     LA624
                cmp     #$80
                beq     LA624
                eor     #$ff
                cmp     $1d
                bne     LA624
                lda     #$e0
                sta     $05
LA624           lda     $0664
                bpl     LA637
                cmp     #$80
                beq     LA637
                eor     #$ff
                cmp     $1d
                bne     LA637
                lda     #$f0
                sta     $05
LA637           jsr     LA6A7
                lda     #$00
                sta     $1d
                lda     #$05
                sta     $1e
LA642           lda     $0979,x
                cmp     #$30
                beq     LA64D
                dec     $1d
                bmi     LA657
LA64D           bit     $1d
                bmi     LA657
                cpy     #$12
                bcs     LA657
                lda     #$00
LA657           sta     ($02),y
                iny
                lda     $05
                sta     ($02),y
                iny
                inx
                dec     $1e
                bpl     LA642
                iny
                iny
                txa
                lsr     A
                sec
                sbc     #$03
                tax
                lda     #$02
                sta     $1e
LA670           lda     $09d9,x
                sta     ($02),y
                iny
                lda     $05
                sta     ($02),y
                iny
                inx
                dec     $1e
                bpl     LA670
                txa
                asl     A
                tax
                lda     $02
                clc
                adc     #$80
                sta     $02
                lda     $03
                adc     #$00
                sta     $03
                lda     $1f
                clc
                adc     #$01
                cmp     #$3a
                bcc     LA69D
                inc     $20
                lda     #$30
LA69D           sta     $1f
                cpx     #$60
                bcs     LA6A6
                jmp     LA609

LA6A6           rts

LA6A7           ldy     #$00
                lda     $20
                cmp     #$30
                bne     LA6B1
                lda     #$00
LA6B1           sta     ($02),y
                iny
                lda     $05
                sta     ($02),y
                iny
                lda     $1f
                sta     ($02),y
                iny
                lda     $05
                sta     ($02),y
                iny
                lda     #$2e
                sta     ($02),y
                iny
                lda     $05
                sta     ($02),y
                iny
                iny
                iny
                rts

LA6D0           jsr     LA7C9
                lda     #$30
                sta     $1b
                lda     #$01
                sta     $7b,x
                txa
                asl     A
                asl     A
                tay
                lda     $060f,y
                clc
                adc     #$01
                cmp     #$3a
                bcc     LA6EC
                sbc     #$0a
                sec
LA6EC           sta     $060f,y
                lda     $060e,y
                adc     #$00
                cmp     #$3a
                bcc     LA6FB
                sbc     #$0a
                sec
LA6FB           sta     $060e,y
                lda     $060d,y
                adc     #$00
                cmp     #$3a
                bcc     LA70A
                sbc     #$0a
                sec
LA70A           sta     $060d,y
                lda     $060c,y
                adc     #$00
                cmp     #$3a
                bcc     LA718
                lda     #$39
LA718           sta     $060c,y
                tya
                lsr     A
                tay
                sty     $1b
                lda     #$0f
                jsr     LA7AD
                lda     $0649,x
                cmp     $06af
                bcc     LA732
                lda     #$0f
                sta     $0615,y
LA732           lda     $0615,y
                sta     $06b0
                cmp     #$0f
                bcs     LA768
                lda     $0649,x
                clc
                adc     #$01
                cmp     #$78
                bcc     LA748
                lda     #$78
LA748           sta     $0649,x
                ldy     #$00
LA74D           tya
                jsr     LA7AD
                lda     $0649,x
                cmp     $06af
                bne     LA763
                sty     $1e
                tya
                ldy     $1b
                sta     $0615,y
                ldy     $1e
LA763           iny
                cpy     #$10
                bcc     LA74D
LA768           lda     #$16
                jmp     LE659

LA76D           .dd1    $01
                .dd1    $04
                .dd1    $09
                .dd1    $0e
                .dd1    $12
                .dd1    $1b
                .str    “$,5>GPYbks”
                .dd1    $01
                .dd1    $04
                .dd1    $08
                .dd1    $0c
                .dd1    $11
                .dd1    $15
                .dd1    $19
                .str    “",4CMV`in”
                .dd1    $01
                .dd1    $04
                .dd1    $07
                .dd1    $0b
                .dd1    $0f
                .dd1    $13
                .dd1    $17
                .str    “ (/:DNXai”
                .dd1    $01
                .dd1    $03
                .dd1    $06
                .dd1    $09
                .dd1    $0c
                .dd1    $0f
                .dd1    $12
                .dd1    $1a
                .str    “$*2<FPZd”

LA7AD           sta     $064d
                tya
                pha
                lda     $08bb
                and     #$03
                asl     A
                asl     A
                asl     A
                asl     A
                clc
                adc     $064d
                tay
                lda     LA76D,y
                sta     $06af
                pla
                tay
                rts

LA7C9           lda     $069b,x
                beq     LA7CF
                rts

LA7CF           txa
                lsr     A
                bcs     LA7D7
                lda     #$c0
                bne     LA7D9

LA7D7           lda     #$d0
LA7D9           sta     $05
                txa
                asl     A
                tay
                lda     $0031,y
                cmp     #$30
                bne     LA7FA
                lda     $0030,y
                cmp     #$30
                beq     LA7F7
                sec
                sbc     #$01
                sta     $0030,y
                lda     #$39
                sta     $0031,y
LA7F7           clv
                bvc     LA800

LA7FA           sec
                sbc     #$01
                sta     $0031,y
LA800           lda     $77,x
                bne     LA805
                rts

LA805           cpx     #$00
                bne     LA80E
                lda     #$e0
                clv
                bvc     LA810

LA80E           lda     #$f0
LA810           sta     $05
                txa
                asl     A
                tay
                sta     $34
                asl     A
                adc     $34
                sta     $34
                asl     $34
                clc
                lda     #$22
                adc     $34
                sta     $02
                lda     #$17
                sta     $03
                lda     $0030,y
                jsr     LD64A
                lda     #$24
                adc     $34
                sta     $02
                lda     $0031,y
                jsr     LD64A
                lda     $0030,y
                cmp     #$30
                bne     LA863
                lda     $0031,y
                cmp     #$36
                bcs     LA863
                sec
                sbc     #$30
                cpx     #$00
                bne     LA85B
                sta     $0670
                lda     #$1e
                sta     $0671
                clv
                bvc     LA863

LA85B           sta     $0672
                lda     #$1e
                sta     $0673
LA863           rts

LA864           lda     #$fc
                sta     $08
                lda     #$00
                sta     $0b
                sta     $45
                lda     #$0f
                sta     $2f
                lda     #$30
                sta     $0657
                lda     #$31
                sta     $0658
                lda     #$01
                jsr     LE659
                jsr     LAA4B
                lda     #$09
                sta     $0615
                lda     #$0a
                sta     $0681
                rts

LA88F           lda     #$f0
                sta     $08
                lda     #$00
                sta     $0b
                lda     #$01
                jsr     LE659
                lda     #$03
                sta     $07
                lda     $45
                asl     A
                jsr     L8818
                lda     #$00
                tax
                lda     #$01
                sta     $77
                lda     #$1e
                sta     $2f
                jsr     LADAD
                lda     #$03
                sta     $8f
                lda     #$00
                sta     $77
                sta     $067f
                lda     #$08
                sta     $87
                lda     #$07
                sta     $89
                lda     #$02
                sta     $8b
                sta     $067e
                lda     #$37
                jsr     LD670
                lda     #$09
                jsr     LD670
                lda     #$01
                sta     $79
                sta     $7b
                sta     $80
                sta     $78
                jsr     LB605
                jsr     LBC16
                rts

LA8E9           ldy     $46
                beq     LA8F0
                jmp     LA945

LA8F0           lda     $0b
                sta     $064f
                lda     #$ec
                sta     $08
                lda     #$00
                sta     $0650
                sta     $0655
                sta     $0656
                sta     $0b
                lda     #$03
                sta     $07
                lda     $45
                asl     A
                jsr     L8818
                lda     #$00
                tax
                lda     #$01
                sta     $77
                lda     #$1e
                sta     $2f
                jsr     LADAD
                lda     #$00
                sta     $77
                lda     #$02
                sta     $8f
                sta     $067f
                lda     #$11
                sta     $87
                lda     #$08
                sta     $89
                lda     #$02
                sta     $8b
                sta     $067e
                lda     #$37
                jsr     LD670
                lda     #$01
                sta     $78
                jsr     LBC16
                rts

LA945           lda     #$00
                sta     $08
                sta     $44
                sta     $064b
                ldy     $46
                sty     $06a7
                lda     LAB31,y
                sta     $2f
                clc
                adc     #$31
                sta     $0658
                lda     #$30
                sta     $0657
                lda     $46
                sta     $45
                ldx     #$05
                lda     #$30
LA96B           sta     $0600,x
                sta     $0606,x
                sta     $060c,x
                sta     $0612,x
                dex
                bpl     LA96B
                lda     #$00
                sta     $0614
                sta     $0616
                sta     $0615
                sta     $0617
                sta     $0649
                sta     $064a
                jsr     LAA4B
                jsr     LB69C
                lda     $77
                beq     LA99D
                ldx     #$00
                jsr     LA9AB
LA99D           lda     $78
                beq     LA9A6
                ldx     #$01
                jsr     LA9AB
LA9A6           lda     #$f7
                sta     $08
                rts

LA9AB           lda     $2f
                cmp     #$03
                bcc     LA9D1
                ldy     #$32
                lda     #$0a
                sta     $0649,x
                sta     $79,x
                cpx     #$00
                bne     LA9C9
                sty     $0601
                lda     #$02
                sta     $0615
                clv
                bvc     LA9D1

LA9C9           sty     $0607
                lda     #$02
                sta     $0617
LA9D1           lda     $2f
                cmp     #$06
                bcc     LA9F7
                ldy     #$34
                lda     #$14
                sta     $0649,x
                sta     $79,x
                cpx     #$00
                bne     LA9EF
                sty     $0601
                lda     #$04
                sta     $0615
                clv
                bvc     LA9F7

LA9EF           sty     $0607
                lda     #$04
                sta     $0617
LA9F7           stx     $064e
                jsr     LB605
                ldx     $064e
                rts

LAA01           cpx     #$00
                bne     LAA29
                lda     $0615
                cmp     #$03
                bcc     LAA18
                sec
                sbc     #$02
                cmp     #$08
                bcc     LAA15
                lda     #$08
LAA15           clv
                bvc     LAA1A

LAA18           lda     #$00
LAA1A           sta     $0615
                jsr     LA7AD
                lda     $06af
                sta     $0649
                clv
                bvc     LAA4A

LAA29           lda     $0617
                cmp     #$03
                bcc     LAA3C
                sec
                sbc     #$02
                cmp     #$08
                bcc     LAA39
                lda     #$08
LAA39           clv
                bvc     LAA3E

LAA3C           lda     #$00
LAA3E           sta     $0617
                jsr     LA7AD
                lda     $06af
                sta     $064a
LAA4A           rts

LAA4B           lda     $45
                clc
                adc     #$03
                sta     $07
                jsr     LABC0
                sei
                lda     #$00
                sta     $06c7
                sta     $06c8
                sta     $06c9
                sta     $06ca
                cli
                ldx     #$78
LAA67           sta     $00,x
                inx
                cpx     #$ac
                bne     LAA67
                lda     #$01
                sta     $77
                sta     $79
                sta     $7b
                ldx     $0b
                beq     LAA80
                sta     $78
                sta     $7a
                sta     $7c
LAA80           lda     #$01
                sta     $7f
                lda     $0619
                cmp     #$02
                bcc     LAA8B
LAA8B           jsr     LB605
LAA8E           lda     $17
                sta     $83
                sta     $85
                sta     $81
                lda     $18
                sta     $84
                sta     $86
                sta     $82
                jsr     LADC6
                lda     #$00
                sta     $35
                sta     $95
                sta     $96
                sta     $93
                sta     $94
                sta     $063c
                sta     $063d
                sta     $063f
                sta     $0640
                lda     $08
                bne     LAACA
                lda     $0b
                cmp     #$01
                bne     LAACA
                jsr     LAE06
                lda     #$00
                sta     $36
LAACA           ldx     #$00
                stx     $29
                stx     $2a
                lda     $08
                bne     LAAD8
                lda     #$f7
                sta     $08
LAAD8           ldx     #$00
                jsr     LADAD
                ldx     #$01
                jsr     LADAD
                lda     $0b
                beq     LAB00
                lda     $77
                bne     LAAF3
                lda     $4e
                bne     LAAF3
                ldx     #$00
                jsr     LAFF4
LAAF3           lda     $78
                bne     LAB00
                lda     $4f
                bne     LAB00
                ldx     #$01
                jsr     LAFF4
LAB00           lda     #$2c
                sta     $02
                lda     #$1d
                sta     $03
                ldy     #$00
                lda     $0657
                cmp     #$30
                beq     LAB19
                sta     ($02),y
                iny
                lda     #$a0
                sta     ($02),y
                iny
LAB19           lda     $0658
                sta     ($02),y
                iny
                lda     #$a0
                sta     ($02),y
                lda     $78
                bne     LAB30
                lda     $4f
                bne     LAB30
                lda     #$28
                jsr     LD670
LAB30           rts

LAB31           .dd1    $00
                .dd1    $03
                .dd1    $06

LAB34           lda     $2f
                clc
                adc     #$01
                cmp     #$1b
                bcc     LAB3F
                lda     #$0f
LAB3F           sta     $2f
                lda     #$07
                sta     $0670
                sta     $0672
                inc     $0658
                lda     $0658
                cmp     #$3a
                bne     LAB6A
                lda     #$30
                sta     $0658
                inc     $0657
                lda     $0657
                cmp     #$3a
                bne     LAB6A
                lda     #$39
                sta     $0657
                sta     $0658
LAB6A           inc     $44
                lda     $44
                cmp     #$03
                bcc     LAB91
                lda     #$00
                sta     $44
                inc     $45
                lda     $45
                cmp     #$03
                bcc     LAB82
                lda     #$00
                sta     $45
LAB82           lda     #$0e
                jsr     LE659
                lda     $45
                clc
                adc     #$03
                sta     $07
                jsr     LABC0
LAB91           ldx     #$00
                lda     $4e,x
                bne     LAB9A
                jsr     LBCD3
LAB9A           ldx     #$01
                lda     $4e,x
                bne     LABA3
                jsr     LBCD3
LABA3           lda     $77
                beq     LABAC
                lda     #$09
                jsr     LD670
LABAC           lda     $78
                beq     LABB5
                lda     #$0a
                clv
                bvc     LABB7

LABB5           lda     #$28
LABB7           jsr     LD670
                jsr     LAA8E
                jmp     LB69C

LABC0           lda     $45
                asl     A
                jsr     L8818
                ldy     #$00
                jsr     L8952
                lda     #$01
                sta     $80
                lda     $77
                beq     LABDE
                lda     #$09
                sta     $79
                sta     $7b
                sta     $7f
                jsr     LD670
LABDE           lda     $78
                beq     LABEB
                lda     #$0a
                sta     $7a
                sta     $7c
                clv
                bvc     LABED

LABEB           lda     #$28
LABED           jsr     LD670
                lda     #$00
                sta     $a1
                sta     $a2
                sta     $a3
                sta     $a4
                sta     $a5
                sta     $a6
                sta     $a7
                lda     $0663
                bmi     LAC0A
                lda     #$52
                jsr     LD670
LAC0A           lda     $0664
                bmi     LAC14
                lda     #$53
                jsr     LD670
LAC14           jsr     LB605
                jsr     LBC16
                rts

LAC1B           stx     $1b
                jsr     LAC8A
                lda     #$07
                cpx     #$00
                bne     LAC2C
                sta     $0670
                clv
                bvc     LAC2F

LAC2C           sta     $0672
LAC2F           ldy     #$05
LAC31           cpx     #$00
                bne     LAC4C
                lda     #$30
                sta     $0600,y
                cpy     #$04
                bcs     LAC41
                sta     $060c,y
LAC41           lda     #$00
                sta     $0614
                sta     $0615
                clv
                bvc     LAC60

LAC4C           lda     #$30
                sta     $0606,y
                cpy     #$04
                bcs     LAC58
                sta     $0610,y
LAC58           lda     #$00
                sta     $0616
                sta     $0617
LAC60           dey
                bpl     LAC31
                lda     #$00
                sta     $0649,x
                cpx     #$00
                bne     LAC71
                lda     $78
                clv
                bvc     LAC73

LAC71           lda     $77
LAC73           beq     LAC7A
                lda     #$01
                clv
                bvc     LAC7C

LAC7A           lda     #$00
LAC7C           sta     $0b
                sta     $0619
                jsr     LA9AB
                jsr     LADAD
                rts

LAC88           .dd1    $09
                .dd1    $0a

LAC8A           lda     #$30
                sta     $77,x
                sta     $79,x
                sta     $7b,x
                sei
                lda     #$00
                sta     $06c7,x
                sta     $06c9,x
                cli
                lda     #$00
                sta     $064d
                lda     $069b,x
                bne     LACE6
                lda     LBA76,x
                tay
                lda     $0077,y
                bne     LACB5
                jsr     LB81C
                clv
                bvc     LACE6

LACB5           tya
                asl     A
                tay
                lda     $0030,y
                cmp     #$30
                bne     LACD2
                lda     $0031,y
                cmp     #$35
                bcs     LACD2
                lda     #$04
                sta     $35,x
                lda     #$4c
                sta     $069f,x
                sta     $064d
LACD2           tya
                lsr     A
                tay
                lda     $0035,y
                beq     LACE6
                lda     #$04
                sta     $35,x
                lda     #$4c
                sta     $069f,x
                sta     $064d
LACE6           lda     $064d
                bne     LAD47
                lda     #$00
                sta     $35,x
                txa
                asl     A
                tax
                ldy     $2f
                lda     LB7AA,y
                sta     $30,x
                lda     LB7C5,y
                sta     $31,x
                lda     LB7E0,y
                cpx     #$00
                bne     LAD1C
                sta     $06bb
                lda     $0615
                asl     A
                asl     A
                asl     A
                clc
                adc     $06bb
                tay
                lda     LC028,y
                sta     $06bb
                clv
                bvc     LAD30

LAD1C           sta     $06bc
                lda     $0617
                asl     A
                asl     A
                asl     A
                clc
                adc     $06bc
                tay
                lda     LC028,y
                sta     $06bc
LAD30           ldx     $1b
                lda     $069b,x
                bne     LAD47
                txa
                tay
                ldx     LBA76,y
                jsr     LA800
                txa
                tay
                ldx     LBA76,y
                jsr     LA7C9
LAD47           lda     LAC88,x
                jsr     LD670
                rts

LAD4E           stx     $1b
                lda     #$01
                sta     $069b,x
                clc
                txa
                adc     #$4a
                jsr     LD670
                jsr     LAC8A
                jmp     LADAD

LAD62           stx     $1b
                clc
                txa
                adc     #$4a
                jsr     LD670
                lda     #$00
                sta     $06b5,x
                sta     $06b7,x
                stx     $06a4
                ldy     #$00
                jsr     L89B7
                jsr     LAC8A
                jsr     LAA01
                lda     #$00
                sta     $064e
                txa
                tay
                ldx     LBA76,y
                lda     $77,x
                beq     LAD94
                lda     #$01
                sta     $064e
LAD94           lda     $064e
                sta     $0619
                sta     $0b
                ldx     $1b
                lda     #$07
                cpx     #$00
                bne     LADAA
                sta     $0670
                clv
                bvc     LADAD

LADAA           sta     $0672
LADAD           jsr     LAFE8
                lda     #$00
                sta     $8d,x
                sta     $8b,x
                sta     $29,x
                lda     $77,x
                beq     LADC2
                lda     LAC88,x
                jsr     LD670
LADC2           cpx     #$00
                bne     LAE06
LADC6           lda     #$00
                sta     $1f
                lda     #$02
                sta     $20
                lda     #$1c
                sta     $1d
LADD2           lda     $1d
                cmp     #$03
                bcs     LADDC
                ldx     #$20
                bne     LADE6

LADDC           ldx     $0b
                bmi     LADE4
                ldx     #$00
                beq     LADE6

LADE4           ldx     #$10
LADE6           ldy     #$00
LADE8           lda     LAEC3,x
                sta     ($1f),y
                inx
                iny
                cpy     #$10
                bcc     LADE8
                lda     $1f
                clc
                adc     #$10
                sta     $1f
                bcc     LADFE
                inc     $20
LADFE           dec     $1d
                bne     LADD2
                ldx     #$00
                beq     LAE44

LAE06           lda     #$00
                sta     $1f
                lda     #$04
                sta     $20
                lda     #$1c
                sta     $1d
LAE12           lda     $1d
                cmp     #$03
                bcs     LAE1C
                ldx     #$20
                bne     LAE26

LAE1C           ldx     $0b
                bmi     LAE24
                ldx     #$00
                beq     LAE26

LAE24           ldx     #$10
LAE26           ldy     #$00
LAE28           lda     LAEC3,x
                sta     ($1f),y
                inx
                iny
                cpy     #$10
                bcc     LAE28
                lda     $1f
                clc
                adc     #$10
                sta     $1f
                bcc     LAE3E
                inc     $20
LAE3E           dec     $1d
                bne     LAE12
                ldx     #$01
LAE44           lda     $77,x
                bne     LAE49
                rts

LAE49           lda     $069b,x
                beq     LAE4F
                rts

LAE4F           ldy     $2f
                lda     LB0DB,y
                sta     $063b
                beq     LAE5B
                lda     #$01
LAE5B           sta     $063c,x
                lda     LB100,y
                sta     $063e
                beq     LAE68
                lda     #$01
LAE68           sta     $063f,x
                lda     LB0BC,y
                sta     $061c
                bne     LAE74
                rts

LAE74           cmp     #$08
                bcc     LAE7B
                jmp     LAEF3

LAE7B           sec
                sbc     #$01
                lsr     A
                sta     $22
                lda     #$00
                ror     A
                adc     #$9c
                sta     $21
                lda     $22
                adc     #$76
                sta     $22
                php
                sei
                lda     $6000
                lda     $754c
                lda     $6090
                lda     $7541
                lda     $7551
                lda     $6090
                plp
                inc     $79,x
                lda     #$12
                sta     $93,x
                lda     #$20
                sta     $1f
                lda     L9E8C,x
                clc
                adc     #$01
                sta     $20
                ldy     #$00
LAEB7           lda     ($21),y
                sta     ($1f),y
                iny
                cpy     #$80
                bcc     LAEB7
                jmp     LA43A

LAEC3           .dd1    $f0
                .dd1    $f0
                .dd1    $f0
                .fill   10,$00
                .str    ↑“ppppp”
                .fill   12,$00
                .str    ↑“pppppppppppppppppp”

LAEF3           sec
                sbc     #$08
                clc
                adc     #$d9
                sta     $1d
                lda     #$09
                sta     $1e
                lda     #$40
                sta     $1f
                lda     L9E8C,x
                clc
                adc     #$01
                sta     $20
                ldy     #$00
LAF0D           lda     #$f1
                sta     ($1f),y
                lda     $1f
                adc     #$10
                sta     $1f
                cmp     #$a0
                bcc     LAF0D
                inc     $79,x
                lda     #$14
                sta     $93,x
                lda     #$43
                sta     $1f
                lda     L9E8C,x
                clc
                adc     #$01
                sta     $20
                txa
                pha
                ldx     #$00
                lda     #$1e
                sta     $5e
LAF35           ldy     #$00
                lda     ($1d),y
                and     #$1f
                sta     $21
                asl     A
                adc     $21
                adc     #$97
                sta     $21
                lda     #$af
                adc     #$00
                sta     $22
                lda     ($21),y
                pha
LAF4D           pla
                asl     A
                pha
                bcc     LAF56
                lda     $5e
                sta     ($1f),y
LAF56           iny
                tya
                and     #$03
                bne     LAF63
                lda     $1f
                clc
                adc     #$0c
                sta     $1f
LAF63           tya
                and     #$07
                bne     LAF79
                lda     $21
                clc
                adc     #$01
                sta     $21
                lda     $22
                adc     #$00
                sta     $22
                pla
                lda     ($21,x)
                pha
LAF79           cpy     #$18
                bcc     LAF4D
                pla
                inc     $1d
                lda     $5e
                clc
                adc     #$10
                sta     $5e
                lda     $1f
                sec
                sbc     #$45
                sta     $1f
                cmp     #$4a
                bcc     LAF35
                pla
                tax
                jmp     LA43A

                .dd1    $0a
                .dd1    $4a
                .dd1    $4a
                .dd1    $04
                .dd1    $ae
                .dd1    $aa
                .dd1    $0c
                .dd1    $ae
                .dd1    $ac
                .dd1    $0e
                .dd1    $88
                .dd1    $8e
                .dd1    $0c
                .dd1    $aa
                .dd1    $ac
                .dd1    $0e
                .dd1    $8c
                .dd1    $8e
                .dd1    $0e
                .dd1    $8c
                .dd1    $88
                .dd1    $0e
                .dd1    $8e
                .dd1    $ae
                .dd1    $0a
                .dd1    $ae
                .dd1    $aa
                .dd1    $0e
                .dd1    $44
                .dd1    $4e
                .dd1    $02
                .dd1    $22
                .dd1    $a4
                .dd1    $0a
                .dd1    $ac
                .dd1    $aa
                .dd1    $08
                .dd1    $88
                .dd1    $8e
                .dd1    $0a
                .dd1    $ea
                .dd1    $aa
                .dd1    $0e
                .dd1    $aa
                .dd1    $aa
                .dd1    $04
                .dd1    $aa
                .dd1    $a4
                .dd1    $0e
                .dd1    $ae
                .dd1    $88
                .dd1    $04
                .dd1    $aa
                .dd1    $e6
                .dd1    $0e
                .dd1    $ae
                .dd1    $ca
                .dd1    $06
                .dd1    $84
                .dd1    $2c
                .dd1    $0e
                .dd1    $44
                .dd1    $44
                .dd1    $0a
                .dd1    $aa
                .dd1    $ae
                .dd1    $0a
                .dd1    $aa
                .dd1    $a4
                .dd1    $0a
                .dd1    $aa
                .dd1    $ea
                .dd1    $0a
                .dd1    $a4
                .dd1    $aa
                .dd1    $0a
                .dd1    $a4
                .dd1    $44
                .dd1    $0e
                .dd1    $24
                .dd1    $8e

LAFE8           lda     #$00
                sta     $05
                lda     $77,x
                beq     LAFF3
                jsr     LAFF4
LAFF3           rts

LAFF4           lda     #$00
                sta     $05
                txa
                asl     A
                tay
LAFFB           lda     LE756,y
                beq     LB039
                sta     $1d
                lda     LE757,y
                sta     $1e
                lda     LE74E,y
                sta     $1f
                lda     LE74F,y
                sta     $20
LB011           lda     #$62
                sta     $00
                lda     #$e7
                sta     $01
                lda     $1f
                sta     $02
                clc
                adc     #$80
                sta     $1f
                lda     $20
                sta     $03
                adc     #$00
                sta     $20
                lda     $1e
                jsr     LD5CC
                dec     $1d
                bne     LB011
                iny
                iny
                iny
                iny
                bne     LAFFB
LB039           rts

                .dd1    $a8
                .dd1    $86
                .dd1    $1d
                .dd1    $a6
                .dd1    $1d
                .dd1    $f6
                .dd1    $79
                .dd1    $b9
                .dd1    $b5
                .dd1    $b0
                .dd1    $95
                .dd1    $93

LB046           stx     $1d
                asl     A
                asl     A
                asl     A
                asl     A
                sta     $1f
                lda     L9E8C,x
                adc     #$00
                sta     $20
                lda     $81
                sta     $17
                lda     $82
                sta     $18
LB05D           lda     #$00
                tay
                sta     $1c
                lda     #$f1
                sta     ($1f),y
                iny
                iny
                ldx     #$17
LB06A           lda     ($1f),y
                bne     LB07B
                lda     $281a
                and     #$70
                beq     LB079
                inc     $1c
                ora     #$0e
LB079           sta     ($1f),y
LB07B           iny
                tya
                and     #$0f
                bne     LB06A
                lda     $1c
                cmp     #$07
                bcc     LB094
                lda     $281a
                and     #$07
                clc
                adc     #$04
                tay
                lda     #$00
                sta     ($1f),y
LB094           lda     $1f
                clc
                adc     #$10
                sta     $1f
                bcc     LB09F
                inc     $20
LB09F           lda     $20
                lsr     A
                lda     $1f
                ror     A
                cmp     #$d0
                bcc     LB05D
                ldx     $1d
                jmp     LA43A

                .str    “00122500”
                .dd1    $18
                .dd1    $16
                .dd1    $14
                .dd1    $12
                .dd1    $f0
                .dd1    $0f
LB0BC           .dd1    $00
                .dd1    $00
                .dd1    $00
                .dd1    $01
                .dd1    $02
                .dd1    $03
                .fill   6,$00
                .dd1    $05
                .dd1    $06
                .dd1    $07
                .dd1    $08
                .dd1    $0b
                .dd1    $0e
                .dd1    $01
                .dd1    $02
                .dd1    $03
                .dd1    $01
                .dd1    $02
                .dd1    $03
                .fill   6,$00
                .dd1    $04
LB0DB           .fill   6,$00
                .dd1    $09
                .dd1    $07
                .dd1    $04
                .fill   9,$00
                .dd1    $09
                .dd1    $07
                .dd1    $04
                .dd1    $00
                .dd1    $00
                .dd1    $00
                .dd1    $09
                .dd1    $07
                .dd1    $04
                .fill   10,$00
LB100           .fill   9,$00
                .dd1    $09
                .dd1    $07
                .dd1    $05
                .fill   9,$00
                .dd1    $09
                .dd1    $07
                .dd1    $05
                .dd1    $09
                .dd1    $07
                .dd1    $05
                .fill   10,$00
                .dd1    $ad
                .dd1    $1a
                .dd1    $28
                .dd1    $29
                .dd1    $07
                .dd1    $f0
                .dd1    $02
                .dd1    $e6
                .dd1    $1c
                .dd1    $60

LB12F           txa
                tay
                bit     $0b
                bpl     LB137
                ldy     #$02
LB137           lda     L9E8C,y
                sta     $03
                lda     L9E86,y
                sta     $9d
                lda     L9E89,y
                sta     $9e
                jsr     LCA1A
                lda     #$d0
                sta     $1b
                ldx     #$03
LB14F           lda     $05c0,x
                cmp     $1b
                bcs     LB158
                sta     $1b
LB158           inx
                cpx     #$0d
                bcc     LB14F
                lda     $1b
                cmp     #$80
                bcs     LB164
                rts

LB164           lda     $280a
                and     #$0f
                clc
                adc     #$03
                cmp     #$0d
                bcc     LB172
                sbc     #$08
LB172           tax
                sta     $1b
                lda     $05c0,x
                sta     $1c
                ldy     #$03
LB17C           cpy     $1b
                beq     LB187
                lda     $05c0,y
                cmp     $1c
                bcs     LB194
LB187           iny
                cpy     #$0d
                bcc     LB17C
                cpx     #$0c
                bne     LB193
                dex
                bne     LB194
LB193           inx
LB194           lda     $05c0,x
                sec
                sbc     #$08
                sta     $1c
                asl     A
                sta     $02
                bcc     LB1A3
                inc     $03
LB1A3           txa
                clc
                adc     $02
                sta     $02
                lda     #$09
                ldy     #$00
                sta     ($02),y
                php
                sei
                lda     $6000
                lda     $754b
                lda     $6090
                lda     $7542
                lda     $7543
                lda     $7554
                lda     $60a0
                plp
                lda     $6521
                sta     $0100
                lda     #$00
                sta     $1e
                lda     $1c
                sec
                sbc     #$30
                asl     A
                rol     $1e
                asl     A
                rol     $1e
                asl     A
                rol     $1e
                asl     A
                rol     $1e
                adc     $9d
                sta     $02
                lda     $1e
                adc     $9e
                sta     $03
                txa
                asl     A
                adc     $02
                sec
                sbc     #$06
                sta     $02
                lda     #$01
                sta     $01
                lda     #$00
                sta     $00
                lda     #$f0
                sta     $0101
                lda     #$01
                jsr     LD633
                lda     #$17
                jsr     LE659
                rts

LB20D           lda     L9E8C,x
                sta     $20
                lda     #$60
                sta     $1f
LB216           lda     $1f
                clc
                adc     #$10
                sta     $1f
                bcc     LB221
                inc     $20
LB221           ldy     #$03
                lda     ($1f),y
                iny
                ora     ($1f),y
                iny
                ora     ($1f),y
                iny
                ora     ($1f),y
                iny
                ora     ($1f),y
                iny
                ora     ($1f),y
                iny
                ora     ($1f),y
                iny
                ora     ($1f),y
                iny
                ora     ($1f),y
                iny
                ora     ($1f),y
                beq     LB216
                lda     $20
                lsr     A
                lda     $1f
                ror     A
                cmp     #$80
                bcc     LB294
                cmp     #$d0
                bcs     LB28A
LB250           lda     $1f
                sec
                sbc     #$10
                sta     $21
                lda     $20
                sbc     #$00
                sta     $22
                ldy     #$00
                lda     #$f1
                sta     ($21),y
                iny
LB264           lda     ($1f),y
                sta     ($21),y
                iny
                cpy     #$10
                bcc     LB264
                lda     $20
                lsr     A
                lda     $1f
                ror     A
                cmp     #$c8
                bcs     LB285
                lda     $1f
                adc     #$10
                sta     $1f
                lda     $20
                adc     #$00
                sta     $20
                bne     LB250
LB285           ldy     #$02
                jsr     LA347
LB28A           lda     #$18
                jsr     LE659
                lda     #$19
                jmp     LB046

LB294           rts

LB295           sta     $1c
                ldy     #$00
LB299           lsr     $1c
                bcc     LB2A4
                tya
                clc
                adc     $1b
                bcs     LB2B2
                tay
LB2A4           lda     $1c
                beq     LB2AE
                asl     $1b
                bcc     LB299
                bcs     LB2B2

LB2AE           cpy     #$fa
                bcc     LB2B4
LB2B2           ldy     #$fa
LB2B4           lda     #$00
                sta     $1b
                sta     $1c
                tya
LB2BB           cmp     #$64
                bcc     LB2C5
                sbc     #$64
                inc     $1b
                bne     LB2BB
LB2C5           cmp     #$0a
                bcc     LB2CF
                sbc     #$0a
                inc     $1c
                bne     LB2C5
LB2CF           sta     $1d
                rts

LB2D2           lda     $97,x
                bne     LB30E
                lda     $063c,x
                beq     LB2F2
                clc
                adc     #$01
                sta     $063c,x
                cmp     $063b
                bcc     LB2F2
                lda     #$01
                sta     $063c,x
                txa
                pha
                jsr     LB12F
                pla
                tax
LB2F2           lda     $063f,x
                beq     LB30E
                clc
                adc     #$01
                sta     $063f,x
                cmp     $063e
                bcc     LB30E
                lda     #$01
                sta     $063f,x
                txa
                pha
                jsr     LB20D
                pla
                tax
LB30E           lda     #$14
                sta     $91,x
                sta     $062c,x
                lda     $0b
                bpl     LB320
                lda     LB458,x
                ldy     #$01
                bne     LB325

LB320           lda     LB45A,x
                ldy     #$04
LB325           sty     $87,x
                sta     $89,x
                lda     #$00
                sta     $8f,x
                lda     $8d,x
                pha
                sta     $8b,x
                jsr     L9DFA
                lda     $0b
                bpl     LB341
                lda     $9d
                clc
                adc     LB45C,x
                sta     $9d
LB341           jsr     L9EC0
                stx     $1b
                txa
                asl     A
                adc     #$83
                tax
LB34B           jsr     LB4AC
                and     #$07
                beq     LB34B
                ldx     $1b
                sta     $8b,x
                sta     $8d,x
                jsr     L9EE8
                jsr     L9E8F
                stx     $20
                jsr     L9C92
                ldx     $20
                lda     L9E8C,x
                sta     $03
                lda     LB45A,x
                clc
                adc     #$40
                sta     $02
                ldy     #$00
LB374           lda     ($02),y
                bne     LB37C
                lda     #$f0
                sta     ($02),y
LB37C           iny
                cpy     #$03
                bcc     LB374
                ldy     #$10
LB383           lda     ($02),y
                bne     LB38B
                lda     #$f0
                sta     ($02),y
LB38B           iny
                cpy     #$13
                bcc     LB383
                lda     #$04
                sta     $87,x
                ldy     $0b
                bpl     LB39D
                lda     LB458,x
                bne     LB39F
LB39D           lda     #$07
LB39F           sta     $89,x
                pla
                sta     $8b,x
                jsr     L9DFA
                jsr     L9EE8
                jsr     L9E8F
                stx     $20
                jsr     L9C92
                ldx     $20
                lda     $8b,x
                beq     LB3C9
                lda     $08
                cmp     #$fc
                bne     LB3C4
                jsr     LC916
                jmp     LB3CA

LB3C4           lda     $0619
                beq     LB3CA
LB3C9           rts

LB3CA           lda     $77
                beq     LB3C9
                lda     $4f
                bne     LB3C9
                lda     $0664
                bpl     LB3C9
                ldx     $8b
                lda     $a0,x
                cmp     #$7f
                bcs     LB3C9
                and     #$07
                tay
                lda     $6525,y
                sta     $0100
                lda     $8b
                asl     A
                asl     A
                asl     A
                asl     A
                adc     #$70
                sta     $0101
                lda     #$1c
                sta     $03
                ldy     $8b
                lda     $00a0,y
                lsr     A
                lsr     A
                lsr     A
                lsr     A
                eor     #$ff
                sec
                adc     $03
                sta     $03
                lda     $00a0,y
                and     #$08
                beq     LB410
                lda     #$80
LB410           sta     $1b
                lda     $8b
                asl     A
                adc     #$38
                sec
                sbc     $1b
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
                ldx     $8b
                lda     $a0,x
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
LB446           ldy     #$00
                lda     $652d
                sta     ($02),y
                iny
                lda     $0101
                sta     ($02),y
LB453           inc     $a0,x
                inc     $a0,x
                rts

LB458           .dd1    $03
                .dd1    $09
LB45A           .dd1    $00
                .dd1    $0d
LB45C           .dd1    $ee
                .dd1    $12

LB45E           lda     $0b
                bpl     LB469
                lda     LB458,x
                ldy     #$01
                bne     LB46E

LB469           lda     LB45A,x
                ldy     #$04
LB46E           sty     $87,x
                sta     $89,x
                lda     #$00
                sta     $8f,x
                stx     $1b
                txa
                asl     A
                adc     #$83
                tax
LB47D           jsr     LB4AC
                and     #$07
                beq     LB47D
                ldx     $1b
                sta     $8b,x
                sta     $8d,x
                jsr     L9DFA
                lda     $0b
                bpl     LB499
                lda     $9d
                clc
                adc     LB45C,x
                sta     $9d
LB499           jsr     L9EE8
                jsr     L9E8F
                stx     $20
                jsr     L9C92
                ldx     $20
                lda     #$00
                sta     $8b,x
                rts

                .dd1    $60

LB4AC           jsr     LB4B2
                jsr     LB4B2
LB4B2           lda     $00,x
                eor     $01,x
                bne     LB4BC
                cmp     $01,x
                beq     LB4BE
LB4BC           asl     A
                asl     A
LB4BE           rol     $00,x
                rol     $01,x
                lda     $00,x
                rts

LB4C5           lda     $062c,x
                cmp     #$02
                bcs     LB4F0
                lda     $1d
                adc     $1d
                cmp     #$0a
                bcc     LB4D6
                sbc     #$0a
LB4D6           sta     $1d
                lda     $1c
                adc     $1c
                cmp     #$0a
                bcc     LB4E2
                sbc     #$0a
LB4E2           sta     $1c
                lda     $1b
                adc     $1b
                cmp     #$0a
                bcc     LB4EE
                sbc     #$0a
LB4EE           sta     $1b
LB4F0           rts

LB4F1           txa
                asl     A
                tay
                lda     $0615,y
                clc
                adc     #$01
                bit     $0b
                bpl     LB501
                clc
                adc     #$03
LB501           sta     $1b
                lda     $0614,y
                cmp     #$01
                bcc     LB510
                lda     $1b
                adc     #$09
                sta     $1b
LB510           lda     $1b
                clc
                adc     $0a
                jsr     LB295
                jsr     LB4C5
                lda     #$00
                sta     $068d,x
                lda     $1b
                sta     $068f,x
                lda     $1c
                sta     $0691,x
                lda     $1d
                sta     $0693,x
                lda     $08
                bne     LB536
                jsr     LB53F
LB536           jsr     LA2D0
                lda     #$1e
                sta     $0679,x
                rts

LB53F           txa
                sta     $1e
                asl     A
                adc     $1e
                asl     A
                tay
                lda     $1d
                clc
                adc     $0605,y
                cmp     #$3a
                bcc     LB554
                sbc     #$0a
                sec
LB554           sta     $0605,y
                lda     $0604,y
                adc     $1c
                cmp     #$3a
                bcc     LB563
                sbc     #$0a
                sec
LB563           sta     $0604,y
                lda     $0603,y
                adc     $1b
                cmp     #$3a
                bcc     LB572
                sbc     #$0a
                sec
LB572           sta     $0603,y
                lda     $0602,y
                adc     #$00
                cmp     #$3a
                bcc     LB581
                sbc     #$0a
                sec
LB581           sta     $0602,y
                lda     $0601,y
                adc     #$00
                cmp     #$3a
                bcc     LB590
                sbc     #$0a
                sec
LB590           sta     $0601,y
                lda     $0600,y
                adc     #$00
                cmp     #$3a
                bcc     LB59E
                sbc     #$0a
LB59E           sta     $0600,y
                inc     $79,x
                rts

LB5A4           txa
                asl     A
                tay
                lda     $0615,y
                sta     $91,x
                tay
                lda     $08bb
                and     #$03
                asl     A
                asl     A
                asl     A
                asl     A
                sta     $064d
                tya
                clc
                adc     $064d
                tay
                lda     LB5C5,y
                sta     $91,x
                rts

LB5C5           .dd1    $1e
                .dd1    $19
                .dd1    $14
                .dd1    $10
                .dd1    $0c
                .dd1    $0b
                .dd1    $0a
                .dd1    $09
                .dd1    $08
                .dd1    $07
                .dd1    $06
                .dd1    $05
                .dd1    $04
                .dd1    $04
                .dd1    $04
                .dd1    $03
                .dd1    $19
                .dd1    $14
                .dd1    $10
                .dd1    $0c
                .dd1    $0a
                .dd1    $0b
                .dd1    $09
                .dd1    $08
                .dd1    $07
                .dd1    $06
                .dd1    $05
                .dd1    $04
                .dd1    $04
                .dd1    $04
                .dd1    $03
                .dd1    $03
                .dd1    $14
                .dd1    $10
                .dd1    $0e
                .dd1    $0c
                .dd1    $0a
                .dd1    $09
                .dd1    $08
                .dd1    $07
                .dd1    $06
                .dd1    $05
                .dd1    $04
                .dd1    $04
                .dd1    $04
                .dd1    $03
                .dd1    $03
                .dd1    $03
                .dd1    $12
                .dd1    $10
                .dd1    $0d
                .dd1    $0b
                .dd1    $09
                .dd1    $07
                .dd1    $06
                .dd1    $05
                .dd1    $04
                .dd1    $04
                .dd1    $04
                .dd1    $04
                .dd1    $03
                .dd1    $03
                .dd1    $03
                .dd1    $03

LB605           ldx     #$07
LB607           lda     $79,x
                beq     LB666
                lda     #$00
                sta     $79,x
                stx     $1d
                txa
                asl     A
                tay
                lda     LB672,y
                sta     $00
                sta     $1b
                lda     LB673,y
                sta     $01
                sta     $1c
                bit     $0b
                bpl     LB634
                lda     $08
                bmi     LB634
                cpy     #$08
                bcc     LB634
                cpy     #$0c
                bcs     LB634
                ldy     #$10
LB634           lda     LB682,y
                sta     $02
                lda     LB683,y
                sta     $03
                sty     $1f
                ldy     $1d
                lda     LB66A,y
                sta     $1e
                ldy     #$00
LB649           lda     ($1b),y
                cmp     #$30
                bne     LB65A
                inc     $00
                dec     $1e
                iny
                lda     $1e
                cmp     #$02
                bcs     LB649
LB65A           lda     LB694,x
                sta     $05
                lda     $1e
                jsr     LD5CC
                ldx     $1d
LB666           dex
                bpl     LB607
                rts

LB66A           .dd1    $06
                .dd1    $06
                .dd1    $04
                .dd1    $04
                .dd1    $02
                .dd1    $02
                .dd1    $06
                .dd1    $06
LB672           .dd1    $00
LB673           .dd1    $06
                .dd1    $06
                .dd1    $06
                .dd1    $0c
                .dd1    $06
                .dd1    $10
                .dd1    $06
                .dd1    $14
                .dd1    $06
                .dd1    $16
                .dd1    $06
                .dd1    $79
                .dd1    $09
                .dd1    $79
                .dd1    $09
LB682           .dd1    $92
LB683           .dd1    $1d
                .dd1    $c2
                .dd1    $1d
                .dd1    $12
                .dd1    $1e
                .dd1    $42
                .dd1    $1e
                .dd1    $2c
                .dd1    $1e
                .dd1    $2c
                .dd1    $1e
                .dd1    $24
                .dd1    $1c
                .dd1    $24
                .dd1    $1c
                .dd1    $08
                .dd1    $16
LB694           .str    ↑“`p`p`p  ”

LB69C           lda     #$03
                sta     $2b
                lda     #$00
                sta     $2e
                lda     #$16
                sta     $2d
                ldx     $2f
                lda     LB6B0,x
                sta     $2c
                rts

LB6B0           .dd1    $0c
                .dd1    $0c
                .dd1    $0c
                .dd1    $17
                .dd1    $0f
                .dd1    $10
                .dd1    $1b
                .dd1    $0c
                .dd1    $0c
                .dd1    $1c
                .dd1    $0c
                .dd1    $0c
                .dd1    $17
                .dd1    $0c
                .dd1    $0c
                .dd1    $1d
                .dd1    $1e
                .dd1    $1f
                .fill   12,$0c

LB6CE           lda     $2b
                cmp     #$03
                bne     LB729
                ldy     $2e
                jsr     L8952
                lda     $11
                bne     LB729
                lda     $2e
                bne     LB6F3
                lda     $77
                beq     LB6EA
                ldx     #$00
                jsr     LB45E
LB6EA           lda     $78
                beq     LB6F3
                ldx     #$01
                jsr     LB45E
LB6F3           inc     $2e
                lda     $2e
                cmp     #$06
                bne     LB729
                lda     #$05
                sta     $2e
                lda     #$01
                sta     $2b
                lda     $2c
                jsr     LD670
                lda     $2c
                cmp     #$0c
                bne     LB729
                ldx     $2f
                lda     LB7AA,x
                sta     $17a2
                lda     #$b0
                sta     $17a3
                lda     LB7C5,x
                sec
                sbc     #$01
                sta     $17a4
                lda     #$b0
                sta     $17a5
LB729           lda     $2b
                cmp     #$01
                beq     LB730
                rts

LB730           lda     $29
                ora     $2a
                and     #$01
                beq     LB73C
                lda     #$01
                sta     $2d
LB73C           lda     $12
                bne     LB7A9
                dec     $2d
                lda     $2d
                bne     LB7A9
                lda     #$0b
                jsr     LD670
                lda     #$0e
                jsr     LD670
                lda     #$00
                sta     $08
                sta     $2b
                ldx     $2f
                lda     LB7AA,x
                sta     $30
                sta     $32
                lda     LB7C5,x
                sta     $31
                sta     $33
                lda     LB7E0,x
                sta     $06bb
                sta     $06bc
                lda     $0615
                asl     A
                asl     A
                asl     A
                clc
                adc     $06bb
                tay
                lda     LC028,y
                sta     $06bb
                lda     $0617
                asl     A
                asl     A
                asl     A
                clc
                adc     $06bc
                tay
                lda     LC028,y
                sta     $06bc
                jsr     LB7FB
                ldx     #$00
                lda     $77,x
                beq     LB79D
                jsr     LA7C9
LB79D           ldx     #$01
                lda     $77,x
                beq     LB7A6
                jsr     LA7C9
LB7A6           jsr     LB81C
LB7A9           rts

LB7AA           .str    “011111111111111111111111111”
LB7C5           .str    “613147369369369369369369369”
LB7E0           .dd1    $00
                .dd1    $01
                .dd1    $02
                .dd1    $01
                .dd1    $03
                .dd1    $05
                .dd1    $02
                .dd1    $04
                .dd1    $06
                .dd1    $02
                .dd1    $04
                .dd1    $06
                .dd1    $02
                .dd1    $04
                .dd1    $06
                .dd1    $02
                .dd1    $04
                .dd1    $06
                .dd1    $02
                .dd1    $04
                .dd1    $06
                .dd1    $02
                .dd1    $04
                .dd1    $06
                .dd1    $02
                .dd1    $04
                .dd1    $06

LB7FB           lda     #$00
                sta     $06b5
                sta     $06b6
                sta     $06b7
                sta     $06b8
                ldy     #$00
                sty     $06a4
                jsr     L89B7
                ldy     #$01
                sty     $06a4
                ldy     #$00
                jsr     L89B7
                rts

LB81C           lda     $2f
                and     #$03
                bne     LB827
                lda     #$05
                clv
                bvc     LB83B

LB827           cmp     #$01
                bne     LB830
                lda     #$06
                clv
                bvc     LB83B

LB830           cmp     #$02
                bne     LB839
                lda     #$07
                clv
                bvc     LB83B

LB839           lda     #$08
LB83B           jsr     LE659
                rts

LB83F           lda     #$02
                sta     $3a
                lda     #$63
                sta     $39
                lda     #$88
                sta     $3d
                lda     #$12
                sta     $3e
                ldy     $2f
                lda     LB7AA,y
                sta     $30
                lda     LB7C5,y
                sta     $31
                lda     #$1a
                jsr     LE659
                lda     #$01
                sta     $35
                sta     $37
                lda     #$78
                sta     $41
                sta     $0670
                bne     LB89D

LB86F           lda     #$04
                sta     $3c
                lda     #$63
                sta     $3b
                lda     #$b8
                sta     $3f
                lda     #$12
                sta     $40
                ldy     $2f
                lda     LB7AA,y
                sta     $32
                lda     LB7C5,y
                sta     $33
                lda     #$1a
                jsr     LE659
                lda     #$01
                sta     $36
                sta     $37
                lda     #$78
                sta     $0672
                sta     $42
LB89D           ldy     LBA76,x
                lda     $0077,y
                bne     LB8AD
                lda     #$09
                jsr     LE659
                clv
                bvc     LB8B7

LB8AD           lda     $0035,y
                beq     LB8B7
                lda     #$09
                jsr     LE659
LB8B7           lda     #$0c
                jmp     LE659

LB8BC           lda     $35,x
                bne     LB8C1
                rts

LB8C1           lda     $35,x
                cmp     #$01
                bne     LB93C
                lda     $41,x
                cmp     #$78
                bne     LB8ED
                ldy     LBA76,x
                lda     $0077,y
                bne     LB8E4
                lda     #$09
                jsr     LE659
                lda     #$0b
                jsr     LD670
                lda     #$21
                clv
                bvc     LB8EA

LB8E4           jsr     LBCD3
                lda     LBA78,x
LB8EA           jsr     LD670
LB8ED           dec     $41,x
                bne     LB93C
                ldy     LBA76,x
                lda     $0077,y
                bne     LB902
                lda     #$03
                sta     $35,x
                lda     #$1e
                clv
                bvc     LB921

LB902           lda     $35,x
                cmp     $0035,y
                bcc     LB91B
                jsr     LBCD3
                lda     LBA7A,x
                jsr     LD670
                lda     #$02
                sta     $35,x
                lda     #$c8
                clv
                bvc     LB921

LB91B           lda     #$03
                sta     $35,x
                lda     #$1e
LB921           sta     $41,x
                lda     #$00
                sta     $068d,x
                sta     $068f,x
                sta     $0691,x
                sta     $0693,x
                sta     $0695,x
                sta     $0697,x
                lda     #$05
                jsr     LA26F
LB93C           lda     $35,x
                cmp     #$02
                bne     LB9A3
                lda     #$00
                sta     $1b
                sta     $1d
                lda     #$01
                sta     $1c
                jsr     LB53F
                lda     $0691,x
                clc
                adc     #$01
                cmp     #$0a
                bcc     LB95B
                lda     #$00
LB95B           sta     $0691,x
                lda     $068f,x
                adc     #$00
                cmp     #$0a
                bcc     LB969
                lda     #$00
LB969           sta     $068f,x
                lda     $068d,x
                adc     #$00
                cmp     #$0a
                bcc     LB977
                lda     #$00
LB977           sta     $068d,x
                jsr     LA2D0
                dec     $41,x
                bne     LB9A3
                lda     LBA7E,x
                jsr     LD670
                lda     #$03
                sta     $35,x
                lda     #$1e
                sta     $41,x
                lda     #$00
                sta     $068d,x
                sta     $068f,x
                sta     $0691,x
                sta     $0693,x
                sta     $0695,x
                sta     $0697,x
LB9A3           lda     $35,x
                cmp     #$03
                bne     LB9E7
                lda     $41,x
                cmp     #$1e
                bne     LB9CD
                ldy     LBA76,x
                lda     $0077,y
                bne     LB9C1
                lda     #$0b
                jsr     LD670
                lda     #$0d
                clv
                bvc     LB9C7

LB9C1           jsr     LBCD3
                lda     LBA7C,x
LB9C7           jsr     LD670
                clv
                bvc     LB9DA

LB9CD           lda     $41,x
                bne     LB9DA
                lda     $0f
                and     #$03
                bne     LB9DA
                jsr     LBAA9
LB9DA           lda     $41,x
                beq     LB9E7
                dec     $41,x
                bne     LB9E7
                lda     #$05
                jsr     LA26F
LB9E7           lda     $35,x
                cmp     #$04
                bne     LBA40
                ldy     LBA76,x
                lda     $0077,y
                bne     LBA13
                lda     $44
                cmp     #$02
                bne     LBA01
                jsr     LBA80
                clv
                bvc     LBA10

LBA01           lda     #$1e
                sta     $43
                lda     #$09
                jsr     LE659
                lda     #$00
                sta     $35
                sta     $36
LBA10           clv
                bvc     LBA40

LBA13           lda     $0035,y
                cmp     #$04
                bne     LBA38
                lda     $44
                cmp     #$02
                bne     LBA26
                jsr     LBA80
                clv
                bvc     LBA35

LBA26           lda     #$1e
                sta     $43
                lda     #$09
                jsr     LE659
                lda     #$00
                sta     $35
                sta     $36
LBA35           clv
                bvc     LBA40

LBA38           txa
                clc
                adc     $069f,x
                jsr     LD670
LBA40           lda     $35,x
                cmp     #$05
                bne     LBA75
                dec     $069d,x
                lda     $069d,x
                lsr     A
                lsr     A
                lsr     A
                and     #$01
                bne     LBA5D
                txa
                clc
                adc     #$11
                jsr     LD670
                clv
                bvc     LBA64

LBA5D           txa
                clc
                adc     #$14
                jsr     LD670
LBA64           lda     $069d,x
                bne     LBA75
                lda     #$00
                sta     $35,x
                lda     #$01
                sta     $069b,x
                jmp     LAD4E

LBA75           rts

LBA76           .dd1    $01
                .dd1    $00
LBA78           .dd1    $22
                .dd1    $23
LBA7A           .dd1    $24
                .dd1    $25
LBA7C           .dd1    $26
                .dd1    $27
LBA7E           .dd1    $55
                .dd1    $56

LBA80           lda     #$01
                sta     $06a5
                lda     #$00
                sta     $06b1
                sta     $06b2
                sta     $06b3
                lda     $06a7
                bne     LBA9A
                lda     #$10
                clv
                bvc     LBAA5

LBA9A           cmp     #$01
                bne     LBAA3
                lda     #$11
                clv
                bvc     LBAA5

LBAA3           lda     #$0f
LBAA5           jsr     LE659
                rts

LBAA9           txa
                asl     A
                tay
                lda     $0039,y
                sta     $1d
                lda     $003a,y
                sta     $1e
                ldy     #$00
                tya
LBAB9           ora     ($1d),y
                iny
                cpy     #$0a
                bcc     LBAB9
                cmp     #$00
                bne     LBB3A
                php
                sei
                lda     $6000
                lda     $7547
                lda     $60b0
                lda     $7541
                lda     $7543
                lda     $7555
                lda     $6090
                plp
                lda     $6505
                sta     $0100
                lda     #$f0
                sta     $0101
                sta     $0113
                lda     $6509
                sta     $0112
                ldy     #$00
LBAF2           lda     $6507
                sta     $0102,y
                iny
                lda     #$f0
                sta     $0102,y
                iny
                cpy     #$10
                bcc     LBAF2
                txa
                asl     A
                tax
                lda     #$00
                sta     $00
                lda     #$01
                sta     $01
                lda     $3d,x
                sta     $02
                lda     $3e,x
                sta     $03
                lda     #$0a
                jsr     LD633
                lda     $39,x
                clc
                adc     #$10
                sta     $39,x
                bcc     LBB26
                inc     $3a,x
LBB26           lda     $3d,x
                clc
                adc     #$80
                sta     $3d,x
                bcc     LBB31
                inc     $3e,x
LBB31           txa
                lsr     A
                tax
                jsr     LBB90
                clv
                bvc     LBB8A

LBB3A           lda     #$04
                sta     $35,x
                lda     #$2d
                sta     $0677,x
                lda     #$00
                sta     $0679,x
                lda     LBA76,x
                tay
                lda     $0077,y
                beq     LBB7F
                lda     $0035,y
                bne     LBB7F
                tya
                asl     A
                tay
                lda     $0030,y
                cmp     #$30
                bne     LBB73
                lda     $0031,y
                cmp     #$35
                bcs     LBB73
                lda     #$04
                sta     $35,x
                lda     #$4c
                sta     $069f,x
                jmp     LBB8A

LBB73           jsr     LBCD3
                lda     #$05
                sta     $35,x
                lda     #$7d
                sta     $069d,x
LBB7F           lda     $35,x
                cmp     #$04
                bne     LBB8A
                lda     #$4c
                sta     $069f,x
LBB8A           lda     #$1b
                jsr     LE659
                rts

LBB90           lda     $0697,x
                clc
                adc     #$01
                cmp     #$0a
                bcc     LBB9C
                lda     #$00
LBB9C           sta     $0697,x
                sta     $1c
                lda     $0695,x
                adc     #$00
                cmp     #$0a
                bcc     LBBAC
                lda     #$00
LBBAC           sta     $0695,x
                sta     $1b
                lda     #$00
                sta     $1d
                jsr     LB53F
                lda     #$19
                jsr     LE659
                sed
                lda     $0691,x
                clc
                adc     $0697,x
                cmp     #$0a
                bcc     LBBCC
                and     #$0f
                sec
LBBCC           sta     $0691,x
                lda     $068f,x
                adc     $0695,x
                cmp     #$0a
                bcc     LBBDC
                and     #$0f
                sec
LBBDC           sta     $068f,x
                lda     $068d,x
                adc     #$00
                cmp     #$0a
                bcc     LBBEB
                and     #$0f
                sec
LBBEB           sta     $068d,x
                cld
                jmp     LA2D0

LBBF2           lda     $43
                cmp     #$0a
                bcc     LBBFD
                dec     $43
                clv
                bvc     LBC15

LBBFD           ldy     $2e
                jsr     L8952
                lda     $11
                bne     LBC15
                dec     $2e
                lda     $2e
                cmp     #$00
                bne     LBC15
                lda     #$00
                sta     $43
                jsr     LAB34
LBC15           rts

LBC16           lda     #$20
                sta     $ad
                lda     #$1e
                sta     $ae
                ldy     #$00
                lda     $08bc
                and     #$e0
                cmp     #$e0
                bne     LBC36
LBC29           lda     LBC7A,y
                sta     ($ad),y
                iny
                cpy     #$14
                bcc     LBC29
                clv
                bvc     LBC6B

LBC36           lda     LBC6C,y
                sta     ($ad),y
                iny
                cpy     #$0e
                bcc     LBC36
                iny
                iny
                lda     $0618
                sta     ($ad),y
                iny
                lda     #$a0
                sta     ($ad),y
                iny
                txa
                pha
                lda     a:$00c0
                and     #$03
                beq     LBC69
                asl     A
                asl     A
                adc     a:$00c3
                adc     a:$00c4
                tax
                lda     LBC8E,x
                sta     ($ad),y
                iny
                lda     #$a0
                sta     ($ad),y
LBC69           pla
                tax
LBC6B           rts

LBC6C           .dd1    $43
                .dd1    $a0
                .dd1    $52
                .dd1    $a0
                .dd1    $45
                .dd1    $a0
                .dd1    $44
                .dd1    $a0
                .dd1    $49
                .dd1    $a0
                .dd1    $54
                .dd1    $a0
                .dd1    $53
                .dd1    $a0
LBC7A           .dd1    $46
                .dd1    $a0
                .dd1    $52
                .dd1    $a0
                .dd1    $45
                .dd1    $a0
                .dd1    $45
                .dd1    $a0
                .dd1    $20
                .dd1    $a0
                .dd1    $20
                .dd1    $a0
                .dd1    $50
                .dd1    $a0
                .dd1    $4c
                .dd1    $a0
                .dd1    $41
                .dd1    $a0
                .dd1    $59
                .dd1    $a0
LBC8E           .str    “     ”
                .dd1    $1a
                .dd1    $20
                .dd1    $20
                .dd1    $20
                .dd1    $19
                .dd1    $1b
                .dd1    $20
                .dd1    $20
                .dd1    $18
                .dd1    $1d
                .dd1    $1c

LBC9E           lda     $069b,x
                bne     LBCA4
                rts

LBCA4           lda     LBA76,x
                tay
                lda     $0035,y
                beq     LBCB0
                jmp     LBCC0

LBCB0           lda     $0077,y
                bne     LBCBF
                txa
                clc
                adc     #$18
                jsr     LD670
                jmp     LBCC0

LBCBF           rts

LBCC0           lda     #$00
                sta     $069b,x
                sta     $95,x
                sta     $93,x
                lda     #$04
                sta     $35,x
                lda     #$18
                sta     $069f,x
                rts

LBCD3           stx     $05c0
                txa
                asl     A
                asl     A
                asl     A
                adc     $05c0
                adc     $05c0
                tax
                ldy     #$00
LBCE3           lda     LBD24,x
                sta     $02
                inx
                lda     LBD24,x
                sta     $03
                inx
                lda     #$0a
                sta     $00
                lda     #$bd
                sta     $01
                lda     #$50
                sta     $05
                lda     #$0f
                jsr     LD5CC
                iny
                tya
                cmp     #$05
                bne     LBCE3
                ldx     $05c0
                rts

                .fill   26,$00
LBD24           .dd1    $00
                .dd1    $10
                .dd1    $80
                .dd1    $10
                .dd1    $00
                .dd1    $11
                .dd1    $80
                .dd1    $11
                .dd1    $00
                .dd1    $12
                .dd1    $36
                .dd1    $10
                .dd1    $b6
                .dd1    $10
                .dd1    $36
                .dd1    $11
                .dd1    $b6
                .dd1    $11
                .dd1    $36
                .dd1    $12

LBD38           lda     $06b1
                bne     LBD6D
                lda     $29
                ora     $2a
                and     #$01
                beq     LBD6D
                inc     $06b3
                lda     $06b3
                cmp     #$02
                bcc     LBD6D
                lda     #$01
                sta     $06b1
                sta     $06b2
                lda     #$00
                sta     $06c0
                sta     $06c1
                lda     $0f
                and     #$03
                bne     LBD6D
                lda     #$01
                sta     $06c0
                sta     $06c1
LBD6D           inc     $06a6
                lda     $06a6
                cmp     #$05
                bcs     LBD78
                rts

LBD78           lda     #$00
                sta     $06a6
                lda     $06a5
                bne     LBD83
                rts

LBD83           lda     #$00
                sta     $06bf
                lda     #$00
                sta     $06a4
                lda     $77
                bne     LBD94
                jmp     LBE3B

LBD94           php
                sei
                lda     $6000
                lda     $7545
                lda     $60b0
                lda     $7543
                lda     $7543
                lda     $7543
                lda     $7541
                lda     $7540
                lda     $7552
                lda     $60b0
                plp
                ldy     $06a5
                lda     $06a7
                bne     LBDC3
                lda     $7de0,y
                clv
                bvc     LBDD0

LBDC3           cmp     #$01
                bne     LBDCD
                lda     $7e5c,y
                clv
                bvc     LBDD0

LBDCD           lda     $7d1d,y
LBDD0           sta     $064d
                lda     $06b1
                cmp     #$01
                bne     LBDFE
                lda     $064d
                cmp     #$0b
                bne     LBDE9
                lda     #$02
                sta     $06b1
                clv
                bvc     LBDFE

LBDE9           cmp     #$1d
                bne     LBDF5
                lda     #$02
                sta     $06b1
                clv
                bvc     LBDFE

LBDF5           cmp     #$29
                bne     LBDFE
                lda     #$02
                sta     $06b1
LBDFE           lda     $06b1
                cmp     #$02
                bcc     LBE34
                lda     $06c0
                bne     LBE1F
                ldy     $06b1
                cpy     #$0e
                bne     LBE16
                lda     #$01
                sta     $06bf
LBE16           lda     $7f6c,y
                inc     $06b1
                clv
                bvc     LBE31

LBE1F           ldy     $06b1
                cpy     #$17
                bne     LBE2B
                lda     #$01
                sta     $06bf
LBE2B           lda     $7f54,y
                inc     $06b1
LBE31           clv
                bvc     LBE37

LBE34           lda     $064d
LBE37           tay
                jsr     L89B7
LBE3B           lda     #$01
                sta     $06a4
                lda     $78
                bne     LBE47
                jmp     LBEEB

LBE47           php
                sei
                lda     $6000
                lda     $7549
                lda     $6080
                lda     $7540
                lda     $755e
                lda     $6090
                plp
                ldy     $06a5
                lda     $06a7
                bne     LBE6A
                lda     $7de0,y
                clv
                bvc     LBE80

LBE6A           cmp     #$01
                bne     LBE74
                lda     $7ed8,y
                clv
                bvc     LBE80

LBE74           tya
                cmp     #$ac
                bcc     LBE7C
                clc
                adc     #$0c
LBE7C           tay
                lda     $7d1d,y
LBE80           sta     $064d
                lda     $06b2
                cmp     #$01
                bne     LBEAE
                lda     $064d
                cmp     #$0b
                bne     LBE96
                lda     #$02
                sta     $06b2
LBE96           lda     $064d
                cmp     #$1d
                bne     LBEA2
                lda     #$02
                sta     $06b2
LBEA2           lda     $064d
                cmp     #$29
                bne     LBEAE
                lda     #$02
                sta     $06b2
LBEAE           lda     $06b2
                cmp     #$02
                bcc     LBEE4
                lda     $06c1
                bne     LBECF
                ldy     $06b2
                cpy     #$0e
                bne     LBEC6
                lda     #$01
                sta     $06bf
LBEC6           lda     $7f7c,y
                inc     $06b2
                clv
                bvc     LBEE1

LBECF           ldy     $06b2
                cpy     #$17
                bne     LBEDB
                lda     #$01
                sta     $06bf
LBEDB           lda     $7f8c,y
                inc     $06b2
LBEE1           clv
                bvc     LBEE7

LBEE4           lda     $064d
LBEE7           tay
                jsr     L89B7
LBEEB           lda     $06bf
                bne     LBF18
                inc     $06a5
                lda     $06a7
                bne     LBF00
                lda     $06a5
                cmp     #$7c
                clv
                bvc     LBF11

LBF00           cmp     #$01
                bne     LBF0C
                lda     $06a5
                cmp     #$7c
                clv
                bvc     LBF11

LBF0C           lda     $06a5
                cmp     #$b6
LBF11           bcc     LBF18
                lda     #$01
                sta     $06bf
LBF18           lda     $06bf
                beq     LBF40
                lda     #$00
                sta     $06a5
                lda     #$1e
                sta     $43
                lda     #$00
                jsr     LE659
                lda     #$00
                sta     $35
                sta     $36
                inc     $06a7
                lda     $06a7
                cmp     #$03
                bcc     LBF40
                lda     #$00
                sta     $06a7
LBF40           rts

LBF41           lda     $069b,x
                beq     LBF47
                rts

LBF47           lda     $08
                bne     LBF87
                lda     $77,x
                beq     LBF87
                lda     $35,x
                bne     LBF87
                lda     $0f
                and     #$7f
                bne     LBF87
                lda     $06b5,x
                bne     LBF87
                inc     $06b7,x
                lda     $06b7,x
                cmp     $06bb,x
                bcc     LBF87
                txa
                asl     A
                tay
                lda     $0030,y
                cmp     #$30
                bne     LBF87
                lda     $0031,y
                cmp     #$32
                bcc     LBF87
                lda     #$01
                sta     $06b5,x
                lda     #$00
                sta     $06b9,x
                sta     $06bd,x
LBF87           rts

LBF88           lda     $06b5,x
                bne     LBF8E
                rts

LBF8E           inc     $06bd,x
                lda     $06bd,x
                cmp     #$07
                bcs     LBF99
                rts

LBF99           lda     #$00
                sta     $06bd,x
                lda     $06b9,x
                cmp     #$44
                beq     LBFF4
                cpx     #$00
                bne     LBFAE
                lda     #$00
                clv
                bvc     LBFB0

LBFAE           lda     #$01
LBFB0           sta     $06a4
                inc     $06b9,x
                lda     $06b9,x
                tay
                lda     LC0A8,y
                tay
                jsr     L89B7
                lda     $06b9,x
                cmp     #$63
                bne     LBFD2
                lda     #$00
                sta     $06b5,x
                lda     #$f0
                sta     $06bb,x
LBFD2           lda     $06b9,x
                cmp     #$8b
                bne     LBFE3
                lda     #$00
                sta     $06b5,x
                lda     #$f0
                sta     $06bb,x
LBFE3           lda     $06b9,x
                cmp     #$b3
                bne     LBFF4
                lda     #$00
                sta     $06b5,x
                lda     #$f0
                sta     $06bb,x
LBFF4           lda     $77,x
                bne     LC017
                cpx     #$00
                bne     LC00B
                lda     $06b9,x
                cmp     #$64
                bcs     LC008
                lda     #$64
                sta     $06b9,x
LC008           clv
                bvc     LC017

LC00B           lda     $06b9,x
                cmp     #$8c
                bcs     LC017
                lda     #$8c
                sta     $06b9,x
LC017           lda     $35,x
                beq     LC027
                lda     $06b9,x
                cmp     #$46
                bcs     LC027
                lda     #$46
                sta     $06b9,x
LC027           rts

LC028           .dd1    $2f
                .dd1    $7c
                .dd1    $9b
                .str    ↑“+JYx”
                .dd1    $00
                .dd1    $24
                .dd1    $60
                .dd1    $78
                .dd1    $84
                .dd1    $9c
                .dd1    $a8
                .dd1    $c0
                .dd1    $00
                .str    “!Xny”
                .dd1    $8f
                .dd1    $9a
                .dd1    $b0
                .dd1    $00
                .dd1    $1a
                .str    “DU^ow”
                .dd1    $88
                .dd1    $00
                .dd1    $12
                .str    “0<BNT`”
                .dd1    $00
                .dd1    $16
                .str    “*26>BJ”
                .dd1    $00
                .dd1    $13
                .str    “"(+14:”
                .dd1    $00
                .dd1    $13
                .str    “"(+14:”
                .dd1    $00
                .dd1    $12
                .dd1    $1e
                .str    “#&+-2”
                .dd1    $00
                .dd1    $12
                .dd1    $1e
                .str    “#&+-2”
                .dd1    $00
                .dd1    $10
                .dd1    $1a
                .dd1    $1e
                .str    “ $&*”
                .dd1    $00
                .dd1    $10
                .dd1    $1a
                .dd1    $1e
                .str    “ $&*”
                .dd1    $00
                .dd1    $0f
                .dd1    $16
                .dd1    $19
                .dd1    $1b
                .dd1    $1e
                .dd1    $1f
                .dd1    $22
                .dd1    $00
                .dd1    $0f
                .dd1    $16
                .dd1    $19
                .dd1    $1b
                .dd1    $1e
                .dd1    $1f
                .dd1    $22
                .dd1    $00
                .dd1    $0f
                .dd1    $16
                .dd1    $19
                .dd1    $1b
                .dd1    $1e
                .dd1    $1f
                .dd1    $22
                .dd1    $00
                .dd1    $0f
                .dd1    $16
                .dd1    $19
                .dd1    $1b
                .dd1    $1e
                .dd1    $1f
                .dd1    $22
                .dd1    $00
LC0A8           .dd1    $00
                .dd1    $01
                .dd1    $02
                .dd1    $03
                .dd1    $04
                .dd1    $05
                .dd1    $15
                .dd1    $14
                .dd1    $0b
                .dd1    $0e
                .dd1    $0b
                .str    “))<)))<))))EE=<=E=E=E=E)))<)))<))EFFFFFFFE=E=E=E=E=E=EFFFFF)”
                .dd1    $11
                .dd1    $10
                .dd1    $13
                .dd1    $10
                .dd1    $13
                .dd1    $10
                .dd1    $13
                .dd1    $10
                .dd1    $13
                .dd1    $10
                .dd1    $13
                .dd1    $10
                .dd1    $11
                .dd1    $0b
                .dd1    $14
                .dd1    $15
                .dd1    $05
                .dd1    $04
                .dd1    $03
                .dd1    $02
                .dd1    $01
                .fill   8,$00
                .str    “))GGHIghijikllmonoponoponopqqrqstu”
                .dd1    $05
                .dd1    $04
                .dd1    $03
                .dd1    $02
                .dd1    $01
                .dd1    $00
                .str    “))GGHIghijikllmonoponoponopqqrqvwx”
                .dd1    $05
                .dd1    $04
                .dd1    $03
                .dd1    $02
                .dd1    $01
                .dd1    $00

LC15C           ldx     #$00
                lda     $08
                beq     LC1C9
                cmp     #$fc
                beq     LC1D5
                cmp     #$fb
                beq     LC17A
                cmp     #$ef
                beq     LC17A
                cmp     #$ee
                beq     LC17A
                cmp     #$f0
                bne     LC179
                jmp     LC3E5

LC179           rts

LC17A           jsr     LD552
                lda     $067d
                beq     LC196
                lda     $0f
                and     #$3f
                bne     LC193
                dec     $067d
                lda     $067d
                bne     LC193
                jmp     LC1BA

LC193           clv
                bvc     LC1AB

LC196           lda     $14
                cmp     #$04
                bne     LC1AB
                lda     $13
                cmp     #$20
                beq     LC1A8
                jmp     LC1AB

                .dd1    $b8
                .dd1    $50
                .dd1    $03

LC1A8           jmp     LC1BA

LC1AB           jsr     LC228
                cmp     #$00
                beq     LC1B9
                lda     #$00
                sta     $067d
                beq     LC1BA

LC1B9           rts

LC1BA           lda     $08
                cmp     #$fb
                bne     LC1C6
                jmp     LA88F

                .dd1    $b8
                .dd1    $50
                .dd1    $03

LC1C6           jmp     LA864

LC1C9           lda     $0619
                cmp     #$03
                bcc     LC227
                inx
                lda     $77,x
                beq     LC227
LC1D5           jsr     LD552
                jsr     LC228
                cmp     #$00
                bne     LC1E8
                lda     $0f
                bne     LC1FD
                dec     $0681
                bne     LC1FD
LC1E8           lda     #$00
                sta     $77
                sta     $78
                sta     $0677
                sta     $0678
                sta     $0679
                sta     $067a
                jmp     LCA8C

LC1FD           ldy     #$00
                lda     $0f
                and     #$07
                bne     LC213
                lda     $0630
                sec
                sbc     $89,x
                beq     LC213
                ldy     #$04
                bcs     LC213
                ldy     #$08
LC213           lda     $0f
                and     #$07
                bne     LC225
                lda     $0631
                sec
                sbc     $8f,x
                beq     LC225
                tya
                ora     #$01
                tay
LC225           sty     $29,x
LC227           rts

LC228           lda     $066f
                beq     LC235
                dec     $066f
                lda     #$00
                clv
                bvc     LC246

LC235           lda     $27
                and     #$08
                beq     LC246
                lda     $28
                and     #$04
                beq     LC246
                lda     #$28
                sta     $066f
LC246           rts

LC247           ldx     #$00
                lda     $08
                cmp     #$00
                bne     LC251
                ldx     #$01
LC251           lda     $08
                cmp     #$f7
                bne     LC259
                ldx     #$01
LC259           cpx     #$01
                beq     LC260
                jmp     LC2EA

LC260           lda     $0f
                and     #$7f
                bne     LC2A5
                ldx     #$00
LC268           lda     $77,x
                bne     LC2A0
                lda     $4e,x
                bne     LC2A0
                stx     $1b
                lda     #$01
                sec
                sbc     $064b
                sta     $064b
                bne     LC298
                lda     a:$00c1
                bne     LC28D
                clc
                lda     #$40
                adc     $1b
                jsr     LD670
                clv
                bvc     LC295

LC28D           clc
                lda     #$44
                adc     $1b
                jsr     LD670
LC295           clv
                bvc     LC2A0

LC298           clc
                lda     #$42
                adc     $1b
                jsr     LD670
LC2A0           inx
                cpx     #$02
                bcc     LC268
LC2A5           ldx     #$00
LC2A7           lda     $0663,x
                bmi     LC2D9
                jsr     LE7E4
                lda     $0663,x
                bpl     LC2D9
                jsr     LAFF4
                lda     $77
                ora     $78
                bne     LC2D9
                lda     $4e
                ora     $4f
                bne     LC2D9
                ldy     LBA76,x
                lda     $0663,y
                bpl     LC2D9
                lda     #$00
                sta     $066d
                sta     a:$00c2
                sta     a:$00c3
                jmp     LA5AD

LC2D9           inx
                cpx     #$02
                bcc     LC2A7
                jsr     LC2EB
                lda     $4e
                ora     $4f
                beq     LC2EA
                jsr     LA4E0
LC2EA           rts

LC2EB           ldx     #$00
LC2ED           lda     $77,x
                bne     LC30A
                lda     $0663,x
                bpl     LC30A
                lda     $4e,x
                cmp     #$0a
                bcs     LC30A
                lda     a:$00c1
                beq     LC30A
                lda     $29,x
                and     #$01
                beq     LC30A
                jsr     LC310
LC30A           inx
                cpx     #$02
                bcc     LC2ED
                rts

LC310           lda     #$16
                jsr     LE659
                lda     $0618
                sec
                sbc     LCB3E
                cmp     #$30
                bcs     LC325
                lda     #$14
                jmp     LE659

LC325           sta     $0618
                sei
                lda     a:$00c1
                sec
                sbc     LCB3E
                sta     a:$00c1
                cli
                jsr     LBC16
                lda     #$00
                sta     $0b
                sta     $0619
                lda     $77
                beq     LC34D
                lda     $78
                beq     LC34D
                lda     #$01
                sta     $0b
                sta     $0619
LC34D           stx     $1c
                lda     #$48
                clc
                adc     $1c
                jsr     LD670
                jsr     LBCD3
                lda     $4e,x
                bne     LC382
                txa
                eor     #$01
                tay
                lda     $002f,y
                cmp     #$06
                bcc     LC36D
                lda     #$02
                bne     LC377

LC36D           cmp     #$03
                bcc     LC375
                lda     #$01
                bne     LC377

LC375           lda     #$00
LC377           sta     $75,x
                jsr     LAC1B
                jsr     LAFF4
                clv
                bvc     LC390

LC382           lda     #$03
                sta     $75,x
                lda     #$00
                sta     $4e,x
                jsr     LAD62
                jsr     LAFF4
LC390           rts

                .dd1    $a5
                .dd1    $14
                .dd1    $c9
                .dd1    $01
                .dd1    $90
                .dd1    $4d
                .dd1    $ad
                .dd1    $45
                .dd1    $06
                .dd1    $c9
                .dd1    $14
                .dd1    $d0
                .dd1    $06
                .dd1    $20
                .dd1    $7c
                .dd1    $cc
                .dd1    $20
                .dd1    $50
                .dd1    $cd
                .dd1    $ee
                .dd1    $44
                .dd1    $06
                .dd1    $ad
                .dd1    $44
                .dd1    $06
                .dd1    $c9
                .dd1    $08
                .dd1    $90
                .dd1    $36
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $44
                .dd1    $06
                .dd1    $ad
                .dd1    $45
                .dd1    $06
                .dd1    $c9
                .dd1    $14
                .dd1    $f0
                .dd1    $2a
                .dd1    $ad
                .dd1    $45
                .dd1    $06
                .dd1    $0a
                .dd1    $a8
                .dd1    $b9
                .dd1    $9e
                .dd1    $cf
                .dd1    $85
                .dd1    $47
                .dd1    $b9
                .dd1    $9f
                .dd1    $cf
                .dd1    $85
                .dd1    $48
                .dd1    $a0
                .dd1    $00
                .dd1    $b1
                .dd1    $47
                .dd1    $99
                .dd1    $00
                .dd1    $20
                .dd1    $c8
                .dd1    $c0
                .dd1    $8f
                .dd1    $90
                .dd1    $f6
                .dd1    $ee
                .dd1    $45
                .dd1    $06
                .dd1    $ad
                .dd1    $45
                .dd1    $06
                .dd1    $c9
                .dd1    $0a
                .dd1    $d0
                .dd1    $05
                .dd1    $a9
                .dd1    $14
                .dd1    $8d
                .dd1    $45
                .dd1    $06
                .dd1    $60

LC3E5           jsr     LD552
                lda     $08
                cmp     #$f0
                beq     LC3EF
                rts

LC3EF           jsr     LC228
                cmp     #$00
                beq     LC3FB
                lda     #$3b
                sta     $067f
LC3FB           dec     $067e
                lda     $067e
                cmp     #$00
                beq     LC408
                jmp     LC453

LC408           ldx     #$00
                lda     #$1d
                sta     $067e
                inc     $067f
                ldy     $067f
                cpy     #$27
                bcc     LC41C
                jmp     LC436

LC41C           ldy     $067f
                lda     LC471,y
                bne     LC427
                jmp     LC453

LC427           jsr     L9DFA
                jsr     L9EC0
                ldy     $067f
                lda     LC471,y
                jsr     LC4E9
LC436           ldy     $067f
                lda     LC471,y
                bne     LC441
                jmp     LC453

LC441           ldy     $067f
                lda     LC471,y
                jsr     LC528
                ldy     $067f
                lda     LC471,y
                jsr     LC543
LC453           ldy     $067f
                lda     LC4AD,y
                cmp     #$00
                beq     LC460
                jsr     LD670
LC460           lda     $067f
                cmp     #$3b
                bcc     LC470
                lda     #$00
                sta     $77
                sta     $78
                jsr     LA5AD
LC470           rts

LC471           .dd1    $00
                .dd1    $00
                .dd1    $01
                .dd1    $00
                .dd1    $00
                .dd1    $00
                .dd1    $01
                .dd1    $02
                .dd1    $00
                .dd1    $00
                .dd1    $02
                .dd1    $00
                .dd1    $01
                .dd1    $02
                .dd1    $00
                .dd1    $00
                .dd1    $00
                .dd1    $00
                .dd1    $01
                .dd1    $02
                .dd1    $00
                .dd1    $00
                .dd1    $04
                .dd1    $02
                .dd1    $04
                .dd1    $02
                .dd1    $04
                .dd1    $02
                .dd1    $04
                .dd1    $02
                .dd1    $04
                .fill   7,$02
                .fill   6,$00
                .dd1    $10
                .fill   5,$00
                .dd1    $20
                .fill   9,$00
LC4AD           .str    “,,,,,,-------.........////////112228888833333344445555555555”

LC4E9           cmp     #$08
                bne     LC4EF
                dec     $89
LC4EF           cmp     #$04
                bne     LC4FC
                inc     $89
                jsr     L9F2A
                bcs     LC4FC
                dec     $89
LC4FC           cmp     #$02
                bne     LC509
                inc     $87
                jsr     L9F2A
                bcs     LC509
                dec     $87
LC509           cmp     #$01
                bne     LC521
                lda     $8f
                sta     $1b
                clc
                adc     #$01
                and     #$03
                sta     $8f
                jsr     L9F2A
                bcs     LC521
                lda     $1b
                sta     $8f
LC521           jsr     L9EE8
                jsr     L9E8F
                rts

LC528           cmp     #$10
                bne     LC542
                lda     #$90
                sta     $1f
                lda     #$03
                sta     $20
                ldy     #$03
                lda     #$08
LC538           sta     ($1f),y
                iny
                cpy     #$0d
                bcc     LC538
                jsr     LA3B3
LC542           rts

LC543           cmp     #$20
                bne     LC560
                lda     #$19
                sta     $93
                lda     #$00
                sta     $95
                ldx     #$00
                jsr     LA02E
                lda     #$01
                sta     $95
                ldx     #$00
                jsr     LA02E
                jsr     LA02E
LC560           jsr     LC66B
                rts

LC564           lda     $08
                cmp     #$ec
                beq     LC56B
                rts

LC56B           lda     $0f
                and     #$1f
                bne     LC586
                lda     #$01
                sec
                sbc     $0650
                sta     $0650
                bne     LC581
                lda     #$0b
                clv
                bvc     LC583

LC581           lda     #$37
LC583           jsr     LD670
LC586           lda     $29
                ora     $2a
                and     #$01
                beq     LC5AF
                lda     $0655
                bne     LC5AC
                inc     $0656
                lda     $0656
                cmp     #$03
                bcc     LC5A7
                lda     #$01
                sta     $067e
                lda     #$24
                sta     $067f
LC5A7           lda     #$01
                sta     $0655
LC5AC           clv
                bvc     LC5B4

LC5AF           lda     #$00
                sta     $0655
LC5B4           dec     $067e
                lda     $067e
                cmp     #$00
                beq     LC5C1
                jmp     LC60E

LC5C1           ldx     #$00
                lda     #$1d
                sta     $067e
                inc     $067f
                ldy     $067f
                cpy     #$15
                bcc     LC5D5
                jmp     LC5EF

LC5D5           ldy     $067f
                lda     LC61E,y
                bne     LC5E0
                jmp     LC60E

LC5E0           jsr     L9DFA
                jsr     L9EC0
                ldy     $067f
                lda     LC61E,y
                jsr     LC4E9
LC5EF           ldy     $067f
                lda     LC61E,y
                jsr     LC528
                ldy     $067f
                lda     LC61E,y
                jsr     LC543
                ldy     $067f
                lda     LC645,y
                cmp     #$00
                beq     LC60E
                jsr     LD670
LC60E           lda     $067f
                cmp     #$25
                bcc     LC61D
                lda     $064f
                sta     $0b
                jsr     LA945
LC61D           rts

LC61E           .dd1    $00
                .dd1    $00
                .dd1    $00
                .dd1    $04
                .dd1    $00
                .dd1    $02
                .dd1    $00
                .dd1    $01
                .dd1    $00
                .dd1    $02
                .dd1    $00
                .dd1    $04
                .dd1    $02
                .dd1    $00
                .dd1    $04
                .dd1    $02
                .dd1    $00
                .dd1    $02
                .dd1    $02
                .dd1    $00
                .dd1    $02
                .dd1    $00
                .dd1    $00
                .dd1    $00
                .dd1    $00
                .dd1    $10
                .fill   5,$00
                .dd1    $20
                .fill   7,$00
LC645           .str    “NNNNNNNNNNNNNNNNNNNNN33333444455555555”

LC66B           lda     #$00
                sta     $1b
                lda     #$02
                sta     $1c
                ldy     #$60
                ldx     #$00
LC677           lda     #$f1
                sta     ($1b),y
                tya
                clc
                adc     #$10
                tay
                bcc     LC684
                inc     $1c
LC684           inx
                cpx     #$14
                bcc     LC677
                ldx     #$00
                jsr     LA43A
                rts

                .dd1    $a9
                .dd1    $b0
                .dd1    $85
                .dd1    $05
                .dd1    $a9
                .dd1    $5d
                .dd1    $20
                .dd1    $70
                .dd1    $d6
                .dd1    $a9
                .dd1    $10
                .dd1    $85
                .dd1    $1b
                .dd1    $a9
                .dd1    $11
                .dd1    $85
                .dd1    $1c
                .dd1    $a2
                .dd1    $00
                .dd1    $bd
                .dd1    $aa
                .dd1    $08
                .dd1    $85
                .dd1    $1e
                .dd1    $bd
                .dd1    $ab
                .dd1    $08
                .dd1    $85
                .dd1    $1f
                .dd1    $a0
                .dd1    $02
                .dd1    $20
                .dd1    $58
                .dd1    $c8
                .dd1    $a9
                .dd1    $01
                .dd1    $20
                .dd1    $a1
                .dd1    $c8
                .dd1    $a5
                .dd1    $1b
                .dd1    $18
                .dd1    $69
                .dd1    $80
                .dd1    $85
                .dd1    $1b
                .dd1    $a5
                .dd1    $1c
                .dd1    $69
                .dd1    $00
                .dd1    $85
                .dd1    $1c
                .dd1    $e8
                .dd1    $e8
                .dd1    $e0
                .dd1    $0e
                .dd1    $90
                .dd1    $d9
                .dd1    $a9
                .dd1    $90
                .dd1    $85
                .dd1    $1b
                .dd1    $a9
                .dd1    $14
                .dd1    $85
                .dd1    $1c
                .dd1    $a2
                .dd1    $14
                .dd1    $bd
                .dd1    $aa
                .dd1    $08
                .dd1    $85
                .dd1    $1f
                .dd1    $bd
                .dd1    $ab
                .dd1    $08
                .dd1    $85
                .dd1    $1e
                .dd1    $bd
                .dd1    $ac
                .dd1    $08
                .dd1    $85
                .dd1    $1d
                .dd1    $a0
                .dd1    $03
                .dd1    $20
                .dd1    $58
                .dd1    $c8
                .dd1    $a9
                .dd1    $00
                .dd1    $20
                .dd1    $a1
                .dd1    $c8
                .dd1    $a5
                .dd1    $1b
                .dd1    $18
                .dd1    $69
                .dd1    $80
                .dd1    $85
                .dd1    $1b
                .dd1    $a5
                .dd1    $1c
                .dd1    $69
                .dd1    $00
                .dd1    $85
                .dd1    $1c
                .str    ↑“hhh`”
                .dd1    $1d
                .dd1    $90
                .dd1    $d3
                .dd1    $a9
                .dd1    $10
                .dd1    $85
                .dd1    $1b
                .dd1    $a9
                .dd1    $16
                .dd1    $85
                .dd1    $1c
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $e0
                .dd1    $06
                .dd1    $8d
                .dd1    $e1
                .dd1    $06
                .dd1    $a2
                .dd1    $06
                .dd1    $ad
                .dd1    $e0
                .dd1    $06
                .dd1    $18
                .dd1    $7d
                .dd1    $aa
                .dd1    $08
                .dd1    $8d
                .dd1    $e0
                .dd1    $06
                .dd1    $ad
                .dd1    $e1
                .dd1    $06
                .dd1    $7d
                .dd1    $ab
                .dd1    $08
                .dd1    $8d
                .dd1    $e1
                .dd1    $06
                .dd1    $90
                .dd1    $0a
                .dd1    $a9
                .dd1    $ff
                .dd1    $8d
                .dd1    $e1
                .dd1    $06
                .dd1    $8d
                .dd1    $e0
                .dd1    $06
                .dd1    $d0
                .dd1    $06
                .dd1    $e8
                .dd1    $e8
                .dd1    $e0
                .dd1    $0e
                .dd1    $90
                .dd1    $db
                .dd1    $ad
                .dd1    $e0
                .dd1    $06
                .dd1    $0d
                .dd1    $e1
                .dd1    $06
                .dd1    $d0
                .dd1    $05
                .dd1    $a9
                .dd1    $01
                .dd1    $8d
                .dd1    $e0
                .dd1    $06
                .dd1    $20
                .dd1    $79
                .dd1    $c7
                .dd1    $a9
                .dd1    $2a
                .dd1    $85
                .dd1    $1b
                .dd1    $a9
                .dd1    $11
                .dd1    $85
                .dd1    $1c
                .dd1    $a2
                .dd1    $1e
                .dd1    $bd
                .dd1    $aa
                .dd1    $08
                .dd1    $85
                .dd1    $1e
                .dd1    $bd
                .dd1    $ab
                .dd1    $08
                .dd1    $85
                .dd1    $1f
                .dd1    $a0
                .dd1    $02
                .dd1    $20
                .dd1    $58
                .dd1    $c8
                .dd1    $a9
                .dd1    $01
                .dd1    $20
                .dd1    $a1
                .dd1    $c8
                .dd1    $a5
                .dd1    $1b
                .dd1    $18
                .dd1    $69
                .dd1    $80
                .dd1    $85
                .dd1    $1b
                .dd1    $a5
                .dd1    $1c
                .dd1    $69
                .dd1    $00
                .dd1    $85
                .dd1    $1c
                .dd1    $e8
                .dd1    $e8
                .dd1    $e0
                .dd1    $50
                .dd1    $90
                .dd1    $d9
                .dd1    $60
                .dd1    $ad
                .dd1    $c6
                .dd1    $08
                .dd1    $0a
                .dd1    $8d
                .dd1    $dc
                .dd1    $06
                .dd1    $ad
                .dd1    $c5
                .dd1    $08
                .dd1    $2a
                .dd1    $8d
                .dd1    $dd
                .dd1    $06
                .dd1    $ad
                .dd1    $c4
                .dd1    $08
                .dd1    $2a
                .dd1    $8d
                .dd1    $de
                .dd1    $06
                .dd1    $a9
                .dd1    $00
                .dd1    $2a
                .dd1    $8d
                .dd1    $df
                .dd1    $06
                .dd1    $ad
                .dd1    $dc
                .dd1    $06
                .dd1    $18
                .dd1    $6d
                .dd1    $c3
                .dd1    $08
                .dd1    $8d
                .dd1    $dc
                .dd1    $06
                .dd1    $ad
                .dd1    $dd
                .dd1    $06
                .dd1    $6d
                .dd1    $c2
                .dd1    $08
                .dd1    $8d
                .dd1    $dd
                .dd1    $06
                .dd1    $ad
                .dd1    $de
                .dd1    $06
                .dd1    $6d
                .dd1    $c1
                .dd1    $08
                .dd1    $8d
                .dd1    $de
                .dd1    $06
                .dd1    $ad
                .dd1    $df
                .dd1    $06
                .dd1    $69
                .dd1    $00
                .dd1    $8d
                .dd1    $df
                .dd1    $06
                .dd1    $20
                .str    ↑“PH-\”
                .dd1    $06
                .dd1    $85
                .dd1    $1e
                .dd1    $ad
                .dd1    $dd
                .dd1    $06
                .dd1    $85
                .dd1    $1f
                .dd1    $a0
                .dd1    $02
                .dd1    $20
                .dd1    $58
                .dd1    $c8
                .dd1    $a9
                .dd1    $03
                .dd1    $20
                .str    ↑“!H-^”
                .dd1    $06
                .dd1    $85
                .dd1    $1f
                .dd1    $8d
                .dd1    $dd
                .dd1    $06
                .dd1    $ad
                .dd1    $df
                .dd1    $06
                .dd1    $85
                .dd1    $20
                .dd1    $8d
                .dd1    $de
                .dd1    $06
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $df
                .dd1    $06
                .dd1    $8d
                .dd1    $dc
                .dd1    $06
                .dd1    $4e
                .dd1    $de
                .dd1    $06
                .dd1    $6e
                .dd1    $dd
                .dd1    $06
                .dd1    $6e
                .dd1    $dc
                .dd1    $06
                .dd1    $4e
                .dd1    $de
                .dd1    $06
                .dd1    $6e
                .dd1    $dd
                .dd1    $06
                .dd1    $6e
                .dd1    $dc
                .dd1    $06
                .dd1    $a9
                .dd1    $00
                .dd1    $85
                .dd1    $21
                .dd1    $06
                .dd1    $1f
                .str    “& &!”
                .dd1    $06
                .dd1    $1f
                .str    “& &!”
                .dd1    $ad
                .dd1    $dc
                .dd1    $06
                .dd1    $38
                .dd1    $e5
                .dd1    $1f
                .dd1    $8d
                .dd1    $dc
                .dd1    $06
                .dd1    $ad
                .dd1    $dd
                .dd1    $06
                .dd1    $e5
                .dd1    $20
                .dd1    $8d
                .dd1    $dd
                .dd1    $06
                .dd1    $ad
                .dd1    $de
                .dd1    $06
                .dd1    $e5
                .dd1    $21
                .dd1    $8d
                .dd1    $de
                .dd1    $06
                .dd1    $ad
                .dd1    $df
                .dd1    $06
                .dd1    $e9
                .dd1    $00
                .dd1    $8d
                .dd1    $df
                .dd1    $06
                .dd1    $20
                .str    ↑“PH-\”
                .dd1    $06
                .dd1    $c9
                .dd1    $3c
                .dd1    $90
                .dd1    $02
                .dd1    $a9
                .dd1    $3b
                .dd1    $85
                .dd1    $1f
                .dd1    $a0
                .dd1    $01
                .dd1    $20
                .dd1    $58
                .dd1    $c8
                .dd1    $a5
                .dd1    $1b
                .dd1    $18
                .dd1    $69
                .dd1    $04
                .dd1    $85
                .dd1    $1b
                .dd1    $a9
                .dd1    $3a
                .dd1    $a0
                .dd1    $00
                .dd1    $91
                .dd1    $1b
                .dd1    $c8
                .dd1    $a9
                .dd1    $b0
                .dd1    $91
                .dd1    $1b
                .dd1    $e6
                .dd1    $1b
                .dd1    $e6
                .dd1    $1b
                .dd1    $a9
                .dd1    $03
                .dd1    $4c
                .dd1    $a1
                .dd1    $c8
                .dd1    $8a
                .dd1    $48
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $d7
                .dd1    $06
                .dd1    $8d
                .dd1    $d8
                .dd1    $06
                .dd1    $8d
                .dd1    $d9
                .dd1    $06
                .dd1    $8d
                .dd1    $da
                .dd1    $06
                .dd1    $be
                .dd1    $9d
                .dd1    $c8
                .dd1    $f8
                .dd1    $06
                .dd1    $1d
                .dd1    $26
                .dd1    $1e
                .dd1    $26
                .dd1    $1f
                .dd1    $ad
                .dd1    $da
                .dd1    $06
                .dd1    $6d
                .dd1    $da
                .dd1    $06
                .dd1    $8d
                .dd1    $da
                .dd1    $06
                .dd1    $ad
                .dd1    $d9
                .dd1    $06
                .dd1    $6d
                .dd1    $d9
                .dd1    $06
                .dd1    $8d
                .dd1    $d9
                .dd1    $06
                .dd1    $ad
                .dd1    $d8
                .dd1    $06
                .dd1    $6d
                .dd1    $d8
                .dd1    $06
                .dd1    $8d
                .dd1    $d8
                .dd1    $06
                .dd1    $ad
                .dd1    $d7
                .dd1    $06
                .dd1    $6d
                .dd1    $d7
                .dd1    $06
                .dd1    $8d
                .dd1    $d7
                .dd1    $06
                .dd1    $ca
                .dd1    $10
                .dd1    $d3
                .dd1    $d8
                .dd1    $68
                .dd1    $aa
                .dd1    $60
                .dd1    $00
                .dd1    $07
                .dd1    $0f
                .dd1    $17
                .dd1    $a8
                .dd1    $8a
                .dd1    $48
                .dd1    $98
                .dd1    $aa
                .dd1    $a0
                .dd1    $00
                .dd1    $bd
                .dd1    $d7
                .dd1    $06
                .str    “JJJJ”
                .dd1    $09
                .dd1    $30
                .dd1    $91
                .dd1    $1b
                .dd1    $c8
                .dd1    $a5
                .dd1    $05
                .dd1    $91
                .dd1    $1b
                .dd1    $c8
                .dd1    $bd
                .dd1    $d7
                .dd1    $06
                .dd1    $29
                .dd1    $0f
                .dd1    $09
                .dd1    $30
                .dd1    $91
                .dd1    $1b
                .dd1    $c8
                .dd1    $a5
                .dd1    $05
                .dd1    $91
                .dd1    $1b
                .dd1    $c8
                .dd1    $e8
                .dd1    $e0
                .dd1    $04
                .dd1    $90
                .dd1    $db
                .dd1    $68
                .dd1    $aa
                .dd1    $60
                .dd1    $a0
                .dd1    $10
                .dd1    $0e
                .dd1    $dc
                .dd1    $06
                .dd1    $2e
                .dd1    $dd
                .dd1    $06
                .dd1    $2e
                .dd1    $de
                .dd1    $06
                .dd1    $2e
                .dd1    $df
                .dd1    $06
                .dd1    $90
                .dd1    $15
                .dd1    $ad
                .dd1    $de
                .dd1    $06
                .dd1    $ed
                .dd1    $e0
                .dd1    $06
                .dd1    $8d
                .dd1    $de
                .dd1    $06
                .dd1    $ad
                .dd1    $df
                .dd1    $06
                .dd1    $ed
                .dd1    $e1
                .dd1    $06
                .dd1    $8d
                .dd1    $df
                .dd1    $06
                .dd1    $4c
                .dd1    $0f
                .dd1    $c9
                .dd1    $ad
                .dd1    $de
                .dd1    $06
                .dd1    $cd
                .dd1    $e0
                .dd1    $06
                .dd1    $ad
                .dd1    $df
                .dd1    $06
                .dd1    $ed
                .dd1    $e1
                .dd1    $06
                .dd1    $90
                .dd1    $0f
                .dd1    $8d
                .dd1    $df
                .dd1    $06
                .dd1    $ad
                .dd1    $de
                .dd1    $06
                .dd1    $ed
                .dd1    $e0
                .dd1    $06
                .dd1    $8d
                .dd1    $de
                .dd1    $06
                .dd1    $ee
                .dd1    $dc
                .dd1    $06
                .dd1    $88
                .dd1    $d0
                .dd1    $bd
                .dd1    $60

LC916           jsr     LCA1A
                lda     #$00
                sta     $21
                sta     $22
                ldx     #$02
LC921           ldy     $1b
                jsr     LC96D
                lda     $1b
                clc
                adc     #$04
                tay
                jsr     LC96D
                lda     $1b
                clc
                adc     #$08
                tay
                jsr     LC96D
                lda     $1b
                clc
                adc     #$0c
                tay
                jsr     LC96D
                inx
                cpx     #$0e
                bcc     LC921
                ldx     $1f
                ldy     $1d
                lda     $21
                clc
                adc     #$0c
                cmp     $22
                bcs     LC957
                ldx     $20
                ldy     $1e
LC957           stx     $0631
                lda     $1b
                cmp     #$10
                bne     LC969
                cpx     #$01
                beq     LC968
                cpx     #$03
                bne     LC969
LC968           dey
LC969           sty     $0630
                rts

LC96D           lda     LCBFD,y
                cmp     #$80
                beq     LC97D
                clc
                adc     $05c0,x
                cmp     $05c1,x
                bne     LC9B4
LC97D           lda     LCBFE,y
                cmp     #$80
                beq     LC98D
                clc
                adc     $05c0,x
                cmp     $05c2,x
                bne     LC9B4
LC98D           lda     LCBFF,y
                cmp     #$80
                beq     LC99D
                clc
                adc     $05c0,x
                cmp     $05c3,x
                bne     LC9B4
LC99D           lda     $05c0,x
                clc
                adc     LCBFC,y
                cmp     $21
                bcc     LC9B3
                sta     $21
                stx     $1d
                tya
                lsr     A
                lsr     A
                and     #$03
                sta     $1f
LC9B3           rts

LC9B4           lda     $05c0,x
                sta     $1c
                lda     LCBFD,y
                cmp     #$80
                beq     LC9D2
                cpx     #$0c
                bcs     LCA19
                adc     $1c
                sec
                sbc     $05c1,x
                bcc     LC9D2
                eor     #$ff
                adc     $1c
                sta     $1c
LC9D2           lda     LCBFE,y
                cmp     #$80
                beq     LC9EB
                cpx     #$0c
                bcs     LCA19
                adc     $1c
                sec
                sbc     $05c2,x
                bcc     LC9EB
                eor     #$ff
                adc     $1c
                sta     $1c
LC9EB           lda     LCBFF,y
                cmp     #$80
                beq     LCA04
                cpx     #$0c
                bcs     LCA19
                adc     $1c
                sec
                sbc     $05c3,x
                bcc     LCA04
                eor     #$ff
                adc     $1c
                sta     $1c
LCA04           lda     $1c
                clc
                adc     LCBFC,y
                cmp     $22
                bcc     LCA19
                sta     $22
                stx     $1e
                tya
                lsr     A
                lsr     A
                and     #$03
                sta     $20
LCA19           rts

LCA1A           lda     $8b,x
                asl     A
                asl     A
                asl     A
                asl     A
                sta     $1b
                lda     #$50
                sta     $1f
                bit     $0b
                bpl     LCA2C
                ldx     #$02
LCA2C           lda     L9E8C,x
                sta     $20
                ldx     #$00
                ldy     #$00
                sty     $05d0
LCA38           lda     $20
                sta     $1e
                lda     $1f
                sta     $1d
LCA40           lda     $1d
                clc
                adc     #$10
                sta     $1d
                bcc     LCA4B
                inc     $1e
LCA4B           lda     ($1d),y
                beq     LCA40
                lda     $1e
                lsr     A
                lda     $1d
                ror     A
                and     #$f8
                sta     $05c0,x
                inc     $1f
                inx
                cpx     #$10
                bcc     LCA38
                rts

LCA62           lda     $06a8
                and     #$01
                bne     LCA75
                lda     #$ef
                sta     $08
                lda     #$fb
                jmp     LCAA9

                .dd1    $b8
                .dd1    $50
                .dd1    $17

LCA75           lda     #$ee
                sta     $08
                lda     #$0f
                sta     $067d
                lda     #$08
                sta     $07
                lda     #$0c
                jsr     L8818
                lda     #$54
                jmp     LD670

LCA8C           jsr     LE649
                inc     $06a8
                lda     $08bb
                and     #$04
                beq     LCAA5
                lda     $06a8
                and     #$03
                bne     LCAA5
                lda     #$0a
                jsr     LE659
LCAA5           lda     #$fb
                sta     $08
LCAA9           lda     #$02
                sta     $07
                sta     $06ac
                lda     #$f0
                sta     $06bb
                sta     $06bc
                lda     #$00
                sta     $06b5
                sta     $06b6
                sta     $067d
                sta     $0644
                sta     $0645
                sta     $0646
                sta     $0647
                sta     $06ab
                sta     $0659
                sta     $065a
                sta     $0637
                sta     $13
                sta     $14
                sta     $09
                sta     $93
                sta     $94
                sta     $95
                sta     $96
                sta     $4e
                sta     $4f
                lda     #$08
                jsr     L8818
                rts

LCAF3           lda     $0618
                cmp     #$31
                bne     LCAFF
                lda     #$29
                clv
                bvc     LCB01

LCAFF           lda     #$2a
LCB01           jsr     LD670
                rts

LCB05           lda     #$fe
                sta     $08
                lda     #$00
                sta     $46
                jsr     LE659
                lda     #$14
                sta     $06b4
                lda     #$06
                sta     $07
                lda     #$06
                jsr     L8818
                lda     #$3e
                ldy     #$01
                jsr     LCBC0
                ldy     $0619
                lda     LCB3A,y
                sta     $0b
                sta     $91
                lda     #$02
                jsr     LE659
                lda     #$3f
                jsr     LD670
                rts

LCB3A           .dd1    $00
                .dd1    $01
                .dd1    $ff
                .dd1    $ff
LCB3E           .dd1    $01
                .dd1    $02
                .dd1    $02
                .dd1    $01

LCB42           lda     $08
                cmp     #$fe
                beq     LCB49
                rts

LCB49           lda     $0f
                and     #$3f
                bne     LCB5A
                dec     $06b4
                bne     LCB5A
                lda     #$01
                sta     $29
                sta     $2a
LCB5A           lda     $29
                ldy     $0619
                cpy     #$01
                bne     LCB65
                lda     $2a
LCB65           and     #$0e
                beq     LCB71
                jsr     LCB98
                lda     #$15
                jsr     LE659
LCB71           lda     $29
                ldy     $0619
                cpy     #$01
                bne     LCB7C
                lda     $2a
LCB7C           and     #$01
                bne     LCB81
                rts

LCB81           lda     $46
                sta     $75
                ldy     $0b
                beq     LCB90
                sta     $76
                ldy     #$04
                jsr     LF14C
LCB90           lda     #$16
                jsr     LE659
                jmp     LA8E9

LCB98           pha
                lda     #$00
                jsr     LCBC0
                pla
                and     #$04
                beq     LCBB3
                lda     $46
                clc
                adc     #$01
                cmp     #$03
                bne     LCBAE
                lda     #$02
LCBAE           sta     $46
                jmp     LCBBE

LCBB3           lda     $46
                cmp     #$00
                beq     LCBBE
                sec
                sbc     #$01
                sta     $46
LCBBE           lda     #$01
LCBC0           sta     $1d
                pha
                lda     $46
                asl     A
                tay
                lda     LCBF6,y
                sta     $02
                lda     LCBF7,y
                sta     $03
                lda     #$b0
                sta     $05
                pla
                beq     LCBDA
                lda     #$3e
LCBDA           jsr     LD64A
                lda     LCBFC,y
                sta     $02
                lda     LCBFD,y
                sta     $03
                lda     $1d
                beq     LCBED
                lda     #$3f
LCBED           jsr     LD64A
                rts

                .str    “>>?>?”
LCBF6           .dd1    $08
LCBF7           .dd1    $12
                .dd1    $22
                .dd1    $12
                .dd1    $40
                .dd1    $12
LCBFC           .dd1    $12
LCBFD           .dd1    $12
LCBFE           .dd1    $30
LCBFF           .dd1    $12
                .dd1    $4a
                .dd1    $12
                .dd1    $00
                .dd1    $04
                .dd1    $0e
                .dd1    $06
                .dd1    $10
                .dd1    $03
                .dd1    $03
                .dd1    $03
                .dd1    $05
                .dd1    $05
                .dd1    $00
                .dd1    $00
                .dd1    $00
                .dd1    $00
                .dd1    $f1
                .dd1    $80
                .dd1    $80
                .dd1    $80
                .dd1    $fe
                .dd1    $00
                .dd1    $00
                .dd1    $00
                .dd1    $ef
                .dd1    $80
                .dd1    $80
                .dd1    $80
                .dd1    $09
                .dd1    $08
                .dd1    $00
                .dd1    $80
                .dd1    $00
                .dd1    $f8
                .dd1    $80
                .dd1    $80
                .dd1    $02
                .dd1    $00
                .dd1    $00
                .dd1    $80
                .dd1    $08
                .dd1    $08
                .dd1    $80
                .dd1    $80
                .dd1    $00
                .dd1    $00
                .dd1    $80
                .dd1    $80
                .dd1    $00
                .dd1    $00
                .dd1    $80
                .dd1    $80
                .dd1    $00
                .dd1    $00
                .dd1    $80
                .dd1    $80
                .dd1    $00
                .dd1    $00
                .dd1    $80
                .dd1    $80
                .dd1    $07
                .dd1    $00
                .dd1    $08
                .dd1    $80
                .dd1    $fe
                .dd1    $f0
                .dd1    $80
                .dd1    $80
                .dd1    $01
                .dd1    $00
                .dd1    $00
                .dd1    $80
                .dd1    $00
                .dd1    $00
                .dd1    $80
                .dd1    $80
                .dd1    $ff
                .dd1    $f8
                .dd1    $f8
                .dd1    $80
                .dd1    $00
                .dd1    $00
                .dd1    $80
                .dd1    $80
                .dd1    $01
                .dd1    $00
                .dd1    $00
                .dd1    $80
                .dd1    $0e
                .dd1    $10
                .dd1    $80
                .dd1    $80
                .dd1    $01
                .dd1    $00
                .dd1    $f8
                .dd1    $80
                .dd1    $08
                .dd1    $08
                .dd1    $80
                .dd1    $80
                .dd1    $ff
                .dd1    $00
                .dd1    $f8
                .dd1    $80
                .dd1    $06
                .dd1    $08
                .dd1    $80
                .dd1    $80
                .dd1    $09
                .dd1    $08
                .dd1    $08
                .dd1    $80
                .dd1    $00
                .dd1    $f8
                .dd1    $80
                .dd1    $80
                .dd1    $07
                .dd1    $08
                .dd1    $08
                .dd1    $80
                .dd1    $fe
                .dd1    $f8
                .dd1    $80
                .dd1    $80
                .dd1    $ee
                .dd1    $a9
                .dd1    $06
                .dd1    $ad
                .dd1    $a9
                .dd1    $06
                .dd1    $c9
                .dd1    $07
                .dd1    $f0
                .dd1    $01
                .dd1    $60
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $a9
                .dd1    $06
                .dd1    $a9
                .dd1    $00
                .dd1    $85
                .dd1    $19
                .dd1    $ad
                .dd1    $47
                .dd1    $06
                .dd1    $29
                .dd1    $01
                .dd1    $f0
                .dd1    $04
                .dd1    $a9
                .dd1    $01
                .dd1    $85
                .dd1    $19
                .dd1    $ad
                .dd1    $ad
                .dd1    $06
                .dd1    $d0
                .dd1    $4f
                .dd1    $ad
                .dd1    $47
                .dd1    $06
                .dd1    $0a
                .dd1    $a8
                .dd1    $b9
                .dd1    $4e
                .dd1    $ce
                .dd1    $85
                .dd1    $47
                .dd1    $b9
                .dd1    $4f
                .dd1    $ce
                .dd1    $85
                .dd1    $48
                .dd1    $ad
                .dd1    $46
                .dd1    $06
                .str    $0a,$0a,$0a,$0a
                .dd1    $aa
                .dd1    $a0
                .dd1    $00
                .dd1    $a5
                .dd1    $19
                .dd1    $d0
                .dd1    $06
                .str    ↑“=~N8”
                .dd1    $50
                .dd1    $11
                .dd1    $8e
                .dd1    $4d
                .dd1    $06
                .dd1    $bd
                .dd1    $62
                .dd1    $ce
                .dd1    $18
                .dd1    $6d
                .dd1    $59
                .dd1    $06
                .str    ↑“*=bN.”
                .dd1    $4d
                .dd1    $06
                .dd1    $91
                .dd1    $47
                .dd1    $e8
                .dd1    $c8
                .dd1    $c0
                .dd1    $0f
                .dd1    $d0
                .dd1    $dd
                .dd1    $a5
                .dd1    $19
                .dd1    $f0
                .dd1    $0f
                .dd1    $ad
                .dd1    $59
                .dd1    $06
                .dd1    $18
                .dd1    $69
                .dd1    $07
                .dd1    $c9
                .dd1    $1c
                .dd1    $90
                .dd1    $02
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $59
                .dd1    $06
                .dd1    $ee
                .dd1    $46
                .dd1    $06
                .dd1    $a5
                .dd1    $19
                .dd1    $d0
                .dd1    $2e
                .dd1    $ad
                .dd1    $46
                .dd1    $06
                .dd1    $c9
                .dd1    $0a
                .dd1    $d0
                .dd1    $24
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $46
                .dd1    $06
                .dd1    $8d
                .dd1    $ad
                .dd1    $06
                .dd1    $ee
                .dd1    $47
                .dd1    $06
                .dd1    $ad
                .dd1    $47
                .dd1    $06
                .dd1    $c9
                .dd1    $04
                .dd1    $d0
                .dd1    $05
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $47
                .dd1    $06
                .dd1    $ad
                .dd1    $47
                .dd1    $06
                .dd1    $cd
                .dd1    $ac
                .dd1    $06
                .dd1    $d0
                .dd1    $05
                .dd1    $a9
                .dd1    $01
                .dd1    $8d
                .dd1    $ad
                .dd1    $06
                .dd1    $b8
                .dd1    $50
                .dd1    $2b
                .dd1    $ad
                .dd1    $46
                .dd1    $06
                .dd1    $c9
                .dd1    $08
                .dd1    $d0
                .dd1    $24
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $46
                .dd1    $06
                .dd1    $8d
                .dd1    $ad
                .dd1    $06
                .dd1    $ee
                .dd1    $47
                .dd1    $06
                .dd1    $ad
                .dd1    $47
                .dd1    $06
                .dd1    $c9
                .dd1    $04
                .dd1    $d0
                .dd1    $05
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $47
                .dd1    $06
                .dd1    $ad
                .dd1    $47
                .dd1    $06
                .dd1    $cd
                .dd1    $ac
                .dd1    $06
                .dd1    $d0
                .dd1    $05
                .dd1    $a9
                .dd1    $01
                .dd1    $8d
                .dd1    $ad
                .dd1    $06
                .dd1    $60
                .dd1    $ee
                .dd1    $aa
                .dd1    $06
                .dd1    $ad
                .dd1    $aa
                .dd1    $06
                .dd1    $c9
                .dd1    $05
                .dd1    $f0
                .dd1    $01
                .dd1    $60
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $aa
                .dd1    $06
                .dd1    $a9
                .dd1    $00
                .dd1    $85
                .dd1    $19
                .dd1    $ad
                .dd1    $ac
                .dd1    $06
                .dd1    $29
                .dd1    $01
                .dd1    $f0
                .dd1    $04
                .dd1    $a9
                .dd1    $01
                .dd1    $85
                .dd1    $19
                .dd1    $ad
                .dd1    $ae
                .dd1    $06
                .dd1    $d0
                .dd1    $4f
                .dd1    $ad
                .dd1    $ac
                .dd1    $06
                .dd1    $0a
                .dd1    $a8
                .dd1    $b9
                .dd1    $56
                .dd1    $ce
                .dd1    $85
                .dd1    $47
                .dd1    $b9
                .dd1    $57
                .dd1    $ce
                .dd1    $85
                .dd1    $48
                .dd1    $ad
                .dd1    $ab
                .dd1    $06
                .str    $0a,$0a,$0a,$0a
                .dd1    $aa
                .dd1    $a0
                .dd1    $00
                .dd1    $a5
                .dd1    $19
                .dd1    $d0
                .dd1    $06
                .str    ↑“=~N8”
                .dd1    $50
                .dd1    $11
                .dd1    $8e
                .dd1    $4d
                .dd1    $06
                .dd1    $bd
                .dd1    $62
                .dd1    $ce
                .dd1    $18
                .dd1    $6d
                .dd1    $59
                .dd1    $06
                .str    ↑“*=bN.”
                .dd1    $4d
                .dd1    $06
                .dd1    $91
                .dd1    $47
                .dd1    $e8
                .dd1    $c8
                .dd1    $c0
                .dd1    $0f
                .dd1    $d0
                .dd1    $dd
                .dd1    $a5
                .dd1    $19
                .dd1    $f0
                .dd1    $0f
                .dd1    $ad
                .dd1    $59
                .dd1    $06
                .dd1    $18
                .dd1    $69
                .dd1    $07
                .dd1    $c9
                .dd1    $1c
                .dd1    $90
                .dd1    $02
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $59
                .dd1    $06
                .dd1    $ee
                .dd1    $ab
                .dd1    $06
                .dd1    $a5
                .dd1    $19
                .dd1    $d0
                .dd1    $43
                .dd1    $ad
                .dd1    $ab
                .dd1    $06
                .dd1    $c9
                .dd1    $0a
                .dd1    $d0
                .dd1    $39
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $ab
                .dd1    $06
                .dd1    $8d
                .dd1    $ae
                .dd1    $06
                .dd1    $ee
                .dd1    $ac
                .dd1    $06
                .dd1    $a5
                .dd1    $08
                .dd1    $c9
                .dd1    $f8
                .dd1    $f0
                .dd1    $0f
                .dd1    $ad
                .dd1    $ac
                .dd1    $06
                .dd1    $c9
                .dd1    $04
                .dd1    $d0
                .dd1    $05
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $ac
                .dd1    $06
                .dd1    $b8
                .dd1    $50
                .dd1    $0c
                .dd1    $ad
                .dd1    $ac
                .dd1    $06
                .dd1    $c9
                .dd1    $06
                .dd1    $d0
                .dd1    $05
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $ac
                .dd1    $06
                .dd1    $ad
                .dd1    $ac
                .dd1    $06
                .dd1    $cd
                .dd1    $47
                .dd1    $06
                .dd1    $d0
                .dd1    $05
                .dd1    $a9
                .dd1    $01
                .dd1    $8d
                .dd1    $ae
                .dd1    $06
                .dd1    $b8
                .dd1    $50
                .dd1    $40
                .dd1    $ad
                .dd1    $ab
                .dd1    $06
                .dd1    $c9
                .dd1    $08
                .dd1    $d0
                .dd1    $39
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $ab
                .dd1    $06
                .dd1    $8d
                .dd1    $ae
                .dd1    $06
                .dd1    $ee
                .dd1    $ac
                .dd1    $06
                .dd1    $a5
                .dd1    $08
                .dd1    $c9
                .dd1    $f8
                .dd1    $f0
                .dd1    $0f
                .dd1    $ad
                .dd1    $ac
                .dd1    $06
                .dd1    $c9
                .dd1    $04
                .dd1    $d0
                .dd1    $05
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $ac
                .dd1    $06
                .dd1    $b8
                .dd1    $50
                .dd1    $0c
                .dd1    $ad
                .dd1    $ac
                .dd1    $06
                .dd1    $c9
                .dd1    $06
                .dd1    $d0
                .dd1    $05
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $ac
                .dd1    $06
                .dd1    $ad
                .dd1    $ac
                .dd1    $06
                .dd1    $cd
                .dd1    $47
                .dd1    $06
                .dd1    $d0
                .dd1    $05
                .dd1    $a9
                .dd1    $01
                .dd1    $8d
                .dd1    $ae
                .dd1    $06
                .dd1    $60
                .dd1    $00
                .dd1    $20
                .dd1    $10
                .dd1    $20
                .dd1    $40
                .dd1    $20
                .dd1    $80
                .dd1    $20
                .dd1    $00
                .dd1    $20
                .dd1    $10
                .dd1    $20
                .dd1    $40
                .dd1    $20
                .dd1    $80
                .str    “ P   ”
                .dd1    $00
                .dd1    $00
                .dd1    $02
                .dd1    $03
                .dd1    $04
                .dd1    $05
                .fill   12,$00
                .dd1    $01
                .dd1    $02
                .dd1    $03
                .dd1    $04
                .dd1    $05
                .fill   14,$00
                .dd1    $03
                .dd1    $04
                .dd1    $05
                .dd1    $06
                .fill   12,$00
                .dd1    $02
                .dd1    $03
                .dd1    $04
                .dd1    $05
                .dd1    $06
                .fill   11,$00
                .dd1    $01
                .dd1    $02
                .dd1    $03
                .dd1    $04
                .dd1    $05
                .fill   12,$00
                .dd1    $01
                .dd1    $02
                .dd1    $03
                .dd1    $04
                .dd1    $05
                .fill   13,$00
                .dd1    $01
                .dd1    $02
                .dd1    $03
                .dd1    $05
                .dd1    $06
                .fill   20,$00
                .dd1    $e0
                .dd1    $ec
                .dd1    $f4
                .dd1    $ff
                .dd1    $d7
                .dd1    $62
                .dd1    $00
                .dd1    $10
                .dd1    $1c
                .dd1    $f4
                .dd1    $db
                .dd1    $d7
                .dd1    $62
                .dd1    $00
                .dd1    $03
                .dd1    $10
                .dd1    $f4
                .dd1    $fd
                .dd1    $b3
                .dd1    $62
                .dd1    $00
                .str    ↑“CSr~3”
                .dd1    $62
                .dd1    $00
                .dd1    $00
                .dd1    $12
                .dd1    $f4
                .dd1    $ff
                .dd1    $d7
                .fill   12,$00
                .dd1    $03
                .dd1    $12
                .dd1    $f4
                .dd1    $ff
                .dd1    $d7
                .fill   13,$00
                .dd1    $12
                .dd1    $f4
                .dd1    $ff
                .dd1    $d7
                .fill   12,$00
                .dd1    $03
                .dd1    $12
                .dd1    $f4
                .dd1    $ff
                .dd1    $d7
                .dd1    $62
                .fill   11,$00
                .dd1    $03
                .dd1    $12
                .dd1    $f4
                .dd1    $ff
                .dd1    $d7
                .dd1    $62
                .fill   11,$00
                .dd1    $03
                .dd1    $12
                .dd1    $f4
                .dd1    $ff
                .dd1    $d7
                .dd1    $62
                .fill   11,$00
                .dd1    $03
                .dd1    $12
                .dd1    $f4
                .dd1    $ff
                .dd1    $d7
                .dd1    $62
                .fill   11,$00
                .dd1    $03
                .dd1    $12
                .dd1    $f4
                .dd1    $ff
                .dd1    $d7
                .dd1    $62
                .fill   11,$00
                .dd1    $03
                .dd1    $12
                .dd1    $f4
                .dd1    $ff
                .dd1    $d7
                .dd1    $62
                .fill   17,$00
                .dd1    $b2
                .dd1    $cf
                .dd1    $42
                .dd1    $d0
                .dd1    $d2
                .dd1    $d0
                .dd1    $62
                .dd1    $d1
                .dd1    $f2
                .dd1    $d1
                .dd1    $82
                .dd1    $d2
                .dd1    $12
                .dd1    $d3
                .dd1    $a2
                .dd1    $d3
                .dd1    $32
                .dd1    $d4
                .dd1    $c2
                .dd1    $d4
                .fill   32,$0f
                .dd1    $00
                .dd1    $00
                .dd1    $a0
                .dd1    $01
                .dd1    $ec
                .dd1    $02
                .dd1    $03
                .dd1    $4a
                .dd1    $8e
                .dd1    $41
                .dd1    $07
                .dd1    $80
                .dd1    $60
                .dd1    $0b
                .dd1    $d2
                .dd1    $0f
                .dd1    $b7
                .dd1    $0f
                .dd1    $a0
                .dd1    $e0
                .dd1    $ec
                .dd1    $04
                .dd1    $02
                .dd1    $4a
                .dd1    $8e
                .dd1    $41
                .dd1    $93
                .dd1    $80
                .dd1    $60
                .dd1    $40
                .dd1    $d2
                .dd1    $73
                .fill   16,$0f
                .dd1    $00
                .dd1    $04
                .dd1    $41
                .dd1    $01
                .dd1    $02
                .dd1    $03
                .dd1    $07
                .dd1    $0b
                .dd1    $0f
                .dd1    $0f
                .dd1    $73
                .dd1    $93
                .dd1    $b7
                .dd1    $d2
                .dd1    $ec
                .dd1    $4a
                .dd1    $00
                .dd1    $0f
                .dd1    $a0
                .dd1    $e0
                .dd1    $ec
                .dd1    $04
                .dd1    $02
                .dd1    $4a
                .dd1    $8e
                .dd1    $41
                .dd1    $fa
                .dd1    $80
                .dd1    $60
                .dd1    $40
                .dd1    $d2
                .dd1    $f0
                .dd1    $00
                .dd1    $10
                .dd1    $e0
                .dd1    $92
                .str    ↑“sssssss”
                .dd1    $49
                .dd1    $25
                .dd1    $01
                .dd1    $10
                .dd1    $10
                .fill   16,$0f
                .fill   32,$0b
                .dd1    $00
                .dd1    $00
                .dd1    $a0
                .dd1    $00
                .dd1    $ec
                .dd1    $02
                .dd1    $02
                .dd1    $4a
                .dd1    $8e
                .dd1    $41
                .dd1    $03
                .dd1    $80
                .dd1    $60
                .dd1    $07
                .dd1    $d2
                .dd1    $0b
                .dd1    $93
                .dd1    $0b
                .dd1    $a0
                .dd1    $e0
                .dd1    $ec
                .dd1    $04
                .dd1    $02
                .dd1    $4a
                .dd1    $8e
                .dd1    $41
                .dd1    $6f
                .dd1    $80
                .dd1    $60
                .dd1    $40
                .dd1    $d2
                .dd1    $4f
                .fill   16,$0b
                .dd1    $00
                .dd1    $04
                .dd1    $41
                .dd1    $00
                .dd1    $01
                .dd1    $02
                .dd1    $03
                .dd1    $07
                .dd1    $0b
                .dd1    $0b
                .dd1    $4f
                .dd1    $6f
                .dd1    $93
                .dd1    $d2
                .dd1    $ec
                .dd1    $4a
                .dd1    $00
                .dd1    $0b
                .dd1    $a0
                .dd1    $e0
                .dd1    $ec
                .dd1    $04
                .dd1    $02
                .dd1    $4a
                .dd1    $8e
                .dd1    $41
                .dd1    $fa
                .dd1    $80
                .dd1    $60
                .dd1    $40
                .dd1    $d2
                .dd1    $f0
                .dd1    $00
                .dd1    $10
                .dd1    $e0
                .dd1    $92
                .str    ↑“sssssss”
                .dd1    $49
                .dd1    $25
                .dd1    $01
                .dd1    $10
                .dd1    $10
                .fill   16,$0b
                .str    $07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07
                 +      $07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07
                .dd1    $00
                .dd1    $00
                .dd1    $a0
                .dd1    $00
                .dd1    $ec
                .dd1    $01
                .dd1    $02
                .dd1    $4a
                .dd1    $8e
                .dd1    $20
                .dd1    $07
                .dd1    $80
                .dd1    $60
                .dd1    $07
                .dd1    $d2
                .dd1    $07
                .dd1    $8f
                .dd1    $07
                .dd1    $a0
                .dd1    $e0
                .dd1    $ec
                .dd1    $04
                .dd1    $02
                .dd1    $4a
                .dd1    $8e
                .dd1    $20
                .dd1    $6b
                .dd1    $80
                .dd1    $60
                .dd1    $40
                .dd1    $d2
                .str    “+”,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07
                 +      $07
                .dd1    $00
                .dd1    $04
                .dd1    $20
                .dd1    $00
                .dd1    $01
                .dd1    $02
                .dd1    $03
                .str    $07,$07,$07,“+k”
                .dd1    $8f
                .dd1    $d2
                .dd1    $ec
                .dd1    $4a
                .dd1    $00
                .dd1    $07
                .dd1    $a0
                .dd1    $e0
                .dd1    $ec
                .dd1    $04
                .dd1    $02
                .dd1    $4a
                .dd1    $8e
                .dd1    $20
                .dd1    $fa
                .dd1    $80
                .dd1    $60
                .dd1    $40
                .dd1    $d2
                .dd1    $f0
                .dd1    $00
                .dd1    $10
                .dd1    $e0
                .dd1    $92
                .str    ↑“sssssss”
                .dd1    $49
                .dd1    $25
                .dd1    $01
                .dd1    $10
                .dd1    $10
                .str    $07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07
                .fill   32,$03
                .dd1    $00
                .dd1    $00
                .dd1    $a0
                .dd1    $00
                .dd1    $ec
                .dd1    $02
                .dd1    $02
                .dd1    $4a
                .dd1    $8e
                .dd1    $20
                .dd1    $03
                .dd1    $80
                .dd1    $60
                .dd1    $03
                .dd1    $d2
                .dd1    $03
                .dd1    $6b
                .dd1    $03
                .dd1    $a0
                .dd1    $e0
                .dd1    $ec
                .dd1    $04
                .dd1    $02
                .dd1    $4a
                .dd1    $8e
                .dd1    $20
                .dd1    $67
                .dd1    $80
                .dd1    $60
                .dd1    $40
                .dd1    $d2
                .dd1    $07
                .fill   16,$03
                .dd1    $00
                .dd1    $04
                .dd1    $20
                .dd1    $00
                .dd1    $01
                .dd1    $02
                .dd1    $03
                .dd1    $03
                .dd1    $03
                .dd1    $03
                .dd1    $07
                .dd1    $67
                .dd1    $6b
                .dd1    $d2
                .dd1    $ec
                .dd1    $4a
                .dd1    $00
                .dd1    $03
                .dd1    $a0
                .dd1    $e0
                .dd1    $ec
                .dd1    $04
                .dd1    $02
                .dd1    $4a
                .dd1    $8e
                .dd1    $20
                .dd1    $fa
                .dd1    $80
                .dd1    $60
                .dd1    $40
                .dd1    $d2
                .dd1    $f0
                .dd1    $00
                .dd1    $10
                .dd1    $e0
                .dd1    $92
                .str    ↑“sssssss”
                .dd1    $49
                .dd1    $25
                .dd1    $01
                .dd1    $10
                .dd1    $10
                .fill   16,$03
                .fill   32,$02
                .dd1    $00
                .dd1    $00
                .dd1    $a0
                .dd1    $00
                .dd1    $ec
                .dd1    $02
                .dd1    $02
                .dd1    $4a
                .dd1    $8e
                .dd1    $20
                .dd1    $02
                .dd1    $80
                .dd1    $60
                .dd1    $02
                .dd1    $d2
                .dd1    $02
                .dd1    $67
                .dd1    $02
                .dd1    $a0
                .dd1    $e0
                .dd1    $ec
                .dd1    $04
                .dd1    $02
                .dd1    $4a
                .dd1    $8e
                .dd1    $20
                .dd1    $43
                .dd1    $80
                .dd1    $60
                .dd1    $40
                .dd1    $d2
                .dd1    $03
                .fill   16,$02
                .dd1    $00
                .dd1    $04
                .dd1    $20
                .dd1    $00
                .dd1    $01
                .fill   5,$02
                .dd1    $03
                .dd1    $43
                .dd1    $67
                .dd1    $d2
                .dd1    $ec
                .dd1    $4a
                .dd1    $00
                .dd1    $02
                .dd1    $a0
                .dd1    $e0
                .dd1    $ec
                .dd1    $04
                .dd1    $02
                .dd1    $4a
                .dd1    $8e
                .dd1    $20
                .dd1    $fa
                .dd1    $80
                .dd1    $60
                .dd1    $40
                .dd1    $d2
                .dd1    $f0
                .dd1    $00
                .dd1    $10
                .dd1    $e0
                .dd1    $92
                .str    ↑“sssssss”
                .dd1    $49
                .dd1    $25
                .dd1    $01
                .dd1    $10
                .dd1    $10
                .fill   16,$02
                .fill   32,$01
                .dd1    $00
                .dd1    $00
                .dd1    $a0
                .dd1    $00
                .dd1    $ec
                .dd1    $02
                .dd1    $01
                .dd1    $4a
                .dd1    $8e
                .dd1    $20
                .dd1    $01
                .dd1    $80
                .dd1    $60
                .dd1    $01
                .dd1    $d2
                .dd1    $01
                .dd1    $63
                .dd1    $01
                .dd1    $a0
                .dd1    $e0
                .dd1    $ec
                .dd1    $04
                .dd1    $02
                .dd1    $4a
                .dd1    $8e
                .dd1    $20
                .dd1    $03
                .dd1    $80
                .dd1    $60
                .dd1    $40
                .dd1    $d2
                .dd1    $02
                .fill   16,$01
                .dd1    $00
                .dd1    $04
                .dd1    $20
                .dd1    $00
                .fill   6,$01
                .dd1    $02
                .dd1    $03
                .dd1    $63
                .dd1    $d2
                .dd1    $ec
                .dd1    $4a
                .dd1    $00
                .dd1    $01
                .dd1    $a0
                .dd1    $e0
                .dd1    $ec
                .dd1    $04
                .dd1    $02
                .dd1    $4a
                .dd1    $8e
                .dd1    $20
                .dd1    $fa
                .dd1    $80
                .dd1    $60
                .dd1    $40
                .dd1    $d2
                .dd1    $f0
                .dd1    $00
                .dd1    $10
                .dd1    $e0
                .dd1    $92
                .str    ↑“sssssss”
                .dd1    $49
                .dd1    $25
                .dd1    $01
                .dd1    $10
                .dd1    $10
                .fill   48,$01
                .dd1    $00
                .dd1    $00
                .dd1    $a0
                .dd1    $00
                .dd1    $ec
                .dd1    $02
                .dd1    $01
                .dd1    $4a
                .dd1    $8e
                .dd1    $20
                .dd1    $01
                .dd1    $80
                .dd1    $60
                .dd1    $01
                .dd1    $d2
                .dd1    $01
                .dd1    $23
                .dd1    $01
                .dd1    $a0
                .dd1    $e0
                .dd1    $ec
                .dd1    $04
                .dd1    $02
                .dd1    $4a
                .dd1    $8e
                .dd1    $20
                .dd1    $02
                .dd1    $80
                .dd1    $60
                .dd1    $40
                .dd1    $d2
                .fill   17,$01
                .dd1    $00
                .dd1    $04
                .dd1    $20
                .dd1    $00
                .fill   7,$01
                .dd1    $02
                .dd1    $23
                .dd1    $d2
                .dd1    $ec
                .dd1    $4a
                .dd1    $00
                .dd1    $01
                .dd1    $a0
                .dd1    $e0
                .dd1    $ec
                .dd1    $04
                .dd1    $02
                .dd1    $4a
                .dd1    $8e
                .dd1    $20
                .dd1    $fa
                .dd1    $80
                .dd1    $60
                .dd1    $40
                .dd1    $d2
                .dd1    $f0
                .dd1    $00
                .dd1    $10
                .dd1    $e0
                .dd1    $92
                .str    ↑“sssssss”
                .dd1    $49
                .dd1    $25
                .dd1    $01
                .dd1    $10
                .dd1    $10
                .fill   16,$01
                .fill   34,$00
                .dd1    $a0
                .dd1    $00
                .dd1    $ec
                .dd1    $02
                .dd1    $00
                .dd1    $4a
                .dd1    $8e
                .dd1    $20
                .dd1    $00
                .dd1    $80
                .dd1    $60
                .dd1    $00
                .dd1    $d2
                .dd1    $00
                .dd1    $02
                .dd1    $00
                .dd1    $a0
                .dd1    $e0
                .dd1    $ec
                .dd1    $04
                .dd1    $02
                .dd1    $4a
                .dd1    $8e
                .dd1    $20
                .dd1    $01
                .dd1    $80
                .dd1    $60
                .dd1    $40
                .dd1    $d2
                .fill   18,$00
                .dd1    $04
                .dd1    $20
                .fill   8,$00
                .dd1    $01
                .dd1    $02
                .dd1    $d2
                .dd1    $ec
                .dd1    $4a
                .dd1    $00
                .dd1    $00
                .dd1    $a0
                .dd1    $e0
                .dd1    $ec
                .dd1    $04
                .dd1    $02
                .dd1    $4a
                .dd1    $8e
                .dd1    $20
                .dd1    $fa
                .dd1    $80
                .dd1    $60
                .dd1    $40
                .dd1    $d2
                .dd1    $f0
                .dd1    $00
                .dd1    $10
                .dd1    $e0
                .dd1    $92
                .str    ↑“sssssss”
                .dd1    $49
                .dd1    $25
                .dd1    $01
                .dd1    $10
                .dd1    $10
                .fill   50,$00
                .dd1    $a0
                .dd1    $00
                .dd1    $ec
                .dd1    $02
                .dd1    $00
                .dd1    $4a
                .dd1    $8e
                .dd1    $20
                .dd1    $00
                .dd1    $80
                .dd1    $60
                .dd1    $00
                .dd1    $d2
                .dd1    $00
                .dd1    $21
                .dd1    $00
                .dd1    $a0
                .dd1    $e0
                .dd1    $ec
                .dd1    $04
                .dd1    $02
                .dd1    $4a
                .dd1    $8e
                .dd1    $20
                .dd1    $00
                .dd1    $80
                .dd1    $60
                .dd1    $40
                .dd1    $d2
                .fill   18,$00
                .dd1    $04
                .dd1    $20
                .fill   9,$00
                .dd1    $21
                .dd1    $d2
                .dd1    $ec
                .dd1    $4a
                .dd1    $00
                .dd1    $00
                .dd1    $a0
                .dd1    $e0
                .dd1    $ec
                .dd1    $04
                .dd1    $02
                .dd1    $4a
                .dd1    $8e
                .dd1    $20
                .dd1    $fa
                .dd1    $80
                .dd1    $60
                .dd1    $40
                .dd1    $d2
                .dd1    $f0
                .dd1    $00
                .dd1    $10
                .dd1    $e0
                .dd1    $92
                .str    ↑“sssssss”
                .dd1    $49
                .dd1    $25
                .dd1    $01
                .dd1    $10
                .dd1    $10
                .fill   50,$00
                .dd1    $a0
                .dd1    $00
                .dd1    $ec
                .dd1    $02
                .dd1    $00
                .dd1    $4a
                .dd1    $8e
                .dd1    $20
                .dd1    $00
                .dd1    $80
                .dd1    $60
                .dd1    $00
                .dd1    $d2
                .dd1    $00
                .dd1    $00
                .dd1    $00
                .dd1    $a0
                .dd1    $e0
                .dd1    $ec
                .dd1    $04
                .dd1    $02
                .dd1    $4a
                .dd1    $8e
                .dd1    $20
                .dd1    $00
                .dd1    $80
                .dd1    $60
                .dd1    $40
                .dd1    $d2
                .fill   18,$00
                .dd1    $04
                .dd1    $20
                .fill   10,$00
                .dd1    $d2
                .dd1    $ec
                .dd1    $4a
                .dd1    $00
                .dd1    $00
                .dd1    $a0
                .dd1    $e0
                .dd1    $ec
                .dd1    $04
                .dd1    $02
                .dd1    $4a
                .dd1    $8e
                .dd1    $20
                .dd1    $fa
                .dd1    $80
                .dd1    $60
                .dd1    $40
                .dd1    $d2
                .dd1    $f0
                .dd1    $00
                .dd1    $10
                .dd1    $e0
                .dd1    $92
                .str    ↑“sssssss”
                .dd1    $49
                .dd1    $25
                .dd1    $01
                .dd1    $10
                .dd1    $10
                .fill   16,$00

LD552           lda     a:$00c1
                beq     LD55A
                jsr     LD55B
LD55A           rts

LD55B           jsr     LCAF3
                lda     $29
                ora     $2a
                and     #$01
                bne     LD567
                rts

LD567           lda     #$16
                jsr     LE659
                lda     $29
                and     #$01
                beq     LD57A
                lda     #$00
                sta     $0619
                clv
                bvc     LD57F

LD57A           lda     #$01
                sta     $0619
LD57F           lda     #$00
                sta     $77
                sta     $78
                ldy     $0619
                lda     $0618
                sec
                sbc     LCB3E,y
                cmp     #$30
                bcs     LD598
                lda     #$14
                jmp     LE659

LD598           sta     $0618
                sei
                lda     a:$00c1
                sec
                sbc     LCB3E,y
                sta     a:$00c1
                cli
                lda     LCB3A,y
                sta     $0b
                lda     $4e
                ora     $4f
                bne     LD5B5
                jmp     LCB05

LD5B5           jmp     LA945

LD5B8           php
                sei
                lda     $6000
                lda     $6080
                plp
                rts

LD5C2           php
                sei
                lda     $6000
                lda     $6090
                plp
                rts

LD5CC           sta     $04
                sty     $06
                ldy     #$00
LD5D2           lda     ($00),y
                sta     ($02),y
                inc     $02
                lda     $05
                sta     ($02),y
                iny
                cpy     $04
                bcc     LD5D2
                ldy     $06
                rts

LD5E4           sta     $04
                sty     $06
                php
                sei
                lda     $6000
                lda     $754f
                lda     $60b0
                lda     $7540
                lda     $7541
                lda     $7551
                lda     $6090
                plp
                ldy     #$00
LD602           lda     ($00),y
                beq     LD614
                cmp     #$f0
                bcc     LD60E
                lda     #$00
                beq     LD614

LD60E           and     #$0f
                clc
                adc     $6505
LD614           sta     ($02),y
                inc     $02
                lda     ($00),y
                beq     LD629
                cmp     #$f0
                bcc     LD624
                lda     #$00
                beq     LD629

LD624           and     #$70
                clc
                adc     #$70
LD629           sta     ($02),y
                iny
                cpy     $04
                bcc     LD602
                ldy     $06
                rts

LD633           sta     $04
                sty     $06
                ldy     #$00
LD639           lda     ($00),y
                sta     ($02),y
                iny
                lda     ($00),y
                sta     ($02),y
                iny
                dec     $04
                bne     LD639
                ldy     $06
                rts

LD64A           sta     $04
                sty     $06
                ldy     #$00
                lda     $04
                sta     ($02),y
                iny
                lda     $05
                sta     ($02),y
                ldy     $06
                rts

LD65C           ldy     #$00
                lda     ($00),y
LD660           sta     ($02),y
                inc     $02
                lda     $05
                sta     ($02),y
                iny
                lda     ($00),y
                cmp     #$ff
                bne     LD660
                rts

LD670           asl     A
                tay
                php
                sei
                lda     $6000
                lda     $754f
                lda     $6090
                lda     $7541
                lda     $7543
                lda     $7552
                lda     $6090
                plp
                lda     $4040,y
                sta     $00
                lda     $4041,y
                sta     $01
                ldy     #$00
LD696           lda     ($00),y
                beq     LD6B9
                sta     $02
                iny
                lda     ($00),y
                sta     $03
                iny
                lda     ($00),y
                sta     $05
                tya
                sec
                adc     $00
                sta     $00
                lda     $01
                adc     #$00
                sta     $01
                jsr     LD65C
                iny
                jmp     LD696

LD6B9           rts

                .dd1    $10
                .dd1    $05
                .dd1    $49
                .dd1    $ff
                .dd1    $18
                .dd1    $69
                .dd1    $01
                .dd1    $60
                .dd1    $a9
                .dd1    $10
                .dd1    $85
                .dd1    $1c
                .dd1    $a9
                .dd1    $00
                .dd1    $85
                .dd1    $1b
                .dd1    $a9
                .dd1    $00
                .dd1    $aa
                .dd1    $a8
                .dd1    $91
                .dd1    $1b
                .str    ↑“HP{f”
                .dd1    $1c
                .dd1    $e8
                .dd1    $e0
                .dd1    $10
                .dd1    $d0
                .dd1    $f4
                .dd1    $60

LD6DB           lda     $25
                sta     $23
                lda     $26
                sta     $24
                sta     $281b
                lda     $2818
                sta     $25
                lsr     A
                lsr     A
                lsr     A
                lsr     A
                sta     $26
                lda     $27
                eor     #$ff
                and     $25
                sta     $29
                lda     $28
                eor     #$ff
                and     $26
                sta     $2a
                lda     $23
                ora     $25
                sta     $27
                lda     $24
                ora     $26
                sta     $28
                rts

                .dd1    $48
                .dd1    $8a
                .dd1    $48
                .dd1    $98
                .dd1    $48
                .dd1    $ad
                .dd1    $00
                .dd1    $40
                .dd1    $85
                .dd1    $0d
                .dd1    $d8
                .dd1    $8d
                .dd1    $0b
                .dd1    $28
                .dd1    $ad
                .dd1    $08
                .dd1    $28
                .dd1    $8d
                .dd1    $00
                .dd1    $07
                .dd1    $10
                .dd1    $21
                .dd1    $29
                .dd1    $40
                .dd1    $d0
                .dd1    $1a
                .dd1    $e6
                .dd1    $ac
                .dd1    $e6
                .dd1    $09
                .dd1    $e6
                .dd1    $13
                .dd1    $d0
                .dd1    $02
                .dd1    $e6
                .dd1    $14
                .dd1    $e6
                .dd1    $0f
                .dd1    $d0
                .dd1    $02
                .dd1    $e6
                .dd1    $10
                .dd1    $a5
                .dd1    $0f
                .dd1    $29
                .dd1    $07
                .dd1    $85
                .dd1    $12
                .dd1    $29
                .dd1    $03
                .dd1    $85
                .dd1    $11
                .dd1    $4c
                .dd1    $d4
                .dd1    $d7
                .dd1    $29
                .dd1    $40
                .dd1    $d0
                .dd1    $23
                .dd1    $a5
                .dd1    $09
                .dd1    $10
                .dd1    $03
                .dd1    $4c
                .dd1    $9b
                .dd1    $82
                .dd1    $8d
                .dd1    $00
                .dd1    $30
                .dd1    $e6
                .dd1    $09
                .dd1    $20
                .dd1    $10
                .dd1    $d8
                .dd1    $e6
                .dd1    $13
                .dd1    $e6
                .dd1    $0f
                .dd1    $d0
                .dd1    $04
                .dd1    $e6
                .dd1    $14
                .dd1    $e6
                .dd1    $10
                .dd1    $a5
                .dd1    $0f
                .dd1    $29
                .dd1    $07
                .dd1    $85
                .dd1    $12
                .dd1    $29
                .dd1    $03
                .dd1    $85
                .dd1    $11
                .dd1    $ad
                .dd1    $bc
                .dd1    $08
                .dd1    $8d
                .dd1    $c0
                .dd1    $00
                .dd1    $20
                .dd1    $7e
                .dd1    $f3
                .dd1    $ad
                .dd1    $c1
                .dd1    $00
                .dd1    $c9
                .dd1    $0a
                .dd1    $90
                .dd1    $0c
                .dd1    $a9
                .dd1    $09
                .dd1    $8d
                .dd1    $c1
                .dd1    $00
                .dd1    $85
                .dd1    $51
                .dd1    $a9
                .dd1    $39
                .dd1    $b8
                .dd1    $50
                .dd1    $02
                .dd1    $09
                .dd1    $30
                .dd1    $8d
                .dd1    $18
                .dd1    $06
                .dd1    $ad
                .dd1    $c1
                .dd1    $00
                .dd1    $c5
                .dd1    $51
                .dd1    $f0
                .dd1    $0c
                .dd1    $85
                .dd1    $51
                .dd1    $90
                .dd1    $08
                .dd1    $20
                .dd1    $16
                .dd1    $bc
                .dd1    $a9
                .dd1    $13
                .dd1    $20
                .dd1    $59
                .dd1    $e6
                .dd1    $a5
                .dd1    $52
                .dd1    $49
                .dd1    $80
                .dd1    $2d
                .dd1    $c7
                .dd1    $00
                .dd1    $10
                .dd1    $08
                .dd1    $a0
                .dd1    $00
                .dd1    $20
                .dd1    $4c
                .dd1    $f1
                .dd1    $20
                .dd1    $16
                .dd1    $bc
                .dd1    $a5
                .dd1    $53
                .dd1    $49
                .dd1    $80
                .dd1    $2d
                .dd1    $c8
                .dd1    $00
                .dd1    $10
                .dd1    $08
                .dd1    $a0
                .dd1    $02
                .dd1    $20
                .dd1    $4c
                .dd1    $f1
                .dd1    $20
                .dd1    $16
                .dd1    $bc
                .dd1    $ad
                .dd1    $c7
                .dd1    $00
                .dd1    $85
                .dd1    $52
                .dd1    $0a
                .dd1    $ad
                .dd1    $c8
                .dd1    $00
                .dd1    $85
                .str    “SjJJ)0”
                .dd1    $85
                .dd1    $0e
                .dd1    $20
                .dd1    $51
                .dd1    $e6
                .dd1    $20
                .dd1    $1d
                .dd1    $eb
                .dd1    $a5
                .dd1    $0d
                .dd1    $d0
                .dd1    $18
                .dd1    $08
                .dd1    $78
                .dd1    $ad
                .dd1    $00
                .dd1    $60
                .dd1    $ad
                .dd1    $4f
                .dd1    $75
                .dd1    $ad
                .dd1    $b0
                .dd1    $60
                .dd1    $ad
                .dd1    $42
                .dd1    $75
                .dd1    $ad
                .dd1    $43
                .dd1    $75
                .dd1    $ad
                .dd1    $53
                .dd1    $75
                .dd1    $ad
                .dd1    $b0
                .dd1    $60
                .dd1    $28
                .dd1    $a5
                .dd1    $0e
                .dd1    $8d
                .dd1    $00
                .dd1    $3c
                .dd1    $8d
                .dd1    $0b
                .dd1    $28
                .dd1    $ad
                .dd1    $08
                .dd1    $28
                .dd1    $85
                .dd1    $58
                .dd1    $29
                .dd1    $40
                .dd1    $f0
                .dd1    $f4
                .dd1    $8d
                .dd1    $00
                .dd1    $38
                .dd1    $68
                .dd1    $a8
                .dd1    $68
                .dd1    $aa
                .dd1    $68
                .dd1    $40
                .dd1    $ad
                .dd1    $00
                .dd1    $60
                .dd1    $ad
                .dd1    $a2
                .dd1    $06
                .dd1    $d0
                .dd1    $06
                .dd1    $20
                .dd1    $5d
                .dd1    $d8
                .dd1    $b8
                .dd1    $50
                .dd1    $3e
                .dd1    $c9
                .dd1    $03
                .dd1    $d0
                .dd1    $1f
                .dd1    $ad
                .dd1    $4f
                .dd1    $75
                .dd1    $ad
                .dd1    $90
                .dd1    $60
                .dd1    $ad
                .dd1    $41
                .dd1    $75
                .dd1    $ad
                .dd1    $43
                .dd1    $75
                .dd1    $ad
                .dd1    $52
                .dd1    $75
                .dd1    $ad
                .dd1    $90
                .dd1    $60
                .dd1    $20
                .dd1    $ca
                .dd1    $d8
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $a2
                .dd1    $06
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $a3
                .dd1    $06
                .dd1    $ad
                .dd1    $a2
                .dd1    $06
                .dd1    $c9
                .dd1    $01
                .dd1    $d0
                .dd1    $14
                .dd1    $a0
                .dd1    $00
                .dd1    $a9
                .dd1    $00
                .dd1    $99
                .dd1    $00
                .dd1    $20
                .str    ↑“HPx)”
                .dd1    $01
                .dd1    $8d
                .dd1    $a3
                .dd1    $06
                .dd1    $a9
                .dd1    $02
                .dd1    $8d
                .dd1    $a2
                .dd1    $06
                .dd1    $60
                .dd1    $ad
                .dd1    $4f
                .dd1    $75
                .dd1    $85
                .dd1    $b8
                .dd1    $ad
                .dd1    $90
                .dd1    $60
                .dd1    $85
                .dd1    $bc
                .dd1    $ad
                .dd1    $41
                .dd1    $75
                .dd1    $85
                .dd1    $ba
                .dd1    $ad
                .dd1    $43
                .dd1    $75
                .dd1    $85
                .dd1    $bb
                .dd1    $ad
                .dd1    $53
                .dd1    $75
                .dd1    $85
                .dd1    $b9
                .dd1    $ad
                .dd1    $90
                .dd1    $60
                .dd1    $85
                .dd1    $bd
                .dd1    $20
                .dd1    $f9
                .dd1    $e0
                .dd1    $20
                .dd1    $ca
                .dd1    $d8
                .dd1    $a5
                .dd1    $08
                .dd1    $c9
                .dd1    $fb
                .dd1    $f0
                .dd1    $36
                .dd1    $c9
                .dd1    $ef
                .dd1    $f0
                .dd1    $32
                .dd1    $20
                .dd1    $45
                .dd1    $e1
                .dd1    $20
                .dd1    $96
                .dd1    $e3
                .dd1    $20
                .dd1    $1b
                .dd1    $e2
                .dd1    $a5
                .dd1    $0f
                .dd1    $29
                .dd1    $03
                .dd1    $d0
                .dd1    $06
                .dd1    $20
                .dd1    $12
                .dd1    $e4
                .dd1    $b8
                .dd1    $50
                .dd1    $17
                .dd1    $c9
                .dd1    $01
                .dd1    $d0
                .dd1    $06
                .dd1    $20
                .dd1    $1d
                .dd1    $e4
                .dd1    $b8
                .dd1    $50
                .dd1    $0d
                .dd1    $c9
                .dd1    $02
                .dd1    $d0
                .dd1    $06
                .dd1    $20
                .dd1    $6f
                .dd1    $e5
                .dd1    $b8
                .dd1    $50
                .dd1    $03
                .dd1    $20
                .dd1    $7a
                .dd1    $e5
                .dd1    $20
                .dd1    $ee
                .dd1    $e4
                .dd1    $20
                .dd1    $0c
                .dd1    $e1
                .dd1    $a5
                .dd1    $08
                .dd1    $c9
                .dd1    $f8
                .dd1    $d0
                .dd1    $06
                .dd1    $20
                .dd1    $7c
                .dd1    $cc
                .dd1    $20
                .dd1    $50
                .dd1    $cd
                .dd1    $60
                .dd1    $a5
                .dd1    $07
                .dd1    $f0
                .dd1    $1a
                .dd1    $0a
                .str    ↑“(9gX”
                .dd1    $85
                .dd1    $5a
                .dd1    $b9
                .dd1    $e8
                .dd1    $d8
                .dd1    $85
                .dd1    $5b
                .dd1    $a0
                .dd1    $00
                .dd1    $b1
                .dd1    $5a
                .dd1    $99
                .dd1    $00
                .dd1    $20
                .str    ↑“HPx)”
                .dd1    $00
                .dd1    $85
                .dd1    $07
                .dd1    $60
                .str    ↑“yXyYyZy[y\y]y^y_”
                .dd1    $00
                .dd1    $e0
                .dd1    $1c
                .dd1    $03
                .dd1    $25
                .dd1    $49
                .dd1    $92
                .dd1    $b6
                .dd1    $b7
                .dd1    $db
                .fill   8,$00
                .str    ↑“` V[”
                .dd1    $06
                .dd1    $8d
                .str    “IBII”
                .dd1    $92
                .dd1    $41
                .dd1    $f4
                .dd1    $e0
                .dd1    $00
                .dd1    $e4
                .dd1    $c3
                .dd1    $03
                .dd1    $17
                .dd1    $18
                .dd1    $f8
                .dd1    $e0
                .dd1    $8d
                .dd1    $41
                .dd1    $00
                .dd1    $00
                .dd1    $00
                .dd1    $00
                .dd1    $92
                .dd1    $49
                .dd1    $00
                .dd1    $03
                .dd1    $20
                .dd1    $40
                .dd1    $60
                .dd1    $a0
                .dd1    $64
                .dd1    $84
                .dd1    $8e
                .dd1    $41
                .dd1    $b1
                .dd1    $d6
                .dd1    $49
                .dd1    $88
                .dd1    $db
                .dd1    $00
                .dd1    $00
                .dd1    $e4
                .dd1    $c3
                .dd1    $03
                .dd1    $17
                .dd1    $10
                .dd1    $f8
                .dd1    $e0
                .dd1    $8d
                .dd1    $64
                .dd1    $ac
                .dd1    $08
                .dd1    $41
                .dd1    $81
                .dd1    $60
                .dd1    $a0
                .dd1    $00
                .dd1    $ff
                .str    ↑“` zV”
                .dd1    $06
                .dd1    $49
                .dd1    $8d
                .dd1    $41
                .dd1    $8d
                .dd1    $8d
                .dd1    $49
                .dd1    $92
                .dd1    $db
                .dd1    $00
                .dd1    $00
                .dd1    $00
                .dd1    $a0
                .dd1    $e0
                .dd1    $ec
                .dd1    $04
                .dd1    $06
                .dd1    $4a
                .dd1    $8e
                .dd1    $49
                .dd1    $b2
                .dd1    $d6
                .dd1    $49
                .dd1    $92
                .dd1    $ff
                .dd1    $80
                .dd1    $00
                .dd1    $20
                .dd1    $00
                .dd1    $60
                .dd1    $80
                .dd1    $a0
                .dd1    $c0
                .dd1    $e0
                .dd1    $00
                .dd1    $41
                .dd1    $6a
                .dd1    $8e
                .dd1    $00
                .dd1    $00
                .dd1    $03
                .dd1    $02
                .dd1    $25
                .dd1    $ff
                .dd1    $00
                .dd1    $00
                .dd1    $41
                .str    ↑“ `iw[”
                .fill   5,$00
                .dd1    $e0
                .dd1    $00
                .dd1    $e0
                .dd1    $00
                .dd1    $00
                .dd1    $09
                .dd1    $0c
                .dd1    $54
                .dd1    $99
                .dd1    $be
                .dd1    $db
                .fill   5,$00
                .dd1    $1c
                .dd1    $00
                .dd1    $4b
                .dd1    $00
                .dd1    $00
                .dd1    $01
                .dd1    $06
                .dd1    $0b
                .dd1    $53
                .dd1    $b7
                .dd1    $db
                .fill   5,$00
                .dd1    $03
                .dd1    $00
                .dd1    $ff
                .dd1    $03
                .dd1    $e0
                .dd1    $6d
                .dd1    $90
                .str    ↑“TY~[”
                .fill   5,$00
                .dd1    $fc
                .dd1    $00
                .dd1    $c0
                .dd1    $00
                .dd1    $00
                .dd1    $42
                .dd1    $82
                .str    ↑“CkS[”
                .fill   5,$00
                .dd1    $e3
                .dd1    $00
                .dd1    $4b
                .dd1    $00
                .dd1    $00
                .dd1    $0a
                .dd1    $12
                .dd1    $16
                .dd1    $5b
                .dd1    $bb
                .dd1    $db
                .fill   5,$00
                .dd1    $17
                .dd1    $d6
                .dd1    $a0
                .dd1    $00
                .dd1    $00
                .dd1    $45
                .str    ↑“,puz”
                .dd1    $ff
                .fill   5,$00
                .dd1    $8c
                .dd1    $d6
                .dd1    $02
                .dd1    $00
                .dd1    $00
                .dd1    $25
                .dd1    $49
                .dd1    $92
                .dd1    $b6
                .dd1    $b7
                .dd1    $db
                .fill   6,$00
                .fill   32,$13
                .dd1    $00
                .dd1    $00
                .dd1    $a0
                .dd1    $01
                .dd1    $ec
                .dd1    $02
                .dd1    $03
                .dd1    $4a
                .dd1    $8e
                .dd1    $41
                .dd1    $07
                .dd1    $80
                .dd1    $60
                .dd1    $0b
                .dd1    $d2
                .dd1    $0f
                .dd1    $ff
                .dd1    $13
                .dd1    $a0
                .dd1    $e0
                .dd1    $ec
                .dd1    $04
                .dd1    $02
                .dd1    $4a
                .dd1    $8e
                .dd1    $41
                .dd1    $db
                .dd1    $80
                .dd1    $60
                .dd1    $40
                .dd1    $d2
                .dd1    $97
                .fill   16,$13
                .dd1    $00
                .dd1    $04
                .dd1    $41
                .dd1    $01
                .dd1    $02
                .dd1    $03
                .dd1    $07
                .dd1    $0b
                .dd1    $0f
                .dd1    $13
                .dd1    $97
                .dd1    $db
                .dd1    $ff
                .dd1    $d2
                .dd1    $ec
                .dd1    $4a
                .dd1    $00
                .dd1    $13
                .dd1    $a0
                .dd1    $e0
                .dd1    $ec
                .dd1    $04
                .dd1    $02
                .dd1    $4a
                .dd1    $8e
                .dd1    $41
                .dd1    $fa
                .dd1    $80
                .dd1    $60
                .dd1    $40
                .dd1    $d2
                .dd1    $f0
                .dd1    $00
                .dd1    $10
                .dd1    $e0
                .dd1    $92
                .str    ↑“sssssss”
                .dd1    $49
                .dd1    $25
                .dd1    $01
                .dd1    $10
                .dd1    $10
                .fill   16,$13
                .dd1    $00
                .dd1    $e0
                .dd1    $00
                .dd1    $00
                .dd1    $09
                .dd1    $0c
                .dd1    $54
                .dd1    $99
                .dd1    $be
                .dd1    $db
                .fill   5,$00
                .dd1    $1c
                .dd1    $00
                .dd1    $4b
                .dd1    $00
                .dd1    $00
                .dd1    $01
                .dd1    $06
                .dd1    $0b
                .dd1    $53
                .dd1    $b7
                .dd1    $db
                .fill   5,$00
                .dd1    $03
                .dd1    $00
                .dd1    $ff
                .dd1    $03
                .dd1    $e0
                .dd1    $6d
                .dd1    $90
                .str    ↑“TY~[”
                .fill   5,$00
                .dd1    $fc
                .dd1    $00
                .dd1    $c0
                .dd1    $00
                .dd1    $00
                .dd1    $42
                .dd1    $82
                .str    ↑“CkS[”
                .fill   5,$00
                .dd1    $e3
                .dd1    $00
                .dd1    $4b
                .dd1    $00
                .dd1    $00
                .dd1    $0a
                .dd1    $12
                .dd1    $16
                .dd1    $5b
                .dd1    $bb
                .dd1    $db
                .fill   5,$00
                .dd1    $17
                .dd1    $00
                .dd1    $a0
                .dd1    $00
                .dd1    $00
                .dd1    $45
                .str    ↑“,puz”
                .dd1    $ff
                .fill   5,$00
                .dd1    $8c
                .dd1    $00
                .dd1    $02
                .dd1    $00
                .dd1    $00
                .dd1    $25
                .dd1    $49
                .dd1    $92
                .dd1    $b6
                .dd1    $b7
                .dd1    $db
                .fill   7,$00
                .dd1    $f0
                .dd1    $6a
                .dd1    $da
                .dd1    $db
                .dd1    $cc
                .dd1    $02
                .dd1    $4a
                .dd1    $8e
                .dd1    $41
                .dd1    $4a
                .dd1    $92
                .dd1    $8e
                .dd1    $25
                .dd1    $d6
                .dd1    $f0
                .dd1    $00
                .dd1    $92
                .dd1    $92
                .dd1    $b6
                .dd1    $db
                .dd1    $92
                .dd1    $02
                .dd1    $92
                .dd1    $8e
                .dd1    $92
                .dd1    $92
                .dd1    $92
                .dd1    $92
                .dd1    $25
                .dd1    $92
                .dd1    $92
                .dd1    $00
                .dd1    $92
                .dd1    $92
                .dd1    $b6
                .dd1    $db
                .dd1    $92
                .dd1    $02
                .dd1    $92
                .dd1    $8e
                .dd1    $92
                .dd1    $92
                .dd1    $92
                .dd1    $92
                .dd1    $25
                .dd1    $92
                .dd1    $92
                .fill   11,$00
                .dd1    $92
                .dd1    $00
                .dd1    $25
                .fill   13,$00
                .dd1    $92
                .dd1    $00
                .dd1    $25
                .dd1    $00
                .dd1    $00
                .dd1    $00
                .str    ↑“1`6[”
                .dd1    $49
                .dd1    $a0
                .dd1    $68
                .dd1    $db
                .dd1    $44
                .dd1    $4a
                .dd1    $92
                .dd1    $02
                .dd1    $25
                .dd1    $e0
                .dd1    $ad
                .dd1    $00
                .str    “JJJJJ”
                .dd1    $02
                .str    “JJ%%%%%%%”
                .dd1    $00
                .str    “JJJJJ”
                .dd1    $02
                .str    “JJ%%%%%%%%”
                .dd1    $ff
                .dd1    $00
                .dd1    $00
                .dd1    $41
                .str    ↑“ `iw[”
                .dd1    $00
                .dd1    $ec
                .dd1    $60
                .dd1    $80
                .dd1    $c0
                .dd1    $00
                .dd1    $00
                .dd1    $ff
                .dd1    $00
                .dd1    $00
                .dd1    $09
                .dd1    $0c
                .dd1    $54
                .dd1    $99
                .dd1    $be
                .dd1    $db
                .fill   5,$00
                .dd1    $1c
                .dd1    $92
                .dd1    $02
                .dd1    $00
                .dd1    $00
                .dd1    $01
                .dd1    $06
                .dd1    $0b
                .dd1    $53
                .dd1    $b7
                .dd1    $db
                .fill   5,$00
                .dd1    $03
                .dd1    $25
                .dd1    $ff
                .dd1    $03
                .dd1    $e0
                .dd1    $6d
                .dd1    $90
                .str    ↑“TY~[”
                .fill   5,$00
                .dd1    $fc
                .dd1    $00
                .dd1    $e0
                .dd1    $00
                .dd1    $00
                .dd1    $42
                .dd1    $82
                .str    ↑“CkS[”
                .fill   5,$00
                .dd1    $e3
                .dd1    $00
                .dd1    $93
                .dd1    $00
                .dd1    $00
                .dd1    $0a
                .dd1    $12
                .dd1    $16
                .dd1    $5b
                .dd1    $bb
                .dd1    $db
                .fill   5,$00
                .dd1    $17
                .dd1    $25
                .dd1    $e0
                .dd1    $00
                .dd1    $00
                .dd1    $45
                .str    ↑“,puz”
                .dd1    $ff
                .fill   5,$00
                .dd1    $8c
                .dd1    $25
                .dd1    $93
                .dd1    $00
                .dd1    $00
                .dd1    $25
                .dd1    $49
                .dd1    $92
                .dd1    $b6
                .dd1    $b7
                .dd1    $db
                .fill   7,$00
                .dd1    $f0
                .dd1    $69
                .dd1    $b1
                .dd1    $da
                .dd1    $cc
                .dd1    $25
                .dd1    $8c
                .dd1    $d5
                .dd1    $09
                .str    “hm%H”
                .dd1    $da
                .dd1    $f0
                .dd1    $00
                .dd1    $6d
                .dd1    $6d
                .dd1    $b1
                .dd1    $da
                .dd1    $6d
                .dd1    $25
                .dd1    $6d
                .dd1    $d5
                .str    “mmmmHmm”
                .dd1    $00
                .dd1    $6d
                .dd1    $6d
                .dd1    $b1
                .dd1    $da
                .dd1    $6d
                .dd1    $25
                .dd1    $6d
                .dd1    $d5
                .str    “mmmmHmm”
                .fill   11,$00
                .dd1    $6d
                .dd1    $00
                .dd1    $48
                .fill   13,$00
                .dd1    $6d
                .dd1    $00
                .dd1    $48
                .dd1    $00
                .dd1    $00
                .dd1    $00
                .dd1    $4b
                .dd1    $e0
                .dd1    $b6
                .dd1    $da
                .dd1    $49
                .dd1    $a0
                .dd1    $05
                .dd1    $db
                .str    “Dhm%(”
                .dd1    $e0
                .dd1    $ad
                .dd1    $00
                .fill   5,$8c
                .dd1    $25
                .dd1    $8c
                .dd1    $8c
                .str    “HHHHHHH”
                .dd1    $00
                .fill   5,$8c
                .dd1    $25
                .dd1    $8c
                .dd1    $8c
                .str    “HHHHHHHH”
                .dd1    $ff
                .dd1    $00
                .dd1    $00
                .dd1    $41
                .str    ↑“ `iw[”
                .dd1    $00
                .dd1    $ec
                .dd1    $60
                .dd1    $80
                .dd1    $c0
                .dd1    $00
                .dd1    $00
                .dd1    $ff
                .dd1    $00
                .dd1    $00
                .dd1    $09
                .dd1    $0c
                .dd1    $54
                .dd1    $99
                .dd1    $be
                .dd1    $db
                .fill   5,$00
                .dd1    $1c
                .dd1    $6d
                .dd1    $25
                .dd1    $00
                .dd1    $00
                .dd1    $01
                .dd1    $06
                .dd1    $0b
                .dd1    $53
                .dd1    $b7
                .dd1    $db
                .fill   5,$00
                .dd1    $03
                .dd1    $48
                .dd1    $ff
                .dd1    $03
                .dd1    $e0
                .dd1    $6d
                .dd1    $90
                .str    ↑“TY~[”
                .fill   5,$00
                .dd1    $fc
                .dd1    $00
                .dd1    $e0
                .dd1    $00
                .dd1    $00
                .dd1    $42
                .dd1    $82
                .str    ↑“CkS[”
                .fill   5,$00
                .dd1    $e3
                .dd1    $00
                .dd1    $4b
                .dd1    $00
                .dd1    $00
                .dd1    $0a
                .dd1    $12
                .dd1    $16
                .dd1    $5b
                .dd1    $bb
                .dd1    $db
                .fill   5,$00
                .dd1    $17
                .dd1    $48
                .dd1    $e0
                .dd1    $00
                .dd1    $00
                .dd1    $45
                .str    ↑“,puz”
                .dd1    $ff
                .fill   5,$00
                .dd1    $8c
                .dd1    $48
                .dd1    $4b
                .dd1    $00
                .dd1    $00
                .dd1    $25
                .dd1    $49
                .dd1    $92
                .dd1    $b6
                .dd1    $b7
                .dd1    $db
                .fill   7,$00
                .dd1    $f0
                .dd1    $6a
                .dd1    $d6
                .dd1    $db
                .dd1    $cc
                .dd1    $44
                .dd1    $69
                .dd1    $92
                .dd1    $41
                .dd1    $44
                .dd1    $8d
                .dd1    $8e
                .dd1    $49
                .dd1    $d7
                .dd1    $f0
                .dd1    $00
                .str    ↑$8d,$8d,“V[”,$8d
                .dd1    $44
                .dd1    $8d
                .dd1    $92
                .str    ↑$8d,$8d,$8d,$8d
                .dd1    $49
                .dd1    $8d
                .dd1    $8d
                .dd1    $00
                .str    ↑$8d,$8d,“V[”,$8d
                .dd1    $44
                .dd1    $8d
                .dd1    $92
                .str    ↑$8d,$8d,$8d,$8d
                .dd1    $49
                .dd1    $8d
                .dd1    $8d
                .fill   11,$00
                .dd1    $8d
                .dd1    $00
                .dd1    $49
                .fill   13,$00
                .dd1    $8d
                .dd1    $00
                .dd1    $49
                .dd1    $00
                .dd1    $00
                .dd1    $00
                .str    ↑“H`6[”
                .dd1    $49
                .dd1    $a0
                .dd1    $84
                .dd1    $db
                .dd1    $44
                .dd1    $44
                .dd1    $8d
                .dd1    $44
                .dd1    $25
                .dd1    $e0
                .dd1    $ad
                .dd1    $00
                .str    “iiiiiDiiIIIIIII”
                .dd1    $00
                .str    “iiiiiDiiIIIIIIII”
                .dd1    $ff
                .dd1    $00
                .dd1    $00
                .dd1    $41
                .str    ↑“ `iw[”
                .dd1    $00
                .dd1    $ec
                .dd1    $60
                .dd1    $80
                .dd1    $c0
                .dd1    $00
                .dd1    $00
                .dd1    $ff
                .dd1    $00
                .dd1    $00
                .dd1    $09
                .dd1    $0c
                .dd1    $54
                .dd1    $99
                .dd1    $be
                .dd1    $db
                .fill   5,$00
                .dd1    $1c
                .dd1    $8d
                .dd1    $93
                .dd1    $00
                .dd1    $00
                .dd1    $01
                .dd1    $06
                .dd1    $0b
                .dd1    $53
                .dd1    $b7
                .dd1    $db
                .fill   5,$00
                .dd1    $03
                .dd1    $49
                .dd1    $ff
                .dd1    $03
                .dd1    $e0
                .dd1    $6d
                .dd1    $90
                .str    ↑“TY~[”
                .fill   5,$00
                .dd1    $fc
                .dd1    $00
                .dd1    $e0
                .dd1    $00
                .dd1    $00
                .dd1    $42
                .dd1    $82
                .str    ↑“CkS[”
                .fill   5,$00
                .dd1    $e3
                .dd1    $00
                .dd1    $93
                .dd1    $00
                .dd1    $00
                .dd1    $0a
                .dd1    $12
                .dd1    $16
                .dd1    $5b
                .dd1    $bb
                .dd1    $db
                .fill   5,$00
                .dd1    $17
                .dd1    $49
                .dd1    $e0
                .dd1    $00
                .dd1    $00
                .dd1    $45
                .str    ↑“,puz”
                .dd1    $ff
                .fill   5,$00
                .dd1    $8c
                .dd1    $49
                .dd1    $93
                .dd1    $00
                .dd1    $00
                .dd1    $25
                .dd1    $49
                .dd1    $92
                .dd1    $b6
                .dd1    $b7
                .dd1    $db
                .fill   7,$00
                .dd1    $f0
                .dd1    $6a
                .dd1    $da
                .dd1    $db
                .dd1    $cc
                .dd1    $02
                .dd1    $4a
                .dd1    $8e
                .dd1    $41
                .dd1    $4a
                .dd1    $92
                .dd1    $8e
                .dd1    $25
                .dd1    $d6
                .dd1    $f0
                .dd1    $00
                .dd1    $6d
                .dd1    $90
                .str    ↑“TY~[”
                .dd1    $00
                .dd1    $09
                .dd1    $0c
                .dd1    $54
                .dd1    $99
                .dd1    $be
                .dd1    $db
                .dd1    $00
                .dd1    $00
                .dd1    $00
                .dd1    $64
                .str    ↑“(lpu[”
                .fill   10,$00
                .dd1    $42
                .dd1    $82
                .str    ↑“CkS[”
                .dd1    $00
                .dd1    $0a
                .dd1    $12
                .dd1    $16
                .dd1    $5b
                .dd1    $bb
                .dd1    $db
                .dd1    $00
                .dd1    $00
                .dd1    $00
                .str    “JJJJJ”
                .dd1    $02
                .str    “JJ%%%%%%%”
                .dd1    $00
                .str    ↑“1`6[1”,$8d
                .str    “hhD&”
                .dd1    $92
                .dd1    $25
                .dd1    $25
                .dd1    $cc
                .dd1    $f0
                .dd1    $00
                .str    “JJJJJ”
                .dd1    $02
                .str    “JJ%%%%%%%”
                .dd1    $00
                .str    “JJJJJ”
                .dd1    $02
                .str    “JJ%%%%%%%%”
                .dd1    $ff
                .dd1    $00
                .dd1    $00
                .dd1    $41
                .str    ↑“ `iw[”
                .fill   5,$00
                .dd1    $e0
                .dd1    $00
                .dd1    $e0
                .dd1    $00
                .dd1    $00
                .dd1    $09
                .dd1    $0c
                .dd1    $54
                .dd1    $99
                .dd1    $be
                .dd1    $db
                .fill   5,$00
                .dd1    $1c
                .dd1    $00
                .dd1    $4b
                .dd1    $00
                .dd1    $00
                .dd1    $01
                .dd1    $06
                .dd1    $0b
                .dd1    $53
                .dd1    $b7
                .dd1    $db
                .fill   5,$00
                .dd1    $03
                .dd1    $00
                .dd1    $ff
                .dd1    $03
                .dd1    $e0
                .dd1    $6d
                .dd1    $90
                .str    ↑“TY~[”
                .fill   5,$00
                .dd1    $fc
                .dd1    $00
                .dd1    $c0
                .dd1    $00
                .dd1    $00
                .dd1    $42
                .dd1    $82
                .str    ↑“CkS[”
                .fill   5,$00
                .dd1    $e3
                .dd1    $00
                .dd1    $4b
                .dd1    $00
                .dd1    $00
                .dd1    $0a
                .dd1    $12
                .dd1    $16
                .dd1    $5b
                .dd1    $bb
                .dd1    $db
                .fill   5,$00
                .dd1    $17
                .dd1    $92
                .dd1    $ff
                .dd1    $00
                .dd1    $00
                .dd1    $45
                .str    ↑“,puz”
                .dd1    $ff
                .fill   5,$00
                .dd1    $8c
                .dd1    $d6
                .dd1    $02
                .dd1    $00
                .dd1    $00
                .dd1    $25
                .dd1    $49
                .dd1    $92
                .dd1    $b6
                .dd1    $b7
                .dd1    $db
                .fill   119,$00
                .dd1    $10
                .dd1    $e0
                .dd1    $92
                .str    ↑“sssssss”
                .dd1    $49
                .dd1    $25
                .dd1    $01
                .dd1    $10
                .dd1    $10
                .fill   16,$13
                .dd1    $00
                .dd1    $e0
                .dd1    $00
                .dd1    $00
                .dd1    $09
                .dd1    $0c
                .dd1    $54
                .dd1    $99
                .dd1    $be
                .dd1    $db
                .fill   5,$00
                .dd1    $1c
                .dd1    $00
                .dd1    $4b
                .dd1    $00
                .dd1    $00
                .dd1    $01
                .dd1    $06
                .dd1    $0b
                .dd1    $53
                .dd1    $b7
                .dd1    $db
                .fill   5,$00
                .dd1    $03
                .dd1    $00
                .dd1    $ff
                .dd1    $03
                .dd1    $e0
                .dd1    $6d
                .dd1    $90
                .str    ↑“TY~[”
                .fill   5,$00
                .dd1    $fc
                .dd1    $00
                .dd1    $c0
                .dd1    $00
                .dd1    $00
                .dd1    $42
                .dd1    $82
                .str    ↑“CkS[”
                .fill   5,$00
                .dd1    $e3
                .dd1    $00
                .dd1    $4b
                .dd1    $00
                .dd1    $00
                .dd1    $0a
                .dd1    $12
                .dd1    $16
                .dd1    $5b
                .dd1    $bb
                .dd1    $db
                .fill   5,$00
                .dd1    $17
                .dd1    $00
                .dd1    $a0
                .dd1    $00
                .dd1    $00
                .dd1    $45
                .str    ↑“,puz”
                .dd1    $ff
                .fill   5,$00
                .dd1    $8c
                .dd1    $00
                .dd1    $02
                .dd1    $00
                .dd1    $00
                .dd1    $25
                .dd1    $49
                .dd1    $92
                .dd1    $b6
                .dd1    $b7
                .dd1    $db
                .fill   7,$00
                .dd1    $13
                .fill   15,$00
                .dd1    $e0
                .dd1    $a0
                .dd1    $60
                .dd1    $f4
                .dd1    $cc
                .dd1    $88
                .dd1    $18
                .dd1    $0c
                .dd1    $04
                .fill   102,$00
                .dd1    $25
                .dd1    $ff
                .dd1    $00
                .dd1    $00
                .dd1    $41
                .str    ↑“ `iw[”
                .dd1    $00
                .dd1    $ec
                .dd1    $60
                .dd1    $80
                .dd1    $c0
                .dd1    $00
                .dd1    $00
                .dd1    $ff
                .dd1    $00
                .dd1    $00
                .dd1    $09
                .dd1    $0c
                .dd1    $54
                .dd1    $99
                .dd1    $be
                .dd1    $db
                .fill   5,$00
                .dd1    $1c
                .dd1    $92
                .dd1    $02
                .dd1    $00
                .dd1    $00
                .dd1    $01
                .dd1    $06
                .dd1    $0b
                .dd1    $53
                .dd1    $b7
                .dd1    $db
                .fill   5,$00
                .dd1    $03
                .dd1    $25
                .dd1    $ff
                .dd1    $03
                .dd1    $e0
                .dd1    $6d
                .dd1    $90
                .str    ↑“TY~[”
                .fill   5,$00
                .dd1    $fc
                .dd1    $00
                .dd1    $e0
                .dd1    $00
                .dd1    $00
                .dd1    $42
                .dd1    $82
                .str    ↑“CkS[”
                .fill   5,$00
                .dd1    $e3
                .dd1    $00
                .dd1    $93
                .dd1    $00
                .dd1    $00
                .dd1    $0a
                .dd1    $12
                .dd1    $16
                .dd1    $5b
                .dd1    $bb
                .dd1    $db
                .fill   5,$00
                .dd1    $17
                .dd1    $25
                .dd1    $e0
                .dd1    $00
                .dd1    $00
                .dd1    $45
                .str    ↑“,puz”
                .dd1    $ff
                .fill   5,$00
                .dd1    $8c
                .dd1    $25
                .dd1    $93
                .dd1    $00
                .dd1    $00
                .dd1    $25
                .dd1    $49
                .dd1    $92
                .dd1    $b6
                .dd1    $b7
                .dd1    $db
                .fill   6,$00
                .dd1    $a5
                .dd1    $08
                .dd1    $c9
                .dd1    $fb
                .dd1    $d0
                .dd1    $03
                .dd1    $20
                .dd1    $91
                .dd1    $c3
                .dd1    $a5
                .dd1    $08
                .dd1    $c9
                .dd1    $ef
                .dd1    $d0
                .dd1    $03
                .dd1    $20
                .dd1    $91
                .dd1    $c3
                .dd1    $60
                .dd1    $ad
                .dd1    $41
                .dd1    $06
                .dd1    $18
                .dd1    $69
                .dd1    $01
                .dd1    $29
                .dd1    $07
                .dd1    $8d
                .dd1    $41
                .dd1    $06
                .dd1    $aa
                .dd1    $bd
                .dd1    $35
                .dd1    $e1
                .dd1    $8d
                .dd1    $fb
                .dd1    $20
                .dd1    $a5
                .dd1    $11
                .dd1    $d0
                .dd1    $12
                .dd1    $ad
                .dd1    $42
                .dd1    $06
                .dd1    $18
                .dd1    $69
                .dd1    $01
                .dd1    $29
                .dd1    $07
                .dd1    $8d
                .dd1    $42
                .dd1    $06
                .dd1    $aa
                .dd1    $bd
                .dd1    $3d
                .dd1    $e1
                .dd1    $8d
                .dd1    $f6
                .dd1    $20
                .dd1    $60
                .dd1    $00
                .dd1    $e3
                .dd1    $03
                .dd1    $ff
                .dd1    $1c
                .dd1    $e0
                .dd1    $1f
                .dd1    $fc
                .dd1    $92
                .str    ↑“2RrrR2”
                .dd1    $92
                .dd1    $a6
                .dd1    $45
                .str    ↑“=}a”,$8d
                .dd1    $53
                .dd1    $06
                .dd1    $bd
                .dd1    $00
                .dd1    $e2
                .dd1    $8d
                .dd1    $54
                .dd1    $06
                .dd1    $ad
                .dd1    $70
                .dd1    $06
                .dd1    $f0
                .dd1    $51
                .dd1    $a2
                .dd1    $00
                .dd1    $8a
                .dd1    $0a
                .dd1    $a8
                .dd1    $b9
                .dd1    $03
                .dd1    $e2
                .dd1    $85
                .dd1    $5a
                .dd1    $b9
                .dd1    $04
                .dd1    $e2
                .dd1    $85
                .dd1    $5b
                .dd1    $ec
                .dd1    $70
                .dd1    $06
                .dd1    $d0
                .dd1    $12
                .dd1    $ad
                .dd1    $71
                .dd1    $06
                .dd1    $29
                .dd1    $03
                .dd1    $d0
                .dd1    $05
                .dd1    $a9
                .dd1    $ff
                .dd1    $b8
                .dd1    $50
                .dd1    $03
                .dd1    $ad
                .dd1    $53
                .dd1    $06
                .dd1    $b8
                .dd1    $50
                .dd1    $03
                .dd1    $ad
                .dd1    $54
                .dd1    $06
                .dd1    $a0
                .dd1    $00
                .dd1    $91
                .dd1    $5a
                .dd1    $e8
                .dd1    $e0
                .dd1    $06
                .dd1    $d0
                .dd1    $d0
                .dd1    $ce
                .dd1    $71
                .dd1    $06
                .dd1    $ad
                .dd1    $71
                .dd1    $06
                .dd1    $d0
                .dd1    $14
                .dd1    $ad
                .dd1    $70
                .dd1    $06
                .dd1    $c9
                .dd1    $01
                .dd1    $d0
                .dd1    $08
                .dd1    $a9
                .dd1    $64
                .dd1    $8d
                .dd1    $71
                .dd1    $06
                .dd1    $b8
                .dd1    $50
                .dd1    $05
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $70
                .dd1    $06
                .dd1    $b8
                .dd1    $50
                .dd1    $53
                .dd1    $ad
                .dd1    $72
                .dd1    $06
                .dd1    $f0
                .dd1    $4e
                .dd1    $a2
                .dd1    $00
                .dd1    $8a
                .dd1    $0a
                .dd1    $a8
                .dd1    $b9
                .dd1    $0f
                .dd1    $e2
                .dd1    $85
                .dd1    $5a
                .dd1    $b9
                .dd1    $10
                .dd1    $e2
                .dd1    $85
                .dd1    $5b
                .dd1    $ec
                .dd1    $72
                .dd1    $06
                .dd1    $d0
                .dd1    $12
                .dd1    $ad
                .dd1    $73
                .dd1    $06
                .dd1    $29
                .dd1    $03
                .dd1    $d0
                .dd1    $05
                .dd1    $a9
                .dd1    $ff
                .dd1    $b8
                .dd1    $50
                .dd1    $03
                .dd1    $ad
                .dd1    $53
                .dd1    $06
                .dd1    $b8
                .dd1    $50
                .dd1    $03
                .dd1    $ad
                .dd1    $54
                .dd1    $06
                .dd1    $a0
                .dd1    $00
                .dd1    $91
                .dd1    $5a
                .dd1    $e8
                .dd1    $e0
                .dd1    $06
                .dd1    $d0
                .dd1    $d0
                .dd1    $ce
                .dd1    $73
                .dd1    $06
                .dd1    $ad
                .dd1    $73
                .dd1    $06
                .dd1    $d0
                .dd1    $14
                .dd1    $ad
                .dd1    $72
                .dd1    $06
                .dd1    $c9
                .dd1    $01
                .dd1    $d0
                .dd1    $08
                .dd1    $a9
                .dd1    $64
                .dd1    $8d
                .dd1    $73
                .dd1    $06
                .dd1    $b8
                .dd1    $50
                .dd1    $05
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $72
                .dd1    $06
                .dd1    $60
                .dd1    $02
                .dd1    $25
                .dd1    $44
                .dd1    $92
                .dd1    $6d
                .dd1    $8d
                .dd1    $10
                .dd1    $20
                .dd1    $11
                .dd1    $20
                .dd1    $12
                .dd1    $20
                .dd1    $15
                .dd1    $20
                .dd1    $17
                .dd1    $20
                .dd1    $19
                .str    “   ! " % ' ) ”
                .dd1    $ad
                .dd1    $c6
                .dd1    $06
                .dd1    $f0
                .dd1    $08
                .dd1    $20
                .dd1    $6c
                .dd1    $e3
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $c6
                .dd1    $06
                .dd1    $a5
                .dd1    $08
                .dd1    $f0
                .dd1    $01
                .dd1    $60
                .dd1    $a5
                .dd1    $2d
                .dd1    $f0
                .dd1    $01
                .dd1    $60
                .dd1    $a5
                .dd1    $43
                .dd1    $f0
                .dd1    $01
                .dd1    $60
                .dd1    $a5
                .dd1    $0b
                .dd1    $c9
                .dd1    $01
                .dd1    $f0
                .dd1    $01
                .dd1    $60
                .dd1    $18
                .dd1    $ad
                .dd1    $9b
                .dd1    $06
                .dd1    $6d
                .dd1    $9c
                .dd1    $06
                .dd1    $f0
                .dd1    $01
                .dd1    $60
                .dd1    $a5
                .dd1    $0f
                .dd1    $29
                .dd1    $0f
                .dd1    $f0
                .dd1    $01
                .dd1    $60
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $9a
                .dd1    $06
                .dd1    $a5
                .dd1    $35
                .dd1    $f0
                .dd1    $03
                .dd1    $4c
                .dd1    $9b
                .dd1    $e2
                .dd1    $a5
                .dd1    $36
                .dd1    $f0
                .dd1    $03
                .dd1    $4c
                .dd1    $9b
                .dd1    $e2
                .dd1    $a5
                .dd1    $30
                .dd1    $c5
                .dd1    $32
                .dd1    $b0
                .dd1    $05
                .dd1    $a9
                .dd1    $01
                .dd1    $8d
                .dd1    $9a
                .dd1    $06
                .dd1    $a5
                .dd1    $32
                .dd1    $c5
                .dd1    $30
                .dd1    $b0
                .dd1    $05
                .dd1    $a9
                .dd1    $02
                .dd1    $8d
                .dd1    $9a
                .dd1    $06
                .dd1    $ad
                .dd1    $9a
                .dd1    $06
                .dd1    $d0
                .dd1    $16
                .dd1    $a5
                .dd1    $31
                .dd1    $c5
                .dd1    $33
                .dd1    $b0
                .dd1    $05
                .dd1    $a9
                .dd1    $01
                .dd1    $8d
                .dd1    $9a
                .dd1    $06
                .dd1    $a5
                .dd1    $33
                .dd1    $c5
                .dd1    $31
                .dd1    $b0
                .dd1    $05
                .dd1    $a9
                .dd1    $02
                .dd1    $8d
                .dd1    $9a
                .dd1    $06
                .dd1    $a6
                .dd1    $45
                .dd1    $bd
                .dd1    $00
                .dd1    $e2
                .dd1    $8d
                .dd1    $54
                .dd1    $06
                .dd1    $ad
                .dd1    $9a
                .dd1    $06
                .dd1    $c9
                .dd1    $00
                .dd1    $d0
                .dd1    $1e
                .dd1    $a2
                .dd1    $00
                .dd1    $8a
                .dd1    $0a
                .str    ↑“*=}b”
                .dd1    $85
                .dd1    $47
                .dd1    $bd
                .dd1    $fe
                .dd1    $e2
                .dd1    $85
                .dd1    $48
                .dd1    $ad
                .dd1    $54
                .dd1    $06
                .dd1    $a0
                .dd1    $00
                .dd1    $91
                .dd1    $47
                .dd1    $8a
                .dd1    $4a
                .dd1    $aa
                .dd1    $e8
                .dd1    $e0
                .dd1    $0a
                .dd1    $90
                .dd1    $e4
                .dd1    $ad
                .dd1    $9a
                .dd1    $06
                .dd1    $c9
                .dd1    $01
                .dd1    $d0
                .dd1    $17
                .dd1    $a9
                .dd1    $80
                .dd1    $8d
                .dd1    $54
                .dd1    $06
                .dd1    $a2
                .dd1    $00
                .dd1    $8a
                .dd1    $0a
                .str    ↑“*=}b”
                .dd1    $85
                .dd1    $47
                .dd1    $bd
                .dd1    $fe
                .dd1    $e2
                .dd1    $20
                .dd1    $1d
                .dd1    $e3
                .dd1    $90
                .dd1    $f0
                .dd1    $ad
                .dd1    $9a
                .dd1    $06
                .dd1    $c9
                .dd1    $02
                .dd1    $d0
                .dd1    $17
                .dd1    $a9
                .dd1    $02
                .dd1    $8d
                .dd1    $54
                .dd1    $06
                .dd1    $a2
                .dd1    $00
                .dd1    $8a
                .dd1    $0a
                .dd1    $aa
                .dd1    $bd
                .dd1    $0d
                .dd1    $e3
                .dd1    $85
                .dd1    $47
                .dd1    $bd
                .dd1    $0e
                .dd1    $e3
                .dd1    $20
                .dd1    $1d
                .dd1    $e3
                .dd1    $90
                .dd1    $f0
                .dd1    $60
                .dd1    $1a
                .dd1    $20
                .dd1    $2a
                .dd1    $20
                .dd1    $1c
                .dd1    $20
                .dd1    $1e
                .dd1    $20
                .dd1    $1f
                .str    “ , . / ”
                .dd1    $1a
                .str    “ * , . / ”
                .dd1    $1c
                .dd1    $20
                .dd1    $1e
                .dd1    $20
                .dd1    $1f
                .dd1    $20
                .dd1    $85
                .dd1    $48
                .dd1    $8a
                .dd1    $4a
                .dd1    $aa
                .dd1    $e0
                .dd1    $02
                .dd1    $b0
                .dd1    $0a
                .dd1    $ad
                .dd1    $54
                .dd1    $06
                .dd1    $a0
                .dd1    $00
                .dd1    $91
                .dd1    $47
                .dd1    $b8
                .dd1    $50
                .dd1    $38
                .dd1    $e0
                .dd1    $05
                .dd1    $90
                .dd1    $0c
                .dd1    $a4
                .dd1    $45
                .dd1    $b9
                .dd1    $00
                .dd1    $e2
                .dd1    $a0
                .dd1    $00
                .dd1    $91
                .dd1    $47
                .dd1    $b8
                .dd1    $50
                .dd1    $28
                .dd1    $a5
                .dd1    $0f
                .str    “JJJJ)”
                .dd1    $03
                .dd1    $18
                .dd1    $69
                .dd1    $02
                .dd1    $8d
                .dd1    $53
                .dd1    $06
                .dd1    $ec
                .dd1    $53
                .dd1    $06
                .dd1    $d0
                .dd1    $08
                .dd1    $ad
                .dd1    $54
                .dd1    $06
                .dd1    $85
                .dd1    $49
                .dd1    $b8
                .dd1    $50
                .dd1    $07
                .dd1    $a4
                .dd1    $45
                .dd1    $b9
                .dd1    $00
                .dd1    $e2
                .dd1    $85
                .dd1    $49
                .dd1    $a5
                .dd1    $49
                .dd1    $a0
                .dd1    $00
                .dd1    $91
                .dd1    $47
                .dd1    $e8
                .dd1    $e0
                .dd1    $08
                .dd1    $60
                .dd1    $8a
                .dd1    $48
                .dd1    $a6
                .dd1    $45
                .dd1    $bd
                .dd1    $00
                .dd1    $e2
                .dd1    $8d
                .dd1    $c2
                .dd1    $06
                .dd1    $a2
                .dd1    $00
                .dd1    $8a
                .dd1    $0a
                .str    ↑“*=}b”
                .dd1    $85
                .dd1    $47
                .dd1    $bd
                .dd1    $fe
                .dd1    $e2
                .dd1    $85
                .dd1    $48
                .dd1    $ad
                .dd1    $c2
                .dd1    $06
                .dd1    $a0
                .dd1    $00
                .dd1    $91
                .dd1    $47
                .dd1    $8a
                .dd1    $4a
                .dd1    $aa
                .dd1    $e8
                .dd1    $e0
                .dd1    $0a
                .dd1    $90
                .dd1    $e4
                .dd1    $68
                .dd1    $aa
                .dd1    $a5
                .dd1    $0f
                .dd1    $29
                .dd1    $01
                .dd1    $d0
                .dd1    $35
                .dd1    $a5
                .dd1    $77
                .dd1    $f0
                .dd1    $2e
                .dd1    $ad
                .dd1    $0e
                .dd1    $e4
                .dd1    $85
                .dd1    $5a
                .dd1    $ad
                .dd1    $0f
                .dd1    $e4
                .dd1    $85
                .dd1    $5b
                .dd1    $ad
                .dd1    $15
                .dd1    $06
                .dd1    $c9
                .dd1    $01
                .dd1    $90
                .dd1    $1d
                .dd1    $a2
                .dd1    $00
                .dd1    $86
                .dd1    $47
                .dd1    $ad
                .dd1    $15
                .dd1    $06
                .dd1    $38
                .dd1    $e9
                .dd1    $01
                .dd1    $a8
                .dd1    $bd
                .dd1    $04
                .dd1    $e4
                .dd1    $c4
                .dd1    $47
                .dd1    $b0
                .dd1    $02
                .dd1    $a9
                .dd1    $00
                .dd1    $a4
                .dd1    $47
                .dd1    $91
                .dd1    $5a
                .dd1    $e8
                .dd1    $e0
                .dd1    $09
                .dd1    $90
                .dd1    $e5
                .dd1    $b8
                .dd1    $50
                .dd1    $32
                .dd1    $a5
                .dd1    $78
                .dd1    $f0
                .dd1    $2e
                .dd1    $ad
                .dd1    $17
                .dd1    $06
                .dd1    $c9
                .dd1    $01
                .dd1    $90
                .dd1    $27
                .dd1    $ad
                .dd1    $10
                .dd1    $e4
                .dd1    $85
                .dd1    $5a
                .dd1    $ad
                .dd1    $11
                .dd1    $e4
                .dd1    $85
                .dd1    $5b
                .dd1    $a2
                .dd1    $00
                .dd1    $86
                .dd1    $47
                .dd1    $ad
                .dd1    $17
                .dd1    $06
                .dd1    $38
                .dd1    $e9
                .dd1    $01
                .dd1    $a8
                .dd1    $bd
                .dd1    $04
                .dd1    $e4
                .dd1    $c4
                .dd1    $47
                .dd1    $b0
                .dd1    $02
                .dd1    $a9
                .dd1    $00
                .dd1    $a4
                .dd1    $47
                .dd1    $91
                .dd1    $5a
                .dd1    $e8
                .dd1    $e0
                .dd1    $09
                .dd1    $90
                .dd1    $e5
                .dd1    $60
                .dd1    $03
                .dd1    $1f
                .dd1    $1c
                .dd1    $5c
                .str    ↑“|xph``”
                .str    “1 A ”
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $4c
                .dd1    $06
                .dd1    $a2
                .dd1    $00
                .dd1    $20
                .dd1    $28
                .dd1    $e4
                .dd1    $60
                .dd1    $a9
                .dd1    $18
                .dd1    $8d
                .dd1    $4c
                .dd1    $06
                .dd1    $a2
                .dd1    $01
                .dd1    $20
                .dd1    $28
                .dd1    $e4
                .dd1    $60
                .dd1    $a5
                .dd1    $0f
                .str    “JJ)”,$07
                .str    ↑“(9`d”
                .dd1    $85
                .dd1    $49
                .dd1    $a4
                .dd1    $45
                .dd1    $b9
                .dd1    $e8
                .dd1    $e4
                .dd1    $85
                .dd1    $4c
                .dd1    $a4
                .dd1    $45
                .dd1    $b9
                .dd1    $eb
                .dd1    $e4
                .dd1    $85
                .dd1    $4d
                .dd1    $b5
                .dd1    $77
                .dd1    $f0
                .dd1    $45
                .dd1    $b5
                .dd1    $35
                .dd1    $c9
                .dd1    $02
                .dd1    $d0
                .dd1    $3f
                .dd1    $ee
                .dd1    $74
                .dd1    $06
                .dd1    $ad
                .dd1    $74
                .dd1    $06
                .dd1    $c9
                .dd1    $0c
                .dd1    $90
                .dd1    $05
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $74
                .dd1    $06
                .str    ↑“(9Td”
                .dd1    $85
                .dd1    $47
                .dd1    $a2
                .dd1    $00
                .dd1    $8a
                .dd1    $0a
                .dd1    $18
                .dd1    $6d
                .dd1    $4c
                .dd1    $06
                .dd1    $a8
                .dd1    $b9
                .dd1    $8c
                .dd1    $e4
                .dd1    $85
                .dd1    $5a
                .dd1    $b9
                .dd1    $8d
                .dd1    $e4
                .dd1    $85
                .dd1    $5b
                .dd1    $a5
                .dd1    $4c
                .dd1    $e0
                .dd1    $06
                .dd1    $90
                .dd1    $02
                .dd1    $a5
                .dd1    $4d
                .dd1    $e4
                .dd1    $47
                .dd1    $d0
                .dd1    $02
                .dd1    $a5
                .dd1    $49
                .dd1    $a0
                .dd1    $00
                .dd1    $91
                .dd1    $5a
                .dd1    $e8
                .dd1    $e0
                .dd1    $0c
                .dd1    $90
                .dd1    $d8
                .str    “`a b c d e h i j k l n o q r s t u x y z { | ~ ”
                .dd1    $7f
                .str    “ A B C D E H I J K L N O ”
                .dd1    $05
                .dd1    $04
                .dd1    $03
                .dd1    $02
                .dd1    $01
                .dd1    $00
                .dd1    $06
                .dd1    $07
                .dd1    $08
                .dd1    $09
                .dd1    $0a
                .dd1    $0b
                .dd1    $1c
                .dd1    $1f
                .dd1    $03
                .str    ↑“c`p|”
                .dd1    $ff
                .dd1    $4a
                .dd1    $8c
                .str    “i%HI”
                .dd1    $a5
                .dd1    $08
                .dd1    $c9
                .dd1    $fe
                .dd1    $d0
                .dd1    $75
                .dd1    $a5
                .dd1    $0f
                .str    “JJ)”,$07
                .str    ↑“(9`d”
                .dd1    $85
                .dd1    $49
                .dd1    $ee
                .dd1    $74
                .dd1    $06
                .dd1    $ad
                .dd1    $74
                .dd1    $06
                .dd1    $c9
                .dd1    $0c
                .dd1    $90
                .dd1    $05
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $74
                .dd1    $06
                .str    ↑“(9Td”
                .dd1    $85
                .dd1    $47
                .dd1    $a2
                .dd1    $00
                .dd1    $8a
                .dd1    $0a
                .dd1    $a8
                .dd1    $b9
                .dd1    $8c
                .dd1    $e4
                .dd1    $85
                .dd1    $5a
                .dd1    $b9
                .dd1    $8d
                .dd1    $e4
                .dd1    $85
                .dd1    $5b
                .dd1    $ad
                .dd1    $8c
                .dd1    $06
                .dd1    $c9
                .dd1    $01
                .dd1    $d0
                .dd1    $0d
                .dd1    $b9
                .dd1    $a4
                .dd1    $e4
                .dd1    $85
                .dd1    $5a
                .dd1    $b9
                .dd1    $a5
                .dd1    $e4
                .dd1    $85
                .dd1    $5b
                .dd1    $b8
                .dd1    $50
                .dd1    $11
                .dd1    $ad
                .dd1    $8c
                .dd1    $06
                .dd1    $c9
                .dd1    $02
                .dd1    $d0
                .dd1    $0a
                .dd1    $b9
                .dd1    $bc
                .dd1    $e4
                .dd1    $85
                .dd1    $5a
                .dd1    $b9
                .dd1    $bd
                .dd1    $e4
                .dd1    $85
                .dd1    $5b
                .str    ↑“-hd`”
                .dd1    $06
                .dd1    $90
                .dd1    $03
                .str    ↑“-kd$”
                .dd1    $46
                .dd1    $cc
                .dd1    $8c
                .dd1    $06
                .dd1    $d0
                .dd1    $06
                .dd1    $e4
                .dd1    $47
                .dd1    $d0
                .dd1    $02
                .dd1    $a5
                .dd1    $49
                .dd1    $a0
                .dd1    $00
                .dd1    $91
                .dd1    $5a
                .dd1    $e8
                .dd1    $e0
                .dd1    $0c
                .dd1    $90
                .dd1    $ae
                .dd1    $a5
                .dd1    $46
                .dd1    $8d
                .dd1    $8c
                .dd1    $06
                .dd1    $60
                .dd1    $a9
                .dd1    $00
                .dd1    $8d
                .dd1    $4c
                .dd1    $06
                .dd1    $a2
                .dd1    $00
                .dd1    $20
                .dd1    $85
                .dd1    $e5
                .dd1    $60
                .dd1    $a9
                .dd1    $18
                .dd1    $8d
                .dd1    $4c
                .dd1    $06
                .dd1    $a2
                .dd1    $01
                .dd1    $20
                .dd1    $85
                .dd1    $e5
                .dd1    $60
                .dd1    $a5
                .dd1    $0f
                .str    “JJ)”,$07
                .str    ↑“(9`d”
                .dd1    $85
                .dd1    $49
                .dd1    $a4
                .dd1    $45
                .dd1    $b9
                .dd1    $e8
                .dd1    $e4
                .dd1    $85
                .dd1    $4c
                .dd1    $a4
                .dd1    $45
                .dd1    $b9
                .dd1    $eb
                .dd1    $e4
                .dd1    $85
                .dd1    $4d
                .dd1    $a5
                .dd1    $77
                .dd1    $f0
                .dd1    $79
                .dd1    $a9
                .dd1    $00
                .dd1    $85
                .dd1    $4a
                .dd1    $85
                .dd1    $4b
                .dd1    $a5
                .dd1    $43
                .dd1    $f0
                .dd1    $06
                .dd1    $a9
                .dd1    $01
                .dd1    $85
                .dd1    $4a
                .dd1    $85
                .dd1    $4b
                .dd1    $bd
                .dd1    $7b
                .dd1    $06
                .dd1    $f0
                .dd1    $03
                .dd1    $de
                .dd1    $7b
                .dd1    $06
                .dd1    $bd
                .dd1    $7b
                .dd1    $06
                .dd1    $f0
                .dd1    $04
                .dd1    $a9
                .dd1    $01
                .dd1    $85
                .dd1    $4b
                .dd1    $bd
                .dd1    $7b
                .dd1    $06
                .dd1    $c9
                .dd1    $01
                .dd1    $d0
                .dd1    $04
                .dd1    $a9
                .dd1    $01
                .dd1    $85
                .dd1    $4a
                .dd1    $b5
                .dd1    $35
                .dd1    $c9
                .dd1    $04
                .dd1    $90
                .dd1    $06
                .dd1    $a9
                .dd1    $01
                .dd1    $85
                .dd1    $4a
                .dd1    $85
                .dd1    $4b
                .dd1    $b5
                .dd1    $35
                .dd1    $c9
                .dd1    $03
                .dd1    $d0
                .dd1    $02
                .dd1    $85
                .dd1    $4b
                .dd1    $a5
                .dd1    $4b
                .dd1    $f0
                .dd1    $35
                .dd1    $fe
                .dd1    $75
                .dd1    $06
                .dd1    $bd
                .dd1    $75
                .dd1    $06
                .dd1    $c9
                .dd1    $06
                .dd1    $90
                .dd1    $05
                .dd1    $a9
                .dd1    $00
                .dd1    $9d
                .dd1    $75
                .dd1    $06
                .dd1    $0a
                .dd1    $a8
                .dd1    $b9
                .dd1    $1d
                .dd1    $e6
                .dd1    $85
                .dd1    $47
                .dd1    $b9
                .dd1    $1e
                .dd1    $e6
                .dd1    $85
                .dd1    $48
                .dd1    $a2
                .dd1    $00
                .dd1    $8a
                .dd1    $0a
                .dd1    $18
                .dd1    $6d
                .dd1    $4c
                .dd1    $06
                .dd1    $a8
                .dd1    $b9
                .dd1    $8c
                .dd1    $e4
                .dd1    $85
                .dd1    $5a
                .dd1    $b9
                .dd1    $8d
                .dd1    $e4
                .dd1    $85
                .dd1    $5b
                .dd1    $20
                .dd1    $29
                .dd1    $e6
                .dd1    $e0
                .dd1    $0c
                .dd1    $90
                .dd1    $e8
                .dd1    $60
                .dd1    $05
                .dd1    $0b
                .dd1    $04
                .dd1    $0a
                .dd1    $03
                .dd1    $09
                .dd1    $02
                .dd1    $08
                .dd1    $01
                .dd1    $07
                .dd1    $00
                .dd1    $06
                .dd1    $a5
                .dd1    $4c
                .dd1    $e0
                .dd1    $06
                .dd1    $90
                .dd1    $02
                .dd1    $a5
                .dd1    $4d
                .dd1    $a4
                .dd1    $4a
                .dd1    $c0
                .dd1    $00
                .dd1    $d0
                .dd1    $0c
                .dd1    $e4
                .dd1    $47
                .dd1    $d0
                .dd1    $02
                .dd1    $a5
                .dd1    $49
                .dd1    $e4
                .dd1    $48
                .dd1    $d0
                .dd1    $02
                .dd1    $a5
                .dd1    $49
                .dd1    $a0
                .dd1    $00
                .dd1    $91
                .dd1    $5a
                .dd1    $e8
                .dd1    $60

LE649           pha
                jsr     LD5C2
                pla
                jmp     $402d

                .dd1    $48
                .dd1    $20
                .dd1    $c2
                .dd1    $d5
                .dd1    $68
                .dd1    $4c
                .dd1    $04
                .dd1    $40

LE659           pha
                jsr     LD5C2
                pla
                jmp     $4141

LE661           sei
                cld
                ldx     #$ff
                txs
                inx
                lda     $6000
                lda     $754f
                lda     $6090
                lda     $7541
                lda     $7543
                lda     $7552
                lda     $6090
                ldy     #$18
                lda     #$30
LE680           sta     $0600,y
                dey
                bpl     LE680
                lda     #$20
                sta     $065b
                sta     $065c
                sta     $065d
                sta     $065e
                sta     $065f
                sta     $0660
                sta     $0661
                sta     $0662
                inx
                stx     $17
                jsr     LEECE
                jsr     LE6AD
                cli
                jmp     L9A45

LE6AD           ldy     #$00
LE6AF           lda     $0979,y
                cmp     #$30
                bcc     LE6F9
                cmp     #$3a
                bcs     LE6F9
                iny
                cpy     #$24
                bcc     LE6AF
                ldy     #$00
LE6C1           lda     $0979,y
                cmp     #$30
                bne     LE6D6
                lda     $097a,y
                cmp     #$30
                bne     LE6D6
                lda     $097b,y
                cmp     #$37
                bcc     LE6F9
LE6D6           tya
                clc
                adc     #$06
                tay
                cpy     #$24
                bcc     LE6C1
                ldy     #$00
LE6E1           lda     $09d9,y
                cmp     #$20
                beq     LE6F0
                cmp     #$41
                bcc     LE6F9
                cmp     #$5b
                bcs     LE6F9
LE6F0           iny
                cpy     #$12
                bcc     LE6E1
                ldy     #$24
                bne     LE700

LE6F9           lda     #$01
                jsr     LF1D4
                ldy     #$00
LE700           sty     $1d
                ldx     $1d
                lda     #$03
                sta     $1b
LE708           lda     LF2FA,y
                lsr     A
                lsr     A
                lsr     A
                lsr     A
                ora     #$30
                sta     $0979,x
                inx
                lda     LF2FA,y
                and     #$0f
                ora     #$30
                sta     $0979,x
                inx
                iny
                dec     $1b
                bne     LE708
                lda     $1d
                lsr     A
                tax
                lda     LF2FA,y
                sta     $09d9,x
                iny
                inx
                lda     LF2FA,y
                sta     $09d9,x
                iny
                inx
                lda     LF2FA,y
                sta     $09d9,x
                iny
                inx
                cpy     #$60
                bcc     LE700
                lda     #$80
                sta     $0663
                sta     $0664
                rts

LE74E           .dd1    $82
LE74F           .dd1    $11
                .dd1    $b6
                .dd1    $11
                .dd1    $88
                .dd1    $12
                .dd1    $b8
                .dd1    $12
LE756           .dd1    $02
LE757           .dd1    $0d
                .dd1    $02
                .dd1    $11
                .dd1    $14
                .dd1    $0a
                .dd1    $14
                .dd1    $0a
                .fill   24,$00
LE776           .dd1    $10
LE777           .dd1    $18
                .dd1    $40
                .dd1    $18
LE77A           .dd1    $10
LE77B           .dd1    $1c
                .dd1    $40
                .dd1    $1c

LE77E           stx     $1b
                txa
                asl     A
                asl     A
                tay
                lda     $065b,y
                ora     $065c,y
                ora     $065d,y
                beq     LE793
                cmp     #$20
                bne     LE7C3
LE793           lda     $280a
                and     #$3c
                tax
                php
                sei
                lda     $6000
                lda     $754f
                lda     $60b0
                lda     $7540
                lda     $7542
                lda     $7554
                lda     $60a0
                plp
                lda     $765c,x
                sta     $065b,y
                lda     $765d,x
                sta     $065c,y
                lda     $765e,x
                sta     $065d,y
LE7C3           ldx     $1b
                lda     #$01
                sta     $0665,x
                lda     #$00
                sta     $0667,x
                sta     $0669,x
                lda     #$50
                sta     $066b,x
                txa
                clc
                adc     #$52
                jsr     LD670
                lda     #$0d
                jsr     LE659
                rts

LE7E4           stx     $1b
                lda     $066b,x
                beq     LE7F5
                ldy     $12
                bne     LE7F5
                dec     $066b,x
                jsr     LE90A
LE7F5           lda     $0669,x
                cmp     #$03
                bcs     LE801
                lda     $066b,x
                bne     LE804
LE801           jmp     LE973

LE804           txa
                asl     A
                asl     A
                adc     $0669,x
                tay
                lda     $29,x
                and     #$01
                beq     LE82D
                lda     $065b,y
                cmp     #$3f
                beq     LE81D
                inc     $0669,x
                bne     LE82A
LE81D           lda     $0669,x
                beq     LE82A
                lda     #$20
                sta     $065b,y
                dec     $0669,x
LE82A           clv
                bvc     LE879

LE82D           lda     $29,x
                and     #$0c
                beq     LE84A
                lda     #$00
                sta     $0667,x
                lda     $29,x
                and     #$04
                beq     LE844
                jmp     LE8AC

                .dd1    $b8
                .dd1    $50
                .dd1    $03

LE844           jmp     LE8CF

                .dd1    $b8
                .dd1    $50
                .dd1    $2f

LE84A           lda     $27,x
                and     #$0e
                beq     LE874
                lda     $0667,x
                clc
                adc     #$01
                sta     $0667,x
                cmp     #$0c
                bcc     LE871
                lda     #$00
                sta     $0667,x
                lda     $27,x
                and     #$04
                beq     LE86E
                jmp     LE8AC

                .dd1    $b8
                .dd1    $50
                .dd1    $03

LE86E           jmp     LE8CF

LE871           clv
                bvc     LE879

LE874           lda     #$00
                sta     $0667,x
LE879           lda     $0669,x
                sta     $1c
                txa
                asl     A
                tay
                lda     LE776,y
                sta     $02
                lda     LE777,y
                sta     $03
                tya
                asl     A
                tax
                ldy     #$00
LE890           lda     $065b,x
                sta     ($02),y
                inc     $02
                cpy     $1c
                bne     LE89F
                lda     #$80
                bne     LE8A1

LE89F           lda     #$90
LE8A1           sta     ($02),y
                inx
                iny
                cpy     #$03
                bcc     LE890
                ldx     $1b
                rts

LE8AC           lda     $065b,y
                cmp     #$5a
                bcc     LE8B7
                lda     #$3f
                bne     LE8CA

LE8B7           cmp     #$3f
                bne     LE8BF
                lda     #$20
                bne     LE8CA

LE8BF           cmp     #$20
                bne     LE8C7
                lda     #$41
                bne     LE8CA

LE8C7           clc
                adc     #$01
LE8CA           sta     $065b,y
                bne     LE8F0
LE8CF           lda     $065b,y
                cmp     #$41
                bne     LE8DA
                lda     #$20
                bne     LE8ED

LE8DA           cmp     #$20
                bne     LE8E2
                lda     #$3f
                bne     LE8ED

LE8E2           cmp     #$3f
                bne     LE8EA
                lda     #$5a
                bne     LE8ED

LE8EA           sec
                sbc     #$01
LE8ED           sta     $065b,y
LE8F0           ldx     $1b
                lda     $0665,x
                beq     LE905
                lda     #$00
                sta     $0665,x
                lda     $066b,x
                clc
                adc     #$a0
                sta     $066b,x
LE905           lda     #$15
                jmp     LE659

LE90A           cpx     #$00
                bne     LE912
                lda     #$c0
                bne     LE914

LE912           lda     #$d0
LE914           sta     $05
                txa
                asl     A
                tay
                lda     LE77A,y
                sta     $02
                lda     LE77B,y
                sta     $03
                ldy     #$00
                lda     $066b,x
                lsr     A
                lsr     A
                lsr     A
                cmp     #$1e
                bcc     LE938
                lda     #$33
                sta     ($02),y
                lda     #$1e
                clv
                bvc     LE958

LE938           cmp     #$14
                bcc     LE945
                lda     #$32
                sta     ($02),y
                lda     #$14
                clv
                bvc     LE958

LE945           cmp     #$0a
                bcc     LE952
                lda     #$31
                sta     ($02),y
                lda     #$0a
                clv
                bvc     LE958

LE952           lda     #$20
                sta     ($02),y
                lda     #$00
LE958           sta     $1f
                iny
                lda     $05
                sta     ($02),y
                iny
                lda     $066b,x
                lsr     A
                lsr     A
                lsr     A
                sec
                sbc     $1f
                ora     #$30
                sta     ($02),y
                iny
                lda     $05
                sta     ($02),y
                rts

LE973           jsr     LEAD0
                lda     $0663,x
                bpl     LE97C
                rts

LE97C           tay
                txa
                asl     A
                asl     A
                tax
                lda     $065b,x
                cmp     #$3f
                bne     LE98D
                lda     #$20
                sta     $065b,x
LE98D           sta     $09d9,y
                sta     $0803
                lda     $065c,x
                cmp     #$3f
                bne     LE99F
                lda     #$20
                sta     $065c,x
LE99F           sta     $09da,y
                sta     $0804
                lda     $065d,x
                cmp     #$3f
                bne     LE9B1
                lda     #$20
                sta     $065d,x
LE9B1           sta     $09db,y
                sta     $0805
                txa
                lsr     A
                lsr     A
                tay
                lda     $0663,y
                eor     #$ff
                sta     $0663,y
                eor     #$ff
                cmp     #$24
                bcs     LE9F1
                txa
                sta     $1b
                lsr     A
                adc     $1b
                tax
                ldy     #$00
LE9D2           lda     $0600,x
                asl     A
                asl     A
                asl     A
                asl     A
                sta     $1c
                lda     $0601,x
                and     #$0f
                ora     $1c
                sta     $0800,y
                iny
                inx
                inx
                cpy     #$03
                bcc     LE9D2
                jsr     LEFA1
                ldx     $1b
LE9F1           txa
                lsr     A
                lsr     A
                tax
                eor     #$01
                tay
                lda     $0663,y
                bpl     LEA14
                cmp     #$80
                beq     LEA14
                cmp     $0663,x
                beq     LEA08
                bcs     LEA14
LEA08           sec
                sbc     #$03
                cmp     #$a5
                bcs     LEA11
                lda     #$80
LEA11           sta     $0663,y
LEA14           rts

LEA15           bit     $0b
                bpl     LEA24
                txa
                eor     #$01
                tax
                jsr     LEA24
                txa
                eor     #$01
                tax
LEA24           stx     $1b
                txa
                asl     A
                adc     $1b
                asl     A
                tay
                lda     $0619
                cmp     #$03
                bcc     LEA3E
                tya
                beq     LEA3E
                ldx     $1b
                lda     #$80
                sta     $0663,x
                rts

LEA3E           ldx     #$5a
LEA40           lda     $0605,y
                cmp     $097e,x
                lda     $0604,y
                sbc     $097d,x
                lda     $0603,y
                sbc     $097c,x
                lda     $0602,y
                sbc     $097b,x
                lda     $0601,y
                sbc     $097a,x
                lda     $0600,y
                sbc     $0979,x
                bcc     LEA6C
                txa
                sbc     #$06
                tax
                bcs     LEA40
LEA6C           txa
                clc
                adc     #$06
                cmp     #$60
                beq     LEAC8
                sta     $1c
                ldx     #$5a
                cpx     $1c
                beq     LEA9C
LEA7C           dex
                lda     $0979,x
                sta     $097f,x
                cpx     $1c
                bne     LEA7C
                lda     $1c
                lsr     A
                sta     $1c
                ldx     #$2d
LEA8E           dex
                lda     $09d9,x
                sta     $09dc,x
                cpx     $1c
                bne     LEA8E
                txa
                asl     A
                tax
LEA9C           lda     $0605,y
                sta     $097e,x
                lda     $0604,y
                sta     $097d,x
                lda     $0603,y
                sta     $097c,x
                lda     $0602,y
                sta     $097b,x
                lda     $0601,y
                sta     $097a,x
                lda     $0600,y
                sta     $0979,x
                txa
                lsr     A
                ldx     $1b
                sta     $0663,x
                rts

LEAC8           ldx     $1b
                lda     #$80
                sta     $0663,x
                rts

LEAD0           stx     $1b
                txa
                asl     A
                adc     $1b
                asl     A
                tay
                ldx     #$5a
LEADA           lda     $0605,y
                cmp     $097e,x
                lda     $0604,y
                sbc     $097d,x
                lda     $0603,y
                sbc     $097c,x
                lda     $0602,y
                sbc     $097b,x
                lda     $0601,y
                sbc     $097a,x
                lda     $0600,y
                sbc     $0979,x
                bcc     LEB06
                txa
                sbc     #$06
                tax
                bcs     LEADA
LEB06           txa
                clc
                adc     #$06
                cmp     #$60
                beq     LEB15
                ldx     $1b
                lsr     A
                sta     $0663,x
                rts

LEB15           ldx     $1b
                lda     #$80
                sta     $0663,x
                rts

                .dd1    $20
                .dd1    $28
                .dd1    $eb
                .dd1    $20
                .dd1    $8c
                .dd1    $eb
                .dd1    $18
                .dd1    $60
LEB25           .dd1    $00
LEB26           .dd1    $80
LEB27           .dd1    $05
                .dd1    $c6
                .dd1    $60
                .dd1    $d0
                .dd1    $2f
                .dd1    $a9
                .dd1    $fa
                .dd1    $85
                .dd1    $60
                .dd1    $a5
                .dd1    $08
                .dd1    $d0
                .dd1    $0e
                .dd1    $a2
                .dd1    $00
                .dd1    $b5
                .dd1    $77
                .dd1    $f0
                .dd1    $03
                .dd1    $20
                .dd1    $5c
                .dd1    $eb
                .dd1    $e8
                .dd1    $e0
                .dd1    $02
                .dd1    $d0
                .dd1    $f4
                .dd1    $a2
                .dd1    $00
                .dd1    $a5
                .dd1    $08
                .dd1    $d0
                .dd1    $10
                .dd1    $a5
                .dd1    $77
                .dd1    $05
                .dd1    $78
                .dd1    $f0
                .dd1    $0a
                .dd1    $a2
                .dd1    $04
                .dd1    $a5
                .dd1    $77
                .dd1    $25
                .dd1    $78
                .dd1    $f0
                .dd1    $02
                .dd1    $a2
                .dd1    $08
                .dd1    $20
                .dd1    $6f
                .dd1    $eb
                .dd1    $60
                .dd1    $18
                .dd1    $bd
                .dd1    $c7
                .dd1    $06
                .dd1    $69
                .dd1    $01
                .dd1    $c9
                .dd1    $3c
                .dd1    $90
                .dd1    $05
                .dd1    $fe
                .dd1    $c9
                .dd1    $06
                .dd1    $a9
                .dd1    $00
                .dd1    $9d
                .dd1    $c7
                .dd1    $06
                .dd1    $60
                .dd1    $bd
                .dd1    $ce
                .dd1    $06
                .dd1    $18
                .dd1    $69
                .dd1    $01
                .dd1    $c9
                .dd1    $3c
                .dd1    $90
                .dd1    $0f
                .dd1    $fe
                .dd1    $cd
                .dd1    $06
                .dd1    $d0
                .dd1    $08
                .dd1    $fe
                .dd1    $cc
                .dd1    $06
                .dd1    $d0
                .dd1    $03
                .dd1    $fe
                .dd1    $cb
                .dd1    $06
                .dd1    $a9
                .dd1    $00
                .dd1    $9d
                .dd1    $ce
                .dd1    $06
                .dd1    $60
                .dd1    $ad
                .dd1    $43
                .dd1    $06
                .dd1    $f0
                .dd1    $05
                .dd1    $ce
                .dd1    $43
                .dd1    $06
                .dd1    $d0
                .dd1    $29
                .dd1    $20
                .dd1    $c0
                .dd1    $eb
                .dd1    $b0
                .dd1    $1f
                .dd1    $a6
                .dd1    $55
                .dd1    $e4
                .dd1    $54
                .dd1    $f0
                .dd1    $19
                .dd1    $bd
                .dd1    $20
                .dd1    $08
                .dd1    $e8
                .dd1    $48
                .dd1    $bd
                .dd1    $20
                .dd1    $08
                .dd1    $e8
                .dd1    $a8
                .dd1    $68
                .dd1    $8d
                .dd1    $00
                .dd1    $34
                .dd1    $99
                .dd1    $e0
                .dd1    $25
                .dd1    $e0
                .dd1    $28
                .dd1    $90
                .dd1    $02
                .dd1    $a2
                .dd1    $00
                .dd1    $86
                .dd1    $55
                .dd1    $a9
                .dd1    $04
                .dd1    $8d
                .dd1    $43
                .dd1    $06
                .dd1    $60
                .dd1    $a4
                .dd1    $6e
                .dd1    $c0
                .dd1    $ff
                .dd1    $f0
                .dd1    $36
                .dd1    $b9
                .dd1    $fb
                .dd1    $08
                .dd1    $d1
                .dd1    $72
                .dd1    $f0
                .dd1    $1a
                .dd1    $e6
                .dd1    $6f
                .dd1    $a5
                .dd1    $6f
                .dd1    $c9
                .dd1    $0a
                .dd1    $90
                .dd1    $1d
                .dd1    $a6
                .dd1    $70
                .dd1    $bd
                .dd1    $84
                .dd1    $08
                .str    “JJJJ”
                .dd1    $85
                .dd1    $74
                .dd1    $a9
                .dd1    $ff
                .dd1    $9d
                .dd1    $84
                .dd1    $08
                .dd1    $d0
                .dd1    $38
                .dd1    $88
                .dd1    $84
                .dd1    $6e
                .dd1    $c0
                .dd1    $ff
                .dd1    $f0
                .dd1    $0e
                .dd1    $a9
                .dd1    $00
                .dd1    $85
                .dd1    $6f
                .dd1    $b9
                .dd1    $fb
                .dd1    $08
                .dd1    $8d
                .dd1    $00
                .dd1    $34
                .dd1    $91
                .dd1    $72
                .dd1    $38
                .dd1    $60
                .dd1    $a6
                .dd1    $6d
                .dd1    $e4
                .dd1    $6c
                .dd1    $d0
                .dd1    $02
                .dd1    $18
                .dd1    $60
                .dd1    $bd
                .dd1    $0b
                .dd1    $09
                .dd1    $85
                .dd1    $74
                .dd1    $20
                .dd1    $96
                .dd1    $ec
                .dd1    $a9
                .dd1    $0f
                .dd1    $85
                .dd1    $6e
                .dd1    $a9
                .dd1    $00
                .dd1    $85
                .dd1    $6f
                .dd1    $a6
                .dd1    $6d
                .dd1    $e8
                .dd1    $e0
                .dd1    $09
                .dd1    $90
                .dd1    $02
                .dd1    $a2
                .dd1    $00
                .dd1    $86
                .dd1    $6d
                .dd1    $20
                .dd1    $3b
                .dd1    $ee
                .dd1    $e0
                .dd1    $ff
                .dd1    $f0
                .dd1    $1f
                .dd1    $a4
                .dd1    $74
                .dd1    $bd
                .dd1    $84
                .dd1    $08
                .dd1    $29
                .dd1    $0f
                .dd1    $85
                .dd1    $69
                .dd1    $b9
                .dd1    $a2
                .dd1    $08
                .dd1    $38
                .dd1    $e5
                .dd1    $69
                .dd1    $b0
                .dd1    $07
                .dd1    $b9
                .dd1    $a2
                .dd1    $08
                .dd1    $09
                .dd1    $10
                .dd1    $e5
                .dd1    $69
                .dd1    $c9
                .dd1    $06
                .dd1    $90
                .dd1    $03
                .dd1    $4c
                .dd1    $6e
                .dd1    $ec
                .dd1    $a4
                .dd1    $71
                .dd1    $b9
                .dd1    $84
                .dd1    $08
                .dd1    $c9
                .dd1    $ff
                .dd1    $f0
                .dd1    $19
                .dd1    $29
                .dd1    $0f
                .dd1    $85
                .dd1    $69
                .dd1    $b9
                .dd1    $84
                .dd1    $08
                .str    “JJJJ”
                .dd1    $aa
                .dd1    $bd
                .dd1    $a2
                .dd1    $08
                .dd1    $c5
                .dd1    $69
                .dd1    $d0
                .dd1    $06
                .dd1    $20
                .dd1    $0e
                .dd1    $ee
                .dd1    $4c
                .dd1    $45
                .dd1    $ec
                .dd1    $98
                .dd1    $48
                .dd1    $20
                .dd1    $0e
                .dd1    $ee
                .dd1    $68
                .dd1    $aa
                .dd1    $ac
                .dd1    $03
                .dd1    $ed
                .dd1    $b9
                .dd1    $fb
                .dd1    $08
                .dd1    $9d
                .dd1    $84
                .dd1    $08
                .dd1    $8a
                .dd1    $85
                .dd1    $70
                .dd1    $20
                .dd1    $23
                .dd1    $ee
                .dd1    $a4
                .dd1    $74
                .dd1    $b9
                .dd1    $a2
                .dd1    $08
                .dd1    $18
                .dd1    $69
                .dd1    $01
                .dd1    $29
                .dd1    $0f
                .dd1    $99
                .dd1    $a2
                .dd1    $08
                .dd1    $a4
                .dd1    $6e
                .dd1    $b9
                .dd1    $fb
                .dd1    $08
                .dd1    $8d
                .dd1    $00
                .dd1    $34
                .dd1    $91
                .dd1    $72
                .dd1    $38
                .dd1    $60

LEC96           stx     $67
                lda     #$00
                sta     $08fb
                sta     $08fc
                sta     $08fd
                sta     $08ff
                sta     $0903
                ldy     $74
                tya
                asl     A
                asl     A
                asl     A
                asl     A
                sta     $68
                lda     $08a2,y
                clc
                adc     #$01
                and     #$0f
                ora     $68
                ldx     LED03
                sta     $08fb,x
                jsr     LED09
                lda     $67
                jsr     LEE1B
                tay
                ldx     #$00
LECCD           lda     LECF9,x
                stx     $67
                tax
                lda     $0914,y
                sta     $08fb,x
                jsr     LED09
                ldx     $67
                iny
                inx
                cpx     #$0a
                bne     LECCD
                lda     $08fb
                eor     $08fc
                eor     $08fd
                eor     $08ff
                eor     $0903
                eor     #$ff
                sta     $08fb
                rts

LECF9           .dd1    $03
                .dd1    $05
                .dd1    $06
                .dd1    $07
                .dd1    $09
                .dd1    $0a
                .dd1    $0b
                .dd1    $0c
                .dd1    $0d
                .dd1    $0e
LED03           .dd1    $0f
                .dd1    $00
                .dd1    $01
                .dd1    $02
                .dd1    $04
                .dd1    $08

LED09           pha
                stx     $68
                lsr     $68
                bcc     LED18
                pla
                pha
                eor     $08fc
                sta     $08fc
LED18           lsr     $68
                bcc     LED24
                pla
                pha
                eor     $08fd
                sta     $08fd
LED24           lsr     $68
                bcc     LED30
                pla
                pha
                eor     $08ff
                sta     $08ff
LED30           lsr     $68
                bcc     LED3C
                pla
                pha
                eor     $0903
                sta     $0903
LED3C           pla
                eor     $08fb
                sta     $08fb
                rts

LED44           txa
                pha
                jsr     LEE23
                ldy     #$00
LED4B           lda     ($72),y
                sta     $08fb,y
                iny
                cpy     #$10
                bne     LED4B
                lda     $08fb
                eor     #$ff
                eor     $08fc
                eor     $08fd
                eor     $08ff
                eor     $0903
                sta     $08fb
                ldy     #$00
LED6B           lda     LECF9,y
                tax
                lda     $08fb,x
                sta     $096e,y
                jsr     LED09
                iny
                cpy     #$0b
                bne     LED6B
                lda     $08fb
                ora     $08fc
                ora     $08fd
                ora     $08ff
                ora     $0903
                beq     LEDEA
                lda     $08fb
                beq     LEDF7
                lda     #$01
                sta     $68
LED97           lda     #$00
                sta     $67
                lda     $0903
                and     $68
                beq     LEDA8
                lda     #$08
                ora     $67
                sta     $67
LEDA8           lda     $08ff
                and     $68
                beq     LEDB5
                lda     #$04
                ora     $67
                sta     $67
LEDB5           lda     $08fd
                and     $68
                beq     LEDC2
                lda     #$02
                ora     $67
                sta     $67
LEDC2           lda     $08fc
                and     $68
                beq     LEDCF
                lda     #$01
                ora     $67
                sta     $67
LEDCF           lda     $08fb
                and     $68
                beq     LEDE6
                ldx     $67
                lda     LEDFE,x
                bmi     LEDF3
                tax
                lda     $096e,x
                eor     $68
                sta     $096e,x
LEDE6           asl     $68
                bcc     LED97
LEDEA           pla
                tax
                lda     $0978
                sta     $0884,x
                rts

LEDF3           lda     $67
                beq     LEDE6
LEDF7           lda     #$ff
                sta     $0978
                bne     LEDEA

LEDFE           .dd1    $ff
                .dd1    $fe
                .dd1    $fd
                .dd1    $00
                .dd1    $fc
                .dd1    $01
                .dd1    $02
                .dd1    $03
                .dd1    $fb
                .dd1    $04
                .dd1    $05
                .dd1    $06
                .dd1    $07
                .dd1    $08
                .dd1    $09
                .dd1    $0a
                .dd1    $e6
                .dd1    $71
                .dd1    $a5
                .dd1    $71
                .dd1    $c9
                .dd1    $1e
                .dd1    $90
                .dd1    $04
                .dd1    $a9
                .dd1    $00
                .dd1    $85
                .dd1    $71
                .dd1    $60

LEE1B           asl     A
                sta     $6a
                asl     A
                asl     A
                adc     $6a
                rts

LEE23           ldx     #$00
                stx     $6a
                asl     A
                asl     A
                asl     A
                rol     $6a
                asl     A
                rol     $6a
                clc
                adc     #$00
                sta     $72
                lda     $6a
                adc     #$24
                sta     $73
                rts

                .dd1    $a2
                .dd1    $1d
                .dd1    $a9
                .dd1    $ff
                .dd1    $85
                .dd1    $69
                .dd1    $bd
                .dd1    $84
                .dd1    $08
                .dd1    $c9
                .dd1    $ff
                .dd1    $f0
                .dd1    $2e
                .dd1    $85
                .str    “hJJJJ”
                .dd1    $c5
                .dd1    $74
                .dd1    $d0
                .dd1    $24
                .dd1    $a4
                .dd1    $69
                .dd1    $c0
                .dd1    $ff
                .dd1    $f0
                .dd1    $1c
                .dd1    $a5
                .dd1    $68
                .dd1    $29
                .dd1    $0f
                .dd1    $85
                .dd1    $68
                .dd1    $b9
                .dd1    $84
                .dd1    $08
                .dd1    $29
                .dd1    $0f
                .dd1    $38
                .dd1    $e5
                .dd1    $68
                .dd1    $b0
                .dd1    $08
                .dd1    $49
                .dd1    $ff
                .dd1    $c9
                .dd1    $08
                .dd1    $b0
                .dd1    $06
                .dd1    $90
                .dd1    $06
                .dd1    $c9
                .dd1    $08
                .dd1    $b0
                .dd1    $02
                .dd1    $86
                .dd1    $69
                .dd1    $ca
                .dd1    $10
                .dd1    $c8
                .dd1    $a6
                .dd1    $69
                .dd1    $60

LEE7C           sta     $66
                txa
                pha
                tya
                pha
                ldx     $6d
                cpx     $6c
                beq     LEE9E
LEE88           lda     $090b,x
                cmp     $66
                bne     LEE93
                cpx     $6d
                bne     LEEAE
LEE93           inx
                cpx     #$09
                bcc     LEE9A
                ldx     #$00
LEE9A           cpx     $6c
                bne     LEE88
LEE9E           lda     $66
                sta     $090b,x
                txa
                inx
                cpx     #$09
                bcc     LEEAB
                ldx     #$00
LEEAB           stx     $6c
                tax
LEEAE           lda     $66
                jsr     LEE1B
                tay
                txa
                jsr     LEE1B
                tax
                lda     #$09
                sta     $66
LEEBD           lda     $08aa,y
                sta     $0914,x
                inx
                iny
                dec     $66
                bpl     LEEBD
                pla
                tay
                pla
                tax
                rts

LEECE           ldx     #$1f
LEED0           lda     $25df,x
                sta     $0847,x
                dex
                bne     LEED0
                jsr     LF044
                lda     #$ff
                sta     $6e
                ldx     #$08
LEEE2           sta     $08a2,x
                dex
                bpl     LEEE2
                ldx     #$4f
                lda     #$00
LEEEC           sta     $08aa,x
                dex
                bpl     LEEEC
                lda     LEB25
                sta     $08bc
                lda     LEB26
                sta     $08ba
                lda     LEB27
                sta     $08bb
                lda     #$00
                tax
                sta     $6c
                sta     $6d
                sta     $6f
                sta     $71
LEF0F           jsr     LED44
                cmp     #$ff
                beq     LEF5A
                sta     $67
                lsr     A
                lsr     A
                lsr     A
                lsr     A
                sta     $68
                tay
                lda     $67
                and     #$0f
                sta     $67
                lda     $08a2,y
                cmp     #$ff
                beq     LEF3D
                sec
                sbc     $67
                bcs     LEF39
                eor     #$ff
                cmp     #$08
                bcs     LEF5A
                bcc     LEF3D

LEF39           cmp     #$08
                bcc     LEF5A
LEF3D           lda     $67
                sta     $08a2,y
                stx     $67
                lda     $68
                jsr     LEE1B
                tax
                ldy     #$00
LEF4C           lda     $096e,y
                sta     $08aa,x
                iny
                inx
                cpy     #$0a
                bne     LEF4C
                ldx     $67
LEF5A           inx
                cpx     #$1e
                bne     LEF0F
                ldy     #$00
                ldx     #$14
LEF63           lda     $08aa,x
                sta     $06cb,y
                inx
                iny
                lda     $08aa,x
                sta     $06cb,y
                inx
                iny
                lda     $08aa,x
                sta     $06cb,y
                inx
                iny
                lda     #$00
                sta     $06cb,y
                iny
                cpy     #$0c
                bcc     LEF63
                lda     #$00
                sta     $54
                sta     $55
                lda     $08ba
                bpl     LEFA0
                lda     $08b8
                ora     $08b9
                bne     LEFA0
                jsr     LF277
                lda     #$01
                jsr     LEE7C
LEFA0           rts

LEFA1           lda     $0803
                jsr     LF0ED
                sta     $0803
                lda     $0804
                jsr     LF0ED
                asl     A
                asl     A
                asl     A
                asl     A
                rol     $0803
                asl     A
                rol     $0803
                sta     $0804
                lda     $0805
                jsr     LF0ED
                ora     $0804
                sta     $0804
                lda     #$00
                sta     $61
                ldy     #$19
LEFD0           sty     $62
                ldx     $61
                jsr     LF010
                bcs     LEFDD
                lda     $62
                sta     $61
LEFDD           lda     $62
                sec
                sbc     #$05
                tay
                bpl     LEFD0
                ldx     $61
                jsr     LF02B
                bcc     LF00F
                lda     $08b9
                bne     LF000
                lda     #$c8
                cmp     $08b8
                bcc     LF000
                sta     $08b8
                lda     #$01
                jsr     LEE7C
LF000           ldx     #$00
                ldy     $61
LF004           lda     $0800,x
                jsr     LF1B8
                inx
                cpx     #$05
                bne     LF004
LF00F           rts

LF010           lda     $0848,y
                cmp     $0848,x
                bne     LF02A
                inx
                iny
                lda     $0848,y
                cmp     $0848,x
                bne     LF02A
                inx
                iny
                lda     $0848,y
                cmp     $0848,x
LF02A           rts

LF02B           lda     $0800
                cmp     $0848,x
                bne     LF043
                inx
                lda     $0801
                cmp     $0848,x
                bne     LF043
                inx
                lda     $0802
                cmp     $0848,x
LF043           rts

LF044           ldy     #$1e
LF046           lda     $0847,y
                sta     $0865,y
                dey
                bne     LF046
                lda     #$00
                sta     $0669
                lda     #$06
                sta     $63
LF058           lda     #$00
                sta     $61
                clc
                adc     #$19
                tay
LF060           ldx     $61
                sty     $62
                lda     $0866,x
                cmp     $0866,y
                bne     LF07E
                inx
                iny
                lda     $0866,x
                cmp     $0866,y
                bne     LF07E
                inx
                iny
                lda     $0866,x
                cmp     $0866,y
LF07E           bcs     LF084
                lda     $62
                sta     $61
LF084           lda     $62
                sec
                sbc     #$05
                tay
                bne     LF060
                lda     #$03
                sta     $64
                ldx     $61
                ldy     $0669
LF095           lda     $0866,x
                lsr     A
                lsr     A
                lsr     A
                lsr     A
                ora     #$30
                sta     $0979,y
                iny
                lda     $0866,x
                and     #$0f
                ora     #$30
                sta     $0979,y
                lda     #$00
                sta     $0866,x
                iny
                inx
                dec     $64
                bne     LF095
                lda     $0669
                sty     $0669
                lsr     A
                tay
                lda     $0867,x
                jsr     LF0F9
                sta     $09db,y
                lda     $0867,x
                lsr     $0866,x
                ror     A
                lsr     $0866,x
                ror     A
                lsr     A
                lsr     A
                lsr     A
                jsr     LF0F9
                sta     $09da,y
                lda     $0866,x
                jsr     LF0F9
                sta     $09d9,y
                dec     $63
                beq     LF0EC
                jmp     LF058

LF0EC           rts

LF0ED           cmp     #$5f
                bcs     LF0F6
                sec
                sbc     #$41
                bcs     LF0F8
LF0F6           lda     #$1f
LF0F8           rts

LF0F9           and     #$1f
                clc
                adc     #$41
                cmp     #$5f
                bcc     LF104
                lda     #$20
LF104           rts

LF105           lda     $75,x
                asl     A
                adc     #$06
                tay
                jsr     LF14C
                jsr     LF17D
                lda     #$00
                jsr     LEE7C
                lda     #$01
                jsr     LEE7C
LF11B           ldy     #$00
                ldx     #$14
LF11F           lda     $06ce,y
                cmp     #$1e
                lda     $06cd,y
                adc     #$00
                sta     $08ac,x
                lda     $06cc,y
                adc     #$00
                sta     $08ab,x
                lda     $06cb,y
                adc     #$00
                sta     $08aa,x
                inx
                inx
                inx
                iny
                iny
                iny
                iny
                cpy     #$0c
                bcc     LF11F
                lda     #$02
                jmp     LEE7C

LF14C           lda     $08aa,y
                clc
                adc     #$01
                sta     $08aa,y
                bcc     LF15F
                lda     $08ab,y
                adc     #$00
                sta     $08ab,y
LF15F           rts

LF160           txa
                pha
                sty     $65
                ldx     #$00
                lda     #$0a
LF168           cmp     $65
                beq     LF16E
                bcs     LF176
LF16E           clc
                adc     #$0a
                inx
                cpx     #$07
                bne     LF168
LF176           txa
                jsr     LEE7C
                pla
                tax
                rts

LF17D           txa
                ldy     #$1e
                tax
                sty     $63
                lda     $06c9,x
                sta     $62
                lda     $06c7,x
                cmp     #$1e
                bcc     LF196
                rol     $62
                cmp     #$2d
                clv
                bvc     LF19A

LF196           rol     $62
                cmp     #$0f
LF19A           rol     $62
                asl     $62
                lda     $62
                cmp     #$2e
                bcc     LF1AE
                cmp     #$60
                bcc     LF1AC
                lda     #$30
                bne     LF1AE

LF1AC           lda     #$2e
LF1AE           clc
                adc     $63
                tay
                jsr     LF14C
                jmp     LF160

LF1B8           stx     $66
                sta     $0848,y
                ldx     $54
                sta     $0820,x
                inx
                tya
                sta     $0820,x
                inx
                cpx     #$28
                bcc     LF1CE
                ldx     #$00
LF1CE           stx     $54
                iny
                ldx     $66
                rts

LF1D4           pha
                lsr     A
                bcc     LF1DB
                jsr     LF277
LF1DB           pla
                pha
                and     #$02
                bne     LF1E4
                jmp     LF254

LF1E4           ldx     #$00
                txa
LF1E7           sta     $08aa,x
                sta     $0914,x
                inx
                cpx     #$0e
                bcc     LF1E7
LF1F2           lda     $08aa,x
                sta     $0914,x
                inx
                cpx     #$14
                bcc     LF1F2
                lda     #$00
LF1FF           sta     $08aa,x
                sta     $0914,x
                inx
                cpx     #$50
                bcc     LF1FF
                ldx     #$00
LF20C           lda     #$ff
                sta     $08a2,x
                stx     $74
                jsr     LEC96
                lda     $74
                jsr     LEE23
                ldx     $74
                ldy     #$00
LF21F           lda     $08fb,y
                sta     $3400
                sta     ($72),y
                jsr     LF2DD
                iny
                cpy     #$10
                bcc     LF21F
                inx
                cpx     #$08
                bcc     LF20C
LF234           txa
                pha
                jsr     LEE23
                pla
                tax
                ldy     #$00
LF23D           lda     #$ff
                sta     $3400
                sta     ($72),y
                jsr     LF2DD
                iny
                cpy     #$10
                bcc     LF23D
                inx
                cpx     #$1e
                bcc     LF234
                jsr     LEECE
LF254           pla
                pha
                and     #$04
                beq     LF26C
                lda     LEB25
                sta     $08bc
                lda     LEB26
                sta     $08ba
                lda     LEB27
                sta     $08bb
LF26C           pla
                and     #$05
                beq     LF276
                lda     #$01
                jsr     LEE7C
LF276           rts

LF277           lda     #$07
                sta     $08b9
                lda     #$d0
                sta     $08b8
                ldx     #$00
                ldy     #$00
LF285           lda     LF2FA,x
                inx
                jsr     LF2CF
                lda     LF2FA,x
                inx
                jsr     LF2CF
                lda     LF2FA,x
                inx
                jsr     LF2CF
                lda     LF2FA,x
                inx
                jsr     LF0ED
                sta     $61
                lda     LF2FA,x
                inx
                jsr     LF0ED
                asl     A
                asl     A
                asl     A
                asl     A
                rol     $61
                asl     A
                rol     $61
                sta     $62
                lda     LF2FA,x
                inx
                jsr     LF0ED
                ora     $62
                sta     $62
                lda     $61
                jsr     LF2CF
                lda     $62
                jsr     LF2CF
                cpy     #$1e
                bne     LF285
                rts

LF2CF           sta     $3400
                sta     $25e0,y
                sta     $0848,y
                iny
                jsr     LF2DD
                rts

LF2DD           pha
                txa
                pha
                lda     #$0f
LF2E2           pha
                sec
                lda     #$08
LF2E6           ldx     #$bb
LF2E8           dex
                bne     LF2E8
                sbc     #$01
                bne     LF2E6
                pla
                lsr     A
                bne     LF2E2
                pla
                tax
                pla
                sta     $3000
                rts

LF2FA           .dd1    $01
                .dd1    $00
                .dd1    $00
                .dd1    $54
                .dd1    $45
                .dd1    $54
                .dd1    $00
                .dd1    $95
                .dd1    $00
                .dd1    $52
                .dd1    $49
                .dd1    $53
                .dd1    $00
                .dd1    $90
                .dd1    $00
                .dd1    $54
                .dd1    $45
                .dd1    $54
                .dd1    $00
                .dd1    $85
                .dd1    $00
                .dd1    $52
                .dd1    $49
                .dd1    $53
                .dd1    $00
                .dd1    $80
                .dd1    $00
                .dd1    $54
                .dd1    $45
                .dd1    $54
                .dd1    $00
                .dd1    $75
                .dd1    $00
                .dd1    $52
                .dd1    $49
                .dd1    $53
                .dd1    $00
                .dd1    $70
                .dd1    $00
                .dd1    $4b
                .dd1    $46
                .dd1    $54
                .dd1    $00
                .dd1    $65
                .dd1    $00
                .dd1    $4e
                .dd1    $4c
                .dd1    $41
                .dd1    $00
                .dd1    $60
                .dd1    $00
                .dd1    $4b
                .dd1    $45
                .dd1    $4d
                .dd1    $00
                .dd1    $55
                .dd1    $00
                .dd1    $44
                .dd1    $45
                .dd1    $53
                .dd1    $00
                .dd1    $50
                .dd1    $00
                .dd1    $47
                .dd1    $46
                .dd1    $4d
                .dd1    $00
                .dd1    $45
                .dd1    $00
                .dd1    $45
                .dd1    $44
                .dd1    $20
                .dd1    $00
                .dd1    $40
                .dd1    $00
                .dd1    $42
                .dd1    $41
                .dd1    $46
                .dd1    $00
                .dd1    $35
                .dd1    $00
                .dd1    $4a
                .dd1    $4d
                .dd1    $52
                .dd1    $00
                .dd1    $30
                .dd1    $00
                .dd1    $52
                .dd1    $42
                .dd1    $44
                .dd1    $00
                .dd1    $25
                .dd1    $00
                .str    “LVRCOPYRIGHT (C) 1988 ATARI GAMES, INC.”
                .dd1    $a0
                .dd1    $00
                .dd1    $a2
                .dd1    $01
                .dd1    $ad
                .dd1    $00
                .dd1    $07
                .dd1    $e0
                .dd1    $01
                .dd1    $f0
                .dd1    $01
                .dd1    $4a
                .dd1    $4a
                .dd1    $b5
                .dd1    $c5
                .dd1    $29
                .dd1    $1f
                .dd1    $90
                .dd1    $17
                .dd1    $f0
                .dd1    $10
                .dd1    $c9
                .dd1    $1b
                .dd1    $b0
                .dd1    $0a
                .dd1    $48
                .dd1    $a5
                .dd1    $c9
                .dd1    $29
                .dd1    $07
                .dd1    $c9
                .dd1    $07
                .dd1    $68
                .dd1    $90
                .dd1    $02
                .dd1    $e9
                .dd1    $01
                .dd1    $95
                .dd1    $c5
                .dd1    $4c
                .dd1    $e1
                .dd1    $f3
                .dd1    $c9
                .dd1    $1b
                .dd1    $b0
                .dd1    $09
                .dd1    $b5
                .dd1    $c5
                .dd1    $69
                .dd1    $20
                .dd1    $90
                .dd1    $f1
                .dd1    $f0
                .dd1    $01
                .dd1    $18
                .dd1    $a9
                .dd1    $1f
                .dd1    $95
                .dd1    $c5
                .dd1    $b0
                .dd1    $26
                .dd1    $c8
                .dd1    $8a
                .dd1    $f0
                .dd1    $0c
                .dd1    $a5
                .dd1    $c0
                .dd1    $29
                .dd1    $0c
                .dd1    $4a
                .dd1    $4a
                .dd1    $f0
                .dd1    $0c
                .dd1    $69
                .dd1    $02
                .dd1    $d0
                .dd1    $08
                .dd1    $a5
                .dd1    $c0
                .dd1    $29
                .dd1    $10
                .dd1    $f0
                .dd1    $02
                .dd1    $a9
                .dd1    $01
                .dd1    $38
                .dd1    $48
                .dd1    $65
                .dd1    $c2
                .dd1    $85
                .dd1    $c2
                .dd1    $68
                .dd1    $38
                .dd1    $65
                .dd1    $c4
                .dd1    $85
                .str    ↑“DvGJ”
                .dd1    $10
                .dd1    $9e
                .dd1    $98
                .dd1    $f0
                .dd1    $41
                .dd1    $a5
                .dd1    $c0
                .str    “JJJJJI”,$07
                .dd1    $f0
                .dd1    $32
                .dd1    $a8
                .dd1    $a5
                .dd1    $c2
                .dd1    $38
                .dd1    $f9
                .dd1    $07
                .dd1    $f4
                .dd1    $30
                .dd1    $14
                .dd1    $85
                .str    ↑“BfC@”
                .dd1    $04
                .str    ↑“PrfC0o”
                .dd1    $7f
                .dd1    $7f
                .dd1    $03
                .dd1    $05
                .dd1    $04
                .dd1    $04
                .dd1    $02
                .dd1    $7f
                .dd1    $a5
                .dd1    $c0
                .dd1    $29
                .dd1    $03
                .dd1    $49
                .dd1    $ff
                .dd1    $18
                .dd1    $65
                .dd1    $c4
                .dd1    $b0
                .dd1    $08
                .dd1    $65
                .dd1    $c3
                .dd1    $30
                .dd1    $0a
                .dd1    $85
                .dd1    $c3
                .dd1    $a9
                .dd1    $00
                .dd1    $e6
                .dd1    $c1
                .dd1    $85
                .str    ↑“DPgfI%I”
                .dd1    $4a
                .dd1    $b0
                .dd1    $2d
                .dd1    $a5
                .dd1    $c7
                .dd1    $05
                .dd1    $c8
                .dd1    $f0
                .dd1    $27
                .dd1    $c9
                .dd1    $10
                .dd1    $90
                .dd1    $13
                .dd1    $a2
                .dd1    $01
                .dd1    $b5
                .dd1    $c7
                .dd1    $f0
                .dd1    $08
                .dd1    $c9
                .dd1    $10
                .dd1    $90
                .dd1    $04
                .dd1    $69
                .dd1    $ef
                .dd1    $95
                .dd1    $c7
                .dd1    $ca
                .dd1    $10
                .dd1    $f1
                .dd1    $30
                .dd1    $10
                .dd1    $a2
                .dd1    $01
                .dd1    $b5
                .dd1    $c7
                .dd1    $f0
                .dd1    $07
                .dd1    $18
                .dd1    $69
                .dd1    $ef
                .dd1    $95
                .dd1    $c7
                .dd1    $30
                .dd1    $03
                .dd1    $ca
                .dd1    $10
                .dd1    $f2
                .dd1    $60
                .fill   2971,$00
                .dd1    $b7
                .dd1    $00
                .dd1    $00
                .dd1    $80
                .dd1    $00
                .dd1    $80
                .dd1    $0e
                .dd1    $d7
                .adrend ↑ $8000
