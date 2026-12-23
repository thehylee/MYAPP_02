Atari Tetris ROM 역공학 분석 보고서

1단계 - PART 1. 6502 CPU 개요 및 레지스터 구조

- 프로젝트: Atari Tetris Native C++ Reconstruction
- 분석 단계: 1단계 — 6502 CPU 실행 구조 분석
- 보고서: PART 1 / 3
- 분석 대상 저장소: thehylee/MYAPP_02
- 분석 파일: m6502.h, m6502.cpp
- CPU 기준: NMOS 6502 계열

1. 분석 목적

본 문서는 Atari Tetris 원본 ROM의 실행 구조를 분석하기 위한 기초 자료로 6502 CPU의 내부 레지스터 및 Stack 구조를 정리한다.

일반적인 CPU 사양뿐 아니라 현재 Git 저장소에 구현된 M6502 클래스의 구조를 함께 분석한다.

분석 목적은 다음과 같다.

1. CPU 레지스터의 역할과 크기를 파악한다.
2. 프로그램 실행에 사용되는 PC의 동작을 이해한다.
3. Stack Pointer와 Stack 메모리 구조를 이해한다.
4. Status Register의 플래그를 파악한다.
5. 프로젝트의 M6502 구현과 실제 NMOS 6502 사양의 차이를 구분한다.

2. 6502 CPU 기본 구조

2.1 CPU 개요

6502는 8bit 데이터 처리 구조와 16bit 주소 지정 구조를 사용하는 마이크로프로세서이다.

주요 특징:

- 데이터 처리: 8bit
- 주소 지정: 16bit
- 일반 레지스터: A, X, Y
- Stack Pointer: 8bit
- Program Counter: 16bit
- Status Register: 8bit
- Zero Page 지원
- 하드웨어 IRQ 및 NMI 지원

16bit 주소 공간의 크기:

2^16 = 65,536 bytes

따라서 CPU는 0x0000~0xFFFF 주소 공간을 사용할 수 있다.

2.2 CPU 레지스터 구성

레지스터 | 크기 | 역할
A | 8bit | 산술 및 논리 연산
X | 8bit | 인덱스 및 반복 처리
Y | 8bit | 인덱스 및 반복 처리
SP | 8bit | Stack Pointer
PC | 16bit | 명령어 실행 주소
P | 8bit | Processor Status

2.3 프로젝트 소스의 레지스터 정의

분석 파일: m6502.h

현재 프로젝트에는 다음과 같이 레지스터가 선언되어 있다.

cpp

// CPU registers

uint16_t m_PC;
uint8_t  m_SP;

uint8_t  m_A;
uint8_t  m_X;
uint8_t  m_Y;

uint8_t  m_P;


분석 결과:

- m_PC: 16bit 프로그램 카운터
- m_SP: 8bit Stack Pointer
- m_A: 8bit Accumulator
- m_X: 8bit X Index Register
- m_Y: 8bit Y Index Register
- m_P: 8bit Processor Status

위 내용은 실제 저장소 소스에서 확인한 사항이다.

3. A 레지스터 (Accumulator)

3.1 기능

A 레지스터는 6502의 주요 데이터 처리 레지스터이다.

주요 사용 기능:

- 산술 연산
- 논리 연산
- 메모리 데이터 읽기
- 메모리 데이터 쓰기
- 데이터 비교
- 비트 연산

대표 명령어:

명령어 | 기능
LDA | 메모리 또는 상수를 A에 로드
STA | A의 값을 메모리에 저장
ADC | Carry를 포함한 덧셈
SBC | Carry를 이용한 뺄셈
AND | 논리 AND
ORA | 논리 OR
EOR | 논리 XOR
CMP | A와 피연산자 비교

3.2 사용 예제

asm

LDA #$10
STA $20

LDA #$05
ADC #$03


실행 결과:

- A = 0x10
- RAM[0x20] = 0x10
- 이후 A = 0x08

3.3 Atari Tetris 분석 활용

원본 ROM에서 A 레지스터를 추적하면 다음과 같은 데이터 처리 흐름을 파악할 수 있다.

- 게임 상태 값
- 블록 종류
- 점수 계산
- 메모리 주소 계산
- 입력 상태
- 데이터 테이블 접근

단, 실제 게임에서 어떤 용도로 사용되는지는 ASM 분석을 통해 별도로 확정해야 한다.

4. X 레지스터 (Index Register X)

4.1 기능

X 레지스터는 인덱스 및 반복 처리에 사용된다.

주요 용도:

- 배열 인덱스
- 반복문 카운터
- Zero Page 인덱싱
- Absolute 주소 인덱싱
- Stack 관련 처리

대표 명령어:

명령어 | 기능
LDX | X 레지스터 로드
STX | X 레지스터 저장
INX | X 증가
DEX | X 감소
TXA | X를 A로 전달
TAX | A를 X로 전달
CPX | X 비교

4.2 사용 예제

asm

LDX #$00

LOOP:
    LDA $1000,X
    INX
    CPX #$10
    BNE LOOP


위 코드는 X를 인덱스로 사용하여 연속된 메모리 영역을 접근하는 예시이다.

4.3 Atari Tetris 분석 활용

다음 항목을 조사할 때 X 레지스터의 변경을 추적한다.

- 블록 데이터 인덱스
- 회전 데이터 인덱스
- 게임 보드 배열 접근
- 반복적인 RAM 초기화
- 테이블 검색

5. Y 레지스터 (Index Register Y)

5.1 기능

Y 레지스터 역시 인덱스 및 반복 처리에 사용된다.

특히 간접 주소 지정 방식과 함께 사용되는 경우가 중요하다.

대표 명령어:

명령어 | 기능
LDY | Y 레지스터 로드
STY | Y 레지스터 저장
INY | Y 증가
DEY | Y 감소
TYA | Y를 A로 전달
TAY | A를 Y로 전달
CPY | Y 비교

5.2 사용 예제

asm

LDY #$00

LOOP:
    LDA ($20),Y
    INY
    CPY #$08
    BNE LOOP


위 예제는 Zero Page에 저장된 포인터를 기준으로 Y 인덱스를 이용해 데이터를 읽는 구조이다.

5.3 Atari Tetris 분석 활용

- 블록의 행 또는 열 데이터 접근
- 플레이 필드 데이터 접근
- 그래픽 데이터 처리
- 게임 데이터 테이블 순회

실제 용도는 ROM에서 참조되는 주소와 연산 결과를 확인하여 결정한다.

6. Stack Pointer (SP)

6.1 기본 구조

6502는 전용 Stack 메모리 영역을 사용한다.

Stack 영역:

주소 | 설명
0x0100 | Stack 최저 주소
0x01FF | Stack 최고 주소

Stack Pointer는 8bit이며 실제 Stack 접근 주소는 다음과 같이 계산한다.

