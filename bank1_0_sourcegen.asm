                   ; 6502bench SourceGen v1.10.3-dev1
                                   .addrs  $4000
4000: 20 2d 40                     jsr     L402D
4003: 58                           cli
4004: e6 ca                        inc     $ca
4006: ae 10 0c                     ldx     $0c10
4009: ec 11 0c                     cpx     $0c11
400c: f0 10                        beq     L401E
400e: e8                           inx
400f: e0 10                        cpx     #$10
4011: 90 02                        bcc     L4015
4013: a2 00                        ldx     #$00
4015: 8e 10 0c     L4015           stx     $0c10
4018: bc 00 0c                     ldy     $0c00,x
401b: 20 60 41                     jsr     L4160
401e: a5 ca        L401E           lda     $ca
4020: 4a                           lsr     A
4021: 90 05                        bcc     L4028
4023: a2 00                        ldx     #$00
4025: 4c 4d 4b                     jmp     L4B4D

4028: a2 01        L4028           ldx     #$01
402a: 4c 4d 4b                     jmp     L4B4D

402d: 08           L402D           php
402e: 78                           sei
402f: 20 a8 40                     jsr     L40A8
4032: a9 00                        lda     #$00
4034: 8d 22 0c                     sta     $0c22
4037: 8d 23 0c                     sta     $0c23
403a: 8d 24 0c                     sta     $0c24
403d: 8d 10 0c                     sta     $0c10
4040: 8d 11 0c                     sta     $0c11
4043: a2 11                        ldx     #$11
4045: 9d 2d 0e     L4045           sta     $0e2d,x
4048: ca                           dex
4049: 10 fa                        bpl     L4045
404b: a2 09                        ldx     #$09
404d: 9d b1 0c     L404D           sta     $0cb1,x
4050: 9d 43 0c                     sta     $0c43,x
4053: 9d 4d 0c                     sta     $0c4d,x
4056: 9d d9 0c                     sta     $0cd9,x
4059: 9d a1 0d                     sta     $0da1,x
405c: ca                           dex
405d: 10 ee                        bpl     L404D
405f: a2 01                        ldx     #$01
4061: bd 08 50     L4061           lda     $5008,x
4064: 85 ce                        sta     $ce
4066: bd 0a 50                     lda     $500a,x
4069: 85 cf                        sta     $cf
406b: a9 00                        lda     #$00
406d: a0 08                        ldy     #$08
406f: 91 ce                        sta     ($ce),y
4071: 86 d9                        stx     $d9
4073: 18                           clc
4074: a5 ce                        lda     $ce
4076: 85 da                        sta     $da
4078: a9 0f                        lda     #$0f
407a: 65 ce                        adc     $ce
407c: 85 ce                        sta     $ce
407e: a2 00                        ldx     #$00
4080: 8a                           txa
4081: 81 ce                        sta     ($ce,x)
4083: 69 01        L4083           adc     #$01
4085: c9 07                        cmp     #$07
4087: d0 fa                        bne     L4083
4089: 81 ce                        sta     ($ce,x)
408b: a6 d9                        ldx     $d9
408d: a5 da                        lda     $da
408f: 85 ce                        sta     $ce
4091: a0 08                        ldy     #$08
4093: a9 00                        lda     #$00
4095: 91 ce                        sta     ($ce),y
4097: a9 00                        lda     #$00
4099: a0 08                        ldy     #$08
409b: 88           L409B           dey
409c: 91 ce                        sta     ($ce),y
409e: d0 fb                        bne     L409B
40a0: ca                           dex
40a1: 30 03                        bmi     L40A6
40a3: 4c 61 40                     jmp     L4061

40a6: 28           L40A6           plp
40a7: 60                           rts

40a8: a9 01        L40A8           lda     #$01
40aa: 85 dc                        sta     $dc
40ac: 20 ea 40                     jsr     L40EA
40af: a9 02                        lda     #$02
40b1: 91 dd        L40B1           sta     ($dd),y
40b3: aa                           tax
40b4: e8                           inx
40b5: a5 dd                        lda     $dd
40b7: 18                           clc
40b8: 69 04                        adc     #$04
40ba: 85 dd                        sta     $dd
40bc: 90 08                        bcc     L40C6
40be: e6 de                        inc     $de
40c0: a9 0f                        lda     #$0f
40c2: c5 de                        cmp     $de
40c4: f0 05                        beq     L40CB
40c6: 8a           L40C6           txa
40c7: c9 c8                        cmp     #$c8
40c9: 90 e6                        bcc     L40B1
40cb: c6 de        L40CB           dec     $de
40cd: a5 dd                        lda     $dd
40cf: 38                           sec
40d0: e9 04                        sbc     #$04
40d2: 85 dd                        sta     $dd
40d4: a9 00                        lda     #$00
40d6: 91 dd                        sta     ($dd),y
40d8: 60                           rts

40d9: a5                           .dd1    $a5
40da: dc                           .dd1    $dc
40db: 20                           .dd1    $20
40dc: ea                           .dd1    $ea
40dd: 40                           .dd1    $40
40de: 48                           .dd1    $48
40df: b1                           .dd1    $b1
40e0: dd                           .dd1    $dd
40e1: f0                           .dd1    $f0
40e2: 04                           .dd1    $04
40e3: 85                           .dd1    $85
40e4: dc                           .dd1    $dc
40e5: 68                           .dd1    $68
40e6: 60                           .dd1    $60
40e7: a9                           .dd1    $a9
40e8: 00                           .dd1    $00
40e9: 60                           .dd1    $60

40ea: 48           L40EA           pha
40eb: a8                           tay
40ec: 88                           dey
40ed: 84 dd                        sty     $dd
40ef: 84 d6                        sty     $d6
40f1: a0 00                        ldy     #$00
40f3: 84 de                        sty     $de
40f5: 06 dd                        asl     $dd
40f7: 26 de                        rol     $de
40f9: 06 dd                        asl     $dd
40fb: 26 de                        rol     $de
40fd: a9 57                        lda     #$57
40ff: 18                           clc
4100: 65 dd                        adc     $dd
4102: 85 dd                        sta     $dd
4104: a9 0e                        lda     #$0e
4106: 65 de                        adc     $de
4108: 85 de                        sta     $de
410a: 68                           pla
410b: 60                           rts

410c: 98           L410C           tya
410d: 48                           pha
410e: bd d3 0d     L410E           lda     $0dd3,x
4111: f0 13                        beq     L4126
4113: 20 ea 40                     jsr     L40EA
4116: 48                           pha
4117: b1 dd                        lda     ($dd),y
4119: 9d d3 0d                     sta     $0dd3,x
411c: a5 dc                        lda     $dc
411e: 91 dd                        sta     ($dd),y
4120: 68                           pla
4121: 85 dc                        sta     $dc
4123: 4c 0e 41                     jmp     L410E

4126: bd c9 0d     L4126           lda     $0dc9,x
4129: f0 13                        beq     L413E
412b: 20 ea 40                     jsr     L40EA
412e: 48                           pha
412f: b1 dd                        lda     ($dd),y
4131: 9d c9 0d                     sta     $0dc9,x
4134: a5 dc                        lda     $dc
4136: 91 dd                        sta     ($dd),y
4138: 68                           pla
4139: 85 dc                        sta     $dc
413b: 4c 26 41                     jmp     L4126

413e: 68           L413E           pla
413f: a8                           tay
4140: 60                           rts

4141: 08                           .dd1    $08
4142: 78                           .dd1    $78
4143: ac                           .dd1    $ac
4144: 11                           .dd1    $11
4145: 0c                           .dd1    $0c
4146: c8                           .dd1    $c8
4147: c0                           .dd1    $c0
4148: 10                           .dd1    $10
4149: 90                           .dd1    $90
414a: 02                           .dd1    $02
414b: a0                           .dd1    $a0
414c: 00                           .dd1    $00
414d: 8c                           .dd1    $8c
414e: 11                           .dd1    $11
414f: 0c                           .dd1    $0c
4150: cc                           .dd1    $cc
4151: 10                           .dd1    $10
4152: 0c                           .dd1    $0c
4153: d0                           .dd1    $d0
4154: 04                           .dd1    $04
4155: a9                           .dd1    $a9
4156: ff                           .dd1    $ff
4157: 28                           .dd1    $28
4158: 60                           .dd1    $60
4159: 99                           .dd1    $99
415a: 00                           .dd1    $00
415b: 0c                           .dd1    $0c
415c: a9                           .dd1    $a9
415d: 00                           .dd1    $00
415e: 28                           .dd1    $28
415f: 60                           .dd1    $60

4160: c0 1d        L4160           cpy     #$1d
4162: b0 14                        bcs     L4178
4164: b9 52 52                     lda     $5252,y
4167: c9 15                        cmp     #$15
4169: b0 0d                        bcs     L4178
416b: 0a                           asl     A
416c: aa                           tax
416d: bd ad 44                     lda     L44AD,x
4170: 48                           pha
4171: bd ac 44                     lda     L44AC,x
4174: 48                           pha
4175: b9 6f 52                     lda     $526f,y
4178: 60           L4178           rts

