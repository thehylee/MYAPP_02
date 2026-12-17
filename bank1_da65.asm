; da65 V2.19 - Git 2fa92f9
; Created:    2026-12-17 23:36:46
; Input file: bank1.bin
; Page:       1


        .setcpu "6502"

L0029           := $0029
L0200           := $0200
L0201           := $0201
L028E           := $028E
L0845           := $0845
L2013           := $2013
L2020           := $2020
L2040           := $2040
L20FE           := $20FE
LF0F1           := $F0F1
LF303           := $F303
LF845           := $F845
LFEFC           := $FEFC
        jsr     L402D
        cli
        inc     $CA
        ldx     $0C10
        cpx     $0C11
        beq     L401E
        inx
        cpx     #$10
        bcc     L4015
        ldx     #$00
L4015:  stx     $0C10
        ldy     $0C00,x
        jsr     L4160
L401E:  lda     $CA
        lsr     a
        bcc     L4028
        ldx     #$00
        jmp     L4B4D

L4028:  ldx     #$01
        jmp     L4B4D

L402D:  php
        sei
        jsr     L40A8
        lda     #$00
        sta     $0C22
        sta     $0C23
        sta     $0C24
        sta     $0C10
        sta     $0C11
        ldx     #$11
L4045:  sta     $0E2D,x
        dex
        bpl     L4045
        ldx     #$09
L404D:  sta     $0CB1,x
        sta     $0C43,x
        sta     $0C4D,x
        sta     $0CD9,x
        sta     $0DA1,x
        dex
        bpl     L404D
        ldx     #$01
L4061:  lda     L5008,x
        sta     $CE
        lda     L500A,x
        sta     $CF
        lda     #$00
        ldy     #$08
        sta     ($CE),y
        stx     $D9
        clc
        lda     $CE
        sta     $DA
        lda     #$0F
        adc     $CE
        sta     $CE
        ldx     #$00
        txa
        sta     ($CE,x)
L4083:  adc     #$01
        cmp     #$07
        bne     L4083
        sta     ($CE,x)
        ldx     $D9
        lda     $DA
        sta     $CE
        ldy     #$08
        lda     #$00
        sta     ($CE),y
        lda     #$00
        ldy     #$08
L409B:  dey
        sta     ($CE),y
        bne     L409B
        dex
        bmi     L40A6
        jmp     L4061

L40A6:  plp
        rts

L40A8:  lda     #$01
        sta     $DC
        jsr     L40EA
        lda     #$02
L40B1:  sta     ($DD),y
        tax
        inx
        lda     $DD
        clc
        adc     #$04
        sta     $DD
        bcc     L40C6
        inc     $DE
        lda     #$0F
        cmp     $DE
        beq     L40CB
L40C6:  txa
        cmp     #$C8
        bcc     L40B1
L40CB:  dec     $DE
        lda     $DD
        sec
        sbc     #$04
        sta     $DD
        lda     #$00
        sta     ($DD),y
        rts

L40D9:  lda     $DC
        jsr     L40EA
        pha
        lda     ($DD),y
        beq     L40E7
        sta     $DC
        pla
        rts

L40E7:  lda     #$00
        rts

L40EA:  pha
        tay
        dey
        sty     $DD
        sty     $D6
        ldy     #$00
        sty     $DE
        asl     $DD
        rol     $DE
        asl     $DD
        rol     $DE
        lda     #$57
        clc
        adc     $DD
L4102:  sta     $DD
        lda     #$0E
        adc     $DE
        sta     $DE
        pla
        rts

L410C:  tya
        pha
L410E:  lda     $0DD3,x
        beq     L4126
        jsr     L40EA
        pha
        lda     ($DD),y
        sta     $0DD3,x
        lda     $DC
        sta     ($DD),y
        pla
        sta     $DC
        jmp     L410E

L4126:  lda     $0DC9,x
        beq     L413E
        jsr     L40EA
        pha
        lda     ($DD),y
        sta     $0DC9,x
        lda     $DC
        sta     ($DD),y
        pla
        sta     $DC
        jmp     L4126

L413E:  pla
        tay
        rts

        php
        sei
        ldy     $0C11
        iny
        cpy     #$10
        bcc     L414D
        ldy     #$00
L414D:  sty     $0C11
        cpy     $0C10
L4153:  bne     L4159
        lda     #$FF
        plp
        rts

L4159:  sta     $0C00,y
        lda     #$00
        plp
        rts

L4160:  cpy     #$1D
        bcs     L4178
        lda     L5252,y
        cmp     #$15
        bcs     L4178
        asl     a
        tax
        lda     L44AD,x
        pha
        lda     L44AC,x
        pha
        lda     L526F,y
L4178:  rts

        asl     a
        asl     a
        sta     $DB
        rts

        tay
        lda     L5459,y
        and     #$1F
        tax
        lda     L545A,y
        sta     $E0,x
        rts

        tay
        lda     L5459,y
        and     #$1F
        tax
        lda     L545A,y
        clc
        adc     $E0,x
        sta     $E0,x
        rts

        asl     a
        tay
        lda     L528D,y
        pha
        lda     L528C,y
        pha
        rts

        php
        sei
        sta     $D9
        ldy     #$09
L41AC:  lda     $0CB1,y
        lsr     a
        lsr     a
        eor     $D9
        bne     L41BA
        lda     #$FF
        sta     $0C25,y
L41BA:  dey
        bpl     L41AC
        plp
        rts

        php
        sei
        tay
        lda     L5252,y
        cmp     #$08
        bne     L41DF
        lda     L526F,y
        sta     $D9
        ldy     #$09
L41D0:  cmp     $0C25,y
        bne     L41DC
        lda     #$FF
        sta     $0C25,y
        lda     $D9
L41DC:  dey
        bpl     L41D0
L41DF:  plp
        rts

        sta     $D9
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        tay
        lda     $D9
        and     #$0F
        clc
        adc     L500E,y
        tay
        php
        sei
        lda     $0E2D,y
        beq     L4204
L41F8:  tay
        dey
        lda     #$FF
        sta     $0C25,y
        lda     $0E2D,y
        .byte   $D0
L4203:  .byte   $F4
L4204:  plp
        rts

        php
        sei
        sta     $D9
        lda     $D9
        bne     L4214
        lda     #$80
        sta     $D9
        bne     L4218
L4214:  lda     #$40
        sta     $D9
L4218:  ldy     #$09
L421A:  lda     $0CB1,y
        beq     L421F
L421F:  dey
L4220:  bpl     L421A
        plp
        rts

        php
        sei
        tay
        lda     L5252,y
        cmp     #$08
        bne     L4259
        lda     L526F,y
        sta     $D9
        ldy     #$09
L4235:  cmp     $0C25,y
        bne     L4256
        lda     #$00
        sta     $0DE7,y
        .byte   $99
        .byte   $0F
L4241:  asl     $FB99
        ora     $D0A9
        sta     $0E05,y
        lda     #$02
        sta     $0DF1,y
        lda     #$FE
        .byte   $99
L4252:  and     $0C
        lda     $D9
L4256:  dey
        bpl     L4235
L4259:  plp
        rts

        php
        sei
        sta     $D9
        ldy     #$09
L4261:  lda     $0CB1,y
        lsr     a
        lsr     a
        eor     $D9
        bne     L4284
        lda     #$00
        sta     $0DE7,y
        sta     $0E0F,y
        sta     $0DFB,y
        lda     #$D0
        sta     $0E05,y
        lda     #$02
        sta     $0DF1,y
        lda     #$FE
        sta     $0C25,y
L4284:  dey
        bpl     L4261
        plp
        rts

        ldy     $0C23
        sta     $0C12,y
        iny
        cpy     #$10
        bcc     L4296
        ldy     #$00
L4296:  cpy     $0C22
        beq     L429F
        sty     $0C23
        rts

L429F:  lda     #$80
        sta     $0C24
        rts

        tax
        lda     L545B,x
        cmp     #$3B
        bcs     L42EB
        cmp     #$08
        bcc     L42C5
        cmp     #$0A
        bcc     L42EB
        cmp     #$0D
        bcc     L42C5
        cmp     #$12
        bcc     L42EB
        cmp     #$16
        bcc     L42C5
        cmp     #$19
        bcc     L42EB
L42C5:  asl     a
        tay
        lda     L545E,x
        clc
        adc     #$0A
        pha
        lda     L545C,x
        sta     $0E56
        lda     L545D,x
        tax
        lda     L5252,x
        cmp     #$08
        bne     L42EA
        lda     L526F,x
        sta     $0E55
        pla
        tax
        jmp     L4B90

L42EA:  pla
L42EB:  rts

        sta     $CB
        tay
        asl     a
        tax
        bcs     L42F8
        lda     L528E,x
        bcc     L42FB
L42F8:  lda     L538E,x
L42FB:  sta     $D0
        bcs     L4304
        lda     L528F,x
L4302:  bcc     L4307
L4304:  lda     L538F,x
L4307:  sta     $D1
        lda     L52C0,y
        bne     L4322
        lda     $CB
        ldy     #$09
L4312:  cmp     $0C25,y
        bne     L431F
        lda     $0CB1,y
        beq     L431D
        rts

L431D:  lda     $CB
L431F:  dey
        bpl     L4312
L4322:  ldy     #$09
L4324:  lda     $0CB1,y
        beq     L436E
        dey
        bpl     L4324
        ldy     #$00
        lda     #$D9
        clc
        adc     $D0
        sta     $D2
        lda     #$52
        adc     $D1
        sta     $D3
        lda     ($D2),y
        sta     $D4
        lda     #$19
        clc
        adc     $D0
        sta     $D2
        lda     #$53
        adc     $D1
        sta     $D3
        lda     ($D2),y
        clc
        adc     #$0A
        tax
        php
        sei
        ldy     $0E2D,x
        beq     L4364
        dey
        lda     $D4
        asl     a
        sec
        rol     a
        cmp     $0CB1,y
        bcs     L4367
L4364:  plp
        sec
        rts

L4367:  lda     $0E2D,y
        sta     $0E2D,x
        plp
L436E:  tya
        tax
        jsr     L4428
        ldy     #$00
        lda     #$D9
        clc
        adc     $D0
        sta     $D2
        lda     #$52
        adc     $D1
        sta     $D3
        lda     ($D2),y
        asl     a
        sec
        rol     a
        sta     $0CB1,x
        lda     #$19
        clc
L438D:  adc     $D0
        sta     $D2
        lda     #$53
        adc     $D1
        sta     $D3
        lda     ($D2),y
        clc
        adc     #$0A
        sta     $D4
        lda     $D0
        asl     a
        sta     $D2
        lda     $D1
        rol     a
        sta     $D3
        lda     #$59
        clc
        adc     $D2
        sta     $D2
        lda     #$53
        adc     $D3
        sta     $D3
        lda     ($D2),y
        sta     $0C2F,x
        iny
        lda     ($D2),y
        sta     $0C39,x
        ldy     $D4
        php
        sei
L43C4:  sty     $D4
        lda     $0E2D,y
        beq     L43F3
        tay
        dey
        lda     $0CB1,y
        ora     #$01
        cmp     $0CB1,x
        bcc     L43C4
        beq     L43DD
        iny
        tya
        bcs     L43EE
L43DD:  txa
        pha
        tya
        tax
        jsr     L410C
        pla
        tax
        lda     #$00
        sta     $0CB1,y
        lda     $0E2D,y
L43EE:  sta     $0E2D,x
        ldy     $D4
L43F3:  lda     $CB
        sta     $0C25,x
        inx
        txa
        sta     $0E2D,y
        plp
        ldy     #$00
        lda     $D0
        asl     a
        sta     $D2
        lda     $D1
        rol     a
        sta     $D3
        lda     #$D9
        clc
        adc     $D2
        sta     $D2
        lda     #$53
        adc     $D3
        sta     $D3
        lda     ($D2),y
        sta     $D0
        iny
        ora     ($D2),y
        beq     L4427
        lda     ($D2),y
        sta     $D1
        jmp     L4322

L4427:  rts

L4428:  lda     #$07
        sta     $0CD9,x
        lda     #$10
        sta     $0D79,x
        lda     #$A0
        sta     $0DA1,x
        lda     #$FF
        sta     $0CC5,x
        lda     #$00
        sta     $0D6F,x
        sta     $0CCF,x
        sta     $0E2D,x
        sta     $0D83,x
        sta     $0C57,x
        sta     $0C61,x
        sta     $0C6B,x
        sta     $0DAB,x
        sta     $0DDD,x
        sta     $0DB5,x
        sta     $0DBF,x
        sta     $0DC9,x
        sta     $0DD3,x
        sta     $0C75,x
        sta     $0C7F,x
        sta     $0C89,x
        sta     $0C93,x
        sta     $0DE7,x
        sta     $0DF1,x
        sta     $0D47,x
        sta     $0D51,x
        sta     $0D5B,x
        sta     $0E19,x
        sta     $0E23,x
        sta     $0D97,x
        sta     $0D8D,x
        sta     $0D33,x
        sta     $0D65,x
        sta     $0D0B,x
        sta     $0D29,x
        sta     $0CBB,x
        lda     #$10
        sta     $0CE3,x
        sta     $0CF7,x
        lda     #$50
        sta     $0CED,x
        sta     $0D01,x
        rts

L44AC:  sei
L44AD:  eor     ($7D,x)
        eor     ($8A,x)
        eor     ($9A,x)
        eor     ($A5,x)
        eor     ($BE,x)
        eor     ($E0,x)
        eor     ($05,x)
        .byte   $42
        .byte   $EB
        .byte   $42
        dey
        .byte   $42
        .byte   $23
        .byte   $42
        .byte   $5A
        .byte   $42
        rol     $44
        ldy     $42
        rol     $44
        rol     $44
        rol     $44
        rol     $44
        rol     $44
        rol     $44
        rol     $44
L44D6:  lda     $0E2D,x
        beq     L44DD
        lda     #$FF
L44DD:  sta     $DF
        lda     $0CB1,x
        beq     L44EB
        ldy     $0C25,x
        iny
        bne     L44EE
        tya
L44EB:  jmp     L460A

L44EE:  and     #$03
        sta     $0E42
        and     #$01
        tay
        lda     $0CB1,x
        sta     $0E40,y
        lda     $0C2F,x
        sta     $CC
        lda     $0C39,x
        sta     $CD
        lda     $0C57,x
        sec
        sbc     $0D6F,x
        sta     $0C57,x
        lda     $0C61,x
        sbc     $0D79,x
        sta     $0C61,x
        bcs     L4523
        dec     $0C6B,x
        bpl     L4523
L4520:  jmp     L454D

L4523:  lda     $0C89,x
        bmi     L4542
        lda     $0C75,x
        sec
        sbc     $0D6F,x
        sta     $0C75,x
        lda     $0C7F,x
        sbc     $0D79,x
        sta     $0C7F,x
        bcs     L454A
        dec     $0C89,x
        bpl     L454A
L4542:  .byte   $AD
        .byte   $42
L4544:  asl     $03F0
        jmp     L4924

L454A:  .byte   $4C
        sei
L454C:  .byte   $47
L454D:  lda     $0C2F,x
        clc
        adc     #$02
        sta     $0C2F,x
        bcc     L455B
        inc     $0C39,x
L455B:  ldy     #$00
        lda     ($CC),y
        bpl     L4580
        jsr     L4B60
        bcc     L4572
        lda     $0C39,x
        sta     $CD
        lda     $0C2F,x
        sta     $CC
        bcs     L454D
L4572:  lda     $0E42
        and     #$01
        tay
        lda     #$00
        sta     $0E40,y
        jmp     L4941

L4580:  ldy     $0E42
        beq     L4589
        cmp     #$00
        beq     L458D
L4589:  clc
        adc     $0D83,x
L458D:  ldy     $0E42
        beq     L4596
        cpy     #$01
        beq     L45B4
L4596:  pha
        sec
        sbc     $0C43,x
        sta     $0DB5,x
        asl     a
        lda     #$FF
        bcs     L45A5
        lda     #$00
L45A5:  sta     $0DBF,x
        pla
        sta     $0C43,x
        lda     #$00
        sta     $0C4D,x
        jmp     L45D5

L45B4:  asl     a
        tay
        sec
        lda     $0C43,x
        sbc     L50DE,y
        sta     $0DB5,x
        lda     $0C4D,x
        sbc     L50DF,y
        sta     $0DBF,x
        lda     L50DE,y
        sta     $0C43,x
        lda     L50DF,y
        sta     $0C4D,x
L45D5:  ldy     #$01
        lda     #$00
        sta     $D9
        lda     ($CC),y
        beq     L45E2
        jmp     L462B

L45E2:  lda     $0DC9,x
        beq     L460A
        pha
        jsr     L40EA
        lda     ($DD),y
        sta     $0DC9,x
        lda     $DC
        sta     ($DD),y
        pla
        sta     $DC
        iny
        lda     ($DD),y
        sta     $0C2F,x
        sta     $CC
        iny
        lda     ($DD),y
L4602:  sta     $0C39,x
        sta     $CD
        jmp     L454D

L460A:  sta     $0CB1,x
        sta     $0CD9,x
        sta     $0C93,x
        sta     $0DE7,x
        .byte   $9D
L4617:  sbc     ($0D),y
        sta     $0E48
        jsr     L410C
        lda     $0E2D,x
        ldx     $0E4B
        sta     $0E2D,x
        jmp     L4924

L462B:  pha
        lda     $0E42
        bne     L4634
        jmp     L46D6

L4634:  pla
        sta     $D9
        and     #$0F
        asl     a
        tay
        lda     L51A2,y
        clc
        adc     $0C61,x
        sta     $0C61,x
        .byte   $B9
        .byte   $A3
L4647:  eor     ($7D),y
        .byte   $6B
        .byte   $0C
        sta     $0C6B,x
        lda     $D9
        and     #$40
        beq     L466B
        lda     L51A3,y
        lsr     a
        pha
        lda     L51A2,y
        ror     a
        clc
        adc     $0C61,x
        sta     $0C61,x
        pla
        adc     $0C6B,x
        sta     $0C6B,x
L466B:  lda     #$7F
        sta     $0C89,x
        lda     $D9
        bmi     L46B1
        lda     #$00
        sta     $D8
        lda     $0D79,x
        sta     $D7
        lda     $0D6F,x
        asl     a
        rol     $D7
        rol     $D8
        sta     $D6
        lda     $0C57,x
        sec
        sbc     $D6
        sta     $0C75,x
        lda     $0C61,x
        sbc     $D7
        sta     $0C7F,x
        lda     $0C6B,x
        sbc     $D8
        sta     $0C89,x
        lda     $D9
        and     #$30
        cmp     #$10
        bne     L46B1
        lsr     $0C89,x
        ror     $0C7F,x
        ror     $0C75,x
L46B1:  lda     $0C93,x
        bpl     L46C3
        lda     $0DAB,x
        bne     L4703
        sta     $0DB5,x
        sta     $0DBF,x
        beq     L4703
