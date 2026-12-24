; da65 V2.19 - Git 2fa92f9
; Created:    2026-12-25 03:03:16
; Input file: rom\bank1_2.bin
; Page:       1


        .setcpu "6502"

L4617           := $4617
L4887           := $4887
L4987           := $4987
L4C07           := $4C07
L5FE9           := $5FE9
        brk
        and     ($13),y
        and     ($13),y
        bmi     L600B
        bmi     L600D
        bmi     L600F
        brk
        .byte   $04
        stx     $3002
        .byte   $13
        bmi     L6016
        bmi     L6018
        bmi     L601B
        bmi     L601D
        .byte   $8F
        brk
L600B:  .byte   $8E
        .byte   $03
L600D:  and     ($13),y
L600F:  and     ($13),y
        bmi     L6026
        bmi     L6029
        .byte   $30
L6016:  .byte   $14
        .byte   $8F
L6018:  brk
        and     ($13),y
L601B:  and     ($13),y
L601D:  bmi     L6033
        bmi     L6035
        bmi     L6037
        brk
        .byte   $04
        .byte   $8E
L6026:  .byte   $02
        .byte   $2C
        .byte   $13
L6029:  bit     $2C13
        .byte   $13
        bit     $8F13
        brk
        .byte   $8E
        .byte   $03
L6033:  .byte   $27
        .byte   $13
L6035:  .byte   $27
        .byte   $13
L6037:  bit     $2C13
        .byte   $13
        .byte   $8F
        brk
        .byte   $27
        .byte   $13
        .byte   $27
        .byte   $13
        .byte   $27
        .byte   $13
        .byte   $27
        .byte   $13
        .byte   $27
        .byte   $13
        .byte   $27
        .byte   $13
        .byte   $27
        .byte   $13
        .byte   $27
        .byte   $13
        bit     $2C14
        .byte   $14
        bit     a:$14
        .byte   $04
        brk
        .byte   $02
        .byte   $80
        .byte   $80
        bmi     L5FE9
        .byte   $02
        bit     $3004
        .byte   $04
        .byte   $27
        .byte   $04
        bmi     L6068
        bit     $3004
        .byte   $04
L6068:  .byte   $27
        .byte   $04
        bmi     L6070
        rol     $3104
        .byte   $04
L6070:  and     #$04
        and     ($04),y
        rol     $3104
        .byte   $04
        and     #$04
        and     ($04),y
        .byte   $27
        .byte   $04
        .byte   $2B
        .byte   $04
        bit     $2B04
        .byte   $04
        .byte   $27
        .byte   $04
        .byte   $2B
        .byte   $04
        bit     $2B04
        .byte   $04
        bit     $3004
        .byte   $04
        and     #$04
        bmi     L6098
        .byte   $27
        .byte   $04
        .byte   $2B
        .byte   $04
L6098:  bit     $3004
        .byte   $04
        .byte   $8F
        brk
        bit     $3004
        .byte   $04
        .byte   $27
        .byte   $04
        bmi     L60AA
        bit     $3004
        .byte   $04
L60AA:  .byte   $27
        .byte   $04
        bmi     L60B2
        rol     $3104
        .byte   $04
L60B2:  and     #$04
        and     ($04),y
        rol     $3104
        .byte   $04
        and     #$04
        and     ($04),y
        .byte   $27
        .byte   $04
        .byte   $2B
        .byte   $04
        .byte   $22
        .byte   $04
        .byte   $2B
        .byte   $04
        .byte   $27
        .byte   $04
        .byte   $2B
        .byte   $04
        .byte   $22
        .byte   $04
        .byte   $2B
        .byte   $04
        bit     $3004
        .byte   $04
        .byte   $27
        .byte   $04
        bmi     L60DA
        bit     $3004
        .byte   $04
L60DA:  .byte   $27
        .byte   $04
        bmi     L60E2
        and     #$04
        .byte   $2C
        .byte   $04
L60E2:  bit     $04
        bit     $2904
        .byte   $04
        bit     $2404
        .byte   $04
        bit     $2E04
        .byte   $04
        and     ($04),y
        and     #$04
        and     ($04),y
        rol     $3104
        .byte   $04
        and     #$04
        and     ($04),y
        .byte   $27
        .byte   $04
        .byte   $2B
        .byte   $04
        bit     $2B04
        .byte   $04
        .byte   $27
        .byte   $04
        .byte   $2B
        .byte   $04
        bit     $2B04
        .byte   $04
        bit     $3004
        .byte   $04
        and     #$04
        bmi     L611A
        .byte   $27
        .byte   $04
        .byte   $2B
        .byte   $04
L611A:  bit     $3004
        .byte   $04
        bit     $3004
        .byte   $04
        .byte   $27
        .byte   $04
        bmi     L612A
        bit     $3004
        .byte   $04
L612A:  .byte   $27
        .byte   $04
        bmi     L6132
        rol     $3104
        .byte   $04
L6132:  and     #$04
        and     ($04),y
        rol     $3104
        .byte   $04
        and     #$04
        and     ($04),y
        .byte   $27
        .byte   $04
        .byte   $2B
        .byte   $04
        bit     $2B04
        .byte   $04
        .byte   $27
        .byte   $04
        .byte   $2B
        .byte   $04
        bit     $2B04
        .byte   $04
        bit     $3004
        .byte   $04
        and     #$04
        bmi     L615A
        .byte   $27
        .byte   $04
        .byte   $2B
        .byte   $04
L615A:  bit     $3004
        .byte   $04
        bit     $3004
        .byte   $04
        .byte   $27
        .byte   $04
        bmi     L616A
        bit     $3004
        .byte   $04
L616A:  .byte   $27
        .byte   $04
        bmi     L6172
        rol     $3104
        .byte   $04
L6172:  and     #$04
        and     ($04),y
        rol     $3104
        .byte   $04
        and     #$04
        and     ($04),y
        .byte   $27
        .byte   $04
        .byte   $2B
        .byte   $04
        bit     $2B04
        .byte   $04
        .byte   $27
        .byte   $04
        .byte   $2B
        .byte   $04
        bit     $2B04
        .byte   $04
        bit     $3004
        .byte   $04
        and     #$04
        bmi     L619A
        .byte   $27
        .byte   $04
        .byte   $2B
        .byte   $04
L619A:  bit     a:$03
        .byte   $02
        sty     $00
        sta     $5F3D,y
        brk
        brk
        .byte   $80
        .byte   $80
        bit     $0782