4179: 0a                           .dd1    $0a
417a: 0a                           .dd1    $0a
417b: 85                           .dd1    $85
417c: db                           .dd1    $db
417d: 60                           .dd1    $60
417e: a8                           .dd1    $a8
417f: b9                           .dd1    $b9
4180: 59                           .dd1    $59
4181: 54                           .dd1    $54
4182: 29                           .dd1    $29
4183: 1f                           .dd1    $1f
4184: aa                           .dd1    $aa
4185: b9                           .dd1    $b9
4186: 5a                           .dd1    $5a
4187: 54                           .dd1    $54
4188: 95                           .dd1    $95
4189: e0                           .dd1    $e0
418a: 60                           .dd1    $60
418b: a8                           .dd1    $a8
418c: b9                           .dd1    $b9
418d: 59                           .dd1    $59
418e: 54                           .dd1    $54
418f: 29                           .dd1    $29
4190: 1f                           .dd1    $1f
4191: aa                           .dd1    $aa
4192: b9                           .dd1    $b9
4193: 5a                           .dd1    $5a
4194: 54                           .dd1    $54
4195: 18                           .dd1    $18
4196: 75                           .dd1    $75
4197: e0                           .dd1    $e0
4198: 95                           .dd1    $95
4199: e0                           .dd1    $e0
419a: 60                           .dd1    $60
419b: 0a                           .dd1    $0a
419c: a8                           .dd1    $a8
419d: b9                           .dd1    $b9
419e: 8d                           .dd1    $8d
419f: 52                           .dd1    $52
41a0: 48                           .dd1    $48
41a1: b9                           .dd1    $b9
41a2: 8c                           .dd1    $8c
41a3: 52                           .dd1    $52
41a4: 48                           .dd1    $48
41a5: 60                           .dd1    $60
41a6: 08                           .dd1    $08
41a7: 78                           .dd1    $78
41a8: 85                           .dd1    $85
41a9: d9                           .dd1    $d9
41aa: a0                           .dd1    $a0
41ab: 09                           .dd1    $09
41ac: b9                           .dd1    $b9
41ad: b1                           .dd1    $b1
41ae: 0c                           .dd1    $0c
41af: 4a                           .dd1    $4a
41b0: 4a                           .dd1    $4a
41b1: 45                           .dd1    $45
41b2: d9                           .dd1    $d9
41b3: d0                           .dd1    $d0
41b4: 05                           .dd1    $05
41b5: a9                           .dd1    $a9
41b6: ff                           .dd1    $ff
41b7: 99                           .dd1    $99
41b8: 25                           .dd1    $25
41b9: 0c                           .dd1    $0c
41ba: 88                           .dd1    $88
41bb: 10                           .dd1    $10
41bc: ef                           .dd1    $ef
41bd: 28                           .dd1    $28
41be: 60                           .dd1    $60
41bf: 08                           .dd1    $08
41c0: 78                           .dd1    $78
41c1: a8                           .dd1    $a8
41c2: b9                           .dd1    $b9
41c3: 52                           .dd1    $52
41c4: 52                           .dd1    $52
41c5: c9                           .dd1    $c9
41c6: 08                           .dd1    $08
41c7: d0                           .dd1    $d0
41c8: 16                           .dd1    $16
41c9: b9                           .dd1    $b9
41ca: 6f                           .dd1    $6f
41cb: 52                           .dd1    $52
41cc: 85                           .dd1    $85
41cd: d9                           .dd1    $d9
41ce: a0                           .dd1    $a0
41cf: 09                           .dd1    $09
41d0: d9                           .dd1    $d9
41d1: 25                           .dd1    $25
41d2: 0c                           .dd1    $0c
41d3: d0                           .dd1    $d0
41d4: 07                           .dd1    $07
41d5: a9                           .dd1    $a9
41d6: ff                           .dd1    $ff
41d7: 99                           .dd1    $99
41d8: 25                           .dd1    $25
41d9: 0c                           .dd1    $0c
41da: a5                           .dd1    $a5
41db: d9                           .dd1    $d9
41dc: 88                           .dd1    $88
41dd: 10                           .dd1    $10
41de: f1                           .dd1    $f1
41df: 28                           .dd1    $28
41e0: 60                           .dd1    $60
41e1: 85                           .dd1    $85
41e2: d9                           .dd1    $d9
41e3: 4a 4a 4a 4a                  .str    “JJJJ”
41e7: a8                           .dd1    $a8
41e8: a5                           .dd1    $a5
41e9: d9                           .dd1    $d9
41ea: 29                           .dd1    $29
41eb: 0f                           .dd1    $0f
41ec: 18                           .dd1    $18
41ed: 79                           .dd1    $79
41ee: 0e                           .dd1    $0e
41ef: 50                           .dd1    $50
41f0: a8                           .dd1    $a8
41f1: 08                           .dd1    $08
41f2: 78                           .dd1    $78
41f3: b9                           .dd1    $b9
41f4: 2d                           .dd1    $2d
41f5: 0e                           .dd1    $0e
41f6: f0                           .dd1    $f0
41f7: 0c                           .dd1    $0c
41f8: a8                           .dd1    $a8
41f9: 88                           .dd1    $88
41fa: a9                           .dd1    $a9
41fb: ff                           .dd1    $ff
41fc: 99                           .dd1    $99
41fd: 25                           .dd1    $25
41fe: 0c                           .dd1    $0c
41ff: b9                           .dd1    $b9
4200: 2d                           .dd1    $2d
4201: 0e                           .dd1    $0e
4202: d0                           .dd1    $d0
4203: f4                           .dd1    $f4
4204: 28                           .dd1    $28
4205: 60                           .dd1    $60
4206: 08                           .dd1    $08
4207: 78                           .dd1    $78
4208: 85                           .dd1    $85
4209: d9 a5 d9 d0                  .str    ↑“Y%YP”
420d: 06                           .dd1    $06
420e: a9                           .dd1    $a9
420f: 80                           .dd1    $80
4210: 85                           .dd1    $85
4211: d9                           .dd1    $d9
4212: d0                           .dd1    $d0
4213: 04                           .dd1    $04
4214: a9                           .dd1    $a9
4215: 40                           .dd1    $40
4216: 85                           .dd1    $85
4217: d9                           .dd1    $d9
4218: a0                           .dd1    $a0
4219: 09                           .dd1    $09
421a: b9                           .dd1    $b9
421b: b1                           .dd1    $b1
421c: 0c                           .dd1    $0c
421d: f0                           .dd1    $f0
421e: 00                           .dd1    $00
421f: 88                           .dd1    $88
4220: 10                           .dd1    $10
4221: f8                           .dd1    $f8
4222: 28                           .dd1    $28
4223: 60                           .dd1    $60
4224: 08                           .dd1    $08
4225: 78                           .dd1    $78
4226: a8                           .dd1    $a8
4227: b9                           .dd1    $b9
4228: 52                           .dd1    $52
4229: 52                           .dd1    $52
422a: c9                           .dd1    $c9
422b: 08                           .dd1    $08
422c: d0                           .dd1    $d0
422d: 2b                           .dd1    $2b
422e: b9                           .dd1    $b9
422f: 6f                           .dd1    $6f
4230: 52                           .dd1    $52
4231: 85                           .dd1    $85
4232: d9                           .dd1    $d9
4233: a0                           .dd1    $a0
4234: 09                           .dd1    $09
4235: d9                           .dd1    $d9
4236: 25                           .dd1    $25
4237: 0c                           .dd1    $0c
4238: d0                           .dd1    $d0
4239: 1c                           .dd1    $1c
423a: a9                           .dd1    $a9
423b: 00                           .dd1    $00
423c: 99                           .dd1    $99
423d: e7                           .dd1    $e7
423e: 0d                           .dd1    $0d
423f: 99                           .dd1    $99
4240: 0f                           .dd1    $0f
4241: 0e                           .dd1    $0e
4242: 99                           .dd1    $99
4243: fb                           .dd1    $fb
4244: 0d                           .dd1    $0d
4245: a9                           .dd1    $a9
4246: d0                           .dd1    $d0
4247: 99                           .dd1    $99
4248: 05                           .dd1    $05
4249: 0e                           .dd1    $0e
424a: a9                           .dd1    $a9
424b: 02                           .dd1    $02
424c: 99                           .dd1    $99
424d: f1                           .dd1    $f1
424e: 0d                           .dd1    $0d
424f: a9                           .dd1    $a9
4250: fe                           .dd1    $fe
4251: 99                           .dd1    $99
4252: 25                           .dd1    $25
4253: 0c                           .dd1    $0c
4254: a5                           .dd1    $a5
4255: d9                           .dd1    $d9
4256: 88                           .dd1    $88
4257: 10                           .dd1    $10
4258: dc                           .dd1    $dc
4259: 28                           .dd1    $28
425a: 60                           .dd1    $60
425b: 08                           .dd1    $08
425c: 78                           .dd1    $78
425d: 85                           .dd1    $85
425e: d9                           .dd1    $d9
425f: a0                           .dd1    $a0
4260: 09                           .dd1    $09
4261: b9                           .dd1    $b9
4262: b1                           .dd1    $b1
4263: 0c                           .dd1    $0c
4264: 4a                           .dd1    $4a
4265: 4a                           .dd1    $4a
4266: 45                           .dd1    $45
4267: d9                           .dd1    $d9
4268: d0                           .dd1    $d0
4269: 1a                           .dd1    $1a
426a: a9                           .dd1    $a9
426b: 00                           .dd1    $00
426c: 99                           .dd1    $99
426d: e7                           .dd1    $e7
426e: 0d                           .dd1    $0d
426f: 99                           .dd1    $99
4270: 0f                           .dd1    $0f
4271: 0e                           .dd1    $0e
4272: 99                           .dd1    $99
4273: fb                           .dd1    $fb
4274: 0d                           .dd1    $0d
4275: a9                           .dd1    $a9
4276: d0                           .dd1    $d0
4277: 99                           .dd1    $99
4278: 05                           .dd1    $05
4279: 0e                           .dd1    $0e
427a: a9                           .dd1    $a9
427b: 02                           .dd1    $02
427c: 99                           .dd1    $99
427d: f1                           .dd1    $f1
427e: 0d                           .dd1    $0d
427f: a9                           .dd1    $a9
4280: fe                           .dd1    $fe
4281: 99                           .dd1    $99
4282: 25                           .dd1    $25
4283: 0c                           .dd1    $0c
4284: 88                           .dd1    $88
4285: 10                           .dd1    $10
4286: da                           .dd1    $da
4287: 28                           .dd1    $28
4288: 60                           .dd1    $60
4289: ac                           .dd1    $ac
428a: 23                           .dd1    $23
428b: 0c                           .dd1    $0c
428c: 99                           .dd1    $99
428d: 12                           .dd1    $12
428e: 0c                           .dd1    $0c
428f: c8                           .dd1    $c8
4290: c0                           .dd1    $c0
4291: 10                           .dd1    $10
4292: 90                           .dd1    $90
4293: 02                           .dd1    $02
4294: a0                           .dd1    $a0
4295: 00                           .dd1    $00
4296: cc                           .dd1    $cc
4297: 22                           .dd1    $22
4298: 0c                           .dd1    $0c
4299: f0                           .dd1    $f0
429a: 04                           .dd1    $04
429b: 8c                           .dd1    $8c
429c: 23                           .dd1    $23
429d: 0c                           .dd1    $0c
429e: 60                           .dd1    $60
429f: a9                           .dd1    $a9
42a0: 80                           .dd1    $80
42a1: 8d                           .dd1    $8d
42a2: 24                           .dd1    $24
42a3: 0c                           .dd1    $0c
42a4: 60                           .dd1    $60
42a5: aa                           .dd1    $aa
42a6: bd                           .dd1    $bd
42a7: 5b                           .dd1    $5b
42a8: 54                           .dd1    $54
42a9: c9                           .dd1    $c9
42aa: 3b                           .dd1    $3b
42ab: b0                           .dd1    $b0
42ac: 3e                           .dd1    $3e
42ad: c9                           .dd1    $c9
42ae: 08                           .dd1    $08
42af: 90                           .dd1    $90
42b0: 14                           .dd1    $14
42b1: c9                           .dd1    $c9
42b2: 0a                           .dd1    $0a
42b3: 90                           .dd1    $90
42b4: 36                           .dd1    $36
42b5: c9                           .dd1    $c9
42b6: 0d                           .dd1    $0d
42b7: 90                           .dd1    $90
42b8: 0c                           .dd1    $0c
42b9: c9                           .dd1    $c9
42ba: 12                           .dd1    $12
42bb: 90                           .dd1    $90
42bc: 2e                           .dd1    $2e
42bd: c9                           .dd1    $c9
42be: 16                           .dd1    $16
42bf: 90                           .dd1    $90
42c0: 04                           .dd1    $04
42c1: c9                           .dd1    $c9
42c2: 19                           .dd1    $19
42c3: 90                           .dd1    $90
42c4: 26                           .dd1    $26
42c5: 0a                           .dd1    $0a
42c6: a8                           .dd1    $a8
42c7: bd                           .dd1    $bd
42c8: 5e                           .dd1    $5e
42c9: 54                           .dd1    $54
42ca: 18                           .dd1    $18
42cb: 69                           .dd1    $69
42cc: 0a                           .dd1    $0a
42cd: 48                           .dd1    $48
42ce: bd                           .dd1    $bd
42cf: 5c                           .dd1    $5c
42d0: 54                           .dd1    $54
42d1: 8d                           .dd1    $8d
42d2: 56                           .dd1    $56
42d3: 0e                           .dd1    $0e
42d4: bd                           .dd1    $bd
42d5: 5d                           .dd1    $5d
42d6: 54                           .dd1    $54
42d7: aa                           .dd1    $aa
42d8: bd                           .dd1    $bd
42d9: 52                           .dd1    $52
42da: 52                           .dd1    $52
42db: c9                           .dd1    $c9
42dc: 08                           .dd1    $08
42dd: d0                           .dd1    $d0
42de: 0b                           .dd1    $0b
42df: bd                           .dd1    $bd
42e0: 6f                           .dd1    $6f
42e1: 52                           .dd1    $52
42e2: 8d                           .dd1    $8d
42e3: 55                           .dd1    $55
42e4: 0e                           .dd1    $0e
42e5: 68                           .dd1    $68
42e6: aa                           .dd1    $aa
42e7: 4c                           .dd1    $4c
42e8: 90                           .dd1    $90
42e9: 4b                           .dd1    $4b
42ea: 68                           .dd1    $68
42eb: 60                           .dd1    $60
42ec: 85                           .dd1    $85
42ed: cb                           .dd1    $cb
42ee: a8                           .dd1    $a8
42ef: 0a                           .dd1    $0a
42f0: aa                           .dd1    $aa
42f1: b0                           .dd1    $b0
42f2: 05                           .dd1    $05
42f3: bd                           .dd1    $bd
42f4: 8e                           .dd1    $8e
42f5: 52                           .dd1    $52
42f6: 90                           .dd1    $90
42f7: 03                           .dd1    $03
42f8: bd                           .dd1    $bd
42f9: 8e                           .dd1    $8e
42fa: 53                           .dd1    $53
42fb: 85                           .dd1    $85
42fc: d0                           .dd1    $d0
42fd: b0                           .dd1    $b0
42fe: 05                           .dd1    $05
42ff: bd                           .dd1    $bd
4300: 8f                           .dd1    $8f
4301: 52                           .dd1    $52
4302: 90                           .dd1    $90
4303: 03                           .dd1    $03
4304: bd                           .dd1    $bd
4305: 8f                           .dd1    $8f
4306: 53                           .dd1    $53
4307: 85                           .dd1    $85
4308: d1                           .dd1    $d1
4309: b9                           .dd1    $b9
430a: c0                           .dd1    $c0
430b: 52                           .dd1    $52
430c: d0                           .dd1    $d0
430d: 14                           .dd1    $14
430e: a5                           .dd1    $a5
430f: cb                           .dd1    $cb
4310: a0                           .dd1    $a0
4311: 09                           .dd1    $09
4312: d9                           .dd1    $d9
4313: 25                           .dd1    $25
4314: 0c                           .dd1    $0c
4315: d0                           .dd1    $d0
4316: 08                           .dd1    $08
4317: b9                           .dd1    $b9
4318: b1                           .dd1    $b1
4319: 0c                           .dd1    $0c
431a: f0                           .dd1    $f0
431b: 01                           .dd1    $01
431c: 60                           .dd1    $60
431d: a5                           .dd1    $a5
431e: cb                           .dd1    $cb
431f: 88                           .dd1    $88
4320: 10                           .dd1    $10
4321: f0                           .dd1    $f0
4322: a0                           .dd1    $a0
4323: 09                           .dd1    $09
4324: b9                           .dd1    $b9
4325: b1                           .dd1    $b1
4326: 0c                           .dd1    $0c
4327: f0                           .dd1    $f0
4328: 45                           .dd1    $45
4329: 88                           .dd1    $88
432a: 10                           .dd1    $10
432b: f8                           .dd1    $f8
432c: a0                           .dd1    $a0
432d: 00                           .dd1    $00
432e: a9                           .dd1    $a9
432f: d9                           .dd1    $d9
4330: 18                           .dd1    $18
4331: 65                           .dd1    $65
4332: d0                           .dd1    $d0
4333: 85                           .dd1    $85
4334: d2                           .dd1    $d2
4335: a9                           .dd1    $a9
4336: 52                           .dd1    $52
4337: 65                           .dd1    $65
4338: d1                           .dd1    $d1
4339: 85                           .dd1    $85
433a: d3                           .dd1    $d3
433b: b1                           .dd1    $b1
433c: d2                           .dd1    $d2
433d: 85                           .dd1    $85
433e: d4                           .dd1    $d4
433f: a9                           .dd1    $a9
4340: 19                           .dd1    $19
4341: 18                           .dd1    $18
4342: 65                           .dd1    $65
4343: d0                           .dd1    $d0
4344: 85                           .dd1    $85
4345: d2                           .dd1    $d2
4346: a9                           .dd1    $a9
4347: 53                           .dd1    $53
4348: 65                           .dd1    $65
4349: d1                           .dd1    $d1
434a: 85                           .dd1    $85
434b: d3                           .dd1    $d3
434c: b1                           .dd1    $b1
434d: d2                           .dd1    $d2
434e: 18                           .dd1    $18
434f: 69                           .dd1    $69
4350: 0a                           .dd1    $0a
4351: aa                           .dd1    $aa
4352: 08                           .dd1    $08
4353: 78                           .dd1    $78
4354: bc                           .dd1    $bc
4355: 2d                           .dd1    $2d
4356: 0e                           .dd1    $0e
4357: f0                           .dd1    $f0
4358: 0b                           .dd1    $0b
4359: 88                           .dd1    $88
435a: a5                           .dd1    $a5
435b: d4                           .dd1    $d4
435c: 0a                           .dd1    $0a
435d: 38                           .dd1    $38
435e: 2a                           .dd1    $2a
435f: d9                           .dd1    $d9
4360: b1                           .dd1    $b1
4361: 0c                           .dd1    $0c
4362: b0                           .dd1    $b0
4363: 03                           .dd1    $03
4364: 28                           .dd1    $28
4365: 38                           .dd1    $38
4366: 60                           .dd1    $60
4367: b9                           .dd1    $b9
4368: 2d                           .dd1    $2d
4369: 0e                           .dd1    $0e
436a: 9d                           .dd1    $9d
436b: 2d                           .dd1    $2d
436c: 0e                           .dd1    $0e
436d: 28                           .dd1    $28
436e: 98                           .dd1    $98
436f: aa                           .dd1    $aa
4370: 20                           .dd1    $20
4371: 28                           .dd1    $28
4372: 44                           .dd1    $44
4373: a0                           .dd1    $a0
4374: 00                           .dd1    $00
4375: a9                           .dd1    $a9
4376: d9                           .dd1    $d9
4377: 18                           .dd1    $18
4378: 65                           .dd1    $65
4379: d0                           .dd1    $d0
437a: 85                           .dd1    $85
437b: d2                           .dd1    $d2
437c: a9                           .dd1    $a9
437d: 52                           .dd1    $52
437e: 65                           .dd1    $65
437f: d1                           .dd1    $d1
4380: 85                           .dd1    $85
4381: d3                           .dd1    $d3
4382: b1                           .dd1    $b1
4383: d2                           .dd1    $d2
4384: 0a                           .dd1    $0a
4385: 38                           .dd1    $38
4386: 2a                           .dd1    $2a
4387: 9d                           .dd1    $9d
4388: b1                           .dd1    $b1
4389: 0c                           .dd1    $0c
438a: a9                           .dd1    $a9
438b: 19                           .dd1    $19
438c: 18                           .dd1    $18
438d: 65                           .dd1    $65
438e: d0                           .dd1    $d0
438f: 85                           .dd1    $85
4390: d2                           .dd1    $d2
4391: a9                           .dd1    $a9
4392: 53                           .dd1    $53
4393: 65                           .dd1    $65
4394: d1                           .dd1    $d1
4395: 85                           .dd1    $85
4396: d3                           .dd1    $d3
4397: b1                           .dd1    $b1
4398: d2                           .dd1    $d2
4399: 18                           .dd1    $18
439a: 69                           .dd1    $69
439b: 0a                           .dd1    $0a
439c: 85                           .dd1    $85
439d: d4                           .dd1    $d4
439e: a5                           .dd1    $a5
439f: d0                           .dd1    $d0
43a0: 0a                           .dd1    $0a
43a1: 85                           .dd1    $85
43a2: d2                           .dd1    $d2
43a3: a5                           .dd1    $a5
43a4: d1                           .dd1    $d1
43a5: 2a                           .dd1    $2a
43a6: 85                           .dd1    $85
43a7: d3                           .dd1    $d3
43a8: a9                           .dd1    $a9
43a9: 59                           .dd1    $59
43aa: 18                           .dd1    $18
43ab: 65                           .dd1    $65
43ac: d2                           .dd1    $d2
43ad: 85                           .dd1    $85
43ae: d2                           .dd1    $d2
43af: a9                           .dd1    $a9
43b0: 53                           .dd1    $53
43b1: 65                           .dd1    $65
43b2: d3                           .dd1    $d3
43b3: 85                           .dd1    $85
43b4: d3                           .dd1    $d3
43b5: b1                           .dd1    $b1
43b6: d2                           .dd1    $d2
43b7: 9d                           .dd1    $9d
43b8: 2f                           .dd1    $2f
43b9: 0c                           .dd1    $0c
43ba: c8                           .dd1    $c8
43bb: b1                           .dd1    $b1
43bc: d2                           .dd1    $d2
43bd: 9d                           .dd1    $9d
43be: 39                           .dd1    $39
43bf: 0c                           .dd1    $0c
43c0: a4                           .dd1    $a4
43c1: d4                           .dd1    $d4
43c2: 08                           .dd1    $08
43c3: 78                           .dd1    $78
43c4: 84                           .dd1    $84
43c5: d4                           .dd1    $d4
43c6: b9                           .dd1    $b9
43c7: 2d                           .dd1    $2d
43c8: 0e                           .dd1    $0e
43c9: f0                           .dd1    $f0
43ca: 28                           .dd1    $28
43cb: a8                           .dd1    $a8
43cc: 88                           .dd1    $88
43cd: b9                           .dd1    $b9
43ce: b1                           .dd1    $b1
43cf: 0c                           .dd1    $0c
43d0: 09                           .dd1    $09
43d1: 01                           .dd1    $01
43d2: dd                           .dd1    $dd
43d3: b1                           .dd1    $b1
43d4: 0c                           .dd1    $0c
43d5: 90                           .dd1    $90
43d6: ed                           .dd1    $ed
43d7: f0                           .dd1    $f0
43d8: 04                           .dd1    $04
43d9: c8                           .dd1    $c8
43da: 98                           .dd1    $98
43db: b0                           .dd1    $b0
43dc: 11                           .dd1    $11
43dd: 8a                           .dd1    $8a
43de: 48                           .dd1    $48
43df: 98                           .dd1    $98
43e0: aa                           .dd1    $aa
43e1: 20                           .dd1    $20
43e2: 0c                           .dd1    $0c
43e3: 41                           .dd1    $41
43e4: 68                           .dd1    $68
43e5: aa                           .dd1    $aa
43e6: a9                           .dd1    $a9
43e7: 00                           .dd1    $00
43e8: 99                           .dd1    $99
43e9: b1                           .dd1    $b1
43ea: 0c                           .dd1    $0c
43eb: b9                           .dd1    $b9
43ec: 2d                           .dd1    $2d
43ed: 0e                           .dd1    $0e
43ee: 9d                           .dd1    $9d
43ef: 2d                           .dd1    $2d
43f0: 0e                           .dd1    $0e
43f1: a4 d4 a5 cb                  .str    ↑“$T%K”
43f5: 9d                           .dd1    $9d
43f6: 25                           .dd1    $25
43f7: 0c                           .dd1    $0c
43f8: e8                           .dd1    $e8
43f9: 8a                           .dd1    $8a
43fa: 99                           .dd1    $99
43fb: 2d                           .dd1    $2d
43fc: 0e                           .dd1    $0e
43fd: 28                           .dd1    $28
43fe: a0                           .dd1    $a0
43ff: 00                           .dd1    $00
4400: a5                           .dd1    $a5
4401: d0                           .dd1    $d0
4402: 0a                           .dd1    $0a
4403: 85                           .dd1    $85
4404: d2                           .dd1    $d2
4405: a5                           .dd1    $a5
4406: d1                           .dd1    $d1
4407: 2a                           .dd1    $2a
4408: 85                           .dd1    $85
4409: d3                           .dd1    $d3
440a: a9                           .dd1    $a9
440b: d9                           .dd1    $d9
440c: 18                           .dd1    $18
440d: 65                           .dd1    $65
440e: d2                           .dd1    $d2
440f: 85                           .dd1    $85
4410: d2                           .dd1    $d2
4411: a9                           .dd1    $a9
4412: 53                           .dd1    $53
4413: 65                           .dd1    $65
4414: d3                           .dd1    $d3
4415: 85                           .dd1    $85
4416: d3                           .dd1    $d3
4417: b1                           .dd1    $b1
4418: d2                           .dd1    $d2
4419: 85                           .dd1    $85
441a: d0                           .dd1    $d0
441b: c8                           .dd1    $c8
441c: 11                           .dd1    $11
441d: d2                           .dd1    $d2
441e: f0                           .dd1    $f0
441f: 07                           .dd1    $07
4420: b1                           .dd1    $b1
4421: d2                           .dd1    $d2
4422: 85                           .dd1    $85
4423: d1                           .dd1    $d1
4424: 4c 22 43 60                  .str    “L"C`”
4428: a9                           .dd1    $a9
4429: 07                           .dd1    $07
442a: 9d                           .dd1    $9d
442b: d9                           .dd1    $d9
442c: 0c                           .dd1    $0c
442d: a9                           .dd1    $a9
442e: 10                           .dd1    $10
442f: 9d                           .dd1    $9d
4430: 79                           .dd1    $79
4431: 0d                           .dd1    $0d
4432: a9                           .dd1    $a9
4433: a0                           .dd1    $a0
4434: 9d                           .dd1    $9d
4435: a1                           .dd1    $a1
4436: 0d                           .dd1    $0d
4437: a9                           .dd1    $a9
4438: ff                           .dd1    $ff
4439: 9d                           .dd1    $9d
443a: c5                           .dd1    $c5
443b: 0c                           .dd1    $0c
443c: a9                           .dd1    $a9
443d: 00                           .dd1    $00
443e: 9d                           .dd1    $9d
443f: 6f                           .dd1    $6f
4440: 0d                           .dd1    $0d
4441: 9d                           .dd1    $9d
4442: cf                           .dd1    $cf
4443: 0c                           .dd1    $0c
4444: 9d                           .dd1    $9d
4445: 2d                           .dd1    $2d
4446: 0e                           .dd1    $0e
4447: 9d                           .dd1    $9d
4448: 83                           .dd1    $83
4449: 0d                           .dd1    $0d
444a: 9d                           .dd1    $9d
444b: 57                           .dd1    $57
444c: 0c                           .dd1    $0c
444d: 9d                           .dd1    $9d
444e: 61                           .dd1    $61
444f: 0c                           .dd1    $0c
4450: 9d                           .dd1    $9d
4451: 6b                           .dd1    $6b
4452: 0c                           .dd1    $0c
4453: 9d                           .dd1    $9d
4454: ab                           .dd1    $ab
4455: 0d                           .dd1    $0d
4456: 9d                           .dd1    $9d
4457: dd                           .dd1    $dd
4458: 0d                           .dd1    $0d
4459: 9d                           .dd1    $9d
445a: b5                           .dd1    $b5
445b: 0d                           .dd1    $0d
445c: 9d                           .dd1    $9d
445d: bf                           .dd1    $bf
445e: 0d                           .dd1    $0d
445f: 9d                           .dd1    $9d
4460: c9                           .dd1    $c9
4461: 0d                           .dd1    $0d
4462: 9d                           .dd1    $9d
4463: d3                           .dd1    $d3
4464: 0d                           .dd1    $0d
4465: 9d                           .dd1    $9d
4466: 75                           .dd1    $75
4467: 0c                           .dd1    $0c
4468: 9d                           .dd1    $9d
4469: 7f                           .dd1    $7f
446a: 0c                           .dd1    $0c
446b: 9d                           .dd1    $9d
446c: 89                           .dd1    $89
446d: 0c                           .dd1    $0c
446e: 9d                           .dd1    $9d
446f: 93                           .dd1    $93
4470: 0c                           .dd1    $0c
4471: 9d                           .dd1    $9d
4472: e7                           .dd1    $e7
4473: 0d                           .dd1    $0d
4474: 9d                           .dd1    $9d
4475: f1                           .dd1    $f1
4476: 0d                           .dd1    $0d
4477: 9d                           .dd1    $9d
4478: 47                           .dd1    $47
4479: 0d                           .dd1    $0d
447a: 9d                           .dd1    $9d
447b: 51                           .dd1    $51
447c: 0d                           .dd1    $0d
447d: 9d                           .dd1    $9d
447e: 5b                           .dd1    $5b
447f: 0d                           .dd1    $0d
4480: 9d                           .dd1    $9d
4481: 19                           .dd1    $19
4482: 0e                           .dd1    $0e
4483: 9d                           .dd1    $9d
4484: 23                           .dd1    $23
4485: 0e                           .dd1    $0e
4486: 9d                           .dd1    $9d
4487: 97                           .dd1    $97
4488: 0d                           .dd1    $0d
4489: 9d                           .dd1    $9d
448a: 8d                           .dd1    $8d
448b: 0d                           .dd1    $0d
448c: 9d                           .dd1    $9d
448d: 33                           .dd1    $33
448e: 0d                           .dd1    $0d
448f: 9d                           .dd1    $9d
4490: 65                           .dd1    $65
4491: 0d                           .dd1    $0d
4492: 9d                           .dd1    $9d
4493: 0b                           .dd1    $0b
4494: 0d                           .dd1    $0d
4495: 9d                           .dd1    $9d
4496: 29                           .dd1    $29
4497: 0d                           .dd1    $0d
4498: 9d                           .dd1    $9d
4499: bb                           .dd1    $bb
449a: 0c                           .dd1    $0c
449b: a9                           .dd1    $a9
449c: 10                           .dd1    $10
449d: 9d                           .dd1    $9d
449e: e3                           .dd1    $e3
449f: 0c                           .dd1    $0c
44a0: 9d                           .dd1    $9d
44a1: f7                           .dd1    $f7
44a2: 0c                           .dd1    $0c
44a3: a9                           .dd1    $a9
44a4: 50                           .dd1    $50
44a5: 9d                           .dd1    $9d
44a6: ed                           .dd1    $ed
44a7: 0c                           .dd1    $0c
44a8: 9d                           .dd1    $9d
44a9: 01                           .dd1    $01
44aa: 0d                           .dd1    $0d
44ab: 60                           .dd1    $60
44ac: 78           L44AC           .dd1    $78
44ad: 41           L44AD           .dd1    $41
44ae: 7d                           .dd1    $7d
44af: 41                           .dd1    $41
44b0: 8a                           .dd1    $8a
44b1: 41                           .dd1    $41
44b2: 9a                           .dd1    $9a
44b3: 41                           .dd1    $41
44b4: a5                           .dd1    $a5
44b5: 41                           .dd1    $41
44b6: be                           .dd1    $be
44b7: 41                           .dd1    $41
44b8: e0                           .dd1    $e0
44b9: 41                           .dd1    $41
44ba: 05                           .dd1    $05
44bb: 42                           .dd1    $42
44bc: eb                           .dd1    $eb
44bd: 42                           .dd1    $42
44be: 88                           .dd1    $88
44bf: 42 23 42 5a+                 .str    “B#BZB&D”
44c6: a4                           .dd1    $a4
44c7: 42 26 44 26+                 .str    “B&D&D&D&D&D&D&D”