L46C3:  lda     #$00
        sta     $0DB5,x
        sta     $0DBF,x
        lda     $D9
        and     #$38
        asl     a
        sta     $0CBB,x
        jmp     L4703

L46D6:  sta     $0CBB,x
        sta     $0DB5,x
        sta     $0DBF,x
        pla
        and     #$7F
        lsr     a
        ror     $D9
        lsr     a
        ror     $D9
        lsr     a
        ror     $D9
        pha
        clc
        lda     $D9
        adc     $0C61,x
        sta     $0C61,x
        pla
        adc     $0C6B,x
        sta     $0C6B,x
        lda     ($CC),y
        sta     $D9
        sta     $0C93,x
L4703:  lda     $0DE7,x
        ora     $0DF1,x
        bne     L4718
        ldy     $0C25,x
        cpy     #$FE
        bne     L471B
        inc     $0C25,x
        .byte   $4C
        asl     a
L4717:  .byte   $46
L4718:  jsr     L494F
L471B:  lda     $0C93,x
        pha
        lda     $D9
        sta     $0C93,x
        pla
        bmi     L4778
        lda     #$00
        tay
        sta     $0D47,x
        sta     $0D51,x
        sta     $0D5B,x
        sta     $0D65,x
        lda     $0CF7,x
        sta     $CC
        lda     $0D01,x
        sta     $CD
        lda     ($CC),y
        sta     $0D3D,x
        iny
        ora     ($CC),y
        iny
        ora     ($CC),y
        beq     L4751
        inc     $0D3D,x
        tya
L4751:  sta     $0D33,x
        lda     #$00
        tay
        sta     $0D1F,x
        sta     $0D29,x
        lda     $0CE3,x
        sta     $CC
        lda     $0CED,x
        sta     $CD
        lda     ($CC),y
        sta     $0D15,x
        iny
        ora     ($CC),y
        beq     L4775
        inc     $0D15,x
        tya
L4775:  sta     $0D0B,x
L4778:  ldy     $0E42
        beq     L4788
        lda     $0C43,x
        ora     $0C4D,x
        bne     L4788
        jmp     L4924

L4788:  lda     $CA
        and     #$06
        bne     L4798
        lda     $0DBF,x
        asl     a
        ror     $0DBF,x
        ror     $0DB5,x
L4798:  lda     $0CF7,x
        sta     $CC
        lda     $0D01,x
        sta     $CD
        ldy     $0D33,x
        bne     L47AC
        tya
        clc
        jmp     L484B

L47AC:  dec     $0D3D,x
        bne     L4807
L47B1:  iny
        lda     ($CC),y
        sta     $0D3D,x
        iny
        cmp     #$FF
        bne     L47E2
        lda     $0D65,x
        beq     L47C9
        dec     $0D65,x
        bne     L47CE
        iny
        bne     L47B1
L47C9:  lda     ($CC),y
        sta     $0D65,x
L47CE:  iny
        sec
        lda     $CC
        sbc     ($CC),y
        sta     $CC
        sta     $0CF7,x
        bcs     L47B1
        dec     $CD
        dec     $0D01,x
        bcc     L47B1
L47E2:  ora     ($CC),y
        iny
        cpy     #$F9
        ora     ($CC),y
        bne     L47F2
        sta     $0D33,x
        tay
        clc
        beq     L484B
L47F2:  tya
        bcc     L4804
        sbc     #$02
        adc     $0CF7,x
        sta     $0CF7,x
        lda     #$01
        bcc     L4804
        .byte   $FE
L4802:  ora     ($0D,x)
L4804:  sta     $0D33,x
L4807:  lda     #$00
        sta     $DA
        lda     ($CC),y
        bpl     L4811
        dec     $DA
L4811:  sta     $D9
        dey
        lda     ($CC),y
        asl     a
        rol     $D9
        rol     $DA
        asl     a
        rol     $D9
        rol     $DA
        asl     a
        rol     $D9
        rol     $DA
        clc
        adc     $0D47,x
        sta     $0D47,x
        lda     $D9
        adc     $0D51,x
        sta     $0D51,x
        sta     $D9
        lda     $DA
        adc     $0D5B,x
        sta     $0D5B,x
        tay
        lda     $0E42
        cmp     #$02
        bne     L4848
        dec     $D9
L4848:  lda     $D9
        clc
L484B:  adc     $0C43,x
        sta     $D9
        tya
        adc     $0C4D,x
        tay
        clc
        lda     $D9
        adc     $0DB5,x
        sta     $D9
        tya
        adc     $0DBF,x
        sta     $0E4A
        lda     $0E42
        and     #$01
        tay
        lda     $D9
        sta     $0E48,y
        lda     $0CE3,x
        sta     $CC
        lda     $0CED,x
        sta     $CD
        ldy     $0D0B,x
        bne     L4884
L487E:  lda     $0CD9,x
        jmp     L491E

L4884:  dec     $0D15,x
L4887:  bne     L48DB
L4889:  iny
        lda     ($CC),y
        sta     $0D15,x
        iny
        cmp     #$FF
        bne     L48BA
        lda     $0D29,x
        beq     L48A1
        dec     $0D29,x
        bne     L48A6
        iny
        bne     L4889
L48A1:  lda     ($CC),y
        sta     $0D29,x
L48A6:  iny
        sec
        lda     $CC
        sbc     ($CC),y
        sta     $CC
        sta     $0CE3,x
        bcs     L4889
        dec     $CD
        dec     $0CED,x
        bcc     L4889
L48BA:  cpy     #$F9
        ora     ($CC),y
        bne     L48C6
        sta     $0D0B,x
        jmp     L487E

L48C6:  tya
        bcc     L48D8
        sbc     #$02
        adc     $0CE3,x
        sta     $0CE3,x
        lda     #$01
        bcc     L48D8
        inc     $0CED,x
L48D8:  sta     $0D0B,x
L48DB:  lda     ($CC),y
        clc
        adc     $0D1F,x
        bvc     L48E9
        lda     #$80
        bcs     L48E9
        lda     #$7F
L48E9:  sta     $0D1F,x
        ldy     $0CBB,x
        clc
        adc     L51D2,y
        bvc     L48FB
        lda     #$80
        bcs     L48FB
        lda     #$7F
L48FB:  pha
        tya
        and     #$0F
        cmp     #$0F
        beq     L4906
        inc     $0CBB,x
L4906:  pla
        lsr     a
        lsr     a
        lsr     a
        cmp     #$10
        bcc     L4910
        ora     #$F0
L4910:  clc
        adc     $0CD9,x
        bpl     L4918
        lda     #$00
L4918:  cmp     #$10
        bcc     L491E
        lda     #$0F
L491E:  ora     $0DA1,x
        jmp     L4926

L4924:  lda     #$00
L4926:  pha
        lda     $0E42
        and     #$01
        tay
        pla
        sta     $0E46,y
        cpx     #$0A
        bcs     L4941
        lda     $0CCF,x
        sta     $0E4D,y
        lda     $0CC5,x
        sta     $0E51,y
L4941:  lda     $0E2D,x
        beq     L494E
        stx     $0E4B
        tax
        dex
        jmp     L44D6

L494E:  rts

L494F:  lda     $0DFB,x
        sta     $D6
        lda     $0E05,x
        sta     $D7
        lda     $D9
        pha
        and     #$0F
        tay
        lda     L51C2,y
        sta     $D9
        cmp     #$FF
        bne     L497A
        lda     $0DF1,x
        bne     L4972
        sta     $0DE7,x
        beq     L4975
L4972:  dec     $0DF1,x
L4975:  lda     $D7
        jmp     L49DA

L497A:  lda     $0DE7,x
        sec
        sbc     $D9
        sta     $0DE7,x
        bcs     L4992
        .byte   $DE
        .byte   $F1
L4987:  ora     $0810
        lda     #$00
        sta     $0DE7,x
        sta     $0DF1,x
L4992:  ldy     #$07
        lda     $D7
L4996:  cmp     #$80
        ror     a
        ror     $D6
        dey
        bmi     L49A2
        asl     $D9
        bcc     L4996
L49A2:  ldy     #$00
        sty     $D9
        sta     $D7
        cmp     #$80
        bcc     L49BF
        sta     $D9
        eor     #$FF
        sta     $D7
        lda     $D6
        eor     #$FF
        clc
        adc     #$01
        sta     $D6
        bcc     L49BF
        inc     $D7
L49BF:  lda     $0E0F,x
        clc
        adc     $D6
        sta     $0E0F,x
        bcc     L49CC
        inc     $D7
L49CC:  lda     $D7
        tay
        beq     L49DF
        ldy     $D9
        bpl     L49DA
        eor     #$FF
        clc
        adc     #$01
L49DA:  jsr     L4CCA
        ldy     #$FF
L49DF:  pla
        sta     $D9
        rts

L49E3:  tya
        pha
        iny
        lda     #$00
        sta     $0E43
        sta     $0E44
        sta     $0E40
        sta     $0E41
        sta     $0E47
        sta     $0E46
        sta     $0E4D
        sta     $0E4E
        sta     $0E4F
        lda     #$FF
        sta     $0E51
        sta     $0E52
        sta     $0E53
        ldx     $0E2D,y
        beq     L4A5C
        dex
        sty     $0E4B
        lda     #$00
        jsr     L44D6
        .byte   $AD
L4A1D:  rti

        asl     L438D
        asl     $DBC5
        lda     #$00
        bcc     L4A37
        lda     $0E4D
        sta     $0E4F
        lda     $0E51
        sta     $0E53
        lda     $0E46
L4A37:  sta     $0E44
        lda     $0E48
        sta     $0E45
        lda     #$00
        sta     $0E40
        sta     $0E41
        sta     $0E47
        sta     $0E46
        sta     $0E4D
        sta     $0E4E
        lda     #$FF
        sta     $0E51
        sta     $0E52
L4A5C:  pla
        tay
        ldx     $0E2D,y
        beq     L4A6C
        dex
        sty     $0E4B
        lda     #$00
        jsr     L44D6
L4A6C:  lda     $0E40
        cmp     $0E41
        bcs     L4A77
        lda     $0E41
L4A77:  cmp     $DB
        bcs     L4A91
        lda     #$00
        sta     $0E46
        sta     $0E47
        sta     $0E4D
        sta     $0E4E
        lda     #$FF
        sta     $0E51
        sta     $0E52
L4A91:  lda     $0E40
        cmp     $0E43
        bcc     L4A9C
        sta     $0E43
L4A9C:  lda     $0E41
        cmp     $0E43
        bcc     L4AB9
        lda     #$00
        sta     $0E46
        lda     $0E52
        and     $0E54
        sta     $0E54
        lda     $0E4E
        ora     $0E50
        rts

L4AB9:  lda     $0E45
        sta     $0E4A
        lda     $0E48
        sta     $0E49
        lda     $0E44
        sta     $0E47
        lda     $0E51
        and     $0E53
        and     $0E54
        sta     $0E54
        lda     $0E4D
        ora     $0E4F
        ora     $0E50
        rts

L4AE1:  lda     #$00
        sta     $0E50
        lda     #$FF
        sta     $0E54
        txa
        pha
        lda     L500E,x
        pha
        tay
        iny
        iny
        jsr     L49E3
        bcc     L4AFB
        ora     #$28
L4AFB:  sta     $0E50
        ldy     #$04
        lda     $0E49
        sta     ($CE),y
        iny
        iny
L4B07:  lda     $0E4A
        sta     ($CE),y
        dey
        lda     $0E46
        sta     ($CE),y
        iny
        iny
        lda     $0E47
        sta     ($CE),y
        pla
        tay
        jsr     L49E3
        bcc     L4B22
        ora     #$50
L4B22:  sta     $0E50
        pla
        tax
        lda     $0E50
        and     $0E54
        ldy     #$08
        sta     ($CE),y
        ldy     #$00
        lda     $0E49
        sta     ($CE),y
        iny
        iny
        lda     $0E4A
        sta     ($CE),y
        dey
        lda     $0E46
        sta     ($CE),y
        iny
        iny
        lda     $0E47
        sta     ($CE),y
        rts

L4B4D:  lda     L5008,x
        sta     $CE
        lda     L500A,x
        sta     $CF
        lda     L500C,x
        sta     $0E4C
        jmp     L4AE1

L4B60:  cmp     #$BB
        bcc     L4B6B
        lda     #$FF
        sta     $0C25,x
        clc
        rts

L4B6B:  iny
        stx     $D9
        asl     a
        tax
        lda     L4BB3,x
        pha
        lda     L4BB2,x
        pha
        ldx     $D9
        lda     ($CC),y
        sec
        rts

L4B7E:  lda     $0C2F,x
        clc
        adc     #$01
        sta     $0C2F,x
        bcc     L4B8C
        inc     $0C39,x
L4B8C:  iny
        lda     ($CC),y
        rts

L4B90:  php
        sei
L4B92:  lda     $0E2D,x
        beq     L4BA4
        tax
        dex
        lda     $0C25,x
        cmp     $0E55
        bne     L4B92
        jsr     L4BA6
L4BA4:  plp
        rts

L4BA6:  lda     L4BB3,y
        pha
        lda     L4BB2,y
        pha
        lda     $0E56
        rts

L4BB2:  .byte   $B7
L4BB3:  jmp     L4CA3

        cmp     $C24C,y
        jmp     L4CEB

        .byte   $E7
        jmp     L4C98

        sta     $274C
        jmp     L4C84

        beq     L4C14
        .byte   $F4
        jmp     L4D1F

        .byte   $23
        eor     L4D51
        .byte   $7C
        eor     L4FB1
        cmp     L4C4F
        eor     $4C
        eor     $4C
        eor     $4C
        eor     $4C
        eor     $DC
        .byte   $4F
        jmp     LF845

        .byte   $4F
        jmp     L0845

        eor     L4F93
        jmp     L4C45

        eor     $4C
        eor     $4C
        eor     $4C
        eor     $4C
        eor     $4C
        eor     $AE
        eor     L454C
        jmp     L4C45

        eor     $4C
        eor     $DB
        .byte   $4D
        .byte   $E7
L4C07:  eor     L4DF1
        .byte   $F7
        eor     L4DFD
        eor     $844E,x
        lsr     L4EB2
L4C14:  inc     $4E
        .byte   $03
        .byte   $4F
        .byte   $03
        lsr     L4E30
        clc
        .byte   $4F
        .byte   $1F
        .byte   $4F
        rol     $4F
        and     $094F
        .byte   $4F
        .byte   $0C
        .byte   $4F
        lda     #$00
        sta     $0C57,x
        sta     $0C61,x
        sta     $0C6B,x
        ldy     $0D8D,x
        beq     L4C40
        iny
        bne     L4C73
L4C3B:  sta     $0D8D,x
        sec
        rts

L4C40:  lda     $0D97,x
        .byte   $9D
        .byte   $8D
L4C45:  ora     $09A0
L4C48:  cmp     $0D97,y
        bne     L4C5A
        .byte   $D9
L4C4E:  .byte   $8D
L4C4F:  ora     $08F0
        lda     $0CB1,y
        bne     L4C73
        lda     $0D97,x
L4C5A:  dey
        bpl     L4C48
        ldy     #$09
L4C5F:  cmp     $0D97,y
        bne     L4C6C
        lda     #$FF
        sta     $0D8D,y
        lda     $0D97,x
L4C6C:  dey
        bpl     L4C5F
        lda     #$00
        beq     L4C3B
L4C73:  lda     $0C2F,x
        cmp     #$02
        bcs     L4C7D
        dec     $0C39,x
L4C7D:  dec     $0C2F,x
        dec     $0C2F,x
        clc
L4C84:  rts

        .byte   $9D
L4C86:  .byte   $97
        ora     a:$A9
        sta     $0D8D,x
        rts

        sta     $0CE3,x
        jsr     L4B7E
        sta     $0CED,x
        sec
L4C98:  rts

        sta     $0CF7,x
        jsr     L4B7E
        sta     $0D01,x
        sec
L4CA3:  rts

        clc
        adc     $0D6F,x
        sta     $0D6F,x
        php
        jsr     L4B7E
        plp
L4CB0:  adc     $0D79,x
        sta     $0D79,x
        sec
        rts

        sta     $0D6F,x
        jsr     L4B7E
L4CBE:  sta     $0D79,x
        sec
        rts

L4CC3:  ldy     $0C25,x
        cpy     #$FE
        beq     L4CE6
L4CCA:  clc
        adc     $0CD9,x
        bpl     L4CD2
        lda     #$00
L4CD2:  cmp     #$10
        bcc     L4CE1
        lda     #$0F
        bne     L4CE1
L4CDA:  ldy     $0C25,x
        cpy     #$FE
        beq     L4CE6
L4CE1:  sta     $0CD9,x
        sec
        rts

L4CE6:  clc
        rts

L4CE8:  clc
        .byte   $7D
        .byte   $83
L4CEB:  .byte   $0D
L4CEC:  sta     $0D83,x
        sec
        rts

        sta     $0DA1,x
        rts

        ldy     $0E4C
        beq     L4D02
        eor     $0E4D
        and     #$09
        eor     $0E4D
L4D02:  ora     $0CCF,x
        sta     $0CCF,x
        rts

        eor     #$FF
        ldy     $0E4C
        bne     L4D17
        and     $0CC5,x
        sta     $0CC5,x
        rts

L4D17:  ora     #$F6
        and     $0CCF,x
        sta     $0CCF,x
L4D1F:  rts

        sta     $0DAB,x
        rts

        sta     $D9
        jsr     L4B7E
        sta     $DA
        jsr     L40D9
        beq     L4D50
        pha
        lda     $0DC9,x
        sta     ($DD),y
        pla
        sta     $0DC9,x
        iny
        lda     $0C2F,x
        sta     ($DD),y
        iny
        lda     $0C39,x
L4D44:  sta     ($DD),y
        lda     $D9
        .byte   $9D
        .byte   $2F
L4D4A:  .byte   $0C
        lda     $DA
        sta     $0C39,x
L4D50:  sec
L4D51:  rts

        pha
        jsr     L40D9
        beq     L4D7A
        pha
        lda     $0DD3,x
        sta     ($DD),y
        pla
        sta     $0DD3,x
        iny
        lda     $0C2F,x
        sta     ($DD),y
        iny
        lda     $0C39,x
        sta     ($DD),y
        iny
        lda     $0DDD,x
        sta     ($DD),y
        pla
        sta     $0DDD,x
        sec
        rts

L4D7A:  pla
        sec
        rts

        lda     $0DD3,x
        beq     L4D96
        jsr     L40EA
        dec     $0DDD,x
        beq     L4D98
        iny
        lda     ($DD),y
        sta     $0C2F,x
        iny
        lda     ($DD),y
        sta     $0C39,x
L4D96:  sec
        rts

