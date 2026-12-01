# PART 7. GAME ENGINE RECONSTRUCTION

## 게임 설정 · 게임판 · 블록 생성 · 점수 및 레벨 · Game Over 통합 분석 보고서

**MYAPP\_02 · Atari Tetris 1988 · Fixed ROM 정적 분석**

- 분석 범위: PART 7-1 \~ PART 7-5
- 분석 대상: `fixedrom.asm`, `fixedrom.txt`, `bank0rom.asm`, `bank1rom.asm`
- 분석 목적: 원본 Atari Tetris의 게임 엔진 내부 구조를 복원하고 독립 C++ 구현을 위한 기술 명세를 확립한다.
- 분석 기준: Fixed ROM의 실제 6502 명령어 및 RAM 데이터 흐름

---

# 1\. PART 7 전체 분석 개요

PART 7에서는 Atari Tetris의 핵심 게임 엔진을 다섯 영역으로 나누어 분석했다.

| 구분 | 분석 영역 | 핵심 주소 |
| --- | --- | --- |
| 7-1 | Menu Configuration & Game Mode Mapping | `$08BB`, `$0619`, `$CAF3`, `$D55B`, `$CB05` |
| 7-2 | Game Board Memory Structure | `$9DFA`, `$9E8F`, `$9F2A`, `$A0A3`, `$A17B`, `$A213` |
| 7-3 | Piece Generator & Random Sequence | `$B2D2`, `$B30E`, `$B47D`, `$B4AC`, `$B4B2` |
| 7-4 | Score & Level Formula | `$B295`, `$B4C5`, `$B4F1`, `$B53F`, `$A6D0`, `$A7AD`, `$B5A4` |
| 7-5 | Game Over & Player Termination | `$BAA9`, `$BB3A`, `$B8BC`, `$BA80`, `$BD38`, `$BF18`, `$BF40` |

이번 분석의 가장 중요한 결론은 다음과 같다.

**원본 게임은 단일 GameMode 또는 GameState 변수로 전체 동작을 제어하는 구조가 아니다.**

게임 설정, 플레이어 구성, 게임판, 난수 상태, 레벨 진행, 점수, 플레이어별 종료 상태 및 전체 세션 종료가 서로 독립적인 데이터 경로로 관리된다.

따라서 C++ 재구현에서도 이 책임을 분리해야 한다.

---

# 2\. PART 7-1. MENU CONFIGURATION & GAME MODE MAPPING

## 2.1 `$08BB`의 비트 구조

`$08BB`는 단순한 게임 모드 열거형이 아니다.

ROM에서 확인된 사용 방식은 두 가지다.

### 하위 2비트

`$A7AD`에서 사용한다.

asm

```asm
lda $08BB
and #$03
asl a
asl a
asl a
asl a
```

인덱스:

cpp

```cpp
modeIndex = modeBits & 0x03;
tableIndex = modeIndex * 16 + level;
```

총 네 가지 모드 인덱스를 제공한다.

### 비트 2

`$CA8C`에서 별도로 사용한다.

asm

```asm
lda $08BB
and #$04
beq LCAA5
```

이 비트는 `$06A8` 진행값과 연계된 이벤트 처리에 관여한다.

따라서 하위 2비트와 비트 2는 별도 기능이다.

## 2.2 `$0619` 초기화

`$AD62`에서 `$77` 데이터를 검사하여 `$0619`를 0 또는 1로 결정한다.

asm

```asm
lda #$00
sta $064E

; $77 데이터 검사

lda $064E
sta $0619
sta $0B
```

| 조건 | `$0619` | `$0B` |
| --- | --- | --- |
| `$77 == 0` | 0 | 0 |
| `$77 != 0` | 1 | 1 |

`$0619`는 `$08BB`와 별개로 관리된다.

## 2.3 `$CAF3` 이벤트 선택

asm

```asm
lda $0618
cmp #$31
bne LCAFF

lda #$29
clv
bvc LCB01

LCAFF:
lda #$2A
```

| `$0618` | 이벤트 |
| --- | --- |
| `$31` | `$29` |
| 그 외 | `$2A` |

