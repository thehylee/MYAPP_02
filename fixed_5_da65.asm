; da65 V2.19 - Git 2fa92f9
; Created:    2026-12-25 03:03:16
; Input file: rom\fixed_5.bin
; Page:       1


        .setcpu "6502"

L0000           := $0000
L0100           := $0100
L6000           := $6000
L6040           := $6040
L829B           := $829B
LA945           := $A945
LBC16           := $BC16
LCAF3           := $CAF3
LCB05           := $CB05
LCC7C           := $CC7C
LCD50           := $CD50
LE0F9           := $E0F9
LE10C           := $E10C
LE145           := $E145
LE21B           := $E21B
LE396           := $E396
LE412           := $E412
LE41D           := $E41D
LE4EE           := $E4EE
LE56F           := $E56F
LE57A           := $E57A
LE651           := $E651
LE659           := $E659
LEB1D           := $EB1D
LF14C           := $F14C
LF37E           := $F37E
        .byte   $D2
        .byte   $73
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        brk
        .byte   $04
        .byte   $41
LD005:  ora     ($02,x)
        .byte   $03
        .byte   $07
        .byte   $0B
        .byte   $0F
        .byte   $0F
        .byte   $73
        .byte   $93
        .byte   $B7
        .byte   $D2
        cpx     a:$4A
        .byte   $0F
        ldy     #$E0
        cpx     $0204
        lsr     a
        stx     $FA41
        .byte   $80
        rts

        rti

        .byte   $D2
        beq     LD023
LD023:  bpl     LD005
        .byte   $92
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        eor     #$25
        ora     ($10,x)
        bpl     LD042
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
        .byte   $0F
LD042:  .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        brk
        brk
        ldy     #$00
        cpx     $0202
        lsr     a
        stx     $0341
        .byte   $80
        rts

        .byte   $07
        .byte   $D2
        .byte   $0B
        .byte   $93
        .byte   $0B
        ldy     #$E0
        cpx     $0204
        lsr     a
        stx     $6F41
        .byte   $80
        rts

        rti

        .byte   $D2
        .byte   $4F
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        brk
        .byte   $04
        .byte   $41
LD095:  brk
        ora     ($02,x)
        .byte   $03
        .byte   $07
        .byte   $0B
        .byte   $0B
        .byte   $4F
        .byte   $6F
        .byte   $93
        .byte   $D2
        cpx     a:$4A
        .byte   $0B
        ldy     #$E0
        cpx     $0204
        lsr     a
        stx     $FA41
        .byte   $80
        rts

        rti

        .byte   $D2
        beq     LD0B3
LD0B3:  bpl     LD095
        .byte   $92
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        eor     #$25
        ora     ($10,x)
        bpl     LD0CE
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
LD0CE:  .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $0B
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        brk
        brk
        ldy     #$00
        cpx     $0201
        lsr     a
        stx     $0720
        .byte   $80
        rts

        .byte   $07
        .byte   $D2
        .byte   $07
        .byte   $8F
        .byte   $07
        ldy     #$E0
        cpx     $0204
        lsr     a
        stx     $6B20
        .byte   $80
        rts

        rti

        .byte   $D2
        .byte   $2B
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        brk
        .byte   $04
        .byte   $20
LD125:  brk
        ora     ($02,x)
        .byte   $03
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $2B
        .byte   $6B
        .byte   $8F
        .byte   $D2
        cpx     a:$4A
        .byte   $07
        ldy     #$E0
        cpx     $0204
        lsr     a
        stx     $FA20
        .byte   $80
        rts

        rti

        .byte   $D2
        beq     LD143
LD143:  bpl     LD125
        .byte   $92
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        eor     #$25
        ora     ($10,x)
        bpl     LD15A
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
LD15A:  .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        brk
        brk
        ldy     #$00
        cpx     $0202
        lsr     a
        stx     $0320
        .byte   $80
        rts

        .byte   $03
        .byte   $D2
        .byte   $03
        .byte   $6B
        .byte   $03
        ldy     #$E0
        cpx     $0204
        lsr     a
        stx     $6720
        .byte   $80
        rts

        rti

        .byte   $D2
        .byte   $07
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        brk
        .byte   $04
        .byte   $20
LD1B5:  brk
        ora     ($02,x)
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $07
        .byte   $67
        .byte   $6B
        .byte   $D2
        cpx     a:$4A
        .byte   $03
        ldy     #$E0
        cpx     $0204
        lsr     a
        stx     $FA20
        .byte   $80
        rts

        rti

        .byte   $D2
        beq     LD1D3
LD1D3:  bpl     LD1B5
        .byte   $92
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        eor     #$25
        ora     ($10,x)
        bpl     LD1E6
        .byte   $03
        .byte   $03
        .byte   $03