L61AA:  stx     $4802
        ora     #$00
        ora     #$48
        ora     #$00
        ora     #$49
        ora     #$48
        ora     #$46
        ora     #$49
        ora     #$48
        ora     #$00
        ora     #$46
        ora     #$00
        ora     #$44
        sty     $46
        ora     #$00
        ora     #$44
        ora     #$00
        ora     #$44
        ora     #$00
        ora     #$46
        ora     #$44
        ora     #$43
        ora     #$44
        ora     #$41
        .byte   $04
        brk
        .byte   $04
        bmi     L61E4
        brk
        .byte   $04
        .byte   $8F
        brk
L61E4:  pha
        ora     #$00
        ora     #$48
        ora     #$00
        ora     #$49
        ora     #$48
        ora     #$46
        ora     #$49
        ora     #$46
        ora     #$00
        ora     #$46
        ora     #$00
        ora     #$48
        ora     #$46
        ora     #$44
        ora     #$48
        ora     #$44
        ora     #$00
        ora     #$44
        ora     #$00
        ora     #$46
        ora     #$44
        ora     #$43
        ora     #$46
        ora     #$43
        ora     #$00
        ora     #$43
        ora     #$00
        ora     #$44
        sty     $46
        ora     #$00
        ora     #$48
        ora     #$00
        ora     #$48
        ora     #$00
        ora     #$49
        ora     #$48
        ora     #$46
        ora     #$49
        ora     #$48
        ora     #$00
        ora     #$46
        ora     #$00
        ora     #$44
        sty     $46
        ora     #$00
        ora     #$44
        ora     #$00
        ora     #$44
        ora     #$00
        ora     #$46
        ora     #$44
        ora     #$43
        ora     #$44
        ora     #$41
        .byte   $04
        brk
        .byte   $04
        bmi     L625A
        brk
        .byte   $04
        pha
        .byte   $09
L625A:  brk
        ora     #$48
        ora     #$00
        ora     #$49
        sty     $4B
        ora     #$00
        ora     #$4D
        sty     $4B
        ora     #$00
        ora     #$49
        sty     $48
        ora     #$00
        ora     #$46
        ora     #$00
        ora     #$46
        ora     #$00
        ora     #$48
        sty     $46
        ora     #$00
        ora     #$44
        ora     #$00
        ora     #$44
        ora     #$00
        ora     #$46
        sty     $48
        ora     #$00
        ora     #$48
        ora     #$00
        ora     #$48
        ora     #$00
        ora     #$49
        sty     $4B
        ora     #$00
        ora     #$4D
        sty     $4B
        ora     #$00
        ora     #$49
        sty     $48
        ora     #$00
        ora     #$46
        ora     #$00
        ora     #$46
        ora     #$00
        ora     #$48
        sty     $46
        ora     #$00
        ora     #$44
        .byte   $04
        brk
        .byte   $04
        bmi     L62C0
        brk
        .byte   $04
        pha
        .byte   $09
L62C0:  brk
        ora     #$48
        ora     #$00
        ora     #$49
        sty     $4B
        ora     #$00
        ora     #$4D
        sty     $4B
        ora     #$00
        ora     #$49
        sty     $48
        ora     #$00
        ora     #$46
        ora     #$00
        ora     #$46
        ora     #$00
        ora     #$48
        sty     $46
        ora     #$00
        ora     #$44
        ora     #$00
        ora     #$44
        ora     #$00
        ora     #$46
        sty     $48
        ora     #$00
        ora     #$48
        ora     #$00
        ora     #$48
        ora     #$00
        ora     #$49
        sty     $4B
        ora     #$00
        ora     #$4D
        sty     $4B
        ora     #$00
        ora     #$49
        sty     $48
        ora     #$00
        ora     #$46
        ora     #$00
        ora     #$46
        ora     #$00
        ora     #$44
        sty     $43
        ora     #$00
        ora     #$41
        .byte   $04
        brk
        .byte   $04
        bmi     L6326
        brk
        .byte   $04
        .byte   $8E
        .byte   $02
L6326:  pha
        ora     #$00
        ora     #$48
        ora     #$00
        ora     #$49
        ora     #$48
        ora     #$46
        ora     #$49
        ora     #$48
        ora     #$00
        ora     #$46
        ora     #$00
        ora     #$44
        sty     $46
        ora     #$00
        ora     #$44
        ora     #$00
        ora     #$44
        ora     #$00
        ora     #$46
        ora     #$44
        ora     #$43
        ora     #$44
        ora     #$41
        .byte   $04
        brk
        .byte   $04
        bmi     L635E
        brk
        .byte   $04
        .byte   $8F
        brk
L635E:  pha
        ora     #$00
        ora     #$48
        ora     #$00
        ora     #$49
        ora     #$48
        ora     #$46
        ora     #$49
        ora     #$46
        ora     #$00
        ora     #$46
        ora     #$00
        ora     #$48
        ora     #$46
        ora     #$44
        ora     #$48
        ora     #$44
        ora     #$00
        ora     #$44
        ora     #$00
        ora     #$46
        ora     #$44
        ora     #$43
        ora     #$46
        ora     #$43
        ora     #$00
        ora     #$43
        ora     #$00
        ora     #$44
        sty     $46
        ora     #$00
        ora     #$48
        ora     #$00
        ora     #$48
        ora     #$00
        ora     #$49
        ora     #$48
        ora     #$46
        ora     #$49
        ora     #$48
        ora     #$00
        ora     #$46
        ora     #$00
        ora     #$44
        sty     $46
        ora     #$00
        ora     #$44
        ora     #$00
        ora     #$44
        ora     #$00
        ora     #$46
        ora     #$44
        ora     #$43
        ora     #$44
        ora     #$41
        .byte   $04
        brk
        .byte   $04
        bmi     L63D4
        brk
        .byte   $04
        pha
        .byte   $07
L63D4:  pha
        .byte   $07
        pha
        .byte   $07
        eor     #$87
        pha
        .byte   $07
        pha
        .byte   $07
        .byte   $4B
        .byte   $87
        pha
        .byte   $07
        pha
        .byte   $07
        jmp     L4887

        .byte   $07
        pha
        .byte   $07
        eor     L4C07
        .byte   $07
        .byte   $4B
        .byte   $07
        eor     #$07
        .byte   $4B
        .byte   $07
        eor     #$07
        pha
        .byte   $07
        lsr     $07
        .byte   $44
        .byte   $07
        .byte   $43
        .byte   $07
        .byte   $44
        .byte   $07
        rti

        .byte   $07
        eor     ($07,x)
        .byte   $43
        .byte   $07
        .byte   $44
        .byte   $07
        lsr     $07
        pha
        .byte   $07
        eor     #$07
        .byte   $4B
        .byte   $87
        pha
        .byte   $07
        pha
        .byte   $07
        jmp     L4887

        .byte   $07
        pha
        .byte   $07
        eor     #$07
        bvc     L6425
        .byte   $4F
        .byte   $07
        eor     $4B07
        .byte   $07
        .byte   $49