## 2.4 `$D55B` 설정 갱신

`$D55B`는 `$0619`를 선택하고 `$0618`, `$C1`, `$0B`를 갱신한다.

사용 테이블:

asm

```asm
LCB3A:
.byte $00,$01

LCB3E:
.byte $01,$02
```

| `$0619` | `$CB3A` | `$CB3E` |
| --- | --- | --- |
| 0 | 0 | 1 |
| 1 | 1 | 2 |

## 2.5 `$CB05` 특수 진행 초기화

확인된 초기화:

| RAM | 값 |
| --- | --- |
| `$0008` | `$FE` |
| `$46` | `$00` |
| `$06B4` | `$14` |
| `$07` | `$06` |
| `$0B` | `$CB3A[$0619]` |
| `$91` | `$CB3A[$0619]` |

`$CB05`는 특수 진행 초기화 루틴으로 분류한다.

### PART 7-1 결론

- `$08BB`와 `$0619`는 독립적인 설정 변수다.
- `$08BB & $03`은 모드 테이블 인덱스다.
- `$08BB & $04`는 별도 진행 기능이다.
- `$0619`는 플레이어 구성 및 특수 진행과 연계된다.
- 메뉴의 공식 설정 명칭은 아직 미확정이다.

---

# 3\. PART 7-2. GAME BOARD MEMORY STRUCTURE

## 3.1 플레이어별 게임판 메모리

| 플레이어 | 시작 주소 | 종료 주소 | 크기 |
| --- | --- | --- | --- |
| Player 0 | `$0200` | `$03BF` | 448 bytes |
| Player 1 | `$0400` | `$05BF` | 448 bytes |

메모리 구조:

cpp

```cpp
constexpr int BoardRows = 28;
constexpr int BoardStride = 16;

constexpr int BoardSize =
    BoardRows * BoardStride; // 448
```

게임판은 28행 × 16바이트 구조다.

## 3.2 실제 플레이 영역

완성 행 검사 및 행 이동 루틴에서 사용하는 위치는 다음과 같다.

asm

```asm
ldy #$02
```

이후 12개 셀을 검사한다.

실제 검사 영역:

text

```text
Column 2 ~ Column 13
```

따라서:

- 전체 행 크기: 16바이트
- 실제 플레이 셀: 12개
- 나머지 영역: 경계 및 제어 데이터가 포함될 수 있음

## 3.3 행 초기화

`$A347` 및 `$A37D`에서 행을 초기화한다.

대표적인 경계값:

asm

```asm
lda #$F0
bit $0B
bpl LA34F
```

`$0B`의 부호에 따라 초기 경계값이 달라진다.

`$F0`과 `$F1`은 일반적인 빈 셀과 구분해야 한다.

## 3.4 게임판 주소 계산

`$9DFA`는 플레이어별 게임판 주소를 계산한다.

주요 입력:

| RAM | 역할 |
| --- | --- |
| `$87,X` | 블록 Y 위치 |
| `$89,X` | 블록 X 위치 |
| `$0B` | 게임판 구성 선택 |
| `$9E` | 주소 계산 중간값 |
| `$9B:$9C` | 작업 주소 포인터 |

Y 좌표는 16바이트 행 간격을 기준으로 계산한다.

X 좌표는 2바이트 단위로 변환한다.

## 3.5 작업 버퍼

`$9DFA`에서 게임판 일부를 작업 버퍼로 복사한다.

| 버퍼 | 시작 | 종료 | 크기 |
| --- | --- | --- | --- |
| Original | `$0110` | `$0147` | 56 |
| Working | `$0148` | `$017F` | 56 |

구조:

text

```text
7 rows × 8 bytes = 56 bytes
```

복사 방식:

- 8바이트 단위 복사
- 각 단위 이후 원본 주소에서 8바이트 건너뜀

따라서 원본 16바이트 행 구조의 일부를 추출한다.

## 3.6 Tetromino 마스크

`$9F6C`에서 블록 종류와 회전 상태를 이용하여 마스크 포인터를 선택한다.

입력:

