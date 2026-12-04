# PART 5. 이벤트 처리 및 타이밍 시스템 통합 분석 명세서

## Atari Tetris (1988) — Event Processing, CPU Timing & Synchronization

- 프로젝트: MYAPP\_02
- 분석 대상: Atari Tetris (1988)
- 문서 구분: 통합 분석 보고서 PART 5
- 선행 문서: PART 1\~4
- 분석 단계: 원본 시간 처리 및 이벤트 구조 역공학
- 최종 목적: 원본 Atari Tetris의 실행 주기와 이벤트 동작을 독립 C++ 엔진으로 재현

---

# 1\. 분석 목적

본 PART의 목적은 원본 Atari Tetris의 CPU 실행 주기, 게임 로직 처리 주기, 화면 갱신 주기, 타이머 및 하드웨어 이벤트 처리 방식을 분석하는 것이다.

단순히 게임이 일정 FPS로 실행되도록 구현하는 것이 아니라, 원본 하드웨어의 시간 흐름과 각 기능의 실행 관계를 재현하는 것이 핵심이다.

주요 분석 대상은 다음과 같다.

1. CPU 실행 주기
2. CPU Cycle 관리
3. Frame 및 VBlank 처리
4. 게임 로직 실행 주기
5. Scheduler 구조
6. 타이머 및 카운터
7. 하드웨어 이벤트
8. 인터럽트 처리
9. POKEY 시간 처리
10. Watchdog 처리
11. 입력 처리와 시간 동기화
12. Video 및 Audio 동기화
13. 기존 C++ Scheduler 검증

최종적으로 게임 로직, CPU, Video, Audio 및 Hardware가 동일한 시간 기준으로 동작하도록 하는 통합 시간 관리 명세를 작성한다.

# 2\. 분석 대상 및 참고 자료

## 2.1 원본 역공학 자료

| 파일 | 분석 목적 |
| --- | --- |
| fixedrom.asm | 시간 및 이벤트 관련 공통 코드 |
| fixedrom.txt | Fixed ROM 역어셈블 결과 |
| bank0rom.asm | 게임 시간 처리 및 이벤트 |
| bank1rom.asm | 게임 진행과 시간 관련 함수 |
| bank2rom.asm | 추가 이벤트 처리 |
| bank3rom.asm | 추가 이벤트 처리 |
| 136066-1100.c | 하드웨어 및 시스템 구조 비교 |
| 136066-1101.c | 하드웨어 및 시스템 구조 비교 |

## 2.2 기존 C++ 소스

| 모듈 | 파일 | 분석 목적 |
| --- | --- | --- |
| CORE | m6502.h/.cpp | CPU Cycle 및 명령 실행 |
| Machine | machine\_scheduler.h | Scheduler 인터페이스 |
| Machine | machine\_scheduler.cpp | 실행 주기 및 갱신 처리 |
| Machine | tetris\_machine.h/.cpp | 전체 Machine 실행 |
| CORE | tetris\_memory.h/.cpp | 메모리 접근 및 시간 관련 상태 |
| Hardware | pokey.h/.cpp | POKEY 시간 및 사운드 관련 처리 |
| Hardware | watchdog.h/.cpp | Watchdog 시간 처리 |
| Video | tetris\_video.h/.cpp | 게임 화면 갱신 |
| Video | framebuffer.h/.cpp | 프레임버퍼 처리 |
| Video | sdl\_video.h/.cpp | SDL 화면 출력 |
| Audio | audio\_mixer.h/.cpp | 오디오 믹싱 |
| Audio | sdl\_audio.h/.cpp | 오디오 출력 |

## 2.3 비교 자료

- MAME atetris.cpp
- MAME m6502.cpp
- MAME POKEY 관련 구현
- MAME Watchdog 관련 구현
- da65 역어셈블 결과

MAME은 원본 하드웨어 시간 및 이벤트 동작을 비교하기 위한 참고 자료로 사용한다.

최종 구현은 독립 C++ 클래스로 구성한다.

# 3\. 전체 시간 처리 구조 분석

