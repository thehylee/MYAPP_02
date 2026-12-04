# PART 8. 독립 C++ 게임 엔진 최종 아키텍처 통합 명세서

## Atari Tetris (1988) — Standalone C++ Engine Architecture & Implementation Specification

- 프로젝트: MYAPP\_02
- 분석 대상: Atari Tetris (1988)
- 문서 구분: 통합 분석 보고서 PART 8
- 선행 문서: PART 1\~7
- 분석 단계: 최종 엔진 아키텍처 및 구현 명세
- 개발 언어: C++
- 그래픽 및 오디오: SDL 기반
- 개발 방향: 독립 실행형 Native C++ Engine
- 최종 목표: 원본 ROM 없이 원본 Atari Tetris의 게임 동작을 재현

---

# 1\. 프로젝트 최종 목표

## 1.1 개발 목표

본 프로젝트의 최종 목표는 1988년 Atari Tetris의 게임 동작을 역공학 분석하여 원본 ROM 없이 독립적으로 실행되는 C++ 게임 엔진을 제작하는 것이다.

단순히 테트리스 게임을 새로 만드는 것이 아니라 원본 게임의 동작 특성을 분석하고 이를 재현하는 것이 핵심이다.

재현 대상은 다음과 같다.

1. 게임 시작 및 초기화
2. 게임판 구조
3. 테트로미노 생성
4. 블록 이동 및 회전
5. 자동 낙하
6. 충돌 검사
7. 블록 고정
8. 라인 삭제
9. 점수 계산
10. 레벨 및 난이도
11. 게임 종료
12. 게임 설정
13. 입력 처리
14. 화면 출력
15. 사운드 출력
16. EEPROM 및 영구 데이터
17. 게임 타이밍
18. 원본 특유의 게임 동작

## 1.2 개발 환경

| 항목 | 기술 |
| --- | --- |
| 언어 | C++ |
| 그래픽 | SDL |
| 오디오 | SDL Audio |
| 화면 데이터 | Framebuffer |
| 메모리 | 독립 C++ 클래스 |
| 영구 데이터 | 파일 기반 저장소 |
| 빌드 | 프로젝트 빌드 시스템에 맞춰 확정 |
| 외부 게임 프레임워크 | 사용하지 않음 |
| MAME | 비교 및 분석 자료로만 사용 |
| 원본 ROM | 최종 실행에 사용하지 않음 |

## 1.3 개발 원칙

다음 원칙을 반드시 준수한다.

- 원본 ROM의 기능과 동작을 우선적으로 분석한다.
- 기존 구현 코드를 충분히 검토한 뒤 신규 클래스를 추가한다.
- 동일한 기능을 여러 클래스에서 중복 구현하지 않는다.
- 게임 로직과 화면 출력 로직을 분리한다.
- 게임 로직과 입력 장치를 분리한다.
- 시간 처리와 게임 규칙을 분리한다.
- EEPROM과 일반 RAM을 분리한다.
- 원본에서 확인된 수치와 규칙을 임의로 변경하지 않는다.
- 구현 완료와 원본 동작 검증 완료를 구분한다.

# 2\. PART 1\~7 통합 분석 결과 반영

PART 8은 앞선 분석 결과를 통합하는 최종 설계 문서다.

| 선행 PART | 주요 분석 결과 | PART 8 반영 영역 |
| --- | --- | --- |
| PART 1 | ROM 및 메모리 아키텍처 | 메모리 및 시스템 구조 |
| PART 2 | 블록 및 게임판 알고리즘 | Game Logic |
| PART 3 | 게임 규칙 및 점수 | Score / Level |
| PART 4 | 입력 및 게임 모드 | Input / Configuration |
| PART 5 | 이벤트 및 타이밍 | Scheduler / Timing |
| PART 6 | EEPROM 및 영구 데이터 | Persistent Storage |
| PART 7 | 게임 엔진 및 데이터 흐름 | 전체 실행 구조 |

각 PART의 분석 결과는 구현 명세의 근거로 사용한다.

분석 결과가 서로 충돌하는 경우 임의로 통합하지 않고 미확정 사항으로 분류하여 추가 분석한다.

# 3\. 최종 엔진 아키텍처

## 3.1 전체 모듈 구조

엔진을 다음 계층으로 구성한다.

