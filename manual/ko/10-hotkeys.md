# 단축키

이 페이지는 Omarchy가 설정하는 모든 단축키의 참조 문서다. 외울 필요는 없다: `Super + K`를 누르면 주요 단축키가 모두 화면에 표시된다(`Super + Alt + K`는 Tmux용, `Super + Ctrl + K`는 Herdr용이다). 처음 시작한다면 먼저 [창 및 작업공간](08-navigation.md)을 읽어라.

Super는 PC 키보드의 Windows 키이고 Mac 키보드의 Command 키다.

## 단축키 배치 방식

모든 단축키는 수정자 키로 정해지는 평면 위에 있고, 각 평면은 하나의 역할을 맡는다. 그래서 단축키가 서로 뒤섞이지 않고, 보통 어떤 단축키가 어디에 있는지도 짐작할 수 있다.

| 평면 | 그곳에 있는 것 | 예시 |
| --- | --- | --- |
| `Super + key` | 시스템: 창, 작업공간, 레이아웃, 핵심 메뉴 | `Super + Space` Omarchy 메뉴, `Super + W` 창 닫기, `Super + F` 전체 화면 |
| `Super + Shift + key` | 앱 | `Super + Shift + B` 브라우저, `Super + Shift + E` 이메일, `Super + Shift + N` 편집기 |
| `Super + Ctrl + key` | 패널 및 시스템 메뉴 | `Super + Ctrl + A` 오디오, `Super + Ctrl + N` 네트워크, `Super + Ctrl + C` 캡처 메뉴 |
| `Super + Ctrl + Alt + key` | 빠른 동작 및 알림 | `Super + Ctrl + Alt + T` 시간 표시, `Super + Ctrl + Alt + B` 배터리, `Super + Ctrl + Alt + C` 스크린샷 |

단축키에 `Alt`를 더하면 같은 것의 변형이 되지, 관련 없는 다른 것이 되지는 않는다:

- `Super + Shift + B`는 브라우저를 연다; `Super + Shift + Alt + B`는 비공개 창을 연다
- `Super + Shift + E`는 이메일을 연다; `Super + Shift + Alt + E`는 새 이메일을 시작한다
- `Super + F`는 전체 화면으로 전환한다; `Super + Alt + F`는 전체 너비로 전환한다
- `Super + Ctrl + C`는 캡처 메뉴를 연다; `Super + Ctrl + Alt + C`는 메뉴를 건너뛰고 스크린샷을 찍는다

단축키를 추가할 때:

1. 무엇을 하는지에 따라 평면을 고른 뒤 키를 골라라.
2. 자리를 만들기 위해 기존 단축키를 옮기지 마라. 올바른 평면에서 비어 있는 키를 찾아라.
3. `Alt`는 `Alt` 없는 단축키의 변형에만 사용해라.

몇몇 단축키는 편리하기 때문에 이 규칙을 어긴다. 화살표나 `Tab`과 함께 쓰는 `Shift`는 앱을 여는 대신 이동하거나 방향을 바꾸고, `Print`, 미디어 키, `Alt + Tab`, `Ctrl + Alt + Del`은 다른 곳에서와 같은 방식으로 작동한다. 이들은 예외이지 따라 할 패턴이 아니다.

기본값이 마음에 들지 않으면(예를 들어 Windows처럼 스크린샷에 `Super + Shift + S`를 쓰고 싶다면), Omarchy 메뉴의 _Setup > Keyboard > Keybindings_에서 다시 바인딩해라.

## 탐색

이 항목들을 차근차근 살펴보려면 [창 및 작업공간](08-navigation.md)을 참고해라.

### 메뉴 및 도움말