L6425:  .byte   $07
        pha
        .byte   $07
        lsr     $07
        .byte   $44
        .byte   $07
        .byte   $43
        .byte   $07
        .byte   $44
        .byte   $07
        lsr     $07
        pha
        .byte   $07
        lsr     $07
        .byte   $44
        .byte   $07
        .byte   $43
        .byte   $07
        lsr     $07
        .byte   $44
        .byte   $07
        eor     ($07,x)
        .byte   $44
        .byte   $07
        .byte   $43
        .byte   $07
        rti

        .byte   $07
        .byte   $43
        .byte   $07
        rti

        .byte   $07
        eor     ($07,x)
        .byte   $43
        .byte   $07
        .byte   $44
        .byte   $07
        lsr     $07
        pha
        .byte   $07
        eor     #$07
        eor     L4C07
        .byte   $07
        .byte   $4B
        .byte   $07
        eor     #$07
        pha
        .byte   $07
        lsr     $07
        .byte   $44
        .byte   $07
        lsr     $07
        .byte   $44
        .byte   $07
        .byte   $43
        .byte   $07
        .byte   $44
        .byte   $07
        rti

        .byte   $07
        eor     ($07,x)
        .byte   $43
        .byte   $07
        .byte   $44
        .byte   $07
        lsr     $07
        pha
        .byte   $07
        eor     #$07
        eor     $5207
        .byte   $07
        bvc     L6487
        .byte   $4F
        .byte   $07
        eor     $4B07
        .byte   $07
        .byte   $4D
L6487:  .byte   $07
        .byte   $4B
        .byte   $07
        eor     #$07
        pha
        .byte   $07
        lsr     $07
        .byte   $44
        .byte   $07
        lsr     $07
        .byte   $44
        .byte   $07
        .byte   $43
        .byte   $07
        .byte   $44
        .byte   $07
        .byte   $43
        .byte   $07
        eor     ($07,x)
        .byte   $43
        .byte   $87
        rti

        .byte   $07
        rti

        .byte   $07
        .byte   $43
        .byte   $87
        rti

        .byte   $07
        rti

        .byte   $07
        lsr     $87
        .byte   $43
        .byte   $07
        .byte   $43
        .byte   $07
        lsr     $87
        .byte   $43
        .byte   $07
        .byte   $43
        .byte   $07
        eor     #$87
        lsr     $07
        lsr     $07
        eor     #$87
        lsr     $07
        lsr     $07
        jmp     L4987

        .byte   $07
        eor     #$07
        jmp     L4987

        .byte   $07
        eor     #$07
        .byte   $4F
        .byte   $87
        jmp     L4C07

        .byte   $07
        .byte   $4F
        .byte   $87
        jmp     L4C07

        .byte   $07
        eor     a:$04
        .byte   $04
        brk
        .byte   $03
        lsr     $04
        brk
        .byte   $04
        brk
        .byte   $03
        .byte   $44
        .byte   $04
        brk
        .byte   $04
        brk
        .byte   $42
        pha
        .byte   $43
        .byte   $44
        .byte   $04
        eor     ($03,x)
        brk
        .byte   $03
        eor     #$43
        lsr     $04
        .byte   $42
        .byte   $03
        brk
        .byte   $03
        pha
        .byte   $43
        .byte   $44
        .byte   $04
        eor     ($04,x)
        brk
        .byte   $04
        eor     ($04,x)
        brk
        .byte   $04
        lsr     $43
        .byte   $43
        .byte   $04
        rti

        .byte   $04
        .byte   $43
        .byte   $04
        lsr     $04
        .byte   $43
        .byte   $04
        pha
        .byte   $43
        .byte   $44
        .byte   $04
        eor     ($04,x)
        brk
        .byte   $04
        eor     ($04,x)
        brk
        .byte   $04
        eor     #$43
        lsr     $04
        .byte   $42
        .byte   $04
        lsr     $04
        eor     #$04
        lsr     $04
        pha
        .byte   $04
        .byte   $44
        .byte   $04
        eor     ($04,x)
        .byte   $44
        .byte   $04
        rti

        .byte   $04
        .byte   $43
        .byte   $04
        lsr     $04
        .byte   $43
        .byte   $04
        eor     ($04,x)
        .byte   $44
        .byte   $04
        pha
        .byte   $04
        .byte   $44
        .byte   $04
        lsr     $04
        .byte   $43
        .byte   $04
        rti

        .byte   $04
        .byte   $43
        .byte   $04
        pha
        .byte   $04
        .byte   $44
        .byte   $04
        eor     ($04,x)
        .byte   $44
        .byte   $04
        rti

        .byte   $04
        .byte   $43
        .byte   $04
        lsr     $04
        rti

        .byte   $04
        eor     ($04,x)
        brk
        .byte   $04
        brk
        .byte   $03
        pha
        .byte   $04
        brk
        .byte   $04
        brk
        .byte   $03
        eor     a:$04
        .byte   $04
        brk
        .byte   $42
        sta     L61AA,y
        brk
        brk
        .byte   $80
        .byte   $80
        bit     $0382