- `$8B,X`: 블록 종류
- `$8F,X`: 회전 상태

마스크 데이터는 `$4000` 영역의 포인터 테이블을 통해 선택한다.

`$9EE8`은 마스크를 Working 버퍼에 적용한다.

## 3.7 충돌 검사

`$9F2A`는 4×4 블록 마스크를 이용하여 충돌을 검사한다.

핵심 처리:

asm

```asm
asl $1B
bcc L9F3C

lda $0148,x
beq L9F3C

stx $0A
```

충돌 결과:

| Carry Flag | 결과 |
| --- | --- |
| 1 | 충돌 없음 |
| 0 | 충돌 있음 |

호출부에서도 충돌 시 블록 위치를 복구한다.

## 3.8 완성 행 검사

`$A0A3`는 12개 셀을 검사한다.

asm

```asm
ldy #$0C

LA0A5:
lda ($1F),y
beq LA0F7

dey
bne LA0A5
```

수식:

$$
CompleteRow =
\bigwedge_{i=1}^{12}(Cell_i \neq 0)
$$

완성 행에는 `$F1`을 기록한다.

## 3.9 행 이동 및 삭제

주요 루틴:

- `$A17B`: 행 이동
- `$A213`: 삭제 행 탐색
- `$A26F`: 삭제 행 결과 처리
- `$B53F`: 점수 누적

행 간격은 16바이트다.

행을 이동한 뒤 `$A347`을 호출하여 원본 행을 초기화한다.

### PART 7-2 결론

게임판은 플레이어별 독립적인 448바이트 메모리 영역으로 구성된다.

실제 플레이 영역은 행당 12셀이고, 충돌 검사는 4×4 마스크와 56바이트 작업 버퍼를 사용한다.

---

# 4\. PART 7-3. PIECE GENERATOR & RANDOM SEQUENCE

## 4.1 주요 루틴

| 주소 | 기능 |
| --- | --- |
| `$B2D2` | 블록 생성 진입 |
| `$B30E` | 초기 블록 위치 |
| `$B34B` | 난수 상태 주소 계산 |
| `$B47D` | 신규 블록 선택 |
| `$B4AC` | 난수 생성 |
| `$B4B2` | 난수 상태 갱신 |
| `$B458–$B45D` | 초기 배치 데이터 |

## 4.2 블록 종류 선택

asm

```asm
LB47D:
jsr LB4AC
and #$07
beq LB47D

ldx $1B
sta $8B,x
sta $8D,x
```

알고리즘:

cpp

```cpp
do {
    piece = random.next() & 0x07;
} while (piece == 0);
```

결과적으로 블록 종류는 1\~7 범위다.

현재 확인한 경로에서는 7-bag 배열을 사용하지 않는다.

그러나 전체 ROM의 다른 경로까지 검증하기 전에는 7-bag 미사용을 최종 확정하지 않는다.

## 4.3 난수 알고리즘

상태:

| RAM | 역할 |
| --- | --- |
| `$00,X` | 첫 번째 상태 바이트 |
| `$01,X` | 두 번째 상태 바이트 |

`$B4AC`:

asm

```asm
LB4AC:
jsr LB4B2
jsr LB4B2
```

`$B4B2`:

asm

```asm
LB4B2:
lda L0000,x
eor $01,x
bne LB4BC

cmp $01,x
beq LB4BE

LB4BC:
asl a
asl a

LB4BE:
rol L0000,x
rol $01,x

lda L0000,x
rts
```

한 번의 `$B4AC` 호출에서 `$B4B2`의 명령어가 세 차례 실행된다.

6502 Carry Flag를 보존해야 하므로 일반적인 XORSHIFT로 대체하면 안 된다.

## 4.4 플레이어별 난수 상태

주소 계산:

$$
RNGAddress = PlayerIndex \times 2 + \$83
$$

| 플레이어 | 상태 |
| --- | --- |
| Player 0 | `$0083–$0084` |
| Player 1 | `$0085–$0086` |

각 플레이어는 별도 2바이트 상태를 사용한다.

초기 Seed는 아직 확인되지 않았다.

