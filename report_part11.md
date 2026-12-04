# Atari Tetris 1988 Reverse Engineering

# PART 11 — EVENT QUEUE, TASK EXECUTION & VIDEO RENDERING ENGINE RECONSTRUCTION

**통합 분석 보고서**

- 프로젝트: MYAPP\_02
- 분석 대상: Atari Tetris 1988 CPU ROM
- 분석 방식: 6502 정적 분석 및 원본 ROM 바이트 대조
- 이전 분석: PART 1\~10
- 분석 자료: fixedrom.asm, fixedrom.txt, bank0rom.asm, bank1rom.asm, bank2rom.asm, bank3rom.asm
- 현재 단계: 이벤트 시스템, Task Engine 및 Video 처리 엔진 복원 완료 / 실제 게임판 렌더링 연결 추가 검증 필요

---

# 1\. 분석 목적

주요 분석 대상:

1. 이벤트 큐 초기화 및 등록·소비 알고리즘
2. 이벤트 디스패처 및 핸들러 주소 테이블
3. 작업 슬롯 할당 및 연결 목록
4. 작업 슬롯 실행 엔진
5. 가변 길이 데이터 스트림 처리
6. 24비트 누적 및 Signed 8-bit 포화 연산
7. 플레이어별 작업 결과 전달
8. Fixed ROM Video RAM 기록 엔진
9. ROM 압축 화면 데이터 디코더
10. Video 및 Palette 동기화 프로토콜
11. Palette 애니메이션 엔진
12. Bank ROM 그래픽 데이터 접근
13. 플레이어별 그래픽 선택 및 애니메이션
14. Task Engine과 Video Engine의 연결 관계

모든 분석은 원본 6502 명령어와 ROM 바이트를 근거로 한다.

일반적인 Tetris 규칙을 원본 게임의 규칙으로 가정하지 않는다.

# 2\. 이벤트 큐 메모리 구조

## 2.1 RAM 구조

| 주소 | 기능 |
| --- | --- |
| `$0C00–$0C0F` | 이벤트 데이터 배열 |
| `$0C10` | 소비 인덱스 |
| `$0C11` | 등록 인덱스 |
| `$0C22–$0C24` | 이벤트 보조 변수 |

이벤트 큐 초기화 시 `$0C10`, `$0C11`, `$0C22–$0C24`를 0으로 설정한다.

**판정: CONFIRMED**

## 2.2 이벤트 등록 루틴 `$4141`

실제 명령어:

asm

```asm
4141: PHP
4142: SEI
4143: LDY $0C11
4146: INY
4147: CPY #$10
4149: BCC $414D
414B: LDY #$00
414D: STY $0C11
4150: CPY $0C10
4153: BNE $4159
4155: LDA #$FF
4157: PLP
4158: RTS

4159: STA $0C00,Y
415C: LDA #$00
415E: PLP
415F: RTS
```

확인된 동작:

1. 등록 인덱스를 1 증가시킨다.
2. 16에 도달하면 0으로 순환한다.
3. 소비 인덱스와 비교한다.
4. 큐가 가득 차면 `$FF`를 반환한다.
5. 등록 성공 시 이벤트 값을 저장하고 `$00`을 반환한다.
6. 인터럽트 상태를 보존하고 복원한다.

16바이트 배열이지만 정상적인 큐 점유량은 최대 15개이다.

주의: 큐 포화 경로에서도 `$0C11`이 비교 전에 갱신된다. 호출자의 실패 처리와 기존 이벤트 보존 여부는 별도 검증 대상이다.

**판정: CONFIRMED**

## 2.3 이벤트 소비 루틴

Bank1 메인 루프:

asm

```asm
LDX $0C10
CPX $0C11
BEQ ...

INX
CPX #$10
BCC ...
LDX #$00

STX $0C10
LDY $0C00,X
JSR $4160
```

소비 순서:

1. 소비 인덱스 읽기
2. 등록 인덱스 비교
3. 이벤트 존재 여부 검사
4. 소비 인덱스 증가 및 순환
5. 이벤트 데이터 읽기
6. `$4160` 디스패처 호출

실제 소비 인덱스 증가 명령은 `$400E`의 INX이다.

**판정: CONFIRMED**

# 3\. Fixed ROM과 Bank1 ROM 연결

Fixed ROM의 공통 진입점:

| 주소 | Bank1 연결 주소 |
| --- | --- |
| `$E649` | `$402D` |
| `$E651` | `$4004` |
| `$E659` | `$4141` |

공통 실행 구조:

asm

```asm
PHA
JSR $D5C2
PLA
JMP Bank1_Target
```

A 레지스터를 보존한 뒤 Bank 전환 관련 처리를 수행하고 Bank1 실행 주소로 연결한다.

따라서 `$E659`는 Fixed ROM과 Bank1 ROM 사이의 이벤트 등록 연결점이다.

Bank1 내부 주소와 실제 CPU 주소창 주소는 Slapstic 매핑을 적용하여 구분해야 한다.

**판정: CONFIRMED**

# 4\. 이벤트 디스패처 `$4160`

실제 명령어:

asm

```asm
4160: CPY #$1D
4162: BCS $4178
4164: LDA $5252,Y
4167: CMP #$15
4169: BCS $4178
416B: ASL A
416C: TAX
416D: LDA $44AD,X
4170: PHA
4171: LDA $44AC,X
4174: PHA
4175: LDA $526F,Y
4178: RTS
```

실행 구조:

1. 이벤트 번호가 `$1D` 이상이면 반환한다.
2. `$5252,Y`에서 핸들러 분류값을 읽는다.
3. 분류값이 `$15` 이상이면 반환한다.
4. 분류값을 2배로 만들어 테이블 인덱스를 계산한다.
5. `$44AC/$44AD`에서 핸들러 주소를 읽는다.
6. 주소를 스택에 적재한다.
7. `$526F,Y`에서 전달값을 읽는다.
8. RTS를 통해 실제 핸들러로 이동한다.

6502 RTS의 스택 동작을 활용한 간접 디스패치 구조이다.

**판정: CONFIRMED**

# 5\. 이벤트 핸들러 주소 테이블

주소 테이블 `$44AC–$44D5`에서 21개 항목을 확인했다.

| 인덱스 | RTS 복귀 주소 | 실제 실행 주소 |
| --- | --- | --- |
| 0 | `$4178` | `$4179` |
| 1 | `$417D` | `$417E` |
| 2 | `$418A` | `$418B` |
| 3 | `$419A` | `$419B` |
| 4 | `$41A5` | `$41A6` |
| 5 | `$41BE` | `$41BF` |
| 6 | `$41E0` | `$41E1` |
| 7 | `$4205` | `$4206` |
| 8 | `$42EB` | `$42EC` |
| 9 | `$4288` | `$4289` |
| 10 | `$4223` | `$4224` |
| 11 | `$425A` | `$425B` |
| 12 | `$4426` | `$4427` |
| 13 | `$42A4` | `$42A5` |
| 14\~20 | `$4426` | `$4427` |

테이블 주소는 RTS가 사용하는 복귀 주소이므로 실제 실행 위치는 1을 더한다.

# 6\. 이벤트 `$0A`, `$16` 공통 핸들러

| 항목 | 이벤트 `$0A` | 이벤트 `$16` |
| --- | --- | --- |
| 발생 경로 | `$CA8C` | `$A6D0` |
| 이벤트 번호 | 10 | 22 |
| `$5252,Y` | `$08` | `$08` |
| 핸들러 인덱스 | 8 | 8 |
| 실제 실행 주소 | `$42EC` | `$42EC` |
| 전달 데이터 | `$06` | `$12` |

두 이벤트는 서로 다른 발생 조건을 갖지만 동일한 핸들러를 사용한다.

핸들러 진입부:

asm

```asm
42EC: STA $CB
42EE: TAY
42EF: ASL A
42F0: TAX
```

전달값은 `$CB`에 저장되고 테이블 기반 작업 데이터 선택에 사용된다.

**판정: CONFIRMED**

# 7\. 공통 이벤트 핸들러 및 작업 슬롯 할당

## 7.1 데이터 테이블 선택

주요 참조 주소:

- `$528E`
- `$538E`
- `$528F`
- `$538F`
- `$52C0`

전달값의 최상위 비트에 따라 데이터 영역을 선택하고 `$D0/$D1` 포인터를 구성한다.

`$52C0,Y`를 검사하여 기존 작업의 중복 여부를 확인한다.

## 7.2 작업 슬롯 구조

| 주소 | 기능 |
| --- | --- |
| `$0CB1–$0CBA` | 10개 슬롯 메타데이터 |
| `$0C25–$0C2E` | 슬롯 식별값 |
| `$0C2F–$0C38` | 슬롯 데이터 |
| `$0C39–$0C42` | 슬롯 데이터 |
| `$0E2D–$0E3E` | 슬롯 연결 및 순서 관리 |
| `$0DC9–$0DD2` | 연결 인덱스 |
| `$0DD3–$0DDC` | 연결 인덱스 |
| `$0E57` 이후 | 4바이트 간격 레코드 |

작업 슬롯은 총 10개이다.

## 7.3 슬롯 할당

주요 함수:

- `$4322`: 빈 슬롯 검색
- `$436E`: 빈 슬롯 초기화
- `$4428`: 슬롯별 상태 배열 초기화

중복 작업은 `$52C0`과 기존 슬롯 식별값으로 검사한다.

**판정: CONFIRMED**

# 8\. 슬롯 연결 및 우선순위 관리

## 8.1 레코드 주소 계산 `$40EA`

주소 계산식:

cpp

```cpp
address = 0x0E57 + 4 * (index - 1);
```

레코드 간격은 4바이트이다.

## 8.2 연결 변경 `$410C`

두 배열을 순차적으로 처리한다.

- `$0DD3,X`
- `$0DC9,X`

각 인덱스에 대응하는 레코드를 검색하고 연결값을 이용하여 기존 연결 관계를 변경한다.

단순 배열 복사가 아니라 연결 레코드의 링크를 변경하는 구조이다.

## 8.3 우선순위 삽입 `$43C0–$43FD`

- `$0E2D`에서 연결된 슬롯 검색
- `$0CB1` 메타데이터 비교
- 기존 슬롯 연결 변경
- 새로운 슬롯 삽입

정렬 삽입 구조는 확인되었다.

다만 메타데이터의 정확한 우선순위 의미와 동점 처리 규칙은 추가 검증이 필요하다.

**판정: CONFIRMED — 연결 목록 및 삽입 구조**

# 9\. 작업 슬롯 초기화 `$4428`

`$4428`은 X로 전달된 슬롯 하나를 초기화한다.

