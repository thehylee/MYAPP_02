Atari Tetris ROM 역공학 분석

3단계 PART 1 — Slapstic 101 기본 구조 및 상태 머신
1. 분석 목적

Atari Tetris의 Slapstic 101 Bank Switching 구조를 분석한다.

분석 대상:

Slapstic 101 초기 상태
Bank 선택 구조
주소 접근에 따른 상태 변화
Direct Banking
Alternate Banking
Bitwise Banking
2. Slapstic 101 개요
항목	내용
모델	Slapstic 101
CPU	6502
Bank 개수	4
Bank 크기	16KB
Bank ROM 영역	0x4000~0x7FFF
감시 영역	0x6000~0x7FFF
초기 Bank	3
3. 클래스 구조

주요 상태 변수:

변수	역할
m_state	상태 머신 현재 상태
m_currentBank	현재 활성 Bank
m_loadedBank	전환 중 임시 Bank

주요 상태:

cpp
enum class State
{
    IDLE,
    ACTIVE,
    ALT_VALID,
    ALT_SELECT,
    ALT_COMMIT,
    BIT_LOAD,
    BIT_SET_ODD,
    BIT_SET_EVEN
};

4. 초기화
cpp
void Slapstic::reset()
{
    m_state = State::IDLE;
    m_currentBank = 3;
    m_loadedBank = 3;
}


현재 프로젝트 구현의 초기값이다. 실제 하드웨어 초기 상태와의 동일성은 별도 검증 대상으로 둔다.

5. 주소 비교
cpp
bool Slapstic::match(
    uint16_t address,
    uint16_t mask,
    uint16_t value
)
{
    return (address & mask) == value;
}


주소의 특정 비트 패턴을 검사하는 함수다.

6. Direct Banking
Bank	주소 패턴
BANK0	0x0080
BANK1	0x0090
BANK2	0x00A0
BANK3	0x00B0

주소 패턴이 일치하면 현재 Bank를 변경한다.

7. Alternate Banking

상태 진행:

text
ACTIVE
  |
  v
ALT_VALID
  |
  v
ALT_SELECT
  |
  v
ALT_COMMIT
  |
  v
IDLE


임시 Bank를 선택하고 Commit 조건을 만족하면 실제 Bank를 변경한다.

8. Bitwise Banking

사용 상태:

BIT_LOAD
BIT_SET_ODD
BIT_SET_EVEN

Bank의 개별 비트를 변경한 뒤 최종 확정한다.

cpp
m_currentBank = m_loadedBank & 3;

9. 분석 결론

Slapstic 101은 단순한 Bank 선택기가 아니라 주소 접근 순서를 기억하는 상태 머신이다.

현재 프로젝트는 Direct, Alternate, Bitwise Banking 구조를 구현하고 있다.

단, 모든 상태 전이와 예외 조건이 원본 칩과 동일한지는 MAME와 추가 비교가 필요하다.


==========================================


Atari Tetris ROM 역공학 분석
3단계 PART 2 — MAME Slapstic 101 비교
1. 분석 목적

프로젝트 Slapstic 구현과 MAME의 Slapstic 101 구현을 비교한다.

참고:

https://github.com/mamedev/mame/blob/master/src/mame/atari/slapstic.cpp
https://github.com/mamedev/mame/blob/master/src/mame/atari/atetris.cpp
2. 주요 주소 패턴
기능	주소 패턴
Direct Bank 0	0x0080
Direct Bank 1	0x0090
Direct Bank 2	0x00A0
Direct Bank 3	0x00B0
Alternate 시작	0x1E00
Alternate 외부 접근	0x1FFF
Alternate 선택	0x1B5C
Alternate 확정	0x0080
Bitwise 시작	0x1540
Bitwise Load	0x0080

주소 패턴은 MAME의 Slapstic 101 정의를 기준으로 정리했다. 실제 주소 마스크와 상태별 허용 조건은 원본 정의를 대조해야 한다.

3. Bank 영역과 감시 영역
구분	CPU 주소
Bank ROM	0x4000~0x7FFF
Slapstic 감시 범위	0x6000~0x7FFF

MAME 설정:

cpp
m_slapstic->set_range(
    m_maincpu,
    AS_PROGRAM,
    0x6000,
    0x7fff,
    0
);


