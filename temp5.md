# Atari Tetris 1988 역공학 분석 보고서

# PART 12 — Task Engine과 Video 갱신 구조 분석 (중간보고서)

- 프로젝트: MYAPP\_02
- 분석 대상: Atari Tetris 1988
- 분석 범위: Fixed ROM / Bank ROM
- 분석 방식: 정적 분석 우선
- 보고서 상태: 중간보고서
- 선행 분석: PART 1 \~ PART 11

---

## 1\. 분석 목적

PART 12의 목적은 PART 11에서 복원한 Task Engine과 실제 게임 화면 갱신 사이의 관계를 규명하는 것이다.

주요 분석 대상은 다음과 같다.

1. Task Engine의 후속 실행 구조
2. Task 처리 결과와 플레이어 상태의 연결
3. Fixed ROM의 Video RAM 기록 함수
4. ROM 데이터 테이블을 이용한 화면 출력 구조
5. 메뉴 화면과 게임 화면의 렌더링 구조 비교
6. Scheduler와 낙하 카운터의 관계
7. 최종 독립 C++ 구현에 필요한 데이터 구조

본 보고서는 일반적인 Tetris 규칙을 근거로 사용하지 않고 원본 ROM의 6502 명령어와 메모리 구조를 기준으로 작성한다.

## 2\. 기존 분석에서 이어지는 구조

PART 11에서 확인한 Task Engine의 주요 구조는 다음과 같다.

| 항목 | 주소 | 기능 |
| --- | --- | --- |
| Event Queue 등록 | $4141 | 이벤트 등록 |
| Event Queue 소비 | $400E | 이벤트 소비 |
| Event Dispatcher | $4160 | 이벤트 분배 |
| Event Handler Table | $44AC-$44D5 | 이벤트 핸들러 주소 |
| Task Slot 관리 | $40EA, $410C | 작업 슬롯 연결 관리 |
| Task Execution Engine | $44D6-$494E | 작업 실행 |

Task Engine은 이벤트 큐를 통해 이벤트를 처리하고 여러 Task Slot을 관리하는 구조이다.

PART 12에서는 이 작업 엔진의 결과가 실제 화면 갱신에 전달되는 경로를 찾는 데 집중했다.

## 3\. Fixed ROM 메모리 구조

Atari Tetris의 Video 및 Hardware 메모리 영역은 다음과 같다.

| CPU 주소 | 기능 |
| --- | --- |
| $1000-$1FFF | Video RAM |
| $2000-$20FF | Palette RAM |
| $2400-$25FF | EEPROM |
| $2800-$280F | POKEY 1 |
| $2810-$281F | POKEY 2 |

이 주소 구분은 Video RAM 쓰기 경로와 사운드 하드웨어 접근 경로를 분리하는 데 중요하다.

특히 이전 분석에서 조사한 $CE/$CF 포인터는 초기화 코드에서 다음과 같이 구성되었다.

asm

```asm
ldx #$01

lda $5008,x
sta $CE

lda $500A,x
sta $CF

lda #$00
ldy #$08
sta ($CE),y
```

기존 분석에서 사용한 ROM 데이터에 따르면 다음과 같다.

text

```text
$5008 = $00
$5009 = $10
$500A = $28
$500B = $28
```

따라서:

text

```text
$CE = $10
$CF = $28

Pointer = $2810
Pointer + Y = $2818
```

$2818은 POKEY 2 영역이다.

**결론:** 이 초기화 경로의 $CE/$CF 포인터는 Video RAM이 아니라 POKEY 하드웨어 영역을 가리킨다.

따라서 이 포인터를 Video 출력 버퍼로 취급해서는 안 된다.

## 4\. Video RAM 초기화 루틴

Fixed ROM에서 조사한 $8618 루틴은 Video RAM 초기화 경로이다.

주요 동작은 다음과 같다.

asm

```asm
L8618:
    lda #$00
    sta $AA

    lda #$10
    sta $AB

L8620:
    ldy #$00

L8622:
    lda $5E
    sta ($AA),y

    iny

    lda $5F
    sta ($AA),y

    iny
    bne L8622

    inc $AB
    lda $AB
    cmp #$20
    bcc L8620

    rts
```

해석:

- 시작 주소: $1000
- 종료 주소: $1FFF
- 목적지 포인터: $AB:$AA
- $5E와 $5F 값을 교대로 기록
- 전체 Video RAM 영역 초기화

이 루틴은 화면 초기화와 관련된 하드웨어 동작이다.

다만 게임 진행 중의 테트로미노 표시 및 게임판 갱신까지 담당하는 것은 아니다.

## 5\. $8CBC 공통 처리 함수 분석

기존 분석 과정에서 $8CBC를 호출하는 여러 경로를 확인했다.

호출 형태:

asm

```asm
lda #$36
ldy #$B0
jsr L8CBC

lda #$3A
ldy #$00
jsr L8CBC

lda #$3B
ldy #$00
jsr L8CBC

lda #$40
ldy #$00
jsr L8CBC

lda #$41
ldy #$00
jsr L8CBC
```

또한 $17, $27, $28, $29, $2A 등의 명령값도 전달되는 호출 경로가 분석 과정에서 발견되었다.

기존 분석에서 제시한 $8CBC 함수 구조는 다음과 같다.

asm

```asm
L8CBC:
    sty $21
    asl a
    tay

    lda L8CEC,y
    sta $A8

    lda L8CED,y
    sta $A9

    ldy #$00
    ldx #$00

    lda ($A8),y
    sta $AA

    iny
    lda ($A8),y
    sta $AB

    iny
    lda ($A8),y

L8CDA:
    sta ($AA,x)
    inc $AA

    lda $21
    sta ($AA,x)
    inc $AA

    iny
    lda ($A8),y
    cmp #$FF
    bne L8CDA

    rts
```

이 코드가 실제 원본과 일치한다는 전제하에 다음 구조로 해석된다.

1. A 레지스터로 명령 번호 전달
2. 명령 번호를 이용하여 포인터 테이블 조회
3. 데이터 스트림의 목적지 주소 읽기
4. 데이터 바이트 기록
5. Y 인자 기록
6. 종료 마커 $FF 확인

따라서 ROM 데이터에 저장된 출력 명령을 해석하는 공통 실행기로 볼 수 있다.

단, 이 함수 본문과 포인터 테이블은 최신 저장소 파일과의 독립적인 바이트 검증이 완료되지 않았다.

현재는 **기존 분석 결과에 기반한 검증 대상**으로 분류한다.

## 6\. $8CEC 포인터 테이블

기존 분석에서 추출했다고 기록한 포인터 테이블 일부는 다음과 같다.

| 명령 번호 | 테이블 위치 | 데이터 포인터 |
| --- | --- | --- |
| $00 | $8CEC | $8D74 |
| $01 | $8CEE | $8D84 |
| $02 | $8CF0 | $8D95 |
| $03 | $8CF2 | $8DAB |
| $04 | $8CF4 | $8DC2 |
| $05 | $8CF6 | $8DD4 |
| $06 | $8CF8 | $8DE6 |
| $07 | $8CFA | $8DF1 |

기존 분석에서는 총 68개 포인터가 존재한다고 기록했다.

그러나 포인터 테이블 전체와 마지막 데이터 주소는 원본 바이트 기준으로 재검증해야 한다.

### 6.1 명령 $36 분석 사례

기존 분석에서 제시한 데이터는 다음과 같다.

text

```text
9151: 1E
9152: 11
9153: 43
9154: 4F
9155: 49
9156: 4E
9157: 20
9158: 4F
9159: 50
915A: 54
915B: 49
915C: 4F
915D: 4E
915E: 53
915F: 29
9160: FF
```

해석 후보:

- 목적지: $111E
- 문자열: COIN OPTIONS)
- 보조 인자: 호출 당시 Y 값
- 종료 마커: $FF

문자열을 Video RAM으로 기록하는 경로라는 기존 분석 결과이다.

이 데이터 역시 원본 파일과 다시 대조해야 한다.

## 7\. $94FD 및 $952B 상태 처리 함수

기존 분석에서는 $94FD와 $952B가 공통 데이터 처리 구조를 사용하는 것으로 정리했다.

### 7.1 주요 RAM 변수

| RAM 주소 | 기존 분석에서 확인한 사용 |
| --- | --- |
| $06E4/$06E5 | 입력 및 상태값 |
| $06E6/$06E7 | 기준 데이터 |
| $06E8/$06E9 | ROM 데이터 포인터 |
| $06EA/$06EB | 포인터 복사 대상 |
| $06EF | 처리 상태값 |
| $B1 | 진행 상태값 |
| $AD/$AE | 데이터 스트림 포인터 |

### 7.2 세 가지 데이터 시작 주소

기존 분석에서 정리한 포인터는 다음과 같다.

| 구분 | 시작 주소 |
| --- | --- |
| 경로 A | $979A |
| 경로 B | $995A |
| 경로 C | $99BA |

세 경로는 동일한 공통 처리 인터페이스를 사용하는 것으로 분석되었다.

그러나 각 스트림의 실제 데이터 형식과 항목 의미는 아직 확정되지 않았다.

### 7.3 검증 상태

이전 분석에서 제시한 $93C8, $940E, $944B, $94FD, $952B, $9752 함수의 세부 동작은 최신 저장소의 원본 바이트와 대조하여 재검증해야 한다.

따라서 함수별 세부 설명을 확정된 ROM 규칙으로 사용하지 않는다.

## 8\. Task Engine과 Video Engine의 관계

현재까지 복원한 구조는 다음과 같다.

text

```text
                 Fixed ROM
                     |
          +----------+----------+
          |                     |
          v                     v
     Video 초기화          화면 데이터 처리
          |                     |
        $8618              $8CBC 후보
          |                     |
          v                     v
     Video RAM             Video RAM 후보
      $1000-$1FFF           $1000-$1FFF


                 Bank1 ROM
                     |
                     v
                Event Queue
                     |
                     v
               Event Dispatcher
                     |
                     v
                Task Engine
                     |
                     v
             플레이어별 상태 처리
                     |
                     v
                 미확정
                     |
                     v
             Fixed ROM Video Engine
```

현재 가장 중요한 미해결 사항은 Bank1 Task Engine에서 생성된 상태 변경 결과가 Fixed ROM의 실제 Video 갱신 함수로 전달되는 경로이다.

이 연결을 확인하기 전까지 두 엔진을 동일한 시스템이라고 단정하지 않는다.

## 9\. PART 12 분석 결과 요약

| 분석 항목 | 현재 상태 |
| --- | --- |
| Video RAM 주소 범위 | 기존 메모리 맵에서 확인 |
| $8618 Video RAM 초기화 | 기존 분석 완료 |
| $CE/$CF 초기화 포인터 | POKEY 2 접근으로 해석 |
| $8CBC 호출 경로 | 기존 분석에서 확인 |
| $8CBC 함수 본문 | 원본 바이트 재검증 필요 |
| $8CEC 포인터 테이블 | 재검증 필요 |
| $36 출력 데이터 | 재검증 필요 |
| $94FD/$952B | 함수 본문 재검증 필요 |
| $979A/$995A/$99BA | 데이터 스트림 미확정 |
| Bank1 Task Engine과 Video 연결 | 미확정 |
| $91,X와 Scheduler 관계 | 미분석 |

## 10\. 다음 분석 계획

PART 12의 다음 작업은 기존 분석을 반복하는 것이 아니라 미검증 항목을 원본 ROM 바이트로 확정하는 것이다.

### 10.1 Fixed ROM 검증

1. Fixed ROM CPU 주소와 ROM 파일 오프셋 대응
2. $8CBC 실제 명령어 바이트 추출
3. $8CEC 포인터 테이블 전체 추출
4. 명령별 데이터 스트림 해독
5. $94FD/$952B 함수 본문 재검증
6. $979A/$995A/$99BA 데이터 구조 분석

### 10.2 Video RAM 갱신 경로

1. $1000-$1FFF에 대한 전체 쓰기 참조 검색
2. 목적지 주소 계산 방식 복원
3. Video RAM 기록 함수 호출자 역추적
4. 메뉴 출력과 게임판 출력 구분
5. 테트로미노 이동 및 고정 시의 화면 갱신 경로 확인

### 10.3 Task Engine 연결

1. Task 결과 데이터의 소비 위치 검색
2. 플레이어별 결과 전달 경로 확인
3. Fixed ROM과 Bank1의 데이터 공유 방식 확인
4. 게임 상태 변경과 Video 갱신의 연결 증명
5. 독립 C++ 실행 구조 설계

### 10.4 Scheduler 연결

1. $91,X 낙하 카운터 참조 위치
2. 카운터 감소 조건
3. 프레임 처리 루틴과 연결
4. 레벨별 속도 테이블 적용 시점
5. 실제 게임 동작과 비교 검증

## 11\. 최종 결론

PART 12에서는 기존 분석을 통해 다음과 같은 구조를 조사했다.

- Fixed ROM의 Video RAM 초기화
- 공통 출력 명령 인터페이스
- ROM 데이터 테이블 기반 출력 구조
- 메뉴 상태 처리와 데이터 포인터
- Bank1 Task Engine과 Fixed ROM Video Engine의 연결 가능성