| 계층 | 모듈 | 주요 책임 |
| --- | --- | --- |
| Application | GameApplication | 프로그램 실행 및 종료 |
| Machine | TetrisMachine | 전체 게임 시스템 관리 |
| Game | GameController | 게임 진행 제어 |
| Game | GameState | 게임 상태 관리 |
| Game | GameBoard | 게임판 관리 |
| Game | PieceManager | 블록 생성 및 관리 |
| Game | CollisionSystem | 충돌 검사 |
| Game | ScoreManager | 점수 관리 |
| Game | LevelManager | 레벨 관리 |
| Input | TetrisInput | 사용자 입력 |
| Timing | MachineScheduler | 시간 및 이벤트 |
| Video | TetrisVideo | 화면 데이터 생성 |
| Video | TileDecoder | 타일 데이터 처리 |
| Video | Framebuffer | 화면 버퍼 |
| Video | Palette | 색상 관리 |
| Audio | AudioMixer | 사운드 믹싱 |
| Audio | SDLAudio | 오디오 출력 |
| Hardware | POKEY | 사운드 하드웨어 동작 모델 |
| Hardware | EEPROM | 비휘발성 메모리 |
| Hardware | Watchdog | 감시 및 Reset |
| Storage | PersistentStorage | 파일 저장 및 복원 |

위 구조는 최종 설계 후보이며 기존 클래스와 기능이 중복되는 경우 기존 구현을 우선 활용한다.

## 3.2 전체 아키텍처 다이어그램

mermaid

```mermaid
flowchart TB
    APP["GameApplication"]
    MACHINE["TetrisMachine"]

    INPUT["TetrisInput"]
    SCHEDULER["MachineScheduler"]

    GAME["GameController"]
    STATE["GameState"]
    BOARD["GameBoard"]
    PIECE["PieceManager"]
    COLLISION["CollisionSystem"]
    SCORE["ScoreManager"]
    LEVEL["LevelManager"]

    VIDEO["TetrisVideo"]
    FRAME["Framebuffer"]
    AUDIO["AudioMixer"]

    POKEY["POKEY"]
    EEPROM["EEPROM"]
    WATCHDOG["Watchdog"]
    STORAGE["PersistentStorage"]

    APP --> MACHINE
    MACHINE --> INPUT
    MACHINE --> SCHEDULER
    MACHINE --> GAME

    GAME --> STATE
    GAME --> BOARD
    GAME --> PIECE
    GAME --> COLLISION
    GAME --> SCORE
    GAME --> LEVEL

    GAME --> VIDEO
    VIDEO --> FRAME

    GAME --> AUDIO
    AUDIO --> POKEY

    MACHINE --> EEPROM
    MACHINE --> WATCHDOG
    EEPROM --> STORAGE
```

## 3.3 설계상 중요한 구분

본 프로젝트에서는 두 가지 실행 구조를 명확하게 구분한다.

**A. Native Game Engine**

- 원본 ROM을 실행하지 않는다.
- C++ 코드가 게임 규칙을 직접 실행한다.
- 게임 상태는 독립적인 C++ 객체로 관리한다.
- 입력과 출력은 SDL을 통해 처리한다.

**B. Hardware Reference / Compatibility Layer**

- M6502
- Slapstic
- ROM Loader
- Memory Map
- POKEY
- EEPROM

이 영역은 원본 하드웨어의 동작을 분석하거나 검증하는 데 사용한다.

원본 ROM 없이 게임 로직을 직접 실행하는 최종 엔진에서는 M6502와 Slapstic을 게임 로직 실행의 필수 의존성으로 만들지 않는다.

기존 하드웨어 관련 코드는 분석 및 검증에 유용하므로 무조건 삭제하지 않는다.

# 4\. 기존 C++ 소스 재사용 및 재구성

## 4.1 기존 구현 파일

### CORE

| 파일 | 처리 방향 |
| --- | --- |
| m6502.h/.cpp | 하드웨어 참조 계층 유지 |
| tetris\_memory.h/.cpp | 메모리 기능 분석 후 분리 |
| slapstic.h/.cpp | 하드웨어 참조 계층 유지 |
| rom\_loader.h/.cpp | 분석 및 테스트 용도로 유지 |

### Video

| 파일 | 처리 방향 |
| --- | --- |
| palette.h/.cpp | 재사용 |
| tetris\_video.h/.cpp | 재사용 및 확장 |
| tile\_decoder.h/.cpp | 원본 그래픽 구조 검증 후 재사용 |
| framebuffer.h/.cpp | 재사용 |
| sdl\_video.h/.cpp | 재사용 |

