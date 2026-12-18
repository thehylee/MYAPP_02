Atari Tetris ROM 역공학 분석 보고서

4단계. RESET 및 시스템 초기화 분석

- 프로젝트: Atari Tetris Native C++ Reconstruction
- 분석 대상: Atari Tetris 원본 CPU ROM
- 분석 환경: MAME Debug
- 분석 방법: 실제 CPU 실행 로그 기반 역공학
- 분석 범위: RESET 진입부터 EEPROM 및 초기 데이터 처리 과정
- 보고서 상태: PART 1~7
- 진행 상태: 분석 진행 중

1. 분석 목적

본 단계에서는 Atari Tetris 원본 ROM이 CPU RESET 이후 어떤 순서로 시스템을 초기화하는지 분석한다.

주요 분석 대상은 다음과 같다.

1. RESET 진입 및 초기 CPU 설정
2. RAM 초기화
3. 하드웨어 접근 및 초기화
4. 초기 화면 메모리 구성
5. ROM 데이터의 RAM 복사
6. 초기 데이터 변환
7. EEPROM 접근 및 데이터 처리
8. 초기화 함수의 호출 관계
9. 초기화 이후 메인 프로그램으로의 전환

본 보고서는 MAME Debug에서 실제 실행된 PC 주소와 어셈블리 명령을 분석 근거로 사용한다.

아직 기능이 확정되지 않은 RAM 변수와 데이터 테이블은 임의로 의미를 부여하지 않는다.

2. RESET 진입 및 CPU 초기화

2.1 RESET 이후 실행 흐름

확인된 실행 흐름:

asm

8001: jmp $8008

8008: cld
8009: ldx #$ff
800B: txs

800C: lda #$00
800E: sta $280f
8011: sta $281f

8014: clc
8015: adc #$01
8017: cmp #$07
8019: bne $8014


초기 CPU 설정:

주소 | 명령 | 기능
$8008 | CLD | Decimal 모드 해제
$8009 | LDX #$FF | X 레지스터 초기화
$800B | TXS | Stack Pointer 설정
$800C | LDA #$00 | A 레지스터 초기화

이후 $280F, $281F에 접근하고 반복 연산을 수행한다.

두 주소의 하드웨어적 의미는 MAME 메모리 맵과 추가 대조가 필요하다.

2.2 초기 하드웨어 접근

asm

801B: sta $280f
801E: sta $281f

8021: lda #$00
8023: ldy #$07

8025: sta $2800, y
8028: sta $2810, y
802B: dey
802C: bpl $8025


Y 인덱스를 사용하여 두 주소 영역에 데이터를 기록한다.

확인된 작업:

- $2800~$2807 영역 기록
- $2810~$2817 영역 기록
- 기록값은 0

2.3 전체 RAM 초기화

asm

802E: lda #$00
8030: ldx #$00

8032: sta $00, x
8034: sta $0100, x
8037: sta $0200, x
803A: sta $0300, x
803D: sta $0400, x
8040: sta $0500, x
8043: sta $0600, x
8046: sta $0700, x
8049: sta $0800, x
804C: sta $0900, x
804F: sta $0a00, x
8052: sta $0b00, x
8055: sta $0c00, x
8058: sta $0d00, x
805B: sta $0e00, x
805E: sta $0f00, x
8061: sta $1000, x
8064: sta $1100, x
8067: sta $1200, x
806A: sta $1300, x
806D: sta $1400, x
8070: sta $1500, x
8073: sta $1600, x
8076: sta $1700, x
8079: sta $1800, x
807C: sta $1900, x
807F: sta $1a00, x
8082: sta $1b00, x
8085: sta $1c00, x
8088: sta $1d00, x
808B: sta $1e00, x
808E: sta $1f00, x
8091: sta $2000, x

8094: sta $3000
8097: inx
8098: bne $8032


X가 0부터 255까지 증가하면서 각 페이지에 0을 기록한다.

초기화 대상:

- $0000~$00FF
- $0100~$01FF
- ...
- $2000~$20FF

각 페이지에서 256바이트를 기록하는 구조다.

추가로 $3000에도 0을 기록한다.

이 루틴은 CPU 주소 공간의 여러 영역을 초기화하는 작업이다. 각 주소 영역이 실제 RAM인지 하드웨어 레지스터인지에 대한 최종 분류는 MAME 메모리 맵 대조를 통해 확정한다.

2.4 Watchdog 및 하드웨어 상태 검사

asm

809A: sta $280b
809D: bit $2808
80A0: bmi $80a8
80A2: jsr $e649


이후 $E649 함수가 실행된다.

asm

E649: pha
E64A: jsr $d5c2

D5C2: php
D5C3: sei
D5C4: lda $6000
D5C7: lda $6090
D5CA: plp
D5CB: rts


$6000 및 $6090에 대한 읽기 접근이 확인된다.

이후:

asm

E64D: pla
E64E: jmp $402d


$402D로 실행이 이동한다.

2.5 $402D 초기화 함수

asm

402D: php
402E: sei
402F: jsr $40a8


$40A8 함수:

asm

40A8: lda #$01
40AA: sta $dc
40AC: jsr $40ea


$40EA:

asm

40EA: pha
40EB: tay
40EC: dey
40ED: sty $dd
40EF: sty $d6
40F1: ldy #$00
40F3: sty $de

40F5: asl $dd
40F7: rol $de
40F9: asl $dd
40FB: rol $de

40FD: lda #$57
40FF: clc
4100: adc $dd
4102: sta $dd

4104: lda #$0e
4106: adc $de
4108: sta $de

410A: pla
410B: rts


이후 $40AF에서 $40D8까지 메모리 기록 루틴이 실행된다.

asm

40AF: lda #$02
40B1: sta ($dd), y
40B3: tax
40B4: inx
40B5: lda $dd
40B7: clc
40B8: adc #$04
40BA: sta $dd
40BC: bcc $40c6

40C6: txa
40C7: cmp #$c8
40C9: bcc $40b1


반복적으로 포인터를 증가시키면서 간접 주소에 값을 기록한다.

마지막에는:

asm