## 4.5 초기 블록 배치

데이터:

asm

```asm
LB458:
.byte $03,$09

LB45A:
.byte $00,$0D

LB45C:
.byte $EE,$12
```

`$B30E`는 `$0B`의 부호에 따라 초기 위치를 결정한다.

확인된 초기화:

- `$91,X = $14`
- `$062C,X = $14`
- `$87,X`: 초기 Y
- `$89,X`: 초기 X
- `$8F,X`: 회전 초기화

## 4.6 블록 생성 결과

블록 생성은 기존 `$8D,X` 값을 사용하는 경로와 신규 난수 선택 경로로 나뉜다.

블록이 게임판에 반영된 뒤 `$8B,X`는 0으로 초기화될 수 있다.

이는 게임판의 고정 블록 데이터 삭제와 다르다.

### PART 7-3 결론

원본은 플레이어별 2바이트 난수 상태를 사용하고, 난수 결과의 하위 3비트로 7종 블록을 선택한다.

한 번의 난수 생성 호출에서 상태 갱신은 3회 수행된다.

다만 초기 Seed, 전체 생성 확률, 연속 중복 여부 및 다른 경로의 생성 제한은 추가 검증 대상이다.

---

# 5\. PART 7-4. SCORE & LEVEL FORMULA

## 5.1 점수 처리 루틴

| 주소 | 기능 |
| --- | --- |
| `$B295` | 곱셈 및 숫자 변환 |
| `$B4C5` | 조건부 보정 |
| `$B4F1` | 점수 계산 |
| `$B53F` | 점수 누적 |
| `$A6D0` | 레벨 진행 |
| `$A7AD` | 레벨 기준 테이블 |
| `$B5A4` | 낙하 속도 선택 |

## 5.2 `$B4F1` 점수 계산

주요 계산:

$$
B = Level + 1
$$

`$0B`의 부호 비트가 설정되어 있으면:

$$
B = B + 3
$$

`$0614,Y >= 1`이면:

$$
B = B + 9
$$

마지막 입력:

$$
Input = B + \$0A
$$

이 값이 `$B295`로 전달된다.

## 5.3 `$B295` 곱셈

`$B295`는 Shift-and-Add 방식으로 계산한다.

결과 상한:

$$
Result = \min(B \times Input, 250)
$$

이후 반복적인 100 및 10 감산으로 숫자를 분리한다.

| RAM | 숫자 |
| --- | --- |
| `$1B` | 백의 자리 |
| `$1C` | 십의 자리 |
| `$1D` | 일의 자리 |

## 5.4 `$B4C5` 조건부 보정

`$062C,X`가 2 미만이면 숫자 세 자리를 두 배로 계산한다.

10진수 자리 간 Carry를 전달한다.

2 이상이면 보정하지 않는다.

## 5.5 `$B53F` 점수 누적

플레이어별 점수 영역:

| 플레이어 | 주소 |
| --- | --- |
| Player 0 | `$0600–$0605` |
| Player 1 | `$0606–$060B` |

점수는 6바이트로 저장된다.

`$B53F`는 세 자리 계산 결과를 기존 점수에 누적한다.

각 자리의 Carry를 상위 자리로 전달한다.

## 5.6 레벨 진행

`$A6D0`는 `$0649,X` 진행값을 `$06AF` 기준값과 비교한다.

$$
Progress \ge Threshold
$$

조건에 따라 현재 레벨을 갱신한다.

진행 카운터 상한:

$$
Progress_{\max} = \$78 = 120
$$

레벨 인덱스 범위:

$$
0 \le Level \le 15
$$

## 5.7 모드별 레벨 테이블

`$A7AD`에서:

$$
Index = Mode \times 16 + Level
$$

테이블 크기:

$$
4 \times 16 = 64 \text{ bytes}
$$

모드 인덱스는 `$08BB & $03`이다.

## 5.8 낙하 속도 테이블

`$B5A4`:

$$
SpeedIndex = Mode \times 16 + Level
$$

선택 결과는 `$91,X`에 저장된다.