## 3.1 시간 처리 계층

원본 게임의 시간 처리를 다음 계층으로 구분한다.

1. CPU 실행 시간
2. 하드웨어 시간
3. 인터럽트 및 이벤트 시간
4. 게임 로직 시간
5. 화면 갱신 시간
6. 오디오 처리 시간
7. 사용자 입력 시간

각 계층이 독립적으로 실행되는지, 특정 계층의 실행에 종속되는지 분석한다.

## 3.2 시간 흐름

다음 실행 관계를 조사한다.

CPU 실행 → 메모리 및 하드웨어 접근 → 타이머 갱신 → 이벤트 발생 → 인터럽트 처리 → 게임 로직 갱신 → 화면 및 오디오 반영

위 흐름은 분석을 위한 개념적 모델이며 실제 실행 순서는 원본 코드와 하드웨어 구조를 통해 확정한다.

## 3.3 시간 기준 통일

다음 시간 단위 사이의 관계를 정리한다.

- CPU Cycle
- Machine Cycle
- Frame
- VBlank
- Timer Tick
- Scheduler Tick
- Audio Sample

시간 단위별 변환 관계와 오차 발생 가능성을 분석한다.

# 4\. CPU 실행 주기 분석

## 4.1 CPU Clock

M6502 CPU의 실행 클럭을 확인한다.

분석 항목:

- CPU 모델
- 클럭 주파수
- 명령어별 Cycle
- 메모리 접근 Cycle
- 분기 명령 Cycle
- 인터럽트 처리 Cycle
- 명령 실행 시간 누적

## 4.2 명령어 실행 시간

m6502.cpp의 명령어 실행 구조를 분석한다.

확인 사항:

- 명령어별 Cycle 반환 방식
- CPU Cycle 누적 변수
- 명령어 실행 단위
- 명령 실행 중 이벤트 처리
- 분기 및 페이지 경계 추가 Cycle
- 예외적인 실행 시간 처리

## 4.3 CPU와 Machine 시간 관계

CPU가 소비한 Cycle이 Machine 시간에 어떻게 반영되는지 조사한다.

| 항목 | 분석 내용 |
| --- | --- |
| CPU Clock | 실제 클럭 기준 |
| Cycle Counter | 누적 실행 Cycle |
| 실행 단위 | 명령어 또는 Cycle |
| 시간 환산 | 초 및 프레임 변환 |
| Scheduler 연계 | 시간 전달 방식 |
| 이벤트 반영 | 이벤트 처리 시점 |

## 4.4 CPU 실행 정확도

CPU Cycle이 단순한 통계용 카운터인지 실제 Machine 시간 진행에 사용되는지 구분한다.

# 5\. Frame 및 화면 갱신 분석

## 5.1 원본 화면 주기

원본 하드웨어의 화면 출력 주기를 조사한다.

분석 항목:

- 화면 주사 구조
- 수직 동기 신호
- VBlank
- Frame 주기
- 화면 갱신 빈도
- CPU 실행과의 관계

실제 주파수는 원본 하드웨어 사양 및 MAME 설정을 통해 확인한다.

## 5.2 VBlank 처리

VBlank 관련 처리가 존재하는지 확인한다.

- VBlank 발생 조건
- 인터럽트 여부
- 화면 갱신 시점
- 게임 로직과의 관계
- 프레임 경계 처리
- 관련 RAM 변수

## 5.3 C++ Frame 처리

다음 소스를 조사한다.

- tetris\_video.cpp
- framebuffer.cpp
- sdl\_video.cpp
- machine\_scheduler.cpp

확인 항목:

- Frame 생성 시점
- 렌더링 호출 주기
- 화면 출력 주기
- 프레임버퍼 갱신
- 중복 렌더링
- 프레임 지연 처리

게임 로직의 시간 진행과 화면 렌더링을 분리하는 것이 가능한지 검토한다.

# 6\. Scheduler 구조 분석

## 6.1 기존 Scheduler 구조

machine\_scheduler.h/.cpp를 상세 분석한다.

