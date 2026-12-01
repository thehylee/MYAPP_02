# Atari Tetris 1988 역공학 프로젝트

# PART 4. GAME MODE, ENDING & HIGH SCORE RECONSTRUCTION

## 통합 분석 보고서

- 프로젝트: MYAPP\_02
- 분석 대상: Atari Tetris (1988)
- 분석 단계: PART 4
- 분석 방식: 원본 CPU ROM 및 6502 역어셈블 기반 정적 분석
- 비교 자료: MAME atetris.cpp, slapstic.cpp, m6502.cpp
- 최종 목표: 원본 ROM 없이 동작하는 독립 C++ 게임 엔진 구현

---

# 1\. 분석 목적

PART 1에서는 Fixed ROM, Bank ROM 및 Slapstic Bank 전환 구조를 분석하였다.

PART 2에서는 Tetromino 데이터, 블록 생성, 이동, 회전, 충돌 검사, 블록 고정 및 라인 삭제 알고리즘을 분석하였다.

PART 3에서는 게임 상태 머신, 이벤트 처리, 점수, 레벨, 게임판 및 그래픽 갱신 구조를 분석하였다.

PART 4에서는 다음 항목을 복원한다.

1. 게임 모드 및 설정 구조
2. 설정 메뉴 및 설정 데이터 편집
3. 모드별 난이도 및 낙하 속도
4. 플레이어 상태 머신
5. 게임 오버 및 종료 시퀀스
6. 하이스코어 비교 및 순위 삽입
7. EEPROM 저장 및 복원
8. 게임 통계의 영구 저장
9. 독립 C++ 구현 명세

분석 결과는 다음 세 단계로 구분한다.

- CONFIRMED: ROM 명령어 또는 데이터에서 확인
- INFERRED: 호출 관계와 RAM 변경으로 추론
- UNKNOWN: 추가 분석 필요

본 문서는 PART 4의 통합 중간 분석 보고서이다. 아직 확인되지 않은 게임 규칙은 확정된 것으로 취급하지 않는다.

---

# 2\. 게임 모드 및 설정 변수

## 2.1 주요 RAM 변수

| RAM 주소 | 기능 | 상태 |
| --- | --- | --- |
| `$08BA` | 설정값 | 일부 확인 |
| `$08BB` | 모드 관련 설정값 | 일부 확인 |
| `$08BC` | 별도 설정값 | 일부 확인 |
| `$064D` | 레벨 인덱스 계산용 임시값 | 확인 |
| `$06AF` | 테이블 조회 결과 관련 | 일부 확인 |
| `$05C0` | 설정 비교용 임시값 | 일부 확인 |
| `$05C1` | 설정 비교용 임시값 | 일부 확인 |
| `$08FA` | EEPROM 데이터 처리 선택값 관련 | 일부 확인 |

## 2.2 기본 설정값 초기화

ROM `$EECE`의 초기화 경로에서 다음 기본값을 설정한다.

| ROM 주소 | RAM 주소 | 기본값 |
| --- | --- | --- |
| `$EB25` | `$08BC` | `$00` |
| `$EB26` | `$08BA` | `$80` |
| `$EB27` | `$08BB` | `$05` |

관련 명령어:

asm

```asm
lda LEB25
sta $08BC

lda LEB26
sta $08BA

lda LEB27
sta $08BB
```

판정: CONFIRMED

## 2.3 모드별 낙하 속도 테이블

ROM `$B5A4`에서 모드와 레벨을 이용한 테이블 인덱싱을 확인하였다.

핵심 명령어:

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

인덱싱 공식:

`Index = 16 × (Mode & 3) + Level`

낙하 속도 테이블:

| 모드 인덱스 | ROM 데이터 |
| --- | --- |
| 0 | `$B5C5–$B5D4` |
| 1 | `$B5D5–$B5E4` |
| 2 | `$B5E5–$B5F4` |
| 3 | `$B5F5–$B604` |

총 4개 테이블이며 각 테이블은 16단계이다.

판정: CONFIRMED

주의: 테이블 인덱스 0\~3은 확인되었으나 실제 메뉴에 표시되는 게임 모드 명칭과 모드별 전체 규칙은 아직 확정되지 않았다.

## 2.4 설정 메뉴 호출 경로