낙하 속도 테이블은 `$B5C5–$B604`에 존재한다.

총 64바이트이며, 실제 값은 ROM 원본 바이트에서 추출해야 한다.

### PART 7-4 결론

점수, 레벨 및 낙하 속도는 별도 루틴과 테이블을 통해 관리된다.

특히 모드별 레벨 기준과 낙하 속도 테이블은 4개 모드 × 16단계 구조다.

라인 수별 공식 점수와 모드별 실제 점수 차이는 아직 추가 검증이 필요하다.

---

# 6\. PART 7-5. GAME OVER & PLAYER TERMINATION

## 6.1 플레이어 상태

주요 상태 변수:

| RAM | 역할 |
| --- | --- |
| `$35` | Player 0 상태 |
| `$36` | Player 1 상태 |

확인된 상태값:

| 값 | 확인된 동작 |
| --- | --- |
| 0 | 해당 상태 처리 없음 또는 비활성 |
| 1 | 진행 및 대기 처리 |
| 2 | 점수 및 통계 갱신 |
| 3 | 종료 관련 진행 |
| 4 | Game Over 관련 처리 |
| 5 | 종료 애니메이션 및 후속 처리 |

정확한 상태 명칭은 모든 호출부를 대조하기 전까지 잠정적으로 사용한다.

## 6.2 `$BAA9` 플레이어 종료 검사

`$BAA9`는 플레이어별 포인터가 가리키는 10바이트 영역을 검사한다.

$$
Result = \bigvee_{i=0}^{9}Memory[i]
$$

결과가 0이 아니면 `$BB3A`로 이동한다.

결과가 0이면 후속 진행 경로를 실행한다.

따라서 이 루틴은 게임판 전체를 직접 검사하는 것이 아니라 지정된 10바이트 영역을 검사한다.

## 6.3 `$BB3A` Game Over 상태 설정

asm

```asm
LBB3A:
lda #$04
sta $35,x

lda #$2D
sta $0677,x

lda #$00
sta $0679,x
```

종료 상태 및 관련 이벤트 데이터를 기록한다.

## 6.4 2인 게임 종료 분기

상대 플레이어의 활성 여부와 상태를 검사한다.

주요 데이터:

- `$77,Y`: 상대 플레이어 설정
- `$35,Y`: 상대 플레이어 상태
- `$30,Y`, `$31,Y`: 추가 조건 데이터

조건에 따라:

- 상태 4 유지
- 상태 5 전환
- `$069F,X = $4C`
- `$069D,X = $7D`

등의 처리가 발생한다.

상태 5는 `$BA40`에서 타이머를 감소시키고 종료 애니메이션 후 상태를 정리한다.

## 6.5 `$B8BC` 상태 처리

`$B8BC`는 플레이어별 상태를 처리하는 루틴이다.

따라서 `$35/$36`을 Boolean GameOver 변수로 축약해서는 안 된다.

각 플레이어의 진행 상태를 독립적으로 유지해야 한다.

## 6.6 `$BA80` 종료 시퀀스 초기화

초기화:

| RAM | 값 |
| --- | --- |
| `$06A5` | 1 |
| `$06B1` | 0 |
| `$06B2` | 0 |
| `$06B3` | 0 |

`$06A7`에 따라 이벤트 `$0F`, `$10`, `$11`을 선택한다.

## 6.7 `$BD38` 종료 이벤트

`$29`, `$2A` 입력 상태와 `$06B3` 카운터 등을 이용해 종료 시퀀스를 진행한다.

종료 진행은 플레이어 상태와 별도로 관리된다.

## 6.8 `$BF18` 종료 완료 조건

종료 유형 `$06A7`에 따라 `$06A5`의 종료 기준값이 달라진다.

| `$06A7` | 기준 |
| --- | --- |
| 0 | `$7C` |
| 1 | `$7C` |
| 2 | `$B6` |

`$06BF`가 설정되면 완료 처리로 진입한다.

## 6.9 `$BF40` 전체 종료 정리

asm

```asm
lda #$00
sta $06A5

lda #$1E
sta $43

lda #$00
sta $35
sta $36

inc $06A7
```

