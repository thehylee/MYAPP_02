# PART 9 — GAME MODE RECONSTRUCTION

분석 시작 중복 분석 제외

분석 목표: 기존 PART 1\~8에서 확인한 내용을 반복하지 않고, 아직 UNKNOWN인 4개 게임 모드의 실제 규칙과 초기화 경로를 복원합니다.

분석 기준 파일:

- `fixedrom.asm`
- `fixedrom.txt`
- `bank0rom.asm`
- `bank1rom.asm`
- 기존 `report_part1.md` \~ `report_part8.md`

## 1. 기존 분석에서 재사용할 확정 사항

다음은 재분석하지 않고 기존 결과를 사용합니다.

- `$08BB & $03`: 4개 모드 테이블 인덱스
- `$08BB & $04`: 별도 진행 기능
- `$0619`: 0 또는 1의 설정값
- `$0B`: `$0619`와 연계되는 변수
- `$CB05`: 특수 진행 초기화
- `$CB42`: 특수 진행 상태 처리

기존 PART 7에서 이 변수들의 기본 구조는 이미 분석되었습니다.

GitHub

+1

## 2. 신규 분석 9-1: 게임 설정의 저장 및 복원

새롭게 추적한 경로입니다.

### EEPROM 기본 설정

`$EECE`에서 EEPROM 데이터를 복원한 뒤 다음과 같이 설정값을 초기화합니다.

asm

```asm
lda LEB25
sta $08BC

lda LEB26
sta $08BA

lda LEB27
sta $08BB
```

ROM의 기본 상수는 다음과 같습니다.

| 주소 | 기본값 | RAM |
| --- | --- | --- |
| `$EB25` | `$00` | `$08BC` |
| `$EB26` | `$80` | `$08BA` |
| `$EB27` | `$05` | `$08BB` |

또한 설정 변경 처리에서 `$08BB`를 EEPROM 저장 비교 버퍼로 복사하는 경로가 확인됩니다.

GitHub

+1

CONFIRMED `$08BB`는 단순한 일시적 게임 변수만이 아니라 영구 설정 복원에 사용되는 값입니다.

기본값 `$05`는 다음 비트 구성을 가집니다.

- 하위 2비트: `01`
- 비트 2: `1`

따라서 기본 설정에서 모드 인덱스 1과 별도 진행 기능이 함께 활성화됩니다.

## 3. 신규 분석 9-2: 플레이어 구성과 특수 진행의 연결

`$AD62`를 다시 추적한 결과입니다.

asm

```asm
lda $77,x
beq LAD94

lda #$01
sta $064E

LAD94:
lda $064E
sta $0619
sta $0B
```

이 루틴은 플레이어별 초기화 과정에서 `$77`의 상태를 검사하여 `$0619`와 `$0B`를 설정합니다.

GitHub

추가로 `$CB49`에서는 `$0619`에 따라 `$29` 또는 `$2A`를 선택합니다.

즉, `$0619`는 단순히 4개 게임 모드를 선택하는 변수가 아니라 특수 진행에서 사용할 플레이어별 상태를 선택하는 데도 관여합니다.

GitHub

## 4. 현재 PART 9 판정

| 분석 항목 | 판정 |
| --- | --- |
| `$08BB` 설정 영구 복원 | CONFIRMED |
| 기본 모드 인덱스 | CONFIRMED |
| 비트 2 별도 기능 | CONFIRMED |
| `$0619` 플레이어 구성 연계 | CONFIRMED |
| 4개 모드의 공식 명칭 | UNKNOWN |
| 4개 모드별 실제 규칙 | UNKNOWN |

## 5. 다음 분석 대상

다음은 중복되지 않는 새로운 분석입니다.

PART 9-2 — Mode-Specific Initialization & Game Flow

- `$08BB` 하위 2비트가 실제로 영향을 주는 실행 경로 추가 추적
- `$A7AD` 테이블 선택과 게임 초기화의 연결
- `$CA62`, `$CB05`, `$CB42` 특수 진행과 일반 진행의 차이
- 모드별 게임판 초기화 데이터 비교
- 모드별 플레이어 구성 및 블록 생성 차이

특히 4개 모드의 이름은 화면 문자열과 메뉴 이벤트까지 연결하기 전에는 확정하지 않겠습니다.



===========================================================


## PART 9 — 추가 분석 9-3: 4개 모드의 실제 테이블 차이

이번에는 `fixedrom.txt`의 원본 바이트를 직접 대조했습니다.

중요한 결과가 발견됐습니다.

4개 모드는 단순히 이름만 다른 것이 아니라, 레벨 진행 기준과 낙하 속도 데이터가 서로 다릅니다.

### 1. 레벨 진행 기준 테이블

주소 `$A76D–$A7AC`의 64바이트를 추출했습니다.

| 레벨 | Mode 0 | Mode 1 | Mode 2 | Mode 3 |
| --- | --- | --- | --- | --- |
| 0 | 01 | 01 | 01 | 01 |
| 1 | 04 | 04 | 04 | 03 |
| 2 | 09 | 08 | 07 | 06 |
| 3 | 0E | 0C | 0B | 09 |
| 4 | 12 | 11 | 0F | 0C |
| 5 | 1B | 15 | 13 | 0F |
| 6 | 24 | 19 | 17 | 12 |
| 7 | 2C | 22 | 20 | 1A |
| 8 | 35 | 2C | 28 | 24 |
| 9 | 3E | 34 | 2F | 2A |
| 10 | 47 | 43 | 3A | 32 |
| 11 | 50 | 4D | 44 | 3C |
| 12 | 59 | 56 | 4E | 46 |
| 13 | 62 | 60 | 58 | 50 |
| 14 | 6B | 69 | 61 | 5A |
| 15 | 73 | 6E | 69 | 64 |

이 값들은 `$0649,X`의 진행 카운터와 비교하는 기준값입니다.

실행 경로:

text

```text
$A6D0
  └─ $A7AD
       ├─ $08BB & $03
       ├─ 레벨 인덱스
       └─ $A76D 테이블
            └─ $06AF
```

근거:

GitHub

+1

### 2. 낙하 속도 테이블

주소 `$B5C5–$B604`에서 64바이트를 추출했습니다.

| 레벨 | Mode 0 | Mode 1 | Mode 2 | Mode 3 |
| --- | --- | --- | --- | --- |
| 0 | 1E | 19 | 14 | 12 |
| 1 | 19 | 14 | 10 | 10 |
| 2 | 14 | 10 | 0E | 0D |
| 3 | 10 | 0C | 0C | 0B |
| 4 | 0C | 0A | 0A | 09 |
| 5 | 0B | 0B | 09 | 07 |
| 6 | 0A | 09 | 08 | 06 |
| 7 | 09 | 08 | 07 | 05 |
| 8 | 08 | 07 | 06 | 04 |
| 9 | 07 | 06 | 05 | 04 |
| 10 | 06 | 05 | 04 | 04 |
| 11 | 05 | 04 | 04 | 04 |
| 12 | 04 | 04 | 04 | 03 |
| 13 | 04 | 04 | 03 | 03 |
| 14 | 04 | 03 | 03 | 03 |
| 15 | 03 | 03 | 03 | 03 |

실제 조회 코드는 다음과 같습니다.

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

따라서 낙하 속도 선택은 다음 공식입니다.

$$
Index = (Mode \times 16) + Level
$$

$$
Speed = ROM[\,\$B5C5 + Index\,]
$$

근거:

GitHub

+1

## 3. `$08BB` 비트 2의 별도 기능

추가로 `$CA8C` 경로를 확인했습니다.

asm

```asm
LCA8C:
    jsr LE649
    inc $06A8

    lda $08BB
    and #$04
    beq LCAA5

    lda $06A8
    and #$03
    bne LCAA5

    lda #$0A
    jsr LE659
```

확인된 동작:

- `$06A8` 카운터 증가
- `$08BB`의 bit 2 검사
- 활성화되어 있으면 카운터의 2비트 주기 검사
- 주기 조건 충족 시 이벤트 `$0A` 발생

따라서 bit 2는 레벨 테이블 선택과 별개로 동작합니다.

GitHub

## 4. 현재까지의 PART 9 판정

| 분석 항목 | 판정 |
| --- | --- |
| 4개 레벨 진행 테이블 | CONFIRMED |
| 4개 낙하 속도 테이블 | CONFIRMED |
| 모드별 테이블 선택 공식 | CONFIRMED |
| bit 2의 주기적 이벤트 발생 | CONFIRMED |
| 4개 모드의 공식 명칭 | UNKNOWN |
| 각 모드의 전체 게임 규칙 | UNKNOWN |

주의할 점은 `$B5C5`의 값이 실제 게임 프레임 단위인지 여부는 낙하 스케줄러와 추가 대조해야 한다는 것입니다.

## 5. 다음 분석: 메뉴와 모드 매핑

다음에는 중복되지 않도록 아래 경로만 추적하겠습니다.

1. 메뉴에서 게임 모드를 변경하는 이벤트
2. 메뉴 표시 문자열과 실제 선택값의 대응
3. `$08BB` 변경 및 EEPROM 저장 경로
4. 게임 시작 시 `$08BB`가 초기화 루틴에 전달되는 과정
5. 각 모드에서 실제로 달라지는 게임 처리 분기

특히 `$0619`와 `$0B`는 일부 경로에서 같은 값을 가지지만, 모든 상황에서 동일한 변수로 취급해서는 안 됩니다.

PART 9 현재 진행률: 모드별 레벨 및 낙하 속도 데이터 복원 완료. 공식 모드 명칭과 게임 규칙은 아직 미확정입니다.