### Machine

| 파일 | 처리 방향 |
| --- | --- |
| tetris\_input.h/.cpp | 재사용 및 확장 |
| machine\_scheduler.h/.cpp | 시간 처리 검증 후 재사용 |
| tetris\_machine.h/.cpp | 전체 시스템 관리자로 재구성 |

### Hardware

| 파일 | 처리 방향 |
| --- | --- |
| pokey.h/.cpp | 사운드 하드웨어 모델 |
| eeprom.h/.cpp | 영구 데이터 인터페이스 |
| watchdog.h/.cpp | Reset 및 감시 기능 |

### Audio

| 파일 | 처리 방향 |
| --- | --- |
| audio\_mixer.h/.cpp | 재사용 |
| sdl\_audio.h/.cpp | 재사용 |

## 4.2 신규 클래스 후보

기존 클래스에 없는 기능만 신규로 구현한다.

| 클래스 | 책임 |
| --- | --- |
| GameController | 게임 진행 제어 |
| GameState | 게임 상태 |
| GameBoard | 게임판 데이터 |
| PieceManager | 테트로미노 생성 및 관리 |
| CollisionSystem | 충돌 검사 |
| ScoreManager | 점수 계산 및 관리 |
| LevelManager | 레벨 및 낙하 속도 |
| ConfigurationManager | 게임 설정 |
| PersistentStorage | 파일 기반 저장 |
| GameRenderer | 게임 화면 표현 |

실제 신규 클래스 확정 전에 기존 코드에서 동일 기능이 이미 구현되어 있는지 조사한다.

# 5\. Game State 설계

## 5.1 상태 정의

게임 상태는 다음과 같이 구분한다.

| 상태 | 의미 |
| --- | --- |
| BOOT | 프로그램 시작 |
| INITIALIZING | 시스템 초기화 |
| ATTRACT | 대기 및 데모 화면 |
| READY | 게임 시작 준비 |
| PLAYING | 게임 진행 |
| PIECE\_LOCK | 블록 고정 처리 |
| LINE\_CLEAR | 라인 삭제 처리 |
| GAME\_OVER | 게임 종료 |
| RESETTING | 게임 초기화 |

실제 원본 게임에서 상태가 명시적인 변수로 관리되는지 또는 여러 변수의 조합으로 관리되는지는 PART 7의 분석 결과를 기준으로 확정한다.

## 5.2 상태 전이

mermaid

```mermaid
stateDiagram-v2
    [*] --> BOOT
    BOOT --> INITIALIZING
    INITIALIZING --> ATTRACT
    ATTRACT --> READY
    READY --> PLAYING
    PLAYING --> PIECE_LOCK
    PIECE_LOCK --> LINE_CLEAR
    LINE_CLEAR --> PLAYING
    PLAYING --> GAME_OVER
    GAME_OVER --> ATTRACT
    GAME_OVER --> RESETTING
    RESETTING --> READY
```

이 다이어그램은 C++ 설계를 위한 개념 모델이다. 원본의 실제 상태 전이와 차이가 있는 부분은 구현 전에 조정한다.

## 5.3 상태 관리 요구사항

- 상태 변경은 중앙에서 관리한다.
- 허용되지 않은 상태 전이를 방지한다.
- 게임 종료 상태에서 일반적인 블록 처리가 진행되지 않도록 한다.
- Reset 시 초기화 대상과 유지 대상이 구분되어야 한다.
- 상태 변경 이벤트는 Video 및 Audio 시스템과 연동할 수 있어야 한다.

# 6\. GameBoard 설계

## 6.1 게임판 데이터

게임판은 독립적인 자료구조로 관리한다.

cpp

```cpp
class GameBoard {
public:
    void initialize();

    bool isOccupied(int x, int y) const;

    void setCell(int x, int y, int value);

    void clearLines();

    int getCell(int x, int y) const;

private:
    // 실제 크기와 데이터 형식은
    // 원본 분석 결과에 따라 확정
};
```

위 코드는 인터페이스 설계 예시다.

게임판의 실제 크기, 메모리 배치, 셀 표현 방식은 PART 2의 분석 결과를 기준으로 확정한다.

## 6.2 게임판 기능

- 게임판 초기화
- 블록 고정
- 셀 조회
- 셀 변경
- 충돌 검사 지원
- 라인 완성 여부 확인
- 라인 삭제
- 상단 빈 공간 이동
- 게임 종료 조건 검사

