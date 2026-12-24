                   ; 6502bench SourceGen v1.10.3-dev1
                                   .addrs  $8000
8000: 78                           sei
8001: 4c 08 80                     jmp     L8008

8004: 0e                           .dd1    $0e
8005: d7                           .dd1    $d7
8006: 00                           .dd1    $00
8007: 80                           .dd1    $80

8008: d8           L8008           cld
8009: a2 ff                        ldx     #$ff
800b: 9a                           txs
800c: a9 00                        lda     #$00
800e: 8d 0f 28                     sta     $280f
8011: 8d 1f 28                     sta     $281f
8014: 18           L8014           clc
8015: 69 01                        adc     #$01
8017: c9 07                        cmp     #$07
8019: d0 f9                        bne     L8014
801b: 8d 0f 28                     sta     $280f
801e: 8d 1f 28                     sta     $281f
8021: a9 00                        lda     #$00
8023: a0 07                        ldy     #$07
8025: 99 00 28     L8025           sta     $2800,y
8028: 99 10 28                     sta     $2810,y
802b: 88                           dey
802c: 10 f7                        bpl     L8025
802e: a9 00                        lda     #$00
8030: a2 00                        ldx     #$00
8032: 95 00        L8032           sta     $00,x
8034: 9d 00 01                     sta     $0100,x
8037: 9d 00 02                     sta     $0200,x
803a: 9d 00 03                     sta     $0300,x
803d: 9d 00 04                     sta     $0400,x
8040: 9d 00 05                     sta     $0500,x
8043: 9d 00 06                     sta     $0600,x
8046: 9d 00 07                     sta     $0700,x
8049: 9d 00 08                     sta     $0800,x
804c: 9d 00 09                     sta     $0900,x
804f: 9d 00 0a                     sta     $0a00,x
8052: 9d 00 0b                     sta     $0b00,x
8055: 9d 00 0c                     sta     $0c00,x
8058: 9d 00 0d                     sta     $0d00,x
805b: 9d 00 0e                     sta     $0e00,x
805e: 9d 00 0f                     sta     $0f00,x
8061: 9d 00 10                     sta     $1000,x
8064: 9d 00 11                     sta     $1100,x
8067: 9d 00 12                     sta     $1200,x
806a: 9d 00 13                     sta     $1300,x
806d: 9d 00 14                     sta     $1400,x
8070: 9d 00 15                     sta     $1500,x
8073: 9d 00 16                     sta     $1600,x
8076: 9d 00 17                     sta     $1700,x
8079: 9d 00 18                     sta     $1800,x
807c: 9d 00 19                     sta     $1900,x
807f: 9d 00 1a                     sta     $1a00,x
8082: 9d 00 1b                     sta     $1b00,x
8085: 9d 00 1c                     sta     $1c00,x
8088: 9d 00 1d                     sta     $1d00,x
808b: 9d 00 1e                     sta     $1e00,x
808e: 9d 00 1f                     sta     $1f00,x
8091: 9d 00 20                     sta     $2000,x
8094: 8d 00 30                     sta     $3000
8097: e8                           inx
8098: d0 98                        bne     L8032
809a: 8d 0b 28                     sta     $280b
809d: 2c 08 28                     bit     $2808
80a0: 30 06                        bmi     L80A8
80a2: 20 49 e6                     jsr     $e649
80a5: 4c 61 e6                     jmp     $e661

80a8: a2 00        L80A8           ldx     #$00
80aa: b5 00        L80AA           lda     $00,x
80ac: f0 03                        beq     L80B1
80ae: 20 e4 8b                     jsr     L8BE4
80b1: a0 00        L80B1           ldy     #$00
80b3: 38                           sec
80b4: 98           L80B4           tya
80b5: 2a                           rol     A
80b6: a8                           tay
80b7: 95 00                        sta     $00,x
80b9: 55 00                        eor     $00,x
80bb: f0 03                        beq     L80C0
80bd: 4c ec 8b                     jmp     L8BEC

80c0: 90 f2        L80C0           bcc     L80B4
80c2: a0 ff                        ldy     #$ff
80c4: 18                           clc
80c5: 98           L80C5           tya
80c6: 2a                           rol     A
80c7: a8                           tay
80c8: 95 00                        sta     $00,x
80ca: 55 00                        eor     $00,x
80cc: f0 03                        beq     L80D1
80ce: 4c f4 8b                     jmp     L8BF4

80d1: b0 f2        L80D1           bcs     L80C5
80d3: 8d 00 30                     sta     $3000
80d6: e8                           inx
80d7: d0 d1                        bne     L80AA
80d9: f6 00        L80D9           inc     $00,x
80db: f0 05                        beq     L80E2
80dd: b5 00                        lda     $00,x
80df: 4c fc 8b                     jmp     L8BFC

80e2: e8           L80E2           inx
80e3: d0 f4                        bne     L80D9
80e5: 8d 00 30                     sta     $3000
80e8: a2 ff                        ldx     #$ff
80ea: 9a                           txs
80eb: a9 00                        lda     #$00
80ed: 85 af                        sta     $af
80ef: 85 ad                        sta     $ad
80f1: 85 ae                        sta     $ae
80f3: e6 ae        L80F3           inc     $ae
80f5: a0 00                        ldy     #$00
80f7: b1 ad        L80F7           lda     ($ad),y
80f9: f0 03                        beq     L80FE
80fb: 20 ce 8b                     jsr     L8BCE
80fe: a2 00        L80FE           ldx     #$00
8100: 38                           sec
8101: 8a           L8101           txa
8102: 2a                           rol     A
8103: aa                           tax
8104: 91 ad                        sta     ($ad),y
8106: 51 ad                        eor     ($ad),y
8108: f0 04                        beq     L810E
810a: 20 ce 8b                     jsr     L8BCE
810d: 38                           sec
810e: 90 f1        L810E           bcc     L8101
8110: a2 ff                        ldx     #$ff
8112: 18                           clc
8113: 8a           L8113           txa
8114: 2a                           rol     A
8115: aa                           tax
8116: 91 ad                        sta     ($ad),y
8118: 51 ad                        eor     ($ad),y
811a: f0 04                        beq     L8120
811c: 20 ce 8b                     jsr     L8BCE
811f: 18                           clc
8120: b0 f1        L8120           bcs     L8113
8122: 8d 00 30                     sta     $3000
8125: c8                           iny
8126: d0 cf                        bne     L80F7
8128: b1 ad        L8128           lda     ($ad),y
812a: 18                           clc
812b: 69 01                        adc     #$01
812d: 91 ad                        sta     ($ad),y
812f: f0 03                        beq     L8134
8131: 20 ce 8b                     jsr     L8BCE
8134: c8           L8134           iny
8135: d0 f1                        bne     L8128
8137: 8d 00 30                     sta     $3000
813a: a5 ae                        lda     $ae
813c: c9 20                        cmp     #$20
813e: 90 b3                        bcc     L80F3
8140: 20 90 92                     jsr     $9290
8143: a9 00                        lda     #$00
8145: 85 b0                        sta     $b0
8147: 85 5e                        sta     $5e
8149: a5 af                        lda     $af
814b: 29 03                        and     #$03
814d: f0 2d                        beq     L817C
814f: 29 02                        and     #$02
8151: f0 09                        beq     L815C
8153: a9 2f                        lda     #$2f
8155: 85 5e                        sta     $5e
8157: a9 03                        lda     #$03
8159: b8                           clv
815a: 50 02                        bvc     L815E

815c: a9 02        L815C           lda     #$02
815e: a0 00        L815E           ldy     #$00
8160: 20 bc 8c                     jsr     L8CBC
8163: a5 af                        lda     $af
8165: 29 01                        and     #$01
8167: f0 09                        beq     L8172
8169: a9 0f                        lda     #$0f
816b: 85 5e                        sta     $5e
816d: a9 01                        lda     #$01
816f: b8                           clv
8170: 50 02                        bvc     L8174

8172: a9 00        L8172           lda     #$00
8174: a0 00        L8174           ldy     #$00
8176: 20 bc 8c                     jsr     L8CBC
8179: b8                           clv
817a: 50 02                        bvc     L817E

817c: e6 b0        L817C           inc     $b0
817e: a9 17        L817E           lda     #$17
8180: a0 00                        ldy     #$00
8182: 20 bc 8c                     jsr     L8CBC
8185: a9 24                        lda     #$24
8187: a0 00                        ldy     #$00
8189: 20 bc 8c                     jsr     L8CBC
818c: a2 0f                        ldx     #$0f
818e: a9 ff                        lda     #$ff
8190: 9d 00 20     L8190           sta     $2000,x
8193: ca                           dex
8194: 10 fa                        bpl     L8190
8196: a9 00                        lda     #$00
8198: 8d 00 20                     sta     $2000
819b: e6 b0                        inc     $b0
819d: 4c 2e 82                     jmp     L822E

81a0: a5                           .dd1    $a5
81a1: 5e                           .dd1    $5e
81a2: f0                           .dd1    $f0
81a3: 21                           .dd1    $21
81a4: 29                           .dd1    $29
81a5: 10                           .dd1    $10
81a6: d0                           .dd1    $d0
81a7: 05                           .dd1    $05
81a8: a9                           .dd1    $a9
81a9: a8                           .dd1    $a8
81aa: b8                           .dd1    $b8
81ab: 50                           .dd1    $50
81ac: 02                           .dd1    $02
81ad: a9                           .dd1    $a9
81ae: 00                           .dd1    $00
81af: c6                           .dd1    $c6
81b0: 5e                           .dd1    $5e
81b1: d0                           .dd1    $d0
81b2: 02                           .dd1    $02
81b3: a9                           .dd1    $a9
81b4: 00                           .dd1    $00
81b5: 8d                           .dd1    $8d
81b6: 00                           .dd1    $00
81b7: 28                           .dd1    $28
81b8: 8d                           .dd1    $8d
81b9: 01                           .dd1    $01
81ba: 28                           .dd1    $28
81bb: a5                           .dd1    $a5
81bc: 5e                           .dd1    $5e
81bd: c9                           .dd1    $c9
81be: 1f                           .dd1    $1f
81bf: d0                           .dd1    $d0
81c0: 04                           .dd1    $04
81c1: a9                           .dd1    $a9
81c2: 13                           .dd1    $13
81c3: 85                           .dd1    $85
81c4: 5e                           .dd1    $5e
81c5: a5                           .dd1    $a5
81c6: b5                           .dd1    $b5
81c7: 29                           .dd1    $29
81c8: 08                           .dd1    $08
81c9: f0                           .dd1    $f0
81ca: 0a                           .dd1    $0a
81cb: a9                           .dd1    $a9
81cc: 00                           .dd1    $00
81cd: 8d                           .dd1    $8d
81ce: 00                           .dd1    $00
81cf: 28                           .dd1    $28
81d0: 8d                           .dd1    $8d
81d1: 01                           .dd1    $01
81d2: 28                           .dd1    $28
81d3: c6                           .dd1    $c6
81d4: b0                           .dd1    $b0
81d5: 4c                           .dd1    $4c
81d6: 2e                           .dd1    $2e
81d7: 82                           .dd1    $82
81d8: a9                           .dd1    $a9
81d9: 00                           .dd1    $00
81da: 8d                           .dd1    $8d
81db: 00                           .dd1    $00
81dc: 28                           .dd1    $28
81dd: 8d                           .dd1    $8d
81de: 01                           .dd1    $01
81df: 28                           .dd1    $28
81e0: a9                           .dd1    $a9
81e1: 25                           .dd1    $25
81e2: a0                           .dd1    $a0
81e3: 00                           .dd1    $00
81e4: 20                           .dd1    $20
81e5: bc                           .dd1    $bc
81e6: 8c                           .dd1    $8c
81e7: 20                           .dd1    $20
81e8: b8                           .dd1    $b8
81e9: d5                           .dd1    $d5
81ea: a9                           .dd1    $a9
81eb: 00                           .dd1    $00
81ec: a2                           .dd1    $a2
81ed: 40                           .dd1    $40
81ee: a0                           .dd1    $a0
81ef: 40                           .dd1    $40
81f0: 20                           .dd1    $20
81f1: a0                           .dd1    $a0
81f2: 8c                           .dd1    $8c
81f3: 18                           .dd1    $18
81f4: 6d                           .dd1    $6d
81f5: 00                           .dd1    $00
81f6: 60                           .dd1    $60
81f7: 48                           .dd1    $48
81f8: 20                           .dd1    $20
81f9: c2                           .dd1    $c2
81fa: d5                           .dd1    $d5
81fb: 68                           .dd1    $68
81fc: a2                           .dd1    $a2
81fd: 40                           .dd1    $40
81fe: a0                           .dd1    $a0
81ff: c0                           .dd1    $c0
8200: 20                           .dd1    $20
8201: a0                           .dd1    $a0
8202: 8c                           .dd1    $8c
8203: 18                           .dd1    $18
8204: 6d                           .dd1    $6d
8205: 00                           .dd1    $00
8206: 60                           .dd1    $60
8207: c9                           .dd1    $c9
8208: ff                           .dd1    $ff
8209: f0                           .dd1    $f0
820a: 18                           .dd1    $18
820b: a0                           .dd1    $a0
820c: 24                           .dd1    $24
820d: 84                           .dd1    $84
820e: 02                           .dd1    $02
820f: a0                           .dd1    $a0
8210: 12                           .dd1    $12
8211: 84                           .dd1    $84
8212: 03                           .dd1    $03
8213: 20                           .dd1    $20
8214: 64                           .dd1    $64
8215: 92                           .dd1    $92
8216: a5                           .dd1    $a5
8217: af                           .dd1    $af
8218: 09                           .dd1    $09
8219: 04                           .dd1    $04
821a: 85                           .dd1    $85
821b: af                           .dd1    $af
821c: a9                           .dd1    $a9
821d: 04                           .dd1    $04
821e: a0                           .dd1    $a0
821f: 00                           .dd1    $00
8220: 20                           .dd1    $20
8221: bc                           .dd1    $bc
8222: 8c                           .dd1    $8c
8223: 20                           .dd1    $20
8224: c2 d5 a5 af                  .str    ↑“BU%/”
8228: 29                           .dd1    $29
8229: 0c                           .dd1    $0c
822a: d0                           .dd1    $d0
822b: 02                           .dd1    $02
822c: e6                           .dd1    $e6
822d: b0                           .dd1    $b0

822e: a5 b2        L822E           lda     $b2
8230: 85 b6                        sta     $b6
8232: 8d 0b 28                     sta     $280b
8235: ae 08 28                     ldx     $2808
8238: 86 b2                        stx     $b2
823a: 49 ff                        eor     #$ff
823c: 25 b2                        and     $b2
823e: 85 b4                        sta     $b4
8240: a5 b3                        lda     $b3
8242: 85 b7                        sta     $b7
8244: 8d 1b 28                     sta     $281b
8247: ae 18 28                     ldx     $2818
824a: 86 b3                        stx     $b3
824c: 49 ff                        eor     #$ff
824e: 25 b3                        and     $b3
8250: 85 b5                        sta     $b5
8252: a2 07                        ldx     #$07
8254: a5 b3        L8254           lda     $b3
8256: 3d f2 82                     and     L82F2,x
8259: d0 06                        bne     L8261
825b: a9 00                        lda     #$00
825d: 95 b8                        sta     $b8,x
825f: f0 1b                        beq     L827C

