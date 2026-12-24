; da65 V2.19 - Git 2fa92f9
; Created:    2026-12-25 03:03:16
; Input file: rom\bank1_0.bin
; Page:       1


        .setcpu "6502"

L0845           := $0845
LF845           := $F845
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
L4061:  lda     $5008,x
        sta     $CE
        lda     $500A,x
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
        sta     $DD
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
        bne     L4159
        lda     #$FF
        plp
        rts

L4159:  sta     $0C00,y
        lda     #$00
        plp
        rts

L4160:  cpy     #$1D
        bcs     L4178
        lda     $5252,y
        cmp     #$15
        bcs     L4178
        asl     a
        tax
        lda     L44AD,x
        pha
        lda     L44AC,x
        pha
        lda     $526F,y
L4178:  rts

        asl     a
        asl     a
        sta     $DB
        rts

        tay
        lda     $5459,y
        and     #$1F
        tax
        lda     $545A,y
        sta     $E0,x
        rts

        tay
        lda     $5459,y
        and     #$1F
        tax
        lda     $545A,y
        clc
        adc     $E0,x
        sta     $E0,x
        rts

        asl     a
        tay
        lda     $528D,y
        pha
        lda     $528C,y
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
        lda     $5252,y
        cmp     #$08
        bne     L41DF
        lda     $526F,y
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
        adc     $500E,y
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
        bne     L41F8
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
        bpl     L421A
        plp
        rts

        php
        sei
        tay
        lda     $5252,y
        cmp     #$08
        bne     L4259
        lda     $526F,y
        sta     $D9
        ldy     #$09
L4235:  cmp     $0C25,y
        bne     L4256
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
        lda     $545B,x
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
        lda     $545E,x
        clc
        adc     #$0A
        pha
        lda     $545C,x
        sta     $0E56
        lda     $545D,x
        tax
        lda     $5252,x
        cmp     #$08
        bne     L42EA
        lda     $526F,x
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
        lda     $528E,x
        bcc     L42FB
L42F8:  lda     $538E,x
L42FB:  sta     $D0
        bcs     L4304
        lda     $528F,x
        bcc     L4307
L4304:  lda     $538F,x
L4307:  sta     $D1
        lda     $52C0,y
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
        adc     $D0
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
        jmp     L454D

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
L4542:  lda     $0E42
        beq     L454A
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
        sbc     $50DE,y
        sta     $0DB5,x
        lda     $0C4D,x
        sbc     $50DF,y
        sta     $0DBF,x
        lda     $50DE,y
        sta     $0C43,x
        lda     $50DF,y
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
        sta     $0C39,x
        sta     $CD
        jmp     L454D

L460A:  sta     $0CB1,x
        sta     $0CD9,x
        sta     $0C93,x
        sta     $0DE7,x
        sta     $0DF1,x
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
        lda     $51A2,y
        clc
        adc     $0C61,x
        sta     $0C61,x
        lda     $51A3,y
        adc     $0C6B,x
        sta     $0C6B,x
        lda     $D9
        and     #$40
        beq     L466B
        lda     $51A3,y
        lsr     a
        pha
        lda     $51A2,y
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
        jmp     L460A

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
        inc     $0D01,x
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
        bne     L48DB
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
        adc     $51D2,y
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
        lda     $51C2,y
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
        dec     $0DF1,x
        bpl     L4992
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
        lda     $0E40
        sta     $0E43
        cmp     $DB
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
        lda     $500E,x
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
        lda     $0E4A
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

L4B4D:  lda     $5008,x
        sta     $CE
        lda     $500A,x
        sta     $CF
        lda     $500C,x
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
        eor     L4DE7
        sbc     ($4D),y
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
        .byte   $8D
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

        sta     $0D97,x
        lda     #$00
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
        sta     ($DD),y
        lda     $D9
        sta     $0C2F,x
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
        jmp     L4DE0

        and     $0E19,x
        jmp     L4DE0

        ora     $0E19,x
        .byte   $4C
        .byte   $E0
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
        .byte   $9D
        .byte   $39