| 단축키 | 기능 |
| --- | --- |
| `Super + Space` | Omarchy 메뉴(앱 및 그 외 모든 것) |
| `Super + Alt + Space` | 앱 그리드 |
| `Super + D` | Omi와 대화 시작 또는 중지("stop"이라고 말해 종료) |
| `Super + Escape` | 시스템 메뉴(절전, 재시작 등) |
| `Super + Ctrl + L` | 컴퓨터 잠금 |
| `Super + K` | 모든 단축키 표시 |
| `Super + Alt + K` | tmux 단축키 표시 |
| `Super + Ctrl + K` | herdr 단축키 표시 |
| `Super + I` | 입력 언어 전환(레이아웃이나 입력 방식이 두 개 이상일 때) |
| `Super + Shift + I` | 입력 언어 역방향 전환 |

### 창 및 포커스

| 단축키 | 기능 |
| --- | --- |
| `Super + W` or `Super + Q` | 창 닫기 |
| `Ctrl + Alt + Del` | 모든 창 닫기 |
| `Super + M` | 창을 독으로 최소화 |
| `Super + T` | 창을 타일링/플로팅 간 전환 |
| `Super + J` | 창 위치 전환(가로/세로) |
| `Super + O` | 창을 sticky'n'floating으로 꺼내기 토글 |
| `Super + F` | 전체 화면으로 전환 |
| `Super + Alt + F` | 전체 너비로 전환 |
| `Super + Ctrl + F` | 창 내부 전체 화면으로 전환 |
| `Super + Arrow` | 화살표 방향의 창으로 포커스 이동, 화면 가장자리에서는 그쪽 모니터로 넘어감 |
| `Super + Shift + Arrow` | 화살표 방향의 다른 창과 교체, 그쪽 모니터에 있는 창 포함 |
| `Super + Left Mouse` | 창 드래그 |
| `Super + Right Mouse` | 창 크기 조절 |
| `Alt + Tab` | 활성 작업공간의 창을 앞으로 순환 |
| `Alt + Shift + Tab` | 활성 작업공간의 창을 뒤로 순환 |

### 레이아웃

| 단축키 | 기능 |
| --- | --- |
| `Super + L` | dwindle, floating, scrolling 레이아웃 순환 |
| `Super + Alt + L` | 레이아웃 역방향 순환 |

### 작업공간

| 단축키 | 기능 |
| --- | --- |
| `Super + 1…9/0` | 포커스된 모니터의 특정 작업공간으로 이동(0은 10) |
| `Super + Tab` | 포커스된 모니터의 다음 작업공간으로 이동 |
| `Super + Shift + Tab` | 포커스된 모니터의 이전 작업공간으로 이동 |
| `Super + Ctrl + Tab` | 포커스된 모니터의 이전에 있던 작업공간으로 이동 |
| `Super + Shift + 1…9/0` | 창을 포커스된 모니터의 작업공간으로 이동 |
| `Super + Shift + Alt + 1…9/0` | 창을 포커스된 모니터의 작업공간으로 이동하되 따라가지 않음 |
| `Super + Scroll Wheel` | 포커스된 모니터에서 작업공간 스크롤 |
| `Super + S` | 전체 스크래치패드 토글 |
| `Super + Alt + S` | 창을 전체 스크래치패드로 이동 |
| `Super + U` | 에이전트 작업공간 표시 또는 숨기기, 에이전트가 방해되지 않는 곳에서 작업하는 곳 |
| `Super + the key above Tab` (grave on US layouts) | Quake 콘솔 토글 |
| `Super + Shift + the key above Tab` (grave on US layouts) | 창을 Quake 콘솔로 이동 |

터치패드에서는 세 손가락과 네 손가락 스와이프로 작업공간을 전환하고, 창을 이동하고, 메뉴와 Quake 콘솔을 열 수 있다; 제스처는 [키보드, 마우스 및 트랙패드](35-keyboard-mouse-trackpad.md)를 참고해라.

### 모니터 및 확대/축소

| 단축키 | 기능 |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | 창을 그 방향의 모니터로 이동 |
| `Super + Shift + Alt + Arrows` | 작업공간을 그 방향의 모니터로 이동 |
| `Ctrl + Alt + Tab`| 모니터 간 포커스를 앞으로 순환 |
| `Ctrl + Alt + Shift + Tab`| 모니터 간 포커스를 뒤로 순환 |
| `Super + /` | 모니터 배율 옵션을 앞으로 단계 이동 |
| `Super + Alt + /` | 모니터 배율 옵션을 뒤로 단계 이동 |
| `Super + Ctrl + Z` | 화면 확대(반복하면 더 확대) |
| `Super + Ctrl + Alt + Z` | 화면 완전히 축소 |