Stack Address = 0x0100 + SP

6.2 Stack 동작

6502 Stack은 메모리 주소가 감소하는 방향으로 데이터를 저장한다.

Push:

1. 현재 SP를 이용하여 주소 계산
2. 해당 주소에 데이터 저장
3. SP 감소

Pull:

1. SP 증가
2. 해당 주소에서 데이터 읽기

6.3 프로젝트 구현 확인

분석 파일: m6502.cpp

Push 구현:

cpp

void M6502::push(uint8_t value)
{
    write(
        static_cast<uint16_t>(0x0100 | m_SP),
        value
    );

    --m_SP;
}


Pull 구현:

cpp

uint8_t M6502::pull()
{
    ++m_SP;

    return read(
        static_cast<uint16_t>(0x0100 | m_SP)
    );
}


실제 프로젝트 소스에서 Stack 접근 주소가 0x0100 | m_SP로 계산되는 것을 확인하였다.

6.4 Stack 사용 목적

- 서브루틴 복귀 주소 저장
- 임시 레지스터 보존
- Status Register 보존
- 인터럽트 처리
- 중첩 함수 호출

6.5 Atari Tetris 분석 활용

Stack을 조사할 때 다음 사항을 추적한다.

- JSR에 의한 함수 호출
- RTS에 의한 함수 복귀
- PHA 및 PLA 사용
- PHP 및 PLP 사용
- IRQ 및 NMI 진입
- 인터럽트 복귀

특히 함수 호출이 중첩되는 경우 Stack Pointer의 변화를 추적하여 호출 관계를 복원한다.

7. Program Counter (PC)

7.1 기본 구조

PC는 16bit 레지스터이며 CPU가 다음에 실행할 명령어의 주소를 보유한다.

일반적인 실행 과정:

1. PC가 가리키는 주소에서 Opcode 읽기
2. PC 증가
3. 피연산자 읽기
4. 명령어 실행
5. 다음 명령어 실행

7.2 프로젝트 구현 확인

분석 파일: m6502.cpp

cpp

uint8_t M6502::fetch()
{
    uint8_t value = read(m_PC);

    ++m_PC;

    return value;
}


위 코드에서 다음 동작을 확인할 수 있다.

- 현재 PC 주소에서 메모리 읽기
- 읽은 이후 PC 증가
- 다음 Opcode 또는 피연산자 접근

7.3 PC 변경 명령

명령어 | PC 동작
JMP | 지정 주소로 변경
JSR | 서브루틴 주소로 변경
RTS | Stack의 복귀 주소로 변경
RTI | 인터럽트 이전 실행 위치로 복귀
Branch | 조건에 따라 상대 주소로 변경

7.4 Atari Tetris 분석 활용

PC는 ROM 실행 흐름을 복원하는 핵심 요소이다.

특히 다음 항목을 분석한다.

- RESET 진입 주소
- 함수 진입 주소
- 함수 복귀 주소
- Bank ROM 접근 위치
- 조건 분기 위치
- 인터럽트 진입 및 복귀 위치

8. Processor Status Register (P)

8.1 기본 구조

P 레지스터는 8bit이며 CPU 연산 상태를 나타내는 플래그를 포함한다.

비트 | 플래그 | 명칭 | 기능
7 | N | Negative | 음수 결과 표시
6 | V | Overflow | 부호 있는 연산 Overflow
5 | U | Unused | 내부 상태의 미사용 비트
4 | B | Break | Stack에 저장되는 BRK 표시
3 | D | Decimal | BCD 연산 모드
2 | I | Interrupt Disable | IRQ 차단
1 | Z | Zero | 결과가 0인지 표시
0 | C | Carry | Carry 또는 Borrow 상태

8.2 프로젝트 소스의 플래그 정의

분석 파일: m6502.h

cpp

static constexpr uint8_t FLAG_N = 0x80;
static constexpr uint8_t FLAG_V = 0x40;
static constexpr uint8_t FLAG_U = 0x20;
static constexpr uint8_t FLAG_B = 0x10;
static constexpr uint8_t FLAG_D = 0x08;
static constexpr uint8_t FLAG_I = 0x04;
static constexpr uint8_t FLAG_Z = 0x02;
static constexpr uint8_t FLAG_C = 0x01;


저장소의 플래그 정의가 6502의 비트 위치와 일치하는 것을 확인하였다.

8.3 주요 플래그 동작

N — Negative

연산 결과의 bit 7을 기준으로 설정된다.

V — Overflow

부호 있는 연산에서 표현 범위를 벗어났는지 나타낸다.

D — Decimal

ADC와 SBC에서 Decimal Mode 연산에 영향을 준다.

I — Interrupt Disable

설정되어 있으면 일반적인 IRQ 처리가 차단된다. NMI에는 영향을 주지 않는다.

Z — Zero

연산 결과가 0이면 설정된다.

C — Carry

덧셈의 Carry 또는 비교 및 뺄셈의 Carry 상태를 나타낸다.

8.4 B와 U 비트의 주의사항

B 비트는 일반적인 하드웨어 상태 플래그와 동일하게 취급하면 안 된다.

NMOS 6502에서는 BRK와 IRQ/NMI 처리 과정에서 Stack에 저장되는 Status 값의 B 비트 표현이 다르다.

또한 U 비트는 일반적으로 Stack에 저장되는 Status 표현에서 1로 나타나는 비트이다.

따라서 원본 ASM을 분석할 때 PHP, PLP, BRK, RTI의 동작을 함께 확인해야 한다.

9. 프로젝트 M6502 초기화 상태

9.1 생성자 분석

분석 파일: m6502.cpp

현재 프로젝트의 CPU 생성자는 다음 초기값을 사용한다.

cpp

M6502::M6502()
    : m_memory(nullptr),
      m_PC(0),
      m_SP(0xFD),
      m_A(0),
      m_X(0),
      m_Y(0),
      m_P(FLAG_I | FLAG_U),
      m_irqState(false),
      m_nmiState(false),
      m_nmiPending(false),
      m_cycles(0),
      m_pendingCycles(0)
{
}


9.2 초기 상태 정리

항목	프로젝트 초기값
PC	0x0000
SP	0xFD
A	0x00
X	0x00
Y	0x00
P	FLAG_I | FLAG_U
IRQ	false
NMI	false
NMI Pending	false

9.3 RESET 함수 분석

현재 프로젝트의 RESET 구현:

cpp

void M6502::reset()
{
    m_A = 0;
    m_X = 0;
    m_Y = 0;

    m_SP = 0xFD;
    m_P = FLAG_I | FLAG_U;

    m_irqState = false;
    m_nmiState = false;
    m_nmiPending = false;

    m_pendingCycles = 7;
    m_cycles = 0;

    uint8_t lo = read(0xFFFC);
    uint8_t hi = read(0xFFFD);

    m_PC = static_cast<uint16_t>(
        lo | (hi << 8)
    );
}