LD1E6:  .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        brk
        brk
        ldy     #$00
        cpx     $0202
        lsr     a
        stx     $0220
        .byte   $80
        rts

        .byte   $02
        .byte   $D2
        .byte   $02
        .byte   $67
        .byte   $02
        ldy     #$E0
        cpx     $0204
        lsr     a
        stx     $4320
        .byte   $80
        rts

        rti

        .byte   $D2
        .byte   $03
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        brk
        .byte   $04
        .byte   $20
LD245:  brk
        ora     ($02,x)
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $03
        .byte   $43
        .byte   $67
        .byte   $D2
        cpx     a:$4A
        .byte   $02
        ldy     #$E0
        cpx     $0204
        lsr     a
        stx     $FA20
        .byte   $80
        rts

        rti

        .byte   $D2
        beq     LD263
LD263:  bpl     LD245
        .byte   $92
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        eor     #$25
        ora     ($10,x)
        bpl     LD275
        .byte   $02
        .byte   $02
LD275:  .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        .byte   $02
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        brk
        brk
        ldy     #$00
        cpx     $0102
        lsr     a
        stx     $0120
        .byte   $80
        rts

        ora     ($D2,x)
        ora     ($63,x)
        ora     ($A0,x)
        cpx     #$EC
        .byte   $04
        .byte   $02
        lsr     a
        stx     $0320
        .byte   $80
        rts

        rti

        .byte   $D2
        .byte   $02
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        brk
        .byte   $04
        .byte   $20
LD2D5:  brk
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        .byte   $02
        .byte   $03
        .byte   $63
        .byte   $D2
        cpx     a:$4A
        ora     ($A0,x)
        cpx     #$EC
        .byte   $04
        .byte   $02
        lsr     a
        stx     $FA20
        .byte   $80
        rts

        rti

        .byte   $D2
        beq     LD2F3
LD2F3:  bpl     LD2D5
        .byte   $92
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        eor     #$25
        ora     ($10,x)
        bpl     LD304
        .byte   $01
LD304:  ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        brk
        brk
        ldy     #$00
        cpx     $0102
        lsr     a
        stx     $0120
        .byte   $80
        rts

        ora     ($D2,x)
        ora     ($23,x)
        ora     ($A0,x)
        cpx     #$EC
        .byte   $04
        .byte   $02
        lsr     a
        stx     $0220
        .byte   $80
        rts

        rti

        .byte   $D2
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     (L0000,x)
        .byte   $04
        .byte   $20
LD365:  brk
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($02,x)
        .byte   $23
        .byte   $D2
        cpx     a:$4A
        ora     ($A0,x)
        cpx     #$EC
        .byte   $04
        .byte   $02
        lsr     a
        stx     $FA20
        .byte   $80
        rts

        rti

        .byte   $D2
        beq     LD383
LD383:  bpl     LD365
        .byte   $92
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        eor     #$25
        ora     ($10,x)
        bpl     LD394
        .byte   $01
LD394:  ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        ldy     #$00
        cpx     a:$02
        lsr     a
        stx     a:$20
        .byte   $80
        rts

        brk
        .byte   $D2
        brk
        .byte   $02
        brk
        ldy     #$E0
        cpx     $0204
        lsr     a
        stx     $0120
        .byte   $80
        rts

        rti

        .byte   $D2
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        .byte   $04
        .byte   $20
LD3F5:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        ora     ($02,x)
        .byte   $D2
        cpx     a:$4A
        brk
        ldy     #$E0
        cpx     $0204
        lsr     a
        stx     $FA20
        .byte   $80
        rts

        rti

        .byte   $D2
        beq     LD413
LD413:  bpl     LD3F5
        .byte   $92
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        eor     #$25
        ora     ($10,x)
        bpl     LD423
LD423:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        ldy     #$00
        cpx     a:$02
        lsr     a
        stx     a:$20
        .byte   $80
        rts

        brk
        .byte   $D2
        brk
        and     (L0000,x)
        ldy     #$E0
        cpx     $0204
        lsr     a
        stx     a:$20
        .byte   $80
        rts

        rti

        .byte   $D2
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        .byte   $04
        .byte   $20
LD485:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        and     ($D2,x)
LD490:  cpx     a:$4A
        brk
        ldy     #$E0
        cpx     $0204
        lsr     a
        stx     $FA20
        .byte   $80
        rts

        rti

        .byte   $D2
        beq     LD4A3
LD4A3:  bpl     LD485
        .byte   $92
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        eor     #$25
        ora     ($10,x)
        bpl     LD4B3
LD4B3:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        ldy     #$00
        cpx     a:$02
        lsr     a
        stx     a:$20
        .byte   $80
        rts

        brk
        .byte   $D2
        brk
        brk
        brk
        ldy     #$E0
        cpx     $0204
        lsr     a
        stx     a:$20
        .byte   $80
        rts

        rti

        .byte   $D2
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        .byte   $04
        .byte   $20