L4D98:  pha
        lda     ($DD),y
        sta     $0DD3,x
        lda     $DC
        sta     ($DD),y
        pla
        sta     $DC
        iny
        iny
        iny
        lda     ($DD),y
        sta     $0DDD,x
        sec
        rts

        sta     $D9
        jsr     L4B7E
        ldy     $0C25,x
        cpy     #$FE
        beq     L4DDA
        sta     $0E05,x
        lda     $D9
        lsr     a
        lsr     a
        lsr     a
        sta     $0DF1,x
        lda     #$00
        sta     $0DE7,x
        sta     $0E0F,x
        lda     $D9
        asl     a
        asl     a
        asl     a
        asl     a
        asl     a
        sta     $0DFB,x
        sec
        rts

L4DDA:  clc
        rts

        clc
        adc     $0E19,x
L4DE0:  sta     $0E19,x
        sta     $0E23,x
        sec
L4DE7:  rts

        sta     $D9
        lda     $0E19,x
        sbc     $D9
        .byte   $4C
        .byte   $E0
L4DF1:  eor     $193D
        asl     $E04C
        eor     $191D
        asl     $E04C
L4DFD:  eor     $195D
        asl     $E04C
        eor     $A818
        lda     $0E19,x
        cpy     #$04
        beq     L4E2A
        cpy     #$02
        beq     L4E2C
        cpy     #$06
        beq     L4E28
        cpy     #$07
        beq     L4E27
        cpy     #$05
        beq     L4E29
        cpy     #$03
        beq     L4E2B
        cpy     #$01
        beq     L4E2D
        sec
        rts

L4E27:  lsr     a
L4E28:  lsr     a
L4E29:  lsr     a
L4E2A:  lsr     a
L4E2B:  lsr     a
L4E2C:  lsr     a
L4E2D:  lsr     a
        .byte   $4C
        .byte   $E0
L4E30:  eor     $A818
        lda     $0E19,x
        cpy     #$04
        beq     L4E57
        cpy     #$02
        beq     L4E59
        cpy     #$06
        beq     L4E55
        cpy     #$07
        beq     L4E54
        cpy     #$05
        beq     L4E56
        cpy     #$03
        beq     L4E58
        cpy     #$01
        beq     L4E5A
        sec
        rts

L4E54:  asl     a
L4E55:  asl     a
L4E56:  asl     a
L4E57:  asl     a
L4E58:  asl     a
L4E59:  asl     a
L4E5A:  asl     a
        jmp     L4DE0

        sta     $D9
        lda     $0E19,x
        bne     L4E6A
        lda     $D9
        jmp     L4E78

L4E6A:  sta     $D8
L4E6C:  jsr     L4B7E
        jsr     L4B7E
        sta     $D9
        dec     $D8
        bne     L4E6C
L4E78:  jsr     L4B7E
        sta     $0C39,x
        lda     $D9
        sta     $0C2F,x
        sec
        rts

        sta     $D9
        lda     $0E19,x
        bne     L4E91
        lda     $D9
        jmp     L4E9F

L4E91:  sta     $D8
L4E93:  jsr     L4B7E
        jsr     L4B7E
        sta     $D9
        dec     $D8
        bne     L4E93
L4E9F:  jsr     L4B7E
        sta     $0C39,x
        lda     $D9
        sta     $0C2F,x
        inc     $0E19,x
        lda     $0E19,x
        .byte   $4C
        .byte   $E0
L4EB2:  eor     $26C9
        bcs     L4EE5
        cmp     #$06
        bcc     L4EC7
        sbc     #$06
        tay
        lda     $0E19,x
        sta     $E0,y
        jmp     L4EE5

L4EC7:  cmp     #$05
        beq     L4EE5
        cmp     #$03
        bcs     L4EE5
        tay
        lda     $0E19,x
        cpy     #$02
        bcc     L4EDA
        jmp     L4CEC

L4EDA:  cpy     #$01
        bcc     L4EE1
        jmp     L4CBE

L4EE1:  sec
        jmp     L4CDA

L4EE5:  sec
        rts

        cmp     #$03
        bcs     L4F02
        tay
        lda     $0E19,x
        cpy     #$02
        bcc     L4EF6
        jmp     L4CE8

L4EF6:  cpy     #$01
        bcc     L4EFE
        clc
        jmp     L4CB0

L4EFE:  sec
        jmp     L4CC3

L4F02:  sec
        rts

        jsr     L4F4D
        jmp     L4DE0

        jsr     L4F4D
        sta     $D9
        lda     $0E19,x
        sbc     $D9
        sta     $0E23,x
        sec
        rts

        jsr     L4F4D
        beq     L4F3B
        bne     L4F33
        jsr     L4F4D
        bne     L4F3B
        beq     L4F33
        jsr     L4F4D
        bpl     L4F3B
        bmi     L4F33
        jsr     L4F4D
        bmi     L4F3B
L4F33:  jsr     L4B7E
        jsr     L4B7E
        sec
        rts

L4F3B:  jsr     L4B7E
        sta     $D9
        jsr     L4B7E
        sta     $0C39,x
        lda     $D9
        sta     $0C2F,x
        sec
        rts

L4F4D:  sty     $D9
        cmp     #$26
        bcs     L4F8E
        cmp     #$06
        bcs     L4F79
        cmp     #$05
        beq     L4F84
        cmp     #$03
        bcs     L4F8E
        cmp     #$02
        bcc     L4F69
        ldy     $D9
        lda     $0D83,x
        rts

L4F69:  cmp     #$01
        bcc     L4F73
        ldy     $D9
        lda     $0D79,x
        rts

L4F73:  ldy     $D9
        lda     $0CD9,x
        rts

L4F79:  sbc     #$06
        tay
        lda     $E0,y
        pha
        ldy     $D9
        pla
        rts

L4F84:  ldy     #$0A
        lda     $2800,y
        pha
        ldy     $D9
        pla
        rts

L4F8E:  ldy     $D9
        lda     $0E23,x
L4F93:  rts

        lda     $0E42
        and     #$01
        tay
        lda     #$00
        sta     $0E40,y
        lda     $0CB1,x
        and     #$FC
        ora     #$02
        sta     $0CB1,x
        sta     $0E40
        ldy     #$02
        sty     $0E42
L4FB1:  rts

        lda     $0E42
        and     #$01
        tay
        lda     #$00
        sta     $0E40,y
        lda     $0CB1,x
        and     #$FC
        sta     $0CB1,x
        ldy     #$00
        sty     $0E42
        sta     $0E40
        rts

        ldy     #$01
        sty     $0E42
        ora     $0CB1,x
        sta     $0CB1,x
        sta     $0E40,y
        rts

        lda     #$00
        sta     $0DE7,x
        sta     $0E0F,x
        sta     $0DFB,x
        lda     #$D0
        sta     $0E05,x
        lda     #$02
        sta     $0DF1,x
        lda     #$FE
        sta     $0C25,x
        sec
        rts

        sta     $D9
        jsr     L4B7E
        sta     $0C39,x
        lda     $D9
        sta     $0C2F,x
        sec
        rts

L5008:  brk
        .byte   $10
L500A:  plp
        plp
L500C:  brk
        brk
L500E:  asl     a
        asl     a:$00
        brk
        brk
        .byte   $02
        brk
        ora     $02
        brk
        brk
        .byte   $02
        brk
        inc     a:$02,x
        brk
        .byte   $02
        brk
        sbc     a:$00,x
        brk
        ora     ($00,x)
        .byte   $02
        .byte   $02
        brk
        inc     a:$02,x
        .byte   $02
        .byte   $02
        brk
        inc     a:$02,x
        .byte   $02
        .byte   $02
        brk
        inc     a:$02,x
        .byte   $02
        .byte   $02
        brk
        inc     a:$02,x
        .byte   $02
        .byte   $02
        brk
        inc     a:$02,x
        .byte   $02
        .byte   $02
        brk
        inc     a:$02,x
        .byte   $02
        .byte   $02
        brk
        inc     a:$02,x
        .byte   $02
        .byte   $02
        brk
        inc     a:$02,x
        .byte   $02
        .byte   $02
        brk
        inc     a:$02,x
        .byte   $02
        .byte   $02
        brk
        inc     a:$02,x
        .byte   $02
        .byte   $02
        brk
        inc     a:$02,x
        .byte   $02
        .byte   $02
        brk
        inc     a:$02,x
        .byte   $02
        .byte   $02
        brk
        inc     a:$02,x
        .byte   $02
        .byte   $02
        brk
        inc     a:$02,x
        .byte   $02
        .byte   $02
        brk
        inc     a:$02,x
        .byte   $02
        .byte   $02
        brk
        inc     a:$02,x
        .byte   $02
        .byte   $02
        brk
        inc     a:$01,x
        .byte   $02
        brk
        brk
        brk
        php
        .byte   $04
        php
        .byte   $FC
L5096:  php
        .byte   $FC
        jsr     LFEFC
        brk
        php
        asl     a
        .byte   $50
L509F:  .byte   $FF
        inc     $0800,x
        brk
        php
        ora     ($18,x)
        .byte   $02
        php
        ora     ($FE,x)
        brk
        php
        .byte   $03
        php
        sbc     $0508,y
        php
        .byte   $FC
        php
        ora     $08
        sbc     $0508,y
        php
        .byte   $FC
        php
        ora     $08
        .byte   $FA
        php
        ora     $08
        .byte   $FC
        php
        ora     $08
        .byte   $FA
        php
        ora     $08
        .byte   $FA
        inc     $0800,x
        php
        jsr     L20FE
        brk
        ora     ($80,x)
        inc     $0800,x
        asl     a
        .byte   $D0
L50DB:  .byte   $FF
        .byte   $FE
        brk
L50DE:  brk
L50DF:  brk
        iny
        cmp     $C8,x
        cmp     #$74
        ldx     $B3C3,y
        ldy     $26A9
        ldy     #$28
        .byte   $97
        ldy     $AA8E
        stx     $1A
        .byte   $7F
        sed
        .byte   $77
        .byte   $3C
        adc     ($E0),y
        ror     a
        cpx     #$64
        .byte   $37
        .byte   $5F
        dec     $D259,x
        .byte   $54
        .byte   $0F
        bvc     L5096
        .byte   $4B
        .byte   $53
        .byte   $47
        eor     ($43),y
        txa
        .byte   $3F
        sed
        .byte   $3B
        txs
        sec
        adc     L6D35
        .byte   $32
        tya
        .byte   $2F
        .byte   $EC
        .byte   $2C
L5118:  ror     $2A
        .byte   $04
        plp
        cmp     $25
        ldx     $23
        lda     $21
        cmp     ($1F,x)
        sbc     L4A1D,y
        .byte   $1C
        .byte   $B3
        .byte   $1A
        .byte   $33
        ora     $17C8,y
        .byte   $72
        asl     $2F,x
        ora     $FF,x
        .byte   $13
        .byte   $DF
        .byte   $12
        .byte   $CF
        ora     ($CF),y
        bpl     L5118
        .byte   $0F
        sbc     $210E,y
        asl     $0D56
        stx     $0C,y
        sbc     ($0B,x)
        rol     $0B,x
        sty     $0A,x
        .byte   $FC
        ora     #$6C
        ora     #$E4
        php
        .byte   $64
        php
        .byte   $EB
        .byte   $07
        adc     $0D07,y
        .byte   $07
        .byte   $A7
        asl     $47
        asl     $ED
        ora     $97
        ora     $47
        ora     $FA
        .byte   $04
        .byte   $B2
        .byte   $04
        .byte   $6F
        .byte   $04
        .byte   $2F
        .byte   $04
        .byte   $F2
        .byte   $03
        lda     $8303,y
        .byte   $03
        bvc     L5175
        jsr     LF303
L5175:  .byte   $02
        iny
        .byte   $02
        ldy     #$02
        .byte   $7A
        .byte   $02
        lsr     $02,x
        .byte   $34
        .byte   $02
        .byte   $14
        .byte   $02
        inc     $01,x
        cmp     $BE01,y
        ora     ($A5,x)
        ora     ($8D,x)
        ora     ($76,x)
        ora     ($61,x)
        ora     ($4C,x)
        ora     ($39,x)
        ora     ($27,x)
        ora     ($16,x)
        ora     ($06,x)
        ora     ($F7,x)
        brk
        sbc     #$00
        .byte   $DC
        brk
        .byte   $CF
        brk
L51A2:  brk
L51A3:  brk
        brk
        asl     $0F00,x
        .byte   $80
        .byte   $07
        cpy     #$03
        brk
        asl     a
        brk
        ora     $80
        .byte   $02
        brk
        asl     $E0
        ora     ($F0,x)
        brk
        sei
        brk
        .byte   $3C
        brk
        rti

        ora     ($A0,x)
        brk
        brk
        .byte   $03
L51C2:  brk
        .byte   $FF
        .byte   $80
        rti

        jsr     L2040
        bpl     L520B
        bpl     L51D5
        .byte   $04
        .byte   $02
        php
        .byte   $04
        .byte   $20
L51D2:  brk
        brk
        brk
L51D5:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        cpy     #$80
        .byte   $80
        .byte   $80
        .byte   $80
        .byte   $80
        .byte   $80
        .byte   $80
        .byte   $80
        .byte   $80
        brk
        brk
        brk
        cpy     #$80
L5207:  .byte   $80
        .byte   $80
        .byte   $80
        .byte   $80
L520B:  .byte   $80
        .byte   $80
        .byte   $80
        .byte   $80
        .byte   $80
        .byte   $80
        .byte   $80
        jsr     L2020
        jsr     L2020
        .byte   $1F
        ora     $161A,x
        .byte   $12
        .byte   $0C
        asl     $03
        ora     ($00,x)
        jsr     L2020
        ora     $0C16,x
        .byte   $04
        ora     ($00,x)
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        rti

        rti

        rti

        rti

        rti

        rti

        .byte   $3F
        .byte   $3B
        and     $2D,x
        bit     $18
        .byte   $0C
        .byte   $04
        ora     ($00,x)
        rti

        rti

        rti

        .byte   $3B
        and     $0418
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
L5252:  .byte   $03
        brk
        brk
        php
        php
        php
        php
        php
        php
        .byte   $04
        php
        php
        php
        php
        php
        php
        php
        php
        php
        php
        php
        php
        php
        php
        php
        php
        php
        php
        php
L526F:  brk
        .byte   $3C
        brk
        brk
        ora     ($02,x)
        .byte   $03
        .byte   $04
        ora     $07
        asl     $07
        php
        ora     #$0A
        .byte   $0B
        .byte   $0C
        ora     $0F0E
        bpl     L5296
        .byte   $12
        .byte   $13
        .byte   $14
        ora     $16,x
        .byte   $17
        clc
L528C:  .byte   $2C
L528D:  rti

L528E:  brk
L528F:  brk
        .byte   $04
        brk
        php
        brk
        .byte   $0B
        brk
L5296:  asl     $1200
        brk
        asl     $00,x
        .byte   $1A
        brk
        ora     $2000,x
        brk
        .byte   $23
        brk
        rol     $00
        and     #$00
        bit     $2F00
        brk
        bmi     L52AE
L52AE:  .byte   $32
        brk
        .byte   $34
        brk
        and     $00,x
        .byte   $37
        brk
        and     $3B00,y
        brk
        and     $3E00,x
        brk
        .byte   $3F
        brk
L52C0:  brk
        brk
        brk
        .byte   $FF
        .byte   $FF
        .byte   $FF
        brk
        brk
        brk
        brk
        .byte   $FF
        .byte   $FF
        .byte   $FF
        .byte   $FF
        .byte   $FF
        .byte   $FF
        .byte   $FF
        .byte   $FF
        .byte   $FF
        .byte   $FF
        .byte   $FF
        .byte   $FF
        .byte   $FF
        .byte   $FF
        .byte   $FF
        php
        php
        php
        php
        php
        php
        php
        php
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
        and     $3D3D,x
        and     $0808,x
        php
        asl     a
        asl     a
        asl     a
        asl     a
        asl     a
        asl     a
        asl     a
        asl     a
        asl     a
        asl     a
        asl     a
        asl     a
        asl     a
        asl     a
        asl     a
        asl     a
        asl     a
        asl     a
        ora     $3F3F,x
        ora     $1D1D,x
        ora     $201D,x
        jsr     L2020
        plp
        plp
        plp
        plp
        plp
        brk
        ora     ($02,x)
        .byte   $03
        .byte   $04
        ora     $06
        .byte   $07
        brk
        .byte   $02
        .byte   $04
        brk
        .byte   $02
        .byte   $04
        brk
        .byte   $02
        .byte   $04
        asl     $00
        .byte   $02
        .byte   $04
        asl     $00
        .byte   $02
        .byte   $04
        asl     $00
        .byte   $02
        .byte   $04
        brk
        .byte   $02
        .byte   $04
        brk
        .byte   $02
        .byte   $04
        brk
        .byte   $02
        .byte   $04
        brk
        .byte   $02
        .byte   $04
        brk
        .byte   $02
        .byte   $04
        brk
        .byte   $02
        .byte   $04
        .byte   $07
        asl     $07
        asl     $07
        asl     $06
        .byte   $07
        asl     $07
        asl     $07
        .byte   $04
        asl     $00
        .byte   $02
        .byte   $02
        iny
        cli
        sbc     $3258,x
        eor     L5952,y
        iny
        cli
        sbc     $3258,x
        eor     L5952,y
        .byte   $9C
        eor     L5CC5,y
        sec
        .byte   $5F
        lda     $61
        .byte   $73
        adc     $99
        .byte   $67
        and     ($74,x)
        .byte   $BF
        .byte   $74
        sbc     L7374,x
        adc     $5E,x
        adc     ($1A),y
        .byte   $72
        ror     $72,x
        cpy     $73
        ora     $AC6B
        .byte   $6B
        .byte   $67
        jmp     (L6B08)

        .byte   $3F
L538E:  ror     a
L538F:  .byte   $62
        ror     a
        .byte   $83
        ror     a
        tya
        ror     a
        cpy     #$6A
        inc     $6A
        .byte   $CF
        adc     $FE,x
        adc     $2F,x
        ror     $B9,x
        adc     #$EB
        adc     #$15
        ror     a
        bit     $DD6D
L53A8:  adc     L6E8E
        bit     $6F
        .byte   $A3
        .byte   $6F
        .byte   $22
        bvs     L5431
        bvs     L53A8
        bvs     L53ED
        adc     ($6D),y
        .byte   $54
        dec     $2656
        .byte   $57
        ldy     $55
        eor     $56,x
        .byte   $8F
        .byte   $54
        cmp     $2754,x
        eor     $54,x
        .byte   $57
        sty     $EE57
        .byte   $57
        bvc     L5427
        rts

        cli
        ror     a
        cli
        .byte   $7C
        cli
        .byte   $74
        cli
        ldx     $58
        ora     ($00,x)
        .byte   $02
        brk
        .byte   $03
        brk
        brk
        brk
        ora     $00
        asl     $00
        .byte   $07
        brk
        brk
        brk
        ora     #$00
        asl     a
        brk
