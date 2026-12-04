# MASTER ANALYSIS MATRIX

## Atari Tetris (1988) — Reverse Engineering & Independent C++ Reconstruction

프로젝트: MYAPP\_02 대상 문서: `statement_part1.md` \~ `statement_part8.md` 목적: 8개 문서의 기술적 내용을 하나의 분석 체계로 통합하고, 원본 Atari Tetris의 동작을 독립 C++ 엔진으로 재현하기 위한 기준을 확립한다.

이 Matrix는 단순한 목차가 아닙니다.

- 각 PART의 분석 범위를 정의합니다.
- PART 간 데이터 및 기능 의존 관계를 추적합니다.
- 원본 ROM 분석 결과와 기존 C++ 구현을 비교합니다.
- 구현 누락, 논리적 모순 및 데이터 불일치를 발견합니다.
- 최종 아키텍처의 구현 가능성과 정확성을 검증합니다.

현재 8개 Markdown 원문의 제목과 분석 목적, 주요 분석 항목을 확인했습니다. 아래는 이를 바탕으로 작성한 통합 분석 기준 Matrix 초안입니다. 세부 주소, 상수, 함수 및 알고리즘의 실제 일치 여부는 후속 검증 대상으로 구분합니다.

## 1. 전체 문서 Master Matrix

| PART | 분석 영역 | 핵심 분석 대상 | 산출물 |
| --- | --- | --- | --- |
| 01 | ROM / Memory | CPU, ROM, RAM, Bank Switching, Memory Map | 메모리 아키텍처 |
| 02 | Game Algorithm | Tetromino, RNG, 이동, 회전, 충돌, 라인 삭제 | 게임 알고리즘 |
| 03 | Game Rules | 점수, 레벨, 속도, 난이도, 종료 조건 | 게임 규칙 엔진 |
| 04 | Input / Modes | 입력 포트, 버튼, 입력 우선순위, 게임 모드 | 입력 시스템 |
| 05 | Timing / Events | CPU Cycle, Frame, VBlank, Scheduler, Interrupt | 시간 관리 시스템 |
| 06 | Persistent Data | EEPROM, 저장 주소, 초기화, High Score | 영구 데이터 시스템 |
| 07 | Integration | 함수 호출 관계, 데이터 흐름, 실행 순서 | 통합 실행 모델 |
| 08 | Final Architecture | C++ 클래스, SDL, Audio, Video, Storage | 최종 엔진 설계 |

문서별 원문:

- [PART 1 — ROM 및 메모리 아키텍처](<https://github.com/thehylee/MYAPP_02/blob/main/statement_part1.md?utm_source=chatgpt.com>)
- [PART 2 — 테트로미노 및 핵심 게임 알고리즘](<https://github.com/thehylee/MYAPP_02/blob/main/statement_part2.md?utm_source=chatgpt.com>)
- [PART 3 — 게임 규칙 및 점수 시스템](<https://github.com/thehylee/MYAPP_02/blob/main/statement_part3.md?utm_source=chatgpt.com>)
- [PART 4 — 입력 시스템 및 게임 모드](<https://github.com/thehylee/MYAPP_02/blob/main/statement_part4.md?utm_source=chatgpt.com>)
- [PART 5 — 이벤트 처리 및 타이밍](<https://github.com/thehylee/MYAPP_02/blob/main/statement_part5.md?utm_source=chatgpt.com>)
- [PART 6 — EEPROM 및 영구 데이터](<https://github.com/thehylee/MYAPP_02/blob/main/statement_part6.md?utm_source=chatgpt.com>)
- [PART 7 — 함수 호출 관계 및 데이터 흐름](<https://github.com/thehylee/MYAPP_02/blob/main/statement_part7.md?utm_source=chatgpt.com>)
- [PART 8 — 독립 C++ 게임 엔진 최종 아키텍처](<https://github.com/thehylee/MYAPP_02/blob/main/statement_part8.md?utm_source=chatgpt.com>)

## 2. 시스템 간 의존 관계 Matrix

이 표가 전체 분석에서 가장 중요한 부분입니다.

| 제공 기능 | 소비하는 시스템 | 검증해야 할 연결 |
| --- | --- | --- |
| CPU / Memory | 전체 시스템 | 주소 접근 및 데이터 일관성 |
| Bank Switching | ROM 실행 구조 | Bank 변경 및 코드 접근 |
| RNG | Tetromino | 블록 생성 순서 |
| Tetromino | Game Logic | 블록 데이터와 방향 |
| Collision | Movement / Lock | 이동 가능 여부 |
| Line Clear | Score / Level | 삭제 결과와 점수 반영 |
| Score | Persistent Data | 기록 갱신 및 저장 |
| Level | Timing | 낙하 속도 변경 |
| Input | Game Logic | 입력 전달 및 우선순위 |
| Input | Game State | 상태에 따른 입력 허용 |
| Scheduler | CPU / Video / Audio | 시간 동기화 |
| Interrupt | CPU / Machine | 이벤트 발생 및 처리 |
| EEPROM | Persistent Storage | 읽기, 쓰기, 초기화 |
| Function Flow | 전체 모듈 | 호출 순서와 데이터 전달 |
| SDL Video | Game State / Framebuffer | 화면 출력 일관성 |
| SDL Audio | Event / Sound | 사운드 이벤트 동기화 |

## 3. 기능별 상세 분석 Matrix

이 표는 실제 구현을 검증할 때 사용하는 핵심 체크리스트입니다.

### 3.1 PART 1 — ROM 및 메모리

| ID | 검증 항목 | 검증 내용 | 연결 PART |
| --- | --- | --- | --- |
| M01 | CPU 구조 | 6502 레지스터 및 명령 실행 | 05, 07 |
| M02 | ROM 구조 | Fixed ROM 및 Bank ROM 구성 | 02\~07 |
| M03 | RAM 구조 | 게임 상태 및 변수 저장 | 02\~07 |
| M04 | Memory Map | 주소별 읽기 및 쓰기 동작 | 04\~06 |
| M05 | Bank Switching | Slapstic 101 동작 | 07 |
| M06 | Memory Interface | C++ 메모리 접근 구조 | 08 |
| M07 | ROM Loader | ROM 데이터 로딩 및 분석 환경 | 08 |
| M08 | Hardware Mapping | 메모리와 하드웨어 연결 | 04\~06 |

최종 산출물: 원본 메모리 구조와 C++ 메모리 모델 간 대응표.

### 3.2 PART 2 — 테트로미노 및 게임 알고리즘

| ID | 검증 항목 | 검증 내용 | 연결 PART |
| --- | --- | --- | --- |
| G01 | Tetromino Data | 블록 종류 및 데이터 표현 | 08 |
| G02 | RNG | 난수 생성 및 순서 결정 | 08 |
| G03 | Spawn | 초기 위치 및 방향 | 03 |
| G04 | Movement | 좌우 이동 | 04 |
| G05 | Rotation | 회전 및 방향 변경 | 04 |
| G06 | Collision | 벽 및 블록 충돌 | 01 |
| G07 | Gravity | 자동 낙하 | 03, 05 |
| G08 | Lock | 블록 고정 | 03 |
| G09 | Line Detection | 완성 라인 검색 | 03 |
| G10 | Line Clear | 라인 삭제 및 게임판 갱신 | 03 |
| G11 | State Transition | 블록 처리 상태 전환 | 03, 07 |

최종 산출물: 원본 알고리즘과 C++ Game Logic 간 대응표.

### 3.3 PART 3 — 게임 규칙 및 점수

| ID | 검증 항목 | 검증 내용 | 연결 PART |
| --- | --- | --- | --- |
| R01 | Game Initialization | 게임 시작 및 초기화 | 04, 07 |
| R02 | Game State | 게임 상태 관리 | 02, 04 |
| R03 | Score Calculation | 점수 계산 공식 | 06 |
| R04 | Line Bonus | 라인 삭제 보상 | 02 |
| R05 | Level | 레벨 계산 및 변경 | 05 |
| R06 | Difficulty | 난이도 조절 | 05 |
| R07 | Drop Speed | 낙하 속도 결정 | 05 |
| R08 | Game Over | 게임 종료 조건 | 02 |
| R09 | Restart | 게임 재시작 | 04, 06 |
| R10 | High Score | 최고 점수 관리 | 06 |

최종 산출물: Game Rules Engine의 규칙 및 상태 전이 명세.

### 3.4 PART 4 — 입력 및 게임 모드

| ID | 검증 항목 | 검증 내용 | 연결 PART |
| --- | --- | --- | --- |
| I01 | Input Hardware | 원본 입력 하드웨어 | 01 |
| I02 | Input Port | 입력 메모리 주소 | 01 |
| I03 | Direction | 방향 입력 | 02 |
| I04 | Rotation Input | 회전 입력 | 02 |
| I05 | Start Input | 게임 시작 입력 | 03 |
| I06 | Input State | 입력 상태 관리 | 07 |
| I07 | Repeat | 입력 반복 주기 | 05 |
| I08 | Simultaneous Input | 동시 입력 및 우선순위 | 05 |
| I09 | Game Mode | 모드 선택 | 03 |
| I10 | Player Control | 플레이어 제어 | 02, 07 |

최종 산출물: 원본 입력 신호부터 C++ 게임 로직까지의 입력 전달 명세.

### 3.5 PART 5 — 이벤트 및 타이밍

| ID | 검증 항목 | 검증 내용 | 연결 PART |
| --- | --- | --- | --- |
| T01 | CPU Cycle | CPU 실행 시간 | 01 |
| T02 | Cycle Management | Cycle 누적 및 관리 | 07 |
| T03 | Frame | 프레임 처리 | 08 |
| T04 | VBlank | 수직 공백 처리 | 01, 08 |
| T05 | Game Loop | 게임 로직 실행 주기 | 02, 03 |
| T06 | Scheduler | 시스템 실행 스케줄링 | 07, 08 |
| T07 | Timer | 타이머 및 카운터 | 03 |
| T08 | Interrupt | 인터럽트 처리 | 01, 07 |
| T09 | POKEY | POKEY 시간 처리 | 01, 08 |
| T10 | Watchdog | Watchdog 처리 | 01 |
| T11 | Input Timing | 입력과 시간 동기화 | 04 |
| T12 | AV Sync | Video 및 Audio 동기화 | 08 |

최종 산출물: CPU, 게임 로직, Video, Audio의 시간 관계를 정의한 Scheduler 명세.

### 3.6 PART 6 — EEPROM 및 영구 데이터

| ID | 검증 항목 | 검증 내용 | 연결 PART |
| --- | --- | --- | --- |
| E01 | EEPROM Hardware | 비휘발성 메모리 구조 | 01 |
| E02 | Capacity | 용량 및 주소 체계 | 01 |
| E03 | Read | 데이터 읽기 | 07 |
| E04 | Write | 데이터 쓰기 | 07 |
| E05 | Initialization | 초기화 동작 | 03 |
| E06 | Data Layout | 저장 데이터 구조 | 08 |
| E07 | High Score | 기록 저장 및 복원 | 03 |
| E08 | Configuration | 게임 설정 저장 | 04 |
| E09 | Validation | 데이터 유효성 검사 | 08 |
| E10 | Power Cycle | 전원 차단 및 재시작 | 08 |
| E11 | Factory Default | 기본값 복구 | 08 |

최종 산출물: 원본 EEPROM과 C++ Persistent Storage 간 데이터 대응 명세.

### 3.7 PART 7 — 함수 호출 및 데이터 흐름

| ID | 검증 항목 | 검증 내용 | 연결 PART |
| --- | --- | --- | --- |
| F01 | Startup | 전체 초기화 호출 순서 | 01\~06 |
| F02 | Main Execution | CPU 및 게임 실행 순서 | 05 |
| F03 | Input Flow | 입력 데이터 전달 경로 | 04 |
| F04 | Memory Flow | RAM 데이터 접근 경로 | 01 |
| F05 | Block Flow | 생성부터 고정까지 | 02 |
| F06 | Score Flow | 라인 삭제부터 점수 반영까지 | 03 |
| F07 | Level Flow | 레벨 변경 및 속도 갱신 | 03, 05 |
| F08 | Video Flow | 게임 상태부터 화면 출력까지 | 08 |
| F09 | EEPROM Flow | 저장 및 복원 경로 | 06 |
| F10 | Hardware Flow | POKEY 및 기타 하드웨어 | 01, 05 |
| F11 | Class Mapping | 원본 함수와 C++ 클래스 대응 | 08 |

최종 산출물: Function Call Graph, Data Flow Diagram, Execution Sequence.

### 3.8 PART 8 — 최종 C++ 아키텍처

| ID | 검증 항목 | 검증 내용 | 근거 PART |
| --- | --- | --- | --- |
| A01 | Core Architecture | CPU 및 메모리 구조 | 01 |
| A02 | Game Logic | 블록 및 게임 알고리즘 | 02 |
| A03 | Rules Engine | 점수 및 난이도 | 03 |
| A04 | Input System | 입력 및 모드 | 04 |
| A05 | Scheduler | 실행 주기 및 이벤트 | 05 |
| A06 | Persistent Storage | 영구 데이터 | 06 |
| A07 | Integration | 전체 호출 및 데이터 흐름 | 07 |
| A08 | Video | SDL 및 Framebuffer | 01, 07 |
| A09 | Audio | SDL Audio | 05, 07 |
| A10 | Independence | ROM 및 MAME 비의존 실행 | 전체 |
| A11 | Module Separation | 모듈 간 책임 분리 | 전체 |
| A12 | Behavioral Fidelity | 원본과 동작 일치 검증 | 전체 |

최종 산출물: 독립 실행형 C++ 게임 엔진 구현 및 검증 기준.

## 4. PART 간 교차 검증 Matrix

여기서는 각 문서의 내용을 서로 비교합니다. 개별 문서에서는 문제가 없어 보이더라도 서로 연결하면 모순이 발견될 수 있습니다.

| 교차 검증 | 비교 대상 | 발견해야 할 문제 |
| --- | --- | --- |
| X01 | PART 1 ↔ PART 2 | 게임 데이터 주소와 블록 알고리즘 불일치 |
| X02 | PART 1 ↔ PART 4 | 입력 포트와 실제 입력 처리 불일치 |
| X03 | PART 1 ↔ PART 5 | CPU Cycle과 하드웨어 타이밍 불일치 |
| X04 | PART 1 ↔ PART 6 | EEPROM 주소와 메모리 맵 불일치 |
| X05 | PART 2 ↔ PART 3 | 라인 삭제 결과와 점수 계산 불일치 |
| X06 | PART 2 ↔ PART 4 | 입력 이벤트와 블록 조작 불일치 |
| X07 | PART 2 ↔ PART 5 | 낙하 알고리즘과 시간 처리 불일치 |
| X08 | PART 3 ↔ PART 5 | 레벨별 낙하 속도 불일치 |
| X09 | PART 3 ↔ PART 6 | 최고 점수 및 설정 저장 불일치 |
| X10 | PART 4 ↔ PART 5 | 입력 반복 및 이벤트 처리 불일치 |
| X11 | PART 4 ↔ PART 7 | 입력 전달 경로 불일치 |
| X12 | PART 5 ↔ PART 7 | Scheduler와 실행 순서 불일치 |
| X13 | PART 6 ↔ PART 7 | EEPROM 호출 시점 및 데이터 흐름 불일치 |
| X14 | PART 1\~7 ↔ PART 8 | 최종 설계에 누락된 기능 및 잘못된 구현 가정 |

## 5. 원본 ROM ↔ C++ 구현 대응 Matrix

이 프로젝트에서 가장 중요한 검증 기준입니다.

원본 ROM의 기능이 C++에 존재한다는 사실만으로 구현이 정확하다고 판단해서는 안 됩니다.

| 구분 | 원본 근거 | C++ 구현 대상 | 검증 기준 |
| --- | --- | --- | --- |
| CPU | 6502 명령어 | M6502 | 명령 실행 결과 |
| Memory | RAM / ROM Map | TetrisMemory | 주소별 읽기·쓰기 |
| Banking | Slapstic | Slapstic | Bank 전환 동작 |
| Game Logic | ROM 알고리즘 | Game Logic | 게임 결과 일치 |
| Input | 입력 포트 | TetrisInput | 입력 반응 일치 |
| Timing | CPU / Hardware | MachineScheduler | 시간 흐름 일치 |
| EEPROM | 저장 처리 | EEPROM | 데이터 유지 및 복원 |
| Video | Video Hardware | Video / Framebuffer | 화면 상태 일치 |
| Audio | POKEY | Audio System | 사운드 이벤트 일치 |

검증 원칙

1. 원본 ROM의 실제 동작을 확인한다.
2. 해당 동작을 담당하는 C++ 구현을 확인한다.
3. 입력 조건과 실행 순서를 비교한다.
4. 출력 결과와 메모리 변화를 비교한다.
5. 차이가 있으면 원인을 기록한다.

## 6. 분석 결과 관리 및 판정 Matrix

앞으로 모든 분석 항목은 다음 상태를 사용합니다.

| 상태 | 의미 |
| --- | --- |
| VERIFIED | 원본 근거와 구현 결과가 일치함 |
| ANALYZED | 분석은 완료했으나 구현 검증 미완료 |
| MISMATCH | 원본과 C++ 구현 사이에 차이가 있음 |
| MISSING | 필요한 기능 또는 구현이 누락됨 |
| UNKNOWN | 원본 근거가 부족하거나 불명확함 |
| NOT STARTED | 아직 분석하지 않음 |

분석 기록에는 다음 정보가 반드시 있어야 합니다.

| 기록 항목 | 기록 내용 |
| --- | --- |
| Matrix ID | 예: T05 |
| 원본 주소 | ROM Bank 및 주소 |
| 원본 함수 | 함수명 또는 심볼 |
| 원본 데이터 | 관련 RAM / ROM 데이터 |
| C++ 파일 | 실제 소스 파일 |
| C++ 함수 | 대응 함수 |
| 분석 결과 | 원본 동작 설명 |
| 차이점 | 원본과 구현의 차이 |
| 판정 | 위 6가지 상태 |
| 수정 사항 | 필요한 구현 변경 |
| 재검증 | 수정 후 테스트 결과 |

## 7. 최종 분석 진행 순서

## MASTER WORKFLOW

1. Document Analysis
   PART 1 → PART 8 순서대로 문서 분석
2. ROM Evidence Extraction
   ROM 주소, 함수, 데이터, 알고리즘 추출
3. C++ Source Mapping
   원본 기능과 기존 C++ 소스 연결
4. Cross Validation
   8개 PART 사이의 모순과 누락 검증
5. Architecture Validation
   PART 8의 설계가 앞선 분석 결과를 정확하게 반영하는지 검증
6. Implementation Specification
   최종 C++ 클래스, 인터페이스, 데이터 구조 확정
7. Behavioral Testing
   원본 게임과 독립 C++ 엔진의 동작 비교