| 초기값 | RAM 주소 |
| --- | --- |
| `$07` | `$0CD9,X` |
| `$10` | `$0D79,X` |
| `$A0` | `$0DA1,X` |
| `$FF` | `$0CC5,X` |
| `$00` | `$0D6F,X` |
| `$00` | `$0CCF,X` |
| `$00` | `$0E2D,X` |
| `$00` | `$0D83,X` |
| `$00` | `$0C57,X` |
| `$00` | `$0C61,X` |
| `$00` | `$0C6B,X` |

그 밖에도 여러 작업 배열을 초기화한다.

# 10\. 작업 슬롯 실행 엔진 `$44D6`

## 10.1 작업 상태 검사

주요 동작:

- 슬롯 연결 상태 검사
- 슬롯 메타데이터 검사
- 이벤트 식별값에 따른 처리 분기
- `$0E42`에 작업 상태 저장
- `$CC/$CD` 데이터 포인터 구성

## 10.2 작업 상태 갱신 `$4506–$454C`

16비트 뺄셈과 Carry 처리를 사용한다.

asm

```asm
4506: LDA $0C57,X
4509: SEC
450A: SBC $0D6F,X
450D: STA $0C57,X

4510: LDA $0C61,X
4513: SBC $0D79,X
4516: STA $0C61,X

4519: BCS $4523
451B: DEC $0C6B,X
451E: BPL $4523
4520: JMP $454D
```

동일한 형태의 연산이 `$0C75/$0C7F/$0C89`에도 적용된다.

계산 구조는 확인되었으나 실제 좌표, 시간 또는 애니메이션 값인지는 미확정이다.

## 10.3 데이터 포인터 처리 `$454D–$4609`

- `$0C2F/$0C39`를 포인터처럼 사용
- 포인터에 2를 더함
- `$CC/$CD`를 통해 데이터 접근
- 데이터의 부호 비트 검사
- `$4B60` 공통 처리 루틴 호출
- 연결된 작업 데이터로 이동

## 10.4 슬롯 정리 `$460A`

작업 종료 또는 비활성화 시 다음 배열을 초기화한다.

- `$0CB1,X`
- `$0CD9,X`
- `$0C93,X`
- `$0DE7,X`
- `$0DF1,X`

이후 `$410C`를 호출하고 `$0E2D` 연결 정보를 갱신한다.

**판정: CONFIRMED**

# 11\. 이벤트 전달값과 상태 계산 `$462B–$4777`

전달값의 하위 4비트로 테이블 인덱스를 구성한다.

`$51A2/$51A3`은 16비트 증가량 테이블이다.

asm

```asm
463B: LDA $51A2,Y
463E: CLC
463F: ADC $0C61,X
4642: STA $0C61,X

4645: LDA $51A3,Y
4648: ADC $0C6B,X
464B: STA $0C6B,X
```

특정 전달값 비트 조건에서는 증가량을 1비트 오른쪽으로 이동시키는 별도 경로도 존재한다.

주요 RAM:

| 주소 | 확인된 역할 |
| --- | --- |
| `$0C93,X` | 작업 상태값 |
| `$0DB5,X` | 작업 상태값 |
| `$0DBF,X` | 작업 상태값 |
| `$0CBB,X` | 전달값 일부 보존 |
| `$0DE7,X` | 슬롯 상태 |
| `$0DF1,X` | 슬롯 상태 |
| `$0D3D,X` | 데이터 처리 카운터 |

실제 게임상 의미는 추가 분석이 필요하다.

# 12\. 가변 길이 데이터 스트림 처리

주요 RAM:

| 주소 | 기능 |
| --- | --- |
| `$0CF7/$0D01` | 데이터 스트림 포인터 |
| `$0D33` | 데이터 진행 상태 |
| `$0D3D` | 처리 카운터 |
| `$0D65` | 보조 카운터 |
| `$0CE3/$0CED` | 추가 데이터 포인터 |
| `$0D0B` | 데이터 블록 처리 상태 |
| `$0D15` | 데이터 소비 간격 카운터 |
| `$0D29` | 특수 데이터 보조 카운터 |

데이터는 고정 길이 배열이 아니라 내부 제어값에 따라 포인터가 이동하는 구조이다.

## 12.1 특수 데이터 `$FF`

`$47B1–$47E9`, `$4879–$48B8`에서 `$FF`를 별도로 처리한다.

확인된 동작:

- 보조 카운터 검사
- 추가 데이터 읽기
- 포인터 이동
- 반복 데이터 처리
- 데이터 블록 경계 확인

`$FF`는 일반 데이터와 구분되는 제어값이다.

정확한 의미는 테이블 전체 추출 후 확정해야 한다.

**판정: CONFIRMED — 특수 데이터 처리 경로**

# 13\. 24비트 누적 계산

`$4807–$483B`에서 24비트 누적 연산을 확인했다.

asm

```asm
4807: LDA #$00
4809: STA $DA

480B: LDA ($CC),Y
480D: BPL $4811
480F: DEC $DA

4811: STA $D9
4813: DEY
4814: LDA ($CC),Y

4816: ASL A
4817: ROL $D9
4819: ROL $DA

481B: ASL A
481C: ROL $D9
481E: ROL $DA

4820: ASL A
4821: ROL $D9
4823: ROL $DA
```

누적 결과:

| 주소 | 기능 |
| --- | --- |
| `$0D47,X` | 하위 바이트 |
| `$0D51,X` | 중간 바이트 |
| `$0D5B,X` | 상위 바이트 |

이후 Carry를 포함한 24비트 덧셈을 수행한다.