L53ED:  brk
        brk
        .byte   $0C
        brk
        ora     a:$00
        brk
        .byte   $0F
        brk
        bpl     L53F9
L53F9:  ora     ($00),y
        brk
        brk
        .byte   $13
        brk
        .byte   $14
        brk
        ora     $00,x
        brk
        brk
        .byte   $17
        brk
        clc
        brk
        ora     $00,y
        brk
        .byte   $1B
        brk
        .byte   $1C
        brk
        brk
        brk
        asl     $1F00,x
        brk
        brk
        brk
        and     ($00,x)
        .byte   $22
        brk
        brk
        brk
        bit     $00
        and     $00
        brk
        brk
        .byte   $27
        brk
L5427:  plp
        brk
        brk
        brk
        rol     a
        brk
        .byte   $2B
        brk
        brk
        brk
L5431:  and     $2E00
        brk
        brk
        brk
        brk
        brk
        and     ($00),y
        brk
        brk
        .byte   $33
        brk
        brk
        brk
        brk
        brk
        rol     $00,x
        brk
        brk
        sec
        brk
        brk
        brk
        .byte   $3A
        brk
        brk
        brk
        .byte   $3C
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
L5459:  brk
L545A:  brk
L545B:  brk
L545C:  brk
L545D:  brk
L545E:  brk
        .byte   $02
        plp
        php
        brk
        .byte   $02
        .byte   $FC
        php
        sed
        .byte   $02
        bvs     L546B
        .byte   $12
L546B:  brk
        brk
        .byte   $87
        .byte   $5F
        .byte   $54
        stx     $67
        .byte   $54
        bcc     L5475
L5475:  .byte   $82
        brk
        txa
        brk
        brk
        asl     a
        brk
        brk
        .byte   $02
        bmi     L5482
L5480:  brk
        .byte   $02
L5482:  sed
        asl     $00
        php
        .byte   $FC
        .byte   $04
        sed
        .byte   $02
        brk
        .byte   $02
        asl     $00,x
        brk
        .byte   $87
        adc     $8654,x
        .byte   $89
        .byte   $54
        bcc     L5497
L5497:  .byte   $82
        brk
        txa
        ldy     #$00
        .byte   $0C
        brk
        brk
        .byte   $02
        plp
        .byte   $12
        brk
        .byte   $02
        .byte   $FC
        .byte   $02
        sed
        .byte   $02
        .byte   $FC
        .byte   $02
        sed
        .byte   $04
        .byte   $FC
        .byte   $02
        beq     L54B2
        .byte   $02
        .byte   $B0
L54B2:  .byte   $FF
        .byte   $02
        jsr     L0200
        .byte   $B0
L54B8:  .byte   $FF
        .byte   $02
        jsr     L0200
        .byte   $90
L54BE:  .byte   $FF
        .byte   $02
        bvc     L54C2
L54C2:  .byte   $02
        rts

        .byte   $FF
        .byte   $02
        bvc     L54C8
L54C8:  .byte   $02
        .byte   $70
L54CA:  .byte   $FF
        .byte   $02
        rti

        brk
        .byte   $02
        .byte   $70
L54D0:  .byte   $FF
        .byte   $02
        bvc     L54D4
L54D4:  .byte   $02
        .byte   $70
L54D6:  .byte   $FF
        .byte   $02
        bvc     L54DA
L54DA:  .byte   $02
        .byte   $70
L54DC:  .byte   $FF
        .byte   $87
        .byte   $9F
        .byte   $54
        stx     $AD
        .byte   $54
        bcc     L54E5
L54E5:  .byte   $82
        brk
        txa
        ldy     #$00
        bpl     L54EC
L54EC:  brk
        .byte   $02
        plp
        .byte   $12
        brk
        .byte   $02
        .byte   $FC
        .byte   $04
        sed
        asl     $FC
        .byte   $02
        beq     L54FC
        .byte   $02
        rts

L54FC:  brk
        .byte   $02
        cpy     #$FF
        .byte   $02
        .byte   $80
        brk
        .byte   $02
        ldy     #$FF
        .byte   $02
        .byte   $80
        brk
        .byte   $02
        .byte   $B0
L550B:  .byte   $FF
        .byte   $02
        .byte   $80
        brk
        .byte   $02
        cpy     #$FF
        .byte   $02
        ldy     #$00
        .byte   $02
        .byte   $B0
L5517:  .byte   $FF
        .byte   $02
        cpy     #$00
        .byte   $02
        .byte   $90
L551D:  .byte   $FF
        .byte   $02
        bpl     L5522
        .byte   $02
L5522:  rts

        .byte   $FF
        .byte   $02
        bvs     L5528
        .byte   $87
L5528:  sbc     $8654
        .byte   $F7
        .byte   $54
        bcc     L552F
L552F:  .byte   $82
        brk
        txa
        ldy     #$00
        bpl     L5536
L5536:  brk
        .byte   $02
        .byte   $0C
        .byte   $02
        brk
        .byte   $02
        .byte   $04
        php
        brk
        .byte   $02
        .byte   $04
        asl     a
        brk
        .byte   $02
        .byte   $04
        asl     $00
        .byte   $02
        .byte   $04
        asl     $00
        .byte   $02
        .byte   $04
        .byte   $04
        brk
        .byte   $02
        .byte   $04
        php
        brk
        .byte   $02
        bmi     L5559
        .byte   $02
        brk
        brk
L5559:  .byte   $02
        rts

        brk
        .byte   $02
        brk
        brk
        .byte   $02
        ldy     #$00
        .byte   $02
        brk
        brk
        .byte   $02
        bvs     L5568
L5568:  .byte   $02
L5569:  bvc     L5569
        .byte   $02
        brk
        brk
        .byte   $02
        rti

        brk
        .byte   $02
        brk
        brk
        .byte   $02
        bcc     L5577
L5577:  .byte   $02
        brk
        brk
        .byte   $02
        cpx     #$FE
        .byte   $02
        brk
        brk
        .byte   $04
        rts

        brk
        .byte   $02
L5584:  bcs     L5584
        .byte   $02
        brk
        brk
        .byte   $04
        bvs     L558C
L558C:  .byte   $02
        ldy     #$FE
        .byte   $02
        ldy     #$00
        .byte   $02
        brk
        brk
        .byte   $02
        rts

        brk
        .byte   $02
        rts

        inc     $B002,x
        brk
        .byte   $02
        bcc     L55A1
L55A1:  .byte   $02
        brk
        brk
        .byte   $87
        .byte   $37
        eor     $86,x
        .byte   $53
        eor     $90,x
        brk
        .byte   $82
        brk
        txa
        ldy     #$00
        ora     a:$00,x
        asl     $00
        .byte   $02
        .byte   $0C
        .byte   $02
        .byte   $04
        php
        brk
        .byte   $02
        .byte   $04
        asl     a
        brk
        .byte   $02
        .byte   $04
        asl     $00
        .byte   $02
        .byte   $04
        asl     $00
        .byte   $02
        .byte   $04
        .byte   $04
        brk
        .byte   $02
        .byte   $04
        .byte   $14
        brk
        .byte   $02
        .byte   $04
        .byte   $12
        brk
        .byte   $02
        bmi     L55DA
        asl     $00
        brk
L55DA:  .byte   $02
        rts

        brk
        .byte   $02
        brk
        brk
        .byte   $02
        ldy     #$00
        .byte   $02
        brk
        brk
        .byte   $02
        bvs     L55E9
L55E9:  .byte   $02
L55EA:  bvc     L55EA
        .byte   $02
        brk
        brk
        .byte   $02
        rti

        brk
        .byte   $02
        brk
        brk
        .byte   $02
        bcc     L55F8
L55F8:  .byte   $02
        brk
        brk
        .byte   $02
        cpx     #$FE
        .byte   $02
        brk
        brk
        .byte   $04
        rts

        brk
        .byte   $02
L5605:  bcs     L5605
        .byte   $02
        brk
        brk
        .byte   $04
        bvs     L560D
L560D:  .byte   $02
        rti

        .byte   $FF
        .byte   $02
        bvs     L5613
L5613:  .byte   $02
        rts

        brk
        .byte   $02
        beq     L5619
L5619:  .byte   $02
L561A:  bcc     L561A
        .byte   $02
        cpx     #$00
        .byte   $02
        brk
        brk
        .byte   $02
        bne     L5625
L5625:  .byte   $02
L5626:  beq     L5626
        .byte   $02
        bne     L562C
        .byte   $02
L562C:  bcs     L562C
        .byte   $02
        brk
        brk
        .byte   $02
        cpy     #$00
        .byte   $02
        bpl     L5638
        .byte   $02
L5638:  cpy     #$FE
        .byte   $02
        brk
        brk
        .byte   $02
        bpl     L5641
        .byte   $02
L5641:  cpx     #$01
        .byte   $02
        brk
        brk
        .byte   $02
        cpx     #$FD
        .byte   $02
        bmi     L564F
L564C:  .byte   $02
        brk
        brk
L564F:  .byte   $02
        jsr     L0201
        brk
        brk
        .byte   $87
        ldy     $55,x
        stx     $D4
        eor     $90,x
        brk
        .byte   $82
        brk
        txa
        ldy     #$00
        .byte   $2F
        brk
        brk
        .byte   $02
        .byte   $34
        .byte   $02
        .byte   $FC
        .byte   $02
        .byte   $FC
        .byte   $04
        brk
        asl     $FC
        .byte   $02
        beq     L5675
        asl     a:$00
L5675:  .byte   $87
        adc     $56
        stx     $6F
        lsr     $90,x
        brk
        .byte   $82
        brk
        txa
        rts

        brk
        .byte   $02
        txa
        brk
        brk
        stx     $00
        brk
        .byte   $02
        .byte   $3C
        .byte   $02
        brk
        .byte   $02
        sed
        .byte   $02
        brk
        .byte   $02
        .byte   $FC
        .byte   $02
        sed
        .byte   $04
        .byte   $FC
        .byte   $02
        .byte   $0C
        .byte   $02
        brk
        php
        .byte   $FC
        .byte   $02
        sed
        .byte   $02
        .byte   $FC
        .byte   $02
        bvc     L56AB
        .byte   $02
        .byte   $90
L56A6:  .byte   $FF
        .byte   $02
        ldy     #$FF
        .byte   $02
L56AB:  cpy     #$FF
        .byte   $02
        ldy     #$FF
        .byte   $04
        .byte   $B0
L56B2:  .byte   $FF
        .byte   $02
        ldy     #$FF
        .byte   $02
        rti

        .byte   $03
        .byte   $02
        bne     L56BC
L56BC:  .byte   $02
        jsr     L0201
        beq     L56C2
L56C2:  .byte   $02
        bne     L56C5
L56C5:  .byte   $02
        bvc     L56C9
        .byte   $02
L56C9:  bmi     L56CC
        .byte   $02
L56CC:  bvs     L56CF
        .byte   $87
L56CF:  .byte   $89
        lsr     $86,x
        lda     ($56,x)
        bcc     L56D6
L56D6:  .byte   $82
        brk
        txa
        ldy     #$00
        bpl     L56DD
L56DD:  brk
        .byte   $02
        .byte   $3C
        asl     $00
        .byte   $02
        sed
        .byte   $02
        brk
        .byte   $02
        .byte   $FC
        .byte   $02
        sed
        .byte   $04
        .byte   $FC
        .byte   $02
        .byte   $0C
        .byte   $02
        brk
        php
        .byte   $FC
        .byte   $02
        sed
        .byte   $02
        .byte   $FC
        .byte   $02
        bvc     L5700
        .byte   $04
        brk
        brk
        .byte   $02
        .byte   $90
L56FE:  .byte   $FF
        .byte   $02
L5700:  ldy     #$FF
        .byte   $02
        cpy     #$FF
        .byte   $02
        ldy     #$FF
        .byte   $04
        .byte   $B0
L570A:  .byte   $FF
        .byte   $02
        ldy     #$FF
        .byte   $02
        rti

        .byte   $03
        .byte   $02
        bne     L5714
L5714:  .byte   $02
        jsr     L0201
        beq     L571A
L571A:  .byte   $02
        bne     L571D
L571D:  .byte   $02
        bvc     L5721
        .byte   $02
L5721:  bmi     L5724
        .byte   $02
L5724:  bvs     L5727
        .byte   $87
L5727:  dec     $8656,x
        inc     $56,x
        bcc     L572E
L572E:  .byte   $82
        brk
        txa
        ldy     #$00
        .byte   $12
        brk
        brk
        .byte   $02
        .byte   $1C
        .byte   $02
        brk
        asl     $0204
        bvs     L5744
        .byte   $02
L5740:  bne     L5740
        .byte   $02
        .byte   $90
L5744:  brk
        .byte   $02
        bvc     L5748
L5748:  .byte   $02
L5749:  bne     L5749
        .byte   $04
        bvs     L574E
L574E:  .byte   $02
        .byte   $80
        inc     $B002,x
        brk
        .byte   $87
        rol     $57,x
        stx     $3C
        .byte   $57
        bcc     L575C
L575C:  .byte   $82
        brk
        txa
        ldy     #$00
        php
        brk
        brk
        .byte   $02
        .byte   $1C
        .byte   $02
        brk
        .byte   $02
        .byte   $04
        .byte   $02
        brk
        .byte   $02
        .byte   $04
        .byte   $02
        brk
        .byte   $02
        .byte   $04
        .byte   $02
        brk
        .byte   $02
        cpx     #$02
        .byte   $02
        bne     L577A
L577A:  .byte   $02
        bpl     L577E
        .byte   $02
L577E:  .byte   $80
        brk
        .byte   $02
        bvs     L5783
L5783:  .byte   $02
        bmi     L5787
        .byte   $02
L5787:  beq     L5789
L5789:  .byte   $02
        rti

        ora     ($87,x)
        .byte   $64
        .byte   $57
        stx     $74
        .byte   $57
        bcc     L5794
L5794:  .byte   $82
        brk
        txa
        ldy     #$00
        .byte   $07
        brk
        brk
        .byte   $02
        .byte   $14
        .byte   $04
        brk
        .byte   $02
        .byte   $04
        asl     $00
        .byte   $02
        .byte   $04
        .byte   $02
        brk
        .byte   $02
        .byte   $04
        .byte   $02
        brk
        .byte   $02
        .byte   $04
        .byte   $02
        brk
        .byte   $02
        .byte   $04
        .byte   $02
        brk
        .byte   $04
        .byte   $04
        .byte   $02
        brk
        .byte   $02
        bne     L57C2
        .byte   $02
        brk
        brk
        .byte   $02
L57BF:  beq     L57BF
        .byte   $02
L57C2:  brk
        brk
        .byte   $02
L57C5:  bne     L57C5
        .byte   $02
        brk
        brk
        .byte   $02
        bcs     L57CE
        .byte   $02
L57CE:  brk
        brk
        .byte   $02
        cpx     #$FE
        .byte   $02
        brk
        brk
        .byte   $02
        .byte   $10
L57D8:  .byte   $FF
        .byte   $02
        brk
        brk
        .byte   $02
        rts

        ora     ($02,x)
        brk
        brk
        .byte   $02
        cpx     #$FE
        .byte   $02
        brk
        brk
        .byte   $02
L57E9:  bcs     L57E9
        .byte   $02
        brk
        brk
        .byte   $87
        .byte   $9C
        .byte   $57
        stx     $B8
        .byte   $57
        bcc     L57F6
L57F6:  .byte   $82
        brk
        txa
        ldy     #$00
        .byte   $12
        brk
        brk
        .byte   $02
        .byte   $14
        asl     a
        brk
        .byte   $02
        .byte   $04
        asl     $00
        .byte   $02
        .byte   $04
        .byte   $02
        brk
        .byte   $02
        .byte   $04
        .byte   $02
        brk
        .byte   $02
        .byte   $04
        .byte   $02
        brk
        .byte   $02
        .byte   $04
        .byte   $02
        brk
        .byte   $04
        .byte   $04
        .byte   $02
        brk
        .byte   $02
        bne     L5824
        php
        brk
        brk
        .byte   $02
L5821:  beq     L5821
        .byte   $02
L5824:  brk
        brk
        .byte   $02
L5827:  bne     L5827
        .byte   $02
        brk
        brk
        .byte   $02
        bcs     L5830
        .byte   $02
L5830:  brk
        brk
        .byte   $02
        cpx     #$FE
        .byte   $02
        brk
        brk
        .byte   $02
        .byte   $10
L583A:  .byte   $FF
        .byte   $02
        brk
        brk
        .byte   $02
        rts

        ora     ($02,x)
        brk
        brk
        .byte   $02
        cpx     #$FE
        .byte   $02
        brk
        brk
        .byte   $02
L584B:  bcs     L584B
        .byte   $02
        brk
        brk
        .byte   $87
        inc     $8657,x
        .byte   $1A
        cli
        bcc     L5858
L5858:  .byte   $82
        brk
        txa
        ldy     #$00
        ora     $00,x
        brk
        .byte   $82
        asl     a
        .byte   $B2
        .byte   $07
        bcs     L5868
        .byte   $2C
        asl     a
L5868:  brk
        brk
        .byte   $82
        asl     a
        .byte   $B2
        .byte   $07
        bcs     L5872
        and     #$0A
L5872:  brk
        brk
        .byte   $B2
        .byte   $07
        lda     #$01
        bcs     L5881
        brk
        brk
        .byte   $AB
        brk
        bcs     L5886
        .byte   $B0
L5881:  .byte   $07
        .byte   $02
        .byte   $3C
        .byte   $02
        brk
L5886:  .byte   $02
        cpx     $02
        .byte   $FC
        .byte   $04
        sed
        .byte   $04
        .byte   $FC
        .byte   $02
        bvc     L5893
        .byte   $02
        .byte   $70
L5893:  inc     $D002,x
        .byte   $FF
        .byte   $02
        .byte   $F0
L5899:  .byte   $FF
        .byte   $02
        cpx     #$FF
        .byte   $02
        brk
        brk
        .byte   $02
        cpx     #$FF
        .byte   $02
        .byte   $F0
L58A5:  .byte   $FF
        .byte   $87
        .byte   $82
        cli
        stx     $8E
        cli
        bcc     L58AE
L58AE:  .byte   $82
        brk
        txa
        brk
        brk
        .byte   $02
        txa
        .byte   $80
        brk
        stx     $00
        brk
        .byte   $02
        .byte   $3C
        asl     L0200,x
        cpy     $9E
        brk
        .byte   $02
        bcc     L58CC
        ldx     a:$00,y
        .byte   $87
        tsx
        cli
        .byte   $86
L58CC:  .byte   $C2
        cli
        bcc     L58D0
