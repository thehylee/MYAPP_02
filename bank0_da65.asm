; da65 V2.19 - Git 2fa92f9
; Created:    2026-12-17 23:36:46
; Input file: bank0.bin
; Page:       1


        .setcpu "6502"

L0018           := $0018
L0055           := $0055
L0080           := $0080
L00FF           := $00FF
L0101           := $0101
L0103           := $0103
L0113           := $0113
L0123           := $0123
L02FF           := $02FF
L0381           := $0381
L0581           := $0581
L06FF           := $06FF
L0AFF           := $0AFF
L0CFF           := $0CFF
L0EFF           := $0EFF
L2014           := $2014
L2020           := $2020
L2031           := $2031
L2032           := $2032
L2045           := $2045
L204C           := $204C
L2052           := $2052
L2059           := $2059
L20FF           := $20FF
L2221           := $2221
L2920           := $2920
L3032           := $3032
L3120           := $3120
L3229           := $3229
L3420           := $3420
L3720           := $3720
L38FF           := $38FF
L3B44           := $3B44
L8000           := $8000
L82FF           := $82FF
L88FF           := $88FF
L8C00           := $8C00
L8CFF           := $8CFF
LA01D           := $A01D
LA0FF           := $A0FF
LA980           := $A980
LB017           := $B017
LB018           := $B018
LB019           := $B019
LB8FF           := $B8FF
LBCFF           := $BCFF
LC680           := $C680
LC8FF           := $C8FF
LCC40           := $CC40
LCCFF           := $CCFF
LD480           := $D480
LE180           := $E180
LF854           := $F854
LFE80           := $FE80
LFF20           := $FF20
LFF29           := $FF29
LFF32           := $FF32
LFF33           := $FF33
LFF45           := $FF45
LFF4C           := $FF4C
LFF53           := $FF53
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L400A
L400A:  .byte   $44
        .byte   $44
        beq     L400E
L400E:  .byte   $44
        .byte   $44
        cpx     $00
        sty     L4E80
        brk
        jmp     LCC40

        brk
        cpy     $CC00
        brk
        cpy     $E200
        brk
        iny
        .byte   $80
        stx     L4400
        cpy     #$E8
        brk
        dey
        cpy     #$2E
        brk
        cpy     $40
        jmp     (L8C00)

        rti

        jmp     (L8C00)

        rti

        dec     $00
        jmp     LC680

        brk
        .byte   $4C
L403F:  .byte   $80
        inc     $FE40,x
        rti

        .byte   $FF
        rti

        .byte   $FF
        rti

        .byte   $FF
        rti

        .byte   $FF
        rti

        .byte   $FF
        rti

        brk
        eor     ($00,x)
        eor     ($06,x)
        eor     ($23,x)
        eor     ($40,x)
        eor     ($A3,x)
        eor     ($D6,x)
        eor     ($F6,x)
        eor     ($08,x)
        .byte   $42
        .byte   $32
        .byte   $42
        eor     $42,x
        tax
        .byte   $42
        .byte   $FF
        .byte   $42
        brk
        .byte   $43
        eor     $43,x
        tax
        .byte   $43
        .byte   $AB
        .byte   $43
        inc     $43
        and     L7444
        .byte   $44
        adc     $44,x
        sta     $C344,x
        .byte   $44
        inc     $44
        ora     $3445
        eor     $35
        eor     $4C
        eor     $5D
        eor     $6F
        eor     $C5
        eor     $1B
        lsr     $3B
        lsr     $5B
        lsr     $65
        lsr     $B4
        lsr     $12
        .byte   $47
        .byte   $13
        .byte   $47
        lsr     $A947,x
        .byte   $47
        .byte   $DB
        .byte   $47
        rol     $48
        bit     L7448
        pha
        .byte   $B2
        pha
        inx
        pha
        and     L5949
        eor     #$71
        eor     #$9C
        eor     #$D0
        eor     #$EC
        eor     #$ED
        eor     #$12
        lsr     a
        .byte   $37
        lsr     a
        .byte   $4B
        lsr     a
        .byte   $5F
        lsr     a
        bcs     L410C
        cmp     ($4A),y
        .byte   $F2
        lsr     a
        .byte   $13
        .byte   $4B
        .byte   $34
        .byte   $4B
        eor     $4B,x
        .byte   $74
        .byte   $4B
        lda     $4B
        dec     $4B,x
        .byte   $F7
        .byte   $4B
        clc
        jmp     L4C1F

        rol     $4C
        .byte   $5F
        .byte   $4C
        tya
L40DD:  jmp     L4CCD

        .byte   $D7
        jmp     L4D19

        .byte   $5B
        eor     L4D89
        .byte   $B7
        eor     L4F53
        lda     #$4F
        .byte   $FF
        .byte   $4F
        .byte   $FF
        .byte   $4F
        .byte   $FF
        .byte   $4F
        .byte   $FF
        .byte   $4F
        brk
        bvc     L4109
        bvc     L411B
        bvc     L413B
        eor     ($00),y
        brk
        sty     $14,x
        brk
        jsr     L00FF
        stx     $1D
        .byte   $E0
L4109:  .byte   $53
L410A:  .byte   $43
        .byte   $4F
L410C:  .byte   $52
        eor     $20
        .byte   $FF
        asl     $1E
        cpx     #$4C
        eor     #$4E
        eor     $53
        jsr     L82FF
L411B:  bpl     L40DD
        lsr     L5845
L4120:  .byte   $54
        .byte   $FF
        brk
        ldx     $1D,y
        beq     L417A
        .byte   $43
        .byte   $4F
        .byte   $52
        eor     $20
        .byte   $FF
        rol     $1E,x
        beq     L417D
        eor     #$4E
        eor     $53
        jsr     LCCFF
        bpl     L410A
        .byte   $4E
L413B:  eor     $58
        .byte   $54
        .byte   $FF
        brk
        ldy     #$16
        bcs     L4164
        .byte   $20
L4145:  .byte   $20
        .byte   $20
L4147:  .byte   $20
L4148:  jsr     L2020
        .byte   $20
L414C:  jsr     L20FF
        .byte   $17
L4150:  bcs     L4172
        .byte   $20
        .byte   $20
L4154:  jsr     L2020
        jsr     L2020
        jsr     LA0FF
        .byte   $17
        bcs     L4180
        jsr     L2020
        .byte   $20
L4164:  jsr     L2020
        jsr     LFF20
        jsr     LB018
        jsr     L2020
        .byte   $20
        .byte   $20
L4172:  jsr     L2020
        jsr     LFF20
        ldy     #$18
L417A:  bcs     L419C
        .byte   $20
L417D:  jsr     L2020
L4180:  jsr     L2020
        jsr     LFF20
        jsr     LB019
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     LA0FF
        ora     $20B0,y
        jsr     L2020
        .byte   $20
L419C:  jsr     L2020
        jsr     LFF20
        brk
        ldx     #$16
        bcs     L41EA
        .byte   $4F
        eor     L4C50
        eor     $54
        eor     L00FF
        ldx     #$17
        bcs     L41E5
        bmi     L41D5
        jmp     L4E49

        eor     $53
        .byte   $FF
        ldx     #$18
        bcs     L4213
        .byte   $4F
        jsr     L4F47
        jsr     L4F54
        .byte   $FF
        ldy     #$19
        bcs     L4219
        eor     $58
        .byte   $54
        jsr     L4F52
        eor     $4E,x
        .byte   $44
        .byte   $FF
L41D5:  brk
        ldx     #$16
        bcs     L421C
        .byte   $4F
        lsr     L5355
        jsr     L4F46
        .byte   $52
        .byte   $FF
        bit     $17
L41E5:  bcs     L4207
        jmp     L574F

L41EA:  .byte   $FF
        ldy     $17
        bcs     L423F
        eor     $5A,x
        .byte   $5A
        jmp     LFF45

        brk
        rol     L0018
        bcs     L4246
        eor     #$4E
        eor     $53
        .byte   $FF
        rol     $19
        bcs     L424F
        eor     $46
        .byte   $54
        .byte   $FF
L4207:  brk
        ldy     #$16
        bcs     L4250
        eor     #$46
        lsr     $49
        .byte   $43
        eor     $4C,x
L4213:  .byte   $54
        eor     LA0FF,y
        .byte   $17
        .byte   $B0
L4219:  eor     #$4E
        .byte   $43
L421C:  .byte   $52
        eor     $41
        .byte   $53
L4220:  eor     #$4E
        .byte   $47
        .byte   $FF
        jsr     LB019
        .byte   $47
        .byte   $4F
        .byte   $4F
        .byte   $44
        jsr     L554C
        .byte   $43
        .byte   $4B
        .byte   $FF
        brk
        jsr     LB017
        jsr     L4F4E
        .byte   $57
        jsr     L5254
        eor     L20FF,y