44d6: bd 2d 0e     L44D6           lda     $0e2d,x
44d9: f0 02                        beq     L44DD
44db: a9 ff                        lda     #$ff
44dd: 85 df        L44DD           sta     $df
44df: bd b1 0c                     lda     $0cb1,x
44e2: f0 07                        beq     L44EB
44e4: bc 25 0c                     ldy     $0c25,x
44e7: c8                           iny
44e8: d0 04                        bne     L44EE
44ea: 98                           tya
44eb: 4c 0a 46     L44EB           jmp     L460A

44ee: 29 03        L44EE           and     #$03
44f0: 8d 42 0e                     sta     $0e42
44f3: 29 01                        and     #$01
44f5: a8                           tay
44f6: bd b1 0c                     lda     $0cb1,x
44f9: 99 40 0e                     sta     $0e40,y
44fc: bd 2f 0c                     lda     $0c2f,x
44ff: 85 cc                        sta     $cc
4501: bd 39 0c                     lda     $0c39,x
4504: 85 cd                        sta     $cd
4506: bd 57 0c                     lda     $0c57,x
4509: 38                           sec
450a: fd 6f 0d                     sbc     $0d6f,x
450d: 9d 57 0c                     sta     $0c57,x
4510: bd 61 0c                     lda     $0c61,x
4513: fd 79 0d                     sbc     $0d79,x
4516: 9d 61 0c                     sta     $0c61,x
4519: b0 08                        bcs     L4523
451b: de 6b 0c                     dec     $0c6b,x
451e: 10 03                        bpl     L4523
4520: 4c 4d 45                     jmp     L454D

4523: bd 89 0c     L4523           lda     $0c89,x
4526: 30 1a                        bmi     L4542
4528: bd 75 0c                     lda     $0c75,x
452b: 38                           sec
452c: fd 6f 0d                     sbc     $0d6f,x
452f: 9d 75 0c                     sta     $0c75,x
4532: bd 7f 0c                     lda     $0c7f,x
4535: fd 79 0d                     sbc     $0d79,x
4538: 9d 7f 0c                     sta     $0c7f,x
453b: b0 0d                        bcs     L454A
453d: de 89 0c                     dec     $0c89,x
4540: 10 08                        bpl     L454A
4542: ad 42 0e     L4542           lda     $0e42
4545: f0 03                        beq     L454A
4547: 4c 24 49                     jmp     L4924

454a: 4c 78 47     L454A           jmp     L4778

454d: bd 2f 0c     L454D           lda     $0c2f,x
4550: 18                           clc
4551: 69 02                        adc     #$02
4553: 9d 2f 0c                     sta     $0c2f,x
4556: 90 03                        bcc     L455B
4558: fe 39 0c                     inc     $0c39,x
455b: a0 00        L455B           ldy     #$00
455d: b1 cc                        lda     ($cc),y
455f: 10 1f                        bpl     L4580
4561: 20 60 4b                     jsr     L4B60
4564: 90 0c                        bcc     L4572
4566: bd 39 0c                     lda     $0c39,x
4569: 85 cd                        sta     $cd
456b: bd 2f 0c                     lda     $0c2f,x
456e: 85 cc                        sta     $cc
4570: b0 db                        bcs     L454D

4572: ad 42 0e     L4572           lda     $0e42
4575: 29 01                        and     #$01
4577: a8                           tay
4578: a9 00                        lda     #$00
457a: 99 40 0e                     sta     $0e40,y
457d: 4c 41 49                     jmp     L4941

