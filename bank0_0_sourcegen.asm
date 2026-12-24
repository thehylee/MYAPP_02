                   ; 6502bench SourceGen v1.10.3-dev1
                                   .addrs  $4000
4000: 00                           brk

4001: 00 00 00 00+                 .fill   7,$00
4008: f0                           .dd1    $f0
4009: 00                           .dd1    $00
400a: 44                           .dd1    $44
400b: 44                           .dd1    $44
400c: f0                           .dd1    $f0
400d: 00                           .dd1    $00
400e: 44                           .dd1    $44
400f: 44                           .dd1    $44
4010: e4                           .dd1    $e4
4011: 00                           .dd1    $00
4012: 8c                           .dd1    $8c
4013: 80                           .dd1    $80
4014: 4e                           .dd1    $4e
4015: 00                           .dd1    $00
4016: 4c                           .dd1    $4c
4017: 40                           .dd1    $40
4018: cc                           .dd1    $cc
4019: 00                           .dd1    $00
401a: cc                           .dd1    $cc
401b: 00                           .dd1    $00
401c: cc                           .dd1    $cc
401d: 00                           .dd1    $00
401e: cc                           .dd1    $cc
401f: 00                           .dd1    $00
4020: e2                           .dd1    $e2
4021: 00                           .dd1    $00
4022: c8                           .dd1    $c8
4023: 80                           .dd1    $80
4024: 8e                           .dd1    $8e
4025: 00                           .dd1    $00
4026: 44                           .dd1    $44
4027: c0                           .dd1    $c0
4028: e8                           .dd1    $e8
4029: 00                           .dd1    $00
402a: 88                           .dd1    $88
402b: c0                           .dd1    $c0
402c: 2e                           .dd1    $2e
402d: 00                           .dd1    $00
402e: c4                           .dd1    $c4
402f: 40                           .dd1    $40
4030: 6c                           .dd1    $6c
4031: 00                           .dd1    $00
4032: 8c                           .dd1    $8c
4033: 40                           .dd1    $40
4034: 6c                           .dd1    $6c
4035: 00                           .dd1    $00
4036: 8c                           .dd1    $8c
4037: 40                           .dd1    $40
4038: c6                           .dd1    $c6
4039: 00                           .dd1    $00
403a: 4c                           .dd1    $4c
403b: 80                           .dd1    $80
403c: c6                           .dd1    $c6
403d: 00                           .dd1    $00
403e: 4c                           .dd1    $4c
403f: 80                           .dd1    $80
4040: fe                           .dd1    $fe
4041: 40                           .dd1    $40
4042: fe                           .dd1    $fe
4043: 40                           .dd1    $40
4044: ff                           .dd1    $ff
4045: 40                           .dd1    $40
4046: ff                           .dd1    $ff
4047: 40                           .dd1    $40
4048: ff                           .dd1    $ff
4049: 40                           .dd1    $40
404a: ff                           .dd1    $ff
404b: 40                           .dd1    $40
404c: ff                           .dd1    $ff
404d: 40                           .dd1    $40
404e: 00                           .dd1    $00
404f: 41                           .dd1    $41
4050: 00                           .dd1    $00
4051: 41                           .dd1    $41
4052: 06                           .dd1    $06
4053: 41 23 41 40+                 .str    “A#A@A”
4058: a3                           .dd1    $a3
4059: 41                           .dd1    $41
405a: d6                           .dd1    $d6
405b: 41                           .dd1    $41
405c: f6                           .dd1    $f6
405d: 41                           .dd1    $41
405e: 08                           .dd1    $08
405f: 42 32 42 55+                 .str    “B2BUB”
4064: aa                           .dd1    $aa
4065: 42                           .dd1    $42
4066: ff                           .dd1    $ff
4067: 42                           .dd1    $42
4068: 00                           .dd1    $00
4069: 43                           .dd1    $43
406a: 55                           .dd1    $55
406b: 43                           .dd1    $43
406c: aa                           .dd1    $aa
406d: 43                           .dd1    $43
406e: ab                           .dd1    $ab
406f: 43                           .dd1    $43
4070: e6                           .dd1    $e6
4071: 43 2d 44 74+                 .str    “C-DtDuD”
4078: 9d                           .dd1    $9d
4079: 44                           .dd1    $44
407a: c3                           .dd1    $c3
407b: 44                           .dd1    $44
407c: e6                           .dd1    $e6
407d: 44 0d 45 34+                 .str    “D”,$0d,“E4E5ELE]EoE”
408a: c5                           .dd1    $c5
408b: 45                           .dd1    $45
408c: 1b                           .dd1    $1b
408d: 46 3b 46 5b+                 .str    “F;F[FeF”
4094: b4                           .dd1    $b4
4095: 46                           .dd1    $46
4096: 12                           .dd1    $12
4097: 47                           .dd1    $47
4098: 13                           .dd1    $13
4099: 47                           .dd1    $47
409a: 5e                           .dd1    $5e
409b: 47                           .dd1    $47
409c: a9                           .dd1    $a9
409d: 47                           .dd1    $47
409e: db                           .dd1    $db
409f: 47 26 48 2c+                 .str    “G&H,HtH”
40a6: b2                           .dd1    $b2
40a7: 48                           .dd1    $48
40a8: e8                           .dd1    $e8
40a9: 48 2d 49 59+                 .str    “H-IYIqI”
40b0: 9c                           .dd1    $9c
40b1: 49                           .dd1    $49
40b2: d0                           .dd1    $d0
40b3: 49                           .dd1    $49
40b4: ec                           .dd1    $ec
40b5: 49                           .dd1    $49
40b6: ed                           .dd1    $ed
40b7: 49                           .dd1    $49
40b8: 12                           .dd1    $12
40b9: 4a 37 4a 4b+                 .str    “J7JKJ_J”
40c0: b0                           .dd1    $b0
40c1: 4a                           .dd1    $4a
40c2: d1                           .dd1    $d1
40c3: 4a                           .dd1    $4a
40c4: f2                           .dd1    $f2
40c5: 4a                           .dd1    $4a
40c6: 13                           .dd1    $13
40c7: 4b 34 4b 55+                 .str    “K4KUKtK”
40ce: a5                           .dd1    $a5
40cf: 4b                           .dd1    $4b
40d0: d6                           .dd1    $d6
40d1: 4b                           .dd1    $4b
40d2: f7                           .dd1    $f7
40d3: 4b                           .dd1    $4b
40d4: 18                           .dd1    $18
40d5: 4c                           .dd1    $4c
40d6: 1f                           .dd1    $1f
40d7: 4c 26 4c 5f+                 .str    “L&L_L”
40dc: 98                           .dd1    $98
40dd: 4c                           .dd1    $4c
40de: cd                           .dd1    $cd
40df: 4c                           .dd1    $4c
40e0: d7                           .dd1    $d7
40e1: 4c                           .dd1    $4c
40e2: 19                           .dd1    $19
40e3: 4d                           .dd1    $4d
40e4: 5b                           .dd1    $5b
40e5: 4d                           .dd1    $4d
40e6: 89                           .dd1    $89
40e7: 4d                           .dd1    $4d
40e8: b7                           .dd1    $b7
40e9: 4d                           .dd1    $4d
40ea: 53                           .dd1    $53
40eb: 4f                           .dd1    $4f
40ec: a9                           .dd1    $a9
40ed: 4f                           .dd1    $4f
40ee: ff                           .dd1    $ff
40ef: 4f                           .dd1    $4f
40f0: ff                           .dd1    $ff
40f1: 4f                           .dd1    $4f
40f2: ff                           .dd1    $ff
40f3: 4f                           .dd1    $4f
40f4: ff                           .dd1    $ff
40f5: 4f                           .dd1    $4f
40f6: 00                           .dd1    $00
40f7: 50                           .dd1    $50
40f8: 10                           .dd1    $10
40f9: 50 20 50 3e+                 .str    “P P>Q”
40fe: 00                           .dd1    $00
40ff: 00                           .dd1    $00
4100: 94                           .dd1    $94
4101: 14                           .dd1    $14
4102: 00                           .dd1    $00
4103: 20                           .dd1    $20
4104: ff                           .dd1    $ff
4105: 00                           .dd1    $00
4106: 86                           .dd1    $86
4107: 1d                           .dd1    $1d
4108: e0                           .dd1    $e0
4109: 53 43 4f 52+                 .str    “SCORE ”
410f: ff                           .dd1    $ff
4110: 06                           .dd1    $06
4111: 1e                           .dd1    $1e
4112: e0                           .dd1    $e0
4113: 4c 49 4e 45+                 .str    “LINES ”
4119: ff                           .dd1    $ff
411a: 82                           .dd1    $82
411b: 10                           .dd1    $10
411c: c0                           .dd1    $c0
411d: 4e 45 58 54                  .str    “NEXT”
4121: ff                           .dd1    $ff
4122: 00                           .dd1    $00
4123: b6                           .dd1    $b6
4124: 1d                           .dd1    $1d
4125: f0                           .dd1    $f0
4126: 53 43 4f 52+                 .str    “SCORE ”
412c: ff                           .dd1    $ff
412d: 36                           .dd1    $36
412e: 1e                           .dd1    $1e
412f: f0                           .dd1    $f0
4130: 4c 49 4e 45+                 .str    “LINES ”
4136: ff                           .dd1    $ff
4137: cc                           .dd1    $cc
4138: 10                           .dd1    $10
4139: d0                           .dd1    $d0
413a: 4e 45 58 54                  .str    “NEXT”
413e: ff                           .dd1    $ff
413f: 00                           .dd1    $00
4140: a0                           .dd1    $a0
4141: 16                           .dd1    $16
4142: b0                           .dd1    $b0
4143: 20 20 20 20+                 .str    “          ”
414d: ff                           .dd1    $ff
414e: 20                           .dd1    $20
414f: 17                           .dd1    $17
4150: b0                           .dd1    $b0
4151: 20 20 20 20+                 .str    “          ”
415b: ff                           .dd1    $ff
415c: a0                           .dd1    $a0
415d: 17                           .dd1    $17
415e: b0                           .dd1    $b0
415f: 20 20 20 20+                 .str    “          ”
4169: ff                           .dd1    $ff
416a: 20                           .dd1    $20
416b: 18                           .dd1    $18
416c: b0                           .dd1    $b0
416d: 20 20 20 20+                 .str    “          ”
4177: ff                           .dd1    $ff
4178: a0                           .dd1    $a0
4179: 18                           .dd1    $18
417a: b0                           .dd1    $b0
417b: 20 20 20 20+                 .str    “          ”
4185: ff                           .dd1    $ff
4186: 20                           .dd1    $20
4187: 19                           .dd1    $19
4188: b0                           .dd1    $b0
4189: 20 20 20 20+                 .str    “          ”
4193: ff                           .dd1    $ff
4194: a0                           .dd1    $a0
4195: 19                           .dd1    $19
4196: b0                           .dd1    $b0
4197: 20 20 20 20+                 .str    “          ”
41a1: ff                           .dd1    $ff
41a2: 00                           .dd1    $00
41a3: a2                           .dd1    $a2
41a4: 16                           .dd1    $16
41a5: b0                           .dd1    $b0
41a6: 43 4f 4d 50+                 .str    “COMPLETE”
41ae: ff                           .dd1    $ff
41af: a2                           .dd1    $a2
41b0: 17                           .dd1    $17
41b1: b0                           .dd1    $b0
41b2: 32 30 20 4c+                 .str    “20 LINES”
41ba: ff                           .dd1    $ff
41bb: a2                           .dd1    $a2
41bc: 18                           .dd1    $18
41bd: b0                           .dd1    $b0
41be: 54 4f 20 47+                 .str    “TO GO TO”
41c6: ff                           .dd1    $ff
41c7: a0                           .dd1    $a0
41c8: 19                           .dd1    $19
41c9: b0                           .dd1    $b0
41ca: 4e 45 58 54+                 .str    “NEXT ROUND”
41d4: ff                           .dd1    $ff
41d5: 00                           .dd1    $00
41d6: a2                           .dd1    $a2
41d7: 16                           .dd1    $16
41d8: b0                           .dd1    $b0
41d9: 42 4f 4e 55+                 .str    “BONUS FOR”
41e2: ff                           .dd1    $ff
41e3: 24                           .dd1    $24
41e4: 17                           .dd1    $17
41e5: b0                           .dd1    $b0
41e6: 20 4c 4f 57                  .str    “ LOW”
41ea: ff                           .dd1    $ff
41eb: a4                           .dd1    $a4
41ec: 17                           .dd1    $17
41ed: b0                           .dd1    $b0
41ee: 50 55 5a 5a+                 .str    “PUZZLE”
41f4: ff                           .dd1    $ff
41f5: 00                           .dd1    $00
41f6: 26                           .dd1    $26
41f7: 18                           .dd1    $18
41f8: b0                           .dd1    $b0
41f9: 4c 49 4e 45+                 .str    “LINES”
41fe: ff                           .dd1    $ff
41ff: 26                           .dd1    $26
4200: 19                           .dd1    $19
4201: b0                           .dd1    $b0
4202: 4c 45 46 54                  .str    “LEFT”
4206: ff                           .dd1    $ff
4207: 00                           .dd1    $00
4208: a0                           .dd1    $a0
4209: 16                           .dd1    $16
420a: b0                           .dd1    $b0
420b: 44 49 46 46+                 .str    “DIFFICULTY”
4215: ff                           .dd1    $ff
4216: a0                           .dd1    $a0
4217: 17                           .dd1    $17
4218: b0                           .dd1    $b0
4219: 49 4e 43 52+                 .str    “INCREASING”
4223: ff                           .dd1    $ff
4224: 20                           .dd1    $20
4225: 19                           .dd1    $19
4226: b0                           .dd1    $b0
4227: 47 4f 4f 44+                 .str    “GOOD LUCK”
4230: ff                           .dd1    $ff
4231: 00                           .dd1    $00
4232: 20                           .dd1    $20
4233: 17                           .dd1    $17
4234: b0                           .dd1    $b0
4235: 20 4e 4f 57+                 .str    “ NOW TRY”
423d: ff                           .dd1    $ff
423e: 20                           .dd1    $20
423f: 18                           .dd1    $18
4240: b0                           .dd1    $b0
4241: 20 20 20 54+                 .str    “   THIS”
4248: ff                           .dd1    $ff
4249: 20                           .dd1    $20
424a: 19                           .dd1    $19
424b: b0                           .dd1    $b0
424c: 20 20 52 4f+                 .str    “  ROUND”
4253: ff                           .dd1    $ff
4254: 00                           .dd1    $00
4255: 88                           .dd1    $88
4256: 12                           .dd1    $12
4257: b0                           .dd1    $b0
4258: 25 26 26 26+                 .str    “%&&&&&&&&'”
4262: ff                           .dd1    $ff
4263: 08                           .dd1    $08
4264: 13                           .dd1    $13
4265: b0                           .dd1    $b0
4266: 28 50 52 45+                 .str    “(PREPARE )”
4270: ff                           .dd1    $ff
4271: 88                           .dd1    $88
4272: 13                           .dd1    $13
4273: b0                           .dd1    $b0
4274: 28 20 20 46+                 .str    “(  FOR   )”
427e: ff                           .dd1    $ff
427f: 08                           .dd1    $08
4280: 14                           .dd1    $14
4281: b0                           .dd1    $b0
4282: 28 20 42 4f+                 .str    “( BONUS  )”
428c: ff                           .dd1    $ff
428d: 88                           .dd1    $88
428e: 14                           .dd1    $14
428f: b0                           .dd1    $b0
4290: 28 20 52 4f+                 .str    “( ROUND  )”
429a: ff                           .dd1    $ff
429b: 08                           .dd1    $08
429c: 15                           .dd1    $15
429d: b0                           .dd1    $b0
429e: 2a 2b 2b 2b+                 .str    “*++++++++,”
42a8: ff                           .dd1    $ff
42a9: 00                           .dd1    $00
42aa: b8                           .dd1    $b8
42ab: 12                           .dd1    $12
42ac: b0                           .dd1    $b0
42ad: 25 26 26 26+                 .str    “%&&&&&&&&'”
42b7: ff                           .dd1    $ff
42b8: 38                           .dd1    $38
42b9: 13                           .dd1    $13
42ba: b0                           .dd1    $b0
42bb: 28 50 52 45+                 .str    “(PREPARE )”
42c5: ff                           .dd1    $ff
42c6: b8                           .dd1    $b8
42c7: 13                           .dd1    $13
42c8: b0                           .dd1    $b0
42c9: 28 20 20 46+                 .str    “(  FOR   )”
42d3: ff                           .dd1    $ff
42d4: 38                           .dd1    $38
42d5: 14                           .dd1    $14
42d6: b0                           .dd1    $b0
42d7: 28 20 42 4f+                 .str    “( BONUS  )”
42e1: ff                           .dd1    $ff
42e2: b8                           .dd1    $b8
42e3: 14                           .dd1    $14
42e4: b0                           .dd1    $b0
42e5: 28 20 52 4f+                 .str    “( ROUND  )”
42ef: ff                           .dd1    $ff
42f0: 38                           .dd1    $38
42f1: 15                           .dd1    $15
42f2: b0                           .dd1    $b0
42f3: 2a 2b 2b 2b+                 .str    “*++++++++,”
42fd: ff                           .dd1    $ff
42fe: 00                           .dd1    $00
42ff: 00                           .dd1    $00
4300: 88                           .dd1    $88
4301: 12                           .dd1    $12
4302: b0                           .dd1    $b0
4303: 25 26 26 26+                 .str    “%&&&&&&&&'”
430d: ff                           .dd1    $ff
430e: 08                           .dd1    $08
430f: 13                           .dd1    $13
4310: b0                           .dd1    $b0
4311: 28 20 20 20+                 .str    “(        )”
431b: ff                           .dd1    $ff
431c: 88                           .dd1    $88
431d: 13                           .dd1    $13
431e: b0                           .dd1    $b0
431f: 28 20 20 20+                 .str    “(        )”
4329: ff                           .dd1    $ff
432a: 08                           .dd1    $08
432b: 14                           .dd1    $14
432c: b0                           .dd1    $b0
432d: 28 20 20 20+                 .str    “(        )”
4337: ff                           .dd1    $ff
4338: 88                           .dd1    $88
4339: 14                           .dd1    $14
433a: b0                           .dd1    $b0
433b: 28 20 20 20+                 .str    “(        )”
4345: ff                           .dd1    $ff
4346: 08                           .dd1    $08
4347: 15                           .dd1    $15
4348: b0                           .dd1    $b0
4349: 2a 2b 2b 2b+                 .str    “*++++++++,”
4353: ff                           .dd1    $ff
4354: 00                           .dd1    $00
4355: b8                           .dd1    $b8
4356: 12                           .dd1    $12
4357: b0                           .dd1    $b0
4358: 25 26 26 26+                 .str    “%&&&&&&&&'”
4362: ff                           .dd1    $ff
4363: 38                           .dd1    $38
4364: 13                           .dd1    $13
4365: b0                           .dd1    $b0
4366: 28 20 20 20+                 .str    “(        )”
4370: ff                           .dd1    $ff
4371: b8                           .dd1    $b8
4372: 13                           .dd1    $13
4373: b0                           .dd1    $b0
4374: 28 20 20 20+                 .str    “(        )”
437e: ff                           .dd1    $ff
437f: 38                           .dd1    $38
4380: 14                           .dd1    $14
4381: b0                           .dd1    $b0
4382: 28 20 20 20+                 .str    “(        )”
438c: ff                           .dd1    $ff
438d: b8                           .dd1    $b8
438e: 14                           .dd1    $14
438f: b0                           .dd1    $b0
4390: 28 20 20 20+                 .str    “(        )”
439a: ff                           .dd1    $ff
439b: 38                           .dd1    $38
439c: 15                           .dd1    $15
439d: b0                           .dd1    $b0
439e: 2a 2b 2b 2b+                 .str    “*++++++++,”
43a8: ff                           .dd1    $ff
43a9: 00                           .dd1    $00
43aa: 00                           .dd1    $00
43ab: 20                           .dd1    $20
43ac: 17                           .dd1    $17
43ad: b0                           .dd1    $b0
43ae: 20 20 54 52+                 .str    “  TRY TO”
43b6: ff                           .dd1    $ff
43b7: a0                           .dd1    $a0
43b8: 17                           .dd1    $17
43b9: b0                           .dd1    $b0
43ba: 20 20 20 57+                 .str    “   WORK”
43c1: ff                           .dd1    $ff
43c2: 20                           .dd1    $20
43c3: 18                           .dd1    $18
43c4: b0                           .dd1    $b0
43c5: 20 20 41 52+                 .str    “  AROUND”
43cd: ff                           .dd1    $ff
43ce: a0                           .dd1    $a0
43cf: 18                           .dd1    $18
43d0: b0                           .dd1    $b0
43d1: 20 20 54 48+                 .str    “  THESE”
43d8: ff                           .dd1    $ff
43d9: 20                           .dd1    $20
43da: 19                           .dd1    $19
43db: b0                           .dd1    $b0
43dc: 20 20 42 52+                 .str    “  BRICKS”
43e4: ff                           .dd1    $ff
43e5: 00                           .dd1    $00
43e6: 88                           .dd1    $88
43e7: 12                           .dd1    $12
43e8: b0                           .dd1    $b0
43e9: 25 26 26 26+                 .str    “%&&&&&&&&'”
43f3: ff                           .dd1    $ff
43f4: 08                           .dd1    $08
43f5: 13                           .dd1    $13
43f6: b0                           .dd1    $b0
43f7: 28 20 45 4e+                 .str    “( END OF )”
4401: ff                           .dd1    $ff
4402: 88                           .dd1    $88
4403: 13                           .dd1    $13
4404: b0                           .dd1    $b0
4405: 28 20 42 4f+                 .str    “( BONUS  )”
440f: ff                           .dd1    $ff
4410: 08                           .dd1    $08
4411: 14                           .dd1    $14
4412: b0                           .dd1    $b0
4413: 28 20 52 4f+                 .str    “( ROUND  )”
441d: ff                           .dd1    $ff
441e: 88                           .dd1    $88
441f: 14                           .dd1    $14
4420: b0                           .dd1    $b0
4421: 2a 2b 2b 2b+                 .str    “*++++++++,”
442b: ff                           .dd1    $ff
442c: 00                           .dd1    $00
442d: b8                           .dd1    $b8
442e: 12                           .dd1    $12
442f: b0                           .dd1    $b0
4430: 25 26 26 26+                 .str    “%&&&&&&&&'”
443a: ff                           .dd1    $ff
443b: 38                           .dd1    $38
443c: 13                           .dd1    $13
443d: b0                           .dd1    $b0
443e: 28 20 45 4e+                 .str    “( END OF )”
4448: ff                           .dd1    $ff
4449: b8                           .dd1    $b8
444a: 13                           .dd1    $13
444b: b0                           .dd1    $b0
444c: 28 20 42 4f+                 .str    “( BONUS  )”
4456: ff                           .dd1    $ff
4457: 38                           .dd1    $38
4458: 14                           .dd1    $14
4459: b0                           .dd1    $b0
445a: 28 20 52 4f+                 .str    “( ROUND  )”
4464: ff                           .dd1    $ff
4465: b8                           .dd1    $b8
4466: 14                           .dd1    $14
4467: b0                           .dd1    $b0
4468: 2a 2b 2b 2b+                 .str    “*++++++++,”
4472: ff                           .dd1    $ff
4473: 00                           .dd1    $00
4474: 00                           .dd1    $00
4475: a0                           .dd1    $a0
4476: 16                           .dd1    $16
4477: b0                           .dd1    $b0
4478: 57 41 54 43+                 .str    “WATCH OUT”
4481: ff                           .dd1    $ff
4482: a6                           .dd1    $a6
4483: 17                           .dd1    $17
4484: b0                           .dd1    $b0
4485: 46                           .dd1    $46
4486: 4f                           .dd1    $4f
4487: 52                           .dd1    $52
4488: ff                           .dd1    $ff
4489: a4                           .dd1    $a4
448a: 18                           .dd1    $18
448b: b0                           .dd1    $b0
448c: 41 44 44 45+                 .str    “ADDED”
4491: ff                           .dd1    $ff
4492: a4                           .dd1    $a4
4493: 19                           .dd1    $19
4494: b0                           .dd1    $b0
4495: 42 52 49 43+                 .str    “BRICKS”
449b: ff                           .dd1    $ff
449c: 00                           .dd1    $00
449d: 20                           .dd1    $20
449e: 17                           .dd1    $17
449f: b0                           .dd1    $b0
44a0: 42 45 57 41+                 .str    “BEWARE OF”
44a9: ff                           .dd1    $ff
44aa: 20                           .dd1    $20
44ab: 18                           .dd1    $18
44ac: b0                           .dd1    $b0
44ad: 41 44 56 41+                 .str    “ADVANCING”
44b6: ff                           .dd1    $ff
44b7: 20                           .dd1    $20
44b8: 19                           .dd1    $19
44b9: b0                           .dd1    $b0
44ba: 20 20 4c 49+                 .str    “  LINES”
44c1: ff                           .dd1    $ff
44c2: 00                           .dd1    $00
44c3: 20                           .dd1    $20
44c4: 17                           .dd1    $17
44c5: b0                           .dd1    $b0
44c6: 20 42 45 53+                 .str    “ BEST”
44cb: ff                           .dd1    $ff
44cc: 20                           .dd1    $20
44cd: 18                           .dd1    $18
44ce: b0                           .dd1    $b0
44cf: 20 50 4c 41+                 .str    “ PLAYERS”
44d7: ff                           .dd1    $ff
44d8: 20                           .dd1    $20
44d9: 19                           .dd1    $19
44da: b0                           .dd1    $b0
44db: 20 49 4e 49+                 .str    “ INITIALS”
44e4: ff                           .dd1    $ff
44e5: 00                           .dd1    $00
44e6: 20                           .dd1    $20
44e7: 17                           .dd1    $17
44e8: b0                           .dd1    $b0
44e9: 20 4e 55 4d+                 .str    “ NUMBER 2”
44f2: ff                           .dd1    $ff
44f3: 20                           .dd1    $20
44f4: 18                           .dd1    $18
44f5: b0                           .dd1    $b0
44f6: 20 50 4c 41+                 .str    “ PLAYERS”
44fe: ff                           .dd1    $ff
44ff: 20                           .dd1    $20
4500: 19                           .dd1    $19
4501: b0                           .dd1    $b0
4502: 20 49 4e 49+                 .str    “ INITIALS”
450b: ff                           .dd1    $ff
450c: 00                           .dd1    $00
450d: 20                           .dd1    $20
450e: 17                           .dd1    $17
450f: b0                           .dd1    $b0
4510: 20 4e 55 4d+                 .str    “ NUMBER 3”
4519: ff                           .dd1    $ff
451a: 20                           .dd1    $20
451b: 18                           .dd1    $18
451c: b0                           .dd1    $b0
451d: 20 50 4c 41+                 .str    “ PLAYERS”
4525: ff                           .dd1    $ff
4526: 20                           .dd1    $20
4527: 19                           .dd1    $19
4528: b0                           .dd1    $b0
4529: 20 49 4e 49+                 .str    “ INITIALS”
4532: ff                           .dd1    $ff
4533: 00                           .dd1    $00
4534: 00                           .dd1    $00
4535: a0                           .dd1    $a0
4536: 17                           .dd1    $17
4537: b0                           .dd1    $b0
4538: 20 20 20 59+                 .str    “   YOU”
453e: ff                           .dd1    $ff
453f: a0                           .dd1    $a0
4540: 18                           .dd1    $18
4541: b0                           .dd1    $b0
4542: 20 20 44 49+                 .str    “  DID IT”
454a: ff                           .dd1    $ff
454b: 00                           .dd1    $00
454c: 82                           .dd1    $82
454d: 10                           .dd1    $10
454e: 90                           .dd1    $90
454f: 20 20 59 4f+                 .str    “  YOU DID IT”
455b: ff                           .dd1    $ff
455c: 00                           .dd1    $00
455d: b6                           .dd1    $b6
455e: 10                           .dd1    $10
455f: 90                           .dd1    $90
4560: 20 20 20 59+                 .str    “   YOU DID IT”
456d: ff                           .dd1    $ff
456e: 00                           .dd1    $00
456f: 02                           .dd1    $02
4570: 10                           .dd1    $10
4571: b0                           .dd1    $b0
4572: 25 26 26 26+                 .str    “%&&&&&&&&&&&'”
457f: ff                           .dd1    $ff
4580: 82                           .dd1    $82
4581: 10                           .dd1    $10
4582: b0                           .dd1    $b0
4583: 28 20 46 49+                 .str    “( FINISHING )”
4590: ff                           .dd1    $ff
4591: 02                           .dd1    $02
4592: 11                           .dd1    $11
4593: b0                           .dd1    $b0
4594: 28 46 49 52+                 .str    “(FIRST BONUS)”
45a1: ff                           .dd1    $ff
45a2: 82                           .dd1    $82
45a3: 11                           .dd1    $11
45a4: b0                           .dd1    $b0
45a5: 28 20 20 49+                 .str    “(  IS 2000  )”
45b2: ff                           .dd1    $ff
45b3: 02                           .dd1    $02
45b4: 12                           .dd1    $12
45b5: b0                           .dd1    $b0
45b6: 2a 2b 2b 2b+                 .str    “*+++++++++++,”
45c3: ff                           .dd1    $ff
45c4: 00                           .dd1    $00
45c5: 38                           .dd1    $38
45c6: 10                           .dd1    $10
45c7: b0                           .dd1    $b0
45c8: 25 26 26 26+                 .str    “%&&&&&&&&&&&'”
45d5: ff                           .dd1    $ff
45d6: b8                           .dd1    $b8
45d7: 10                           .dd1    $10
45d8: b0                           .dd1    $b0
45d9: 28 20 46 49+                 .str    “( FINISHING )”
45e6: ff                           .dd1    $ff
45e7: 38                           .dd1    $38
45e8: 11                           .dd1    $11
45e9: b0                           .dd1    $b0
45ea: 28 46 49 52+                 .str    “(FIRST BONUS)”
45f7: ff                           .dd1    $ff
45f8: b8                           .dd1    $b8
45f9: 11                           .dd1    $11
45fa: b0                           .dd1    $b0
45fb: 28 20 20 49+                 .str    “(  IS 2000  )”
4608: ff                           .dd1    $ff
4609: 38                           .dd1    $38
460a: 12                           .dd1    $12
460b: b0                           .dd1    $b0
460c: 2a 2b 2b 2b+                 .str    “*+++++++++++,”
4619: ff                           .dd1    $ff
461a: 00                           .dd1    $00
461b: 84                           .dd1    $84
461c: 10                           .dd1    $10
461d: 90                           .dd1    $90
461e: 42 4f 4e 55+                 .str    “BONUS FOR”
4627: ff                           .dd1    $ff
4628: 06                           .dd1    $06
4629: 11                           .dd1    $11
462a: 90                           .dd1    $90
462b: 20 4c 4f 57                  .str    “ LOW”
462f: ff                           .dd1    $ff
4630: 86                           .dd1    $86
4631: 11                           .dd1    $11
4632: 90                           .dd1    $90
4633: 50 55 5a 5a+                 .str    “PUZZLE”
4639: ff                           .dd1    $ff
463a: 00                           .dd1    $00
463b: ba                           .dd1    $ba
463c: 10                           .dd1    $10
463d: 90                           .dd1    $90
463e: 42 4f 4e 55+                 .str    “BONUS FOR”
4647: ff                           .dd1    $ff
4648: 3a                           .dd1    $3a
4649: 11                           .dd1    $11
464a: 90                           .dd1    $90
464b: 20 4c 4f 57                  .str    “ LOW”
464f: ff                           .dd1    $ff
4650: ba                           .dd1    $ba
4651: 11                           .dd1    $11
4652: 90                           .dd1    $90
4653: 50 55 5a 5a+                 .str    “PUZZLE”
4659: ff                           .dd1    $ff
465a: 00                           .dd1    $00
465b: bc                           .dd1    $bc
465c: 13                           .dd1    $13
465d: 90                           .dd1    $90
465e: 53 54 41 54+                 .str    “STATS”
4663: ff                           .dd1    $ff
4664: 00                           .dd1    $00
4665: 14                           .dd1    $14
4666: 10                           .dd1    $10
4667: b0                           .dd1    $b0
4668: 25 26 26 26+                 .str    “%&&&&&&&&&&&&&&&&&&&&'”
467e: ff                           .dd1    $ff
467f: 94                           .dd1    $94
4680: 10                           .dd1    $10
4681: b0                           .dd1    $b0
4682: 28 50 52 45+                 .str    “(PRESS 1 PLAYER START)”
4698: ff                           .dd1    $ff
4699: 14                           .dd1    $14
469a: 11                           .dd1    $11
469b: b0                           .dd1    $b0
469c: 2a 2b 2b 2b+                 .str    “*++++++++++++++++++++,”
46b2: ff                           .dd1    $ff
46b3: 00                           .dd1    $00
46b4: 10                           .dd1    $10
46b5: 10                           .dd1    $10
46b6: b0                           .dd1    $b0
46b7: 25 26 26 26+                 .str    “%&&&&&&&&&&&&&&&&&&&&&&&&&'”
46d2: ff                           .dd1    $ff
46d3: 90                           .dd1    $90
46d4: 10                           .dd1    $10
46d5: b0                           .dd1    $b0
46d6: 28 50 52 45+                 .str    “(PRESS 1 OR 2 PLAYER START)”
46f1: ff                           .dd1    $ff
46f2: 10                           .dd1    $10
46f3: 11                           .dd1    $11
46f4: b0                           .dd1    $b0
46f5: 2a 2b 2b 2b+                 .str    “*+++++++++++++++++++++++++,”
4710: ff                           .dd1    $ff
4711: 00                           .dd1    $00
4712: 00                           .dd1    $00
4713: 12                           .dd1    $12
4714: 13                           .dd1    $13
4715: 90                           .dd1    $90
4716: 61                           .dd1    $61
4717: 60                           .dd1    $60
4718: ff                           .dd1    $ff
4719: 96                           .dd1    $96
471a: 13                           .dd1    $13
471b: 90                           .dd1    $90
471c: 5f                           .dd1    $5f
471d: ff                           .dd1    $ff
471e: 16                           .dd1    $16
471f: 14                           .dd1    $14
4720: 90                           .dd1    $90
4721: 5e                           .dd1    $5e
4722: ff                           .dd1    $ff
4723: 0e                           .dd1    $0e
4724: 15                           .dd1    $15
4725: 90                           .dd1    $90
4726: 50 3b 45 53+                 .str    “P;ESS”
472b: ff                           .dd1    $ff
472c: 0c                           .dd1    $0c
472d: 16                           .dd1    $16
472e: 90                           .dd1    $90
472f: 42 55 54 54+                 .str    “BUTTON”
4735: ff                           .dd1    $ff
4736: 10                           .dd1    $10
4737: 17                           .dd1    $17
4738: 90                           .dd1    $90
4739: 54                           .dd1    $54
473a: 4f                           .dd1    $4f
473b: ff                           .dd1    $ff
473c: 0c                           .dd1    $0c
473d: 18                           .dd1    $18
473e: 90                           .dd1    $90
473f: 3b 4f 54 41+                 .str    “;OTATE”
4745: ff                           .dd1    $ff
4746: 0c                           .dd1    $0c
4747: 19                           .dd1    $19
4748: 90                           .dd1    $90
4749: 50 49 45 43+                 .str    “PIECE”
474e: ff                           .dd1    $ff
474f: 08                           .dd1    $08
4750: 1a                           .dd1    $1a
4751: 90                           .dd1    $90
4752: 39 30 20 44+                 .str    “90 DEG;EES”
475c: ff                           .dd1    $ff
475d: 00                           .dd1    $00
475e: 92                           .dd1    $92
475f: 13                           .dd1    $13
4760: 90                           .dd1    $90
4761: 61                           .dd1    $61
4762: 60                           .dd1    $60
4763: ff                           .dd1    $ff
4764: 16                           .dd1    $16
4765: 14                           .dd1    $14
4766: 90                           .dd1    $90
4767: 5f                           .dd1    $5f
4768: ff                           .dd1    $ff
4769: 96                           .dd1    $96
476a: 14                           .dd1    $14
476b: 90                           .dd1    $90
476c: 5e                           .dd1    $5e
476d: ff                           .dd1    $ff
476e: 0e                           .dd1    $0e
476f: 16                           .dd1    $16
4770: 90                           .dd1    $90
4771: 3b 4f 54 41+                 .str    “;OTATE”
4777: ff                           .dd1    $ff
4778: 0e                           .dd1    $0e
4779: 17                           .dd1    $17
477a: 90                           .dd1    $90
477b: 50 49 45 43+                 .str    “PIECE”
4780: ff                           .dd1    $ff
4781: 10                           .dd1    $10
4782: 18                           .dd1    $18
4783: 90                           .dd1    $90
4784: 54                           .dd1    $54
4785: 4f                           .dd1    $4f
4786: ff                           .dd1    $ff
4787: 0e                           .dd1    $0e
4788: 19                           .dd1    $19
4789: 90                           .dd1    $90
478a: 46                           .dd1    $46
478b: 49                           .dd1    $49
478c: 54                           .dd1    $54
478d: ff                           .dd1    $ff
478e: 0e                           .dd1    $0e
478f: 1a                           .dd1    $1a
4790: 90                           .dd1    $90
4791: 48 45 52 45+                 .str    “HERE[[\”
4798: ff                           .dd1    $ff
4799: 9a                           .dd1    $9a
479a: 1a                           .dd1    $1a
479b: 90                           .dd1    $90
479c: 5d                           .dd1    $5d
479d: ff                           .dd1    $ff
479e: 1a                           .dd1    $1a
479f: 1b                           .dd1    $1b
47a0: 90                           .dd1    $90
47a1: 5d                           .dd1    $5d
47a2: ff                           .dd1    $ff
47a3: 9a                           .dd1    $9a
47a4: 1b                           .dd1    $1b
47a5: 90                           .dd1    $90
47a6: 5d                           .dd1    $5d
47a7: ff                           .dd1    $ff
47a8: 00                           .dd1    $00
47a9: 12                           .dd1    $12
47aa: 14                           .dd1    $14
47ab: 90                           .dd1    $90
47ac: 61                           .dd1    $61
47ad: 60                           .dd1    $60
47ae: ff                           .dd1    $ff
47af: 96                           .dd1    $96
47b0: 14                           .dd1    $14
47b1: 90                           .dd1    $90
47b2: 5f                           .dd1    $5f
47b3: ff                           .dd1    $ff
47b4: 16                           .dd1    $16
47b5: 15                           .dd1    $15
47b6: 90                           .dd1    $90
47b7: 5e                           .dd1    $5e
47b8: ff                           .dd1    $ff
47b9: 0c                           .dd1    $0c
47ba: 17                           .dd1    $17
47bb: 90                           .dd1    $90
47bc: 3b 4f 54 41+                 .str    “;OTATE”
47c2: ff                           .dd1    $ff
47c3: 0e                           .dd1    $0e
47c4: 18                           .dd1    $18
47c5: 90                           .dd1    $90
47c6: 4f                           .dd1    $4f
47c7: 4e                           .dd1    $4e
47c8: 45                           .dd1    $45
47c9: ff                           .dd1    $ff
47ca: 0e                           .dd1    $0e
47cb: 19                           .dd1    $19
47cc: 90                           .dd1    $90
47cd: 4d 4f 3b 45                  .str    “MO;E”
47d1: ff                           .dd1    $ff
47d2: 0e                           .dd1    $0e
47d3: 1a                           .dd1    $1a
47d4: 90                           .dd1    $90
47d5: 54 49 4d 45                  .str    “TIME”
47d9: ff                           .dd1    $ff
47da: 00                           .dd1    $00
47db: 0a                           .dd1    $0a
47dc: 13                           .dd1    $13
47dd: 90                           .dd1    $90
47de: 4e 4f 57 20+                 .str    “NOW USE”
47e5: ff                           .dd1    $ff
47e6: 0a                           .dd1    $0a
47e7: 14                           .dd1    $14
47e8: 90                           .dd1    $90
47e9: 4a 4f 59 53+                 .str    “JOYSTICK”
47f1: ff                           .dd1    $ff
47f2: 0a                           .dd1    $0a
47f3: 15                           .dd1    $15
47f4: 90                           .dd1    $90
47f5: 54                           .dd1    $54
47f6: 4f                           .dd1    $4f
47f7: ff                           .dd1    $ff
47f8: 0a                           .dd1    $0a
47f9: 18                           .dd1    $18
47fa: 90                           .dd1    $90
47fb: 4d 4f 56 45                  .str    “MOVE”
47ff: ff                           .dd1    $ff
4800: 0a                           .dd1    $0a
4801: 19                           .dd1    $19
4802: 90                           .dd1    $90
4803: 50 49 45 43+                 .str    “PIECE”
4808: ff                           .dd1    $ff
4809: 0a                           .dd1    $0a
480a: 1a                           .dd1    $1a
480b: 90                           .dd1    $90
480c: 48 45 3b 45+                 .str    “HE;E[[[[\”
4815: ff                           .dd1    $ff
4816: 9a                           .dd1    $9a
4817: 1a                           .dd1    $1a
4818: 90                           .dd1    $90
4819: 5d                           .dd1    $5d
481a: ff                           .dd1    $ff
481b: 1a                           .dd1    $1a
481c: 1b                           .dd1    $1b
481d: 90                           .dd1    $90
481e: 5d                           .dd1    $5d
481f: ff                           .dd1    $ff
4820: 9a                           .dd1    $9a
4821: 1b                           .dd1    $1b
4822: 90                           .dd1    $90
4823: 5d                           .dd1    $5d
4824: ff                           .dd1    $ff
4825: 00                           .dd1    $00
4826: 0c                           .dd1    $0c
4827: 13                           .dd1    $13
4828: b0                           .dd1    $b0
4829: 20                           .dd1    $20
482a: ff                           .dd1    $ff
482b: 00                           .dd1    $00
482c: 0e                           .dd1    $0e
482d: 13                           .dd1    $13
482e: 90                           .dd1    $90
482f: 50 55 4c 4c                  .str    “PULL”
4833: ff                           .dd1    $ff
4834: 0c                           .dd1    $0c
4835: 14                           .dd1    $14
4836: 90                           .dd1    $90
4837: 44 4f 57 4e+                 .str    “DOWN ON”
483e: ff                           .dd1    $ff
483f: 0a                           .dd1    $0a
4840: 15                           .dd1    $15
4841: 90                           .dd1    $90
4842: 4a 4f 59 53+                 .str    “JOYSTICK”
484a: ff                           .dd1    $ff
484b: 0c                           .dd1    $0c
484c: 16                           .dd1    $16
484d: 90                           .dd1    $90
484e: 54 4f 20 44+                 .str    “TO D;OP”
4855: ff                           .dd1    $ff
4856: 0c                           .dd1    $0c
4857: 17                           .dd1    $17
4858: 90                           .dd1    $90
4859: 50 49 45 43+                 .str    “PIECE”
485e: ff                           .dd1    $ff
485f: 1a                           .dd1    $1a
4860: 1a                           .dd1    $1a
4861: 90                           .dd1    $90
4862: 5d                           .dd1    $5d
4863: ff                           .dd1    $ff
4864: 9a                           .dd1    $9a
4865: 1a                           .dd1    $1a
4866: 90                           .dd1    $90
4867: 5d                           .dd1    $5d
4868: ff                           .dd1    $ff
4869: 1a                           .dd1    $1a
486a: 1b                           .dd1    $1b
486b: 90                           .dd1    $90
486c: 5d                           .dd1    $5d
486d: ff                           .dd1    $ff
486e: 9a                           .dd1    $9a
486f: 1b                           .dd1    $1b
4870: 90                           .dd1    $90
4871: 5d                           .dd1    $5d
4872: ff                           .dd1    $ff
4873: 00                           .dd1    $00
4874: 0e                           .dd1    $0e
4875: 13                           .dd1    $13
4876: 90                           .dd1    $90
4877: 50 55 4c 4c                  .str    “PULL”
487b: ff                           .dd1    $ff
487c: 0c                           .dd1    $0c
487d: 14                           .dd1    $14
487e: 90                           .dd1    $90
487f: 44 4f 57 4e+                 .str    “DOWN ON”
4886: ff                           .dd1    $ff
4887: 0a                           .dd1    $0a
4888: 15                           .dd1    $15
4889: 90                           .dd1    $90
488a: 4a 4f 59 53+                 .str    “JOYSTICK”
4892: ff                           .dd1    $ff
4893: 0c                           .dd1    $0c
4894: 16                           .dd1    $16
4895: 90                           .dd1    $90
4896: 54 4f 20 44+                 .str    “TO D;OP”
489d: ff                           .dd1    $ff
489e: 0c                           .dd1    $0c
489f: 17                           .dd1    $17
48a0: 90                           .dd1    $90
48a1: 50 49 45 43+                 .str    “PIECE”
48a6: ff                           .dd1    $ff
48a7: 1a                           .dd1    $1a
48a8: 1b                           .dd1    $1b
48a9: 90                           .dd1    $90
48aa: 5d                           .dd1    $5d
48ab: ff                           .dd1    $ff
48ac: 9a                           .dd1    $9a
48ad: 1b                           .dd1    $1b
48ae: 90                           .dd1    $90
48af: 5d                           .dd1    $5d
48b0: ff                           .dd1    $ff
48b1: 00                           .dd1    $00
48b2: 0c                           .dd1    $0c
48b3: 13                           .dd1    $13
48b4: 90                           .dd1    $90
48b5: 47 3b 45 41+                 .str    “G;EATb”
48bb: ff                           .dd1    $ff
48bc: 0c                           .dd1    $0c
48bd: 14                           .dd1    $14
48be: 90                           .dd1    $90
48bf: 20 4f 4e 45+                 .str    “ ONE   ”
48c6: ff                           .dd1    $ff
48c7: 0a                           .dd1    $0a
48c8: 15                           .dd1    $15
48c9: 90                           .dd1    $90
48ca: 20 20 4c 49+                 .str    “  LINE  ”
48d2: ff                           .dd1    $ff
48d3: 0c                           .dd1    $0c
48d4: 16                           .dd1    $16
48d5: 90                           .dd1    $90
48d6: 46 49 4c 4c+                 .str    “FILLED ”
48dd: ff                           .dd1    $ff
48de: 0c                           .dd1    $0c
48df: 17                           .dd1    $17
48e0: 90                           .dd1    $90
48e1: 20 20 20 20+                 .str    “     ”
48e6: ff                           .dd1    $ff
48e7: 00                           .dd1    $00
48e8: 0c                           .dd1    $0c
48e9: 13                           .dd1    $13
48ea: 90                           .dd1    $90
48eb: 46 49 4c 4c+                 .str    “FILLED”
48f1: ff                           .dd1    $ff
48f2: 0e                           .dd1    $0e
48f3: 14                           .dd1    $14
48f4: 90                           .dd1    $90
48f5: 4c 49 4e 45                  .str    “LINE”
48f9: ff                           .dd1    $ff
48fa: 08                           .dd1    $08
48fb: 15                           .dd1    $15
48fc: 90                           .dd1    $90
48fd: 44 49 53 41+                 .str    “DISAPPEA;S”
4907: ff                           .dd1    $ff
4908: 0c                           .dd1    $0c
4909: 16                           .dd1    $16
490a: 90                           .dd1    $90
490b: 20 20 41 4e+                 .str    “  AND ”
4911: ff                           .dd1    $ff
4912: 0e                           .dd1    $0e
4913: 17                           .dd1    $17
4914: 90                           .dd1    $90
4915: 4f 54 48 45+                 .str    “OTHE;”
491a: ff                           .dd1    $ff
491b: 0e                           .dd1    $0e
491c: 18                           .dd1    $18
491d: 90                           .dd1    $90
491e: 4c 49 4e 45+                 .str    “LINES”
4923: ff                           .dd1    $ff
4924: 0e                           .dd1    $0e
4925: 19                           .dd1    $19
4926: 90                           .dd1    $90
4927: 44 3b 4f 50                  .str    “D;OP”
492b: ff                           .dd1    $ff
492c: 00                           .dd1    $00
492d: 0e                           .dd1    $0e
492e: 13                           .dd1    $13
492f: 90                           .dd1    $90
4930: 59 4f 55 3b                  .str    “YOU;”
4934: ff                           .dd1    $ff
4935: 0e                           .dd1    $0e
4936: 14                           .dd1    $14
4937: 90                           .dd1    $90
4938: 47 4f 41 4c                  .str    “GOAL”
493c: ff                           .dd1    $ff
493d: 0c                           .dd1    $0c
493e: 15                           .dd1    $15
493f: 90                           .dd1    $90
4940: 49 53 20 54+                 .str    “IS TO”
4945: ff                           .dd1    $ff
4946: 0e                           .dd1    $0e
4947: 16                           .dd1    $16
4948: 90                           .dd1    $90
4949: 46 49 4c 4c                  .str    “FILL”
494d: ff                           .dd1    $ff
494e: 0c                           .dd1    $0c
494f: 17                           .dd1    $17
4950: 90                           .dd1    $90
4951: 4c 49 4e 45+                 .str    “LINESb”
4957: ff                           .dd1    $ff
4958: 00                           .dd1    $00
4959: a0                           .dd1    $a0
495a: 1b                           .dd1    $1b
495b: a0                           .dd1    $a0
495c: 48 49 47 48+                 .str    “HIGH SCORE”
4966: ff                           .dd1    $ff
4967: 20                           .dd1    $20
4968: 1d                           .dd1    $1d
4969: a0                           .dd1    $a0
496a: 52 4f 55 4e+                 .str    “ROUND”
496f: ff                           .dd1    $ff
4970: 00                           .dd1    $00
4971: 20                           .dd1    $20
4972: 17                           .dd1    $17
4973: b0                           .dd1    $b0
4974: 20 20 20 48+                 .str    “   HOW    ”
497e: ff                           .dd1    $ff
497f: 20                           .dd1    $20
4980: 18                           .dd1    $18
4981: b0                           .dd1    $b0
4982: 20 20 20 54+                 .str    “   TO     ”
498c: ff                           .dd1    $ff
498d: 20                           .dd1    $20
498e: 19                           .dd1    $19
498f: b0                           .dd1    $b0
4990: 20 20 20 50+                 .str    “   PLAY   ”
499a: ff                           .dd1    $ff
499b: 00                           .dd1    $00
499c: 0e                           .dd1    $0e
499d: 13                           .dd1    $13
499e: 90                           .dd1    $90
499f: 50 55 4c 4c                  .str    “PULL”
49a3: ff                           .dd1    $ff
49a4: 0c                           .dd1    $0c
49a5: 14                           .dd1    $14
49a6: 90                           .dd1    $90
49a7: 44 4f 57 4e+                 .str    “DOWN ON”
49ae: ff                           .dd1    $ff
49af: 0a                           .dd1    $0a
49b0: 15                           .dd1    $15
49b1: 90                           .dd1    $90
49b2: 4a 4f 59 53+                 .str    “JOYSTICK”
49ba: ff                           .dd1    $ff
49bb: 0c                           .dd1    $0c
49bc: 16                           .dd1    $16
49bd: 90                           .dd1    $90
49be: 54 4f 20 44+                 .str    “TO D;OP”
49c5: ff                           .dd1    $ff
49c6: 0c                           .dd1    $0c
49c7: 17                           .dd1    $17
49c8: 90                           .dd1    $90
49c9: 50 49 45 43+                 .str    “PIECE”
49ce: ff                           .dd1    $ff
49cf: 00                           .dd1    $00
49d0: 86                           .dd1    $86
49d1: 1d                           .dd1    $1d
49d2: e0                           .dd1    $e0
49d3: 53 43 4f 52+                 .str    “SCORE ”
49d9: ff                           .dd1    $ff
49da: 06                           .dd1    $06
49db: 1e                           .dd1    $1e
49dc: e0                           .dd1    $e0
49dd: 4c 49 4e 45+                 .str    “LINES ”
49e3: ff                           .dd1    $ff
49e4: 82                           .dd1    $82
49e5: 10                           .dd1    $10
49e6: c0                           .dd1    $c0
49e7: 4e 45 58 54                  .str    “NEXT”
49eb: ff                           .dd1    $ff
49ec: 00                           .dd1    $00
49ed: 8c                           .dd1    $8c
49ee: 14                           .dd1    $14
49ef: 90                           .dd1    $90
49f0: 49 4e 53 45+                 .str    “INSERT”
49f6: ff                           .dd1    $ff
49f7: 8e                           .dd1    $8e
49f8: 15                           .dd1    $15
49f9: 90                           .dd1    $90
49fa: 43 4f 49 4e                  .str    “COIN”
49fe: ff                           .dd1    $ff
49ff: 90                           .dd1    $90
4a00: 16                           .dd1    $16
4a01: 90                           .dd1    $90
4a02: 54                           .dd1    $54
4a03: 4f                           .dd1    $4f
4a04: ff                           .dd1    $ff
4a05: 8a                           .dd1    $8a
4a06: 17                           .dd1    $17
4a07: 90                           .dd1    $90
4a08: 43 4f 4e 54+                 .str    “CONTINUE”
4a10: ff                           .dd1    $ff
4a11: 00                           .dd1    $00
4a12: bc                           .dd1    $bc
4a13: 14                           .dd1    $14
4a14: 90                           .dd1    $90
4a15: 49 4e 53 45+                 .str    “INSERT”
4a1b: ff                           .dd1    $ff
4a1c: be                           .dd1    $be
4a1d: 15                           .dd1    $15
4a1e: 90                           .dd1    $90
4a1f: 43 4f 49 4e                  .str    “COIN”
4a23: ff                           .dd1    $ff
4a24: c0                           .dd1    $c0
4a25: 16                           .dd1    $16
4a26: 90                           .dd1    $90
4a27: 54                           .dd1    $54
4a28: 4f                           .dd1    $4f
4a29: ff                           .dd1    $ff
4a2a: ba                           .dd1    $ba
4a2b: 17                           .dd1    $17
4a2c: 90                           .dd1    $90
4a2d: 43 4f 4e 54+                 .str    “CONTINUE”
4a35: ff                           .dd1    $ff
4a36: 00                           .dd1    $00
4a37: 8c                           .dd1    $8c
4a38: 14                           .dd1    $14
4a39: 90                           .dd1    $90
4a3a: 50 52 45 53+                 .str    “PRESS ”
4a40: ff                           .dd1    $ff
4a41: 8c                           .dd1    $8c
4a42: 15                           .dd1    $15
4a43: 90                           .dd1    $90
4a44: 53 54 41 52+                 .str    “START”
4a49: ff                           .dd1    $ff
4a4a: 00                           .dd1    $00
4a4b: bc                           .dd1    $bc
4a4c: 14                           .dd1    $14
4a4d: 90                           .dd1    $90
4a4e: 50 52 45 53+                 .str    “PRESS ”
4a54: ff                           .dd1    $ff
4a55: bc                           .dd1    $bc
4a56: 15                           .dd1    $15
4a57: 90                           .dd1    $90
4a58: 53 54 41 52+                 .str    “START”
4a5d: ff                           .dd1    $ff
4a5e: 00                           .dd1    $00
4a5f: 86                           .dd1    $86
4a60: 1d                           .dd1    $1d
4a61: e0                           .dd1    $e0
4a62: 52 4f 55 4e+                 .str    “ROUND  1”
4a6a: ff                           .dd1    $ff
4a6b: 06                           .dd1    $06
4a6c: 1e                           .dd1    $1e
4a6d: e0                           .dd1    $e0
4a6e: 4e 4f 20 42+                 .str    “NO BONUS”
4a76: ff                           .dd1    $ff
4a77: a2                           .dd1    $a2
4a78: 1d                           .dd1    $1d
4a79: e0                           .dd1    $e0
4a7a: 52 4f 55 4e+                 .str    “ROUND  4”
4a82: ff                           .dd1    $ff
4a83: 1e                           .dd1    $1e
4a84: 1e                           .dd1    $1e
4a85: e0                           .dd1    $e0
4a86: 32 30 30 30+                 .str    “20000  BONUS”
4a92: ff                           .dd1    $ff
4a93: be                           .dd1    $be
4a94: 1d                           .dd1    $1d
4a95: e0                           .dd1    $e0
4a96: 52 4f 55 4e+                 .str    “ROUND  7”
4a9e: ff                           .dd1    $ff
4a9f: 3a                           .dd1    $3a
4aa0: 1e                           .dd1    $1e
4aa1: e0                           .dd1    $e0
4aa2: 34 30 30 30+                 .str    “40000  BONUS”
4aae: ff                           .dd1    $ff
4aaf: 00                           .dd1    $00
4ab0: 86                           .dd1    $86
4ab1: 1d                           .dd1    $1d
4ab2: e0                           .dd1    $e0
4ab3: 20 20 20 49+                 .str    “   INSERT   ”
4abf: ff                           .dd1    $ff
4ac0: 06                           .dd1    $06
4ac1: 1e                           .dd1    $1e
4ac2: e0                           .dd1    $e0
4ac3: 20 20 20 20+                 .str    “    COIN    ”
4acf: ff                           .dd1    $ff
4ad0: 00                           .dd1    $00
4ad1: b6                           .dd1    $b6
4ad2: 1d                           .dd1    $1d
4ad3: f0                           .dd1    $f0
4ad4: 20 20 20 49+                 .str    “   INSERT   ”
4ae0: ff                           .dd1    $ff
4ae1: 36                           .dd1    $36
4ae2: 1e                           .dd1    $1e
4ae3: f0                           .dd1    $f0
4ae4: 20 20 20 20+                 .str    “    COIN    ”
4af0: ff                           .dd1    $ff
4af1: 00                           .dd1    $00
4af2: 86                           .dd1    $86
4af3: 1d                           .dd1    $1d
4af4: e0                           .dd1    $e0
4af5: 20 20 4a 4f+                 .str    “  JOIN IN   ”
4b01: ff                           .dd1    $ff
4b02: 06                           .dd1    $06
4b03: 1e                           .dd1    $1e
4b04: e0                           .dd1    $e0
4b05: 20 20 41 4e+                 .str    “  ANY TIME  ”
4b11: ff                           .dd1    $ff
4b12: 00                           .dd1    $00
4b13: b6                           .dd1    $b6
4b14: 1d                           .dd1    $1d
4b15: f0                           .dd1    $f0
4b16: 20 20 4a 4f+                 .str    “  JOIN IN   ”
4b22: ff                           .dd1    $ff
4b23: 36                           .dd1    $36
4b24: 1e                           .dd1    $1e
4b25: f0                           .dd1    $f0
4b26: 20 20 41 4e+                 .str    “  ANY TIME  ”
4b32: ff                           .dd1    $ff
4b33: 00                           .dd1    $00
4b34: 86                           .dd1    $86
4b35: 1d                           .dd1    $1d
4b36: e0                           .dd1    $e0
4b37: 20 20 20 50+                 .str    “   PRESS    ”
4b43: ff                           .dd1    $ff
4b44: 06                           .dd1    $06
4b45: 1e                           .dd1    $1e
4b46: e0                           .dd1    $e0
4b47: 20 20 20 53+                 .str    “   START    ”
4b53: ff                           .dd1    $ff
4b54: 00                           .dd1    $00
4b55: b6                           .dd1    $b6
4b56: 1d                           .dd1    $1d
4b57: f0                           .dd1    $f0
4b58: 20 20 20 50+                 .str    “   PRESS   ”
4b63: ff                           .dd1    $ff
4b64: 36                           .dd1    $36
4b65: 1e                           .dd1    $1e
4b66: f0                           .dd1    $f0
4b67: 20 20 20 53+                 .str    “   START   ”
4b72: ff                           .dd1    $ff
4b73: 00                           .dd1    $00
4b74: 08                           .dd1    $08
4b75: 10                           .dd1    $10
4b76: b0                           .dd1    $b0
4b77: 25 26 26 26+                 .str    “%&&&&&&'”
4b7f: ff                           .dd1    $ff
4b80: 88                           .dd1    $88
4b81: 10                           .dd1    $10
4b82: b0                           .dd1    $b0
4b83: 28 20 47 41+                 .str    “( GAME )”
4b8b: ff                           .dd1    $ff
4b8c: 08                           .dd1    $08
4b8d: 11                           .dd1    $11
4b8e: b0                           .dd1    $b0
4b8f: 28 20 4f 56+                 .str    “( OVER )”
4b97: ff                           .dd1    $ff
4b98: 88                           .dd1    $88
4b99: 11                           .dd1    $11
4b9a: b0                           .dd1    $b0
4b9b: 2a 2b 2b 2b+                 .str    “*++++++,”
4ba3: ff                           .dd1    $ff
4ba4: 00                           .dd1    $00
4ba5: 38                           .dd1    $38
4ba6: 10                           .dd1    $10
4ba7: b0                           .dd1    $b0
4ba8: 25 26 26 26+                 .str    “%&&&&&&'”
4bb0: ff                           .dd1    $ff
4bb1: b8                           .dd1    $b8
4bb2: 10                           .dd1    $10
4bb3: b0                           .dd1    $b0
4bb4: 28 20 47 41+                 .str    “( GAME )”
4bbc: ff                           .dd1    $ff
4bbd: 38                           .dd1    $38
4bbe: 11                           .dd1    $11
4bbf: b0                           .dd1    $b0
4bc0: 28 20 4f 56+                 .str    “( OVER )”
4bc8: ff                           .dd1    $ff
4bc9: b8                           .dd1    $b8
4bca: 11                           .dd1    $11
4bcb: b0                           .dd1    $b0
4bcc: 2a 2b 2b 2b+                 .str    “*++++++,”
4bd4: ff                           .dd1    $ff
4bd5: 00                           .dd1    $00
4bd6: 86                           .dd1    $86
4bd7: 1d                           .dd1    $1d
4bd8: e0                           .dd1    $e0
4bd9: 20 20 20 20+                 .str    “            ”
4be5: ff                           .dd1    $ff
4be6: 06                           .dd1    $06
4be7: 1e                           .dd1    $1e
4be8: e0                           .dd1    $e0
4be9: 20 20 20 20+                 .str    “            ”
4bf5: ff                           .dd1    $ff
4bf6: 00                           .dd1    $00
4bf7: b6                           .dd1    $b6
4bf8: 1d                           .dd1    $1d
4bf9: f0                           .dd1    $f0
4bfa: 20 20 20 20+                 .str    “            ”
4c06: ff                           .dd1    $ff
4c07: 36                           .dd1    $36
4c08: 1e                           .dd1    $1e
4c09: f0                           .dd1    $f0
4c0a: 20 20 20 20+                 .str    “            ”
4c16: ff                           .dd1    $ff
4c17: 00                           .dd1    $00
4c18: 22                           .dd1    $22
4c19: 17                           .dd1    $17
4c1a: b0                           .dd1    $b0
4c1b: 20                           .dd1    $20
4c1c: 20                           .dd1    $20
4c1d: ff                           .dd1    $ff
4c1e: 00                           .dd1    $00
4c1f: 2e                           .dd1    $2e
4c20: 17                           .dd1    $17
4c21: b0                           .dd1    $b0
4c22: 20                           .dd1    $20
4c23: 20                           .dd1    $20
4c24: ff                           .dd1    $ff
4c25: 00                           .dd1    $00
4c26: 88                           .dd1    $88
4c27: 12                           .dd1    $12
4c28: b0                           .dd1    $b0
4c29: 25 26 26 26+                 .str    “%&&&&&&&&'”
4c33: ff                           .dd1    $ff
4c34: 08                           .dd1    $08
4c35: 13                           .dd1    $13
4c36: b0                           .dd1    $b0
4c37: 28 20 50 4c+                 .str    “( PLEASE )”
4c41: ff                           .dd1    $ff
4c42: 88                           .dd1    $88
4c43: 13                           .dd1    $13
4c44: b0                           .dd1    $b0
4c45: 28 20 20 57+                 .str    “(  WAIT  )”
4c4f: ff                           .dd1    $ff
4c50: 08                           .dd1    $08
4c51: 14                           .dd1    $14
4c52: b0                           .dd1    $b0
4c53: 2a 2b 2b 2b+                 .str    “*++++++++,”
4c5d: ff                           .dd1    $ff
4c5e: 00                           .dd1    $00
4c5f: b8                           .dd1    $b8
4c60: 12                           .dd1    $12
4c61: b0                           .dd1    $b0
4c62: 25 26 26 26+                 .str    “%&&&&&&&&'”
4c6c: ff                           .dd1    $ff
4c6d: 38                           .dd1    $38
4c6e: 13                           .dd1    $13
4c6f: b0                           .dd1    $b0
4c70: 28 20 50 4c+                 .str    “( PLEASE )”
4c7a: ff                           .dd1    $ff
4c7b: b8                           .dd1    $b8
4c7c: 13                           .dd1    $13
4c7d: b0                           .dd1    $b0
4c7e: 28 20 20 57+                 .str    “(  WAIT  )”
4c88: ff                           .dd1    $ff
4c89: 38                           .dd1    $38
4c8a: 14                           .dd1    $14
4c8b: b0                           .dd1    $b0
4c8c: 2a 2b 2b 2b+                 .str    “*++++++++,”
4c96: ff                           .dd1    $ff
4c97: 00                           .dd1    $00
4c98: 08                           .dd1    $08
4c99: 13                           .dd1    $13
4c9a: 90                           .dd1    $90
4c9b: 52 4f 54 41+                 .str    “ROTATE AND”
4ca5: ff                           .dd1    $ff
4ca6: 08                           .dd1    $08
4ca7: 14                           .dd1    $14
4ca8: 90                           .dd1    $90
4ca9: 20 20 50 4c+                 .str    “  PLACE”
4cb0: ff                           .dd1    $ff
4cb1: 08                           .dd1    $08
4cb2: 15                           .dd1    $15
4cb3: 90                           .dd1    $90
4cb4: 50 49 45 43+                 .str    “PIECES TO”
4cbd: ff                           .dd1    $ff
4cbe: 08                           .dd1    $08
4cbf: 16                           .dd1    $16
4cc0: 90                           .dd1    $90
4cc1: 46 49 4c 4c+                 .str    “FILL LINES”
4ccb: ff                           .dd1    $ff
4ccc: 00                           .dd1    $00
4ccd: a2                           .dd1    $a2
4cce: 1d                           .dd1    $1d
4ccf: e0                           .dd1    $e0
4cd0: 52 4f 55 4e+                 .str    “ROUND”
4cd5: ff                           .dd1    $ff
4cd6: 00                           .dd1    $00
4cd7: 88                           .dd1    $88
4cd8: 12                           .dd1    $12
4cd9: 90                           .dd1    $90
4cda: 20 52 45 4d+                 .str    “ REMEMBER”
4ce3: ff                           .dd1    $ff
4ce4: 08                           .dd1    $08
4ce5: 13                           .dd1    $13
4ce6: 90                           .dd1    $90
4ce7: 59 4f 55 52+                 .str    “YOUR GOAL”
4cf0: ff                           .dd1    $ff
4cf1: 88                           .dd1    $88
4cf2: 13                           .dd1    $13
4cf3: 90                           .dd1    $90
4cf4: 49 53 20 54+                 .str    “IS TO FILL”
4cfe: ff                           .dd1    $ff
4cff: 08                           .dd1    $08
4d00: 14                           .dd1    $14
4d01: 90                           .dd1    $90
4d02: 48 4f 52 49+                 .str    “HORIZONTAL”
4d0c: ff                           .dd1    $ff
4d0d: 88                           .dd1    $88
4d0e: 14                           .dd1    $14
4d0f: 90                           .dd1    $90
4d10: 20 20 4c 49+                 .str    “  LINES”
4d17: ff                           .dd1    $ff
4d18: 00                           .dd1    $00
4d19: c8                           .dd1    $c8
4d1a: 12                           .dd1    $12
4d1b: 90                           .dd1    $90
4d1c: 20 52 45 4d+                 .str    “ REMEMBER”
4d25: ff                           .dd1    $ff
4d26: 38                           .dd1    $38
4d27: 13                           .dd1    $13
4d28: 90                           .dd1    $90
4d29: 59 4f 55 52+                 .str    “YOUR GOAL”
4d32: ff                           .dd1    $ff
4d33: c8                           .dd1    $c8
4d34: 13                           .dd1    $13
4d35: 90                           .dd1    $90
4d36: 49 53 20 54+                 .str    “IS TO FILL”
4d40: ff                           .dd1    $ff
4d41: 38                           .dd1    $38
4d42: 14                           .dd1    $14
4d43: 90                           .dd1    $90
4d44: 48 4f 52 49+                 .str    “HORIZONTAL”
4d4e: ff                           .dd1    $ff
4d4f: c8                           .dd1    $c8
4d50: 14                           .dd1    $14
4d51: 90                           .dd1    $90
4d52: 20 20 4c 49+                 .str    “  LINES”
4d59: ff                           .dd1    $ff
4d5a: 00                           .dd1    $00
4d5b: 0c                           .dd1    $0c
4d5c: 13                           .dd1    $13
4d5d: 90                           .dd1    $90
4d5e: 47 52 45 41+                 .str    “GREAT”
4d63: ff                           .dd1    $ff
4d64: 8c                           .dd1    $8c
4d65: 13                           .dd1    $13
4d66: 90                           .dd1    $90
4d67: 53 43 4f 52+                 .str    “SCOREb”
4d6d: ff                           .dd1    $ff
4d6e: 88                           .dd1    $88
4d6f: 14                           .dd1    $14
4d70: 90                           .dd1    $90
4d71: 45 4e 54 45+                 .str    “ENTER YOUR”
4d7b: ff                           .dd1    $ff
4d7c: 0a                           .dd1    $0a
4d7d: 15                           .dd1    $15
4d7e: 90                           .dd1    $90
4d7f: 49 4e 49 54+                 .str    “INITIALS”
4d87: ff                           .dd1    $ff
4d88: 00                           .dd1    $00
4d89: 3c                           .dd1    $3c
4d8a: 13                           .dd1    $13
4d8b: 90                           .dd1    $90
4d8c: 47 52 45 41+                 .str    “GREAT”
4d91: ff                           .dd1    $ff
4d92: bc                           .dd1    $bc
4d93: 13                           .dd1    $13
4d94: 90                           .dd1    $90
4d95: 53 43 4f 52+                 .str    “SCOREb”
4d9b: ff                           .dd1    $ff
4d9c: b8                           .dd1    $b8
4d9d: 14                           .dd1    $14
4d9e: 90                           .dd1    $90
4d9f: 45 4e 54 45+                 .str    “ENTER YOUR”
4da9: ff                           .dd1    $ff
4daa: 3a                           .dd1    $3a
4dab: 15                           .dd1    $15
4dac: 90                           .dd1    $90
4dad: 49 4e 49 54+                 .str    “INITIALS”
4db5: ff                           .dd1    $ff
4db6: 00                           .dd1    $00
4db7: 08                           .dd1    $08
4db8: 13                           .dd1    $13
4db9: 90                           .dd1    $90
4dba: 50 52 4f 4a+                 .str    “PROJECT LEADER: KELLY TURNER”
4dd6: ff                           .dd1    $ff
4dd7: 08                           .dd1    $08
4dd8: 14                           .dd1    $14
4dd9: 90                           .dd1    $90
4dda: 50 52 4f 47+                 .str    “PROGRAMMERS: NORM AVELLAR”
4df3: ff                           .dd1    $ff
4df4: 94                           .dd1    $94
4df5: 14                           .dd1    $14
4df6: 90                           .dd1    $90
4df7: 4b 45 4c 4c+                 .str    “KELLY TURNER$ ED LOGG”
4e0c: ff                           .dd1    $ff
4e0d: 88                           .dd1    $88
4e0e: 15                           .dd1    $15
4e0f: 90                           .dd1    $90
4e10: 56 49 44 45+                 .str    “VIDEO GRAPHICS: KRIS MOSER”
4e2a: ff                           .dd1    $ff
4e2b: 88                           .dd1    $88
4e2c: 16                           .dd1    $16
4e2d: 90                           .dd1    $90
4e2e: 45 4e 47 49+                 .str    “ENGINEER: DOUG SNYDER”
4e43: ff                           .dd1    $ff
4e44: 88                           .dd1    $88
4e45: 17                           .dd1    $17
4e46: 90                           .dd1    $90
4e47: 54 45 43 48+                 .str    “TECHNICIAN: GLENN MCNAMARA”
4e61: ff                           .dd1    $ff
4e62: 88                           .dd1    $88
4e63: 18                           .dd1    $18
4e64: 90                           .dd1    $90
4e65: 41 55 44 49+                 .str    “AUDIO: BRAD FULLER”
4e77: ff                           .dd1    $ff
4e78: 88                           .dd1    $88
4e79: 19                           .dd1    $19
4e7a: 90                           .dd1    $90
4e7b: 53 50 45 43+                 .str    “SPECIAL THANKS TO JOHN RAY$”
4e96: ff                           .dd1    $ff
4e97: 08                           .dd1    $08
4e98: 1a                           .dd1    $1a
4e99: 90                           .dd1    $90
4e9a: 4a 45 53 53+                 .str    “JESS MELCHOR$ R DAWE AND LYLE ;AINS”
4ebd: ff                           .dd1    $ff
4ebe: 08                           .dd1    $08
4ebf: 1b                           .dd1    $1b
4ec0: 90                           .dd1    $90
4ec1: 4f 52 49 47+                 .str    “ORIGINAL CONCEPT AND DESIGN:”
4edd: ff                           .dd1    $ff
4ede: 88                           .dd1    $88
4edf: 1b                           .dd1    $1b
4ee0: 90                           .dd1    $90
4ee1: 41 4c 45 58+                 .str    “ALEXEY PAZHITNOV$ VADIM GE;ASIMOV”
4f02: ff                           .dd1    $ff
4f03: 88                           .dd1    $88
4f04: 1c                           .dd1    $1c
4f05: 90                           .dd1    $90
4f06: 40 31 39 38+                 .str    “@1987 ACADEMYSOFT-ELO;G”
4f1d: ff                           .dd1    $ff
4f1e: 08                           .dd1    $08
4f1f: 1d                           .dd1    $1d
4f20: 90                           .dd1    $90
4f21: 40 31 39 38+                 .str    “@1988 ATA;I GAMES”
4f32: ff                           .dd1    $ff
4f33: 88                           .dd1    $88
4f34: 1d                           .dd1    $1d
4f35: 90                           .dd1    $90
4f36: 4c 49 43 45+                 .str    “LICENSED BY MI;;O;SOFT LTD.”
4f51: ff                           .dd1    $ff
4f52: 00                           .dd1    $00
4f53: 02                           .dd1    $02
4f54: 10                           .dd1    $10
4f55: b0                           .dd1    $b0
4f56: 20 20 20 20+                 .str    “             ”
4f63: ff                           .dd1    $ff
4f64: 82                           .dd1    $82
4f65: 10                           .dd1    $10
4f66: 90                           .dd1    $90
4f67: 20 20 20 20+                 .str    “             ”
4f74: ff                           .dd1    $ff
4f75: 02                           .dd1    $02
4f76: 11                           .dd1    $11
4f77: 90                           .dd1    $90
4f78: 20 20 20 20+                 .str    “             ”
4f85: ff                           .dd1    $ff
4f86: 82                           .dd1    $82
4f87: 11                           .dd1    $11
4f88: 90                           .dd1    $90
4f89: 20 20 20 20+                 .str    “             ”
4f96: ff                           .dd1    $ff
4f97: 02                           .dd1    $02
4f98: 12                           .dd1    $12
4f99: b0                           .dd1    $b0
4f9a: 20 20 20 20+                 .str    “             ”
4fa7: ff                           .dd1    $ff
4fa8: 00                           .dd1    $00
4fa9: 38                           .dd1    $38
4faa: 10                           .dd1    $10
4fab: b0                           .dd1    $b0
4fac: 20 20 20 20+                 .str    “             ”
4fb9: ff                           .dd1    $ff
4fba: b8                           .dd1    $b8
4fbb: 10                           .dd1    $10
4fbc: 90                           .dd1    $90
4fbd: 20 20 20 20+                 .str    “             ”
4fca: ff                           .dd1    $ff
4fcb: 38                           .dd1    $38
4fcc: 11                           .dd1    $11
4fcd: 90                           .dd1    $90
4fce: 20 20 20 20+                 .str    “             ”
4fdb: ff                           .dd1    $ff
4fdc: b8                           .dd1    $b8
4fdd: 11                           .dd1    $11
4fde: 90                           .dd1    $90
4fdf: 20 20 20 20+                 .str    “             ”
4fec: ff                           .dd1    $ff
4fed: 38                           .dd1    $38
4fee: 12                           .dd1    $12
4fef: b0                           .dd1    $b0
4ff0: 20 20 20 20+                 .str    “             ”
4ffd: ff                           .dd1    $ff
4ffe: 00                           .dd1    $00
4fff: 00                           .dd1    $00
                                   .adrend ↑ $4000