**판정: CONFIRMED**

단, 누적값의 실제 게임상 의미는 미확정이다.

# 14\. Signed 8-bit 포화 연산

`$48DB–$48FB`에서 Signed 8-bit 포화 연산을 확인했다.

asm

```asm
48DB: LDA ($CC),Y
48DD: CLC
48DE: ADC $0D1F,X
48E1: BVC $48E9
48E3: LDA #$80
48E5: BCS $48E9
48E7: LDA #$7F
48E9: STA $0D1F,X
```

오버플로 발생 시:

- 양수 방향: `$7F`
- 음수 방향: `$80`

동일한 형태의 연산이 `$51D2,Y` 테이블을 이용하는 처리에도 적용된다.

**판정: CONFIRMED**

# 15\. 결과 계산 및 범위 제한

`$48FC–$491E`에서 다음 처리를 수행한다.

1. 데이터 인덱스 검사
2. 조건에 따른 인덱스 증가
3. 누적값의 3비트 시프트
4. 부호 확장
5. `$0CD9`와 덧셈
6. 결과를 0\~15 범위로 제한
7. `$0DA1`과 OR 연산

**판정: CONFIRMED**

# 16\. 플레이어별 결과 전달 및 슬롯 순회

`$4924–$494E`:

asm

```asm
4924: LDA #$00
4926: PHA
4927: LDA $0E42
492A: AND #$01
492C: TAY
492D: PLA
492E: STA $0E46,Y

4931: CPX #$0A
4933: BCS $4941

4935: LDA $0CCF,X
4938: STA $0E4D,Y

493B: LDA $0CC5,X
493E: STA $0E51,Y

4941: LDA $0E2D,X
4944: BEQ $494E

4946: STX $0E4B
4949: TAX
494A: DEX
494B: JMP $44D6

494E: RTS
```

확인 사항:

- `$0E42 & 1`로 플레이어 인덱스 선택
- 결과를 `$0E46,Y`에 저장
- 슬롯 번호가 10 미만이면 `$0CCF/$0CC5` 데이터 전달
- `$0E2D,X`에서 다음 슬롯 확인
- 다음 슬롯이 존재하면 `$44D6`으로 복귀
- 모든 슬롯 처리가 끝나면 반환

따라서 `$44D6–$494E`는 연결된 작업 슬롯을 순회하는 반복 처리 엔진이다.

**판정: CONFIRMED**

# 17\. 전체 이벤트 및 작업 실행 구조

text

```text
Fixed ROM
    |
    | $E659
    v
Bank1 ROM
    |
    | $4141
    v
Event Queue
    |
    | $400E 소비
    v
Event Dispatcher
    |
    | $4160
    | $5252 / $526F
    | $44AC / $44AD
    v
Event Handler
    |
    | 예: $42EC
    v
Task Slot Allocation
    |
    | $4322 / $436E
    | $4428
    v
Task Link Management
    |
    | $40EA / $410C
    | $43C0-$43FD
    v
Task Execution Engine
    |
    | $44D6-$494E
    v
Player Result Delivery
    |
    v
Next Task / Return
```

이벤트 큐 이후에 별도의 작업 슬롯 관리 및 실행 엔진이 존재한다.

---

# 18\. Video 및 Hardware 메모리 구조

| CPU 주소 | 기능 |
| --- | --- |
| `$1000–$1FFF` | Video RAM |
| `$2000–$20FF` | Palette RAM |
| `$2400–$25FF` | EEPROM |
| `$2800–$280F` | POKEY 1 |
| `$2810–$281F` | POKEY 2 |

중요한 정정:

초기화 코드의 `$CE/$CF` 포인터는 `$2810`을 가리키며, `$2818` 접근은 POKEY 2 영역이다.

따라서 이 포인터를 Video RAM 버퍼로 취급해서는 안 된다.

# 19\. Video RAM 초기화 `$8618`

실제 명령어:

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

확인된 사항:

- 시작 주소: `$1000`
- 종료 범위: `$1FFF`
- 목적지 포인터: `$AB:$AA`
- `$5E`, `$5F` 값을 교대로 기록
- 전체 4KB 초기화

**판정: CONFIRMED**

이 루틴은 Video RAM 초기화 기능이며 게임 진행 중 테트로미노 표시까지 담당하는 함수는 아니다.

# 20\. 공통 Video 출력 명령 실행기 `$8CBC`

실제 명령어:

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

동작 구조:

1. A 레지스터로 명령 번호 전달
2. Y 레지스터로 보조 기록값 전달
3. `$8CEC`에서 데이터 포인터 검색
4. `$A8/$A9`에 데이터 스트림 포인터 구성
5. `$AA/$AB`에 Video RAM 목적지 구성
6. 데이터와 보조 기록값을 교대로 기록
7. `$FF` 종료 마커 확인

## 20.1 포인터 테이블

| 항목 | 값 |
| --- | --- |
| 시작 | `$8CEC` |
| 종료 | `$8D73` |
| 크기 | 136바이트 |
| 항목 수 | 68개 |
| 형식 | Little Endian |

명령 번호 범위는 0\~67이다.

## 20.2 명령 `$36` 검증 사례

text

```text
8D58: 51
8D59: 91
```

포인터는 `$9151`이다.

데이터 시작:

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

해석:

- 목적지: `$111E`
- 출력 문자열: `COIN OPTIONS)`
- 보조 기록값: 호출 당시 Y 값
- 종료 마커: `$FF`