L6578:  stx     a:$02
        .byte   $04
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        and     a:$04,x
        .byte   $04
        and     a:$04,x
        .byte   $04
        .byte   $3A
        .byte   $04
        brk
        .byte   $04
        .byte   $3A
        .byte   $04
        sec
        .byte   $04
        brk
        .byte   $04
        bit     a:$04
        .byte   $04
        .byte   $8F
        brk
        brk
        .byte   $04
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        and     a:$04,x
        .byte   $04
        and     a:$04,x
        .byte   $04
        and     a:$04,x
        .byte   $04
        and     a:$04,x
        .byte   $04
        .byte   $3A
        .byte   $04
        brk
        .byte   $04
        .byte   $3A
        .byte   $04
        brk
        .byte   $04
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        and     a:$04,x
        .byte   $04
        and     a:$04,x
        .byte   $04
        .byte   $3A
        .byte   $04
        brk
        .byte   $04
        .byte   $3A
        .byte   $04
        sec
        .byte   $04
        brk
        .byte   $04
        bit     a:$04
        .byte   $04
        stx     a:$02
        .byte   $04
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        .byte   $3A
        .byte   $04
        brk
        .byte   $04
        .byte   $3A
        .byte   $04
        brk
        .byte   $04
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        .byte   $3A
        .byte   $04
        brk
        .byte   $04
        .byte   $3A
        .byte   $04
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        bit     a:$04
        .byte   $04
        .byte   $8F
        brk
        stx     a:$02
        .byte   $04
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        and     a:$04,x
        .byte   $04
        and     a:$04,x
        .byte   $04
        .byte   $3A
        .byte   $04
        brk
        .byte   $04
        .byte   $3A
        .byte   $04
        sec
        .byte   $04
        brk
        .byte   $04
        bit     a:$04
        .byte   $04
        .byte   $8F
        brk
        brk
        .byte   $04
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        and     a:$04,x
        .byte   $04
        and     a:$04,x
        .byte   $04
        and     a:$04,x
        .byte   $04
        and     a:$04,x
        .byte   $04
        .byte   $3A
        .byte   $04
        brk
        .byte   $04
        .byte   $3A
        .byte   $04
        brk
        .byte   $04
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        and     a:$04,x
        .byte   $04
        and     a:$04,x
        .byte   $04
        .byte   $3A
        .byte   $04
        brk
        .byte   $04
        .byte   $3A
        .byte   $04
        sec
        .byte   $04
        brk
        .byte   $04
        bit     a:$04
        .byte   $04
        brk
        ora     ($8E,x)
        .byte   $03
        bit     a:$04
        .byte   $04
        bit     a:$04
        .byte   $04
        bit     a:$04
        .byte   $04
        rol     a:$04
        .byte   $04
        .byte   $8F
        brk
        bit     a:$04
        .byte   $04
        brk
        .byte   $42
        bit     a:$04
        .byte   $04
        bit     a:$04
        .byte   $04
        bit     a:$04
        .byte   $04
        rol     a:$04
        .byte   $04
        bit     a:$04
        .byte   $04
        bit     a:$04
        .byte   $04
        bit     a:$04
        .byte   $04
        bit     a:$04
        .byte   $04
        rol     a:$04
        .byte   $04
        rol     a:$04
        .byte   $04
        rol     a:$04
        .byte   $04
        rol     a:$04
        .byte   $04
        bit     a:$04
        .byte   $04
        bit     a:$04
        .byte   $04
        rol     a:$04
        .byte   $04
        brk
        .byte   $03
        and     ($04),y
        brk
        .byte   $04
        brk
        .byte   $03
        .byte   $34
        .byte   $04
        brk
        .byte   $04
        brk
        .byte   $03
        .byte   $37
        .byte   $04
        brk
        .byte   $04
        brk
        .byte   $03
        .byte   $3A
        .byte   $87
        .byte   $37
        .byte   $07
        .byte   $37
        .byte   $07
        .byte   $3A
        .byte   $87
        .byte   $37
        .byte   $07
        .byte   $37
        .byte   $07
        sec
        .byte   $04
        brk
        .byte   $04
        brk
        .byte   $03
        .byte   $34
        .byte   $04
        brk
        .byte   $04
        brk
        .byte   $03
        and     $04,x
        brk
        .byte   $04
        brk
        .byte   $42
        brk
        .byte   $04
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        and     a:$04,x
        .byte   $04
        and     a:$04,x
        .byte   $04
        and     a:$04,x
        .byte   $04
        and     a:$04,x
        .byte   $04
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        .byte   $3A
        .byte   $04
        brk
        .byte   $04
        .byte   $3A
        .byte   $04
        brk
        .byte   $04
        .byte   $3A
        .byte   $04
        brk
        .byte   $04
        .byte   $3A
        .byte   $04
        brk
        .byte   $04
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        and     a:$04,x
        .byte   $04
        and     a:$04,x
        .byte   $04
        and     a:$04,x
        .byte   $04
        and     $8E04,x
        .byte   $03
        brk
        .byte   $04
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        .byte   $3A
        .byte   $04
        brk
        .byte   $04
        .byte   $3A
        .byte   $04
        .byte   $8F
        brk
        sec
        .byte   $04
        brk
        .byte   $04
        brk
        .byte   $03
        .byte   $3A
        .byte   $04
        brk
        .byte   $04
        brk
        .byte   $03
        sec
        .byte   $04
        brk
        .byte   $04
        brk
        .byte   $42
        sta     L6578,y
        brk
        brk
        .byte   $80
        .byte   $80
        bit     $0382
L679E:  stx     $2902
        .byte   $04
        sec
        .byte   $04
        bit     $04
        sec
        .byte   $04
        .byte   $2B
        .byte   $04
        .byte   $3A
        .byte   $04
        and     $04
        .byte   $3A
        .byte   $04
        bit     $04
        .byte   $34
        .byte   $04
        .byte   $1F
        .byte   $04
        .byte   $34
        .byte   $04
        and     #$04
        brk
        .byte   $04
        and     #$04
        brk
        .byte   $04
        .byte   $8F
        brk
        and     #$04
        sec
        .byte   $04
        bit     $04
        sec
        .byte   $04
        .byte   $22
        .byte   $04
        .byte   $3A
        .byte   $04
        and     #$04
        .byte   $3A
        .byte   $04
        .byte   $2B
        .byte   $04
        .byte   $3A
        .byte   $04
        and     $04
        .byte   $3A
        .byte   $04
        bit     $04
        .byte   $34
        .byte   $04
        .byte   $1F
        .byte   $04
        .byte   $34
        .byte   $04
        and     #$04
        sec
        .byte   $04
        bit     $04
        sec
        .byte   $04
        .byte   $2B
        .byte   $04
        .byte   $3A
        .byte   $04
        and     $04
        .byte   $3A
        .byte   $04
        bit     $04
        .byte   $34
        .byte   $04
        .byte   $1F
        .byte   $04
        .byte   $34
        .byte   $04
        and     #$04
        brk
        .byte   $04
        and     #$04
        brk
        .byte   $04
        stx     $2902
        .byte   $04
        sec
        .byte   $04
        bit     $04
        sec
        .byte   $04
        and     #$04
        sec
        .byte   $04
        bit     $04
        sec
        .byte   $04
        bit     $04
        .byte   $34
        .byte   $04
        .byte   $1F
        .byte   $04
        .byte   $34
        .byte   $04
        and     #$04
        sec
        .byte   $04
        bit     $04
        sec
        .byte   $04
        and     #$04
        sec
        .byte   $04
        bit     $04
        sec
        .byte   $04
        and     #$04
        sec
        .byte   $04
        bit     $04
        sec
        .byte   $04
        bit     $04
        .byte   $34
        .byte   $04
        .byte   $1F
        .byte   $04
        .byte   $34
        .byte   $04
        and     #$04
        brk
        .byte   $04
        and     #$04
        brk
        .byte   $04
        .byte   $8F
        brk
        stx     $2902
        .byte   $04
        sec
        .byte   $04
        bit     $04
        sec
        .byte   $04
        .byte   $2B
        .byte   $04
        .byte   $3A
        .byte   $04
        and     $04
        .byte   $3A
        .byte   $04
        bit     $04
        .byte   $34
        .byte   $04
        .byte   $1F
        .byte   $04
        .byte   $34
        .byte   $04
        and     #$04
        brk
        .byte   $04
        and     #$04
        brk
        .byte   $04
        .byte   $8F
        brk
        and     #$04
        sec
        .byte   $04
        bit     $04
        sec
        .byte   $04
        .byte   $22
        .byte   $04
        .byte   $3A
        .byte   $04
        and     #$04
        .byte   $3A
        .byte   $04
        .byte   $2B
        .byte   $04
        .byte   $3A
        .byte   $04
        and     $04
        .byte   $3A
        .byte   $04
        bit     $04
        .byte   $34
        .byte   $04
        .byte   $1F
        .byte   $04
        .byte   $34
        .byte   $04
        and     #$04
        sec
        .byte   $04
        bit     $04
        sec
        .byte   $04
        .byte   $2B
        .byte   $04
        .byte   $3A
        .byte   $04
        and     $04
        .byte   $3A
        .byte   $04
        bit     $04
        .byte   $34
        .byte   $04
        .byte   $1F
        .byte   $04
        .byte   $34
        .byte   $04
        and     #$04
        brk
        .byte   $04
        and     #$04
        brk
        .byte   $04
        brk
        ora     ($8E,x)
        .byte   $03
        and     #$04
        brk
        .byte   $04
        and     #$04
        brk
        .byte   $04
        and     #$04
        brk
        .byte   $04
        plp
        .byte   $04
        brk
        .byte   $04
        .byte   $8F
        brk
        and     #$04
        brk
        .byte   $04
        brk
        .byte   $42
        and     #$04
        brk
        .byte   $04
        and     #$04
        brk
        .byte   $04
        and     #$04
        brk
        .byte   $04
        plp
        .byte   $04
        brk
        .byte   $04
        and     #$04
        brk
        .byte   $04
        and     #$04
        brk
        .byte   $04
        and     #$04
        brk
        .byte   $04
        and     #$04
        brk
        .byte   $04
        and     #$04
        brk
        .byte   $04
        and     #$04
        brk
        .byte   $04
        and     #$04
        brk
        .byte   $04
        and     #$04
        brk
        .byte   $04
        and     #$04
        brk
        .byte   $04
        and     #$04
        brk
        .byte   $04
        plp
        .byte   $04
        brk
        .byte   $04
        brk
        .byte   $04
        brk
        .byte   $04
        rol     a:$04
        .byte   $04
        brk
        .byte   $03
        and     ($04),y
        brk
        .byte   $04
        brk
        .byte   $03
        .byte   $34
        .byte   $04
        brk
        .byte   $04
        brk
        .byte   $42
        and     $04,x
        brk
        .byte   $04
        brk
        .byte   $03
        bmi     L6924
        brk
        .byte   $04
        brk
        .byte   $03