### `$08BA`, `$08BB` 편집

asm

```asm
lda $08BA
sta $06E4

lda $08BB
sta $06E5

jsr L952B

lda $06E5
sta $08BB

lda $06E4
sta $08BA
```

두 설정값을 임시 RAM에 복사하고 공통 설정 편집기를 호출한다.

편집 후 변경된 값을 원래 RAM에 반영한다.

### `$08BC` 편집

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

`$08BC`는 별도의 편집 경로를 사용한다.

판정: CONFIRMED

## 2.5 공통 설정 편집기

ROM 주소: `$952B`

주요 기능:

- 설정 항목 선택
- 입력 비트 검사
- 설정값 증가 및 감소
- 비트 필드 계산
- 설정값 범위 검사
- 변경값 저장
- 화면 표시 갱신

주요 RAM:

| 주소 | 기능 |
| --- | --- |
| `$B1` | 설정 항목 인덱스 |
| `$B5` | 입력 비트 |
| `$06E2–$06E5` | 설정 편집 임시 데이터 |
| `$06E8–$06E9` | 데이터 포인터 |
| `$06EC–$06ED` | 비트 마스크 계산 |
| `$06EF` | 메뉴 표시 위치 |

관련 루틴:

| ROM 주소 | 기능 |
| --- | --- |
| `$93D8` | 설정 항목 구조 검사 |
| `$940E` | 설정 항목 탐색 |
| `$944B` | 설정 데이터 처리 |
| `$94DB` | 설정 항목 이동 |
| `$94FD` | 설정 메뉴 초기화 |
| `$952B` | 공통 설정 편집기 |
| `$960E` | 비트 마스크 선택 |
| `$96B8` | 설정값 변경 처리 |
| `$977A` | 비트 마스크 데이터 |

판정: CONFIRMED

설정 문자열과 각 설정 항목의 실제 의미는 추가 분석 대상이다.

---

# 3\. 플레이어 상태 머신

## 3.1 주요 RAM 변수

| 주소 | 기능 |
| --- | --- |
| `$35,X` | 플레이어 상태 |
| `$41,X` | 상태 처리 타이머 |
| `$069B,X` | 상단 영역 관련 플래그 |
| `$069D,X` | 타이머 관련 데이터 |
| `$069F,X` | 상태 4 진입 관련 데이터 |
| `$06A5` | 종료 시퀀스 진행 인덱스 |
| `$06A6` | 보조 시퀀스 카운터 |
| `$06A7` | 종료 시퀀스 종류 |

## 3.2 상태별 처리

| 상태 | 기능 | 분석 결과 |
| --- | --- | --- |
| 0 | 기본 상태 및 처리 종료 | 확인 |
| 1 | 타이머 및 상대 상태 검사 | 확인 |
| 2 | 점수 및 통계 갱신 | 확인 |
| 3 | 상대 상태 및 그래픽 처리 | 부분 확인 |
| 4 | 종료 조건 및 이벤트 처리 | 부분 확인 |
| 5 | 타이머 기반 후속 처리 | 부분 확인 |

정확한 화면상 상태 명칭은 아직 확정하지 않았다.

## 3.3 상단 영역 검사

ROM `$9CF3`:

asm

```asm
L9CF3:
    stx $064D
    lda $069B,x
    beq L9D0A

    lda #$18
    sta $069F,x

    lda #$00
    sta $069B,x

    lda #$04
    sta $35,x
    rts
```

확인된 동작:

1. `$069B,X` 검사
2. 0이 아니면 `$069F,X = $18`
3. `$069B,X` 초기화
4. `$35,X = 4`

판정: CONFIRMED

이 조건이 화면상 GAME OVER와 완전히 동일한 의미인지는 추가 검증한다.

## 3.4 상태 5 타이머 처리

ROM `$BA40`:

asm

```asm
LBA40:
    lda $35,x
    cmp #$05
    bne LBA75

    dec $069D,x
```

타이머 만료 후:

- `$35,X = 0`
- `$069B,X = 1`
- 후속 처리 루틴으로 이동

판정: CONFIRMED

---

# 4\. 게임 종료 및 종료 시퀀스

## 4.1 종료 처리 루틴 `$BA80`

asm

