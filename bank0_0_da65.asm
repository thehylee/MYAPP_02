; da65 V2.19 - Git 2fa92f9
; Created:    2026-12-25 03:03:16
; Input file: rom\bank0_0.bin
; Page:       1


        .setcpu "6502"

L00FF           := $00FF
L02FF           := $02FF
L06FF           := $06FF
L0AFF           := $0AFF
L0CFF           := $0CFF
L0EFF           := $0EFF
L2020           := $2020
L2031           := $2031
L2032           := $2032
L2045           := $2045
L204C           := $204C
L2052           := $2052
L2059           := $2059
L20FF           := $20FF
L2920           := $2920
L3032           := $3032
L3120           := $3120
L3420           := $3420
L3720           := $3720
L38FF           := $38FF
L3B44           := $3B44
L5011           := $5011
L5020           := $5020
L5220           := $5220
L5242           := $5242
L5247           := $5247
L524B           := $524B
L5254           := $5254
L5320           := $5320
L5355           := $5355
L5420           := $5420
L5441           := $5441
L5449           := $5449
L5453           := $5453
L5546           := $5546
L554C           := $554C
L554E           := $554E
L554F           := $554F
L5554           := $5554
L564F           := $564F
L5720           := $5720
L574F           := $574F
L5845           := $5845
L5920           := $5920
L5941           := $5941
L5942           := $5942
L594C           := $594C
L82FF           := $82FF
L88FF           := $88FF
L8C00           := $8C00
L8CFF           := $8CFF
LA01D           := $A01D
LA0FF           := $A0FF
LB017           := $B017
LB018           := $B018
LB019           := $B019
LB8FF           := $B8FF
LBCFF           := $BCFF
LC680           := $C680
LC8FF           := $C8FF
LCC40           := $CC40
LCCFF           := $CCFF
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
        jmp     LFE80

        rti

        inc     $FF40,x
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
        and     $7444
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
        bit     $7448
        pha
        .byte   $B2
        pha
        inx
        pha
        and     $5949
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
L40DD:  jmp     $4CCD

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
        jsr     L2020
L4147:  jsr     L2020
        .byte   $20
        .byte   $20
L414C:  jsr     L20FF
        .byte   $17
L4150:  bcs     *+34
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
        jsr     L2020
        jsr     L2020
        jsr     LA0FF
        clc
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
        rol     $18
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
        jsr     L2020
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
        ldy     $18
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
        jsr     L4F46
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
        ora     $5090,y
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
        ora     $5090,y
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
        txs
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
L4920:  lsr     $5345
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
        bvc     *+84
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
        rol     $27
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
        ldx     #$1D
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
        .byte   $14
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
        lsr     $5345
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
        lsr     $5345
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
        eor     $5245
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
        lsr     $5245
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
        lsr     L4349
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
        ora     $5390,y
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
        .byte   $4F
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
L4F11:  eor     $5359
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
