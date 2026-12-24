; da65 V2.19 - Git 2fa92f9
; Created:    2026-12-25 03:03:16
; Input file: rom\bank0_3.bin
; Page:       1


        .setcpu "6502"

L2020           := $2020
L2221           := $2221
L3229           := $3229
L4E4D           := $4E4D
        lsr     $1D,x
        lsr     $27,x
        eor     $29,x
        eor     $1E,x
        lsr     $1F,x
        lsr     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7029
        eor     $25,x
        eor     $26,x
        eor     $4E,x
        lsr     $4F,x
        lsr     $27,x
        eor     $28,x
        eor     $50,x
        lsr     $51,x
        lsr     $27,x
        eor     $28,x
        eor     $1C,x
        lsr     $1D,x
        lsr     $27,x
        eor     $29,x
        eor     $1E,x
        .byte   $56
L7029:  .byte   $1F
        lsr     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7059
        eor     $25,x
        eor     $26,x
        eor     $18,x
        lsr     $19,x
        lsr     $52,x
        lsr     $28,x
        eor     $1A,x
        lsr     $1B,x
        lsr     $53,x
        lsr     $28,x
        eor     $1C,x
        lsr     $1D,x
        lsr     $27,x
        eor     $29,x
        eor     $1E,x
        .byte   $56
L7059:  .byte   $1F
        lsr     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7089
        eor     $25,x
        eor     $26,x
        eor     $54,x
        lsr     $55,x
        lsr     $56,x
        lsr     $28,x
        eor     $1A,x
        lsr     $57,x
        lsr     $58,x
        lsr     $28,x
        eor     $1C,x
        lsr     $1D,x
        lsr     $27,x
        eor     $29,x
        eor     $1E,x
        .byte   $56
L7089:  .byte   $1F
        lsr     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L70B9
        eor     $25,x
        eor     $26,x
        eor     $59,x
        lsr     $5A,x
        lsr     $27,x
        eor     $28,x
        eor     $1A,x
        lsr     $5B,x
        lsr     $58,x
        lsr     $28,x
        eor     $1C,x
        lsr     $1D,x
        lsr     $27,x
        eor     $29,x
        eor     $1E,x
        .byte   $56
L70B9:  .byte   $1F
        lsr     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L70E9
        eor     $25,x
        eor     $26,x
        eor     $5C,x
        lsr     $5D,x
        lsr     $27,x
        eor     $28,x
        eor     $5E,x
        lsr     $5F,x
        lsr     $58,x
        lsr     $60,x
        lsr     $61,x
        lsr     $62,x
        lsr     $63,x
        lsr     $29,x
        eor     $1E,x
        .byte   $56
L70E9:  .byte   $1F
        lsr     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7119
        eor     $25,x
        eor     $26,x
        eor     $00,x
        bvc     L7102
L7102:  bvc     L712B
        eor     $64,x
        lsr     $65,x
        lsr     $66,x
        lsr     $67,x
        lsr     $68,x
        lsr     $69,x
        lsr     $6A,x
        lsr     $6B,x
        lsr     $33,x
        eor     $6C,x
        .byte   $56
L7119:  adc     $55,x
        rol     a
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7149
        .byte   $55
L712B:  and     $55
        rol     $55
        brk
        bvc     L7132
L7132:  bvc     L715B
        eor     $6D,x
        lsr     $6E,x
        lsr     $6F,x
        lsr     $67,x
        lsr     $68,x
        lsr     $69,x
        lsr     $6A,x
        lsr     $6B,x
        lsr     $33,x
        eor     $6C,x
        .byte   $56
L7149:  adc     $55,x
        rol     a
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7179
        .byte   $55
L715B:  and     $55
        rol     $55
        brk
        bvc     L7162
L7162:  bvc     L718B
        eor     $6D,x
        lsr     $70,x
        lsr     $71,x
        lsr     $72,x
        lsr     $68,x
        lsr     $69,x
        lsr     $6A,x
        lsr     $6B,x
        lsr     $33,x
        eor     $6C,x
        .byte   $56
L7179:  adc     $55,x
        rol     a
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L71A9
        .byte   $55
L718B:  and     $55
        rol     $55
        .byte   $5C
        lsr     $00,x
        bvc     L71BB
        eor     $28,x
        eor     $73,x
        lsr     $74,x
        lsr     $27,x
        eor     $60,x
        lsr     $61,x
        lsr     $62,x
        lsr     $63,x
        lsr     $29,x
        eor     $1E,x
        .byte   $56
L71A9:  .byte   $1F
        lsr     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L71D9
        .byte   $55
L71BB:  and     $55
        rol     $55
        adc     $56,x
        ror     $56,x
        .byte   $27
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
L71D9:  .byte   $1F
        lsr     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7209
        eor     $25,x
        eor     $26,x
        eor     $77,x
        lsr     $78,x
        lsr     $27,x
        eor     $28,x
        eor     $79,x
        lsr     $7A,x
        lsr     $27,x
        eor     $28,x
        eor     $7B,x
        lsr     $7C,x
        lsr     $27,x
        eor     $29,x
        eor     $7D,x
        .byte   $56
L7209:  .byte   $1F
        lsr     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7239
        eor     $25,x
        eor     $26,x
        eor     $18,x
        lsr     $7E,x
        lsr     $27,x
        eor     $28,x
        eor     $1A,x
        lsr     $7F,x
        lsr     $58,x
        lsr     $28,x
        eor     $1C,x
        lsr     $1D,x
        lsr     $27,x
        eor     $29,x
        eor     $1E,x
        .byte   $56