RESET 함수에서 확인되는 사항:

1. A, X, Y를 0으로 설정한다.
2. SP를 0xFD로 설정한다.
3. Interrupt Disable 및 Unused 플래그를 설정한다.
4. IRQ와 NMI 상태를 초기화한다.
5. RESET Vector를 읽는다.
6. 읽은 두 바이트를 조합하여 PC를 설정한다.

주의: 위 값들은 현재 프로젝트 에뮬레이터의 구현 내용이다. 실제 NMOS 6502 하드웨어 RESET 시 레지스터 상태와 완전히 동일하다고 단정하지 않는다. 특히 A, X, Y의 0 초기화는 프로젝트 구현상의 선택이다.

10. 1차 분석 결과

10.1 확인 완료 항목

분석 항목 | 결과
CPU 레지스터 구성 | 확정
레지스터 크기 | 확정
A 레지스터 기능 | 확정
X 레지스터 기능 | 확정
Y 레지스터 기능 | 확정
Stack 주소 구조 | 확정
Push/Pull 구현 | 소스 확인
PC Fetch 동작 | 소스 확인
Status Flag 비트 | 소스 확인
프로젝트 초기화 값 | 소스 확인

10.2 추가 분석 항목

다음 내용은 PART 2와 PART 3에서 분석한다.

- Opcode 실행 구조
- Addressing Mode
- JMP 및 JSR 처리
- RTS 처리
- Branch 명령
- IRQ 및 NMI
- RTI 처리
- RESET Vector
- Zero Page 사용 구조
- CPU Cycle 처리

10.3 분석 시 주의사항

현재 저장소의 m6502.cpp는 프로젝트에서 직접 작성한 CPU 구현이다.

따라서 이 파일의 구현 내용만으로 모든 NMOS 6502 명령어와 하드웨어 동작이 완전하게 재현된다고 판단해서는 안 된다.

원본 ROM의 명령어를 분석하면서 CPU 구현의 지원 여부와 실제 하드웨어 사양을 교차 검증해야 한다.

11. 참고 파일

GitHub 저장소:

https://github.com/thehylee/MYAPP_02

분석 파일:

- m6502.h
- m6502.cpp

관련 문서:

- NMOS 6502 Instruction Set
- 6502 Processor Architecture

PART 1 결론

6502 CPU의 레지스터, Stack, Program Counter 및 Status Register 구조를 정리하였다.

특히 현재 프로젝트의 M6502 클래스에서 실제로 사용하고 있는 레지스터 정의와 초기화 및 Stack 접근 코드를 확인하였다.

이 결과는 이후 원본 ROM의 함수 호출 구조, 데이터 처리 및 인터럽트 실행 흐름을 복원하기 위한 기초 자료로 활용한다.

PART 1 완료 상태

PART 1 작성 완료항목 | 상태
레지스터 구조 | 완료
A, X, Y | 완료
Stack Pointer | 완료
Program Counter | 완료
Status Register | 완료
Git 소스 대조 | 완료


===================================


Atari Tetris ROM 역공학 분석 보고서

PART 2. Opcode 및 명령어 실행 구조

- 프로젝트: Atari Tetris Native C++ Reconstruction
- 분석 단계: 1단계 — 6502 CPU 실행 구조 분석
- 보고서: PART 2 / 3
- 분석 파일: m6502.h, m6502.cpp
- CPU 기준: NMOS 6502

1. 분석 목적

본 문서는 6502 CPU의 Opcode 처리 및 명령어 실행 구조를 분석한다.

분석 목표:

- Opcode와 명령어의 관계 파악
- Addressing Mode별 주소 계산 방식 이해
- 함수 호출과 복귀 구조 분석
- 조건 분기 명령의 실행 방식 이해
- 산술 및 논리 명령의 동작 파악
- CPU Cycle 계산 구조 이해

이 분석 결과는 FIXED ROM 및 BANK ROM의 함수 호출 관계와 게임 로직 복원에 활용한다.

2. Opcode 기본 구조

2.1 Opcode란?

6502 CPU는 메모리에서 명령어를 바이트 단위로 읽어 실행한다.

명령어는 다음 요소로 구성된다.

구성 | 설명
Opcode | 실행할 명령어 종류 및 주소 지정 방식
Operand | 연산 대상 또는 주소 정보

예를 들어 다음 명령어를 살펴본다.

asm

LDA #$10


기계어:

text

A9 10


- A9: LDA Immediate Opcode
- 10: 상수 데이터

따라서 CPU는 A 레지스터에 0x10을 저장한다.

2.2 Opcode와 Addressing Mode

동일한 명령어라도 Addressing Mode에 따라 Opcode가 달라진다.

예시:

ASM | Opcode | 설명
LDA #$10 | A9 10 | Immediate
LDA $10 | A5 10 | Zero Page
LDA $1234 | AD 34 12 | Absolute
LDA $1234,X | BD 34 12 | Absolute,X
LDA $1234,Y | B9 34 12 | Absolute,Y
LDA ($10,X) | A1 10 | Indexed Indirect
LDA ($10),Y | B1 10 | Indirect Indexed

6502는 Little Endian 방식으로 16bit 주소를 저장한다.

예를 들어 주소 0x1234는 다음 순서로 기록된다.

text

34 12


3. Opcode 실행 구조

3.1 일반적인 명령어 실행 과정

6502 CPU의 기본 실행 과정은 다음과 같다.

1. PC 주소에서 Opcode 읽기
2. PC 증가
3. Opcode 해석
4. Addressing Mode 판별
5. 피연산자 읽기
6. 연산 수행
7. 레지스터 및 메모리 변경
8. Status Flag 변경
9. 다음 명령어 실행

3.2 Fetch 과정

프로젝트 CPU 구현의 Fetch 함수:

cpp

uint8_t M6502::fetch()
{
    uint8_t value = read(m_PC);
    ++m_PC;
    return value;
}


이 함수는 현재 PC 위치에서 바이트를 읽고 PC를 증가시킨다.

Opcode와 Operand를 읽을 때 공통적으로 사용되는 기본 동작이다.

3.3 Opcode Decode

Opcode Decode 단계에서는 읽은 바이트가 어떤 명령어인지 판별한다.

일반적으로 CPU 구현은 다음 구조를 사용한다.

cpp

uint8_t opcode = fetch();

switch (opcode)
{
    case 0xA9:
        // LDA Immediate
        break;

    case 0xA5:
        // LDA Zero Page
        break;

    case 0xAD:
        // LDA Absolute
        break;

    default:
        // Unsupported Opcode
        break;
}