LD515:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        .byte   $D2
        cpx     a:$4A
        brk
        ldy     #$E0
        cpx     $0204
        lsr     a
        stx     $FA20
        .byte   $80
        rts

        rti

        .byte   $D2
        beq     LD533
LD533:  bpl     LD515
        .byte   $92
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        eor     #$25
        ora     ($10,x)
        bpl     LD543
LD543:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        lda     a:$C1
        beq     LD55A
        jsr     LD55B
LD55A:  rts

LD55B:  jsr     LCAF3
        lda     $29
        ora     $2A
        and     #$01
        bne     LD567
        rts

LD567:  lda     #$16
        jsr     LE659
        lda     $29
        and     #$01
        beq     LD57A
        lda     #$00
        sta     $0619
        clv
        bvc     LD57F
LD57A:  lda     #$01
        sta     $0619
LD57F:  lda     #$00
        sta     $77
        sta     $78
        ldy     $0619
        lda     $0618
        sec
        sbc     $CB3E,y
        cmp     #$30
        bcs     LD598
        lda     #$14
        jmp     LE659

LD598:  sta     $0618
        sei
        lda     a:$C1
        sec
        sbc     $CB3E,y
        sta     a:$C1
        cli
        lda     $CB3A,y
        sta     $0B
        lda     $4E
        ora     $4F
        bne     LD5B5
        jmp     LCB05

LD5B5:  jmp     LA945

        php
        sei
        lda     L6000
        lda     $6080
        plp
        rts

        php
        sei
        lda     L6000
        lda     $6090
        plp
        rts

        sta     $04
        sty     $06
        ldy     #$00
LD5D2:  lda     (L0000),y
        sta     ($02),y
        inc     $02
        lda     $05
        sta     ($02),y
        iny
        cpy     $04
        bcc     LD5D2
        ldy     $06
        rts

        sta     $04
        sty     $06
        php
        sei
        lda     L6000
        lda     $754F
        lda     $60B0
        lda     $7540
        lda     $7541
        lda     $7551
        lda     $6090
        plp
        ldy     #$00
LD602:  lda     (L0000),y
        beq     LD614
        cmp     #$F0
        bcc     LD60E
        lda     #$00
        beq     LD614
LD60E:  and     #$0F
        clc
        adc     $6505
LD614:  sta     ($02),y
        inc     $02
        lda     (L0000),y
        beq     LD629
        cmp     #$F0
        bcc     LD624
        lda     #$00
        beq     LD629
LD624:  .byte   $29
LD625:  bvs     *+26
        adc     #$70
LD629:  sta     ($02),y
        iny
        cpy     $04
        bcc     LD602
        ldy     $06
        rts

        sta     $04
        sty     $06
        ldy     #$00
LD639:  lda     (L0000),y
        sta     ($02),y
        iny
        lda     (L0000),y
        sta     ($02),y
        iny
        dec     $04
        bne     LD639
        ldy     $06
        rts

        sta     $04
        sty     $06
        ldy     #$00
        lda     $04
        sta     ($02),y
        iny
        lda     $05
        sta     ($02),y
        ldy     $06
        rts

LD65C:  ldy     #$00
        lda     (L0000),y
LD660:  sta     ($02),y
        inc     $02
        lda     $05
        sta     ($02),y
        iny
        lda     (L0000),y
        cmp     #$FF
        bne     LD660
        rts

        asl     a
        tay
        php
        sei
        lda     L6000
        lda     $754F
        lda     $6090
        lda     $7541
        lda     $7543
        lda     $7552
        lda     $6090
        plp
        lda     $4040,y
LD68D:  sta     L0000
        lda     $4041,y
        sta     $01
        ldy     #$00
LD696:  lda     (L0000),y
        beq     LD6B9
        sta     $02
        iny
        lda     (L0000),y
        sta     $03
        iny
        lda     (L0000),y
        sta     $05
        tya
        sec
        adc     L0000
        sta     L0000
        lda     $01
        adc     #$00
        sta     $01
        jsr     LD65C
        iny
        jmp     LD696

LD6B9:  rts

        bpl     LD6C1
        eor     #$FF
        clc
        adc     #$01
LD6C1:  rts

        lda     #$10
        sta     $1C
        lda     #$00
        sta     $1B
        lda     #$00
        tax
        tay
LD6CE:  sta     ($1B),y
        iny
        bne     LD6CE
        inc     $1C
        inx
        cpx     #$10
        bne     LD6CE
        rts

        lda     $25
        sta     $23
        lda     $26
        sta     $24
        sta     $281B
        lda     $2818
        sta     $25
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        sta     $26
        lda     $27
        eor     #$FF
        and     $25
        sta     $29
        lda     $28
        eor     #$FF
        and     $26
        sta     $2A
        lda     $23
        ora     $25
        sta     $27
        lda     $24
        ora     $26
        sta     $28
        rts

        pha
        txa
        pha
        tya
        pha
        lda     $4000
        sta     $0D
        cld
        sta     $280B
        lda     $2808
        sta     $0700
        bpl     LD745
        and     #$40
        bne     LD742
        inc     $AC
        inc     $09
        inc     $13
        bne     LD732
        inc     $14