다만 여러 함수 본문과 데이터 테이블은 최신 저장소 원본 바이트와 독립적인 대조가 완료되지 않았다.

따라서 이 보고서는 최종 복원 결과가 아닌 **PART 12 중간 분석 결과**이다.

향후 모든 최종 판정은 다음 기준을 따른다.

- CONFIRMED: 원본 ROM 바이트와 명령어로 확인
- INFERRED: 코드 구조와 호출 관계에 근거한 해석
- UNKNOWN: 추가 데이터 또는 실행 경로 확인 필요

최종 목표는 원본 ROM 없이 Atari Tetris 1988의 게임 로직과 화면 갱신을 독립적인 C++ 클래스로 재현하는 것이다.



## PART 12 — 후속 분석 ① Fixed ROM 교차검증

저장소의 최신 `fixedrom.asm`, `fixedrom.txt`, `bank1rom.asm`을 기준으로 분석을 진행합니다.

### 1. Video RAM 초기화 검증

`$8618`의 실제 역어셈블 코드를 확인했습니다.

| 명령 | 확인된 동작 |
| --- | --- |
| `L8618` | `$AA = $00` |
| 다음 | `$AB = $10` |
| `L8622` | `$5E`를 목적지에 기록 |
| 다음 | `$5F`를 목적지에 기록 |
| 다음 | Y를 2씩 증가 |
| 페이지 종료 | `$AB` 증가 |
| 종료 조건 | `$AB >= $20` |

CONFIRMED 초기화 목적지는 `$1000–$1FFF`입니다.

### 2. 중요한 교차검증 결과

현재 공개된 역어셈블 텍스트에서 `$8CBC`는 여러 호출 지점이 확인되지만, 함수 본문은 아직 확인되지 않았습니다.

따라서 보고서에 제시된 `$8CBC` 의사코드를 원본 명령어로 검증했다고 판단해서는 안 됩니다.

### 3. `$8CBC` 실제 함수 복원

CONFIRMED`fixedrom.asm`과 `fixedrom.txt`의 명령어가 일치합니다.

실제 함수의 핵심은 다음과 같습니다.

asm

```asm
L8CBC:
    sty $21
    asl a
    tay
    lda L8CEC,y
    sta $A8
    lda L8CED,y
    sta $A9
    ldy #$00
    ldx #$00
    lda ($A8),y
    sta $AA
    iny
    lda ($A8),y
    sta $AB
    iny
    lda ($A8),y

L8CDA:
    sta ($AA,x)
    inc $AA
    lda $21
    sta ($AA,x)
    inc $AA
    iny
    lda ($A8),y
    cmp #$FF
    bne L8CDA
    rts
```

실제 ROM 바이트에서도 동일한 구조가 확인됩니다. `<Cite refs={["turn417700view1","turn362190view0"]}/>`.

동작 구조:

1. A 레지스터: 명령 번호
2. Y 레지스터: 보조 기록값
3. `$8CEC`: 데이터 포인터 테이블
4. `$A8/$A9`: 데이터 스트림 포인터
5. `$AA/$AB`: Video RAM 목적지
6. 데이터와 보조 기록값을 번갈아 기록
7. `$FF`: 종료 마커

### 4. 포인터 테이블 전체 구조

CONFIRMED실제 바이트를 확인했습니다.

- 시작: `$8CEC`
- 종료: `$8D73`
- 크기: 136바이트
- 포인터 개수: 68개
- 포인터 형식: Little Endian

따라서 명령 번호는 0\~67 범위입니다. `<Cite refs={["turn417700view1"]}/>`.

### 5. 명령 `$36` 검증

명령 `$36`은 54번입니다.

$$
\$8CEC + (54 \times 2) = \$8D58
$$

해당 위치의 바이트는 다음과 같습니다.

text

```text
8D58: 51
8D59: 91
```

따라서 데이터 포인터는 `$9151`입니다.

실제 데이터:

text

```text
9151: 1E
9152: 11
9153: 43
9154: 4F
9155: 49
9156: 4E
9157: 20
...
9160: FF
```

목적지는 `$111E`, 데이터 문자열은 `COIN OPTIONS)`입니다.

이로써 PART 12의 `$36` 사례는 실제 ROM 바이트로 검증되었습니다. `<Cite refs={["turn417700view1"]}/>`.

### 6. `$94FD`, `$952B` 함수 검증

실제 함수 본문도 확인했습니다.

| 함수 | 확인된 주요 동작 |
| --- | --- |
| `$93D8` | 데이터 스트림 초기화 및 항목 탐색 |
| `$940E` | 지정 항목 탐색 |
| `$944B` | 비트 마스크 기반 항목 처리 |
| `$94DB` | 데이터 항목 반복 처리 |
| `$94FD` | 초기 상태 설정 및 항목 처리 |
| `$952B` | 상태 변경, 항목 위치 갱신, 화면 출력 명령 호출 |

특히 `$952B`에서는 다음 명령을 실행합니다.

- `$3C` 또는 `$3D`
- `$3E` 또는 `$3F`

이 명령들은 `$8CBC`를 통해 화면 갱신 데이터로 전달됩니다. `<Cite refs={["turn519996view0"]}/>`.

## 7. 다음 분석 대상

현재 가장 중요한 미해결 문제는 다음과 같습니다.

Bank1 Task Engine → 플레이어 상태 변경 → Fixed ROM Video RAM 갱신

다음에는 다음 세 가지를 역추적하겠습니다.

1. Bank1에서 플레이어 상태가 변경되는 지점.
2. Fixed ROM의 `$91,X` 및 `$B1` 관련 처리와 Scheduler의 관계.
3. 실제 게임판 갱신 함수와 `$8CBC` 출력 함수의 연결 여부.

현재까지는 메뉴 출력 엔진의 구조가 상당 부분 확인됐지만, 이를 게임판 렌더링 엔진과 동일한 것으로 간주할 근거는 없습니다.

분석 상태: PART 12의 출력 명령 인터페이스는 복원 완료. 게임판 렌더링 연결은 계속 추적합니다.



## PART 12 — 후속 분석 ② Task Engine과 화면 갱신 경로

이번에는 GitHub의 원본 역어셈블 파일을 직접 열어 Bank1과 Fixed ROM을 교차 확인했습니다.

분석 기준:

- [bank1rom.asm](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/bank1rom.asm?utm_source=chatgpt.com>)
- [fixedrom.asm](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.asm?utm_source=chatgpt.com>)

### 1. 중요한 구조적 사실

Bank1의 시작 부분에서 다음 실행 흐름이 확인됩니다.

asm

```asm
L0000:
    jsr L402D
    cli
    inc $CA
    ldx $0C10
    cpx $0C11
    ...
    ldy $0C00,x
    jsr L4160
```

이는 이벤트 큐에서 이벤트를 가져와 Dispatcher `$4160`으로 전달하는 구조입니다.

또한 `$0C10`, `$0C11`을 이용해 큐의 소비·등록 위치를 관리합니다.

GitHub

### 2. Bank1 Task Engine의 실제 처리 경로

Bank1에서 다음 호출 관계를 확인했습니다.

asm

```asm
L8941:
    lda $0E2D,x
    beq L894E
    stx $0E4B
    tax
    dex
    jmp L44D6
```

또한 다른 경로에서도 `$44D6`을 호출합니다.

asm

```asm
    lda #$00
    jsr L44D6
```

이로써 `$44D6`이 Task Slot 처리 과정에서 반복적으로 사용되는 것은 확인됩니다.

CONFIRMED Task Engine의 내부 실행 경로.

GitHub

+2

### 3. Fixed ROM의 별도 상태 처리 엔진

Fixed ROM에서는 `$B0`를 증가시키며 `$822E`로 되돌아가는 상태 처리 구조가 확인됩니다.

대표적인 코드:

asm

```asm
    lda #$36
    ldy #$B0
    jsr L8CBC

    lda #$3A
    ldy #$00
    jsr L8CBC

    lda #$3B
    ldy #$00
    jsr L8CBC

    lda #$40
    ldy #$00
    jsr L8CBC

    lda #$41
    ldy #$00
    jsr L8CBC

    jsr L94FD
    inc $B0
    jmp L822E
```

이 코드는 다음 사실을 보여줍니다.

- `$B0`: 상태 진행에 사용되는 변수
- `$8CBC`: 출력 데이터 실행 인터페이스
- `$94FD`: 상태 데이터 처리 함수
- `$822E`: 상태 처리 반복 경로

GitHub

### 4. 현재까지 확인된 두 엔진의 관계

| 항목 | Bank1 | Fixed ROM |
| --- | --- | --- |
| 이벤트 큐 | `$0C00` | 별도 경로 |
| Dispatcher | `$4160` | 미확정 |
| Task Engine | `$44D6` | 미확정 |
| 상태 변수 | 다수의 플레이어별 RAM | `$B0`, `$B1` 등 |
| 화면 출력 | 연결 미확정 | `$8CBC` |
| 반복 처리 | Task Slot | `$822E` |

중요한 결론: 두 엔진이 존재한다는 것은 확인했지만, 동일한 실행 엔진이거나 직접 연결된다는 증거는 아직 없습니다.

### 5. 다음 작업: Video RAM 쓰기 참조 역추적

다음 분석은 아래 순서로 진행하는 것이 정확합니다.

1. Fixed ROM 전체에서 `$1000–$1FFF` 직접 쓰기 명령 검색.
2. 간접 주소 지정 `STA ($AA),Y` 및 유사 명령의 포인터 생성 경로 조사.
3. `$8CBC` 외의 Video RAM 기록 함수 확인.
4. Bank1의 `$44D6` 결과가 Fixed ROM에 전달되는 방식 조사.
5. `$91,X`와 실제 Scheduler 호출 관계 확인.

특히 `$8618`은 화면 전체 초기화 함수이므로 실제 게임판 렌더링 함수와 분리해야 합니다.

## 현재 PART 12 진행 상태

| 분석 대상 | 판정 |
| --- | --- |
| Video RAM 초기화 | CONFIRMED |
| 출력 명령 인터페이스 | CONFIRMED |
| ROM 데이터 포인터 구조 | CONFIRMED |
| Bank1 Task 실행 경로 | CONFIRMED |
| Fixed ROM 상태 처리 | CONFIRMED |
| 게임판 렌더링 함수 | UNKNOWN |
| Task → Video 연결 | UNKNOWN |
| Scheduler → 낙하 카운터 | UNKNOWN |

다음에는 게임판의 실제 Video RAM 기록 경로를 집중적으로 추적하겠습니다. 일반 메뉴 출력과 실제 테트로미노 렌더링을 구분하는 것이 핵심입니다.



## PART 12 — 후속 분석 ③ 게임 화면 갱신 엔진

이번 교차검증에서 중요한 사실을 추가로 확인했습니다.

Fixed ROM에는 `$8CBC`를 이용하는 별도의 화면 갱신 상태 엔진이 존재합니다.

### 1. `$8326` 게임 화면 갱신 루프

원본 `fixedrom.asm`에서 다음 코드를 확인했습니다.

asm

```asm
L8326:
    asl a
    bcs L832E
    ldy #$00
    clv
    bvc L8330

L832E:
    ldy #$10

L8330:
    pha
    txa
    pha
    jsr L8CBC
    pla
    tax
    pla
    inx
    cpx #$0E
    bcc L8326
```

이 루프는 `$B2`의 비트를 순차적으로 검사하면서 `$8CBC` 명령을 실행합니다.

이후 `$B3`도 별도의 루프에서 처리합니다.

- `$B2`: 명령 인덱스 6\~13
- `$B3`: 명령 인덱스 14\~21
- 비트 상태에 따라 Y 인자를 `$00` 또는 `$10`으로 설정

GitHub

### 2. 실제 게임 화면 기록 함수 발견

추가로 `$8CBC` 이외의 직접 Video RAM 기록 경로도 발견했습니다.

CONFIRMED| 함수 | 목적지 | 기록 구조 |
| --- | --- | --- |
| `$8618` | `$1000` | 전체 Video RAM 초기화 |
| `$8724` 계열 | `$1000`부터 | 2바이트 교대 기록 |
| `$8869` | `$1000`부터 | 0x54바이트 단위 행 기록 |
| `$8952` | `$1620` | 20바이트 × 8행 |
| `$89B7` | `$1322` 또는 `$132A` | ROM 데이터 복사 |

근거: 실제 `STA ($AA),Y` 명령과 목적지 포인터 초기화 코드입니다.

GitHub

특히 `$8869`는 `$AA:$AB` 포인터를 0x80씩 증가시키면서 데이터를 기록합니다. 따라서 Video RAM의 행 단위 배치 구조를 조사할 수 있는 중요한 함수입니다.

### 3. 독립 C++ 구현에 필요한 구조

현재까지 확인된 화면 처리 구조를 다음과 같이 분리하는 것이 적절합니다.

cpp

```cpp
class VideoCommandEngine {
public:
    void execute(uint8_t command, uint8_t attribute);
};

class VideoMemoryWriter {
public:
    void clear(uint8_t tile, uint8_t attribute);
    void write(uint16_t address,
               uint8_t tile,
               uint8_t attribute);
};

class VideoStateEngine {
public:
    void update();
    void processState(uint8_t state);
};
```

아직 원본의 실제 명령과 일대일 대응하는 최종 설계는 아닙니다.