**판정: CONFIRMED**

# 21\. 화면 갱신 상태 엔진 `$8326`

`$8326`에서 `$8CBC`를 반복 호출하는 구조를 확인했다.

주요 동작:

- `$B2`의 비트 상태 검사
- 명령 인덱스 6\~13 처리
- `$B3`의 비트 상태 검사
- 명령 인덱스 14\~21 처리
- 비트 상태에 따라 Y 인자를 `$00` 또는 `$10`으로 설정

이 엔진은 여러 Video 출력 명령을 상태값에 따라 실행한다.

**판정: CONFIRMED**

# 22\. 화면 데이터 생성 엔진 `$8869`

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

확인된 사항:

- 목적지 시작: `$1000`
- 행당 기록량: `$54`바이트
- 행 간격: `$80`
- 데이터 단위: 2바이트
- `$0685`: 첫 번째 출력 데이터
- `$0686`: 두 번째 출력 데이터
- `$88AA`: 데이터 디코딩 및 생성

따라서 `$8869`는 ROM 데이터를 단순 복사하는 함수가 아니라 압축 데이터 스트림을 처리하여 Video RAM을 생성한다.

**판정: CONFIRMED**

단, 실제 테트로미노 게임판 렌더링 함수라고 확정할 수는 없다.

# 23\. 압축 화면 스트림 디코더 `$883B–$88AA`

## 23.1 화면 데이터 선택 `$883B`

주요 동작:

- A 레지스터로 화면 인덱스 전달
- `$0651`에 인덱스 저장
- 인덱스 8은 `$D5C2` 사용
- 나머지는 `$D5B8` 사용
- `$5C/$5D`에 데이터 스트림 포인터 구성

## 23.2 데이터 디코더 `$88AA`

확인된 제어값:

| 제어값 | 기능 |
| --- | --- |
| `$80` | 16비트 절대값 설정 |
| `$81` | 지정 횟수만큼 출력값 증가 |
| `$7F` | 지정 횟수만큼 현재 출력값 유지 |
| 기타 | 부호 확장된 상대값 누적 |

단순 RLE가 아니라 절대값 설정, 반복, 상대값 누적을 결합한 데이터 스트림 형식이다.

## 23.3 Video RAM 출력

`$8869`가 디코더 결과를 `$0685/$0686`을 통해 Video RAM에 기록한다.

**판정: CONFIRMED**

# 24\. 화면 출력 데이터 복사 엔진 `$8952`

`$8952`는 별도의 8행 데이터 출력 경로로 확인되었다.

화면 출력 관련 함수이며 `$8869`와 동일한 데이터 생성 경로로 취급하지 않는다.

세부 데이터의 정확한 시각적 의미와 게임판 셀과의 관계는 추가 확인이 필요하다.

**판정: 출력 경로 CONFIRMED / 데이터 의미 UNKNOWN**

# 25\. Video 동기화 프로토콜 `$8818`

실제 명령어:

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

RAM 변수:

| 주소 | 기능 |
| --- | --- |
| `$06A1` | 화면 데이터 인덱스 |
| `$06A2` | 처리 상태 명령값 |
| `$06A3` | 동기화 상태값 |

실행 순서:

1. 화면 인덱스 저장
2. `$06A2 = 1` 설정
3. `$06A3` 완료 상태 대기
4. `$883B` 실행
5. `$06A2 = 3` 설정
6. `$06A3` 완료 상태 대기
7. 반환

CPU가 Video 작업을 직접 수행하는 것과 별도로 상태 기반 동기화 프로토콜이 존재한다.

**판정: CONFIRMED**

# 26\. Palette 동기화 엔진 `$D810–$D8E8`

## 26.1 상태 변수

`$06A2`와 `$06A3`을 이용하여 Video 및 Palette 작업 상태를 관리한다.

## 26.2 함수 `$D8CA`

중요한 정정:

`$D8CA`는 Video RAM 갱신 함수가 아니다.

Palette ROM 데이터를 `$2000–$20FF`에 복원하는 함수이다.

주요 요소:

- `$07`: Palette 데이터 선택
- `$D8E7`: ROM 데이터 포인터 테이블
- `$5A/$5B`: 데이터 포인터
- 기록 대상: Palette RAM

## 26.3 동기화 구조

상태 처리와 완료 통지를 사용하여 Video 및 Palette 작업을 동기화한다.

독립 C++ 구현에서는 원본의 Busy Wait를 그대로 무한 대기문으로 옮기지 않고 Scheduler 기반 상태 처리로 재현한다.

**판정: CONFIRMED**

# 27\. Fixed ROM 주기 처리 엔진 `$D750–$D8C9`

## 27.1 함수 `$D750`

주기 처리 진입점이다.

asm

```asm
LD750:
    sta $3000
    inc $09
    jsr LD810
    inc $13
    inc $0F
```

실행 관계:

`$D750 → $D810 → $D85D`

Bank1의 Task Engine `$44D6`과는 별도의 실행 구조이다.

## 27.2 함수 `$D85D`

주요 호출 함수:

- `$E0F9`: 상태별 예외 처리
- `$D8CA`: Palette 데이터 복원
- `$E145`: Palette 항목 갱신
- `$E396`: 프레임 조건 처리
- `$E21B`: 상태별 후속 처리

주기 처리 엔진이 Palette 및 여러 상태 갱신 함수를 호출한다.

**판정: CONFIRMED**