L423F:  clc
        bcs     L4262
        jsr     L5420
        pha
L4246:  eor     #$53
        .byte   $FF
        jsr     LB019
        jsr     L5220
L424F:  .byte   $4F
L4250:  eor     $4E,x
        .byte   $44
        .byte   $FF
        brk
        dey
        .byte   $12
        bcs     L427E
        rol     $26
        rol     $26
        rol     $26
        rol     $26
        .byte   $27
L4262:  .byte   $FF
        php
        .byte   $13
        bcs     L428F
        bvc     L42BB
        eor     $50
        eor     ($52,x)
        eor     $20
        and     #$FF
        dey
        .byte   $13
        bcs     L429D
        jsr     L4620
        .byte   $4F
        .byte   $52
        jsr     L2020
        .byte   $29
L427E:  .byte   $FF
        php
        .byte   $14
        bcs     L42AB
        jsr     L4F42
        lsr     L5355
        jsr     L2920
        .byte   $FF
        dey
        .byte   $14
L428F:  bcs     L42B9
        jsr     L4F52
        eor     $4E,x
        .byte   $44
        jsr     L2920
        .byte   $FF
        php
        .byte   $15
L429D:  bcs     L42C9
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        bit     a:L00FF
        clv
L42AB:  .byte   $12
        bcs     L42D3
        rol     $26
L42B0:  rol     $26
        rol     $26
        rol     $26
        .byte   $27
        .byte   $FF
        sec
L42B9:  .byte   $13
        .byte   $B0
L42BB:  plp
        bvc     L4310
        eor     $50
        eor     ($52,x)
        eor     $20
        and     #$FF
        clv
        .byte   $13
        .byte   $B0
L42C9:  plp
        jsr     L4620
        .byte   $4F
        .byte   $52
        jsr     L2020
        .byte   $29
L42D3:  .byte   $FF
        sec
        .byte   $14
        bcs     L4300
        jsr     L4F42
        lsr     L5355
        jsr     L2920
        .byte   $FF
        clv
        .byte   $14
        bcs     L430E
        jsr     L4F52
        eor     $4E,x
        .byte   $44
        jsr     L2920
        .byte   $FF
        sec
        ora     $B0,x
        rol     a
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        bit     a:L00FF
        brk
L4300:  dey
        .byte   $12
        bcs     L4329
        rol     $26
        rol     $26
        rol     $26
        rol     $26
        .byte   $27
        .byte   $FF
L430E:  php
        .byte   $13
L4310:  bcs     L433A
        jsr     L2020
        jsr     L2020
        jsr     L2920
        .byte   $FF
        dey
        .byte   $13
        bcs     L4348
L4320:  jsr     L2020
        jsr     L2020
        jsr     L2920
L4329:  .byte   $FF
        php
        .byte   $14
        bcs     L4356
        jsr     L2020
        jsr     L2020
        jsr     L2920
        .byte   $FF
        dey
        .byte   $14
L433A:  bcs     L4364
        jsr     L2020
        .byte   $20
        .byte   $20
L4341:  jsr     L2020
        and     #$FF
        php
        .byte   $15
L4348:  .byte   $B0
L4349:  rol     a
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2C
L4353:  .byte   $FF
        brk
        clv
L4356:  .byte   $12
        bcs     L437E
        rol     $26
        rol     $26
        rol     $26
        rol     $26
        .byte   $27
        .byte   $FF
        sec
L4364:  .byte   $13
        bcs     L438F
        jsr     L2020
        jsr     L2020
        jsr     L2920
        .byte   $FF
        clv
        .byte   $13
        .byte   $B0
L4374:  plp
        jsr     L2020
        jsr     L2020
        jsr     L2920
L437E:  .byte   $FF
        sec
        .byte   $14
        bcs     L43AB
        jsr     L2020
        jsr     L2020
        jsr     L2920
        .byte   $FF
        clv
        .byte   $14
L438F:  bcs     L43B9
        jsr     L2020
        jsr     L2020
        jsr     L2920
        .byte   $FF
        sec
        ora     $B0,x
        rol     a
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        bit     a:L00FF
        brk
L43AB:  jsr     LB017
        jsr     L5420
        .byte   $52
        eor     L5420,y
        .byte   $4F
        .byte   $FF
        ldy     #$17
L43B9:  bcs     L43DB
        jsr     L5720
        .byte   $4F
        .byte   $52
        .byte   $4B
        .byte   $FF
        jsr     LB018
        jsr     L4120
        .byte   $52
        .byte   $4F
        eor     $4E,x
        .byte   $44
        .byte   $FF
        ldy     #$18
        bcs     L43F2
        jsr     L4854
        eor     $53
        eor     L00FF
        .byte   $20
        .byte   $19
L43DB:  bcs     L43FD
        jsr     L5242
        eor     #$43
        .byte   $4B
        .byte   $53
        .byte   $FF
        brk
        dey
        .byte   $12
        bcs     L440F
        rol     $26
        rol     $26
        rol     $26
        rol     $26
L43F2:  .byte   $27
        .byte   $FF
        php
        .byte   $13
        bcs     L4420
        jsr     L4E45
        .byte   $44
        .byte   $20
L43FD:  .byte   $4F
        lsr     $20
L4400:  and     #$FF
        dey
        .byte   $13
        bcs     L442E
        jsr     L4F42
        lsr     L5355
        jsr     L2920
L440F:  .byte   $FF
        php
        .byte   $14
        bcs     L443C
        jsr     L4F52
        eor     $4E,x
        .byte   $44
        jsr     L2920
        .byte   $FF
        dey
        .byte   $14
L4420:  bcs     L444C
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        bit     a:L00FF
        clv
L442E:  .byte   $12
        bcs     L4456
        rol     $26
        rol     $26
        rol     $26
        rol     $26
        .byte   $27
        .byte   $FF
        sec
L443C:  .byte   $13
        bcs     L4467
        jsr     L4E45
        .byte   $44
        .byte   $20
        .byte   $4F
L4445:  lsr     $20
        and     #$FF
        clv
        .byte   $13
        .byte   $B0
L444C:  plp
        jsr     L4F42
        lsr     L5355
        jsr     L2920
L4456:  .byte   $FF
        sec
        .byte   $14
        bcs     L4483
        jsr     L4F52
        eor     $4E,x
        .byte   $44
        jsr     L2920
        .byte   $FF
        clv
        .byte   $14
L4467:  bcs     L4493
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        bit     a:L00FF
        brk
        ldy     #$16
        bcs     L44D0
        eor     ($54,x)
        .byte   $43
        pha
        jsr     L554F
        .byte   $54
        .byte   $FF
        .byte   $A6
L4483:  .byte   $17
        bcs     L44CC
        .byte   $4F
        .byte   $52
        .byte   $FF
        ldy     L0018
        bcs     L44CE
        .byte   $44
        .byte   $44
        eor     $44
        .byte   $FF
        .byte   $A4
L4493:  ora     L42B0,y
        .byte   $52
        eor     #$43
        .byte   $4B
        .byte   $53
        .byte   $FF
        brk
        jsr     LB017
        .byte   $42
        eor     $57
        eor     ($52,x)
        eor     $20
        .byte   $4F
        lsr     L00FF
        jsr     LB018
        eor     ($44,x)
        lsr     $41,x
        lsr     L4943
        lsr     $FF47
        jsr     LB019
        jsr     L4C20
        eor     #$4E
        eor     $53
        .byte   $FF
        brk
        jsr     LB017
        jsr     L4542
        .byte   $53
        .byte   $54
        .byte   $FF
L44CC:  .byte   $20
        clc
L44CE:  bcs     L44F0
L44D0:  bvc     L451E
        eor     ($59,x)
        eor     $52
        .byte   $53
        .byte   $FF
        jsr     LB019
        jsr     L4E49
        .byte   $49
L44DF:  .byte   $54
        eor     #$41
        jmp     LFF53

        brk
        jsr     LB017
        jsr     L554E
        eor     L4542
        .byte   $52
L44F0:  jsr     LFF32
        jsr     LB018
        jsr     L4C50
        eor     ($59,x)
        eor     $52
        .byte   $53
        .byte   $FF
        jsr     LB019
        jsr     L4E49
        eor     #$54
        eor     #$41
        jmp     LFF53

        brk
        jsr     LB017
        jsr     L554E
        eor     L4542
        .byte   $52
        jsr     LFF33
        jsr     LB018
        .byte   $20
L451E:  bvc     L456C
        eor     ($59,x)
