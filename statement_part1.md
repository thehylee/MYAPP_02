# PART 1. ROM 및 메모리 아키텍처 분석 명세서

## Atari Tetris (1988) — Reverse Engineering & Independent C++ Reconstruction

- 프로젝트: MYAPP\_02
- 분석 대상: Atari Tetris (1988)
- 문서 구분: 통합 분석 보고서 PART 1
- 분석 단계: 역공학 및 기존 C++ 구현 검증
- 최종 목적: 원본 ROM 없이 원본 게임과 동일한 동작을 구현하기 위한 기술 명세 확보
- 문서 상태: 분석 수행 명세서

---

# 1\. 프로젝트 목적 및 기본 원칙

## 1.1 최종 개발 목표

본 프로젝트의 최종 목표는 1988년 Atari Tetris의 게임 동작을 역공학하여 원본 ROM 없이 독립적으로 실행되는 C++ 게임을 개발하는 것이다.

원본 게임의 동작을 단순히 모방하는 것이 아니라, ROM 분석을 통해 확인한 게임 규칙, 데이터 구조, 상태 전이, 하드웨어 동작 및 시간적 특성을 독립적인 C++ 클래스로 재현한다.

최종 프로그램은 원본 ROM을 실행하거나 MAME 프레임워크에 의존하지 않고 독립적으로 동작해야 한다.

## 1.2 개발 원칙

1. 원본 ROM은 최종 실행 프로그램에서 사용하지 않는다.
2. 원본 ROM의 어셈블리 및 역어셈블 결과는 분석 근거로 사용한다.
3. MAME 소스는 하드웨어 동작을 이해하기 위한 참고 자료로만 사용한다.
4. MAME 전체 소스나 프레임워크를 가져오지 않는다.
5. 독립적인 C++ 클래스와 모듈로 기능을 구현한다.
6. 원본 게임의 동작을 기준으로 기능의 정확성을 판단한다.
7. 기존 C++ 구현이 존재하더라도 원본 동작과 일치하는지는 별도로 검증한다.

## 1.3 PART 1의 분석 목적

PART 1에서는 원본 게임의 CPU, ROM, RAM 및 하드웨어 메모리 구조를 규명하고 현재 구현된 C++ CORE 및 Machine 모듈의 설계와 구현 상태를 분석한다.

분석 결과는 이후 PART 2\~8에서 게임 알고리즘과 시스템을 복원하는 기초 자료로 사용한다.

---

# 2\. 분석 대상 및 주요 자료

## 2.1 기존 C++ 구현 소스

현재 구현된 소스를 기준으로 분석한다.

### A. CORE — CPU 및 메모리

| 파일 | 상태 | 분석 목적 |
| --- | --- | --- |
| m6502.h | 구현 | CPU 클래스 및 레지스터 구조 |
| m6502.cpp | 구현 | 명령어 실행 및 CPU 동작 |
| tetris\_memory.h | 구현 | CPU 메모리 인터페이스 |
| tetris\_memory.cpp | 구현 | 메모리 읽기 및 쓰기 |
| slapstic.h | 구현 | Bank Switching 인터페이스 |
| slapstic.cpp | 구현 | Slapstic 101 동작 |
| rom\_loader.h | 구현 | ROM 데이터 로딩 구조 |
| rom\_loader.cpp | 구현 | ROM 파일 및 데이터 처리 |

### B. Video — 영상 처리

| 파일 | 상태 | 분석 목적 |
| --- | --- | --- |
| palette.h/.cpp | 구현 | 색상 팔레트 |
| tetris\_video.h/.cpp | 구현 | 영상 시스템 |
| tile\_decoder.h/.cpp | 구현 | 타일 데이터 해석 |
| framebuffer.h/.cpp | 구현 | 프레임 버퍼 |
| sdl\_video.h/.cpp | 구현 | SDL 영상 출력 |

### C. Machine — 시스템 통합