L7239:  .byte   $1F
        lsr     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7269
        eor     $25,x
        eor     $26,x
        eor     $80,x
        lsr     $19,x
        lsr     $27,x
        eor     $81,x
        lsr     $82,x
        lsr     $83,x
        lsr     $58,x
        lsr     $28,x
        eor     $1C,x
        lsr     $1D,x
        lsr     $27,x
        eor     $29,x
        eor     $1E,x
        .byte   $56
L7269:  .byte   $1F
        lsr     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7299
        eor     $25,x
        eor     $26,x
        eor     $84,x
        lsr     $85,x
        lsr     $27,x
        eor     $28,x
        eor     $86,x
        lsr     $83,x
        lsr     $58,x
        lsr     $28,x
        eor     $1C,x
        lsr     $1D,x
        lsr     $27,x
        eor     $29,x
        eor     $1E,x
        .byte   $56
L7299:  .byte   $1F
        lsr     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L72C9
        .byte   $55
L72AB:  and     $55
        rol     $55
        .byte   $87
        lsr     $88,x
        lsr     $27,x
        eor     $28,x
        eor     $89,x
        lsr     $8A,x
        lsr     $8B,x
        lsr     $28,x
        eor     $8C,x
        lsr     $8D,x
        lsr     $27,x
        eor     $29,x
        eor     $8E,x
        .byte   $56
L72C9:  .byte   $34
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L72F9
        eor     $25,x
        eor     $26,x
        eor     $8F,x
        lsr     $90,x
        lsr     $91,x
        lsr     $28,x
        eor     $92,x
        lsr     $93,x
        .byte   $56
L72EB:  sty     $56,x
        sta     $56,x
        .byte   $96
L72F0:  lsr     $97,x
        lsr     $98,x
        lsr     $29,x
        eor     $1B,x
        .byte   $55
L72F9:  .byte   $1B
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7329
        eor     $25,x
        eor     $26,x
        eor     $00,x
        bvc     L72AB
        lsr     $9A,x
        lsr     $28,x
        eor     $9B,x
        lsr     $9C,x
        lsr     $9D,x
        lsr     $28,x
        eor     $9E,x
        lsr     $9F,x
        lsr     $A0,x
        lsr     $29,x
        eor     $1B,x
        .byte   $55
L7329:  .byte   $1B
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7359
        eor     $25,x
        eor     $26,x
        eor     $00,x
        bvc     L7342
L7342:  bvc     L736B
        eor     $28,x
        eor     $00,x
        bvc     L72EB
        lsr     $A2,x
        lsr     $28,x
        eor     $00,x
        bvc     L72F0
        lsr     $A3,x
        lsr     $29,x
        eor     $1B,x
        .byte   $55
L7359:  .byte   $1B
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7389
        .byte   $55
L736B:  and     $55
        rol     $55
        .byte   $77
        lsr     $78,x
        lsr     $27,x
        eor     $28,x
        eor     $79,x
        lsr     $7A,x
        lsr     $27,x
        eor     $28,x
        eor     $A4,x
        lsr     $7C,x
        lsr     $27,x
        eor     $29,x
        eor     $A5,x
        .byte   $56
L7389:  .byte   $1F
        lsr     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L73B9
        eor     $25,x
        eor     $26,x
        eor     $77,x
        lsr     $78,x
        lsr     $27,x
        eor     $28,x
        eor     $A6,x
        lsr     $A7,x
        lsr     $A8,x
        lsr     $28,x
        eor     $A9,x
        lsr     $AA,x
        lsr     $27,x
        eor     $29,x
        eor     $AB,x
        .byte   $56
L73B9:  .byte   $1B
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L73E9
        eor     $25,x
        eor     $26,x
        eor     $18,x
        lsr     $19,x
        lsr     $27,x
        eor     $28,x
        eor     $AC,x
        lsr     $AD,x
        lsr     $27,x
        eor     $28,x
        eor     $AE,x
        lsr     $AF,x
        lsr     $27,x
        eor     $29,x
        eor     $1E,x
        .byte   $56
L73E9:  .byte   $1F
        lsr     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7419
        eor     $25,x
        eor     $26,x
        eor     $B0,x
        lsr     $B1,x
        lsr     $27,x
        eor     $28,x
        eor     $B2,x
        lsr     $B3,x
        lsr     $27,x
        eor     $28,x
        eor     $1C,x
        lsr     $B4,x
        lsr     $27,x
        eor     $29,x
        eor     $1E,x
        .byte   $56
L7419:  .byte   $1F
        lsr     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        lda     $56,x
        .byte   $1F
        eor     $25,x
        eor     $26,x
        eor     $B6,x
        lsr     $B7,x
        lsr     $27,x
        eor     $28,x
        eor     $B8,x
        lsr     $B9,x
        lsr     $27,x
        eor     $28,x
        eor     $1C,x
        lsr     $BA,x
        lsr     $27,x
        eor     $29,x
        eor     $1E,x
        lsr     $1F,x
        lsr     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7479
        eor     $25,x
        eor     $26,x
        eor     $BB,x
        lsr     $00,x
        bvc     L748B
        eor     $28,x
        eor     $BC,x
        lsr     $00,x
        bvc     L7493
        eor     $28,x
        eor     $BD,x
        lsr     $00,x
        bvc     L749B
        eor     $29,x
        eor     $BE,x
        .byte   $56