LD732:  inc     $0F
        bne     LD738
        inc     $10
LD738:  lda     $0F
        and     #$07
        sta     $12
        and     #$03
        sta     $11
LD742:  jmp     LD7D4

LD745:  and     #$40
        bne     LD76C
        lda     $09
        bpl     LD750
        jmp     L829B

LD750:  sta     $3000
        inc     $09
        jsr     LD810
        inc     $13
        inc     $0F
        bne     LD762
        inc     $14
        inc     $10
LD762:  lda     $0F
        and     #$07
        sta     $12
        and     #$03
        sta     $11
LD76C:  lda     $08BC
        sta     a:$C0
        jsr     LF37E
        lda     a:$C1
        cmp     #$0A
        bcc     LD788
        lda     #$09
        sta     a:$C1
        sta     $51
        lda     #$39
        clv
        bvc     LD78A
LD788:  ora     #$30
LD78A:  sta     $0618
        lda     a:$C1
        cmp     $51
        beq     LD7A0
        sta     $51
        bcc     LD7A0
        jsr     LBC16
        lda     #$13
        jsr     LE659
LD7A0:  lda     $52
        eor     #$80
        and     a:$C7
        bpl     LD7B1
        ldy     #$00
        jsr     LF14C
        jsr     LBC16
LD7B1:  lda     $53
        eor     #$80
        and     a:$C8
        bpl     LD7C2
        ldy     #$02
        jsr     LF14C
        jsr     LBC16
LD7C2:  lda     a:$C7
        sta     $52
        asl     a
        lda     a:$C8
        sta     $53
        ror     a
        lsr     a
        lsr     a
        and     #$30
        sta     $0E
LD7D4:  jsr     LE651
        jsr     LEB1D
        lda     $0D
        bne     LD7F6
        php
        sei
        lda     L6000
        lda     $754F
        lda     $60B0
        lda     $7542
        lda     $7543
        lda     $7553
        lda     $60B0
        plp
LD7F6:  lda     $0E
        sta     $3C00
LD7FB:  sta     $280B
        lda     $2808
        sta     $58
        and     #$40
        beq     LD7FB
        sta     $3800
        pla
        tay
        pla
        tax
        pla
        rti

LD810:  lda     L6000
        lda     $06A2
        bne     LD81E
        jsr     LD85D
        clv
        bvc     LD85C
LD81E:  cmp     #$03
        bne     LD841
        lda     $754F
        lda     $6090
        lda     $7541
        lda     $7543
        lda     $7552
        lda     $6090
        jsr     LD8CA
        lda     #$00
        sta     $06A2
        lda     #$00
        sta     $06A3
LD841:  lda     $06A2
        cmp     #$01
        bne     LD85C
        ldy     #$00
LD84A:  lda     #$00
        sta     $2000,y
        iny
        bne     LD84A
        lda     #$01
        sta     $06A3
        lda     #$02
        sta     $06A2
LD85C:  rts

LD85D:  lda     $754F
        sta     $B8
        lda     $6090
        sta     $BC
        lda     $7541
        sta     $BA
        lda     $7543
        sta     $BB
        lda     $7553
        sta     $B9
        lda     $6090
        sta     $BD
        jsr     LE0F9
        jsr     LD8CA
        lda     $08
        cmp     #$FB
        beq     LD8BD
        cmp     #$EF
        beq     LD8BD
        jsr     LE145
        jsr     LE396
        jsr     LE21B
        lda     $0F
        and     #$03
        bne     LD8A0
        jsr     LE412
        clv
        bvc     LD8B7
LD8A0:  cmp     #$01
        bne     LD8AA
        jsr     LE41D
        clv
        bvc     LD8B7
LD8AA:  cmp     #$02
        bne     LD8B4
        jsr     LE56F
        clv
        bvc     LD8B7
LD8B4:  jsr     LE57A
LD8B7:  jsr     LE4EE
        jsr     LE10C
LD8BD:  lda     $08
        cmp     #$F8
        bne     LD8C9
        jsr     LCC7C
        jsr     LCD50
LD8C9:  rts

LD8CA:  lda     $07
        beq     LD8E8
        asl     a
        tay
        lda     LD8E7,y
        sta     $5A
        lda     LD8E8,y
        sta     $5B
        ldy     #$00
LD8DC:  lda     ($5A),y
        sta     $2000,y
        iny
        bne     LD8DC
        lda     #$00
        .byte   $85