40BE: inc $de
40C0: lda #$0f
40C2: cmp $de
40C4: beq $40cb

40CB: dec $de
40CD: lda $dd
40CF: sec
40D0: sbc #$04
40D2: sta $dd

40D4: lda #$00
40D6: sta ($dd), y
40D8: rts


이 루틴은 주소 계산과 반복적인 메모리 기록을 수행한다.

정확한 화면 또는 하드웨어 기능은 해당 주소의 메모리 맵과 대조해야 한다.

3. $4032 이후 추가 초기화

3.1 RAM 변수 초기화

asm

4032: lda #$00
4034: sta $0c22
4037: sta $0c23
403a: sta $0c24
403d: sta $0c10
4040: sta $0c11


다음 RAM 영역을 초기화한다.

- $0C22
- $0C23
- $0C24
- $0C10
- $0C11

3.2 반복 초기화

asm

4043: ldx #$11

4045: sta $0e2d, x
4048: dex
4049: bpl $4045


$0E2D부터 $0E1C까지 총 18바이트를 0으로 설정한다.

이어서:

asm

404B: ldx #$09

404D: sta $0cb1, x
4050: sta $0c43, x
4053: sta $0c4d, x
4056: sta $0cd9, x
4059: sta $0da1, x
405C: dex
405D: bpl $404d


다섯 개 RAM 영역을 각각 10바이트 초기화한다.

3.3 ROM 테이블을 이용한 초기화

asm

405F: ldx #$01

4061: lda $5008, x
4064: sta $ce

4066: lda $500a, x
4069: sta $cf


ROM 주소 $5008, $500A에서 데이터를 읽어 $CE/$CF 포인터에 저장한다.

이후 간접 주소를 이용하여 데이터를 기록한다.

asm

406B: lda #$00
406D: ldy #$08
406F: sta ($ce), y

4071: stx $d9
4073: clc
4074: lda $ce
4076: sta $da
4078: lda #$0f
407A: adc $ce
407C: sta $ce


이후 $4089~$409E까지 초기화 작업을 수행한다.

asm

40A0: dex
40A1: bmi $40a6
40A3: jmp $4061


이 루틴은 $5008/$500A 테이블을 기준으로 복수의 메모리 영역을 초기화하는 구조다.

4. $E661 시스템 초기화

4.1 초기화 진입

asm

80A5: jmp $e661

E661: sei
E662: cld
E663: ldx #$ff
E665: txs
E666: inx
E667: lda $6000
E66A: lda $754f
E66D: lda $6090
E670: lda $7541
E673: lda $7543
E676: lda $7552
E679: lda $6090


확인된 동작:

- IRQ 비활성화
- Decimal 모드 해제
- Stack Pointer 재설정
- X 레지스터 초기화
- 하드웨어 및 ROM 영역 접근

$754F, $7541, $7543, $7552의 의미는 아직 확정하지 않는다.

4.2 화면 메모리 초기화

asm

E67C: ldy #$18
E67E: lda #$30

E680: sta $0600, y
E683: dey
E684: bpl $e680


$0600~$0618 영역에 $30을 기록한다.

총 25바이트다.

이어서:

asm

E686: lda #$20

E688: sta $065b
E68B: sta $065c
E68E: sta $065d
E691: sta $065e
E694: sta $065f
E697: sta $0660
E69A: sta $0661
E69D: sta $0662


$065B~$0662에 $20을 기록한다.

화면 메모리의 실제 문자 및 타일 의미는 별도 그래픽 분석에서 확정한다.

5. 초기 ROM 데이터 복사 및 변환

5.1 $EECE 데이터 복사

asm

E6A0: inx
E6A1: stx $17
E6A3: jsr $eece

EECE: ldx #$1f

EED0: lda $25df, x
EED3: sta $0847, x
EED6: dex
EED7: bne $eed0


ROM $25DF를 기준으로 RAM $0847에 데이터를 복사한다.

X가 0이 되면 종료하므로 복사 횟수는 31회다.

5.2 $F044 데이터 복사

asm

EED9: jsr $f044

F044: ldy #$1e

F046: lda $0847, y
F049: sta $0865, y
F04C: dey
F04D: bne $f046


$0847 영역의 데이터를 $0865 영역으로 복사한다.

Y가 0이 되면 종료하므로 실제 복사 횟수는 30회다.

5.3 데이터 비교 및 인덱스 탐색

asm

F04F: lda #$00
F051: sta $0669

F054: lda #$06
F056: sta $63

F058: lda #$00
F05A: sta $61
F05C: clc
F05D: adc #$19
F05F: tay

F060: ldx $61
F062: sty $62
F064: lda $0866, x
F067: cmp $0866, y
F06A: bne $f07e

F06C: inx
F06D: iny
F06E: lda $0866, x
F071: cmp $0866, y
F074: bne $f07e

F07E: bcs $f084

F080: lda $62
F082: sta $61

F084: lda $62
F086: sec
F087: sbc #$05
F089: tay
F08A: bne $f060


비교 대상은 $0866의 연속된 두 바이트다.

Y 인덱스는 다음과 같이 감소한다.

$19 → $14 → $0F → $0A → $05 → $00

비교 결과에 따라 $61이 갱신된다.

이 루틴의 정확한 데이터 선택 목적은 아직 미확정이다.

5.4 4비트 단위 데이터 변환

asm

F08C: lda #$03
F08E: sta $64

F090: ldx $61
F092: ldy $0669

F095: lda $0866, x
F098: lsr a
F099: lsr a
F09A: lsr a
F09B: lsr a
F09C: ora #$30
F09E: sta $0979, y

F0A1: iny
F0A2: lda $0866, x
F0A5: and #$0f
F0A7: ora #$30
F0A9: sta $0979, y

F0AC: lda #$00
F0AE: sta $0866, x

F0B1: iny
F0B2: inx
F0B3: dec $64
F0B5: bne $f095


3바이트를 처리하면서 각 바이트를 상위 4비트와 하위 4비트로 분리한다.

각 니블에 $30을 OR 연산하여 $0979부터 기록한다.

결과적으로 3바이트가 6바이트로 변환된다.