`$06A7`은 0\~2 범위에서 순환한다.

이 루틴은 두 플레이어의 상태를 동시에 초기화한다.

따라서 플레이어 개별 Game Over와 전체 종료 시퀀스는 분리해야 한다.

## 6.10 메인 게임 루프

메인 루프는 두 플레이어를 개별적으로 업데이트한다.

종료 시퀀스가 진행 중이면 일반 게임 처리 대신 종료 이벤트 경로를 실행한다.

특수 진행 `$08 = $FE`에서는 일반 플레이어 업데이트 일부를 건너뛰는 별도 분기가 존재한다.

### PART 7-5 결론

게임 종료는 플레이어별 상태 머신과 전체 세션 종료 이벤트 시스템으로 분리되어 있다.

플레이어 하나가 종료 상태가 되더라도 즉시 전체 게임 세션이 종료된다고 볼 수 없다.

퍼즐 모드 완료 조건 및 종료 후 메뉴 복귀 경로는 추가 검증이 필요하다.

---

# 7\. PART 7 통합 RAM 메모리 맵

다음은 PART 7에서 확인한 주요 RAM 변수의 통합 목록이다.

| RAM | 기능 | 분석 영역 |
| --- | --- | --- |
| `$00–$01` | 난수 상태 | 7-3 |
| `$07–$08` | 초기화 및 특수 진행 | 7-1, 7-3 |
| `$0B` | 플레이어 구성 관련 값 | 7-1, 7-2 |
| `$1B–$20` | 주소 및 계산 작업 영역 | 7-2, 7-4 |
| `$35–$36` | 플레이어 상태 | 7-5 |
| `$39–$3A` | 검사 영역 포인터 | 7-5 |
| `$46` | 특수 진행 초기화 데이터 | 7-1 |
| `$77–$78` | 플레이어 구성 데이터 | 7-1, 7-5 |
| `$83–$86` | 플레이어별 RNG 상태 | 7-3 |
| `$87–$91` | 블록 위치 및 상태 | 7-3 |
| `$99` | 충돌 및 주소 계산 | 7-2 |
| `$9B–$9E` | 주소 계산 포인터 | 7-2 |
| `$0110–$0147` | 원본 작업 버퍼 | 7-2 |
| `$0148–$017F` | 충돌 작업 버퍼 | 7-2 |
| `$0200–$03BF` | Player 0 게임판 | 7-2 |
| `$0400–$05BF` | Player 1 게임판 | 7-2 |
| `$0600–$060B` | 플레이어별 점수 | 7-4 |
| `$060C–$060F` | 레벨 및 진행 통계 관련 데이터 | 7-4 |
| `$0614–$0619` | 점수 및 구성 데이터 | 7-1, 7-4 |
| `$062C` | 조건부 점수 보정 관련 값 | 7-4 |
| `$0649` | 진행 카운터 | 7-4 |
| `$06AF` | 레벨 기준값 | 7-4 |
| `$06A5–$06BF` | 종료 시퀀스 상태 | 7-5 |

주의: 위 표는 주요 사용처를 기준으로 정리한 것이다. 모든 RAM의 단일 의미를 확정한 최종 메모리 맵은 아니다.

---

# 8\. C++ 독립 구현 권장 아키텍처

원본 ROM의 동작을 유지하면서 현대적인 C++ 구조로 재구성하기 위한 권장 설계다.

## 8.1 전체 클래스 구조

cpp

```cpp
class GameConfiguration;
class GameModeController;

class GameBoard;
class BoardWorkspace;
class CollisionDetector;
class LineClear;

class AtariRandom;
class PieceGenerator;

class ScoreManager;
class LevelManager;

class PlayerStateController;
class GameEndingController;
class GameSessionController;

class AtariGameEngine;
```

## 8.2 설정 시스템

cpp

```cpp
struct GameConfiguration {
    uint8_t modeBits;
    uint8_t playerConfig;
    uint8_t initialParam;
    uint8_t progressValue;
};

class GameModeController {
public:
    uint8_t getModeIndex() const {
        return config.modeBits & 0x03;
    }

    bool hasSpecialModeFlag() const {
        return (config.modeBits & 0x04) != 0;
    }

private:
    GameConfiguration config{};
};
```