확인 항목:

- Scheduler 클래스 책임
- 시간 누적 변수
- 실행 주기
- CPU 실행 호출
- 하드웨어 갱신 호출
- Video 갱신 호출
- Audio 갱신 호출
- Machine과의 연결 관계

## 6.2 Scheduler 실행 모델

현재 구현이 다음 중 어떤 방식인지 확인한다.

- 고정 시간 간격
- 가변 시간 간격
- CPU Cycle 기반
- Frame 기반
- 이벤트 기반
- 혼합 방식

## 6.3 실행 순서

Scheduler에서 각 모듈을 호출하는 순서를 추적한다.

| 순서 | 모듈 | 처리 기능 | 실행 기준 |
| --- | --- | --- | --- |
| 1 | CPU | 명령 실행 | Cycle |
| 2 | Hardware | 하드웨어 갱신 | 시간 |
| 3 | Timer | 타이머 처리 | 시간 |
| 4 | Game Logic | 게임 규칙 | 원본 기준 |
| 5 | Video | 화면 갱신 | Frame |
| 6 | Audio | 오디오 처리 | Sample/시간 |

위 표는 분석용 예시이며 실제 호출 순서는 기존 소스에서 추출한다.

## 6.4 Scheduler 오차 분석

- 시간 누적 오차
- 부동소수점 오차
- 정수 나눗셈 오차
- 프레임 지연
- 실행 시간 편차
- 장시간 실행 시 시간 드리프트

# 7\. 게임 로직 타이밍 분석

## 7.1 게임 로직 실행 주기

PART 3에서 정의한 게임 로직이 어떤 시간 기준으로 실행되는지 확인한다.

분석 항목:

- 블록 자동 낙하
- 입력 처리
- 블록 이동
- 블록 회전
- 블록 고정
- 라인 삭제
- 점수 계산
- 레벨 변경
- 게임 종료 판정

## 7.2 낙하 타이머

자동 낙하에 사용되는 타이머 구조를 분석한다.

- 타이머 변수
- 초기값
- 증가 방식
- 임계값
- 레벨별 변경
- 타이머 리셋 조건
- 게임 상태별 처리

## 7.3 게임 이벤트와 타이머

게임 이벤트가 시간에 따라 발생하는지 또는 특정 게임 상태 변경에 의해 발생하는지 구분한다.

# 8\. 하드웨어 타이머 및 이벤트 분석

## 8.1 하드웨어 이벤트 구조

다음 이벤트를 조사한다.

- Timer Event
- Interrupt Event
- Watchdog Event
- Audio Event
- Video Event
- Input Event
- Machine Reset Event

각 이벤트의 발생 조건과 처리 위치를 확인한다.

## 8.2 이벤트 발생 및 전달

이벤트 처리 구조를 분석한다.

- 이벤트 발생 주체
- 이벤트 발생 조건
- 이벤트 상태 저장
- 이벤트 전달 방식
- 이벤트 처리 함수
- 이벤트 처리 완료 조건

## 8.3 이벤트 우선순위

동시에 여러 이벤트가 발생하는 경우 처리 순서와 우선순위를 조사한다.

- 인터럽트 우선순위
- 하드웨어 이벤트 순서
- CPU 실행과의 관계
- 게임 로직과의 관계

원본에 정의된 우선순위와 C++ 구현의 처리 순서를 비교한다.

# 9\. 인터럽트 시스템 분석

## 9.1 인터럽트 구조

M6502의 인터럽트 처리와 원본 하드웨어의 연결 관계를 분석한다.

확인 항목:

- IRQ
- NMI
- Reset
- 인터럽트 발생 조건
- 인터럽트 활성화 상태
- 인터럽트 마스킹
- 인터럽트 벡터

## 9.2 인터럽트 처리 흐름

CPU에서 인터럽트가 처리되는 과정을 조사한다.

- 인터럽트 신호 발생
- CPU 인터럽트 검사
- 현재 실행 상태 처리
- 스택 저장
- 인터럽트 벡터 참조
- 인터럽트 서비스 루틴 실행
- 복귀 처리

