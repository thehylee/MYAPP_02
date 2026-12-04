# Atari Tetris 1988 역공학 보고서 PART 13

# Graphics ROM 디코딩 및 Palette 시스템 분석

## 1\. 분석 목적

본 보고서는 Atari Tetris 1988의 원본 Graphics ROM과 CPU ROM의 그래픽 참조 구조를 분석하고, 실제 화면의 픽셀 및 색상이 생성되는 전체 과정을 복원한다.

분석 범위:

1. CPU ROM과 Graphics ROM의 역할 구분
2. Graphics ROM의 실제 데이터 구조
3. Packed 4bpp 타일 디코딩
4. CPU ROM 타일 번호와 Graphics ROM 오프셋 연결
5. Video RAM 타일 엔트리 구조
6. Palette RAM 및 RGB332 색상 변환
7. 기본 팔레트 초기화
8. 선택형 팔레트
9. 팔레트 애니메이션
10. 독립 C++ Palette 클래스 구현 명세

기존 PART 12에서 분석한 게임판 셀 변환 및 출력 경로를 기반으로 한다.

## 2\. 원본 ROM 구조

### 2.1 CPU ROM과 Graphics ROM

CONFIRMED

원본 ROM 파일은 각각 64KB다.

| 파일 | 원본 파일명 | 크기 | 역할 |
| --- | --- | --- | --- |
| `136066-1100.c` | `136066-1100.45f` | 65,536 bytes | CPU 프로그램 |
| `136066-1101.c` | `136066-1101.35a` | 65,536 bytes | 그래픽 데이터 |

두 ROM은 서로 다른 기능을 수행한다.

- CPU ROM: 6502 명령어, 게임 규칙, 그래픽 타일 참조 인덱스 및 팔레트 데이터
- Graphics ROM: 실제 그래픽 픽셀 패턴

CPU ROM 주소를 Graphics ROM의 물리적 오프셋으로 직접 해석하면 안 된다.

### 2.2 그래픽 처리 전체 구조

text

```text
게임판 RAM
    |
    v
CPU ROM 그래픽 변환 루틴
    |
    v
Video RAM 타일 엔트리
    |
    +---- Tile Code
    |
    +---- Palette Group
    |
    v
Graphics ROM
    |
    v
TileDecoder
    |
    v
Palette RAM
    |
    v
RGB332 변환
    |
    v
Framebuffer
```

## 3\. Graphics ROM 데이터 구조

### 3.1 기본 구조

CONFIRMED

Graphics ROM의 실제 구조:

| 항목 | 값 |
| --- | --- |
| ROM 크기 | 65,536 bytes |
| 타일 크기 | 8×8 pixels |
| 픽셀당 데이터 | 4 bits |
| 타일당 데이터 | 32 bytes |
| 전체 타일 수 | 2,048개 |

계산:

cpp

```cpp
TileCount = 65536 / 32;
```

결과는 2,048개다.

MAME의 그래픽 정의인 `gfx_8x8x4_packed_msb`와 일치한다.

### 3.2 Packed 4bpp 디코딩

한 바이트에 2개의 픽셀 정보가 저장된다.

- 상위 니블: 짝수 X 픽셀
- 하위 니블: 홀수 X 픽셀

MYAPP\_02의 `tile_decoder.cpp`:

cpp

```cpp
output[i * 2] =
    (src[i] >> 4) & 0x0F;

output[i * 2 + 1] =
    src[i] & 0x0F;
```

픽셀 데이터 위치:

cpp

```cpp
PixelOffset =
    TileIndex * 32 +
    y * 4 +
    x / 2;
```

픽셀 값:

cpp

```cpp
if ((x & 1) == 0)
    pixel = (src[PixelOffset] >> 4) & 0x0F;
else
    pixel = src[PixelOffset] & 0x0F;
```

기존 `TileDecoder`의 기본 디코딩 방식은 원본 하드웨어의 그래픽 데이터 구조와 일치한다.

## 4\. CPU ROM과 Graphics ROM의 타일 연결

### 4.1 CPU ROM의 실제 참조 데이터

PART 12에서 확인한 `$9D8E` 루틴은 게임판 셀 값을 Video RAM 타일 엔트리로 변환한다.

Bank 0에서 확인한 실제 값:

| CPU 주소 | Bank 0 물리 오프셋 | 실제 바이트 |
| --- | --- | --- |
| `$6505` | `$2505` | `$64` |
| `$6521` | `$2521` | `$72` |
| `$6523` | `$2523` | `$73` |

이 데이터는 Graphics ROM 자체가 아니라 CPU ROM에 존재한다.