## 8.3 게임판

cpp

```cpp
class GameBoard {
public:
    static constexpr int Rows = 28;
    static constexpr int Stride = 16;
    static constexpr int PlayWidth = 12;

    std::array<uint8_t, Rows * Stride> cells{};

    uint8_t& at(int row, int col) {
        return cells[row * Stride + col];
    }
};
```

## 8.4 난수 및 블록 생성

cpp

```cpp
struct RandomState6502 {
    uint8_t low;
    uint8_t high;
};

class AtariRandom {
public:
    uint8_t next(RandomState6502& state);
};

class PieceGenerator {
public:
    uint8_t generate(int player);

private:
    AtariRandom random;
    RandomState6502 states[2]{};
};
```

## 8.5 점수 및 레벨

cpp

```cpp
class ScoreManager {
public:
    void calculatePieceScore(int player);
    void addScore(int player,
                  const std::array<uint8_t, 3>& value);
};

class LevelManager {
public:
    void updateProgress(int player);

    uint8_t getLevel(int player) const;
    uint8_t getFallDelay(int player, uint8_t mode) const;

private:
    uint8_t level[2]{};
    uint8_t progress[2]{};

    std::array<uint8_t, 64> thresholds{};
    std::array<uint8_t, 64> fallDelays{};
};
```

## 8.6 게임 종료

cpp

```cpp
enum class PlayerState : uint8_t {
    Inactive = 0,
    Playing = 1,
    Result = 2,
    Ending = 3,
    GameOver = 4,
    EndingAnimation = 5
};

class PlayerStateController {
public:
    void update(int player);
    void checkGameOver(int player);
    void processEnding(int player);
};

class GameEndingController {
public:
    void initialize();
    void update();
    void complete();
};

class GameSessionController {
public:
    void update();
    void checkPlayers();
    void beginEnding();
};
```

---

# 9\. PART 7 전체 분석 판정

| 분석 항목 | 결과 |
| --- | --- |
| `$08BB` 모드 비트 구조 | CONFIRMED |
| `$0619` 구성 초기화 | CONFIRMED |
| `$CAF3` 이벤트 선택 | CONFIRMED |
| `$D55B` 설정 변경 | CONFIRMED |
| `$CB05` 특수 진행 초기화 | CONFIRMED |
| 플레이어별 448바이트 게임판 | CONFIRMED |
| 28×16 게임판 구조 | CONFIRMED |
| 실제 12셀 검사 영역 | CONFIRMED |
| 56바이트 작업 버퍼 | CONFIRMED |
| 4×4 Tetromino 마스크 | CONFIRMED |
| 충돌 검사 Carry 의미 | CONFIRMED |
| 완성 행 검사 및 표시 | CONFIRMED |
| 행 이동 및 삭제 경로 | CONFIRMED |
| 1\~7 블록 종류 선택 | CONFIRMED |
| 2바이트 RNG 상태 | CONFIRMED |
| RNG 갱신 3회 | CONFIRMED |
| 플레이어별 RNG 주소 | CONFIRMED |
| 점수 계산 및 누적 구조 | CONFIRMED |
| 6바이트 점수 저장 | CONFIRMED |
| 4×16 레벨 테이블 | CONFIRMED |
| 4×16 낙하 속도 테이블 | CONFIRMED |
| 플레이어별 종료 상태 | CONFIRMED |
| 종료 이벤트 처리 | CONFIRMED |
| 전체 종료 상태 초기화 | CONFIRMED |

## 9.1 추가 검증 대상

