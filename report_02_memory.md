# Atari Tetris ROM 역공학 분석

2단계 PART 1 — CPU 주소 공간 및 RAM 분석

1. 분석 목적

Atari Tetris의 6502 CPU 주소 공간과 실제 하드웨어 메모리 연결 관계를 분석한다.

분석 대상:

CPU 전체 주소 공간
Program RAM
Playfield RAM
Palette RAM
EEPROM
주소 미러링
2. CPU 메모리 맵
주소	기능
0x0000~0x0FFF	Program RAM
0x1000~0x1FFF	Playfield RAM
0x2000~0x20FF	Palette RAM
0x2100~0x23FF	Palette 미러
0x2400~0x25FF	EEPROM
0x2600~0x27FF	미할당
0x2800~0x280F	POKEY 1
0x2810~0x281F	POKEY 2
0x4000~0x7FFF	Bank ROM
0x8000~0xFFFF	Fixed ROM

주소별 실제 핸들러와 미러링은 MAME atetris.cpp와 대조하여 최종 확정한다.

3. Program RAM

주소: 0x0000~0x0FFF

크기: 4096 bytes

주요 용도:

Zero Page 변수
Stack
게임 상태
임시 변수
함수 간 데이터 전달

6502 Stack은 RAM의 0x0100~0x01FF 영역을 사용한다.

4. Playfield RAM

주소: 0x1000~0x1FFF

크기: 4096 bytes

MAME의 타일 데이터 구조는 2바이트 단위이다.

바이트	내용
Byte 0	Character Code 하위 8비트
Byte 1	Character Code 상위 3비트 및 Palette Index

Character Code 계산:

cpp
int code =
    videoram[index * 2] |
    ((videoram[index * 2 + 1] & 7) << 8);


Palette Index:

cpp
int color =
    (videoram[index * 2 + 1] & 0xF0) >> 4;


주의: Playfield RAM과 게임 로직의 논리적인 블록 배열이 동일한 구조인지는 아직 확정하지 않는다.

5. Palette RAM

주소: 0x2000~0x20FF

미러: 0x2100~0x23FF

크기: 256 bytes

색상 데이터는 RGB332 형식이다.

비트	색상
7~5	Red
4~2	Green
1~0	Blue

미러 주소 변환:

cpp
int offset = (address - 0x2000) & 0xFF;

6. EEPROM

주소: 0x2400~0x25FF

크기: 512 bytes

EEPROM은 일반 RAM과 달리 별도의 쓰기 허용 절차를 갖는다.

쓰기 Unlock 주소:

0x3400~0x37FF

게임 설정 및 영구 저장 데이터의 실제 사용 목적은 ROM 분석을 통해 추가 확인한다.

7. 검증 항목
Program RAM 크기 확인
Playfield RAM의 타일 데이터 구조 확인
Palette 미러링 확인
RGB332 변환 확인
EEPROM 읽기 및 쓰기 동작 확인
EEPROM Unlock 동작 확인
8. 결론

Atari Tetris의 기본 RAM 구조는 Program RAM, Playfield RAM, Palette RAM 및 EEPROM으로 구분된다.

Playfield RAM은 화면 타일 렌더링과 연결되며, 게임 내부의 논리적인 블록 데이터 구조와의 관계는 후속 ASM 분석을 통해 확정한다.


================================================


# Atari Tetris ROM 역공학 분석
2단계 PART 2 — I/O 장치 및 Bank ROM 분석
1. 분석 목적

Atari Tetris의 입출력 장치와 ROM 접근 구조를 분석한다.

분석 대상:

POKEY 1 / POKEY 2
입력 장치 연결
Watchdog
EEPROM Unlock
IRQ Acknowledge
Coin Counter
Bank ROM
Fixed ROM
Slapstic 감시 영역
2. POKEY 장치

Atari Tetris에는 두 개의 POKEY 장치가 존재한다.

장치	CPU 주소	크기
POKEY 1	0x2800~0x280F	16 bytes
POKEY 2	0x2810~0x281F	16 bytes

POKEY의 주요 기능:

오디오 채널 생성
주파수 및 음량 제어
노이즈 생성
입력 포트 읽기
타이머 및 인터럽트 관련 기능
3. 입력 장치 연결

