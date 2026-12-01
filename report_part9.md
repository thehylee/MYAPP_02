# PART 9. SCORE, LEVEL & SPEED FINAL RECONSTRUCTION

**MYAPP\_02 · Atari Tetris 1988 · Fixed ROM 정적 분석 보고서**

- 분석 대상: `fixedrom.asm`, `fixedrom.txt`
- 분석 범위: 점수 계산, 레벨 진행, 낙하 속도
- 분석 목적: 원본 ROM의 점수 산출 공식과 레벨·속도 테이블을 복원하고 독립 C++ 구현 명세를 확립한다.
- 분석 기준: 6502 명령어, Carry Flag, RAM 데이터 흐름 및 원본 ROM 바이트

---

# 1\. 분석 범위

| 구분 | 분석 영역 | 주요 주소 |
| --- | --- | --- |
| 9-1 | 레벨 진행 | `$A6D0–$A7AC` |
| 9-2 | 레벨 테이블 선택 | `$A7AD` |
| 9-3 | 점수 곱셈 | `$B295` |
| 9-4 | 점수 보정 | `$B4C5` |
| 9-5 | 점수 계산 | `$B4F1` |
| 9-6 | 점수 누적 | `$B53F` |
| 9-7 | 낙하 속도 선택 | `$B5A4` |
| 9-8 | 낙하 속도 테이블 | `$B5C5–$B604` |

분석 결과는 다음 세 가지로 구분한다.

- CONFIRMED: 원본 ROM 바이트와 명령어에서 확인
- INFERRED: 명령어 흐름을 바탕으로 해석
- UNKNOWN: 추가 분석 및 실행 검증 필요

---

# 2\. 레벨 진행 시스템

## 2.1 레벨 관련 RAM

| RAM | 기능 |
| --- | --- |
| `$0649,X` | 플레이어별 진행 카운터 |
| `$0615,Y` | 플레이어별 레벨 인덱스 |
| `$06AF` | 현재 비교할 레벨 임계값 |
| `$06B0` | 현재 레벨 인덱스 임시 저장 |
| `$08BB` | 게임 모드 설정 |

## 2.2 레벨 테이블 선택

루틴 `$A7AD`:

asm

```asm
LA7AD:
    sta $064D
    tya
    pha
    lda $08BB
    and #$03
    asl a
    asl a
    asl a
    asl a
    clc
    adc $064D
    tay
    lda LA76D,y
    sta $06AF
    pla
    tay
    rts
```

인덱스 공식:

cpp

```cpp
index = (gameMode & 0x03) * 16 + levelIndex;
threshold = levelTable[index];
```

따라서 레벨 테이블은 4개 모드 × 16단계 구조이다.

## 2.3 원본 레벨 테이블

ROM 주소 `$A76D–$A7AC`, 총 64바이트.

cpp

```cpp
static const uint8_t levelThreshold[4][16] =
{
    {
        0x01, 0x04, 0x09, 0x0E,
        0x12, 0x1B, 0x24, 0x2C,
        0x35, 0x3E, 0x47, 0x50,
        0x59, 0x62, 0x6B, 0x73
    },
    {
        0x01, 0x04, 0x08, 0x0C,
        0x11, 0x15, 0x19, 0x22,
        0x2C, 0x34, 0x43, 0x4D,
        0x56, 0x60, 0x69, 0x6E
    },
    {
        0x01, 0x04, 0x07, 0x0B,
        0x0F, 0x13, 0x17, 0x20,
        0x28, 0x2F, 0x3A, 0x44,
        0x4E, 0x58, 0x61, 0x69
    },
    {
        0x01, 0x03, 0x06, 0x09,
        0x0C, 0x0F, 0x12, 0x1A,
        0x24, 0x2A, 0x32, 0x3C,
        0x46, 0x50, 0x5A, 0x64
    }
};
```

판정: CONFIRMED.

## 2.4 레벨 진행 방식

`$A732–$A763`에서 진행 카운터와 모드별 임계값을 비교한다.

확인된 처리:

1. 현재 레벨 임계값 조회
2. 진행 카운터와 비교
3. 진행 카운터 증가
4. 상한값 `$78` 적용
5. 16개 레벨 임계값을 순회
6. 임계값에 도달하면 레벨 인덱스 갱신