L4522:  eor     $52
        .byte   $53
        .byte   $FF
        jsr     LB019
        jsr     L4E49
        eor     #$54
        eor     #$41
        jmp     LFF53

L4533:  brk
        brk
        ldy     #$17
        bcs     L4559
        jsr     L5920
        .byte   $4F
        eor     L00FF,x
        ldy     #$18
        .byte   $B0
L4542:  .byte   $20
L4543:  .byte   $20
L4544:  .byte   $44
        eor     #$44
L4547:  jsr     L5449
        .byte   $FF
L454B:  brk
L454C:  .byte   $82
L454D:  bpl     L44DF
        jsr     L5920
        .byte   $4F
        .byte   $55
L4554:  .byte   $20
L4555:  .byte   $44
        eor     #$44
        .byte   $20
L4559:  eor     #$54
        .byte   $FF
        brk
        ldx     $10,y
        bcc     L4581
        jsr     L5920
        .byte   $4F
        eor     $20,x
        .byte   $44
        eor     #$44
        .byte   $20
        .byte   $49
L456C:  .byte   $54
        .byte   $FF
        brk
        .byte   $02
        bpl     L4522
        and     $26
        rol     $26
        rol     $26
L4578:  rol     $26
        rol     $26
        rol     $26
        .byte   $27
        .byte   $FF
        .byte   $82
L4581:  bpl     L4533
        plp
        jsr     L4946
        .byte   $4E
        .byte   $49
L4589:  .byte   $53
        pha
        eor     #$4E
        .byte   $47
        jsr     LFF29
        .byte   $02
        ora     ($B0),y
        plp
        lsr     $49
        .byte   $52
        .byte   $53
        .byte   $54
        jsr     L4F42
        lsr     L5355
        and     #$FF
        .byte   $82
        ora     ($B0),y
        plp
        jsr     L4920
        .byte   $53
        jsr     L3032
        bmi     L45DF
        jsr     L2920
        .byte   $FF
        .byte   $02
        .byte   $12
        bcs     L45E1
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        bit     a:L00FF
        sec
        bpl     L4578
        and     $26
        rol     $26
        rol     $26
L45CE:  rol     $26
        rol     $26
        rol     $26
        .byte   $27
        .byte   $FF
        clv
        bpl     L4589
        plp
        jsr     L4946
        .byte   $4E
        .byte   $49
L45DF:  .byte   $53
        pha
L45E1:  eor     #$4E
        .byte   $47
        jsr     LFF29
        sec
        ora     ($B0),y
        plp
        lsr     $49
        .byte   $52
        .byte   $53
        .byte   $54
        jsr     L4F42
        lsr     L5355
        and     #$FF
        clv
        ora     ($B0),y
        plp
        jsr     L4920
        .byte   $53
        jsr     L3032
        bmi     L4635
        jsr     L2920
        .byte   $FF
        sec
        .byte   $12
        bcs     L4637
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
L4618:  bit     a:L00FF
        sty     $10
        bcc     L4661
        .byte   $4F
L4620:  lsr     L5355
        jsr     L4F46
        .byte   $52
        .byte   $FF
        asl     $11
        bcc     L464C
        jmp     L574F

        .byte   $FF
        stx     $11
        bcc     L4684
        .byte   $55
L4635:  .byte   $5A
        .byte   $5A
L4637:  jmp     LFF45

        brk
        tsx
        bpl     L45CE
        .byte   $42
        .byte   $4F
        lsr     L5355
        .byte   $20
        .byte   $46
L4645:  .byte   $4F
        .byte   $52
        .byte   $FF
        .byte   $3A
        ora     ($90),y
        .byte   $20
L464C:  jmp     L574F

L464F:  .byte   $FF
        tsx
        ora     ($90),y
        bvc     L46AA
        .byte   $5A
        .byte   $5A
        jmp     LFF45

        brk
        ldy     $9013,x
        .byte   $53
        .byte   $54
        .byte   $41
L4661:  .byte   $54
        .byte   $53
        .byte   $FF
        brk
        .byte   $14
        bpl     L4618
        and     $26
        rol     $26
        rol     $26
        rol     $26
        rol     $26
        rol     $26
        rol     $26
        rol     $26
        rol     $26
        rol     $26
        rol     $27
        .byte   $FF
        sty     $10,x
        bcs     L46AB
        .byte   $50
L4684:  .byte   $52
        eor     $53
        .byte   $53
        jsr     L2031
        bvc     L46D9
        eor     ($59,x)
        eor     $52
        jsr     L5453
        eor     ($52,x)
        .byte   $54
        and     #$FF
        .byte   $14
        ora     ($B0),y
        rol     a
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
L46AA:  .byte   $2B
L46AB:  .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        bit     a:L00FF
        bpl     L46C6
        bcs     L46DD
        rol     $26
        rol     $26
        rol     $26
        rol     $26
        rol     $26
        rol     $26
        rol     $26
L46C6:  rol     $26
        rol     $26
        rol     $26
        rol     $26
        rol     $26
        rol     $27
        .byte   $FF
        bcc     L46E5
        bcs     L46FF
        bvc     L472B
L46D9:  eor     $53
        .byte   $53
        .byte   $20
L46DD:  and     ($20),y
        .byte   $4F
        .byte   $52
        jsr     L2032
        .byte   $50
L46E5:  jmp     L5941

        eor     $52
        jsr     L5453
        eor     ($52,x)
        .byte   $54
        and     #$FF
        bpl     L4705
        bcs     L4720
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
L46FF:  .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
L4705:  .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        bit     a:L00FF
        brk
        .byte   $12
        .byte   $13
        bcc     L4778
        rts

        .byte   $FF
        stx     $13,y
        bcc     L477C
        .byte   $FF
        asl     $14,x
L4720:  bcc     L4780
        .byte   $FF
        asl     $9015
        bvc     L4763
        eor     $53
        .byte   $53
L472B:  .byte   $FF
        .byte   $0C
        asl     $90,x
        .byte   $42
        eor     $54,x
        .byte   $54
        .byte   $4F
        lsr     $10FF
        .byte   $17
        bcc     L478E
        .byte   $4F
        .byte   $FF
        .byte   $0C
        clc
        bcc     L477B
        .byte   $4F
        .byte   $54
        eor     ($54,x)
        eor     L00FF
        .byte   $0C
        ora     L5090,y
        eor     #$45
        .byte   $43
        eor     L00FF
        php
        .byte   $1A
        bcc     L478C
        bmi     L4775
        .byte   $44
        eor     $47
        .byte   $3B
        eor     $45
        .byte   $53
        .byte   $FF
        brk
        .byte   $92
        .byte   $13
        bcc     L47C3
        rts

L4763:  .byte   $FF
        asl     $14,x
        bcc     L47C7
        .byte   $FF
        stx     $14,y
        bcc     L47CB
        .byte   $FF
        asl     $9016
        .byte   $3B
        .byte   $4F
        .byte   $54
        .byte   $41
L4775:  .byte   $54
        eor     L00FF
L4778:  asl     $9017
L477B:  .byte   $50
L477C:  eor     #$45
        .byte   $43
        .byte   $45
L4780:  .byte   $FF
        bpl     L479B
        bcc     L47D9
        .byte   $4F
        .byte   $FF
        asl     $9019
        lsr     $49
L478C:  .byte   $54
        .byte   $FF
L478E:  asl     $901A
        pha
        eor     $52
        eor     $5B
        .byte   $5B
        .byte   $5C
        .byte   $FF
        txs
        .byte   $1A
L479B:  bcc     L47FA
        .byte   $FF
        .byte   $1A
        .byte   $1B
        bcc     L47FF
        .byte   $FF
        txs
        .byte   $1B
        bcc     L4804
        .byte   $FF
        brk
        .byte   $12
        .byte   $14
        bcc     L480E
        rts

        .byte   $FF
        stx     $14,y
        bcc     L4812
        .byte   $FF
        asl     $15,x
        bcc     L4816
        .byte   $FF
        .byte   $0C
        .byte   $17
        bcc     L47F8
        .byte   $4F
        .byte   $54
        eor     ($54,x)
        eor     L00FF
L47C3:  asl     $9018
        .byte   $4F
L47C7:  lsr     LFF45
        .byte   $0E
L47CB:  ora     L4D90,y
        .byte   $4F
        .byte   $3B
        eor     L00FF
        asl     $901A
        .byte   $54
        eor     #$4D
        .byte   $45
L47D9:  .byte   $FF
        brk
        asl     a
        .byte   $13
        bcc     L482D
        .byte   $4F
        .byte   $57
        jsr     L5355
        eor     L00FF
        asl     a
        .byte   $14
        bcc     L4834
        .byte   $4F
        eor     L5453,y
        eor     #$43
        .byte   $4B
        .byte   $FF
        asl     a
        ora     $90,x
        .byte   $54
        .byte   $4F
        .byte   $FF