## 6.3 원본 데이터 구조 보존

원본에서 확인된 게임판의 데이터 표현 방식과 C++ 내부 표현 방식을 비교한다.

내부 표현을 변경하더라도 게임 동작 결과가 동일해야 한다.

# 7\. PieceManager 설계

## 7.1 주요 책임

- 블록 종류 결정
- 블록 생성
- 회전 상태 관리
- 현재 위치 관리
- 다음 블록 관리
- 블록 이동
- 블록 고정 요청

## 7.2 블록 데이터

cpp

```cpp
struct Piece {
    int type;
    int rotation;
    int x;
    int y;
};
```

실제 원본이 사용하는 블록 번호, 회전 인덱스 및 좌표 규칙을 조사하여 매핑한다.

## 7.3 블록 생성

다음 항목을 원본과 대조한다.

- 난수 발생 방식
- 블록 선택 테이블
- 블록 생성 순서
- 다음 블록 결정 시점
- 초기 위치
- 회전 상태 초기화

## 7.4 회전 및 이동

회전과 이동은 단순 좌표 변경으로 처리하지 않고 원본의 충돌 및 허용 조건을 반영한다.

상세 알고리즘은 PART 2를 기준으로 한다.

# 8\. CollisionSystem 설계

## 8.1 주요 기능

- 좌우 이동 충돌 검사
- 아래 방향 충돌 검사
- 회전 충돌 검사
- 게임판 경계 검사
- 기존 고정 블록과의 충돌 검사
- 블록 고정 가능 여부 확인

## 8.2 인터페이스

cpp

```cpp
class CollisionSystem {
public:
    bool canMove(
        const GameBoard& board,
        const Piece& piece,
        int dx,
        int dy
    ) const;

    bool canRotate(
        const GameBoard& board,
        const Piece& piece,
        int rotation
    ) const;
};
```

## 8.3 검증 원칙

원본과 다른 벽 회전 보정이나 충돌 허용 규칙을 임의로 추가하지 않는다.

# 9\. ScoreManager 및 LevelManager 설계

## 9.1 ScoreManager

주요 기능:

- 현재 점수 관리
- 라인 삭제 점수 반영
- 점수 누적
- 최고 점수 비교
- 점수 표시 데이터 생성
- 영구 저장 요청

cpp

```cpp
class ScoreManager {
public:
    void reset();

    void addScore(int value);

    int getScore() const;

    int getHighScore() const;
};
```

점수 계산식과 점수 갱신 조건은 PART 3의 확정 결과를 사용한다.

## 9.2 LevelManager

주요 기능:

- 현재 레벨 관리
- 레벨 변경 조건
- 낙하 간격 계산
- 레벨별 게임 속도
- 점수 및 라인 데이터 연계

## 9.3 점수와 레벨의 분리

ScoreManager와 LevelManager는 별도 클래스로 유지한다.

단, 레벨 변경에 점수나 라인 수가 사용되는 경우 GameController가 데이터 전달을 관리한다.

# 10\. Input System 설계

## 10.1 입력 처리 구조

text

```text
SDL Input
    |
    v
TetrisInput
    |
    v
Input State
    |
    v
GameController
    |
    v
Game Logic
```

## 10.2 지원 입력

- Left
- Right
- Rotate
- Down
- Start
- Coin
- Service
- 기타 원본 입력

실제 버튼의 기능과 조합은 PART 4를 기준으로 한다.

## 10.3 입력 처리 요구사항

- 키 입력과 게임 로직을 분리한다.
- 키보드 및 향후 컨트롤러 입력을 지원할 수 있어야 한다.
- 입력 유지와 입력 순간 발생을 구분한다.
- 반복 입력 및 입력 지연은 원본 규칙을 기준으로 한다.
- 게임 종료 상태에서 허용되는 입력을 구분한다.

# 11\. Timing 및 Scheduler 설계

## 11.1 기본 원칙

게임 시간, CPU 참조 시간, 화면 갱신 시간, 오디오 시간을 구분한다.

Native Game Engine에서는 CPU 명령어 실행을 게임 로직의 필수 조건으로 만들지 않는다.

## 11.2 시간 처리 구조

text

```text
Main Loop
    |
    v
MachineScheduler
    |
    +--> Input Update
    |
    +--> Game Timing
    |
    +--> Piece Fall
    |
    +--> Game Events
    |
    +--> Video Update
    |
    +--> Audio Update
```

## 11.3 시간 처리 요구사항