중요한 점은 레벨이 단순히 시간이나 완성 행 수에 의해 직접 증가하는 구조가 아니라는 것이다.

진행 카운터의 증가 조건과 발생 이벤트는 추가적인 호출 경로 분석이 필요하다.

---

# 3\. 낙하 속도 시스템

## 3.1 낙하 속도 선택 루틴

ROM 주소 `$B5A4`.

asm

```asm
LB5A4:
    txa
    asl a
    tay
    lda $0615,y
    sta $91,x
    tay
    lda $08BB
    and #$03
    asl a
    asl a
    asl a
    asl a
    sta $064D
    tya
    clc
    adc $064D
    tay
    lda LB5C5,y
    sta $91,x
    rts
```

인덱스 계산:

cpp

```cpp
index = (gameMode & 0x03) * 16 + levelIndex;
gravity = gravityTable[index];
```

최종 낙하 카운터는 `$91,X`에 기록된다.

## 3.2 원본 낙하 속도 테이블

ROM 주소 `$B5C5–$B604`, 총 64바이트.

cpp

```cpp
static const uint8_t gravityTable[4][16] =
{
    {
        0x1E, 0x19, 0x14, 0x10,
        0x0C, 0x0B, 0x0A, 0x09,
        0x08, 0x07, 0x06, 0x05,
        0x04, 0x04, 0x04, 0x03
    },
    {
        0x19, 0x14, 0x10, 0x0C,
        0x0A, 0x0B, 0x09, 0x08,
        0x07, 0x06, 0x05, 0x04,
        0x04, 0x04, 0x03, 0x03
    },
    {
        0x14, 0x10, 0x0E, 0x0C,
        0x0A, 0x09, 0x08, 0x07,
        0x06, 0x05, 0x04, 0x04,
        0x04, 0x03, 0x03, 0x03
    },
    {
        0x12, 0x10, 0x0D, 0x0B,
        0x09, 0x07, 0x06, 0x05,
        0x04, 0x04, 0x04, 0x04,
        0x03, 0x03, 0x03, 0x03
    }
};
```

판정: CONFIRMED.

참고: 속도값이 작을수록 낙하 간격이 짧아진다. 실제 프레임 단위 동작은 게임 루프의 카운터 감소 및 갱신 시점과 함께 검증해야 한다.

---

# 4\. 점수 계산 시스템

## 4.1 점수 계산 호출 경로

주요 루틴:

| 주소 | 기능 |
| --- | --- |
| `$9C50` | 블록 고정 경로 |
| `$9F2A` | 충돌 검사 |
| `$9EE8` | 블록 마스크 적용 |
| `$B4F1` | 점수 계산 |
| `$B295` | 곱셈 및 10진 자릿수 변환 |
| `$B4C5` | 조건부 점수 보정 |
| `$B53F` | 기존 점수 누적 |

확인된 호출 흐름:

text

```text
블록 고정 처리
      |
    $9F2A
      |
    $9EE8
      |
    $B4F1
      |
    $B295
      |
    $B4C5
      |
  점수 임시 저장
      |
    $B53F
      |
  최종 점수 갱신
```

단, `$B4F1`은 블록 고정 경로 이외에도 다른 루틴에서 호출될 수 있으므로 모든 점수 발생 경로를 동일하게 취급해서는 안 된다.

## 4.2 `$B4F1` 점수 계산

원본 명령어:

asm

```asm
LB4F1:
    txa
    asl a
    tay

    lda $0615,y
    clc
    adc #$01

    bit $0B
    bpl LB501

    clc
    adc #$03

LB501:
    sta $1B

    lda $0614,y
    cmp #$01
    bcc LB510

    lda $1B
    adc #$09
    sta $1B

LB510:
    lda $1B
    clc
    adc $0A
    jsr LB295
    jsr LB4C5
```

### 계산 변수

| RAM | 기능 |
| --- | --- |
| `$0615,Y` | 플레이어 레벨 인덱스 |
| `$0614,Y` | 추가 보정 조건 |
| `$0B` | 상태 플래그 |
| `$0A` | 점수 계산에 추가되는 값 |
| `$1B` | 곱셈 피연산자 및 결과 자릿수 |
| `$1C` | 곱셈 작업값 및 결과 자릿수 |
| `$1D` | 결과의 1의 자리 |

### Carry Flag 주의사항

다음 명령어가 중요하다.

asm