L58D0:  .byte   $82
        brk
        txa
        ldy     #$00
        rts

        .byte   $87
        .byte   $62
        eor     L6686,y
        eor     $90,y
        .byte   $82
        brk
        txa
        ldy     #$00
        adc     $A08A,x
        brk
        adc     $E499,x
        cli
        brk
        brk
        bmi     L58EF
L58EF:  .byte   $02
        .byte   $3C
        asl     L0200,x
        cpy     $6E
        brk
        .byte   $02
        brk
        asl     $BE
        brk
        brk
        .byte   $87
        sbc     $8658
        .byte   $F7
        cli
        bcc     L5905
L5905:  .byte   $82
        brk
        txa
        ldy     #$00
        rts

        .byte   $87
        .byte   $7C
        eor     $8386,y
        eor     $90,y
        .byte   $82
        brk
        txa
        ldy     #$00
        adc     $A08A,x
        brk
        adc     $1999,x
        eor     $00,y
        lsr     L0200,x
        .byte   $3C
        asl     L0200,x
        cpy     $0C
        brk
        .byte   $02
        bpl     L5934
        dey
        brk
        brk
        .byte   $87
        .byte   $22
L5934:  eor     $2C86,y
        eor     $90,y
        .byte   $82
        brk
        txa
        ldy     #$00
        eor     $00
        brk
        sty     L0200
        .byte   $3C
        rol     $00
        .byte   $02
        cpy     $0C
        brk
        .byte   $02
        cpy     #$03
        ldx     a:$00,y
L5952:  .byte   $87
        .byte   $42
        eor     L4C86,y
        eor     $90,y
        .byte   $82
        brk
        txa
        ldy     #$00
        rts

        brk
        brk
        .byte   $02
        .byte   $3C
        .byte   $FC
        brk
        .byte   $02
        bcc     L5970
        .byte   $FC
        brk
        brk
        .byte   $87
        .byte   $62
        .byte   $59
        .byte   $86
L5970:  ror     $59
        bcc     L5974
L5974:  .byte   $82
        brk
        txa
        ldy     #$00
        .byte   $7F
        brk
        brk
        .byte   $02
        .byte   $3C
        .byte   $FC
        brk
        .byte   $FF
        .byte   $FF
        ora     $02
        bpl     L598B
        .byte   $FC
        brk
        brk
        .byte   $FF
        .byte   $FF
L598B:  asl     $87
        .byte   $7C
        eor     $8386,y
        eor     $90,y
        .byte   $82
        brk
        txa
        ldy     #$00
        .byte   $7F
        brk
        brk
        .byte   $82
        .byte   $03
        .byte   $80
        .byte   $80
        .byte   $20
L59A1:  stx     L4302
        .byte   $13
        .byte   $44
        .byte   $14
        brk
        .byte   $04
        .byte   $44
        .byte   $02
        .byte   $43
        .byte   $13
        .byte   $44
        .byte   $13
        .byte   $44
        .byte   $02
        .byte   $43
        sty     $44
        sty     $43
        sty     $44
        .byte   $04
        lsr     $84
        .byte   $44
        .byte   $04
        .byte   $43
        sty     $41
        .byte   $04
        .byte   $43
        .byte   $03
        .byte   $44
        .byte   $14
        brk
        .byte   $04
        .byte   $44
        .byte   $02
        eor     ($13,x)
        .byte   $42
        .byte   $14
        brk
        .byte   $04
        .byte   $42
        .byte   $02
        eor     ($13,x)
        .byte   $42
        .byte   $13
        .byte   $42
        .byte   $02
        eor     ($84,x)
        .byte   $42
        sty     $41
        sty     $42
        .byte   $04
        .byte   $44
        sty     $42
        sty     $41
        sty     $3F
        .byte   $04
        sta     ($00,x)
        inc     $843D,x
        .byte   $3F
        sty     $81
        brk
        inc     $843D,x
        .byte   $3F
        .byte   $04
        sta     ($00,x)
        inc     $8441,x
        .byte   $3F
        sty     $81
        brk
        inc     $843D,x
        .byte   $3C
        sty     $81
        brk
        asl     a:$8F
        .byte   $80
        brk
        .byte   $2B
        stx     L4802
        .byte   $14
        pha
        .byte   $14
        lsr     $14
        lsr     $14
        .byte   $44
        .byte   $14
        .byte   $44
        .byte   $14
        lsr     $14
        lsr     $14
        .byte   $8F
        brk
        pha
        .byte   $14
        pha
        .byte   $14
        lsr     $14
        lsr     $14
        .byte   $44
        .byte   $14
        .byte   $44
        .byte   $14
        .byte   $43
        .byte   $14
        .byte   $43
        .byte   $14
        eor     ($13,x)
        brk
        .byte   $42
        .byte   $3C
        .byte   $14
        .byte   $3C
        .byte   $14
        and     $3C84,x
        .byte   $14
        .byte   $3C
        .byte   $14
        .byte   $3C
        .byte   $14
        and     $3C84,x
        .byte   $14
        .byte   $3C
        .byte   $14
        .byte   $3C
        .byte   $14
        and     $3C84,x
        .byte   $14
        .byte   $3C
        .byte   $14
        .byte   $3C
        .byte   $14
        and     $3C84,x
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3C
        sty     $3A
        .byte   $14
        sec
        .byte   $14
        sec
        .byte   $14
        .byte   $3A
        sty     $38
        .byte   $14
        .byte   $37
        .byte   $14
        .byte   $37
        .byte   $14
        sec
        sty     $37
        .byte   $04
        sec
        .byte   $14
        sec
        .byte   $14
        sec
        .byte   $14
        brk
        .byte   $04
        .byte   $3C
        .byte   $14
        .byte   $3C
        .byte   $14
        and     $3C84,x
        .byte   $14
        .byte   $3C
        .byte   $14
        .byte   $3C
        .byte   $14
        and     $3C84,x
        .byte   $14
        .byte   $3C
        .byte   $14
        .byte   $3C
        .byte   $14
        and     $3C84,x
        .byte   $14
        .byte   $3C
        .byte   $14
        .byte   $3C
        .byte   $14
        and     $3C84,x
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3C
        sty     $3A
        .byte   $14
        sec
        .byte   $14
        sec
        .byte   $14
        .byte   $3A
        sty     $38
        .byte   $14
        .byte   $37
        .byte   $14
        .byte   $37
        .byte   $14
        sec
        sty     $37
        .byte   $14
        sec
        .byte   $14
        sec
        .byte   $14
        .byte   $3A
        sty     $38
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3C
        sty     $3A
        .byte   $14
        sec
        .byte   $14
        sec
        .byte   $14
        .byte   $3A
        sty     $38
        .byte   $14
        .byte   $37
        .byte   $14
        .byte   $37
        .byte   $14
        sec
        sty     $37
        .byte   $14
        sec
        .byte   $14
        sec
        .byte   $14
        sec
        .byte   $14
        brk
        .byte   $04
        .byte   $3C
        .byte   $14
        .byte   $3C
        .byte   $14
        and     $3C09,x
        ora     #$3C
        .byte   $14
        .byte   $3C
        .byte   $14
        .byte   $3C
        .byte   $14
        and     $3C09,x
        ora     #$3C
        .byte   $14
        .byte   $3C
        .byte   $14
        .byte   $3C
        .byte   $14
        and     $3C09,x
        ora     #$3C
        .byte   $14
        .byte   $3C
        .byte   $14
        .byte   $3C
        .byte   $14
        and     $3C09,x
        ora     #$3C
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3C
        ora     #$3A
        ora     #$3A
        .byte   $14
        sec
        .byte   $14
        sec
        .byte   $14
        .byte   $3A
        ora     #$38
        ora     #$38
        .byte   $14
        .byte   $37
        .byte   $14
        .byte   $37
        .byte   $14
        sec
        ora     #$37
        ora     #$37
        .byte   $14
        sec
        .byte   $14
        sec
        .byte   $14
        .byte   $3A
        ora     #$38
        ora     #$38
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3C
        ora     #$3A
        ora     #$3A
        .byte   $14
        sec
        .byte   $14
        sec
        .byte   $14
        .byte   $3A
        ora     #$38
        ora     #$38
        .byte   $14
        .byte   $37
        .byte   $14
        .byte   $37
        .byte   $14
        sec
        ora     #$37
        ora     #$37
        .byte   $14
        sec
        .byte   $14
        sec
        .byte   $14
        sec
        .byte   $14
        brk
        .byte   $04
        .byte   $3C
        .byte   $14
        .byte   $3C
        .byte   $14
        and     $3C09,x
        ora     #$3A
        ora     #$3C
        ora     #$3C
        .byte   $14
        .byte   $3C
        .byte   $14
        and     $3C09,x
        ora     #$3A
        ora     #$3C
        ora     #$3C
        .byte   $14
        .byte   $3C
        .byte   $14
        and     $3C09,x
        ora     #$3A
        ora     #$3C
        ora     #$3C
        .byte   $14
        .byte   $3C
        .byte   $14
        and     $3C09,x
        ora     #$3A
        ora     #$3C
        ora     #$3A
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3C
        ora     #$3A
        ora     #$38
        ora     #$3A
        ora     #$38
        .byte   $14
        sec
        .byte   $14
        .byte   $3A
        ora     #$38
        ora     #$37
        ora     #$38
        ora     #$37
        .byte   $14
        .byte   $37
        .byte   $14
        sec
        ora     #$37
        .byte   $09
L5B99:  and     $09,x
        .byte   $37
        ora     #$38
        .byte   $14
        sec
        .byte   $14
        .byte   $3A
        ora     #$38
        ora     #$37
        ora     #$38
        ora     #$3A
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3C
        ora     #$3A
        ora     #$38
        ora     #$3A
        ora     #$38
        .byte   $14
        sec
        .byte   $14
        .byte   $3A
        ora     #$38
        ora     #$37
        ora     #$38
        ora     #$37
        .byte   $14
        .byte   $37
        .byte   $14
        sec
        ora     #$37
        ora     #$35
        ora     #$37
        ora     #$38
        ora     #$37
        ora     #$35
        ora     #$37
        ora     #$38
        ora     #$37
        ora     #$35
        ora     #$37
        ora     #$3F
        ora     #$3D
        ora     #$3C
        ora     #$3A
        ora     #$3D
        ora     #$3C
        ora     #$3A
        ora     #$38
        ora     #$3C
        ora     #$3A
        ora     #$38
        ora     #$37
        ora     #$3A
        ora     #$38
        ora     #$37
        ora     #$3A
        ora     #$38
        .byte   $14
        sec
        .byte   $14
        sec
        .byte   $14
        brk
        .byte   $04
        brk
        .byte   $02
        .byte   $80
        .byte   $80
        bmi     L5B99
        .byte   $02
        pha
        .byte   $43
        .byte   $44
        .byte   $04
        .byte   $3F
        .byte   $13
        .byte   $3F
        .byte   $13
        eor     #$43
        lsr     $04
        .byte   $43
        .byte   $13
        eor     ($13,x)
        .byte   $3F
        .byte   $13
        .byte   $3F
        .byte   $13
        eor     ($13,x)
        .byte   $43
        .byte   $13
        lsr     $04
        .byte   $44
        .byte   $03
        .byte   $43
        ora     #$44
        ora     #$46
        ora     #$44
        ora     #$43
        ora     #$46
        ora     #$44
        .byte   $13
        .byte   $8F
        brk
        pha
        .byte   $13
        pha
        .byte   $13
        .byte   $4B
        .byte   $13
        .byte   $4B
        .byte   $13
        eor     #$04
        eor     #$03
        pha
        .byte   $04
        eor     #$04
        eor     #$53
        lsr     $13
        lsr     $13
        eor     #$13
        eor     #$13
        pha
        .byte   $04
        pha
        .byte   $03
        lsr     $04
        pha
        .byte   $04
        pha
        .byte   $03
        lsr     $04
        .byte   $44
        .byte   $13
        .byte   $44
        .byte   $13
        pha
        .byte   $13
        pha
        .byte   $13
        lsr     $04
        lsr     $03
        eor     $04
        lsr     $04
        lsr     $03
        .byte   $43
        .byte   $04
        .byte   $3F
        .byte   $13
        brk
        .byte   $04
        .byte   $3F
        .byte   $04
        eor     ($13,x)
        .byte   $43
        .byte   $13
        lsr     $04
        .byte   $44
        .byte   $03
L5C80:  .byte   $43
        ora     #$44
        ora     #$46
        ora     #$44
        ora     #$43
        ora     #$46
        ora     #$44
        .byte   $13
        stx     L4802
        .byte   $43
        .byte   $44
        .byte   $04
        .byte   $3F
        .byte   $13
        .byte   $3F
        .byte   $13
        eor     #$43
        lsr     $04
        .byte   $43
        .byte   $13
        eor     ($13,x)
        .byte   $3F
        .byte   $13
        .byte   $3F
        .byte   $13
        eor     ($13,x)
        .byte   $43
        .byte   $13
        lsr     $04
        .byte   $44
        .byte   $03
        .byte   $43
        ora     #$44
        ora     #$46
        ora     #$44
        ora     #$43
        ora     #$46
        ora     #$44
        .byte   $13
        .byte   $8F
        brk
        brk
        .byte   $02
        sty     $00
        sta     L59A1,y
        brk
        brk
L5CC5:  .byte   $82
        .byte   $03
        .byte   $80
        .byte   $80
        .byte   $20
L5CCA:  stx     a:$02
        .byte   $03
        .byte   $3C
        .byte   $14
        brk
        .byte   $04
        brk
        .byte   $03
        .byte   $3C
        .byte   $03
        brk
        .byte   $03
        .byte   $3C
        .byte   $13
        brk
        .byte   $03
        .byte   $3C
        .byte   $03
        brk
        .byte   $03
        .byte   $3C
        .byte   $03
        brk
        .byte   $03
        .byte   $3C
        .byte   $03
        brk
        .byte   $03
        .byte   $3C
        .byte   $14
        brk
        .byte   $04
        brk
        .byte   $03
        .byte   $3C
        .byte   $03
        brk
        .byte   $03
        .byte   $3A
        .byte   $14
        brk
        .byte   $04
        brk
        .byte   $03
        .byte   $3A
        .byte   $03
        brk
        .byte   $03
        .byte   $3A
        .byte   $13
        brk
        .byte   $03
        .byte   $3A
        .byte   $03
        brk
        .byte   $03
        .byte   $3A
        .byte   $03
        brk
        .byte   $03
        .byte   $3A
        .byte   $03
        sta     ($00,x)
        inc     $8438,x
        .byte   $3A
        sty     $81
        brk
        inc     $8438,x
        .byte   $3A
        .byte   $04
        sta     ($00,x)
        inc     $843C,x
        .byte   $3A
        sty     $81
        brk
        inc     $8438,x
        .byte   $37
        sty     $81
        brk
        asl     a:$8F
        .byte   $80
        brk
        .byte   $2B
        stx     $3502
        .byte   $13
        .byte   $33
        .byte   $13
        and     ($13),y
        .byte   $33
        .byte   $13
        .byte   $8F
        brk
        and     $13,x
        .byte   $33
        .byte   $13
        and     ($13),y
        bmi     L5D55
        bmi     L5D57
        brk
        .byte   $42
        stx     $3303
        .byte   $03
        brk
        .byte   $03
        .byte   $33
        .byte   $03
        brk
        .byte   $03
        .byte   $8F
        brk
        .byte   $33
        .byte   $03
        brk
L5D55:  .byte   $03
        .byte   $33
L5D57:  .byte   $14
        .byte   $33
        .byte   $14
        .byte   $33
        .byte   $14
        brk
        .byte   $04
        stx     $3305
        .byte   $13
        .byte   $33
        .byte   $13
        .byte   $33
        .byte   $13
        .byte   $33
        .byte   $13
        .byte   $8F
        brk
        .byte   $33
        .byte   $13
        .byte   $33
        .byte   $13
        .byte   $33
        .byte   $13
        .byte   $33
        .byte   $14
        brk
        .byte   $04
        stx     $3305
        .byte   $13
        .byte   $33
        .byte   $13
        .byte   $33
        .byte   $13
L5D7C:  .byte   $33
        .byte   $14
        .byte   $33
        .byte   $14
        .byte   $8F
        brk
        .byte   $33
        .byte   $13
        .byte   $33
        .byte   $13
        .byte   $33
        .byte   $13
        .byte   $33
        .byte   $14
        brk
        .byte   $04
        stx     $2C02
        .byte   $07
        bmi     L5D99
        .byte   $33
        .byte   $07
        sec
        .byte   $07
        .byte   $33
        .byte   $07
        .byte   $30
L5D99:  .byte   $07
        bit     $3007
        .byte   $07
        .byte   $33
        .byte   $07
        sec
        .byte   $07
        .byte   $33
        .byte   $07
        bmi     L5DAD
        .byte   $8F
        brk
        stx     $2B03
        .byte   $07
        .byte   $31
L5DAD:  .byte   $07
        .byte   $33
        .byte   $07
        .byte   $37
        .byte   $07
        .byte   $33
        .byte   $07
        and     ($07),y
        bit     $3007
        .byte   $07
        .byte   $33
        .byte   $07
        sec
        .byte   $07
        .byte   $33
        .byte   $07
        bmi     L5DC9
        .byte   $8F
        brk
        stx     $2B02
        .byte   $07
        .byte   $31
L5DC9:  .byte   $07
        .byte   $33
        .byte   $07
        .byte   $37
        .byte   $07
        .byte   $33
        .byte   $07
        and     ($07),y
        .byte   $2B
        .byte   $07
        and     ($07),y
        .byte   $33
        .byte   $07
        .byte   $37
        .byte   $07
        .byte   $33
        .byte   $07
        and     ($07),y
        .byte   $8F
        brk
        .byte   $33
        .byte   $14
        .byte   $33
        .byte   $14
        .byte   $33
        .byte   $14
        brk
        .byte   $04
        brk
        .byte   $02
        .byte   $80
        .byte   $80
        bmi     L5D7C
        .byte   $02
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        and     $04,x
        brk
        .byte   $04
        and     $04,x
        brk
        .byte   $04
        and     $04,x
        brk
        .byte   $04
        and     $04,x
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        .byte   $8F
        brk
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        and     $04,x
        brk
        .byte   $04
        and     $04,x
        brk
        .byte   $04
        and     $04,x
        brk
L5E4E:  .byte   $04
        and     $04,x
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        bmi     L5E79
        brk
        .byte   $04
        bmi     L5E7D
L5E79:  brk
        .byte   $04
        bmi     L5E81
L5E7D:  brk
        .byte   $04
        bmi     L5E85
L5E81:  brk
        .byte   $04
        and     $04,x