### 4.2 일반 셀의 타일 변환

일반 셀 값 `$10–$7F`의 변환:

cpp

```cpp
TileCode = 0x64 + (CellValue & 0x0F);

Palette = 8 + ((CellValue & 0x70) >> 4);
```

결과:

| 셀 값 범위 | 타일 코드 | 팔레트 그룹 |
| --- | --- | --- |
| `$10–$1F` | `$064–$073` | 8 |
| `$20–$2F` | `$064–$073` | 9 |
| `$30–$3F` | `$064–$073` | 10 |
| `$40–$4F` | `$064–$073` | 11 |
| `$50–$5F` | `$064–$073` | 12 |
| `$60–$6F` | `$064–$073` | 13 |
| `$70–$7F` | `$064–$073` | 14 |

특수 셀:

| 셀 값 | 타일 코드 | 팔레트 그룹 |
| --- | --- | --- |
| `$00` | `$000` | 0 |
| `$01–$07` | `$072` | 15 |
| `$08` | `$073` | 15 |

`$08`은 `$6523`의 값이 0이면 `$6521`의 값을 사용한다.

### 4.3 Graphics ROM 물리적 오프셋

타일 하나는 32바이트다.

cpp

```cpp
GraphicsOffset = TileCode * 32;
```

따라서 타일 `$064–$073`의 실제 위치는 다음과 같다.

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

CONFIRMED

CPU ROM의 타일 참조값과 Graphics ROM의 물리적 데이터 위치가 연결되었다.

## 5\. Video RAM 타일 엔트리

### 5.1 2바이트 구조

Video RAM의 타일 엔트리는 2바이트로 구성된다.

cpp

```cpp
uint16_t tileCode =
    firstByte | ((secondByte & 0x07) << 8);

uint8_t color =
    (secondByte >> 4) & 0x0F;
```

따라서 다음 정보가 분리되어 저장된다.

- Tile Code: Graphics ROM의 타일 번호
- Color: Palette Group 번호

### 5.2 실제 색상 인덱스

`tetris_video.cpp`에서 확인한 계산식:

cpp

```cpp
int paletteIndex = color * 16 + pixel;
uint32_t rgb = m_palette.getColor(paletteIndex);
```

팔레트 그룹별 Palette RAM 영역:

| 그룹 | Palette RAM 범위 |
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

그래픽 픽셀 값은 0\~15이며, Palette Group과 결합하여 최종 Palette RAM 인덱스를 결정한다.

## 6\. RGB332 색상 변환

### 6.1 Palette RAM

Palette RAM 주소:

`$2000–$20FF`

총 256개의 색상 데이터가 저장된다.

Graphics ROM은 RGB 색상을 직접 저장하지 않는다.

Graphics ROM의 픽셀 인덱스와 Video RAM의 팔레트 그룹을 결합하고, Palette RAM의 RGB332 값을 통해 실제 색상을 생성한다.

### 6.2 RGB332 변환

기존 `palette.cpp`에서 확인한 변환식:

cpp

```cpp
r = (data >> 5) & 0x07;
g = (data >> 2) & 0x07;
b = data & 0x03;

r = (r * 255) / 7;
g = (g * 255) / 7;
b = (b * 255) / 3;
```

비트 구성:

| 색상 | 비트 수 |
| --- | --- |
| Red | 3 |
| Green | 3 |
| Blue | 2 |

총 8비트다.

이 방식은 MAME의 `RGB_332` 정의와 일치한다.

### 6.3 색상 생성 공식

cpp

```cpp
paletteIndex = paletteGroup * 16 + pixelValue;

rgb = RGB332(PaletteRAM[paletteIndex]);
```

따라서 Graphics ROM만 디코딩해서는 원본 게임의 실제 색상을 복원할 수 없다.

Palette RAM 데이터까지 정확하게 복원해야 한다.

## 7\. 기본 팔레트 초기화

### 7.1 초기화 함수 `$9290`

CONFIRMED

원본 Fixed ROM:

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

확인된 구조:

| 항목 | 값 |
| --- | --- |
| 데이터 시작 | `$929C` |
| 목적지 | `$2000` |
| 복사 크기 | 256 bytes |
| 데이터 종료 | `$939B` |

계산:

cpp

```cpp
PaletteRAM[i] = ROM[0x929C + i];
```

Y 레지스터가 8비트이므로 0부터 255까지 총 256바이트를 복사한다.

### 7.2 초기화 호출 경로

확인된 호출 위치:

- `$8123` 부근: 초기 하드웨어 설정 경로
- `$82FF` 부근: 초기 화면 구성 경로
- `$8AE5` 부근: 다른 화면 초기화 경로

따라서 화면 전환 과정에서도 팔레트 초기화가 발생할 수 있다.

## 8\. 선택형 팔레트

### 8.1 `$D8CA` 루틴

선택형 팔레트는 기본 팔레트 초기화와 별도의 경로를 사용한다.

핵심 명령어:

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

확인된 동작:

1. `$07`을 검사한다.
2. `$07`이 0이면 복사를 수행하지 않는다.
3. 0이 아니면 2배 인덱스로 포인터 테이블을 참조한다.
4. 선택된 주소를 `$5A/$5B`에 저장한다.
5. 간접 주소에서 Palette RAM으로 256바이트를 복사한다.

독립 C++ 구현에서는 다음 항목이 필요하다.

- 팔레트 선택 인덱스
- 선택 인덱스별 데이터 주소
- 256바이트 팔레트 데이터
- 선택 조건

단, `$07`에 기록되는 모든 조건과 선택 테이블의 전체 의미는 추가 검증이 필요하다.

## 9\. 팔레트 애니메이션

### 9.1 애니메이션 루틴 `$C3CB`

게임 진행 중 팔레트 데이터가 주기적으로 변경되는 별도 실행 경로가 확인되었다.

주요 명령어:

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

### 9.2 주요 변수

| 주소 | 기능 |
| --- | --- |
| `$0644` | 팔레트 변경 주기 카운터 |
| `$0645` | 팔레트 애니메이션 단계 |
| `$CF9E` 계열 | 팔레트 데이터 포인터 테이블 |
| `$47/$48` | 팔레트 데이터 간접 포인터 |

### 9.3 복사 크기

중요한 점은 애니메이션 팔레트의 복사 크기가 256바이트가 아니라 143바이트라는 것이다.

cpp

```cpp
CopySize = 0x8F;
```

따라서 Palette RAM의 앞부분 143바이트만 갱신한다.

### 9.4 애니메이션 단계

확인된 내용:

- `$0644`가 8에 도달하면 갱신한다.
- `$0644`를 0으로 초기화한다.
- `$0645`를 이용하여 데이터 포인터를 선택한다.
- 143바이트를 Palette RAM으로 복사한다.
- 애니메이션 단계가 10에 도달하면 `$14`로 변경한다.

단계 전이의 전체 조건 및 포인터 테이블의 유효 항목 수는 추가 검증이 필요하다.

### 9.5 포인터 테이블

`$CF9E`에서 확인된 데이터:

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

6502의 Little Endian 방식으로 포인터를 구성해야 한다.

전체 포인터 테이블의 유효 항목 수와 각 단계의 연결은 미확정이다.

## 10\. 팔레트 선택 상태 전이

`$D810`에서는 `$06A2`를 검사한다.

| `$06A2` | 동작 |
| --- | --- |
| 0 | 초기 팔레트 처리 경로 |
| 1 | Palette RAM 전체를 0으로 초기화 |
| 2 | 초기화 완료 상태 |
| 3 | Slapstic Bank 전환 후 `$D8CA` 실행 |

중요한 점은 Palette RAM 초기화와 팔레트 데이터 복원이 별개의 동작이라는 것이다.

검정색 초기화 이후 실제 팔레트 데이터를 복원하는 경로까지 구현해야 한다.

## 11\. MYAPP\_02 기존 구현과 비교

### 11.1 TileDecoder

| 기능 | 상태 |
| --- | --- |
| 8×8 타일 | 일치 |
| 4bpp | 일치 |
| 32바이트/타일 | 일치 |
| 상위 니블 추출 | 일치 |
| 하위 니블 추출 | 일치 |

기본 디코딩 구조는 변경할 필요가 없다.

### 11.2 Palette

| 기능 | 현재 상태 |
| --- | --- |
| 256색 Palette RAM | 구현 |
| RGB332 변환 | 구현 |
| 색상 읽기 및 쓰기 | 구현 |
| 기본 팔레트 ROM 데이터 | CPU 실행 경로에서 기록 |
| 선택형 팔레트 | 원본 동작 검증 필요 |
| 143바이트 애니메이션 복사 | 원본 동작 검증 필요 |
| 팔레트 상태 전이 | 원본 동작 검증 필요 |

현재 프로젝트에서는 CPU가 실제 ROM 명령어를 실행하므로 기본 팔레트 기록도 CPU 실행 경로에서 처리된다.

독립 게임 로직으로 전환할 때는 이 동작을 별도의 C++ 코드로 재현해야 한다.