- 고정 시간 간격 또는 원본에 대응하는 시간 모델을 사용한다.
- 프레임 속도에 따라 게임 속도가 달라지지 않도록 한다.
- 낙하 타이밍과 입력 반복 타이밍을 구분한다.
- 프레임 누적 오차를 관리한다.
- 일시 정지 및 재개를 지원한다.
- Reset 이후 시간 카운터를 적절히 초기화한다.

## 11.4 원본 타이밍 재현

PART 5에서 확인된 카운터 및 이벤트 처리 방식을 기준으로 한다.

단순히 현대적인 60 FPS 게임으로 변환하는 과정에서 원본의 낙하 속도와 입력 반응 특성을 잃지 않도록 한다.

# 12\. Video System 설계

## 12.1 구성

기존 구현을 최대한 활용한다.

- Palette
- TileDecoder
- Framebuffer
- TetrisVideo
- SDLVideo

## 12.2 처리 흐름

text

```text
Game State
    |
    v
Video Data
    |
    v
Tile / Sprite Processing
    |
    v
Palette
    |
    v
Framebuffer
    |
    v
SDL Display
```

## 12.3 화면 표현

- 게임판
- 현재 블록
- 다음 블록
- 점수
- 레벨
- 게임 상태
- 시작 화면
- 게임 종료 화면
- 원본 화면 구성 요소

## 12.4 그래픽 재현

원본 그래픽 자료에서 확인된 다음 항목을 반영한다.

- 타일 데이터
- 그래픽 패턴
- 팔레트
- 타일 배치
- 화면 좌표
- 색상 인덱스
- 화면 갱신 규칙

원본과 화면 배치 및 색상이 일치하는지 별도로 검증한다.

# 13\. Audio System 설계

## 13.1 구성

- POKEY
- AudioMixer
- SDLAudio

## 13.2 처리 흐름

text

```text
Game Event
    |
    v
Sound Event
    |
    v
POKEY Model
    |
    v
AudioMixer
    |
    v
SDL Audio Output
```

## 13.3 사운드 이벤트

- 게임 시작
- 블록 이동
- 블록 회전
- 블록 고정
- 라인 삭제
- 점수 이벤트
- 레벨 변경
- 게임 종료

실제 원본에서 각 이벤트에 대응하는 음향이 존재하는지 확인한 후 적용한다.

## 13.4 검증

- 음색
- 주파수
- 음량
- 재생 시간
- 이벤트 발생 시점
- 중첩 재생
- 출력 지연

# 14\. EEPROM 및 Persistent Storage 설계

## 14.1 구성

- EEPROM
- PersistentStorage
- ConfigurationManager
- HighScore 데이터

## 14.2 데이터 흐름

text

```text
Game Data
    |
    v
Data Validation
    |
    v
EEPROM Interface
    |
    v
PersistentStorage
    |
    v
Save File
```

## 14.3 저장 대상

실제 저장 대상은 PART 6에서 확인된 항목만 적용한다.

- 최고 점수
- 게임 설정
- 기타 영구 데이터

## 14.4 저장 방식

독립 PC 환경에서는 파일 기반 저장을 사용한다.

단, 논리적인 EEPROM 인터페이스와 실제 파일 입출력을 분리한다.

## 14.5 데이터 유지

- 프로그램 종료 후 유지
- 프로그램 재실행 후 복원
- 잘못된 저장 파일 처리
- 최초 실행 시 초기 데이터
- 저장 실패 처리

# 15\. TetrisMachine 통합 설계

## 15.1 클래스 책임

TetrisMachine은 전체 시스템을 관리하는 최상위 Machine 객체로 사용한다.

주요 책임:

- 시스템 초기화
- 게임 모듈 연결
- Scheduler 관리
- 입력 시스템 연결
- 게임 실행 제어
- Video 및 Audio 관리
- 영구 데이터 연결
- 종료 및 Reset

## 15.2 클래스 인터페이스

cpp

```cpp
class TetrisMachine {
public:
    bool initialize();

    void reset();

    void update(double deltaTime);

    void render();

    void shutdown();

private:
    // GameController
    // TetrisInput
    // MachineScheduler
    // TetrisVideo
    // AudioMixer
    // EEPROM
    // Watchdog
};
```

이는 최종 설계 인터페이스 예시다. 기존 tetris\_machine.h/.cpp의 실제 구성과 대조한 후 통합한다.

## 15.3 의존성 관리