L47F8:  asl     a
        clc
L47FA:  bcc     L4849
        .byte   $4F
        lsr     $45,x
L47FF:  .byte   $FF
        asl     a
        ora     L5090,y
L4804:  eor     #$45
        .byte   $43
        eor     L00FF
        asl     a
        .byte   $1A
        bcc     L4855
        .byte   $45
L480E:  .byte   $3B
        eor     $5B
        .byte   $5B
L4812:  .byte   $5B
        .byte   $5B
        .byte   $5C
        .byte   $FF
L4816:  txs
        .byte   $1A
        bcc     L4877
        .byte   $FF
        .byte   $1A
        .byte   $1B
        bcc     L487C
        .byte   $FF
L4820:  txs
        .byte   $1B
        bcc     L4881
        .byte   $FF
        brk
        .byte   $0C
        .byte   $13
        bcs     L484A
        .byte   $FF
        brk
        .byte   $0E
L482D:  .byte   $13
        bcc     L4880
        eor     $4C,x
        .byte   $4C
        .byte   $FF
L4834:  .byte   $0C
        .byte   $14
        bcc     L487C
        .byte   $4F
        .byte   $57
        lsr     L4F20
        lsr     L0AFF
        ora     $90,x
        lsr     a
L4843:  .byte   $4F
        eor     L5453,y
        eor     #$43
L4849:  .byte   $4B
L484A:  .byte   $FF
        .byte   $0C
        asl     $90,x
        .byte   $54
        .byte   $4F
        jsr     L3B44
        .byte   $4F
L4854:  .byte   $50
L4855:  .byte   $FF
        .byte   $0C
        .byte   $17
        bcc     L48AA
        eor     #$45
        .byte   $43
        eor     L00FF
        .byte   $1A
        .byte   $1A
        bcc     L48C0
        .byte   $FF
        txs
        .byte   $1A
        bcc     L48C5
        .byte   $FF
        .byte   $1A
        .byte   $1B
        bcc     L48CA
        .byte   $FF
        txs
        .byte   $1B
        bcc     L48CF
        .byte   $FF
        brk
        asl     $9013
L4877:  bvc     L48CE
        jmp     LFF4C

L487C:  .byte   $0C
        .byte   $14
        bcc     L48C4
L4880:  .byte   $4F
L4881:  .byte   $57
        lsr     L4F20
        lsr     L0AFF
        ora     $90,x
        lsr     a
        .byte   $4F
        eor     L5453,y
        eor     #$43
        .byte   $4B
        .byte   $FF
        .byte   $0C
        asl     $90,x
        .byte   $54
        .byte   $4F
        jsr     L3B44
        .byte   $4F
        .byte   $50
L489D:  .byte   $FF
        .byte   $0C
        .byte   $17
        bcc     L48F2
        eor     #$45
        .byte   $43
        eor     L00FF
        .byte   $1A
        .byte   $1B
        .byte   $90
L48AA:  eor     $9AFF,x
        .byte   $1B
        bcc     L490D
        .byte   $FF
        brk
        .byte   $0C
        .byte   $13
        bcc     L48FD
        .byte   $3B
        eor     $41
        .byte   $54
        .byte   $62
        .byte   $FF
        .byte   $0C
        .byte   $14
        bcc     L48E0
L48C0:  .byte   $4F
        lsr     L2045
L48C4:  .byte   $20
L48C5:  jsr     L0AFF
        ora     $90,x
L48CA:  jsr     L4C20
        .byte   $49
L48CE:  .byte   $4E
L48CF:  eor     $20
        jsr     L0CFF
        asl     $90,x
        lsr     $49
        jmp     L454C

        .byte   $44
        jsr     L0CFF
        .byte   $17
L48E0:  bcc     L4902
        jsr     L2020
        jsr     L00FF
        .byte   $0C
        .byte   $13
        bcc     L4932
        eor     #$4C
        jmp     L4445

        .byte   $FF
L48F2:  asl     $9014
        jmp     L4E49

        eor     L00FF
        php
        ora     $90,x
L48FD:  .byte   $44
        eor     #$53
        eor     ($50,x)
L4902:  bvc     L4949
        eor     ($3B,x)
        .byte   $53
        .byte   $FF
        .byte   $0C
        asl     $90,x
        .byte   $20
        .byte   $20
L490D:  eor     ($4E,x)
        .byte   $44
        jsr     L0EFF
        .byte   $17
        bcc     L4965
        .byte   $54
        pha
        eor     $3B
        .byte   $FF
        asl     $9018
        .byte   $4C
        .byte   $49
L4920:  lsr     L5345
        .byte   $FF
        asl     $9019
        .byte   $44
        .byte   $3B
        .byte   $4F
        .byte   $50
L492B:  .byte   $FF
        brk
        asl     $9013
        .byte   $59
        .byte   $4F
L4932:  eor     $3B,x
        .byte   $FF
        asl     $9014
        .byte   $47
        .byte   $4F
        eor     ($4C,x)
        .byte   $FF
        .byte   $0C
        ora     $90,x
        eor     #$53
        .byte   $20
L4943:  .byte   $54
        .byte   $4F
        .byte   $FF
L4946:  asl     $9016
L4949:  lsr     $49
        .byte   $4C
L494C:  jmp     L0CFF

        .byte   $17
        bcc     L499E
        eor     #$4E
L4954:  eor     $53
        .byte   $62
        .byte   $FF
        brk
        ldy     #$1B
        ldy     #$48
        eor     #$47
        pha
        jsr     L4353
        .byte   $4F
        .byte   $52
L4965:  eor     L00FF
        jsr     LA01D
        .byte   $52
        .byte   $4F
        eor     $4E,x
        .byte   $44
        .byte   $FF
        brk
        jsr     LB017
        jsr     L2020
        pha
        .byte   $4F
        .byte   $57
        jsr     L2020
        jsr     L20FF
        clc
        bcs     L49A3
        jsr     L5420
        .byte   $4F
        jsr     L2020
        jsr     LFF20
        jsr     LB019
        jsr     L2020
        bvc     L49E1
        eor     ($59,x)
        jsr     L2020
        .byte   $FF
        brk
        .byte   $0E
        .byte   $13
L499E:  bcc     L49F0
        eor     $4C,x
        .byte   $4C
L49A3:  .byte   $FF
        .byte   $0C
        .byte   $14
        .byte   $90
L49A7:  .byte   $44
        .byte   $4F
        .byte   $57
        lsr     L4F20
        lsr     L0AFF
        ora     $90,x
        lsr     a
        .byte   $4F
        eor     L5453,y
        eor     #$43
        .byte   $4B
        .byte   $FF
        .byte   $0C
        asl     $90,x
        .byte   $54
        .byte   $4F
        jsr     L3B44
        .byte   $4F
        .byte   $50
L49C5:  .byte   $FF
        .byte   $0C
        .byte   $17
        bcc     L4A1A
        eor     #$45
        .byte   $43
        eor     L00FF
        brk
        stx     $1D
        cpx     #$53
        .byte   $43
        .byte   $4F
        .byte   $52
        eor     $20
        .byte   $FF
        asl     $1E
        cpx     #$4C
        eor     #$4E
        .byte   $45
L49E1:  .byte   $53
        jsr     L82FF
        bpl     L49A7
        lsr     L5845
        .byte   $54
        .byte   $FF
L49EC:  brk
        sty     $9014
L49F0:  eor     #$4E
        .byte   $53
        eor     $52
        .byte   $54
        .byte   $FF
        stx     $9015
        .byte   $43
        .byte   $4F
        eor     #$4E
        .byte   $FF
        bcc     L4A17
        bcc     L4A57
        .byte   $4F
        .byte   $FF
        txa
        .byte   $17
        bcc     L4A4C
        .byte   $4F
        lsr     L4954
        lsr     L4555
        .byte   $FF
        brk
        ldy     $9014,x
        eor     #$4E
L4A17:  .byte   $53
        eor     $52
L4A1A:  .byte   $54
        .byte   $FF
        ldx     $9015,y
        .byte   $43
L4A20:  .byte   $4F
        eor     #$4E
        .byte   $FF
        cpy     #$16
        bcc     L4A7C
        .byte   $4F
        .byte   $FF
        tsx
        .byte   $17
        bcc     L4A71
        .byte   $4F
        lsr     L4954
        lsr     L4555
        .byte   $FF
        brk
        sty     $9014
        bvc     L4A8E
        eor     $53
        .byte   $53
        jsr     L8CFF
        ora     $90,x
        .byte   $53
        .byte   $54
        eor     ($52,x)
        .byte   $54
        .byte   $FF
        brk
        .byte   $BC