L5E85:  brk
        .byte   $04
        and     $04,x
        brk
        .byte   $04
        and     $04,x
        brk
        .byte   $04
        and     $04,x
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        and     $04,x
        brk
        .byte   $04
        and     $04,x
        brk
        .byte   $04
        and     $04,x
        brk
        .byte   $04
        and     $04,x
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        and     $04,x
        brk
        .byte   $04
        and     $04,x
        brk
        .byte   $04
        and     $04,x
        brk
        .byte   $04
        and     $04,x
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        and     ($04),y
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        .byte   $33
        .byte   $04
        brk
        .byte   $04
        and     ($04),y
        bmi     L5F42
        brk
        .byte   $02
        sty     $00
        sta     L5CCA,y
        brk
        brk
        .byte   $82
        .byte   $03
        .byte   $80
        .byte   $80
        .byte   $20
L5F3D:  stx     $2902
        .byte   $03
        sec
L5F42:  .byte   $14
        brk
        .byte   $04
        bit     $03
        sec
        .byte   $03
        and     #$03
        sec
        .byte   $13
        bit     $03
        sec
        .byte   $03
        and     #$03
        sec
        .byte   $03
        bit     $03
        sec
        .byte   $03
        and     #$03
        sec
        .byte   $14
        brk
        .byte   $04
        bit     $03
        sec
        .byte   $03
        .byte   $27
        .byte   $03
        rol     $14,x
        brk
        .byte   $04
        .byte   $22
        .byte   $03
        rol     $03,x
        .byte   $27
        .byte   $03
        rol     $13,x
        .byte   $22
        .byte   $03
        rol     $03,x
        .byte   $27
        .byte   $03
        rol     $03,x
        .byte   $22
        .byte   $03
        rol     $03,x
        sta     ($00,x)
        inc     $0300,x
        sta     ($00,x)
        inc     $0300,x
        sta     ($00,x)
        inc     $0300,x
        sta     ($00,x)
        inc     $0300,x
        sta     ($00,x)
        asl     a:$8F
        .byte   $80
        brk
        .byte   $2B
        stx     $3102
        .byte   $13
        bmi     L5FB2
        rol     $3013
        .byte   $13
        .byte   $8F
        brk
        and     ($13),y
        bmi     L5FBC
        rol     $2E13
        .byte   $13
        bit     a:$13
        .byte   $03
        .byte   $1D
L5FB2:  .byte   $13
        brk
        .byte   $03
        bmi     L5FBA
        brk
        .byte   $03
        .byte   $30
L5FBA:  .byte   $03
        brk
L5FBC:  .byte   $03
        bmi     L5FC2
        brk
        .byte   $03
        .byte   $30
L5FC2:  .byte   $03
        brk
        .byte   $03
        and     ($03),y
        brk
        .byte   $03
        bmi     L5FCE
        brk
        .byte   $03
        .byte   $31
L5FCE:  .byte   $03
        brk
        .byte   $03
        bmi     L5FE7
        bmi     L5FE9
        bmi     L5FEB
        brk
        .byte   $04
        stx     $3002
        .byte   $13
        bmi     L5FF2
        bmi     L5FF4
        bmi     L5FF6
        .byte   $8F
        brk
        .byte   $8E
        .byte   $03
L5FE7:  and     ($13),y
L5FE9:  and     ($13),y
L5FEB:  bmi     L6000
        bmi     L6002
        .byte   $8F
        brk
        .byte   $31
L5FF2:  .byte   $13
        .byte   $31
L5FF4:  .byte   $13
        .byte   $30
L5FF6:  .byte   $14
        bmi     L600D
        bmi     L600F
        brk
        .byte   $04
        stx     $3002
L6000:  .byte   $13
        .byte   $30
L6002:  .byte   $13
        bmi     L6018
        bmi     L601B
        bmi     L601D
        .byte   $8F
        brk
        .byte   $8E
        .byte   $03
L600D:  and     ($13),y
L600F:  and     ($13),y
        bmi     L6026
        bmi     L6029
        bmi     L602B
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
L6029:  .byte   $2C
        .byte   $13
L602B:  bit     $2C13
        .byte   $13
        .byte   $8F
        brk
        .byte   $8E
        .byte   $03
L6033:  .byte   $27
        .byte   $13
L6035:  .byte   $27
        .byte   $13
L6037:  .byte   $2C
L6038:  .byte   $13
        bit     $8F13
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
        sta     L5F3D,y
        brk
        brk
        .byte   $80
        .byte   $80
        bit     $0782
L61AA:  stx     L4802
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
        eor     L4B07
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
        eor     L5207
        .byte   $07
        bvc     L6487
        .byte   $4F
        .byte   $07
        eor     L4B07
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
L662C:  and     a:$04,x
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
        .byte   $01
L6686:  stx     $2C03
        .byte   $04
        brk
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
        eor     L4B07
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
        bit     L2013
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
L6B08:  .byte   $80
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
L6D35:  .byte   $14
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
L6E4E:  .byte   $14
        ldy     $10
        .byte   $03
        rol     $3F09,x
        ora     #$3F
        .byte   $14
        rol     $3F09,x
        ora     #$3F
        .byte   $14
L6E5E:  rol     $3F09,x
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
L6E8E:  .byte   $80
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
        lsr     $14
        .byte   $44
        .byte   $14
        .byte   $42
        .byte   $14
        eor     ($14,x)
        .byte   $42
        .byte   $14
        .byte   $3F
        .byte   $14
        rol     $3B14,x
        .byte   $14
        .byte   $3A
        .byte   $13
        .byte   $3B
        .byte   $13
        rol     $3813,x
        .byte   $13
        .byte   $3A
        .byte   $13
        brk
        .byte   $44
        rol     $09,x
        rol     $03,x
        brk
        brk
        .byte   $80
        .byte   $14
        rol     $0D82
        .byte   $27
        .byte   $13
        rol     a
        sty     $2E
        .byte   $04
        bit     $2E03
        sty     $2C
        .byte   $04
        .byte   $27
        .byte   $13
        rol     a
        sty     $2E
        .byte   $04
        bit     $2E03
        sty     $2C
        .byte   $04
        .byte   $27
        .byte   $13
        rol     a
        sty     $2E
        .byte   $04
        .byte   $2F
        .byte   $13
        rol     $3284
        .byte   $04
        .byte   $2F
        sty     $2E
        .byte   $14
        rol     a
        .byte   $14
        .byte   $27
        .byte   $14
        rol     $84
        .byte   $27
        .byte   $14
        rol     a
        .byte   $14
        rol     $2F14
        sty     $32
        .byte   $14
        .byte   $33
        sty     $35
        .byte   $14
        .byte   $82
        .byte   $0F
        .byte   $27
        .byte   $13
        and     #$13
        rol     a
        .byte   $13
        bit     $3613
        .byte   $13
        .byte   $33
        .byte   $13
        .byte   $32
        .byte   $13
        rol     $2713
        .byte   $13
        brk
        .byte   $44
        rol     $2E09
        .byte   $03
        brk
        brk
        .byte   $80
        .byte   $14
        rol     $0D82
        .byte   $3F
        .byte   $14
        .byte   $3F
        .byte   $14
        .byte   $3F
        .byte   $14
        .byte   $3F
        .byte   $14
        .byte   $3B
        .byte   $14
        rol     $3E14,x
        .byte   $14
        .byte   $3B
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3A
        .byte   $14
        sec
        .byte   $14
        sec
        .byte   $14
        and     $14,x
        and     $14,x
        .byte   $33
        .byte   $14
        .byte   $33
        .byte   $14
        .byte   $3F
        .byte   $14
        .byte   $3F
        .byte   $14
        rol     $3E14,x
        .byte   $14
        .byte   $3B
        .byte   $14
        .byte   $3B
        .byte   $14
        .byte   $3A
        sty     $3B
        .byte   $14
        .byte   $3A
        .byte   $14
        sec
        .byte   $14
        rol     $84,x
        sec
        .byte   $14
        and     $14,x
        .byte   $32
        .byte   $14
        .byte   $33
        .byte   $14
        .byte   $3F
        .byte   $13
        .byte   $3A
        .byte   $14
        .byte   $3B
        .byte   $14
        rol     $3813,x
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3B
        .byte   $14
        .byte   $3A
        .byte   $14
        sec
        .byte   $14
        rol     $14,x
        sec
        .byte   $14
        rol     $14,x
        and     $14,x
        .byte   $33
        .byte   $14
        .byte   $33
        .byte   $14
        .byte   $3A
        .byte   $14
        .byte   $3A
        .byte   $14
        sec
        .byte   $14
        sec
        .byte   $14
        .byte   $3B
        .byte   $14
        rol     $3F14,x
        .byte   $03
        brk
        brk
        .byte   $80
        .byte   $14
        rol     $0D82
        brk
        ora     ($00,x)
        ora     ($00,x)
        ora     ($36,x)
        sty     $38
        .byte   $14
        rol     $14,x
        and     $14,x
        .byte   $33
        .byte   $14
        and     $14,x
        and     ($14),y
        rol     $8214
        asl     a
        rol     $02,x
        sec
        .byte   $02
        rol     $03,x
        and     $03,x
        .byte   $33
        .byte   $14
        .byte   $33
        .byte   $14
        .byte   $32
        .byte   $14
        .byte   $32
        .byte   $14
        .byte   $82
        ora     $142E
        rol     $3614
        .byte   $14
        rol     $14,x
        and     $14,x
        and     $14,x
        rol     $14,x
        .byte   $3A
        .byte   $14
        rol     $03,x
        brk
        brk
        .byte   $80
        .byte   $14
        rol     $068E
        .byte   $27
        .byte   $13
        and     $2E84
        .byte   $14
        rol     a
        .byte   $04
        .byte   $2F
        .byte   $03
        bit     $8F14
        brk
        rol     a
        .byte   $14
        rol     a
        .byte   $14
        bit     $2C14
        .byte   $14
        .byte   $2F
        .byte   $14
        rol     $2C14
        .byte   $14
        and     #$14
        .byte   $27
        .byte   $03
        brk
        brk
        .byte   $82
        ora     $80
        cpy     #$26
        stx     a:$08
        ora     ($8F,x)
        brk
L7169:  stx     L4102
        .byte   $02
        and     $3F02,x
        .byte   $02
        .byte   $3C
        .byte   $02
        and     $3904,x
        .byte   $04
        .byte   $3A
        .byte   $04
        .byte   $3C
        .byte   $04
        and     $3A04,x
        .byte   $04
        .byte   $3C
        .byte   $04
        and     $3F04,x
        .byte   $02
        and     L4102,y
        .byte   $82
        eor     ($04,x)
        .byte   $3A
        .byte   $04
        .byte   $3C
        .byte   $04
        and     $3F04,x
        .byte   $42
        and     $3C04,x
        .byte   $04
        .byte   $3A
        .byte   $02
        and     $3A02,y
        .byte   $02
        .byte   $37
        .byte   $04
        and     $3A04,y
        .byte   $04
        .byte   $3C
        .byte   $04
        .byte   $8F
        brk
        stx     L4602
        .byte   $02
        lsr     $14
        lsr     $14
        eor     $14
        lsr     $14
        pha
        .byte   $43
        eor     $04
        eor     ($02,x)
        eor     #$03
        lsr     $03
        and     $3F03,x
        .byte   $03
        eor     ($42,x)
        brk
        .byte   $03
        lsr     $43
        pha
        .byte   $14
        eor     #$14
        pha
        .byte   $14
        lsr     $14
        eor     ($14,x)
        .byte   $3F
        .byte   $43
        .byte   $42
        .byte   $04
        lsr     $03
        pha
        .byte   $04
        lsr     $14
        eor     ($43,x)
        .byte   $42
        .byte   $04
        eor     ($14,x)
        .byte   $3F
        .byte   $14
        .byte   $3C
        .byte   $14
        and     $3A14,x
        .byte   $42
        brk
        .byte   $04
        eor     ($04,x)
        .byte   $8F
        brk
        lsr     $43
        pha
        .byte   $14
        eor     #$14
        pha
        .byte   $14
        lsr     $14
        eor     ($14,x)
        .byte   $3F
        .byte   $43
        .byte   $42
        .byte   $04
        lsr     $03
        pha
        .byte   $04
        lsr     $14
        eor     ($43,x)
        .byte   $42
        .byte   $04
        eor     ($14,x)
        .byte   $3F
        .byte   $14
        .byte   $3C
        .byte   $14
        and     $3A14,x
        .byte   $42
        brk
        .byte   $03
        sta     L7169,y
        brk
        brk
        .byte   $82
        ora     $80
        cpy     #$26
        stx     a:$08
        ora     ($8F,x)
        brk
L7225:  stx     a:$08
        ora     ($8F,x)
        brk
        .byte   $3A
        .byte   $13
        .byte   $3A
        .byte   $13
        .byte   $3A
        .byte   $13
        .byte   $3A
        .byte   $13
        and     $13,x
        and     $13,x
        and     $13,x
        and     $13,x
        .byte   $3A
        .byte   $13
        .byte   $3A
        .byte   $13
        rol     $13,x
        rol     $13,x
        and     $13,x
        and     $13,x
        and     $13,x
        and     $13,x
        .byte   $3A
        .byte   $13
        .byte   $3A
        .byte   $13
        .byte   $3A
        .byte   $13
        .byte   $3A
        .byte   $13
        .byte   $33
        .byte   $13
        .byte   $33
        .byte   $13
        .byte   $33
        .byte   $13
        .byte   $33
        .byte   $13
        and     $13,x
        and     $13,x
        and     $13,x
        and     $13,x
        .byte   $3A
        .byte   $13
        .byte   $3A
        .byte   $13
        .byte   $3A
        .byte   $13
        .byte   $3A
        .byte   $13
        stx     a:$14
        ora     ($8F,x)
        brk
        sta     L7225,y
        brk
        brk
        .byte   $82
        ora     $80
        cpy     #$26
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        and     ($04,x)
        and     #$04
        .byte   $27
        .byte   $04
        and     #$04
        and     ($04,x)
        and     #$04
        .byte   $27
        .byte   $04
        and     #$04
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        .byte   $22
        .byte   $04
        rol     a
        .byte   $04
        .byte   $27
        .byte   $04
        rol     a
        .byte   $04
        and     ($04,x)
        and     #$04
        .byte   $27
        .byte   $04
        and     #$04
        and     ($04,x)
        and     #$04
        .byte   $27
        .byte   $04
        and     #$04
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        .byte   $22
        .byte   $04
        rol     a
        .byte   $04
        .byte   $27
        .byte   $04
        rol     a
        .byte   $04
        .byte   $22
        .byte   $04
        rol     a
        .byte   $04
        .byte   $27
        .byte   $04
        rol     a
        .byte   $04
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        and     ($04,x)
        and     #$04
        .byte   $27
        .byte   $04
        and     #$04
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
L72FB:  stx     $2204
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        and     ($04,x)
        and     #$04
        .byte   $27
        .byte   $04
        and     #$04
        and     ($04,x)
        and     #$04
        .byte   $27
        .byte   $04
        and     #$04
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        .byte   $22
        .byte   $04
        rol     a
        .byte   $04
        .byte   $27
        .byte   $04
        rol     a
        .byte   $04
        and     ($04,x)
        and     #$04
        .byte   $27
        .byte   $04
        and     #$04
        and     ($04,x)
        and     #$04
        .byte   $27
        .byte   $04
        and     #$04
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        .byte   $22
        .byte   $04
        rol     a
        .byte   $04
        .byte   $27
        .byte   $04
        rol     a
        .byte   $04
        .byte   $22
        .byte   $04
        rol     a
        .byte   $04
        .byte   $27
        .byte   $04
        rol     a
        .byte   $04
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        and     ($04,x)
        and     #$04
        .byte   $27
        .byte   $04
        and     #$04
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        .byte   $29
L7374:  .byte   $04
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        .byte   $8F
        brk
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        .byte   $22
        .byte   $04
        rol     a
        .byte   $04
        .byte   $27
        .byte   $04
        rol     a
        .byte   $04
        .byte   $22
        .byte   $04
        rol     a
        .byte   $04
        .byte   $27
        .byte   $04
        rol     a
        .byte   $04
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        and     ($04,x)
        and     #$04
        .byte   $27
        .byte   $04
        and     #$04
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        .byte   $22
        .byte   $04
        and     #$04
        and     $04
        and     #$04
        sta     L72FB,y
        brk
        brk
        .byte   $80
        cpy     #$26
        .byte   $87
        sed
        .byte   $73
        stx     $06
        .byte   $74
        .byte   $9C
        brk
        .byte   $82
        brk
        txa
        .byte   $80
        stx     a:$08
        ora     ($8F,x)
        brk
L73D9:  stx     a:$10
        ora     ($8F,x)
        brk
        stx     a:$14
        .byte   $04
        ora     ($04,x)
        brk
        .byte   $04
        ora     ($04,x)
        brk
        .byte   $04
        ora     ($04,x)
        brk
        .byte   $04
        ora     ($04,x)
        .byte   $8F
        brk
        sta     L73D9,y
        brk
        brk
        .byte   $02
        bit     $02
        brk
        .byte   $02
        cpx     $02
        .byte   $FC
        .byte   $04
        sed
        .byte   $04
        .byte   $FC
        brk
        brk
        .byte   $02
        .byte   $80
        ora     ($02,x)
        .byte   $90
L740B:  .byte   $FF
        .byte   $02
        .byte   $D0
L740E:  .byte   $FF
        .byte   $02
        .byte   $F0
L7411:  .byte   $FF
        .byte   $02
        cpx     #$FF
        .byte   $02
        brk
        brk
        .byte   $02
        cpx     #$FF
        .byte   $02
        .byte   $F0
L741D:  .byte   $FF
        brk
        brk
        brk
        .byte   $82
        ora     $80
        cpy     #$26
        .byte   $3F
        .byte   $03
        and     $3A02,x
        .byte   $04
        and     $3B04,x
        .byte   $04
        .byte   $3A
        ora     #$38
        ora     #$36
        .byte   $03
        and     ($03),y
        .byte   $3A
        .byte   $04
        and     $3804,x
        .byte   $04
        .byte   $3A
        .byte   $04
        rol     $03,x
        and     ($03),y
        .byte   $33
        .byte   $03
        .byte   $33
        .byte   $04
        and     $04,x
        sec
        .byte   $04
        rol     $04,x
        and     $04,x
        .byte   $33
        .byte   $04
        and     ($03),y
        and     ($03),y
        and     ($03),y
        and     $3A03,x
        .byte   $04
        and     $3B04,x
        .byte   $04
        .byte   $3A
        ora     #$38
        ora     #$36
        .byte   $03
        and     ($03),y
        .byte   $3A
        .byte   $04
        and     $3804,x
        .byte   $04
        .byte   $3A
        .byte   $04
        rol     $03,x
        and     ($03),y
        .byte   $33
        .byte   $03
        .byte   $33
        .byte   $04
        and     $04,x
        sec
        .byte   $04
        rol     $04,x
        and     $04,x
        .byte   $33
        .byte   $04
        and     $3B03,x
        .byte   $03
        .byte   $3A
        ora     ($38,x)
        .byte   $03
        and     $04,x
        rol     $04,x
        sec
        .byte   $03
        and     $04,x
        rol     $04,x
        sec
        .byte   $03
        rol     $04,x
        and     $04,x
        .byte   $33
        .byte   $03
        .byte   $33
        .byte   $04
        .byte   $33
        .byte   $04
        sec
        .byte   $44
        rol     $09,x
        and     $04,x
        rol     $04,x
        sec
        .byte   $03
        and     $04,x
        rol     $04,x
        sec
        .byte   $03
        rol     $04,x
        and     $04,x
        .byte   $33
        .byte   $13
        .byte   $3F
        .byte   $03
        and     $9902,x
        rol     a
        .byte   $74
        brk
        brk
        .byte   $82
        .byte   $03
        .byte   $80
        cpy     #$26
        brk
        .byte   $42