LD8E7:  .byte   $07
LD8E8:  rts

        sbc     $F9D8,y
        cmp     LDAF9,y
        sbc     $F9DB,y
        .byte   $DC
        sbc     $F9DD,y
        dec     LDFF9,x
        brk
        cpx     #$1C
        .byte   $03
        and     $49
        .byte   $92
        ldx     $B7,y
        .byte   $DB
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        cpx     #$A0
        dec     $DB,x
        asl     $8D
        eor     #$42
        eor     #$49
        .byte   $92
        eor     ($F4,x)
        cpx     #$00
        cpx     $C3
        .byte   $03
        .byte   $17
        clc
        sed
        cpx     #$8D
        eor     (L0000,x)
        brk
        brk
        brk
        .byte   $92
        eor     #$00
        .byte   $03
        jsr     L6040
        ldy     #$64
        sty     $8E
        eor     ($B1,x)
        dec     $49,x
        dey
        .byte   $DB
LD938:  brk
        brk
        cpx     $C3
        .byte   $03
        .byte   $17
        bpl     LD938
        cpx     #$8D
        .byte   $64
        ldy     $4108
        sta     ($60,x)
        ldy     #$00
        .byte   $FF
        cpx     #$A0
        .byte   $FA
        dec     $06,x
        eor     #$8D
        eor     ($8D,x)
        sta     $9249
        .byte   $DB
        brk
        brk
        brk
        ldy     #$E0
        cpx     $0604
        lsr     a
        stx     $B249
        dec     $49,x
        .byte   $92
        .byte   $FF
        .byte   $80
        brk
        jsr     L6000
        .byte   $80
        ldy     #$C0
        cpx     #$00
        eor     ($6A,x)
        stx     a:L0000
        .byte   $03
        .byte   $02
        and     $FF
        brk
        brk
        eor     ($A0,x)
        cpx     #$E9
        .byte   $F7
        .byte   $DB
        brk
LD984:  brk
        brk
        brk
        brk
        cpx     #$00
        cpx     #$00
        brk
        ora     #$0C
        .byte   $54
        sta     LDBBE,y
        brk
        brk
        brk
        brk
        brk
        .byte   $1C
        brk
        .byte   $4B
        brk
        brk
        ora     ($06,x)
        .byte   $0B
        .byte   $53
        .byte   $B7
        .byte   $DB
        brk
        brk
        brk
        brk
        brk
        .byte   $03
        brk
        .byte   $FF
        .byte   $03
        cpx     #$6D
        bcc     LD984
        cmp     LDBFE,y
        brk
        brk
        brk
        brk
        brk
        .byte   $FC
        brk
        cpy     #$00
        brk
        .byte   $42
        .byte   $82
        .byte   $C3
        .byte   $EB
        .byte   $D3
        .byte   $DB
        brk
        brk
        brk
        brk
        brk
        .byte   $E3
        brk
        .byte   $4B
        brk
        brk
        asl     a
        .byte   $12
        asl     $5B,x
        .byte   $BB
        .byte   $DB
        brk
        brk
        brk
LD9D6:  brk
        brk
        .byte   $17
        dec     $A0,x
        brk
        brk
        eor     $AC
        beq     LD9D6
        .byte   $FA
        .byte   $FF
        brk
        brk
        brk
        brk
        brk
        sty     $02D6
        brk
        brk
        and     $49
        .byte   $92
        ldx     $B7,y
        .byte   $DB
        brk
        brk
        brk
        brk
        brk
        brk
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        brk
        brk
        ldy     #$01
        cpx     $0302
        lsr     a
        stx     $0741
        .byte   $80
        rts

        .byte   $0B
        .byte   $D2
        .byte   $0F
        .byte   $FF
        .byte   $13
        ldy     #$E0
        cpx     $0204
        lsr     a
        stx     LDB41
        .byte   $80
        rts

        rti

        .byte   $D2
        .byte   $97
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        brk
        .byte   $04
        .byte   $41
LDA4C:  ora     ($02,x)
        .byte   $03
        .byte   $07
        .byte   $0B
        .byte   $0F
        .byte   $13
        .byte   $97
        .byte   $DB
        .byte   $FF
        .byte   $D2
        cpx     a:$4A
        .byte   $13
        ldy     #$E0
        cpx     $0204
        lsr     a
        stx     $FA41
        .byte   $80
        rts

        rti

        .byte   $D2
        beq     LDA6A
LDA6A:  bpl     LDA4C
        .byte   $92
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        eor     #$25
        ora     ($10,x)
        bpl     LDA8D
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
LDA84:  .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        brk
        cpx     #$00
        brk