L6924:  and     #$04
        brk
        .byte   $04
        brk
        .byte   $42
        and     #$04
        sec
        .byte   $04
        bit     $04
        sec
        .byte   $04
        and     #$04
        sec
        .byte   $04
        bit     $04
        sec
        .byte   $04
        rol     a
        .byte   $04
        .byte   $3A
        .byte   $04
        and     $04
        .byte   $3A
        .byte   $04
        rol     a
        .byte   $04
        .byte   $3A
        .byte   $04
        and     $04
        .byte   $3A
        .byte   $04
        and     #$04
        sec
        .byte   $04
        bit     $04
        sec
        .byte   $04
        and     #$04
        sec
        .byte   $04
        bit     $04
        sec
        .byte   $04
        bit     $04
        .byte   $34
        .byte   $04
        .byte   $1F
        .byte   $04
        .byte   $34
        .byte   $04
        bit     $04
        .byte   $34
        .byte   $04
        .byte   $1F
        .byte   $04
        .byte   $34
        .byte   $04
        and     #$04
        sec
        .byte   $04
        bit     $04
        sec
        .byte   $04
        and     #$04
        sec
        .byte   $04
        bit     $04
        sec
        .byte   $04
        rol     a
        .byte   $04
        .byte   $3A
        .byte   $04
        and     $04
        .byte   $3A
        .byte   $04
        rol     a
        .byte   $04
        .byte   $3A
        .byte   $04
        and     $04
        .byte   $3A
        .byte   $04
        stx     $2903
        .byte   $04
        sec
        .byte   $04
        bit     $04
        sec
        .byte   $04
        bit     $04
        .byte   $34
        .byte   $04
        .byte   $1F
        .byte   $04
        .byte   $34
        .byte   $04
        .byte   $8F
        brk
        and     #$04
        brk
        .byte   $04
        brk
        .byte   $03
        plp
        .byte   $04
        brk
        .byte   $04
        brk
        .byte   $03
        and     #$04
        brk
        .byte   $04
        brk
        .byte   $03
        ora     a:$03,x
        .byte   $03
        sta     L679E,y
        brk
        brk
        .byte   $82
        .byte   $07
        .byte   $80
        brk
        .byte   $32
        brk
        ora     #$30
        .byte   $07
        and     $17,x
        .byte   $37
        .byte   $17
        .byte   $3C
        .byte   $03
        and     $07,x
        .byte   $3A
        .byte   $17
        and     $3E17,y
        .byte   $03
        sta     ($00,x)
        inc     $173A,x
        rol     $3C17,x
        .byte   $17
        sta     ($00,x)
        sbc     $1740,x
        rol     $8117,x
        brk
        sbc     $173C,x
        eor     ($03,x)
        brk
        .byte   $02
        brk
        brk
        .byte   $82
        .byte   $07
        .byte   $80
        brk
        .byte   $32
        brk
        ora     #$00
        .byte   $03
        and     $03,y
        .byte   $03
        .byte   $3A
        .byte   $03
        sta     ($00,x)
        inc     $1737,x
        .byte   $3A
        .byte   $17
        and     $8117,y
        brk
        sbc     $173C,x
        .byte   $3A
        .byte   $17
        sta     ($00,x)
        sbc     $1737,x
        and     $03,y
        .byte   $02
        brk
        brk
        .byte   $82
        .byte   $07
        .byte   $80
        brk
        .byte   $32
        brk
        ora     #$00
        .byte   $03
        and     #$03
        brk
        .byte   $03
        .byte   $2B
        .byte   $03
        sta     ($00,x)
        inc     $1700,x
        brk
        .byte   $17
        brk
        .byte   $17
        sta     ($00,x)
        sbc     $1730,x
        .byte   $32
        .byte   $17
        sta     ($00,x)
        sbc     $1734,x
        and     $03,x
        brk
        .byte   $02
        brk
        brk
        .byte   $82
        .byte   $07
        .byte   $80
        .byte   $80
        and     #$4B
        .byte   $07
        eor     $4B07
        .byte   $07
        eor     #$07
        .byte   $4B
        .byte   $07
        eor     #$07
        pha
        .byte   $07
        eor     #$07
        pha
        .byte   $07
        lsr     $07
        pha
        .byte   $07
        .byte   $43
        .byte   $07
        .byte   $44
        .byte   $13
        brk
        .byte   $43
        brk
        brk
        .byte   $82
        .byte   $07
        .byte   $80
        .byte   $80
        and     #$48
        .byte   $07
        eor     #$07
        pha
        .byte   $07
        lsr     $07
        pha
        .byte   $07
        lsr     $07
        .byte   $44
        .byte   $07
        lsr     $07
        .byte   $44
        .byte   $07
        .byte   $43
        .byte   $07
        .byte   $44
        .byte   $07
        .byte   $3F
        .byte   $07
        .byte   $3C
        .byte   $13
        brk
        brk
        .byte   $80
        .byte   $80
        and     #$82
        .byte   $07
        bit     $2B13
        .byte   $13
        and     #$13
        .byte   $27
        .byte   $13
        bit     $2013
        .byte   $13
        brk
        .byte   $04
        brk
        brk
        .byte   $80
        pha
        and     ($82,x)
        .byte   $03
        and     $3C19,y
        ora     $08A4,y
        .byte   $07
        eor     ($14,x)
        rti

        ora     $1943,y
        lsr     $17
        .byte   $43
        .byte   $17
        lsr     $17
        lsr     a
        .byte   $17
        eor     $17
        pha
        .byte   $17
        jmp     L4617

        .byte   $17
        lsr     a
        .byte   $17
        eor     a:$02
        brk
        .byte   $80
        pha
        and     ($00,x)
        .byte   $04
        .byte   $82
        .byte   $03
        ldy     $08
        .byte   $07
        and     $3C14,y
        ora     $1940,y
        .byte   $43
        .byte   $17
        rti

        .byte   $17
        .byte   $3C
        .byte   $17
        lsr     $17
        eor     ($17,x)
        rol     $3C17,x
        .byte   $17
        rti

        .byte   $17
        .byte   $43
        .byte   $17
        eor     $02
        brk
        brk
        .byte   $80
        pha
        and     ($00,x)
        .byte   $04
        .byte   $82
        .byte   $03
        ldy     $08
        .byte   $07
        and     ($14,x)
        bit     $19
        plp
        ora     $171C,y
        .byte   $1F
        stx     $1F
        .byte   $17
        and     ($86,x)
        and     ($17,x)
        .byte   $22
        .byte   $17
        bit     $17
        and     #$02
        brk
        brk
        .byte   $80
        .byte   $80
        and     #$00
        asl     a
        .byte   $82
        .byte   $07
        .byte   $80
        .byte   $80
        and     #$48
        .byte   $14
        pha
        .byte   $13
        pha
        .byte   $04
        lsr     $06
        pha
        .byte   $07
        lsr     $04
        .byte   $43
        .byte   $14
        .byte   $44
        .byte   $14
        .byte   $44
        .byte   $13
        .byte   $44
        .byte   $04
        .byte   $43
        asl     $44
        .byte   $07
        .byte   $43
        .byte   $04
        rti

        .byte   $14
        eor     ($14,x)
        eor     ($13,x)
        eor     ($04,x)
        .byte   $43
        asl     $44
        .byte   $07
        lsr     $04
        .byte   $43
        .byte   $14
        .byte   $44
        .byte   $14
        .byte   $44
        .byte   $13
        .byte   $44
        .byte   $04
        lsr     $06
        pha
        .byte   $07
        eor     #$04
        lsr     $14
        pha
        .byte   $14
        pha
        .byte   $13
        pha
        .byte   $04
        eor     #$06
        pha
        .byte   $07
        lsr     $04
        eor     #$14
        lsr     $14
        lsr     $13
        lsr     $04
        pha
        asl     $46
        .byte   $07
        .byte   $44
        .byte   $04
        rti

        .byte   $14
        eor     ($14,x)
        eor     ($13,x)
        eor     ($84,x)
        .byte   $43
        .byte   $14
        .byte   $43
        .byte   $13
        .byte   $43
        sty     $44
        .byte   $14
        .byte   $44
        .byte   $13
        .byte   $44
        sty     $46
        .byte   $14
        lsr     $13
        lsr     $84
        pha
        .byte   $14
        pha
        .byte   $13
        pha
        sty     $46
        .byte   $14
        lsr     $13
        .byte   $43
        sty     $44
        .byte   $14
        .byte   $44
        .byte   $13
        .byte   $44
        sty     $43
        .byte   $14
        .byte   $43
        .byte   $13
        rti

        sty     $41
        .byte   $13
        brk
        .byte   $03
        .byte   $44
        .byte   $07
        .byte   $43
        .byte   $07
        eor     ($07,x)
        rti

        .byte   $07
        and     $3C07,x
        .byte   $07
        eor     a:$04
        .byte   $04
        brk
        brk
        .byte   $82
        .byte   $07
        .byte   $80
        .byte   $80
        and     #$00
        .byte   $04
        .byte   $3C
        .byte   $14
        brk
        .byte   $04
        .byte   $3C
        .byte   $14
        brk
        .byte   $04
        .byte   $3C
        .byte   $14
        brk
        .byte   $04
        .byte   $3C
        .byte   $14
        brk
        .byte   $04
        and     a:$14,x
        .byte   $04
        and     a:$14,x
        .byte   $04
        .byte   $3C
        .byte   $14
        brk
        .byte   $04
        .byte   $3C
        .byte   $14
        brk
        .byte   $04
        .byte   $3C
        .byte   $14
        brk
        .byte   $04
        .byte   $3C
        .byte   $14
        brk
        .byte   $04
        and     a:$14,x
        .byte   $04
        and     a:$14,x
        .byte   $04
        .byte   $3F
        .byte   $14
        brk
        .byte   $04
        .byte   $3F
        .byte   $14
        brk
        .byte   $04
        eor     ($14,x)
        brk
        .byte   $04
        eor     ($14,x)
        brk
        .byte   $04
        .byte   $3C
        .byte   $14
        brk
        .byte   $04
        .byte   $3C
        .byte   $14
        brk
        .byte   $04
        eor     ($14,x)
        brk
        .byte   $04
        eor     ($14,x)
        brk
        .byte   $04
        and     a:$14,x
        .byte   $04
        and     a:$14,x
        .byte   $04
        .byte   $3C
        .byte   $14
        brk
        .byte   $04
        .byte   $3C
        .byte   $14
        brk
        .byte   $04
        .byte   $3C
        .byte   $14
        brk
        .byte   $04
        .byte   $3C
        .byte   $14
        brk
        .byte   $04
        and     a:$14,x
        .byte   $04
        and     a:$14,x
        .byte   $04
        .byte   $3F
        .byte   $14
        brk
        .byte   $04
        .byte   $3F
        .byte   $14
        brk
        .byte   $04
        eor     ($14,x)
        brk
        .byte   $04
        eor     ($14,x)
        brk
        .byte   $04
        .byte   $3C
        .byte   $14
        brk
        .byte   $04
        .byte   $3C
        .byte   $14
        brk
        .byte   $04
        eor     ($14,x)
        brk
        .byte   $04
        eor     ($14,x)
        brk
        .byte   $04
        and     a:$14,x
        .byte   $04
        and     a:$14,x
        .byte   $04
        .byte   $3C
        .byte   $14
        brk
        .byte   $04
        .byte   $3C
        .byte   $14
        brk
        .byte   $02
        pha
        .byte   $07
        lsr     $07
        .byte   $44
        .byte   $07
        .byte   $43
        .byte   $07
        eor     ($07,x)
        rti

        .byte   $07
        brk
        .byte   $03
        .byte   $3C
        .byte   $04
        brk
        .byte   $04
        brk
        brk
        .byte   $82
        .byte   $07
        .byte   $80
        .byte   $80
        and     #$29
        .byte   $04
        sec
        .byte   $14
        bit     $04
        sec
        .byte   $14
        and     #$04
        sec
        .byte   $14
        bit     $04
        sec
        .byte   $14
        .byte   $2B
        .byte   $04
        .byte   $3A
        .byte   $14
        and     $04
        .byte   $3A
        .byte   $14
        plp
        .byte   $04
        .byte   $3A
        .byte   $14
        bit     $04
        .byte   $3A
        .byte   $14
        and     #$04
        sec
        .byte   $14
        bit     $04
        sec
        .byte   $14
        .byte   $2B
        .byte   $04
        .byte   $3A
        .byte   $14
        and     $04
        .byte   $3A
        .byte   $14
        bit     $3C04
        .byte   $14
        .byte   $27
        .byte   $04
        .byte   $3C
        .byte   $14
        rol     $3D04
        .byte   $14
        and     #$04
        and     $2914,x
        .byte   $04
        sec
        .byte   $14
        bit     $04
        sec
        .byte   $14
        .byte   $22
        .byte   $04
        and     $2914,x
        .byte   $04
        and     $2B14,x
        .byte   $04
        .byte   $3A
        .byte   $14
        and     $04
        .byte   $3A
        .byte   $14
        plp
        .byte   $04
        .byte   $3A
        .byte   $14
        bit     $04
        .byte   $3A
        .byte   $14
        and     #$04
        sec
        .byte   $14
        bit     $04
        sec
        .byte   $14
        .byte   $2B
        .byte   $04
        .byte   $3A
        .byte   $14
        and     $04
        .byte   $3A
        .byte   $14
        bit     $3C04
        .byte   $14
        .byte   $27
        .byte   $04
        .byte   $3C
        .byte   $14
        rol     $3D04
        .byte   $14
        and     #$04
        and     $2914,x
        .byte   $04
        sec
        .byte   $14
        bit     $04
        sec
        .byte   $14
        .byte   $22
        .byte   $04
        and     $2914,x
        .byte   $04
        and     $2B14,x
        .byte   $04
        .byte   $3A
        .byte   $14
        and     $04
        .byte   $3A
        .byte   $14
        plp
        .byte   $04
        .byte   $3A
        .byte   $14
        bit     $04
        .byte   $3A
        .byte   $14
        and     #$07
        .byte   $2B
        .byte   $07
        bit     $2E07
        .byte   $07
        bmi     L6D1D
        and     ($07),y
        .byte   $34
        .byte   $07
        and     $07,x
        .byte   $37