L74C6:  stx     a:$03
        ora     ($8F,x)
        brk
        brk
        .byte   $04
        sec
        .byte   $04
        brk
        .byte   $04
        sec
        .byte   $04
        sec
        .byte   $03
        brk
        .byte   $03
        stx     a:$03
        ora     ($8F,x)
        brk
        brk
        .byte   $02
        and     $01,x
        .byte   $3B
        .byte   $12
        .byte   $3B
        .byte   $12
        .byte   $3B
        .byte   $12
        .byte   $3A
        .byte   $03
        and     $3D04,x
        .byte   $04
        .byte   $3B
        .byte   $12
        .byte   $3B
        .byte   $12
        .byte   $3B
        .byte   $12
        .byte   $3A
        .byte   $13
        brk
        .byte   $42
        sta     L74C6,y
        brk
        brk
        .byte   $82
        ora     $80
        cpy     #$26
        brk
        .byte   $42
L7504:  rol     a
        .byte   $13
        and     $13
        rol     a
        .byte   $13
        rol     a
        .byte   $13
        rol     a
        .byte   $13
        and     $13
        asl     $2213,x
        .byte   $13
        .byte   $23
        .byte   $13
        .byte   $23
        .byte   $13
        jsr     L2013
        .byte   $13
        and     $13
        and     $13
        and     $13
        brk
        .byte   $03
        rol     a
        .byte   $13
        and     $13
        rol     a
        .byte   $13
        rol     a
        .byte   $13
        rol     a
        .byte   $13
        and     $13
        asl     $2213,x
        .byte   $13
        .byte   $23
        .byte   $13
        .byte   $23
        .byte   $13
        bit     $13
        bit     $13
        and     $13
        and     $13
        .byte   $22
        ora     ($22,x)
        .byte   $13
        .byte   $22
        .byte   $04
        rol     $2204
        .byte   $13
        .byte   $22
        .byte   $04
        rol     $2204
        .byte   $13
        rol     $2204
        .byte   $04
        .byte   $27
        .byte   $13
        .byte   $27
        .byte   $13
        .byte   $22
        .byte   $44
        rol     $2209
        .byte   $04
        rol     $2204
        .byte   $03
        .byte   $22
        .byte   $04
        rol     $2204
        .byte   $13
        rol     $2204
        .byte   $04
        .byte   $27
        .byte   $13
        brk
        .byte   $42
        sta     L7504,y
        .byte   $80
        cpy     #$26
        .byte   $87
        sed
        .byte   $73
        stx     $06
        .byte   $74
        .byte   $9C
        brk
        .byte   $82
        brk
        txa
        .byte   $80
        brk
        .byte   $42
L7584:  stx     a:$03
        .byte   $04
        ora     ($04,x)
        brk
        .byte   $04
        ora     ($04,x)
        brk
        .byte   $04
        ora     ($04,x)
        brk
        .byte   $04
        ora     ($04,x)
        .byte   $8F
        brk
        brk
        .byte   $04
        ora     ($04,x)
        brk
        .byte   $04
        ora     ($04,x)
        ora     ($04,x)
        brk
        .byte   $43
        stx     $8E02
        .byte   $03
        brk
        .byte   $04
        ora     ($04,x)
        brk
        .byte   $04
        ora     ($04,x)
        brk
        .byte   $04
        ora     ($04,x)
        brk
        .byte   $04
        ora     ($04,x)
        .byte   $8F
        brk
        brk
        .byte   $04
        ora     ($04,x)
        brk
        .byte   $04
        ora     ($04,x)
        ora     ($04,x)
        brk
        .byte   $04
        brk
        .byte   $42
        .byte   $8F
        brk
        sta     L7584,y
        brk
        brk
        .byte   $80
        clv
        asl     $0D82,x
        stx     L4203
        .byte   $14
        .byte   $42
        ora     $0D42
        .byte   $42
        ora     $1742
        .byte   $42
        .byte   $17
        .byte   $42
        .byte   $17
        .byte   $8F
        brk
        .byte   $80
        and     #$1C
        .byte   $42
        .byte   $14
        .byte   $42
        ora     $0D42
        .byte   $42
        ora     $9A80
        ora     $1742,y
        .byte   $44
        .byte   $17
        lsr     $17
        .byte   $47
        .byte   $02
        brk
        brk
        .byte   $80
        clv
        asl     $0D82,x
        brk
        .byte   $02
        stx     $3E02
        .byte   $14
        rol     $3E0D,x
        ora     $0D3E
        rol     $3E17,x
        .byte   $17
        rol     $8F17,x
        brk
        .byte   $80
        and     #$1C
        rol     $3E14,x
        ora     $0D3E
        rol     $800D,x
        txs
        ora     $173E,y
        .byte   $3F
        .byte   $17
        and     L4717,x
        .byte   $02
        brk
        brk
        .byte   $80
        clv
        asl     $0D82,x
        brk
        ora     ($3A,x)
        .byte   $14
        .byte   $3A
        ora     $0D3A
        .byte   $3A
        ora     $173A
        sec
        .byte   $17
        rol     $17,x
        .byte   $80
        and     #$1C
        .byte   $32
        .byte   $14
        .byte   $2F
        ora     $0D2C
        rol     a
        ora     $9A80
        ora     $1728,y
        .byte   $27
        .byte   $17
        and     $17
        .byte   $23
        .byte   $02
        brk
        brk
        .byte   $4B
        lsr     $54
        jsr     L4C4E
        eor     ($20,x)
        .byte   $4B
        eor     $4D
        jsr     L4544
        .byte   $53
        jsr     L4647
        eor     L4520
        .byte   $44
        jsr     L4220
        eor     ($46,x)
        jsr     L4D4A
        .byte   $52
        jsr     L4252
        .byte   $44
        jsr     L4153
        .byte   $53
        jsr     L4D44
        .byte   $53
        jsr     L454A
        .byte   $53
        jsr     L564C
        .byte   $52
        jsr     L454D
        eor     ($20,x)
        eor     ($20,x)
        bvc     L76B8
        lsr     $20,x
        .byte   $47
        jsr     LF0F1
L769E:  .byte   $F0
L769F:  asl     a:$00,x
        brk
        brk
        brk
        brk
        brk
        brk
        rol     $F0F0
        beq     L769E
        .byte   $F0
L76AE:  beq     L76EE
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
L76B8:  lsr     $F0F0
        beq     L76AE
        .byte   $F0
L76BE:  .byte   $F0
L76BF:  lsr     a:$00,x
        brk
        brk
        brk
        brk
        brk
        brk
        ror     $F0F0
        beq     L76BE
        .byte   $F0
L76CE:  .byte   $F0
L76CF:  ror     a:$00,x
        brk
        brk
        brk
        brk
        brk
        brk
        asl     $F0F0,x
        beq     L76CE
        .byte   $F0
L76DE:  .byte   $F0
L76DF:  rol     a:$00
        brk
        brk
        brk
        brk
        brk
        brk
        rol     $F0F0,x
        beq     L76DE
        .byte   $F0
L76EE:  .byte   $F0
L76EF:  lsr     a:$00
        brk
        brk
        brk
        brk
        brk
        brk
        lsr     $F0F0,x
        beq     L76EE
        .byte   $F0
L76FE:  .byte   $F0
L76FF:  ror     a:$00
        brk
        brk
        brk
        brk
        brk
        brk
        ror     $F0F0,x
        beq     L76FE
        .byte   $F0
L770E:  beq     L772E
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        rol     $F0F0
L771B:  beq     L770E
        .byte   $F0
L771E:  .byte   $F0
L771F:  brk
L7720:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L771B
L772B:  beq     L771E
        .byte   $F0
L772E:  .byte   $F0
L772F:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L772B
L773B:  beq     L772E
        .byte   $F0
L773E:  .byte   $F0
L773F:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L773B
L774B:  beq     L773E
        .byte   $F0
L774E:  .byte   $F0
L774F:  asl     a:$00,x
        brk
        rol     a:$00
        brk
        brk
        brk
        beq     L774B
L775B:  beq     L774E
        .byte   $F0
L775E:  .byte   $F0
L775F:  brk
        brk
        rol     a:$00,x
        brk
        lsr     a:$5E
        brk
        beq     L775B
L776B:  beq     L775E
        .byte   $F0
L776E:  .byte   $F0
L776F:  brk
        brk
        brk
        brk
        brk
        ror     a:$00
        brk
        brk
        beq     L776B
        .byte   $F0
L777C:  sbc     ($F0),y
L777E:  beq     L7780
L7780:  brk
        brk
        ror     a:$00,x
        brk
        brk
        asl     $F000,x
        .byte   $F0
L778B:  beq     L777E
        .byte   $F0
L778E:  .byte   $F0
L778F:  brk
L7790:  rol     a:$00
        brk
        brk
        rol     a:$00,x
        brk
        beq     L778B
L779B:  beq     L778E
        .byte   $F0
L779E:  .byte   $F0
L779F:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L779B
L77AB:  beq     L779E
        .byte   $F0
L77AE:  .byte   $F0
L77AF:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L77AB
L77BB:  beq     L77AE
        .byte   $F0
L77BE:  .byte   $F0
L77BF:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L77BB
L77CB:  beq     L77BE
        .byte   $F0
L77CE:  .byte   $F0
L77CF:  brk
        brk
        brk
        brk
        asl     a:$2E,x
        brk
        brk
        brk
        beq     L77CB
L77DB:  beq     L77CE
        .byte   $F0
L77DE:  .byte   $F0
L77DF:  brk
        brk
        brk
        rol     L5E4E,x
        ror     a:$00
        brk
        beq     L77DB
L77EB:  beq     L77DE
        .byte   $F0
L77EE:  .byte   $F0
L77EF:  brk
        brk
        ror     a:$1E,x
        brk
        rol     a:$3E
        brk
        beq     L77EB
L77FB:  beq     L77EE
        .byte   $F0
L77FE:  .byte   $F0
L77FF:  brk
        lsr     a:$5E
        ror     a:$7E
        asl     a:$2E,x
        beq     L77FB
        beq     L77FE
        .byte   $F0
L780E:  .byte   $F0
L780F:  rol     a:$4E,x
        lsr     L7E6E,x
        asl     $2E00,x
        rol     $F0F0,x
L781B:  beq     L780E
        .byte   $F0
L781E:  .byte   $F0
L781F:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L781B
L782B:  beq     L781E
        .byte   $F0
L782E:  .byte   $F0
L782F:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L782B
L783B:  beq     L782E
        .byte   $F0
L783E:  .byte   $F0
L783F:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L783B
L784B:  beq     L783E
        .byte   $F0
L784E:  .byte   $F0
L784F:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L784B
L785B:  beq     L784E
        .byte   $F0
L785E:  .byte   $F0
L785F:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L785B
L786B:  beq     L785E
        .byte   $F0
L786E:  .byte   $F0
L786F:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        .byte   $23
        brk
        brk
        beq     L786B
L787B:  beq     L786E
        .byte   $F0
L787E:  .byte   $F0
L787F:  .byte   $3A
        and     a:$43,x
        bvs     L7902
        jsr     L0029
        brk
        beq     L787B
L788B:  beq     L787E
        .byte   $F0
L788E:  .byte   $F0
L788F:  .byte   $3C
        .byte   $3B
        jmp     L4241

        .byte   $7C
        .byte   $72
        and     $1E
        brk
        beq     L788B
L789B:  beq     L788E
        .byte   $F0
L789E:  .byte   $F0
L789F:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L789B
L78AB:  beq     L789E
        .byte   $F0
L78AE:  .byte   $F0
L78AF:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L78AB
L78BB:  beq     L78AE
        .byte   $F0
L78BE:  .byte   $F0
L78BF:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L78BB
        beq     L78BE
        .byte   $F0
L78CE:  .byte   $F0
L78CF:  asl     a:$00,x
        brk
        brk
        brk
        brk
        brk
        brk
        rol     $F0F0,x
        .byte   $F0
L78DC:  sbc     ($F0),y
L78DE:  beq     L790E
        rol     a:$00,x
        brk
        brk
        brk
        brk
        lsr     $F07E,x
        .byte   $F0
L78EB:  beq     L78DE
        .byte   $F0
L78EE:  .byte   $F0
L78EF:  lsr     L6E5E
        brk
        brk
        brk
        brk
        rol     L6E4E
        beq     L78EB
        .byte   $F0
L78FC:  sbc     ($F0),y
        beq     L797E
        .byte   $1E
        brk
L7902:  brk
        brk
        brk
        brk
        brk
        asl     $F03E,x
        beq     L78FC
        sbc     ($F0),y
L790E:  .byte   $F0
L790F:  rol     a:$00
        brk
        brk
        brk
        brk
        brk
        brk
        lsr     $F0F0,x
L791B:  beq     L790E
        .byte   $F0
L791E:  .byte   $F0
L791F:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L791B
L792B:  beq     L791E
        .byte   $F0
L792E:  beq     L7930
L7930:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L792B
L793B:  beq     L792E
        .byte   $F0
L793E:  .byte   $F0
L793F:  brk
L7940:  brk
        brk
        brk
        rol     a:$4E
        brk
        brk
        brk
        beq     L793B
L794B:  beq     L793E
        .byte   $F0
L794E:  .byte   $F0
L794F:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L794B
L795B:  beq     L794E
        .byte   $F0
L795E:  .byte   $F0
L795F:  brk
        brk
        ror     a:$00
        brk
        brk
        asl     a:$00,x
        beq     L795B
L796B:  beq     L795E
        .byte   $F0
L796E:  .byte   $F0
L796F:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L796B
L797B:  beq     L796E
        .byte   $F0
L797E:  .byte   $F0
L797F:  brk
        brk
        brk
        brk
        rol     a:$5E,x
        brk
        brk
        brk
        beq     L797B
L798B:  beq     L797E
        .byte   $F0
L798E:  .byte   $F0
L798F:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L798B
L799B:  beq     L798E
L799D:  .byte   $F0
L799E:  .byte   $F0
L799F:  brk
        brk
L79A1:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L799B
L79AB:  beq     L799E
        .byte   $F0
L79AE:  .byte   $F0
L79AF:  brk
        asl     a:$00,x
        brk
        brk
        brk
        brk
        brk
        brk
        beq     L79AB
        .byte   $F0
L79BC:  sbc     ($F0),y
L79BE:  beq     L79DE
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        rol     $F000
        .byte   $F0
L79CB:  beq     L79BE
        .byte   $F0
L79CE:  .byte   $F0
L79CF:  brk
L79D0:  brk
        brk
        brk
        brk
        brk
        brk
        rol     a:$00
        beq     L79CB
L79DB:  beq     L79CE
        .byte   $F0
L79DE:  .byte   $F0
L79DF:  brk
        brk
        brk
        rol     a:$00,x
        rol     a:$00
        brk
        beq     L79DB
        beq     L79DE
        .byte   $F0
L79EE:  .byte   $F0
L79EF:  brk
        brk
        rol     a:$00,x
        brk
        brk
        brk
        brk
        lsr     $F0F0
        .byte   $F0
L79FC:  sbc     ($F0),y
L79FE:  .byte   $F0
L79FF:  brk
L7A00:  rol     a:$00,x
        brk
        brk
        brk
        brk
        lsr     $F000
        .byte   $F0
L7A0B:  beq     L79FE
        beq     L79FF
        rol     a:$00,x
        brk
        brk
        brk
        brk
        lsr     a:$00
        beq     L7A0B
        beq     L799D
        .byte   $92
        bvs     L79A1
        .byte   $03
        .byte   $FF
        .byte   $02
        sbc     L0201,x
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
        ora     ($FF,x)
        .byte   $02
        sbc     $FC05,x
        .byte   $02
        sbc     L0201,x
        sbc     $FC04,x
        ora     ($06,x)
        sta     ($04,x)
        sbc     $0C,x
        sbc     L0201,x
L7A4E:  sbc     $0C,x
        .byte   $F4
        ora     $0CF2
        sbc     $0C,x
        .byte   $F4
        .byte   $0C
        .byte   $80
        ora     #$50
        brk
        .byte   $80
L7A5D:  ldx     #$60
        .byte   $80
        ora     #$50
        brk
        brk
        .byte   $80
        .byte   $9E
        bvs     L7A5D
        .byte   $0B
        sbc     $0C,x
        sbc     $0D,x
        .byte   $F2
        .byte   $0C
        sbc     L0201,x
        sbc     $0C,x
        .byte   $FC
        ora     ($FE,x)
        .byte   $04
        .byte   $04
        ora     ($F3,x)
        .byte   $02
        .byte   $FA
        bpl     L7A80
        .byte   $80
L7A80:  lda     $00
        ora     ($01,x)
        .byte   $80
        brk
        brk
        brk
        brk
        .byte   $80
        ora     #$50
        .byte   $7F
        ora     $80
        ora     ($60,x)
        .byte   $80
        tay
        rts

        .byte   $80
        ora     ($60,x)
        .byte   $80
        brk
        .byte   $80
        .byte   $80
        lda     #$80
L7A9D:  sta     ($03,x)
        .byte   $80
        brk
        .byte   $80
        .byte   $80
        ora     #$50
L7AA5:  .byte   $7F
        .byte   $04
        .byte   $80
        .byte   $A3
        bvs     L7AAC
        .byte   $F0
L7AAC:  ora     $FC
        asl     $FB01
        sed
        .byte   $02
        .byte   $FA
        .byte   $0C
        sed
        .byte   $FC
        .byte   $80
        ora     #$50
        brk
        .byte   $80
        lda     $8100
        ora     $80
        ora     #$50
        .byte   $7F
        ora     $80
        .byte   $B3
        rts

        ora     ($01,x)
        .byte   $80
        ldx     $80,y
        sta     ($04,x)
        .byte   $80
        brk
L7AD1:  .byte   $80
        .byte   $80
        lda     $40
        ora     ($01,x)
        .byte   $80
        brk
        rti

        brk
        brk
        .byte   $80
        ora     #$50
        .byte   $80
        sty     $70,x
        ora     ($0A,x)