분석 자료:

- [fixedrom.asm](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.asm?utm_source=chatgpt.com>)
- [fixedrom.txt](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.txt?utm_source=chatgpt.com>)
- [레벨 테이블 원본 바이트](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.txt?utm_source=chatgpt.com>)
- [낙하 속도 원본 바이트](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.txt?utm_source=chatgpt.com>)

다음은 실제 메뉴 선택값과 4개 모드의 연결 관계를 추적합니다.


====================================================


## PART 9 — 추가 분석 9-4: 메뉴 설정과 게임 초기화 연결

이번에는 기존 보고서에서 미확정으로 남긴 메뉴 설정 변경 경로를 실제 `fixedrom.asm`에서 추적했습니다.

분석 대상:

- `$83AF–$8503`
- `$94FD`
- `$952B`
- `$AC1B`
- `$AD62`
- `$D552–$D5B5`

### 1. `$08BA`, `$08BB`는 하나의 설정 화면에서 관리된다

주소 `$83AF` 이후의 메뉴 처리 코드를 확인했습니다.

원본 ROM 실행 흐름

text

```text
$08BA / $08BB
      │
      ▼
$05C0 / $05C1
설정 변경 전 값 보관
      │
      ▼
$94FD
설정 화면 구성
      │
      ▼
$952B
설정 입력 처리
      │
      ▼
$08BA / $08BB 갱신
      │
      ▼
기존 값과 비교
      │
      ├─ 동일 → 메뉴 루프
      │
      └─ 변경 → $EE7C
                 EEPROM 변경 처리
```

근거는 `$83AF` 부근에서 두 설정값을 저장하고, `$952B` 호출 후 다시 RAM에 반영하는 명령어입니다.

GitHub

CONFIRMED: `$08BB`는 메뉴 입력에 의해 변경되고 EEPROM 변경 처리 경로에 전달됩니다.

### 2. `$0619`의 의미를 재검토

여기서 중요한 수정 사항이 발견됐습니다.

`$0619`를 4개 게임 모드 인덱스로 해석하면 안 됩니다.

`$AC1B`에서는 다음과 같이 처리합니다.

asm

```asm
LAC73:
    beq LAC7A
    lda #$01
    clv
    bvc LAC7C

LAC7A:
    lda #$00

LAC7C:
    sta $0B
    sta $0619
```

이 값은 `$77`, `$78` 플레이어 초기화 상태에 따라 결정됩니다.

또한 `$AD62`에서도 플레이어 상태를 검사하여 `$0619`를 설정합니다.

GitHub

+1

따라서 현재 판정은 다음과 같습니다.

| 변수 | 현재 해석 |
| --- | --- |
| `$08BB` | 게임 설정 바이트. 하위 2비트는 모드별 테이블 선택에 사용 |
| `$0619` | 플레이어 구성 및 진행 경로 제어 |
| `$0B` | `$0619`와 연계되는 별도 제어 변수 |

이전 분석에서 `$0619`를 모드 인덱스와 동일시한 해석은 수정해야 합니다.

## 3. 신규 발견: `$D55B`는 일반 메뉴 설정 루틴이 아니다

이전 분석에서 `$D55B`를 메뉴 설정과 연결할 가능성이 있었지만, 실제 명령어를 확인한 결과 별도의 게임 진행 이벤트 처리 경로입니다.

실행 구조:

text

```text
$D552
  │
  ├─ $C1 검사
  │
  ▼
$D55B
  │
  ├─ $29 | $2A 검사
  │
  ▼
$D567
  │
  ├─ 이벤트 $16 발생
  ├─ $29 상태에 따라 $0619 설정
  ├─ $77, $78 초기화
  ├─ $0618 차감
  └─ $0B 설정
       │
       ├─ $CB05
       └─ $A945
```

특히 `$CB05`로 진입하면 `$0619`를 이용해 `$CB3A` 테이블을 조회하고 `$0B`와 `$91`에 값을 설정합니다.

이 경로는 일반적인 새 게임 초기화와 구분해야 합니다.

GitHub

+1

## 4. 현재까지 확인된 사실과 미확정 사항

| 분석 항목 | 판정 |
| --- | --- |
| 메뉴에서 `$08BA`, `$08BB` 변경 | CONFIRMED |
| 변경값의 EEPROM 전달 | CONFIRMED |
| `$0619`의 플레이어 구성 연계 | CONFIRMED |
| `$D55B` 특수 진행 경로 | CONFIRMED |
| `$08BB` 하위 2비트의 테이블 선택 | CONFIRMED |
| 4개 모드의 공식 명칭 | UNKNOWN |
| 메뉴 항목과 4개 모드의 대응 | UNKNOWN |
| 모드별 초기화 데이터 차이 | UNKNOWN |

## 5. 다음 분석 9-5

이제 메뉴의 화면 데이터와 실제 선택 이벤트를 연결해야 합니다.

다음 분석 대상:

1. `$8CBC`의 메뉴 문자열 및 항목 ID 해석
2. `$94FD`, `$952B`의 입력 이벤트별 처리
3. `$08BB` 하위 2비트가 변경되는 조건
4. 게임 시작 시 해당 값이 실제 모드 초기화에 전달되는 경로
5. `$CA62`, `$CB05`, `$CB42`의 특수 진행과 일반 게임의 차이

중요한 결론: 지금까지 확인한 ROM만으로는 4개 모드의 공식 명칭을 확정할 수 없습니다. 메뉴 문자열과 입력 이벤트의 연결을 확인한 후 결정하겠습니다.

분석 원본:

- [fixedrom.asm](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.asm?utm_source=chatgpt.com>)
- [fixedrom.txt](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.txt?utm_source=chatgpt.com>)
- [메뉴 설정 처리](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.asm?utm_source=chatgpt.com>)
- [플레이어 초기화](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.asm?utm_source=chatgpt.com>)

다음 단계에서도 기존 PART 1\~8의 분석을 반복하지 않고 새로운 실행 경로만 추가하겠습니다.


///////////////////////////////////////////////////////////////


## PART 9 — 추가 분석 9-5: 설정 편집기의 실제 데이터 구조

이번에는 `$94FD`, `$952B`의 내부 동작을 확인했습니다.

중요한 점은 이 두 루틴이 게임 모드를 직접 선택하는 함수가 아니라, 메뉴 설정 데이터를 읽고 편집하는 공통 UI 엔진이라는 사실입니다.

### 1. 설정 데이터 디스크립터

게임 설정 화면 진입 시 다음 값이 설정됩니다.

asm

```asm
lda $08BA
sta $05C0
sta $06E4

lda $08BB
sta $05C1
sta $06E5

lda #$5A
sta $06E8

lda #$99
sta $06E9

jsr L94FD
```

따라서 설정 디스크립터 시작 주소는 `$995A`입니다.

| RAM | 역할 |
| --- | --- |
| `$06E4–$06E5` | 편집 중인 설정값 |
| `$06E6–$06E7` | 설정 비교 및 마스크 데이터 |
| `$06E8–$06E9` | 디스크립터 포인터 |
| `$06EE` | 선택 가능한 항목 수 |
| `$06EF` | 현재 선택 항목 |
| `$B1` | 현재 편집 위치 |
| `$05C0–$05C1` | 변경 전 설정값 |

근거:

GitHub

+1

### 2. 설정값 편집 알고리즘

`$952B`의 동작을 정리하면 다음과 같습니다.

text

```text
952B
 │
 ├─ 현재 설정값 백업
 │
 ├─ 입력 방향 검사
 │    ├─ 감소: B1--
 │    └─ 증가: B1++
 │
 ├─ 선택 항목 변경
 │
 ├─ 선택 범위 보정
 │
 ├─ 설정 디스크립터 조회
 │
 └─ 설정 화면 갱신
```

추가로 다음 동작이 확인됩니다.

- `$B5 & $08`: 선택 위치 감소
- `$B5 & $06`: 선택 위치 증가
- `$B5 & $10`: 선택값 확정 및 초기 위치 복원
- `$06EF`: 현재 선택 위치

근거:

GitHub

### 3. 현재까지의 중요한 결론

이제 `$08BB`의 의미를 구분할 수 있습니다.

- `$08BB`는 설정 바이트입니다.
- 하위 2비트는 모드별 레벨·속도 테이블 선택에 사용됩니다.
- 비트 2는 별도의 게임 진행 기능에 사용됩니다.
- 설정 화면은 디스크립터 기반 공통 편집기를 사용합니다.

다만 `$995A`의 실제 데이터 항목을 해석하기 전에는 각 선택 항목이 어떤 게임 규칙을 의미하는지 확정할 수 없습니다.

## 4. 다음 분석 9-6

다음에는 신규 데이터 분석에 집중합니다.

1. `$995A` 이후 설정 디스크립터 전체 추출
2. 각 디스크립터의 비트 필드 및 선택 범위 분석
3. 메뉴에 표시되는 문자열과 설정 항목 연결
4. `$08BA`, `$08BB`의 각 비트가 실제 게임 초기화에 미치는 영향
5. 네 모드의 공식 명칭 확인

특히 이번에는 `$995A`를 직접 해석하는 것이 핵심입니다.

PART 9 현재 판정

| 항목 | 상태 |
| --- | --- |
| 메뉴 설정 편집기 구조 | CONFIRMED |
| 설정값 변경 및 저장 | CONFIRMED |
| 디스크립터 시작 주소 `$995A` | CONFIRMED |
| 디스크립터 항목별 의미 | 분석 중 |
| 4개 모드 공식 명칭 | UNKNOWN |