8261: f6 b8        L8261           inc     $b8,x
8263: b5 b8                        lda     $b8,x
8265: dd fa 82                     cmp     L82FA,x
8268: 90 07                        bcc     L8271
826a: a5 b5                        lda     $b5
826c: 1d f2 82                     ora     L82F2,x
826f: 85 b5                        sta     $b5
8271: a5 b5        L8271           lda     $b5
8273: 3d f2 82                     and     L82F2,x
8276: f0 04                        beq     L827C
8278: a9 00                        lda     #$00
827a: 95 b8                        sta     $b8,x
827c: ca           L827C           dex
827d: 10 d5                        bpl     L8254
827f: 8d 0b 28     L827F           sta     $280b
8282: 2c 08 28                     bit     $2808
8285: 50 f8                        bvc     L827F
8287: a5 ac        L8287           lda     $ac
8289: d0 08                        bne     L8293
828b: 8d 0b 28                     sta     $280b
828e: 2c 08 28                     bit     $2808
8291: 70 f4                        bvs     L8287
8293: a9 00        L8293           lda     #$00
8295: 85 ac                        sta     $ac
8297: a5 b2                        lda     $b2
8299: 30 04                        bmi     L829F
829b: 78                           sei
829c: 4c 9c 82     L829C           jmp     L829C

829f: 8d 00 30     L829F           sta     $3000
82a2: a5 b5                        lda     $b5
82a4: 29 01                        and     #$01
82a6: f0 0d                        beq     L82B5
82a8: a5 b0                        lda     $b0
82aa: 18                           clc
82ab: 69 01                        adc     #$01
82ad: c9 17                        cmp     #$17
82af: 90 02                        bcc     L82B3
82b1: a9 03                        lda     #$03
82b3: 85 b0        L82B3           sta     $b0
82b5: a5 b0        L82B5           lda     $b0
82b7: 0a                           asl     A
82b8: a8                           tay
82b9: b9 c3 82                     lda     L82C3,y
82bc: 48                           pha
82bd: b9 c2 82                     lda     L82C2,y
82c0: 48                           pha
82c1: 60                           rts