## 9.3 C++ 인터럽트 구현 검증

m6502.cpp에서 인터럽트가 실제로 구현되어 있는지 확인한다.

다음 항목을 검증한다.

- IRQ 입력 인터페이스
- NMI 입력 인터페이스
- 인터럽트 처리 시점
- CPU Cycle 소비
- 인터럽트 마스크 처리
- 인터럽트 복귀

원본에 사용되지 않는 인터럽트 기능과 CPU 코어의 일반 기능을 구분한다.

# 10\. POKEY 시간 처리 분석

## 10.1 POKEY 구조

pokey.h/.cpp를 분석한다.

확인 항목:

- POKEY Clock
- Timer Counter
- Audio Channel
- 주파수 분주
- 타이머 인터럽트
- 레지스터 접근
- 상태 갱신 주기

## 10.2 CPU와 POKEY 시간 동기화

CPU Cycle이 POKEY 시간으로 변환되는 방식을 확인한다.

- Clock 기준
- 분주 비율
- 누적 Cycle
- 타이머 갱신
- 오디오 샘플 생성
- 시간 오차

## 10.3 오디오 이벤트

오디오 관련 이벤트의 발생 및 전달 방식을 조사한다.

- 레지스터 쓰기
- 음원 상태 변경
- 타이머 이벤트
- 오디오 버퍼
- 샘플 생성
- SDL Audio 전달

오디오 음향 특성의 상세 분석은 별도 오디오 구현 검증과 연계한다.

# 11\. Watchdog 및 Machine Reset 분석

## 11.1 Watchdog 구조

watchdog.h/.cpp를 분석한다.

- Watchdog 초기화
- 타이머 설정
- 카운터 증가
- 재설정 조건
- 만료 조건
- Reset 요청

## 11.2 Watchdog 동작

Watchdog이 정상 동작하는 동안의 상태 갱신 방식을 조사한다.

## 11.3 Reset 연계

Watchdog 만료 시 Machine과 CPU 및 하드웨어가 어떤 상태로 변경되는지 분석한다.

다음 항목을 구분한다.

- CPU Reset
- Machine Reset
- Game Reset
- 게임 재시작

각 초기화 범위와 데이터 유지 여부를 PART 1 및 PART 6과 연계한다.

# 12\. 입력 및 이벤트 동기화 분석

## 12.1 입력 처리 시점

PART 4의 입력 시스템과 연계한다.

- SDL 입력 수집 시점
- 논리 입력 갱신 시점
- CPU 입력 포트 반영 시점
- 게임 로직 입력 검사 시점
- 입력 처리 지연

## 12.2 입력 상태 동기화

입력이 프레임 단위로 갱신되는지 또는 CPU 실행과 연동되는지 조사한다.

## 12.3 입력과 게임 이벤트 관계

버튼 입력이 게임 상태 변경 이벤트를 발생시키는 구조를 분석한다.

# 13\. Video 및 Audio 동기화

## 13.1 Video 동기화

- CPU 실행과 화면 갱신
- Framebuffer 갱신
- 렌더링 호출
- 화면 출력
- 프레임 지연

## 13.2 Audio 동기화

- CPU 실행과 오디오 생성
- 오디오 샘플 주기
- 버퍼 크기
- SDL Audio Callback
- 버퍼 언더런 및 오버런
- 오디오 시간 드리프트

## 13.3 독립 실행 주기

Video와 Audio가 게임 로직 실행 주기에 종속되는지, 별도 실행 주기를 가지는지 확인한다.

# 14\. 기존 C++ Scheduler 구현 검증

대상 파일:

- machine\_scheduler.h
- machine\_scheduler.cpp
- tetris\_machine.h
- tetris\_machine.cpp
- m6502.h
- m6502.cpp
- pokey.h
- pokey.cpp
- watchdog.h
- watchdog.cpp
- sdl\_video.h
- sdl\_audio.h

## 14.1 검증 항목