4580: ac 42 0e     L4580           ldy     $0e42
4583: f0 04                        beq     L4589
4585: c9 00                        cmp     #$00
4587: f0 04                        beq     L458D
4589: 18           L4589           clc
458a: 7d 83 0d                     adc     $0d83,x
458d: ac 42 0e     L458D           ldy     $0e42
4590: f0 04                        beq     L4596
4592: c0 01                        cpy     #$01
4594: f0 1e                        beq     L45B4
4596: 48           L4596           pha
4597: 38                           sec
4598: fd 43 0c                     sbc     $0c43,x
459b: 9d b5 0d                     sta     $0db5,x
459e: 0a                           asl     A
459f: a9 ff                        lda     #$ff
45a1: b0 02                        bcs     L45A5
45a3: a9 00                        lda     #$00
45a5: 9d bf 0d     L45A5           sta     $0dbf,x
45a8: 68                           pla
45a9: 9d 43 0c                     sta     $0c43,x
45ac: a9 00                        lda     #$00
45ae: 9d 4d 0c                     sta     $0c4d,x
45b1: 4c d5 45                     jmp     L45D5

45b4: 0a           L45B4           asl     A
45b5: a8                           tay
45b6: 38                           sec
45b7: bd 43 0c                     lda     $0c43,x
45ba: f9 de 50                     sbc     $50de,y
45bd: 9d b5 0d                     sta     $0db5,x
45c0: bd 4d 0c                     lda     $0c4d,x
45c3: f9 df 50                     sbc     $50df,y
45c6: 9d bf 0d                     sta     $0dbf,x
45c9: b9 de 50                     lda     $50de,y
45cc: 9d 43 0c                     sta     $0c43,x
45cf: b9 df 50                     lda     $50df,y
45d2: 9d 4d 0c                     sta     $0c4d,x
45d5: a0 01        L45D5           ldy     #$01
45d7: a9 00                        lda     #$00
45d9: 85 d9                        sta     $d9
45db: b1 cc                        lda     ($cc),y
45dd: f0 03                        beq     L45E2
45df: 4c 2b 46                     jmp     L462B

45e2: bd c9 0d     L45E2           lda     $0dc9,x
45e5: f0 23                        beq     L460A
45e7: 48                           pha
45e8: 20 ea 40                     jsr     L40EA
45eb: b1 dd                        lda     ($dd),y
45ed: 9d c9 0d                     sta     $0dc9,x
45f0: a5 dc                        lda     $dc
45f2: 91 dd                        sta     ($dd),y
45f4: 68                           pla
45f5: 85 dc                        sta     $dc
45f7: c8                           iny
45f8: b1 dd                        lda     ($dd),y
45fa: 9d 2f 0c                     sta     $0c2f,x
45fd: 85 cc                        sta     $cc
45ff: c8                           iny
4600: b1 dd                        lda     ($dd),y
4602: 9d 39 0c                     sta     $0c39,x
4605: 85 cd                        sta     $cd
4607: 4c 4d 45                     jmp     L454D

460a: 9d b1 0c     L460A           sta     $0cb1,x
460d: 9d d9 0c                     sta     $0cd9,x
4610: 9d 93 0c                     sta     $0c93,x
4613: 9d e7 0d                     sta     $0de7,x
4616: 9d f1 0d                     sta     $0df1,x
4619: 8d 48 0e                     sta     $0e48
461c: 20 0c 41                     jsr     L410C
461f: bd 2d 0e                     lda     $0e2d,x
4622: ae 4b 0e                     ldx     $0e4b
4625: 9d 2d 0e                     sta     $0e2d,x
4628: 4c 24 49                     jmp     L4924

462b: 48           L462B           pha
462c: ad 42 0e                     lda     $0e42
462f: d0 03                        bne     L4634
4631: 4c d6 46                     jmp     L46D6

4634: 68           L4634           pla
4635: 85 d9                        sta     $d9
4637: 29 0f                        and     #$0f
4639: 0a                           asl     A
463a: a8                           tay
463b: b9 a2 51                     lda     $51a2,y
463e: 18                           clc
463f: 7d 61 0c                     adc     $0c61,x
4642: 9d 61 0c                     sta     $0c61,x
4645: b9 a3 51                     lda     $51a3,y
4648: 7d 6b 0c                     adc     $0c6b,x
464b: 9d 6b 0c                     sta     $0c6b,x
464e: a5 d9                        lda     $d9
4650: 29 40                        and     #$40
4652: f0 17                        beq     L466B
4654: b9 a3 51                     lda     $51a3,y
4657: 4a                           lsr     A
4658: 48                           pha
4659: b9 a2 51                     lda     $51a2,y
465c: 6a                           ror     A
465d: 18                           clc
465e: 7d 61 0c                     adc     $0c61,x
4661: 9d 61 0c                     sta     $0c61,x
4664: 68                           pla
4665: 7d 6b 0c                     adc     $0c6b,x
4668: 9d 6b 0c                     sta     $0c6b,x
466b: a9 7f        L466B           lda     #$7f
466d: 9d 89 0c                     sta     $0c89,x
4670: a5 d9                        lda     $d9
4672: 30 3d                        bmi     L46B1
4674: a9 00                        lda     #$00
4676: 85 d8                        sta     $d8
4678: bd 79 0d                     lda     $0d79,x
467b: 85 d7                        sta     $d7
467d: bd 6f 0d                     lda     $0d6f,x
4680: 0a                           asl     A
4681: 26 d7                        rol     $d7
4683: 26 d8                        rol     $d8
4685: 85 d6                        sta     $d6
4687: bd 57 0c                     lda     $0c57,x
468a: 38                           sec
468b: e5 d6                        sbc     $d6
468d: 9d 75 0c                     sta     $0c75,x
4690: bd 61 0c                     lda     $0c61,x
4693: e5 d7                        sbc     $d7
4695: 9d 7f 0c                     sta     $0c7f,x
4698: bd 6b 0c                     lda     $0c6b,x
469b: e5 d8                        sbc     $d8
469d: 9d 89 0c                     sta     $0c89,x
46a0: a5 d9                        lda     $d9
46a2: 29 30                        and     #$30
46a4: c9 10                        cmp     #$10
46a6: d0 09                        bne     L46B1
46a8: 5e 89 0c                     lsr     $0c89,x
46ab: 7e 7f 0c                     ror     $0c7f,x
46ae: 7e 75 0c                     ror     $0c75,x
46b1: bd 93 0c     L46B1           lda     $0c93,x
46b4: 10 0d                        bpl     L46C3
46b6: bd ab 0d                     lda     $0dab,x
46b9: d0 48                        bne     L4703
46bb: 9d b5 0d                     sta     $0db5,x
46be: 9d bf 0d                     sta     $0dbf,x
46c1: f0 40                        beq     L4703

46c3: a9 00        L46C3           lda     #$00
46c5: 9d b5 0d                     sta     $0db5,x
46c8: 9d bf 0d                     sta     $0dbf,x
46cb: a5 d9                        lda     $d9
46cd: 29 38                        and     #$38
46cf: 0a                           asl     A
46d0: 9d bb 0c                     sta     $0cbb,x
46d3: 4c 03 47                     jmp     L4703

46d6: 9d bb 0c     L46D6           sta     $0cbb,x
46d9: 9d b5 0d                     sta     $0db5,x
46dc: 9d bf 0d                     sta     $0dbf,x
46df: 68                           pla
46e0: 29 7f                        and     #$7f
46e2: 4a                           lsr     A
46e3: 66 d9                        ror     $d9
46e5: 4a                           lsr     A
46e6: 66 d9                        ror     $d9
46e8: 4a                           lsr     A
46e9: 66 d9                        ror     $d9
46eb: 48                           pha
46ec: 18                           clc
46ed: a5 d9                        lda     $d9
46ef: 7d 61 0c                     adc     $0c61,x
46f2: 9d 61 0c                     sta     $0c61,x
46f5: 68                           pla
46f6: 7d 6b 0c                     adc     $0c6b,x
46f9: 9d 6b 0c                     sta     $0c6b,x
46fc: b1 cc                        lda     ($cc),y
46fe: 85 d9                        sta     $d9
4700: 9d 93 0c                     sta     $0c93,x
4703: bd e7 0d     L4703           lda     $0de7,x
4706: 1d f1 0d                     ora     $0df1,x
4709: d0 0d                        bne     L4718
470b: bc 25 0c                     ldy     $0c25,x
470e: c0 fe                        cpy     #$fe
4710: d0 09                        bne     L471B
4712: fe 25 0c                     inc     $0c25,x
4715: 4c 0a 46                     jmp     L460A

4718: 20 4f 49     L4718           jsr     L494F
471b: bd 93 0c     L471B           lda     $0c93,x
471e: 48                           pha
471f: a5 d9                        lda     $d9
4721: 9d 93 0c                     sta     $0c93,x
4724: 68                           pla
4725: 30 51                        bmi     L4778
4727: a9 00                        lda     #$00
4729: a8                           tay
472a: 9d 47 0d                     sta     $0d47,x
472d: 9d 51 0d                     sta     $0d51,x
4730: 9d 5b 0d                     sta     $0d5b,x
4733: 9d 65 0d                     sta     $0d65,x
4736: bd f7 0c                     lda     $0cf7,x
4739: 85 cc                        sta     $cc
473b: bd 01 0d                     lda     $0d01,x
473e: 85 cd                        sta     $cd
4740: b1 cc                        lda     ($cc),y
4742: 9d 3d 0d                     sta     $0d3d,x
4745: c8                           iny
4746: 11 cc                        ora     ($cc),y
4748: c8                           iny
4749: 11 cc                        ora     ($cc),y
474b: f0 04                        beq     L4751
474d: fe 3d 0d                     inc     $0d3d,x
4750: 98                           tya
4751: 9d 33 0d     L4751           sta     $0d33,x
4754: a9 00                        lda     #$00
4756: a8                           tay
4757: 9d 1f 0d                     sta     $0d1f,x
475a: 9d 29 0d                     sta     $0d29,x
475d: bd e3 0c                     lda     $0ce3,x
4760: 85 cc                        sta     $cc
4762: bd ed 0c                     lda     $0ced,x
4765: 85 cd                        sta     $cd
4767: b1 cc                        lda     ($cc),y
4769: 9d 15 0d                     sta     $0d15,x
476c: c8                           iny
476d: 11 cc                        ora     ($cc),y
476f: f0 04                        beq     L4775
4771: fe 15 0d                     inc     $0d15,x
4774: 98                           tya
4775: 9d 0b 0d     L4775           sta     $0d0b,x
4778: ac 42 0e     L4778           ldy     $0e42
477b: f0 0b                        beq     L4788
477d: bd 43 0c                     lda     $0c43,x
4780: 1d 4d 0c                     ora     $0c4d,x
4783: d0 03                        bne     L4788
4785: 4c 24 49                     jmp     L4924

4788: a5 ca        L4788           lda     $ca
478a: 29 06                        and     #$06
478c: d0 0a                        bne     L4798
478e: bd bf 0d                     lda     $0dbf,x
4791: 0a                           asl     A
4792: 7e bf 0d                     ror     $0dbf,x
4795: 7e b5 0d                     ror     $0db5,x
4798: bd f7 0c     L4798           lda     $0cf7,x
479b: 85 cc                        sta     $cc
479d: bd 01 0d                     lda     $0d01,x
47a0: 85 cd                        sta     $cd
47a2: bc 33 0d                     ldy     $0d33,x
47a5: d0 05                        bne     L47AC
47a7: 98                           tya
47a8: 18                           clc
47a9: 4c 4b 48                     jmp     L484B

47ac: de 3d 0d     L47AC           dec     $0d3d,x
47af: d0 56                        bne     L4807
47b1: c8           L47B1           iny
47b2: b1 cc                        lda     ($cc),y
47b4: 9d 3d 0d                     sta     $0d3d,x
47b7: c8                           iny
47b8: c9 ff                        cmp     #$ff
47ba: d0 26                        bne     L47E2
47bc: bd 65 0d                     lda     $0d65,x
47bf: f0 08                        beq     L47C9
47c1: de 65 0d                     dec     $0d65,x
47c4: d0 08                        bne     L47CE
47c6: c8                           iny
47c7: d0 e8                        bne     L47B1
47c9: b1 cc        L47C9           lda     ($cc),y
47cb: 9d 65 0d                     sta     $0d65,x
47ce: c8           L47CE           iny
47cf: 38                           sec
47d0: a5 cc                        lda     $cc
47d2: f1 cc                        sbc     ($cc),y
47d4: 85 cc                        sta     $cc
47d6: 9d f7 0c                     sta     $0cf7,x
47d9: b0 d6                        bcs     L47B1
47db: c6 cd                        dec     $cd
47dd: de 01 0d                     dec     $0d01,x
47e0: 90 cf                        bcc     L47B1

47e2: 11 cc        L47E2           ora     ($cc),y
47e4: c8                           iny
47e5: c0 f9                        cpy     #$f9
47e7: 11 cc                        ora     ($cc),y
47e9: d0 07                        bne     L47F2
47eb: 9d 33 0d                     sta     $0d33,x
47ee: a8                           tay
47ef: 18                           clc
47f0: f0 59                        beq     L484B
47f2: 98           L47F2           tya
47f3: 90 0f                        bcc     L4804
47f5: e9 02                        sbc     #$02
47f7: 7d f7 0c                     adc     $0cf7,x
47fa: 9d f7 0c                     sta     $0cf7,x
47fd: a9 01                        lda     #$01
47ff: 90 03                        bcc     L4804
4801: fe 01 0d                     inc     $0d01,x
4804: 9d 33 0d     L4804           sta     $0d33,x
4807: a9 00        L4807           lda     #$00
4809: 85 da                        sta     $da
480b: b1 cc                        lda     ($cc),y
480d: 10 02                        bpl     L4811
480f: c6 da                        dec     $da
4811: 85 d9        L4811           sta     $d9
4813: 88                           dey
4814: b1 cc                        lda     ($cc),y
4816: 0a                           asl     A
4817: 26 d9                        rol     $d9
4819: 26 da                        rol     $da
481b: 0a                           asl     A
481c: 26 d9                        rol     $d9
481e: 26 da                        rol     $da
4820: 0a                           asl     A
4821: 26 d9                        rol     $d9
4823: 26 da                        rol     $da
4825: 18                           clc
4826: 7d 47 0d                     adc     $0d47,x
4829: 9d 47 0d                     sta     $0d47,x
482c: a5 d9                        lda     $d9
482e: 7d 51 0d                     adc     $0d51,x
4831: 9d 51 0d                     sta     $0d51,x
4834: 85 d9                        sta     $d9
4836: a5 da                        lda     $da
4838: 7d 5b 0d                     adc     $0d5b,x
483b: 9d 5b 0d                     sta     $0d5b,x
483e: a8                           tay
483f: ad 42 0e                     lda     $0e42
4842: c9 02                        cmp     #$02
4844: d0 02                        bne     L4848
4846: c6 d9                        dec     $d9
4848: a5 d9        L4848           lda     $d9
484a: 18                           clc
484b: 7d 43 0c     L484B           adc     $0c43,x
484e: 85 d9                        sta     $d9
4850: 98                           tya
4851: 7d 4d 0c                     adc     $0c4d,x
4854: a8                           tay
4855: 18                           clc
4856: a5 d9                        lda     $d9
4858: 7d b5 0d                     adc     $0db5,x
485b: 85 d9                        sta     $d9
485d: 98                           tya
485e: 7d bf 0d                     adc     $0dbf,x
4861: 8d 4a 0e                     sta     $0e4a
4864: ad 42 0e                     lda     $0e42
4867: 29 01                        and     #$01
4869: a8                           tay
486a: a5 d9                        lda     $d9
486c: 99 48 0e                     sta     $0e48,y
486f: bd e3 0c                     lda     $0ce3,x
4872: 85 cc                        sta     $cc
4874: bd ed 0c                     lda     $0ced,x
4877: 85 cd                        sta     $cd
4879: bc 0b 0d                     ldy     $0d0b,x
487c: d0 06                        bne     L4884
487e: bd d9 0c     L487E           lda     $0cd9,x
4881: 4c 1e 49                     jmp     L491E