원본 $0866 데이터는 처리 후 0으로 초기화된다.

6. 5비트 데이터 변환 및 RAM 구성

6.1 $F0F9 변환 함수

asm

F0F9: and #$1f
F0FB: clc
F0FC: adc #$41
F0FE: cmp #$5f
F100: bcc $f104
F104: rts


변환식:

text

(A & 0x1F) + 0x41


입력값의 하위 5비트를 추출하고 $41을 더한다.

6.2 세 개의 데이터 변환

asm

F0B7: lda $0669
F0BA: sty $0669
F0BD: lsr a
F0BE: tay

F0BF: lda $0867, x
F0C2: jsr $f0f9
F0C5: sta $09db, y


첫 번째 변환 결과는 $09DB,Y에 기록된다.

두 번째 변환:

asm

F0C8: lda $0867, x
F0CB: lsr $0866, x
F0CE: ror a
F0CF: lsr $0866, x
F0D2: ror a
F0D3: lsr a
F0D4: lsr a
F0D5: lsr a

F0D6: jsr $f0f9
F0D9: sta $09da, y


두 메모리 바이트의 비트를 조합한 뒤 변환한다.

세 번째 변환:

asm

F0DC: lda $0866, x
F0DF: jsr $f0f9
F0E2: sta $09d9, y


최종적으로 세 영역에 기록한다.

주소 | 처리
$09DB,Y | 첫 번째 변환
$09DA,Y | 두 번째 변환
$09D9,Y | 세 번째 변환

6.3 반복 처리

asm

F0E5: dec $63
F0E7: beq $f0ec
F0E9: jmp $f058

F0EC: rts


$63을 감소시키고 0이 아니면 $F058로 돌아간다.

최초 설정값은 6이다.

따라서 해당 루틴은 6회 반복을 기준으로 구성된다.

7. 추가 초기화 및 EEPROM 처리

7.1 $EEDC RAM 초기화

asm

EEDC: lda #$ff
EEDE: sta $6e

EEE0: ldx #$08

EEE2: sta $08a2, x
EEE5: dex
EEE6: bpl $eee2


$08A2~$08AA에 $FF를 기록한다.

총 9바이트다.

이어서:

asm

EEE8: ldx #$4f
EEEA: lda #$00

EEEC: sta $08aa, x
EEEF: dex
EEF0: bpl $eeec


$08AA~$08F9 영역에 0을 기록한다.

총 80바이트다.

$08AA는 두 초기화 루틴에 중복 포함되며 두 번째 루틴에서 0으로 덮어쓴다.

7.2 ROM 데이터 복사

asm

EEF2: lda $eb25
EEF5: sta $08bc

EEF8: lda $eb26
EEFB: sta $08ba

EEFE: lda $eb27
EF01: sta $08bb


ROM 데이터 세 바이트를 RAM에 복사한다.

ROM 주소 | RAM 주소
$EB25 | $08BC
$EB26 | $08BA
$EB27 | $08BB

7.3 초기 변수 설정

asm

EF04: lda #$00
EF06: tax

EF07: sta $6c
EF09: sta $6d
EF0B: sta $6f
EF0D: sta $71

EF0F: jsr $ed44


네 개의 Zero Page 변수를 초기화하고 $ED44를 호출한다.

7.4 EEPROM 주소 계산

asm

ED44: txa
ED45: pha
ED46: jsr $ee23


주소 계산 함수:

asm

EE23: ldx #$00
EE25: stx $6a

EE27: asl a
EE28: asl a
EE29: asl a
EE2A: rol $6a

EE2C: asl a
EE2D: rol $6a

EE2F: clc
EE30: adc #$00
EE32: sta $72

EE34: lda $6a
EE36: adc #$24
EE38: sta $73

EE3A: rts


계산 구조:

text

EEPROM 주소 = 0x2400 + Index × 16


결과는 Zero Page 포인터 $72/$73에 저장된다.

7.5 EEPROM 데이터 복사

asm

ED49: ldy #$00

ED4B: lda ($72), y
ED4D: sta $08fb, y

ED50: iny
ED51: cpy #$10
ED53: bne $ed4b


계산된 EEPROM 주소에서 16바이트를 읽어 $08FB부터 RAM에 복사한다.

7.6 XOR 데이터 처리

asm

ED55: lda $08fb
ED58: eor #$ff
ED5A: eor $08fc
ED5D: eor $08fd
ED60: eor $08ff
ED63: eor $0903
ED66: sta $08fb


여러 RAM 바이트를 XOR 연산한다.

결과는 $08FB에 저장된다.

7.7 테이블 기반 데이터 처리

asm

ED69: ldy #$00

ED6B: lda $ecf9, y
ED6E: tax

ED6F: lda $08fb, x
ED72: sta $096e, y

ED75: jsr $ed09

ED78: iny
ED79: cpy #$0b
ED7B: bne $ed6b


$ECF9 테이블의 11개 항목을 순차적으로 사용한다.

각 항목을 X 인덱스로 활용하여 $08FB 데이터를 읽고 $096E부터 저장한다.

7.8 $ED09 비트별 XOR 처리

asm

ED09: pha
ED0A: stx $68
ED0C: lsr $68
ED0E: bcc $ed18

ED10: pla
ED11: pha
ED12: eor $08fc
ED15: sta $08fc

ED18: lsr $68
ED1A: bcc $ed24

ED1C: pla
ED1D: pha
ED1E: eor $08fd
ED21: sta $08fd

ED24: lsr $68
ED26: bcc $ed30

ED28: pla
ED29: pha
ED2A: eor $08ff
ED2D: sta $08ff

ED30: lsr $68
ED32: bcc $ed3c

ED3C: pla
ED3D: eor $08fb
ED40: sta $08fb

ED43: rts


X의 비트를 순차적으로 검사한다.

비트 조건에 따라 다음 RAM 주소를 XOR 갱신한다.

- $08FC
- $08FD
- $08FF
- $08FB

이 함수는 $ECF9 테이블을 통해 선택된 데이터에 따라 여러 RAM 누적값을 갱신하는 역할을 한다.