L7AE4:  sbc     $05,x
        .byte   $FC
        asl     a
        sed
        .byte   $FC
        ora     ($0C,x)
        .byte   $80
        ora     #$50
        brk
        brk
        .byte   $80
        .byte   $BB
        brk
        sta     ($05,x)
        .byte   $80
        ora     #$50
        .byte   $7F
        ora     $80
        ora     ($60,x)
        .byte   $80
        cmp     ($60,x)
        ora     ($80,x)
        .byte   $C3
        .byte   $80
        sta     ($05,x)
        .byte   $80
        .byte   $AD
L7B09:  rti

        sta     ($05,x)
        .byte   $80
        ora     #$50
        brk
        .byte   $80
        .byte   $9E
        bvs     L7B09
        ora     ($01,x)
        asl     a
        sbc     $0C,x
        .byte   $80
        brk
        bpl     L7A9D
        lda     #$10
        sta     ($03,x)
        .byte   $80
        brk
        .byte   $10
L7B24:  .byte   $80
        cmp     #$00
        sta     ($05,x)
        .byte   $80
        ora     #$50
        .byte   $80
        .byte   $CF
        bvc     L7B31
        .byte   $01
L7B31:  .byte   $80
        ora     #$50
        brk
        .byte   $80
        ora     ($60,x)
        .byte   $80
L7B39:  .byte   $D2
        rts

        ora     ($80,x)
        brk
        .byte   $80
        .byte   $80
        .byte   $D4
        .byte   $80
        ora     ($01,x)
        .byte   $80
        brk
        .byte   $80
        brk
        .byte   $80
        .byte   $BB
        rti

        sta     ($05,x)
        .byte   $80
L7B4E:  brk
        bpl     L7AD1
        lda     #$10
        sta     ($03,x)
        .byte   $80
        .byte   $9E
        bvs     L7B4E
        ora     #$01
        .byte   $80
        ldx     $10,y
        sta     ($04,x)
        .byte   $80
L7B61:  brk
        bpl     L7AE4
        .byte   $D7
        brk
        ora     ($80,x)
        brk
        brk
        .byte   $80
        cmp     $0100,y
        .byte   $80
        brk
        brk
        .byte   $80
        ora     #$50
        .byte   $80
        .byte   $DB
        bvc     L7B79
        .byte   $01
L7B79:  .byte   $80
L7B7A:  ora     #$50
        brk
        .byte   $80
        .byte   $DE
L7B7F:  rts

        ora     ($01,x)
        .byte   $80
        brk
        .byte   $80
        .byte   $80
        sbc     ($80,x)
        ora     ($01,x)
        .byte   $80
        brk
        .byte   $80
        brk
        .byte   $80
        cmp     #$40
        sta     ($05,x)
        .byte   $80
        ldx     $10,y
        sta     ($03,x)
        .byte   $2B
        .byte   $80
        .byte   $9C
        bvs     L7B9E
        .byte   $06
L7B9E:  ora     ($80,x)
        .byte   $C3
        bpl     L7B24
        ora     $80
        brk
        brk
        .byte   $80
        sbc     $00
        .byte   $80
        brk
        brk
        .byte   $80
        inc     $00
        ora     ($80,x)
        brk
        brk
        .byte   $80
        inx
        bvc     L7B39
        ora     $80
        inc     $0160
        ora     ($80,x)
        ora     ($60,x)
        .byte   $80
        ora     ($30,x)
        .byte   $80
        sbc     ($30),y
        .byte   $80
        ora     ($30,x)
        brk
        .byte   $80
        ora     #$50
        .byte   $80
        .byte   $D7
        rti

        ora     ($80,x)
        brk
        rti

        .byte   $80
        cmp     $0140,y
        .byte   $80
        brk
        rti

        .byte   $80
        .byte   $C3
        bpl     L7B61
        .byte   $04
        .byte   $80
        .byte   $A3
        bvs     L7BE6
        .byte   $4E
L7BE6:  .byte   $A7
        .byte   $5A
        .byte   $80
        .byte   $D4
        bpl     L7BED
        .byte   $01
L7BED:  .byte   $80
        brk
        .byte   $10
L7BF0:  brk
L7BF1:  .byte   $80
        ora     #$50
        brk
        .byte   $80
        .byte   $F4
        bvc     L7B7A
        ora     $80
        .byte   $FA
        bmi     L7B7F
        .byte   $04
        .byte   $80
        .byte   $FF
        rts

        ora     ($01,x)
        .byte   $80
        .byte   $02
        and     ($81),y
        .byte   $03
        .byte   $80
        ora     #$50
        .byte   $80
        brk
        rti

        .byte   $80
        sbc     $40
        .byte   $80
        brk
        rti

        .byte   $80
        inc     $40
        ora     ($80,x)
        brk
        rti

        .byte   $80
        ora     #$50
        .byte   $80
        .byte   $D4
        bpl     L7C24
        .byte   $01
L7C24:  .byte   $80
        .byte   $97
        bvs     L7C2A
        .byte   $FA
        .byte   $01
L7C2A:  ora     ($0A,x)
        .byte   $80
        sbc     ($10,x)
        ora     ($01,x)
        .byte   $80
        brk
        bpl     L7C35
L7C35:  .byte   $80
        ora     #$50
        .byte   $80
        asl     $51
        sta     ($06,x)
        .byte   $80
        ora     $8131
        .byte   $03
        .byte   $80
        ora     ($61),y
        ora     ($01,x)
        .byte   $80
        .byte   $14
        and     ($81),y
        .byte   $04
        .byte   $80
        ora     $8051,y
        ora     #$50
        brk
        .byte   $80
        .byte   $1A
        eor     ($81),y
        .byte   $04
        .byte   $80
L7C59:  sbc     ($10,x)
        ora     ($01,x)
        .byte   $80
        .byte   $9F
        bvs     L7C59
        .byte   $FC
        ora     $06
        sbc     $80,x
        .byte   $1F
        eor     ($FC),y
        ora     ($04,x)
        inc     $0980,x
        bvc     L7BF0
        and     ($51,x)
        sta     ($05,x)
        .byte   $80
        .byte   $27
        and     ($81),y
        .byte   $04
        .byte   $80
        bit     $8161
        .byte   $03
        .byte   $80
        bmi     L7CB2
        sta     ($03,x)
        .byte   $80
        .byte   $34
        eor     ($81),y
        ora     #$80
        ora     #$50
        .byte   $80
        sty     $70,x
        .byte   $0C
        sed
        .byte   $80
        rol     $0171,x
        .byte   $80
        rol     $51,x
        sta     ($07,x)
        .byte   $03
        sta     ($04,x)
        .byte   $80
        eor     $31
        .byte   $80
        lsr     $61
        sta     ($07,x)
        .byte   $80
        lsr     $8131
        .byte   $03
        .byte   $80
        .byte   $52
        eor     ($81),y
        ora     #$DB
        ora     ($80,x)
        .byte   $5C
L7CB2:  adc     ($01),y
        .byte   $80
        tya
        bvs     L7CBF
        .byte   $80
        .byte   $54
        eor     ($81),y
        .byte   $07
        .byte   $03
        .byte   $81
L7CBF:  .byte   $04
        .byte   $80
        .byte   $63
L7CC2:  and     ($80),y
        .byte   $64
        adc     ($81,x)
        asl     a
        .byte   $80
        .byte   $6F
        and     ($80),y
        .byte   $70
L7CCD:  eor     ($81),y
        .byte   $0B
        .byte   $80
        .byte   $9F
        bvs     L7CCD
        .byte   $03
        sbc     $3F80,y
        adc     ($80),y
        .byte   $73
        eor     ($81),y
        .byte   $0B
        .byte   $80
        .byte   $7F
        adc     ($81,x)
        .byte   $0B
        .byte   $80
        .byte   $8B
        and     ($80),y
        sty     $8151
        ora     $ED
        .byte   $14
        ora     ($01,x)
        .byte   $80
        ora     #$50
        .byte   $80
        .byte   $5C
        adc     ($80),y
        .byte   $93
        bvs     L7D01
        .byte   $80
        .byte   $3E
        .byte   $71
L7CFC:  .byte   $80
        .byte   $93
        bvs     L7D08
        .byte   $80
L7D01:  .byte   $8F
        eor     ($01),y
        ora     ($ED,x)
        .byte   $14
        .byte   $81
L7D08:  asl     $80
        ora     #$50
        .byte   $80
        sta     $8161,y
        php
        .byte   $80
        ldx     #$31
        .byte   $80
        .byte   $A3
        adc     ($01,x)
        .byte   $80
        lda     $31
        .byte   $80
        ldx     $51
        .byte   $80
L7D1F:  ora     #$50
        .byte   $7F
        .byte   $03
        .byte   $80
        .byte   $A7
        eor     ($01),y
        .byte   $80
        ora     #$50
        .byte   $80
        tya
        eor     ($80),y
L7D2E:  ora     #$50
        brk
        .byte   $80
        .byte   $9B
        bvs     L7D2E
        .byte   $80
        eor     $8071,x
        sty     $70,x
        .byte   $80
        .byte   $3F
        adc     ($80),y
        .byte   $9F
        bvs     L7CC2
        lda     #$51
        .byte   $80
        ora     #$50
        brk
        brk
        .byte   $80
        tax
        eor     ($01),y
        .byte   $80
        ora     #$50
        brk
        .byte   $80
        ldy     $0151
        ora     ($80,x)
        .byte   $AF
        adc     ($81,x)
        ora     #$80
        lda     $8031,y
        tsx
        adc     ($01,x)
        ora     ($80,x)
        ora     #$50
        brk
        .byte   $80
        tax
        eor     ($01),y
        .byte   $80
        ora     #$50
        brk
        .byte   $80
        lda     $0151,x
        sbc     $80FE
        ora     #$50
        .byte   $80
        .byte   $9F
        bvs     L7CFC
        .byte   $5C
        adc     ($80),y
        .byte   $93
        bvs     L7D87
        .byte   $03
        .byte   $80
        .byte   $BF
        eor     ($81),y
L7D87:  .byte   $0B
        .byte   $80
        .byte   $CB
        adc     ($81,x)
        .byte   $0D
        .byte   $80
L7D8E:  cmp     $EA51,y
        sta     ($03,x)
        .byte   $14
        ora     ($01,x)
        .byte   $E3
        ora     ($01,x)
        .byte   $80
        ora     #$50
        .byte   $80
L7D9D:  .byte   $9B
        bvs     L7D9D
        .byte   $03
        .byte   $04
        sbc     $0980,y
        bvc     L7E26
        asl     $80
        cmp     $8051,x
        ora     #$50
        brk
        .byte   $80
        dec     $8161,x
        .byte   $0F
        .byte   $80
        ora     #$50
        brk
        brk
        .byte   $80
        inc     $8051
        ora     #$50
        .byte   $7F
        ora     $80
        tya
        bvs     L7DCC
        .byte   $FC
        brk
        sbc     $3E80,x
        adc     ($01),y
L7DCC:  .byte   $80
        .byte   $EF
        eor     ($7F),y
        php
        .byte   $80
        beq     L7DF5
        ora     ($80,x)
        .byte   $F2
        adc     ($81,x)
        asl     a
        .byte   $FA
        .byte   $07
        .byte   $80
        inc     $0121,x
        .byte   $80
        .byte   $EF
        eor     ($7F),y
        .byte   $07
        .byte   $80
        .byte   $5C
        adc     ($01),y
        .byte   $80
        tya
        bvs     L7DF0
        .byte   $04
        .byte   $80
        .byte   $3E
L7DF0:  adc     ($01),y
        .byte   $80
        .byte   $9F
        .byte   $70
L7DF5:  .byte   $80
        brk
        .byte   $52
        .byte   $7F
        php
        .byte   $80
        ora     ($22,x)
        .byte   $80
        .byte   $02
        .byte   $62
        sta     ($0E,x)
        .byte   $80
        ora     ($22),y
        .byte   $80
        brk
        .byte   $52
L7E08:  .byte   $7F
        .byte   $07
        .byte   $80
        .byte   $9F
        bvs     L7D8E
        .byte   $5C
        adc     ($01),y
        .byte   $80
        .byte   $9F
        bvs     L7E08
        ora     ($0C,x)
        sbc     $1280,y
        .byte   $52
        .byte   $7F
        php
        .byte   $80
        .byte   $13
        .byte   $22
        .byte   $80
        .byte   $14
        .byte   $62
        sta     ($0E,x)
        .byte   $80
L7E26:  .byte   $23
        .byte   $22
        .byte   $80
        .byte   $12
        .byte   $52
        .byte   $7F
        .byte   $07
        .byte   $80
        tya
        bvs     L7E38
        sbc     $06,x
        ora     ($FD,x)
        .byte   $FC
        .byte   $0D
        .byte   $F2
L7E38:  ora     $80
        bit     $62
        ora     ($7F,x)
        .byte   $03
        ora     ($00,x)
        sta     ($11,x)
        .byte   $EF
        .byte   $7F
        .byte   $05
L7E46:  .byte   $80
        tya
L7E48:  bvs     L7E46
        ora     $05F2
        .byte   $03
        .byte   $04
        .byte   $FC
        ora     ($01,x)
        .byte   $FB
        .byte   $80
        rol     $0171,x
        .byte   $80
        sec
        .byte   $62
        sta     ($0C,x)
L7E5C:  .byte   $FA
        ora     ($06,x)
        sta     ($0B,x)
        cpx     L5C80
        adc     ($01),y
        .byte   $80
        tya
        bvs     L7E6E
        ora     ($FE,x)
        .byte   $04
        .byte   $F9
L7E6E:  .byte   $03
        php
        ora     ($80,x)
L7E72:  rol     $0171,x
        .byte   $80
        .byte   $9F
        bvs     L7E72
        .byte   $80
        eor     ($62),y
        sta     ($16,x)
        sbc     $2CE8
        .byte   $80
        tya
        bvs     L7E8C
        .byte   $80
        .byte   $5C
        adc     ($01),y
        .byte   $80
        .byte   $A3
        .byte   $70
L7E8C:  ora     ($F7,x)
        .byte   $FD
L7E8F:  .byte   $03
        .byte   $04
        sbc     $80FC,y
        adc     #$72
        ora     ($80,x)
        sty     $70,x
        ora     $05F2
        .byte   $80
        .byte   $6B
        .byte   $62
        sbc     #$00
        clc
        ora     ($E7,x)
        .byte   $1A
        ora     ($01,x)
        cpx     $1D
        sta     ($06,x)
        .byte   $FF
        .byte   $02
        ora     ($01,x)
        .byte   $DA
L7EB1:  .byte   $80
        tya
        bvs     L7EB1
        ora     $0CF2
        .byte   $80
        .byte   $7B
        .byte   $72
        .byte   $80
        .byte   $93
        bvs     L7EC4
        .byte   $07
        .byte   $FC
        .byte   $80
        .byte   $3E
        .byte   $71
L7EC4:  .byte   $80
        .byte   $93
        bvs     L7E48
        rol     $0171,x
        .byte   $80
        .byte   $7C
        .byte   $72
L7ECE:  .byte   $80
        .byte   $93
        bvs     L7ED7
        .byte   $FC
        asl     $01
        .byte   $80
        .byte   $6B
L7ED7:  .byte   $62
        .byte   $80
        tya
        bvs     L7E5C
        .byte   $54
        .byte   $62
        and     #$01
        dec     $2B,x
        sta     ($09,x)
L7EE4:  .byte   $FF
        .byte   $02
        sta     ($03,x)
        iny
        .byte   $80
        .byte   $9B
        bvs     L7EE4
        ora     ($05,x)
        .byte   $FC
        .byte   $80
        sta     $8072
        .byte   $5C
        adc     ($01),y
        .byte   $80
        sty     $70,x
        .byte   $80
        eor     $8071,x
        .byte   $97
        bvs     L7F03
        .byte   $FA
        .byte   $0C
L7F03:  sbc     $0DFC,y
        .byte   $F2
        php
        .byte   $80
        stx     $8072
        .byte   $93
        bvs     L7E8F
        rol     $0171,x
        .byte   $80
        .byte   $54
        .byte   $62
        .byte   $7F
        ora     ($80),y
        sty     $70,x
L7F1A:  .byte   $80
        .byte   $8F
        .byte   $72
        .byte   $80
        .byte   $9B
        bvs     L7F1A
        ora     $05F2
        .byte   $07
        sbc     $05,x
        .byte   $FC
        asl     a
        sbc     $02,x
        sbc     $3E80,x
        adc     ($01),y
        .byte   $80
        .byte   $94
L7F32:  bvs     L7F35
        asl     a
L7F35:  sbc     $FB01,x
L7F38:  .byte   $07
        sbc     L5480,y
        .byte   $62
        .byte   $80
        sty     $70,x
L7F40:  .byte   $02
        sbc     $A75F,x
        .byte   $5A
        lda     #$01
        .byte   $80
        bcc     L7FAC
        .byte   $80
        tya
        bvs     L7ECE
        bcc     L7FB2
        .byte   $80
        tya
        .byte   $70
L7F53:  .byte   $FF
        .byte   $02
        .byte   $80
        sta     ($72),y
        ora     ($80,x)
        .byte   $9C
        bvs     L7F5E
        .byte   $02
L7F5E:  sed
        .byte   $FC
        .byte   $80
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
        bpl     L7F76
        .byte   $F7
L7F76:  sbc     $9380,y
        .byte   $72
        .byte   $80
        .byte   $9C
        bvs     L7F7F
        .byte   $02
L7F7F:  sbc     $01FC,y
        asl     a
        .byte   $04
        ora     ($F4,x)
        .byte   $80
        sty     $72,x
        .byte   $80
        .byte   $93
        bvs     L7F95
        .byte   $04
        sed
        .byte   $80
        sta     ($72),y
        .byte   $04
        .byte   $80
        .byte   $A3
L7F95:  bvs     L7F98
        .byte   $F0
L7F98:  .byte   $0C
        sed
        .byte   $07
        sbc     $01,x
        asl     a
        sbc     $0601,x
        ora     ($F0,x)
        .byte   $0C
        .byte   $F4
        ora     $07
        .byte   $F4
        ora     $00
        .byte   $FA
        .byte   $80
L7FAC:  rol     $8071,x
        .byte   $93
        bvs     L7F32
L7FB2:  stx     $72,y
        .byte   $80
        .byte   $A3
        bvs     L7F38
        .byte   $97
        .byte   $72
        sta     ($03,x)
        .byte   $80
        .byte   $9E
        bvs     L7F40
        .byte   $9B
        .byte   $72
        sta     ($04,x)
        .byte   $80
        sty     $70,x
        .byte   $80
        ldy     #$72
        sta     ($04,x)
        .byte   $80
        sty     $70,x
        ora     $00
        .byte   $FA
        .byte   $0B
        .byte   $FB
        .byte   $FA
        .byte   $0B
        sbc     $10,x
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