| 파일 | 상태 | 분석 목적 |
| --- | --- | --- |
| tetris\_input.h/.cpp | 구현 | 입력 장치 처리 |
| machine\_scheduler.h/.cpp | 구현 | 시스템 실행 스케줄링 |
| tetris\_machine.h/.cpp | 구현 | 전체 시스템 통합 |

### D. Hardware — 하드웨어 기능

| 파일 | 상태 | 분석 목적 |
| --- | --- | --- |
| pokey.h/.cpp | 구현 | POKEY 하드웨어 및 관련 기능 |
| eeprom.h/.cpp | 구현 | EEPROM 데이터 관리 |
| watchdog.h/.cpp | 구현 | Watchdog 동작 |

### E. Audio — 음향 처리

| 파일 | 상태 | 분석 목적 |
| --- | --- | --- |
| audio\_mixer.h/.cpp | 구현 | 오디오 믹싱 |
| sdl\_audio.h/.cpp | 구현 | SDL 오디오 출력 |

모든 파일은 헤더와 구현 파일을 함께 검토한다.

## 2.2 원본 게임 분석 자료

다음 자료를 원본 동작을 파악하기 위한 주요 근거로 사용한다.

| 파일 | 분석 목적 |
| --- | --- |
| fixedrom.asm | Fixed ROM 명령어 및 함수 분석 |
| fixedrom.txt | Fixed ROM 역어셈블 분석 |
| bank0rom.asm | Bank 0 코드 및 데이터 |
| bank0rom.txt | Bank 0 역어셈블 결과 |
| bank1rom.asm | Bank 1 코드 및 데이터 |
| bank1rom.txt | Bank 1 역어셈블 결과 |
| bank2rom.asm | Bank 2 구조 분석 |
| bank3rom.asm | Bank 3 구조 분석 |
| 136066-1100.c | MAME Atari Tetris 참고 구현 |
| 136066-1101.c | MAME Atari Tetris 관련 참고 구현 |

추가로 기존 분석 보고서 report\_part1.md\~report\_part11.md를 활용한다.

## 2.3 외부 비교 자료

- MAME atetris.cpp
- MAME slapstic.cpp
- MAME m6502.cpp
- da65 역어셈블 결과

외부 자료는 동작 검증과 구조 이해를 위한 참고 자료이며 최종 구현의 종속성으로 사용하지 않는다.

---

# 3\. CPU 아키텍처 분석

## 3.1 MOS 6502 CPU 구조

다음 항목을 분석한다.

- Accumulator (A)
- X Register
- Y Register
- Stack Pointer (SP)
- Program Counter (PC)
- Processor Status Register (P)
- Carry Flag
- Zero Flag
- Interrupt Disable Flag
- Decimal Flag
- Break Flag
- Overflow Flag
- Negative Flag

## 3.2 명령어 실행 구조

다음 명령어 그룹을 검토한다.

- Load / Store
- Arithmetic
- Logical
- Shift / Rotate
- Branch
- Jump / Subroutine
- Stack
- Interrupt
- Flag Control

특히 원본 코드 분석에서 중요한 항목은 다음과 같다.

1. Zero Page 접근
2. 간접 주소 지정
3. 페이지 경계 접근
4. Branch 상대 주소 계산
5. Stack을 활용한 간접 호출
6. RTS 및 RTI 동작
7. Interrupt 진입과 복귀
8. Cycle Count 및 실행 시간

## 3.3 기존 C++ CPU 구현 검토

대상:

- m6502.h
- m6502.cpp

검토 항목:

- CPU 레지스터 모델
- 명령어 디코딩
- 주소 지정 모드
- 명령어별 실행 결과
- 플래그 갱신
- 메모리 접근 순서
- Stack 처리
- Interrupt 처리
- Cycle Count
- 비정상 opcode 처리

목표는 기존 CPU 구현이 6502의 필요한 동작을 정확하게 재현하는지 확인하는 것이다.

단, 최종 게임이 6502 명령어를 실행하는 방식으로 개발되지 않는다면 CPU 에뮬레이터는 최종 게임 런타임의 필수 요소가 아니라 분석 및 검증 도구로 분류한다.