7.9 EEPROM 데이터 검사

asm

ED7D: lda $08fb
ED80: ora $08fc
ED83: ora $08fd
ED86: ora $08ff
ED89: ora $0903
ED8C: beq $edea


다섯 영역을 OR 연산으로 검사한다.

결과가 0이면 $EDEA로 분기한다.

7.10 $EDEA 처리

asm

EDEA: pla
EDEB: tax
EDEC: lda $0978
EDEF: sta $0884, x
EDF2: rts


Stack에서 값을 꺼내 X에 전달한다.

$0978의 값을 $0884,X에 기록한다.

7.11 EEPROM 데이터 분리 및 RAM 배치

asm

EF12: cmp #$ff
EF14: beq $ef5a

EF16: sta $67

EF18: lsr a
EF19: lsr a
EF1A: lsr a
EF1B: lsr a

EF1C: sta $68
EF1E: tay

EF1F: lda $67
EF21: and #$0f
EF23: sta $67

EF25: lda $08a2, y
EF28: cmp #$ff
EF2A: beq $ef3d

EF3D: lda $67
EF3F: sta $08a2, y


입력 데이터의 상위 및 하위 4비트를 분리한다.

상위 4비트는 인덱스로 사용하고 하위 4비트는 $08A2,Y에 저장한다.

7.12 $EE1B 계산 함수

asm

EE1B: asl a
EE1C: sta $6a

EE1E: asl a
EE1F: asl a
EE20: adc $6a

EE22: rts


입력 A를 기준으로 10배 값을 계산한다.

7.13 $EF49 데이터 복사

asm

EF49: tax
EF4A: ldy #$00

EF4C: lda $096e, y
EF4F: sta $08aa, x

EF52: iny
EF53: inx
EF54: cpy #$0a
EF56: bne $ef4c


$096E에서 10바이트를 읽어 $08AA의 X 인덱스 위치부터 복사한다.

7.14 반복 제어

asm

EF58: ldx $67
EF5A: inx
EF5B: cpx #$1e
EF5D: bne $ef0f


X를 증가시키고 $1E와 비교한다.

조건에 따라 $EF0F로 돌아간다.

이 반복은 EEPROM 데이터 처리와 RAM 배치가 연속적으로 이루어지는 구조임을 보여준다.

8. 주요 RAM 주소 정리

RAM 주소 | 확인된 용도
$0017 | 초기화 중 X 레지스터 저장
$0061 | 데이터 비교 인덱스
$0062 | 비교용 인덱스 임시 저장
$0063 | 반복 횟수 관리
$0064 | 3바이트 변환 반복 카운터
$0067 | 데이터 임시 저장
$0068 | 데이터 및 비트 처리 임시 변수
$006A | 주소 계산 및 임시 변수
$006C | 초기화
$006D | 초기화
$006E | $FF 기록
$006F | 초기화
$0071 | 초기화
$0072/$0073 | EEPROM 주소 포인터
$00CE/$00CF | 간접 주소 포인터
$00D6 | 주소 계산 과정에서 사용
$00D9 | 인덱스 임시 저장
$00DA | 포인터 임시 저장
$00DD/$00DE | 주소 계산 및 포인터
$0600~$0618 | 초기 화면 메모리 기록
$065B~$0662 | 초기 화면 메모리 기록
$0669 | 데이터 인덱스
$0847~ | 초기 ROM 데이터 복사
$0865~ | 데이터 복사 및 변환
$0884~ | 초기 데이터 기록
$08A2~$08AA | 데이터 초기화 및 배치
$08AA~$08F9 | 데이터 초기화 및 복사
$08FB~$090A | EEPROM 데이터 복사 및 XOR 처리
$096E~ | 테이블 기반 데이터 구성
$0978 | 데이터 읽기
$0979~ | 4비트 데이터 변환 결과
$09D9~$09DB | 5비트 변환 결과

※ RAM 변수의 의미는 현재까지 관찰된 접근 방식에 따른 임시 분류다. 게임 로직과 연결하기 전까지 최종 변수명으로 확정하지 않는다.

9. 현재까지 복원한 실행 흐름

text

RESET
  |
  v
$8001
  |
  v
CPU 초기화
  |
  v
RAM 및 하드웨어 초기화
  |
  v
$E649 / $402D
  |
  v
$4032 초기화
  |
  v
$80A5
  |
  v
$E661 시스템 초기화
  |
  v
화면 메모리 초기화
  |
  v
$EECE ROM 데이터 복사
  |
  v
$F044 데이터 복사
  |
  v
$F058 데이터 비교
  |
  v
$F08C 데이터 변환
  |
  v
$F0F9 5비트 데이터 변환
  |
  v
$EEDC RAM 초기화
  |
  v
$ED44 EEPROM 주소 계산
  |
  v
$ED49 EEPROM 데이터 읽기
  |
  v
$ED55 XOR 처리
  |
  v
$ED6B 테이블 기반 데이터 처리
  |
  v
$ED09 XOR 누적
  |
  v
$ED7D 데이터 검사
  |
  v
$EF12 이후 데이터 배치
  |
  v
다음 초기화 과정 (미확인)


10. 미확정 사항 및 추가 분석 대상

다음 항목은 아직 최종 확정하지 않는다.

1. $2800~$3000 하드웨어 주소의 구체적인 기능
2. $6000, $6090 접근의 정확한 하드웨어 동작
3. $7541, $7543, $754F, $7552의 데이터 의미
4. $5008/$500A 테이블의 구조
5. $0866 데이터의 원래 의미
6. $0979 및 $09D9~$09DB의 최종 용도
7. $ECF9 테이블의 전체 데이터 구조
8. EEPROM XOR 처리의 정확한 목적
9. $08A2~$08AA 데이터 구조
10. $EF12 이후 반복 처리의 전체 호출 관계
11. 초기화 루틴의 최종 종료 지점
12. 메인 프로그램 진입 주소

11. 다음 분석 진행 계획

현재는 4단계 RESET 및 시스템 초기화 분석을 계속한다.

다음 분석 대상:

- $EF0F 호출 관계
- $EF12 진입 전후 레지스터 값
- $EF49 이후 데이터 복사 완료 조건
- $EF5D 반복 종료 조건
- EEPROM 처리 이후의 초기화 루틴
- 메인 프로그램 진입점

MAME Debug 로그에서 실제 실행된 주소와 명령을 기준으로 분석한다.

분석이 완료되지 않은 상태에서는 다음 단계인 메인 루프 및 게임 상태 머신 분석으로 넘어가지 않는다.

12. 분석 원칙

1. Git 저장소의 실제 분석 파일을 기본 근거로 사용한다.
2. MAME Debug 실행 로그는 실제 실행 여부를 검증하는 근거로 사용한다.
3. ROM 바이트를 재대조하지 않은 주소와 데이터 의미는 확정하지 않는다.
4. CPU 일반 사양과 Atari Tetris에서 확인된 사실을 구분한다.
5. 실행 로그에 없는 명령이나 주소를 임의로 만들어내지 않는다.
6. 확인된 사실과 기능 추정을 명확히 구분한다.
7. 분석 보고서는 PART 단위로 작성하고 검토한다.
8. 4단계가 완료되기 전에는 5단계로 넘어가지 않는다.
9. 주소 요청은 한 번에 하나만 한다.
10. 이미 확인된 주소 변환 구조를 반복적으로 문제 삼지 않는다.

현재 결론: RESET 이후 CPU 및 기본 메모리 초기화, 초기 데이터 복사와 변환, EEPROM 데이터 읽기 및 XOR 처리까지 실행 흐름을 복원했다. 다만 시스템 초기화의 최종 종료와 메인 프로그램 진입은 아직 확인되지 않았다.


=====================================================


Atari Tetris ROM 역공학 분석 보고서

4단계. RESET 및 시스템 초기화 분석 — 추가 보고서

9. 초기 화면 데이터 및 테이블 처리

9.1 E661 — 초기화 진입 및 CPU 환경 재설정

확인된 코드:

asm

E661: sei
E662: cld
E663: ldx #$ff
E665: txs
E666: inx
E667: lda $6000
E66A: lda $754f
E66D: lda $6090
E670: lda $7541
E673: lda $7543
E676: lda $7552
E679: lda $6090

분석:

- SEI: IRQ 비활성화.
- CLD: Decimal Mode 해제.
- LDX #$FF: X 레지스터 초기값 설정.
- TXS: Stack Pointer를 $FF로 설정.
- INX: X 레지스터를 $00으로 변경.
- 이후 여러 주소에서 값을 읽는다.

특히 다음 주소 접근이 확인되었다.

주소 | 명령 | 현재 확인 사항
$6000 | LDA | 읽기 접근
$754F | LDA | 읽기 접근
$6090 | LDA | 읽기 접근
$7541 | LDA | 읽기 접근
$7543 | LDA | 읽기 접근
$7552 | LDA | 읽기 접근

이 주소들은 단순 RAM 초기화와 달리 특정 메모리 영역을 읽는 동작이다.

다만 실제 하드웨어 접근인지, Bank 전환 관련 접근인지, 데이터 읽기인지에 대해서는 메모리 핸들러와 원본 ROM을 추가 대조해야 한다.

9.2 E680 — 초기 화면 메모리 초기화

확인된 코드:

asm

E67C: ldy #$18
E67E: lda #$30
E680: sta $0600, y
E683: dey
E684: bpl $e680

분석:

- Y 레지스터를 $18로 설정한다.
- A 레지스터에 $30을 설정한다.
- $0600부터 $0618까지 동일한 값을 기록한다.
- Y가 0보다 작아질 때까지 반복한다.

총 25바이트를 초기화한다.

이후:

asm

E686: lda #$20
E688: sta $065b
E68B: sta $065c
E68E: sta $065d
E691: sta $065e
E694: sta $065f
E697: sta $0660
E69A: sta $0661
E69D: sta $0662

$065B~$0662 영역에 $20을 기록한다.

현재 확인 가능한 사실은 특정 메모리 영역에 화면 출력용으로 보이는 값들을 초기화한다는 것이다.

실제 문자 코드 체계와 화면 좌표의 관계는 아직 확정하지 않는다.

10. 초기 데이터 복사 및 변환

10.1 EECE — 초기 데이터 복사

호출:

asm

E6A3: jsr $eece

함수:

asm

EECE: ldx #$1f
EED0: lda $25df, x
EED3: sta $0847, x
EED6: dex
EED7: bne $eed0

분석:

- $25DF + X에서 데이터를 읽는다.
- $0847 + X에 데이터를 복사한다.
- X를 감소시키면서 반복한다.

중요한 점은 반복 조건이 BNE라는 것이다.

따라서 X가 $00이 되면 반복이 종료된다.

실제 복사되는 인덱스는 $1F부터 $01까지다.

즉, $0847 자체는 이 루프에서 복사되지 않는다.

확정 사항: 복사 대상은 31바이트이며, 시작 인덱스 0은 제외된다.

10.2 F044 — 데이터 이동

호출:

asm

EED9: jsr $f044

함수:

asm

F044: ldy #$1e
F046: lda $0847, y
F049: sta $0865, y
F04C: dey
F04D: bne $f046

분석:

- $0847 + Y에서 읽는다.
- $0865 + Y에 기록한다.
- Y를 감소시킨다.
- Y가 0이 되면 종료한다.

따라서 인덱스 $1E~$01의 30바이트가 복사된다.

이 함수 역시 인덱스 0은 복사하지 않는다.

현재 확인된 데이터 이동 관계:

ROM 데이터

$25DF~$25FE

임시 데이터

$0847~$0866 중 일부

변환 대상 데이터

$0865~$0883 중 일부

위 그림은 확인된 복사 명령의 관계를 나타낸다. 실제 데이터의 논리적 용도는 추가 확인이 필요하다.

11. 초기 데이터 검증 및 정렬

11.1 F04F — 작업 변수 초기화

asm

F04F: lda #$00
F051: sta $0669
F054: lda #$06
F056: sta $63
F058: lda #$00
F05A: sta $61

초기값:

주소 | 초기값
$0669 | $00
$63 | $06
$61 | $00

이후 $0866 영역을 참조하면서 반복 처리한다.

11.2 F060 — 데이터 비교

asm

F060: ldx $61
F062: sty $62
F064: lda $0866, x
F067: cmp $0866, y
F06A: bne $f07e

추가 확인된 명령:

asm

F06C: inx
F06D: iny
F06E: lda $0866, x
F071: cmp $0866, y
F074: bne $f07e

이후:

asm

F07E: bcs $f084
F080: lda $62
F082: sta $61
F084: lda $62
F086: sec
F087: sbc #$05
F089: tay
F08A: bne $f060

분석:

- $0866 영역의 데이터를 두 위치에서 비교한다.
- 비교 결과에 따라 $61의 값을 변경한다.
- Y를 5씩 감소시킨다.
- Y가 0이 될 때까지 반복한다.

따라서 이 코드는 $0866에 저장된 데이터의 일정 간격 위치를 비교하는 처리로 볼 수 있다.

정렬 또는 순서 판별과 관련된 처리일 가능성이 있지만, 구체적인 정렬 알고리즘이라고 확정하기에는 근거가 부족하다.

12. 데이터 변환 및 문자 버퍼 구성

12.1 F08C — 데이터 변환 반복 횟수 설정

asm

F08C: lda #$03
F08E: sta $64
F090: ldx $61
F092: ldy $0669

$64에 3을 설정한다.

12.2 F095 — 1바이트를 두 자리 문자로 변환

asm

F095: lda $0866, x
F098: lsr a
F099: lsr a
F09A: lsr a
F09B: lsr a
F09C: ora #$30
F09E: sta $0979, y

F0A1: iny

F0A2: lda $0866, x
F0A5: and #$0f
F0A7: ora #$30
F0A9: sta $0979, y

F0AC: lda #$00
F0AE: sta $0866, x

F0B1: iny
F0B2: inx
F0B3: dec $64
F0B5: bne $f095

분석:

이 코드는 1바이트의 상위 4비트와 하위 4비트를 분리한다.

- 상위 4비트: 4회 오른쪽 시프트.
- 하위 4비트: AND #$0F.
- 각각 $30을 OR 연산한다.
- 결과를 $0979 영역에 기록한다.

따라서 16진수 데이터의 각 자릿값을 문자 코드 형태로 변환하는 처리다.

예를 들어 원본 데이터가 $AB라면 다음과 같은 변환이 이루어진다.

구분 | 결과
상위 니블 | $0A
하위 니블 | $0B
변환 결과 | $3A, $3B

이는 ASCII 문자 'A', 'B'가 아니라 $30을 기준으로 한 코드 변환이다. 실제 표시 체계는 문자 출력 코드와 대조해야 한다.

또한 변환 후 원본 $0866, X 위치에 0을 기록한다.

12.3 F0B7 — 출력 위치 갱신

asm

F0B7: lda $0669
F0BA: sty $0669
F0BD: lsr a
F0BE: tay
F0BF: lda $0867, x

$0669를 이용하여 출력 위치를 갱신하고, $0867 영역의 데이터를 추가로 참조한다.

이후 다음 함수가 호출된다.

12.4 F0F9 — 값 변환 함수

asm

F0F9: and #$1f
F0FB: clc
F0FC: adc #$41
F0FE: cmp #$5f
F100: bcc $f104
F104: rts

분석:

1. 입력값의 하위 5비트만 유지한다.
2. $41을 더한다.
3. $5F와 비교한다.
4. 호출한 곳으로 반환한다.

즉, 입력값을 $41 기준의 문자 코드 범위로 변환하는 함수다.

12.5 F0C5~F0E2 — 추가 데이터 변환

asm

F0C5: sta $09db, y
F0C8: lda $0867, x
F0CB: lsr $0866, x
F0CE: ror a
F0CF: lsr $0866, x
F0D2: ror a
F0D3: lsr a
F0D4: lsr a
F0D5: lsr a
F0D6: jsr $f0f9
F0D9: sta $09da, y
F0DC: lda $0866, x
F0DF: jsr $f0f9
F0E2: sta $09d9, y
F0E5: dec $63
F0E7: beq $f0ec
F0E9: jmp $f058
F0EC: rts

분석:

- $0866, $0867의 비트들을 조합한다.
- $F0F9를 호출하여 문자 코드 형태로 변환한다.
- 결과를 $09D9~$09DB에 기록한다.
- $63을 감소시키며 반복한다.

현재 확인 가능한 사실은 3바이트 단위의 변환 결과를 문자 버퍼에 기록한다는 것이다.

13. 초기화 데이터 생성 및 체크섬 처리

13.1 EEE0 — 초기 데이터 영역 초기화

asm

EEDC: lda #$ff
EEDE: sta $6e
EEE0: ldx #$08
EEE2: sta $08a2, x
EEE5: dex
EEE6: bpl $eee2

$08A2~$08AA 영역에 $FF를 기록한다.

다음 코드:

asm

EEE8: ldx #$4f
EEEA: lda #$00
EEEC: sta $08aa, x
EEEF: dex
EEF0: bpl $eeec

$08AA~$08F9 영역을 0으로 초기화한다.

13.2 EEF2 — 초기 데이터 설정

asm

EEF2: lda $eb25
EEF5: sta $08bc
EEF8: lda $eb26
EEFB: sta $08ba
EEFE: lda $eb27
EF01: sta $08bb

ROM 영역의 3바이트를 RAM에 복사한다.

13.3 EF04 — 작업 변수 초기화

asm

EF04: lda #$00
EF06: tax
EF07: sta $6c
EF09: sta $6d
EF0B: sta $6f
EF0D: sta $71
EF0F: jsr $ed44

다음 변수들이 0으로 초기화된다.

- $6C
- $6D
- $6F
- $71

이후 $ED44를 호출한다.

13.4 ED44 — 데이터 테이블 주소 계산

asm

ED44: txa
ED45: pha
ED46: jsr $ee23

EE23:

asm