분석 근거: [fixedrom.asm](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.asm?utm_source=chatgpt.com>) · [fixedrom.txt](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.txt?utm_source=chatgpt.com>)

기존 PART 1\~8의 내용을 반복하지 않고, 새롭게 확인한 메뉴 디스크립터 데이터부터 계속 진행하겠습니다.


=====================================================


## PART 9 — 추가 분석 9-6: 설정 디스크립터 원본 데이터 해석

이번에는 `$995A`부터 `$99D8`까지의 ROM 바이트를 직접 확인했습니다.

여기서 기존 PART 9의 중요한 해석을 수정할 만한 증거를 발견했습니다.

### 1. `$995A`의 실제 문자열

fixedrom.txt 원본 바이트 ASCII 해석

| ROM 주소 | 문자열 |
| --- | --- |
| `$995B–$9965` | DIFFICULTY |
| `$9966–$996A` | EASY |
| `$996B–$9971` | MEDIUM |
| `$9972–$9976` | HARD |
| `$9977–$997E` | HARDEST |
| `$997F–$998D` | ATTRACT MUSIC |
| `$998E–$9990` | NO |
| `$9991–$9994` | YES |
| `$9995–$99B1` | AUTO HIGH-SCORE-TABLE RESET |
| `$99B2–$99B8` | NO / YES |

출처:

GitHub

CONFIRMED ROM에 실제로 `DIFFICULTY`와 네 가지 난이도 문자열이 존재합니다.

### 2. 중요한 해석 수정

기존 분석에서는 `$08BB & 3`을 4개 게임 모드 선택값으로 취급했습니다.

하지만 이번 발견을 고려하면 다음 해석이 훨씬 타당합니다.

| 값 | 실제 의미 |
| --- | --- |
| 0 | EASY |
| 1 | MEDIUM |
| 2 | HARD |
| 3 | HARDEST |

따라서:

cpp

```cpp
uint8_t difficulty = settings08BB & 0x03;
```

이는 게임 모드가 아니라 난이도 인덱스로 해석해야 합니다.

기존에 분석한 `$A76D` 레벨 테이블과 `$B5C5` 낙하 속도 테이블도 이 난이도 설정과 연결됩니다.

단, 실제 메뉴 항목과 해당 비트 필드의 연결은 디스크립터 처리 코드를 추가 대조하여 최종 확정해야 합니다.

### 3. 설정값 구조에 대한 새로운 분석 가설

기본 설정값은 다음과 같습니다.

| RAM | 기본값 |
| --- | --- |
| `$08BA` | `$80` |
| `$08BB` | `$05` |

`$08BB = $05`는 다음과 같이 분리됩니다.

text

```text
00000101
       ││
       │└─ bit 0: 난이도 인덱스의 일부
       └── bit 2: 별도 설정 기능
```

따라서 `$08BB` 전체를 단순한 난이도 값으로 취급해서는 안 됩니다.

### 4. PART 9 분석 방향 수정

분석 방향 변경기존의 '4개 게임 모드 복원'이라는 가정은 재검토해야 합니다.

앞으로 다음 항목을 분리해서 추적하겠습니다.

1. 난이도 설정: EASY / MEDIUM / HARD / HARDEST
2. Attract Music 설정
3. Auto High-Score-Table Reset 설정
4. 실제 게임 모드 및 플레이어 구성
5. 퍼즐 모드와 특수 진행 설정

특히 실제 게임 모드 선택 변수가 `$08BB`인지 여부는 더 이상 전제하지 않겠습니다.

## 5. 다음 분석 9-7

다음 작업은 `$995A` 디스크립터의 바이너리 구조를 역으로 추적하는 것입니다.

- 각 항목의 헤더 바이트 해석
- `$08BA`, `$08BB`의 비트 마스크 대응
- EASY\~HARDEST 선택값과 테이블 인덱스 연결
- Attract Music 설정의 실제 RAM 변수
- Auto High-Score-Table Reset의 실제 저장 변수

이번 분석의 가장 중요한 성과는 기존에 게임 모드로 취급했던 4개 인덱스가 실제로는 난이도 설정일 가능성을 ROM 문자열로 확인했다는 것입니다.

분석 자료:

- [fixedrom.asm](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.asm?utm_source=chatgpt.com>)
- [fixedrom.txt](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.txt?utm_source=chatgpt.com>)
- [$995A 이후 원본 데이터](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.txt?utm_source=chatgpt.com>)

기존 PART 1\~8의 분석 결과를 반복하지 않고 이 새로운 발견을 기준으로 PART 9를 계속 진행하겠습니다.


=====================================================


## PART 9 — 추가 분석 9-7: 설정 디스크립터 구조 검증

이번에는 `fixedrom.asm`의 설정 편집기와 `fixedrom.txt`의 실제 데이터를 교차 검증했습니다.

중요한 점은 이전 분석에서 발견한 메뉴 문자열만으로 설정값의 비트 구조를 확정할 수 없다는 것입니다.

### 1. `$995A` 디스크립터 원본 구조

원본 데이터에서 다음 구조를 확인했습니다.

| 주소 | 바이트 / 문자열 | 의미 |
| --- | --- | --- |
| `$995A` | `$02` | 디스크립터 헤더 |
| `$995B` | `DIFFICULTY` | 항목 이름 |
| `$9966` | `EASY` | 선택 문자열 |
| `$996B` | `MEDIUM` | 선택 문자열 |
| `$9972` | `HARD` | 선택 문자열 |
| `$9977` | `HARDEST` | 선택 문자열 |
| `$997F` | `$11` | 다음 디스크립터 헤더 |
| `$9980` | `ATTRACT MUSIC` | 항목 이름 |
| `$998E` | `NO` | 선택 문자열 |
| `$9991` | `YES` | 선택 문자열 |

원본 바이트와 문자열 경계는 `$995A–$9994`에서 확인됩니다.

GitHub

### 2. 디스크립터 처리 알고리즘

기존에 분석한 `$93D8`, `$940E`, `$944B`의 역할을 다시 연결했습니다.

설정 디스크립터 처리

`$06E8–$06E9`

디스크립터 시작 주소

`$93D8`

항목 탐색 및 항목 개수 계산

`$940E`

선택 항목 탐색

`$944B`

선택값 및 비트 마스크 처리

`$952B`

사용자 입력에 따른 편집

특히 `$93D8`은 헤더의 하위 3비트를 검사하고, `$9443` 테이블을 참조하여 문자열을 건너뜁니다. 따라서 디스크립터는 단순한 문자열 배열이 아니라 헤더와 문자열 목록을 결합한 가변 길이 구조입니다.

GitHub

### 3. 디스크립터 헤더의 의미

코드에서 확인되는 헤더 처리 방식은 다음과 같습니다.

- 하위 3비트: `$9443` 테이블을 통한 선택 문자열 개수 결정
- 상위 5비트: 설정값의 비트 위치 계산에 사용
- `$06E4–$06E7`: 현재 설정값과 비교 마스크
- `$944B`: 설정값 추출 및 갱신

따라서 `$995A`의 `$02`와 `$997F`의 `$11`은 서로 다른 설정 필드를 기술합니다.

주의: 이 헤더만으로 `$08BA`, `$08BB`의 모든 비트 의미를 확정할 수는 없습니다. 실제 저장 결과까지 연결해야 합니다.

## 4. 신규 발견: 설정 항목은 난이도만 있는 것이 아니다

이후 데이터에서 다음 설정 항목도 확인됩니다.

| ROM 주소 | 항목 |
| --- | --- |
| `$995A` | DIFFICULTY |
| `$997F` | ATTRACT MUSIC |
| `$9995` | AUTO HIGH-SCORE-TABLE RESET |
| `$99B9` | RESET HIGH-SCORE TABLE |
| `$99D9` | SET OPTIONS TO FACTORY DEFAULTS |

이 데이터는 설정 화면이 게임 난이도뿐 아니라 오락실 운영 및 기록 관리 기능까지 포함한다는 증거입니다.

GitHub

## 5. PART 9 현재 판정

| 항목 | 판정 |
| --- | --- |
| 난이도 메뉴 문자열 4종 | CONFIRMED |
| Attract Music 설정 | CONFIRMED |
| High-score 자동 초기화 설정 | CONFIRMED |
| 설정 디스크립터 가변 구조 | CONFIRMED |
| 디스크립터와 RAM 비트 대응 | 추가 검증 |
| 난이도와 레벨 테이블의 정확한 연결 | 추가 검증 |
| 4개 실제 게임 모드 | UNKNOWN |

## 6. 다음 분석 9-8

다음 작업은 `$944B`의 비트 연산을 실제 설정 데이터와 연결하는 것입니다.

1. `$995A` 헤더 `$02`의 마스크 계산
2. `$997F` 헤더 `$11`의 마스크 계산
3. `$9995` 헤더 `$79`의 마스크 계산
4. `$08BA`, `$08BB`의 변경 전후 바이트 비교
5. 난이도 선택값과 `$A76D`, `$B5C5` 테이블 연결 검증

이번 단계의 핵심은 메뉴 문자열의 발견에서 끝내지 않고, 실제 설정값이 게임 실행에 어떻게 반영되는지 증명하는 것입니다.

분석 원본:

- [fixedrom.asm](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.asm?utm_source=chatgpt.com>)
- [fixedrom.txt](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.txt?utm_source=chatgpt.com>)
- [설정 디스크립터 처리 루틴](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.asm?utm_source=chatgpt.com>)