L7479:  .byte   $1B
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L74A9
        .byte   $55
L748B:  and     $55
        rol     $55
        brk
        bvc     L7492
L7492:  .byte   $50
L7493:  .byte   $27
        eor     $BF,x
        lsr     $C0,x
        lsr     $00,x
        .byte   $50
L749B:  .byte   $27
        eor     $C1,x
        lsr     $C2,x
        lsr     $C3,x
        lsr     $27,x
        eor     $29,x
        eor     $BE,x
        .byte   $56
L74A9:  .byte   $1B
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L74D9
        eor     $25,x
        eor     $26,x
        eor     $C4,x
        lsr     $C5,x
        lsr     $27,x
        eor     $C6,x
        lsr     $C7,x
L74C8:  lsr     $C8,x
        lsr     $27,x
        eor     $C9,x
        lsr     $CA,x
        lsr     $00,x
        bvc     L74FB
        eor     $29,x
        eor     $1B,x
        .byte   $55
L74D9:  .byte   $1B
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        .byte   $50
L74E9:  .byte   $1F
        eor     $25,x
        eor     $CB,x
        lsr     $CC,x
        lsr     $CD,x
        lsr     $27,x
        eor     $28,x
        eor     $00,x
        bvc     L74C8
        .byte   $56
L74FB:  .byte   $27
        eor     $28,x
        eor     $00,x
        bvc     L7502
L7502:  bvc     L752B
        eor     $29,x
        eor     $1B,x
        .byte   $55
L7509:  .byte   $1B
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L74E9
        lsr     $25,x
        eor     $26,x
        eor     $D0,x
        lsr     $D1,x
        lsr     $27,x
        eor     $28,x
        eor     $D2,x
        lsr     $D3,x
        .byte   $56
L752B:  .byte   $27
        eor     $28,x
        eor     $00,x
        bvc     L7532
L7532:  bvc     L755B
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
        bit     $55
        brk
        bvc     L7569
        eor     $25,x
        eor     $D4,x
        lsr     $D5,x
        lsr     $D6,x
        lsr     $27,x
        eor     $D7,x
        lsr     $D8,x
        lsr     $D9,x
        .byte   $56
L755B:  .byte   $DA
        lsr     $28,x
        eor     $00,x
        bvc     L7562
L7562:  bvc     L758B
        eor     $29,x
        eor     $1B,x
        .byte   $55
L7569:  .byte   $1B
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7599
        eor     $25,x
        eor     $26,x
        eor     $DB,x
        lsr     $DC,x
        lsr     $27,x
        eor     $28,x
        eor     $DD,x
        lsr     $DE,x
        .byte   $56
L758B:  .byte   $27
        eor     $28,x
        eor     $DF,x
        lsr     $00,x
        bvc     L75BB
        eor     $29,x
        eor     $1B,x
        .byte   $55
L7599:  .byte   $1B
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L75C9
        eor     $25,x
        eor     $26,x
        eor     $00,x
        bvc     L75B2
L75B2:  bvc     L75DB
        eor     $E0,x
        lsr     $E1,x
        lsr     $00,x
        .byte   $50
L75BB:  .byte   $27
        eor     $28,x
        eor     $E2,x
        lsr     $00,x
        bvc     L75EB
        eor     $29,x
        eor     $BE,x
        .byte   $56
L75C9:  .byte   $1B
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L75F9
        .byte   $55
L75DB:  and     $55
        .byte   $E3
        lsr     $18,x
        lsr     $19,x
        lsr     $27,x
        eor     $E4,x
        lsr     $E5,x
        lsr     $E6,x
        .byte   $56
L75EB:  .byte   $27
        eor     $28,x
        eor     $1C,x
        lsr     $1D,x
        lsr     $27,x
        eor     $29,x
        eor     $1E,x
        .byte   $56
L75F9:  .byte   $1F
        lsr     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7629
        eor     $25,x
        eor     $E7,x
        lsr     $E8,x
        lsr     $E9,x
        lsr     $27,x
        eor     $EA,x
        lsr     $E5,x
        lsr     $E6,x
        lsr     $27,x
        eor     $28,x
        eor     $1C,x
        lsr     $1D,x
        lsr     $27,x
        eor     $29,x
        eor     $1E,x
        .byte   $56
L7629:  .byte   $1F
        lsr     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7659
        eor     $25,x
        eor     $EB,x
        lsr     $EC,x
        lsr     $ED,x
        lsr     $27,x
        eor     $EE,x
        lsr     $EF,x
        lsr     $E6,x
        lsr     $27,x
        eor     $28,x
        eor     $1C,x
        lsr     $1D,x
        lsr     $27,x
        eor     $29,x
        eor     $1E,x
        .byte   $56
L7659:  .byte   $1F
        lsr     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7689
        eor     $25,x
        eor     $26,x
        eor     $F0,x
        lsr     $F1,x
        lsr     $27,x
        eor     $EE,x
        lsr     $F2,x
        lsr     $F3,x
        lsr     $27,x
        eor     $60,x
        lsr     $F4,x
        lsr     $F5,x
        lsr     $63,x
        lsr     $29,x
        eor     $1E,x
        .byte   $56
L7689:  .byte   $1F
        lsr     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L76B9
        eor     $25,x
        eor     $26,x
        eor     $00,x
        bvc     L76A2