EE23: ldx #$00
EE25: stx $6a
EE27: asl a
EE28: asl a
EE29: asl a
EE2A: rol $6a
EE2C: asl a
EE2D: rol $6a
EE2F: clc
EE30: adc #$00
EE32: sta $72
EE34: lda $6a
EE36: adc #$24
EE38: sta $73
EE3A: rts

분석:

- A 레지스터 값을 반복적으로 시프트한다.
- 상위 비트는 $6A로 전달한다.
- 결과를 $72/$73에 저장한다.
- 계산된 포인터는 $24xx 영역을 가리킨다.

이후 간접 주소 지정으로 데이터를 읽는다.

asm

ED49: ldy #$00
ED4B: lda ($72), y
ED4D: sta $08fb, y
ED50: iny
ED51: cpy #$10
ED53: bne $ed4b

총 16바이트를 $08FB~$090A에 복사한다.

주의: $EE23의 정확한 산술 결과와 테이블 항목 크기는 실제 ROM 바이트 및 입력 X 값과 대조한 후 확정한다.

13.5 ED55 — 체크섬 또는 데이터 혼합 처리

asm

ED55: lda $08fb
ED58: eor #$ff
ED5A: eor $08fc
ED5D: eor $08fd
ED60: eor $08ff
ED63: eor $0903
ED66: sta $08fb

여러 바이트를 XOR 연산하여 $08FB에 저장한다.

이후 $ECF9 테이블을 참조하여 처리 순서를 결정한다.

asm

ED69: ldy #$00
ED6B: lda $ecf9, y
ED6E: tax
ED6F: lda $08fb, x
ED72: sta $096e, y
ED75: jsr $ed09
ED78: iny
ED79: cpy #$0b
ED7B: bne $ed6b

11회 반복하여 $096E 영역을 구성한다.

ED09에서는 $68의 비트를 검사하고 조건에 따라 다음 주소의 값을 XOR한다.

- $08FC
- $08FD
- $08FF
- $08FB

이 구조는 CRC 또는 LFSR 계열의 비트 기반 데이터 갱신과 유사한 특징을 갖는다.

다만 현재 로그만으로 표준 CRC 알고리즘이라고 확정할 수는 없다.

14. 데이터 검증 및 후처리

14.1 ED7D — 데이터 유효성 검사

asm

ED7D: lda $08fb
ED80: ora $08fc
ED83: ora $08fd
ED86: ora $08ff
ED89: ora $0903
ED8C: beq $edea

5개 바이트를 OR 연산한다.

결과가 0이면 $EDEA로 이동한다.

14.2 EDEA — 데이터 저장

asm

EDEA: pla
EDEB: tax
EDEC: lda $0978
EDEF: sta $0884, x
EDF2: rts

스택에서 값을 복원하고, $0978의 값을 $0884, X에 기록한다.

14.3 EF12 — 입력 데이터 처리

asm

EF12: cmp #$ff
EF14: beq $ef5a
EF16: sta $67
EF18: lsr a
EF19: lsr a
EF1A: lsr a
EF1B: lsr a
EF1C: sta $68
EF1E: tay
EF1F: lda $67
EF21: and #$0f
EF23: sta $67

입력값을 상위 4비트와 하위 4비트로 분리한다.

이후 $08A2 테이블과 비교하고 $67 값을 기록한다.

14.4 EF49 — 데이터 복사

asm

EF49: tax
EF4A: ldy #$00
EF4C: lda $096e, y
EF4F: sta $08aa, x
EF52: iny
EF53: inx
EF54: cpy #$0a
EF56: bne $ef4c

$096E에서 $08AA로 10바이트를 복사한다.

14.5 EF5F — 데이터 재배치

asm

EF5F: ldy #$00
EF61: ldx #$14

EF63: lda $08aa, x
EF66: sta $06cb, y
EF69: inx
EF6A: iny

EF6B: lda $08aa, x
EF6E: sta $06cb, y
EF71: inx
EF72: iny

EF73: lda $08aa, x
EF76: sta $06cb, y
EF79: inx
EF7A: iny

EF7B: lda #$00
EF7D: sta $06cb, y
EF80: iny

EF81: cpy #$0c
EF83: bcc $ef63

분석:

- $08AA의 인덱스 $14부터 데이터를 읽는다.
- 3바이트를 연속 복사한다.
- 네 번째 바이트는 0으로 설정한다.
- $06CB 영역에 기록한다.

12바이트 단위로 구성되는 구조이며, 총 3회 반복한다.

따라서 $06CB~$06D6 영역에 3개의 4바이트 데이터 그룹이 만들어진다.

14.6 EF85 — 작업 변수 초기화 및 조건 검사

asm

EF85: lda #$00
EF87: sta $54
EF89: sta $55
EF8B: lda $08ba
EF8e: bpl $efa0
EF90: lda $08b8
EF93: ora $08b9
EF96: bne $efa0
EFA0: rts

확인 사항:

- $54, $55 초기화.
- $08BA의 부호 비트 검사.
- $08B8, $08B9의 OR 결과 검사.

현재는 조건에 따라 다른 초기화 경로가 실행될 수 있다는 점까지만 확인한다.

15. 초기화 데이터 검증 및 표시 조건 검사

15.1 E6AD — 문자 버퍼 검사

asm

E6A6: jsr $e6ad

E6AD: ldy #$00
E6AF: lda $0979, y
E6B2: cmp #$30
E6B4: bcc $e6f9
E6B6: cmp #$3a
E6B8: bcs $e6f9
E6BA: iny
E6BB: cpy #$24
E6BD: bcc $e6af

$0979~$099C 영역을 검사한다.

각 바이트가 $30~$39 범위에 있는지 확인한다.

이는 숫자 문자 코드에 해당하는 범위다.

15.2 E6BF — 일정 간격 데이터 검사

asm

E6BF: ldy #$00
E6C1: lda $0979, y
E6C4: cmp #$30
E6C6: bne $e6d6
E6C8: lda $097a, y
E6CB: cmp #$30
E6CD: bne $e6d6
E6CF: lda $097b, y
E6D2: cmp #$37
E6D4: bcc $e6f9
E6D6: tya
E6D7: clc
E6D8: adc #$06
E6DA: tay
E6DB: cpy #$24
E6DD: bcc $e6c1