```asm
LBA80:
    lda #$01
    sta $06A5

    lda #$00
    sta $06B1
    sta $06B2
    sta $06B3

    lda $06A7
```

종료 처리 초기화 후 `$06A7` 값에 따라 종료 이벤트를 선택한다.

| `$06A7` | 이벤트 |
| --- | --- |
| 0 | `$10` |
| 1 | `$11` |
| 2 | `$0F` |

판정: CONFIRMED

## 4.2 종료 시퀀스 데이터

| `$06A7` | 데이터 주소 |
| --- | --- |
| 0 | `$7DE0,Y` |
| 1 | `$7ED8,Y` |
| 2 | `$7D1D,Y` |

종료 시퀀스 처리 영역:

`$BD38–$BF40`

세 종류의 종료 데이터 선택 구조가 존재한다.

각 시퀀스의 실제 게임 상황상 명칭은 아직 확정하지 않는다.

## 4.3 추가 검증 사항

- 게임 오버 진입 조건
- 퍼즐 완료 조건
- 대전 모드 종료 조건
- 상대 플레이어 종료 처리
- 종료 이벤트와 화면 데이터의 대응
- 하이스코어 등록과 종료 시퀀스의 연결

판정: 시퀀스 선택 구조 CONFIRMED / 실제 의미 UNKNOWN

---

# 5\. 하이스코어 시스템

## 5.1 현재 점수 데이터

| RAM 주소 | 크기 | 용도 |
| --- | --- | --- |
| `$0600–$0605` | 6바이트 | 현재 점수 |

6바이트 숫자 데이터를 사용한다.

## 5.2 하이스코어 RAM 테이블

| 주소 | 크기 | 용도 |
| --- | --- | --- |
| `$0979–$09D8` | 96바이트 | 점수 테이블 |
| `$09D9–$0A08` | 48바이트 | 이름 테이블 |
| `$0663,X` | 1바이트 | 순위 결과 |

엔트리 구성:

- 점수: 6바이트
- 이름: 3바이트
- 엔트리: 16개

전체 데이터 크기:

`16 × 9 = 144 bytes`

판정: CONFIRMED

## 5.3 하이스코어 처리 호출 경로

Fixed ROM `$A556` 부근:

asm

```asm
jsr LEA15

lda $0663,x
bmi LA58A

jsr LE77E
```

확인된 처리 순서:

1. `$LEA15`에서 점수 비교 및 순위 삽입 처리
2. `$0663,X` 결과 검사
3. 결과가 음수가 아니면 `$LE77E` 경로로 이동
4. 이름 입력 및 후속 처리

판정: CONFIRMED

## 5.4 점수 비교 루틴

ROM `$LEA3E–$LEA6C`:

asm

```asm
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
```

6바이트 점수를 상위 자리부터 비교한다.

비교 인덱스는 `$5A`에서 시작하며 6씩 감소한다.

따라서 16개 엔트리를 대상으로 비교한다.

판정: CONFIRMED

## 5.5 순위 삽입

ROM `$EA15–$EAC8`의 핵심 삽입 루틴:

asm

```asm
LEA6C:
    txa
    clc
    adc #$06
    cmp #$60
    beq LEAC8

    sta $1C
```

삽입 위치를 `$1C`에 저장한다.

### 기존 점수 이동

asm

```asm
LEA7C:
    dex
    lda $0979,x
    sta $097F,x
    cpx $1C
    bne LEA7C
```

기존 점수 데이터를 뒤에서부터 이동한다.

### 기존 이름 이동

asm

```asm
LEA8E:
    dex
    lda $09D9,x
    sta $09DC,x
    cpx $1C
    bne LEA8E
```

기존 이름 데이터도 이동한다.

### 신규 점수 기록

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

이후 순위를 `$0663,X`에 기록한다.

판정: CONFIRMED

## 5.6 순위 등록 제한

`$0619` 값에 따라 하이스코어 등록 경로가 제한된다.

asm

```asm
lda $0619
cmp #$03
bcc LEA3E
```

특정 조건에서는 `$0663,X = $80`으로 설정하고 순위 비교를 종료한다.

따라서 하이스코어 등록 가능 여부는 단순 점수 크기만으로 결정되지 않는다.