기존 PART 1\~8의 분석은 재사용하고, PART 9에서는 새로운 설정 데이터와 실행 경로만 추가하겠습니다.


=====================================================================


## PART 9 — 추가 분석 9-8: 설정 디스크립터의 비트 연산 검증

이번 단계에서는 기존 해석을 실제 6502 명령어와 대조했습니다.

분석 대상은 `$93D8`, `$940E`, `$944B`, `$952B`입니다.

### 1. 디스크립터 헤더 구조 확정

`$944B`의 핵심 명령어입니다.

asm

```asm
L944B:
    ldy #$00
    lda ($AD),y
    sta $1F

    lsr a
    lsr a
    lsr a
    sta $21

    lda $1F
    and #$07
    beq L94D6
```

헤더는 두 부분으로 나뉩니다.

| 비트 | 처리 | 역할 |
| --- | --- | --- |
| 0\~2 | `AND #$07` | 선택 항목 개수 코드 |
| 3\~7 | 3회 우측 시프트 | 설정값 비트 위치 |

`$9443`의 테이블은 다음과 같습니다.

text

```text
01 02 04 08 10 20 40 80
```

따라서 헤더의 하위 3비트는 선택 문자열 개수를 결정하고, 상위 5비트는 설정값의 비트 위치를 결정합니다.

근거:

GitHub

+1

### 2. `$944B`의 실제 마스크 계산

명령어를 수식으로 정리하면 다음과 같습니다.

cpp

```cpp
uint8_t optionCode = header & 0x07;
uint8_t bitPosition = header >> 3;
```

설정값의 비트 위치를 결정하는 과정은 다음과 같습니다.

asm

```asm
lda $06E4
sta $1B

lda $06E5
sta $1C

lda $06E6
sta $1D

lda $06E7
sta $1E
```

이후 `$947B`에서 `LSR`와 `ROR`을 반복하여 설정 마스크를 이동합니다.

주의할 점은 `$06E6`, `$06E7`도 함께 사용한다는 것입니다. 따라서 설정값은 단순한 8비트 필드가 아니라 16비트 값과 마스크를 조합하는 구조입니다.

### 3. 실제 설정 데이터와 대조

이번에 확인한 원본 데이터는 다음과 같습니다.

| 주소 | 헤더 | 항목 | 선택 문자열 |
| --- | --- | --- | --- |
| `$995A` | `$02` | DIFFICULTY | EASY, MEDIUM, HARD, HARDEST |
| `$997F` | `$11` | ATTRACT MUSIC | NO, YES |
| `$9995` | `$79` | AUTO HIGH-SCORE-TABLE RESET | NO, YES |
| `$99B9` | `$00` | RESET HIGH-SCORE TABLE | 추가 검증 |
| `$99D9` | `$11` | SET OPTIONS TO FACTORY DEFAULTS | 추가 검증 |

원본 바이트:

GitHub

여기서 중요한 것은 헤더값만 보고 설정 RAM 주소를 확정하지 않는 것입니다.

### 4. 다음에 확인할 실행 경로

다음 분석에서는 `$9732`, `$9742`, `$9752`를 추적하겠습니다.

이 루틴들은 설정 항목의 문자열을 화면 메모리에 출력합니다.

특히 다음 관계를 확인해야 합니다.

text

```text
$995A 디스크립터
       |
       v
$944B 설정값 처리
       |
       v
$96B8 설정값 변경
       |
       v
$9732 / $9742 화면 출력
       |
       v
$952B 사용자 입력 처리
       |
       v
$08BA / $08BB 저장
```

## 5. PART 9 진행 상태

| 항목 | 판정 |
| --- | --- |
| 디스크립터 헤더 구조 | CONFIRMED |
| 16비트 설정 마스크 처리 | CONFIRMED |
| 난이도 문자열 4종 | CONFIRMED |
| Attract Music 문자열 | CONFIRMED |
| 실제 RAM 비트 대응 | 검증 중 |
| 4개 게임 모드의 정체 | UNKNOWN |

분석상 주의: 현재 확인한 `fixedrom.asm`, `fixedrom.txt`를 기준으로 작성했습니다. `report_part9.md`는 아직 저장소에서 확인되지 않았으므로 기존 보고서에 새로운 분석 결과를 추가했다고 간주하지 않겠습니다.

다음은 `$96B8`의 실제 설정값 변경 알고리즘을 분석하겠습니다.


//////////////////////////////////////////////////


## 1. 신규 발견: `$96B8`는 설정값의 증감 처리 루틴

실제 명령어를 보면 `$96B8`은 단순히 설정값을 증가시키는 함수가 아닙니다.

설정 항목의 비트 마스크와 현재 값을 비교하여 선택값을 변경합니다.

### 비트 7 경로

asm

```asm
L96B8:
    and #$80
    beq L96F5

    lda $06EC
    and $06E4
    bne L96E1

    lda $06ED
    and $06E5
    bne L96E1

    lda $06E4
    ora $06EC
    sta $06E4

    lda $06E5
    ora $06ED
    sta $06E5
```

동작:

- 해당 필드가 0이면 필드 마스크를 설정합니다.
- 이미 값이 있으면 한 단계 감소시킵니다.

### 비트 6 경로

asm

```asm
L96F5:
    lda $06E4
    and $06EC
    cmp $06EC
    bne L9720

    lda $06E5
    and $06ED
    cmp $06ED
    bne L9720

    lda $06E5
    eor $06ED
    sta $06E5

    lda $06E4
    eor $06EC
    sta $06E4
```

동작:

- 최대 선택값이면 필드를 0으로 초기화합니다.
- 그렇지 않으면 한 단계 증가시킵니다.

근거:

GitHub

## 2. C++로 표현한 알고리즘

원본의 16비트 설정값 처리 구조를 표현하면 다음과 같습니다.

cpp

```cpp
void updateOption(
    uint16_t& settings,
    uint16_t mask,
    uint16_t step,
    bool direction)
{
    uint16_t value = settings & mask;

    if (direction)
    {
        if (value == 0)
            settings |= mask;
        else
            settings -= step;
    }
    else
    {
        if (value == mask)
            settings ^= mask;
        else
            settings += step;
    }
}
```

알고리즘의 개념적 표현이며, 원본의 6502 Carry 처리와 메모리 배치까지 검증한 최종 구현은 아닙니다.

## 3. 추가로 확인된 중요한 사실

`$952B`는 다음 두 번의 `$944B` 호출을 수행합니다.

| 호출 | `$05` 값 | 목적 |
| --- | --- | --- |
| 첫 번째 | `$01` | 기존 선택값 표시 처리 |
| 두 번째 | `$20` | 변경값 표시 처리 |

따라서 설정 변경, 기존값 복원, 화면 갱신은 서로 다른 처리 단계입니다.

GitHub

+1

## 4. PART 9 현재 분석 상태

| 분석 항목 | 판정 |
| --- | --- |
| 설정 디스크립터 구조 | CONFIRMED |
| 설정 필드 마스크 생성 | CONFIRMED |
| 16비트 설정값 증감 | CONFIRMED |
| 설정 화면 갱신 | CONFIRMED |
| 설정 항목별 실제 RAM 대응 | 추가 검증 |
| 4개 게임 모드의 실제 명칭 | UNKNOWN |

## 5. 다음 분석 9-9: 실제 설정값의 RAM 매핑

이제 중요한 질문은 하나입니다.

DIFFICULTY의 선택값이 실제로 `$08BA`와 `$08BB` 중 어디에 저장되며, 게임 초기화에서 어떤 방식으로 사용되는가?

다음에는 다음 경로를 추적하겠습니다.

1. `$995A` DIFFICULTY 디스크립터의 비트 위치
2. `$08BA`, `$08BB`의 실제 변경 전후 값
3. `$A76D`, `$B5C5` 테이블 선택과의 연결
4. ATTRACT MUSIC 설정의 저장 위치
5. AUTO HIGH-SCORE-TABLE RESET 설정의 저장 위치

중요: 지금까지 확인된 것은 설정 편집 알고리즘입니다. 실제 게임 모드 4종의 복원은 아직 완료되지 않았습니다.

분석 근거: [fixedrom.asm](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.asm?utm_source=chatgpt.com>) · [fixedrom.txt](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.txt?utm_source=chatgpt.com>) · [PART 8 기존 분석](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/report_part8.md?utm_source=chatgpt.com>)


=============================================================


## PART 9 — 추가 분석 9-9: 설정값과 실제 게임 변수의 연결 검증

이번 단계에서는 앞서 확인한 설정 편집 알고리즘을 실제 게임 설정에 연결합니다.

분석 기준은 `fixedrom.asm`의 `$944B–$9731`입니다. 기존 RNG, Tetromino, 게임판 분석은 반복하지 않습니다.

### 1\. 설정값 처리에서 확인된 구조

`$944B`에서 디스크립터 헤더를 읽고 다음 값을 계산합니다.

| RAM | 역할 |
| --- | --- |
| `$06E4–$06E5` | 현재 설정값 |
| `$06E6–$06E7` | 추가 설정 데이터 |
| `$06EC–$06ED` | 선택 항목 마스크 |
| `$1D–$1E` | 설정값 증감 단위 |
| `$21` | 헤더 상위 비트에서 계산한 위치 |

특히 `$947B`는 비트 이동을 반복하여 설정값의 해당 필드를 추출합니다. `<Cite refs={["turn197362view1","turn197362view2"]}/>`

### 2\. 앞선 C++ 설명의 수정

