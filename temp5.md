## 1. 통합 분석 보고서

# Atari Tetris 1988 역공학 프로젝트

## PART 12 — Task Engine, 데이터 스트림 및 게임판 그래픽 실행 구조 통합 분석 보고서

프로젝트: MYAPP\_02 분석 대상: Atari Tetris 1988 분석 범위: Bank1 ROM Task Engine 및 Fixed ROM 게임판 그래픽 처리 경로 분석 근거: 원본 ROM 바이트, 6502 ASM, RAM 접근 경로, Bank 전환 및 메모리 매핑 최종 목표: 원본 ROM 없이 실행 가능한 독립 C++ 게임 로직 복원 보고서 성격: 기존 중간보고서 및 후속 분석 통합본

### 1.1 분석 목적

PART 12의 분석 범위를 다음 두 가지 실행 시스템으로 구분한다.

1. Task Execution System
   - 명령어 디스패치
   - 작업 슬롯 관리
   - 연결 레코드 관리
   - 데이터 스트림 처리
   - 산술 및 논리 연산
   - 실행 결과 생성 및 전달
2. Board Graphics Update System
   - 게임판 RAM 변경 감지
   - 변경 행 검색
   - 셀 데이터의 타일 데이터 변환
   - Bank ROM 그래픽 데이터 참조
   - Video RAM으로 데이터 복사

두 시스템은 서로 다른 실행 경로이므로 하나의 엔진으로 혼합해서 해석하지 않는다.

### 1.2 분석 원칙

- ROM 원본 바이트와 실제 6502 명령어를 최우선 근거로 사용한다.
- CPU 주소와 ASM 파일 주소를 구분한다.
- Bank ROM과 Fixed ROM의 주소 체계를 구분한다.
- Slapstic Bank 전환 상태를 반영한다.
- RAM 변수의 읽기와 쓰기 경로를 추적한다.
- 코드와 데이터가 혼재하는 영역을 구분한다.
- CONFIRMED, INFERRED, UNKNOWN을 명확하게 분리한다.
- 일반적인 테트리스 규칙을 원본 게임의 동작으로 가정하지 않는다.
- 하드웨어 에뮬레이션과 독립적인 게임 로직을 분리한다.

## 2. ROM 및 메모리 구조

### 2.1 CPU 메모리 매핑

| CPU 주소 | 메모리 영역 |
| --- | --- |
| `$0000–$0FFF` | Main RAM |
| `$1000–$1FFF` | Video RAM |
| `$2000–$2FFF` | Palette / EEPROM / POKEY |
| `$4000–$7FFF` | Banked ROM |
| `$8000–$FFFF` | Fixed ROM |

Bank1 ASM에서 주소가 `$8000` 기준으로 표시되는 경우 실제 CPU 주소는 다음과 같이 변환한다.

cpp

```cpp
CPUAddress = FileAddress - 0x4000;
```

예를 들어 ASM `$8CBE`는 CPU `$4CBE`에 해당한다.

모든 함수 호출과 RAM 접근은 실제 CPU 주소를 기준으로 관리해야 한다.

### 2.2 분석 대상 파일

| 파일 | 분석 목적 |
| --- | --- |
| bank1rom.asm | Task Engine 및 Bank1 실행 코드 |
| bank1rom.txt | Bank1 원본 ROM 바이트 |
| bank0rom.asm | Bank0 그래픽 데이터 및 실행 코드 |
| bank2rom.asm | Bank2 실행 구조 |
| bank3rom.asm | Bank3 실행 구조 |
| fixedrom.asm | Fixed ROM 함수 및 호출 관계 |
| tetris\_memory.cpp | CPU 메모리 매핑 |
| slapstic.cpp | Bank 전환 상태 |
| report\_part1\~11.md | 기존 게임 시스템 분석 |
| temp5.md | PART 12 후속 분석 기록 |

## 3. Task Engine 전체 실행 구조

### 3.1 엔진의 성격

Bank1의 Task Engine은 ROM에 저장된 데이터를 순차적으로 읽고, 명령어에 대응하는 핸들러를 실행하는 바이트코드 인터프리터 구조다.

주요 구성 요소는 다음과 같다.

- ROM 데이터 스트림
- 명령어 디스패처
- 핸들러 주소 테이블
- 10개 작업 슬롯
- 연결 레코드
- 산술 및 논리 연산부
- 변수 읽기 및 쓰기 처리부
- 상위 작업 실행 엔진
- 결과 수집 및 비교 처리부

### 3.2 명령어 디스패처

주요 주소는 `$4B6B`이다.

핵심 동작은 다음과 같다.

1. 명령어 인덱스를 2배로 변환한다.
2. `$4BB2/$4BB3`에서 핸들러 주소를 가져온다.
3. 핸들러 주소를 스택에 저장한다.
4. 데이터 스트림에서 인수를 읽는다.
5. RTS를 이용해 해당 핸들러로 진입한다.

CONFIRMED RTS 기반 간접 명령어 디스패치 구조가 확인되었다.

핸들러 테이블은 `$4BB2–$4C17`에 위치하며, 명령어 번호와 실제 기능의 전체 대응 관계는 별도 검증이 필요하다.

### 3.3 작업 슬롯

작업 슬롯은 총 10개로 확인되었다.

주요 기능은 다음과 같다.

- 슬롯 초기화
- 기존 슬롯 검색
- 검색 키 비교
- 작업 상태 검사
- 데이터 스트림 위치 관리
- 연결 작업 탐색
- 슬롯 간 연결값 변경

주요 주소는 다음과 같다.

| 주소 | 기능 |
| --- | --- |
| `$4C27–$4C3F` | 슬롯 초기화 |
| `$4C40–$4C72` | 슬롯 검색 |
| `$4C85–$4D23` | 슬롯 데이터 처리 |

### 3.4 연결 레코드

연결 레코드는 `$0E57`부터 시작하며 4바이트 단위로 관리된다.

주소 계산식:

$$
Address = \$0E57 + 4(Index-1)
$$

| 오프셋 | 기능 |
| --- | --- |
| +0 | 연결 참조값 교환 |
| +1 | 추가 레코드 데이터 |
| +2 | 데이터 스트림 위치 하위 바이트 |
| +3 | 미확정 |

중요한 점은 연결 레코드가 단순한 작업 간 참조 정보만 저장하는 것이 아니라 이전 데이터 스트림 위치를 복원하는 데도 사용된다는 사실이다.

따라서 독립 C++ 구현에서는 작업 슬롯과 연결 레코드를 별도 자료구조로 분리하는 것이 적절하다.

## 4. 데이터 스트림 및 실행 엔진

### 4.1 두 개의 독립 데이터 스트림

27차 분석에서 두 개의 독립적인 데이터 스트림이 확인되었으며, 28차 분석에서 두 스트림의 초기 ROM 주소가 동일하다는 사실이 추가로 확인되었다.

| 항목 | Stream 1 | Stream 2 |
| --- | --- | --- |
| 포인터 하위 | `$0CF7,X` | `$0CE3,X` |
| 포인터 상위 | `$0D01,X` | `$0CED,X` |
| 처리 카운터 | `$0D3D,X` | `$0D15,X` |
| 초기 위치 | `$0D33,X` | `$0D0B,X` |
| 누적값 | `$0D47–$0D5B` | `$0D1F,X`, `$0D29,X` |
| 초기 ROM 주소 | `$5010` | `$5010` |

두 스트림은 동일한 시작 주소를 사용하지만 포인터, 카운터, 누적값 및 실행 경로가 독립적이다.

29차 분석에서는 초기 헤더 처리에도 차이가 있다는 사실이 추가로 확인되었다.

- Stream 1: 초기 3바이트 검사
- Stream 2: 초기 2바이트 검사

따라서 두 스트림은 동일한 ROM 데이터를 서로 다른 방식으로 해석하는 구조일 가능성이 있다.

단, 실제 데이터 형식과 두 스트림의 기능적 차이는 아직 확정되지 않았다.

### 4.2 Stream 1 처리

주요 주소는 `$4778–$484B` 및 후속 분석에서 확인된 `$87AC–$884B`이다.

확인된 처리 과정:

1. 반복 카운터 감소
2. `$FF` 특수값 검사
3. 반복 데이터 처리
4. 데이터 위치 조정
5. 부호 확장
6. 3비트 시프트
7. 24비트 누적
8. 실행 모드별 보정
9. 기준값 및 결과값 갱신

### 4.3 Stream 2 처리

주요 주소는 `$484B–$487E` 및 `$8884–$891E`이다.

주요 변수:

- `$0D15,X`: 반복 카운터
- `$0D29,X`: 반복 제어값
- `$0D1F,X`: 부호 있는 누적값
- `$0CBB,X`: 보정 테이블 인덱스

최종적으로 `$51D2,Y` 보정 테이블을 참조하여 결과를 0\~15 범위로 제한한다.

### 4.4 상위 작업 실행 엔진

주요 함수는 `$44D6`이다.

초기에는 외부 함수 가능성이 있었지만 24\~25차 분석에서 Bank1 내부의 실제 코드가 확인되었다.

주요 기능:

- 연결 작업 확인
- 작업 상태 검사
- 실행 모드 결정
- 플레이어별 처리 상태 저장
- 데이터 스트림 포인터 설정
- 누적값 및 차이값 계산
- 연결 레코드 복원
- 작업 종료 및 정리

실행 모드는 `$0E42`를 통해 결정된다.

또한 `$4926`은 결과를 플레이어별 결과 영역에 기록하고 연결 작업이 존재하면 `$44D6`으로 실행을 전달하는 기능을 수행한다.

## 5. 산술 및 계산 엔진

### 5.1 지원 연산

| 연산 | 기능 |
| --- | --- |
| ADD | 덧셈 |
| SUB | 뺄셈 |
| AND | 비트 AND |
| OR | 비트 OR |
| XOR | 비트 XOR |
| LSR | 오른쪽 시프트 |
| ASL | 왼쪽 시프트 |
| ROR | 오른쪽 회전 |

6502의 Carry 및 Overflow 처리를 보존해야 한다.

특히 여러 바이트에 걸친 계산은 단순한 C++ 정수 연산으로 대체하면 원본과 결과가 달라질 수 있다.

### 5.2 16비트 누적

ROM 주소 `$51A2`부터 시작하는 테이블을 사용한다.

- 항목 수: 16개
- 항목 크기: 2바이트
- 인덱스: `$D9 & $0F`
- 결과: `$0C61,X`, `$0C6B,X`

계산식:

$$
V'_{16}=V_{16}+T[index]
$$

### 5.3 16비트 기준값 테이블

`$50DE–$50FF` 영역에서 17개의 16비트 기준값이 확인되었다.

주요 사용 방식:

- 인덱스를 2배로 변환
- 기준값 테이블 참조
- `$0C43,X:$0C4D,X`와 비교 및 뺄셈
- `$0DB5,X:$0DBF,X`에 결과 저장
- 새로운 기준값 갱신

테이블의 실제 값은 복원되었지만 게임 내에서 각각 어떤 의미를 갖는지는 아직 UNKNOWN이다.

### 5.4 24비트 계산

입력:

- `$0C57,X`
- `$0C61,X`
- `$0C6B,X`

결과:

- `$0C75,X`
- `$0C7F,X`
- `$0C89,X`

확인된 계산 구조:

$$
R_{24}=V_{24}-(2\times D_{16})
$$

특정 실행 모드에서는 추가적인 24비트 오른쪽 시프트가 수행된다.

### 5.5 보정 테이블

`$51D2–$5251`은 총 128바이트의 8×16 보정 테이블이다.

- 행: 8개
- 행당 항목: 16개
- 행 선택: `$D9`의 비트 3\~5
- 열 선택: 스트림 처리 진행 위치

일부 값은 부호 있는 보정값으로 해석될 가능성이 있다.

다만 정확한 수학적 의미는 실행 결과를 추가 대조해야 확정할 수 있다.

### 5.6 최종 결과 생성

`$487E–$491E`에서 두 스트림의 누적값을 결합하는 과정이 확인되었다.

주요 처리:

1. Stream 2 데이터 읽기
2. 누적값 결합
3. Overflow 제한
4. `$51D2` 테이블 보정
5. `$0CD9,X`와 결합
6. 결과를 0\~15 범위로 제한
7. 상태 비트 결합
8. `$4926`으로 결과 전달

$$
0 \le Result \le 15
$$

단, 이 4비트 결과가 실제 게임의 어떤 상태를 표현하는지는 아직 확정되지 않았다.

## 6. 게임판 그래픽 갱신 시스템

후속 분석에서 가장 중요한 확장 사항이다.