위 코드는 구조를 설명하기 위한 예시이며 현재 저장소의 실제 Opcode Decode 코드와 동일하다고 단정하지 않는다.

실제 프로젝트에서 명령어별 구현 여부와 Cycle 처리는 m6502.cpp의 Opcode 실행 부분을 대조해야 한다.

4. Addressing Mode

6502의 Addressing Mode는 피연산자를 읽거나 메모리 주소를 계산하는 방법을 결정한다.

4.1 Immediate

예시:

asm

LDA #$10
LDX #$05
LDY #$20


상수 값을 직접 사용한다.

특징:

- 메모리 데이터 주소를 별도로 계산하지 않는다.
- Operand가 명령어 다음 바이트에 존재한다.
- 일반적으로 빠른 실행 방식이다.

4.2 Zero Page

예시:

asm

LDA $20
STA $30


주소 범위:

text

0x0000 ~ 0x00FF


특징:

- 8bit 주소 사용
- 일반 Absolute보다 짧은 명령어
- 게임 임시 변수 접근에 유용

원본 ROM 분석에서는 Zero Page의 읽기 및 쓰기 참조를 추적하여 RAM 변수의 의미를 복원한다.

4.3 Zero Page,X

예시:

asm

LDA $20,X


실제 주소:

text

($20 + X) & 0xFF


Zero Page 범위에서 주소가 순환한다.

4.4 Zero Page,Y

예시:

asm

LDX $20,Y


실제 주소:

text

($20 + Y) & 0xFF


Zero Page,Y는 모든 명령어에서 지원되는 것은 아니다.

4.5 Absolute

예시:

asm

LDA $1234
STA $2000


16bit 주소를 직접 지정한다.

실제 주소 범위:

text

0x0000 ~ 0xFFFF


Atari Tetris 분석에서는 다음 영역의 접근을 조사할 때 중요하다.

- Program RAM
- Playfield RAM
- Palette RAM
- EEPROM
- POKEY
- Bank ROM
- Fixed ROM

4.6 Absolute,X

예시:

asm

LDA $1234,X


실제 주소:

text

$1234 + X


페이지 경계를 넘는 경우 일부 명령어에서 추가 Cycle이 발생한다.

4.7 Absolute,Y

예시:

asm

LDA $1234,Y


실제 주소:

text

$1234 + Y


배열 및 테이블 접근에 사용된다.

4.8 Indirect

예시:

asm

JMP ($1234)


메모리에 저장된 16bit 주소를 읽어 점프한다.

NMOS 6502에는 중요한 하드웨어 특성이 있다.

JMP Indirect에서 포인터의 하위 바이트가 0xFF인 경우 상위 바이트는 다음 페이지가 아닌 같은 페이지의 시작 주소에서 읽힌다.

예:

text

JMP ($12FF)


실제 상위 바이트 읽기 주소:

text

0x1200


이 특성은 NMOS 6502에서 발생하는 유명한 JMP Indirect Page Boundary Bug이다.

4.9 Indexed Indirect

예시:

asm

LDA ($20,X)


동작:

1. Zero Page 포인터 주소에 X를 더한다.
2. 해당 위치에서 16bit 주소를 읽는다.
3. 읽은 주소의 데이터를 A에 저장한다.

4.10 Indirect Indexed

예시:

asm

LDA ($20),Y


동작:

1. Zero Page에서 16bit 포인터를 읽는다.
2. 포인터에 Y를 더한다.
3. 계산된 주소의 데이터를 읽는다.

이 방식은 게임 보드나 그래픽 데이터처럼 배열 형태의 데이터 접근을 분석할 때 중요하다.

4.11 Relative

Branch 명령에서 사용하는 주소 지정 방식이다.

예시:

asm

BNE LOOP


Operand는 signed 8bit 상대 주소이다.

text

Target = PC_after_operand + signed_offset


분기 범위:

text

-128 ~ +127 bytes


4.12 Implied

예시:

asm

CLC
SEI
NOP
RTS


명령어 자체에 필요한 연산 대상이 포함되어 있다.

4.13 Accumulator

예시:

asm

ASL A
LSR A
ROL A
ROR A


A 레지스터를 직접 대상으로 연산한다.

5. JMP 명령어

5.1 기능

JMP는 지정된 주소로 PC를 변경한다.

예시:

asm

JMP $8000


실행 결과:

text

PC = 0x8000


5.2 분석 활용

원본 ROM에서 JMP는 다음 구조를 추적하는 데 중요하다.

- 초기화 이후 메인 프로그램 진입
- 상태별 처리 함수 이동
- 점프 테이블
- 공통 처리 루틴
- Bank ROM 함수 진입

JMP 자체는 서브루틴 호출처럼 복귀 주소를 Stack에 저장하지 않는다.

5.3 Bank Switching과 JMP

Atari Tetris에서는 Bank ROM이 0x4000~0x7FFF에 연결되어 있다.

따라서 Bank 전환과 JMP를 함께 분석해야 한다.

특정 Bank에 존재하는 코드를 호출하는 경우 다음을 확인해야 한다.

- Bank 선택 상태
- JMP 또는 간접 점프 대상
- 호출 시점의 Bank
- 복귀 시점의 Bank

실제 실행 흐름을 확인하기 전에는 특정 Bank 함수의 위치를 확정하지 않는다.

6. JSR 명령어

6.1 기능

JSR은 서브루틴을 호출한다.

예시:

asm

JSR $9000


주요 동작:

1. 다음 명령어 주소를 기준으로 복귀 주소 계산
2. 복귀 주소를 Stack에 저장
3. 지정된 함수 주소로 PC 변경

6502의 JSR은 복귀 주소의 하위 바이트와 상위 바이트를 Stack에 저장한다.

6.2 Stack 변화

JSR 실행 전 SP가 0xFD라고 가정한다.

Stack 저장 위치:

text

0x01FD
0x01FC


저장 순서는 복귀 주소의 상위 바이트, 하위 바이트 순이다.

6.3 Atari Tetris 분석 활용

JSR을 이용해 함수 호출 관계를 복원한다.

예:

asm

JSR $8500
JSR $9200
JSR $A100


위 코드는 세 개의 서브루틴 호출을 보여주는 예시이다.

실제 함수의 의미는 함수 내부의 명령어와 RAM 접근을 확인한 뒤 결정한다.

7. RTS 명령어

7.1 기능

RTS는 JSR로 호출된 서브루틴에서 복귀한다.

동작:

1. Stack에서 복귀 주소 하위 바이트 읽기
2. Stack에서 복귀 주소 상위 바이트 읽기
3. 16bit 주소 복원
4. 복원한 주소에 1을 더함
5. PC 변경

7.2 중요한 특징

JSR은 복귀 주소를 저장할 때 호출 명령어의 마지막 바이트 주소를 저장한다.

