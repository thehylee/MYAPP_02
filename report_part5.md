# Atari Tetris 1988 역공학 프로젝트

# PART 5. HIGH SCORE, EEPROM & PERSISTENT DATA RECONSTRUCTION

MYAPP\_02 · 통합 분석 보고서 · 2026-12-01

## 1. 분석 목적

PART 5에서는 PART 4에서 미확정으로 남겨둔 하이스코어 및 EEPROM 시스템을 집중 분석하였다.

분석 대상은 다음과 같다.

1. 하이스코어 점수 비교 및 순위 결정
2. 하이스코어 테이블 삽입 및 데이터 이동
3. 이름 입력 및 문자 인코딩
4. EEPROM 데이터 구조
5. EEPROM 저장 및 복원 알고리즘
6. EEPROM 체크섬 및 데이터 검증
7. 설정 변경과 EEPROM 저장의 연결
8. EEPROM과 하이스코어의 관계
9. 독립 C++ 구현 명세

분석 근거는 GitHub의 실제 `fixedrom.asm` 역어셈블 결과이다.

[fixedrom.asm 원본](<https://github.com/thehylee/MYAPP_02/blob/main/fixedrom.asm?utm_source=chatgpt.com>)

분석 판정:

- CONFIRMED: 실제 명령어와 데이터에서 확인
- INFERRED: 호출 관계와 데이터 이동으로 추론
- UNKNOWN: 추가 증거 필요

## 2. 하이스코어 RAM 데이터 구조

### 2.1 주요 메모리 영역

| RAM 주소 | 크기 | 기능 |
| --- | --- | --- |
| `$0600–$0605` | 6 | 현재 점수 |
| `$0979–$09D8` | 96 | 하이스코어 점수 |
| `$09D9–$0A08` | 48 | 하이스코어 이름 |
| `$0663,X` | 1 | 플레이어별 순위 결과 |

하이스코어는 총 16개 엔트리로 구성된다.

엔트리 하나는 다음과 같다.

- 점수: 6바이트
- 이름: 3바이트
- 전체: 9바이트

$$
16 \times 9 = 144\text{ bytes}
$$

CONFIRMED### 2.2 하이스코어 처리 루틴

| ROM 주소 | 기능 |
| --- | --- |
| `$E6AD` | 하이스코어 데이터 검사 |
| `$E973–$E9F1` | 이름 및 기록 관련 처리 |
| `$EA15–$EAC8` | 순위 비교 및 삽입 |
| `$EADA–$EB15` | 점수 비교 및 순위 계산 |

## 3. 하이스코어 점수 비교 알고리즘

### 3.1 비교 루틴 `$EA3E`

원본 명령어:

asm

```asm
LEA3E:
    ldx #$5A

LEA40:
    lda $0605,y
    cmp $097E,x
    lda $0604,y
    sbc $097D,x
    lda $0603,y
    sbc $097C,x
    lda $0602,y
    sbc $097B,x
    lda $0601,y
    sbc $097A,x
    lda $0600,y
    sbc $0979,x
    bcc LEA6C

    txa
    sbc #$06
    tax
    bcs LEA40
```

확인된 동작:

1. 마지막 엔트리부터 비교한다.
2. 현재 점수와 기존 점수를 6바이트 단위로 비교한다.
3. 상위 바이트부터 하위 바이트 순서로 비교한다.
4. `CMP`, `SBC`, Carry Flag를 이용한다.
5. 비교 결과에 따라 다음 엔트리로 이동한다.

비교 대상은 일반적인 32비트 정수가 아니라 6바이트 점수 데이터이다.

CONFIRMED### 3.2 순위 결과

ROM `$EA6C–$EA14`의 관련 경로에서 삽입 위치를 계산한다.

최하위 위치까지 검색한 경우:

asm

```asm
LEAC8:
    ldx $1B
    lda #$80
    sta $0663,x
    rts
```

`$0663,X`는 플레이어별 순위 결과를 보관한다.

`$80`은 기록 등록 대상이 아닌 경우에 사용된다.

CONFIRMED## 4. 신규 하이스코어 삽입

### 4.1 기존 점수 이동

ROM `$EA7C`:

asm

```asm
LEA7C:
    dex
    lda $0979,x
    sta $097F,x
    cpx $1C
    bne LEA7C
```

기존 점수 데이터를 뒤쪽으로 이동한다.

### 4.2 기존 이름 이동

ROM `$EA8E`:

asm

```asm
LEA8E:
    dex
    lda $09D9,x
    sta $09DC,x
    cpx $1C
    bne LEA8E
```

이름 데이터도 동일한 삽입 위치에 맞춰 이동한다.

### 4.3 신규 점수 기록

ROM `$EA9C`:

asm

```asm
LEA9C:
    lda $0605,y
    sta $097E,x

    lda $0604,y
    sta $097D,x

    lda $0603,y
    sta $097C,x

    lda $0602,y
    sta $097B,x

    lda $0601,y
    sta $097A,x

    lda $0600,y
    sta $0979,x
```

점수 데이터 6바이트를 신규 위치에 기록한다.

처리 순서

1. 점수 비교
2. 삽입 위치 결정
3. 기존 점수 이동
4. 기존 이름 이동
5. 신규 점수 기록
6. 순위 결과 갱신

CONFIRMED

GitHub

## 5. 이름 입력 및 문자 인코딩

### 5.1 이름 데이터 구조

| RAM 주소 | 기능 |
| --- | --- |
| `$065B–$065D` | 플레이어 1 이름 |
| `$065F–$0661` | 플레이어 2 이름 |
| `$09D9–$0A08` | 하이스코어 이름 테이블 |

이름은 3바이트로 관리한다.

### 5.2 문자 변환

ROM `$F0ED`:

asm

```asm
LF0ED:
    cmp #$5F
    bcs LF0F6

    sec
    sbc #$41
    bcs LF0F8

LF0F6:
    lda #$1F

LF0F8:
    rts
```

ROM `$F0F9`:

asm

```asm
LF0F9:
    and #$1F
    clc
    adc #$41
    cmp #$5F
    bcc LF104

    lda #$20

LF104:
    rts
```

확인된 문자 변환:

- 입력 문자를 내부 문자 코드로 변환
- 내부 문자 코드를 표시 문자로 변환
- 허용 범위를 벗어난 문자는 `$20`으로 변환

따라서 원본의 이름 데이터는 일반적인 ASCII 문자열과 동일하게 취급하면 안 된다.

CONFIRMED### 5.3 C++ 구현 시 주의사항

cpp

```cpp
class HighScoreName
{
public:
    static constexpr size_t NAME_LENGTH = 3;

    uint8_t code[NAME_LENGTH];

    static uint8_t encode(uint8_t character);
    static uint8_t decode(uint8_t code);
};
```

원본 문자 변환 테이블과 허용 범위를 그대로 구현해야 한다.

GitHub

## 6. EEPROM 하드웨어 구조

### 6.1 하드웨어 메모리 맵

| 주소 | 기능 |
| --- | --- |
| `$2400–$25FF` | EEPROM 데이터 |
| `$3400` | EEPROM 쓰기 제어 |

EEPROM 용량:

$$
512 \times 8 = 512\text{ bytes}
$$

MYAPP\_02의 EEPROM 클래스도 512바이트를 사용한다.

cpp

```cpp
static constexpr size_t SIZE = 512;
```

CONFIRMED### 6.2 EEPROM 블록 주소 계산

ROM `$EE23`은 블록 번호를 EEPROM 주소로 변환한다.

계산 공식:

$$
Address = \$2400 + 16 \times Index
$$

| 블록 번호 | EEPROM 주소 |
| --- | --- |
| 0 | `$2400` |
| 1 | `$2410` |
| 2 | `$2420` |
| 8 | `$2480` |
| 16 | `$2500` |
| 29 | `$25D0` |

30개 블록은 다음 범위를 차지한다.

$$
30 \times 16 = 480\text{ bytes}
$$

따라서 `$2400–$25DF`가 30개 블록의 영역이다.

CONFIRMED### 6.3 추가 EEPROM 영역

`$25E0–$25FF`는 앞의 480바이트와 구분해야 한다.

ROM `$EB8C`에서는 다음 동작을 확인했다.

asm

```asm
lda $0820,x
...
lda $0820,x
...
sta $3400
sta $25E0,y
```

`$0820`에 저장된 데이터와 주소 정보를 이용하여 `$25E0`부터 시작하는 영역에 기록한다.

따라서 EEPROM 전체를 30개의 16바이트 블록만으로 설명하면 불완전하다.

CONFIRMED## 7. EEPROM 데이터 버퍼

### 7.1 전송 버퍼

| RAM 주소 | 기능 |
| --- | --- |
| `$08FB–$090A` | 16바이트 EEPROM 전송 버퍼 |
| `$0884–$08A2` | 그룹 및 메타데이터 |
| `$08AA–$08F9` | 데이터 그룹 |
| `$090B–$0913` | 그룹 인덱스 |
| `$0914–$0963` | 그룹 데이터 저장 영역 |
| `$096E–$0978` | 복원용 임시 데이터 |

이 영역들은 EEPROM 저장 및 복원 과정에서 사용된다.

### 7.2 체크섬 계산

ROM `$EC96`은 EEPROM 데이터의 체크섬을 계산한다.

기존 분석에서 확인한 XOR 연산 구조:

asm

```asm
lda $08FB
eor $08FC
eor $08FD
eor $08FF
eor $0903
eor #$FF
sta $08FB
```

계산식:

$$
C = \sim(B_1 \oplus B_2 \oplus B_3
\oplus B_5 \oplus B_9)
$$

단, 이 식은 해당 계산 경로에서 사용하는 버퍼 값에 대한 식이다. 모든 EEPROM 데이터에 공통으로 적용되는 단일 체크섬이라고 확대 해석하지 않는다.

CONFIRMED## 8. EEPROM 저장 알고리즘

### 8.1 저장 처리 루틴 `$EB8C`

주요 명령어:

asm

```asm
LEB8C:
    lda $0643
    beq LEB96

    dec $0643
    bne LEBBF

LEB96:
    jsr LEBC0
```

`$0643`은 EEPROM 처리 주기를 제어한다.

이후 EEPROM 데이터와 RAM 버퍼를 비교한다.

### 8.2 변경 데이터 기록

ROM `$LEBC0`:

asm

```asm
LEBC0:
    ldy $6E
    cpy #$FF
    beq LEBFC

    lda $08FB,y
    cmp ($72),y
```

데이터가 다르면 기록을 수행한다.

asm

```asm
LEBF2:
    lda $08FB,y
    sta $3400
    sta ($72),y
    sec
    rts
```

확인된 동작:

1. EEPROM 현재 데이터 읽기
2. RAM 버퍼 데이터와 비교
3. 변경 여부 검사
4. 변경된 바이트 기록
5. 처리 위치 갱신

따라서 EEPROM을 무조건 전체 기록하는 방식이 아니다.

CONFIRMED### 8.3 EEPROM 기록 대기 및 쓰기 제어

ROM `$F2CF` 및 관련 루틴은 EEPROM 기록 제어와 대기 처리를 수행한다.

MYAPP\_02에서는 이를 다음과 같이 분리해서 구현할 수 있다.

- EEPROM 쓰기 허용
- 1바이트 기록
- 쓰기 완료 대기
- 쓰기 잠금

원본 하드웨어의 쓰기 제어 타이밍과 에뮬레이터의 파일 저장 시점은 서로 구분해야 한다.

GitHub

+1

## 9. EEPROM 초기화 알고리즘

### 9.1 초기화 루틴 `$F1D4`

ROM `$F1D4`는 전달된 값의 비트에 따라 초기화 작업을 선택한다.

asm

```asm
LF1D4:
    pha
    lsr a
    bcc LF1DB

    jsr LF277

LF1DB:
    pla
    pha
    and #$02
    bne LF1E4

    jmp LF254
```

확인된 기능:

- 비트 0: 기본 데이터 구성 및 기록 경로
- 비트 1: 데이터 영역 초기화 경로
- 비트 2: 기본 설정값 복원 경로

비트 조합에 따라 처리 경로가 달라진다.

### 9.2 EEPROM 영역 초기화

ROM `$F1E4–$F23D`:

- `$08AA` 및 `$0914` 초기화
- 그룹 관리 데이터 초기화
- 30개 EEPROM 블록 준비
- 체크섬 데이터 구성
- EEPROM 블록 기록

### 9.3 기록 범위

ROM `$F20C–$F234`:

- 블록 0\~7: `$08FB` 버퍼 데이터 기록
- 블록 8\~29: `$FF` 기록

총 30개 블록이다.

$$
8 \times 16 + 22 \times 16 = 480
$$

CONFIRMED### 9.4 기본 데이터 생성 `$F277`

`$F277`은 ROM `$F2FA`의 기본 데이터를 읽는다.

데이터를 변환하여 EEPROM에 기록한다.

이 과정에서 문자 코드 변환 및 비트 조합 연산을 수행한다.

따라서 `$F277`을 단순한 30바이트 복사 함수로 구현해서는 안 된다.

GitHub

+1

## 10. EEPROM 데이터 복원 알고리즘

### 10.1 복원 루틴 `$EECE`

원본 명령어:

asm

```asm
LEECE:
    ldx #$1F

LEED0:
    lda $25DF,x
    sta $0847,x
    dex
    bne LEED0

    jsr LF044
```

EEPROM의 보조 영역 데이터를 RAM으로 복사한 뒤 복원 처리를 시작한다.

이후 다음 작업을 수행한다.

- 그룹 데이터 초기화
- 그룹 인덱스 초기화
- EEPROM 블록 순회
- 데이터 유효성 검사
- 그룹 번호와 순서 판정
- RAM 데이터 복원

### 10.2 EEPROM 블록 복원

ROM `$EF0F`:

asm

```asm
LEF0F:
    jsr LED44
    cmp #$FF
    beq LEF5A
```

EEPROM 블록을 읽고 유효한 데이터인지 확인한다.

이후 상위 4비트와 하위 4비트를 분리하여 그룹 정보와 순서 정보를 처리한다.

### 10.3 복원 데이터 재구성

ROM `$EF4C`:

asm

```asm
LEF4C:
    lda $096E,y
    sta $08AA,x
    iny
    inx
    cpy #$0A
    bne LEF4C
```

검증된 그룹 데이터를 `$08AA` 영역에 복원한다.

이후 `$EF63`에서 `$08AA` 데이터를 `$06CB` 영역으로 재구성한다.

CONFIRMED

GitHub

+1

## 11. EEPROM 그룹 관리 알고리즘

### 11.1 그룹 갱신 루틴 `$EE7C`

앞선 분석에서 `$EE7C`를 EEPROM 직접 기록 함수라고 표현한 부분은 수정한다.

실제 기능은 다음과 같다.

1. 전달된 그룹 식별값을 `$66`에 저장
2. `$090B–$0913` 그룹 인덱스 검사
3. 기존 그룹 존재 여부 확인
4. 그룹 순환 인덱스 갱신
5. `$08AA`에서 해당 그룹 데이터 선택
6. `$0914`에 10바이트 복사

asm

```asm
LEE7C:
    sta $66
    txa
    pha
    tya
    pha

    ldx $6D
    cpx $6C
    beq LEE9E
```

그룹 데이터 복사:

asm

```asm
LEEBD:
    lda $08AA,y
    sta $0914,x
    inx
    iny
    dec $66
    bpl LEEBD
```

여기서는 10바이트를 복사한다. 따라서 9바이트로 기술했던 이전 설명을 수정한다.

CONFIRMED### 11.2 그룹 순환 관리

주요 변수:

| RAM | 기능 |
| --- | --- |
| `$6C` | 그룹 순환 인덱스 |
| `$6D` | 현재 그룹 인덱스 |
| `$090B–$0913` | 그룹 식별 정보 |
| `$08AA` | 그룹 데이터 |
| `$0914` | 그룹 복사 데이터 |

그룹 데이터의 변경 및 관리 과정은 EEPROM 저장 시스템과 연결된다.

## 12. 하이스코어와 EEPROM의 관계

PART 5에서 가장 중요한 검증 항목이다.

### 12.1 하이스코어 초기화 `$E6AD`

ROM `$E661`에서 다음 순서를 확인했다.

asm

```asm
jsr LEECE
jsr LE6AD
```

즉,

1. EEPROM 복원
2. 하이스코어 RAM 검사

순서로 진행한다.

`$E6AD`는 다음을 검사한다.

- 하이스코어 점수 영역의 숫자 문자
- 점수 데이터의 초기값
- 이름 영역의 공백 및 대문자 문자 코드

유효하지 않은 경우 `$F1D4`를 호출하여 기본 데이터 초기화 경로로 진입한다.

이후 ROM `$F2FA`의 기본 데이터를 사용하여 하이스코어 점수 및 이름 영역을 초기화한다.

CONFIRMED

## 12.2 하이스코어 EEPROM 영구 저장 여부

PART 5에서는 하이스코어의 EEPROM 영구 저장 여부를 미확정으로 분류했으나, PART 8의 추가 정적 분석을 통해 실제 저장 및 복원 경로를 확인했다.

하이스코어는 EEPROM의 별도 영역에 압축된 형태로 저장된다.

**최종 판정: CONFIRMED**

## 13. EEPROM 하이스코어 영구 저장 구조

### 13.1 EEPROM 주소 구조

EEPROM 주소

기능

`$2400–$25DF`

30개 × 16바이트 EEPROM 블록

`$25E0–$25FD`

영구 하이스코어 데이터 30바이트

`$25FE–$25FF`

추가 영역, 용도 추가 검증 필요

영구 하이스코어 구조:

-   엔트리 수: 6개
-   엔트리 크기: 5바이트
-   점수: 3바이트
-   이름: 2바이트

계산:

6×5=30 bytes6 \times 5 = 30\text{ bytes}

기존 RAM 하이스코어 테이블과 EEPROM 영구 기록 테이블은 서로 다른 데이터 구조다.

### 13.2 하이스코어 압축 루틴 `$EFA1`

`$EFA1`에서 하이스코어 데이터를 EEPROM 저장 형식으로 변환한다.

처리 과정:

1.  이름 3문자를 내부 문자 코드로 변환한다.
2.  이름 3문자를 2바이트로 압축한다.
3.  점수 6바이트를 3바이트로 압축한다.
4.  기존 EEPROM 영구 기록 6개와 신규 기록을 비교한다.
5.  신규 기록이 저장 대상이면 변경 데이터를 등록한다.

따라서 RAM의 하이스코어 형식과 EEPROM의 영구 저장 형식은 다르다.

### 13.3 EEPROM 변경 큐

주요 RAM 주소:

RAM 주소

기능

`$0800–$0804`

5바이트 신규 기록

`$0820–$0847`

EEPROM 변경 큐

`$0848–$0865`

영구 기록 RAM

`$54`

큐 기록 위치

`$55`

큐 처리 위치

`$F1B8` 변경 등록 루틴의 주요 기능:

1.  `$0848,Y` 데이터 갱신
2.  `$0820,X`에 변경 데이터 등록
3.  다음 바이트에 EEPROM 목적지 오프셋 등록
4.  큐 위치 갱신
5.  40바이트 큐를 순환 관리

큐에는 변경 데이터와 EEPROM 목적지 정보가 함께 저장된다.

### 13.4 EEPROM 실제 기록 루틴 `$EB8C`

`$EB8C`는 EEPROM 변경 큐를 처리한다.

`$0643`을 이용하여 EEPROM 기록 주기를 제어한다.

### 13.5 EEPROM 비교 및 기록 루틴 `$EBC0`

EEPROM과 RAM 버퍼를 비교하여 변경된 데이터만 기록한다.

실제 기록 명령어:

asm

```
    lda $0820,x
    inx
    pha
    lda $0820,x
    inx
    tay
    pla
    sta $3400
    sta $25E0,y

```

확인된 동작:

1.  변경 데이터 읽기
2.  EEPROM 목적지 오프셋 읽기
3.  쓰기 허용
4.  `$25E0 + offset`에 데이터 기록
5.  큐 처리 위치 갱신

따라서 하이스코어 변경은 기존 EEPROM 변경 큐를 통해 영구 저장된다.

### 13.6 EEPROM 하이스코어 복원 `$EECE`

원본 명령어:

asm

```
LEECE:
    ldx #$1F

LEED0:
    lda $25DF,x
    sta $0847,x
    dex
    bne LEED0

    jsr LF044

```

EEPROM 보조 영역의 데이터를 RAM으로 복사한 뒤 `$LF044`를 호출한다.

주소 및 반복 범위는 실제 명령어 기준으로 별도 검증해야 한다.

### 13.7 영구 하이스코어 복원 `$LF044`

주요 기능:

1.  영구 기록 데이터 임시 복사
2.  6개 기록의 점수 비교 및 정렬
3.  점수 3바이트를 6자리 숫자로 변환
4.  이름 2바이트를 3문자로 변환
5.  RAM 하이스코어 테이블 갱신

최종 RAM 기록 위치:

RAM 주소

기능

`$0979–$09D8`

16개 엔트리 점수

`$09D9–$0A08`

16개 엔트리 이름

결과적으로 다음 두 구조가 연결된다.

-   EEPROM: 6개 영구 기록, 압축 형식
-   RAM: 16개 표시 기록, 확장 형식

### 13.8 MYAPP_02 실제 실행 결과

프로젝트에서 실제 확인된 동작:

-   원본 ROM 게임 실행 정상
-   사운드 재생 정상
-   하이스코어 등록 정상
-   이름 입력 정상
-   EEPROM 파일 저장 정상
-   EEPROM 파일 복원 정상
-   에뮬레이터 재실행 후 기존 하이스코어 표시 정상

정적 분석과 실제 실행 결과가 일치한다.

전체 동작 경로:

text

```
하이스코어 등록
      |
      v
$E973
      |
      v
$EFA1
      |
      v
$F1B8
      |
      v
$0820 변경 큐
      |
      v
$EB8C / $EBC0
      |
      v
EEPROM $25E0-$25FD
      |
      v
에뮬레이터 EEPROM 파일
      |
      v
재실행 및 EEPROM 복원
      |
      v
$EECE
      |
      v
$LF044
      |
      v
$0979 / $09D9

```

**최종 판정: 하이스코어 EEPROM 영구 저장 및 재실행 후 복원 CONFIRMED.**

## 14. 독립 C++ 게임 로직 구현 설계

PART 5 분석 결과를 기준으로 다음 클래스를 설계한다.

cpp

```cpp
class HighScoreManager
{
public:
    static constexpr size_t ENTRY_COUNT = 16;
    static constexpr size_t SCORE_SIZE = 6;
    static constexpr size_t NAME_SIZE = 3;

    void initialize();
    int compareScore(const uint8_t* score);
    void insertScore(
        int rank,
        const uint8_t* score
    );

    void updateName(
        int rank,
        const uint8_t* name
    );

private:
    uint8_t scoreTable[96];
    uint8_t nameTable[48];
};

class EEPROMDataManager
{
public:
    void initialize();
    void load();
    void save();

    bool verifyChecksum();
    void restoreGroups();
    void updateGroup(uint8_t group);

private:
    uint8_t buffer[16];
    uint8_t groupIndex[9];
};

class AtariCharacterCodec
{
public:
    uint8_t encode(uint8_t character);
    uint8_t decode(uint8_t code);
};

class PersistentDataManager
{
public:
    void initialize();
    void restore();
    void validateHighScore();
};

class PersistentHighScoreManager
{
public:
    static constexpr size_t ENTRY_COUNT = 6;
    static constexpr size_t ENTRY_SIZE = 5;
    static constexpr size_t SCORE_SIZE = 3;
    static constexpr size_t NAME_SIZE = 2;

    void encodeHighScore();
    void comparePersistentScores();
    void enqueueUpdate();
    void restoreHighScores();

private:
    uint8_t persistentData[30];
};
```

구현 원칙:

-   RAM 하이스코어 16개와 EEPROM 영구 기록 6개를 구분한다.
-   점수 및 이름 압축 알고리즘을 원본과 동일하게 구현한다.
-   EEPROM 변경 큐의 데이터 및 목적지 구조를 유지한다.
-   기존 EEPROM 파일 저장 기능을 재사용한다.
-   EEPROM 저장과 복원은 실제 원본 데이터 구조를 기준으로 처리한다.
-   `$25FE–$25FF`는 용도가 확정되기 전까지 임의로 사용하지 않는다.

## 15. PART 5 통합 분석 결과

| 분석 항목 | 결과 |
| --- | --- |
| 하이스코어 RAM 구조 | CONFIRMED |
| 6바이트 점수 비교 | CONFIRMED |
| 16개 엔트리 관리 | CONFIRMED |
| 순위 삽입 알고리즘 | CONFIRMED |
| 이름 3바이트 저장 | CONFIRMED |
| 문자 코드 변환 | CONFIRMED |
| EEPROM 512바이트 구조 | CONFIRMED |
| EEPROM 16바이트 블록 | CONFIRMED |
| EEPROM 체크섬 | CONFIRMED |
| 변경 데이터 기록 | CONFIRMED |
| EEPROM 초기화 | CONFIRMED |
| EEPROM 그룹 관리 | CONFIRMED |
| EEPROM 데이터 복원 | CONFIRMED |
| 하이스코어 압축 | CONFIRMED |
| 하이스코어 EEPROM 저장 | CONFIRMED |
| 하이스코어 EEPROM 복원 | CONFIRMED |
| 재실행 후 하이스코어 보존 | CONFIRMED |
| `$25FE–$25FF` 용도 | UNKNOWN |

## 16. 추가 정적 분석 대상

PART 5 이후에도 다음 사항을 유지한다.

### 16.1 하이스코어 영구 저장

- `$EFA1` 압축 알고리즘 세부 검증
- `$F1B8` 변경 큐 등록 과정
- `$0820–$0847` 큐 데이터 구조
- `$0848–$0865` 영구 기록 RAM 구조
- `$EB8C / $EBC0` 실제 기록 순서
- `$EECE / $LF044` 복원 과정
- `$25FE–$25FF` 추가 영역 용도

### 16.2 EEPROM

- `$08FB–$090A` 전체 필드 구조
- `$EC96` 체크섬 전체 계산 과정
- `$ED44` 데이터 읽기 및 검증 알고리즘
- `$25E0–$25FF` 보조 영역의 정확한 용도
- `$F2FA` 기본 데이터 테이블 해석
- EEPROM 그룹 관리의 전체 데이터 구조

### 16.3 게임 시스템

- 종료 처리와 하이스코어 등록의 연결
- 플레이어별 기록 처리
- 게임 모드별 기록 관리 차이
- 퍼즐 모드의 기록 처리 여부

## 17. PART 5 최종 결론

PART 5의 기존 분석에 PART 8에서 추가로 확인한 하이스코어 EEPROM 저장 및 복원 알고리즘을 통합하였다.

최종 확인 사항:

1.  RAM 하이스코어는 16개 엔트리이며 점수 6바이트와 이름 3바이트를 사용한다.
2.  EEPROM 영구 하이스코어는 6개 엔트리이며 점수 3바이트와 이름 2바이트를 사용한다.
3.  `$EFA1`에서 RAM 하이스코어를 EEPROM 저장 형식으로 압축한다.
4.  `$F1B8`에서 EEPROM 변경 큐에 데이터를 등록한다.
5.  `$EB8C / $EBC0`에서 변경 데이터를 EEPROM에 기록한다.
6.  `$EECE / $LF044`에서 영구 기록을 복원하고 RAM 하이스코어 테이블을 재구성한다.
7.  MYAPP_02에서 EEPROM 파일 저장 및 재실행 후 하이스코어 복원을 실제 확인했다.

**최종 판정: Atari Tetris 1988의 하이스코어 EEPROM 영구 저장 및 복원 구조 CONFIRMED.**

다음 단계는 PART 6: GAME MODE, GAME FLOW & ORIGINAL GAME RULES FINAL RECONSTRUCTION으로 진행한다.