L76A2:  bvc     L76CB
        eor     $F6,x
        lsr     $66,x
        lsr     $F7,x
        lsr     $F8,x
        lsr     $F9,x
        lsr     $FA,x
        lsr     $FB,x
        lsr     $FC,x
        lsr     $29,x
        eor     $FD,x
        .byte   $56
L76B9:  inc     $2A56,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L76E9
        .byte   $55
L76CB:  and     $55
        rol     $55
        brk
        bvc     L76D2
L76D2:  bvc     L76FB
        eor     $F6,x
        lsr     $FF,x
        lsr     $00,x
        .byte   $57
        .byte   $27
        eor     $F9,x
        lsr     $FA,x
        lsr     $FB,x
        lsr     $FC,x
        lsr     $29,x
        eor     $FD,x
        .byte   $56
L76E9:  inc     $2A56,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7719
        .byte   $55
L76FB:  and     $55
        rol     $55
        brk
        bvc     L7702
L7702:  bvc     L772B
        eor     $01,x
        .byte   $57
        .byte   $02
        .byte   $57
        brk
        .byte   $57
        .byte   $27
        eor     $F9,x
        lsr     $FA,x
        lsr     $FB,x
        lsr     $FC,x
        lsr     $29,x
        eor     $FD,x
        .byte   $56
L7719:  inc     $2A56,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7749
        .byte   $55
L772B:  and     $55
        rol     $55
        brk
        bvc     L778E
        lsr     $27,x
        eor     $28,x
        eor     $03,x
        .byte   $57
        .byte   $04
        .byte   $57
        .byte   $27
        eor     $05,x
        .byte   $57
        asl     $57
        .byte   $07
        .byte   $57
        php
        .byte   $57
        and     #$55
        lda     $56
L7749:  .byte   $27
        lsr     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
L7757:  brk
        bvc     L7779
        eor     $25,x
        eor     $26,x
        eor     $09,x
        .byte   $57
        ora     $2756,y
        eor     $EE,x
        lsr     $0A,x
        .byte   $57
        inc     $56
        .byte   $27
        eor     $28,x
        eor     $1C,x
        lsr     $1D,x
        lsr     $27,x
        eor     $29,x
        eor     $1E,x
        .byte   $56
L7779:  .byte   $1F
        lsr     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L77A9
        eor     $25,x
        eor     $26,x
L778E:  eor     $18,x
        lsr     $0B,x
        .byte   $57
        .byte   $27
        eor     $EE,x
        lsr     $0C,x
        .byte   $57
        ora     $2757
        eor     $28,x
        eor     $1C,x
        lsr     $1D,x
        lsr     $27,x
        eor     $29,x
        eor     $1E,x
        .byte   $56
L77A9:  .byte   $1F
        lsr     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L77D9
        eor     $25,x
        eor     $26,x
        eor     $84,x
        lsr     $85,x
        lsr     $27,x
        eor     $EE,x
        lsr     $0C,x
        .byte   $57
        asl     $2757
        eor     $28,x
        eor     $1C,x
        lsr     $1D,x
        lsr     $27,x
        eor     $29,x
        eor     $1E,x
        .byte   $56
L77D9:  .byte   $1F
        lsr     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7809
        eor     $25,x
        eor     $26,x
        eor     $0F,x
        .byte   $57
        brk
        bvc     L781B
        eor     $10,x
        .byte   $57
        ora     ($57),y
        .byte   $12
        .byte   $57
        .byte   $27
        eor     $13,x
        .byte   $57
        .byte   $14
        .byte   $57
        ora     $57,x
        .byte   $27
        eor     $29,x
        eor     $16,x
        .byte   $57
L7809:  .byte   $1B
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7839
        .byte   $55
L781B:  and     $55
        .byte   $17
        .byte   $57
        clc
        .byte   $57
        brk
        bvc     L784B
        eor     $19,x
        .byte   $57
        .byte   $1A
        .byte   $57
        .byte   $1B
        .byte   $57
        .byte   $27
        eor     $1C,x
        .byte   $57
        ora     $1E57,x
        .byte   $57
        .byte   $27
        eor     $29,x
        eor     $1B,x
        .byte   $55
L7839:  .byte   $1B
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7869
        .byte   $55
L784B:  and     $55
        .byte   $1F
        .byte   $57
        brk
        bvc     L7852
L7852:  bvc     L787B
        eor     $20,x
        .byte   $57
        and     ($57,x)
        .byte   $22
        .byte   $57
        .byte   $27
        eor     $23,x
        .byte   $57
        bit     $57
        and     $57
        .byte   $27
        eor     $29,x
        eor     $1B,x
        .byte   $55
L7869:  .byte   $1B
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7899
        .byte   $55
L787B:  and     $55
        rol     $55
        brk
        bvc     L7882
L7882:  bvc     L78AB
        eor     $26,x
        .byte   $57
        .byte   $22
        .byte   $57
        brk
        bvc     L78B3
        eor     $27,x
        .byte   $57
        and     $57
        brk
        bvc     L78BB
        eor     $29,x
        eor     $1B,x
        .byte   $55
L7899:  .byte   $1B
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L78C9
        .byte   $55
L78AB:  and     $55
        rol     $55
        brk
        bvc     L78DA
        .byte   $57
L78B3:  .byte   $27
        eor     $28,x
        eor     $00,x
        bvc     L78E3
        .byte   $57