RTS는 저장된 주소에 1을 더하여 다음 명령어부터 실행한다.

따라서 RTS를 단순히 Stack 주소로 복귀하는 명령어로 해석하면 안 된다.

7.3 함수 종료 분석

원본 ASM의 함수 경계를 판단할 때 RTS는 중요한 단서이다.

다만 모든 RTS가 독립 함수의 종료를 의미하는 것은 아니다.

다음 경우도 고려해야 한다.

- 여러 함수가 공통 종료 코드를 사용하는 구조
- 점프 테이블을 통한 진입
- Bank 간 코드 호출
- 데이터 영역으로 잘못 분류된 바이트

8. Branch 명령

8.1 기본 구조

Branch 명령은 Status Register의 플래그에 따라 실행 위치를 변경한다.

명령어 | 조건
BPL | N = 0
BMI | N = 1
BVC | V = 0
BVS | V = 1
BCC | C = 0
BCS | C = 1
BNE | Z = 0
BEQ | Z = 1

8.2 분기 주소 계산

Branch Operand는 signed 8bit 값이다.

예:

asm

8000: D0 05


가정:

- D0 = BNE
- 05 = 상대 주소 +5
- Operand 다음 주소 = 0x8002

분기 대상:

text

0x8002 + 0x05 = 0x8007


8.3 Branch Cycle

일반적인 NMOS 6502의 Branch Cycle:

조건 | Cycle
분기하지 않음 | 2
분기 성공 | 3
분기 성공 및 페이지 경계 통과 | 4

페이지 경계 통과 여부는 분기 전후 주소의 상위 바이트를 비교하여 판단한다.

8.4 Atari Tetris 분석 활용

Branch는 다음 기능을 복원할 때 중요하다.

- 게임 상태 비교
- 블록 충돌 판정
- 점수 비교
- 카운터 증가 및 감소
- 라운드 종료 조건
- 게임 오버 조건

특히 CMP와 BEQ/BNE의 조합을 집중적으로 조사한다.

9. 산술 명령어

9.1 ADC

ADC는 Carry를 포함한 덧셈이다.

asm

CLC
LDA #$05
ADC #$03


결과:

text

A = 0x08


Carry 입력 상태에 따라 결과가 달라진다.

9.2 SBC

SBC는 Carry를 이용한 뺄셈이다.

asm

SEC
LDA #$08
SBC #$03


결과:

text

A = 0x05


9.3 CMP

CMP는 두 값을 비교한다.

주요 플래그:

- Z
- N
- C

CMP 자체는 비교 대상 레지스터의 값을 변경하지 않는다.

9.4 CPX / CPY

각각 X 및 Y 레지스터를 비교한다.

9.5 INC / DEC

메모리 값을 증가 또는 감소시킨다.

9.6 INX / DEX / INY / DEY

인덱스 레지스터를 증가 또는 감소시킨다.

10. 논리 및 비트 연산

명령어 | 기능
AND | 논리 AND
ORA | 논리 OR
EOR | 논리 XOR
ASL | 왼쪽 Shift
LSR | 오른쪽 Shift
ROL | Carry 포함 왼쪽 회전
ROR | Carry 포함 오른쪽 회전
BIT | 메모리 비트 검사

이 명령어들은 원본 ROM에서 다음 데이터를 분석할 때 중요하다.

- 블록 상태 비트
- 입력 버튼 비트
- 게임 상태 Flag
- 색상 및 그래픽 속성
- 타일 데이터
- Bank 및 하드웨어 제어 값

11. CPU Cycle 처리

11.1 기본 원리

6502 명령어는 명령어마다 필요한 CPU Cycle 수가 다르다.

예:

명령어 | 일반적인 Cycle
LDA Immediate | 2
LDA Zero Page | 3
LDA Absolute | 4
STA Absolute | 4
JSR | 6
RTS | 6
JMP Absolute | 3
NOP | 2

실제 Cycle은 Addressing Mode와 페이지 경계 조건에 따라 달라질 수 있다.

11.2 Cycle 분석의 중요성

Atari Tetris의 게임 실행은 단순한 명령어 순서만으로 결정되지 않는다.

다음 항목도 고려해야 한다.

- CPU Clock
- IRQ 발생 타이밍
- 영상 스캔라인
- 프레임 처리
- 입력 반복 주기
- 자동 낙하 타이밍

따라서 CPU Cycle을 정확히 처리하는 것은 원본 게임의 실행 타이밍을 복원하는 데 중요하다.

11.3 프로젝트 구현 검증

m6502.cpp에서 다음 항목을 추가 확인해야 한다.

- 명령어별 기본 Cycle
- 페이지 경계 추가 Cycle
- Branch 추가 Cycle
- IRQ 처리 Cycle
- NMI 처리 Cycle
- 명령어 실행 중 메모리 접근 순서

단순히 명령어 실행 후 고정 Cycle을 더하는 방식과 실제 버스 사이클 단위로 실행하는 방식은 정확도가 다르다.

현재 프로젝트 구현이 어느 수준인지 확인한 뒤 별도 검증 결과로 기록한다.

12. PART 2 분석 결과

분석 항목 | 결과
Opcode 구조 | 분석
Little Endian | 확정
Addressing Mode | 분석
JMP | 분석
JSR | 분석
RTS | 분석
Branch | 분석
산술 명령어 | 분석
논리 명령어 | 분석
Cycle 구조 | 분석
프로젝트 명령어별 실제 구현 여부 | 추가 소스 대조 필요

13. 다음 단계

PART 3에서는 다음 항목을 분석한다.

- RESET 동작
- IRQ 및 NMI
- Interrupt Vector
- BRK 및 RTI
- Zero Page 사용 구조
- Decimal Mode
- CPU 실행 타이밍
- Atari Tetris ROM 분석 적용

PART 2 결론

6502의 Opcode 및 Addressing Mode는 원본 ROM의 실행 흐름을 복원하는 핵심 요소이다.

특히 JSR과 RTS를 이용한 함수 호출 구조, Branch 명령을 이용한 조건 처리, 간접 주소 지정 방식을 통한 데이터 테이블 접근은 이후 Atari Tetris의 실제 게임 로직을 복원할 때 중요하게 사용된다.

PART 2 진행 상태

분석 항목 | 상태
Opcode 구조 | 정리 완료
Addressing Mode | 정리 완료
JMP / JSR / RTS | 정리 완료
Branch | 정리 완료
산술 및 논리 연산 | 정리 완료
Cycle 구조 | 기본 정리 완료
프로젝트 소스별 명령어 구현 대조 | 추가 검증 필요


====================================================


Atari Tetris ROM 역공학 분석 보고서

PART 3. RESET, Interrupt 및 CPU 실행 구조