분석:

- $0979부터 6바이트 간격으로 검사한다.
- 각 그룹의 처음 세 바이트를 확인한다.
- 조건에 따라 $E6F9로 분기한다.

이는 초기 데이터의 특정 필드에 대한 범위 검사로 보인다.

15.3 E6DF — 문자열 데이터 검사

asm

E6DF: ldy #$00
E6E1: lda $09d9, y
E6E4: cmp #$20
E6E6: beq $e6f0
E6E8: cmp #$41
E6EA: bcc $e6f9
E6EC: cmp #$5b
E6EE: bcs $e6f9
E6F0: iny
E6F1: cpy #$12
E6F3: bcc $e6e1

$09D9~$09EA 영역을 검사한다.

허용 범위:

- $20: 공백.
- $41~$5A: 대문자 알파벳.

따라서 이 영역은 이름 또는 문자열 데이터를 보관하는 버퍼일 가능성이 있다.

단, 실제 데이터의 출처와 사용 목적은 아직 확인되지 않았다.

16. 초기 데이터 테이블 복사

16.1 E700 — 테이블 변환 루틴

asm

E6F5: ldy #$24
E6F7: bne $e700

E700: sty $1d
E702: ldx $1d
E704: lda #$03
E706: sta $1b

초기 Y 값 $24를 $1D에 저장하고 X에 전달한다.

반복 횟수는 $1B에 3으로 설정한다.

16.2 E708 — ROM 데이터의 16진수 문자 변환

asm

E708: lda $f2fa, y
E70B: lsr a
E70C: lsr a
E70D: lsr a
E70E: lsr a
E70F: ora #$30
E711: sta $0979, x

E714: inx

E715: lda $f2fa, y
E718: and #$0f
E71A: ora #$30
E71C: sta $0979, x

E71F: inx
E720: iny
E721: dec $1b
E723: bne $e708

분석:

- $F2FA + Y에서 데이터를 읽는다.
- 상위 니블과 하위 니블을 분리한다.
- 각각 $30을 OR 연산한다.
- $0979 영역에 기록한다.
- 3회 반복한다.

따라서 3바이트의 ROM 데이터를 6바이트 문자 데이터로 변환한다.

16.3 E725 — 문자열 버퍼 복사

asm

E725: lda $1d
E727: lsr a
E728: tax

E729: lda $f2fa, y
E72C: sta $09d9, x
E72F: iny
E730: inx

E731: lda $f2fa, y
E734: sta $09d9, x
E737: iny
E738: inx

E739: lda $f2fa, y
E73C: sta $09d9, x
E3F: iny
E740: inx

E741: cpy #$60
E743: bcc $e700

위 코드에서 마지막 명령 주소는 제공된 로그 기준으로 E73F가 아니라 E73F에 INY, E740에 INX가 실행되는 것으로 정리한다.

분석:

- $F2FA에서 3바이트를 읽는다.
- $09D9 영역에 연속 복사한다.
- Y와 X를 각각 증가시킨다.
- Y가 $60 미만이면 $E700으로 돌아간다.

이 구조는 ROM에 저장된 테이블 데이터를 문자 버퍼에 재배치하는 처리다.

현재 확인된 처리 관계:

원본 | 대상 | 처리
$F2FA + Y | $0979 + X | 16진수 문자 변환
$F2FA + Y | $09D9 + X | 원본 바이트 복사

여기서 $F2FA 테이블의 실제 내용과 레코드 구조는 아직 Git 저장소의 ROM 데이터와 대조하지 않았다.

17. 현재까지 확인된 초기화 메모리 목록

주소 | 확인된 동작 | 용도 판단
$0600~$0618 | $30 초기화 | 화면 관련 데이터 후보
$065B~$0662 | $20 초기화 | 화면 관련 데이터 후보
$0669 | 0 초기화 및 갱신 | 변환 위치 변수
$0847~$0866 | ROM 데이터 복사 | 임시 데이터
$0865~$0883 | 데이터 복사 및 변환 | 처리 데이터
$08A2~$08AA | $FF 초기화 | 상태/테이블
$08AA~$08F9 | 0 초기화 | 작업 버퍼
$08FB~$090A | 테이블 데이터 복사 | 계산 작업 버퍼
$096E~$0978 | 계산 결과 저장 | 변환 결과
$0979~$099C | 문자 데이터 기록 | 숫자 표시 버퍼 후보
$09D9~$09EA | 문자 데이터 기록 | 문자열 버퍼 후보
$06CB~$06D6 | 3바이트+0 반복 기록 | 4바이트 레코드 3개

18. 4단계 현재 분석 결론

현재까지 확인된 RESET 및 시스템 초기화 흐름은 다음과 같이 정리할 수 있다.

text

RESET 진입
   |
   v
초기 CPU 설정
   |
   v
하드웨어 초기화
   |
   v
RAM 초기화
   |
   v
$E661 초기화 루틴
   |
   +--> CPU Stack 재설정
   |
   +--> 화면 관련 메모리 초기화
   |
   +--> ROM 데이터 복사
   |
   +--> 데이터 비교 및 변환
   |
   +--> 체크섬 유사 처리
   |
   +--> 초기 데이터 검증
   |
   +--> 문자 및 테이블 데이터 구성
   |
   v
후속 초기화 처리
   |
   v
미확인

아직 4단계는 완료되지 않았다.

특히 다음 사항이 남아 있다.

- $E661 이후 초기화 루틴의 최종 종료 지점.
- 초기화 완료 후 메인 프로그램으로 진입하는 과정.
- $F2FA 테이블의 실제 데이터 구조.
- $EB25~$EB27 데이터의 의미.
- $6000, $6090, $7541 등의 읽기 동작의 하드웨어적 의미.
- 초기화 과정에서 인터럽트가 다시 활성화되는 시점.

또한 현재 보고서의 주소 및 기능은 MAME 로그 기반 분석 결과이며, Git 저장소의 실제 파일을 대조한 결과와 구분해야 한다.


=========================================