정확한 `$0619`의 게임상 의미와 모든 제한 조건은 추가 분석이 필요하다.

판정: 조건 분기 CONFIRMED / 설정의 의미 UNKNOWN

## 5.7 이름 입력 및 문자 변환

이름 테이블:

`$09D9–$0A08`

이름 데이터는 엔트리당 3바이트이다.

확인된 처리:

- `$065B–$065D`에서 입력 문자 취득
- 문자 `$3F`를 공백 `$20`으로 변환
- `$09D9,Y–$09DB,Y`에 이름 기록
- `$0803–$0805`에도 입력 문자 전달

이후 문자 데이터를 변환하여 `$0800` 영역에 저장하고 `$LEFA1`을 호출하는 경로가 존재한다.

문자 인코딩과 표시 변환의 전체 관계는 추가 분석한다.

판정: RAM 이름 기록 CONFIRMED

## 5.8 하이스코어 RAM과 EEPROM의 관계

현재까지 확인한 구조:

| 데이터 | RAM 주소 | EEPROM 저장 |
| --- | --- | --- |
| 하이스코어 점수 | `$0979–$09D8` | 미확정 |
| 하이스코어 이름 | `$09D9–$0A08` | 미확정 |
| 게임 통계 | `$06CB–$06CE` | 저장 경로 확인 |
| EEPROM 복원 버퍼 | `$08AA–$08F9` | 확인 |
| EEPROM 기록 큐 | `$0820`, `$0848` | 확인 |

하이스코어 RAM 테이블이 EEPROM에 직접 저장된다는 증거는 아직 확보되지 않았다.

따라서 독립 구현에서도 하이스코어 저장 기능과 EEPROM 게임 통계 저장 기능을 분리한다.

---

# 6\. EEPROM 시스템

## 6.1 EEPROM 하드웨어

| 항목 | 값 |
| --- | --- |
| EEPROM | X2804 계열 |
| 용량 | 512 × 8비트 |
| CPU 주소 | `$2400–$25FF` |
| 쓰기 제어 | `$3400` |

## 6.2 EEPROM 레코드 구조

ROM `$EE23`:

asm

```asm
LEE23:
    ldx #$00
    stx $6A

    asl a
    asl a
    asl a
    rol $6A

    asl a
    rol $6A

    clc
    adc #$00
    sta $72

    lda $6A
    adc #$24
    sta $73

    rts
```

계산 공식:

`Address = $2400 + Index × 16`

전체 EEPROM의 논리적 구성:

| 주소 | 크기 | 구조 |
| --- | --- | --- |
| `$2400–$25DF` | 480바이트 | 16바이트 × 30 레코드 |
| `$25E0–$25FF` | 32바이트 | 별도 기록 영역 |

판정: CONFIRMED

## 6.3 EEPROM 쓰기 큐

ROM `$EE7C`는 EEPROM 데이터 변경 요청을 등록하는 루틴이다.

확인된 구조:

- `$090B`의 요청 종류 관리
- `$6C`, `$6D` 인덱스 사용
- 요청 중복 검사
- 9개 슬롯 순환 관리
- `$08AA`의 9바이트 데이터를 `$0914` 영역으로 복사

주요 루틴:

`$EE7C`

따라서 EEPROM 쓰기는 요청 등록과 실제 하드웨어 기록 처리가 분리된 구조이다.

판정: CONFIRMED

## 6.4 EEPROM 기록 큐 데이터 생성

ROM `$LF1B8`:

asm

```asm
LF1B8:
    stx $66
    sta $0848,y

    ldx $54
    sta $0820,x

    inx
    tya
    sta $0820,x

    inx
    cpx #$28
    bcc LF1CE

    ldx #$00

LF1CE:
    stx $54
    iny
    ldx $66
    rts
```

확인된 데이터:

- `$0820`: 기록 데이터 및 주소 관련 큐
- `$0848`: 보조 데이터 영역
- `$54`: 큐 쓰기 위치

판정: CONFIRMED

## 6.5 EEPROM 실제 쓰기

ROM `$F2CF`:

asm

```asm
LF2CF:
    sta $3400
    sta $25E0,y
    sta $0848,y
    iny
    jsr LF2DD
    rts
```

확인된 동작:

1. `$3400`에 쓰기 제어값 기록
2. `$25E0,Y`에 데이터 기록
3. `$0848,Y`에도 데이터 기록
4. Y 증가
5. 쓰기 대기 처리

판정: CONFIRMED

## 6.6 EEPROM 기록과 별도 순환 영역

`$25E0–$25FF`는 일반 30개 레코드 영역과 구분되는 별도 기록 영역이다.

`$EB8C` 및 관련 처리 경로에서 이 영역에 대한 접근을 확인하였다.

단, 이 영역의 정확한 레코드 의미와 기록 순환 정책은 추가 분석 대상이다.

---

# 7\. EEPROM 체크섬 및 데이터 검증

## 7.1 체크섬 계산 루틴 `$EC96`

ROM `$EC96`:

asm

```asm
LEC96:
    stx $67

    lda #$00
    sta $08FB
    sta $08FC
    sta $08FD
    sta $08FF
    sta $0903

    ; 레코드 데이터 분배 처리

    lda $08FB
    eor $08FC
    eor $08FD
    eor $08FF
    eor $0903
    eor #$FF
    sta $08FB

    rts
```

계산식:

`Checksum = ~(B0 XOR B1 XOR B2 XOR B4 XOR B8)`

여기서 B0, B1, B2, B4, B8은 16바이트 레코드 내 지정된 위치를 의미한다.

주의:

- 체크섬은 CRC가 아니다.
- XOR 및 NOT 연산을 사용한다.
- 체크섬 계산에 사용되는 데이터 위치는 연속적이지 않다.
- `$08FB`는 계산 버퍼이자 최종 체크섬 저장 위치로 사용된다.

판정: CONFIRMED

## 7.2 EEPROM 레코드 읽기 `$ED44`

주요 동작:

1. `$EE23`으로 EEPROM 레코드 주소 계산
2. 16바이트 EEPROM 데이터 읽기
3. `$08FB–$090A`에 복사
4. 체크섬 계산
5. 저장 데이터 검증
6. 변환 데이터 `$096E` 영역 생성
7. 검증 실패 시 `$FF` 반환 경로

판정: CONFIRMED

## 7.3 EEPROM 복원 `$EECE`

ROM `$EECE`에서 다음 초기화 및 복원 동작을 확인하였다.

- `$25DF` 부근의 별도 데이터 복사
- `$08A2` 인덱스 배열 초기화
- `$08AA–$08F9` 초기화
- `$08BC`, `$08BA`, `$08BB` 기본값 설정
- 30개 EEPROM 레코드 순차 검사

판정: CONFIRMED

## 7.4 레코드 복원 `$EF0F`

핵심 명령어:

asm

```asm
LEF0F:
    jsr LED44
    cmp #$FF
    beq LEF5A
```

유효한 레코드에 대해서는:

- 상위 4비트와 하위 4비트 분리
- `$08A2,Y`와 인덱스 비교
- `$096E` 데이터 변환
- `$08AA` 영역에 10바이트 복원

반복 조건:

asm

```asm
LEF5A:
    inx
    cpx #$1E
    bne LEF0F
```

레코드 인덱스 0\~29를 처리한다.

판정: CONFIRMED

## 7.5 게임 통계 RAM 복원

복원 후 `$08AA`에서 `$06CB`로 데이터를 이동한다.

asm

```asm
LEF63:
    lda $08AA,x
    sta $06CB,y

    inx
    iny

    lda $08AA,x
    sta $06CB,y

    inx
    iny

    lda $08AA,x
    sta $06CB,y

    inx
    iny

    lda #$00
    sta $06CB,y

    iny

    cpy #$0C
    bcc LEF63
```

확인된 결과:

- `$06CB–$06D6`에 12바이트 복원
- 3바이트 데이터와 1바이트 0으로 구성된 그룹 반복
- 게임 통계 및 관련 데이터의 초기 RAM 구성

판정: CONFIRMED

중요한 점은 이 경로가 하이스코어 테이블 `$0979–$0A08`을 직접 복원하지 않는다는 것이다.

따라서 EEPROM 통계 데이터와 하이스코어 데이터를 동일한 저장 구조로 취급하면 안 된다.

---

# 8\. 게임 통계의 EEPROM 저장

