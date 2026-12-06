# Omarchy 설치하기

Apple Silicon Mac에서는 ISO나 USB 스틱 없이, 대신 macOS에서 설치합니다. [Apple Silicon용 Omarchy](05-mac-support.md#omarchy-for-apple-silicon)를 참조하세요.

다른 지원 기기에서는 USB 스틱으로 Omarchy를 설치하는데, 가장 빠른 최신 기기에서는 1분도 안 걸리고 오래된 컴퓨터에서도 5분을 넘지 않습니다. 설치는 항상 완전히 암호화되며, 전체 디스크 설치는 선택한 드라이브를 지우므로, 기존 드라이브를 사용하기 전에 반드시 백업하세요!

1. 사용 중인 기기에 맞는 [Omarchy ISO를 다운로드](https://omarchy.org/)하세요(아래 [어떤 ISO](#which-iso) 참조).
2. USB 스틱에 넣으세요. Windows에서는 [Rufus](https://rufus.ie/), Mac에서는 [balenaEtcher](https://etcher.balena.io/), Linux에서는 [caligula](https://github.com/ifd3f/caligula)를 사용하세요.
3. UEFI 설정(구형 PC에서 BIOS라고 부르는 펌웨어 화면)에서 **Secure Boot**를 끄되, **TPM 2.0**은 켜 둔 상태로 두세요. Omarchy는 Secure Boot를 지원하지만, USB 스틱 자체는 아직 켜진 상태에서는 시작할 수 없으므로, Omarchy가 설치된 뒤에 [설정](49-security.md#secure-boot)합니다.
4. 스틱으로 부팅하세요.
5. 구성 질문에 답하고, 다음과 같이 확인하세요:

![답변을 정리한 설치 프로그램의 검토 표, 아래에 Yes와 "No, change it"이 있음](images/install-config.webp)

6. 설치할 드라이브를 선택하고, 편안히 앉아 설치 쇼를 지켜보세요.

![Omarchy가 2.51초 만에 설치됐다고 알리는 설치 프로그램, Reboot Now 버튼이 있음](images/install-done.webp)

이제 Omarchy를 시작할 준비가 끝났습니다!

아직 설치할 준비가 안 됐나요? 설치 프로그램의 시작 화면에서 `Space`를 누르면 디스크를 건드리지 않고 전체 Omarchy 데스크톱을 체험할 수 있습니다. 세션에 맞게 기기의 하드웨어와 드라이버가 설정되므로 Wi-Fi, 사운드, 테마, 앱을 실제로 테스트할 수 있습니다.

### 어떤 ISO

ISO는 세 가지가 있으니, 사용 중인 기기에 맞는 것을 선택하세요:

- **x86**은 Intel 또는 AMD 프로세서가 탑재된 PC용입니다.
- **ARM**은 NVIDIA DGX Spark, ASUS와 Dell의 RTX Spark 노트북, Raspberry Pi 4용입니다.
- **Snapdragon**은 Qualcomm Snapdragon 프로세서가 탑재된 노트북용입니다.

중국 본토에서는 대신 [omarchy.cn](https://omarchy.cn/)에서 China 에디션의 ISO를 다운로드하세요.

### 전체 디스크 또는 듀얼 부팅

설치 프로그램은 두 가지 설치 방식을 제공합니다:

- **전체 디스크 설치**는 드라이브 전체를 차지하고 지웁니다.
- **여유 공간 설치**는 드라이브의 할당되지 않은 공간에 Omarchy를 넣습니다. Windows나 다른 OS와 함께 듀얼 부팅하는 방법입니다. 먼저 Windows에서 BitLocker를 꺼야 합니다. [듀얼 부팅 설치](04-dual-boot-install.md)를 참조하세요.

### 유선 또는 2.4ghz 키보드를 사용하세요!

전체 디스크 암호화에서는 시작 시 Bluetooth 키보드로 비밀번호를 입력할 수 없습니다. PC에서 Bluetooth 키보드로 BIOS에 진입할 수 없는 것과 마찬가지입니다. 2.4ghz 동글을 사용하거나 케이블로 연결하는 키보드가 필요합니다(어차피 지연 시간 면에서도 케이블이 훨씬 좋습니다!). 저는 개인적으로 [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)를 정말 좋아합니다!

### 다른 소유자를 위해 설치하기

다른 사람(가족, 신입 직원, 구매자)을 위해 기기를 설정하는 경우, 그 사람을 대신해 개인 질문에 답해서는 안 됩니다. 설치 프로그램의 가장 첫 화면(키보드 선택)에서 `Ctrl + C`를 누르면, Omarchy가 대신 다른 소유자를 위해 기기를 준비할지 제안합니다.

시스템은 바로 설치되지만, 모든 개인 설정(키보드 레이아웃, 사용자 이름, 비밀번호)은 기기가 처음 부팅될 때까지 미뤄집니다. 드라이브는 여전히 암호화되며, 새 소유자가 첫 부팅 때 선택하는 비밀번호가 암호화 비밀번호도 됩니다.

이미 사용해 온 기기도 재설치 없이 넘겨줄 수 있습니다. [컴퓨터 초기화](49-security.md)를 참조하세요.

### 무인 설치

ISO는 두 번째 드라이브에 구성을 전달받으면 키보드도, 마법사도 없이 완전히 스스로 설치할 수도 있습니다. Omarchy를 VM과 대량 기기용 기본 이미지로 취급하는 방법입니다. [무인 설치](06-unattended-installs.md)를 참조하세요.

### 암호화

암호화 없이 설치하는 옵션은 없습니다. 분실하거나 도난당할 수 있는 모든 컴퓨터에 안전하고 책임 있는 선택입니다. 하드웨어에 접근할 수 있는 사람이 누구든 데이터를 가져갈 수 있게 하고 싶지는 않을 것입니다!

디스크 비밀번호를 입력할 사람이 아무도 없는 상태로 부팅해야 하는 기기, 예를 들어 원격 기기나 agent에게 맡긴 기기라면, 대신 [비밀번호 없는 로그인](49-security.md#passwordless-login)을 켜세요.

### 언어

Omarchy는 omarchy.org와 동일한 50개 언어를 지원하며, 기본값은 영어입니다. 전환하려면 Omarchy 메뉴를 열고 _Setup > Region > Language_로 이동하거나, 터미널에서 `omarchy language <code>`를 실행하세요(`omarchy language list`는 코드 목록을 보여줍니다). 메뉴, 데스크톱, Omarchy 자체 알림은 즉시 언어가 바뀌고, 이후에 여는 모든 앱도 그에 따릅니다. 이미 열려 있던 앱은 다시 시작하면 전환됩니다.

![영어, 카탈루냐어, 그리스어, 폴란드어, 싱할라어 사이에서 전환하는 Omarchy 메뉴](images/language-menu.webp)

언어는 유지하되 날짜, 시간, 숫자, 돈, 단위, 용지 크기를 다른 지역 방식으로 쓰려면(예를 들어 유럽식 날짜와 24시간제를 쓰는 영어), _Setup > Region > Formats_에서 지역을 선택하세요. 각 선택 항목에는 샘플이 표시됩니다. 또는 `omarchy region formats <code>`를 실행하세요(`omarchy region formats list`는 코드 목록을 보여줍니다). _Same as language_를 선택하면 언어 자체 형식으로 돌아갑니다. 언어 전환과 마찬가지로, 이후에 여는 앱에 적용됩니다.

Omarchy는 두 가지 에디션으로 제공됩니다. China 에디션에는 Omarchy의 중국 미러(업데이트를 다운로드하는 서버)와, 중국 본토에서 차단된 앱을 대신해 그곳에서 작동하는 앱 및 그 단축키가 들어 있습니다. Global 에디션은 그 외 전부입니다. 설치 프로그램은 중국 본토 시간대를 기준으로 China 에디션을 선택합니다.

전환하려면 _Setup > Region > Edition_에서 _China_ 또는 _Global_을 선택하거나, `omarchy region set cn` 또는 `omarchy region set global`을 실행하세요. 그러면 에디션의 앱과 단축키가 추가되고 그 미러에서 시스템이 즉시 업데이트됩니다; npm, pip, Go 같은 개발자 도구는 다음에 다시 시작한 뒤에 따릅니다.

### 막혔을 때 도움받기

막히면 대개 [커뮤니티 Discord](https://omarchy.org/discord)의 _#omarchy-help_ 채널에서 도움을 줄 사람을 찾을 수 있습니다.