| 기능 | 원본 기준 | C++ 대응 | 검증 항목 |
| --- | --- | --- | --- |
| CPU Clock | 하드웨어 기준 | CPU 구현 | 주파수 |
| CPU Cycle | 명령어별 Cycle | CPU Counter | Cycle 정확도 |
| Frame | 원본 화면 주기 | Video/Scheduler | 프레임 주기 |
| VBlank | 원본 하드웨어 | 관련 구현 확인 | 이벤트 시점 |
| Game Timer | 원본 타이머 | Scheduler | 시간 정확도 |
| IRQ | CPU 인터럽트 | m6502 | 처리 정확도 |
| NMI | CPU 인터럽트 | m6502 | 처리 정확도 |
| POKEY | 하드웨어 시간 | pokey | 동기화 |
| Watchdog | 원본 만료 조건 | watchdog | Reset |
| Audio | 원본 음원 시간 | Audio Mixer | 출력 주기 |

## 14.2 구현 상태 분류

각 기능을 다음 상태로 구분한다.

- 구현 확인
- 동작 확인
- 원본과 일치 확인
- 일부 불일치
- 미구현
- 검증 불가

## 14.3 주요 시간 오류

다음 문제의 존재 여부를 확인한다.

- CPU 실행 시간과 실제 시간 불일치
- 게임 로직과 렌더링 시간 혼합
- 프레임 기반 낙하 처리
- 부정확한 타이머 환산
- 시간 누적 오차
- CPU 실행 지연
- 오디오와 비디오 동기화 불일치
- Reset 후 타이머 잔존

# 15\. 독립 C++ Timing Engine 설계 요구사항

최종 엔진에서는 다음 구성 요소를 검토한다.

- MachineScheduler
- MasterClock
- CpuClock
- TimerManager
- EventManager
- InterruptController
- VideoClock
- AudioClock
- Watchdog

이는 설계 후보이며 기존 구현을 확인한 후 통합 또는 분리 여부를 결정한다.

## 15.1 설계 원칙

1. CPU Cycle을 시간 계산의 기준으로 활용할 수 있어야 한다.
2. 하드웨어별 시간 갱신을 독립적으로 관리한다.
3. 게임 로직과 화면 렌더링을 분리한다.
4. 이벤트 발생 시점을 추적할 수 있어야 한다.
5. 타이머와 인터럽트의 처리 순서를 보존한다.
6. 장시간 실행에도 시간 오차가 누적되지 않도록 한다.
7. Audio와 Video의 시간 기준을 일관되게 유지한다.
8. Watchdog과 Reset 처리를 통합한다.
9. 원본 하드웨어의 실행 특성을 불필요하게 단순화하지 않는다.

# 16\. 테스트 및 검증 계획

## 16.1 CPU Timing 테스트

- 명령어별 Cycle
- 분기 Cycle
- 페이지 경계 Cycle
- 인터럽트 Cycle
- 누적 Cycle

## 16.2 Scheduler 테스트

- 기본 실행 주기
- 시간 누적
- 실행 순서
- 프레임 지연
- 장시간 실행
- 시간 오차

## 16.3 Timer 테스트

- 초기화
- 카운터 증가
- 만료 조건
- 재설정
- 게임 상태별 동작

## 16.4 Interrupt 테스트

- IRQ 발생
- IRQ 마스킹
- NMI 발생
- 인터럽트 처리
- 인터럽트 복귀
- Cycle 소비

## 16.5 Watchdog 테스트

- 초기화
- 정상 갱신
- 만료
- Reset 요청
- Reset 이후 상태

## 16.6 Video 및 Audio 테스트

- Frame 주기
- 화면 갱신
- 오디오 샘플 생성
- 오디오 버퍼 처리
- 장시간 동기화
- 출력 지연

## 16.7 통합 테스트

CPU 실행 → 시간 누적 → 하드웨어 갱신 → 이벤트 처리 → 게임 로직 → Video 및 Audio 반영의 전체 흐름을 검증한다.

# 17\. 분석 신뢰도 및 근거 관리