## 8.1 통계 저장 루틴 `$F11B`

실제 명령어:

asm

```asm
LF11B:
    ldy #$00
    ldx #$14

LF11F:
    lda $06CE,y
    cmp #$1E

    lda $06CD,y
    adc #$00
    sta $08AC,x

    lda $06CC,y
    adc #$00
    sta $08AB,x

    lda $06CB,y
    adc #$00
    sta $08AA,x

    inx
    inx
    inx

    iny
    iny
    iny
    iny

    cpy #$0C
    bcc LF11F
```

이후:

asm

```asm
lda #$02
jmp LEE7C
```

확인된 동작:

1. `$06CB–$06CE` 그룹 데이터 읽기
2. 4바이트 간격으로 데이터 접근
3. 3바이트 통계값 변환
4. `$08AA` 영역에 데이터 구성
5. EEPROM 기록 요청 종류 2 등록

판정: CONFIRMED

정확한 통계 항목 명칭과 수치의 게임상 의미는 추가 분석한다.

## 8.2 통계 저장 호출 경로

`$A5AD` 부근에서 다음 호출을 확인하였다.

asm

```asm
LA5AD:
    lda $066D
    bne LA5B8

    jsr LF11B
```

따라서 게임 종료 및 후속 처리 과정에서 통계 저장 루틴이 호출되는 경로가 존재한다.

판정: 호출 관계 CONFIRMED

## 8.3 EEPROM 초기화 루틴 `$F1D4`

주요 기능:

- 설정값에 따른 EEPROM 처리 선택
- 기본 데이터 기록
- RAM 데이터 초기화
- EEPROM 데이터 재구성
- 레코드 기록 및 재검증

`$F1D4`는 단일한 EEPROM 전체 초기화 함수가 아니다.

인자로 전달되는 비트에 따라 여러 처리 경로로 분기한다.

판정: CONFIRMED

## 8.4 기본 데이터 기록 `$F277`

ROM `$F277`:

asm

```asm
LF277:
    lda #$07
    sta $08B9

    lda #$D0
    sta $08B8

    ldx #$00
    ldy #$00
```

이후 `$F2FA`의 기본 데이터를 변환하여 `$F2CF`를 통해 기록한다.

반복 조건:

asm

```asm
cpy #$1E
bne LF285
```

기록되는 데이터의 총량은 30바이트이다.

주의:

이 30바이트가 하이스코어 테이블이라는 근거는 없다.

판정: 기록 경로 CONFIRMED / 데이터의 실제 의미 일부 UNKNOWN

---

# 9\. MYAPP\_02 EEPROM 구현과 원본 동작 비교

## 9.1 현재 구현

대상 파일:

- `eeprom.h`
- `eeprom.cpp`
- `tetris_machine.cpp`
- `main.cpp`

EEPROM 크기:

cpp

```cpp
static constexpr size_t SIZE = 512;
```

초기화:

cpp

```cpp
EEPROM::EEPROM()
    : m_locked(true)
{
    m_data.fill(0xFF);
}
```

현재 구현 기능:

| 기능 | 처리 |
| --- | --- |
| EEPROM 크기 | 512바이트 |
| 기본 초기값 | `$FF` |
| 파일 읽기 | `EEPROM::load()` |
| 파일 저장 | `EEPROM::save()` |
| 쓰기 잠금 | 구현 |
| 쓰기 해제 | 구현 |
| 1바이트 기록 후 잠금 | 구현 |
| 종료 시 저장 | 구현 |

## 9.2 원본 ROM과 차이

현재 MYAPP\_02의 EEPROM 클래스는 기본적인 EEPROM 메모리 동작과 파일 영구 보존을 구현한다.

그러나 다음 항목은 별도로 검증해야 한다.

- 원본 `$F1D4`의 초기화 순서
- 16바이트 레코드 구조
- 레코드 체크섬
- `$EE7C` 요청 큐
- `$EB8C` 실제 기록 처리
- `$25E0–$25FF` 별도 기록 영역
- EEPROM 쓰기 대기 및 타이밍
- 통계 데이터 복원과 갱신

특히 최초 파일 생성 시 전체 `$FF`로 초기화하는 것은 에뮬레이터의 기본 초기 상태이다.