| 항목 | 상태 |
| --- | --- |
| 메뉴 설정의 공식 명칭 | UNKNOWN |
| 4개 모드의 공식 명칭 | UNKNOWN |
| 게임판 모든 경계 데이터 의미 | UNKNOWN |
| Tetromino 7종의 번호와 도형 대응 | 추가 검증 |
| RNG 초기 Seed | UNKNOWN |
| 7-bag 미사용 여부의 전체 ROM 확정 | UNKNOWN |
| 블록 생성 확률 | 추가 검증 |
| 라인 수별 정확한 점수 공식 | 추가 검증 |
| 64개 낙하 속도 원본 값 | 추가 검증 |
| 퍼즐 모드 완료 조건 | UNKNOWN |
| 종료 후 메뉴 복귀 경로 | 추가 검증 |

---

# 10\. 다음 단계: PART 8 분석 계획

PART 7에서는 게임 엔진의 주요 동작을 복원했다.

다음 단계에서는 아직 확정되지 않은 데이터와 실제 게임 화면의 연결을 분석하는 것이 좋다.

## PART 8-1. TETROMINO DATA FINAL EXTRACTION

- `$4000` 포인터 테이블 전체 추출
- `$9FAE` 마스크 데이터 추출
- 7종 블록과 실제 도형 대응
- 4개 회전 상태의 데이터 구조
- C++ 블록 마스크 생성기 구현

## PART 8-2. RNG & PIECE DISTRIBUTION VALIDATION

- `$0083–$0086` Seed 초기화 추적
- 6502 난수 알고리즘 독립 구현
- 난수 상태 순환 분석
- 블록 생성 확률 통계 검증
- 연속 중복 및 7-bag 여부 검증

## PART 8-3. SCORE & SPEED TABLE EXTRACTION

- `$A76D–$A7AC` 레벨 기준 테이블 추출
- `$B5C5–$B604` 속도 테이블 추출
- `$B295` 곱셈 결과 테스트
- `$B4C5` 조건부 보정 테스트
- `$B53F` 점수 누적 결과 검증

## PART 8-4. GAME SESSION FINAL RECONSTRUCTION

- `$AD4E` 초기화 경로
- `$E649–$E661` 이벤트 디스패처
- 종료 후 메뉴 복귀 경로
- 1인 및 2인 게임 종료 차이
- 퍼즐 모드 완료 조건
- 세션 재시작과 새 게임 초기화 구분

---

# 11\. 최종 결론

PART 7의 분석으로 Atari Tetris 1988의 핵심 게임 엔진 구조를 상당 부분 복원했다.

가장 중요한 발견은 다음 다섯 가지다.

1. **설정 시스템:** `$08BB`와 `$0619`는 독립적인 설정 경로를 가지며, 모드 비트와 플레이어 구성 데이터를 구분해야 한다.
2. **게임판:** 플레이어마다 448바이트의 28×16 게임판이 존재하며, 실제 플레이 영역은 행당 12셀이다. 충돌 검사에는 별도의 56바이트 작업 버퍼와 4×4 마스크가 사용된다.
3. **블록 생성:** 플레이어별 2바이트 난수 상태를 사용하고, 난수 결과의 하위 3비트로 블록 종류를 선택한다. 한 번의 생성 호출에서 상태 갱신은 세 차례 발생한다.
4. **점수 및 레벨:** 점수는 6바이트 영역에 누적되며, 레벨과 낙하 속도는 각각 모드별 64바이트 테이블을 통해 결정된다.
5. **게임 종료:** 플레이어별 상태 머신과 전체 세션 종료 이벤트는 독립적으로 동작한다. Game Over를 단일 Boolean 값으로 구현해서는 안 된다.

**최종 기술적 판단:**

원본 게임의 독립 C++ 재구현은 단일 Game 클래스에 모든 기능을 집중하는 방식보다, Configuration, Board, PieceGenerator, ScoreManager, LevelManager, PlayerStateController 및 GameSessionController로 분리하는 구조가 적합하다.

다만 본 보고서의 CONFIRMED는 제공된 어셈블리 코드와 설명에서 확인된 명령어 및 데이터 흐름을 뜻한다. 전체 ROM에 대한 독립적인 바이트 단위 검증이나 실행 결과까지 완료했다는 의미는 아니다.

PART 7은 게임 엔진 복원의 기반 분석으로 완료하고, 미확정 테이블 및 특수 모드 조건은 PART 8에서 추가 검증한다.