기존 Task Engine 분석과 별도로 Fixed ROM의 `$A43A`, `$9D8E`, `$D633`을 추적하면서 실제 게임판 RAM이 Video RAM으로 전달되는 경로가 확인되었다.

### 6.1 변경된 행 검색

주요 함수: `$A43A`

게임판 전체를 무조건 다시 그리는 방식이 아니라 변경 마커가 있는 행을 선택적으로 갱신한다.

확인된 처리:

1. 검색 시작 인덱스를 `$60`으로 설정한다.
2. 게임판 RAM에서 `$F1` 마커를 검사한다.
3. 마커가 발견되면 `$F0`으로 변경한다.
4. 해당 행의 셀 데이터를 변환한다.
5. Video RAM에 결과를 기록한다.
6. 다음 행으로 이동한다.

검색 범위는 다음과 같다.

| 검색 인덱스 | 행 |
| --- | --- |
| `$60` | 1 |
| `$70` | 2 |
| `$80` | 3 |
| `$90` | 4 |
| `$A0` | 5 |
| `$B0` | 6 |
| `$C0` | 7 |

한 번의 실행에서 최대 7개 위치를 검사한다.

### 6.2 셀 데이터 변환

주요 함수: `$9D8E`

입력은 12개 셀이며, 각 셀의 값을 그래픽 타일 및 속성 데이터로 변환한다.

| 원본 셀 값 | 변환 결과 |
| --- | --- |
| `$00` | `$00,$00` |
| `$01–$07` | 특수 그래픽값, `$F0` |
| `$08` | 별도 특수 그래픽값, `$F0` |
| `$09–$0F` | 특수 그래픽값, `$F0` |
| `$10–$7F` | 타일 번호 및 속성 생성 |
| `$80` 이상 | 출력 생략 |

그래픽 변환에는 다음 주소가 사용된다.

- `$6505`: 일반 타일 번호의 기준값
- `$6521`: 특수 셀 그래픽값
- `$6523`: `$08`에 해당하는 별도 그래픽값

중요한 정정 사항은 이 주소들을 단순한 Fixed ROM 상수 테이블로 취급해서는 안 된다는 점이다.

`$9D96`에서 Slapstic 관련 Bank 선택 접근이 수행되므로 실제 값은 해당 Bank 상태를 재현한 후 추출해야 한다.

### 6.3 임시 그래픽 데이터 생성

변환된 데이터는 RAM `$0100`에 저장된다.

각 출력 가능한 셀은 2바이트를 생성한다.

따라서:

$$
OutputSize=2\times ValidCellCount
$$

- 입력 검사: 12회
- 셀당 출력: 2바이트
- 최대 출력: 24바이트
- 실제 출력: 가변 길이

이전 분석에서 24바이트가 항상 생성된다고 설명했던 부분은 정정해야 한다.

24바이트는 최대 출력량이다.

### 6.4 Video RAM 목적지 주소

목적지 테이블은 `$9E86`, `$9E89`에서 확인되었다.

| 선택 인덱스 | 목적지 주소 | 구분 |
| --- | --- | --- |
| 0 | `$1288` | 일반 경로 |
| 1 | `$12B8` | 일반 경로 |
| 2 | `$1414` | 특수 경로 |

모두 Video RAM 영역인 `$1000–$1FFF`에 속한다.

일반적인 플레이어 호출에서는 `$1288`, `$12B8`이 선택된다.

특수 경로에서는 `$1414`가 선택된다.

여기서 세 번째 주소를 제3 플레이어의 화면이라고 해석해서는 안 된다. 실제 선택 조건은 `$0B`의 부호 비트에 의해 결정된다.

### 6.5 행 단위 목적지 증가

각 행의 처리 후 목적지 주소가 `$80` 증가한다.

예를 들어 인덱스 0의 경우 다음과 같다.

| 게임판 검색 인덱스 | Video RAM 목적지 |
| --- | --- |
| `$60` | `$1288` |
| `$70` | `$1308` |
| `$80` | `$1388` |
| `$90` | `$1408` |
| `$A0` | `$1488` |
| `$B0` | `$1508` |
| `$C0` | `$1588` |

이는 게임판 RAM의 행 단위 갱신과 Video RAM의 출력 주소가 연동된다는 증거다.

단, 위 주소는 CPU 메모리 주소이며 실제 화면상의 타일 좌표와는 구분해야 한다.

### 6.6 `$D633` 복사 함수의 중요한 특성

이 함수는 `$0100`에 생성된 데이터를 목적지로 복사한다.

한 번의 반복에서 2바이트를 복사하고 8비트 카운터를 감소시킨다.

여기서 중요한 6502 특성이 발견되었다.

| 초기 카운터 | 실제 반복 횟수 | 복사량 |
| --- | --- | --- |
| `$01` | 1 | 2바이트 |
| `$02` | 2 | 4바이트 |
| `$0C` | 12 | 24바이트 |
| `$00` | 256 | 512바이트 |

즉, 카운터가 0이면 복사가 발생하지 않는 것이 아니라 8비트 DEC의 순환으로 256회 반복한다.

구현 주의C++에서 다음과 같이 처리하면 원본과 동작이 달라진다.

cpp

```cpp
if (count == 0)
    return;
```

원본의 8비트 카운터 동작을 재현하거나, 정상 실행에서 0이 전달되지 않는다는 것을 먼저 증명해야 한다.

현재 정상 게임에서 0이 실제로 전달되는지는 UNKNOWN이다.

## 7. 통합 실행 구조

현재까지 확인한 두 시스템을 종합하면 다음과 같이 구분할 수 있다.

A. Task Execution System

ROM 데이터 스트림 `$5010`

명령어 디스패처 `$4B6B`

Stream 1

`$0CF7:$0D01`

24비트 누적

Stream 2

`$0CE3:$0CED`

보정 및 누적

상위 실행 엔진 `$44D6`

최종 결과 생성 및 `$4926` 기록

B. Board Graphics Update System

게임판 RAM

`$A43A` — 변경 행 검색

`$9D8E` — 12개 셀 검사 및 변환

Bank ROM 그래픽 데이터 참조

RAM `$0100` — 변환 데이터

`$D633` — 2바이트 단위 복사

Video RAM

`$1288`, `$12B8`, `$1414` 및 행별 목적지

위 두 시스템이 실제 게임 실행에서 어떤 호출 관계로 연결되는지는 추가 검증 대상이다. 현재 확인된 사실만으로 Task Engine이 게임판 갱신을 직접 담당한다고 결론 내리지는 않는다.

## 8. RAM 변수 통합 관리

주요 변수의 확인된 기능을 통합하면 다음과 같다.

| RAM 주소 | 기능 |
| --- | --- |
| `$0C25,X` | 작업 상태 및 실행 모드 관련 |
| `$0C2F,X` | 데이터 진행 카운터 하위 |
| `$0C39,X` | 데이터 진행 카운터 상위 |
| `$0C43,X` | 비교 기준값 |
| `$0C57,X` | 다중 바이트 계산값 |
| `$0C61,X` | 16비트 계산값 하위 |
| `$0C6B,X` | 16비트 계산값 상위 |
| `$0C75,X` | 24비트 결과 하위 |
| `$0C7F,X` | 24비트 결과 중간 |
| `$0C89,X` | 24비트 결과 상위 |
| `$0CBB,X` | 보정 테이블 인덱스 |
| `$0CD9,X` | 결과 범위 제한값 |
| `$0CE3/$0CED` | Stream 2 포인터 |
| `$0CF7/$0D01` | Stream 1 포인터 |
| `$0D15,X` | Stream 2 카운터 |
| `$0D3D,X` | Stream 1 카운터 |
| `$0D47–$0D5B` | Stream 1 누적값 |
| `$0D1F,X` | Stream 2 누적값 |
| `$0DA1,X` | 상태 비트 |
| `$0DC9,X` | 연결 레코드 참조 |
| `$0E19,X` | 연산값 |
| `$0E23,X` | 연산 결과 복사본 |
| `$0E2D,X` | 연결 작업 인덱스 |
| `$0E40–$0E54` | 플레이어별 결과 및 상태 |
| `$0E42` | 실행 모드 |
| `$0E57–` | 연결 레코드 영역 |

주의할 점은 RAM 주소의 사용 방식이 확인되었다고 해서 그 변수가 게임 내에서 어떤 객체를 의미하는지까지 확정된 것은 아니라는 점이다.

## 9. 분석 결과 분류

### 9.1 CONFIRMED

원본 ASM과 ROM 바이트를 근거로 확인된 사항이다.

Task Engine

- RTS 기반 명령어 디스패치
- 핸들러 주소 테이블
- 10개 작업 슬롯
- 4바이트 연결 레코드
- 데이터 스트림 위치 복원
- 산술 및 논리 연산
- 16비트 카운터
- 두 개의 독립 데이터 스트림
- 16비트 및 24비트 계산
- 테이블 기반 보정
- `$44D6` 상위 작업 실행
- `$4926` 결과 기록

ROM 데이터

- `$50DE` 17개 기준값
- `$51A2` 16개 누적값
- `$51C2` 16바이트 카운터 테이블
- `$51D2` 8×16 보정 테이블
- 두 스트림의 초기 주소 `$5010`

게임판 그래픽

- `$A43A` 변경 행 검색
- `$F1` 갱신 마커
- `$9D8E` 12개 셀 검사
- `$0100` 임시 그래픽 데이터
- `$1288`, `$12B8`, `$1414` 목적지
- Video RAM 영역으로의 출력
- `$D633` 2바이트 단위 복사
- 8비트 카운터의 0값 순환 특성
- Slapstic Bank 전환 접근

### 9.2 INFERRED

추가 실행 추적이 필요한 사항이다.

- 두 스트림의 정확한 기능적 차이
- 24비트 계산값의 수학적 의미
- Task Engine과 실제 게임 객체의 대응 관계
- 플레이어별 계산 결과의 게임상 의미
- 연결 레코드의 전체 상태 전이
- Task Engine과 게임판 데이터의 관계
- 그래픽 변환값의 실제 타일 의미

### 9.3 UNKNOWN

아직 확정되지 않은 사항이다.

1. `$5010–$50DD` 데이터의 완전한 레코드 형식
2. 모든 명령어의 인수 형식
3. `$5008–$500F` 전체 필드의 의미
4. 기준값 및 보정 테이블의 수학적 의미
5. 연결 레코드 네 번째 바이트
6. 최종 4비트 결과와 실제 게임 상태의 대응
7. `$6505`, `$6521`, `$6523`의 실제 Bank별 데이터값
8. `$D633`에 0이 전달되는 정상 실행 조건
9. 그래픽 목적지 주소와 실제 화면 좌표의 대응
10. 그래픽 데이터와 블록 생성 알고리즘의 관계
11. Task Engine과 충돌 판정 및 라인 삭제의 관계

## 10. 기존 PART 1\~11과의 통합 관계

| 기존 보고서 | PART 12 통합 분석과의 관계 |
| --- | --- |
| PART 1 | ROM 및 메모리 구조 |
| PART 2 | 실제 게임 알고리즘 복원 |
| PART 3 | 게임판 RAM 및 그래픽 갱신 |
| PART 4 | 게임 모드 및 종료 조건 |
| PART 5 | EEPROM 및 하이스코어 |
| PART 6 | 전체 게임 실행 흐름 |
| PART 7 | Game Engine |
| PART 8 | Tetromino 및 RNG |
| PART 9 | 점수, 레벨 및 속도 |
| PART 10 | 모드 및 초기화 |
| PART 11 | 이벤트 큐 및 작업 실행 |
| PART 12 | Task Engine, 데이터 스트림, 그래픽 갱신 |

PART 12는 기존 분석을 대체하지 않는다.

특히 PART 11의 이벤트 큐와 PART 12의 Task Engine은 실행 계층을 구분해야 한다.

또한 게임판 그래픽 갱신 경로는 PART 3의 게임판 데이터 분석 및 PART 11의 Video RAM 분석과 연결한다.

## 11. 독립 C++ 구현 방향

기존 MYAPP\_02의 하드웨어 구현을 유지하면서 게임 로직을 독립적으로 복원하는 방향으로 진행한다.

### 11.1 권장 모듈 구조

text

```text
MYAPP_02/
 ├── cpu/
 │    └── cpu6502
 │
 ├── memory/
 │    └── tetris_memory
 │
 ├── hardware/
 │    ├── slapstic
 │    ├── video
 │    ├── pokey
 │    └── eeprom
 │
 ├── game/
 │    ├── task_engine
 │    ├── task_dispatcher
 │    ├── task_slots
 │    ├── task_links
 │    ├── data_stream
 │    ├── arithmetic_engine
 │    ├── board_state
 │    └── board_graphics
 │
 └── tests/
      ├── test_task_engine
      ├── test_data_stream
      ├── test_arithmetic
      └── test_board_graphics
```