4884: de 15 0d     L4884           dec     $0d15,x
4887: d0 52                        bne     L48DB
4889: c8           L4889           iny
488a: b1 cc                        lda     ($cc),y
488c: 9d 15 0d                     sta     $0d15,x
488f: c8                           iny
4890: c9 ff                        cmp     #$ff
4892: d0 26                        bne     L48BA
4894: bd 29 0d                     lda     $0d29,x
4897: f0 08                        beq     L48A1
4899: de 29 0d                     dec     $0d29,x
489c: d0 08                        bne     L48A6
489e: c8                           iny
489f: d0 e8                        bne     L4889
48a1: b1 cc        L48A1           lda     ($cc),y
48a3: 9d 29 0d                     sta     $0d29,x
48a6: c8           L48A6           iny
48a7: 38                           sec
48a8: a5 cc                        lda     $cc
48aa: f1 cc                        sbc     ($cc),y
48ac: 85 cc                        sta     $cc
48ae: 9d e3 0c                     sta     $0ce3,x
48b1: b0 d6                        bcs     L4889
48b3: c6 cd                        dec     $cd
48b5: de ed 0c                     dec     $0ced,x
48b8: 90 cf                        bcc     L4889

48ba: c0 f9        L48BA           cpy     #$f9
48bc: 11 cc                        ora     ($cc),y
48be: d0 06                        bne     L48C6
48c0: 9d 0b 0d                     sta     $0d0b,x
48c3: 4c 7e 48                     jmp     L487E

48c6: 98           L48C6           tya
48c7: 90 0f                        bcc     L48D8
48c9: e9 02                        sbc     #$02
48cb: 7d e3 0c                     adc     $0ce3,x
48ce: 9d e3 0c                     sta     $0ce3,x
48d1: a9 01                        lda     #$01
48d3: 90 03                        bcc     L48D8
48d5: fe ed 0c                     inc     $0ced,x
48d8: 9d 0b 0d     L48D8           sta     $0d0b,x
48db: b1 cc        L48DB           lda     ($cc),y
48dd: 18                           clc
48de: 7d 1f 0d                     adc     $0d1f,x
48e1: 50 06                        bvc     L48E9
48e3: a9 80                        lda     #$80
48e5: b0 02                        bcs     L48E9
48e7: a9 7f                        lda     #$7f
48e9: 9d 1f 0d     L48E9           sta     $0d1f,x
48ec: bc bb 0c                     ldy     $0cbb,x
48ef: 18                           clc
48f0: 79 d2 51                     adc     $51d2,y
48f3: 50 06                        bvc     L48FB
48f5: a9 80                        lda     #$80
48f7: b0 02                        bcs     L48FB
48f9: a9 7f                        lda     #$7f
48fb: 48           L48FB           pha
48fc: 98                           tya
48fd: 29 0f                        and     #$0f
48ff: c9 0f                        cmp     #$0f
4901: f0 03                        beq     L4906
4903: fe bb 0c                     inc     $0cbb,x
4906: 68           L4906           pla
4907: 4a                           lsr     A
4908: 4a                           lsr     A
4909: 4a                           lsr     A
490a: c9 10                        cmp     #$10
490c: 90 02                        bcc     L4910
490e: 09 f0                        ora     #$f0
4910: 18           L4910           clc
4911: 7d d9 0c                     adc     $0cd9,x
4914: 10 02                        bpl     L4918
4916: a9 00                        lda     #$00
4918: c9 10        L4918           cmp     #$10
491a: 90 02                        bcc     L491E
491c: a9 0f                        lda     #$0f
491e: 1d a1 0d     L491E           ora     $0da1,x
4921: 4c 26 49                     jmp     L4926

4924: a9 00        L4924           lda     #$00
4926: 48           L4926           pha
4927: ad 42 0e                     lda     $0e42
492a: 29 01                        and     #$01
492c: a8                           tay
492d: 68                           pla
492e: 99 46 0e                     sta     $0e46,y
4931: e0 0a                        cpx     #$0a
4933: b0 0c                        bcs     L4941
4935: bd cf 0c                     lda     $0ccf,x
4938: 99 4d 0e                     sta     $0e4d,y
493b: bd c5 0c                     lda     $0cc5,x
493e: 99 51 0e                     sta     $0e51,y
4941: bd 2d 0e     L4941           lda     $0e2d,x
4944: f0 08                        beq     L494E
4946: 8e 4b 0e                     stx     $0e4b
4949: aa                           tax
494a: ca                           dex
494b: 4c d6 44                     jmp     L44D6

494e: 60           L494E           rts

494f: bd fb 0d     L494F           lda     $0dfb,x
4952: 85 d6                        sta     $d6
4954: bd 05 0e                     lda     $0e05,x
4957: 85 d7                        sta     $d7
4959: a5 d9                        lda     $d9
495b: 48                           pha
495c: 29 0f                        and     #$0f
495e: a8                           tay
495f: b9 c2 51                     lda     $51c2,y
4962: 85 d9                        sta     $d9
4964: c9 ff                        cmp     #$ff
4966: d0 12                        bne     L497A
4968: bd f1 0d                     lda     $0df1,x
496b: d0 05                        bne     L4972
496d: 9d e7 0d                     sta     $0de7,x
4970: f0 03                        beq     L4975

4972: de f1 0d     L4972           dec     $0df1,x
4975: a5 d7        L4975           lda     $d7
4977: 4c da 49                     jmp     L49DA

497a: bd e7 0d     L497A           lda     $0de7,x
497d: 38                           sec
497e: e5 d9                        sbc     $d9
4980: 9d e7 0d                     sta     $0de7,x
4983: b0 0d                        bcs     L4992
4985: de f1 0d                     dec     $0df1,x
4988: 10 08                        bpl     L4992
498a: a9 00                        lda     #$00
498c: 9d e7 0d                     sta     $0de7,x
498f: 9d f1 0d                     sta     $0df1,x
4992: a0 07        L4992           ldy     #$07
4994: a5 d7                        lda     $d7
4996: c9 80        L4996           cmp     #$80
4998: 6a                           ror     A
4999: 66 d6                        ror     $d6
499b: 88                           dey
499c: 30 04                        bmi     L49A2
499e: 06 d9                        asl     $d9
49a0: 90 f4                        bcc     L4996
49a2: a0 00        L49A2           ldy     #$00
49a4: 84 d9                        sty     $d9
49a6: 85 d7                        sta     $d7
49a8: c9 80                        cmp     #$80
49aa: 90 13                        bcc     L49BF
49ac: 85 d9                        sta     $d9
49ae: 49 ff                        eor     #$ff
49b0: 85 d7                        sta     $d7
49b2: a5 d6                        lda     $d6
49b4: 49 ff                        eor     #$ff
49b6: 18                           clc
49b7: 69 01                        adc     #$01
49b9: 85 d6                        sta     $d6
49bb: 90 02                        bcc     L49BF
49bd: e6 d7                        inc     $d7
49bf: bd 0f 0e     L49BF           lda     $0e0f,x
49c2: 18                           clc
49c3: 65 d6                        adc     $d6
49c5: 9d 0f 0e                     sta     $0e0f,x
49c8: 90 02                        bcc     L49CC
49ca: e6 d7                        inc     $d7
49cc: a5 d7        L49CC           lda     $d7
49ce: a8                           tay
49cf: f0 0e                        beq     L49DF
49d1: a4 d9                        ldy     $d9
49d3: 10 05                        bpl     L49DA
49d5: 49 ff                        eor     #$ff
49d7: 18                           clc
49d8: 69 01                        adc     #$01
49da: 20 ca 4c     L49DA           jsr     L4CCA
49dd: a0 ff                        ldy     #$ff
49df: 68           L49DF           pla
49e0: 85 d9                        sta     $d9
49e2: 60                           rts

49e3: 98           L49E3           tya
49e4: 48                           pha
49e5: c8                           iny
49e6: a9 00                        lda     #$00
49e8: 8d 43 0e                     sta     $0e43
49eb: 8d 44 0e                     sta     $0e44
49ee: 8d 40 0e                     sta     $0e40
49f1: 8d 41 0e                     sta     $0e41
49f4: 8d 47 0e                     sta     $0e47
49f7: 8d 46 0e                     sta     $0e46
49fa: 8d 4d 0e                     sta     $0e4d
49fd: 8d 4e 0e                     sta     $0e4e
4a00: 8d 4f 0e                     sta     $0e4f
4a03: a9 ff                        lda     #$ff
4a05: 8d 51 0e                     sta     $0e51
4a08: 8d 52 0e                     sta     $0e52
4a0b: 8d 53 0e                     sta     $0e53
4a0e: be 2d 0e                     ldx     $0e2d,y
4a11: f0 49                        beq     L4A5C
4a13: ca                           dex
4a14: 8c 4b 0e                     sty     $0e4b
4a17: a9 00                        lda     #$00
4a19: 20 d6 44                     jsr     L44D6
4a1c: ad 40 0e                     lda     $0e40
4a1f: 8d 43 0e                     sta     $0e43
4a22: c5 db                        cmp     $db
4a24: a9 00                        lda     #$00
4a26: 90 0f                        bcc     L4A37
4a28: ad 4d 0e                     lda     $0e4d
4a2b: 8d 4f 0e                     sta     $0e4f
4a2e: ad 51 0e                     lda     $0e51
4a31: 8d 53 0e                     sta     $0e53
4a34: ad 46 0e                     lda     $0e46
4a37: 8d 44 0e     L4A37           sta     $0e44
4a3a: ad 48 0e                     lda     $0e48
4a3d: 8d 45 0e                     sta     $0e45
4a40: a9 00                        lda     #$00
4a42: 8d 40 0e                     sta     $0e40
4a45: 8d 41 0e                     sta     $0e41
4a48: 8d 47 0e                     sta     $0e47
4a4b: 8d 46 0e                     sta     $0e46
4a4e: 8d 4d 0e                     sta     $0e4d
4a51: 8d 4e 0e                     sta     $0e4e
4a54: a9 ff                        lda     #$ff
4a56: 8d 51 0e                     sta     $0e51
4a59: 8d 52 0e                     sta     $0e52
4a5c: 68           L4A5C           pla
4a5d: a8                           tay
4a5e: be 2d 0e                     ldx     $0e2d,y
4a61: f0 09                        beq     L4A6C
4a63: ca                           dex
4a64: 8c 4b 0e                     sty     $0e4b
4a67: a9 00                        lda     #$00
4a69: 20 d6 44                     jsr     L44D6
4a6c: ad 40 0e     L4A6C           lda     $0e40
4a6f: cd 41 0e                     cmp     $0e41
4a72: b0 03                        bcs     L4A77
4a74: ad 41 0e                     lda     $0e41
4a77: c5 db        L4A77           cmp     $db
4a79: b0 16                        bcs     L4A91
4a7b: a9 00                        lda     #$00
4a7d: 8d 46 0e                     sta     $0e46
4a80: 8d 47 0e                     sta     $0e47
4a83: 8d 4d 0e                     sta     $0e4d
4a86: 8d 4e 0e                     sta     $0e4e
4a89: a9 ff                        lda     #$ff
4a8b: 8d 51 0e                     sta     $0e51
4a8e: 8d 52 0e                     sta     $0e52
4a91: ad 40 0e     L4A91           lda     $0e40
4a94: cd 43 0e                     cmp     $0e43
4a97: 90 03                        bcc     L4A9C
4a99: 8d 43 0e                     sta     $0e43
4a9c: ad 41 0e     L4A9C           lda     $0e41
4a9f: cd 43 0e                     cmp     $0e43
4aa2: 90 15                        bcc     L4AB9
4aa4: a9 00                        lda     #$00
4aa6: 8d 46 0e                     sta     $0e46
4aa9: ad 52 0e                     lda     $0e52
4aac: 2d 54 0e                     and     $0e54
4aaf: 8d 54 0e                     sta     $0e54
4ab2: ad 4e 0e                     lda     $0e4e
4ab5: 0d 50 0e                     ora     $0e50
4ab8: 60                           rts

4ab9: ad 45 0e     L4AB9           lda     $0e45
4abc: 8d 4a 0e                     sta     $0e4a
4abf: ad 48 0e                     lda     $0e48
4ac2: 8d 49 0e                     sta     $0e49
4ac5: ad 44 0e                     lda     $0e44
4ac8: 8d 47 0e                     sta     $0e47
4acb: ad 51 0e                     lda     $0e51
4ace: 2d 53 0e                     and     $0e53
4ad1: 2d 54 0e                     and     $0e54
4ad4: 8d 54 0e                     sta     $0e54
4ad7: ad 4d 0e                     lda     $0e4d
4ada: 0d 4f 0e                     ora     $0e4f
4add: 0d 50 0e                     ora     $0e50
4ae0: 60                           rts

4ae1: a9 00        L4AE1           lda     #$00
4ae3: 8d 50 0e                     sta     $0e50
4ae6: a9 ff                        lda     #$ff
4ae8: 8d 54 0e                     sta     $0e54
4aeb: 8a                           txa
4aec: 48                           pha
4aed: bd 0e 50                     lda     $500e,x
4af0: 48                           pha
4af1: a8                           tay
4af2: c8                           iny
4af3: c8                           iny
4af4: 20 e3 49                     jsr     L49E3
4af7: 90 02                        bcc     L4AFB
4af9: 09 28                        ora     #$28
4afb: 8d 50 0e     L4AFB           sta     $0e50
4afe: a0 04                        ldy     #$04
4b00: ad 49 0e                     lda     $0e49
4b03: 91 ce                        sta     ($ce),y
4b05: c8                           iny
4b06: c8                           iny
4b07: ad 4a 0e                     lda     $0e4a
4b0a: 91 ce                        sta     ($ce),y
4b0c: 88                           dey
4b0d: ad 46 0e                     lda     $0e46
4b10: 91 ce                        sta     ($ce),y
4b12: c8                           iny
4b13: c8                           iny
4b14: ad 47 0e                     lda     $0e47
4b17: 91 ce                        sta     ($ce),y
4b19: 68                           pla
4b1a: a8                           tay
4b1b: 20 e3 49                     jsr     L49E3
4b1e: 90 02                        bcc     L4B22
4b20: 09 50                        ora     #$50
4b22: 8d 50 0e     L4B22           sta     $0e50
4b25: 68                           pla
4b26: aa                           tax
4b27: ad 50 0e                     lda     $0e50
4b2a: 2d 54 0e                     and     $0e54
4b2d: a0 08                        ldy     #$08
4b2f: 91 ce                        sta     ($ce),y
4b31: a0 00                        ldy     #$00
4b33: ad 49 0e                     lda     $0e49
4b36: 91 ce                        sta     ($ce),y
4b38: c8                           iny
4b39: c8                           iny
4b3a: ad 4a 0e                     lda     $0e4a
4b3d: 91 ce                        sta     ($ce),y
4b3f: 88                           dey
4b40: ad 46 0e                     lda     $0e46
4b43: 91 ce                        sta     ($ce),y
4b45: c8                           iny
4b46: c8                           iny
4b47: ad 47 0e                     lda     $0e47
4b4a: 91 ce                        sta     ($ce),y
4b4c: 60                           rts