```asm
lda $0614,y
cmp #$01
bcc LB510

lda $1B
adc #$09
```

`CMP #$01`에서 `$0614,Y >= 1`이면 Carry Flag가 1로 설정된다.

따라서 `ADC #$09`는 실제로 10을 더한다.

중간 계산을 표현하면 다음과 같다.

cpp

```cpp
int factor = levelIndex + 1;

if (negativeFlag)
    factor += 3;

if (playerCondition >= 1)
    factor += 10;
```

이는 산술 흐름을 설명하기 위한 표현이며, 6502의 8비트 연산과 플래그 동작을 최종 구현에서 재현해야 한다.

---

# 5\. `$B295` — 곱셈 및 10진 변환

## 5.1 원본 명령어

asm

```asm
LB295:
    sta $1C
    ldy #$00

LB299:
    lsr $1C
    bcc LB2A4

    tya
    clc
    adc $1B
    bcs LB2B2
    tay

LB2A4:
    lda $1C
    beq LB2AE

    asl $1B
    bcc LB299
    bcs LB2B2

LB2AE:
    cpy #$FA
    bcc LB2B4

LB2B2:
    ldy #$FA

LB2B4:
    lda #$00
    sta $1B
    sta $1C
    tya

LB2BB:
    cmp #$64
    bcc LB2C5
    sbc #$64
    inc $1B
    bne LB2BB

LB2C5:
    cmp #$0A
    bcc LB2CF
    sbc #$0A
    inc $1C
    bne LB2C5

LB2CF:
    sta $1D
    rts
```

## 5.2 실제 기능

이 루틴은 다음 기능을 수행한다.

1. `$1B`와 입력값을 이용한 시프트·덧셈 곱셈
2. 250을 초과하는 결과의 상한 처리
3. 결과를 100의 자리로 분리
4. 결과를 10의 자리로 분리
5. 결과를 1의 자리로 분리

결과 구조:

| RAM | 결과 |
| --- | --- |
| `$1B` | 100의 자리 |
| `$1C` | 10의 자리 |
| `$1D` | 1의 자리 |

곱셈 결과의 최대값은 `$FA`, 즉 250이다.

따라서 다음과 같은 단순 정수 곱셈으로 대체하는 것은 적절하지 않다.

cpp

```cpp
score = a * b;
```

원본의 250 상한과 6502의 오버플로 처리까지 구현해야 한다.

---

# 6\. `$B4C5` — 조건부 점수 보정

원본 명령어:

asm

```asm
LB4C5:
    lda $062C,x
    cmp #$02
    bcs LB4F0

    lda $1D
    adc $1D
    cmp #$0A
    bcc LB4D6
    sbc #$0A

LB4D6:
    sta $1D

    lda $1C
    adc $1C
    cmp #$0A
    bcc LB4E2
    sbc #$0A

LB4E2:
    sta $1C

    lda $1B
    adc $1B
    cmp #$0A
    bcc LB4EE
    sbc #$0A

LB4EE:
    sta $1B

LB4F0:
    rts
```

조건:

cpp

```cpp
if (ram[0x062C + playerIndex] < 2)
{
    // 10진 자릿수별 2배 처리
}
```

이 루틴은 일반적인 정수 곱셈이 아니라 10진 자릿수별로 2배 연산을 수행한다.

Carry Flag가 다음 자릿수 연산에 전달되므로 각 자릿수를 독립적으로 두 배 처리해서는 안 된다.

`$062C,X`의 전체 의미와 모든 변경 경로는 PART 10 및 후속 상태 분석에서 추가 확인한다.

판정: 조건부 2배 처리 CONFIRMED. 상태 변수의 전체 의미는 UNKNOWN.

---

# 7\. `$B53F` — 최종 점수 누적

## 7.1 플레이어별 점수 주소

asm

```asm
LB53F:
    txa
    sta $1E
    asl a
    adc $1E
    asl a
    tay
```

플레이어 인덱스로 6바이트 점수 영역을 선택한다.

## 7.2 점수 저장 구조

| RAM | 기능 |
| --- | --- |
| `$0600–$0605` | Player 0 점수 |
| `$0606–$060B` | Player 1 점수 |

실제 점수는 6자리 10진수 문자 형태로 관리된다.

## 7.3 누적 알고리즘

`$B53F`는 다음 순서로 계산한다.