Bank ROM 전체가 감시 범위인 것은 아니다.

4. 프로젝트 구현 비교
항목	MAME	프로젝트
초기 Bank	3	3
Direct Banking	지원	지원
Alternate Banking	지원	지원
Bitwise Banking	지원	지원
상태 머신	상태별 처리	switch 처리
임시 Bank	지원	지원
예외 처리	구현	추가 검증
5. 추가 검증 항목
잘못된 주소 접근에 대한 상태 복구
Alternate 중간 단계 실패
Bitwise 단계별 비트 변경
Read와 Write 처리 차이
RESET 이후 상태
Bank 전환 직후 데이터 일치
MAME와 실행 Trace 비교
6. 분석 결론

프로젝트 구현은 MAME의 Slapstic 101 주요 Bank 전환 패턴을 반영한다.

그러나 주소 패턴의 일치만으로 전체 동작이 동일하다고 확정하지 않는다.

실제 ROM의 주소 접근 Trace를 이용한 검증이 필요하다.


============================================


Atari Tetris ROM 역공학 분석
3단계 PART 3 — Bank ROM 매핑 및 CPU 실행 흐름
1. 분석 목적

Slapstic Bank 전환과 CPU 메모리 접근의 관계를 분석한다.

분석 대상:

tetris_memory.cpp
tetris_memory.h
slapstic.cpp
slapstic.h
rom_loader.cpp
rom_loader.h
2. Bank ROM 구조

Bank 개수: 4

Bank 크기: 16KB

전체 크기:

text
4 × 16KB = 64KB

Bank	ROM 배열 시작	ROM 배열 종료
BANK0	0x0000	0x3FFF
BANK1	0x4000	0x7FFF
BANK2	0x8000	0xBFFF
BANK3	0xC000	0xFFFF
3. Bank 데이터 읽기
cpp
size_t offset =
    static_cast<size_t>(bank) * BANK_SIZE;

offset += address - ROM_BANK_START;

return m_bankROM[offset];


현재 선택된 Bank에 따라 실제 배열 위치가 달라진다.

4. CPU 메모리 접근
text
6502 CPU
   |
   v
Memory Read / Write
   |
   v
notifySlapstic(address)
   |
   v
Slapstic::access()
   |
   v
Bank State Update
   |
   v
readBankROM()
   |
   v
ROM Data

5. 함수 호출과 Bank 전환

6502의 JSR와 RTS를 분석할 때 다음을 확인한다.

함수가 위치한 Bank
호출 시점의 활성 Bank
함수 내부 Bank 변경 여부
복귀 주소
RTS 실행 시 활성 Bank
복귀 이후 CPU가 읽는 ROM 영역

특히 Bank ROM 내부에서 함수를 호출하고 Bank를 변경하는 경우 복귀 시점의 매핑 상태가 중요하다.

실제 함수 관계는 ASM 분석을 통해 확정한다.

6. 테스트 계획
초기 상태
RESET
IDLE 상태
초기 Bank 3
Direct Banking
Bank 0 선택
Bank 1 선택
Bank 2 선택
Bank 3 선택
Alternate Banking
각 단계별 접근
중간 단계 실패
최종 Commit
Bitwise Banking
Load
홀수 단계
짝수 단계
Bank 확정
ROM 데이터 검증

테스트 주소:

text
0x4000
0x5000
0x6000
0x7000
0x7FFF


각 Bank의 실제 ROM 바이트와 반환 데이터를 비교한다.

7. 추가 검증 항목
MAME와 프로젝트의 Bank 선택 결과 비교
ROM Loader의 Bank 배치 순서 확인
메모리 읽기 및 쓰기 접근 비교
Slapstic 상태 복구 검증
Bank 전환과 JSR/RTS 관계 분석
원본 ROM 실행 Trace 확보
8. 최종 결론

Slapstic 101은 Atari Tetris의 16KB Bank ROM을 선택하는 핵심 하드웨어다.

프로젝트는 Slapstic 상태 머신과 Bank ROM 매핑 구조를 독립적으로 구현하고 있다.

원본 ROM과 MAME의 실행 Trace를 비교하여 상태 전환 및 데이터 반환의 동일성을 검증하는 작업이 남아 있다.