---

# 4\. CPU 메모리 맵 분석

## 4.1 전체 주소 공간

6502의 16비트 주소 공간을 기준으로 원본 게임의 메모리 맵을 작성한다.

분석 대상:

- Zero Page
- Stack
- RAM
- I/O 영역
- Fixed ROM
- Bank Switching ROM
- Interrupt Vector

각 영역에 대해 다음을 확인한다.

- 시작 주소
- 종료 주소
- 크기
- 메모리 유형
- 읽기 및 쓰기 가능 여부
- 실제 사용 목적
- 관련 C++ 클래스

## 4.2 RAM 상세 분석

기존 11개 보고서에서 확인된 RAM 주소를 통합한다.

분석 대상:

- 게임 상태 변수
- 플레이어별 데이터
- 블록 데이터
- 게임판 데이터
- 점수 데이터
- 레벨 데이터
- 낙하 카운터
- 이벤트 큐
- 작업 슬롯
- 임시 연산 데이터
- 하드웨어 제어 데이터

RAM 변수별로 다음 정보를 기록한다.

| 항목 | 내용 |
| --- | --- |
| 주소 | CPU RAM 주소 |
| 크기 | 1바이트, 2바이트 등 |
| 변수명 | 분석용 명칭 |
| 자료형 | Unsigned, Signed, BCD 등 |
| 초기값 | 초기화 값 |
| 읽기 위치 | 관련 함수 및 주소 |
| 쓰기 위치 | 관련 함수 및 주소 |
| 용도 | 실제 게임상 의미 |
| 확정 여부 | 확정, 추정, 미확정 |

최종 결과물은 통합 RAM Variable Dictionary로 작성한다.

## 4.3 C++ 메모리 구현 분석

대상:

- tetris\_memory.h
- tetris\_memory.cpp

검토 사항:

- CPU 주소 공간 표현 방식
- RAM 배열 구조
- 메모리 읽기 및 쓰기 인터페이스
- 주소별 접근 분기
- I/O 접근 처리
- ROM 읽기 처리
- Bank Switching 연결
- 메모리 초기화
- 범위 검사
- 잘못된 주소 접근 처리

원본 하드웨어 메모리 구조와 C++ 메모리 모델의 대응표를 작성한다.

---

# 5\. ROM 아키텍처 및 Bank Switching 분석

## 5.1 Fixed ROM

대상:

- fixedrom.asm
- fixedrom.txt

분석 내용:

- Fixed ROM의 CPU 주소 범위
- 초기화 코드
- Reset Vector
- Interrupt Vector
- 공통 함수
- 시스템 제어 코드
- Bank Switching 관련 코드
- RAM 접근 함수
- 하드웨어 접근 함수

주요 함수별로 다음 내용을 기록한다.

- 시작 주소
- 종료 주소
- 함수 역할
- 입력 데이터
- 출력 데이터
- 변경되는 RAM 주소
- 호출 관계
- 관련 Bank

## 5.2 Bank ROM

분석 대상:

- Bank 0
- Bank 1
- Bank 2
- Bank 3

각 Bank에 대해 다음 정보를 정리한다.

1. CPU 주소 범위
2. ROM 물리적 오프셋
3. 코드 영역
4. 데이터 영역
5. 함수 진입점
6. 포인터 테이블
7. 공통 함수 참조
8. Bank 전환 의존성

최종적으로 Bank별 주소 매핑 테이블을 작성한다.

## 5.3 Slapstic 101

대상:

- slapstic.h
- slapstic.cpp
- MAME slapstic.cpp

분석 항목:

- Slapstic 101 상태 구조
- Bank 전환 조건
- 접근 주소 및 데이터 패턴
- 상태 전이
- 현재 Bank 관리
- CPU 메모리 접근과의 연결
- Bank 전환 후 코드 실행 흐름

특히 다음 관계를 명확하게 규명한다.

CPU Memory Access → Slapstic State Transition → Bank Selection → ROM Data Access

## 5.4 기존 C++ 구현 검증