82c2: 07           L82C2           .dd1    $07
82c3: 80           L82C3           .dd1    $80
82c4: 9f                           .dd1    $9f
82c5: 81                           .dd1    $81
82c6: d7                           .dd1    $d7
82c7: 81                           .dd1    $81
82c8: 01                           .dd1    $01
82c9: 83                           .dd1    $83
82ca: 21                           .dd1    $21
82cb: 83                           .dd1    $83
82cc: 5c                           .dd1    $5c
82cd: 83                           .dd1    $83
82ce: 8a                           .dd1    $8a
82cf: 83                           .dd1    $83
82d0: b1                           .dd1    $b1
82d1: 83                           .dd1    $83
82d2: 26                           .dd1    $26
82d3: 84                           .dd1    $84
82d4: 3d                           .dd1    $3d
82d5: 84                           .dd1    $84
82d6: 60                           .dd1    $60
82d7: 84                           .dd1    $84
82d8: be                           .dd1    $be
82d9: 84                           .dd1    $84
82da: dc                           .dd1    $dc
82db: 84                           .dd1    $84
82dc: 0f                           .dd1    $0f
82dd: 85                           .dd1    $85
82de: 55                           .dd1    $55
82df: 85                           .dd1    $85
82e0: 67                           .dd1    $67
82e1: 85                           .dd1    $85
82e2: 93                           .dd1    $93
82e3: 85                           .dd1    $85
82e4: a7                           .dd1    $a7
82e5: 85                           .dd1    $85
82e6: 36                           .dd1    $36
82e7: 86                           .dd1    $86
82e8: 56                           .dd1    $56
82e9: 86                           .dd1    $86
82ea: e9                           .dd1    $e9
82eb: 86                           .dd1    $86
82ec: 56                           .dd1    $56
82ed: 86                           .dd1    $86
82ee: 0e                           .dd1    $0e
82ef: 8b                           .dd1    $8b
82f0: 5b                           .dd1    $5b
82f1: 8b                           .dd1    $8b
82f2: 01           L82F2           .dd1    $01
82f3: 02                           .dd1    $02
82f4: 04                           .dd1    $04
82f5: 08                           .dd1    $08
82f6: 10                           .dd1    $10
82f7: 20                           .dd1    $20
82f8: 40                           .dd1    $40
82f9: 80                           .dd1    $80
82fa: 3c           L82FA           .dd1    $3c
82fb: 1e 1e 1e 1e+                 .fill   7,$1e
8302: 78                           .dd1    $78
8303: 20                           .dd1    $20
8304: 90                           .dd1    $90
8305: 92                           .dd1    $92
8306: 20                           .dd1    $20
8307: 49                           .dd1    $49
8308: e6                           .dd1    $e6
8309: a9                           .dd1    $a9
830a: 00                           .dd1    $00
830b: 85                           .dd1    $85
830c: 5e                           .dd1    $5e
830d: 85                           .dd1    $85
830e: 5f                           .dd1    $5f
830f: 20                           .dd1    $20
8310: 18                           .dd1    $18
8311: 86                           .dd1    $86
8312: a9                           .dd1    $a9
8313: 16                           .dd1    $16
8314: a0                           .dd1    $a0
8315: 00                           .dd1    $00
8316: 20                           .dd1    $20
8317: bc                           .dd1    $bc
8318: 8c                           .dd1    $8c
8319: a9                           .dd1    $a9
831a: 17                           .dd1    $17
831b: a0                           .dd1    $a0
831c: 00                           .dd1    $00
831d: 20                           .dd1    $20
831e: bc                           .dd1    $bc
831f: 8c                           .dd1    $8c
8320: e6 b0 a5 b2+                 .str    ↑“f0%2"”
8325: 06                           .dd1    $06
8326: 0a                           .dd1    $0a
8327: b0                           .dd1    $b0
8328: 05                           .dd1    $05
8329: a0                           .dd1    $a0
832a: 00                           .dd1    $00
832b: b8                           .dd1    $b8
832c: 50                           .dd1    $50
832d: 02                           .dd1    $02
832e: a0                           .dd1    $a0
832f: 10                           .dd1    $10
8330: 48                           .dd1    $48
8331: 8a                           .dd1    $8a
8332: 48                           .dd1    $48
8333: 20                           .dd1    $20
8334: bc                           .dd1    $bc
8335: 8c                           .dd1    $8c
8336: 68                           .dd1    $68
8337: aa                           .dd1    $aa
8338: 68                           .dd1    $68
8339: e8                           .dd1    $e8
833a: e0                           .dd1    $e0
833b: 0e                           .dd1    $0e
833c: 90                           .dd1    $90
833d: e8 a5 b3 a2                  .str    ↑“h%3"”
8341: 0e                           .dd1    $0e
8342: 0a                           .dd1    $0a
8343: b0                           .dd1    $b0
8344: 05                           .dd1    $05
8345: a0                           .dd1    $a0
8346: 00                           .dd1    $00
8347: b8                           .dd1    $b8
8348: 50                           .dd1    $50
8349: 02                           .dd1    $02
834a: a0                           .dd1    $a0
834b: 10                           .dd1    $10
834c: 48                           .dd1    $48
834d: 8a                           .dd1    $8a
834e: 48                           .dd1    $48
834f: 20                           .dd1    $20
8350: bc                           .dd1    $bc
8351: 8c                           .dd1    $8c
8352: 68                           .dd1    $68
8353: aa                           .dd1    $aa
8354: 68                           .dd1    $68
8355: e8                           .dd1    $e8
8356: e0                           .dd1    $e0
8357: 16                           .dd1    $16
8358: 90                           .dd1    $90
8359: e8                           .dd1    $e8
835a: 4c                           .dd1    $4c
835b: 2e                           .dd1    $2e
835c: 82                           .dd1    $82
835d: a9                           .dd1    $a9
835e: 00                           .dd1    $00
835f: 85                           .dd1    $85
8360: 5e                           .dd1    $5e
8361: 85                           .dd1    $85
8362: 5f                           .dd1    $5f
8363: 20                           .dd1    $20
8364: 18                           .dd1    $18
8365: 86                           .dd1    $86
8366: 20                           .dd1    $20
8367: ce                           .dd1    $ce
8368: ee                           .dd1    $ee
8369: a9                           .dd1    $a9
836a: 17                           .dd1    $17
836b: a0                           .dd1    $a0
836c: 00                           .dd1    $00
836d: 20                           .dd1    $20
836e: bc                           .dd1    $bc
836f: 8c                           .dd1    $8c
8370: a9                           .dd1    $a9
8371: 27                           .dd1    $27
8372: a0                           .dd1    $a0
8373: 00                           .dd1    $00
8374: 20                           .dd1    $20
8375: bc                           .dd1    $bc
8376: 8c                           .dd1    $8c
8377: a9                           .dd1    $a9
8378: 28                           .dd1    $28
8379: a0                           .dd1    $a0
837a: 00                           .dd1    $00
837b: 20                           .dd1    $20
837c: bc                           .dd1    $bc
837d: 8c                           .dd1    $8c
837e: 20                           .dd1    $20
837f: 8f                           .dd1    $8f
8380: c6                           .dd1    $c6
8381: a9                           .dd1    $a9
8382: 03                           .dd1    $03
8383: 8d                           .dd1    $8d
8384: b1                           .dd1    $b1
8385: 20                           .dd1    $20
8386: e6                           .dd1    $e6
8387: b0                           .dd1    $b0
8388: 4c                           .dd1    $4c
8389: 2e                           .dd1    $2e
838a: 82                           .dd1    $82
838b: a5                           .dd1    $a5
838c: b3                           .dd1    $b3
838d: 29                           .dd1    $29
838e: 84                           .dd1    $84
838f: c9                           .dd1    $c9
8390: 84                           .dd1    $84
8391: d0                           .dd1    $d0
8392: 1c                           .dd1    $1c
8393: a5                           .dd1    $a5
8394: b5                           .dd1    $b5
8395: 29                           .dd1    $29
8396: 10                           .dd1    $10
8397: f0                           .dd1    $f0
8398: 16                           .dd1    $16
8399: a9                           .dd1    $a9
839a: 29                           .dd1    $29
839b: a0                           .dd1    $a0
839c: 00                           .dd1    $00
839d: 20                           .dd1    $20
839e: bc                           .dd1    $bc
839f: 8c                           .dd1    $8c
83a0: a9                           .dd1    $a9
83a1: 02                           .dd1    $02
83a2: 20                           .dd1    $20
83a3: d4                           .dd1    $d4
83a4: f1                           .dd1    $f1
83a5: a9                           .dd1    $a9
83a6: 2a                           .dd1    $2a
83a7: a0                           .dd1    $a0
83a8: 00                           .dd1    $00
83a9: 20                           .dd1    $20
83aa: bc                           .dd1    $bc
83ab: 8c                           .dd1    $8c
83ac: 20                           .dd1    $20
83ad: 8f                           .dd1    $8f
83ae: c6                           .dd1    $c6
83af: 4c                           .dd1    $4c
83b0: 2e                           .dd1    $2e
83b1: 82                           .dd1    $82
83b2: a9                           .dd1    $a9
83b3: 00                           .dd1    $00
83b4: 85                           .dd1    $85
83b5: b1                           .dd1    $b1
83b6: 85                           .dd1    $85
83b7: 5e                           .dd1    $5e
83b8: 85                           .dd1    $85
83b9: 5f                           .dd1    $5f
83ba: 20                           .dd1    $20
83bb: 18                           .dd1    $18
83bc: 86                           .dd1    $86
83bd: a9                           .dd1    $a9
83be: 00                           .dd1    $00
83bf: 8d                           .dd1    $8d
83c0: 10                           .dd1    $10
83c1: 20                           .dd1    $20
83c2: a9                           .dd1    $a9
83c3: 10                           .dd1    $10
83c4: 8d                           .dd1    $8d
83c5: 11                           .dd1    $11
83c6: 20                           .dd1    $20
83c7: a9                           .dd1    $a9
83c8: c0                           .dd1    $c0
83c9: 8d                           .dd1    $8d
83ca: 20                           .dd1    $20
83cb: 20                           .dd1    $20
83cc: a9                           .dd1    $a9
83cd: db                           .dd1    $db
83ce: 8d                           .dd1    $8d
83cf: 21                           .dd1    $21
83d0: 20                           .dd1    $20
83d1: a9                           .dd1    $a9
83d2: c0                           .dd1    $c0
83d3: 8d                           .dd1    $8d
83d4: 30                           .dd1    $30
83d5: 20                           .dd1    $20
83d6: a9                           .dd1    $a9
83d7: 18                           .dd1    $18
83d8: 8d                           .dd1    $8d
83d9: 31                           .dd1    $31
83da: 20                           .dd1    $20
83db: a9                           .dd1    $a9
83dc: 36                           .dd1    $36
83dd: a0                           .dd1    $a0
83de: b0                           .dd1    $b0
83df: 20                           .dd1    $20
83e0: bc                           .dd1    $bc
83e1: 8c                           .dd1    $8c
83e2: a9                           .dd1    $a9
83e3: 3a                           .dd1    $3a
83e4: a0                           .dd1    $a0
83e5: 00                           .dd1    $00
83e6: 20                           .dd1    $20
83e7: bc                           .dd1    $bc
83e8: 8c                           .dd1    $8c
83e9: a9                           .dd1    $a9
83ea: 3b                           .dd1    $3b
83eb: a0                           .dd1    $a0
83ec: 00                           .dd1    $00
83ed: 20                           .dd1    $20
83ee: bc                           .dd1    $bc
83ef: 8c                           .dd1    $8c
83f0: a9                           .dd1    $a9
83f1: 40                           .dd1    $40
83f2: a0                           .dd1    $a0
83f3: 00                           .dd1    $00
83f4: 20                           .dd1    $20
83f5: bc                           .dd1    $bc
83f6: 8c                           .dd1    $8c
83f7: a9                           .dd1    $a9
83f8: 41                           .dd1    $41
83f9: a0                           .dd1    $a0
83fa: 00                           .dd1    $00
83fb: 20                           .dd1    $20
83fc: bc                           .dd1    $bc
83fd: 8c                           .dd1    $8c
83fe: ad                           .dd1    $ad
83ff: bc                           .dd1    $bc
8400: 08                           .dd1    $08
8401: 8d                           .dd1    $8d
8402: c1                           .dd1    $c1
8403: 05                           .dd1    $05
8404: 8d                           .dd1    $8d
8405: e5                           .dd1    $e5
8406: 06                           .dd1    $06
8407: ad                           .dd1    $ad
8408: 25                           .dd1    $25
8409: eb                           .dd1    $eb
840a: 8d                           .dd1    $8d
840b: e7                           .dd1    $e7
840c: 06                           .dd1    $06
840d: a9                           .dd1    $a9
840e: 00                           .dd1    $00
840f: 8d                           .dd1    $8d
8410: e4                           .dd1    $e4
8411: 06                           .dd1    $06
8412: 8d                           .dd1    $8d
8413: e6                           .dd1    $e6
8414: 06                           .dd1    $06
8415: a9                           .dd1    $a9
8416: 9a                           .dd1    $9a
8417: 8d                           .dd1    $8d
8418: e8                           .dd1    $e8
8419: 06                           .dd1    $06
841a: a9                           .dd1    $a9
841b: 97                           .dd1    $97
841c: 8d                           .dd1    $8d
841d: e9                           .dd1    $e9
841e: 06                           .dd1    $06
841f: 20                           .dd1    $20
8420: fd                           .dd1    $fd
8421: 94                           .dd1    $94
8422: e6                           .dd1    $e6
8423: b0                           .dd1    $b0
8424: 4c                           .dd1    $4c
8425: 2e                           .dd1    $2e
8426: 82                           .dd1    $82
8427: ad                           .dd1    $ad
8428: bc                           .dd1    $bc
8429: 08                           .dd1    $08
842a: 8d                           .dd1    $8d
842b: e5                           .dd1    $e5
842c: 06                           .dd1    $06
842d: a9                           .dd1    $a9
842e: 00                           .dd1    $00
842f: 8d                           .dd1    $8d
8430: e4                           .dd1    $e4
8431: 06                           .dd1    $06
8432: 20                           .dd1    $20
8433: 2b                           .dd1    $2b
8434: 95                           .dd1    $95
8435: ad                           .dd1    $ad
8436: e5                           .dd1    $e5
8437: 06                           .dd1    $06
8438: 8d                           .dd1    $8d
8439: bc                           .dd1    $bc
843a: 08                           .dd1    $08
843b: 4c                           .dd1    $4c
843c: 2e                           .dd1    $2e
843d: 82                           .dd1    $82
843e: ad                           .dd1    $ad
843f: bc                           .dd1    $bc
8440: 08                           .dd1    $08
8441: cd                           .dd1    $cd
8442: c1                           .dd1    $c1
8443: 05                           .dd1    $05
8444: f0                           .dd1    $f0
8445: 16                           .dd1    $16
8446: a9                           .dd1    $a9
8447: 01                           .dd1    $01
8448: 20                           .dd1    $20
8449: 7c                           .dd1    $7c
844a: ee                           .dd1    $ee
844b: 58                           .dd1    $58
844c: 8d                           .dd1    $8d
844d: 00                           .dd1    $00
844e: 30                           .dd1    $30
844f: a5                           .dd1    $a5
8450: 6c                           .dd1    $6c
8451: c5                           .dd1    $c5
8452: 6d                           .dd1    $6d
8453: d0                           .dd1    $d0
8454: 04                           .dd1    $04
8455: a5                           .dd1    $a5
8456: 6e                           .dd1    $6e
8457: c9                           .dd1    $c9
8458: ff                           .dd1    $ff
8459: d0                           .dd1    $d0
845a: f1                           .dd1    $f1
845b: 78                           .dd1    $78
845c: e6                           .dd1    $e6
845d: b0                           .dd1    $b0
845e: 4c                           .dd1    $4c
845f: 2e                           .dd1    $2e
8460: 82                           .dd1    $82
8461: a9                           .dd1    $a9
8462: 00                           .dd1    $00
8463: 85                           .dd1    $85
8464: b1                           .dd1    $b1
8465: 85                           .dd1    $85
8466: 5e                           .dd1    $5e
8467: 85                           .dd1    $85
8468: 5f                           .dd1    $5f
8469: 20                           .dd1    $20
846a: 18                           .dd1    $18
846b: 86                           .dd1    $86
846c: a9                           .dd1    $a9
846d: 37                           .dd1    $37
846e: a0                           .dd1    $a0
846f: b0                           .dd1    $b0
8470: 20                           .dd1    $20
8471: bc                           .dd1    $bc
8472: 8c                           .dd1    $8c
8473: a9                           .dd1    $a9
8474: 3a                           .dd1    $3a
8475: a0                           .dd1    $a0
8476: 00                           .dd1    $00
8477: 20                           .dd1    $20
8478: bc                           .dd1    $bc
8479: 8c                           .dd1    $8c
847a: a9                           .dd1    $a9
847b: 3b                           .dd1    $3b
847c: a0                           .dd1    $a0
847d: 00                           .dd1    $00
847e: 20                           .dd1    $20
847f: bc                           .dd1    $bc
8480: 8c                           .dd1    $8c
8481: a9                           .dd1    $a9
8482: 40                           .dd1    $40
8483: a0                           .dd1    $a0
8484: 00                           .dd1    $00
8485: 20                           .dd1    $20
8486: bc                           .dd1    $bc
8487: 8c                           .dd1    $8c
8488: a9                           .dd1    $a9
8489: 41                           .dd1    $41
848a: a0                           .dd1    $a0
848b: 00                           .dd1    $00
848c: 20                           .dd1    $20
848d: bc                           .dd1    $bc
848e: 8c                           .dd1    $8c
848f: ad                           .dd1    $ad
8490: ba                           .dd1    $ba
8491: 08                           .dd1    $08
8492: 8d                           .dd1    $8d
8493: c0                           .dd1    $c0
8494: 05                           .dd1    $05
8495: 8d                           .dd1    $8d
8496: e4                           .dd1    $e4
8497: 06                           .dd1    $06
8498: ad                           .dd1    $ad
8499: bb                           .dd1    $bb
849a: 08                           .dd1    $08
849b: 8d                           .dd1    $8d
849c: c1                           .dd1    $c1
849d: 05                           .dd1    $05
849e: 8d                           .dd1    $8d
849f: e5                           .dd1    $e5
84a0: 06                           .dd1    $06
84a1: ad                           .dd1    $ad
84a2: 26                           .dd1    $26
84a3: eb                           .dd1    $eb
84a4: 8d                           .dd1    $8d
84a5: e6                           .dd1    $e6
84a6: 06                           .dd1    $06
84a7: ad                           .dd1    $ad
84a8: 27                           .dd1    $27
84a9: eb                           .dd1    $eb
84aa: 8d                           .dd1    $8d
84ab: e7                           .dd1    $e7
84ac: 06                           .dd1    $06
84ad: a9                           .dd1    $a9
84ae: 5a                           .dd1    $5a
84af: 8d                           .dd1    $8d
84b0: e8                           .dd1    $e8
84b1: 06                           .dd1    $06
84b2: a9                           .dd1    $a9
84b3: 99                           .dd1    $99
84b4: 8d                           .dd1    $8d
84b5: e9                           .dd1    $e9
84b6: 06                           .dd1    $06
84b7: 20                           .dd1    $20
84b8: fd                           .dd1    $fd
84b9: 94                           .dd1    $94
84ba: e6                           .dd1    $e6
84bb: b0                           .dd1    $b0
84bc: 4c                           .dd1    $4c
84bd: 2e                           .dd1    $2e
84be: 82                           .dd1    $82
84bf: ad                           .dd1    $ad
84c0: ba                           .dd1    $ba
84c1: 08                           .dd1    $08
84c2: 8d                           .dd1    $8d
84c3: e4                           .dd1    $e4
84c4: 06                           .dd1    $06
84c5: ad                           .dd1    $ad
84c6: bb                           .dd1    $bb
84c7: 08                           .dd1    $08
84c8: 8d                           .dd1    $8d
84c9: e5                           .dd1    $e5
84ca: 06                           .dd1    $06
84cb: 20                           .dd1    $20
84cc: 2b                           .dd1    $2b
84cd: 95                           .dd1    $95
84ce: ad                           .dd1    $ad
84cf: e5                           .dd1    $e5
84d0: 06                           .dd1    $06
84d1: 8d                           .dd1    $8d
84d2: bb                           .dd1    $bb
84d3: 08                           .dd1    $08
84d4: ad                           .dd1    $ad
84d5: e4                           .dd1    $e4
84d6: 06                           .dd1    $06
84d7: 8d                           .dd1    $8d
84d8: ba                           .dd1    $ba
84d9: 08                           .dd1    $08
84da: 4c                           .dd1    $4c
84db: 2e                           .dd1    $2e
84dc: 82                           .dd1    $82
84dd: ad                           .dd1    $ad
84de: ba                           .dd1    $ba
84df: 08                           .dd1    $08
84e0: cd                           .dd1    $cd
84e1: c0                           .dd1    $c0
84e2: 05                           .dd1    $05
84e3: d0                           .dd1    $d0
84e4: 08                           .dd1    $08
84e5: ad                           .dd1    $ad
84e6: bb                           .dd1    $bb
84e7: 08                           .dd1    $08
84e8: cd                           .dd1    $cd
84e9: c1                           .dd1    $c1
84ea: 05                           .dd1    $05
84eb: f0                           .dd1    $f0
84ec: 16                           .dd1    $16
84ed: a9                           .dd1    $a9
84ee: 01                           .dd1    $01
84ef: 20                           .dd1    $20
84f0: 7c                           .dd1    $7c
84f1: ee                           .dd1    $ee
84f2: 58                           .dd1    $58
84f3: 8d                           .dd1    $8d
84f4: 00                           .dd1    $00
84f5: 30                           .dd1    $30
84f6: a5                           .dd1    $a5
84f7: 6c                           .dd1    $6c
84f8: c5                           .dd1    $c5
84f9: 6d                           .dd1    $6d
84fa: d0                           .dd1    $d0
84fb: 04                           .dd1    $04
84fc: a5                           .dd1    $a5
84fd: 6e                           .dd1    $6e
84fe: c9                           .dd1    $c9
84ff: ff                           .dd1    $ff
8500: d0                           .dd1    $d0
8501: f1                           .dd1    $f1
8502: 78                           .dd1    $78
8503: e6                           .dd1    $e6
8504: b0                           .dd1    $b0
8505: 4c                           .dd1    $4c
8506: 2e                           .dd1    $2e
8507: 82                           .dd1    $82
8508: 80                           .dd1    $80
8509: 40                           .dd1    $40
850a: 20                           .dd1    $20
850b: 10                           .dd1    $10
850c: 08                           .dd1    $08
850d: 04                           .dd1    $04
850e: 02                           .dd1    $02
850f: 01                           .dd1    $01
8510: a9                           .dd1    $a9
8511: 00                           .dd1    $00
8512: 85                           .dd1    $85
8513: b1                           .dd1    $b1
8514: 85                           .dd1    $85
8515: 5e                           .dd1    $5e
8516: 85                           .dd1    $85
8517: 5f                           .dd1    $5f
8518: 20                           .dd1    $20
8519: 18                           .dd1    $18
851a: 86                           .dd1    $86
851b: a9                           .dd1    $a9
851c: 38                           .dd1    $38
851d: a0                           .dd1    $a0
851e: b0                           .dd1    $b0
851f: 20                           .dd1    $20
8520: bc                           .dd1    $bc
8521: 8c                           .dd1    $8c
8522: a9                           .dd1    $a9
8523: 42                           .dd1    $42
8524: a0                           .dd1    $a0
8525: 00                           .dd1    $00
8526: 20                           .dd1    $20
8527: bc                           .dd1    $bc
8528: 8c                           .dd1    $8c
8529: a9                           .dd1    $a9
852a: 43                           .dd1    $43
852b: a0                           .dd1    $a0
852c: 00                           .dd1    $00
852d: 20                           .dd1    $20
852e: bc                           .dd1    $bc
852f: 8c                           .dd1    $8c
8530: a9                           .dd1    $a9
8531: 00                           .dd1    $00
8532: 8d                           .dd1    $8d
8533: c1                           .dd1    $c1
8534: 05                           .dd1    $05
8535: 8d                           .dd1    $8d
8536: fa                           .dd1    $fa
8537: 08                           .dd1    $08
8538: 8d                           .dd1    $8d
8539: e4                           .dd1    $e4
853a: 06                           .dd1    $06
853b: 8d                           .dd1    $8d
853c: e5                           .dd1    $e5
853d: 06                           .dd1    $06
853e: 8d                           .dd1    $8d
853f: e6                           .dd1    $e6
8540: 06                           .dd1    $06
8541: 8d                           .dd1    $8d
8542: e7                           .dd1    $e7
8543: 06                           .dd1    $06
8544: a9 ba 8d e8                  .str    ↑“):”,$8d,“h”
8548: 06                           .dd1    $06
8549: a9                           .dd1    $a9
854a: 99                           .dd1    $99
854b: 8d                           .dd1    $8d
854c: e9                           .dd1    $e9
854d: 06                           .dd1    $06
854e: 20                           .dd1    $20
854f: fd                           .dd1    $fd
8550: 94                           .dd1    $94
8551: e6                           .dd1    $e6
8552: b0                           .dd1    $b0
8553: 4c                           .dd1    $4c
8554: 2e                           .dd1    $2e
8555: 82                           .dd1    $82
8556: ad                           .dd1    $ad
8557: fa                           .dd1    $fa
8558: 08                           .dd1    $08
8559: 8d                           .dd1    $8d
855a: e5                           .dd1    $e5
855b: 06                           .dd1    $06
855c: 20                           .dd1    $20
855d: 2b                           .dd1    $2b
855e: 95                           .dd1    $95
855f: ad                           .dd1    $ad
8560: e5                           .dd1    $e5
8561: 06                           .dd1    $06
8562: 8d                           .dd1    $8d
8563: fa                           .dd1    $fa
8564: 08                           .dd1    $08
8565: 4c                           .dd1    $4c
8566: 2e                           .dd1    $2e
8567: 82                           .dd1    $82
8568: ad                           .dd1    $ad
8569: fa                           .dd1    $fa
856a: 08                           .dd1    $08
856b: 29                           .dd1    $29
856c: 07                           .dd1    $07
856d: f0                           .dd1    $f0
856e: 20                           .dd1    $20
856f: a9                           .dd1    $a9
8570: 39                           .dd1    $39
8571: a0                           .dd1    $a0
8572: b0                           .dd1    $b0
8573: 20                           .dd1    $20
8574: bc                           .dd1    $bc
8575: 8c                           .dd1    $8c
8576: ad                           .dd1    $ad
8577: fa                           .dd1    $fa
8578: 08                           .dd1    $08
8579: 29                           .dd1    $29
857a: 07                           .dd1    $07
857b: 20                           .dd1    $20
857c: d4                           .dd1    $d4
857d: f1                           .dd1    $f1
857e: 58                           .dd1    $58
857f: 8d                           .dd1    $8d
8580: 00                           .dd1    $00
8581: 30                           .dd1    $30
8582: a5                           .dd1    $a5
8583: 6c                           .dd1    $6c
8584: c5                           .dd1    $c5
8585: 6d                           .dd1    $6d
8586: d0                           .dd1    $d0
8587: 04                           .dd1    $04
8588: a5                           .dd1    $a5
8589: 6e                           .dd1    $6e
858a: c9                           .dd1    $c9
858b: ff                           .dd1    $ff
858c: d0                           .dd1    $d0
858d: f1                           .dd1    $f1
858e: 78                           .dd1    $78
858f: e6                           .dd1    $e6
8590: b0                           .dd1    $b0
8591: 4c                           .dd1    $4c
8592: 2e                           .dd1    $2e
8593: 82                           .dd1    $82
8594: a9                           .dd1    $a9
8595: ff                           .dd1    $ff
8596: 8d                           .dd1    $8d
8597: 89                           .dd1    $89
8598: 06                           .dd1    $06
8599: 20                           .dd1    $20
859a: 9c                           .dd1    $9c
859b: 93                           .dd1    $93
859c: a5                           .dd1    $a5
859d: b5                           .dd1    $b5
859e: 09                           .dd1    $09
859f: 04                           .dd1    $04
85a0: 85                           .dd1    $85
85a1: b5                           .dd1    $b5
85a2: a9                           .dd1    $a9
85a3: ff                           .dd1    $ff
85a4: 85                           .dd1    $85
85a5: 9b                           .dd1    $9b
85a6: e6 b0 a5 b5                  .str    ↑“f0%5”
85aa: 29                           .dd1    $29
85ab: 08                           .dd1    $08
85ac: f0                           .dd1    $f0
85ad: 08                           .dd1    $08
85ae: c6                           .dd1    $c6
85af: 9b                           .dd1    $9b
85b0: 10                           .dd1    $10
85b1: 04                           .dd1    $04
85b2: a9                           .dd1    $a9
85b3: 08                           .dd1    $08
85b4: 85                           .dd1    $85
85b5: 9b                           .dd1    $9b
85b6: a5                           .dd1    $a5
85b7: b5                           .dd1    $b5
85b8: 29                           .dd1    $29
85b9: 04                           .dd1    $04
85ba: f0                           .dd1    $f0
85bb: 0c                           .dd1    $0c
85bc: e6                           .dd1    $e6
85bd: 9b                           .dd1    $9b
85be: a5                           .dd1    $a5
85bf: 9b                           .dd1    $9b
85c0: c9                           .dd1    $c9
85c1: 09                           .dd1    $09
85c2: 90                           .dd1    $90
85c3: 04                           .dd1    $04
85c4: a9                           .dd1    $a9
85c5: 00                           .dd1    $00
85c6: 85                           .dd1    $85
85c7: 9b                           .dd1    $9b
85c8: a5                           .dd1    $a5
85c9: b5                           .dd1    $b5
85ca: 29                           .dd1    $29
85cb: 10                           .dd1    $10
85cc: f0                           .dd1    $f0
85cd: 03                           .dd1    $03
85ce: 20                           .dd1    $20
85cf: 9c                           .dd1    $9c
85d0: 93                           .dd1    $93
85d1: a5                           .dd1    $a5
85d2: b5                           .dd1    $b5
85d3: 29                           .dd1    $29
85d4: 0c                           .dd1    $0c
85d5: f0                           .dd1    $f0
85d6: 35                           .dd1    $35
85d7: a4                           .dd1    $a4
85d8: 9b                           .dd1    $9b
85d9: b9                           .dd1    $b9
85da: 0f                           .dd1    $0f
85db: 86                           .dd1    $86
85dc: 85                           .dd1    $85
85dd: 5e                           .dd1    $5e
85de: a9                           .dd1    $a9
85df: 00                           .dd1    $00
85e0: 85                           .dd1    $85
85e1: 5f                           .dd1    $5f
85e2: 20                           .dd1    $20
85e3: 18                           .dd1    $18
85e4: 86                           .dd1    $86
85e5: a9                           .dd1    $a9
85e6: 17                           .dd1    $17
85e7: a0                           .dd1    $a0
85e8: 00                           .dd1    $00
85e9: 20                           .dd1    $20
85ea: bc                           .dd1    $bc
85eb: 8c                           .dd1    $8c
85ec: a9                           .dd1    $a9
85ed: 18                           .dd1    $18
85ee: a0                           .dd1    $a0
85ef: 00                           .dd1    $00
85f0: 20                           .dd1    $20
85f1: bc                           .dd1    $bc
85f2: 8c                           .dd1    $8c
85f3: a9                           .dd1    $a9
85f4: 19                           .dd1    $19
85f5: a0                           .dd1    $a0
85f6: 00                           .dd1    $00
85f7: 20                           .dd1    $20
85f8: bc                           .dd1    $bc
85f9: 8c                           .dd1    $8c
85fa: a9                           .dd1    $a9
85fb: 1a                           .dd1    $1a
85fc: a0                           .dd1    $a0
85fd: 00                           .dd1    $00
85fe: 20                           .dd1    $20
85ff: bc                           .dd1    $bc
8600: 8c                           .dd1    $8c
8601: ad                           .dd1    $ad
8602: 89                           .dd1    $89
8603: 06                           .dd1    $06
8604: 18                           .dd1    $18
8605: 69                           .dd1    $69
8606: 1c                           .dd1    $1c
8607: a0                           .dd1    $a0
8608: 60                           .dd1    $60
8609: 20                           .dd1    $20
860a: bc                           .dd1    $bc
860b: 8c                           .dd1    $8c
860c: 4c                           .dd1    $4c
860d: 2e                           .dd1    $2e
860e: 82                           .dd1    $82
860f: 10                           .dd1    $10
8610: 7f                           .dd1    $7f
8611: 7d 7e 79 7a+                 .str    “}~yz{|”
8617: 0f                           .dd1    $0f
8618: a9                           .dd1    $a9
8619: 00                           .dd1    $00
861a: 85                           .dd1    $85
861b: aa                           .dd1    $aa
861c: a9                           .dd1    $a9
861d: 10                           .dd1    $10
861e: 85                           .dd1    $85
861f: ab                           .dd1    $ab
8620: a0                           .dd1    $a0
8621: 00                           .dd1    $00
8622: a5                           .dd1    $a5
8623: 5e                           .dd1    $5e
8624: 91                           .dd1    $91
8625: aa                           .dd1    $aa
8626: c8                           .dd1    $c8
8627: a5                           .dd1    $a5
8628: 5f                           .dd1    $5f
8629: 91                           .dd1    $91
862a: aa c8 d0 f4+                 .str    ↑“*HPtf+%+I”
8633: 20                           .dd1    $20
8634: 90                           .dd1    $90
8635: ea                           .dd1    $ea
8636: 60                           .dd1    $60
8637: 20                           .dd1    $20
8638: 90                           .dd1    $90
8639: 92                           .dd1    $92
863a: a9                           .dd1    $a9
863b: 00                           .dd1    $00
863c: 85                           .dd1    $85
863d: 5e                           .dd1    $5e
863e: 85                           .dd1    $85
863f: 5f                           .dd1    $5f
8640: 20                           .dd1    $20
8641: 18                           .dd1    $18
8642: 86                           .dd1    $86
8643: a9                           .dd1    $a9
8644: 5a                           .dd1    $5a
8645: 85                           .dd1    $85
8646: ad                           .dd1    $ad
8647: a9                           .dd1    $a9
8648: 86                           .dd1    $86
8649: 85                           .dd1    $85
864a: ae                           .dd1    $ae
864b: 20                           .dd1    $20
864c: 0a                           .dd1    $0a
864d: 87                           .dd1    $87
864e: a9                           .dd1    $a9
864f: 1b                           .dd1    $1b
8650: a0                           .dd1    $a0
8651: 00                           .dd1    $00
8652: 20                           .dd1    $20
8653: bc                           .dd1    $bc
8654: 8c                           .dd1    $8c
8655: e6                           .dd1    $e6
8656: b0                           .dd1    $b0
8657: 4c                           .dd1    $4c
8658: 2e                           .dd1    $2e
8659: 82                           .dd1    $82
865a: 2f                           .dd1    $2f
865b: ff                           .dd1    $ff
865c: 10                           .dd1    $10
865d: 3f                           .dd1    $3f
865e: ff                           .dd1    $ff
865f: 10                           .dd1    $10
8660: 2f                           .dd1    $2f
8661: ff                           .dd1    $ff
8662: 10                           .dd1    $10
8663: 3f                           .dd1    $3f
8664: ff                           .dd1    $ff
8665: 10                           .dd1    $10
8666: 2f                           .dd1    $2f
8667: ff                           .dd1    $ff
8668: 10                           .dd1    $10
8669: 3f                           .dd1    $3f
866a: ff                           .dd1    $ff
866b: 10                           .dd1    $10
866c: 2f                           .dd1    $2f
866d: ff                           .dd1    $ff
866e: 10                           .dd1    $10
866f: 3f                           .dd1    $3f
8670: ff                           .dd1    $ff
8671: 10                           .dd1    $10
8672: 2f                           .dd1    $2f
8673: ff                           .dd1    $ff
8674: 10                           .dd1    $10
8675: 3f                           .dd1    $3f
8676: ff                           .dd1    $ff
8677: 10                           .dd1    $10
8678: 2f                           .dd1    $2f
8679: ff                           .dd1    $ff
867a: 10                           .dd1    $10
867b: 3f                           .dd1    $3f
867c: ff                           .dd1    $ff
867d: 10                           .dd1    $10
867e: 2f                           .dd1    $2f
867f: ff                           .dd1    $ff
8680: 10                           .dd1    $10
8681: 3f                           .dd1    $3f
8682: ff                           .dd1    $ff
8683: 10                           .dd1    $10
8684: 2f                           .dd1    $2f
8685: ff                           .dd1    $ff
8686: 10                           .dd1    $10
8687: 3f                           .dd1    $3f
8688: ff                           .dd1    $ff
8689: 10                           .dd1    $10
868a: 2f                           .dd1    $2f
868b: ff                           .dd1    $ff
868c: 10                           .dd1    $10
868d: 4f                           .dd1    $4f
868e: ff                           .dd1    $ff
868f: 10                           .dd1    $10
8690: 2f                           .dd1    $2f
8691: ff                           .dd1    $ff
8692: 10                           .dd1    $10
8693: 4f                           .dd1    $4f
8694: ff                           .dd1    $ff
8695: 10                           .dd1    $10
8696: 2f                           .dd1    $2f
8697: ff                           .dd1    $ff
8698: 10                           .dd1    $10
8699: 4f                           .dd1    $4f
869a: ff                           .dd1    $ff
869b: 10                           .dd1    $10
869c: 2f                           .dd1    $2f
869d: ff                           .dd1    $ff
869e: 10                           .dd1    $10
869f: 4f                           .dd1    $4f
86a0: ff                           .dd1    $ff
86a1: 10                           .dd1    $10
86a2: 2f                           .dd1    $2f
86a3: ff                           .dd1    $ff
86a4: 10                           .dd1    $10
86a5: 4f                           .dd1    $4f
86a6: ff                           .dd1    $ff
86a7: 10                           .dd1    $10
86a8: 2f                           .dd1    $2f
86a9: ff                           .dd1    $ff
86aa: 10                           .dd1    $10
86ab: 4f                           .dd1    $4f
86ac: ff                           .dd1    $ff
86ad: 10                           .dd1    $10
86ae: 2f                           .dd1    $2f
86af: ff                           .dd1    $ff
86b0: 10                           .dd1    $10
86b1: 4f                           .dd1    $4f
86b2: ff                           .dd1    $ff
86b3: 10                           .dd1    $10
86b4: 2f                           .dd1    $2f
86b5: ff                           .dd1    $ff
86b6: 10                           .dd1    $10
86b7: 4f                           .dd1    $4f
86b8: ff                           .dd1    $ff
86b9: 10                           .dd1    $10
86ba: 2f                           .dd1    $2f
86bb: ff                           .dd1    $ff
86bc: 10                           .dd1    $10
86bd: 5f                           .dd1    $5f
86be: ff                           .dd1    $ff
86bf: 10                           .dd1    $10
86c0: 2f                           .dd1    $2f
86c1: ff                           .dd1    $ff
86c2: 10                           .dd1    $10
86c3: 5f                           .dd1    $5f
86c4: ff                           .dd1    $ff
86c5: 10                           .dd1    $10
86c6: 2f                           .dd1    $2f
86c7: ff                           .dd1    $ff
86c8: 10                           .dd1    $10
86c9: 5f                           .dd1    $5f
86ca: ff                           .dd1    $ff
86cb: 10                           .dd1    $10
86cc: 2f                           .dd1    $2f
86cd: ff                           .dd1    $ff
86ce: 10                           .dd1    $10
86cf: 5f                           .dd1    $5f
86d0: ff                           .dd1    $ff
86d1: 10                           .dd1    $10
86d2: 2f                           .dd1    $2f
86d3: ff                           .dd1    $ff
86d4: 10                           .dd1    $10
86d5: 5f                           .dd1    $5f
86d6: ff                           .dd1    $ff
86d7: 10                           .dd1    $10
86d8: 2f                           .dd1    $2f
86d9: ff                           .dd1    $ff
86da: 10                           .dd1    $10
86db: 5f                           .dd1    $5f
86dc: ff                           .dd1    $ff
86dd: 10                           .dd1    $10
86de: 2f                           .dd1    $2f
86df: ff                           .dd1    $ff
86e0: 10                           .dd1    $10
86e1: 5f                           .dd1    $5f
86e2: ff                           .dd1    $ff
86e3: 10                           .dd1    $10
86e4: 2f                           .dd1    $2f
86e5: ff                           .dd1    $ff
86e6: 10                           .dd1    $10
86e7: 5f                           .dd1    $5f
86e8: ff                           .dd1    $ff
86e9: 10                           .dd1    $10
86ea: a2                           .dd1    $a2
86eb: 00                           .dd1    $00
86ec: 8a                           .dd1    $8a
86ed: 9d                           .dd1    $9d
86ee: 00                           .dd1    $00
86ef: 20                           .dd1    $20
86f0: e8 d0 f9 a9                  .str    ↑“hPy)”
86f4: 97                           .dd1    $97
86f5: 85                           .dd1    $85
86f6: ad                           .dd1    $ad
86f7: a9                           .dd1    $a9
86f8: 87                           .dd1    $87
86f9: 85                           .dd1    $85
86fa: ae                           .dd1    $ae
86fb: 20                           .dd1    $20
86fc: 0a                           .dd1    $0a
86fd: 87                           .dd1    $87
86fe: a9                           .dd1    $a9
86ff: 22                           .dd1    $22
8700: a0                           .dd1    $a0
8701: 00                           .dd1    $00
8702: 20                           .dd1    $20
8703: bc                           .dd1    $bc
8704: 8c                           .dd1    $8c
8705: e6                           .dd1    $e6
8706: b0                           .dd1    $b0
8707: 4c                           .dd1    $4c
8708: 2e                           .dd1    $2e
8709: 82                           .dd1    $82
870a: a9                           .dd1    $a9
870b: 00                           .dd1    $00
870c: 85                           .dd1    $85
870d: 5e                           .dd1    $5e
870e: 85                           .dd1    $85
870f: 5f                           .dd1    $5f
8710: 20                           .dd1    $20
8711: 18                           .dd1    $18
8712: 86                           .dd1    $86
8713: a9                           .dd1    $a9
8714: 88                           .dd1    $88
8715: 85                           .dd1    $85
8716: aa                           .dd1    $aa
8717: a9                           .dd1    $a9
8718: 11                           .dd1    $11
8719: 85                           .dd1    $85
871a: ab                           .dd1    $ab
871b: a2                           .dd1    $a2
871c: 00                           .dd1    $00
871d: a9                           .dd1    $a9
871e: 01                           .dd1    $01
871f: 8d                           .dd1    $8d
8720: 8b                           .dd1    $8b
8721: 06                           .dd1    $06
8722: a0                           .dd1    $a0
8723: 00                           .dd1    $00
8724: ce                           .dd1    $ce
8725: 8b                           .dd1    $8b
8726: 06                           .dd1    $06
8727: d0                           .dd1    $d0
8728: 26                           .dd1    $26
8729: a1                           .dd1    $a1
872a: ad                           .dd1    $ad
872b: 85                           .dd1    $85
872c: 5e                           .dd1    $5e
872d: 20                           .dd1    $20
872e: 8b                           .dd1    $8b
872f: 87 a1 ad 8d+                 .str    ↑$87,“!-”,$8d,$8a
8734: 06                           .dd1    $06
8735: 20                           .dd1    $20
8736: 8b                           .dd1    $8b
8737: 87 a1 ad 8d                  .str    ↑$87,“!-”,$8d
873b: 8b                           .dd1    $8b
873c: 06                           .dd1    $06
873d: 20                           .dd1    $20
873e: 8b                           .dd1    $8b
873f: 87                           .dd1    $87
8740: a5                           .dd1    $a5
8741: 5e                           .dd1    $5e
8742: 29                           .dd1    $29
8743: f0                           .dd1    $f0
8744: 85                           .dd1    $85
8745: 5f                           .dd1    $5f
8746: a5                           .dd1    $a5
8747: 5e                           .dd1    $5e
8748: 29                           .dd1    $29
8749: 0f                           .dd1    $0f
874a: 85                           .dd1    $85
874b: 5e                           .dd1    $5e
874c: b8                           .dd1    $b8
874d: 50                           .dd1    $50
874e: 15                           .dd1    $15
874f: a5                           .dd1    $a5
8750: 5e                           .dd1    $5e
8751: 18                           .dd1    $18
8752: 6d                           .dd1    $6d
8753: 8a                           .dd1    $8a
8754: 06                           .dd1    $06
8755: 85                           .dd1    $85
8756: 5e                           .dd1    $5e
8757: 29                           .dd1    $29
8758: f0                           .dd1    $f0
8759: 18                           .dd1    $18
875a: 65                           .dd1    $65
875b: 5f                           .dd1    $5f
875c: 85                           .dd1    $85
875d: 5f                           .dd1    $5f
875e: a5                           .dd1    $a5
875f: 5e                           .dd1    $5e
8760: 29                           .dd1    $29
8761: 0f                           .dd1    $0f
8762: 85                           .dd1    $85
8763: 5e                           .dd1    $5e
8764: a5                           .dd1    $a5
8765: 5e                           .dd1    $5e
8766: 91                           .dd1    $91
8767: aa                           .dd1    $aa
8768: c8                           .dd1    $c8
8769: a5                           .dd1    $a5
876a: 5f                           .dd1    $5f
876b: 91                           .dd1    $91
876c: aa                           .dd1    $aa
876d: c8                           .dd1    $c8
876e: c0                           .dd1    $c0
876f: 40                           .dd1    $40
8770: 90                           .dd1    $90
8771: b2                           .dd1    $b2
8772: a5                           .dd1    $a5
8773: aa                           .dd1    $aa
8774: 18                           .dd1    $18
8775: 69                           .dd1    $69
8776: 80                           .dd1    $80
8777: 85                           .dd1    $85
8778: aa                           .dd1    $aa
8779: a5                           .dd1    $a5
877a: ab                           .dd1    $ab
877b: 69                           .dd1    $69
877c: 00                           .dd1    $00
877d: 85                           .dd1    $85
877e: ab                           .dd1    $ab
877f: c9                           .dd1    $c9
8780: 1e                           .dd1    $1e
8781: 90                           .dd1    $90
8782: 9f                           .dd1    $9f
8783: a9                           .dd1    $a9
8784: 17                           .dd1    $17
8785: a0                           .dd1    $a0
8786: 00                           .dd1    $00
8787: 20                           .dd1    $20
8788: bc                           .dd1    $bc
8789: 8c                           .dd1    $8c
878a: 60                           .dd1    $60
878b: a5                           .dd1    $a5
878c: ad                           .dd1    $ad
878d: 18                           .dd1    $18
878e: 69                           .dd1    $69
878f: 01                           .dd1    $01
8790: 85                           .dd1    $85
8791: ad                           .dd1    $ad
8792: 90                           .dd1    $90
8793: 02                           .dd1    $02
8794: e6                           .dd1    $e6
8795: ae                           .dd1    $ae
8796: 60                           .dd1    $60
8797: 00                           .dd1    $00
8798: 00                           .dd1    $00
8799: 40                           .dd1    $40
879a: 00                           .dd1    $00
879b: 01                           .dd1    $01
879c: 20                           .dd1    $20
879d: 20                           .dd1    $20
879e: 01                           .dd1    $01
879f: 20                           .dd1    $20
87a0: 40                           .dd1    $40
87a1: 01                           .dd1    $01
87a2: 20                           .dd1    $20
87a3: 60                           .dd1    $60
87a4: 01                           .dd1    $01
87a5: 20                           .dd1    $20
87a6: 80                           .dd1    $80
87a7: 01                           .dd1    $01
87a8: 20                           .dd1    $20
87a9: a0                           .dd1    $a0
87aa: 01                           .dd1    $01
87ab: 20                           .dd1    $20
87ac: c0                           .dd1    $c0
87ad: 01                           .dd1    $01
87ae: 20                           .dd1    $20
87af: e0                           .dd1    $e0
87b0: 01                           .dd1    $01
87b1: 20                           .dd1    $20
87b2: 00                           .dd1    $00
87b3: 00                           .dd1    $00
87b4: 80                           .dd1    $80
87b5: 00                           .dd1    $00
87b6: 20                           .dd1    $20
87b7: 08                           .dd1    $08
87b8: 01                           .dd1    $01
87b9: 20                           .dd1    $20
87ba: 08                           .dd1    $08
87bb: 02                           .dd1    $02
87bc: 20                           .dd1    $20
87bd: 08                           .dd1    $08
87be: 03                           .dd1    $03
87bf: 20                           .dd1    $20
87c0: 08                           .dd1    $08
87c1: 04                           .dd1    $04
87c2: 20                           .dd1    $20
87c3: 08                           .dd1    $08
87c4: 05                           .dd1    $05
87c5: 20                           .dd1    $20
87c6: 08                           .dd1    $08
87c7: 06                           .dd1    $06
87c8: 20                           .dd1    $20
87c9: 08                           .dd1    $08
87ca: 07                           .dd1    $07
87cb: 20                           .dd1    $20
87cc: 08                           .dd1    $08
87cd: 08                           .dd1    $08
87ce: 20                           .dd1    $20
87cf: 08                           .dd1    $08
87d0: 09                           .dd1    $09
87d1: 20                           .dd1    $20
87d2: 08                           .dd1    $08
87d3: 0a                           .dd1    $0a
87d4: 20                           .dd1    $20
87d5: 08                           .dd1    $08
87d6: 0b                           .dd1    $0b
87d7: 20                           .dd1    $20
87d8: 08                           .dd1    $08
87d9: 0c                           .dd1    $0c
87da: 20                           .dd1    $20
87db: 08                           .dd1    $08
87dc: 0d                           .dd1    $0d
87dd: 20                           .dd1    $20
87de: 08                           .dd1    $08
87df: 0e                           .dd1    $0e
87e0: 20                           .dd1    $20
87e1: 08                           .dd1    $08
87e2: 0f                           .dd1    $0f
87e3: 20                           .dd1    $20
87e4: 08                           .dd1    $08
87e5: 10                           .dd1    $10
87e6: 20                           .dd1    $20
87e7: 08                           .dd1    $08
87e8: 11                           .dd1    $11
87e9: 20                           .dd1    $20
87ea: 08                           .dd1    $08
87eb: 12                           .dd1    $12
87ec: 20                           .dd1    $20
87ed: 08                           .dd1    $08
87ee: 13                           .dd1    $13
87ef: 20                           .dd1    $20
87f0: 08                           .dd1    $08
87f1: 14                           .dd1    $14
87f2: 20                           .dd1    $20
87f3: 08                           .dd1    $08
87f4: 15                           .dd1    $15
87f5: 20                           .dd1    $20
87f6: 08                           .dd1    $08
87f7: 16                           .dd1    $16
87f8: 20                           .dd1    $20
87f9: 08                           .dd1    $08
87fa: 17                           .dd1    $17
87fb: 20                           .dd1    $20
87fc: 08                           .dd1    $08
87fd: 18                           .dd1    $18
87fe: 20                           .dd1    $20
87ff: 08                           .dd1    $08
8800: 19                           .dd1    $19
8801: 20                           .dd1    $20
8802: 08                           .dd1    $08
8803: 1a                           .dd1    $1a
8804: 20                           .dd1    $20
8805: 08                           .dd1    $08
8806: 1b                           .dd1    $1b
8807: 20                           .dd1    $20
8808: 08                           .dd1    $08
8809: 1c                           .dd1    $1c
880a: 20                           .dd1    $20
880b: 08                           .dd1    $08
880c: 1d                           .dd1    $1d
880d: 20                           .dd1    $20
880e: 08                           .dd1    $08
880f: 1e                           .dd1    $1e
8810: 20                           .dd1    $20
8811: 08                           .dd1    $08
8812: 1f                           .dd1    $1f
8813: 20                           .dd1    $20
8814: 08                           .dd1    $08
8815: 00                           .dd1    $00
8816: 00                           .dd1    $00
8817: 40                           .dd1    $40
8818: 8d                           .dd1    $8d
8819: a1                           .dd1    $a1
881a: 06                           .dd1    $06
881b: a9                           .dd1    $a9
881c: 01                           .dd1    $01
881d: 8d                           .dd1    $8d
881e: a2                           .dd1    $a2
881f: 06                           .dd1    $06
8820: a9                           .dd1    $a9
8821: 00                           .dd1    $00
8822: 8d                           .dd1    $8d
8823: a3                           .dd1    $a3
8824: 06                           .dd1    $06
8825: ad                           .dd1    $ad
8826: a3                           .dd1    $a3
8827: 06                           .dd1    $06
8828: f0 fb ad a1                  .str    ↑“p{-!”
882c: 06                           .dd1    $06
882d: 20                           .dd1    $20
882e: 3b                           .dd1    $3b
882f: 88                           .dd1    $88
8830: a9                           .dd1    $a9
8831: 03                           .dd1    $03
8832: 8d                           .dd1    $8d
8833: a2                           .dd1    $a2
8834: 06                           .dd1    $06
8835: ad                           .dd1    $ad
8836: a3                           .dd1    $a3
8837: 06                           .dd1    $06
8838: d0                           .dd1    $d0
8839: fb                           .dd1    $fb
883a: 60                           .dd1    $60
883b: 8d                           .dd1    $8d
883c: 51                           .dd1    $51
883d: 06                           .dd1    $06
883e: a8                           .dd1    $a8
883f: c9                           .dd1    $c9
8840: 08                           .dd1    $08
8841: d0                           .dd1    $d0
8842: 06                           .dd1    $06
8843: 20                           .dd1    $20
8844: c2                           .dd1    $c2
8845: d5                           .dd1    $d5
8846: b8                           .dd1    $b8
8847: 50                           .dd1    $50
8848: 03                           .dd1    $03
8849: 20                           .dd1    $20
884a: b8                           .dd1    $b8
884b: d5                           .dd1    $d5
884c: b9                           .dd1    $b9
884d: 9c                           .dd1    $9c
884e: 88                           .dd1    $88
884f: 85                           .dd1    $85
8850: 5c                           .dd1    $5c
8851: b9                           .dd1    $b9
8852: 9d                           .dd1    $9d
8853: 88                           .dd1    $88
8854: 85                           .dd1    $85
8855: 5d                           .dd1    $5d
8856: a9                           .dd1    $a9
8857: 02                           .dd1    $02
8858: 8d                           .dd1    $8d
8859: 82                           .dd1    $82
885a: 06                           .dd1    $06
885b: a9                           .dd1    $a9
885c: 00                           .dd1    $00
885d: 8d                           .dd1    $8d
885e: 83                           .dd1    $83
885f: 06                           .dd1    $06
8860: 8d                           .dd1    $8d
8861: 84                           .dd1    $84
8862: 06                           .dd1    $06
8863: 85                           .dd1    $85
8864: aa                           .dd1    $aa
8865: a9                           .dd1    $a9
8866: 10                           .dd1    $10
8867: 85                           .dd1    $85
8868: ab                           .dd1    $ab
8869: a0                           .dd1    $a0
886a: 00                           .dd1    $00
886b: 20                           .dd1    $20
886c: aa                           .dd1    $aa
886d: 88                           .dd1    $88
886e: ad                           .dd1    $ad
886f: 85                           .dd1    $85
8870: 06                           .dd1    $06
8871: 91                           .dd1    $91
8872: aa                           .dd1    $aa
8873: c8                           .dd1    $c8
8874: ad                           .dd1    $ad
8875: 86                           .dd1    $86
8876: 06                           .dd1    $06
8877: 91                           .dd1    $91
8878: aa                           .dd1    $aa
8879: c8                           .dd1    $c8
887a: c0                           .dd1    $c0
887b: 54                           .dd1    $54
887c: 90                           .dd1    $90
887d: ed                           .dd1    $ed
887e: a5                           .dd1    $a5
887f: aa                           .dd1    $aa
8880: 18                           .dd1    $18
8881: 69                           .dd1    $69
8882: 80                           .dd1    $80
8883: 85                           .dd1    $85
8884: aa                           .dd1    $aa
8885: a5                           .dd1    $a5
8886: ab                           .dd1    $ab
8887: 69                           .dd1    $69
8888: 00                           .dd1    $00
8889: 85                           .dd1    $85
888a: ab                           .dd1    $ab
888b: c9                           .dd1    $c9
888c: 1f                           .dd1    $1f
888d: 90                           .dd1    $90
888e: da                           .dd1    $da
888f: ad                           .dd1    $ad
8890: 51                           .dd1    $51
8891: 06                           .dd1    $06
8892: c9                           .dd1    $c9
8893: 05                           .dd1    $05
8894: b0                           .dd1    $b0
8895: 05                           .dd1    $05
8896: a9                           .dd1    $a9
8897: 36                           .dd1    $36
8898: 20                           .dd1    $20
8899: 70                           .dd1    $70
889a: d6                           .dd1    $d6
889b: 60 7c 51 7c+                 .str    “`|Q|Q|Q"W”
88a4: 1c                           .dd1    $1c
88a5: 7a                           .dd1    $7a
88a6: c1                           .dd1    $c1
88a7: 5c                           .dd1    $5c
88a8: 66                           .dd1    $66
88a9: 62                           .dd1    $62
88aa: a2                           .dd1    $a2
88ab: 00                           .dd1    $00
88ac: ad                           .dd1    $ad
88ad: 82                           .dd1    $82
88ae: 06                           .dd1    $06
88af: d0                           .dd1    $d0
88b0: 0b                           .dd1    $0b
88b1: ce                           .dd1    $ce
88b2: 84                           .dd1    $84
88b3: 06                           .dd1    $06
88b4: d0                           .dd1    $d0
88b5: 05                           .dd1    $05
88b6: a9                           .dd1    $a9
88b7: 02                           .dd1    $02
88b8: 8d                           .dd1    $8d
88b9: 82                           .dd1    $82
88ba: 06                           .dd1    $06
88bb: 60                           .dd1    $60
88bc: c9                           .dd1    $c9
88bd: 01                           .dd1    $01
88be: d0                           .dd1    $d0
88bf: 1a                           .dd1    $1a
88c0: 18                           .dd1    $18
88c1: ad                           .dd1    $ad
88c2: 85                           .dd1    $85
88c3: 06                           .dd1    $06
88c4: 69                           .dd1    $69
88c5: 01                           .dd1    $01
88c6: 8d                           .dd1    $8d
88c7: 85                           .dd1    $85
88c8: 06                           .dd1    $06
88c9: 90                           .dd1    $90
88ca: 03                           .dd1    $03
88cb: ee                           .dd1    $ee
88cc: 86                           .dd1    $86
88cd: 06                           .dd1    $06
88ce: ce                           .dd1    $ce
88cf: 83                           .dd1    $83
88d0: 06                           .dd1    $06
88d1: d0                           .dd1    $d0
88d2: 05                           .dd1    $05
88d3: a9                           .dd1    $a9
88d4: 02                           .dd1    $02
88d5: 8d                           .dd1    $8d
88d6: 82                           .dd1    $82
88d7: 06                           .dd1    $06
88d8: d0                           .dd1    $d0
88d9: 6b                           .dd1    $6b
88da: a1                           .dd1    $a1
88db: 5c                           .dd1    $5c
88dc: 8d                           .dd1    $8d
88dd: 87                           .dd1    $87
88de: 06                           .dd1    $06
88df: 10                           .dd1    $10
88e0: 04                           .dd1    $04
88e1: a9                           .dd1    $a9
88e2: ff                           .dd1    $ff
88e3: d0                           .dd1    $d0
88e4: 02                           .dd1    $02
88e5: a9                           .dd1    $a9
88e6: 00                           .dd1    $00
88e7: 8d                           .dd1    $8d
88e8: 88                           .dd1    $88
88e9: 06                           .dd1    $06
88ea: 20                           .dd1    $20
88eb: 46                           .dd1    $46
88ec: 89                           .dd1    $89
88ed: ad                           .dd1    $ad
88ee: 87                           .dd1    $87
88ef: 06                           .dd1    $06
88f0: c9                           .dd1    $c9
88f1: 80                           .dd1    $80
88f2: d0                           .dd1    $d0
88f3: 13                           .dd1    $13
88f4: a1                           .dd1    $a1
88f5: 5c                           .dd1    $5c
88f6: 8d                           .dd1    $8d
88f7: 85                           .dd1    $85
88f8: 06                           .dd1    $06
88f9: 20                           .dd1    $20
88fa: 46                           .dd1    $46
88fb: 89                           .dd1    $89
88fc: a1                           .dd1    $a1
88fd: 5c                           .dd1    $5c
88fe: 8d                           .dd1    $8d
88ff: 86                           .dd1    $86
8900: 06                           .dd1    $06
8901: 20                           .dd1    $20
8902: 46                           .dd1    $46
8903: 89                           .dd1    $89
8904: b8                           .dd1    $b8
8905: 50                           .dd1    $50
8906: 3e                           .dd1    $3e
8907: c9                           .dd1    $c9
8908: 81                           .dd1    $81
8909: d0                           .dd1    $d0
890a: 13                           .dd1    $13
890b: a9                           .dd1    $a9
890c: 01                           .dd1    $01
890d: 8d                           .dd1    $8d
890e: 82                           .dd1    $82
890f: 06                           .dd1    $06
8910: a1                           .dd1    $a1
8911: 5c                           .dd1    $5c
8912: 8d                           .dd1    $8d
8913: 83                           .dd1    $83
8914: 06                           .dd1    $06
8915: 20                           .dd1    $20
8916: 46                           .dd1    $46
8917: 89                           .dd1    $89
8918: 4c                           .dd1    $4c
8919: c0                           .dd1    $c0
891a: 88                           .dd1    $88
891b: b8                           .dd1    $b8
891c: 50                           .dd1    $50
891d: 27                           .dd1    $27
891e: c9                           .dd1    $c9
891f: 7f                           .dd1    $7f
8920: d0                           .dd1    $d0
8921: 13                           .dd1    $13
8922: a9                           .dd1    $a9
8923: 00                           .dd1    $00
8924: 8d                           .dd1    $8d
8925: 82                           .dd1    $82
8926: 06                           .dd1    $06
8927: a1                           .dd1    $a1
8928: 5c                           .dd1    $5c
8929: 38                           .dd1    $38
892a: e9                           .dd1    $e9
892b: 01                           .dd1    $01
892c: 8d                           .dd1    $8d
892d: 84                           .dd1    $84
892e: 06                           .dd1    $06
892f: 20                           .dd1    $20
8930: 46                           .dd1    $46
8931: 89                           .dd1    $89
8932: b8                           .dd1    $b8
8933: 50                           .dd1    $50
8934: 10                           .dd1    $10
8935: 18                           .dd1    $18
8936: 6d                           .dd1    $6d
8937: 85                           .dd1    $85
8938: 06                           .dd1    $06
8939: 8d                           .dd1    $8d
893a: 85                           .dd1    $85
893b: 06                           .dd1    $06
893c: ad                           .dd1    $ad
893d: 88                           .dd1    $88
893e: 06                           .dd1    $06
893f: 6d                           .dd1    $6d
8940: 86                           .dd1    $86
8941: 06                           .dd1    $06
8942: 8d                           .dd1    $8d
8943: 86                           .dd1    $86
8944: 06                           .dd1    $06
8945: 60                           .dd1    $60
8946: a5                           .dd1    $a5
8947: 5c                           .dd1    $5c
8948: 18                           .dd1    $18
8949: 69                           .dd1    $69
894a: 01                           .dd1    $01
894b: 85                           .dd1    $85
894c: 5c                           .dd1    $5c
894d: 90                           .dd1    $90
894e: 02                           .dd1    $02
894f: e6                           .dd1    $e6
8950: 5d                           .dd1    $5d
8951: 60                           .dd1    $60
8952: a9                           .dd1    $a9
8953: 02                           .dd1    $02
8954: 8d                           .dd1    $8d
8955: 82                           .dd1    $82
8956: 06                           .dd1    $06
8957: a9                           .dd1    $a9
8958: 00                           .dd1    $00
8959: 8d                           .dd1    $8d
895a: 83                           .dd1    $83
895b: 06                           .dd1    $06
895c: 8d                           .dd1    $8d
895d: 84                           .dd1    $84
895e: 06                           .dd1    $06
895f: 8d                           .dd1    $8d
8960: 8b                           .dd1    $8b
8961: 06                           .dd1    $06
8962: a9                           .dd1    $a9
8963: 20                           .dd1    $20
8964: 85                           .dd1    $85
8965: aa                           .dd1    $aa
8966: a9                           .dd1    $a9
8967: 16                           .dd1    $16
8968: 85                           .dd1    $85
8969: ab                           .dd1    $ab
896a: 98                           .dd1    $98
896b: 0a                           .dd1    $0a
896c: a8                           .dd1    $a8
896d: 20                           .dd1    $20
896e: b8 d5 b9 ab                  .str    ↑“8U9+”
8972: 89                           .dd1    $89
8973: 85                           .dd1    $85
8974: 5c                           .dd1    $5c
8975: b9                           .dd1    $b9
8976: ac                           .dd1    $ac
8977: 89                           .dd1    $89
8978: 85                           .dd1    $85
8979: 5d                           .dd1    $5d
897a: a0                           .dd1    $a0
897b: 00                           .dd1    $00
897c: 20                           .dd1    $20
897d: aa                           .dd1    $aa
897e: 88                           .dd1    $88
897f: ad                           .dd1    $ad
8980: 85                           .dd1    $85
8981: 06                           .dd1    $06
8982: 91                           .dd1    $91
8983: aa                           .dd1    $aa
8984: c8                           .dd1    $c8
8985: ad                           .dd1    $ad
8986: 86                           .dd1    $86
8987: 06                           .dd1    $06
8988: 29                           .dd1    $29
8989: 0f                           .dd1    $0f
898a: 09                           .dd1    $09
898b: 80                           .dd1    $80
898c: 91                           .dd1    $91
898d: aa                           .dd1    $aa
898e: c8                           .dd1    $c8
898f: c0                           .dd1    $c0
8990: 14                           .dd1    $14
8991: 90                           .dd1    $90
8992: e9                           .dd1    $e9
8993: a5                           .dd1    $a5
8994: aa                           .dd1    $aa
8995: 18                           .dd1    $18
8996: 69                           .dd1    $69
8997: 80                           .dd1    $80
8998: 85                           .dd1    $85
8999: aa                           .dd1    $aa
899a: a5                           .dd1    $a5
899b: ab                           .dd1    $ab
899c: 69                           .dd1    $69
899d: 00                           .dd1    $00
899e: 85                           .dd1    $85
899f: ab                           .dd1    $ab
89a0: ee                           .dd1    $ee
89a1: 8b                           .dd1    $8b
89a2: 06                           .dd1    $06
89a3: ad                           .dd1    $ad
89a4: 8b                           .dd1    $8b
89a5: 06                           .dd1    $06
89a6: c9                           .dd1    $c9
89a7: 08                           .dd1    $08
89a8: 90                           .dd1    $90
89a9: d0                           .dd1    $d0
89aa: 60                           .dd1    $60
89ab: 04                           .dd1    $04
89ac: 56                           .dd1    $56
89ad: 3b                           .dd1    $3b
89ae: 56                           .dd1    $56
89af: 83                           .dd1    $83
89b0: 56                           .dd1    $56
89b1: bf                           .dd1    $bf
89b2: 56                           .dd1    $56
89b3: f7                           .dd1    $f7
89b4: 56                           .dd1    $56
89b5: 11                           .dd1    $11
89b6: 57                           .dd1    $57
89b7: a9                           .dd1    $a9
89b8: 00                           .dd1    $00
89b9: 8d                           .dd1    $8d
89ba: 8b                           .dd1    $8b
89bb: 06                           .dd1    $06
89bc: ad                           .dd1    $ad
89bd: a4                           .dd1    $a4
89be: 06                           .dd1    $06
89bf: d0                           .dd1    $d0
89c0: 0b                           .dd1    $0b
89c1: a9                           .dd1    $a9
89c2: 22                           .dd1    $22
89c3: 85                           .dd1    $85
89c4: aa                           .dd1    $aa
89c5: a9                           .dd1    $a9
89c6: 13                           .dd1    $13
89c7: 85                           .dd1    $85
89c8: ab                           .dd1    $ab
89c9: b8                           .dd1    $b8
89ca: 50                           .dd1    $50
89cb: 08                           .dd1    $08
89cc: a9                           .dd1    $a9
89cd: 2a                           .dd1    $2a
89ce: 85                           .dd1    $85
89cf: aa                           .dd1    $aa
89d0: a9                           .dd1    $a9
89d1: 13                           .dd1    $13
89d2: 85                           .dd1    $85
89d3: ab                           .dd1    $ab
89d4: 20                           .dd1    $20
89d5: b8                           .dd1    $b8
89d6: d5                           .dd1    $d5
89d7: 98                           .dd1    $98
89d8: 0a                           .dd1    $0a
89d9: a8                           .dd1    $a8
89da: b9                           .dd1    $b9
89db: 1d                           .dd1    $1d
89dc: 8a                           .dd1    $8a
89dd: 85                           .dd1    $85
89de: 5a                           .dd1    $5a
89df: b9                           .dd1    $b9
89e0: 1e                           .dd1    $1e
89e1: 8a                           .dd1    $8a
89e2: 85                           .dd1    $85
89e3: 5b                           .dd1    $5b
89e4: a0                           .dd1    $a0
89e5: 00                           .dd1    $00
89e6: b1                           .dd1    $b1
89e7: 5a                           .dd1    $5a
89e8: 91                           .dd1    $91
89e9: aa                           .dd1    $aa
89ea: c8                           .dd1    $c8
89eb: b1                           .dd1    $b1
89ec: 5a                           .dd1    $5a
89ed: 29                           .dd1    $29
89ee: 0f                           .dd1    $0f
89ef: 09                           .dd1    $09
89f0: 50                           .dd1    $50
89f1: 91                           .dd1    $91
89f2: aa                           .dd1    $aa
89f3: c8                           .dd1    $c8
89f4: c0                           .dd1    $c0
89f5: 08                           .dd1    $08
89f6: 90                           .dd1    $90
89f7: ee                           .dd1    $ee
89f8: a5                           .dd1    $a5
89f9: aa                           .dd1    $aa
89fa: 18                           .dd1    $18
89fb: 69                           .dd1    $69
89fc: 80                           .dd1    $80
89fd: 85                           .dd1    $85
89fe: aa                           .dd1    $aa
89ff: a5                           .dd1    $a5
8a00: ab                           .dd1    $ab
8a01: 69                           .dd1    $69
8a02: 00                           .dd1    $00
8a03: 85                           .dd1    $85
8a04: ab                           .dd1    $ab
8a05: a5                           .dd1    $a5
8a06: 5a                           .dd1    $5a
8a07: 18                           .dd1    $18
8a08: 69                           .dd1    $69
8a09: 08                           .dd1    $08
8a0a: 85                           .dd1    $85
8a0b: 5a                           .dd1    $5a
8a0c: a5                           .dd1    $a5
8a0d: 5b                           .dd1    $5b
8a0e: 69                           .dd1    $69
8a0f: 00                           .dd1    $00
8a10: 85                           .dd1    $85
8a11: 5b                           .dd1    $5b
8a12: ee                           .dd1    $ee
8a13: 8b                           .dd1    $8b
8a14: 06                           .dd1    $06
8a15: ad                           .dd1    $ad
8a16: 8b                           .dd1    $8b
8a17: 06                           .dd1    $06
8a18: c9                           .dd1    $c9
8a19: 06                           .dd1    $06
8a1a: 90                           .dd1    $90
8a1b: c8                           .dd1    $c8
8a1c: 60                           .dd1    $60
8a1d: 6d                           .dd1    $6d
8a1e: 66                           .dd1    $66
8a1f: 9d                           .dd1    $9d
8a20: 66                           .dd1    $66
8a21: cd                           .dd1    $cd
8a22: 66                           .dd1    $66
8a23: fd                           .dd1    $fd
8a24: 66 2d 67 5d+                 .str    “f-g]g”
8a29: 8d                           .dd1    $8d
8a2a: 67                           .dd1    $67
8a2b: bd                           .dd1    $bd
8a2c: 67                           .dd1    $67
8a2d: ed                           .dd1    $ed
8a2e: 67                           .dd1    $67
8a2f: 1d                           .dd1    $1d
8a30: 68 4d 68 7d+                 .str    “hMh}h”
8a35: ad                           .dd1    $ad
8a36: 68                           .dd1    $68
8a37: dd                           .dd1    $dd
8a38: 68 0d 69 3d+                 .str    “h”,$0d,“i=imi”
8a3f: 9d                           .dd1    $9d
8a40: 69                           .dd1    $69
8a41: cd                           .dd1    $cd
8a42: 69                           .dd1    $69
8a43: fd                           .dd1    $fd
8a44: 69 2d 6a 5d+                 .str    “i-j]j”
8a49: 8d                           .dd1    $8d
8a4a: 6a                           .dd1    $6a
8a4b: bd                           .dd1    $bd
8a4c: 6a                           .dd1    $6a
8a4d: ed                           .dd1    $ed
8a4e: 6a                           .dd1    $6a
8a4f: 1d                           .dd1    $1d
8a50: 6b 4d 6b 7d+                 .str    “kMk}k”
8a55: ad                           .dd1    $ad
8a56: 6b                           .dd1    $6b
8a57: dd                           .dd1    $dd
8a58: 6b 0d 6c 3d+                 .str    “k”,$0d,“l=lml”
8a5f: 9d                           .dd1    $9d
8a60: 6c                           .dd1    $6c
8a61: cd                           .dd1    $cd
8a62: 6c                           .dd1    $6c
8a63: fd                           .dd1    $fd
8a64: 6c 2d 6d 5d+                 .str    “l-m]m”
8a69: 8d                           .dd1    $8d
8a6a: 6d                           .dd1    $6d
8a6b: bd                           .dd1    $bd
8a6c: 6d                           .dd1    $6d
8a6d: ed                           .dd1    $ed
8a6e: 6d                           .dd1    $6d
8a6f: 1d                           .dd1    $1d
8a70: 6e 4d 6e 7d+                 .str    “nMn}n”
8a75: ad                           .dd1    $ad
8a76: 6e                           .dd1    $6e
8a77: dd                           .dd1    $dd
8a78: 6e 0d 6f 3d+                 .str    “n”,$0d,“o=omo”
8a7f: 9d                           .dd1    $9d
8a80: 6f                           .dd1    $6f
8a81: cd                           .dd1    $cd
8a82: 6f                           .dd1    $6f
8a83: fd                           .dd1    $fd
8a84: 6f 2d 70 5d+                 .str    “o-p]p”
8a89: 8d                           .dd1    $8d
8a8a: 70                           .dd1    $70
8a8b: bd                           .dd1    $bd
8a8c: 70                           .dd1    $70
8a8d: ed                           .dd1    $ed
8a8e: 70                           .dd1    $70
8a8f: 1d                           .dd1    $1d
8a90: 71 4d 71 7d+                 .str    “qMq}q”
8a95: ad                           .dd1    $ad
8a96: 71                           .dd1    $71
8a97: dd                           .dd1    $dd
8a98: 71 0d 72 3d+                 .str    “q”,$0d,“r=rmr”
8a9f: 9d                           .dd1    $9d
8aa0: 72                           .dd1    $72
8aa1: cd                           .dd1    $cd
8aa2: 72                           .dd1    $72
8aa3: fd                           .dd1    $fd
8aa4: 72 2d 73 5d+                 .str    “r-s]s”
8aa9: 8d                           .dd1    $8d
8aaa: 73                           .dd1    $73
8aab: bd                           .dd1    $bd
8aac: 73                           .dd1    $73
8aad: ed                           .dd1    $ed
8aae: 73                           .dd1    $73
8aaf: 1d                           .dd1    $1d
8ab0: 74 4d 74 7d+                 .str    “tMt}t”
8ab5: ad                           .dd1    $ad
8ab6: 74                           .dd1    $74
8ab7: dd                           .dd1    $dd
8ab8: 74 0d 75 3d+                 .str    “t”,$0d,“u=umu”
8abf: 9d                           .dd1    $9d
8ac0: 75                           .dd1    $75
8ac1: cd                           .dd1    $cd
8ac2: 75                           .dd1    $75
8ac3: fd                           .dd1    $fd
8ac4: 75 2d 76 5d+                 .str    “u-v]v”
8ac9: 8d                           .dd1    $8d
8aca: 76                           .dd1    $76
8acb: bd                           .dd1    $bd
8acc: 76                           .dd1    $76
8acd: ed                           .dd1    $ed
8ace: 76                           .dd1    $76
8acf: 1d                           .dd1    $1d
8ad0: 77 4d 77 7d+                 .str    “wMw}w”
8ad5: ad                           .dd1    $ad
8ad6: 77                           .dd1    $77
8ad7: dd                           .dd1    $dd
8ad8: 77 0d 78 3d+                 .str    “w”,$0d,“x=xmx”
8adf: 9d                           .dd1    $9d
8ae0: 78                           .dd1    $78
8ae1: cd                           .dd1    $cd
8ae2: 78                           .dd1    $78
8ae3: fd                           .dd1    $fd
8ae4: 78 2d 79 5d+                 .str    “x-y]y”
8ae9: 8d                           .dd1    $8d
8aea: 79                           .dd1    $79
8aeb: bd                           .dd1    $bd
8aec: 79                           .dd1    $79
8aed: ed                           .dd1    $ed
8aee: 79                           .dd1    $79
8aef: 1d                           .dd1    $1d
8af0: 7a 4d 7a 7d+                 .str    “zMz}z”
8af5: ad                           .dd1    $ad
8af6: 7a                           .dd1    $7a
8af7: dd                           .dd1    $dd
8af8: 7a 0d 7b 3d+                 .str    “z”,$0d,“{={m{”
8aff: 9d                           .dd1    $9d
8b00: 7b                           .dd1    $7b
8b01: cd                           .dd1    $cd
8b02: 7b                           .dd1    $7b
8b03: fd                           .dd1    $fd
8b04: 7b 2d 7c 5d+                 .str    “{-|]|”
8b09: 8d                           .dd1    $8d
8b0a: 7c                           .dd1    $7c
8b0b: bd                           .dd1    $bd
8b0c: 7c                           .dd1    $7c
8b0d: ed                           .dd1    $ed
8b0e: 7c                           .dd1    $7c
8b0f: 20                           .dd1    $20
8b10: 49                           .dd1    $49
8b11: e6                           .dd1    $e6
8b12: 58                           .dd1    $58
8b13: 20                           .dd1    $20
8b14: 90                           .dd1    $90
8b15: 92                           .dd1    $92
8b16: a9                           .dd1    $a9
8b17: 00                           .dd1    $00
8b18: 85                           .dd1    $85
8b19: 5e                           .dd1    $5e
8b1a: 85                           .dd1    $85
8b1b: 5f                           .dd1    $5f
8b1c: 20                           .dd1    $20
8b1d: 18                           .dd1    $18
8b1e: 86                           .dd1    $86
8b1f: a9                           .dd1    $a9
8b20: 2b                           .dd1    $2b
8b21: a0                           .dd1    $a0
8b22: 00                           .dd1    $00
8b23: 20                           .dd1    $20
8b24: bc                           .dd1    $bc
8b25: 8c                           .dd1    $8c
8b26: a9                           .dd1    $a9
8b27: 2c                           .dd1    $2c
8b28: a0                           .dd1    $a0
8b29: 00                           .dd1    $00
8b2a: 20                           .dd1    $20
8b2b: bc                           .dd1    $bc
8b2c: 8c                           .dd1    $8c
8b2d: a9                           .dd1    $a9
8b2e: 32                           .dd1    $32
8b2f: a0                           .dd1    $a0
8b30: 00                           .dd1    $00
8b31: 20                           .dd1    $20
8b32: bc                           .dd1    $bc
8b33: 8c                           .dd1    $8c
8b34: a9                           .dd1    $a9
8b35: 33                           .dd1    $33
8b36: a0                           .dd1    $a0
8b37: 00                           .dd1    $00
8b38: 20                           .dd1    $20
8b39: bc                           .dd1    $bc
8b3a: 8c                           .dd1    $8c
8b3b: a9                           .dd1    $a9
8b3c: 34                           .dd1    $34
8b3d: a0                           .dd1    $a0
8b3e: 00                           .dd1    $00
8b3f: 20                           .dd1    $20
8b40: bc                           .dd1    $bc
8b41: 8c                           .dd1    $8c
8b42: a9                           .dd1    $a9
8b43: 35                           .dd1    $35
8b44: a0                           .dd1    $a0
8b45: 00                           .dd1    $00
8b46: 20                           .dd1    $20
8b47: bc                           .dd1    $bc
8b48: 8c                           .dd1    $8c
8b49: a9                           .dd1    $a9
8b4a: 17                           .dd1    $17
8b4b: a0                           .dd1    $a0
8b4c: 00                           .dd1    $00
8b4d: 20                           .dd1    $20
8b4e: bc                           .dd1    $bc
8b4f: 8c                           .dd1    $8c
8b50: a9                           .dd1    $a9
8b51: 02                           .dd1    $02
8b52: 85                           .dd1    $85
8b53: 9b                           .dd1    $9b
8b54: a5                           .dd1    $a5
8b55: b5                           .dd1    $b5
8b56: 09                           .dd1    $09
8b57: 40                           .dd1    $40
8b58: 85                           .dd1    $85
8b59: b5 e6 b0 a9                  .str    ↑“5f0)”
8b5d: 00                           .dd1    $00
8b5e: 85                           .dd1    $85
8b5f: 05                           .dd1    $05
8b60: a9                           .dd1    $a9
8b61: 13                           .dd1    $13
8b62: 85                           .dd1    $85
8b63: 1c                           .dd1    $1c
8b64: a9                           .dd1    $a9
8b65: 24                           .dd1    $24
8b66: 85                           .dd1    $85
8b67: 1b                           .dd1    $1b
8b68: a5                           .dd1    $a5
8b69: b5                           .dd1    $b5
8b6a: 29                           .dd1    $29
8b6b: 80                           .dd1    $80
8b6c: f0                           .dd1    $f0
8b6d: 17                           .dd1    $17
8b6e: a5                           .dd1    $a5
8b6f: 9b                           .dd1    $9b
8b70: 38                           .dd1    $38
8b71: e9                           .dd1    $e9
8b72: 01                           .dd1    $01
8b73: d0                           .dd1    $d0
8b74: 02                           .dd1    $02
8b75: a9                           .dd1    $a9
8b76: 1c                           .dd1    $1c
8b77: 85                           .dd1    $85
8b78: 9b                           .dd1    $9b
8b79: 85                           .dd1    $85
8b7a: 1f                           .dd1    $1f
8b7b: a0                           .dd1    $a0
8b7c: 01                           .dd1    $01
8b7d: 20                           .dd1    $20
8b7e: 58                           .dd1    $58
8b7f: c8                           .dd1    $c8
8b80: a9                           .dd1    $a9
8b81: 03                           .dd1    $03
8b82: 20                           .dd1    $20
8b83: a1 c8 a5 b5                  .str    ↑“!H%5”
8b87: 29                           .dd1    $29
8b88: 40                           .dd1    $40
8b89: f0                           .dd1    $f0
8b8a: 19                           .dd1    $19
8b8b: a5                           .dd1    $a5
8b8c: 9b                           .dd1    $9b
8b8d: 18                           .dd1    $18
8b8e: 69                           .dd1    $69
8b8f: 01                           .dd1    $01
8b90: c9                           .dd1    $c9
8b91: 1d                           .dd1    $1d
8b92: 90                           .dd1    $90
8b93: 02                           .dd1    $02
8b94: a9                           .dd1    $a9
8b95: 01                           .dd1    $01
8b96: 85                           .dd1    $85
8b97: 9b                           .dd1    $9b
8b98: 85                           .dd1    $85
8b99: 1f                           .dd1    $1f
8b9a: a0                           .dd1    $a0
8b9b: 01                           .dd1    $01
8b9c: 20                           .dd1    $20
8b9d: 58                           .dd1    $58
8b9e: c8                           .dd1    $c8
8b9f: a9                           .dd1    $a9
8ba0: 03                           .dd1    $03
8ba1: 20                           .dd1    $20
8ba2: a1 c8 a5 b5                  .str    ↑“!H%5”
8ba6: 29                           .dd1    $29
8ba7: 10                           .dd1    $10
8ba8: f0                           .dd1    $f0
8ba9: 05                           .dd1    $05
8baa: a5                           .dd1    $a5
8bab: 9b                           .dd1    $9b
8bac: 20                           .dd1    $20
8bad: 59                           .dd1    $59
8bae: e6                           .dd1    $e6
8baf: a5                           .dd1    $a5
8bb0: b5                           .dd1    $b5
8bb1: 29                           .dd1    $29
8bb2: 22                           .dd1    $22
8bb3: f0                           .dd1    $f0
8bb4: 05                           .dd1    $05
8bb5: a9                           .dd1    $a9
8bb6: 00                           .dd1    $00
8bb7: 20                           .dd1    $20
8bb8: 59                           .dd1    $59
8bb9: e6                           .dd1    $e6
8bba: a5                           .dd1    $a5
8bbb: 9b                           .dd1    $9b
8bbc: c9                           .dd1    $c9
8bbd: 05                           .dd1    $05
8bbe: b0                           .dd1    $b0
8bbf: 04                           .dd1    $04
8bc0: 69                           .dd1    $69
8bc1: 2c                           .dd1    $2c
8bc2: d0                           .dd1    $d0
8bc3: 02                           .dd1    $02
8bc4: a9                           .dd1    $a9
8bc5: 31                           .dd1    $31
8bc6: a0                           .dd1    $a0
8bc7: 00                           .dd1    $00
8bc8: 20                           .dd1    $20
8bc9: bc                           .dd1    $bc
8bca: 8c                           .dd1    $8c
8bcb: 4c                           .dd1    $4c
8bcc: 2e                           .dd1    $2e
8bcd: 82                           .dd1    $82

8bce: a5 ae        L8BCE           lda     $ae
8bd0: c9 01                        cmp     #$01
8bd2: f0 7e                        beq     L8C52
8bd4: c9 20                        cmp     #$20
8bd6: b0 05                        bcs     L8BDD
8bd8: a9 01                        lda     #$01
8bda: b8                           clv
8bdb: 50 02                        bvc     L8BDF

8bdd: a9 02        L8BDD           lda     #$02
8bdf: 05 af        L8BDF           ora     $af
8be1: 85 af                        sta     $af
8be3: 60                           rts

8be4: 8d 00 30     L8BE4           sta     $3000
8be7: a8                           tay
8be8: a9 5a                        lda     #$5a
8bea: d0 16                        bne     L8C02

8bec: 8d 00 30     L8BEC           sta     $3000
8bef: a8                           tay
8bf0: a9 31                        lda     #$31
8bf2: d0 0e                        bne     L8C02

8bf4: 8d 00 30     L8BF4           sta     $3000
8bf7: a8                           tay
8bf8: a9 30                        lda     #$30
8bfa: d0 06                        bne     L8C02

8bfc: 8d 00 30     L8BFC           sta     $3000
8bff: a8                           tay
8c00: a9 49                        lda     #$49
8c02: 8d ac 11     L8C02           sta     $11ac
8c05: 8a                           txa
8c06: 4a                           lsr     A
8c07: 4a                           lsr     A
8c08: 4a                           lsr     A
8c09: 4a                           lsr     A
8c0a: 09 30                        ora     #$30
8c0c: c9 3a                        cmp     #$3a
8c0e: 90 02                        bcc     L8C12
8c10: 69 07                        adc     #$07
8c12: 8d a0 11     L8C12           sta     $11a0
8c15: 8a                           txa
8c16: 29 0f                        and     #$0f
8c18: 09 30                        ora     #$30
8c1a: c9 3a                        cmp     #$3a
8c1c: 90 02                        bcc     L8C20
8c1e: 69 07                        adc     #$07
8c20: 8d a2 11     L8C20           sta     $11a2
8c23: 98                           tya
8c24: 4a                           lsr     A
8c25: 4a                           lsr     A
8c26: 4a                           lsr     A
8c27: 4a                           lsr     A
8c28: 09 30                        ora     #$30
8c2a: c9 3a                        cmp     #$3a
8c2c: 90 02                        bcc     L8C30
8c2e: 69 07                        adc     #$07
8c30: 8d a6 11     L8C30           sta     $11a6
8c33: 98                           tya
8c34: 29 0f                        and     #$0f
8c36: 09 30                        ora     #$30
8c38: c9 3a                        cmp     #$3a
8c3a: 90 02                        bcc     L8C3E
8c3c: 69 07                        adc     #$07
8c3e: 8d a8 11     L8C3E           sta     $11a8
8c41: a9 00                        lda     #$00
8c43: 8d a1 11                     sta     $11a1
8c46: 8d a3 11                     sta     $11a3
8c49: 8d a7 11                     sta     $11a7
8c4c: 8d a9 11                     sta     $11a9
8c4f: 8d ad 11                     sta     $11ad
8c52: a2 00        L8C52           ldx     #$00
8c54: bd 8c 8c     L8C54           lda     L8C8C,x
8c57: 9d 8a 11                     sta     $118a,x
8c5a: e8                           inx
8c5b: e0 14                        cpx     #$14
8c5d: 90 f5                        bcc     L8C54
8c5f: a2 0f                        ldx     #$0f
8c61: a9 ff                        lda     #$ff
8c63: 9d 00 20     L8C63           sta     $2000,x
8c66: ca                           dex
8c67: 10 fa                        bpl     L8C63
8c69: a9 00                        lda     #$00
8c6b: aa                           tax
8c6c: a8                           tay
8c6d: 8d 00 20                     sta     $2000
8c70: a9 a8                        lda     #$a8
8c72: 8d 00 28                     sta     $2800
8c75: 8d 01 28                     sta     $2801
8c78: 8d 00 30     L8C78           sta     $3000
8c7b: c8           L8C7B           iny
8c7c: d0 fd                        bne     L8C7B
8c7e: e8                           inx
8c7f: d0 f7                        bne     L8C78
8c81: a9 00                        lda     #$00
8c83: 8d 00 28                     sta     $2800
8c86: 8d 01 28                     sta     $2801
8c89: 4c 89 8c     L8C89           jmp     L8C89

8c8c: 30           L8C8C           .dd1    $30
8c8d: 00                           .dd1    $00
8c8e: 20                           .dd1    $20
8c8f: 00                           .dd1    $00
8c90: 4f                           .dd1    $4f
8c91: 00                           .dd1    $00
8c92: 52                           .dd1    $52
8c93: 00                           .dd1    $00
8c94: 20                           .dd1    $20
8c95: 00                           .dd1    $00
8c96: 31                           .dd1    $31
8c97: 00                           .dd1    $00
8c98: 20                           .dd1    $20
8c99: 00                           .dd1    $00
8c9a: 42                           .dd1    $42
8c9b: 00                           .dd1    $00
8c9c: 41                           .dd1    $41
8c9d: 00                           .dd1    $00
8c9e: 44                           .dd1    $44
8c9f: 00                           .dd1    $00
8ca0: 84                           .dd1    $84
8ca1: 67                           .dd1    $67
8ca2: a0                           .dd1    $a0
8ca3: 00                           .dd1    $00
8ca4: 84                           .dd1    $84
8ca5: ad                           .dd1    $ad
8ca6: 86                           .dd1    $86
8ca7: ae                           .dd1    $ae
8ca8: e0                           .dd1    $e0
8ca9: 60                           .dd1    $60
8caa: d0                           .dd1    $d0
8cab: 01                           .dd1    $01
8cac: c8                           .dd1    $c8
8cad: 18                           .dd1    $18
8cae: 71                           .dd1    $71
8caf: ad c8 d0 fa+                 .str    ↑“-HPz”,$8d
8cb4: 00                           .dd1    $00
8cb5: 30                           .dd1    $30
8cb6: e8                           .dd1    $e8
8cb7: c6                           .dd1    $c6
8cb8: 67                           .dd1    $67
8cb9: d0                           .dd1    $d0
8cba: e7                           .dd1    $e7
8cbb: 60                           .dd1    $60

8cbc: 84 21        L8CBC           sty     $21
8cbe: 0a                           asl     A
8cbf: a8                           tay
8cc0: b9 ec 8c                     lda     L8CEC,y
8cc3: 85 a8                        sta     $a8
8cc5: b9 ed 8c                     lda     L8CED,y
8cc8: 85 a9                        sta     $a9
8cca: a0 00                        ldy     #$00
8ccc: a2 00                        ldx     #$00
8cce: b1 a8                        lda     ($a8),y
8cd0: 85 aa                        sta     $aa
8cd2: c8                           iny
8cd3: b1 a8                        lda     ($a8),y
8cd5: 85 ab                        sta     $ab
8cd7: c8                           iny
8cd8: b1 a8                        lda     ($a8),y
8cda: 81 aa        L8CDA           sta     ($aa,x)
8cdc: e6 aa                        inc     $aa
8cde: a5 21                        lda     $21
8ce0: 81 aa                        sta     ($aa,x)
8ce2: e6 aa                        inc     $aa
8ce4: c8                           iny
8ce5: b1 a8                        lda     ($a8),y
8ce7: c9 ff                        cmp     #$ff
8ce9: d0 ef                        bne     L8CDA
8ceb: 60                           rts

8cec: 74           L8CEC           .dd1    $74
8ced: 8d           L8CED           .dd1    $8d
8cee: 84                           .dd1    $84
8cef: 8d                           .dd1    $8d
8cf0: 95                           .dd1    $95
8cf1: 8d ab 8d c2+                 .str    ↑$8d,“+”,$8d,“B”,$8d,“T”,$8d,“f”,$8d,“q”,$8d,“z”,$8d
8cfe: 03                           .dd1    $03
8cff: 8e                           .dd1    $8e
8d00: 0c                           .dd1    $0c
8d01: 8e                           .dd1    $8e
8d02: 1a                           .dd1    $1a
8d03: 8e                           .dd1    $8e
8d04: 23                           .dd1    $23
8d05: 8e                           .dd1    $8e
8d06: 2f                           .dd1    $2f
8d07: 8e                           .dd1    $8e
8d08: 3c                           .dd1    $3c
8d09: 8e                           .dd1    $8e
8d0a: 4c                           .dd1    $4c
8d0b: 8e                           .dd1    $8e
8d0c: 5d                           .dd1    $5d
8d0d: 8e                           .dd1    $8e
8d0e: 6d                           .dd1    $6d
8d0f: 8e                           .dd1    $8e
8d10: 85                           .dd1    $85
8d11: 8e                           .dd1    $8e
8d12: 95                           .dd1    $95
8d13: 8e                           .dd1    $8e
8d14: a6                           .dd1    $a6
8d15: 8e                           .dd1    $8e
8d16: b6                           .dd1    $b6
8d17: 8e                           .dd1    $8e
8d18: ce                           .dd1    $ce
8d19: 8e                           .dd1    $8e
8d1a: dd                           .dd1    $dd
8d1b: 8e                           .dd1    $8e
8d1c: 02                           .dd1    $02
8d1d: 8f                           .dd1    $8f
8d1e: 19                           .dd1    $19
8d1f: 8f                           .dd1    $8f
8d20: 41                           .dd1    $41
8d21: 8f                           .dd1    $8f
8d22: 62                           .dd1    $62
8d23: 8f                           .dd1    $8f
8d24: 6f                           .dd1    $6f
8d25: 8f                           .dd1    $8f
8d26: 78                           .dd1    $78
8d27: 8f                           .dd1    $8f
8d28: 81                           .dd1    $81
8d29: 8f                           .dd1    $8f
8d2a: 8a                           .dd1    $8a
8d2b: 8f                           .dd1    $8f
8d2c: 93                           .dd1    $93
8d2d: 8f                           .dd1    $8f
8d2e: 9c                           .dd1    $9c
8d2f: 8f                           .dd1    $8f
8d30: a5                           .dd1    $a5
8d31: 8f                           .dd1    $8f
8d32: b7                           .dd1    $b7
8d33: 8f                           .dd1    $8f
8d34: d8                           .dd1    $d8
8d35: 8f                           .dd1    $8f
8d36: 01                           .dd1    $01
8d37: 90                           .dd1    $90
8d38: 2a                           .dd1    $2a
8d39: 90                           .dd1    $90
8d3a: 2a                           .dd1    $2a
8d3b: 90                           .dd1    $90
8d3c: 50                           .dd1    $50
8d3d: 90                           .dd1    $90
8d3e: 74                           .dd1    $74
8d3f: 90                           .dd1    $90
8d40: 7e                           .dd1    $7e
8d41: 90                           .dd1    $90
8d42: 88                           .dd1    $88
8d43: 90                           .dd1    $90
8d44: 95                           .dd1    $95
8d45: 90                           .dd1    $90
8d46: a4                           .dd1    $a4
8d47: 90                           .dd1    $90
8d48: ae                           .dd1    $ae
8d49: 90                           .dd1    $90
8d4a: b8                           .dd1    $b8
8d4b: 90                           .dd1    $90
8d4c: c2                           .dd1    $c2
8d4d: 90                           .dd1    $90
8d4e: cc                           .dd1    $cc
8d4f: 90                           .dd1    $90
8d50: d6                           .dd1    $d6
8d51: 90                           .dd1    $90
8d52: f3                           .dd1    $f3
8d53: 90                           .dd1    $90
8d54: 0c                           .dd1    $0c
8d55: 91                           .dd1    $91
8d56: 2e                           .dd1    $2e
8d57: 91                           .dd1    $91
8d58: 51                           .dd1    $51
8d59: 91                           .dd1    $91
8d5a: 61                           .dd1    $61
8d5b: 91                           .dd1    $91
8d5c: 71                           .dd1    $71
8d5d: 91                           .dd1    $91
8d5e: 87                           .dd1    $87
8d5f: 91                           .dd1    $91
8d60: 95                           .dd1    $95
8d61: 91                           .dd1    $91
8d62: af                           .dd1    $af
8d63: 91                           .dd1    $91
8d64: ca                           .dd1    $ca
8d65: 91                           .dd1    $91
8d66: d1                           .dd1    $d1
8d67: 91                           .dd1    $91
8d68: d8                           .dd1    $d8
8d69: 91                           .dd1    $91
8d6a: df                           .dd1    $df
8d6b: 91                           .dd1    $91
8d6c: e6                           .dd1    $e6
8d6d: 91                           .dd1    $91
8d6e: 05                           .dd1    $05
8d6f: 92                           .dd1    $92
8d70: 20                           .dd1    $20
8d71: 92                           .dd1    $92
8d72: 42                           .dd1    $42
8d73: 92                           .dd1    $92
8d74: 04                           .dd1    $04
8d75: 11                           .dd1    $11
8d76: 3b 41 4d 20+                 .str    “;AM AT 40B OK”
8d83: ff                           .dd1    $ff
8d84: 04                           .dd1    $04
8d85: 11                           .dd1    $11
8d86: 3b 41 4d 20+                 .str    “;AM AT 40B BAD”
8d94: ff                           .dd1    $ff
8d95: 2c                           .dd1    $2c
8d96: 11                           .dd1    $11
8d97: 43 4f 4c 4f+                 .str    “COLO; ;AM AT 30F OK”
8daa: ff                           .dd1    $ff
8dab: 2c                           .dd1    $2c
8dac: 11                           .dd1    $11
8dad: 43 4f 4c 4f+                 .str    “COLO; ;AM AT 30F BAD”
8dc1: ff                           .dd1    $ff
8dc2: 04                           .dd1    $04
8dc3: 12                           .dd1    $12
8dc4: 3b 4f 4d 20+                 .str    “;OM AT 45F BAD ”
8dd3: ff                           .dd1    $ff
8dd4: 84                           .dd1    $84
8dd5: 12                           .dd1    $12
8dd6: 3b 4f 4d 20+                 .str    “;OM AT 35F BAD ”
8de5: ff                           .dd1    $ff
8de6: 84                           .dd1    $84
8de7: 14                           .dd1    $14
8de8: 53 45 4c 46+                 .str    “SELFTEST”
8df0: ff                           .dd1    $ff
8df1: 04                           .dd1    $04
8df2: 15                           .dd1    $15
8df3: 56 42 4c 41+                 .str    “VBLANK”
8df9: ff                           .dd1    $ff
8dfa: 84                           .dd1    $84
8dfb: 15                           .dd1    $15
8dfc: 53 50 41 3b+                 .str    “SPA;E1”
8e02: ff                           .dd1    $ff
8e03: 04                           .dd1    $04
8e04: 16                           .dd1    $16
8e05: 53 50 41 3b+                 .str    “SPA;E2”
8e0b: ff                           .dd1    $ff
8e0c: 84                           .dd1    $84
8e0d: 16                           .dd1    $16
8e0e: 46 3b 45 45+                 .str    “F;EEZE STEP”
8e19: ff                           .dd1    $ff
8e1a: 04                           .dd1    $04
8e1b: 17                           .dd1    $17
8e1c: 46 3b 45 45+                 .str    “F;EEZE”
8e22: ff                           .dd1    $ff
8e23: 84                           .dd1    $84
8e24: 17                           .dd1    $17
8e25: 4c 45 46 54+                 .str    “LEFT COIN”
8e2e: ff                           .dd1    $ff
8e2f: 04                           .dd1    $04
8e30: 18                           .dd1    $18
8e31: 3b 49 47 48+                 .str    “;IGHT COIN”
8e3b: ff                           .dd1    $ff
8e3c: a0                           .dd1    $a0
8e3d: 14                           .dd1    $14
8e3e: 50 4c 41 59+                 .str    “PLAYE; 2 LEFT”
8e4b: ff                           .dd1    $ff
8e4c: 20                           .dd1    $20
8e4d: 15                           .dd1    $15
8e4e: 50 4c 41 59+                 .str    “PLAYE; 2 ;IGHT”
8e5c: ff                           .dd1    $ff
8e5d: a0                           .dd1    $a0
8e5e: 15                           .dd1    $15
8e5f: 50 4c 41 59+                 .str    “PLAYE; 2 DOWN”
8e6c: ff                           .dd1    $ff
8e6d: 20                           .dd1    $20
8e6e: 16                           .dd1    $16
8e6f: 50 4c 41 59+                 .str    “PLAYE; 2 ;OTATE-STA;T”
8e84: ff                           .dd1    $ff
8e85: a0                           .dd1    $a0
8e86: 16                           .dd1    $16
8e87: 50 4c 41 59+                 .str    “PLAYE; 1 LEFT”
8e94: ff                           .dd1    $ff
8e95: 20                           .dd1    $20
8e96: 17                           .dd1    $17
8e97: 50 4c 41 59+                 .str    “PLAYE; 1 ;IGHT”
8ea5: ff                           .dd1    $ff
8ea6: a0                           .dd1    $a0
8ea7: 17                           .dd1    $17
8ea8: 50 4c 41 59+                 .str    “PLAYE; 1 DOWN”
8eb5: ff                           .dd1    $ff
8eb6: 20                           .dd1    $20
8eb7: 18                           .dd1    $18
8eb8: 50 4c 41 59+                 .str    “PLAYE; 1 ;OTATE-STA;T”
8ecd: ff                           .dd1    $ff
8ece: 9a                           .dd1    $9a
8ecf: 13                           .dd1    $13
8ed0: 53 57 49 54+                 .str    “SWITCH  TEST”
8edc: ff                           .dd1    $ff
8edd: 86                           .dd1    $86
8ede: 1d                           .dd1    $1d
8edf: 50 3b 45 53+                 .str    “P;ESS PLAYE; 1 STA;T FO; NEXT TEST”
8f01: ff                           .dd1    $ff
8f02: 14                           .dd1    $14
8f03: 13                           .dd1    $13
8f04: 53 43 3b 45+                 .str    “SC;EEN PATTE;N TESTS”
8f18: ff                           .dd1    $ff
8f19: 02                           .dd1    $02
8f1a: 1e                           .dd1    $1e
8f1b: 50 4c 41 59+                 .str    “PLAYE; 1 LEFT-;IGHT TO SELECT PATTE;N”
8f40: ff                           .dd1    $ff
8f41: 82                           .dd1    $82
8f42: 1e                           .dd1    $1e
8f43: 50 4c 41 59+                 .str    “PLAYE; 2 STA;T TO CHANGE COLO;”
8f61: ff                           .dd1    $ff
8f62: 1e                           .dd1    $1e
8f63: 11                           .dd1    $11
8f64: 43 4f 4c 4f+                 .str    “COLO; TEST”
8f6e: ff                           .dd1    $ff
8f6f: c0                           .dd1    $c0
8f70: 1e                           .dd1    $1e
8f71: 20 57 48 49+                 .str    “ WHITE”
8f77: ff                           .dd1    $ff
8f78: c0                           .dd1    $c0
8f79: 1e                           .dd1    $1e
8f7a: 20 47 3b 45+                 .str    “ G;EY ”
8f80: ff                           .dd1    $ff
8f81: c0                           .dd1    $c0
8f82: 1e                           .dd1    $1e
8f83: 20 20 3b 45+                 .str    “  ;ED ”
8f89: ff                           .dd1    $ff
8f8a: c0                           .dd1    $c0
8f8b: 1e                           .dd1    $1e
8f8c: 20 47 3b 45+                 .str    “ G;EEN”
8f92: ff                           .dd1    $ff
8f93: c0                           .dd1    $c0
8f94: 1e                           .dd1    $1e
8f95: 20 42 4c 55+                 .str    “ BLUE ”
8f9b: ff                           .dd1    $ff
8f9c: c0                           .dd1    $c0
8f9d: 1e                           .dd1    $1e
8f9e: 56 49 4f 4c+                 .str    “VIOLET”
8fa4: ff                           .dd1    $ff
8fa5: 14                           .dd1    $14
8fa6: 11                           .dd1    $11
8fa7: 32 35 36 2d+                 .str    “256-COLO; TESTS”
8fb6: ff                           .dd1    $ff
8fb7: 0a                           .dd1    $0a
8fb8: 10                           .dd1    $10
8fb9: 3b 55 4e 20+                 .str    “;UN LENGTH ENCODED SC;EEN D;AW”
8fd7: ff                           .dd1    $ff
8fd8: 02                           .dd1    $02
8fd9: 1e                           .dd1    $1e
8fda: 50 55 53 48+                 .str    “PUSH PLAYE; 1 STICK LEFT TO ;ETEST ;AM”
                                   .adrend ↑ $8000