L78BB:  .byte   $27
        eor     $28,x
        eor     $2A,x
        .byte   $57
        .byte   $2B
        .byte   $57
        .byte   $3C
        eor     $29,x
        eor     $2C,x
        .byte   $57
L78C9:  and     $2A57
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L78F9
L78DA:  eor     $25,x
        eor     $26,x
        eor     $00,x
        bvc     L7910
        .byte   $57
L78E3:  .byte   $27
        eor     $28,x
        eor     $00,x
        bvc     L7919
        .byte   $57
        .byte   $27
        eor     $28,x
        eor     $00,x
        bvc     L7922
        .byte   $57
        .byte   $27
        eor     $29,x
        eor     $1B,x
        .byte   $55
L78F9:  and     ($57),y
        .byte   $32
        .byte   $57
        .byte   $E7
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7929
        eor     $25,x
        eor     $26,x
        eor     $00,x
L7910:  bvc     L7912
L7912:  bvc     L7947
        .byte   $57
        plp
        eor     $00,x
        .byte   $50
L7919:  brk
        bvc     L7950
        .byte   $57
        plp
        eor     $00,x
        bvc     L7957
L7922:  .byte   $57
        rol     $57,x
        and     #$55
        .byte   $1B
        .byte   $55
L7929:  .byte   $37
        .byte   $57
        sec
        .byte   $57
        .byte   $E7
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7959
        eor     $25,x
        eor     $26,x
        eor     $39,x
        .byte   $57
        brk
        bvc     L796B
        eor     $3A,x
        .byte   $57
L7947:  .byte   $3B
        .byte   $57
        brk
        bvc     L7973
        eor     $3C,x
        .byte   $57
        .byte   $3D
L7950:  .byte   $57
        rol     $2757,x
        eor     $3F,x
        .byte   $57
L7957:  rti

        .byte   $57
L7959:  eor     ($57,x)
        rol     a
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7989
        .byte   $55
L796B:  and     $55
        .byte   $42
        .byte   $57
        .byte   $43
        .byte   $57
        brk
        .byte   $50
L7973:  .byte   $27
        eor     $44,x
        .byte   $57
        eor     $57
        brk
        bvc     L79A3
        eor     $46,x
        .byte   $57
        .byte   $47
        .byte   $57
        brk
        bvc     L79AB
        eor     $48,x
        .byte   $57
        eor     #$57
L7989:  .byte   $1B
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L79B9
        eor     $25,x
        eor     $4A,x
        .byte   $57
        brk
        bvc     L79A2
L79A2:  .byte   $50
L79A3:  .byte   $27
        eor     $4B,x
        .byte   $57
        brk
        bvc     L79AA
L79AA:  .byte   $50
L79AB:  .byte   $27
        eor     $4C,x
        .byte   $57
        eor     a:$57
        bvc     L79DB
        eor     $4E,x
        .byte   $57
        .byte   $4F
        .byte   $57
L79B9:  .byte   $1B
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        bvc     L7A20
        .byte   $1F
        eor     $25,x
        eor     $51,x
        .byte   $57
        .byte   $52
        .byte   $57
        .byte   $53
        .byte   $57
        .byte   $27
        eor     $28,x
        eor     $54,x
        .byte   $57
        eor     $57,x
L79DB:  .byte   $27
        eor     $28,x
        eor     $1C,x
        lsr     $56,x
        .byte   $57
        .byte   $27
        eor     $29,x
        eor     $1E,x
        lsr     $1F,x
        lsr     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7A19
        eor     $25,x
        eor     $26,x
        eor     $57,x
        .byte   $57
        brk
        bvc     L7A2B
        eor     $58,x
        .byte   $57
        eor     $5A57,y
        .byte   $57
        .byte   $5B
        .byte   $57
        .byte   $5C
        .byte   $57
        eor     $1D57,x
        lsr     $5E,x
        .byte   $57
        and     #$55
        .byte   $1E
        .byte   $56
L7A19:  .byte   $1F
        lsr     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
L7A20:  eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7A49
        .byte   $55
L7A2B:  and     $55
        rol     $55
        .byte   $5F
        .byte   $57
        brk
        bvc     L7A5B
        eor     $28,x
        eor     $60,x
        .byte   $57
        adc     ($57,x)
        .byte   $62
        .byte   $57
        plp
        eor     $63,x
        .byte   $57
        .byte   $64
        .byte   $57
        .byte   $27
        eor     $29,x
        eor     $65,x
        .byte   $57
L7A49:  ror     $57
        rol     a
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7A79
        .byte   $55
L7A5B:  and     $55
        rol     $55
        .byte   $5F
        .byte   $57
        brk
        bvc     L7A8B
        eor     $28,x
        eor     $67,x
        .byte   $57
        pla
        .byte   $57
        adc     #$57
        plp
        eor     $6A,x
        .byte   $57
        .byte   $6B
        .byte   $57
        .byte   $27
        eor     $29,x
        eor     $65,x
        .byte   $57
L7A79:  ror     $57
        rol     a
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7AA9
        .byte   $55
L7A8B:  and     $55
        rol     $55
        .byte   $57
        .byte   $57
        brk
        bvc     L7ABB
        eor     $6C,x
        .byte   $57
        eor     $5A57,y
        .byte   $57
        .byte   $5B
        .byte   $57
        adc     $6E57
        .byte   $57
        .byte   $6F
        .byte   $57
        lsr     $2957,x
        eor     $65,x
        .byte   $57