LDA8D:  ora     #$0C
        .byte   $54
        sta     LDBBE,y
        brk
        brk
        brk
        brk
        brk
        .byte   $1C
        brk
        .byte   $4B
        brk
        brk
        ora     ($06,x)
        .byte   $0B
        .byte   $53
        .byte   $B7
        .byte   $DB
        brk
        brk
        brk
        brk
        brk
        .byte   $03
        brk
        .byte   $FF
        .byte   $03
        cpx     #$6D
        bcc     LDA84
        cmp     LDBFE,y
        brk
        brk
        brk
        brk
        brk
        .byte   $FC
        brk
        cpy     #$00
        brk
        .byte   $42
        .byte   $82
        .byte   $C3
        .byte   $EB
        .byte   $D3
        .byte   $DB
        brk
        brk
        brk
        brk
        brk
        .byte   $E3
        brk
        .byte   $4B
        brk
        brk
        asl     a
        .byte   $12
        asl     $5B,x
        .byte   $BB
        .byte   $DB
        brk
        brk
        brk
LDAD6:  brk
        brk
        .byte   $17
        brk
        ldy     #$00
        brk
        eor     $AC
        beq     LDAD6
        .byte   $FA
        .byte   $FF
        brk
        brk
        brk
        brk
        brk
        sty     $0200
        brk
        brk
        and     $49
        .byte   $92
        ldx     $B7,y
        .byte   $DB
        brk
        brk
        brk
        brk
        brk
        brk
LDAF9:  brk
        beq     LDB66
        .byte   $DA
        .byte   $DB
        cpy     $4A02
        stx     $4A41
        .byte   $92
        stx     LD625
        beq     LDB0A
LDB0A:  .byte   $92
        .byte   $92
        ldx     $DB,y
        .byte   $92
        .byte   $02
        .byte   $92
        stx     $9292
        .byte   $92
        .byte   $92
        and     $92
        .byte   $92
        brk
        .byte   $92
        .byte   $92
        ldx     $DB,y
        .byte   $92
        .byte   $02
        .byte   $92
        stx     $9292
        .byte   $92
        .byte   $92
        and     $92
        .byte   $92
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        .byte   $92
        brk
        and     L0000
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
LDB41:  brk
        brk
        brk
        .byte   $92
        brk
        and     L0000
        brk
        brk
        lda     ($E0),y
        ldx     $DB,y
        eor     #$A0
        pla
        .byte   $DB
        .byte   $44
        lsr     a
        .byte   $92
        .byte   $02
        and     $E0
        lda     $4A00
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        .byte   $02
        lsr     a
        lsr     a
        and     $25
        and     $25
LDB66:  and     $25
        and     L0000
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        .byte   $02
        lsr     a
        lsr     a
        and     $25
        and     $25
        and     $25
        and     $25
        .byte   $FF
        brk
        brk
        eor     ($A0,x)
        cpx     #$E9
        .byte   $F7
        .byte   $DB
        brk
LDB84:  cpx     $8060
        cpy     #$00
        brk
        .byte   $FF
        brk
        brk
        ora     #$0C
        .byte   $54
        sta     LDBBE,y
        brk
        brk
        brk
        brk
        brk
        .byte   $1C
        .byte   $92
        .byte   $02
        brk
        brk
        ora     ($06,x)
        .byte   $0B
        .byte   $53
        .byte   $B7
        .byte   $DB
        brk
        brk
        brk
        brk
        brk
        .byte   $03
        and     $FF
        .byte   $03
        cpx     #$6D
        bcc     LDB84
        cmp     LDBFE,y
        brk
        brk
        brk
        brk
        brk
        .byte   $FC
        brk
        cpx     #$00
        brk
        .byte   $42
LDBBE:  .byte   $82
        .byte   $C3
        .byte   $EB
        .byte   $D3
        .byte   $DB
        brk
        brk
        brk
        brk
        brk
        .byte   $E3
        brk
        .byte   $93
        brk
        brk
        asl     a
        .byte   $12
        asl     $5B,x
        .byte   $BB
        .byte   $DB
        brk
        brk
        brk
LDBD6:  brk
        brk
        .byte   $17
        and     $E0
        brk
        brk
        eor     $AC
        beq     LDBD6
        .byte   $FA
        .byte   $FF
        brk
        brk
        brk
        brk
        brk
        sty     $9325
        brk
        brk
        and     $49
        .byte   $92
        ldx     $B7,y
        .byte   $DB
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     LDC65
        lda     ($DA),y
LDBFE:  cpy     $8C25
        cmp     $09,x
        pla
        adc     $4825
        .byte   $DA
        beq     LDC0A
LDC0A:  adc     $B16D
        .byte   $DA
        adc     $6D25
        cmp     $6D,x
        adc     $6D6D
        pha
        adc     a:$6D
        adc     $B16D
        .byte   $DA
        adc     $6D25
        cmp     $6D,x
        adc     $6D6D
        pha
        adc     a:$6D
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        adc     $4800
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        adc     $4800
        brk
        brk
        brk
        .byte   $4B
        cpx     #$B6
        .byte   $DA
        eor     #$A0
        ora     $DB
        .byte   $44
        pla
        adc     $2825
        cpx     #$AD
        brk
        sty     $8C8C
        sty     $258C
        sty     $488C
        pha
        pha