L6D1D:  .byte   $07
        sec
        .byte   $07
        .byte   $3A
        .byte   $07
        .byte   $3C
        .byte   $07
        brk
        .byte   $02
        and     #$04
        brk
        .byte   $04
        brk
        brk
        .byte   $80
        .byte   $14
        rol     $0382
        ldy     $10
        ora     $46
        .byte   $14
        lsr     $14
        lsr     $14
        lsr     $09
        lsr     $09
        lsr     $14
        lsr     $14
        lsr     $14
        lsr     $09
        lsr     $09
        lsr     $14
        lsr     $14
        lsr     $14
        lsr     $09
        lsr     $09
        lsr     $14
        lsr     $14
        lsr     $14
        lsr     $09
        lsr     $09
        .byte   $47
        ldy     $46
        .byte   $14
        lsr     $14
        lsr     $14
        lsr     $14
        lsr     $14
        lsr     $14
        lsr     $09
        lsr     $09
        .byte   $47
        ldy     $46
        .byte   $14
        lsr     $14
        lsr     $14
        .byte   $47
        ldy     $46
        .byte   $14
        .byte   $47
        ldy     $46
        .byte   $14
        .byte   $47
        ldy     $46
        .byte   $14
        .byte   $47
        ldy     $46
        .byte   $14
        lsr     $84
        .byte   $44
        .byte   $14
        .byte   $42
        .byte   $14
        eor     ($14,x)
        .byte   $3F
        .byte   $13
        .byte   $4B
        .byte   $03
        lsr     $02
        lsr     $84
        .byte   $44
        .byte   $14
        .byte   $42
        .byte   $14
        eor     ($14,x)
        .byte   $3F
        .byte   $14
        .byte   $82
        ora     $46
        .byte   $14
        lsr     $14
        lsr     $14
        ldy     $10
        .byte   $03
        .byte   $47
        ora     #$46
        ora     #$46
        .byte   $04
        .byte   $47
        ora     #$46
        ora     #$46
        .byte   $04
        .byte   $47
        ora     #$46
        ora     #$46
        .byte   $04
        .byte   $47
        ora     #$46
        ora     #$46
        .byte   $04
        lsr     a
        .byte   $42
        lsr     $03
        .byte   $4B
        .byte   $04
        lsr     a
        .byte   $04
        .byte   $4B
        .byte   $04
        lsr     a
        .byte   $04
        .byte   $4B
        .byte   $04
        lsr     a
        .byte   $04
        .byte   $4B
        .byte   $04
        lsr     a
        .byte   $04
        .byte   $4B
        .byte   $13
        lsr     $13
        .byte   $3F
        .byte   $13
        brk
        brk
        .byte   $80
        .byte   $14
        rol     $0382
        ldy     $10
        ora     $00
        .byte   $02
        .byte   $42
        .byte   $14
        .byte   $42
        .byte   $14
        .byte   $42
        .byte   $14
        .byte   $42
        ora     #$42
        ora     #$3F
        .byte   $14
        .byte   $3F
        .byte   $14
        .byte   $3F
        .byte   $14
        .byte   $3F
        ora     #$3F
        ora     #$3F
        .byte   $14
        .byte   $3F
        .byte   $14
        .byte   $3F
        .byte   $14
        .byte   $3F
        ora     #$3F
        ora     #$38
        ldy     $36
        .byte   $14
        rol     $14,x
        rol     $14,x
        rol     $14,x
        rol     $14,x
        rol     $14,x
        rol     $09,x
        rol     $09,x
        sec
        ldy     $36
        .byte   $14
        rol     $14,x
        rol     $14,x
        sec
        ldy     $36
        .byte   $14
        sec
        ldy     $36
        .byte   $14
        sec
        ldy     $36
        .byte   $14
        sec
        ldy     $36
        .byte   $14
        .byte   $33
        sty     $35
        .byte   $14
        rol     $14,x
        sec
        .byte   $14
        .byte   $3A
        .byte   $13
        .byte   $3B
        .byte   $03
        rol     $3602,x
        sty     $35
        .byte   $14
        .byte   $3B
        .byte   $04
        sec
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $82
        ora     $3F
        .byte   $14
        .byte   $3F
        .byte   $14
        .byte   $3F
        .byte   $14
        ldy     $10
        .byte   $03
        rol     $3F09,x
        ora     #$3F
        .byte   $14
        rol     $3F09,x
        ora     #$3F
        .byte   $14
        rol     $3F09,x
        ora     #$3F
        .byte   $14
        rol     $3F09,x
        ora     #$3F
        .byte   $14
        .byte   $82
        ora     #$8E
        php
        .byte   $3B
        ora     #$3E
        ora     #$8F
        brk
        .byte   $82
        ora     $0444
        eor     ($04,x)
        .byte   $42
        .byte   $04
        .byte   $44
        .byte   $04
        .byte   $3F
        .byte   $04
        .byte   $3B
        .byte   $04
        .byte   $3A
        .byte   $04
        rol     $04,x
        and     $13,x
        rol     $3613,x
        .byte   $13
        brk
        brk
        .byte   $80
        .byte   $14
        rol     $0382
        ldy     $10
        ora     $00
        ora     ($00,x)
        .byte   $02
        rol     $14,x
        rol     $14,x
        rol     $14,x
        rol     $09,x
        rol     $09,x
        .byte   $82
        ora     $0432
        .byte   $33
        .byte   $04
        rol     a
        .byte   $04
        rol     $2704
        .byte   $04
        rol     a
        .byte   $04
        rol     $3304
        .byte   $04
        .byte   $32
        .byte   $04
        .byte   $27
        .byte   $04
        rol     a
        .byte   $04
        .byte   $27
        .byte   $04
        .byte   $32
        .byte   $04
        .byte   $27
        .byte   $04
        .byte   $32
        .byte   $04
        .byte   $27
        .byte   $04
        rol     $04
        .byte   $27
        .byte   $04
        and     #$04
        rol     a
        .byte   $04
        rol     a
        .byte   $04
        .byte   $2F
        .byte   $04
        rol     $2604
        .byte   $04
        .byte   $27
        .byte   $13
        brk
        .byte   $43
        .byte   $27
        .byte   $04
        and     #$04
        rol     a
        .byte   $04
        bit     $2E04
        .byte   $04
        .byte   $2F
        .byte   $04
        .byte   $32
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $43
        .byte   $22
        .byte   $04
        .byte   $23
        .byte   $04
        rol     $04
        .byte   $27
        .byte   $04
        and     #$04
        rol     a
        .byte   $04
        bit     $2E04
        .byte   $04
        .byte   $32
        .byte   $04
        .byte   $33
        .byte   $04
        and     $04,x
        rol     $04,x
        sec
        .byte   $04
        .byte   $3A
        .byte   $04
        .byte   $3B
        .byte   $04
        rol     $2F04,x
        .byte   $04
        bit     $2E04
        .byte   $04
        and     #$04
        rol     a
        .byte   $04
        rol     $04
        .byte   $27
        .byte   $04
        .byte   $23
        .byte   $04
        .byte   $22
        .byte   $13
        .byte   $22
        .byte   $13
        .byte   $27
        .byte   $13
        brk
        brk
        .byte   $80
        .byte   $14
        rol     $0D82
        .byte   $3F
        .byte   $14
        .byte   $3F
        ora     #$3F
        ora     #$3F
        .byte   $14
        .byte   $3F
        .byte   $14
        rol     $3F84,x
        .byte   $14
        .byte   $3F
        .byte   $14
        .byte   $3F
        .byte   $14
        .byte   $3F
        .byte   $14
        .byte   $3F
        ora     #$3F
        ora     #$3F
        .byte   $14
        .byte   $3F
        .byte   $14
        rol     $3F84,x
        .byte   $14
        .byte   $3F
        .byte   $14
        .byte   $3F
        .byte   $14
        .byte   $42
        sty     $3F
        .byte   $14
        .byte   $3F
        .byte   $14
        .byte   $3F
        ora     #$3F
        ora     #$3E
        sty     $3F
        .byte   $14
        .byte   $3F
        .byte   $14
        .byte   $3F
        ora     #$3F
        ora     #$44
        sty     $3F
        .byte   $14
        .byte   $3F
        .byte   $14
        .byte   $3F
        ora     #$3F
        ora     #$46
        sty     $3F
        .byte   $14
        .byte   $3F
        .byte   $14
        .byte   $3F
        ora     #$3F
        ora     #$47
        sty     $3F
        .byte   $14
        .byte   $3F
        .byte   $14
        lsr     $09
        lsr     a
        ora     #$82
        .byte   $0F
        .byte   $4B
        .byte   $14
        lsr     a
        .byte   $14
        .byte   $47
        .byte   $14
        .byte   $44
        .byte   $14
        lsr     $14
        .byte   $42
        .byte   $14
        eor     ($14,x)
        rol     $3F14,x
        .byte   $13
        .byte   $42
        .byte   $13
        lsr     $13
        lsr     a
        .byte   $13
        .byte   $4B
        .byte   $13
        brk
        .byte   $44
        .byte   $3F
        ora     #$3F
        .byte   $03
        brk
        brk
        .byte   $80
        .byte   $14
        rol     $0D82
        .byte   $3A
        .byte   $14
        .byte   $3A
        ora     #$3A
        ora     #$3A
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3B
        sty     $3A
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3A
        ora     #$3A
        ora     #$3A
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3B
        sty     $3A
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3B
        sty     $3A
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3A
        ora     #$3A
        ora     #$3B
        sty     $3A
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3A
        ora     #$3A
        ora     #$3E
        sty     $3A
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3A
        ora     #$3A
        ora     #$38
        sty     $3A
        .byte   $14
        .byte   $3A
        .byte   $14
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