단, `$D750`의 시간 기준이 Bank1 게임 Scheduler 및 `$91,X` 낙하 카운터와 동일한지는 미확정이다.

# 28\. Palette 애니메이션 엔진

확인된 함수:

| 함수 | 기능 |
| --- | --- |
| `$E10C` | 8단계 색상 순환 |
| `$E145` | 2개 그룹의 6개 Palette 항목 갱신 |
| `$E428` | 12개 Palette 항목 갱신 |
| `$E585` | 별도 12개 항목 갱신 |
| `$E4EE` | 특수 상태 Palette 처리 |

주요 RAM:

- `$0641/$0642`: 색상 순환 인덱스
- `$0670–$0673`: 6개 항목 그룹 카운터
- `$0674`: 12개 항목 순환 카운터
- `$067B,X`: 별도 애니메이션 카운터

중요한 점은 이 함수들이 게임판을 직접 그리는 함수가 아니라 Palette RAM의 여러 항목을 변경하는 함수라는 것이다.

**판정: CONFIRMED**

실제 색상 애니메이션의 시각적 의미는 추가 확인이 필요하다.

# 29\. 플레이어별 그래픽 출력 엔진 `$89B7`

## 29.1 출력 구조

`$89B7`은 그래픽 인덱스를 받아 Bank ROM의 그래픽 데이터를 읽고 Video RAM에 기록한다.

목적지:

| `$06A4` | Video RAM 주소 |
| --- | --- |
| 0 | `$1322` |
| 1 | `$132A` |

출력 형식:

- 8행
- 행당 8바이트
- 총 64바이트
- 소스 행 간격: 8바이트
- Video RAM 행 간격: `$80`

속성 변환:

cpp

```cpp
attribute = (sourceAttribute & 0x0F) | 0x50;
```

첫 번째 바이트는 그대로 복사한다.

**판정: CONFIRMED**

## 29.2 그래픽 포인터 테이블 `$8A1D`

Little Endian 16비트 포인터 테이블이다.

실제 바이트를 기준으로 재검증한 최초 10개 항목:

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

이전 분석에서 인덱스 5의 `$675D`가 누락된 오류를 수정했다.

전체 테이블의 항목 수와 Bank 매핑은 별도로 검증해야 한다.

**판정: 최초 10개 포인터 CONFIRMED**

## 29.3 Bank 접근 함수 `$D5B8`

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

인터럽트를 일시적으로 비활성화하고 Bank 관련 하드웨어 주소에 접근한다.

확인된 사항:

- Bank 관련 하드웨어 접근: CONFIRMED
- `$8A1D` 포인터 테이블: CONFIRMED
- 실제 선택 Bank: UNKNOWN
- 포인터별 물리 ROM 오프셋: UNKNOWN
- 포인터별 그래픽 내용: UNKNOWN

Bank 하드웨어 접근만으로 포인터가 특정 Bank에 속한다고 단정하지 않는다.

# 30\. 그래픽 선택 알고리즘 `$BE37–$BEE7`

## 30.1 그래픽 선택 함수 `$BE47`

실제 코드:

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

테이블 선택:

| 조건 | 참조 테이블 |
| --- | --- |
| `$06A7 = 0` | `$7DE0` |
| `$06A7 = 1` | `$7ED8` |
| 기타 | `$7D1D` |

선택된 결과는 `$064D`에 저장된다.

`$064D`는 그래픽 인덱스를 전달하는 중간 변수이다.

## 30.2 `$BE37 → $89B7`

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

또 다른 출력 경로:

asm

```asm
LBEE4:
    lda $064D

LBEE7:
    tay
    jsr L89B7
```

실행 구조:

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

**판정: CONFIRMED**

# 31\. 그래픽 애니메이션 엔진 `$BF88`

실제 코드의 주요 부분:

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

이후 그래픽 시퀀스:

asm

```asm
inc $06B9,x
lda $06B9,x
tay
lda LC0A8,y
tay
jsr L89B7
```

주요 RAM:

| 주소 | 기능 |
| --- | --- |
| `$06B5,X` | 애니메이션 활성 조건 |
| `$06BD,X` | 진행 시간 카운터 |
| `$06B9,X` | 애니메이션 프레임 인덱스 |
| `$LC0A8` | 그래픽 인덱스 변환 테이블 |

확인된 처리:

1. 활성 조건 검사
2. 시간 카운터 증가
3. 카운터가 7에 도달하면 초기화
4. 프레임 인덱스 검사
5. 그래픽 인덱스 변환
6. `$89B7` 호출

매 7회 처리마다 그래픽 인덱스가 변경된다.

프레임 인덱스 `$44`에서는 종료 경로로 진입한다.

**판정: CONFIRMED**

# 32\. 그래픽 시퀀스 테이블 `$LC0A8`

Fixed ROM 데이터:

text

```text
00 01 02 03 04 15 14 0B
0B 29 3C 29 3C 29 29 45
3C 3D 3D 3D 3D 29 29 3C
29 3C 29 3C 46 46 46 46
3D 3D 3D 3D 3D 3D 46 46
```

`$06B9,X`를 그래픽 인덱스로 변환하는 테이블이다.

따라서 단순 그래픽 포인터 테이블이 아니라 시간 순서에 따른 그래픽 선택 인덱스 테이블로 해석할 수 있다.

정확한 애니메이션의 시각적 의미는 UNKNOWN이다.

**판정: 테이블 데이터 및 인덱스 변환 CONFIRMED**

# 33\. Task Engine과 Video Engine의 관계

