# FAQ

첫 몇 주 동안 사람들이 묻는 질문에 대한 짧은 답변과, 전체 이야기가 담긴 챕터로 연결되는 링크입니다. 알 수 없는 것이 아니라 고장 난 것이라면 [문제 해결](50-troubleshooting.md)을 참조하세요.

## 첫째 날

### 메뉴를 열거나 앱을 시작하려면 어떻게 하나요?

`Super + Space`를 누르세요. Omarchy 메뉴가 열리는데, 앱 런처도 겸합니다. 앱 이름을 입력하기 시작하고 `Enter`를 누르세요. `Super + Alt + Space`를 누르면 모든 앱이 격자로 표시됩니다. [창과 워크스페이스](08-navigation.md)를 참조하세요.

### 창을 닫으려면 어떻게 하나요?

`Super + W`를 누르세요. 이동, 크기 조정 및 나머지는 [창과 워크스페이스](08-navigation.md)를 참조하세요.

### 모든 단축키를 보려면 어떻게 하나요?

`Super + K`를 누르면 주요 단축키가 모두 화면에 표시됩니다. 전체 참조는 [단축키](10-hotkeys.md)를 참조하세요.

### 앱을 설치하려면 어떻게 하나요?

Omarchy 메뉴에서 _Install > Package_를 선택하고 이름을 입력하세요. 거기에 없으면 _Install > AUR_을 시도해 보세요. [소프트웨어 설치 및 제거](17-other-packages.md)를 참조하세요.

### 온갖 추가 소프트웨어를 모두 없애려면 어떻게 하나요?

Obsidian이나 LibreOffice 같은 프로그램이나 기타 사전 설치된 것들을 원하지 않는다면 아주 쉽게 제거할 수 있습니다.

- **한 번에 패키지 하나씩:** _Remove > Package_를 실행하면 설치된 모든 패키지가 표시됩니다. 제거하고 싶은 것을 `Tab`으로 선택한 다음, 선택한 모든 것을 `Return`으로 제거하세요.
- **웹 앱:** _Remove > Web App_을 사용해 원하지 않는 사전 설치 웹 앱을 제거하세요.
- **한 번에 전부:** _Remove > Preinstalls_를 실행하면 사전 설치된 추가 항목(웹 앱, TUI 및 선택적 애플리케이션)을 한 번에 모두 쓸어낼 수 있습니다. 그들을 실행하던 단축키도 함께 사라지므로, _Setup > Keyboard > Keybindings_에서 자신의 것으로 채울 깨끗한 바인딩 상태가 남습니다.

### 잘못된 업데이트를 되돌리려면 어떻게 하나요?

업데이트 전에 Omarchy가 찍어 둔 스냅샷으로 다시 부팅하세요. [시스템 스냅샷](48-system-snapshots.md)을 참조하세요.

### 비밀번호를 변경하려면 어떻게 하나요?