TetrisMachine이 모든 게임 알고리즘을 직접 수행하지 않도록 한다.

각 기능의 책임은 해당 모듈에 위임한다.

# 16\. Main Loop 설계

## 16.1 실행 구조

cpp

```cpp
int main()
{
    TetrisMachine machine;

    if (!machine.initialize()) {
        return 1;
    }

    while (machine.isRunning()) {
        machine.update(machine.getDeltaTime());
        machine.render();
    }

    machine.shutdown();

    return 0;
}
```

위 코드는 실행 구조를 설명하기 위한 예시이며 실제 메서드 인터페이스는 기존 구현과 통합하여 확정한다.

## 16.2 실행 순서

1. SDL 초기화
2. Machine 초기화
3. 입력 처리
4. 게임 시간 갱신
5. 게임 로직 실행
6. 이벤트 처리
7. 화면 데이터 생성
8. 오디오 갱신
9. 화면 출력
10. 종료 조건 확인

각 단계의 정확한 호출 순서는 PART 5 및 PART 7의 분석 결과를 반영한다.

# 17\. 프로젝트 디렉터리 및 파일 구성

기존 파일을 최대한 유지하면서 다음과 같은 구조로 정리하는 것을 제안한다.

text

```text
MYAPP_02/
│
├── core/
│   ├── m6502.h
│   ├── m6502.cpp
│   ├── tetris_memory.h
│   ├── tetris_memory.cpp
│   ├── rom_loader.h
│   └── rom_loader.cpp
│
├── machine/
│   ├── tetris_machine.h
│   ├── tetris_machine.cpp
│   ├── machine_scheduler.h
│   ├── machine_scheduler.cpp
│   ├── tetris_input.h
│   └── tetris_input.cpp
│
├── game/
│   ├── game_controller.h
│   ├── game_controller.cpp
│   ├── game_state.h
│   ├── game_state.cpp
│   ├── game_board.h
│   ├── game_board.cpp
│   ├── piece_manager.h
│   ├── piece_manager.cpp
│   ├── collision_system.h
│   ├── collision_system.cpp
│   ├── score_manager.h
│   ├── score_manager.cpp
│   ├── level_manager.h
│   └── level_manager.cpp
│
├── video/
│   ├── palette.h
│   ├── palette.cpp
│   ├── tetris_video.h
│   ├── tetris_video.cpp
│   ├── tile_decoder.h
│   ├── tile_decoder.cpp
│   ├── framebuffer.h
│   ├── framebuffer.cpp
│   ├── sdl_video.h
│   └── sdl_video.cpp
│
├── audio/
│   ├── audio_mixer.h
│   ├── audio_mixer.cpp
│   ├── sdl_audio.h
│   └── sdl_audio.cpp
│
├── hardware/
│   ├── pokey.h
│   ├── pokey.cpp
│   ├── eeprom.h
│   ├── eeprom.cpp
│   ├── watchdog.h
│   └── watchdog.cpp
│
├── storage/
│   ├── persistent_storage.h
│   ├── persistent_storage.cpp
│   ├── configuration_manager.h
│   └── configuration_manager.cpp
│
├── tests/
│   ├── test_game_board.cpp
│   ├── test_piece_manager.cpp
│   ├── test_collision.cpp
│   ├── test_score.cpp
│   ├── test_timing.cpp
│   ├── test_video.cpp
│   └── test_storage.cpp
│
└── main.cpp
```

위 디렉터리는 논리적인 최종 구성안이다. 기존 저장소의 실제 디렉터리 및 빌드 구조를 조사한 후 적용한다.

# 18\. 구현 진행 순서

엔진은 다음 순서로 구현하는 것을 권장한다.

## Phase 1. 기존 코드 분석 및 정리

- 전체 클래스 관계 조사
- 중복 기능 확인
- 미구현 기능 확인
- 기존 인터페이스 확인
- 빌드 및 실행 환경 확인

완료 기준: 기존 코드의 재사용 범위와 수정 대상 확정.

## Phase 2. 핵심 Game Engine

- GameState
- GameBoard
- PieceManager
- CollisionSystem
- ScoreManager
- LevelManager

완료 기준: 화면 출력 없이 핵심 게임 규칙이 동작하고 테스트를 통과해야 한다.

## Phase 3. 입력 및 시간 처리

- TetrisInput
- MachineScheduler
- 게임 타이밍
- 입력 반복
- 자동 낙하

완료 기준: 실제 시간 흐름에 맞게 게임이 진행되어야 한다.