현재 복원된 두 실행 시스템은 다음과 같이 구분된다.

text

```text
                 BANK1 ROM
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
             Player Result Delivery
                     |
                     v
                미확정 연결
                     |
                     v
                 FIXED ROM
                     |
          +----------+----------+
          |                     |
          v                     v
      Video Engine         Palette Engine
          |                     |
          v                     v
      Video RAM             Palette RAM
      $1000-$1FFF           $2000-$20FF
```

현재까지 확인된 사실:

- Bank1 Task Engine은 독립적인 작업 슬롯 실행 구조를 가진다.
- Fixed ROM은 독립적인 Video 출력 및 Palette 처리 구조를 가진다.
- `$89B7`은 Bank 그래픽 데이터를 Video RAM에 출력한다.
- `$8869`는 압축 화면 데이터 스트림을 Video RAM으로 변환한다.
- `$8818`은 Video 갱신 동기화 프로토콜을 사용한다.
- `$D750`은 별도의 주기 처리 경로를 가진다.

그러나 Task Engine의 작업 결과가 실제 게임판 렌더링 함수로 전달되는 직접적인 경로는 아직 증명되지 않았다.

**판정: 각 엔진의 독립 구조 CONFIRMED / 엔진 간 데이터 연결 UNKNOWN**

# 34\. 독립 C++ 구현 설계

원본 실행 구조를 다음 클래스로 분리한다.

cpp

```cpp
class EventQueue {
public:
    bool enqueue(uint8_t event);
    bool dequeue(uint8_t& event);
};

class EventDispatcher {
public:
    void dispatch(uint8_t event);
};

class TaskSlotManager {
public:
    void allocate(uint8_t event);
    void remove(uint8_t slot);
    void updateLinks();
};

class TaskExecutionEngine {
public:
    void update();
    void processStream();
    void calculateAccumulation();
};

class VideoMemoryWriter {
public:
    void clear(uint8_t tile, uint8_t attribute);
    void write(uint16_t address,
               uint8_t tile,
               uint8_t attribute);
};

class VideoCommandEngine {
public:
    void execute(uint8_t command, uint8_t attribute);
};

class VideoStreamDecoder {
public:
    void decode(uint8_t screenIndex);
};

class PaletteEngine {
public:
    void update();
    void updateColorCycle();
    void restorePalette();
};

class PaletteSyncEngine {
public:
    void requestUpdate(uint8_t screenIndex);
    void processPeriodic();
};

class PlayerGraphicEngine {
public:
    void render(uint8_t player,
                uint8_t graphicIndex);
};

class GraphicSequenceEngine {
public:
    void update(uint8_t player);
};
```

구현 원칙:

1. 원본 6502의 8비트 연산과 오버플로 동작 보존
2. 16비트 및 24비트 산술 연산을 명시적으로 구현
3. Signed 8-bit 포화 연산 재현
4. Event Queue의 15개 정상 점유 용량 보존
5. Task Slot 10개 구조 보존
6. 연결 목록 및 우선순위 삽입 구조 보존
7. Video RAM과 Palette RAM 분리
8. ROM 데이터 스트림 디코더 독립 구현
9. Bank 매핑을 검증하기 전에는 물리 ROM 오프셋을 임의 계산하지 않음
10. 게임판 렌더링 경로가 확인되기 전에는 `$8869`나 `$89B7`을 게임판 전용 함수로 단정하지 않음

# 35\. 통합 분석 결과

| 분석 항목 | 판정 |
| --- | --- |
| 이벤트 큐 메모리 구조 | CONFIRMED |
| `$4141` 이벤트 등록 | CONFIRMED |
| `$400E` 이벤트 소비 | CONFIRMED |
| `$E649/$E651/$E659` 연결 | CONFIRMED |
| `$4160` 디스패처 | CONFIRMED |
| `$44AC/$44AD` 핸들러 테이블 | CONFIRMED |
| `$42EC` 공통 핸들러 | PARTIALLY CONFIRMED |
| 10개 작업 슬롯 | CONFIRMED |
| `$40EA` 레코드 주소 계산 | CONFIRMED |
| `$410C` 연결 변경 | CONFIRMED |
| `$43C0–$43FD` 슬롯 삽입 | CONFIRMED |
| `$4428` 슬롯 초기화 | CONFIRMED |
| `$44D6–$494E` 작업 실행 | CONFIRMED |
| 가변 길이 데이터 처리 | CONFIRMED |
| 24비트 누적 연산 | CONFIRMED |
| Signed 8-bit 포화 연산 | CONFIRMED |
| 결과 범위 제한 | CONFIRMED |
| 플레이어별 결과 전달 | CONFIRMED |
| `$8618` Video RAM 초기화 | CONFIRMED |
| `$8CBC` 출력 명령 실행기 | CONFIRMED |
| `$8CEC` 포인터 테이블 | CONFIRMED |
| `$8326` 화면 갱신 루프 | CONFIRMED |
| `$883B` 화면 스트림 선택 | CONFIRMED |
| `$8869` 화면 데이터 생성 | CONFIRMED |
| `$88AA` 압축 데이터 디코더 | CONFIRMED |
| `$8952` 8행 출력 | CONFIRMED |
| `$8818` Video 동기화 | CONFIRMED |
| `$D810` Palette 동기화 | CONFIRMED |
| `$D8CA` Palette 복원 | CONFIRMED |
| `$D750–$D85D` 주기 처리 | CONFIRMED |
| Palette 애니메이션 | CONFIRMED |
| `$89B7` 플레이어별 그래픽 출력 | CONFIRMED |
| `$8A1D` 최초 10개 포인터 | CONFIRMED |
| `$BE47` 그래픽 선택 | CONFIRMED |
| `$BE37 → $89B7` 연결 | CONFIRMED |
| `$BF88` 시간 기반 애니메이션 | CONFIRMED |
| `$LC0A8` 그래픽 인덱스 테이블 | CONFIRMED |
| 전체 그래픽 포인터 테이블 | UNKNOWN |
| 포인터별 실제 Bank | UNKNOWN |
| 그래픽의 시각적 의미 | UNKNOWN |
| 그래픽과 테트로미노 7종의 관계 | UNKNOWN |
| Task Engine → 게임판 렌더링 | UNKNOWN |
| 게임판 RAM → Video RAM 변환 | UNKNOWN |
| `$91,X` 낙하 카운터와 Scheduler 관계 | UNKNOWN |
| 작업 데이터의 실제 게임상 의미 | UNKNOWN |