- 프로젝트: Atari Tetris Native C++ Reconstruction
- 분석 단계: 1단계 — 6502 CPU 실행 구조 분석
- 보고서: PART 3 / 3
- 분석 대상 저장소: thehylee/MYAPP_02
- 분석 파일: m6502.h, m6502.cpp, fixed_da65.asm
- CPU 기준: NMOS 6502

1. 분석 목적

본 문서는 6502 CPU의 초기화 및 인터럽트 처리 구조를 분석한다.

주요 분석 항목:

1. RESET 처리
2. RESET Vector
3. IRQ 처리
4. NMI 처리
5. BRK 및 RTI
6. Interrupt Stack 처리
7. Zero Page 사용 구조
8. Decimal Mode
9. CPU Cycle 처리
10. Atari Tetris ROM 적용 분석

특히 현재 Git 저장소에 구현된 M6502 CPU의 실제 동작을 확인하고, NMOS 6502 하드웨어 사양과 비교한다.

2. RESET 처리

2.1 RESET 개요

RESET은 CPU의 실행을 초기 상태로 전환하는 기능이다.

RESET 이후 CPU는 고정된 RESET Vector에서 시작 주소를 읽고 해당 주소부터 프로그램을 실행한다.

NMOS 6502의 RESET Vector:

주소 | 기능
0xFFFC | RESET Vector Low
0xFFFD | RESET Vector High

시작 주소 계산:

PC = [0xFFFC] + ([0xFFFD] << 8)

2.2 프로젝트 RESET 구현

분석 파일:

m6502.cpp

함수:

M6502::reset()

실제 구현의 핵심 부분:

cpp

uint8_t lo = read(0xFFFC);
uint8_t hi = read(0xFFFD);

m_PC = static_cast<uint16_t>(
    lo | (hi << 8)
);


확인 결과:

- RESET Vector Low를 읽는다.
- RESET Vector High를 읽는다.
- 두 값을 조합하여 PC를 설정한다.

2.3 RESET 초기화 값

현재 프로젝트의 RESET 함수는 다음 값을 설정한다.

항목	초기값
A	0x00
X	0x00
Y	0x00
SP	0xFD
P	FLAG_I | FLAG_U
IRQ State	false
NMI State	false
NMI Pending	false
Pending Cycles	7

주의사항:

위 내용은 현재 프로젝트의 구현이다.

실제 NMOS 6502의 RESET 동작과 완전히 동일하다고 판단해서는 안 된다. 특히 A, X, Y의 초기화 값은 하드웨어 사양과 구분해야 한다.

2.4 RESET 실행 흐름

text

CPU RESET
    |
    v
Register Initialization
    |
    v
Stack Pointer Initialization
    |
    v
Status Register Initialization
    |
    v
Interrupt State Initialization
    |
    v
Read 0xFFFC
    |
    v
Read 0xFFFD
    |
    v
Combine RESET Vector
    |
    v
Set Program Counter
    |
    v
Execute Program


2.5 Atari Tetris 적용

앞선 프로젝트 개요에서 확인한 원본 시작 주소는 0x8000이다.

다만 이를 최종 확정하기 위해서는 ROM 파일의 실제 마지막 벡터 바이트와 다시 대조해야 한다.

프로젝트의 RESET 함수가 벡터를 읽는다는 사실과 원본 ROM의 실제 벡터 값은 별개의 검증 항목이다.

3. Interrupt 기본 구조

6502는 다음 인터럽트를 지원한다.

종류 | Vector | 설명
RESET | 0xFFFC | CPU 초기화
NMI | 0xFFFA | Non-Maskable Interrupt
IRQ | 0xFFFE | 일반 하드웨어 인터럽트
BRK | 0xFFFE | 소프트웨어 인터럽트

NMI는 IRQ와 달리 I 플래그에 의해 차단되지 않는다.

IRQ는 Status Register의 I 플래그가 설정되어 있으면 처리되지 않는다.

4. IRQ 처리

4.1 IRQ 개요

IRQ는 외부 하드웨어 장치가 CPU에 인터럽트를 요청하는 기능이다.

Atari 하드웨어에서는 영상 및 주변 장치의 이벤트와 CPU 실행을 연결하는 데 사용될 수 있다.

실제 IRQ 발생 원인은 MAME의 장치 설정 및 인터럽트 연결 구조를 확인하여 확정해야 한다.

4.2 IRQ 처리 조건

프로젝트의 execute() 함수:

cpp

if (m_irqState && !(m_P & FLAG_I))
{
    interrupt(0xFFFE);
    continue;
}


실행 조건:

1. IRQ State가 활성화되어야 한다.
2. Status Register의 I 플래그가 0이어야 한다.
3. IRQ Vector를 사용하여 인터럽트 처리로 진입한다.

4.3 IRQ Vector

text

0xFFFE : IRQ Low
0xFFFF : IRQ High


Vector를 읽어 새로운 PC를 설정한다.

4.4 CLI 및 SEI

명령어 | 기능
CLI | IRQ 차단 해제
SEI | IRQ 차단 설정

원본 ASM에서는 다음 명령어를 중심으로 인터럽트 활성화 구간을 분석한다.

asm

SEI

; IRQ가 차단된 구간

CLI


이러한 코드의 전후를 비교하면 인터럽트 처리와 게임 로직 사이의 관계를 파악할 수 있다.

5. NMI 처리

5.1 NMI 개요

NMI는 Non-Maskable Interrupt이다.

IRQ와 달리 I 플래그가 설정되어 있어도 인터럽트가 발생한다.

NMI Vector:

text

0xFFFA : NMI Low
0xFFFB : NMI High


5.2 프로젝트 구현

분석 파일:

m6502.cpp

NMI 입력 처리:

cpp

void M6502::setNMI(bool state)
{
    if (state && !m_nmiState)
        m_nmiPending = true;

    m_nmiState = state;
}


분석 결과:

- 이전 NMI 상태가 false이고
- 새로운 상태가 true이면
- NMI Pending 상태를 설정한다.

즉, 입력 신호의 상승 에지를 감지하는 구조이다.

5.3 NMI 실행

cpp

if (m_nmiPending)
{
    m_nmiPending = false;
    interrupt(0xFFFA);
    continue;
}


NMI Pending 상태가 설정되면 해당 상태를 해제하고 NMI Vector를 이용하여 인터럽트 처리로 진입한다.

5.4 IRQ와 NMI 비교

항목 | IRQ | NMI
Vector | 0xFFFE | 0xFFFA
I 플래그 영향 | 받음 | 받지 않음
입력 처리 | Level 상태 | 상승 에지 감지
Pending 변수 | 별도 없음 | m_nmiPending
프로젝트 구현 | 확인 | 확인

6. Interrupt 공통 처리

6.1 interrupt() 함수

현재 프로젝트는 IRQ와 NMI가 공통 인터럽트 처리 함수를 사용한다.