저장소의 tetris_machine.cpp에서 POKEY와 입력 장치를 Callback으로 연결하는 구조를 확인한다.

cpp
m_pokey1.setAllPotCallback(
    [this]()
    {
        return m_input.readIN0();
    }
);

m_pokey2.setAllPotCallback(
    [this]()
    {
        return m_input.readIN1();
    }
);


실제 입력 비트 배치와 버튼별 기능은 tetris_input.cpp 및 MAME 입력 포트 정의를 추가 대조해야 한다.

4. Watchdog

주소:

0x3000~0x33FF

기능:

Watchdog Reset
시스템 정상 동작 감시

쓰기 접근으로 Watchdog을 갱신한다.

5. EEPROM Unlock

주소:

0x3400~0x37FF

EEPROM 데이터 쓰기와 쓰기 허용 동작은 분리되어 있다.

따라서 EEPROM을 일반 RAM처럼 처리해서는 안 된다.

6. IRQ Acknowledge

주소:

0x3800~0x3BFF

CPU가 해당 영역에 쓰기 접근하면 IRQ Acknowledge Callback이 실행된다.

IRQ 발생과 ACK는 구분해야 한다.

IRQ 발생: 하드웨어 이벤트
IRQ ACK: CPU의 메모리 쓰기 접근
7. Coin Counter

주소:

0x3C00~0x3FFF

MAME 기준:

비트	기능
bit 5	Right Coin Counter
bit 4	Left Coin Counter

현재 프로젝트에서는 해당 쓰기 접근을 무시하는 것으로 분석되었다.

원본 동작 비교 환경에서는 Coin Counter 상태를 별도로 기록할 필요가 있다.

8. Bank ROM

CPU 주소:

0x4000~0x7FFF

크기:

16KB

Bank	ROM 파일 오프셋	CPU 주소
BANK0	0x0000~0x3FFF	0x4000~0x7FFF
BANK1	0x4000~0x7FFF	0x4000~0x7FFF
BANK2	0x8000~0xBFFF	0x4000~0x7FFF
BANK3	0xC000~0xFFFF	0x4000~0x7FFF

Bank 선택에 따라 동일한 CPU 주소에서 서로 다른 ROM 데이터가 읽힌다.

9. Slapstic 감시 영역
구분	주소
Bank ROM 매핑	0x4000~0x7FFF
Slapstic 감시 영역	0x6000~0x7FFF

두 영역은 서로 다른 개념이다.

Bank ROM 전체가 Slapstic 감시 영역인 것은 아니다.

10. Fixed ROM

CPU 주소:

0x8000~0xFFFF

크기:

32KB

배열 인덱스 계산:

cpp
return m_fixedROM[address - 0x8000];


Fixed ROM은 Bank 변경과 관계없이 동일한 CPU 주소에 연결된다.

RESET Vector와 공통 함수가 위치하는 영역이므로 후속 분석에서 중요하게 사용한다.

11. 검증 항목
POKEY 레지스터 접근 확인
POKEY 미러링 확인
입력 Callback 동작 확인
Watchdog Reset 확인
EEPROM Unlock 확인
IRQ ACK 확인
Coin Counter 처리 확인
Bank별 ROM 데이터 대응 확인
Fixed ROM 주소 변환 확인
12. 결론

Atari Tetris는 6502 CPU 주소 공간에 두 개의 POKEY와 EEPROM, Watchdog, Coin Counter 및 Bank ROM을 연결하는 구조이다.

Bank ROM은 Slapstic을 통해 선택되며 Fixed ROM은 별도로 고정 매핑된다.

입력 비트 배치와 일부 I/O 출력 동작은 후속 분석에서 추가 검증한다.


===================================================


# Atari Tetris ROM 역공학 분석
2단계 PART 3 — 메모리 접근 구조 및 MAME 비교
1. 분석 목적

저장소의 메모리 접근 구현과 MAME의 실제 Atari Tetris 하드웨어 구성을 비교한다.

분석 대상:

tetris_memory.cpp
tetris_memory.h
tetris_machine.cpp
MAME atetris.cpp
2. CPU 메모리 접근 구조

CPU의 읽기 및 쓰기는 AtariTetrisMemory를 통해 처리한다.

전체 구조:

text
              M6502 CPU
                  |
                  v
          AtariTetrisMemory
                  |
       +----------+----------+
       |          |          |
       v          v          v
    Main RAM   Video RAM  Palette RAM
       |
       +----------+----------+
       |          |          |
       v          v          v
    EEPROM     POKEY     Watchdog
       |
       v
  EEPROM Unlock

       +----------------+
       |                |
       v                v
    Bank ROM         Fixed ROM
       |
       v
    Slapstic

3. MAME와 프로젝트 구현 비교
기능	MAME	현재 프로젝트	결과
Program RAM	4KB	4KB	일치
Playfield RAM	4KB	4KB	일치
Palette RAM	256B + Mirror	256B + Mirror	일치
EEPROM	512B	512B	일치
POKEY 1	구현	구현	추가 검증
POKEY 2	구현	구현	추가 검증
Watchdog	구현	구현	확인
EEPROM Unlock	구현	구현	확인
IRQ ACK	구현	Callback	확인
Coin Counter	bit 4, 5	무시	보완 필요
Bank ROM	16KB	16KB	확인
Fixed ROM	32KB	32KB	확인
Slapstic	101	별도 구현	3단계 검증
4. 추가 검증 항목
4.1 Coin Counter

현재 프로젝트는 0x3C00~0x3FFF 쓰기 접근을 무시한다.

MAME에서는 bit 4와 bit 5를 코인 카운터 출력에 연결한다.

ROM 실행 검증 환경에서는 해당 출력 상태를 추적할 필요가 있다.

4.2 미할당 주소

현재 구현되지 않은 주소는 기본적으로 0xFF를 반환한다.

하지만 실제 하드웨어의 미할당 주소 응답이 항상 0xFF라고 단정할 수 없다.

MAME의 주소 디코딩과 실제 하드웨어의 전기적 동작은 구분하여 관리한다.

4.3 Playfield RAM

Playfield RAM은 화면 타일 데이터를 보유한다.

게임 내부의 논리적인 블록 배열과 동일한 구조인지는 아직 확정하지 않는다.

4.4 POKEY 입력

입력 장치는 POKEY의 ALLPOT Callback을 통해 연결된다.

버튼별 입력 비트 배치는 tetris_input.cpp와 MAME 입력 포트 정의를 대조하여 확정한다.

5. 구현 보완 권고
항목	권고
Coin Counter	출력 상태 변수 추가
미할당 주소	주소별 기본 응답 검증
Playfield RAM	논리 보드와 화면 데이터 관계 조사
POKEY	레지스터별 읽기·쓰기 검증
IRQ ACK	인터럽트 상태와 연계 검증
EEPROM	Unlock 및 영구 저장 검증
6. 메모리 분석 최종 결론

이번 단계에서 확인한 주요 사항:

CPU 주소 공간은 RAM, I/O, Bank ROM, Fixed ROM으로 구분된다.
Playfield RAM은 2바이트 타일 구조를 사용한다.
Palette RAM은 RGB332 형식을 사용한다.
EEPROM은 별도의 Unlock 절차가 필요하다.
POKEY 두 개가 입력 및 사운드 기능에 관여한다.
Watchdog과 IRQ ACK는 별도 주소에 연결된다.
Bank ROM은 Slapstic 선택 상태에 따라 매핑된다.
Fixed ROM은 0x8000~0xFFFF에 고정된다.
7. 다음 단계

다음 분석 단계는 3단계 Slapstic 101 및 Bank Switching 분석이다.

분석 파일:

slapstic.cpp
slapstic.h
tetris_memory.cpp
tetris_memory.h
MAME slapstic.cpp
MAME atetris.cpp

주요 분석 항목:

Slapstic 101 상태 머신
Bank 선택 조건
감시 주소 영역
Bank0~Bank3 대응 관계
Bank 전환과 함수 호출 관계
Bank 전환 후 복귀 구조
8. 참고 자료
https://github.com/thehylee/MYAPP_02
https://github.com/mamedev/mame/blob/master/src/mame/atari/atetris.cpp
https://github.com/mamedev/mame/blob/master/src/mame/atari/slapstic.cpp

최종 결론

2단계 메모리 맵 및 하드웨어 분석의 기본 보고서를 완료하였다.

단, 구현 비교에서 발견된 Coin Counter, 입력 비트 배치 및 미할당 주소 응답은 미확정 항목으로 남긴다.