### 4. 다음 분석 대상

이제 가장 중요한 부분으로 넘어갑니다.

1. `$8869`의 0x54바이트 기록 구조와 게임판의 관계.
2. `$8952`의 8행 데이터가 어떤 화면 요소인지 확인.
3. `$89B7`의 ROM 데이터 테이블 복원.
4. 플레이어별 게임판 RAM과 Video RAM 사이의 변환 관계.
5. 블록 이동·고정·라인 삭제 시 호출되는 화면 갱신 함수 추적.

현재 결론: 메뉴 출력 전용으로 생각했던 Video 처리 영역에 별도의 직접 기록 함수들이 존재합니다. 이제 게임판 렌더링 경로를 구체적으로 좁힐 수 있게 되었습니다.

다음 단계에서는 특히 `$8869`, `$8952`, `$89B7`의 데이터 구조를 집중 분석하겠습니다.



## PART 12 — 후속 분석 ④ 화면 데이터 생성 및 복사 구조

이번에는 최신 저장소의 `fixedrom.asm`을 직접 대조하여 `$8869`, `$8952`, `$89B7`의 실제 동작을 확인했습니다.

이번 분석에서 중요한 사실은 게임 화면의 Video RAM이 단순한 문자 출력 버퍼가 아니라, 타일 데이터와 속성값을 함께 기록하는 구조라는 점입니다.

## 1. `$8869` — 화면 데이터 생성 엔진

실제 코드:

asm

```asm
L8869:
    ldy #$00
L886B:
    jsr L88AA
    lda $0685
    sta ($AA),y
    iny
    lda $0686
    sta ($AA),y
    iny
    cpy #$54
    bcc L886B

    lda $AA
    clc
    adc #$80
    sta $AA

    lda $AB
    adc #$00
    sta $AB
    cmp #$1F
    bcc L8869
```

GitHub

확인된 사항:

- 목적지 시작: `$1000`
- 행 간격: `$80`
- 행당 기록량: `$54`바이트
- 타일 데이터와 속성 데이터를 교대로 기록
- 데이터 생성은 `$88AA`가 담당

따라서 이 함수는 고정된 ROM 데이터를 그대로 복사하는 것이 아니라 `$88AA`의 상태에 따라 화면 데이터를 생성합니다.

## 2. `$8952` — 8행 화면 영역 출력

실제 코드에서 확인된 목적지와 반복 구조:

asm

```asm
L8952:
    lda #$02
    sta $0682
    lda #$00
    sta $0683
    sta $0684
    sta $068B

    lda #$20
    sta $AA
    lda #$16
    sta $AB

    tya
    asl a
    tay
    jsr LD5B8

    lda L89AB,y
    sta $5C
    lda L89AC,y
    sta $5D
```

이후 반복문은 다음과 같습니다.

- 목적지 시작: `$1620`
- 한 행에 20개 데이터 쌍
- 행 간격: `$80`
- 전체 8행
- 데이터 스트림: `$5C/$5D`
- 두 번째 기록값은 하위 4비트를 취하고 `$80`을 설정

CONFIRMED 8행 × 20쌍의 출력 구조입니다.

GitHub

+1

여기서 중요한 점은 `$8952`가 단순한 문자열 출력 함수가 아니라는 것입니다. 선택한 데이터 스트림을 이용해 일정한 화면 영역을 구성합니다.

## 3. `$89B7` — 별도의 화면 데이터 복사 엔진

실제 코드:

asm

```asm
L89B7:
    lda #$00
    sta $068B

    lda $06A4
    bne L89CC

    lda #$22
    sta $AA
    lda #$13
    sta $AB
    bvc L89D4

L89CC:
    lda #$2A
    sta $AA
    lda #$13
    sta $AB

L89D4:
    jsr LD5B8
    tya
    asl a
    tay

    lda L8A1D,y
    sta $5A
    lda L8A1E,y
    sta $5B
```

복사 루프:

asm

```asm
L89E6:
    lda ($5A),y
    sta ($AA),y
    iny

    lda ($5A),y
    and #$0F
    ora #$50
    sta ($AA),y

    iny
    cpy #$08
    bcc L89E6
```

확인된 구조:

| 항목 | 값 |
| --- | --- |
| 목적지 A | `$1322` |
| 목적지 B | `$132A` |
| 소스 포인터 테이블 | `$8A1D` |
| 소스 포인터 | `$5A/$5B` |
| 행당 데이터 | 8바이트 |
| 행 간격 | `$80` |

이 함수는 `$06A4`에 따라 서로 다른 화면 위치에 데이터를 기록합니다.

또한 복사 과정에서 두 번째 바이트의 상위 비트를 `$50`으로 설정합니다.

GitHub

+1

## 4. 호출 경로에서 확인된 중요한 사실

`$89B7`의 호출자는 `$B7FB`입니다.

asm

```asm
LB7FB:
    lda #$00
    sta $06B5
    sta $06B6
    sta $06B7
    sta $06B8

    ldy #$00
    sty $06A4
    jsr L89B7

    ldy #$01
    sty $06A4
    ldy #$00
    jsr L89B7
    rts
```

따라서 `$89B7`은 한 번만 실행되는 화면 복사 함수가 아닙니다.

동일한 데이터를 두 개의 목적지 영역에 각각 기록하는 호출 구조가 확인됩니다.

GitHub

다만 이 두 영역이 각각 어떤 게임 객체나 UI 요소를 나타내는지는 아직 확정하지 않겠습니다.

## 5. 현재까지 복원한 Video 엔진

ROM 데이터 / 데이터 스트림

`$88AA`

화면 데이터 생성

`$89B7`

데이터 복사 및 속성 변환

`$8952`

8행 영역 출력

`$8CBC`

출력 명령 실행

Video RAM `$1000–$1FFF`

## 6. 다음 분석: 실제 게임판 렌더링

이제 다음 세 가지를 추적해야 합니다.

1. 게임판 RAM의 셀 데이터가 Video RAM 타일값으로 변환되는 함수.
2. 테트로미노 이동 및 회전 시 화면을 다시 그리는 호출 경로.
3. 블록 고정 및 라인 삭제 이후 화면 갱신 경로.

특히 기존에 확인한 게임판 구조인 플레이어별 448바이트와 이번에 확인한 Video RAM의 행 간격 `$80` 사이의 대응 관계가 핵심입니다.

## 7. 분석 상태

| 항목 | 판정 |
| --- | --- |
| `$8869` 화면 데이터 생성 | CONFIRMED |
| `$8952` 8행 출력 | CONFIRMED |
| `$89B7` 데이터 복사 | CONFIRMED |
| `$06A4`에 따른 목적지 분기 | CONFIRMED |
| 화면 데이터의 정확한 의미 | UNKNOWN |
| 게임판 RAM → Video RAM 변환 | UNKNOWN |
| 테트로미노 렌더링 경로 | UNKNOWN |
| 라인 삭제 후 렌더링 | UNKNOWN |

다음 작업은 게임판 RAM에서 Video RAM까지의 데이터 흐름을 역추적하는 것입니다. 이 연결이 밝혀져야 독립 C++ 렌더링 엔진을 원본과 동일하게 구현할 수 있습니다.



## PART 12 — 후속 분석 ⑤ 화면 스트림 디코더 복원

이번에는 `fixedrom.asm`의 `$883B–$8952`를 연속해서 추적했습니다.

중요한 발견은 `$8869`가 단순한 화면 복사 함수가 아니라 압축된 화면 데이터 스트림을 해독하면서 Video RAM을 생성하는 함수라는 점입니다.