1. 1의 자리 덧셈
2. Carry 처리
3. 10의 자리 덧셈
4. Carry 처리
5. 100의 자리 덧셈
6. 상위 자릿수로 Carry 전달
7. 6자리 점수 갱신
8. `$79,X` 누적 카운터 증가

원본은 `$3A`와 비교한 뒤 `$0A`를 빼는 방식으로 ASCII 숫자 자릿수의 올림을 처리한다.

따라서 C++ 구현은 단순한 정수 덧셈뿐 아니라 6자리 제한 및 숫자 표현을 재현해야 한다.

---

# 8\. 독립 C++ 구현 명세

## 8.1 LevelSystem

cpp

```cpp
class AtariLevelSystem
{
public:
    static constexpr int MODE_COUNT = 4;
    static constexpr int LEVEL_COUNT = 16;

    static const uint8_t levelThreshold[4][16];

    uint8_t getThreshold(
        uint8_t mode,
        uint8_t level
    ) const;
};
```

## 8.2 GravitySystem

cpp

```cpp
class AtariGravitySystem
{
public:
    static constexpr int MODE_COUNT = 4;
    static constexpr int LEVEL_COUNT = 16;

    static const uint8_t gravityTable[4][16];

    uint8_t getGravity(
        uint8_t mode,
        uint8_t level
    ) const;
};
```

## 8.3 ScoreSystem

cpp

```cpp
class AtariScoreSystem
{
public:
    struct DecimalScore
    {
        uint8_t hundreds;
        uint8_t tens;
        uint8_t ones;
    };

    DecimalScore calculate(
        uint8_t level,
        uint8_t statusFlags,
        uint8_t playerCondition,
        uint8_t additionalValue,
        uint8_t scoreMode
    );

    void addToPlayerScore(
        uint8_t player,
        const DecimalScore& score
    );
};
```

주의: 위 클래스는 독립 구현을 위한 인터페이스 제안이다. 실제 함수의 입력 변수와 RAM 매핑은 원본 호출 경로를 기준으로 확정해야 한다.

---

# 9\. 추가 검증 작업

| 항목 | 상태 |
| --- | --- |
| 레벨 테이블 64바이트 | CONFIRMED |
| 속도 테이블 64바이트 | CONFIRMED |
| 모드별 테이블 인덱싱 | CONFIRMED |
| 낙하 카운터 `$91,X` | CONFIRMED |
| 점수 곱셈 루틴 | CONFIRMED |
| 곱셈 결과 250 상한 | CONFIRMED |
| 10진 자릿수 변환 | CONFIRMED |
| 조건부 2배 처리 | CONFIRMED |
| 6자리 점수 누적 | CONFIRMED |
| `$0A`의 모든 생산 경로 | 추가 검증 |
| `$062C,X`의 전체 의미 | 추가 검증 |
| 점수 이벤트별 테스트 벡터 | 미완료 |
| 레벨 진행 이벤트 전체 경로 | 추가 검증 |
| 실제 프레임 단위 낙하 속도 | 추가 검증 |
| 모드별 점수 차이 | 추가 검증 |

---

# 10\. 최종 결론

PART 9에서 다음 사항을 복원했다.

1. 모드별 레벨 임계값 64바이트
2. 모드별 낙하 속도 64바이트
3. 레벨 테이블 선택 및 인덱싱 방식
4. 낙하 속도 선택 방식
5. 점수 계산의 6502 산술 구조
6. 곱셈과 250 상한 처리
7. 조건부 점수 2배 처리
8. 6자리 점수 누적 및 Carry 처리

특히 점수 계산은 일반적인 테트리스 점수표를 사용하는 구조가 아니다.

원본 ROM의 `$B4F1 → $B295 → $B4C5 → $B53F` 순서를 그대로 재현해야 한다.

**최종 판정: 점수·레벨·낙하 속도의 핵심 ROM 구조 복원 완료. 세부 이벤트 조건 및 실행 결과 대조는 추가 검증 필요.**

---

# 11\. 분석 자료

- `fixedrom.asm`
- `fixedrom.txt`
- `report_part1.md` \~ `report_part8.md`

주요 ROM 주소:

- `$A76D–$A7AC`
- `$A7AD`
- `$B295`
- `$B4C5`
- `$B4F1`
- `$B53F`
- `$B5A4`
- `$B5C5–$B604`