Slapstic 구현이 원본의 Bank Switching 동작을 재현하는지 확인한다.

단순히 Bank 번호가 변경되는지만 확인하지 않고, 접근 순서와 상태 전이 조건까지 검토한다.

---

# 6\. ROM Loader 및 실행 환경 분석

대상:

- rom\_loader.h
- rom\_loader.cpp
- tetris\_machine.h
- tetris\_machine.cpp

분석 내용:

- ROM 데이터 입력 구조
- 파일 형식
- ROM 크기 및 영역 구분
- Bank별 데이터 배치
- 메모리 초기화 순서
- Machine 초기화
- CPU와 메모리 연결
- Hardware 연결
- Video 및 Audio 연결

중요한 검토 사항:

최종 실행 프로그램이 원본 ROM을 필요로 하지 않는다는 개발 원칙에 따라 ROM Loader의 역할을 구분한다.

- 역공학 및 테스트 도구
- 개발 중 데이터 검증 도구
- 최종 실행에 필요한 리소스 로더
- 최종 실행에서는 불필요한 기능

최종 게임 실행 시 원본 ROM 의존성이 남아 있지 않은지 확인한다.

---

# 7\. 하드웨어 메모리 및 장치 분석

## 7.1 POKEY

대상:

- pokey.h
- pokey.cpp

분석 항목:

- CPU 메모리 맵 연결
- 레지스터 구조
- 입력 및 출력 동작
- 난수 관련 동작
- 타이머 및 인터럽트 관련 기능
- 오디오 관련 기능

## 7.2 EEPROM

대상:

- eeprom.h
- eeprom.cpp

분석 항목:

- EEPROM 메모리 구조
- CPU 접근 인터페이스
- 읽기 및 쓰기
- 저장 데이터 형식
- 데이터 유지 방식
- 게임 설정 및 하이스코어 연계

세부적인 데이터 구조와 저장 알고리즘은 PART 6에서 심층 분석한다.

## 7.3 Watchdog

대상:

- watchdog.h
- watchdog.cpp

분석 항목:

- Watchdog 역할
- 갱신 조건
- 타임아웃 처리
- CPU 또는 Machine과의 연결
- 게임 실행에 미치는 영향

## 7.4 하드웨어 추상화

각 하드웨어 기능을 독립 C++ 클래스로 구성한 이유와 인터페이스를 분석한다.

원본 하드웨어의 실제 동작과 기존 구현의 동작을 구분하고 차이점을 기록한다.

---

# 8\. Machine 실행 및 시간 구조

대상:

- machine\_scheduler.h
- machine\_scheduler.cpp
- tetris\_machine.h
- tetris\_machine.cpp

분석 항목:

- Machine 초기화
- CPU 실행 주기
- Scheduler 구조
- Frame 처리
- 시간 단위
- CPU Cycle과 Frame 관계
- Hardware 갱신 주기
- Video 갱신 주기
- Audio 갱신 주기
- Interrupt 발생 조건

원본 게임의 시간적 동작을 재현하는 데 필요한 기준을 정리한다.

특히 게임의 낙하 속도, 입력 반복, 이벤트 처리 및 애니메이션이 프레임 기반인지 CPU Cycle 기반인지 구분한다.

실제 게임 규칙과 낙하 속도의 상세 알고리즘은 PART 3에서 다룬다.

---

# 9\. Video 및 Input 시스템의 메모리 연계

## 9.1 Video 시스템

분석 대상:

- palette.h/.cpp
- tetris\_video.h/.cpp
- tile\_decoder.h/.cpp
- framebuffer.h/.cpp
- sdl\_video.h/.cpp

분석 항목:

- 원본 그래픽 데이터 구조
- 타일 데이터 배치
- 색상 팔레트
- 그래픽 메모리 접근
- 화면 좌표 체계
- 프레임 버퍼
- 영상 출력 구조

PART 1에서는 메모리 및 하드웨어 연결 구조를 분석한다.

실제 게임 화면 구성과 그래픽 리소스의 상세 복원은 별도 분석 범위와 연계한다.