함수:

M6502::interrupt(uint16_t vector)

실제 구현의 핵심 구조:

cpp

push(static_cast<uint8_t>(m_PC >> 8));

push(static_cast<uint8_t>(m_PC));

push(static_cast<uint8_t>(
    (m_P & ~FLAG_B) | FLAG_U
));

setFlag(FLAG_I, true);

uint8_t lo = read(vector);
uint8_t hi = read(vector + 1);

m_PC = static_cast<uint16_t>(
    lo | (hi << 8)
);

m_cycles += 7;


6.2 처리 순서

1. 현재 PC의 상위 바이트 저장
2. 현재 PC의 하위 바이트 저장
3. Status Register 저장
4. B 플래그를 제거한 상태로 Stack에 저장
5. U 플래그 설정
6. I 플래그 설정
7. Interrupt Vector Low 읽기
8. Interrupt Vector High 읽기
9. 새로운 PC 설정
10. 7 Cycle 반영

6.3 Stack 변화

인터럽트가 발생하면 다음 데이터를 Stack에 저장한다.

저장 순서 | 데이터
1 | PC High
2 | PC Low
3 | Processor Status

이후 RTI 명령으로 원래 실행 위치를 복원한다.

6.4 분석 시 주의사항

현재 프로젝트의 interrupt() 함수는 IRQ와 NMI에 공통으로 사용된다.

실제 NMOS 6502의 인터럽트 처리와 정확하게 일치하는지는 버스 접근 순서, 인터럽트 인식 시점 및 각 Cycle을 추가 검증해야 한다.

7. BRK 및 RTI

7.1 BRK

BRK는 소프트웨어 인터럽트 명령이다.

Opcode:

text

00


BRK의 일반적인 처리:

1. 명령어 실행
2. 복귀 주소 계산
3. PC를 Stack에 저장
4. Status Register 저장
5. B 플래그를 반영한 Stack 표현
6. I 플래그 설정
7. IRQ/BRK Vector로 이동

BRK와 IRQ는 동일한 Vector를 사용하지만 Stack에 저장되는 B 플래그 표현에 차이가 있다.

7.2 RTI

RTI는 인터럽트 처리 루틴에서 원래 프로그램으로 복귀하는 명령어이다.

Opcode:

text

40


일반적인 동작:

1. Stack에서 Status Register 복원
2. Stack에서 PC Low 복원
3. Stack에서 PC High 복원
4. PC 복원 완료
5. 중단되었던 프로그램 실행 재개

7.3 현재 프로젝트 구현 확인

중요한 검증 사항:

현재 공개된 m6502.cpp에서 case 0x40 및 case 0x00에 해당하는 Opcode 처리 구현을 확인하지 못했다.

따라서 현재 상태에서는 다음과 같이 기록한다.

명령어 | 하드웨어 기능 | 프로젝트 구현 확인
BRK | 소프트웨어 인터럽트 | 미확인
RTI | 인터럽트 복귀 | 미확인
IRQ 진입 | 하드웨어 인터럽트 | 구현 확인
NMI 진입 | 하드웨어 인터럽트 | 구현 확인

이 부분은 중요한 CPU 구현 검증 항목이다.

원본 ROM이 BRK 또는 RTI를 사용하는지 실제 ASM에서 검색하고, 필요한 Opcode를 추가 구현해야 한다.

단순히 IRQ/NMI 진입이 구현되어 있다는 이유로 인터럽트 전체가 완성되었다고 판단하면 안 된다.

8. Zero Page 구조

8.1 Zero Page 개요

6502의 Zero Page는 다음 주소 영역이다.

text

0x0000 ~ 0x00FF


총 256바이트이다.

Zero Page는 일반적인 16bit 주소 지정 방식보다 짧은 명령어로 접근할 수 있다.

8.2 Zero Page의 주요 용도

- 임시 변수
- 포인터
- 함수 간 데이터 전달
- 반복문 카운터
- 게임 상태
- 메모리 주소 계산

8.3 Zero Page 주소 지정 예제

asm

LDA $20
STA $21

LDA ($22),Y


이러한 명령어를 분석하면 Zero Page 변수와 포인터의 관계를 파악할 수 있다.

8.4 프로젝트 구현 확인

m6502.cpp의 간접 주소 지정 구현:

cpp

uint8_t zp = fetch();

uint8_t ptr = static_cast<uint8_t>(
    zp + m_X
);

uint8_t lo = read(ptr);

uint8_t hi = read(
    static_cast<uint8_t>(ptr + 1)
);


이 구현은 Indexed Indirect 방식의 Zero Page 포인터 접근을 처리한다.

특히 uint8_t 변환으로 인해 Zero Page 주소가 0xFF를 넘어가면 0x00으로 순환한다.

8.5 Atari Tetris Zero Page 분석

원본 ROM의 Zero Page 변수를 분석할 때 다음 항목을 추적한다.

분석 항목 | 조사 내용
초기화 | 초기값 및 초기화 함수
읽기 | 변수 참조 위치
쓰기 | 변수 변경 위치
연산 | 증가, 감소, 비교
포인터 | 간접 주소 지정
호출 관계 | 함수 사이 데이터 전달

중요한 원칙:

Zero Page 주소가 발견되었다고 해서 즉시 변수의 의미를 확정하지 않는다.

읽기와 쓰기 위치, 실제 데이터 값, 함수 호출 관계를 함께 분석하여 의미를 결정한다.

9. Decimal Mode

9.1 Decimal Mode 개요

6502는 Decimal Mode를 지원한다.

Decimal Mode에서는 ADC와 SBC가 BCD 방식으로 동작한다.

관련 명령어:

명령어 | 기능
SED | Decimal Mode 활성화
CLD | Decimal Mode 비활성화

9.2 프로젝트 구현

현재 프로젝트의 doADC()와 doSBC() 함수에는 Decimal Mode 처리 코드가 존재한다.

ADC:

cpp

if (m_P & FLAG_D)
{
    // NMOS 6502 decimal addition
}


SBC:

cpp

if (m_P & FLAG_D)
{
    // NMOS 6502 Decimal SBC
}


또한 구현 주석에서 NMOS 6502의 N/Z 플래그가 Decimal 연산 후 Binary 결과를 기준으로 설정되는 부분을 명시하고 있다.

9.3 Atari Tetris 분석 활용

점수 계산 및 숫자 표시 루틴에서 다음 항목을 확인한다.

- SED 사용 여부
- CLD 사용 여부
- ADC 및 SBC 실행 구간
- BCD 데이터 저장 여부
- 점수 데이터 형식

실제 ROM에서 확인하기 전에는 점수 시스템이 BCD를 사용한다고 확정하지 않는다.

10. CPU Cycle 처리 구조