원본 ROM의 EEPROM 초기화 알고리즘과 동일하다는 의미는 아니다.

---

# 10\. 독립 C++ 구현 설계

원본 규칙 복원이 완료되면 다음 클래스로 분리하여 구현한다.

## 10.1 GameModeManager

cpp

```cpp
class GameModeManager
{
public:
    void initialize();
    void loadSettings();
    void updateSettings();
    void calculateFallSpeed();

private:
    uint8_t modeSetting;
    uint8_t secondarySetting;
    uint8_t additionalSetting;

    static constexpr uint8_t MODE_COUNT = 4;
    static constexpr uint8_t LEVEL_COUNT = 16;
};
```

## 10.2 PlayerStateMachine

cpp

```cpp
class PlayerStateMachine
{
public:
    void update();
    void enterState(uint8_t state);
    void processTimer();

private:
    uint8_t state;
    uint8_t timer;
};
```

## 10.3 EndingManager

cpp

```cpp
class EndingManager
{
public:
    void selectEnding(uint8_t type);
    void update();

private:
    uint8_t endingType;
    uint8_t sequenceIndex;
};
```

## 10.4 HighScoreManager

cpp

```cpp
class HighScoreManager
{
public:
    void compareScore();
    void insertScore();
    void updateName();

private:
    uint8_t scoreTable[96];
    uint8_t nameTable[48];
};
```

## 10.5 EEPROMRecordManager

cpp

```cpp
class EEPROMRecordManager
{
public:
    bool readRecord(uint8_t index);
    bool validateChecksum();
    void restoreRecords();
    void initializeRecords();
    void queueWrite(uint8_t type);

private:
    uint8_t recordBuffer[16];
    uint8_t recordIndex;
};
```

## 10.6 GameStatisticsManager

cpp

```cpp
class GameStatisticsManager
{
public:
    void load();
    void update();
    void save();

private:
    uint8_t statistics[12];
};
```

## 10.7 EEPROMStorage

cpp

```cpp
class EEPROMStorage
{
public:
    bool load();
    bool save();

    uint8_t read(uint16_t address);
    void write(uint16_t address, uint8_t value);

private:
    uint8_t data[512];
};
```

## 10.8 TetrisGameLogic

cpp

```cpp
class TetrisGameLogic
{
public:
    void initialize();
    void update();

    void processGameOver();
    void processGameComplete();

private:
    GameModeManager modeManager;
    PlayerStateMachine playerState;
    EndingManager endingManager;
    HighScoreManager highScoreManager;
    GameStatisticsManager statisticsManager;
};
```

위 클래스는 독립 구현을 위한 설계이다. 아직 미확정된 원본 규칙은 임의로 구현하지 않는다.

---

# 11\. 미확정 사항 및 추가 검증

## 11.1 게임 모드

- `$08BA`, `$08BB`, `$08BC`의 실제 명칭
- 설정 메뉴 표시 문자열
- 4개 모드의 실제 게임 규칙
- 모드별 점수 계산 차이
- 모드별 레벨 진행 조건
- `$0619`의 정확한 의미

## 11.2 종료 처리

- 상태 4와 실제 GAME OVER의 관계
- 퍼즐 완료 조건
- 종료 이벤트 3종의 실제 의미
- 대전 모드의 종료 처리
- 상대 플레이어 종료 조건

## 11.3 하이스코어

- `$0619`에 따른 등록 제한
- 신규 점수 동률 처리
- 이름 입력 전체 호출 경로
- 이름 문자 인코딩
- 게임 재시작 후 하이스코어 유지 방식
- EEPROM과 하이스코어 RAM의 직접적인 연결 여부

## 11.4 EEPROM

- `$25E0–$25FF` 순환 기록 영역의 정확한 의미
- `$08FB` 체크섬 데이터 형식의 전체 규칙
- `$ED44` 오류 처리의 모든 조건
- `$F1D4` 초기화 선택 비트별 동작
- `$F2FA` 기본 데이터의 의미
- `$06CB–$06D6` 통계 항목의 실제 명칭
- EEPROM 쓰기 큐의 전체 처리 순서

---

# 12\. PART 4 통합 분석 결과