Omarchy 메뉴의 _Update > Password_에서 로그인 비밀번호와 디스크 비밀번호를 함께 변경합니다. [보안](49-security.md#changing-your-passwords)을 참조하세요.

### Windows와 함께 Omarchy를 실행하려면 어떻게 하나요?

[Windows와 듀얼 부팅](04-dual-boot-install.md)을 참조하세요. 대신 Omarchy 안에서 Windows를 실행하려면 [Windows VM](24-windows-vm.md)을 참조하세요.

## 키보드, 시계 및 지역

### 키보드 레이아웃 간에 전환하려면 어떻게 하나요?

Omarchy 메뉴의 _Setup > Keyboard > Keyboard Inputs_에서 원하는 레이아웃을 선택한 다음, `Super + I`를 눌러 순환하고 `Super + Shift + I`를 눌러 거꾸로 이동하세요. 레이아웃이 두 개 이상이면 상단 바에 현재 레이아웃이 표시되며, 클릭해서 전환할 수도 있습니다. [Keyboard, Mouse, Trackpad](35-keyboard-mouse-trackpad.md)를 참조하세요.

### 시계 형식을 12시간으로 바꾸려면 어떻게 하나요?

상단 바의 시계를 마우스 오른쪽 버튼으로 클릭하면 12시간 형식을 포함한 일반적인 형식들을 순환할 수 있습니다. 형식을 직접 설정할 수도 있습니다.

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

이렇게 하면 일요일 10:55 AM으로 표시됩니다.

### 시간대를 변경하려면 어떻게 하나요?

Omarchy 메뉴에서 _Setup > Region > Timezone_을 실행하고 목록에서 선택하세요. 시간대는 맞는데 시계 자체가 틀어졌다면, _Update > Time_이 시간 동기화를 다시 시작해 줍니다.

## 네트워크와 디스크

### DNS를 변경하거나, Wi-Fi를 공유하거나, 연결 속도를 확인하려면 어떻게 하나요?

DNS는 _Setup > Network > DNS_에 있고, _Setup > Network > QR Code_는 휴대전화로 스캔해 Wi-Fi에 접속할 수 있는 코드를 보여주며, _Trigger > Speed Test > Network Speed Test_는 연결 속도를 측정합니다. [네트워킹](36-networking.md)을 참조하세요.

### 디스크 속도를 확인하려면 어떻게 하나요?

_Trigger > Speed Test > Disk Speed Test_는 드라이브의 실시간 읽기 및 쓰기 속도를 측정하며, 터미널에서는 `omarchy disk speedtest`로도 할 수 있습니다.

## 프린터와 디스플레이

### 프린터를 추가하려면 어떻게 하나요?

인쇄는 기본으로 설정되어 실행 중이지만, 네트워크상의 프린터가 저절로 나타나지는 않으므로 각각 직접 추가해야 합니다.

1. 앱 격자(`Super + Alt + Space`)에서 _Print Settings_를 여세요.
2. _Add_를 선택하고 잠시 기다리며 찾게 하세요. USB로 연결된 프린터와 대부분의 네트워크 프린터는 자동으로 찾아줍니다.
3. 목록에 없으면 _Network Printer > Internet Printing Protocol (ipp)_를 선택하고 주소를 입력하세요. 프린터 자체 디스플레이나 웹 페이지에서 그 주소를 확인할 수 있는데, 보통 `192.168.1.50` 같은 주소에 `ipp/print` 큐를 쓴 형태입니다.
4. _Forward_를 선택하고 드라이버를 고르세요. 최신 프린터는 드라이버 없는 _IPP Everywhere_ 프로필이 가장 잘 맞고, 오래된 프린터는 해당 모델 전용 드라이버를 원합니다.

프린터를 마우스 오른쪽 버튼으로 클릭하고 _Set as Default_를 선택하면 앱이 먼저 사용할 프린터를 정할 수 있고, _Properties_에서는 용지 크기, 양면 인쇄 및 품질을 설정할 수 있습니다.

PDF 파일로 인쇄하는 것은 프린터가 전혀 없어도 동작합니다.

### Apple Studio Display에서 스피커와 웹캠이 동작하게 하려면 어떻게 하나요?

USB-C를 꽂기만 하면 다 동작할 것 같지만, 안타깝게도 그렇지 않습니다. 제가 찾은 확실하게 동작하게 만드는 해법은 [WJESOG DisplayPort + USB-A => USB-C 케이블](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/)을 사용하는 것입니다. 그러면 스피커와 웹캠이 아주 잘 동작합니다.

Apple 디스플레이(Studio와 XDR 모두)의 밝기 조절은 내장되어 있으며, 일반적인 키보드 밝기 키로 조절합니다. [모니터](34-monitors.md#apple-displays)를 참조하세요.

## 파일

### 스크린샷이나 화면 녹화가 저장되는 위치를 변경하려면 어떻게 하나요?

저장된 스크린샷은 기본적으로 `~/Pictures/Screenshots`에 저장됩니다. 다른 디렉터리를 사용하려면, `~/.config/uwsm/env.d/` 아래의 파일(예: `~/.config/uwsm/env.d/capture`)에 다음을 추가하세요.

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

화면 녹화에 대해서도 `OMARCHY_SCREENRECORD_DIR`를 사용해 같은 방식으로 할 수 있습니다.

스크린샷 도구인 Omasnap은 스크린샷 디렉터리를 자동으로 만듭니다. 화면 녹화 디렉터리는 직접 만든 다음, 두 변경 중 어느 쪽이든 적용하려면 Omarchy를 다시 시작하세요.