## 9.2 Input 시스템

대상:

- tetris\_input.h
- tetris\_input.cpp

분석 항목:

- 입력 장치 모델
- 입력 상태 저장
- CPU 메모리 접근
- 입력 신호 전달
- 입력 갱신 주기
- Machine과의 연결

실제 게임 조작 규칙과 입력 반응 알고리즘은 PART 4 및 후속 분석에서 다룬다.

---

# 10\. 전체 시스템 아키텍처 통합

기존 C++ 클래스들의 연결 관계를 정리한다.

다음 계층을 기준으로 실제 의존 관계를 분석한다.

1. CPU Core
2. Memory System
3. ROM 및 Bank Controller
4. Hardware
5. Machine Scheduler
6. Input System
7. Video System
8. Audio System
9. Machine Integration

각 클래스에 대해 다음을 확인한다.

- 클래스 책임
- 주요 멤버 변수
- 공개 인터페이스
- 내부 함수
- 의존 클래스
- 생성 및 소멸 순서
- 초기화 순서
- 데이터 전달 경로

최종적으로 Class Dependency Diagram과 System Architecture Diagram을 작성한다.

---

# 11\. 독립 C++ 게임 개발 관점의 구조 분류

본 프로젝트에서 특히 중요한 분석 항목이다.

기존 구현된 모듈을 모두 최종 게임에 포함해야 하는 것은 아니다.

각 모듈을 다음 세 가지로 분류한다.

## A. 최종 게임 필수 모듈

원본 ROM 없이 게임을 독립적으로 실행하기 위해 필요한 기능.

## B. 선택적 하드웨어 재현 모듈

원본 게임의 동작이나 시간적 특성을 정확하게 재현하는 데 필요한 경우에만 유지한다.

## C. 분석 및 검증 전용 모듈

원본 ROM의 실행 구조를 이해하거나 비교하기 위해 사용하지만 최종 게임 실행에는 필요하지 않은 기능.

특히 다음 항목을 검토한다.

- m6502
- slapstic
- rom\_loader
- tetris\_memory
- machine\_scheduler

이 모듈들이 최종 게임의 핵심 로직인지, 분석 도구인지, 선택적인 호환성 계층인지 명확하게 구분한다.

최종적으로 원본 ROM이 없어도 실행 가능한 독립 C++ 게임 아키텍처를 확정한다.

---

# 12\. 분석 결과물

PART 1의 최종 산출물은 다음과 같다.

| 번호 | 결과물 | 설명 |
| --- | --- | --- |
| 1 | CPU Architecture Specification | CPU 구조 및 실행 환경 |
| 2 | CPU Memory Map | 전체 메모리 맵 |
| 3 | RAM Variable Dictionary | RAM 변수 사전 |
| 4 | ROM Bank Mapping Table | Bank별 주소 매핑 |
| 5 | Slapstic Specification | Bank Switching 명세 |
| 6 | CPU Implementation Review | m6502 구현 검증 |
| 7 | Memory Implementation Review | 메모리 구현 검증 |
| 8 | Hardware Interface Specification | 하드웨어 인터페이스 |
| 9 | Machine Execution Specification | 실행 및 시간 구조 |
| 10 | C++ Class Dependency Diagram | 클래스 의존 관계 |
| 11 | Runtime Dependency Classification | 최종 실행 모듈 분류 |
| 12 | Unresolved Issues List | 미확정 사항 목록 |

---

# 13\. 분석 수행 방법

각 분석 항목은 다음 순서로 진행한다.

1. 기존 PART 1\~11 보고서에서 관련 내용을 추출한다.
2. 원본 어셈블리 및 역어셈블 결과와 대조한다.
3. MAME 참고 자료와 필요한 부분을 비교한다.
4. 기존 C++ 헤더 및 구현 파일을 확인한다.
5. 원본 동작과 C++ 구현의 대응 관계를 작성한다.
6. 불일치, 누락 및 추정 사항을 기록한다.
7. 향후 C++ 엔진 구현에 필요한 요구사항을 정리한다.