분석 원본: [fixedrom.asm](<https://github.com/thehylee/MYAPP_02/blob/main/fixedrom.asm?utm_source=chatgpt.com>)

### 1. `$883B` 호출 구조

asm

```asm
L883B:
    sta $0651
    tay
    cmp #$08
    bne L8849
    jsr LD5C2
    clv
    bvc L884C

L8849:
    jsr LD5B8

L884C:
    lda L889C,y
    sta $5C
    lda L889D,y
    sta $5D
```

확인된 사항:

- A 레지스터로 화면 데이터 인덱스를 전달.
- `$0651`에 인덱스 저장.
- 인덱스 8은 별도 포인터 변환 함수 `$D5C2` 사용.
- 나머지는 `$D5B8` 사용.
- `$5C/$5D`에 데이터 스트림 포인터 설정.

이후 `$8869`에서 해당 스트림을 해독합니다.

CONFIRMED `<Cite refs={["turn675103view0"]}/>`.

### 2. `$88AA` — 압축 데이터 해독기

이 함수가 이번 분석의 핵심입니다.

실제 명령어에서 다음 제어값을 확인했습니다.

| 데이터값 | 처리 |
| --- | --- |
| `$80` | `$0685/$0686`에 16비트 값 설정 |
| `$81` | 지정 횟수만큼 출력값 증가 |
| `$7F` | 출력 상태 종료 및 대기 처리 |
| 그 외 | 현재 출력값에 상대값 누적 |

주요 코드:

asm

```asm
L88DA:
    lda ($5C,x)
    sta $0687

    bpl L88E5
    lda #$FF
    bne L88E7

L88E5:
    lda #$00

L88E7:
    sta $0688
    jsr L8946

    lda $0687
    cmp #$80
    bne L8907

    lda ($5C,x)
    sta $0685
    jsr L8946

    lda ($5C,x)
    sta $0686
    jsr L8946
```

일반 데이터값은 `$0687`의 부호 확장값을 `$0685/$0686`에 누적합니다.

따라서 이 구조는 단순한 RLE가 아니라 절대값 설정, 반복 증가, 상대값 누적을 조합한 스트림 형식입니다.

CONFIRMED 제어 명령 구조.

GitHub

+1

### 3. `$8869`의 실제 화면 출력 크기 재계산

이전 보고서의 0x54바이트 기록 설명에 추가로 중요한 사실이 있습니다.

- 한 행: 0x54바이트
- 행 간격: 0x80바이트
- 시작 주소: `$1000`
- 반복 조건: `$AB`가 `$1F` 미만
- 전체 출력: 30행

따라서 실제 목적지 패턴은 다음과 같습니다.

text

```text
$1000–$1053
$1080–$10D3
$1100–$1153
...
$1E80–$1ED3
```

각 행에서 42개의 타일·속성 쌍을 기록합니다.

즉, `$8869`는 Video RAM 전체를 연속해서 채우는 것이 아니라 행 간격을 유지하면서 30행의 화면 데이터를 생성합니다.

CONFIRMED `<Cite refs={["turn675103view0"]}/>`.

### 4. `$8952`의 정확한 역할

추가로 `$8952`의 호출자를 확인했습니다.

주요 호출 위치:

- `$ABC0`
- `$B6CE`
- `$BBF2`

특히 `$ABC0`에서는 다음 순서로 실행됩니다.

asm

```asm
lda L0045
asl a
jsr L8818

ldy #$00
jsr L8952
```

`$8818`을 먼저 호출하여 화면 데이터 생성을 요청하고, 이후 `$8952`로 별도 8행 영역을 출력합니다.

따라서 `$8952`는 `$8869`와 다른 출력 경로입니다. `<Cite refs={["turn675103view4","turn675103view2"]}/>`.

### 5. 현재 복원된 Video 엔진

| 함수 | 역할 | 판정 |
| --- | --- | --- |
| `$8818` | 화면 데이터 생성 요청 및 완료 대기 | CONFIRMED |
| `$883B` | 데이터 스트림 선택 | CONFIRMED |
| `$8869` | 30행 Video RAM 생성 | CONFIRMED |
| `$88AA` | 압축 데이터 해독 | CONFIRMED |
| `$8952` | 8행 별도 영역 출력 | CONFIRMED |
| `$89B7` | 별도 데이터 복사 | CONFIRMED |

## 6. 다음 분석 대상

이제 게임판 렌더링과의 관계를 확인해야 합니다.

다음 작업은 다음 순서로 진행하겠습니다.

1. `$8818`의 모든 호출자와 화면 인덱스 확인.
2. `$89B7`의 모든 호출자와 데이터 테이블 의미 확인.
3. Bank1 플레이어별 게임판 데이터와 Fixed ROM의 `$0685/$0686` 연결 추적.
4. 블록 이동 및 고정 시 화면 갱신 호출자 확인.
5. 실제 게임판 타일과 속성값의 변환 규칙 복원.

중요한 정정: 지금까지 확인한 `$8869`는 게임판 렌더링 함수라고 확정할 수 없습니다. 현재 확인된 것은 화면 스트림을 Video RAM으로 변환하는 범용 출력 경로입니다.

또한 앞서 제시한 `$8724` 등의 함수 분류는 아직 근거가 충분하지 않으므로 확정 분석 목록에서 제외하겠습니다.

다음 단계에서는 메뉴와 게임판의 데이터 스트림을 구분하는 데 집중하겠습니다.



## PART 12 — 후속 분석 ⑥ Video 동기화 및 플레이어 화면 구조

이번에는 최신 `fixedrom.asm`에서 `$8818`, `$883B`, `$89B7`의 호출 관계를 다시 확인했습니다.

이번 단계에서 중요한 사실은 Video 갱신이 단순한 CPU 메모리 쓰기만으로 끝나는 것이 아니라 별도의 동기화 상태를 사용한다는 점입니다.

### 1. `$8818` — Video 갱신 동기화

실제 코드:

asm

```asm
L8818:
    sta $06A1
    lda #$01
    sta $06A2
    lda #$00
    sta $06A3

L8825:
    lda $06A3
    beq L8825

    lda $06A1
    jsr L883B

    lda #$03
    sta $06A2

L8835:
    lda $06A3
    bne L8835
    rts
```

GitHub

RAM 변수:

| 주소 | 확인된 역할 |
| --- | --- |
| `$06A1` | 화면 데이터 인덱스 |
| `$06A2` | 처리 상태 명령값 |
| `$06A3` | 동기화 상태값 |

실행 순서:

1. 화면 인덱스 저장.
2. `$06A2 = 1` 설정.
3. `$06A3` 상태 대기.
4. `$883B` 실행.
5. `$06A2 = 3` 설정.
6. `$06A3` 상태가 0이 될 때까지 대기.

CONFIRMED 상태값을 이용하는 동기화 구조입니다.

다만 `$06A3`을 변경하는 인터럽트 또는 하드웨어 측 처리 경로는 아직 확인되지 않았습니다.

### 2. `$88AA` 데이터 디코더 세부 동작

기존 분석을 보완하면 다음과 같습니다.

| 제어값 | 실제 동작 |
| --- | --- |
| `$80` | `$0685/$0686` 절대값 설정 |
| `$81` | 지정 횟수만큼 출력값 증가 |
| `$7F` | 지정 횟수만큼 현재 출력값 유지 |
| 기타 | 부호 확장된 상대값 누적 |

특히 `$7F`는 단순 종료 마커가 아닙니다.

asm

```asm
L891E:
    cmp #$7F
    bne L8935

    lda #$00
    sta $0682

    lda ($5C,x)
    sec
    sbc #$01
    sta $0684

    jsr L8946
```

따라서 스트림에는 출력값의 반복 구간을 표현하는 기능도 존재합니다.

GitHub

+1

### 3. `$89B7` — 플레이어별 화면 영역 갱신

호출자 `$LAD6B`를 확인했습니다.

asm

```asm
LAD6B:
    lda #$00
    sta $06B5,x
    sta $06B7,x
    stx $06A4

    ldy #$00
    jsr L89B7

    jsr LAC8A
    jsr LAA01
```

GitHub

여기서 중요한 점은 다음과 같습니다.

- X 레지스터가 `$06A4`에 저장됩니다.
- `$06A4`에 따라 `$1322` 또는 `$132A`가 선택됩니다.
- 플레이어별로 서로 다른 Video RAM 영역을 갱신합니다.

CONFIRMED 플레이어 인덱스에 따른 출력 목적지 분기.

다만 이 영역을 게임판 자체라고 판단할 근거는 아직 없습니다. 플레이어별 상태 표시 영역일 가능성도 남아 있습니다.

### 4. `$8952`의 호출 관계 추가 확인

실제 호출 위치를 확인했습니다.

| 호출 위치 | 실행 목적 |
| --- | --- |
| `$ABC0` | 화면 구성 후 8행 출력 |
| `$B6CE` | 화면 갱신 처리 |
| `$BBF2` | 화면 갱신 및 단계 처리 |

특히 `$B6CE`, `$BBF2`는 `$2E` 값을 Y로 전달합니다.

따라서 `$8952`의 출력 데이터 선택은 호출 시점의 상태값에 영향을 받습니다.

GitHub

### 5. 현재 복원된 구조

text

```text
              Fixed ROM
                  |
          +-------+-------+
          |               |
       $8818           $89B7
          |               |
       $883B         Player Index
          |               |
       $88AA          $1322/$132A
          |
       $8869
          |
     Video RAM
     $1000-$1FFF
```

별도 출력 경로:

text

```text
$8952
  |
$88AA
  |
$1620부터 8행 출력
```

## 6. 다음 분석 우선순위

이제 다음 작업이 중요합니다.

1. `$06A3` 변경 주체와 인터럽트 연결 확인.
2. `$06A2` 상태값을 처리하는 외부 엔진 확인.
3. `$89B7` 데이터 테이블 `$8A1D` 전체 복원.
4. `$1322/$132A` 영역의 실제 화면 구성 확인.
5. 플레이어 게임판 RAM에서 Video RAM으로 전달되는 데이터 경로 추적.
6. Bank1 Task Engine과 Fixed ROM의 동기화 관계 확인.

특히 `$06A2/$06A3`은 다음 분석의 핵심입니다.

현재 가장 중요한 미확정 사항은 Video 동기화 처리 주체입니다.

이 부분을 확인해야 독립 C++ 구현에서 원본의 비동기 화면 갱신 동작까지 정확하게 재현할 수 있습니다.

분석 기준은 계속 `CONFIRMED / INFERRED / UNKNOWN`으로 유지하겠습니다.




## PART 12 — 후속 분석 ⑦ Video 동기화 엔진 복원

이번 단계에서는 앞서 UNKNOWN으로 남겨둔 `$06A2/$06A3`의 처리 주체를 추적했습니다.

분석 원본:

- [fixedrom.asm](<https://github.com/thehylee/MYAPP_02/blob/main/fixedrom.asm?utm_source=chatgpt.com>)
- [fixedrom.txt](<https://github.com/thehylee/MYAPP_02/blob/main/fixedrom.txt?utm_source=chatgpt.com>)

### 1. `$06A3` 변경 주체 발견

전체 Fixed ROM에서 `$06A3` 쓰기 참조를 검색한 결과, 다음 두 처리 경로가 확인됩니다.

- `$8818`: 동기화 요청 초기화
- `$D810–$D85C`: 동기화 요청 처리

특히 `$D810`은 `$D750`의 실행 경로에서 호출됩니다.

asm

```asm
LD750:
    sta $3000
    inc $09
    jsr LD810
    inc $13
    inc $0F
```

따라서 `$D810`은 게임 실행의 주기적인 처리 경로에 포함됩니다.

CONFIRMED `$D810`이 Video 동기화 상태를 처리합니다.

GitHub

+1

### 2. `$D810` 상태 처리 구조

실제 코드:

asm

```asm
LD810:
    lda L6000
    lda $06A2
    bne LD81E

    jsr LD85D
    clv
    bvc LD85C

LD81E:
    cmp #$03
    bne LD841

    ; Video 갱신 처리
    ...
    jsr LD8CA

    lda #$00
    sta $06A2
    lda #$00
    sta $06A3

LD841:
    lda $06A2
    cmp #$01
    bne LD85C

    ldy #$00

LD84A:
    lda #$00
    sta $2000,y
    iny
    bne LD84A

    lda #$01
    sta $06A3

    lda #$02
    sta $06A2

LD85C:
    rts
```

이 코드를 기준으로 상태를 다시 정의할 수 있습니다.

| `$06A2` | 동작 |
| --- | --- |
| `$00` | 일반 화면 처리 |
| `$01` | Palette RAM 초기화 요청 |
| `$02` | 초기화 완료 후 대기 상태 |
| `$03` | Video 갱신 후 동기화 완료 |

`$06A3`은 완료 통지에 사용됩니다.

GitHub

+1

### 3. `$8818`과 `$D810`의 전체 동작 순서

이제 두 함수의 연결을 확정할 수 있습니다.

## Video 갱신 동기화 순서

1. CPU: `$8818`
   `$06A2 = 1`, `$06A3 = 0` 설정
2. 주기 처리: `$D810`
   `$2000–$20FF` Palette RAM 초기화
3. 완료 통지
   `$06A3 = 1`, `$06A2 = 2`
4. CPU: `$883B`
   ROM 데이터 스트림 해독 및 Video RAM 기록
5. CPU: `$8818`
   `$06A2 = 3` 설정
6. 주기 처리: `$D810`
   `$D8CA` 실행 및 Video 갱신 처리
7. 최종 완료 통지
   `$06A2 = 0`, `$06A3 = 0`

이것은 원본 ROM에서 확인되는 동기화 프로토콜입니다.

### 4. 독립 C++ 구현에 반영할 구조

cpp

```cpp
enum class VideoSyncState : uint8_t {
    Idle = 0,
    ClearPaletteRequest = 1,
    PaletteReady = 2,
    UpdateRequest = 3
};

class VideoSyncEngine {
public:
    void requestUpdate(uint8_t screenIndex);
    void processFrame();
    bool isReady() const;

private:
    VideoSyncState state{};
    uint8_t completion{};
};
```

주의할 점은 원본의 Busy Wait 동작을 단순히 C++의 무한 대기문으로 옮기면 안 된다는 것입니다. 독립 구현에서는 Scheduler와 Video 처리 사이의 동기화로 재현하는 편이 적절합니다.

## 5. PART 12 분석 상태 갱신

| 분석 대상 | 판정 |
| --- | --- |
| `$8818` 동기화 요청 | CONFIRMED |
| `$D810` 상태 처리 | CONFIRMED |
| `$06A2` 상태값 | CONFIRMED |
| `$06A3` 완료 통지 | CONFIRMED |
| Palette RAM 초기화 | CONFIRMED |
| Video 갱신 요청 및 완료 | CONFIRMED |
| 실제 하드웨어 갱신 시점과 프레임 관계 | 추가 검증 |
| 게임판 RAM → Video RAM 변환 | UNKNOWN |
| Task Engine → 게임판 렌더링 | UNKNOWN |

## 6. 다음 분석

다음은 Fixed ROM의 `$D85D–$D8CA`와 `$D8CA` 이후 호출되는 하위 함수들을 추적하겠습니다.

특히 다음 세 가지가 중요합니다.

1. `$D8CA`가 실제 Atari Video 하드웨어에 전달하는 데이터.
2. `$754F`, `$7541`, `$7543`, `$7552` 레지스터 접근의 의미.
3. Bank1 Task Engine의 게임 상태 변경과 Video 갱신 사이의 연결.

중간 결론: PART 12에서 미확정이었던 Video 동기화 처리 주체는 `$D810`으로 좁혀졌으며, 요청·완료 프로토콜까지 복원했습니다. 다만 실제 하드웨어 갱신 시점은 별도로 검증해야 합니다.



## PART 12 — 후속 분석 ⑧ Video 동기화 프로토콜 재검증

이번에는 `fixedrom.asm`의 실제 명령어를 기준으로 `$D810–$D8E8`을 다시 추적했습니다.

분석 원본: [fixedrom.asm](<https://github.com/thehylee/MYAPP_02/blob/main/fixedrom.asm?utm_source=chatgpt.com>)

중요한 정정 사항이 있습니다.

`$D8CA`는 Video RAM 갱신 함수가 아닙니다. Palette RAM에 ROM 데이터를 복원하는 함수입니다.

### 1. `$D810`의 실제 상태 머신

실제 코드에서 확인한 동작입니다.

| `$06A2` | 처리 | 결과 |
| --- | --- | --- |
| `$00` | `$D85D` 실행 | 일반 주기 처리 |
| `$01` | Palette RAM 초기화 | `$06A3=1`, `$06A2=2` |
| `$02` | 별도 처리 없음 | 대기 |
| `$03` | Palette 데이터 복원 | `$06A2=0`, `$06A3=0` |

근거는 `$D810–$D85C`의 실제 명령어입니다.

GitHub

+1

### 2. `$D8CA`의 실제 기능

asm

```asm
LD8CA:
    lda $07
    beq LD8E8

    asl a
    tay

    lda LD8E7,y
    sta $5A

    lda LD8E8,y
    sta $5B

    ldy #$00

LD8DC:
    lda ($5A),y
    sta $2000,y
    iny
    bne LD8DC

    lda #$00
```

확인된 동작:

- `$07`로 Palette 데이터 선택.
- `$D8E7`을 통해 ROM 데이터 포인터 선택.
- `$5A/$5B`에 소스 주소 설정.
- 256바이트를 `$2000–$20FF`에 기록.

CONFIRMED Palette RAM 복원 경로입니다.

GitHub

+1

### 3. `$8818`과 `$D810`의 실제 동기화

## 동기화 순서

1. CPU `$8818`
   `$06A2=1`, `$06A3=0`
2. 주기 처리 `$D810`
   Palette RAM 초기화
3. 완료 통지
   `$06A3=1`, `$06A2=2`
4. CPU `$883B`
   화면 데이터 스트림 해독 및 Video RAM 기록
5. CPU `$8818`
   `$06A2=3`
6. 주기 처리 `$D810`
   Palette RAM 복원 및 완료 통지

이 순서는 실제 코드에서 확인됩니다.

GitHub

+1

### 4. 중요한 구분

앞으로 C++ 구현에서 다음 세 가지를 분리해야 합니다.

| 엔진 | 담당 기능 |
| --- | --- |
| Video Command Engine | ROM 스트림을 Video RAM으로 변환 |
| Palette Engine | Palette RAM 초기화 및 복원 |
| Video Synchronization | CPU와 주기 처리 사이의 동기화 |

이 세 기능을 하나의 Video 갱신 함수로 합치면 원본 동작을 정확히 재현하기 어렵습니다.

### 5. 독립 C++ 구현 초안

cpp

```cpp
enum class PaletteSyncState : uint8_t {
    Idle = 0,
    ClearRequest = 1,
    Ready = 2,
    RestoreRequest = 3
};

class PaletteSyncEngine {
public:
    void requestUpdate(uint8_t screenIndex);
    void processPeriodic();

    bool isReady() const {
        return completion != 0;
    }

private:
    PaletteSyncState state{};
    uint8_t completion{};
};
```

### 6. 다음 분석 대상

다음은 `$D85D`의 실행 경로를 집중적으로 분석하겠습니다.

특히:

1. `$LE0F9` 입력 및 하드웨어 상태 처리.
2. `$LE145`, `$LE396`, `$LE21B`의 역할.
3. `$LE412`, `$LE41D`, `$LE56F`, `$LE57A`의 분기 조건.
4. `$LE4EE`, `$LE10C`의 후속 처리.
5. `$D750` 주기 처리와 게임 Scheduler의 관계.

현재 `$D810`이 주기 처리 경로에서 호출되는 사실은 확인했지만, 이것이 게임 로직의 전체 Scheduler와 동일한 시간 기준인지는 아직 미확정입니다.

PART 12 현재 상태

- Video RAM 출력 엔진: 구조 복원 진행 중
- Palette RAM 엔진: 동기화 프로토콜 복원 완료
- `$D810` 상태 머신: CONFIRMED
- `$D85D` 주기 처리: 추가 분석 필요
- 게임판 RAM → Video RAM: UNKNOWN
- Bank1 Task Engine → Video Engine: UNKNOWN

다음 단계에서는 `$D85D`부터 하위 함수까지 추적하여 하드웨어 처리와 게임 실행 Scheduler의 관계를 규명하겠습니다.



## PART 12 — 후속 분석 ⑨ `$D85D` 주기 처리 엔진

이번에는 저장소의 최신 `fixedrom.asm`에서 `$D85D–$D8C9`를 실제 명령어 기준으로 추적했습니다.

분석 자료:

- [fixedrom.asm](<https://github.com/thehylee/MYAPP_02/blob/main/fixedrom.asm?utm_source=chatgpt.com>)
- [fixedrom.txt](<https://github.com/thehylee/MYAPP_02/blob/main/fixedrom.txt?utm_source=chatgpt.com>)
- [bank1rom.asm](<https://github.com/thehylee/MYAPP_02/blob/main/bank1rom.asm?utm_source=chatgpt.com>)

### 1. `$D85D`의 실제 실행 순서

확인된 호출 순서는 다음과 같습니다.

asm

```asm
LD85D:
    lda $754F
    sta $B8
    lda $6090
    sta $BC
    lda $7541
    sta $BA
    lda $7543
    sta $BB
    lda $7553
    sta $B9
    lda $6090
    sta $BD

    jsr LE0F9
    jsr LD8CA

    lda $0008
    cmp #$FB
    beq LD8BD
    cmp #$EF
    beq LD8BD

    jsr LE145
    jsr LE396
    jsr LE21B
```

GitHub

+1

이로써 다음 구조가 확인됩니다.

1. 하드웨어 주소에서 값을 읽어 RAM에 보관.
2. 특정 게임 상태에 대한 예외 처리.
3. 플레이어 관련 상태 처리.
4. 추가 상태 갱신.
5. 프레임 조건에 따른 후속 처리.

### 2. `$LE0F9` — 상태별 예외 처리

실제 코드:

asm

```asm
LE0F9:
    lda $0008
    cmp #$FB
    bne LE102
    jsr LC391

LE102:
    lda $0008
    cmp #$EF
    bne LE10B
    jsr LC391

LE10B:
    rts
```

`$0008` 값에 따라 `$C391`을 호출하는 구조입니다.

CONFIRMED 두 상태값에 대한 별도 처리 경로.

### 3. `$LE145` — 플레이어별 상태 데이터 갱신

이 함수는 `$0045`를 인덱스로 사용하여 ROM 테이블에서 데이터를 가져옵니다.

asm

```asm
LE145:
    ldx $0045
    lda LE1FD,x
    sta $0653
    lda LE200,x
    sta $0654
```

이후 `$0670`을 검사하고 포인터 테이블 `$E203`을 사용하여 여러 메모리 위치에 값을 기록합니다.

확인된 반복 횟수는 6회입니다.

따라서 `$LE145`는 단순한 화면 출력 함수가 아니라 게임 상태에 따라 여러 RAM 영역을 갱신하는 처리 함수입니다.

GitHub

### 4. `$LE396` — 프레임 조건 처리

실제 코드에서 다음 조건을 확인했습니다.

asm

```asm
LE396:
    lda $0F
    and #$01
    bne LE3D1

    lda $77
    beq LE3CE
```

`$0F`의 최하위 비트에 따라 실행 경로가 달라집니다.

추가로 `$0615`, `$77`을 검사하고 ROM 테이블 `$E404`를 사용하여 RAM 데이터를 갱신합니다.

CONFIRMED 프레임 카운터 기반 조건 처리.

GitHub

### 5. `$LE21B` — 게임 상태 변경 처리

asm

```asm
LE21B:
    lda $06C6
    beq LE228
    jsr LE36C
    lda #$00
    sta $06C6

LE228:
    lda $0008
    beq LE22D
    rts

LE22D:
    lda $2D
    beq LE232
    rts

LE232:
    lda $43
    beq LE237
    rts

LE237:
    lda $0B
    cmp #$01
    beq LE23E
    rts
```

여러 상태 변수를 검사한 후 후속 처리를 결정합니다.

확인된 조건은 다음과 같습니다.

- `$06C6`: 추가 처리 요청
- `$0008`: 게임 상태
- `$2D`, `$43`: 처리 중단 조건
- `$0B`: 특정 상태에서만 후속 처리

GitHub

### 6. 실제 주기 처리와 게임 Scheduler의 관계

여기서 중요한 구조적 사실을 확인했습니다.

`$D750`은 다음과 같습니다.

asm

```asm
LD750:
    sta $3000
    inc $09
    jsr LD810
    inc $13
    inc $0F
```

그리고 `$D810`은 `$06A2`가 0일 때 `$D85D`를 호출합니다.

따라서 실행 관계는 다음과 같습니다.

`$D750`

주기 처리 진입

`$D810`

Video 동기화 상태 검사

`$D85D`

일반 주기 처리

`$LE145`

상태 데이터 갱신

`$LE396`

프레임 조건 처리

`$LE21B`

조건별 후속 상태 처리

GitHub

+1

중요한 정정: `$D750`은 Bank1 Task Engine의 `$44D6`과 동일한 엔진이 아닙니다. 현재 확인된 것은 Fixed ROM의 주기 처리 경로입니다.

## 7. PART 12 분석 상태

| 분석 대상 | 판정 |
| --- | --- |
| `$D750` 주기 처리 경로 | CONFIRMED |
| `$D810` Video 상태 검사 | CONFIRMED |
| `$D85D` 일반 처리 진입 | CONFIRMED |
| `$LE0F9` 상태 예외 처리 | CONFIRMED |
| `$LE145` RAM 상태 갱신 | CONFIRMED |
| `$LE396` 프레임 조건 처리 | CONFIRMED |
| `$LE21B` 조건별 상태 처리 | CONFIRMED |
| `$91,X` 낙하 카운터 연결 | UNKNOWN |
| Bank1 Task Engine 연결 | UNKNOWN |
| 게임판 렌더링 연결 | UNKNOWN |

## 8. 다음 분석 작업

다음에는 `$LE412`, `$LE41D`, `$LE428`, `$LE56F`, `$LE57A`, `$LE4EE`를 분석하겠습니다.

특히 `$LE428`에서 확인된 다음 변수들이 중요합니다.

- `$064C`
- `$0674`
- `$77,X`
- `$35,X`
- `$0F`

이 변수들의 변경이 실제 플레이어 상태와 연결되는지 추적해야 합니다.

최종적으로는 다음 경로를 증명하는 것이 목표입니다.

`게임 상태 변경 → 플레이어 RAM → Video 데이터 생성 → Video RAM`

아직 이 연결은 완성되지 않았습니다. 따라서 현재까지의 분석 결과만으로 게임판 렌더러를 구현하는 것은 보류하겠습니다.



## PART 12 — 후속 분석 ⑩ `$LE412–$LE643` 상태 및 Palette 애니메이션

이번에는 요청했던 함수들을 최신 `fixedrom.asm`에서 직접 확인했습니다.

분석 원본: [fixedrom.asm](<https://github.com/thehylee/MYAPP_02/blob/main/fixedrom.asm?utm_source=chatgpt.com>)

이번 분석에서 중요한 사실이 발견됐습니다.

`$LE412`, `$LE41D`, `$LE56F`, `$LE57A`는 게임판을 직접 그리는 함수가 아니라 Palette RAM의 여러 항목을 주기적으로 변경하는 함수입니다.

### 1. `$LE412`, `$LE41D` — 두 화면 영역 처리

실제 코드:

asm

```asm
LE412:
    lda #$00
    sta $064C
    ldx #$00
    jsr LE428
    rts

LE41D:
    lda #$18
    sta $064C
    ldx #$01
    jsr LE428
    rts
```

| 함수 | `$064C` | X |
| --- | --- | --- |
| `$LE412` | `$00` | 0 |
| `$LE41D` | `$18` | 1 |

두 함수는 공통 처리기 `$LE428`을 사용합니다.

GitHub

### 2. `$LE428` — 12개 Palette 항목 갱신

실제 코드에서 확인된 동작:

1. `$0F`의 비트 2\~4를 이용해 8개 데이터 중 하나 선택.
2. `$LE4E0`에서 현재 출력값 선택.
3. `$0045`에 따라 기본 Palette 값 선택.
4. `$77,X` 및 `$35,X` 상태 검사.
5. `$0674`를 증가시키고 12에서 0으로 순환.
6. 12개 목적지 주소에 값을 기록.

목적지 포인터는 `$LE48C`와 `$LE48D`에 저장되어 있습니다.

예를 들어 첫 번째 목적지는 `$2061`입니다.

따라서 이 함수는 Palette RAM의 `$2000–$20FF` 영역을 직접 수정합니다.

GitHub

+1

### 3. `$LE56F`, `$LE57A` — 다른 Palette 갱신 경로

asm

```asm
LE56F:
    lda #$00
    sta $064C
    ldx #$00
    jsr LE585
    rts

LE57A:
    lda #$18
    sta $064C
    ldx #$01
    jsr LE585
    rts
```

두 함수 모두 `$LE585`를 호출하지만 `$LE428`과는 다른 처리 방식을 사용합니다.

특히 다음 RAM 변수가 중요합니다.

| 주소 | 확인된 용도 |
| --- | --- |
| `$067B,X` | 감소시키면서 상태 검사 |
| `$0675,X` | 0\~5 순환 카운터 |
| `$4A`, `$4B` | Palette 갱신 조건 |
| `$35,X` | 상태 분기 |
| `$43` | 갱신 조건 |
| `$77` | 처리 활성 조건 |

`$0675,X`는 6회 순환하며, `$LE61D` 테이블에서 선택한 두 인덱스를 이용해 12개 Palette 항목을 갱신합니다.

GitHub

+1

### 4. `$LE4EE` — 특수 상태 Palette 처리

실제 코드에서 다음 조건을 확인했습니다.

asm

```asm
LE4EE:
    lda $0008
    cmp #$FE
    bne LE569
```

게임 상태 `$FE`일 때만 별도의 Palette 갱신 경로를 실행합니다.

이 경로는 다음 요소를 사용합니다.

- `$0674`: 12단계 순환 인덱스
- `$068C`: 출력 데이터 그룹 선택
- `$LE48C`: 기본 목적지 포인터
- `$LE4A4`: 두 번째 목적지 그룹
- `$LE4BC`: 세 번째 목적지 그룹

따라서 `$FE` 상태에서는 일반적인 Palette 갱신과 다른 처리가 실행됩니다.

다만 `$FE`의 정확한 게임 의미는 별도 상태 전이 분석 전까지 확정하지 않습니다.

GitHub

### 5. 주기 처리와 연결

기존에 확인한 `$D85D`의 실행 흐름과 연결하면 다음과 같습니다.

text

```text
$D750
  |
$D810
  |
$D85D
  |
$LE0F9
  |
$LE145
  |
$LE396
  |
$LE21B
  |
$0F & $03
  |
  +-- 0 --> $LE412
  |
  +-- 1 --> $LE41D
  |
  +-- 2 --> $LE56F
  |
  +-- 3 --> $LE57A
              |
            $LE4EE
              |
            $LE10C
```

이 구조에서 `$0F`는 주기적인 처리 경로 선택에 사용됩니다. `<Cite refs={["turn966177view0","turn955945view2"]}/>`.

## 6. 분석 결과

| 분석 대상 | 판정 |
| --- | --- |
| `$LE412` | CONFIRMED |
| `$LE41D` | CONFIRMED |
| `$LE428` | CONFIRMED |
| `$LE56F` | CONFIRMED |
| `$LE57A` | CONFIRMED |
| `$LE585` | CONFIRMED |
| `$LE4EE` | CONFIRMED |
| Palette RAM 기록 | CONFIRMED |
| 애니메이션의 정확한 시각적 의미 | UNKNOWN |
| 게임판 렌더링과의 직접 연결 | UNKNOWN |

## 7. 다음 분석

이제 다음 세 가지를 조사하는 것이 중요합니다.

1. `$LE10C`의 실제 기능과 호출 관계.
2. `$LE145`가 갱신하는 6개 RAM 영역의 정확한 데이터 의미.
3. `$067B,X`, `$35,X`, `$77,X`의 변경 위치와 게임 상태 전이 연결.

특히 `$LE145`의 6개 데이터 영역을 복원하면 플레이어 상태와 화면 갱신의 관계를 더 구체적으로 파악할 수 있습니다.

현재까지의 중요한 결론: Fixed ROM의 주기 처리 엔진에는 게임 상태 처리뿐 아니라 Palette 애니메이션 엔진도 포함되어 있습니다. 따라서 독립 C++ 구현에서는 `GameStateEngine`, `PaletteAnimationEngine`, `VideoCommandEngine`을 구분하는 것이 적절합니다.



## PART 12 — 후속 분석 ⑪ Palette RAM 데이터 흐름 복원

이번에는 `fixedrom.asm`의 `$E10C–$E21B`와 `$E412–$E61C`를 다시 대조했습니다.

분석 원본:

- [fixedrom.asm](<https://github.com/thehylee/MYAPP_02/blob/main/fixedrom.asm?utm_source=chatgpt.com>)
- [fixedrom.txt](<https://github.com/thehylee/MYAPP_02/blob/main/fixedrom.txt?utm_source=chatgpt.com>)

이번 단계에서 중요한 정정과 발견이 있습니다.

### 1. `$LE10C`의 실제 기능

이 함수는 8단계 순환값을 Palette RAM에 기록합니다.

asm

```asm
LE10C:
    lda $0641
    clc
    adc #$01
    and #$07
    sta $0641
    tax
    lda LE135,x
    sta $20FB

    lda $11
    bne LE134

    lda $0642
    clc
    adc #$01
    and #$07
    sta $0642
    tax
    lda LE13D,x
    sta $20F6
```

확인된 테이블:

text

```text
LE135: 00 E3 03 FF 1C 1F FC
LE13D: 92 B2 D2 F2 F2 D2 B2 92
```

- `$0641`: 0\~7 순환 인덱스
- `$0642`: 두 번째 0\~7 순환 인덱스
- `$20FB`: 첫 번째 순환 Palette 항목
- `$20F6`: 두 번째 순환 Palette 항목
- `$11 != 0`이면 두 번째 갱신 생략

CONFIRMED 이는 게임판 타일 갱신이 아니라 Palette 애니메이션입니다.

GitHub

### 2. `$LE145` — 두 그룹의 6개 Palette 항목 갱신

이전 설명에서 6개 RAM 영역이라고 표현했지만, 정확하게는 두 개의 6개 항목 Palette 그룹입니다.

첫 번째 그룹:

| 항목 | 목적지 |
| --- | --- |
| 0 | `$2010` |
| 1 | `$2012` |
| 2 | `$2014` |
| 3 | `$2016` |
| 4 | `$2018` |
| 5 | `$201A` |

두 번째 그룹:

| 항목 | 목적지 |
| --- | --- |
| 0 | `$2020` |
| 1 | `$2022` |
| 2 | `$2024` |
| 3 | `$2026` |
| 4 | `$2028` |
| 5 | `$202A` |

각 그룹은 ROM의 포인터 테이블을 통해 목적지를 선택합니다.

`$0670`과 `$0672`가 각각 그룹 처리의 활성 상태 및 선택 인덱스로 사용됩니다.

GitHub

### 3. `$0670/$0671`과 `$0672/$0673`의 역할

`$LE145`에는 두 개의 독립적인 카운터가 있습니다.

| RAM | 기능 |
| --- | --- |
| `$0670` | 첫 번째 그룹의 선택 항목 |
| `$0671` | 첫 번째 그룹의 남은 처리 카운터 |
| `$0672` | 두 번째 그룹의 선택 항목 |
| `$0673` | 두 번째 그룹의 남은 처리 카운터 |

특히 다음 동작이 확인됩니다.

- 선택된 항목은 `$0653` 또는 `$0654` 값으로 변경됩니다.
- 선택되지 않은 항목은 `$0654` 값을 사용합니다.
- `$0671/$0673`은 매 처리마다 감소합니다.
- 특정 조건에서 카운터를 `$64`로 재설정합니다.
- 처리가 끝나면 그룹 활성값을 0으로 설정합니다.

이는 단순 Palette 초기화가 아니라 시간에 따라 색상 항목을 변경하는 애니메이션 처리 구조입니다.

GitHub

+1

### 4. `$LE428`과 `$LE585`의 차이

두 함수는 비슷해 보이지만 처리 조건이 다릅니다.

| 구분 | `$LE428` | `$LE585` |
| --- | --- | --- |
| 대상 | X에 지정된 그룹 | `$77` 상태에 따른 그룹 |
| 주요 조건 | `$77,X`, `$35,X` | `$77`, `$43` |
| 순환 카운터 | `$0674` | `$067B,X` |
| 출력 항목 | 12개 | 12개 |
| 목적지 | `$2061` 계열 | `$2061` 계열 |

따라서 두 함수를 하나의 동일한 애니메이션 알고리즘으로 합치면 안 됩니다.

GitHub

+1

## 5. 독립 C++ 구현 구조 갱신

현재까지 복원한 Palette 기능은 다음과 같이 분리하는 것이 좋습니다.

cpp

```cpp
class PaletteEngine {
public:
    void updateColorCycle();
    void updateSixColorGroups();
    void updateTwelveColorGroups();
    void updateSpecialState();

private:
    uint8_t counter1{};
    uint8_t counter2{};
    uint8_t groupTimer1{};
    uint8_t groupTimer2{};
};
```

실제 ROM과 동일한 동작을 구현할 때는 각 RAM 변수의 8비트 오버플로와 처리 순서를 보존해야 합니다.

## 6. PART 12 현재 분석 현황

| 분석 항목 | 상태 |
| --- | --- |
| `$LE10C` 색상 순환 | CONFIRMED |
| `$LE145` 6개 항목 그룹 | CONFIRMED |
| `$0670–$0673` 카운터 | CONFIRMED |
| `$LE428` 12개 항목 갱신 | CONFIRMED |
| `$LE585` 별도 갱신 경로 | CONFIRMED |
| Palette 애니메이션의 시각적 의미 | UNKNOWN |
| 게임판 RAM → Video RAM | UNKNOWN |
| Task Engine → 게임판 렌더링 | UNKNOWN |

## 7. 다음 분석 대상

다음에는 게임판 렌더링으로 다시 초점을 이동하겠습니다.

우선순위는 다음과 같습니다.

1. `$D85D`에서 사용하는 `$B8–$BD` 하드웨어 상태값의 의미.
2. `$LE21B`의 상태 변경과 Bank1 플레이어 RAM 연결.
3. `$0F` 프레임 카운터와 실제 낙하 처리의 관계.
4. `$1000–$1FFF` Video RAM 쓰기 함수의 호출자 전체 조사.
5. 게임판 셀 데이터와 실제 타일 데이터의 대응 관계.

중요한 결론: 이번 분석으로 Fixed ROM의 Palette 애니메이션 엔진은 상당 부분 분리해냈습니다. 이제 Palette 처리를 게임판 렌더링 분석에서 제외하고, 실제 게임판 데이터 전달 경로에 집중하겠습니다.



## PART 12 — 후속 분석 ⑫ 실제 게임 화면 출력 경로 추적

이번 단계에서는 기존 Palette 분석을 중단하고, 저장소의 최신 `fixedrom.asm`에서 실제 Video RAM 기록 경로와 `$89B7`의 호출자를 조사했습니다.

분석 원본:

- [fixedrom.asm](<https://github.com/thehylee/MYAPP_02/blob/main/fixedrom.asm?utm_source=chatgpt.com>)
- [bank1rom.asm](<https://github.com/thehylee/MYAPP_02/blob/main/bank1rom.asm?utm_source=chatgpt.com>)

이번에 확인할 핵심은 다음과 같습니다.

`$8869`와 `$89B7`은 서로 다른 데이터 스트림을 사용하지만, 모두 Video RAM에 직접 기록하는 경로입니다.

### 1. `$8869`의 실제 기록 구조 재확인

실제 명령어:

asm

```asm
L8869:
    ldy #$00

L886B:
    jsr L88AA

    lda $0685
    sta ($AA),y
    iny

    lda $0686
    sta ($AA),y
    iny

    cpy #$54
    bcc L886B

    lda $AA
    clc
    adc #$80
    sta $AA

    lda $AB
    adc #$00
    sta $AB

    cmp #$1F
    bcc L8869
```

확인된 사실:

- 목적지 시작 주소는 `$1000`.
- 한 행에 `$54`바이트를 기록합니다.
- 행마다 목적지 주소를 `$80` 증가시킵니다.
- 각 데이터 항목은 두 바이트입니다.
- `$88AA`가 출력값을 생성합니다.

따라서 이 함수는 42개의 2바이트 항목을 한 행에 기록하고, 여러 행을 순회하는 구조입니다. `<Cite refs={["turn724217view2"]}/>`.

### 2. `$89B7` — 플레이어별 화면 데이터 출력

실제 코드:

asm

```asm
L89B7:
    lda #$00
    sta $068B

    lda $06A4
    bne L89CC

    lda #$22
    sta $AA
    lda #$13
    sta $AB
    bvc L89D4

L89CC:
    lda #$2A
    sta $AA
    lda #$13
    sta $AB
```

목적지:

| `$06A4` | Video RAM 시작 주소 |
| --- | --- |
| 0 | `$1322` |
| 1 | `$132A` |

데이터 기록:

asm

```asm
L89E4:
    ldy #$00

L89E6:
    lda ($5A),y
    sta ($AA),y
    iny

    lda ($5A),y
    and #$0F
    ora #$50
    sta ($AA),y
    iny

    cpy #$08
    bcc L89E6
```

확인된 사실:

- 한 행에 8바이트 기록.
- 두 번째 바이트는 하위 4비트만 사용.
- 출력 속성을 `$50`으로 설정.
- 목적지 행 간격은 `$80`.
- 소스 데이터는 행마다 8바이트씩 이동.

`$068B`를 이용해 8행을 처리합니다.

GitHub

### 3. `$89B7`의 실제 호출자

중요한 호출 경로 세 가지를 확인했습니다.

| 호출 위치 | 동작 |
| --- | --- |
| `$AD6B` | 플레이어 화면 영역 초기화 |
| `$B7FB` | 두 플레이어 화면 영역 갱신 |
| `$BDFE–$BEE7` | 플레이어별 데이터 선택 후 출력 |

특히 `$B7FB`는 다음과 같습니다.

asm

```asm
LB7FB:
    lda #$00
    sta $06B5
    sta $06B6
    sta $06B7
    sta $06B8

    ldy #$00
    sty $06A4
    jsr L89B7

    ldy #$01
    sty $06A4

    ldy #$00
    jsr L89B7
    rts
```

따라서 두 플레이어 영역을 연속해서 초기화하는 구조가 확인됩니다.

GitHub

+2

### 4. 현재까지 확인된 Video 출력 구조

경로 A — 일반 화면 스트림

`$883B`

`$88AA` 압축 데이터 해독

`$8869` — 30행 출력 구조

`$1000–$1FFF`

경로 B — 플레이어별 화면 데이터

`$89B7`

Player 0

`$1322`

Player 1

`$132A`

두 경로 모두 Video RAM을 사용하지만 데이터 형식과 목적이 다릅니다.

## 5. 중요한 미확정 사항

현재 `$89B7`은 플레이어별 화면 영역을 갱신한다는 사실까지 확인했습니다.

그러나 이것이 다음 중 무엇인지는 아직 확정할 수 없습니다.

- 실제 테트리스 게임판
- 플레이어별 상태 표시 영역
- 애니메이션 및 캐릭터 표시 영역

따라서 `$89B7`을 게임판 렌더러라고 부르지 않겠습니다.

## 6. 다음 분석 대상

다음 작업은 실제 게임판 데이터 구조를 찾는 것입니다.

1. `$8A1D` 포인터 테이블 전체 복원.
2. `$89B7`의 8행 데이터 스트림 역추적.
3. `$1322/$132A` 영역의 Video 타일 해석.
4. Bank1의 플레이어별 RAM 참조와 비교.
5. `$1000–$1FFF`에 대한 간접 기록 함수 전체 조사.
6. 게임판 셀 변경 시 Fixed ROM 호출 경로 역추적.

현재 결론: 플레이어별 Video 출력 경로는 확인했지만, 게임판 데이터와의 연결은 아직 증명되지 않았습니다. 다음 분석에서는 `$8A1D`와 Bank1의 플레이어 데이터 구조를 대조하겠습니다.

GitHub

+2



## PART 12 — 후속 분석 ⑬ `$89B7` 데이터 테이블 및 Bank ROM 연결

이번 단계에서는 저장소의 실제 최신 파일을 열어 `$8A1D` 포인터 테이블과 `$89B7`의 데이터 접근 방식을 대조했습니다.

분석 자료:

- [fixedrom.asm](<https://github.com/thehylee/MYAPP_02/blob/main/fixedrom.asm?utm_source=chatgpt.com>)
- [bank1rom.asm](<https://github.com/thehylee/MYAPP_02/blob/main/bank1rom.asm?utm_source=chatgpt.com>)

이번 분석에서 중요한 사실은 `$89B7`이 Fixed ROM에 있는 포인터 테이블을 사용하지만, 실제 그래픽 데이터는 Bank ROM 주소 영역에서 가져온다는 점입니다.

### 1. `$89B7`의 실제 데이터 접근

asm

```asm
L89D4:
    jsr LD5B8
    tya
    asl a
    tay

    lda L8A1D,y
    sta $5A

    lda L8A1E,y
    sta $5B
```

이 코드에서 확인되는 구조:

- Y: 그래픽 데이터 항목 선택 인덱스
- `$8A1D`: 그래픽 데이터 포인터 테이블
- `$5A/$5B`: 실제 데이터 주소
- `$LD5B8`: Bank 관련 하드웨어 접근

`$LD5B8`의 실제 명령어는 다음과 같습니다.

asm

```asm
LD5B8:
    php
    sei
    lda L6000
    lda $6080
    plp
    rts
```

따라서 이 함수는 일반적인 RAM 복사 함수가 아니라 Bank 전환 및 하드웨어 접근과 관련된 경로입니다.

GitHub

+1

### 2. `$8A1D` 포인터 테이블

da65가 이 영역을 명령어로 해석하고 있지만, `$89B7`에서 실제로 2바이트 단위로 읽고 있으므로 데이터 테이블로 취급해야 합니다.

앞부분의 포인터 쌍은 다음과 같이 복원됩니다.

| 인덱스 | 포인터 |
| --- | --- |
| 0 | `$6E6D` |
| 1 | `$6E9D` |
| 2 | `$6ECD` |
| 3 | `$6EFD` |
| 4 | `$6F2D` |
| 5 | `$6F5D` |

이 주소들은 Fixed ROM의 코드 영역이 아니라 Bank 전환에 영향을 받는 주소 영역입니다.

CONFIRMED `$89B7`이 2바이트 포인터 테이블을 통해 그래픽 데이터를 선택하는 구조.

다만 포인터 테이블 전체 항목 수와 각 포인터의 실제 데이터 내용은 추가 검증이 필요합니다.

GitHub

### 3. 실제 그래픽 데이터 복사 구조

`$89E4–$8A17`의 데이터 복사 구조입니다.

asm

```asm
L89E4:
    ldy #$00

L89E6:
    lda ($5A),y
    sta ($AA),y
    iny

    lda ($5A),y
    and #$0F
    ora #$50
    sta ($AA),y
    iny

    cpy #$08
    bcc L89E6

    lda $AA
    clc
    adc #$80
    sta $AA

    lda $AB
    adc #$00
    sta $AB

    lda $5A
    clc
    adc #$08
    sta $5A
```

확인되는 데이터 변환 규칙:

| 항목 | 동작 |
| --- | --- |
| 첫 번째 바이트 | 원본 그대로 복사 |
| 두 번째 바이트 | 하위 4비트 추출 |
| 출력 속성 | `$50` OR 연산 |
| 목적지 행 간격 | `$80` |
| 소스 행 간격 | `$08` |
| 행 데이터 크기 | 8바이트 |

즉, 원본 데이터와 Video RAM 데이터는 완전히 동일하지 않습니다.

두 번째 바이트에 속성 변환이 적용됩니다.

GitHub

### 4. 플레이어별 출력 영역의 의미

| 플레이어 인덱스 | 목적지 |
| --- | --- |
| 0 | `$1322` |
| 1 | `$132A` |

두 목적지는 8바이트 차이가 있습니다.

이 구조는 플레이어별로 동일한 데이터 형식을 서로 다른 화면 위치에 출력하도록 설계되어 있습니다.

다만 아직 이것이 테트리스 게임판인지, 플레이어별 그래픽 표시인지 확정할 수 없습니다.

### 5. Bank1과의 연결에서 발견한 중요한 차이

Bank1 ROM에서는 다음 데이터 영역이 사용됩니다.

| 주소 | 용도 |
| --- | --- |
| `$0C00–$0C0F` | 이벤트 큐 |
| `$0CB1–$0CBA` | 이벤트 관련 상태 |
| `$0C25` 이후 | 추가 이벤트 상태 |
| `$0E2D` 이후 | Task 연결 및 관리 데이터 |

특히 Bank1 초기화에서 `$0E2D` 영역을 초기화하고 Task 처리 과정에서 반복적으로 참조합니다.

따라서 Fixed ROM의 `$1322/$132A` 출력 영역과 Bank1의 Task 데이터 영역을 같은 메모리 구조로 취급하면 안 됩니다.

GitHub

+1

## 6. 현재까지 복원된 구조

text

```text
             Fixed ROM
                 |
              $89B7
                 |
          Player Index (Y)
                 |
              $8A1D
                 |
          2-byte Pointer
                 |
             $5A/$5B
                 |
          Bank ROM Data
                 |
          8-byte Conversion
                 |
          Attribute Transformation
                 |
          +------+------+
          |             |
       $1322          $132A
       Player 0       Player 1
          |             |
          +------+------+
                 |
              Video RAM
```

## 7. 다음 분석 우선순위

이제 실제 게임판 복원을 위해 다음 순서로 진행하는 것이 좋습니다.

1. `$8A1D` 포인터 테이블 전체를 원본 바이트로 추출.
2. 각 포인터가 가리키는 Bank ROM 데이터의 길이 확인.
3. `$89B7` 호출 시 전달되는 Y 값 전체 수집.
4. `$1322/$132A` 출력 결과와 실제 화면 타일 비교.
5. Bank1의 플레이어별 Task 데이터와 Fixed ROM의 화면 데이터 연결 추적.
6. `$91,X` 낙하 카운터 및 게임판 데이터 참조 조사.

## 8. 분석 판정

| 항목 | 상태 |
| --- | --- |
| `$89B7` 포인터 조회 | CONFIRMED |
| `$LD5B8` Bank 하드웨어 접근 | CONFIRMED |
| `$8A1D` 포인터 테이블 | CONFIRMED |
| 그래픽 데이터 변환 규칙 | CONFIRMED |
| 플레이어별 출력 위치 | CONFIRMED |
| 전체 포인터 테이블 복원 | UNKNOWN |
| 실제 게임판 데이터 여부 | UNKNOWN |
| Bank1 Task와 그래픽 데이터 연결 | UNKNOWN |

중요한 결론: `$89B7`은 단순한 화면 복사 함수가 아니라 Bank ROM의 그래픽 데이터를 선택하고 속성을 변환하여 플레이어별 Video RAM 영역에 출력하는 함수입니다.

다음 단계에서는 `$8A1D` 전체 포인터와 Bank ROM 데이터의 실제 내용을 복원하는 것이 우선입니다. 원본 데이터가 확인되기 전에는 게임판 셀 구조를 추측해서 C++로 구현하지 않겠습니다.



## PART 12 — 후속 분석 ⑭ `$8A1D` 포인터 테이블 재검증 및 Bank ROM 데이터 추적

이번 단계에서는 GitHub 최신 `fixedrom.asm`을 직접 열어 `$89B7–$8A1D`를 재검증했습니다.

분석 자료:

- [fixedrom.asm](<https://github.com/thehylee/MYAPP_02/blob/main/fixedrom.asm?utm_source=chatgpt.com>)
- [bank0rom.asm](<https://github.com/thehylee/MYAPP_02/blob/main/bank0rom.asm?utm_source=chatgpt.com>)
- [bank1rom.asm](<https://github.com/thehylee/MYAPP_02/blob/main/bank1rom.asm?utm_source=chatgpt.com>)
- [bank2rom.asm](<https://github.com/thehylee/MYAPP_02/blob/main/bank2rom.asm?utm_source=chatgpt.com>)
- [bank3rom.asm](<https://github.com/thehylee/MYAPP_02/blob/main/bank3rom.asm?utm_source=chatgpt.com>)

### 1. 이전 보고서의 포인터 오류 정정

`$8A1D`부터는 6502 명령어가 아니라 데이터 테이블로 해석해야 합니다.

실제 코드에서 다음과 같이 포인터를 읽습니다.

asm

```asm
    tya
    asl a
    tay

    lda L8A1D,y
    sta $5A

    lda L8A1E,y
    sta $5B
```

따라서 각 항목은 Little Endian 16비트 주소입니다.

앞서 제시한 일부 포인터 주소에는 오류가 있었습니다.

실제 바이트 배열을 기준으로 다시 계산하면 다음과 같습니다.

| 인덱스 | 포인터 |
| --- | --- |
| 0 | `$6E6D` |
| 1 | `$6E9D` |
| 2 | `$6ECD` |
| 3 | `$6EFD` |
| 4 | `$672D` |
| 5 | `$678D` |
| 6 | `$67AD` |
| 7 | `$67CD` |
| 8 | `$67ED` |
| 9 | `$680D` |

CONFIRMED 위 주소들은 테이블 바이트의 Little Endian 해석 결과입니다.

GitHub

+1

### 2. 포인터 주소의 의미

포인터가 가리키는 주소는 `$6000–$7FFF` 영역에 위치합니다.

이 영역은 Bank ROM 접근과 관련된 주소 공간입니다.

`$LD5B8`의 실제 코드는 다음과 같습니다.

asm

```asm
LD5B8:
    php
    sei
    lda L6000
    lda $6080
    plp
    rts
```

여기서 확인되는 사실:

- 인터럽트를 일시적으로 비활성화합니다.
- `$6000`, `$6080`에 접근합니다.
- 접근 이후 인터럽트 상태를 복원합니다.

따라서 `$89B7`의 그래픽 데이터 접근은 일반적인 Fixed ROM 데이터 접근과 구분해야 합니다.

GitHub

+1

### 3. 그래픽 데이터의 실제 크기

`$89B7`의 복사 루틴에서 확인되는 데이터 형식은 다음과 같습니다.

| 항목 | 크기 |
| --- | --- |
| 한 행 | 8바이트 |
| 첫 번째 바이트 | 원본 그대로 |
| 두 번째 바이트 | 하위 4비트 + `$50` |
| 소스 행 증가 | 8바이트 |
| 목적지 행 증가 | `$80` |

C++ 데이터 구조는 우선 다음처럼 표현할 수 있습니다.

cpp

```cpp
struct PlayerGraphicRow {
    uint8_t tile;
    uint8_t attribute;
};

struct PlayerGraphic {
    PlayerGraphicRow rows[8];
};
```

단, 이 구조는 출력 형식을 표현하는 것이며 게임판 셀 구조라는 뜻은 아닙니다.

### 4. Bank ROM 분석에서 주의할 점

현재까지 확인된 자료만으로는 `$6E6D` 등의 주소를 특정 Bank의 파일 오프셋으로 확정할 수 없습니다.

다음 세 가지를 별도로 확인해야 합니다.

1. Slapstic Bank 선택 상태.
2. CPU 주소 `$6000–$7FFF`와 실제 Bank ROM 오프셋 대응.
3. 각 포인터가 선택된 Bank에서 유효한 데이터인지 여부.

특히 Bank1의 Task Engine 데이터와 그래픽 데이터가 같은 Bank에 있다고 가정하면 안 됩니다.

### 5. 다음 분석 작업

다음 단계에서는 실제 데이터 내용으로 들어가겠습니다.

| 우선순위 | 작업 |
| --- | --- |
| 1 | Bank0\~Bank3에서 `$6E6D` 대응 데이터 검색 |
| 2 | 10개 포인터의 실제 데이터 추출 |
| 3 | 각 데이터의 8바이트 행 구조 검증 |
| 4 | `$89B7` 호출 시 Y 인덱스 수집 |
| 5 | 그래픽 데이터와 실제 타일 패턴 대조 |
| 6 | 플레이어별 게임판 데이터와 비교 |

### 6. 현재 판정

| 항목 | 상태 |
| --- | --- |
| `$8A1D` Little Endian 구조 | CONFIRMED |
| 최초 10개 포인터 | CONFIRMED |
| Bank ROM 접근 경로 | CONFIRMED |
| 그래픽 데이터 행 형식 | CONFIRMED |
| 전체 포인터 개수 | UNKNOWN |
| 포인터별 Bank 선택 | UNKNOWN |
| 실제 게임판 데이터 여부 | UNKNOWN |

다음 핵심 목표는 `$6E6D`부터 실제 Bank ROM 바이트를 복원하는 것입니다.

여기서부터는 추측으로 그래픽을 만들지 않고 원본 데이터의 바이트 배열을 먼저 확정하겠습니다.



## PART 12 — 후속 분석 ⑮ `$89B7` 데이터 스트림과 실제 호출자 재검증

이번에는 저장소의 최신 원본 파일을 직접 대조했습니다.

- [fixedrom.asm 원본](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.asm?utm_source=chatgpt.com>)
- [bank0rom.asm 원본](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/bank0rom.asm?utm_source=chatgpt.com>)
- [bank1rom.asm 원본](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/bank1rom.asm?utm_source=chatgpt.com>)

이번 분석에서는 이전 보고서의 포인터 오류를 추가로 수정해야 합니다.

### 1. `$8A1D` 포인터 테이블 재계산

실제 바이트를 Little Endian 16비트 주소로 해석한 결과입니다.

| 인덱스 | 포인터 |
| --- | --- |
| 0 | `$6E6D` |
| 1 | `$6E9D` |
| 2 | `$6ECD` |
| 3 | `$6EFD` |
| 4 | `$672D` |
| 5 | `$675D` |
| 6 | `$678D` |
| 7 | `$67BD` |
| 8 | `$67ED` |
| 9 | `$681D` |

앞선 보고서에서 인덱스 5를 `$678D`로 기록한 것은 오류입니다.

실제 테이블 바이트에서 `$675D`가 누락되어 있었습니다.

CONFIRMED 위 10개 포인터의 바이트 해석.

GitHub

### 2. `$89B7`의 실제 반복 처리

원본 코드를 다시 확인하면 다음 구조입니다.

asm

```asm
L89E4:
    ldy #$00

L89E6:
    lda ($5A),y
    sta ($AA),y
    iny

    lda ($5A),y
    and #$0F
    ora #$50
    sta ($AA),y
    iny

    cpy #$08
    bcc L89E6
```

행 처리가 끝나면:

- Video 목적지 `$AA/$AB`를 `$80` 증가
- 소스 포인터 `$5A/$5B`를 8바이트 증가
- `$068B`를 증가

그리고 8행을 처리하는 반복 구조입니다.

따라서 출력 크기는 다음과 같습니다.

$$
8\text{행}\times8\text{바이트}=64\text{바이트}
$$

중요한 점은 64바이트가 연속된 Video RAM 영역에 기록되는 것이 아니라 행마다 `$80` 간격으로 분산된다는 것입니다.

GitHub

+1

### 3. 실제 호출자에서 발견한 중요한 정보

`$89B7`은 고정된 그래픽 하나만 출력하지 않습니다. 호출자가 Y 레지스터에 전달하는 값에 따라 데이터가 달라집니다.

확인된 호출 경로:

| 호출 위치 | Y에 전달되는 값 |
| --- | --- |
| `$AD6B` | 0 |
| `$B7FB` | 0 |
| `$B7FB` | 0 |
| `$BE37` | `$064D` |
| `$BEE7` | `$064D` |
| `$BF8E` 이후 | `LC0A8` 테이블 결과 |

특히 `$BE37`과 `$BEE7` 경로가 중요합니다.

asm

```asm
LBE37:
    tay
    jsr L89B7
```

호출 전에 `$064D`가 다음과 같은 여러 데이터 테이블에서 선택됩니다.

- `$7DE0`
- `$7ED8`
- `$7D1D`

따라서 `$89B7`은 게임 상태에 따라 그래픽 데이터를 선택하는 구조입니다.

GitHub

### 4. Bank 전환에 대한 정정

`$LD5B8`은 다음과 같습니다.

asm

```asm
LD5B8:
    php
    sei
    lda L6000
    lda $6080
    plp
    rts
```

이 함수가 Bank 하드웨어 접근과 관련된 것은 확인됩니다.

그러나 이것만으로 `$8A1D`의 모든 포인터가 Bank0 또는 Bank1에 속한다고 확정할 수는 없습니다.

따라서 현재 판정은 다음과 같습니다.

| 항목 | 판정 |
| --- | --- |
| Bank 관련 하드웨어 접근 | CONFIRMED |
| 포인터 테이블 주소 | CONFIRMED |
| 실제 선택 Bank | UNKNOWN |
| 각 포인터의 물리 ROM 오프셋 | UNKNOWN |
| 포인터별 그래픽 내용 | UNKNOWN |

## 5. 독립 C++ 구현에 반영할 데이터 구조

현재 확정된 것은 그래픽 출력 형식입니다.

cpp

```cpp
struct GraphicEntry {
    uint16_t romAddress;
};

struct GraphicFrame {
    uint8_t data[8][8];
};

class PlayerGraphicEngine {
public:
    void render(uint8_t player, uint8_t graphicIndex);

private:
    GraphicEntry table[/* 미확정 */];
};
```

주의: 포인터 테이블의 전체 항목 수와 Bank 선택 규칙을 확인하기 전에는 배열 크기와 ROM 주소 변환 함수를 확정하지 않습니다.

## 6\. 다음 분석 우선순위

이제 다음 세 가지를 조사해야 합니다.

1. `$89B7` 호출 시 전달되는 Y 값의 전체 범위.
2. `$BE37`, `$BEE7`에서 사용하는 `$7DE0`, `$7ED8`, `$7D1D` 테이블의 의미.
3. `$BF8E`에서 사용하는 `LC0A8` 테이블과 그래픽 인덱스의 관계.

특히 세 번째 항목은 그래픽 애니메이션의 실제 순서를 복원하는 데 중요합니다.

## 7\. 현재까지의 결론

CONFIRMED `$89B7`은 8×8바이트 그래픽 데이터를 선택하여 플레이어별 Video RAM 위치에 출력합니다.

UNKNOWN 이 그래픽 데이터가 실제 테트로미노 모양인지, 플레이어 애니메이션인지 아직 확정되지 않았습니다.

다음 단계에서는 `$BE37 → $89B7` 호출 경로를 역추적하여 실제 그래픽 선택 규칙을 복원하겠습니다.

최종 목표는 계속 동일합니다. 일반적인 테트리스 규칙을 적용하지 않고 원본 ROM에서 실제 블록 데이터와 게임 로직을 찾아 독립 C++로 재현하는 것입니다.



## PART 12 — 후속 분석 ⑯ `$BE37 → $89B7` 그래픽 선택 알고리즘

이번 단계에서는 최신 `fixedrom.asm`의 `$BE31–$BF40`과 `$LC0A8` 데이터 테이블을 직접 대조했습니다.

분석 자료:

- [fixedrom.asm](<https://github.com/thehylee/MYAPP_02/blob/main/fixedrom.asm?utm_source=chatgpt.com>)
- [bank1rom.asm](<https://github.com/thehylee/MYAPP_02/blob/main/bank1rom.asm?utm_source=chatgpt.com>)

이번 분석에서 중요한 사실이 확인됩니다.

`$89B7`은 단순히 플레이어 번호로 그래픽을 선택하는 함수가 아닙니다. 호출자가 계산한 그래픽 인덱스를 받아 Bank 그래픽 데이터를 선택합니다.

### 1. `$BE37` 그래픽 선택 경로

실제 코드:

asm

```asm
LBE31:
    clv
    bvc LBE37

LBE34:
    lda $064D

LBE37:
    tay
    jsr L89B7
```

`$BE37`에 진입하기 전에 `$064D` 또는 별도 테이블에서 선택한 값이 Y 레지스터로 전달됩니다.

관련 분기:

asm

```asm
LBE16:
    lda $7F6C,y
    inc $06B1
    bvc LBE31

LBE1F:
    ldy $06B1
    cpy #$17
    bne LBE2B

    lda #$01
    sta $06BF

LBE2B:
    lda $7F54,y
    inc $06B1
```

따라서 다음 구조가 확인됩니다.

- `$06B1`: 그래픽 시퀀스 진행 인덱스
- `$7F6C`: 첫 번째 선택 테이블
- `$7F54`: 두 번째 선택 테이블
- `$06C0`: 테이블 선택 조건
- `$06BF`: 시퀀스 종료 관련 상태

GitHub

### 2. `$BE47` — 그래픽 시퀀스 선택

이 함수는 `$06A5`, `$06A7`, `$06C1` 상태에 따라 서로 다른 데이터 테이블을 선택합니다.

asm

```asm
LBE47:
    php
    sei
    lda L6000
    lda $7549
    lda L6080
    lda $7540
    lda $755E
    lda $6090
    plp

    ldy $06A5
    lda $06A7
    bne LBE6A

    lda $7DE0,y
    bvc LBE80

LBE6A:
    cmp #$01
    bne LBE74

    lda $7ED8,y
    bvc LBE80

LBE74:
    tya
    cmp #$AC
    bcc LBE7C
    clc
    adc #$0C

LBE7C:
    tay
    lda $7D1D,y

LBE80:
    sta $064D
```

확인된 데이터 선택 조건:

| 조건 | 데이터 테이블 |
| --- | --- |
| `$06A7 = 0` | `$7DE0` |
| `$06A7 = 1` | `$7ED8` |
| 기타 | `$7D1D` |

이후 선택값을 `$064D`에 저장합니다.

즉, `$064D`는 그래픽 인덱스를 전달하는 중간 변수입니다.

GitHub

### 3. `$BEE7` 그래픽 출력

asm

```asm
LBEE4:
    lda $064D

LBEE7:
    tay
    jsr L89B7
```

이 부분에서 `$89B7`과의 연결이 확정됩니다.

text

```text
$BE47
   |
   v
$7DE0 / $7ED8 / $7D1D
   |
   v
$064D
   |
   v
$BEE7
   |
   v
$89B7
   |
   v
$8A1D
   |
   v
Bank Graphic Data
   |
   v
Video RAM
```

### 4. `$BF88` — 그래픽 애니메이션 진행

이번에 추가로 발견한 중요한 함수입니다.

asm

```asm
LBF88:
    lda $06B5,x
    beq LBF8E
    rts

LBF8E:
    inc $06BD,x
    lda $06BD,x
    cmp #$07
    bcs LBF99
    rts

LBF99:
    lda #$00
    sta $06BD,x

    lda $06B9,x
    cmp #$44
    beq LBFF4
```

이후 그래픽 시퀀스를 진행합니다.

asm

```asm
    inc $06B9,x
    lda $06B9,x
    tay
    lda LC0A8,y
    tay
    jsr L89B7
```

확인된 구조:

| RAM | 기능 |
| --- | --- |
| `$06B5,X` | 애니메이션 활성 조건 |
| `$06BD,X` | 진행 시간 카운터 |
| `$06B9,X` | 애니메이션 프레임 인덱스 |
| `LC0A8` | 그래픽 인덱스 변환 테이블 |

매 7회 처리마다 그래픽 인덱스가 변경됩니다.

`$06B9,X`가 `$44`에 도달하면 해당 경로의 종료 처리를 수행합니다.

GitHub

+1

### 5. `$LC0A8` 테이블 복원

실제 Fixed ROM 데이터:

text

```text
LC0A8:
00 01 02 03 04 15 14 0B
0B 29 3C 29 3C 29 29 45
3C 3D 3D 3D 3D 29 29 3C
29 3C 29 3C 46 46 46 46
3D 3D 3D 3D 3D 3D 46 46
```

이 테이블은 `$06B9,X`를 그래픽 인덱스로 변환합니다.

따라서 `$LC0A8`은 단순한 그래픽 포인터 테이블이 아니라 시간 순서에 따른 그래픽 선택 인덱스 테이블로 해석할 수 있습니다.

정확한 애니메이션의 시각적 의미는 아직 UNKNOWN입니다.

GitHub

## 6. 독립 C++ 구현 설계

현재까지 확인된 구조를 반영하면 다음과 같습니다.

cpp

```cpp
class GraphicSequenceEngine {
public:
    void update(int player)
    {
        if (!active[player])
            return;

        if (++timer[player] < 7)
            return;

        timer[player] = 0;

        if (frame[player] == 0x44) {
            finish(player);
            return;
        }

        ++frame[player];

        uint8_t index = sequenceTable[frame[player]];

        graphicEngine.render(player, index);
    }

private:
    uint8_t timer[2]{};
    uint8_t frame[2]{};
    bool active[2]{};

    void finish(int player);
    PlayerGraphicEngine graphicEngine;
};
```

이 코드는 구조 설명용입니다. 실제 종료 시점과 플레이어별 초기화 조건은 ROM에서 추가 확인해야 합니다.

## 7\. 분석 상태

| 분석 대상 | 판정 |
| --- | --- |
| `$BE37 → $89B7` | CONFIRMED |
| `$064D` 그래픽 인덱스 | CONFIRMED |
| `$7DE0/$7ED8/$7D1D` 선택 분기 | CONFIRMED |
| `$BF88` 시간 카운터 | CONFIRMED |
| `$LC0A8` 인덱스 변환 | CONFIRMED |
| 실제 그래픽 시퀀스의 시각적 의미 | UNKNOWN |
| 그래픽 데이터와 테트로미노 7종의 관계 | UNKNOWN |
| Bank ROM 물리 오프셋 | UNKNOWN |

## 8\. 다음 분석 우선순위

이제 가장 중요한 작업으로 넘어가겠습니다.

1. `$7DE0`, `$7ED8`, `$7D1D` 테이블 전체 추출.
2. `$06A5`, `$06A7`, `$06B1`, `$06B2` 초기화 및 변경 위치 추적.
3. `$89B7`의 전체 호출자와 Y 인덱스 범위 수집.
4. `$6000–$7FFF`의 Slapstic Bank 매핑 검증.
5. 실제 게임판 RAM과 테트로미노 데이터 참조 추적.

중간 결론: `$89B7`의 호출자에서 그래픽 선택 알고리즘과 시간 기반 시퀀스 구조를 확인했습니다. 하지만 이것이 실제 테트로미노 데이터라는 증거는 아직 없습니다.

다음 분석에서는 그래픽 애니메이션 경로와 실제 게임판 데이터 경로를 분리하여, 원본의 7종 블록 데이터를 찾는 데 집중하겠습니다.