L4A4C:  .byte   $14
        bcc     L4A9F
        .byte   $52
        eor     $53
        .byte   $53
        jsr     LBCFF
        .byte   $15
L4A57:  bcc     L4AAC
        .byte   $54
        eor     ($52,x)
        .byte   $54
        .byte   $FF
        brk
        stx     $1D
        cpx     #$52
        .byte   $4F
        eor     $4E,x
        .byte   $44
        jsr     L3120
        .byte   $FF
        asl     $1E
        cpx     #$4E
        .byte   $4F
        .byte   $20
L4A71:  .byte   $42
        .byte   $4F
        lsr     L5355
        .byte   $FF
        ldx     #$1D
        cpx     #$52
        .byte   $4F
L4A7C:  eor     $4E,x
        .byte   $44
        jsr     L3420
        .byte   $FF
        asl     $E01E,x
        .byte   $32
        bmi     L4AB9
        bmi     L4ABB
        jsr     L4220
L4A8E:  .byte   $4F
        lsr     L5355
        .byte   $FF
        ldx     $E01D,y
        .byte   $52
        .byte   $4F
        eor     $4E,x
        .byte   $44
        jsr     L3720
        .byte   $FF
L4A9F:  .byte   $3A
        asl     $34E0,x
        bmi     L4AD5
        bmi     L4AD7
        jsr     L4220
        .byte   $4F
        .byte   $4E
L4AAC:  eor     $53,x
        .byte   $FF
        brk
        stx     $1D
        cpx     #$20
        jsr     L4920
        .byte   $4E
        .byte   $53
L4AB9:  eor     $52
L4ABB:  .byte   $54
        jsr     L2020
        .byte   $FF
        asl     $1E
        cpx     #$20
        jsr     L2020
        .byte   $43
        .byte   $4F
        eor     #$4E
        jsr     L2020
        jsr     L00FF
        ldx     $1D,y
        beq     L4AF5
L4AD5:  .byte   $20
        .byte   $20
L4AD7:  eor     #$4E
        .byte   $53
        eor     $52
        .byte   $54
        jsr     L2020
        .byte   $FF
        rol     $1E,x
        beq     L4B05
        jsr     L2020
        .byte   $43
        .byte   $4F
        eor     #$4E
        jsr     L2020
        jsr     L00FF
        stx     $1D
        .byte   $E0
L4AF5:  jsr     L4A20
        .byte   $4F
        eor     #$4E
        jsr     L4E49
        jsr     L2020
        .byte   $FF
        asl     $1E
        .byte   $E0
L4B05:  jsr     L4120
        lsr     L2059
        .byte   $54
        eor     #$4D
        eor     $20
        jsr     L00FF
        ldx     $1D,y
        beq     L4B37
        jsr     L4F4A
        eor     #$4E
        jsr     L4E49
        jsr     L2020
        .byte   $FF
        rol     $1E,x
        beq     L4B47
L4B27:  jsr     L4E41
        eor     L5420,y
        eor     #$4D
        eor     $20
        .byte   $20
        .byte   $FF
L4B33:  brk
        stx     $1D
        .byte   $E0
L4B37:  jsr     L2020
        bvc     L4B8E
        eor     $53
        .byte   $53
        jsr     L2020
        jsr     L06FF
        .byte   $1E
        .byte   $E0
L4B47:  jsr     L2020
        .byte   $53
        .byte   $54
        eor     ($52,x)
        .byte   $54
        jsr     L2020
        jsr     L00FF
        ldx     $1D,y
        .byte   $F0
L4B58:  jsr     L2020
        bvc     L4BAF
        eor     $53
        .byte   $53
        jsr     L2020
        .byte   $FF
L4B64:  rol     $1E,x
        beq     L4B88
        jsr     L5320
        .byte   $54
        eor     ($52,x)
        .byte   $54
        jsr     L2020
        .byte   $FF
        brk
        php
        bpl     L4B27
        and     $26
L4B79:  rol     $26
        rol     $26
        rol     $27
        .byte   $FF
        dey
        bpl     L4B33
        plp
        jsr     L4147
        .byte   $4D
L4B88:  eor     $20
        and     #$FF
        php
        .byte   $11
L4B8E:  bcs     L4BB8
        jsr     L564F
        eor     $52
        jsr     LFF29
        dey
        ora     ($B0),y
        rol     a
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        bit     a:L00FF
        sec
        bpl     L4B58
        and     $26
        rol     $26
        rol     $26
        .byte   $26
L4BAF:  .byte   $27
        .byte   $FF
        clv
        bpl     L4B64
        plp
        jsr     L4147
L4BB8:  eor     L2045
        and     #$FF
        sec
        ora     ($B0),y
        plp
        jsr     L564F
        eor     $52
        jsr     LFF29
        clv
        ora     ($B0),y
        rol     a
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        bit     a:L00FF
        stx     $1D
        cpx     #$20
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     LFF20
        asl     $1E
        cpx     #$20
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     LFF20
        brk
        ldx     $1D,y
        beq     L4C1B
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     LFF20
        rol     $1E,x
        beq     L4C2B
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     LFF20
        brk
        .byte   $22
        .byte   $17
        .byte   $B0
L4C1B:  jsr     LFF20
        brk
L4C1F:  .byte   $2E
L4C20:  .byte   $17
        bcs     L4C43
        jsr     L00FF
        dey
        .byte   $12
        bcs     L4C4F
        .byte   $26
L4C2B:  rol     $26
        rol     $26
        rol     $26
        rol     $27
        .byte   $FF
        php
        .byte   $13
        bcs     L4C60
        jsr     L4C50
        eor     $41
        .byte   $53
        eor     $20
        and     #$FF
        dey
L4C43:  .byte   $13
        .byte   $B0
L4C45:  plp
        jsr     L5720
        eor     ($49,x)
        .byte   $54
        jsr     L2920
L4C4F:  .byte   $FF
L4C50:  php
        .byte   $14
        bcs     L4C7E
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        bit     a:L00FF
        clv
L4C60:  .byte   $12
        bcs     L4C88
        rol     $26
        rol     $26
        rol     $26
        rol     $26
        .byte   $27
        .byte   $FF
        sec
L4C6E:  .byte   $13
        bcs     L4C99
        jsr     L4C50
        eor     $41
        .byte   $53
        eor     $20
        and     #$FF
        clv
        .byte   $13
        .byte   $B0
L4C7E:  plp
        jsr     L5720
        eor     ($49,x)
        .byte   $54
        jsr     L2920
L4C88:  .byte   $FF
        sec
        .byte   $14
        bcs     L4CB7
        .byte   $2B
        .byte   $2B
        .byte   $2B
L4C90:  .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        .byte   $2B
        bit     a:L00FF
L4C98:  php
L4C99:  .byte   $13
        bcc     L4CEE
        .byte   $4F
        .byte   $54
        eor     ($54,x)
        eor     $20
        eor     ($4E,x)
        .byte   $44
        .byte   $FF
        php
        .byte   $14
        bcc     L4CCA
        jsr     L4C50
        eor     ($43,x)
        eor     L00FF
        php
        ora     $90,x
        bvc     L4CFF
        .byte   $45
L4CB7:  .byte   $43
        eor     $53
        jsr     L4F54
        .byte   $FF
        php
        asl     $90,x
        lsr     $49
        jmp     L204C

        jmp     L4E49

        .byte   $45
L4CCA:  .byte   $53
        .byte   $FF
        brk
L4CCD:  ldx     #$1D
        cpx     #$52
        .byte   $4F
        eor     $4E,x
        .byte   $44
        .byte   $FF
        brk
        dey
        .byte   $12
        bcc     L4CFB
        .byte   $52
        eor     $4D
        eor     $4D
        .byte   $42
        eor     $52
        .byte   $FF
        php
        .byte   $13
        bcc     L4D41
        .byte   $4F
        eor     $52,x
        jsr     L4F47
L4CEE:  eor     ($4C,x)
        .byte   $FF
        dey
        .byte   $13
        bcc     L4D3E
        .byte   $53
        jsr     L4F54
        .byte   $20
        .byte   $46
L4CFB:  eor     #$4C
        .byte   $4C
        .byte   $FF
L4CFF:  php
L4D00:  .byte   $14
        bcc     L4D4B
        .byte   $4F
        .byte   $52
        eor     #$5A
        .byte   $4F
        lsr     L4154
        jmp     L88FF

        .byte   $14
        bcc     L4D31
        jsr     L494C
        lsr     L5345
        .byte   $FF
        brk
L4D19:  iny
        .byte   $12
        bcc     L4D3D
        .byte   $52
        eor     $4D