### 창 크기 조절

| 단축키 | 기능 |
| --- | --- |
| `Super + Minus` | 창을 왼쪽으로 확장 |
| `Super + Equal` | 창을 왼쪽으로 축소 |
| `Super + Shift + Minus` | 창을 위로 축소 |
| `Super + Shift + Equal` | 창을 아래로 확장 |
| `Super + Alt + Minus/Equal` | 더 작은 단계로 같은 크기 조절 |
| `Super + Ctrl + Minus/Equal` | 더 큰 단계로 같은 크기 조절 |
| `Super + Alt + Home` | 창 너비 저장 |
| `Super + Home` | 저장된 창 너비 복원 |

크기 조절은 0 오른쪽의 두 키를 사용한다, 키보드에 무엇이 인쇄되어 있든 상관없다: 미국 키보드에서는 `-`와 `=`, 덴마크와 스웨덴에서는 `+`와 `´`, 노르웨이에서는 `+`와 `\`, 독일에서는 `ß`와 `´`, 스페인에서는 `'`와 `¡`, 일본(JIS)에서는 `-`와 `^`이다. `Super + K`는 키보드에 인쇄된 대로 표시한다. JIS에서는 `Super + ^`가 `Super + Equal`이고, `Super + Shift + -`(`=`를 입력함)는 `Super + Shift + Minus`이다. 모니터 배율과 비밀번호 관리자는 `/`를 사용한다; 대부분의 유럽 레이아웃처럼 Shift와 함께만 `/`를 입력할 수 있는 레이아웃에서는 대신 오른쪽 Shift 왼쪽의 키를 사용한다(덴마크와 독일에서는 `-`).

### 창 그룹

| 단축키 | 기능 |
| --- | --- |
| `Super + G` | 창 그룹화 토글 |
| `Super + Alt + G` | 창을 그룹에서 빼내기 |
| `Super + Alt + Tab` | 그룹 내 창 순환 |
| `Super + Alt + Shift + Tab` | 그룹 내 창 역방향 순환 |
| `Super + Alt + Scroll Wheel` | 그룹 내 창 순환 |
| `Super + Alt + 1/2/3/4/5` | 그룹 내 특정 창으로 이동 |
| `Super + Alt + Arrow` | 화살표 방향으로 창을 그룹 안으로 이동, 그쪽 모니터에 있는 창 포함 |
| `Super + Ctrl + Left/Right` | 타일링 그룹 내 창 간 이동 |

## 시스템 제어

| 단축키                  | 기능              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | 오디오 패널    |
| `Super + Ctrl + B`           | Bluetooth 패널    |
| `Super + Ctrl + N`           | Wi-Fi/네트워크 패널    |
| `Super + Ctrl + D`           | 디스플레이 패널    |
| `Super + Ctrl + P`           | 전원 패널    |
| `Super + Ctrl + X`           | 에이전트 패널    |
| `Super + Ctrl + Alt + D`           | 캘린더 패널    |
| `Super + Ctrl + Alt + E`           | 세계 시계 패널    |
| `Super + Ctrl + 1-9`           | 위치별 바 패널 토글    |
| `Super + Ctrl + S` | 공유 메뉴(LocalSend를 통해) |
| `Super + Ctrl + C` | 캡처 메뉴(스크린샷, 녹화, 색상 선택기) |
| `Super + Ctrl + O` | 토글 메뉴 |
| `Super + Ctrl + H` | 하드웨어 메뉴 |
| `Super + Ctrl + E` | 이모지 선택기 |
| `Super + Ctrl + .` | 미디어 트랜스코딩 |
| `Super + Shift + Ctrl + A` | 기본 에이전트 시작 |
| `Power` key | 시스템 메뉴 |
| `Copilot` key | Omi와 대화 시작 또는 중지 |