LDC65:  pha
        pha
        pha
        pha
        brk
        sty     $8C8C
        sty     $258C
        sty     $488C
        pha
        pha
        pha
        pha
        pha
        pha
        pha
        .byte   $FF
        brk
        brk
        eor     ($A0,x)
        cpx     #$E9
        .byte   $F7
        .byte   $DB
        brk
LDC84:  cpx     $8060
        cpy     #$00
        brk
        .byte   $FF
        brk
        brk
        ora     #$0C
        .byte   $54
        sta     LDBBE,y
        brk
        brk
        brk
        brk
        brk
        .byte   $1C
        adc     a:$25
        brk
        ora     ($06,x)
        .byte   $0B
        .byte   $53
        .byte   $B7
        .byte   $DB
        brk
        brk
        brk
        brk
        brk
        .byte   $03
        pha
        .byte   $FF
        .byte   $03
        cpx     #$6D
        bcc     LDC84
        cmp     LDBFE,y
        brk
        brk
        brk
        brk
        brk
        .byte   $FC
        brk
        cpx     #$00
        brk
        .byte   $42
        .byte   $82
        .byte   $C3
        .byte   $EB
        .byte   $D3
        .byte   $DB
        brk
        brk
        brk
        brk
        brk
        .byte   $E3
        brk
        .byte   $4B
        brk
        brk
        asl     a
        .byte   $12
        asl     $5B,x
        .byte   $BB
        .byte   $DB
        brk
        brk
        brk
LDCD6:  brk
        brk
        .byte   $17
        pha
        cpx     #$00
        brk
        eor     $AC
        beq     LDCD6
        .byte   $FA
        .byte   $FF
        brk
        brk
        brk
        brk
        brk
        sty     $4B48
        brk
        brk
        and     $49
        .byte   $92
        ldx     $B7,y
        .byte   $DB
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     LDD66
        dec     $DB,x
        cpy     $6944
        .byte   $92
        eor     ($44,x)
        sta     $498E
        .byte   $D7
        beq     LDD0A
LDD0A:  sta     LD68D
        .byte   $DB
        sta     $8D44
        .byte   $92
        sta     $8D8D
        sta     $8D49
        sta     $8D00
        sta     LDBD6
        sta     $8D44
        .byte   $92
        sta     $8D8D
        sta     $8D49
        sta     a:L0000
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        sta     $4900
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        sta     $4900
        brk
        brk
        brk
        iny
        cpx     #$B6
        .byte   $DB
        eor     #$A0
        sty     $DB
        .byte   $44
        .byte   $44
        sta     $2544
        cpx     #$AD
        brk
        adc     #$69
        adc     #$69
        adc     #$44
        adc     #$69
        eor     #$49
        eor     #$49
LDD66:  eor     #$49
        eor     #$00
        adc     #$69
        adc     #$69
        adc     #$44
        adc     #$69
        eor     #$49
        eor     #$49
        eor     #$49
        eor     #$49
        .byte   $FF
        brk
        brk
        eor     ($A0,x)
        cpx     #$E9
        .byte   $F7
        .byte   $DB
        brk
LDD84:  cpx     $8060
        cpy     #$00
        brk
        .byte   $FF
        brk
        brk
        ora     #$0C
        .byte   $54
        sta     LDBBE,y
        brk
        brk
        brk
        brk
        brk
        .byte   $1C
        sta     a:$93
        brk
        ora     ($06,x)
        .byte   $0B
        .byte   $53
        .byte   $B7
        .byte   $DB
        brk
        brk
        brk
        brk
        brk
        .byte   $03
        eor     #$FF
        .byte   $03
        cpx     #$6D
        bcc     LDD84
        cmp     LDBFE,y
        brk
        brk
        brk
        brk
        brk
        .byte   $FC
        brk
        cpx     #$00
        brk
        .byte   $42
        .byte   $82
        .byte   $C3
        .byte   $EB
        .byte   $D3
        .byte   $DB
        brk
        brk
        brk
        brk
        brk
        .byte   $E3
        brk
        .byte   $93
        brk
        brk
        asl     a
        .byte   $12
        asl     $5B,x
        .byte   $BB
        .byte   $DB
        brk
        brk
        brk
LDDD6:  brk
        brk
        .byte   $17
        eor     #$E0
        brk
        brk
        eor     $AC
        beq     LDDD6
        .byte   $FA
        .byte   $FF
        brk
        brk
        brk
        brk
        brk
        sty     $9349
        brk
        brk
        and     $49
        .byte   $92
        ldx     $B7,y
        .byte   $DB
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     LDE66
        .byte   $DA
        .byte   $DB
        cpy     $4A02
        stx     $4A41
        .byte   $92
        stx     LD625
        beq     LDE0A