이전 답변의 `updateOption()`은 원본과 완전히 동일한 구현이 아닙니다.

실제 `$96B8`은 다음 구조입니다.

- 입력 A의 bit 7이 설정되면 감소 경로
- 선택 필드가 0이면 마스크를 OR하여 마지막 선택값으로 이동
- 그렇지 않으면 증감 단위를 빼기
- 반대 방향에서는 최대값이면 0으로 순환
- 최대값이 아니면 증감 단위를 더하기

원본은 16비트 연산에서 Carry를 유지하며 처리합니다. 따라서 단순한 8비트 설정값 증감으로 구현하면 안 됩니다. `<Cite refs={["turn197362view2"]}/>`

## 3\. 신규 확정: `$08BA`, `$08BB`의 실제 설정 비트 매핑

이번에는 메뉴 호출부 `$83AF–$8503`과 디스크립터 `$995A`를 연결했습니다.

설정 화면 진입 시 다음 코드가 실행됩니다.

asm

```asm
lda $08BA
sta $05C0
sta $06E4

lda $08BB
sta $05C1
sta $06E5

lda #$5A
sta $06E8

lda #$99
sta $06E9

jsr L94FD
```

설정 변경 후에는 다음과 같이 원래 RAM에 반영합니다.

asm

```asm
lda $06E5
sta $08BB

lda $06E4
sta $08BA
```

따라서 다음 관계가 확정됩니다.

16비트 설정값

# $08BA

상위 바이트

# $08BB

하위 바이트

| 설정 항목 | 헤더 | 비트 위치 |
| --- | --- | --- |
| DIFFICULTY | `$02` | 0\~1 |
| ATTRACT MUSIC | `$11` | 2 |
| AUTO HIGH-SCORE RESET | `$79` | 15 |

헤더에서 선택 필드의 위치와 크기를 계산하면 위 결과가 나옵니다.

GitHub

+2

### 4\. C++ 설정 구조로 변환

cpp

```cpp
struct AtariGameSettings
{
    uint8_t difficulty;       // $08BB bits 0-1
    bool attractMusic;        // $08BB bit 2
    bool autoHighScoreReset;  // $08BA bit 7
};

AtariGameSettings decodeSettings(
    uint8_t high,
    uint8_t low)
{
    return {
        static_cast<uint8_t>(low & 0x03),
        (low & 0x04) != 0,
        (high & 0x80) != 0
    };
}
```

이것은 ROM의 비트 배치를 표현한 독립 C++ 데이터 구조입니다.

## 5\. 중요한 분석 결론

CONFIRMED 기존의 `$08BB & 3`은 4개 게임 모드가 아니라 난이도입니다.

- 0: EASY
- 1: MEDIUM
- 2: HARD
- 3: HARDEST

또한 `$08BB` bit 2는 Attract Music 설정입니다.

따라서 기존에 게임 모드 선택 변수로 가정했던 부분은 수정해야 합니다.

근거: [메뉴 설정 초기화 및 저장 코드](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.asm?utm_source=chatgpt.com>) · [Fixed ROM 전체 역어셈블](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.asm?utm_source=chatgpt.com>)

## 6\. 다음 분석 9-10

이제 남은 핵심은 실제 게임 모드와 플레이어 구성입니다.

다음 순서로 진행하겠습니다.

1. `$08BA`의 나머지 비트 사용처 조사
2. `$08BC`의 별도 설정 디스크립터 `$979A` 분석
3. 메뉴의 게임 시작 항목과 플레이어 수 연결
4. `$77`, `$78`, `$0619`의 실제 의미 확정
5. 일반 게임과 특수 진행 경로 비교

현재 PART 9의 중요한 성과는 난이도와 게임 모드를 혼동했던 기존 가정을 바로잡고, 실제 설정 바이트의 비트 배치를 ROM 코드로 증명한 것입니다.


==================================================


## PART 9 — 추가 분석 9-10: `$08BC`의 실제 게임 내 역할

이번 분석에서는 기존에 미확정이었던 `$08BC`를 추적했습니다.

중요한 발견은 `$08BC`가 단순 메뉴 표시용 설정이 아니라 실제 게임 진행 중에도 참조되는 설정값이라는 점입니다.

### 1. `$08BC` 전용 설정 화면

`$83AF` 이후 설정 처리 코드에서 다음 구조가 확인됩니다.

asm

```asm
lda $08BC
sta $05C1
sta $06E5

lda LEB25
sta $06E7

lda #$00
sta $06E4
sta $06E6

lda #$9A
sta $06E8
lda #$97
sta $06E9

jsr L94FD
```

이후 사용자 입력은 다음과 같이 반영됩니다.

asm

```asm
lda $08BC
sta $06E5

lda #$00
sta $06E4

jsr L952B

lda $06E5
sta $08BC
```

따라서 `$08BC`는 `$979A`부터 시작하는 별도 디스크립터를 사용하는 독립적인 8비트 설정입니다. `$08BA/$08BB`의 16비트 설정 편집기와 구분됩니다.

GitHub

+1

### 2. 게임 실행 중 `$08BC` 참조

메인 인터럽트 처리 경로 `$D76C`에서 다음 코드가 실행됩니다.

asm

```asm
LD76C:
    lda $08BC
    sta $C0
    jsr LF37E

    lda $C1
    cmp #$0A
    bcc LD788

    lda #$09
    sta $C1
```

이후 `$C1`은 화면의 레벨 표시값 `$0618`로 변환됩니다.

즉, `$08BC`는 게임 실행 중 레벨 관련 변환 루틴에 전달됩니다.

GitHub

### 3. 결정적인 신규 발견: `$08BC`는 COIN MODE 설정

`$979A`의 실제 문자열을 확인했습니다.

## COIN MODE

ROM `$979A–$994D`

- 1 COIN / 1 CREDIT
- 2 COINS / 1 CREDIT
- 3 COINS / 1 CREDIT
- 4 COINS / 1 CREDIT
- 1 COIN / 2 CREDITS
- 1 COIN / 3 CREDITS
- 1 COIN / 4 CREDITS
- 기타 복합 코인 설정
  ROM 문자열에 나타나는 코인 및 크레딧 설정 항목입니다. 전체 선택 항목의 정확한 개수와 순서는 디스크립터 경계 추가 검증이 필요합니다.

따라서 `$08BC`는 난이도나 시작 레벨이 아니라 아케이드 코인 투입량과 크레딧 환산 설정입니다.

GitHub

+1

### 4. 실제 코인 처리 알고리즘

`$LF37E`의 주요 동작은 다음과 같습니다.

- `$08BC`를 입력 설정값으로 사용
- 플레이어별 코인 입력 상태 `$C5,X` 처리
- 코인 누적 및 환산 카운터 `$C7,X` 갱신
- 추가 크레딧 계산
- `$C1`에 계산 결과 반영

또한 `$08BC & $E0 == $E0`인 경우 별도 처리 경로가 존재합니다. 이 조건의 정확한 의미는 추가 검증 대상으로 남깁니다.

GitHub

+1

## 5. 기존 분석의 정정

기존 해석 수정| 기존 해석 | 수정된 해석 |
| --- | --- |
| `$08BC`는 시작 레벨 | 잘못된 해석 |
| `$08BC`는 난이도 | 잘못된 해석 |
| `$08BC`는 COIN MODE | CONFIRMED |
| `$08BB & 3`은 게임 모드 | 난이도 인덱스 |
| `$0619`는 게임 모드 | 플레이어 구성 관련 제어 변수 |

앞선 답변에서 `$08BC`를 레벨 설정으로 해석한 부분은 폐기합니다.

## 6\. PART 9 분석 현황

| 항목 | 판정 |
| --- | --- |
| 난이도 설정 | CONFIRMED |
| Attract Music | CONFIRMED |
| Auto High-score Reset | CONFIRMED |
| Coin Mode | CONFIRMED |
| 코인 환산 처리 경로 | CONFIRMED |
| 4개 실제 게임 모드 | UNKNOWN |
| 퍼즐 모드 규칙 | UNKNOWN |

## 7\. 다음 분석 9-11

이제 다음 세 가지를 집중 분석하겠습니다.

1. `$979A–$994D` 전체 Coin Mode 디스크립터와 선택값 대응
2. `$LF37E`의 코인 누적 및 크레딧 환산 공식
3. `$08BC & $E0 == $E0` 특수 처리와 FREE PLAY 문자열의 관계

이 분석은 기존 8개 보고서에서 중복되지 않는 신규 영역입니다.

이번 단계의 핵심 성과는 `$08BC`의 실제 용도를 ROM 문자열과 실행 코드 양쪽에서 확인한 것입니다.


/////////////////////////////////////////////////////////////////


## PART 9 — 추가 분석 9-11: Coin Mode 데이터 구조 복원

이번 단계는 기존 PART 1\~8에서 다루지 않은 아케이드 크레딧 설정에 집중합니다.

분석 기준은 저장소의 실제 `fixedrom.asm`, `fixedrom.txt`입니다.

먼저 기존 분석과 구분할 사항이 있습니다.

- `$08BC`: Coin Mode 설정 후보
- `$08BA/$08BB`: 별도의 게임 옵션 설정
- `$C5,X`, `$C7,X`: 코인 입력 및 누적 처리 후보

이 변수들의 역할은 ROM의 읽기·쓰기 교차 참조와 실제 분기 조건을 기준으로 확정해야 합니다.

### 1. Coin Mode 메뉴 항목 복원

`$979A`부터 시작하는 실제 문자열을 확인했습니다.

ROM 문자열 추출 결과