### 11.2 구현 우선순위

| 우선순위 | 모듈 | 구현 목표 |
| --- | --- | --- |
| 1 | Arithmetic Engine | 6502 Carry 및 다중 바이트 연산 |
| 2 | Data Stream | 포인터, 카운터, 반복 데이터 |
| 3 | Task Dispatcher | 명령어와 핸들러 연결 |
| 4 | Task Slots | 10개 작업 슬롯 관리 |
| 5 | Task Links | 연결 레코드 관리 |
| 6 | Board Graphics | 셀 변환 및 Video RAM 출력 |
| 7 | Game Integration | 실제 게임 로직과 연결 |

### 11.3 구현 검증 원칙

각 모듈은 원본 6502 실행 결과와 비교해야 한다.

특히 다음 항목은 반드시 테스트해야 한다.

- 8비트 오버플로
- Carry 및 Borrow
- 부호 확장
- 16비트 및 24비트 계산
- 0값 카운터 순환
- ROM Bank 전환
- 데이터 스트림 포인터 복원
- 가변 길이 그래픽 데이터 복사

C++에서 편의상 연산을 단순화하지 않고 원본의 실제 동작을 보존해야 한다.

## 12. 다음 분석 계획

이번 통합 분석 이후에는 다음 순서로 진행하는 것이 합리적이다.

### 우선순위 1. Bank ROM 그래픽 데이터 완전 복원

현재 후속 분석의 마지막 단계에서 미완료로 남은 작업이다.

- `$9D96` Bank 전환 순서 추적
- `$6505`가 속한 실제 Bank 확인
- `$6521`, `$6523`의 Bank별 데이터 추출
- Bank0\~3 ASM과 ROM 바이트 대조
- 게임판 셀 값별 변환 결과표 작성
- `$D633` 0회 인수 발생 조건 확인

### 우선순위 2. Task Engine 데이터 스트림 역해석

- `$5010–$50DD` 전체 레코드 분석
- Stream 1의 헤더 및 본문 복원
- Stream 2의 헤더 및 본문 복원
- `$FF` 특수값 처리 규칙 확정
- 포인터 이동 규칙 비교
- 실제 계산 결과 재현

### 우선순위 3. 그래픽과 게임판 데이터 연결

- `$9D8E` 변환 테이블 전체 복원
- Video RAM 주소와 화면 좌표 연결
- `$89B7` 그래픽 출력 경로와 비교
- 게임판 변경 마커 발생 경로 추적
- 게임판 RAM과 그래픽 갱신 호출 관계 확인

### 우선순위 4. 실제 게임 로직과 통합

다음 기능을 순차적으로 연결한다.

1. 게임 시작 및 초기화
2. Tetromino 생성
3. 블록 이동
4. 블록 회전
5. 충돌 판정
6. 블록 고정
7. 라인 삭제
8. 점수 및 레벨 변경
9. 게임 오버
10. 퍼즐 모드 및 게임 완료

### 우선순위 5. 독립 C++ 구현 및 검증

- 원본 ROM 실행 결과와 C++ 결과 비교
- Bank 전환 상태 검증
- RAM 상태 변화 비교
- Video RAM 출력 비교
- 프레임 단위 실행 결과 검증

기존 6502 CPU, 메모리 매핑, Slapstic, Video, Audio, EEPROM 및 입력 시스템은 유지한다.

MAME 전체 소스나 프레임워크를 가져오는 방식은 사용하지 않는다.

## 13. 최종 결론

이번 통합 분석을 통해 PART 12의 범위는 기존 Bank1 Task Engine 내부 구조 분석에서 실제 게임판 그래픽 갱신 경로까지 확장되었다.

가장 중요한 분석 성과는 다음과 같다.

1. Bank1 ROM의 RTS 기반 바이트코드 인터프리터 구조 복원
2. 10개 작업 슬롯 및 연결 레코드 관리 구조 확인
3. 독립적인 두 데이터 스트림의 실행 경로 확인
4. 16비트 및 24비트 계산 엔진 복원
5. ROM 내 기준값 및 보정 테이블의 실제 데이터 복원
6. 상위 작업 실행 엔진 `$44D6`과 결과 전달 함수 `$4926` 확인
7. 게임판 변경 행을 선택적으로 갱신하는 `$A43A` 확인
8. 12개 셀을 그래픽 데이터로 변환하는 `$9D8E` 확인
9. Bank ROM을 이용한 그래픽 데이터 참조 구조 확인
10. Video RAM 목적지 주소 `$1288`, `$12B8`, `$1414` 확인
11. `$D633`의 8비트 카운터 동작과 0값 순환 문제 확인

현재 분석 수준에 대한 최종 판단은 다음과 같다.

Task Engine의 실행 구조와 계산 구조는 상당 부분 복원되었다. 또한 게임판 RAM에서 Video RAM으로 이어지는 그래픽 갱신 경로도 구체적으로 확인되었다.

그러나 아직 Task Engine의 최종 계산 결과가 실제 테트리스 게임 규칙에서 어떤 역할을 수행하는지, 그리고 그래픽 갱신 경로가 블록 이동 및 라인 삭제와 어떤 호출 관계를 갖는지는 완전히 확정되지 않았다.

따라서 앞으로는 단순히 ROM 코드를 더 많이 역어셈블하는 것보다, 실제 Bank 상태, ROM 데이터, RAM 변화, 게임판 상태 및 Video RAM 출력을 하나의 실행 경로로 연결하여 검증하는 것이 중요하다.

최종 목표는 원본 Atari Tetris 1988의 동작을 추측이나 일반적인 테트리스 규칙에 의존하지 않고, ROM에서 확인한 동작만으로 독립적인 C++ 게임 로직으로 복원하는 것이다.


====================================================================

## PART 12 후속 분석 — 1차: Slapstic Bank 전환 및 그래픽 데이터 접근

지정 커밋 `023a6d65fa17c94e741ea655d5df50f0d9954c96`을 기준으로 분석을 이어갔습니다.

이번에는 보고서의 미확정 항목 중 가장 중요한 `$9D8E`의 Bank 전환 순서를 실제 6502 명령어와 `slapstic.cpp`의 상태 전이 로직으로 대조했습니다.

### 1. `$9D8E`의 첫 번째 Bank 전환

다음 접근 순서가 확인됩니다.

asm

```asm
lda L6000
lda $7546
lda $6090
lda $7542
lda $7543
lda $7554
```

기존 `Slapstic::access()`의 BIT\_LOAD 및 BIT\_SET 상태 전이와 대조하면 다음과 같습니다.

| 접근 | 동작 |
| --- | --- |
| `$6000` | Slapstic 활성화 |
| `$7546` | Bitwise Banking 시작 |
| `$6090` | Bank 비트 변경 시작 |
| `$7542` | Bank bit 1 제거 |
| `$7543` | Bank bit 0 제거 |
| `$7554` | Bank 전환 확정 |

초기 Bank 3에서 Bank 0으로 전환됩니다.

### 2. 별도 그래픽 초기화 경로

다른 Fixed ROM 루틴에서는 다음 접근이 확인됩니다.

asm

```asm
lda L6000
lda $7547
lda $60B0
lda $7541
lda $7543
lda $7555
```

동일한 상태 전이 로직으로 계산하면 다음과 같습니다.

- 초기 Bank: 3
- `$7541`: bit 0 설정
- `$7543`: bit 0 제거
- `$7555`: Bank 전환 확정

최종 Bank는 2입니다.

따라서 그래픽 관련 CPU 주소 `$6505` 등이 항상 같은 ROM 데이터를 가리킨다고 가정하면 안 됩니다.

### 3. 중요한 정정 및 추가 확인

두 번째 경로는 앞선 Bank 2 판정을 그대로 확정하면 안 됩니다.

`$7541`, `$7543`의 조합은 기존 Bank의 bit 0을 제거합니다. 따라서 이전 Bank 상태에 따라 Bank 0 또는 Bank 2가 됩니다.

즉, 정확한 판정에는 해당 함수 진입 직전의 Bank 상태도 필요합니다.

또한 `$9D8E`에서는 Bank 전환 후 `$6505`, `$6521`, `$6523`을 읽는다는 사실을 확인했습니다.

원본 코드 근거:

- [fixedrom.asm](<https://github.com/thehylee/MYAPP_02/blob/023a6d65fa17c94e741ea655d5df50f0d9954c96/fixedrom.asm?utm_source=chatgpt.com>)
- [slapstic.cpp](<https://github.com/thehylee/MYAPP_02/blob/023a6d65fa17c94e741ea655d5df50f0d9954c96/slapstic.cpp?utm_source=chatgpt.com>)
- [bank2rom.asm](<https://github.com/thehylee/MYAPP_02/blob/023a6d65fa17c94e741ea655d5df50f0d9954c96/bank2rom.asm?utm_source=chatgpt.com>)

## 4. `$D633`의 0 카운터 문제

추가로 호출부와 복사 함수를 연결해 중요한 조건을 확인했습니다.

`$9D8E`에서 출력 가능한 셀마다 X를 2씩 증가시키고, 마지막에 다음을 실행합니다.

asm

```asm
txa
jsr LD633
```

따라서 전달되는 카운터는 다음과 같습니다.

$$
Count = 2 \times ValidCellCount
$$

12개 셀이 모두 출력 제외 대상이라면 X는 0이 됩니다.

`$D633`은 이 경우 256회 반복하는 구조입니다. 다만 정상 게임에서 이러한 행이 발생하는지는 아직 검증되지 않았습니다.

GitHub

+1

## 5. 다음 분석 작업

이어서 다음 순서로 진행하겠습니다.

1. Bank0\~3의 `$6505`, `$6521`, `$6523` 실제 바이트 추출.
2. 각 Bank의 그래픽 데이터 차이 비교.
3. `$9D8E`의 12개 셀 전체 변환표 작성.
4. `$D633`의 0 카운터 발생 가능성 검증.
5. `$1288`, `$12B8`, `$1414`의 실제 화면 좌표 대응.

현재 결론: 그래픽 변환 과정에서 Slapstic Bank 상태가 데이터 해석에 직접 영향을 준다는 사실을 확인했습니다. 다음은 실제 Bank ROM 바이트를 추출해 변환표를 완성하는 단계입니다.


## PART 12 후속 분석 — 2차: 그래픽 변환 및 Video RAM 복사

지정 커밋의 `fixedrom.asm`에서 `$9D8E`, `$A43A`, `$D633`을 실제 명령어 기준으로 연결했습니다.

### 1. `$9D8E` 그래픽 변환 규칙

CONFIRMED12개 셀을 순회하면서 각 셀의 원본 데이터를 다음과 같이 처리합니다.

| 원본 데이터 | 처리 |
| --- | --- |
| `$00` | 출력 첫 바이트 0 |
| `$01–$07` | `$6521` 참조 |
| `$08` | `$6523` 참조, 결과가 0이면 `$6521` |
| 상위 4비트가 0이 아닌 값 | `$6505 + (값 & $0F)` |
| `$80–$FF` | 출력 생략 |

출력 데이터는 `$0100,X`에 2바이트 단위로 기록합니다.

근거: `$9D8E–$9DF1`.

GitHub

+1

### 2. `$D633` 복사 알고리즘

CONFIRMEDasm

```asm
LD633:
    sta $04
    sty $06
    ldy #$00
LD639:
    lda ($00),y
    sta ($02),y
    iny
    lda ($00),y
    sta ($02),y
    iny
    dec $04
    bne LD639
    ldy $06
    rts
```

동작은 다음과 같습니다.

- `$0000–$0001`: 원본 주소
- `$0002–$0003`: 목적지 주소
- `$04`: 복사할 2바이트 단위 개수
- `$0100`: `$9D8E`가 생성한 그래픽 데이터

즉, 복사 크기는 `A × 2 bytes`입니다.

GitHub

중요한 정정: 이전 답변에서 `$D633`에 전달되는 카운터를 잘못 설명했습니다. `$9D8E`는 `TXA / LSR / TAX`를 실행하므로 실제 전달값은 유효 셀 수입니다.

### 3. 카운터 0의 문제

`$D633`은 카운터가 0이어도 종료하지 않습니다.

8비트 DEC 연산으로 인해 256회 반복합니다.

따라서 `$9D8E`에서 유효 셀이 하나도 없는 경우 문제가 발생할 수 있습니다. 다만 정상 게임에서 해당 조건이 가능한지는 추가 검증이 필요합니다.

### 4. 다음 분석 대상

| 우선순위 | 대상 |
| --- | --- |
| 1 | `$6505`, `$6521`, `$6523`의 Bank별 실제 데이터 |
| 2 | `$9D8E` 입력 포인터 `$1F`, Y의 생성 경로 |
| 3 | `$A43A`에서 라인 삭제 후 `$9D8E` 호출 조건 |
| 4 | `$D633` 목적지 주소와 Video RAM 실제 매핑 |
| 5 | `$D633` 카운터 0 발생 가능성 |

관련 파일:

- [fixedrom.asm](<https://github.com/thehylee/MYAPP_02/blob/023a6d65fa17c94e741ea655d5df50f0d9954c96/fixedrom.asm?utm_source=chatgpt.com>)
- [tetris\_video.cpp](<https://github.com/thehylee/MYAPP_02/blob/023a6d65fa17c94e741ea655d5df50f0d9954c96/tetris_video.cpp?utm_source=chatgpt.com>)
- [tile\_decoder.cpp](<https://github.com/thehylee/MYAPP_02/blob/023a6d65fa17c94e741ea655d5df50f0d9954c96/tile_decoder.cpp?utm_source=chatgpt.com>)

다음은 Bank별 그래픽 데이터 추출과 실제 타일 코드 대응 관계 복원으로 진행하겠습니다.



맞습니다. 이 부분은 분석 기준을 바로잡아야 합니다.

Atari Tetris 1988 원본은 CPU ROM과 Graphics ROM이 물리적으로 분리되어 있습니다.

확인 대상:

- [136066-1100.c — CPU ROM](<https://github.com/thehylee/MYAPP_02/blob/main/136066-1100.c?utm_source=chatgpt.com>)
- [136066-1101.c — Graphics ROM](<https://github.com/thehylee/MYAPP_02/blob/main/136066-1101.c?utm_source=chatgpt.com>)

## 분석 기준 수정

| 구분 | 담당 영역 |
| --- | --- |
| CPU ROM | 6502 명령어, 게임 규칙, 그래픽 데이터 참조 인덱스 |
| Graphics ROM | 실제 그래픽 패턴 데이터 |
| Slapstic | CPU ROM Bank 전환 |
| Video RAM | 화면 출력용 타일 데이터 |
| Tile Decoder | Graphics ROM 패턴을 화면 픽셀로 변환 |

따라서 앞서 분석한 `$6505`, `$6521`, `$6523`을 Graphics ROM의 실제 바이트 주소로 간주해서는 안 됩니다.

이 주소들은 CPU 주소 공간의 참조 지점이며, Graphics ROM과의 연결은 별도로 확인해야 합니다.

## PART 12 분석 방향 변경

다음 작업은 다음 순서로 진행해야 합니다.

1. CPU ROM과 Graphics ROM의 실제 크기 및 영역 확인.
2. Graphics ROM의 타일 데이터 인코딩 방식 확인.
3. CPU ROM의 타일 인덱스와 Graphics ROM 데이터 연결.
4. Slapstic Bank 전환과 그래픽 ROM 선택의 관계 확인.
5. MYAPP\_02의 `tile_decoder.cpp`와 원본 그래픽 데이터 비교.

중요: 앞으로 CPU ROM의 주소와 Graphics ROM의 물리적 오프셋을 엄격하게 구분하겠습니다.

현재 확인한 두 GitHub 파일은 소스 코드 형식이므로, 실제 ROM 크기와 바이트 배열 선언 및 그래픽 영역 배치는 추가로 대조해야 합니다.



## PART 12 후속 분석 — 3차: CPU ROM과 Graphics ROM 실제 데이터 대조

이번에는 두 원본 ROM의 C 배열과 MYAPP\_02의 ROM 로더 및 타일 디코더를 대조했습니다.

### 1. 원본 ROM 파일 구조

CONFIRMED| 파일 | 원본 파일명 | 크기 | 용도 |
| --- | --- | --- | --- |
| `136066-1100.c` | `136066-1100.45f` | 65,536 bytes | CPU ROM |
| `136066-1101.c` | `136066-1101.35a` | 65,536 bytes | Graphics ROM |

두 파일 모두 독립적인 `rawData[65536]` 배열입니다.

GitHub

+1

### 2. Graphics ROM 데이터 구조

Graphics ROM 시작 부분을 확인했습니다.

| 오프셋 | 데이터 | 관찰 결과 |
| --- | --- | --- |
| `$0000–$001F` | `00` 반복 | 첫 번째 타일 |
| `$0020–$003F` | `11` 반복 | 두 번째 타일 |
| `$0040–$005F` | `22` 반복 | 세 번째 타일 |
| `$0060–$007F` | `33` 반복 | 네 번째 타일 |
| `$0080–$009F` | `44` 반복 | 다섯 번째 타일 |

이 구조는 32바이트 단위의 8×8 타일 데이터와 일치합니다.

구조 일치$$
TileOffset = TileIndex \times 32
$$

GitHub

+1

### 3. 기존 TileDecoder 구현 검증

현재 `tile_decoder.cpp`는 다음 방식입니다.

cpp

```cpp
const size_t offset = tileIndex * 32;
const uint8_t* src = m_rom.data() + offset;

for (int i = 0; i < 32; ++i)
{
    output[i * 2]     = (src[i] >> 4) & 0x0F;
    output[i * 2 + 1] = src[i] & 0x0F;
}
```

Graphics ROM의 상위 니블과 하위 니블을 각각 픽셀로 변환합니다.

현재 확인한 ROM 시작 데이터와 일치합니다. 다만 전체 그래픽 데이터에 대한 픽셀 배치 및 색상 검증은 추가로 필요합니다.

GitHub

### 4. CPU ROM과 Graphics ROM의 관계

여기서 중요한 구조적 결론이 나옵니다.

CPU ROM — 136066-1100.45f

6502 명령어 / 게임 데이터 / Video RAM 기록

Video RAM

타일 코드 + 색상 그룹

Graphics ROM — 136066-1101.35a

타일 패턴 데이터

TileDecoder → Palette → Framebuffer

`slapstic`은 CPU 주소 공간의 Bank 전환 장치입니다. Graphics ROM의 물리적 Bank 전환과 동일시하면 안 됩니다.

기존 구현에서도 CPU ROM과 Graphics ROM은 별도로 로드됩니다.

GitHub

+2

### 5. 다음 작업

다음 분석은 Graphics ROM 전체를 대상으로 진행하는 것이 좋겠습니다.

1. 65,536바이트 전체를 32바이트 단위로 분할.
2. 총 2,048개 타일의 데이터 분포 확인.
3. 중복 타일 및 빈 타일 분류.
4. 각 타일의 실제 픽셀 패턴 확인.
5. CPU ROM에서 사용하는 타일 코드와 Graphics ROM 인덱스 연결.
6. 실제 게임판 블록의 타일 코드 대응표 작성.

현재 결론: 기존 `TileDecoder`의 32바이트 단위 및 니블 분리 방식은 ROM 시작 부분과 일치합니다. 이제 Graphics ROM 전체와 CPU ROM의 타일 코드 참조를 연결하는 것이 PART 12의 다음 핵심 작업입니다.

참고 파일:

- [CPU ROM](<https://github.com/thehylee/MYAPP_02/blob/main/136066-1100.c?utm_source=chatgpt.com>)
- [Graphics ROM](<https://github.com/thehylee/MYAPP_02/blob/main/136066-1101.c?utm_source=chatgpt.com>)
- [TileDecoder](<https://github.com/thehylee/MYAPP_02/blob/main/tile_decoder.cpp?utm_source=chatgpt.com>)
- [Video renderer](<https://github.com/thehylee/MYAPP_02/blob/main/tetris_video.cpp?utm_source=chatgpt.com>)



## PART 12 후속 분석 — 4차: Graphics ROM 디코딩 구조 확정

이번 분석에서는 원본 Graphics ROM, 기존 `TileDecoder`, Video RAM 구조를 MAME의 실제 그래픽 디코딩 정의와 대조했습니다.

CONFIRMED 기존 TileDecoder의 기본 디코딩 방식은 원본 하드웨어와 일치합니다.

### 1. Graphics ROM의 실제 구조

원본 파일 `136066-1101.35a`:

- 크기: 65,536 bytes
- 타일 크기: 8 × 8 pixels
- 픽셀당: 4 bits
- 타일당: 32 bytes
- 전체: 2,048 tiles

$$
65536 / 32 = 2048
$$

MAME에서도 `gfx_8x8x4_packed_msb` 방식으로 정의되어 있습니다.

GitHub

+1

### 2. 픽셀 디코딩 방식

ROM의 한 바이트는 두 픽셀을 표현합니다.

cpp

```cpp
pixel0 = (src[i] >> 4) & 0x0F;
pixel1 = src[i] & 0x0F;
```

Atari Tetris Arcade from 1988\! | Retro Video Gaming

따라서 기존 `tile_decoder.cpp`의 니블 분리 방식은 유지해도 됩니다.

### 3. Video RAM 구조도 일치

MAME의 원본 메모리 정의와 비교한 결과입니다.

| 항목 | 구조 |
| --- | --- |
| Video RAM | `$1000–$1FFF` |
| 타일 데이터 | 2 bytes |
| 타일 번호 | 11 bits |
| 팔레트 그룹 | 4 bits |
| 타일맵 | 64 × 32 |
| 전체 타일 수 | 2,048 |
| 실제 화면 | 336 × 240 |

타일 번호 계산:

cpp

```cpp
code = videoram[offset]
     | ((videoram[offset + 1] & 0x07) << 8);

color = (videoram[offset + 1] >> 4) & 0x0F;
```

기존 `tetris_video.cpp`와 MAME의 `get_tile_info()`가 일치합니다.

GitHub

+1

### 4. CPU ROM과 Graphics ROM의 관계

CPU ROM — 136066-1100.45f

게임 로직 및 Video RAM 기록

Video RAM — 2,048개 타일 엔트리

11비트 타일 번호 + 4비트 팔레트

Graphics ROM — 136066-1101.35a

2,048개 그래픽 패턴

TileDecoder → Palette → Framebuffer

Slapstic은 CPU ROM의 Bank 전환에 관여하며 Graphics ROM의 타일 인덱스를 전환하는 장치가 아닙니다.

### 5. 다음 분석: 실제 게임 타일 추적

이제 중요한 작업은 실제 게임에서 사용하는 타일 번호를 확인하는 것입니다.

| 순서 | 분석 내용 |
| --- | --- |
| 1 | CPU ROM의 Video RAM 기록 명령어 전수 조사 |
| 2 | 타일 번호 생성 및 변경 경로 추적 |
| 3 | 블록 7종의 실제 그래픽 타일 번호 추출 |
| 4 | 숫자, 문자, 메뉴, 배경 타일 분류 |
| 5 | Graphics ROM 전체 타일 인덱스 대응표 작성 |
| 6 | 실제 게임 화면과 독립 C++ 렌더링 결과 비교 |

현재 결론: ROM 로딩, 4bpp 타일 디코딩, 타일 번호 추출 및 팔레트 그룹 계산은 MAME의 하드웨어 정의와 일치합니다. 기존 구현을 수정하기보다는 실제 게임 데이터의 대응 관계를 복원하는 단계로 넘어가겠습니다.

참고:

- [CPU ROM](<https://github.com/thehylee/MYAPP_02/blob/main/136066-1100.c?utm_source=chatgpt.com>)
- [Graphics ROM](<https://github.com/thehylee/MYAPP_02/blob/main/136066-1101.c?utm_source=chatgpt.com>)
- [TileDecoder](<https://github.com/thehylee/MYAPP_02/blob/main/tile_decoder.cpp?utm_source=chatgpt.com>)
- [MAME Atari Tetris 하드웨어 정의](<https://github.com/mamedev/mame/blob/master/src/mame/atari/atetris.cpp?utm_source=chatgpt.com>)



## PART 12 후속 분석 — 5차: Video RAM과 Graphics ROM 연결 검증

이번 단계에서는 실제 `fixedrom.asm`, `136066-1100.c`, `136066-1101.c` 및 C++ 렌더러를 대조했습니다.

### 1. 하드웨어 메모리 구조

CONFIRMEDMAME의 하드웨어 메모리 맵과 일치합니다.

| CPU 주소 | 크기 | 기능 |
| --- | --- | --- |
| `$0000–$0FFF` | 4KB | Program RAM |
| `$1000–$1FFF` | 4KB | Video RAM |
| `$2000–$20FF` | 256B | Palette RAM |
| `$4000–$7FFF` | 16KB | Banked CPU ROM |
| `$8000–$FFFF` | 32KB | Fixed CPU ROM |

Video RAM은 2바이트씩 2,048개 타일 엔트리로 구성됩니다.

GitHub

+1

### 2. 실제 타일 번호 계산

원본 하드웨어와 현재 C++ 구현이 일치합니다.

cpp

```cpp
uint16_t code =
    videoram[offset] |
    ((videoram[offset + 1] & 0x07) << 8);

uint8_t color =
    (videoram[offset + 1] >> 4) & 0x0F;
```

- 타일 번호: 11비트
- 팔레트 그룹: 4비트
- 타일 인덱스: 0\~2047

GitHub

+1

### 3. Graphics ROM 연결

CONFIRMED실제 Graphics ROM의 데이터는 다음과 같이 연결됩니다.

$$
ROMOffset = TileCode \times 32
$$

$$
Pixel(x,y) = ROM[ROMOffset + 4y + \lfloor x/2 \rfloor]
$$

짝수 X는 상위 니블, 홀수 X는 하위 니블입니다.

현재 `tile_decoder.cpp`의 구현과 일치합니다.

GitHub

+2

### 4. 현재까지 검증된 전체 연결

136066-1100.45f

CPU ROM / 6502

CPU 주소 `$1000–$1FFF`

Video RAM / 2,048개 엔트리

136066-1101.35a

Graphics ROM / 2,048개 타일

TileDecoder → Palette → Framebuffer

## 5. 다음 작업: 실제 게임 타일 번호 복원

아직 해결하지 못한 핵심은 실제 게임에서 사용하는 타일 번호의 출처입니다.

다음에는 다음 작업을 진행해야 합니다.

1. Fixed ROM 전체의 Video RAM 쓰기 명령어 조사.
2. Bank0\~3의 Video RAM 쓰기 명령어 조사.
3. `$9D8E`에서 생성하는 그래픽 데이터와 Video RAM 목적지 연결.
4. 게임판의 빈 셀, 블록, 테두리, 숫자 및 문자의 타일 번호 추출.
5. Graphics ROM의 실제 타일 이미지와 대조.

참고 소스:

- [fixedrom.asm](<https://github.com/thehylee/MYAPP_02/blob/main/fixedrom.asm?utm_source=chatgpt.com>)
- [bank0rom.asm](<https://github.com/thehylee/MYAPP_02/blob/main/bank0rom.asm?utm_source=chatgpt.com>)
- [bank1rom.asm](<https://github.com/thehylee/MYAPP_02/blob/main/bank1rom.asm?utm_source=chatgpt.com>)
- [bank2rom.asm](<https://github.com/thehylee/MYAPP_02/blob/main/bank2rom.asm?utm_source=chatgpt.com>)
- [bank3rom.asm](<https://github.com/thehylee/MYAPP_02/blob/main/bank3rom.asm?utm_source=chatgpt.com>)

현재 결론: CPU ROM → Video RAM → Graphics ROM → 픽셀 변환의 하드웨어 구조는 확인했습니다. 다음 핵심은 실제 게임 규칙이 어떤 타일 번호를 어떤 화면 위치에 기록하는지 복원하는 것입니다.

기존 에뮬레이터는 수정하지 않고 분석을 계속하겠습니다.



## PART 12 후속 분석 — 6차: 실제 Video RAM 기록 경로

이번 단계에서는 `fixedrom.asm`의 초기화 명령어와 MYAPP\_02의 메모리 쓰기 및 렌더링 코드를 대조했습니다.

### 1. Video RAM의 실제 크기와 구조

CONFIRMEDAtari Tetris의 하드웨어 메모리 맵은 다음과 같습니다.

| CPU 주소 | 크기 | 용도 |
| --- | --- | --- |
| `$0000–$0FFF` | 4KB | Program RAM |
| `$1000–$1FFF` | 4KB | Playfield RAM |
| `$2000–$20FF` | 256B | Palette RAM |
| `$2400–$25FF` | 512B | EEPROM |
| `$4000–$7FFF` | 16KB | Banked CPU ROM |
| `$8000–$FFFF` | 32KB | Fixed CPU ROM |

Video RAM의 구조는 다음과 같습니다.

$$
4096 / 2 = 2048 \text{ entries}
$$

$$
2048 = 64 \times 32
$$

이 구조는 MAME의 `video_start()`와 일치합니다.

GitHub

+1

### 2. Fixed ROM의 초기화 코드

`fixedrom.asm`의 `$8032` 루틴에서 Video RAM 전체를 초기화합니다.

asm

```asm
L8032:
    sta $1000,x
    sta $1100,x
    sta $1200,x
    ...
    sta $1F00,x
    inx
    bne L8032
```

256회 반복하면서 `$1000–$1FFF` 전체를 0으로 초기화합니다.

이는 Video RAM이 4KB라는 사실을 원본 CPU 명령어로 확인하는 근거입니다.

GitHub

### 3. 현재 C++ 렌더러와 비교

현재 `tetris_video.cpp`의 다음 계산은 하드웨어 타일맵 구조와 일치합니다.

cpp

```cpp
int tileX = (tileIndex % 64) * 8;
int tileY = (tileIndex / 64) * 8;
```

또한 MAME의 타일 번호 및 팔레트 추출 방식도 동일합니다.

cpp

```cpp
code = videoram[offset]
     | ((videoram[offset + 1] & 0x07) << 8);

color = (videoram[offset + 1] >> 4) & 0x0F;
```

GitHub

+1

### 4. 실제 CPU 메모리 쓰기와 Dirty Tile 연결

CONFIRMED`tetris_memory.cpp`의 `write()`에서 Video RAM 기록이 발생하면 다음 처리를 합니다.

cpp

```cpp
int offset = address - 0x1000;

m_videoRAM[offset] = data;

if (m_video)
    m_video->markTileDirty(offset);
```

`markTileDirty()`는 다음과 같습니다.

cpp

```cpp
int tileIndex = offset / 2;
m_dirty[tileIndex] = true;
```

따라서 CPU가 Video RAM의 어느 한 바이트를 변경하더라도 해당 2바이트 타일 엔트리가 다시 렌더링됩니다.

GitHub

+1

### 5. 현재 구현에서 확인된 사항

| 항목 | 결과 |
| --- | --- |
| CPU Video RAM 주소 매핑 | 일치 |
| 4KB Video RAM | 일치 |
| 2바이트 타일 엔트리 | 일치 |
| 64×32 타일맵 | 일치 |
| Dirty Tile 처리 | 일치 |
| 336×240 화면 클리핑 | MAME 공개 설정과 일치 |
| 실제 게임판 좌표 대응 | 추가 분석 필요 |

### 6. 다음 핵심 작업: 실제 게임판 타일 기록 추적

이제 단순한 하드웨어 구조 확인은 충분히 진행됐습니다.

다음부터는 게임 실행에 직접 연결되는 분석으로 전환합니다.

1. `$9D8E`의 출력 목적지 주소 추적.
2. `$D633`의 원본 및 목적지 포인터 생성 경로 추적.
3. CPU ROM에서 `$1000–$1FFF`에 기록하는 명령어 조사.
4. 각 기록의 호출자와 게임 상태 연결.
5. 실제 게임판의 가로·세로 좌표 및 타일 번호 복원.

현재 결론: MYAPP\_02의 메모리 쓰기 → Dirty Tile → 타일 렌더링 연결은 확인했습니다. 아직 실제 게임판의 타일 배치와 원본 Graphics ROM 인덱스 대응표는 완성되지 않았습니다.

참고 소스:

- [Fixed ROM 역어셈블](<https://github.com/thehylee/MYAPP_02/blob/main/fixedrom.asm?utm_source=chatgpt.com>)
- [CPU 메모리 구현](<https://github.com/thehylee/MYAPP_02/blob/main/tetris_memory.cpp?utm_source=chatgpt.com>)
- [Video 렌더러](<https://github.com/thehylee/MYAPP_02/blob/main/tetris_video.cpp?utm_source=chatgpt.com>)
- [Graphics ROM 디코더](<https://github.com/thehylee/MYAPP_02/blob/main/tile_decoder.cpp?utm_source=chatgpt.com>)
- [MAME 하드웨어 정의](<https://github.com/mamedev/mame/blob/master/src/mame/atari/atetris.cpp?utm_source=chatgpt.com>)

다음 단계는 실제 게임판 한 칸이 CPU ROM에서 Graphics ROM의 어느 타일로 연결되는지 추적하는 것입니다.



## PART 12 후속 분석 — 7차: 실제 게임판 그래픽 데이터 경로

이번에는 실제 GitHub 파일을 다시 대조했습니다. 중요한 사실 하나를 확인했습니다.

### 1. CPU ROM과 Graphics ROM의 역할 분리

CONFIRMEDMAME ROM 정의에서도 두 ROM은 별도 영역입니다.

| ROM | 크기 | CRC32 | 역할 |
| --- | --- | --- | --- |
| `136066-1100.45f` | 64KB | `2acbdb09` | 6502 프로그램 |
| `136066-1101.35a` | 64KB | `84a1939f` | 타일 그래픽 |

GitHub

### 2. 실제 게임판 데이터 변환 루틴

`fixedrom.asm`의 `$D5E4` 루틴을 확인했습니다.

주요 동작은 다음과 같습니다.

- 원본 데이터를 간접 주소 `(L0000),Y`로 읽습니다.
- `$F0` 이상의 값은 그래픽 데이터에서 제외합니다.
- 하위 4비트에 CPU ROM의 `$6505` 값을 더합니다.
- 변환된 두 바이트를 목적지 `( $02 ),Y`에 기록합니다.
- Slapstic Bank 전환 후 실행합니다.

특히 `$6505`는 Graphics ROM 주소가 아니라 CPU의 Banked ROM 주소입니다. 이 점을 명확하게 구분해야 합니다.

GitHub

### 3. 실제 게임판 갱신 경로

`$A456` 루틴에서 다음 연결을 확인했습니다.

게임판 RAM

`$F1` 상태 감지

$9D8E

그래픽 변환

$D633

2바이트 단위 복사

Video RAM

CPU 주소 `$1000–$1FFF`

여기서 `$D633`의 목적지 주소는 `$9D/$9E`에서 전달됩니다. 따라서 이 포인터의 초기화 및 주소 계산이 다음 핵심 분석 대상입니다.

GitHub

### 4. 기존 C++ 구현과 비교

현재 확인한 구현은 다음과 같습니다.

- `tetris_memory.cpp`: CPU Video RAM 기록 처리
- `tetris_video.cpp`: 타일 번호 및 팔레트 추출
- `tile_decoder.cpp`: Graphics ROM 픽셀 변환

하드웨어의 기본 연결은 일치합니다.

GitHub

+1

### 5. 다음 분석 대상

| 우선순위 | 분석 항목 |
| --- | --- |
| 1 | `$9D/$9E` 목적지 포인터 생성 |
| 2 | `$9D8E`의 실제 호출자 및 입력 데이터 |
| 3 | `$6505`가 선택하는 CPU ROM 데이터 |
| 4 | CPU ROM 타일 코드와 Graphics ROM 인덱스 대응 |
| 5 | 게임판 10×20 영역의 실제 화면 좌표 |

중요한 점: 아직 실제 Graphics ROM의 타일 번호 대응표는 완성되지 않았습니다. 이번 단계에서는 게임판 RAM에서 Video RAM으로 이어지는 실제 데이터 변환 경로를 확인했습니다.

다음은 `$9D/$9E` 포인터의 생성부터 역추적하겠습니다.

참고:

- [fixedrom.asm](<https://github.com/thehylee/MYAPP_02/blob/main/fixedrom.asm?utm_source=chatgpt.com>)
- [CPU ROM](<https://github.com/thehylee/MYAPP_02/blob/main/136066-1100.c?utm_source=chatgpt.com>)
- [Graphics ROM](<https://github.com/thehylee/MYAPP_02/blob/main/136066-1101.c?utm_source=chatgpt.com>)
- [tetris\_memory.cpp](<https://github.com/thehylee/MYAPP_02/blob/main/tetris_memory.cpp?utm_source=chatgpt.com>)



## PART 12 후속 분석 — 8차: `$9D/$9E` 목적지 포인터 복원

이번에는 지정 커밋의 `fixedrom.asm`에서 포인터 생성부와 실제 호출부를 연결했습니다.

이번 단계의 중요한 성과는 게임판 그래픽 출력의 목적지 주소가 실제로 계산되는 방식을 확인한 것입니다.

### 1. 목적지 포인터 생성

`$A43A`에서 다음 명령을 실행합니다.

asm

```asm
LA43A:
    lda #$00
    sta $1F
    lda $20
    and #$FE
    sta $20

    bit $0B
    bpl LA44A
    ldx #$02

LA44A:
    lda L9E86,x
    sta $9D
    lda L9E89,x
    sta $9E
```

포인터 테이블은 다음과 같습니다.

| 인덱스 | `$9D` | `$9E` | 목적지 |
| --- | --- | --- | --- |
| 0 | `$C8` | `$12` | `$12C8` |
| 2 | `$14` | `$14` | `$1414` |

`$0B`의 부호 비트에 따라 두 목적지 중 하나를 선택합니다.

GitHub

+1

### 2. 실제 출력 루프

`$A456`에서 게임판 RAM을 검사합니다.

- 시작 Y: `$60`
- 한 행의 입력 데이터: 16바이트
- 다음 행: Y에 `$10` 추가
- `$F1`인 행만 그래픽 변환
- 변환 결과는 `$0100` 임시 버퍼에 기록

변환 완료 후 `$D633`을 호출합니다.

asm

```asm
lda #$00
sta $00
lda #$01
sta $01

lda $9D
sta $02
lda $9E
sta $03

txa
jsr LD633
```

따라서 다음 연결이 확정됩니다.

게임판 RAM

`$001F/$0020` + Y

$9D8E

12개 셀 변환

$0100 임시 버퍼

$D633

`$9D/$9E` 목적지로 복사

CPU Video RAM

GitHub

+2

### 3. Graphics ROM과 CPU ROM의 역할 재확인

여기서 중요한 구분이 있습니다.

- `$6505`, `$6521`, `$6523`: CPU의 Banked ROM에서 읽는 변환 데이터.
- `$0100`: 변환된 타일 엔트리 임시 데이터.
- `$12C8`, `$1414`: CPU Video RAM의 기록 목적지.
- `136066-1101.35a`: 최종 타일 패턴을 제공하는 별도 Graphics ROM.

즉, `$6505`의 값을 Graphics ROM 바이트로 직접 해석하면 안 됩니다.

원본 ROM 배열과 CPU 변환 코드를 각각 대조했습니다.

GitHub

+2

### 4. 다음으로 확인할 문제

이제 남은 핵심은 실제 화면 좌표입니다.

특히 다음 사항을 확인해야 합니다.

1. `$12C8`과 `$1414`가 각각 어떤 플레이어 영역에 대응하는가?
2. `$9D`가 `$80`씩 증가하는 이유는 무엇인가?
3. Video RAM의 실제 타일 스캔 순서는 행 우선인가, 열 우선인가?
4. Graphics ROM의 타일 인덱스와 CPU 변환 결과가 어떻게 연결되는가?
5. `$0B`의 부호 비트가 플레이어별 화면 배치와 어떤 관계인가?

참고:

- [fixedrom.asm](<https://github.com/thehylee/MYAPP_02/blob/023a6d65fa17c94e741ea655d5df50f0d9954c96/fixedrom.asm?utm_source=chatgpt.com>)
- [CPU ROM](<https://github.com/thehylee/MYAPP_02/blob/023a6d65fa17c94e741ea655d5df50f0d9954c96/136066-1100.c?utm_source=chatgpt.com>)
- [Graphics ROM](<https://github.com/thehylee/MYAPP_02/blob/023a6d65fa17c94e741ea655d5df50f0d9954c96/136066-1101.c?utm_source=chatgpt.com>)

다음 단계는 Video RAM의 실제 주소 스캔 순서와 플레이어별 게임판 좌표를 복원하는 것입니다.



## PART 12 후속 분석 — 9차: 플레이어별 게임판 화면 좌표 복원

이번에는 지정 커밋의 `fixedrom.asm`을 다시 확인하여 이전 분석에서 잘못 표기한 목적지 주소를 정정했습니다.

중요한 정정이전 답변의 `$12C8`은 잘못된 주소입니다. 실제 명령어와 데이터 테이블을 기준으로 `$1288`과 `$1414`를 확인해야 합니다.

GitHub

+1

### 1. 목적지 주소 테이블

`$9E86`과 `$9E89`의 실제 데이터는 다음과 같습니다.

| 선택 인덱스 | 목적지 주소 |
| --- | --- |
| X = 0 | `$1288` |
| X = 2 | `$1414` |

선택 조건은 `$0B`의 부호 비트입니다.

- `$0B`가 음수가 아니면 `$1288`
- `$0B`가 음수이면 `$1414`

### 2. 타일맵 좌표 계산

Video RAM 시작 주소는 `$1000`이며, 타일 하나는 2바이트입니다.

$$
TileIndex = \frac{Address - 0x1000}{2}
$$

64열 타일맵을 적용하면 다음과 같습니다.

| 목적지 | Tile Index | X 좌표 | Y 좌표 |
| --- | --- | --- | --- |
| `$1288` | 324 | 4 | 5 |
| `$1414` | 522 | 10 | 8 |

따라서 두 출력 경로의 시작 위치가 서로 다릅니다.

### 3. 행 간격과 화면 배치

`$A47B`의 실제 명령어를 확인했습니다.

asm

```asm
LA47B:
    lda $9D
    clc
    adc #$80
    sta $9D
    lda $9E
    adc #$00
    sta $9E

    tya
    clc
    adc #$10
    tay
```

두 가지 증가량이 중요합니다.

- 게임판 RAM 입력 Y: `+$10`
- Video RAM 목적지: `+$80`

`$80`은 2바이트 타일 64개에 해당합니다. 따라서 출력 목적지는 매번 다음 타일맵 행으로 이동합니다.

GitHub

### 4. 화면 좌표로 변환

현재 MYAPP\_02의 64×32 타일맵 렌더링 방식을 적용하면 다음과 같습니다.

Video RAM 타일맵 시작 위치

경로 A

`$1288`

Tile (4, 5)

Pixel (32, 40)

경로 B

`$1414`

Tile (10, 8)

Pixel (80, 64)

타일 크기 8×8, 렌더러의 좌표 계산 기준

GitHub

+1

### 5. 현재까지 확정된 사항

| 항목 | 결과 |
| --- | --- |
| 목적지 A | `$1288` |
| 목적지 B | `$1414` |
| 타일맵 열 수 | 64 |
| 타일맵 행 수 | 32 |
| 타일 엔트리 크기 | 2 bytes |
| 다음 행 목적지 증가량 | `$80` |
| 게임판 RAM 행 증가량 | `$10` |

단, 두 경로를 곧바로 1P와 2P라고 단정하지는 않겠습니다. 실제 플레이어 상태와 `$0B`의 관계를 추가 확인해야 합니다.

## 6. 다음 분석: Graphics ROM 타일 번호 역추적

다음은 다음 세 단계를 연결하겠습니다.

1. `$6505`, `$6521`, `$6523`의 Bank별 실제 값 추출.
2. `$0100` 버퍼에 생성되는 타일 엔트리 계산.
3. 해당 엔트리의 타일 번호를 `136066-1101.35a`의 실제 그래픽과 비교.

이 작업이 완료되면 게임판의 각 셀이 어떤 Graphics ROM 타일로 출력되는지 대응표를 만들 수 있습니다.

현재는 화면 출력 주소와 행 간격까지 복원했습니다. 다음 핵심은 실제 타일 번호입니다.



## PART 12 후속 분석 — 10차: 게임판 셀 데이터와 타일 코드 변환식 복원

이번 단계에서는 지정 커밋의 `fixedrom.asm`에서 `$9D8E` 전체 루틴을 다시 확인했습니다.

핵심은 게임판 RAM의 셀 값이 Video RAM의 2바이트 타일 엔트리로 변환되는 규칙입니다.

### 1. 셀 데이터 변환표

CONFIRMED| 게임판 RAM 값 | 첫 번째 출력 바이트 | 두 번째 출력 바이트 |
| --- | --- | --- |
| `$00` | `$00` | `$00` |
| `$01–$07` | `$6521`의 값 | `$F0` |
| `$08` | `$6523`의 값 (0이면 `$6521`) | `$F0` |
| `$10–$7F` | `$6505 + (값 & $0F)` | `$70 + (값 & $70)` |
| `$80–$FF` | 출력하지 않음 | 출력하지 않음 |

근거: `$9D8E–$9DF1`.

GitHub

### 2. 중요한 발견: 타일 번호와 팔레트는 별도로 결정

Video RAM의 타일 엔트리는 다음 구조입니다.

cpp

```cpp
uint16_t tileCode =
    firstByte | ((secondByte & 0x07) << 8);

uint8_t color =
    (secondByte >> 4) & 0x0F;
```

따라서 `$9D8E`의 변환 결과는 다음 두 정보를 동시에 결정합니다.

- Graphics ROM에서 읽을 타일 번호
- 해당 타일에 적용할 팔레트 그룹

특히 `$70`, `$F0`은 각각 팔레트 그룹 7, 15를 의미합니다.

GitHub

+1

### 3. 실제 처리 순서

text

```text
게임판 RAM 셀
       |
       v
값이 $80 이상인가?
       |
       +-- YES --> 출력 생략
       |
       +-- NO
             |
             v
       상위 4비트 검사
             |
       +-----+------+
       |            |
      0x0         0x1~0x7
       |            |
       v            v
   $00 처리     $6521 참조
       |
       v
   $0100 임시 버퍼
       |
       v
   Video RAM 복사
       |
       v
   Graphics ROM 타일 참조
```

실제 `$9D8E`는 12개 셀을 순회하며 출력 가능한 셀만 버퍼에 기록합니다. 마지막에 X를 2로 나누어 복사할 타일 엔트리 수를 계산합니다.

GitHub

### 4. 아직 필요한 실제 ROM 바이트

다음 세 주소의 Bank별 실제 값을 추출해야 합니다.

| CPU 주소 | 용도 |
| --- | --- |
| `$6505–$6514` | 셀 값에 따른 타일 번호 변환 |
| `$6521` | 기본 타일 코드 |
| `$6523` | 특수 셀 타일 코드 |

여기서 주의할 점은 이 주소들이 Graphics ROM 주소가 아니라 CPU의 Banked ROM 주소라는 것입니다.

따라서 CPU ROM의 Bank 선택 상태를 먼저 확정한 다음 `136066-1100.45f`의 해당 물리적 오프셋을 추출해야 합니다.

### 5. 다음 분석 작업

이제 다음 세 가지를 진행하는 것이 적절합니다.

1. Slapstic 상태를 기준으로 `$6505`, `$6521`, `$6523`의 실제 Bank를 확정.
2. CPU ROM 원본 바이트에서 해당 데이터 추출.
3. 추출한 결과를 Graphics ROM의 타일 이미지와 대조하여 실제 블록 그래픽 대응표 작성.

참고 파일:

- [fixedrom.asm](<https://github.com/thehylee/MYAPP_02/blob/023a6d65fa17c94e741ea655d5df50f0d9954c96/fixedrom.asm?utm_source=chatgpt.com>)
- [CPU ROM](<https://github.com/thehylee/MYAPP_02/blob/023a6d65fa17c94e741ea655d5df50f0d9954c96/136066-1100.c?utm_source=chatgpt.com>)
- [Graphics ROM](<https://github.com/thehylee/MYAPP_02/blob/023a6d65fa17c94e741ea655d5df50f0d9954c96/136066-1101.c?utm_source=chatgpt.com>)
- [Slapstic 구현](<https://github.com/thehylee/MYAPP_02/blob/023a6d65fa17c94e741ea655d5df50f0d9954c96/slapstic.cpp?utm_source=chatgpt.com>)

현재 결론: 게임판 셀 값에서 Video RAM 타일 엔트리로 변환되는 알고리즘은 복원했습니다. 이제 실제 CPU ROM 바이트를 추출하여 Graphics ROM의 이미지와 연결하는 단계입니다.



## PART 12 후속 분석 — 11차: 실제 ROM 바이트 추출 및 타일 번호 확정

이번 단계에서는 드디어 CPU ROM의 실제 바이트를 추출하여 Graphics ROM의 물리적 오프셋과 연결했습니다.

기준 커밋은 `023a6d65fa17c94e741ea655d5df50f0d9954c96`입니다.

### 1. Slapstic Bank 최종 판정

`$9D8E`의 Bank 전환 명령을 `slapstic.cpp`와 다시 대조했습니다.

asm

```asm
lda $7546
lda $6090
lda $7542
lda $7543
lda $7554
```

초기 Bank 3에서 다음과 같이 변경됩니다.

| 단계 | 동작 | Bank |
| --- | --- | --- |
| 초기 | 초기 상태 | 3 |
| `$6090` | 현재 Bank 로드 | 3 |
| `$7542` | bit 1 제거 | 1 |
| `$7543` | bit 0 제거 | 0 |
| `$7554` | 변경 확정 | 0 |

CONFIRMED 최종적으로 Bank 0이 선택됩니다.

이전 분석에서 Bank 2라고 언급했던 내용은 정정합니다.

GitHub

+1

### 2. CPU ROM 실제 바이트 추출

CPU ROM은 4개 Bank × 16KB로 구성됩니다.

`$4000–$7FFF` 주소에 해당하는 Bank 0의 물리적 오프셋은 다음과 같습니다.

$$
Offset = Address - \$4000
$$

따라서 실제 데이터는 다음과 같습니다.

| CPU 주소 | Bank 0 물리 오프셋 | ROM 바이트 |
| --- | --- | --- |
| `$6505` | `$2505` | `$64` |
| `$6521` | `$2521` | `$72` |
| `$6523` | `$2523` | `$73` |

실제 바이트 확인이 값은 `136066-1100.c`의 `rawData[65536]`에서 추출한 것입니다.

GitHub

+1

### 3. 게임판 셀의 실제 타일 변환식

이제 기존에 미확정이었던 변환식의 상수를 확정할 수 있습니다.

일반 셀 값이 `$10–$7F`인 경우:

$$
TileCode = \$64 + (CellValue \mathbin{\&} \$0F)
$$

$$
Palette = 8 + ((CellValue \mathbin{\&} \$70) >> 4)
$$

특수 셀은 다음과 같습니다.

| 셀 값 | 타일 번호 | 팔레트 |
| --- | --- | --- |
| `$00` | `$000` | 0 |
| `$01–$07` | `$072` | 15 |
| `$08` | `$073` | 15 |
| `$10–$1F` | `$064–$073` | 8 |
| `$20–$2F` | `$064–$073` | 9 |
| `$30–$3F` | `$064–$073` | 10 |
| `$40–$4F` | `$064–$073` | 11 |
| `$50–$5F` | `$064–$073` | 12 |
| `$60–$6F` | `$064–$073` | 13 |
| `$70–$7F` | `$064–$073` | 14 |
| `$80–$FF` | 출력 생략 | - |

이것은 실제 CPU ROM 바이트와 `$9D8E` 명령어를 결합한 결과입니다.

### 4. Graphics ROM 실제 위치 연결

Graphics ROM은 별도 파일 `136066-1101.35a`입니다.

타일 크기는 32바이트이므로 다음과 같습니다.

$$
GraphicsOffset = TileCode \times 32
$$

| 타일 번호 | Graphics ROM 오프셋 |
| --- | --- |
| `$064` | `$0C80` |
| `$065` | `$0CA0` |
| `$066` | `$0CC0` |
| `$067` | `$0CE0` |
| `$068` | `$0D00` |
| `$069` | `$0D20` |
| `$06A` | `$0D40` |
| `$06B` | `$0D60` |
| `$06C` | `$0D80` |
| `$06D` | `$0DA0` |
| `$06E` | `$0DC0` |
| `$06F` | `$0DE0` |
| `$070` | `$0E00` |
| `$071` | `$0E20` |
| `$072` | `$0E40` |
| `$073` | `$0E60` |

주소 대응 CONFIRMED

GitHub

+2

### 5. 최종 데이터 흐름

게임판 RAM

Cell Value

CPU ROM Bank 0

`$6505 = $64`

`$6521 = $72`

`$6523 = $73`

Video RAM 타일 엔트리

Tile Code + Palette

Graphics ROM

`$0C80–$0E7F`

TileDecoder → Framebuffer

## 6. 다음 분석 작업

이제 다음 세 가지를 진행해야 합니다.

1. `$064–$073` 타일을 실제 8×8 픽셀 이미지로 시각화합니다.
2. 팔레트 8\~15의 실제 RGB 값을 추출합니다.
3. 7종 Tetromino의 각 셀이 어떤 타일과 팔레트 조합으로 표현되는지 확인합니다.

중요한 진전: 지금까지 미확정이었던 CPU ROM의 타일 변환 상수와 Graphics ROM의 물리적 오프셋 연결을 확인했습니다.

다음 단계는 이 16개 타일의 실제 이미지를 복원하고 원본 게임 화면과 대조하는 것입니다.

참고 소스:

- [CPU ROM](<https://github.com/thehylee/MYAPP_02/blob/023a6d65fa17c94e741ea655d5df50f0d9954c96/136066-1100.c?utm_source=chatgpt.com>)
- [Graphics ROM](<https://github.com/thehylee/MYAPP_02/blob/023a6d65fa17c94e741ea655d5df50f0d9954c96/136066-1101.c?utm_source=chatgpt.com>)
- [Fixed ROM](<https://github.com/thehylee/MYAPP_02/blob/023a6d65fa17c94e741ea655d5df50f0d9954c96/fixedrom.asm?utm_source=chatgpt.com>)
- [Palette 구현](<https://github.com/thehylee/MYAPP_02/blob/023a6d65fa17c94e741ea655d5df50f0d9954c96/palette.cpp?utm_source=chatgpt.com>)



## PART 12 후속 분석 — 12차: Graphics ROM 타일과 실제 색상 복원

이번에는 지정 커밋의 실제 Graphics ROM과 `tile_decoder.cpp`, `palette.cpp`를 대조했습니다.

이번 단계에서 중요한 점은 그래픽 픽셀 값과 화면에 표시되는 RGB 색상은 서로 다른 데이터라는 것입니다.

### 1. Graphics ROM 디코딩 구조

CONFIRMED원본 `136066-1101.35a`는 다음 구조입니다.

| 항목 | 값 |
| --- | --- |
| ROM 크기 | 65,536 bytes |
| 타일 크기 | 8×8 pixels |
| 픽셀 형식 | Packed 4bpp |
| 타일당 데이터 | 32 bytes |
| 전체 타일 | 2,048개 |

MAME의 그래픽 정의도 `gfx_8x8x4_packed_msb`입니다.

GitHub

+1

### 2. 실제 픽셀 디코딩

현재 `tile_decoder.cpp`의 구현은 다음과 같습니다.

cpp

```cpp
output[i * 2] =
    (src[i] >> 4) & 0x0F;

output[i * 2 + 1] =
    src[i] & 0x0F;
```

즉 한 바이트에서 두 픽셀을 추출합니다.

$$
PixelIndex = TileIndex \times 32
             + 4y + \lfloor x/2 \rfloor
$$

- 짝수 X: 상위 니블
- 홀수 X: 하위 니블

현재 디코더의 기본 구조는 유지할 수 있습니다.

GitHub

+1

### 3. 실제 팔레트 구조

여기서 중요한 추가 사실을 확인했습니다.

Atari Tetris는 Graphics ROM에 RGB 색상을 직접 저장하지 않습니다.

색상 결정 과정

Graphics ROM

픽셀 값 0\~15

Video RAM

타일별 팔레트 그룹 0\~15

Palette RAM `$2000–$20FF`

RGB332 색상 데이터

최종 RGB 픽셀

MAME의 정의에서도 팔레트는 256개이며, 16개 팔레트 그룹으로 그래픽을 디코딩합니다.

GitHub

+1

### 4. 팔레트 인덱스 계산식

이번에는 `tetris_video.cpp`에서 실제 색상 인덱스 계산까지 확인했습니다.

cpp

```cpp
int paletteIndex = color * 16 + pixel;
uint32_t rgb = m_palette.getColor(paletteIndex);
```

따라서 실제 색상 인덱스는 다음과 같습니다.

| 팔레트 그룹 | 색상 RAM 범위 |
| --- | --- |
| 7 | `$70–$7F` |
| 8 | `$80–$8F` |
| 9 | `$90–$9F` |
| 10 | `$A0–$AF` |
| 11 | `$B0–$BF` |
| 12 | `$C0–$CF` |
| 13 | `$D0–$DF` |
| 14 | `$E0–$EF` |
| 15 | `$F0–$FF` |

GitHub

+1

### 5. RGB332 변환 검증

`palette.cpp`의 실제 구현입니다.

cpp

```cpp
r = (data >> 5) & 0x07;
g = (data >> 2) & 0x07;
b = data & 0x03;

r = (r * 255) / 7;
g = (g * 255) / 7;
b = (b * 255) / 3;
```

MAME의 `RGB_332` 팔레트 정의와 일치합니다.

GitHub

+1

### 6. 중요한 추가 발견

`Palette::reset()`에서는 모든 색상을 검정색으로 초기화합니다.

따라서 Graphics ROM만 디코딩해서는 원본 게임 화면의 색상을 복원할 수 없습니다.

실제 CPU가 `$2000–$20FF`에 기록하는 팔레트 초기화 데이터를 함께 복원해야 합니다.

이것은 독립 C++ 구현의 색상 재현에 직접적인 영향을 줍니다.

GitHub

+1

## 7. 다음 분석 — PART 12의 마지막 핵심 작업

다음 순서로 진행하겠습니다.

1. Fixed ROM에서 `$2000–$20FF` 팔레트 기록 루틴 추적.
2. 초기 팔레트 256개 RGB332 값 복원.
3. Graphics ROM 타일 `$064–$073`의 실제 픽셀 패턴 추출.
4. 팔레트 그룹 8\~15 적용.
5. 7종 Tetromino의 실제 화면 그래픽 복원.
6. MYAPP\_02 렌더링 결과와 원본 게임 화면 비교.

현재 결론: CPU ROM의 타일 코드 생성, Graphics ROM의 픽셀 추출, Video RAM의 팔레트 그룹, RGB332 색상 변환까지 연결했습니다.

다음은 팔레트 초기화 데이터를 복원하는 작업입니다.

참고 소스:

- [palette.cpp](<https://github.com/thehylee/MYAPP_02/blob/023a6d65fa17c94e741ea655d5df50f0d9954c96/palette.cpp?utm_source=chatgpt.com>)
- [tetris\_video.cpp](<https://github.com/thehylee/MYAPP_02/blob/023a6d65fa17c94e741ea655d5df50f0d9954c96/tetris_video.cpp?utm_source=chatgpt.com>)
- [tetris\_memory.cpp](<https://github.com/thehylee/MYAPP_02/blob/023a6d65fa17c94e741ea655d5df50f0d9954c96/tetris_memory.cpp?utm_source=chatgpt.com>)
- [Graphics ROM](<https://github.com/thehylee/MYAPP_02/blob/023a6d65fa17c94e741ea655d5df50f0d9954c96/136066-1101.c?utm_source=chatgpt.com>)
- [MAME 하드웨어 정의](<https://github.com/mamedev/mame/blob/master/src/mame/atari/atetris.cpp?utm_source=chatgpt.com>)



## PART 12 후속 분석 — 13차: 원본 팔레트 초기화 루틴 복원

이번에는 지정 커밋의 `fixedrom.asm`에서 팔레트 초기화 루틴을 추적했습니다.

중요한 결과는 원본 게임이 고정된 팔레트 테이블을 CPU ROM에 보유하고 있으며, 이를 Palette RAM으로 복사한다는 것입니다.

### 1. 팔레트 초기화 루틴 `$9290`

CONFIRMED원본 명령어:

asm

```asm
L9290:
    ldy #$00

L9292:
    lda L929C,y
    sta $2000,y
    iny
    bne L9292

    rts
```

실행 과정:

1. Y를 0으로 초기화.
2. CPU ROM `$929C,Y`에서 데이터 읽기.
3. Palette RAM `$2000,Y`에 기록.
4. Y가 256바이트 순회할 때까지 반복.

따라서 다음 관계가 성립합니다.

$$
PaletteRAM[i] = CPUROM[\$929C+i]
$$

총 256바이트가 초기화됩니다.

GitHub

+1

### 2. 팔레트 초기화 호출 위치

`$9290`은 한 곳에서만 호출되지 않습니다.

확인된 호출 위치:

- `$8123` 부근: 초기 하드웨어 설정 경로
- `$82FF` 부근: 초기 화면 구성 경로
- `$8AE5` 부근: 다른 화면 초기화 경로

따라서 화면 전환 과정에서도 팔레트가 재설정될 수 있습니다.

GitHub

### 3. 게임 진행 중 팔레트 변경

`$LC3CB` 루틴에서는 포인터 테이블을 통해 팔레트 데이터를 가져옵니다.

asm

```asm
LC3CB:
    lda ($47),y
    sta $2000,y
    iny
    cpy #$8F
    bcc LC3CB
```

즉, 초기 팔레트와 별도로 게임 진행 중 팔레트 애니메이션 또는 화면 효과를 위한 데이터 갱신 경로가 존재합니다.

GitHub

### 4. 중요한 발견: 초기화는 정적 팔레트만으로 끝나지 않음

`$LD8CA` 루틴도 확인했습니다.

- RAM `$07`을 검사합니다.
- 포인터 테이블 `$LD8E7`을 참조합니다.
- 선택된 주소에서 256바이트를 읽습니다.
- Palette RAM `$2000–$20FF`에 기록합니다.

따라서 팔레트는 화면 상태에 따라 다른 데이터 세트를 사용할 수 있습니다.

GitHub

### 5. 기존 C++ 구현에서 확인된 차이

현재 `palette.cpp`는 다음과 같습니다.

cpp

```cpp
void Palette::reset()
{
    for (int i = 0; i < PALETTE_SIZE; ++i)
    {
        m_paletteRAM[i] = 0x00;
        m_colors[i] = 0xFF000000;
    }
}
```

RGB332 변환 자체는 구현되어 있지만, 원본 CPU ROM의 팔레트 초기화 루틴과 화면별 팔레트 선택을 독립적으로 재현하는 부분은 별도 검증이 필요합니다.

GitHub

+1

### 6. 다음 분석 작업

| 순서 | 작업 |
| --- | --- |
| 1 | `$929C`부터 256바이트 원본 데이터 추출 |
| 2 | `$9290` 호출 경로별 초기화 조건 분석 |
| 3 | `$LD8E7` 포인터 테이블 및 실제 팔레트 데이터 추출 |
| 4 | `$LC3CB` 애니메이션 팔레트 분석 |
| 5 | 게임 모드별 팔레트 차이 비교 |
| 6 | C++ Palette 클래스의 원본 동작 재현 여부 검증 |

주의: `$929C`에서 시작하는 256바이트 범위에는 역어셈블 결과상 실행 코드로도 해석되는 주소가 포함됩니다. 따라서 단순히 연속된 정적 테이블이라고 확정하지 않고 원본 바이트와 실행 경로를 추가 대조하겠습니다.

참고:

- [fixedrom.asm](<https://github.com/thehylee/MYAPP_02/blob/023a6d65fa17c94e741ea655d5df50f0d9954c96/fixedrom.asm?utm_source=chatgpt.com>)
- [palette.cpp](<https://github.com/thehylee/MYAPP_02/blob/023a6d65fa17c94e741ea655d5df50f0d9954c96/palette.cpp?utm_source=chatgpt.com>)
- [tetris\_memory.cpp](<https://github.com/thehylee/MYAPP_02/blob/023a6d65fa17c94e741ea655d5df50f0d9954c96/tetris_memory.cpp?utm_source=chatgpt.com>)

다음 단계는 화면별 팔레트 데이터의 출처와 선택 조건을 완전히 복원하는 것입니다.



## PART 12 후속 분석 — 14차: 팔레트 데이터의 실제 선택 구조

지정 커밋의 `fixedrom.asm`을 다시 대조했습니다.

이번 단계에서 중요한 사실은 팔레트가 단순히 한 번 초기화되는 것이 아니라, 게임 상태에 따라 서로 다른 팔레트 데이터가 선택되는 구조라는 점입니다.

### 1. 기본 팔레트 복사 루틴 `$9290`

CONFIRMEDasm

```asm
L9290:
    ldy #$00
L9292:
    lda L929C,y
    sta $2000,y
    iny
    bne L9292
    rts
```

동작:

- CPU ROM `$929C`부터 데이터를 읽음.
- Palette RAM `$2000–$20FF`에 기록.
- Y의 8비트 오버플로를 이용해 256바이트 처리.

따라서 기본 팔레트 복사 크기는 정확히 256바이트입니다.

GitHub

+1

### 2. 추가 팔레트 선택 루틴 `$D8CA`

CONFIRMED실제 코드:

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
```

여기서 `$07`은 팔레트 선택 인덱스입니다.

- `$07 = 0`: 추가 팔레트 복사 생략.
- `$07 != 0`: 포인터 테이블에서 데이터 주소 선택.
- 선택한 주소에서 256바이트를 Palette RAM으로 복사.

따라서 팔레트 선택은 포인터 테이블 기반입니다.

GitHub

### 3\. 팔레트 애니메이션 루틴 `$C3CB`

이 루틴은 기본 팔레트 초기화와 별개입니다.

asm

```asm
LC3A4:
    inc $0644
    lda $0644
    cmp #$08
    bcc LC3E4

    lda #$00
    sta $0644

    lda $0645
    asl a
    tay

    lda LCF9E,y
    sta $47
    lda LCF9F,y
    sta $48

    ldy #$00
LC3CB:
    lda ($47),y
    sta $2000,y
    iny
    cpy #$8F
    bcc LC3CB
```

확인 결과:

- `$0644`: 팔레트 변경 주기 카운터.
- `$0645`: 팔레트 애니메이션 단계.
- `$CF9E` 계열: 팔레트 데이터 포인터 테이블.
- 복사 크기: 143바이트.
- 단계가 10에 도달하면 `$14`로 변경합니다.

즉, 게임 진행 중 일정 주기로 팔레트 데이터를 교체합니다.

GitHub

### 4\. 팔레트 선택과 상태 전이

`$D810`에서는 `$06A2`를 검사합니다.

| `$06A2` | 동작 |
| --- | --- |
| 0 | 초기 팔레트 처리 경로 |
| 1 | Palette RAM 전체를 0으로 초기화 |
| 2 | 초기화 완료 상태 |
| 3 | Slapstic Bank 전환 후 `$D8CA` 실행 |

특히 팔레트 RAM 초기화와 팔레트 데이터 복원은 별도 동작입니다.

GitHub

+1

### 5\. 기존 C++ 구현과 차이

현재 `palette.cpp`는 RGB332 변환을 정확히 구현하고 있지만, 다음 원본 기능은 별도 구현이 필요합니다.

| 기능 | 현재 구현 |
| --- | --- |
| RGB332 변환 | 구현 |
| 기본 팔레트 데이터 | ROM 연동 검증 필요 |
| 팔레트 선택 테이블 | 미구현 여부 확인 필요 |
| 143바이트 애니메이션 복사 | 미구현 여부 확인 필요 |
| 팔레트 상태 전이 | 미구현 여부 확인 필요 |

GitHub

## 6\. 다음 분석 작업

다음 순서로 진행하겠습니다.

1. `$929C`의 실제 256바이트 추출.
2. `$D8E7` 포인터 테이블의 실제 주소 복원.
3. `$07`을 기록하는 모든 코드 경로 추적.
4. `$CF9E` 팔레트 애니메이션 포인터 테이블 추출.
5. 각 팔레트 데이터의 RGB332 값 비교.
6. 독립 C++ `Palette` 클래스의 원본 동작 명세 작성.

현재 결론: Atari Tetris에는 기본 팔레트, 선택형 팔레트, 게임 진행 중 애니메이션 팔레트라는 서로 다른 데이터 경로가 존재합니다.

아직 실제 RGB332 데이터 전체와 각 선택 조건은 확정하지 않았습니다.

분석 기준 파일:

- [fixedrom.asm](<https://github.com/thehylee/MYAPP_02/blob/023a6d65fa17c94e741ea655d5df50f0d9954c96/fixedrom.asm?utm_source=chatgpt.com>)
- [palette.cpp](<https://github.com/thehylee/MYAPP_02/blob/023a6d65fa17c94e741ea655d5df50f0d9954c96/palette.cpp?utm_source=chatgpt.com>)
- [CPU ROM](<https://github.com/thehylee/MYAPP_02/blob/023a6d65fa17c94e741ea655d5df50f0d9954c96/136066-1100.c?utm_source=chatgpt.com>)



## PART 12 후속 분석 — 15차: 팔레트 ROM 데이터 구조 확정

이번에는 실제 `fixedrom.asm`의 원본 명령어와 데이터 영역을 다시 대조했습니다.

이번 분석에서 중요한 것은 팔레트 데이터의 종류와 복사 크기를 정확하게 구분하는 것입니다.

### 1. 기본 팔레트 데이터

CONFIRMED`$9290` 루틴:

asm

```asm
L9290:
    ldy #$00
L9292:
    lda L929C,y
    sta $2000,y
    iny
    bne L9292
    rts
```

확정 사항:

- 데이터 시작: `$929C`
- 목적지: `$2000`
- 복사 크기: 256바이트
- 데이터 종료: `$939B`

즉 다음과 같습니다.

$$
Palette[i] = ROM[\$929C+i]
$$

GitHub

+1

### 2\. 선택형 팔레트의 실제 구조

`$D8CA` 루틴을 다시 확인했습니다.

중요한 부분은 `$07`이 0이면 복사를 하지 않는다는 것입니다.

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
```

그 후 간접 주소에서 256바이트를 복사합니다.

따라서 C++ 독립 구현에서는 다음 구조가 필요합니다.

- 팔레트 선택 인덱스
- 선택 인덱스별 데이터 주소
- 256바이트 팔레트 데이터

GitHub

### 3\. 팔레트 애니메이션 데이터

CONFIRMED`$C3CB` 루틴의 실제 복사 조건:

asm

```asm
LC3CB:
    lda ($47),y
    sta $2000,y
    iny
    cpy #$8F
    bcc LC3CB
```

여기서 중요한 정정이 있습니다.

복사 크기는 256바이트가 아니라 143바이트입니다.

$$
\$8F = 143
$$

또한 애니메이션 주기는 `$0644` 카운터로 제어합니다.

- 카운터가 8에 도달하면 갱신
- `$0645`를 이용해 포인터 선택
- 팔레트 RAM의 앞부분 143바이트 갱신
- 애니메이션 단계 증가

GitHub

+1

### 4\. 애니메이션 포인터 테이블

`$CF9E`에서 확인되는 포인터 데이터는 다음과 같습니다.

| ROM 주소 | 데이터 |
| --- | --- |
| `$CF9E` | `$B2` |
| `$CF9F` | `$CF` |
| `$CFA0` | `$42` |
| `$CFA1` | `$D0` |
| `$CFA2` | `$B2` |
| `$CFA3` | `$D0` |
| `$CFA4` | `$82` |
| `$CFA5` | `$D1` |
| `$CFA6` | `$12` |
| `$CFA7` | `$D2` |

6502의 Little Endian 방식으로 포인터를 구성해야 합니다.

다만 전체 테이블의 유효 항목 수와 단계별 연결은 추가 검증이 필요합니다.

GitHub

### 5\. C++ 구현과 원본 ROM의 차이

현재 `palette.cpp`를 직접 확인했습니다.

| 기능 | 구현 상태 |
| --- | --- |
| 256색 RAM | 구현 |
| RGB332 변환 | 구현 |
| 색상 읽기 및 쓰기 | 구현 |
| 기본 팔레트 ROM 데이터 | CPU 실행을 통한 기록 |
| 선택형 팔레트 | 원본 동작 검증 필요 |
| 애니메이션 팔레트 | 원본 동작 검증 필요 |

특히 현재 프로젝트는 CPU가 실제 ROM 명령어를 실행하므로 팔레트 복사도 CPU 실행 경로에서 처리됩니다. 독립 게임 로직으로 전환할 때는 이 동작을 별도 C++ 코드로 재현해야 합니다.

GitHub

## 6\. 다음 분석: 7종 Tetromino 실제 데이터 복원

이제 팔레트 분석을 잠시 마무리하고 게임 알고리즘 분석으로 돌아가는 것이 좋겠습니다.

다음 순서로 진행합니다.

1. CPU ROM Bank별 블록 데이터 테이블 검색.
2. 7종 블록의 원본 데이터 추출.
3. 회전 상태별 데이터 구조 확인.
4. 블록 생성 순서 및 난수 알고리즘 추적.
5. 게임판 RAM에 기록되는 실제 셀 값 확인.

다음 목표는 일반적인 테트리스 블록 정의를 사용하지 않고 원본 CPU ROM에서 7종 블록의 실제 데이터를 복원하는 것입니다.

참고 파일:

- [Fixed ROM](<https://github.com/thehylee/MYAPP_02/blob/023a6d65fa17c94e741ea655d5df50f0d9954c96/fixedrom.asm?utm_source=chatgpt.com>)
- [CPU ROM](<https://github.com/thehylee/MYAPP_02/blob/023a6d65fa17c94e741ea655d5df50f0d9954c96/136066-1100.c?utm_source=chatgpt.com>)
- [Palette 구현](<https://github.com/thehylee/MYAPP_02/blob/023a6d65fa17c94e741ea655d5df50f0d9954c96/palette.cpp?utm_source=chatgpt.com>)