각 분석 결과에 다음 신뢰도 등급을 부여한다.

- A: 원본 어셈블리와 C++ 구현을 대조하여 확인
- B: 원본 어셈블리 또는 복수 자료로 확인
- C: 분석 자료를 기반으로 추론
- D: 미확정

주요 분석 결과에 다음 정보를 기록한다.

- CPU 주소
- ROM Bank
- 관련 함수
- 관련 RAM 변수
- CPU Cycle
- 타이머 값
- 이벤트 발생 조건
- C++ 파일
- C++ 함수
- 테스트 결과

# 18\. PART 5 최종 산출물

| 번호 | 산출물 | 내용 |
| --- | --- | --- |
| 1 | CPU Timing Specification | CPU 실행 시간 |
| 2 | Cycle Management Specification | Cycle 관리 |
| 3 | Frame Timing Specification | Frame 및 VBlank |
| 4 | Scheduler Specification | Scheduler 구조 |
| 5 | Game Timer Specification | 게임 타이머 |
| 6 | Hardware Event Specification | 하드웨어 이벤트 |
| 7 | Interrupt Specification | IRQ 및 NMI |
| 8 | POKEY Timing Specification | POKEY 시간 처리 |
| 9 | Watchdog Specification | Watchdog 및 Reset |
| 10 | Input Synchronization Specification | 입력 동기화 |
| 11 | Video Synchronization Specification | Video 동기화 |
| 12 | Audio Synchronization Specification | Audio 동기화 |
| 13 | C++ Timing Review | 기존 구현 검증 |
| 14 | Independent Timing Engine Design | 독립 엔진 설계 |
| 15 | Timing Test Specification | 검증 기준 |
| 16 | Unresolved Issues List | 미확정 사항 |

# 19\. PART 5 분석 완료 조건

- [ ]원본 CPU Clock 확인
- [ ]CPU 명령어별 Cycle 확인
- [ ]CPU Cycle 누적 구조 확인
- [ ]Frame 주기 확인
- [ ]VBlank 처리 확인
- [ ]Scheduler 실행 모델 확인
- [ ]Scheduler 호출 순서 확인
- [ ]게임 로직 시간 처리 확인
- [ ]자동 낙하 타이머 확인
- [ ]하드웨어 타이머 확인
- [ ]이벤트 발생 및 전달 구조 확인
- [ ]IRQ 처리 확인
- [ ]NMI 처리 확인
- [ ]POKEY 시간 동기화 확인
- [ ]Watchdog 동작 확인
- [ ]Reset 처리 범위 확인
- [ ]입력과 Scheduler 동기화 확인
- [ ]Video 시간 동기화 확인
- [ ]Audio 시간 동기화 확인
- [ ]기존 C++ Scheduler 검증
- [ ]독립 Timing Engine 설계
- [ ]테스트 및 검증 기준 작성

# 20\. 후속 PART와의 연계

| PART | 연계 내용 |
| --- | --- |
| PART 1 | CPU 및 메모리 아키텍처 |
| PART 2 | 블록 이동 및 게임 처리 |
| PART 3 | 낙하 속도와 게임 시간 |
| PART 4 | 입력 처리 및 동기화 |
| PART 6 | EEPROM 및 영구 데이터 |
| PART 7 | 전체 함수 호출 및 데이터 흐름 |
| PART 8 | 독립 C++ 엔진 최종 아키텍처 |

---

# 최종 분석 목표

PART 5의 최종 목표는 원본 Atari Tetris의 시간 처리와 이벤트 시스템을 독립 C++ 환경에서 정확하게 재현하는 것이다.

특히 CPU Cycle, Frame, Timer, Interrupt 및 Scheduler의 관계를 규명하여 단순한 FPS 기반 게임이 아니라 원본 하드웨어의 시간 흐름을 반영하는 엔진을 구축해야 한다.

**PART 5는 독립 C++ 게임 엔진의 Timing Engine, Event Manager 및 Hardware Synchronization을 구현하기 위한 기준 명세서로 사용한다.**