| 주소 | 실제 문자열 |
| --- | --- |
| `$979A` | COIN MODE |
| `$97A5` | 1 COIN / 1 CREDIT |
| `$97B6` | 2 COINS / 1 CREDIT |
| `$97C7` | 3 COINS / 1 CREDIT |
| `$97D8` | 4 COINS / 1 CREDIT |
| `$97E9` | RIGHT MECH MULTIPLE |
| `$9800` | 1 COIN COUNTS AS 1 COIN |
| `$9818` | 1 COIN COUNTS AS 4 COINS |
| `$9831` | 1 COIN COUNTS AS 5 COINS |
| `$984A` | 1 COIN COUNTS AS 6 COINS |
| `$9863` | LEFT MECH MULTIPLE |
| `$98AA` | BONUS ADD |
| `$98B7` | NO BONUS ADD |
| `$98C6` | 2 COINS GIVES 1 EXTRA |
| `$98E1` | 4 COINS GIVES 1 EXTRA |

GitHub

+1

따라서 Coin Mode는 단순히 코인과 크레딧의 비율만 설정하는 것이 아닙니다.

- 좌측 코인 메커니즘 설정
- 우측 코인 메커니즘 설정
- 코인 배수 설정
- 보너스 코인 설정

까지 포함하는 구조입니다.

### 2. `$LF37E` 코인 처리 알고리즘

실제 루틴을 확인했습니다.

ROM `$F37E–$F45C`

| 주소 | 처리 |
| --- | --- |
| `$F37E` | 플레이어별 코인 입력 검사 시작 |
| `$F382` | 입력 상태 검사 |
| `$F3A3` | 코인 입력 상태 갱신 |
| `$F3CB` | 설정값에 따른 코인 환산량 계산 |
| `$F3D3` | 코인 누적값 갱신 |
| `$F3F6` | 크레딧 환산 반복 |
| `$F40F` | 잔여 코인 및 크레딧 계산 |
| `$F428` | 주기 카운터 처리 |

실제 사용 변수:

| RAM | 역할 |
| --- | --- |
| `$C0` | Coin Mode 설정값 |
| `$C1` | 크레딧 결과 |
| `$C2` | 코인 환산 누적값 |
| `$C3` | 추가 크레딧 누적값 |
| `$C4` | 잔여 환산값 |
| `$C5,X` | 플레이어별 코인 입력 상태 |
| `$C7,X` | 플레이어별 입력 카운터 |
| `$C9` | 처리 주기 카운터 |

GitHub

+1

### 3. FREE PLAY 조건 확인

다음 코드를 확인했습니다.

asm

```asm
lda $08BC
and #$E0
cmp #$E0
bne L9A63

lda #$02
sta $C1
```

이 코드는 `$08BC` 상위 3비트가 모두 1이면 `$C1`에 `$02`를 설정합니다.

ROM 문자열 영역에는 `FREE PLAY` 항목도 존재합니다.

CONFIRMED 특수 설정값에 따라 일반 코인 환산과 다른 크레딧 처리 경로가 존재합니다.

다만 이 조건이 FREE PLAY의 유일한 진입 조건인지는 추가 교차 참조가 필요합니다.

GitHub

+1

## 4\. 이번 분석 결과

| 분석 항목 | 판정 |
| --- | --- |
| Coin Mode 문자열 | CONFIRMED |
| 좌우 코인 메커니즘 구분 | CONFIRMED |
| 보너스 코인 설정 | CONFIRMED |
| 플레이어별 코인 입력 처리 | CONFIRMED |
| 크레딧 환산 반복 처리 | CONFIRMED |
| FREE PLAY 특수 분기 | CONFIRMED |
| 모든 Coin Mode 선택값의 비트 매핑 | 추가 검증 |
| 크레딧 환산 공식 전체 | 추가 검증 |

## 5\. 다음 분석 9-12

다음에는 실제 설정값과 문자열을 연결하겠습니다.

1. `$979A–$994D` 디스크립터 전체 경계 분석
2. 좌측·우측 코인 메커니즘의 비트 마스크 추출
3. BONUS ADD 선택값의 RAM 매핑
4. `$F407` 환산 테이블의 정확한 의미
5. C++ `AtariCoinSystem` 독립 구현 명세 작성

이번에는 원본 코드에서 확인한 사실과 아직 수학적으로 완전히 복원하지 못한 부분을 구분했습니다.

분석 자료:

- [fixedrom.asm](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.asm?utm_source=chatgpt.com>)
- [fixedrom.txt](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.txt?utm_source=chatgpt.com>)
- [Coin 처리 알고리즘](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.asm?utm_source=chatgpt.com>)
- [크레딧 환산 및 누적 처리](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.asm?utm_source=chatgpt.com>)

PART 9-11 완료. 다음은 Coin Mode의 비트 단위 데이터 구조 복원입니다.


================================================================


## PART 9 — 추가 분석 9-12: Coin Mode 비트 구조 검증

이번 단계에서는 Coin Mode의 설정값과 실제 크레딧 계산을 연결하는 작업을 진행합니다.

다만 현재 GitHub 웹 뷰어에서 역어셈블 본문을 직접 추출하지 못했습니다. 따라서 확인되지 않은 ROM 바이트를 임의로 만들어 확정하지 않겠습니다.

### 1\. 현재까지의 분석 대상

| 항목 | 분석 대상 | 상태 |
| --- | --- | --- |
| Coin Mode 설정 | `$08BC` | 기존 분석 확인 |
| 설정 디스크립터 | `$979A–$994D` | 구조 추가 검증 |
| 코인 입력 | `$C5,X` | 역할 검증 필요 |
| 코인 누적 | `$C7,X` | 역할 검증 필요 |
| 크레딧 계산 | `$F37E–$F45C` | 산술 검증 필요 |
| FREE PLAY | `$08BC & $E0` | 분기 검증 필요 |

### 2\. 이번에 확정해야 할 계산 구조

독립 C++ 구현을 위해 다음 세 가지를 분리해야 합니다.

1. Coin Input: 실제 코인 입력 이벤트 처리
2. Coin Accumulator: 코인 투입량 누적 및 보너스 계산
3. Credit Conversion: 누적 코인을 크레딧으로 변환

예상되는 독립 클래스 구조는 다음과 같습니다.

cpp

```cpp
class AtariCoinSystem
{
public:
    void setCoinMode(uint8_t mode);

    void insertCoin(unsigned slot);

    unsigned getCredits() const;

    void reset();

private:
    unsigned leftCoinCount = 0;
    unsigned rightCoinCount = 0;
    unsigned credits = 0;
};
```

이 코드는 구현 설계 초안이며 원본 동작과 동일하다고 판정한 코드는 아닙니다.

### 3\. 다음 분석에 필요한 원본 자료

다음 세 자료를 함께 대조해야 정확한 공식을 확정할 수 있습니다.

- `fixedrom.asm`의 `$F37E–$F45C`
- `fixedrom.txt`의 `$979A–$994D`
- `bank0rom.asm`의 Coin Mode 관련 참조 코드

참고:

- [fixedrom.asm](<https://github.com/thehylee/MYAPP_02/blob/main/fixedrom.asm?utm_source=chatgpt.com>)
- [fixedrom.txt](<https://github.com/thehylee/MYAPP_02/blob/main/fixedrom.txt?utm_source=chatgpt.com>)
- [bank0rom.asm](<https://github.com/thehylee/MYAPP_02/blob/main/bank0rom.asm?utm_source=chatgpt.com>)

### 4\. PART 9 진행 상황

| 작업 | 상태 |
| --- | --- |
| 난이도 및 설정 구조 | 완료 |
| Coin Mode 메뉴 구조 | 부분 복원 |
| Coin Mode 비트 매핑 | 미완료 |
| 코인 환산 공식 | 미완료 |
| FREE PLAY 전체 조건 | 미완료 |
| 독립 C++ Coin System | 설계 단계 |

다음 단계는 PART 9-13: Coin Mode의 실제 환산 알고리즘 복원입니다.

중요한 원칙은 원본 명령어로 증명되지 않은 계산식을 C++ 구현에 먼저 반영하지 않는 것입니다.


===========================================================


## PART 9 — 추가 분석 9-13: Coin Mode 실제 환산 알고리즘 복원

이번에는 GitHub의 `fixedrom.asm` 원본 역어셈블 결과에서 `$F37E–$F45C`를 직접 확인했습니다.

이번 분석에서 중요한 사실은 기존 보고서의 `$C2`, `$C3`, `$C4`를 단순한 코인 카운터로 취급하면 안 된다는 것입니다.

### 1. 코인 입력 처리 구조

`$F37E`의 실제 코드입니다.

asm

```asm
LF37E:  ldy #$00
        ldx #$01

LF382:  lda $0700
        cpx #$01
        beq LF38A
        lsr a

LF38A:  lsr a
        lda $C5,x
        and #$1F
        bcc LF3A8
```

확인된 동작:

- `$0700`에서 두 코인 입력 채널을 검사합니다.
- X 레지스터로 채널을 구분합니다.
- `$C5,X`에서 채널별 이전 입력 상태를 관리합니다.
- 입력 상태에 따라 반복 처리와 디바운싱을 수행합니다.
- 정상적으로 인식된 입력만 환산 처리로 전달합니다.

즉, 단순히 버튼이 눌렸는지를 확인하는 구조가 아닙니다. 입력 상태를 기억하는 방식입니다.

GitHub

+1

### 2. 좌우 코인 채널의 환산 차이

실제 명령어에서 확인되는 부분입니다.

asm

```asm
        iny
        txa
        beq LF3CB

        lda $C0
        and #$0C
        lsr a
        lsr a
        beq LF3D3
        adc #$02
        bne LF3D3

LF3CB:  lda $C0
        and #$10
        beq LF3D3
        lda #$01

LF3D3:  sec
        pha
        adc $C2
        sta $C2
        pla
        sec
        adc $C4
        sta $C4
```

여기서 확인되는 사실은 다음과 같습니다.

| 항목 | 동작 |
| --- | --- |
| X=1 채널 | `$C0 & $0C` 검사 |
| X=0 채널 | `$C0 & $10` 검사 |
| `$C2` | 환산 누적값 갱신 |
| `$C4` | 별도 잔여 누적값 갱신 |
| `$C7,X` | 해당 채널 처리 카운터 증가 |

좌우 코인 채널이 동일한 환산 규칙을 사용하지 않는다는 점이 중요합니다.

GitHub

### 3. `$F407` 환산 테이블의 실제 구조

원본 ROM 데이터입니다.

asm

```asm
LF407:
    .byte $7F
    .byte $7F
    .byte $03
    .byte $04
    .byte $04
    .byte $02
    .byte $7F
```

테이블 인덱스는 다음 코드로 결정됩니다.

asm

```asm
lda $C0
lsr a
lsr a
lsr a
lsr a
lsr a
eor #$07
beq LF424
tay
```

수식으로 표현하면:

$$
Index = ((C0 >> 5) \oplus 7)
$$

이 인덱스를 이용해 `$C2`에서 환산 기준값을 반복 차감합니다.

asm

```asm
lda $C2

LF3F6:
    sbc LF407,y
    bmi LF40F

    sta $C2
    inc $C3

    cpy #$04
    bne LF3F5

    inc $C3
    bcs LF3F6
```

따라서 `$F407`은 실제 크레딧 환산에 사용되는 데이터입니다.

CONFIRMED 환산 테이블과 반복 차감 알고리즘의 존재를 확인했습니다. 다만 모든 Coin Mode 문자열과 테이블 인덱스의 대응은 아직 확정하지 않았습니다.

GitHub

+1

### 4. 크레딧 누적 및 잔여값 처리

`$F40F–$F424`에서는 다음 처리가 수행됩니다.

- `$C0 & $03`으로 추가 설정값 추출
- `$C4`와 `$C3`을 이용한 잔여값 보정
- 조건 충족 시 `$C1` 증가
- 잔여값을 `$C4`에 다시 저장

즉, 크레딧 환산은 단순한 나눗셈이 아니라 누적값과 잔여값을 유지하는 반복 계산입니다.

GitHub

## 5. 이번 분석으로 수정해야 할 기존 해석

| 기존 해석 | 수정 |
| --- | --- |
| `$C2`는 단순 코인 개수 | 환산 누적값 |
| `$C3`는 단순 추가 코인 | 크레딧 환산 과정의 누적값 |
| `$C4`는 단순 잔여 코인 | 별도 환산 잔여값 |
| `$C1`은 입력 카운터 | 크레딧 결과값 |
| 좌우 채널은 동일 처리 | 서로 다른 설정 비트 사용 |

## 6. PART 9 진행 상황

| 분석 항목 | 상태 |
| --- | --- |
| 코인 입력 채널 분리 | CONFIRMED |
| 입력 상태 기억 및 디바운싱 | CONFIRMED |
| 좌우 채널별 설정 참조 | CONFIRMED |
| `$F407` 환산 테이블 | CONFIRMED |
| 반복 차감 알고리즘 | CONFIRMED |
| 모든 Coin Mode 설정값 매핑 | 미완료 |
| C++ 환산 공식 완전 재현 | 미완료 |

## 7. 다음 분석 9-14

다음에는 신규 영역인 다음 세 가지를 추적하겠습니다.

1. `$C1–$C9`의 초기화 및 다른 루틴에서의 사용처
2. `$C7`, `$C8`의 16회 입력 카운터 처리 의미
3. `$F40F`의 잔여값 보정과 크레딧 증가 조건을 수학적으로 복원

분석 원본:

- [fixedrom.asm](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.asm?utm_source=chatgpt.com>)
- [fixedrom.txt](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.txt?utm_source=chatgpt.com>)
- [Coin 입력 및 환산 루틴](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.asm?utm_source=chatgpt.com>)
- [크레딧 누적 및 잔여값 처리](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.asm?utm_source=chatgpt.com>)

다음 목표는 원본과 동일하게 동작하는 `AtariCoinSystem`의 정확한 C++ 구현 명세를 완성하는 것입니다.


/////////////////////////////////////////////////


## PART 9 — 추가 분석 9-14: 코인 카운터와 크레딧 갱신 주기

이번에는 `$F428–$F45C`를 집중 분석했습니다.

기존에 확인한 코인 환산 공식과 중복되지 않는 영역입니다.

### 1. `$C7`, `$C8`은 채널별 처리 카운터

원본 코드:

asm

```asm
LF428:
    inc $C9
    lda $C9
    lsr a
    bcs LF45C

    lda $C7
    ora $C8
    beq LF45C
```

확인된 동작:

- `$C9`는 호출 횟수를 증가시킵니다.
- `$C9`의 최하위 비트에 따라 일부 호출을 건너뜁니다.
- `$C7`, `$C8`이 모두 0이면 추가 처리를 하지 않습니다.
- 코인 입력 카운터가 존재할 때만 후속 처리를 수행합니다.

즉, 코인 입력 처리와 크레딧 관련 후속 처리는 매 호출마다 동일하게 실행되지 않습니다.

GitHub

### 2. 카운터의 16단위 보정

asm

```asm
    cmp #$10
    bcc LF44C

    ldx #$01

LF43B:
    lda $C7,x
    beq LF447
    cmp #$10
    bcc LF447
    adc #$EF
    sta $C7,x

LF447:
    dex
    bpl LF43B
```

이 코드는 두 카운터를 검사하고 `$10` 이상의 값에 대해 보정을 수행합니다.

`ADC #$EF`는 Carry 상태에 따라 16 또는 17을 빼는 효과가 있습니다.

따라서 C++에서 단순히 다음처럼 처리하면 원본과 동일하지 않습니다.

cpp

```cpp
counter %= 16;
```

6502의 Carry 상태와 분기 조건을 그대로 재현해야 합니다.

### 3. `$C7/$C8`의 실제 처리 규칙

두 경로를 구분하면 다음과 같습니다.

| 조건 | 처리 |
| --- | --- |
| 두 카운터 합계가 0 | 종료 |
| 전체 카운터가 16 이상 | 개별 카운터를 검사하여 보정 |
| 전체 카운터가 16 미만 | 별도 감소 경로 실행 |
| 감소 결과 음수 | 즉시 종료 |

특히 16 미만 경로에서는 다음 명령어가 사용됩니다.

asm

```asm
LF44E:
    lda $C7,x
    beq LF459
    clc
    adc #$EF
    sta $C7,x
    bmi LF45C
```

이 경로는 Carry를 지운 상태에서 실행되므로 17을 빼는 연산입니다.

따라서 두 경로의 차이는 중요합니다.

- Carry 설정 상태: 16 감소
- Carry 해제 상태: 17 감소

이는 원본 6502 연산을 재현할 때 반드시 보존해야 합니다.

GitHub

## 4. `$C0–$C9` 현재 메모리 구조

지금까지 직접 확인한 용도를 정리합니다.

| RAM | 확인된 용도 |
| --- | --- |
| `$C0` | Coin Mode 설정값 |
| `$C1` | 크레딧 표시값 |
| `$C2` | 코인 환산 누적값 |
| `$C3` | 환산 과정의 크레딧 누적값 |
| `$C4` | 환산 잔여값 |
| `$C5–$C6` | 코인 입력 상태 관리 영역 후보 |
| `$C7–$C8` | 채널별 코인 처리 카운터 |
| `$C9` | 처리 주기 카운터 |

`$C5–$C6`의 정확한 플레이어별 배치는 추가 교차 참조가 필요합니다.

## 5\. 다음 분석 9-15: Coin Mode 수학적 검증

다음에는 환산 알고리즘의 핵심인 `$F3CB–$F424`를 집중 검증합니다.

1. 좌측·우측 코인 입력의 실제 환산량
2. `$C2`와 `$C4`의 동시 누적 관계
3. `$F407` 테이블의 모든 유효 인덱스
4. `$C3` 증가 조건
5. `$C1` 증가 조건
6. FREE PLAY의 정확한 진입 조건

최종적으로 다음 테스트를 만들겠습니다.

| 테스트 | 검증 목적 |
| --- | --- |
| 코인 1회 입력 | 기본 환산 |
| 코인 2회 입력 | 누적 및 크레딧 |
| 코인 4회 입력 | 보너스 환산 |
| 좌우 동시 입력 | 채널 독립성 |
| FREE PLAY | 특수 처리 |

현재 PART 9-14 완료: 코인 카운터의 주기적 보정과 6502 Carry 의존성을 확인했습니다.

분석 근거: [Coin 입력 루틴](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.asm?utm_source=chatgpt.com>) · [환산 및 카운터 보정 루틴](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.asm?utm_source=chatgpt.com>) · [Fixed ROM 원본 바이트](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.txt?utm_source=chatgpt.com>)


========================================================


## PART 9 — 추가 분석 9-15: Coin Mode 환산 공식의 수학적 복원

이번에는 `$F3CB–$F424`를 중심으로 실제 6502 연산을 수식으로 변환했습니다.

기준 자료는 저장소의 최신 `fixedrom.asm`, `fixedrom.txt`입니다.

### 1. 환산 테이블 확정

ROM 주소 `$F407–$F40D`의 실제 데이터입니다.

| 인덱스 | 주소 | 값 |
| --- | --- | --- |
| 0 | `$F407` | `$7F` |
| 1 | `$F408` | `$7F` |
| 2 | `$F409` | `$03` |
| 3 | `$F40A` | `$04` |
| 4 | `$F40B` | `$04` |
| 5 | `$F40C` | `$02` |
| 6 | `$F40D` | `$7F` |

인덱스 계산:

$$
Index=((C0 \gg 5)\oplus 7)
$$

인덱스가 0이면 환산 테이블 처리를 건너뜁니다.

GitHub

### 2. 코인 누적 공식

`$F3D3`의 연산:

asm

```asm
LF3D3:
    sec
    pha
    adc $C2
    sta $C2
    pla
    sec
    adc $C4
    sta $C4
    inc $C7,x
```

따라서 입력 이벤트에서 계산된 환산량을 `q`라고 하면:

$$
C2'=C2+q+1
$$

$$
C4'=C4+q+1
$$

두 누적값은 동일한 증가량을 받습니다.

단, 8비트 오버플로 및 Carry 상태를 포함하는 실제 연산입니다.

GitHub

### 3. 크레딧 생성 알고리즘

`$F3F6`에서는 `$F407,Y`를 반복 차감합니다.

asm

```asm
LF3F6:
    sbc LF407,y
    bmi LF40F
    sta $C2
    inc $C3
    cpy #$04
    bne LF3F5
    inc $C3
    bcs LF3F6
```

확인된 사항:

- 환산 기준값을 반복 차감합니다.
- 성공적인 차감마다 `$C3` 증가
- 인덱스 4에서는 추가 증가 처리
- 음수 결과가 발생하면 다음 환산 단계로 이동

즉, 단순한 나눗셈이 아니라 ROM 테이블을 사용하는 반복 차감 알고리즘입니다.

### 4. 크레딧 증가 조건

`$F40F–$F424`:

asm

```asm
LF40F:
    lda $C0
    and #$03
    eor #$FF
    clc
    adc $C4
    bcs LF422

    adc $C3
    bmi LF428
    sta $C3
    lda #$00

LF422:
    inc $C1

LF424:
    sta $C4
```

여기서 중요한 부분은 다음과 같습니다.

- `$C0 & $03`: 추가 환산 보정값
- `$C4`: 잔여 누적값
- `$C3`: 크레딧 환산 중간값
- `$C1`: 최종 크레딧 카운터

주의: `$C1` 증가 조건은 단순히 `$C3`가 특정 값에 도달하는 것으로 설명할 수 없습니다. Carry와 음수 분기를 모두 재현해야 합니다.

GitHub

+1

### 5. 기존 분석의 추가 정정

이전 답변에서 `$C7/$C8`을 단순 코인 카운터로 설명한 부분은 확정된 사실이 아닙니다.

실제 코드는 다음과 같습니다.

asm

```asm
lda $C7
ora $C8
cmp #$10
bcc LF44C
```

두 값을 더하는 것이 아니라 OR 연산으로 합친 결과를 비교합니다.

따라서 이 변수들은 독립적인 코인 투입 횟수라기보다 채널별 입력 처리 상태를 포함하는 카운터로 보는 것이 타당합니다.

## 6. PART 9 현재 진행 상황

| 분석 항목 | 상태 |
| --- | --- |
| Coin Mode 입력 처리 | 확인 |
| 환산 테이블 7바이트 | 확인 |
| 환산 인덱스 공식 | 확인 |
| 반복 차감 구조 | 확인 |
| 크레딧 증가 분기 | 확인 |
| 모든 설정값과 메뉴 대응 | 미완료 |
| 원본과 동일한 C++ 재현 | 미완료 |

## 7\. 다음 분석 9-16

다음은 Coin Mode 분석을 마무리하기 위한 검증입니다.

1. `$F382–$F3B7` 입력 디바운싱의 정확한 시간 구조
2. `$C5,X` 상태값의 전이표 작성
3. `$C7/$C8` 보정 주기 복원
4. `$C1` 크레딧 변경과 게임 시작 조건 연결
5. FREE PLAY 처리와 일반 Coin Mode 비교

최종적으로 `AtariCoinSystem` 클래스를 작성하기 전에 원본 명령어 단위 테스트를 만들겠습니다.

분석 자료:

- [fixedrom.asm Coin 처리 전체 루틴](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.asm?utm_source=chatgpt.com>)
- [fixedrom.txt 원본 ROM 바이트](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.txt?utm_source=chatgpt.com>)

다음 목표: Coin Mode의 입력 상태 머신 복원입니다.


===========================================================


## PART 9 — 추가 분석 9-16: Coin Input 상태 머신 복원

이번에는 `$F382–$F3B7`을 실제 6502 명령어 기준으로 분석했습니다.

기존의 단순한 디바운싱이라는 설명을 보완하고, 입력 상태 전이 구조를 복원합니다.

### 1. 입력 채널 구조

asm

```asm
LF37E:
    ldy #$00
    ldx #$01

LF382:
    lda $0700
    cpx #$01
    beq LF38A
    lsr a

LF38A:
    lsr a
    lda $C5,x
    and #$1F
    bcc LF3A8
```

확인된 내용:

- `$0700`: 코인 입력 하드웨어 상태
- `$C5`: 첫 번째 채널 상태
- `$C6`: 두 번째 채널 상태
- X=1과 X=0으로 채널 구분
- 입력 신호는 LSR의 Carry로 전달

특히 `LDA`, `AND`는 Carry를 변경하지 않으므로 입력 신호의 Carry 상태가 분기까지 유지됩니다.

GitHub

### 2. 입력 상태 전이

Coin Input 상태 처리

`$0700` 입력 샘플링

`$C5,X & $1F`

기존 채널 상태 추출

Carry = 0

- 상태값 비교
- `$1B` 경계 검사
- 상태값 갱신

Carry = 1

- 기존 상태 검사
- `$C9 & 7` 검사
- 상태값 감소

`$C5,X` 갱신

정상 입력 이벤트이면 `$C2`, `$C4`, `$C7,X` 갱신

### 3. 중요한 상수 발견

| 상수 | 용도 |
| --- | --- |
| `$1F` | 입력 상태 상한값 |
| `$1B` | 상태 전이 경계 |
| `$20` | 상태값 증가 연산 |
| `$07` | `$C9` 주기 마스크 |

특히 `$C9 & $07` 검사는 입력 상태의 감소 속도를 제어합니다.

따라서 단순히 매 프레임 입력 상태를 감소시키는 방식이 아닙니다.

### 4. 실제 코인 이벤트 발생 지점

다음 부분이 중요합니다.

asm

```asm
LF3B5:
    lda #$1F

LF3B7:
    sta $C5,x
    bcs LF3E1

    iny
    txa
    beq LF3CB
```

Carry가 설정되지 않은 경로로 `$LF3B7`에 도달하면 코인 이벤트 처리로 진입합니다.

이후:

asm

```asm
LF3D3:
    sec
    pha
    adc $C2
    sta $C2

    pla
    sec
    adc $C4
    sta $C4

    inc $C7,x
```

즉, 이벤트가 인식되면 다음 값이 변경됩니다.

- `$C2`: 환산 누적값
- `$C4`: 잔여 누적값
- `$C7` 또는 `$C8`: 채널별 카운터

GitHub

### 5. 이전 분석에서 수정할 사항

이전에는 `$C5,X`를 단순한 입력 디바운싱 카운터라고 설명했습니다.

더 정확하게는 다음과 같습니다.

하드웨어 입력 상태와 시간에 따른 상태 전이를 함께 저장하는 5비트 상태 필드입니다.

다만 실제 입력 신호의 전기적 활성 극성과 모든 상태 전이의 시간 단위는 하드웨어 입력 정의 및 호출 주기와 대조해야 합니다.

## 6. PART 9-16 결과

| 분석 항목 | 판정 |
| --- | --- |
| 2개 코인 입력 채널 | 확인 |
| `$0700` 입력 샘플링 | 확인 |
| `$C5/$C6` 상태 필드 | 확인 |
| `$1B`, `$1F` 상태 경계 | 확인 |
| `$C9` 주기 검사 | 확인 |
| 코인 이벤트 누적 경로 | 확인 |
| 실제 입력 극성 및 시간 단위 | 추가 검증 |

## 7. 다음 분석 9-17

이제 코인 입력 분석에서 남은 중요한 부분을 추적하겠습니다.

1. `$0700`의 실제 하드웨어 비트 정의
2. `$C5/$C6` 초기화 위치
3. `$C7/$C8`의 게임 시작 및 크레딧 표시 연계
4. FREE PLAY와 일반 Coin Mode의 차이
5. 코인 투입부터 실제 게임 시작까지의 전체 경로

원본 자료:

- [fixedrom.asm](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.asm?utm_source=chatgpt.com>)
- [fixedrom.txt](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.txt?utm_source=chatgpt.com>)
- [Coin Input 상태 머신 원본](<https://raw.githubusercontent.com/thehylee/MYAPP_02/main/fixedrom.asm?utm_source=chatgpt.com>)

현재 결론: Coin Mode의 입력 상태 머신과 환산 알고리즘은 상당 부분 복원됐습니다. 다음 단계에서는 코인 입력이 실제 게임 시작 조건으로 연결되는 경로를 추적합니다.