L4D20:  eor     $4D
        .byte   $42
        eor     $52
        .byte   $FF
        sec
        .byte   $13
        bcc     L4D83
        .byte   $4F
        eor     $52,x
        jsr     L4F47
        .byte   $41
L4D31:  jmp     LC8FF

        .byte   $13
        bcc     L4D80
        .byte   $53
        jsr     L4F54
        .byte   $20
        .byte   $46
L4D3D:  .byte   $49
L4D3E:  jmp     LFF4C

L4D41:  sec
        .byte   $14
        bcc     L4D8D
        .byte   $4F
        .byte   $52
        eor     #$5A
        .byte   $4F
        .byte   $4E
L4D4B:  .byte   $54
        eor     ($4C,x)
        .byte   $FF
        iny
        .byte   $14
        bcc     L4D73
        jsr     L494C
        lsr     L5345
        .byte   $FF
        brk
        .byte   $0C
        .byte   $13
        bcc     L4DA6
        .byte   $52
        eor     $41
        .byte   $54
        .byte   $FF
        sty     $9013
        .byte   $53
        .byte   $43
        .byte   $4F
        .byte   $52
        eor     $62
        .byte   $FF
        dey
        .byte   $14
        bcc     L4DB7
        .byte   $4E
L4D73:  .byte   $54
        eor     $52
        jsr     L4F59
        eor     $52,x
        .byte   $FF
        asl     a
        ora     $90,x
        .byte   $49
L4D80:  lsr     L5449
L4D83:  eor     #$41
        jmp     LFF53

        brk
L4D89:  .byte   $3C
        .byte   $13
        bcc     L4DD4
L4D8D:  .byte   $52
        eor     $41
L4D90:  .byte   $54
        .byte   $FF
        ldy     $9013,x
        .byte   $53
        .byte   $43
        .byte   $4F
        .byte   $52
        eor     $62
        .byte   $FF
        clv
        .byte   $14
        bcc     L4DE5
        lsr     L4554
        .byte   $52
        .byte   $20
        .byte   $59
L4DA6:  .byte   $4F
        eor     $52,x
        .byte   $FF
        .byte   $3A
        ora     $90,x
        eor     #$4E
        eor     #$54
        eor     #$41
        jmp     LFF53

        brk
L4DB7:  php
        .byte   $13
        bcc     L4E0B
        .byte   $52
        .byte   $4F
        lsr     a
        eor     $43
        .byte   $54
        jsr     L454C
        eor     ($44,x)
        eor     $52
        .byte   $3A
        jsr     L454B
        jmp     L594C

        jsr     L5554
        .byte   $52
        .byte   $4E
L4DD4:  eor     $52
        .byte   $FF
        php
        .byte   $14
        bcc     L4E2B
        .byte   $52
        .byte   $4F
        .byte   $47
        .byte   $52
        eor     ($4D,x)
        eor     L5245
        .byte   $53
L4DE5:  .byte   $3A
        jsr     L4F4E
        .byte   $52
        eor     L4120
        lsr     $45,x
        jmp     L414C

        .byte   $52
        .byte   $FF
        sty     $14,x
        bcc     L4E43
        eor     $4C
        jmp     L2059

        .byte   $54
        eor     $52,x
        lsr     L5245
        bit     $20
        eor     $44
        jsr     L4F4C
        .byte   $47
L4E0B:  .byte   $47
        .byte   $FF
        dey
        ora     $90,x
        lsr     $49,x
        .byte   $44
        eor     $4F
        jsr     L5247
        eor     ($50,x)
        pha
        eor     #$43
        .byte   $53
        .byte   $3A
        jsr     L524B
        eor     #$53
        jsr     L4F4D
        .byte   $53
        eor     $52
        .byte   $FF
L4E2B:  dey
        asl     $90,x
        eor     $4E
        .byte   $47
        eor     #$4E
        eor     $45
        .byte   $52
        .byte   $3A
        jsr     L4F44
        eor     $47,x
        jsr     L4E53
        .byte   $59
        .byte   $44
L4E41:  eor     $52
L4E43:  .byte   $FF
        dey
L4E45:  .byte   $17
        bcc     L4E9C
        .byte   $45
L4E49:  .byte   $43
        pha
        .byte   $4E
        .byte   $49
L4E4D:  .byte   $43
        eor     #$41
        lsr     $203A
L4E53:  .byte   $47
        jmp     L4E45

        lsr     L4D20
        .byte   $43
        lsr     L4D41
        eor     ($52,x)
        eor     (L00FF,x)
        dey
        clc
        bcc     L4EA7
        eor     $44,x
        eor     #$4F
        .byte   $3A
        jsr     L5242
        eor     ($44,x)
        jsr     L5546
        jmp     L454C

        .byte   $52
        .byte   $FF
        dey
        ora     L5390,y
        bvc     L4EC3
        .byte   $43
        .byte   $49
L4E80:  eor     ($4C,x)
        jsr     L4854
        eor     ($4E,x)
        .byte   $4B
        .byte   $53
        jsr     L4F54
        jsr     L4F4A
        pha
        lsr     L5220
        eor     ($59,x)
        bit     L00FF
        php
        .byte   $1A
        bcc     L4EE5
        .byte   $45
L4E9C:  .byte   $53
        .byte   $53
        jsr     L454D
        jmp     L4843

        .byte   $4F
        .byte   $52
        .byte   $24
L4EA7:  jsr     L2052
        .byte   $44
        eor     ($57,x)
        eor     $20
        eor     ($4E,x)
        .byte   $44
        jsr     L594C
        jmp     L2045

        .byte   $3B
        eor     ($49,x)
        lsr     LFF53
        php
        .byte   $1B
        bcc     L4F11
        .byte   $52
L4EC3:  eor     #$47
        eor     #$4E
        eor     ($4C,x)
        jsr     L4F43
        lsr     L4543
        bvc     L4F25
        jsr     L4E41
        .byte   $44
        jsr     L4544
        .byte   $53
        eor     #$47
        lsr     $FF3A
        dey
        .byte   $1B
        bcc     L4F23
        jmp     L5845

L4EE5:  eor     $59
        jsr     L4150
        .byte   $5A
        pha
        eor     #$54
        lsr     L564F
        bit     $20
        lsr     $41,x
        .byte   $44
        .byte   $49
L4EF7:  eor     L4720
        eor     $3B
        eor     ($53,x)
        eor     #$4D
L4F00:  .byte   $4F
        lsr     L00FF,x
        dey
        .byte   $1C
        .byte   $90
L4F06:  rti

        and     ($39),y
        sec
        .byte   $37
        jsr     L4341
        eor     ($44,x)
        .byte   $45
L4F11:  eor     L5359
        .byte   $4F
        lsr     $54
        and     L4C45
        .byte   $4F
        .byte   $3B
        .byte   $47
        .byte   $FF
        php
        .byte   $1D
L4F20:  bcc     L4F62
        .byte   $31
L4F23:  .byte   $39
        sec
L4F25:  sec
        jsr     L5441
        eor     ($3B,x)
        eor     #$20
        .byte   $47
        eor     ($4D,x)
        eor     $53
        .byte   $FF
        dey
        ora     L4C90,x
        eor     #$43
        eor     $4E
        .byte   $53
        eor     $44
        jsr     L5942
        .byte   $20
L4F42:  .byte   $4D
L4F43:  .byte   $49
L4F44:  .byte   $3B
        .byte   $3B
L4F46:  .byte   $4F
L4F47:  .byte   $3B
        .byte   $53
        .byte   $4F
L4F4A:  lsr     $54
L4F4C:  .byte   $20
L4F4D:  .byte   $4C
L4F4E:  .byte   $54
        .byte   $44
        .byte   $2E
        .byte   $FF
L4F52:  brk
L4F53:  .byte   $02
L4F54:  bpl     L4F06
        jsr     L2020
L4F59:  jsr     L2020
L4F5C:  jsr     L2020
        jsr     L2020
L4F62:  jsr     L82FF
        bpl     L4EF7
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     L02FF
        ora     ($90),y
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     L82FF
        ora     ($90),y
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     L02FF
        .byte   $12
        bcs     L4FBB
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     L2020
        .byte   $FF
        brk
        sec
        bpl     L4F5C
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     LB8FF
L4FBB:  bpl     L4F4D
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     L38FF
        ora     ($90),y
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     LB8FF
        ora     ($90),y
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     L38FF
        .byte   $12
        bcs     L5011
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     L2020
        .byte   $FF
        brk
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
L5011:  .byte   $1B
        ldy     #$20
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     L00FF
L5020:  stx     $10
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
        and     L4C50
        eor     $FF3B,y
        .byte   $82
        .byte   $12
        bcs     L507E
        jsr     L4145
        .byte   $53
        eor     L02FF,y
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
L507E:  and     L4E43
        .byte   $FF
        .byte   $82
        .byte   $14
        bcs     L50B6
