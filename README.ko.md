[English](README.md) | [Français](README.fr.md) | [Deutsch](README.de.md) | [Español](README.es.md) | [Русский](README.ru.md) | [日本語](README.ja.md) | **한국어** | [简体中文](README.zh.md)

# Cyclone

원형 AMOLED 디스플레이를 탑재한 Garmin 워치용 어두운 바다 테마의 워치 페이스입니다. 시간, 날짜, 바람, 날씨, 기압, 심박수, 배터리 잔량 및 알림을 표시합니다.

Cyclone은 낚시하는 사람, 선원, 보트를 즐기는 사람, 여행객 등 야외에서 많은 시간을 보내며 바람과 기압을 살피는 모든 사람을 위해 설계되었습니다. 시간 및 날씨와 같은 화면에서 심박수와 알림을 확인하려는 사람에게도 적합합니다.

**[인터랙티브 데모 열기](https://steael-tech.github.io/Cyclone/demo/)** · **[설치 방법으로 이동](#installation)**

| 기본 화면 | 상시 표시 화면 |
|---|---|
| <img src="docs/images/eng-main.png" width="320" alt="기본 화면"> | <img src="docs/images/eng-aod.png" width="320" alt="상시 표시 화면"> |

상시 표시 모드에서는 검은색 배경에 차분한 색상으로 큰 텍스트(기본값: CYCLONE), 초가 없는 시간, 날짜·심박수·기압을 한 줄로 표시합니다. AMOLED 디스플레이의 번인을 방지하기 위해 표시 요소가 조금씩 이동합니다.

*워치 페이스 이미지는 실제 워치 페이스와 같은 그래픽 및 글꼴을 사용하여 예시 데이터로 만든 미리보기입니다.*

<a id="installation"></a>
## 설치

컴퓨터와 데이터 전송이 가능한 Garmin USB 충전 케이블이 필요합니다. 사용 중인 워치에 맞는 설치용 파일 하나를 다운로드하세요. 압축을 풀 필요는 없습니다.

![Cyclone 설치 안내도](docs/images/install-ko.png)

*설치 안내도이며 컴퓨터 화면을 캡처한 이미지가 아닙니다.*

### 1. 워치 모델 확인

1. 휴대폰에서 **Garmin Connect** 앱을 엽니다.
2. 오른쪽 아래의 **더 보기**를 탭한 다음 **Garmin 장치**를 엽니다.
3. 사용 중인 워치를 선택하고 이름을 확인합니다.
4. 워치 상자나 구매 영수증에서 정확한 모델과 케이스 크기를 확인합니다. **Pro**라는 단어와 **42, 47 또는 51 mm** 크기를 확인하세요.
5. 그래도 모델을 알 수 없으면 워치의 **MENU**(왼쪽 가운데 버튼)를 길게 누르고 **시스템 → 정보**를 선택합니다. 여기에 표시된 정보를 통해 Garmin 지원팀에서 모델을 확인할 수 있습니다.

### 2. 워치에 맞는 파일 다운로드

사용 중인 모델 옆의 링크 하나를 클릭합니다.

| 사용 중인 워치 | 다운로드 |
|---|---|
| Garmin epix (Gen 2) 47 mm | [다운로드: Cyclone-epix2.prg](https://github.com/steael-tech/Cyclone/releases/latest/download/Cyclone-epix2.prg) |
| Garmin epix Pro (Gen 2) 42 mm | [다운로드: Cyclone-epix2pro42mm.prg](https://github.com/steael-tech/Cyclone/releases/latest/download/Cyclone-epix2pro42mm.prg) |
| Garmin epix Pro (Gen 2) 47 mm | [다운로드: Cyclone-epix2pro47mm.prg](https://github.com/steael-tech/Cyclone/releases/latest/download/Cyclone-epix2pro47mm.prg) |
| Garmin epix Pro (Gen 2) 51 mm | [다운로드: Cyclone-epix2pro51mm.prg](https://github.com/steael-tech/Cyclone/releases/latest/download/Cyclone-epix2pro51mm.prg) |

파일은 컴퓨터에 저장되며 일반적으로 **다운로드** 폴더에 있습니다. 파일 이름은 **.prg**로 끝납니다.

### 3. 워치에 파일 복사

Garmin 케이블의 한쪽 끝을 워치 뒷면의 접점에 연결하고 다른 쪽 끝을 컴퓨터의 USB 포트에 연결합니다. 워치 접점은 마른 상태여야 합니다.

#### Windows

1. **파일 탐색기**를 엽니다. 작업 표시줄의 폴더 아이콘을 클릭하거나 **Windows + E**를 누릅니다.
2. 왼쪽에서 **내 PC**를 선택합니다.
3. Garmin 워치 이름으로 표시된 장치를 엽니다.
4. **Internal Storage** 또는 **Primary**가 보이면 엽니다. 그런 다음 **GARMIN → APPS**를 엽니다.
5. **다운로드** 폴더에서 Cyclone 파일을 마우스 오른쪽 버튼으로 클릭하고 **복사**를 선택합니다.
6. **GARMIN/APPS**로 돌아가 빈 공간을 마우스 오른쪽 버튼으로 클릭하고 **붙여넣기**를 선택합니다.
7. 파일 이름의 끝부분이 보이지 않으면 Windows 11의 파일 탐색기에서 **보기 → 표시 → 파일 확장명**을 선택합니다. Windows 10에서는 **보기** 탭을 열고 **파일 확장명**을 활성화합니다.

#### Mac

1. **Finder**를 엽니다. 워치가 표시되면 워치를 열고 다운로드한 파일을 **GARMIN → APPS**로 끌어다 놓습니다.
2. 워치가 표시되지 않으면 Garmin의 권장에 따라 Windows 컴퓨터를 사용하세요. macOS는 이러한 워치로의 파일 전송을 제한적으로만 지원합니다.
3. 워치 페이스가 스토어에 출시된 후에는 휴대폰의 **Connect IQ Store** 앱을 통해 Cyclone을 설치할 수도 있습니다.

### 4. 워치 안전하게 분리

1. **Windows:** 화면 오른쪽 아래에서 숨겨진 아이콘을 표시하는 화살표를 클릭합니다. 하드웨어 안전하게 제거 아이콘을 마우스 오른쪽 버튼으로 클릭하고 **GARMIN 꺼내기** 또는 해당 장치 꺼내기를 선택합니다. 하드웨어를 안전하게 제거할 수 있다는 메시지가 나타날 때까지 기다립니다.
2. Garmin 워치에서는 꺼내기 옵션이 없을 수 있습니다. 이 경우 복사가 완전히 끝난 후에만 케이블을 분리하세요.
3. **Mac:** Finder에 워치가 표시되면 그 옆의 꺼내기 아이콘을 클릭합니다. 표시되지 않으면 복사가 끝난 후 케이블을 분리합니다.
4. 케이블을 분리하고 워치에 워치 페이스가 설치될 때까지 몇 초간 기다립니다.

### 5. 워치에서 Cyclone 선택

1. 워치에 현재 시간을 표시합니다.
2. 왼쪽 가운데 버튼인 **MENU**를 길게 누릅니다.
3. **워치 페이스**를 선택합니다.
4. **UP**과 **DOWN**으로 **Cyclone**을 찾습니다.
5. **START**(오른쪽 위 버튼)를 누릅니다.
6. **적용**을 선택합니다.

### 워치 페이스 업데이트

1. 위의 링크에서 같은 모델용 새 파일을 다운로드합니다.
2. 워치를 연결하고 **GARMIN/APPS**를 엽니다.
3. 새 파일을 이 폴더에 복사하고 컴퓨터에서 확인 메시지가 나타나면 **파일 바꾸기**를 선택합니다.
4. 브라우저가 **(1)**과 같은 문자를 붙여 새 파일을 저장한 경우, 워치에서 이전 Cyclone 파일만 삭제한 다음 새 파일을 복사합니다.
5. 워치를 안전하게 분리하고 **Cyclone**을 선택합니다.

이전에 이 워치 페이스를 예전 이름으로 설치했다면 기존 **EpixOcean.prg** 파일의 사본을 컴퓨터에 저장하고, 중복을 방지하기 위해 **GARMIN/APPS**에서 **EpixOcean.prg**를 삭제하세요.

### 워치 페이스 삭제

1. 워치에서 다른 워치 페이스를 선택합니다. **MENU**를 길게 누르고 **워치 페이스**를 열어 다른 워치 페이스를 선택합니다.
2. 워치를 컴퓨터에 연결하고 **GARMIN/APPS**를 엽니다.
3. 여기에 복사한 Cyclone 파일만 삭제합니다. 다른 파일은 삭제하지 마세요.
4. 워치를 안전하게 분리합니다.

### Cyclone이 표시되지 않는 경우

1. 파일이 **GARMIN** 바로 아래나 다른 폴더가 아닌 **GARMIN/APPS**에 있는지 확인합니다.
2. 사용 중인 모델에 맞는 파일을 다운로드했는지 확인합니다. 잘못된 파일이면 워치에서 삭제하고 올바른 파일을 복사합니다.
3. 파일 이름이 **.prg**로 끝나고 그 뒤에 **.zip**이나 **.txt**가 없는지 확인합니다. 직접 다운로드 링크에서 파일을 다시 다운로드하세요.
4. 워치에 Cyclone 파일이 하나만 있고 이 워치 페이스의 이전 버전이 없는지 확인합니다.
5. 컴퓨터가 워치를 인식하지 못하면 케이블을 다시 연결하거나 다른 USB 포트 또는 데이터 전송이 가능한 다른 Garmin 케이블을 사용해 보세요.
6. 그래도 인식되지 않으면 케이블을 분리합니다. 워치에서 **MENU**를 길게 누르고 **시스템**을 열어 **USB 모드**가 **MTP**로 설정되어 있는지 확인합니다. 그런 다음 워치를 다시 연결합니다.
7. 워치를 다시 시작합니다. **LIGHT**(왼쪽 위 버튼)를 길게 누르고 **전원 끄기**를 선택합니다. 그런 다음 **LIGHT**를 눌러 워치를 다시 켭니다.
8. 워치에 **IQ!** 아이콘이 표시되면 워치에서 Cyclone 파일을 삭제하고 해당 모델용 파일을 다시 설치합니다.
9. 문제가 해결되지 않으면 [GitHub](https://github.com/steael-tech/Cyclone/issues)를 통해 워치 모델과 함께 제작자에게 문의하세요.

Garmin 공식 안내: [epix (Gen 2) 설명서](https://www8.garmin.com/manuals/webhelp/GUID-E5C62F3F-DCE3-4197-8CA5-E419B2A55D12/EN-US/epix_(Gen_2)_Series_OM_EN-US.pdf) · [Windows에 연결](https://support.garmin.com/en-US/?faq=BAoGNOOLURAVh0AatVJiv5) · [안전하게 분리](https://support.garmin.com/en-US/?faq=oboLdLIfkY8cuY6jauRem7)

## 손목 착용 모습

<img src="docs/images/wrist-main.jpg" width="420" alt="손목에 착용한 기본 화면의 데모 이미지"> <img src="docs/images/wrist-aod.jpg" width="420" alt="손목에 착용한 상시 표시 화면의 데모 이미지">

*데모용 이미지이며 실제 장치를 촬영한 사진이 아닙니다.*

## 화면 안내

<img src="docs/images/guide-ko.png" width="1000" alt="번호가 표시된 기본 화면 및 상시 표시 화면 안내">

### 바람

바깥쪽 링의 삼각형 표시는 **바람이 불어오는 방향**을 나타냅니다. 이 링은 고정된 방위 눈금이며 실시간 나침반이 아닙니다. 삼각형 표시, 풍속 옆의 점, 풍속 값은 같은 색상으로 표시됩니다.

| 풍속 | 색상 |
|---|---|
| 3 m/s 미만(약 6.7 mph 미만) | 청록색 |
| 3 m/s 이상 9 m/s 미만(약 6.7–20.1 mph) | 노란색 |
| 9 m/s 이상 25 m/s 미만(약 20.1–55.9 mph) | 주황색 |
| 25 m/s 이상(약 55.9 mph 이상) | 밝은 빨간색 |

색상은 단위 변환 전의 풍속을 기준으로 결정됩니다. 9 m/s 이상에서는 풍향 표시에 흰색 테두리도 추가됩니다.

### 기압 및 배터리

- **기압:** 주황색은 상승, 빨간색은 하강, 청록색은 변화 없음을 나타냅니다. 그래프와 그 아래의 값은 사용 가능한 최대 6시간의 기록 동안의 변화를 보여 줍니다. 추세를 판단하기에 기록이 부족하면 표시가 회청색으로 나타납니다.
- **배터리:** 0–20%는 빨간색, 21–50%는 주황색, 51–100%는 주황색에서 청록색으로 이어지는 그라데이션입니다.
- 센서 또는 날씨 데이터를 사용할 수 없으면 `--` 로 표시됩니다.

### 알림

새 알림이 도착하면 하트와 심박수 대신 주황색 봉투와 알림 개수가 표시됩니다. 알림이 정상적으로 열리면 심박수가 다시 표시됩니다. 알림 개수가 늘어나면 봉투가 다시 나타납니다. 99개를 초과하면 `99+` 로 표시됩니다.

### 조작

워치를 깨워 기본 화면을 활성화합니다. 원하는 항목을 **길게 누르고** 해당 화면이 열릴 때까지 손가락을 움직이지 말고 기다린 후 손을 뗍니다. 짧게 탭하면 이 화면들이 열리지 않습니다. 누르고 있어야 하는 시간은 워치 시스템이 결정하며 아래의 모든 항목에 동일하게 적용됩니다.

| 영역 | 열리는 화면 |
|---|---|
| 왼쪽 아래 열 | 심박수, 봉투가 표시된 경우 알림 |
| 날씨 및 바람 | 날씨 |
| 기압 | 기압 |
| 배터리 | 배터리 |
| 날짜 | 캘린더 |

상시 표시 화면에서는 이 바로가기가 비활성화됩니다.

## 시간 위의 사용자 지정 텍스트

**원하는 텍스트를 입력할 수 있습니다.**

- **Garmin Connect:** **더 보기 → Garmin 장치**를 열고 워치를 선택한 다음 **활동 및 애플리케이션**을 엽니다. 워치 페이스 카테고리를 열고 **Cyclone**을 선택한 후 **설정**을 엽니다.
- **Garmin Express:** 워치를 컴퓨터에 연결하고 장치를 선택한 다음 **IQ Apps**를 엽니다. **Cyclone**을 마우스 오른쪽 버튼으로 클릭하고 **설정**을 선택합니다.
- **Connect IQ Store:** **장치 → 내 워치 페이스 → Cyclone → 설정**을 엽니다.

**사용자 지정 텍스트**에 텍스트를 입력하고 저장한 후 워치를 동기화합니다. 라틴 문자와 키릴 문자를 지원합니다. 긴 텍스트는 화면에 맞게 자동으로 줄어듭니다. 입력란을 비우면 **CYCLONE**이 다시 표시됩니다. **텍스트 숨기기**를 켜면 기본 화면과 상시 표시 화면 모두에서 텍스트가 숨겨지고, 끄면 다시 표시됩니다.

## 언어

워치 페이스는 요일과 방위를 포함하여 워치의 시스템 언어를 자동으로 따릅니다.

- English(기본 언어 및 대체 언어)
- Русский
- Deutsch
- Français
- Español
- Italiano
- Português
- 日本語
- 한국어
- 简体中文

워치가 다른 언어로 설정되어 있으면 워치 페이스가 영어로 표시됩니다.

<img src="docs/images/deu-main.png" width="180" alt="Deutsch"> <img src="docs/images/fre-main.png" width="180" alt="Français"> <img src="docs/images/spa-main.png" width="180" alt="Español"> <img src="docs/images/jpn-main.png" width="180" alt="日本語"> <img src="docs/images/kor-main.png" width="180" alt="한국어"> <img src="docs/images/zhs-main.png" width="180" alt="简体中文"> <img src="docs/images/rus-main.png" width="180" alt="Русский">

## 측정 단위

| 모드 | 기온 | 풍속 | 기압 | 날짜 |
|---|---|---|---|---|
| 미터법(km/h, hPa) | °C | km/h | hPa | DD.MM(JA/KO/ZH는 MM/DD) |
| 미터법(m/s, hPa) | °C | m/s | hPa | DD.MM(JA/KO/ZH는 MM/DD) |
| 미터법(m/s, mmHg) | °C | m/s | mmHg | DD.MM(JA/KO/ZH는 MM/DD) |
| 미국 | °F | mph | inHg | MM/DD |
| 영국 | °C | mph | hPa | DD.MM(JA/KO/ZH는 MM/DD) |

기본값은 **자동** 모드이며 워치의 기온 및 속도 설정을 따릅니다.

Garmin Connect IQ는 워치의 기압 단위와 날짜 형식 설정을 제공하지 않습니다. 거리나 속도가 야드파운드법이면 화씨일 때 미국 단위(°F, mph, inHg, MM/DD), 섭씨일 때 영국 단위(°C, mph, hPa)를 사용합니다. 미터법 설정에서는 시스템 언어에 따라 자동 선택됩니다: 한국어·일본어·중국어 간체는 °C, m/s, hPa(날짜 MM/DD), 러시아어는 °C, m/s, mmHg, 영어 및 기타 언어는 °C, km/h, hPa입니다.

원하는 단위를 고정하려면 Garmin Connect 또는 Connect IQ 앱에서 워치 페이스 설정을 열고 **측정 단위**를 선택하세요. 수동 설치 시 설정 지원 여부는 Garmin 앱에 따라 다릅니다.

기온은 도 기호와 함께, 기압은 단위 표시 없이, 풍속은 항상 단위와 함께 표시됩니다.

<img src="docs/images/eng-main.png" width="240" alt="미터법 단위"> <img src="docs/images/us-main.png" width="240" alt="미국 단위"> <img src="docs/images/uk-main.png" width="240" alt="영국 단위">

*왼쪽부터: 미터법(°C, km/h, hPa), 미국, 영국.*

## 지원되는 워치

레이아웃은 화면 크기에 맞게 조정됩니다. 이 워치 페이스는 다음 모델을 지원합니다. 다운로드 링크는 [설치](#installation) 섹션에 있습니다.

| 워치 | 화면 |
| --- | --- |
| Garmin epix (Gen 2) 47 mm | 416 × 416 |
| Garmin epix Pro (Gen 2) 42 mm | 390 × 390 |
| Garmin epix Pro (Gen 2) 47 mm | 416 × 416 |
| Garmin epix Pro (Gen 2) 51 mm | 454 × 454 |

| 390 × 390 | 416 × 416 | 454 × 454 |
|---|---|---|
| <img src="docs/images/epix2pro42mm-main.png" width="240" alt="390 × 390"> | <img src="docs/images/kor-main.png" width="240" alt="416 × 416"> | <img src="docs/images/epix2pro51mm-main.png" width="240" alt="454 × 454"> |

## 개발자용: 소스에서 빌드

[Connect IQ SDK](https://developer.garmin.com/connect-iq/sdk/)와 필요한 모델의 장치 프로필을 설치합니다. 자신만의 개발자 서명 키를 만들어 프로젝트 폴더에 `developer_key.der` 로 저장합니다. 이 키를 절대 공개하지 마세요.

- Windows: `powershell -ExecutionPolicy Bypass -File build.ps1 -Device epix2`
- Linux/macOS: `./build.sh epix2`

생성된 리소스가 저장소에 포함되어 있으므로 다시 생성하지 않고 빌드할 수 있습니다. 글꼴을 다시 생성하려면 Pillow와 fontTools를 설치하고, `assets/generation.json` 에 나열된 글꼴이 있는 폴더를 `CYCLONE_FONT_DIR` 로 지정한 다음 `python3 scripts/generate_assets.py` 를 실행합니다. 그런 다음 `python3 scripts/generate_demo.py` 를 실행하여 웹 데모를 업데이트합니다.

## 제작자

Roman — [steael-tech](https://github.com/steael-tech), 카자흐스탄.

나만의 워치 페이스를 원하시나요? 제작자는 원하는 디자인과 필요한 기능을 갖춘 **Garmin 워치 페이스 맞춤 제작**을 제공합니다. 문의: [GitHub의 steael-tech](https://github.com/steael-tech).

## 글꼴

비트맵 글꼴은 SIL Open Font License 1.1에 따라 배포되는 Barlow Condensed, Barlow Semi Condensed, Roboto Condensed, Montserrat 및 Noto Sans CJK를 기반으로 제작되었습니다.

[Barlow](third-party/Barlow-OFL.txt) · [Roboto Condensed](third-party/RobotoCondensed-OFL.txt) · [Liberation Sans](third-party/LiberationSans-OFL.txt) · [Montserrat](third-party/Montserrat-OFL.txt) · [Noto Sans CJK](third-party/NotoSansCJK-OFL.txt)