# 36\. 미확정 사항 및 다음 분석 계획

다음 항목을 우선적으로 조사한다.

## 36.1 Task Engine 후속 분석

1. `$494F–$49DA` 후속 실행 구조
2. `$0DFB/$0E05` 포인터의 실제 의미
3. `$51C2` 테이블 전체 데이터
4. `$0DE7/$0DF1` 카운터 갱신 규칙
5. `$49DA` 이후 공통 처리
6. `$0E46/$0E4D/$0E51` 최종 소비 위치
7. `$4B60` 공통 데이터 처리 함수
8. `$51A2/$51A3`, `$51D2` 테이블 전체 추출

## 36.2 Video 및 Bank ROM 분석

1. `$7DE0`, `$7ED8`, `$7D1D` 테이블 전체 추출
2. `$8A1D` 전체 포인터 테이블 복원
3. Slapstic Bank 상태와 `$6000–$7FFF` 주소 매핑 검증
4. `$89B7` 전체 호출자 및 Y 인덱스 범위 수집
5. 플레이어별 그래픽 데이터의 실제 내용 확인
6. `$06A5`, `$06A7`, `$06B1`, `$06B2` 초기화 및 변경 경로 추적

## 36.3 실제 게임판 렌더링 복원

1. Bank1 플레이어별 게임판 RAM 참조 추적
2. 블록 이동 시 Video RAM 변경 경로 추적
3. 블록 고정 시 Video RAM 변경 경로 추적
4. 라인 삭제 시 화면 갱신 경로 추적
5. 게임판 RAM과 `$0685/$0686`의 연결 확인
6. 메뉴 출력과 실제 게임판 출력을 구분
7. Task Engine 결과와 Video Engine의 데이터 전달 경로 증명

## 36.4 Scheduler 분석

1. `$91,X` 낙하 카운터 참조 위치
2. 카운터 감소 조건
3. `$D750` 주기 처리와 게임 Scheduler 관계
4. 프레임 처리 루틴과 낙하 카운터 연결
5. 레벨별 속도 테이블 적용 시점

# 37\. 최종 결론

PART 11 통합 분석에서는 Atari Tetris 1988의 이벤트 큐, 이벤트 디스패처, Task Slot 관리 및 실행 엔진의 주요 구조를 복원하였다.

또한 Fixed ROM의 Video RAM 출력 명령 실행기, 압축 화면 데이터 디코더, Video 동기화 프로토콜, Palette 복원 및 애니메이션 구조를 확인하였다.

특히 다음 사항이 중요하다.

- Bank1과 Fixed ROM에는 서로 구분되는 실행 엔진이 존재한다.
- Task Engine은 이벤트 큐 이후 10개 작업 슬롯을 관리하고 반복 실행한다.
- 작업 데이터에는 가변 길이 제어 데이터와 24비트 누적 연산이 존재한다.
- Video 출력은 단순한 문자 출력이 아니라 타일 데이터와 속성 데이터를 함께 기록한다.
- `$8869`와 `$89B7`은 서로 다른 Video RAM 출력 경로이다.
- `$89B7`은 Bank ROM 그래픽 데이터를 선택하여 플레이어별 Video RAM 영역에 출력한다.
- Palette 애니메이션은 Video RAM 출력과 구분되는 별도 처리 구조이다.

그러나 아직 Task Engine의 계산 결과가 실제 게임판 렌더링으로 전달되는 경로는 확인되지 않았다.

또한 `$89B7`의 그래픽 데이터가 실제 테트로미노 7종인지도 증명되지 않았다.

따라서 현재 단계에서는 Video 출력 엔진의 복원과 실제 게임판 렌더링의 복원을 구분해야 한다.

**PART 11 통합 판정: 이벤트 시스템, Task Execution Engine, Video 출력 엔진 및 Palette 엔진의 주요 구조 복원 완료. 실제 게임판 데이터와 렌더링 연결은 추가 분석 필요.**

최종 목표는 원본 ROM 없이 Atari Tetris 1988의 실제 게임 규칙, 그래픽 및 내부 동작을 독립적인 C/C++ 클래스로 재현하는 것이다.

분석 근거:

- `fixedrom.asm`
- `fixedrom.txt`
- `bank0rom.asm`
- `bank1rom.asm`
- `bank2rom.asm`
- `bank3rom.asm`
- `136066-1100.c`
- `136066-1101.c`
- 원본 ROM 바이트