L7AA9:  ror     $57
        rol     a
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7AD9
        .byte   $55
L7ABB:  and     $55
        rol     $55
        bvs     L7B18
        .byte   $53
        .byte   $57
        .byte   $27
        eor     $28,x
        eor     $AC,x
        lsr     $AD,x
        lsr     $27,x
        eor     $28,x
        eor     $71,x
        .byte   $57
        .byte   $72
        .byte   $57
        .byte   $27
        eor     $29,x
        eor     $65,x
        .byte   $57
L7AD9:  ror     $57
        rol     a
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7B09
        eor     $25,x
        eor     $26,x
        eor     $00,x
        bvc     L7AF2
L7AF2:  bvc     L7B1B
        eor     $28,x
        eor     $73,x
        .byte   $57
        .byte   $74
        .byte   $57
        .byte   $27
        eor     $75,x
        .byte   $57
        ror     $57,x
        .byte   $77
        .byte   $57
        sei
        .byte   $57
        and     #$55
        .byte   $79
        .byte   $57
L7B09:  .byte   $7A
        .byte   $57
        rol     a
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        .byte   $7B
L7B18:  .byte   $57
        .byte   $7C
        .byte   $57
L7B1B:  and     $55
        adc     L7E57,x
        .byte   $57
        .byte   $7F
        .byte   $57
        .byte   $80
        .byte   $57
        plp
        eor     $81,x
        .byte   $57
        .byte   $82
        .byte   $57
        .byte   $27
        eor     $28,x
        eor     $83,x
        .byte   $57
        sty     $57
        .byte   $27
        eor     $29,x
        eor     $85,x
        .byte   $57
        .byte   $4F
        .byte   $57
        rol     a
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7B69
        eor     $25,x
        eor     $26,x
        eor     $86,x
        .byte   $57
        .byte   $87
        .byte   $57
        .byte   $27
        eor     $88,x
        .byte   $57
        .byte   $89
        .byte   $57
        txa
        .byte   $57
        .byte   $8B
        .byte   $57
        plp
        eor     $3A,x
        lsr     $25,x
        lsr     $27,x
        eor     $29,x
        eor     $8C,x
        .byte   $57
L7B69:  sta     $2A57
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7B99
        eor     $25,x
        eor     $26,x
        eor     $00,x
        bvc     L7B82
L7B82:  bvc     L7BAB
        eor     $28,x
        eor     $73,x
        .byte   $57
        .byte   $74
        .byte   $57
        .byte   $27
        eor     $75,x
        .byte   $57
        stx     L7757
        .byte   $57
        sei
        .byte   $57
        and     #$55
        .byte   $8F
        .byte   $57
L7B99:  bcc     L7BF2
        rol     a
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7BC9
        .byte   $55
L7BAB:  and     $55
        rol     $55
        bvs     L7C08
        .byte   $53
        .byte   $57
        .byte   $27
        eor     $28,x
        eor     $AC,x
        lsr     $AD,x
        lsr     $27,x
        eor     $28,x
        eor     $AE,x
        lsr     $AF,x
        lsr     $27,x
        eor     $29,x
        eor     $1E,x
        .byte   $56
L7BC9:  .byte   $1F
        lsr     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7BF9
        eor     $25,x
        eor     $26,x
        eor     $91,x
        .byte   $57
        .byte   $92
        .byte   $57
        .byte   $27
        eor     $28,x
        eor     $AC,x
        lsr     $AD,x
        lsr     $27,x
        eor     $28,x
        eor     $AE,x
        lsr     $AF,x
L7BF2:  lsr     $27,x
        eor     $29,x
        eor     $1E,x
        .byte   $56
L7BF9:  .byte   $1F
        lsr     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
L7C08:  bvc     L7C29
        eor     $25,x
        eor     $26,x
        eor     $93,x
        .byte   $57
        brk
        bvc     L7C3B
        eor     $3A,x
        .byte   $57
        sty     $57,x
        brk
        bvc     L7C43
        eor     $3C,x
        .byte   $57
        and     $3E57,x
        .byte   $57
        .byte   $27
        eor     $3F,x
        .byte   $57
        rti

        .byte   $57
L7C29:  eor     ($57,x)
        rol     a
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7C59
L7C3A:  .byte   $55
L7C3B:  and     $55
        sta     $57,x
        stx     $57,y
        brk
        .byte   $50
L7C43:  .byte   $27
        eor     $44,x
        .byte   $57
        eor     $57
        brk
        bvc     L7C73
        eor     $46,x
        .byte   $57
        .byte   $47
        .byte   $57
        brk
        bvc     L7C7B
        eor     $48,x
        .byte   $57
        eor     #$57
L7C59:  .byte   $1B
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7C89
        .byte   $55
L7C6B:  and     $55
        .byte   $97
        .byte   $57
        brk
        bvc     L7C72
L7C72:  .byte   $50
L7C73:  .byte   $27
        eor     $4B,x
        .byte   $57
        brk
        bvc     L7C7A
L7C7A:  .byte   $50
L7C7B:  .byte   $27
        eor     $4C,x
        .byte   $57
        eor     a:$57
        bvc     L7CAB
        eor     $4E,x
        .byte   $57
        .byte   $4F
        .byte   $57
L7C89:  .byte   $1B
        eor     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7CB9
        eor     $25,x
        eor     $26,x