## 조정

| 단축키                  | 기능              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | 화면 밝기 최대 |
| `Shift + Brightness Down` | 화면 밝기 최소 |
| `Alt + Brightness Up/Down` | 정확한 1% 밝기 변경 |
| `Alt + Volume Up/Down` | 정확한 1% 음량 변경 |
| `Keyboard Brightness Up/Down` | 키보드 백라이트 밝게/어둡게 |
| `Keyboard Backlight` | 키보드 백라이트 단계 순환 |
| `Ctrl + Brightness Up/Down` | 자체 키가 없는 키보드에서 키보드 백라이트 밝게/어둡게 |
| `Mic Mute` | 마이크 음소거 |
| `Shift + Mute` | 오디오 출력 전환 |
| `Touchpad Toggle` | 터치패드 켜기 또는 끄기 |
| `Display` key | 작업공간 레이아웃 순환 |
| `Alt + Play` | 다음 트랙 |
| `Alt + Shift + Play` | 이전 트랙 |

## 앱 실행

| 단축키                  | 기능              |
| ----------------------- | --------------------- |
| `Super + Return`           | 터미널    |
| `Super + Alt + Return` | Tmux 터미널 |
| `Super + Ctrl + Return` | Herdr(에이전트 관리자) |
| `Super + Shift + Return` or `Super + Shift + B`  | 브라우저    |
| `Super + Shift + Alt + B`           | 브라우저(비공개/시크릿)    |
| `Super + Shift + F`           | 파일 관리자    |
| `Super + Shift + Alt + F`           | 터미널의 cwd에서 파일 관리자    |
| `Super + Shift + M`           | 음악(Spotify)    |
| `Super + Shift + Alt + M`           | 음악(cliamp)    |
| `Super + Shift + /`           | 비밀번호 관리자(1password)    |
| `Super + Shift + Q` or `Calculator` key  | 계산기(Omacalc)    |
| `Super + Shift + D`           | Docker(lazydocker, 설치 후)    |
| `Super + Shift + T`           | 활동(btop)    |
| `Super + Shift + N`           | 편집기(Plain, 또는 선택한 기본값)  |
| `Super + Shift + C`           | 캘린더([HEY](https://hey.com/))  |
| `Super + Shift + E`           | 이메일([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | 새 이메일([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI(ChatGPT)  |
| `Super + Shift + Alt + A`           | AI(Grok)  |
| `Super + Shift + G`           | 메신저(Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | 메신저(WhatsApp)  |
| `Super + Shift + Ctrl + G`           | 메신저(Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | 글쓰기(Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X(새 게시물) |
| `Super + Shift + Y`           | YouTube |

단축키는 _Setup > Keyboard > Keybindings_에서 변경하거나 추가해라.

중국판에서는 중국 본토에서 작동하지 않는 서비스의 단축키가 현지 대체 서비스로 연결된다: `Super + Shift + A`는 DeepSeek를 열고, `Super + Shift + Alt + A`는 Qwen, `Super + Shift + Y`는 Bilibili, `Super + Shift + S`는 Amap, `Super + Shift + X`는 Weibo를 연다. Spotify, Signal, HEY, WhatsApp, Google Messages, Google Photos 단축키는 거기에서는 바인딩되지 않은 상태로 둔다.

## 범용 클립보드

| 단축키                  | 기능              |
| ----------------------- | --------------------- |
| `Super + A`           | `Ctrl + A`를 지원하는 앱에서 모두 선택    |
| `Super + C`           | 복사    |
| `Super + X`           | 잘라내기(터미널에서는 제외)    |
| `Super + V`           | 붙여넣기    |
| `Super + Ctrl + V`           | 클립보드 관리자    |

이들은 터미널을 포함해 어디에서나 작동한다. [클립보드](11-unified-clipboard-history.md)를 참고해라.

## 캡처

| 단축키              | 기능                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | 스크린샷                      |
| `Super + Ctrl + Alt + C`            | 스크린샷(같은 촬영, Print Screen 키가 없는 키보드용) |
| `Super + Ctrl + C` | 캡처 메뉴 |
| `Alt + Print Screen`            | 화면 녹화                     |
| `Super + Shift + Ctrl + Alt + C` | 오디오 없이 화면 녹화, 메뉴 건너뛰기(다시 누르면 중지) |
| `Super + Print Screen` | 색상 선택기 |
| `Super + Ctrl + Print Screen` | 텍스트를 추출해 클립보드로 |
| `Super + Alt + [` | 녹화 중 웹캠 오버레이 작게 만들기 |
| `Super + Alt + ]` | 녹화 중 웹캠 오버레이 크게 만들기 |
| `Alt + Shift + L` | 웹앱이나 브라우저에서 현재 URL 복사 |
| `Alt + Shift + D` | 현재 페이지의 비디오를 `~/Videos`로 다운로드 |
| `Alt + Space` | 받아쓰기 시작/중지(_Setup > Dictation > Engine_ 필요) |
| `Right Alt` | 길게 눌러 받아쓰기(_Setup > Dictation > Engine_ 필요) |

화면 녹화에서는 단축키가 먼저 원하는 오디오를 묻고, 그다음 녹화를 시작한다. 다시 누르면 중지한다. 자세한 내용은 [스크린샷 및 녹화](14-screenshots-recording.md)를 참고해라.

모든 캡처 옵션은 Omarchy 메뉴(`Super + Space`)의 _Trigger > Capture_에서도 접근할 수 있다.

## 알림

| 단축키                  | 기능              |
| ----------------------- | --------------------- |
| `Super + ,` | 최신 알림에 대해 동작: 열거나 유일한 버튼 누르기, 선택지 중에서 고르기, 또는 아무것도 없을 때 닫기  |
| `Super + Shift + ,` | 모든 알림 닫기 |
| `Super + Ctrl + ,` | 키보드로 알림 제어  |
| `Super + Alt + ,` | 최신 알림 닫기  |
| `Super + Shift + Alt + ,` | 알림 기록 열기  |
| `Super + Ctrl + Alt + ,` | 알림 무음 토글  |

## 스타일

| 단축키                  | 기능              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | 새 테마 선택(또한 `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | 테마 배경 선택(또한 `Super + Ctrl + Space`) |
| `Super + Backspace` | 창의 투명도 토글 |
| `Super + Ctrl + Backspace` | 단일 창 정사각형 비율 토글 |

Omarchy 메뉴의 _Appearance > Background > Install_로 자신의 배경 이미지를 추가해라.

모든 스타일 옵션은 Omarchy 메뉴(`Super + Space`)의 _Appearance_에서도 접근할 수 있다.

## 토글

| 단축키                  | 기능              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | 유휴 시 잠금 토글 |
| `Super + Ctrl + Delete` | 노트북 디스플레이 켜기/끄기 토글 |
| `Super + Ctrl + Alt + Delete` | 노트북 디스플레이 미러링 토글 |
| `Super + Shift + Space` | 상단 바 토글  |
| `Shift + Play` | 다음 미디어 소스로 전환 |
| `Super + Shift + Backspace` | 창 간격 토글 |
| `Super + Ctrl + Alt + F` | 전체 화면 데스크톱 토글(상단 바 + 창 간격) |

## 리마인더

| 단축키                  | 기능              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | 리마인더 설정  |
| `Super + Ctrl + Alt + R` | 모든 리마인더 보기  |
| `Super + Ctrl + Shift + R` | 모든 리마인더 지우기  |

## 공지

| 단축키                  | 기능              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | 시간을 알림으로 표시  |
| `Super + Ctrl + Alt + B` | 배터리를 알림으로 표시  |
| `Super + Ctrl + Alt + W` | 날씨를 알림으로 토글  |

## Tmux

대부분의 Tmux 단축키는 접두사 키로 시작한다: 누르고, 놓고, 그다음 다음 키를 누른다. 접두사는 `Ctrl + Space`이다(`Ctrl + B`도 작동한다). 이 단축키는 `~/.config/tmux/tmux.conf`에서 변경할 수 있다. Tmux가 무엇인지는 [터미널](25-terminal.md#tmux)을 참고해라.

### 페인

| 단축키                  | 기능              |
| ----------------------- | --------------------- |
| `Prefix + v` | 옆으로 페인 분할(세로) |
| `Prefix + h` | 아래로 페인 분할(가로) |
| `Prefix + x` | 페인 종료 |
| `Prefix + z` | 페인 확대/축소 토글(전체 화면) |
| `Alt + Return` | 아래로 페인 분할(접두사 없음) |
| `Alt + Shift + Return` | 옆으로 페인 분할(접두사 없음) |
| `Alt + Escape` | 페인 종료(접두사 없음) |
| `Ctrl + Alt + Arrows` | 페인 간 이동 |
| `Ctrl + Alt + Shift + Arrows` | 페인 크기 조절 |

### 창

| 단축키                  | 기능              |
| ----------------------- | --------------------- |
| `Prefix + c` | 새 창 |
| `Prefix + k` | 창 종료 |
| `Prefix + r` | 창 이름 변경 |
| `Alt + 1-9` | 특정 창으로 이동 |
| `Alt + Arrow Left/Right` | 창 간 이동 |
| `Alt + Shift + Arrow Left/Right` | 창을 왼쪽/오른쪽으로 이동 |

### 세션

| 단축키                  | 기능              |
| ----------------------- | --------------------- |
| `Prefix + C` | 새 세션 |
| `Prefix + K` | 세션 종료 |
| `Prefix + R` | 세션 이름 변경 |
| `Prefix + N` | 다음 세션 |
| `Prefix + P` | 이전 세션 |
| `Alt + Arrow Up/Down` | 세션 간 이동 |
| `Prefix + s` | 세션 목록 |
| `Prefix + d` | 세션에서 분리 |

### 복사 모드(vi 스타일)

| 단축키                  | 기능              |
| ----------------------- | --------------------- |
| `Prefix + [` | 복사 모드 진입 |
| `v` | 선택 시작(복사 모드에서) |
| `y` | 선택 복사(복사 모드에서) |

### 일반

| 단축키                  | 기능              |
| ----------------------- | --------------------- |
| `Prefix + q` | 설정 다시 불러오기 |
| `Prefix + ?` | Tmux 단축키 표시 |
| `Prefix + :` | 명령 프롬프트 |

### Tmux 레이아웃 함수

이 함수들은 Tmux 세션 안에서 실행해야 한다. 각 함수가 어떻게 보이는지는 [Tmux 레이아웃 함수](25-terminal.md#tmux-layout-functions)를 참고해라.

| 명령 | 기능 |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | 편집기, AI, 터미널로 개발 레이아웃 만들기 |
| `tdlm <ai> [<second_ai>]` | 하위 디렉터리별로 개발 레이아웃 만들기 |
| `tds` | 편집기, diff 감시자, 터미널, opencode로 개발 스퀘어 만들기 |
| `tsl <count> <command>` | 다중 페인 스웜 레이아웃 만들기 |

## Ghostty 터미널

Ghostty는 Omarchy 메뉴의 _Install > Terminal_을 사용해 설치할 수 있는 [터미널](25-terminal.md) 중 하나다.

| 단축키                  | 기능              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | 아래로 새 분할 |
| `Ctrl + Shift + O` | 옆으로 새 분할 |
| `Ctrl + Alt + Arrows` | 분할 간 이동 |
| `Super + Ctrl + Shift + Arrows` | 분할을 10줄만큼 크기 조절 |
| `Super + Ctrl + Shift + Alt + Arrows` | 분할을 100줄만큼 크기 조절 |
| `Ctrl + Shift + T` | 새 탭  |
| `Ctrl + Shift + Arrows` | 탭 간 이동 |
| `Alt + Numbers` | 특정 탭으로 이동 |
| `Shift + Pg Up/Down` | 기록 스크롤 |
| `Ctrl + Left mouse` | 브라우저에서 링크 열기 |

## 파일 관리자

| 단축키              | 기능                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | 경로로 이동                     |
| `Space`               | 파일 미리보기(화살표로 탐색) |
| `Alt + Up`       | 상위 폴더로 이동        |

## Neovim (w/ lazyvim)

### 탐색

| 단축키                   | 기능                        |
| ------------------------ | ------------------------------- |
| `Space`                    | 명령 옵션 표시            |
| `Space Space`              | 퍼지 검색으로 파일 열기      |
| `Space E`                  | 사이드바 토글                  |
| `Space G G`                | git 컨트롤 표시               |
| `Space S G`                | 파일 내용 검색             |
| `Ctrl + W W`               | 사이드바와 편집기 간 이동 |
| `Ctrl + Left/right arrow`  | 사이드바 크기 변경          |
| `Shift + H`                      | 왼쪽 파일 탭으로 이동             |
| `Shift + L`                      | 오른쪽 파일 탭으로 이동            |
| `Space B D`                | 파일 탭 닫기                  |

### 사이드바에 있을 때

| 단축키                   | 기능                        |
| ------------------------ | ------------------------------- |
| `A`                        | 상위 디렉터리에 새 파일 추가      |
| `Shift + A`                | 상위 디렉터리에 새 하위 디렉터리 추가    |
| `D`                        | 강조 표시된 파일/디렉터리 삭제     |
| `M`                        | 강조 표시된 파일/디렉터리 이동       |
| `R`                        | 강조 표시된 파일/디렉터리 이름 변경     |
| `?`                        | 모든 명령에 대한 도움말 표시      |

[LazyVim이 설정한 모든 Neovim 단축키 보기](https://www.lazyvim.org/keymaps).

## 빠른 이모지

`Super + Ctrl + E`를 사용해 현재 있는 앱에 선택 항목을 바로 입력하는 완전한 이모지 선택기를 표시할 수도 있고, 이 빠른 접근 옵션을 사용할 수도 있다. `Shift + CapsLock`를 누르고 놓고, 이어지는 두 키를 입력해라.

| 단축키       | EM | 단서       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | 미소      |
| `Shift + CapsLock M C` | 😂 | 울음        |
| `Shift + CapsLock M L` | 😍 | 사랑       |
| `Shift + CapsLock M V` | ✌️ | 승리    |
| `Shift + CapsLock M H` | ❤️ | 하트      |
| `Shift + CapsLock M Y` | 👍 | 긍정        |
| `Shift + CapsLock M N` | 👎 | 부정         |
| `Shift + CapsLock M F` | 🖕 | 욕       |
| `Shift + CapsLock M W` | 🤞 | 소원       |
| `Shift + CapsLock M R` | 🤘 | 록       |
| `Shift + CapsLock M K` | 😘 | 키스       |
| `Shift + CapsLock M E` | 🙄 | 눈 굴리기    |
| `Shift + CapsLock M I` | 😉 | 윙크       |
| `Shift + CapsLock M P` | 🙏 | 기도 |
| `Shift + CapsLock M D` | 🤤 | 침 흘리기      |
| `Shift + CapsLock M M` | 💰 | 돈      |
| `Shift + CapsLock M X` | 🎉 | 축하 |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | 건배      |
| `Shift + CapsLock M O` |👌 | 오케이 |
| `Shift + CapsLock M G` |👋 | 인사 |
| `Shift + CapsLock M A` |💪 | 팔 |
| `Shift + CapsLock M B` |🤯 | 폭발 |

## 빠른 완성

| 단축키       | 완성       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | 내 이름(설정 시 입력한 대로)  |
| `Shift + CapsLock Space E` | 내 이메일(설정 시 입력한 대로)  |

`~/.XCompose`를 편집해 자신의 것을 더 추가할 수 있고, 그다음 터미널에서 `omarchy restart xcompose`를 실행해 변경 사항을 반영하게 해라.