## Phase 4. Video Engine

- Framebuffer
- Palette
- TileDecoder
- TetrisVideo
- SDLVideo

완료 기준: 게임 상태가 화면에 정확하게 표현되어야 한다.

## Phase 5. Audio Engine

- POKEY 모델
- AudioMixer
- SDLAudio
- 사운드 이벤트

완료 기준: 게임 이벤트와 사운드 출력이 연동되어야 한다.

## Phase 6. Persistent Data

- EEPROM
- PersistentStorage
- 설정 저장
- 최고 점수 저장
- 데이터 복원

완료 기준: 프로그램 종료 후에도 원본 규칙에 맞는 데이터가 유지되어야 한다.

## Phase 7. System Integration

- TetrisMachine 통합
- Main Loop
- Reset
- Watchdog
- 전체 모듈 연결

완료 기준: 독립 실행형 게임으로 정상 동작해야 한다.

## Phase 8. 원본 동작 비교 및 최적화

- 게임 규칙 비교
- 점수 비교
- 블록 동작 비교
- 타이밍 비교
- 그래픽 비교
- 사운드 비교
- 장시간 실행 검증

완료 기준: 원본과의 차이점이 식별되고 허용되지 않는 동작 차이가 해결되어야 한다.

# 19\. 테스트 및 검증 명세

## 19.1 핵심 게임 로직

| 테스트 | 검증 내용 |
| --- | --- |
| GameBoard | 게임판 초기화 |
| PieceManager | 블록 생성 |
| Movement | 블록 이동 |
| Rotation | 블록 회전 |
| Collision | 충돌 검사 |
| Lock | 블록 고정 |
| Line Clear | 라인 삭제 |
| Score | 점수 갱신 |
| Level | 레벨 변경 |
| Game Over | 종료 조건 |

## 19.2 입력 테스트

- 좌우 이동
- 회전
- 아래 이동
- 입력 유지
- 입력 반복
- 동시 입력
- 게임 시작
- 게임 종료 후 입력

## 19.3 시간 테스트

- 자동 낙하
- 레벨별 속도
- 입력 반복 주기
- 프레임 지연
- 장시간 실행
- 일시 정지
- Reset

## 19.4 그래픽 테스트

- 게임판 위치
- 블록 모양
- 팔레트
- 타일
- 점수 표시
- 게임 상태 표시
- 화면 갱신

## 19.5 오디오 테스트

- 이벤트 발생
- 음향 출력
- 음량
- 재생 시간
- 이벤트 중첩
- 장시간 출력

## 19.6 저장 테스트

- 최초 실행
- 데이터 저장
- 재실행
- 데이터 복원
- 파일 손상
- 저장 실패
- Reset

# 20\. 원본 동일성 검증 기준

본 프로젝트는 일반적인 테트리스 구현이 아니라 원본 Atari Tetris의 재현을 목표로 한다.

따라서 다음 항목을 별도로 검증한다.

| 검증 영역 | 동일성 기준 |
| --- | --- |
| 게임판 | 원본 구조와 일치 |
| 블록 생성 | 원본 생성 규칙과 일치 |
| 블록 이동 | 원본 이동 규칙과 일치 |
| 회전 | 원본 회전 규칙과 일치 |
| 충돌 | 원본 판정과 일치 |
| 낙하 | 원본 타이밍과 일치 |
| 라인 삭제 | 원본 처리와 일치 |
| 점수 | 원본 점수 규칙과 일치 |
| 레벨 | 원본 변경 규칙과 일치 |
| 게임 종료 | 원본 종료 조건과 일치 |
| 입력 | 원본 반응과 일치 |
| 그래픽 | 원본 화면과 최대한 일치 |
| 사운드 | 원본 음향 특성과 일치 |
| 저장 | 원본 영구 데이터 규칙과 일치 |

## 20.1 검증 우선순위

1. 게임 규칙
2. 블록 처리
3. 점수 및 레벨
4. 시간 및 입력
5. 게임 상태
6. 그래픽
7. 사운드
8. 영구 데이터

게임 로직의 정확성을 확보하기 전에 그래픽 효과나 부가 기능을 추가하지 않는다.

# 21\. 미확정 사항 및 구현 전 필수 검토

다음 항목은 분석 결과가 확정되기 전까지 구현 명세에서 가변 항목으로 관리한다.