10.1 프로젝트 실행 함수

현재 CPU는 다음 함수를 사용한다.

cpp

int M6502::execute(int cycles)


이 함수는 지정된 Cycle 예산을 기준으로 명령어를 실행한다.

10.2 실행 구조

text

execute(cycles)
       |
       v
Initialize Cycle Counter
       |
       v
Check NMI Pending
       |
       v
Check IRQ State
       |
       v
executeInstruction()
       |
       v
Add Instruction Cycles
       |
       v
Check Cycle Budget
       |
       v
Return Executed Cycles


10.3 명령어별 Cycle

현재 프로젝트에서는 명령어 실행 코드 내부에서 Cycle을 증가시킨다.

예:

cpp

case 0xA9:

    m_A = fetch();

    setNZ(m_A);

    m_cycles += 2;

    break;


LDA Immediate는 2 Cycle로 처리된다.

Absolute Indexed 방식에서는 페이지 경계를 넘는 경우 추가 Cycle을 반영하는 코드도 확인된다.

10.4 Cycle 처리의 한계

현재 구조는 명령어 단위로 실행한 뒤 Cycle 수를 누적하는 방식이다.

따라서 CPU 버스의 각 Cycle에서 발생하는 개별 메모리 접근을 모두 재현하는 Cycle-by-Cycle 에뮬레이션과는 차이가 있다.

이 차이는 다음 기능에 영향을 줄 수 있다.

- 영상 동기화
- 하드웨어 레지스터 접근 타이밍
- 인터럽트 발생 시점
- 메모리 접근 순서
- DMA 및 버스 대기 처리

독립 C++ 게임 구현에서는 CPU 에뮬레이션을 사용하지 않을 예정이므로, 이러한 차이는 원본 실행 구조를 이해하고 비교하는 용도로 관리한다.

11. Atari Tetris ROM 분석 적용

11.1 FIXED ROM

분석 파일:

fixed_da65.asm

다음 항목을 조사한다.

- RESET 진입점
- CLI 및 SEI 사용 위치
- IRQ 관련 루틴
- 인터럽트 복귀 구조
- 메인 루프
- Zero Page 변수 접근
- 함수 호출 및 복귀

11.2 BANK ROM

분석 파일:

- bank0_da65.asm
- bank1_da65.asm
- bank2_da65.asm
- bank3_da65.asm

각 Bank에서 다음 항목을 확인한다.

- 인터럽트 관련 함수 호출
- Zero Page 공유 변수
- Bank 전환 전후 실행 흐름
- 공통 함수 호출
- Stack 사용
- 데이터 테이블 접근

11.3 ROM 분석 시 우선 확인할 Opcode

Opcode | 명령어 | 분석 목적
00 | BRK | 소프트웨어 인터럽트
08 | PHP | Status 저장
28 | PLP | Status 복원
40 | RTI | 인터럽트 복귀
48 | PHA | A 저장
68 | PLA | A 복원
78 | SEI | IRQ 차단
58 | CLI | IRQ 허용
20 | JSR | 함수 호출
60 | RTS | 함수 복귀

위 목록은 조사 대상이며, 실제 사용 여부는 ROM 바이트와 ASM을 대조하여 결정한다.

12. 프로젝트 CPU 구현 검증 목록

현재 저장소에서 확인한 기능과 추가 검증이 필요한 기능을 구분한다.

기능 | 확인 상태
A, X, Y, SP, PC, P | 구현 확인
RESET Vector | 구현 확인
Stack Push/Pull | 구현 확인
IRQ 입력 | 구현 확인
NMI 상승 에지 | 구현 확인
IRQ Mask 처리 | 구현 확인
NMI Vector 처리 | 구현 확인
IRQ Vector 처리 | 구현 확인
Decimal ADC | 구현 확인
Decimal SBC | 구현 확인
BRK Opcode | 추가 확인 필요
RTI Opcode | 추가 확인 필요
전체 Opcode 지원 범위 | 추가 확인 필요
명령어별 Cycle 정확도 | 추가 검증 필요
Cycle-by-Cycle 버스 동작 | 현재 구조와 구분 필요

13. 1단계 최종 분석 결과

13.1 CPU 기본 구조

6502 CPU의 기본 레지스터 및 실행 구조를 정리하였다.

- A, X, Y
- Stack Pointer
- Program Counter
- Processor Status
- Stack 구조
- Addressing Mode
- Opcode 실행
- Branch 처리

13.2 인터럽트 구조

다음 항목을 분석하였다.

- RESET
- IRQ
- NMI
- Interrupt Vector
- Stack 저장
- Decimal Mode

13.3 프로젝트 구현의 주요 확인 사항

현재 프로젝트의 M6502 구현은 기본적인 명령어 실행, 레지스터 처리, 메모리 접근, IRQ/NMI 진입 및 Cycle 누적 구조를 포함한다.

다만 BRK 및 RTI를 포함한 전체 Opcode 지원 범위는 추가 검증이 필요하다.

따라서 현재 CPU 구현을 완전한 NMOS 6502 에뮬레이터로 확정하지 않는다.

13.4 다음 분석 단계에 활용할 사항

이후 ROM 역공학 과정에서 다음 내용을 활용한다.

1. 함수 호출 관계 복원
2. Stack을 이용한 함수 복귀 추적
3. Zero Page RAM 변수 분석
4. IRQ 및 NMI 처리 함수 탐색
5. 게임 메인 루프 분석
6. CPU 명령어 지원 여부 검증

14. 참고 파일

GitHub:

https://github.com/thehylee/MYAPP_02

분석 파일:

- m6502.h
- m6502.cpp
- fixed_da65.asm
- fixed_sourcegen.txt
- bank0_da65.asm
- bank1_da65.asm
- bank2_da65.asm
- bank3_da65.asm

관련 참고 자료:

- MAME 6502 CPU 구현
- NMOS 6502 Instruction Set
- MOS 6502 Programmer's Reference

PART 3 결론

6502 CPU의 RESET, IRQ, NMI, Stack, Zero Page 및 Cycle 처리 구조를 분석하였다.

현재 Git 저장소의 M6502 구현에서 RESET Vector 처리, 인터럽트 진입, NMI 상승 에지 감지 및 Decimal 연산 코드를 확인하였다.

다만 BRK 및 RTI의 Opcode 구현 여부와 전체 명령어 지원 범위는 별도 검증 항목으로 남긴다.

이로써 1단계 CPU 분석의 기본 보고서 3개 파트를 작성하였다.

1단계 최종 진행 현황

3개 파트 작성 완료보고서 | 파일명 | 상태
PART 1 | cpu_6502_report_part1.md | 작성 완료
PART 2 | cpu_6502_report_part2.md | 작성 완료
PART 3 | cpu_6502_report_part3.md | 작성 완료