L7C9E:  eor     $00,x
        bvc     L7C3A
        .byte   $57
        .byte   $27
        eor     $28,x
        eor     $00,x
        bvc     L7CD3
        .byte   $57
L7CAB:  .byte   $27
        eor     $28,x
        eor     $2A,x
        .byte   $57
        .byte   $2B
        .byte   $57
        .byte   $3C
        eor     $29,x
        eor     $2C,x
        .byte   $57
L7CB9:  and     $2A57
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7CE9
        eor     $25,x
        eor     $26,x
        eor     $00,x
        bvc     L7C6B
        .byte   $57
L7CD3:  .byte   $27
        eor     $28,x
        eor     $00,x
        bvc     L7D09
        .byte   $57
        .byte   $27
        eor     $28,x
        eor     $00,x
        bvc     L7D12
        .byte   $57
        .byte   $27
        eor     $29,x
        eor     $1B,x
        .byte   $55
L7CE9:  and     ($57),y
        .byte   $32
        .byte   $57
        .byte   $E7
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     $55
        brk
        bvc     L7D19
        eor     $25,x
        eor     $26,x
        eor     $00,x
        bvc     L7D02
L7D02:  bvc     L7C9E
        .byte   $57
        plp
        eor     $00,x
        .byte   $50
L7D09:  brk
        bvc     L7D40
        .byte   $57
        plp
        eor     $00,x
        bvc     L7D47
L7D12:  .byte   $57
        rol     $57,x
        and     #$55
        .byte   $1B
        .byte   $55
L7D19:  .byte   $37
        .byte   $57
        sec
        .byte   $57
        brk
        brk
        brk
        brk
        ora     ($01,x)
        ora     ($02,x)
        .byte   $02
        .byte   $02
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $04
        .byte   $04
        .byte   $04
        ora     $05
        ora     $15
        .byte   $14
        .byte   $0B
        asl     $0B0E
        ora     #$08
        php
        php
        .byte   $0B
        asl     $0F0B
        .byte   $0F
        .byte   $0B
L7D40:  .byte   $0B
        asl     $06
        .byte   $0B
        .byte   $0B
        asl     a
        asl     a
L7D47:  .byte   $0B
        .byte   $0B
        asl     $06
        .byte   $0B
        .byte   $0B
        .byte   $0F
        .byte   $0F
        .byte   $0B
        .byte   $0B
        asl     $0B0E
        asl     $0F0F
        .byte   $0B
        asl     $0F0F
        .byte   $0B
        asl     $0F0F
        .byte   $0B
        asl     $0F0F
        .byte   $0B
        .byte   $0B
        php
        php
        .byte   $0B
        .byte   $0B
        php
        php
        .byte   $0B
        .byte   $0B
        php
        php
        .byte   $0B
        .byte   $0B
        .byte   $0C
        ora     $0D12
        .byte   $12
        ora     $0D12
        .byte   $12
        .byte   $0C
        ora     #$09
        ora     ($10),y
        .byte   $13
        bpl     L7D95
        bpl     L7D97
        bpl     L7D99
        ora     ($0B),y
        .byte   $0B
        asl     $16,x
        asl     $0B,x
        .byte   $17
        .byte   $17
        .byte   $17
        ora     $1B1B,x
        .byte   $1B
        .byte   $1D
L7D95:  .byte   $1C
        .byte   $1C
L7D97:  .byte   $1C
        .byte   $1D
L7D99:  clc
        clc
        clc
        .byte   $1A
        ora     $1919,y
        .byte   $1A
        clc
        clc
        clc
        .byte   $1A
        .byte   $1A
        .byte   $1A
        .byte   $1A
        .byte   $0B
        .byte   $17
        jsr     L2020
        and     ($21,x)
        and     ($27,x)
        .byte   $22
        .byte   $23
        bit     $25
        rol     $27
        and     ($21,x)
        and     ($27,x)
        jsr     L3229
        .byte   $32
        .byte   $32
        .byte   $32
        .byte   $33
        .byte   $33
        .byte   $33
        .byte   $33
        .byte   $32
        .byte   $32
        .byte   $32
        .byte   $32
        and     #$64
        adc     $66
        ora     $04
        .byte   $03
        .byte   $02
        ora     ($00,x)
        brk
        brk
        and     #$61
        .byte   $62
        .byte   $63
        ora     $04
        .byte   $03
        .byte   $02
        ora     ($00,x)
        brk
        brk
        brk
        ora     ($01,x)
        .byte   $02
        .byte   $02
        .byte   $03
        .byte   $03
        .byte   $04
        .byte   $04
        ora     $15
        .byte   $14
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $1A
        .byte   $1A
        .byte   $1A
        .byte   $0B
        asl     $16,x
        asl     $0B,x
        .byte   $17
        .byte   $17
        .byte   $17
        .byte   $0B
        asl     $16,x
        asl     $0B,x
        .byte   $1A
        .byte   $1A
        .byte   $1A
        .byte   $1A
        clc
        clc
        clc
        .byte   $1A
        ora     $1919,y
        .byte   $1A
        clc
        clc
        clc
        .byte   $1A
        php
        php
        .byte   $07
        .byte   $07
        asl     $06
        .byte   $07
        .byte   $07
        php
        php
        ora     #$09
        asl     a
        asl     a
        ora     #$09
        php
        php
        .byte   $07
        .byte   $07
        asl     $06
        .byte   $07
        .byte   $0B
        asl     $16,x
        .byte   $1F
        .byte   $1F
        asl     $16,x
        .byte   $0B
        .byte   $0B
        .byte   $17
        .byte   $17
        asl     $171E,x
        .byte   $17
        .byte   $0B
        .byte   $0B
        asl     $16,x
        .byte   $1F
        .byte   $1F
        asl     $16,x
        .byte   $0B
        .byte   $0B
        .byte   $17
        .byte   $17
        asl     $171E,x
        .byte   $17
        .byte   $0B
        .byte   $0B
        php
        php
        php
        php
        .byte   $0B
        asl     $0B0E
        .byte   $14
        ora     $05,x
        .byte   $04
        .byte   $03
        .byte   $02
        .byte   $01