L5086:  bvc     L50A8
L5088:  eor     L4E49
        .byte   $FF
        .byte   $02
        ora     $B0,x
        .byte   $31
L5090:  bvc     L50B2
L5092:  eor     L4E49
        .byte   $FF
        .byte   $82
        ora     $B0,x
        .byte   $32
        bvc     L50BC
        eor     L4E49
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
        .byte   $B0
L50B2:  bmi     L50CC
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
L50CC:  bit     $14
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
        bit     $16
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
        sty     LB018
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
L5156:  stx     LB019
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
        ora     (L0080,x)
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
        ora     (L0080,x)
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
        ora     (L0080,x)
        .byte   $C7
        .byte   $52
        sta     ($07,x)
        .byte   $80
        .byte   $CF
        .byte   $02
        ora     (L0080,x)
        brk
        brk
        .byte   $7F
        asl     a:$08
        .byte   $80
        cmp     ($02),y
        ora     (L0080,x)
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
        sbc     L0381,x
        .byte   $80
        .byte   $EB
        .byte   $02
        ora     ($01,x)
        .byte   $80
L5220:  brk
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
        ora     (L0080,x)
        .byte   $F4
        .byte   $52
        .byte   $81
L5242:  .byte   $03
        .byte   $FD
        .byte   $81
L5245:  .byte   $03
        .byte   $80
L5247:  sed
        .byte   $02
        ora     (L0080,x)
L524B:  beq     L52BF
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        .byte   $FA
L5254:  .byte   $72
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
        sbc     L0381,x
        .byte   $80
        sed
        .byte   $02
        ora     (L0080,x)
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
        ora     (L0080,x)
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
        ora     (L0080,x)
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
        ora     (L0080,x)
        .byte   $1C
        .byte   $53
        sta     ($03,x)
        sbc     L0381,x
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
L5320:  .byte   $13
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
        ora     L7F00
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
L5345:  .byte   $23
        .byte   $23
        ora     ($01,x)
L5349:  .byte   $80
        .byte   $2B
        .byte   $13
        ora     ($01,x)
        .byte   $80
        beq     L53B3
        .byte   $80
        brk
L5353:  brk
        .byte   $7F
L5355:  ora     #$80
        sbc     ($62),y
L5359:  .byte   $80
        plp
        .byte   $03
        .byte   $80
        ora     L7F00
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
        ora     (L0080,x)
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
        ora     L7F00
        ora     #$80
        and     #$03
        .byte   $80
L5390:  and     ($73),y
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        .byte   $33
        .byte   $73
        .byte   $80
        rol     L0123
        ora     (L0080,x)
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
L53B3:  ora     L7F00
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
        ora     L7F00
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
        ora     (L0080,x)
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
        ora     L7F00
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
        .byte   $01
L5420:  .byte   $80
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
L5434:  ora     L7F00
        ora     #$80
        and     #$03
        .byte   $80
        lsr     $73
        .byte   $80
        brk
        brk
L5441:  .byte   $7F
        ora     #$80
        pha
        .byte   $73
        .byte   $80
        .byte   $43
        .byte   $23
L5449:  ora     ($01,x)
        .byte   $80
        eor     #$13
        ora     ($01,x)
        .byte   $80
        beq     L54B5
L5453:  .byte   $80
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
        ora     L7F00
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

        ora     (L0080,x)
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

        ora     (L0080,x)
        lsr     L0113,x
        ora     (L0080,x)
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
        ora     (L0080,x)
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
L54FC:  ora     (L0080,x)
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
        ora     (L0080,x)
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
L5546:  .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
L554C:  .byte   $7E
        .byte   $73
L554E:  .byte   $80
L554F:  adc     L0123,y
        ora     (L0080,x)
L5554:  .byte   $0B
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
        ora     (L0080,x)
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
        ora     (L0080,x)
        sty     $43
        .byte   $80
        sta     $EA03
        .byte   $80
        stx     $8033
        .byte   $8F
        .byte   $13
        .byte   $80
        ora     L7F10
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
        ora     L7F10
        .byte   $0B
        .byte   $80
L55BE:  .byte   $8F
        .byte   $13
        .byte   $80
        .byte   $8E
        .byte   $43
L55C3:  .byte   $80
        sta     ($03),y
        inc     L0080
        .byte   $92
        .byte   $33
        .byte   $80
        .byte   $8F
        .byte   $13
        .byte   $80
        ora     L7F10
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
        ora     L7F10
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
        ora     (L0080,x)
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
L564F:  .byte   $7F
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
        ora     L0080
        brk
        brk
        .byte   $7F
        ora     L0080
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
        ora     L0080
        nop
L56BD:  .byte   $03
        ora     (L0080,x)
        txs
        .byte   $03
        ora     ($01,x)
        bvc     L5647
        .byte   $03
        ldx     L0101
        .byte   $51
L56CB:  sta     ($0D,x)
        .byte   $80
        brk
        brk
        brk
        .byte   $80
        inc     $8103,x
        asl     L0080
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
        ora     L0080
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
        ora     (L0080,x)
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
L5720:  .byte   $7F
        eor     L0080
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
L574F:  .byte   $80
        brk
        bvc     L57D2
        ora     L0080,x
        brk
        brk
        .byte   $7F
        ora     L0080,x
        .byte   $B3
        .byte   $02
        ora     (L0080,x)
        brk
        brk
        .byte   $7F
        .byte   $0B
        .byte   $80
        .byte   $B3
        .byte   $02
        ora     (L0080,x)
        brk
        brk
        .byte   $7F
        ora     (L0080),y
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
        ora     (L0080,x)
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
        ora     (L0080,x)
        .byte   $E3
        .byte   $02
L57DF:  .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
        inc     $8002
        bvs     L57EE
        ora     (L0080,x)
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
L5845:  .byte   $FF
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
        ora     (L0080,x)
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
        .byte   $F9
        .byte   $02
L5920:  .byte   $80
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
L5941:  .byte   $26
L5942:  .byte   $73
        .byte   $80
        brk
        brk
        .byte   $7F
        ora     #$80
L5949:  .byte   $27
        .byte   $73
        .byte   $80
L594C:  .byte   $73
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
        ora     L0080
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
L5A00:  sbc     $8002,y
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
        .byte   $41
L5A57:  .byte   $63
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
L5B5A:  .byte   $62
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
        ora     (L0080,x)
        .byte   $7C
        bit     L0080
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
        ora     L7380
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
        ora     L7380,y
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
        ora     L7380,y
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
        ora     L0080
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
        ora     L0080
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
        ora     L0080
L5D93:  brk
        brk
        .byte   $80
        .byte   $BB
        bmi     L5D1A
L5D99:  ora     L0080
        brk
        brk
        .byte   $80
        .byte   $C3
        bvc     L5D22
        ora     L0080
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
        .byte   $81
L5E00:  ora     L0080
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
L5E31:  ora     (L0080,x)
        .byte   $C3
        bpl     L5DB7
        ora     L0080
        brk
        brk
        .byte   $80
        .byte   $D7
        brk
        ora     (L0080,x)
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
        ora     (L0080,x)
        brk
        bmi     L5DDA
        brk
        brk
        .byte   $7F
        asl     L0080
        .byte   $D7
        rti

        ora     (L0080,x)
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
        ora     (L0080,x)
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
        ora     (L0080,x)
        brk
        brk
        .byte   $80
        sbc     $40
        .byte   $80
        brk
        rti

        .byte   $80
        inc     $40
        ora     (L0080,x)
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
        ora     L0080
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
        sbc     L0080,x
        brk
        brk
        brk
        brk
        .byte   $80
        lda     $8140
        ora     L0080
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

L5F5E:  .byte   $80
        .byte   $D4
        rts

        .byte   $01
L5F62:  ora     (L0080,x)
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
        adc     (L0080),y
        brk
        brk
        brk
        brk
        .byte   $80
        .byte   $D7
        rti

        ora     (L0080,x)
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
L5FA0:  brk
        .byte   $80
        .byte   $5C
        adc     (L0080),y
        .byte   $93
        .byte   $70
L5FA7:  php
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
        ora     (L0080,x)
        brk
        rti

        .byte   $80
        brk
        brk
        .byte   $80
        brk
L5FC9:  bvs     L604A
        bpl     L5F4D
        brk
L5FCE:  brk
        .byte   $7F
L5FD0:  php
        .byte   $80
        .byte   $9B
        bvs     L5FCE
        .byte   $80
        eor     $8071,x