4b4d: bd 08 50     L4B4D           lda     $5008,x
4b50: 85 ce                        sta     $ce
4b52: bd 0a 50                     lda     $500a,x
4b55: 85 cf                        sta     $cf
4b57: bd 0c 50                     lda     $500c,x
4b5a: 8d 4c 0e                     sta     $0e4c
4b5d: 4c e1 4a                     jmp     L4AE1

4b60: c9 bb        L4B60           cmp     #$bb
4b62: 90 07                        bcc     L4B6B
4b64: a9 ff                        lda     #$ff
4b66: 9d 25 0c                     sta     $0c25,x
4b69: 18                           clc
4b6a: 60                           rts

4b6b: c8           L4B6B           iny
4b6c: 86 d9                        stx     $d9
4b6e: 0a                           asl     A
4b6f: aa                           tax
4b70: bd b3 4b                     lda     L4BB3,x
4b73: 48                           pha
4b74: bd b2 4b                     lda     L4BB2,x
4b77: 48                           pha
4b78: a6 d9                        ldx     $d9
4b7a: b1 cc                        lda     ($cc),y
4b7c: 38                           sec
4b7d: 60                           rts

4b7e: bd                           .dd1    $bd
4b7f: 2f                           .dd1    $2f
4b80: 0c                           .dd1    $0c
4b81: 18                           .dd1    $18
4b82: 69                           .dd1    $69
4b83: 01                           .dd1    $01
4b84: 9d                           .dd1    $9d
4b85: 2f                           .dd1    $2f
4b86: 0c                           .dd1    $0c
4b87: 90                           .dd1    $90
4b88: 03                           .dd1    $03
4b89: fe                           .dd1    $fe
4b8a: 39                           .dd1    $39
4b8b: 0c                           .dd1    $0c
4b8c: c8                           .dd1    $c8
4b8d: b1                           .dd1    $b1
4b8e: cc                           .dd1    $cc
4b8f: 60                           .dd1    $60
4b90: 08                           .dd1    $08
4b91: 78                           .dd1    $78
4b92: bd                           .dd1    $bd
4b93: 2d                           .dd1    $2d
4b94: 0e                           .dd1    $0e
4b95: f0                           .dd1    $f0
4b96: 0d                           .dd1    $0d
4b97: aa                           .dd1    $aa
4b98: ca                           .dd1    $ca
4b99: bd                           .dd1    $bd
4b9a: 25                           .dd1    $25
4b9b: 0c                           .dd1    $0c
4b9c: cd                           .dd1    $cd
4b9d: 55                           .dd1    $55
4b9e: 0e                           .dd1    $0e
4b9f: d0                           .dd1    $d0
4ba0: f1                           .dd1    $f1
4ba1: 20                           .dd1    $20
4ba2: a6                           .dd1    $a6
4ba3: 4b                           .dd1    $4b
4ba4: 28                           .dd1    $28
4ba5: 60                           .dd1    $60
4ba6: b9                           .dd1    $b9
4ba7: b3                           .dd1    $b3
4ba8: 4b                           .dd1    $4b
4ba9: 48                           .dd1    $48
4baa: b9                           .dd1    $b9
4bab: b2                           .dd1    $b2
4bac: 4b                           .dd1    $4b
4bad: 48                           .dd1    $48
4bae: ad                           .dd1    $ad
4baf: 56                           .dd1    $56
4bb0: 0e                           .dd1    $0e
4bb1: 60                           .dd1    $60
4bb2: b7           L4BB2           .dd1    $b7
4bb3: 4c           L4BB3           .dd1    $4c
4bb4: a3                           .dd1    $a3
4bb5: 4c                           .dd1    $4c
4bb6: d9                           .dd1    $d9
4bb7: 4c                           .dd1    $4c
4bb8: c2                           .dd1    $c2
4bb9: 4c                           .dd1    $4c
4bba: eb                           .dd1    $eb
4bbb: 4c                           .dd1    $4c
4bbc: e7                           .dd1    $e7
4bbd: 4c                           .dd1    $4c
4bbe: 98                           .dd1    $98
4bbf: 4c                           .dd1    $4c
4bc0: 8d                           .dd1    $8d
4bc1: 4c                           .dd1    $4c
4bc2: 27                           .dd1    $27
4bc3: 4c                           .dd1    $4c
4bc4: 84                           .dd1    $84
4bc5: 4c                           .dd1    $4c
4bc6: f0                           .dd1    $f0
4bc7: 4c                           .dd1    $4c
4bc8: f4                           .dd1    $f4
4bc9: 4c                           .dd1    $4c
4bca: 1f                           .dd1    $1f
4bcb: 4d 23 4d 51+                 .str    “M#MQM|M”
4bd2: b1                           .dd1    $b1
4bd3: 4f                           .dd1    $4f
4bd4: cd                           .dd1    $cd
4bd5: 4f 4c 45 4c+                 .str    “OLELELELELE”
4be0: dc                           .dd1    $dc
4be1: 4f                           .dd1    $4f
4be2: 4c                           .dd1    $4c
4be3: 45                           .dd1    $45
4be4: f8                           .dd1    $f8
4be5: 4f                           .dd1    $4f
4be6: 4c                           .dd1    $4c
4be7: 45                           .dd1    $45
4be8: 08                           .dd1    $08
4be9: 4d                           .dd1    $4d
4bea: 93                           .dd1    $93
4beb: 4f 4c 45 4c+                 .str    “OLELELELELELELE”
4bfa: ae                           .dd1    $ae
4bfb: 4d 4c 45 4c+                 .str    “MLELELELE”
4c04: db                           .dd1    $db
4c05: 4d                           .dd1    $4d
4c06: e7                           .dd1    $e7
4c07: 4d                           .dd1    $4d
4c08: f1                           .dd1    $f1
4c09: 4d                           .dd1    $4d
4c0a: f7                           .dd1    $f7
4c0b: 4d                           .dd1    $4d
4c0c: fd                           .dd1    $fd
4c0d: 4d                           .dd1    $4d
4c0e: 5d                           .dd1    $5d
4c0f: 4e                           .dd1    $4e
4c10: 84                           .dd1    $84
4c11: 4e                           .dd1    $4e
4c12: b2                           .dd1    $b2
4c13: 4e                           .dd1    $4e
4c14: e6                           .dd1    $e6
4c15: 4e                           .dd1    $4e
4c16: 03                           .dd1    $03
4c17: 4f                           .dd1    $4f
4c18: 03                           .dd1    $03
4c19: 4e                           .dd1    $4e
4c1a: 30                           .dd1    $30
4c1b: 4e                           .dd1    $4e
4c1c: 18                           .dd1    $18
4c1d: 4f                           .dd1    $4f
4c1e: 1f                           .dd1    $1f
4c1f: 4f 26 4f 2d+                 .str    “O&O-O”
4c24: 09                           .dd1    $09
4c25: 4f                           .dd1    $4f
4c26: 0c                           .dd1    $0c
4c27: 4f                           .dd1    $4f
4c28: a9                           .dd1    $a9
4c29: 00                           .dd1    $00
4c2a: 9d                           .dd1    $9d
4c2b: 57                           .dd1    $57
4c2c: 0c                           .dd1    $0c
4c2d: 9d                           .dd1    $9d
4c2e: 61                           .dd1    $61
4c2f: 0c                           .dd1    $0c
4c30: 9d                           .dd1    $9d
4c31: 6b                           .dd1    $6b
4c32: 0c                           .dd1    $0c
4c33: bc                           .dd1    $bc
4c34: 8d                           .dd1    $8d
4c35: 0d                           .dd1    $0d
4c36: f0                           .dd1    $f0
4c37: 08                           .dd1    $08
4c38: c8                           .dd1    $c8
4c39: d0                           .dd1    $d0
4c3a: 38                           .dd1    $38
4c3b: 9d                           .dd1    $9d
4c3c: 8d                           .dd1    $8d
4c3d: 0d                           .dd1    $0d
4c3e: 38                           .dd1    $38
4c3f: 60                           .dd1    $60
4c40: bd                           .dd1    $bd
4c41: 97                           .dd1    $97
4c42: 0d                           .dd1    $0d
4c43: 9d                           .dd1    $9d
4c44: 8d                           .dd1    $8d
4c45: 0d                           .dd1    $0d
4c46: a0                           .dd1    $a0
4c47: 09                           .dd1    $09
4c48: d9                           .dd1    $d9
4c49: 97                           .dd1    $97
4c4a: 0d                           .dd1    $0d
4c4b: d0                           .dd1    $d0
4c4c: 0d                           .dd1    $0d
4c4d: d9                           .dd1    $d9
4c4e: 8d                           .dd1    $8d
4c4f: 0d                           .dd1    $0d
4c50: f0                           .dd1    $f0
4c51: 08                           .dd1    $08
4c52: b9                           .dd1    $b9
4c53: b1                           .dd1    $b1
4c54: 0c                           .dd1    $0c
4c55: d0                           .dd1    $d0
4c56: 1c                           .dd1    $1c
4c57: bd                           .dd1    $bd
4c58: 97                           .dd1    $97
4c59: 0d                           .dd1    $0d
4c5a: 88                           .dd1    $88
4c5b: 10                           .dd1    $10
4c5c: eb                           .dd1    $eb
4c5d: a0                           .dd1    $a0
4c5e: 09                           .dd1    $09
4c5f: d9                           .dd1    $d9
4c60: 97                           .dd1    $97
4c61: 0d                           .dd1    $0d
4c62: d0                           .dd1    $d0
4c63: 08                           .dd1    $08
4c64: a9                           .dd1    $a9
4c65: ff                           .dd1    $ff
4c66: 99                           .dd1    $99
4c67: 8d                           .dd1    $8d
4c68: 0d                           .dd1    $0d
4c69: bd                           .dd1    $bd
4c6a: 97                           .dd1    $97
4c6b: 0d                           .dd1    $0d
4c6c: 88                           .dd1    $88
4c6d: 10                           .dd1    $10
4c6e: f0                           .dd1    $f0
4c6f: a9                           .dd1    $a9
4c70: 00                           .dd1    $00
4c71: f0                           .dd1    $f0
4c72: c8                           .dd1    $c8
4c73: bd                           .dd1    $bd
4c74: 2f                           .dd1    $2f
4c75: 0c                           .dd1    $0c
4c76: c9                           .dd1    $c9
4c77: 02                           .dd1    $02
4c78: b0                           .dd1    $b0
4c79: 03                           .dd1    $03
4c7a: de                           .dd1    $de
4c7b: 39                           .dd1    $39
4c7c: 0c                           .dd1    $0c
4c7d: de                           .dd1    $de
4c7e: 2f                           .dd1    $2f
4c7f: 0c                           .dd1    $0c
4c80: de                           .dd1    $de
4c81: 2f                           .dd1    $2f
4c82: 0c                           .dd1    $0c
4c83: 18                           .dd1    $18
4c84: 60                           .dd1    $60
4c85: 9d                           .dd1    $9d
4c86: 97                           .dd1    $97
4c87: 0d                           .dd1    $0d
4c88: a9                           .dd1    $a9
4c89: 00                           .dd1    $00
4c8a: 9d                           .dd1    $9d
4c8b: 8d                           .dd1    $8d
4c8c: 0d                           .dd1    $0d
4c8d: 60                           .dd1    $60
4c8e: 9d                           .dd1    $9d
4c8f: e3                           .dd1    $e3
4c90: 0c                           .dd1    $0c
4c91: 20                           .dd1    $20
4c92: 7e                           .dd1    $7e
4c93: 4b                           .dd1    $4b
4c94: 9d                           .dd1    $9d
4c95: ed                           .dd1    $ed
4c96: 0c                           .dd1    $0c
4c97: 38                           .dd1    $38
4c98: 60                           .dd1    $60
4c99: 9d                           .dd1    $9d
4c9a: f7                           .dd1    $f7
4c9b: 0c                           .dd1    $0c
4c9c: 20                           .dd1    $20
4c9d: 7e                           .dd1    $7e
4c9e: 4b                           .dd1    $4b
4c9f: 9d                           .dd1    $9d
4ca0: 01                           .dd1    $01
4ca1: 0d                           .dd1    $0d
4ca2: 38                           .dd1    $38
4ca3: 60                           .dd1    $60
4ca4: 18                           .dd1    $18
4ca5: 7d                           .dd1    $7d
4ca6: 6f                           .dd1    $6f
4ca7: 0d                           .dd1    $0d
4ca8: 9d                           .dd1    $9d
4ca9: 6f                           .dd1    $6f
4caa: 0d                           .dd1    $0d
4cab: 08                           .dd1    $08
4cac: 20 7e 4b 28+                 .str    “ ~K(}y”,$0d
4cb3: 9d                           .dd1    $9d
4cb4: 79 0d 38 60                  .str    “y”,$0d,“8`”
4cb8: 9d                           .dd1    $9d
4cb9: 6f 0d 20 7e+                 .str    “o”,$0d,“ ~K”
4cbe: 9d                           .dd1    $9d
4cbf: 79 0d 38 60                  .str    “y”,$0d,“8`”
4cc3: bc                           .dd1    $bc
4cc4: 25                           .dd1    $25
4cc5: 0c                           .dd1    $0c
4cc6: c0                           .dd1    $c0
4cc7: fe                           .dd1    $fe
4cc8: f0                           .dd1    $f0
4cc9: 1c                           .dd1    $1c

4cca: 18           L4CCA           clc
4ccb: 7d d9 0c                     adc     $0cd9,x
4cce: 10 02                        bpl     L4CD2
4cd0: a9 00                        lda     #$00
4cd2: c9 10        L4CD2           cmp     #$10
4cd4: 90 0b                        bcc     L4CE1
4cd6: a9 0f                        lda     #$0f
4cd8: d0 07                        bne     L4CE1

4cda: bc                           .dd1    $bc
4cdb: 25                           .dd1    $25
4cdc: 0c                           .dd1    $0c
4cdd: c0                           .dd1    $c0
4cde: fe                           .dd1    $fe
4cdf: f0                           .dd1    $f0
4ce0: 05                           .dd1    $05

4ce1: 9d d9 0c     L4CE1           sta     $0cd9,x
4ce4: 38                           sec
4ce5: 60                           rts