L7E57:  brk
        brk
        brk
        brk
        brk
        brk
        ora     ($02,x)
        .byte   $03
        .byte   $04
        ora     $15
        .byte   $14
        .byte   $0B
        .byte   $0B
        php
        php
        php
        php
        .byte   $0B
        .byte   $0B
        .byte   $07
        asl     $06
        .byte   $07
        ora     #$0A
        asl     a
        ora     #$07
        asl     $09
        asl     a
        asl     a
        asl     a
        .byte   $0B
        .byte   $0B
        .byte   $07
        asl     $06
        .byte   $07
        ora     #$0A
        asl     a
        ora     #$07
        asl     $09
        asl     a
        asl     a
        asl     a
        .byte   $0B
        .byte   $0B
        asl     $0B,x
        .byte   $17
        .byte   $0B
        asl     $0B,x
        .byte   $17
        .byte   $0B
        asl     $0B,x
        .byte   $17
        .byte   $0B
        asl     $20,x
        jsr     L2221
        .byte   $23
        bit     $25
        rol     $27
        and     ($21,x)
        .byte   $22
        .byte   $23
        bit     $25
        rol     $27
        and     ($20,x)
        and     #$2A
        .byte   $2B
        bit     $2D2C
        and     $2E29
        .byte   $2F
        bmi     L7EE8
        and     ($31),y
        and     #$0B
        .byte   $1A
        clc
        .byte   $1A
        ora     $181A,y
        .byte   $1A
        ora     $181A,y
        .byte   $1A
        ora     $181A,y
        .byte   $1A
        ora     $140B,y
        ora     $05,x
        .byte   $04
        .byte   $03
        .byte   $02
        ora     ($00,x)
        brk
        brk
        brk
        brk
        ora     ($02,x)
        .byte   $03
        .byte   $04
        ora     $15
        .byte   $14
        .byte   $0B
        .byte   $0B
        php
        php
        php
        php
        .byte   $0B
        .byte   $0B
L7EE8:  .byte   $07
        asl     $06
        .byte   $07
        ora     #$0A
        asl     a
        ora     #$07
        asl     $09
        asl     a
        asl     a
        asl     a
        .byte   $0B
        .byte   $0B
        .byte   $07
        asl     $06
        .byte   $07
        ora     #$0A
        asl     a
        ora     #$07
        asl     $09
        asl     a
        asl     a
        asl     a
        .byte   $0B
        .byte   $0B
        asl     $0B,x
        .byte   $17
        .byte   $0B
        asl     $0B,x
        .byte   $17
        .byte   $0B
        asl     $0B,x
        .byte   $17
        .byte   $0B
        asl     $4A,x
        lsr     a
        .byte   $4B
        jmp     L4E4D

        .byte   $4F
        bvc     L7F6F
        .byte   $4B
        .byte   $4B
        jmp     L4E4D

        .byte   $4F
        bvc     L7F77
        .byte   $4B
        lsr     a
        and     #$2A
        .byte   $2B
        bit     $2D2C
        and     $2E29
        .byte   $2F
        bmi     L7F64
        and     ($31),y
        and     #$0B
        .byte   $1A
        clc
        .byte   $1A
        ora     $181A,y
        .byte   $1A
        ora     $181A,y
        .byte   $1A
        ora     $181A,y
        .byte   $1A
        ora     $140B,y
        ora     $05,x
        .byte   $04
        .byte   $03
        .byte   $02
        ora     ($00,x)
        brk
        brk
        brk
        .byte   $0B
        and     #$52
        .byte   $53
        .byte   $54
        eor     $56,x
        .byte   $57
        cli
        eor     $5B5A,y
        .byte   $5C
        eor     $5F5E,x
L7F64:  rts

        ora     $04
        .byte   $03
        .byte   $02
        ora     ($00,x)
        brk
        .byte   $0B
        and     #$52
L7F6F:  .byte   $5A
        .byte   $5B
        .byte   $5C
        eor     $5F5E,x
        rts

        .byte   $05
L7F77:  .byte   $04
        .byte   $03
        .byte   $02
        ora     ($00,x)
        .byte   $0B
        and     #$34
        rol     $403F,x
        eor     ($42,x)
        .byte   $43
        .byte   $44
        ora     $04
        .byte   $03
        .byte   $02
        ora     ($00,x)
        .byte   $0B
        and     #$34
        and     $36,x
        .byte   $37
        sec
        and     $3B3A,y
        .byte   $34
        rol     $403F,x
        eor     ($42,x)
        .byte   $43
        .byte   $44
        ora     $04
        .byte   $03
        .byte   $02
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