| 번호 | 미확정 사항 | 관련 PART |
| --- | --- | --- |
| 1 | ROM 함수별 전체 호출 관계 | PART 1, 7 |
| 2 | 일부 RAM 변수의 정확한 의미 | PART 1, 7 |
| 3 | 작업 슬롯 후속 실행 구조 | PART 7 |
| 4 | 게임판 내부 데이터 표현 | PART 2 |
| 5 | 블록 생성 및 난수 규칙 | PART 2 |
| 6 | 일부 점수 및 레벨 처리 조건 | PART 3 |
| 7 | 입력 반복 및 처리 타이밍 | PART 4, 5 |
| 8 | EEPROM 실제 데이터 맵 | PART 6 |
| 9 | 그래픽 데이터와 화면 출력 연결 | PART 7 |
| 10 | POKEY 사운드 이벤트 대응 | PART 7 |

미확정 항목은 구현 과정에서 임시 가정을 사용할 수 있지만 반드시 가정임을 기록해야 한다.

# 22\. 개발 완료 판정 기준

최종 엔진의 완료 여부는 단순히 프로그램이 실행되는지로 판단하지 않는다.

다음 조건을 충족해야 한다.

- [ ]기존 C++ 코드 전체 검토
- [ ]최종 클래스 구조 확정
- [ ]모듈별 책임 확정
- [ ]게임 상태 관리 구현
- [ ]게임판 구현
- [ ]블록 생성 구현
- [ ]블록 이동 및 회전 구현
- [ ]충돌 검사 구현
- [ ]블록 고정 구현
- [ ]라인 삭제 구현
- [ ]점수 계산 구현
- [ ]레벨 관리 구현
- [ ]입력 처리 구현
- [ ]시간 처리 구현
- [ ]화면 출력 구현
- [ ]오디오 출력 구현
- [ ]EEPROM 및 저장 시스템 구현
- [ ]전체 Machine 통합
- [ ]Reset 및 종료 처리
- [ ]단위 테스트 통과
- [ ]통합 테스트 통과
- [ ]원본 동작 비교
- [ ]미확정 사항 정리
- [ ]최종 실행 안정성 검증

# 23\. 최종 산출물

| 번호 | 산출물 | 설명 |
| --- | --- | --- |
| 1 | Final Architecture | 최종 시스템 구조 |
| 2 | Class Specification | 클래스별 책임 |
| 3 | Module Interface | 모듈 인터페이스 |
| 4 | Dependency Graph | 클래스 의존 관계 |
| 5 | Game State Specification | 게임 상태 관리 |
| 6 | Game Logic Specification | 게임 로직 |
| 7 | Timing Specification | 시간 처리 |
| 8 | Input Specification | 입력 처리 |
| 9 | Video Specification | 화면 출력 |
| 10 | Audio Specification | 사운드 출력 |
| 11 | Persistent Storage Specification | 영구 저장 |
| 12 | Main Loop Specification | 전체 실행 구조 |
| 13 | Implementation Roadmap | 구현 순서 |
| 14 | Test Specification | 테스트 기준 |
| 15 | Original Behavior Comparison | 원본 동일성 검증 |
| 16 | Unresolved Issues | 미확정 항목 |

# 24\. 최종 결론

PART 8은 원본 Atari Tetris의 분석 결과를 독립 C++ 게임 엔진으로 전환하기 위한 최종 아키텍처 명세서다.

본 프로젝트의 가장 중요한 기술적 방향은 다음과 같다.

**첫째, 원본 게임의 동작을 재현한다.**

일반적인 테트리스 게임 규칙을 사용하는 것이 아니라 원본 ROM 분석에서 확인한 게임 규칙과 처리 방식을 구현한다.

**둘째, 독립 C++ 실행 구조를 구축한다.**

MAME 프레임워크나 원본 ROM 실행에 의존하지 않고 독립적인 게임 로직과 시스템 구조를 구축한다.

**셋째, 기존 C++ 코드를 최대한 활용한다.**

이미 구현된 CORE, Video, Machine, Hardware, Audio 모듈을 분석하여 재사용하고, 부족한 기능만 추가한다.

**넷째, 원본 동일성을 지속적으로 검증한다.**

게임 규칙뿐 아니라 시간, 입력, 그래픽, 사운드 및 저장 데이터까지 단계적으로 비교한다.

최종적으로 완성해야 하는 것은 단순한 테트리스 게임이 아니라 원본 Atari Tetris의 동작 특성을 재현하는 독립 실행형 C++ 게임 엔진이다.

---