LDE0A:  adc     LD490
        cmp     LDBFE,y
        brk
        ora     #$0C
        .byte   $54
        sta     LDBBE,y
        brk
        brk
        brk
        .byte   $64
        tay
        cpx     $F5F0
        .byte   $DB
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        .byte   $42
        .byte   $82
        .byte   $C3
        .byte   $EB
        .byte   $D3
        .byte   $DB
        brk
        asl     a
        .byte   $12
        asl     $5B,x
        .byte   $BB
        .byte   $DB
        brk
        brk
        brk
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        .byte   $02
        lsr     a
        lsr     a
        and     $25
        and     $25
        and     $25
        and     L0000
        lda     ($E0),y
        ldx     $DB,y
        lda     ($8D),y
        pla
        pla
        .byte   $44
        rol     $92
        and     $25
        cpy     a:$F0
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        .byte   $02
        lsr     a
        lsr     a
        and     $25
        and     $25
LDE66:  and     $25
        and     L0000
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        .byte   $02
        lsr     a
        lsr     a
        and     $25
        and     $25
        and     $25
        and     $25
        .byte   $FF
        brk
        brk
        eor     ($A0,x)
        cpx     #$E9
        .byte   $F7
        .byte   $DB
        brk
LDE84:  brk
        brk
        brk
        brk
        cpx     #$00
        cpx     #$00
        brk
        ora     #$0C
        .byte   $54
        sta     LDBBE,y
        brk
        brk
        brk
        brk
        brk
        .byte   $1C
        brk
        .byte   $4B
        brk
        brk
        ora     ($06,x)
        .byte   $0B
        .byte   $53
        .byte   $B7
        .byte   $DB
        brk
        brk
        brk
        brk
        brk
        .byte   $03
        brk
        .byte   $FF
        .byte   $03
        cpx     #$6D
        bcc     LDE84
        cmp     LDBFE,y
        brk
        brk
        brk
        brk
        brk
        .byte   $FC
        brk
        cpy     #$00
        brk
        .byte   $42
        .byte   $82
        .byte   $C3
        .byte   $EB
        .byte   $D3
        .byte   $DB
        brk
        brk
        brk
        brk
        brk
        .byte   $E3
        brk
        .byte   $4B
        brk
        brk
        asl     a
        .byte   $12
        asl     $5B,x
        .byte   $BB
        .byte   $DB
        brk
        brk
        brk
LDED6:  brk
        brk
        .byte   $17
        .byte   $92
        .byte   $FF
        brk
        brk
        eor     $AC
        beq     LDED6
        .byte   $FA
        .byte   $FF
        brk
        brk
        brk
        brk
        brk
        sty     $02D6
        brk
        brk
        and     $49
        .byte   $92
        ldx     $B7,y
        .byte   $DB
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
LDF4C:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        bpl     LDF4C
        .byte   $92
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        .byte   $F3
        eor     #$25
        ora     ($10,x)
        bpl     LDF8D
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
LDF84:  .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        .byte   $13
        brk
        cpx     #$00
        brk
LDF8D:  ora     #$0C
        .byte   $54
        sta     LDBBE,y
        brk
        brk
        brk
        brk
        brk
        .byte   $1C
        brk
        .byte   $4B
        brk
        brk
        ora     ($06,x)
        .byte   $0B
        .byte   $53
        .byte   $B7
        .byte   $DB
        brk
        brk
        brk
        brk
        brk
        .byte   $03
        brk
        .byte   $FF
        .byte   $03
        cpx     #$6D
        bcc     LDF84
        cmp     LDBFE,y
        brk
        brk
        brk
        brk
        brk
        .byte   $FC
        brk
        cpy     #$00
        brk
        .byte   $42
        .byte   $82
        .byte   $C3
        .byte   $EB
        .byte   $D3
        .byte   $DB
        brk
        brk
        brk
        brk
        brk
        .byte   $E3
        brk
        .byte   $4B
        brk
        brk
        asl     a
        .byte   $12
        asl     $5B,x
        .byte   $BB
        .byte   $DB
        brk
        brk
        brk
LDFD6:  brk
        brk
        .byte   $17
        brk
        ldy     #$00
        brk
        eor     $AC
        beq     LDFD6
        .byte   $FA
        .byte   $FF
        brk
        brk
        brk
        brk
        brk
        sty     $0200
        brk
        brk
        and     $49
        .byte   $92
        ldx     $B7,y
        .byte   $DB
        brk
        brk
        brk
        brk
        brk
        brk
LDFF9:  brk
        .byte   $13
        brk
        brk
        brk
        brk
        brk