| 분석 항목 | 결과 |
| --- | --- |
| 기본 설정값 초기화 | CONFIRMED |
| 설정 편집기 | CONFIRMED |
| 모드별 낙하 속도 | CONFIRMED |
| 4개 모드의 실제 명칭 | UNKNOWN |
| 플레이어 상태 머신 | 부분 복원 |
| 상태 4 진입 조건 | CONFIRMED |
| 상태 5 타이머 처리 | CONFIRMED |
| 종료 이벤트 3종 | CONFIRMED |
| 종료 시퀀스 데이터 선택 | CONFIRMED |
| 종료 시퀀스 실제 의미 | UNKNOWN |
| 하이스코어 점수 비교 | CONFIRMED |
| 하이스코어 순위 삽입 | CONFIRMED |
| 하이스코어 이름 기록 | CONFIRMED |
| 하이스코어 EEPROM 저장 | UNKNOWN |
| EEPROM 16바이트 레코드 | CONFIRMED |
| EEPROM 30개 레코드 처리 | CONFIRMED |
| EEPROM 체크섬 | CONFIRMED |
| EEPROM 데이터 복원 | CONFIRMED |
| 게임 통계 EEPROM 저장 | CONFIRMED |
| EEPROM 기본 데이터 기록 | CONFIRMED |
| EEPROM과 하이스코어 연결 | UNKNOWN |

---

# 13\. 다음 분석 단계

PART 4 이후의 우선순위는 다음과 같다.

### 우선순위 1: 게임 모드 완전 복원

- `$08BA–$08BC` 설정값의 실제 의미
- 설정 메뉴 문자열 추출
- 4개 모드별 게임 규칙 비교
- 모드별 점수와 레벨 진행 조건 비교

### 우선순위 2: 종료 처리 완전 복원

- `$BA80–$BF40` 전체 호출 관계
- `$7DE0`, `$7ED8`, `$7D1D` 데이터 분석
- 게임 오버와 퍼즐 완료 조건 구분
- 대전 모드 종료 처리

### 우선순위 3: 하이스코어 완전 복원

- `$A556` 이후 호출 관계
- `$EA15` 순위 삽입 알고리즘
- `$E973` 주변 이름 입력 경로 재검증
- `$0619` 등록 제한 조건
- 하이스코어 영구 저장 여부 확인

### 우선순위 4: EEPROM 완전 복원

- `$EE7C` 기록 요청 큐
- `$EB8C` 기록 처리
- `$EECE` 복원
- `$ED44` 체크섬 및 검증
- `$F1D4` 초기화
- `$F277` 기본 데이터 생성
- `$F11B` 게임 통계 저장

### 우선순위 5: 독립 C++ 게임 엔진

원본 ROM에서 확인된 규칙을 기준으로 다음 기능을 구현한다.

1. 게임 모드 및 설정
2. 플레이어 상태 머신
3. 종료 처리
4. 하이스코어 관리
5. 게임 통계 관리
6. EEPROM 레코드 관리
7. EEPROM 영구 파일 저장

---

# 14\. 최종 결론

PART 4 분석을 통해 Atari Tetris 1988의 설정 편집, 모드별 낙하 속도, 플레이어 상태 전환, 종료 이벤트, 하이스코어 순위 삽입, EEPROM 레코드 및 게임 통계 저장 구조를 복원하였다.

특히 다음 세 가지는 독립 게임 엔진 구현에 중요한 결과이다.

1. 하이스코어 점수와 이름은 RAM에서 별도로 관리되며, 순위 삽입 시 기존 엔트리를 뒤로 이동한다.
2. EEPROM은 16바이트 레코드 30개와 별도 기록 영역을 사용하는 데이터 관리 구조이다.
3. 게임 통계의 EEPROM 저장 경로는 확인되었으나 하이스코어 테이블의 EEPROM 영구 저장 여부는 아직 확정되지 않았다.

따라서 하이스코어와 게임 통계를 서로 다른 데이터 관리 클래스로 구현해야 한다.

최종 목적은 원본 ROM을 실행하는 에뮬레이터가 아니라, 원본 Atari Tetris의 실제 게임 규칙과 내부 동작을 독립 C++ 코드로 재현하는 것이다.

원본 ROM 명령어에서 확인되지 않은 규칙은 일반적인 Tetris 규칙으로 대체하지 않는다.