L5FD9:  sty     $70,x
        .byte   $80
        .byte   $3F
        adc     (L0080),y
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
L5FF1:  ora     ($01,x)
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
L600E:  jsr     LA980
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
L6024:  bmi     L5FA7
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
L604A:  brk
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
L6069:  brk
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
        ora     (L00FF,x)
        ora     (L00FF,x)
        ora     (L00FF,x)
        ora     (L00FF,x)
        ora     (L00FF,x)
        sta     ($03,x)
        sbc     $FD01,x
        sta     ($05,x)
        sbc     $FF01,x
        ora     (L00FF,x)
        ora     (L00FF,x)
        ora     (L00FF,x)
        ora     (L00FF,x)
        ora     (L00FF,x)
        ora     ($FD,x)
        ora     ($05,x)
        sta     ($04,x)
        .byte   $FF
        ora     (L00FF,x)
        ora     (L00FF,x)
        ora     (L00FF,x)
        ora     (L00FF,x)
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
        ora     (L00FF,x)
        ora     (L00FF,x)
        ora     (L00FF,x)
        ora     (L00FF,x)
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
        ora     (L00FF,x)
        ora     (L00FF,x)
        ora     (L00FF,x)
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
        ora     (L00FF,x)
        ora     (L00FF,x)
        ora     (L00FF,x)
        ora     (L00FF,x)
L640D:  ora     (L00FF,x)
        ora     ($02,x)
        .byte   $BF
        ora     ($05,x)
        ora     ($3C,x)
        .byte   $01
L6417:  .byte   $FF
        ora     (L00FF,x)
        ora     (L00FF,x)
        ora     (L00FF,x)
        ora     (L00FF,x)
        .byte   $01
L6421:  .byte   $FF
        ora     ($C8,x)
        ora     ($36,x)
        ora     ($C2,x)
        ora     ($3C,x)
        ora     ($C8,x)
L642C:  ora     ($36,x)
        ora     (L00FF,x)
        ora     (L00FF,x)
        ora     (L00FF,x)
        ora     (L00FF,x)
        .byte   $01
L6437:  .byte   $FF
        ora     (L00FF,x)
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
        lsr     L4F00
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
        eor     L5A00,y
        brk
        .byte   $5B
        brk
        .byte   $5C
        brk
        eor     L5E00,x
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
        adc     L7E00,x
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
        adc     L7A55,y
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
        eor     L00FF,x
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
L6E57:  brk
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
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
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
        bit     L0055
        brk
        bvc     L7059
        eor     $25,x
        eor     $26,x
        eor     L0018,x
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
        bit     L0055
        brk
        bvc     L7089
        eor     $25,x
        eor     $26,x
        eor     $54,x
        lsr     L0055,x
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
        bit     L0055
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
        bit     L0055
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
        bit     L0055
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
L7119:  adc     L0055,x
        rol     a
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L7149
        .byte   $55
L712B:  and     L0055
        rol     L0055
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
L7149:  adc     L0055,x
        rol     a
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L7179
        .byte   $55
L715B:  and     L0055
        rol     L0055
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
L7179:  adc     L0055,x
        rol     a
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
        brk
        bvc     L71A9
        .byte   $55
L718B:  and     L0055
        rol     L0055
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
        bit     L0055
        brk
        bvc     L71D9
        .byte   $55
L71BB:  and     L0055
        rol     L0055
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
        bit     L0055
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
        bit     L0055
        brk
        bvc     L7239
        eor     $25,x
        eor     $26,x
        eor     L0018,x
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
        bit     L0055
        brk
        bvc     L7269
        eor     $25,x
        eor     $26,x
        eor     L0080,x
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
        bit     L0055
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
        bit     L0055
        brk
        bvc     L72C9
        .byte   $55
L72AB:  and     L0055
        rol     L0055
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
        bit     L0055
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
        bit     L0055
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
        bit     L0055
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
        bit     L0055
        brk
        bvc     L7389
        .byte   $55
L736B:  and     L0055
        rol     L0055
        .byte   $77
        lsr     $78,x
        lsr     $27,x
        eor     $28,x
        eor     $79,x
        lsr     $7A,x
        lsr     $27,x
        eor     $28,x
        eor     $A4,x
L7380:  lsr     $7C,x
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
        bit     L0055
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
        bit     L0055
        brk
        bvc     L73E9
        eor     $25,x
        eor     $26,x
        eor     L0018,x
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
        bit     L0055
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
        bit     L0055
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
L7444:  eor     $29,x
        eor     $1E,x
L7448:  lsr     $1F,x
        lsr     $2A,x
        eor     $E7,x
        .byte   $52
        .byte   $0F
        eor     $10,x
        eor     $EA,x
        .byte   $52
        bit     L0055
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
        bit     L0055
        brk
        bvc     L74A9
        .byte   $55
L748B:  and     L0055
        rol     L0055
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
        bit     L0055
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
        bit     L0055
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
        bit     L0055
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
        bit     L0055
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
        bit     L0055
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
        bit     L0055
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
        bit     L0055
        brk
        bvc     L75F9
        .byte   $55
L75DB:  and     L0055
        .byte   $E3
        lsr     L0018,x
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
        bit     L0055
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
        bit     L0055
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
        bit     L0055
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
        bit     L0055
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
        bit     L0055
        brk
        bvc     L76E9
        .byte   $55
L76CB:  and     L0055
        rol     L0055
        brk
        bvc     L76D2
L76D2:  bvc     L76FB
        eor     $F6,x
        lsr     L00FF,x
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
        bit     L0055
        brk
        bvc     L7719
        .byte   $55
L76FB:  and     L0055
        rol     L0055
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
        bit     L0055
        brk
        bvc     L7749
        .byte   $55
L772B:  and     L0055
        rol     L0055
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
        bit     L0055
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
        bit     L0055
        brk
        bvc     L77A9
        eor     $25,x
        eor     $26,x
L778E:  eor     L0018,x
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
        bit     L0055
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
        bit     L0055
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
        bit     L0055
        brk
        bvc     L7839
        .byte   $55
L781B:  and     L0055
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
        bit     L0055
        brk
        bvc     L7869
        .byte   $55
L784B:  and     L0055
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
        bit     L0055
        brk
        bvc     L7899
        .byte   $55
L787B:  and     L0055
        rol     L0055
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
        bit     L0055
        brk
        bvc     L78C9
        .byte   $55
L78AB:  and     L0055
        rol     L0055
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
        bit     L0055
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
        bit     L0055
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
        bit     L0055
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
        bit     L0055
        brk
        bvc     L7989
        .byte   $55
L796B:  and     L0055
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
        bit     L0055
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
        bit     L0055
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
        bit     L0055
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
        eor     L5A57,y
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
        bit     L0055
        brk
        bvc     L7A49
        .byte   $55
L7A2B:  and     L0055
        rol     L0055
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
L7A55:  bit     L0055
        brk
        bvc     L7A79
        .byte   $55
L7A5B:  and     L0055
        rol     L0055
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
        bit     L0055
        brk
        bvc     L7AA9
        .byte   $55
L7A8B:  and     L0055
        rol     L0055
        .byte   $57
        .byte   $57
        brk
        bvc     L7ABB
        eor     $6C,x
        .byte   $57
        eor     L5A57,y
        .byte   $57
        .byte   $5B
        .byte   $57
        adc     L6E57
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
        bit     L0055
        brk
        bvc     L7AD9
        .byte   $55
L7ABB:  and     L0055
        rol     L0055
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
        bit     L0055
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
        bit     L0055
        .byte   $7B
L7B18:  .byte   $57
        .byte   $7C
        .byte   $57
L7B1B:  and     L0055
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
        bit     L0055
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
        bit     L0055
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
        bit     L0055
        brk
        bvc     L7BC9
        .byte   $55
L7BAB:  and     L0055
        rol     L0055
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
        bit     L0055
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
        bit     L0055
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
        bit     L0055
        brk
        bvc     L7C59
L7C3A:  .byte   $55
L7C3B:  and     L0055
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
        bit     L0055
        brk
        bvc     L7C89
        .byte   $55
L7C6B:  and     L0055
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
        bit     L0055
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
        bit     L0055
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
        bit     L0055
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
L7E00:  .byte   $1A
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
        .byte   $09
L7F00:  .byte   $07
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
L7F10:  asl     $0B,x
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
        eor     L5B5A,y
        .byte   $5C
        eor     L5F5E,x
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
        eor     L5F5E,x
        rts

        .byte   $05
L7F77:  .byte   $04
        .byte   $03
        .byte   $02
        ora     ($00,x)
        .byte   $0B
        and     #$34
        rol     L403F,x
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
        rol     L403F,x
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