## 12\. 독립 C++ 구현 방향

권장 구성:

text

```text
GraphicsSystem
 ├── GraphicsROM
 ├── TileDecoder
 ├── TileMapEntry
 └── VideoRenderer

Palette
 ├── PaletteRAM[256]
 ├── RGB332Converter
 ├── DefaultPaletteLoader
 ├── SelectablePaletteLoader
 └── PaletteAnimator
```

주요 인터페이스 예시:

cpp

```cpp
class Palette
{
public:
    void reset();

    void loadDefault(
        const uint8_t* data,
        size_t size
    );

    void loadSelected(
        const uint8_t* data,
        size_t size
    );

    void updateAnimation(
        const uint8_t* data,
        size_t size
    );

    uint32_t getColor(
        uint8_t index
    ) const;

private:
    uint8_t m_paletteRAM[256];
};
```

이 인터페이스는 구현 방향을 제시한 것이며, 실제 복사 조건과 상태 전이는 원본 ROM에 맞춰 구현해야 한다.

## 13\. 분석 결과

### 13.1 CONFIRMED

- CPU ROM과 Graphics ROM은 별도 64KB 영역이다.
- Graphics ROM은 2,048개의 8×8 타일로 구성된다.
- 타일은 Packed 4bpp 방식이다.
- 타일당 데이터는 32바이트다.
- 기존 TileDecoder의 니블 분리 방식은 일치한다.
- CPU ROM Bank 0의 `$6505`, `$6521`, `$6523` 실제 값 확인
- 타일 `$064–$073`의 Graphics ROM 오프셋 확인
- Video RAM 타일 엔트리의 Tile Code 및 Palette Group 구조 확인
- RGB332 변환식 확인
- 기본 팔레트 초기화 함수 `$9290` 확인
- 기본 팔레트 데이터 시작 주소 `$929C` 확인
- 기본 팔레트 256바이트 복사 확인
- 선택형 팔레트 함수 `$D8CA` 확인
- 애니메이션 팔레트 함수 `$C3CB` 확인
- 애니메이션 팔레트 143바이트 복사 확인

### 13.2 INFERRED

- 선택형 팔레트 인덱스와 실제 게임 모드의 대응
- 팔레트 애니메이션의 실제 화면 효과
- 각 팔레트 데이터와 게임 상태의 관계
- 애니메이션 단계별 화면 색상 변화

### 13.3 UNKNOWN

- `$929C–$939B` 실제 256바이트의 전체 색상표
- `$D8E7` 선택형 팔레트 포인터 테이블의 전체 내용
- `$07`을 기록하는 모든 코드 경로
- `$CF9E` 애니메이션 포인터 테이블의 전체 유효 항목
- 모든 애니메이션 단계의 실제 데이터
- 7종 Tetromino의 각 셀과 실제 그래픽 패턴의 완전한 대응
- 원본 화면과 C++ 렌더링 결과의 픽셀 단위 일치 여부

## 14\. 다음 분석 작업

1. CPU ROM `$929C–$939B`에서 기본 팔레트 256바이트 추출
2. `$D8E7` 선택형 팔레트 포인터 테이블 전체 복원
3. `$07` 기록 경로 추적
4. `$CF9E` 애니메이션 포인터 테이블 전체 복원
5. 각 팔레트 데이터의 RGB332 값 분석
6. Graphics ROM 타일 `$064–$073`의 실제 픽셀 이미지 추출
7. 팔레트 그룹 8\~15의 실제 색상 시각화
8. 7종 Tetromino의 실제 화면 그래픽 대응표 작성
9. MYAPP\_02의 렌더링 결과와 원본 게임 화면 비교

## 15\. 결론

Atari Tetris 1988의 그래픽 시스템은 CPU ROM, Graphics ROM, Video RAM 및 Palette RAM이 서로 연결된 구조다.

CPU ROM은 게임판 셀 데이터를 타일 코드와 팔레트 그룹으로 변환한다.

Graphics ROM은 실제 8×8 픽셀 패턴을 제공한다.

Video RAM은 타일 번호와 팔레트 그룹을 보유하고, Palette RAM은 최종 RGB332 색상 데이터를 제공한다.

또한 원본 게임에는 기본 팔레트 초기화, 선택형 팔레트 및 게임 진행 중 팔레트 애니메이션이라는 별도 처리 경로가 존재한다.

따라서 원본과 동일한 화면을 재현하려면 단순한 Graphics ROM 디코딩뿐 아니라 CPU ROM의 팔레트 초기화 및 변경 동작까지 독립 C++ 코드로 복원해야 한다.