분석 근거는 반드시 원본 ROM 주소, 어셈블리 위치 또는 C++ 파일과 함수 위치에 연결한다.

---

# 14\. 분석 신뢰도 및 검증 기준

모든 주요 분석 결과에 다음 신뢰도 등급을 부여한다.

- A: 원본 어셈블리와 C++ 구현을 통해 확인
- B: 원본 어셈블리 또는 복수의 분석 자료로 확인
- C: 정황 및 동작 추론으로 확인
- D: 미확정 또는 추가 분석 필요

또한 기존 C++ 구현의 상태를 별도로 기록한다.

- 구현 확인
- 기능 확인
- 원본 동작과 일치 확인
- 일부 동작 불일치
- 추가 구현 필요
- 검증 불가

단순히 소스 코드가 존재한다는 이유만으로 구현 완료 또는 원본과 동일하다고 판단하지 않는다.

---

# 15\. PART 1 완료 조건

다음 조건을 충족해야 PART 1 분석 완료로 판단한다.

- [ ]CPU 주소 공간 및 메모리 맵 확정
- [ ]RAM 주요 변수의 주소와 용도 정리
- [ ]Fixed ROM 구조 분석
- [ ]Bank 0\~3 주소 매핑 분석
- [ ]Slapstic 101 동작 구조 분석
- [ ]CPU 초기화 및 인터럽트 구조 분석
- [ ]m6502 구현 검토
- [ ]tetris\_memory 구현 검토
- [ ]slapstic 구현 검토
- [ ]rom\_loader 역할 및 의존성 검토
- [ ]POKEY, EEPROM, Watchdog 연결 관계 분석
- [ ]Machine 실행 및 시간 구조 분석
- [ ]Video 및 Input의 메모리 연결 관계 분석
- [ ]전체 C++ 클래스 의존 관계 작성
- [ ]최종 게임 필수 모듈과 분석 전용 모듈 구분
- [ ]미확정 항목 및 후속 분석 과제 정리

---

# 16\. 후속 PART와의 연계

PART 1은 이후 분석의 기초 자료를 제공한다.

| 후속 PART | PART 1에서 제공하는 정보 |
| --- | --- |
| PART 2 | ROM 데이터 구조, 메모리 접근 및 블록 데이터 |
| PART 3 | RAM 변수, 점수 데이터 및 실행 시간 |
| PART 4 | CPU 초기화, 게임 상태 및 입력 구조 |
| PART 5 | 이벤트 큐, 메모리 구조 및 작업 실행 환경 |
| PART 6 | EEPROM 및 영구 데이터 접근 구조 |
| PART 7 | 함수, 주소, 데이터 흐름 및 클래스 관계 |
| PART 8 | 독립 C++ 엔진의 기본 아키텍처와 인터페이스 |

---

# 최종 분석 목표

PART 1의 최종 목표는 원본 Atari Tetris의 하드웨어 및 메모리 구조를 이해하는 데 그치지 않는다.

원본 ROM의 실행 구조를 독립 C++ 소프트웨어로 재구현하기 위해 필요한 기술적 기반을 확보하고, 현재 구현된 코드의 적합성과 한계를 명확하게 규명하는 것이다.

**최종적으로 다음 질문에 명확하게 답할 수 있어야 한다.**

1. 원본 게임의 CPU 및 메모리 구조는 어떻게 구성되어 있는가?
2. ROM Bank와 RAM은 어떤 방식으로 동작하는가?
3. 각 하드웨어 기능은 게임에 어떤 영향을 미치는가?
4. 기존 C++ 클래스는 원본의 어떤 기능을 재현하는가?
5. 기존 구현 중 최종 게임에 필요한 기능은 무엇인가?
6. 원본 ROM 없이 독립 실행하기 위해 어떤 구조를 유지하거나 변경해야 하는가?

이 질문에 대한 근거 있는 답변을 확보하는 것을 PART 1의 최종 완료 기준으로 한다.