4ce6: 18                           .dd1    $18
4ce7: 60                           .dd1    $60
4ce8: 18                           .dd1    $18
4ce9: 7d                           .dd1    $7d
4cea: 83                           .dd1    $83
4ceb: 0d                           .dd1    $0d
4cec: 9d                           .dd1    $9d
4ced: 83                           .dd1    $83
4cee: 0d                           .dd1    $0d
4cef: 38                           .dd1    $38
4cf0: 60                           .dd1    $60
4cf1: 9d                           .dd1    $9d
4cf2: a1                           .dd1    $a1
4cf3: 0d                           .dd1    $0d
4cf4: 60                           .dd1    $60
4cf5: ac                           .dd1    $ac
4cf6: 4c                           .dd1    $4c
4cf7: 0e                           .dd1    $0e
4cf8: f0                           .dd1    $f0
4cf9: 08                           .dd1    $08
4cfa: 4d                           .dd1    $4d
4cfb: 4d                           .dd1    $4d
4cfc: 0e                           .dd1    $0e
4cfd: 29                           .dd1    $29
4cfe: 09                           .dd1    $09
4cff: 4d                           .dd1    $4d
4d00: 4d                           .dd1    $4d
4d01: 0e                           .dd1    $0e
4d02: 1d                           .dd1    $1d
4d03: cf                           .dd1    $cf
4d04: 0c                           .dd1    $0c
4d05: 9d                           .dd1    $9d
4d06: cf                           .dd1    $cf
4d07: 0c                           .dd1    $0c
4d08: 60                           .dd1    $60
4d09: 49                           .dd1    $49
4d0a: ff                           .dd1    $ff
4d0b: ac                           .dd1    $ac
4d0c: 4c                           .dd1    $4c
4d0d: 0e                           .dd1    $0e
4d0e: d0                           .dd1    $d0
4d0f: 07                           .dd1    $07
4d10: 3d                           .dd1    $3d
4d11: c5                           .dd1    $c5
4d12: 0c                           .dd1    $0c
4d13: 9d                           .dd1    $9d
4d14: c5                           .dd1    $c5
4d15: 0c                           .dd1    $0c
4d16: 60                           .dd1    $60
4d17: 09                           .dd1    $09
4d18: f6                           .dd1    $f6
4d19: 3d                           .dd1    $3d
4d1a: cf                           .dd1    $cf
4d1b: 0c                           .dd1    $0c
4d1c: 9d                           .dd1    $9d
4d1d: cf                           .dd1    $cf
4d1e: 0c                           .dd1    $0c
4d1f: 60                           .dd1    $60
4d20: 9d                           .dd1    $9d
4d21: ab                           .dd1    $ab
4d22: 0d                           .dd1    $0d
4d23: 60                           .dd1    $60
4d24: 85                           .dd1    $85
4d25: d9                           .dd1    $d9
4d26: 20                           .dd1    $20
4d27: 7e                           .dd1    $7e
4d28: 4b                           .dd1    $4b
4d29: 85                           .dd1    $85
4d2a: da                           .dd1    $da
4d2b: 20                           .dd1    $20
4d2c: d9                           .dd1    $d9
4d2d: 40                           .dd1    $40
4d2e: f0                           .dd1    $f0
4d2f: 20                           .dd1    $20
4d30: 48                           .dd1    $48
4d31: bd                           .dd1    $bd
4d32: c9                           .dd1    $c9
4d33: 0d                           .dd1    $0d
4d34: 91                           .dd1    $91
4d35: dd                           .dd1    $dd
4d36: 68                           .dd1    $68
4d37: 9d                           .dd1    $9d
4d38: c9                           .dd1    $c9
4d39: 0d                           .dd1    $0d
4d3a: c8                           .dd1    $c8
4d3b: bd                           .dd1    $bd
4d3c: 2f                           .dd1    $2f
4d3d: 0c                           .dd1    $0c
4d3e: 91                           .dd1    $91
4d3f: dd                           .dd1    $dd
4d40: c8                           .dd1    $c8
4d41: bd                           .dd1    $bd
4d42: 39                           .dd1    $39
4d43: 0c                           .dd1    $0c
4d44: 91                           .dd1    $91
4d45: dd                           .dd1    $dd
4d46: a5                           .dd1    $a5
4d47: d9                           .dd1    $d9
4d48: 9d                           .dd1    $9d
4d49: 2f                           .dd1    $2f
4d4a: 0c                           .dd1    $0c
4d4b: a5                           .dd1    $a5
4d4c: da                           .dd1    $da
4d4d: 9d                           .dd1    $9d
4d4e: 39                           .dd1    $39
4d4f: 0c                           .dd1    $0c
4d50: 38 60 48 20                  .str    “8`H ”
4d54: d9                           .dd1    $d9
4d55: 40                           .dd1    $40
4d56: f0                           .dd1    $f0
4d57: 22                           .dd1    $22
4d58: 48                           .dd1    $48
4d59: bd                           .dd1    $bd
4d5a: d3                           .dd1    $d3
4d5b: 0d                           .dd1    $0d
4d5c: 91                           .dd1    $91
4d5d: dd                           .dd1    $dd
4d5e: 68                           .dd1    $68
4d5f: 9d                           .dd1    $9d
4d60: d3                           .dd1    $d3
4d61: 0d                           .dd1    $0d
4d62: c8                           .dd1    $c8
4d63: bd                           .dd1    $bd
4d64: 2f                           .dd1    $2f
4d65: 0c                           .dd1    $0c
4d66: 91                           .dd1    $91
4d67: dd                           .dd1    $dd
4d68: c8                           .dd1    $c8
4d69: bd                           .dd1    $bd
4d6a: 39                           .dd1    $39
4d6b: 0c                           .dd1    $0c
4d6c: 91                           .dd1    $91
4d6d: dd c8 bd dd                  .str    ↑“]H=]”
4d71: 0d                           .dd1    $0d
4d72: 91                           .dd1    $91
4d73: dd                           .dd1    $dd
4d74: 68                           .dd1    $68
4d75: 9d                           .dd1    $9d
4d76: dd                           .dd1    $dd
4d77: 0d 38 60 68+                 .str    $0d,“8`h8`”
4d7d: bd                           .dd1    $bd
4d7e: d3                           .dd1    $d3
4d7f: 0d                           .dd1    $0d
4d80: f0                           .dd1    $f0
4d81: 14                           .dd1    $14
4d82: 20                           .dd1    $20
4d83: ea                           .dd1    $ea
4d84: 40                           .dd1    $40
4d85: de                           .dd1    $de
4d86: dd                           .dd1    $dd
4d87: 0d                           .dd1    $0d
4d88: f0                           .dd1    $f0
4d89: 0e                           .dd1    $0e
4d8a: c8                           .dd1    $c8
4d8b: b1                           .dd1    $b1
4d8c: dd                           .dd1    $dd
4d8d: 9d                           .dd1    $9d
4d8e: 2f                           .dd1    $2f
4d8f: 0c                           .dd1    $0c
4d90: c8                           .dd1    $c8
4d91: b1                           .dd1    $b1
4d92: dd                           .dd1    $dd
4d93: 9d                           .dd1    $9d
4d94: 39                           .dd1    $39
4d95: 0c                           .dd1    $0c
4d96: 38                           .dd1    $38
4d97: 60                           .dd1    $60
4d98: 48                           .dd1    $48
4d99: b1                           .dd1    $b1
4d9a: dd                           .dd1    $dd
4d9b: 9d                           .dd1    $9d
4d9c: d3                           .dd1    $d3
4d9d: 0d                           .dd1    $0d
4d9e: a5                           .dd1    $a5
4d9f: dc                           .dd1    $dc
4da0: 91                           .dd1    $91
4da1: dd                           .dd1    $dd
4da2: 68                           .dd1    $68
4da3: 85                           .dd1    $85
4da4: dc c8 c8 c8+                 .str    ↑“\HHH1]”
4daa: 9d                           .dd1    $9d
4dab: dd                           .dd1    $dd
4dac: 0d                           .dd1    $0d
4dad: 38                           .dd1    $38
4dae: 60                           .dd1    $60
4daf: 85                           .dd1    $85
4db0: d9                           .dd1    $d9
4db1: 20                           .dd1    $20
4db2: 7e                           .dd1    $7e
4db3: 4b                           .dd1    $4b
4db4: bc                           .dd1    $bc
4db5: 25                           .dd1    $25
4db6: 0c                           .dd1    $0c
4db7: c0                           .dd1    $c0
4db8: fe                           .dd1    $fe
4db9: f0                           .dd1    $f0
4dba: 1f                           .dd1    $1f
4dbb: 9d                           .dd1    $9d
4dbc: 05                           .dd1    $05
4dbd: 0e                           .dd1    $0e
4dbe: a5                           .dd1    $a5
4dbf: d9                           .dd1    $d9
4dc0: 4a                           .dd1    $4a
4dc1: 4a                           .dd1    $4a
4dc2: 4a                           .dd1    $4a
4dc3: 9d                           .dd1    $9d
4dc4: f1                           .dd1    $f1
4dc5: 0d                           .dd1    $0d
4dc6: a9                           .dd1    $a9
4dc7: 00                           .dd1    $00
4dc8: 9d                           .dd1    $9d
4dc9: e7                           .dd1    $e7
4dca: 0d                           .dd1    $0d
4dcb: 9d                           .dd1    $9d
4dcc: 0f                           .dd1    $0f
4dcd: 0e                           .dd1    $0e
4dce: a5                           .dd1    $a5
4dcf: d9                           .dd1    $d9
4dd0: 0a 0a 0a 0a+                 .str    $0a,$0a,$0a,$0a,$0a
4dd5: 9d                           .dd1    $9d
4dd6: fb                           .dd1    $fb
4dd7: 0d                           .dd1    $0d
4dd8: 38                           .dd1    $38
4dd9: 60                           .dd1    $60
4dda: 18                           .dd1    $18
4ddb: 60                           .dd1    $60
4ddc: 18                           .dd1    $18
4ddd: 7d                           .dd1    $7d
4dde: 19                           .dd1    $19
4ddf: 0e                           .dd1    $0e
4de0: 9d                           .dd1    $9d
4de1: 19                           .dd1    $19
4de2: 0e                           .dd1    $0e
4de3: 9d                           .dd1    $9d
4de4: 23                           .dd1    $23
4de5: 0e                           .dd1    $0e
4de6: 38                           .dd1    $38
4de7: 60                           .dd1    $60
4de8: 85                           .dd1    $85
4de9: d9                           .dd1    $d9
4dea: bd                           .dd1    $bd
4deb: 19                           .dd1    $19
4dec: 0e                           .dd1    $0e
4ded: e5                           .dd1    $e5
4dee: d9                           .dd1    $d9
4def: 4c                           .dd1    $4c
4df0: e0                           .dd1    $e0
4df1: 4d                           .dd1    $4d
4df2: 3d                           .dd1    $3d
4df3: 19                           .dd1    $19
4df4: 0e                           .dd1    $0e
4df5: 4c                           .dd1    $4c
4df6: e0                           .dd1    $e0
4df7: 4d                           .dd1    $4d
4df8: 1d                           .dd1    $1d
4df9: 19                           .dd1    $19
4dfa: 0e                           .dd1    $0e
4dfb: 4c                           .dd1    $4c
4dfc: e0                           .dd1    $e0
4dfd: 4d                           .dd1    $4d
4dfe: 5d                           .dd1    $5d
4dff: 19                           .dd1    $19
4e00: 0e                           .dd1    $0e
4e01: 4c                           .dd1    $4c
4e02: e0                           .dd1    $e0
4e03: 4d                           .dd1    $4d
4e04: 18                           .dd1    $18
4e05: a8                           .dd1    $a8
4e06: bd                           .dd1    $bd
4e07: 19                           .dd1    $19
4e08: 0e                           .dd1    $0e
4e09: c0                           .dd1    $c0
4e0a: 04                           .dd1    $04
4e0b: f0                           .dd1    $f0
4e0c: 1d                           .dd1    $1d
4e0d: c0                           .dd1    $c0
4e0e: 02                           .dd1    $02
4e0f: f0                           .dd1    $f0
4e10: 1b                           .dd1    $1b
4e11: c0                           .dd1    $c0
4e12: 06                           .dd1    $06
4e13: f0                           .dd1    $f0
4e14: 13                           .dd1    $13
4e15: c0                           .dd1    $c0
4e16: 07                           .dd1    $07
4e17: f0                           .dd1    $f0
4e18: 0e                           .dd1    $0e
4e19: c0                           .dd1    $c0
4e1a: 05                           .dd1    $05
4e1b: f0                           .dd1    $f0
4e1c: 0c                           .dd1    $0c
4e1d: c0                           .dd1    $c0
4e1e: 03                           .dd1    $03
4e1f: f0                           .dd1    $f0
4e20: 0a                           .dd1    $0a
4e21: c0                           .dd1    $c0
4e22: 01                           .dd1    $01
4e23: f0                           .dd1    $f0
4e24: 08                           .dd1    $08
4e25: 38 60 4a 4a+                 .str    “8`JJJJJJJL”
4e2f: e0                           .dd1    $e0
4e30: 4d                           .dd1    $4d
4e31: 18                           .dd1    $18
4e32: a8                           .dd1    $a8
4e33: bd                           .dd1    $bd
4e34: 19                           .dd1    $19
4e35: 0e                           .dd1    $0e
4e36: c0                           .dd1    $c0
4e37: 04                           .dd1    $04
4e38: f0                           .dd1    $f0
4e39: 1d                           .dd1    $1d
4e3a: c0                           .dd1    $c0
4e3b: 02                           .dd1    $02
4e3c: f0                           .dd1    $f0
4e3d: 1b                           .dd1    $1b
4e3e: c0                           .dd1    $c0
4e3f: 06                           .dd1    $06
4e40: f0                           .dd1    $f0
4e41: 13                           .dd1    $13
4e42: c0                           .dd1    $c0
4e43: 07                           .dd1    $07
4e44: f0                           .dd1    $f0
4e45: 0e                           .dd1    $0e
4e46: c0                           .dd1    $c0
4e47: 05                           .dd1    $05
4e48: f0                           .dd1    $f0
4e49: 0c                           .dd1    $0c
4e4a: c0                           .dd1    $c0
4e4b: 03                           .dd1    $03
4e4c: f0                           .dd1    $f0
4e4d: 0a                           .dd1    $0a
4e4e: c0                           .dd1    $c0
4e4f: 01                           .dd1    $01
4e50: f0                           .dd1    $f0
4e51: 08                           .dd1    $08
4e52: 38 60 0a 0a+                 .str    “8`”,$0a,$0a,$0a,$0a,$0a,$0a,$0a,“L”
4e5c: e0                           .dd1    $e0
4e5d: 4d                           .dd1    $4d
4e5e: 85                           .dd1    $85
4e5f: d9                           .dd1    $d9
4e60: bd                           .dd1    $bd
4e61: 19                           .dd1    $19
4e62: 0e                           .dd1    $0e
4e63: d0                           .dd1    $d0
4e64: 05                           .dd1    $05
4e65: a5                           .dd1    $a5
4e66: d9                           .dd1    $d9
4e67: 4c                           .dd1    $4c
4e68: 78                           .dd1    $78
4e69: 4e                           .dd1    $4e
4e6a: 85                           .dd1    $85
4e6b: d8                           .dd1    $d8
4e6c: 20 7e 4b 20+                 .str    “ ~K ~K”
4e72: 85                           .dd1    $85
4e73: d9 c6 d8 d0+                 .str    ↑“YFXPt”
4e78: 20                           .dd1    $20
4e79: 7e                           .dd1    $7e
4e7a: 4b                           .dd1    $4b
4e7b: 9d                           .dd1    $9d
4e7c: 39                           .dd1    $39
4e7d: 0c                           .dd1    $0c
4e7e: a5                           .dd1    $a5
4e7f: d9                           .dd1    $d9
4e80: 9d                           .dd1    $9d
4e81: 2f                           .dd1    $2f
4e82: 0c                           .dd1    $0c
4e83: 38                           .dd1    $38
4e84: 60                           .dd1    $60
4e85: 85                           .dd1    $85
4e86: d9                           .dd1    $d9
4e87: bd                           .dd1    $bd
4e88: 19                           .dd1    $19
4e89: 0e                           .dd1    $0e
4e8a: d0                           .dd1    $d0
4e8b: 05                           .dd1    $05
4e8c: a5                           .dd1    $a5
4e8d: d9                           .dd1    $d9
4e8e: 4c                           .dd1    $4c
4e8f: 9f                           .dd1    $9f
4e90: 4e                           .dd1    $4e
4e91: 85                           .dd1    $85
4e92: d8                           .dd1    $d8
4e93: 20 7e 4b 20+                 .str    “ ~K ~K”
4e99: 85                           .dd1    $85
4e9a: d9 c6 d8 d0+                 .str    ↑“YFXPt”
4e9f: 20                           .dd1    $20
4ea0: 7e                           .dd1    $7e
4ea1: 4b                           .dd1    $4b
4ea2: 9d                           .dd1    $9d
4ea3: 39                           .dd1    $39
4ea4: 0c                           .dd1    $0c
4ea5: a5                           .dd1    $a5
4ea6: d9                           .dd1    $d9
4ea7: 9d                           .dd1    $9d
4ea8: 2f                           .dd1    $2f
4ea9: 0c                           .dd1    $0c
4eaa: fe                           .dd1    $fe
4eab: 19                           .dd1    $19
4eac: 0e                           .dd1    $0e
4ead: bd                           .dd1    $bd
4eae: 19                           .dd1    $19
4eaf: 0e                           .dd1    $0e
4eb0: 4c                           .dd1    $4c
4eb1: e0                           .dd1    $e0
4eb2: 4d                           .dd1    $4d
4eb3: c9                           .dd1    $c9
4eb4: 26                           .dd1    $26
4eb5: b0                           .dd1    $b0
4eb6: 2e                           .dd1    $2e
4eb7: c9                           .dd1    $c9
4eb8: 06                           .dd1    $06
4eb9: 90                           .dd1    $90
4eba: 0c                           .dd1    $0c
4ebb: e9                           .dd1    $e9
4ebc: 06                           .dd1    $06
4ebd: a8                           .dd1    $a8
4ebe: bd                           .dd1    $bd
4ebf: 19                           .dd1    $19
4ec0: 0e                           .dd1    $0e
4ec1: 99                           .dd1    $99
4ec2: e0                           .dd1    $e0
4ec3: 00                           .dd1    $00
4ec4: 4c                           .dd1    $4c
4ec5: e5                           .dd1    $e5
4ec6: 4e                           .dd1    $4e
4ec7: c9                           .dd1    $c9
4ec8: 05                           .dd1    $05
4ec9: f0                           .dd1    $f0
4eca: 1a                           .dd1    $1a
4ecb: c9                           .dd1    $c9
4ecc: 03                           .dd1    $03
4ecd: b0                           .dd1    $b0
4ece: 16                           .dd1    $16
4ecf: a8                           .dd1    $a8
4ed0: bd                           .dd1    $bd
4ed1: 19                           .dd1    $19
4ed2: 0e                           .dd1    $0e
4ed3: c0                           .dd1    $c0
4ed4: 02                           .dd1    $02
4ed5: 90                           .dd1    $90
4ed6: 03                           .dd1    $03
4ed7: 4c                           .dd1    $4c
4ed8: ec                           .dd1    $ec
4ed9: 4c                           .dd1    $4c
4eda: c0                           .dd1    $c0
4edb: 01                           .dd1    $01
4edc: 90                           .dd1    $90
4edd: 03                           .dd1    $03
4ede: 4c                           .dd1    $4c
4edf: be                           .dd1    $be
4ee0: 4c                           .dd1    $4c
4ee1: 38                           .dd1    $38
4ee2: 4c                           .dd1    $4c
4ee3: da                           .dd1    $da
4ee4: 4c                           .dd1    $4c
4ee5: 38                           .dd1    $38
4ee6: 60                           .dd1    $60
4ee7: c9                           .dd1    $c9
4ee8: 03                           .dd1    $03
4ee9: b0                           .dd1    $b0
4eea: 17                           .dd1    $17
4eeb: a8                           .dd1    $a8
4eec: bd                           .dd1    $bd
4eed: 19                           .dd1    $19
4eee: 0e                           .dd1    $0e
4eef: c0                           .dd1    $c0
4ef0: 02                           .dd1    $02
4ef1: 90                           .dd1    $90
4ef2: 03                           .dd1    $03
4ef3: 4c                           .dd1    $4c
4ef4: e8                           .dd1    $e8
4ef5: 4c                           .dd1    $4c
4ef6: c0                           .dd1    $c0
4ef7: 01                           .dd1    $01
4ef8: 90                           .dd1    $90
4ef9: 04                           .dd1    $04
4efa: 18                           .dd1    $18
4efb: 4c                           .dd1    $4c
4efc: b0                           .dd1    $b0
4efd: 4c                           .dd1    $4c
4efe: 38                           .dd1    $38
4eff: 4c                           .dd1    $4c
4f00: c3                           .dd1    $c3
4f01: 4c 38 60 20+                 .str    “L8` MOL”
4f08: e0                           .dd1    $e0
4f09: 4d 20 4d 4f                  .str    “M MO”
4f0d: 85                           .dd1    $85
4f0e: d9                           .dd1    $d9
4f0f: bd                           .dd1    $bd
4f10: 19                           .dd1    $19
4f11: 0e                           .dd1    $0e
4f12: e5                           .dd1    $e5
4f13: d9                           .dd1    $d9
4f14: 9d                           .dd1    $9d
4f15: 23                           .dd1    $23
4f16: 0e                           .dd1    $0e
4f17: 38 60 20 4d+                 .str    “8` MO”
4f1c: f0                           .dd1    $f0
4f1d: 1d                           .dd1    $1d
4f1e: d0                           .dd1    $d0
4f1f: 13                           .dd1    $13
4f20: 20                           .dd1    $20
4f21: 4d                           .dd1    $4d
4f22: 4f                           .dd1    $4f
4f23: d0                           .dd1    $d0
4f24: 16                           .dd1    $16
4f25: f0                           .dd1    $f0
4f26: 0c                           .dd1    $0c
4f27: 20                           .dd1    $20
4f28: 4d                           .dd1    $4d
4f29: 4f                           .dd1    $4f
4f2a: 10                           .dd1    $10
4f2b: 0f                           .dd1    $0f
4f2c: 30                           .dd1    $30
4f2d: 05                           .dd1    $05
4f2e: 20 4d 4f 30                  .str    “ MO0”
4f32: 08                           .dd1    $08
4f33: 20 7e 4b 20+                 .str    “ ~K ~K8` ~K”
4f3e: 85                           .dd1    $85
4f3f: d9                           .dd1    $d9
4f40: 20                           .dd1    $20
4f41: 7e                           .dd1    $7e
4f42: 4b                           .dd1    $4b
4f43: 9d                           .dd1    $9d
4f44: 39                           .dd1    $39
4f45: 0c                           .dd1    $0c
4f46: a5                           .dd1    $a5
4f47: d9                           .dd1    $d9
4f48: 9d                           .dd1    $9d
4f49: 2f                           .dd1    $2f
4f4a: 0c                           .dd1    $0c
4f4b: 38                           .dd1    $38
4f4c: 60                           .dd1    $60
4f4d: 84                           .dd1    $84
4f4e: d9                           .dd1    $d9
4f4f: c9                           .dd1    $c9
4f50: 26                           .dd1    $26
4f51: b0                           .dd1    $b0
4f52: 3b                           .dd1    $3b
4f53: c9                           .dd1    $c9
4f54: 06                           .dd1    $06
4f55: b0                           .dd1    $b0
4f56: 22                           .dd1    $22
4f57: c9                           .dd1    $c9
4f58: 05                           .dd1    $05
4f59: f0                           .dd1    $f0
4f5a: 29                           .dd1    $29
4f5b: c9                           .dd1    $c9
4f5c: 03                           .dd1    $03
4f5d: b0                           .dd1    $b0
4f5e: 2f                           .dd1    $2f
4f5f: c9                           .dd1    $c9
4f60: 02                           .dd1    $02
4f61: 90                           .dd1    $90
4f62: 06                           .dd1    $06
4f63: a4                           .dd1    $a4
4f64: d9                           .dd1    $d9
4f65: bd                           .dd1    $bd
4f66: 83                           .dd1    $83
4f67: 0d                           .dd1    $0d
4f68: 60                           .dd1    $60
4f69: c9                           .dd1    $c9
4f6a: 01                           .dd1    $01
4f6b: 90                           .dd1    $90
4f6c: 06                           .dd1    $06
4f6d: a4                           .dd1    $a4
4f6e: d9                           .dd1    $d9
4f6f: bd                           .dd1    $bd
4f70: 79                           .dd1    $79
4f71: 0d                           .dd1    $0d
4f72: 60                           .dd1    $60
4f73: a4 d9 bd d9                  .str    ↑“$Y=Y”
4f77: 0c                           .dd1    $0c
4f78: 60                           .dd1    $60
4f79: e9                           .dd1    $e9
4f7a: 06                           .dd1    $06
4f7b: a8                           .dd1    $a8
4f7c: b9                           .dd1    $b9
4f7d: e0                           .dd1    $e0
4f7e: 00                           .dd1    $00
4f7f: 48                           .dd1    $48
4f80: a4                           .dd1    $a4
4f81: d9                           .dd1    $d9
4f82: 68                           .dd1    $68
4f83: 60                           .dd1    $60
4f84: a0                           .dd1    $a0
4f85: 0a                           .dd1    $0a
4f86: b9                           .dd1    $b9
4f87: 00                           .dd1    $00
4f88: 28                           .dd1    $28
4f89: 48                           .dd1    $48
4f8a: a4                           .dd1    $a4
4f8b: d9                           .dd1    $d9
4f8c: 68                           .dd1    $68
4f8d: 60                           .dd1    $60
4f8e: a4                           .dd1    $a4
4f8f: d9                           .dd1    $d9
4f90: bd                           .dd1    $bd
4f91: 23                           .dd1    $23
4f92: 0e                           .dd1    $0e
4f93: 60                           .dd1    $60
4f94: ad                           .dd1    $ad
4f95: 42                           .dd1    $42
4f96: 0e                           .dd1    $0e
4f97: 29                           .dd1    $29
4f98: 01                           .dd1    $01
4f99: a8                           .dd1    $a8
4f9a: a9                           .dd1    $a9
4f9b: 00                           .dd1    $00
4f9c: 99                           .dd1    $99
4f9d: 40                           .dd1    $40
4f9e: 0e                           .dd1    $0e
4f9f: bd                           .dd1    $bd
4fa0: b1                           .dd1    $b1
4fa1: 0c                           .dd1    $0c
4fa2: 29                           .dd1    $29
4fa3: fc                           .dd1    $fc
4fa4: 09                           .dd1    $09
4fa5: 02                           .dd1    $02
4fa6: 9d                           .dd1    $9d
4fa7: b1                           .dd1    $b1
4fa8: 0c                           .dd1    $0c
4fa9: 8d                           .dd1    $8d
4faa: 40                           .dd1    $40
4fab: 0e                           .dd1    $0e
4fac: a0                           .dd1    $a0
4fad: 02                           .dd1    $02
4fae: 8c                           .dd1    $8c
4faf: 42                           .dd1    $42
4fb0: 0e                           .dd1    $0e
4fb1: 60                           .dd1    $60
4fb2: ad                           .dd1    $ad
4fb3: 42                           .dd1    $42
4fb4: 0e                           .dd1    $0e
4fb5: 29                           .dd1    $29
4fb6: 01                           .dd1    $01
4fb7: a8                           .dd1    $a8
4fb8: a9                           .dd1    $a9
4fb9: 00                           .dd1    $00
4fba: 99                           .dd1    $99
4fbb: 40                           .dd1    $40
4fbc: 0e                           .dd1    $0e
4fbd: bd                           .dd1    $bd
4fbe: b1                           .dd1    $b1
4fbf: 0c                           .dd1    $0c
4fc0: 29                           .dd1    $29
4fc1: fc                           .dd1    $fc
4fc2: 9d                           .dd1    $9d
4fc3: b1                           .dd1    $b1
4fc4: 0c                           .dd1    $0c
4fc5: a0                           .dd1    $a0
4fc6: 00                           .dd1    $00
4fc7: 8c                           .dd1    $8c
4fc8: 42                           .dd1    $42
4fc9: 0e                           .dd1    $0e
4fca: 8d                           .dd1    $8d
4fcb: 40                           .dd1    $40
4fcc: 0e                           .dd1    $0e
4fcd: 60                           .dd1    $60
4fce: a0                           .dd1    $a0
4fcf: 01                           .dd1    $01
4fd0: 8c                           .dd1    $8c
4fd1: 42                           .dd1    $42
4fd2: 0e                           .dd1    $0e
4fd3: 1d                           .dd1    $1d
4fd4: b1                           .dd1    $b1
4fd5: 0c                           .dd1    $0c
4fd6: 9d                           .dd1    $9d
4fd7: b1                           .dd1    $b1
4fd8: 0c                           .dd1    $0c
4fd9: 99                           .dd1    $99
4fda: 40                           .dd1    $40
4fdb: 0e                           .dd1    $0e
4fdc: 60                           .dd1    $60
4fdd: a9                           .dd1    $a9
4fde: 00                           .dd1    $00
4fdf: 9d                           .dd1    $9d
4fe0: e7                           .dd1    $e7
4fe1: 0d                           .dd1    $0d
4fe2: 9d                           .dd1    $9d
4fe3: 0f                           .dd1    $0f
4fe4: 0e                           .dd1    $0e
4fe5: 9d                           .dd1    $9d
4fe6: fb                           .dd1    $fb
4fe7: 0d                           .dd1    $0d
4fe8: a9                           .dd1    $a9
4fe9: d0                           .dd1    $d0
4fea: 9d                           .dd1    $9d
4feb: 05                           .dd1    $05
4fec: 0e                           .dd1    $0e
4fed: a9                           .dd1    $a9
4fee: 02                           .dd1    $02
4fef: 9d                           .dd1    $9d
4ff0: f1                           .dd1    $f1
4ff1: 0d                           .dd1    $0d
4ff2: a9                           .dd1    $a9
4ff3: fe                           .dd1    $fe
4ff4: 9d                           .dd1    $9d
4ff5: 25                           .dd1    $25
4ff6: 0c                           .dd1    $0c
4ff7: 38                           .dd1    $38
4ff8: 60                           .dd1    $60
4ff9: 85                           .dd1    $85
4ffa: d9                           .dd1    $d9
4ffb: 20                           .dd1    $20
4ffc: 7e                           .dd1    $7e
4ffd: 4b                           .dd1    $4b
4ffe: 9d                           .dd1    $9d
4fff: 39                           .dd1    $39
                                   .adrend ↑ $4000
