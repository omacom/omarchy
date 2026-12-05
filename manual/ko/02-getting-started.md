# 시작하기

Omarchy는 ISO를 이용해 설치합니다. 전체 디스크를 차지하는 전체 디스크 설치와, 드라이브의 할당되지 않은 공간에 Omarchy를 넣는 여유 공간 설치 중에서 선택할 수 있습니다 — Windows나 다른 OS와 함께 듀얼 부팅하는 방법이 바로 이 방식입니다([듀얼 부팅 설치](50-dual-boot-install.md) 참조 — 단, Windows에서 먼저 BitLocker를 꺼야 합니다). 어느 쪽이든 설치는 항상 완전히 암호화되며, 전체 디스크 옵션을 선택하면 선택한 드라이브가 지워지므로, 기존 드라이브를 사용하기 전에 반드시 백업하세요!

Apple Silicon Mac에서는 ISO나 USB 스틱 없이 macOS에서 대신 설치합니다. [Apple Silicon용 Omarchy](44-mac-support.md#omarchy-for-apple-silicon)를 참조하세요.

먼저 [Omarchy ISO를 다운로드](https://omarchy.org/)하고 USB 스틱에 넣은 뒤(Windows에서는 [Rufus](https://rufus.ie/), Mac에서는 [balenaEtcher](https://etcher.balena.io/), Linux에서는 [caligula](https://github.com/ifd3f/caligula) 사용) 그 스틱으로 부팅하세요.

컴퓨터에 맞는 ISO가 세 가지 있으니 하나를 선택하세요:

- **x86** Intel 또는 AMD 프로세서가 탑재된 PC용입니다.
- **ARM** NVIDIA DGX Spark, ASUS와 Dell의 RTX Spark 노트북, 그리고 Raspberry Pi 4용입니다.
- **Snapdragon** Qualcomm Snapdragon 프로세서가 탑재된 노트북용입니다.

중국 본토에서는 대신 [omarchy.cn](https://omarchy.cn/)에서 중국판 ISO를 다운로드하세요.

Omarchy는 Secure Boot를 지원하며, Omarchy가 설치된 뒤에 [설정](48-security.md#secure-boot)합니다. USB 스틱 자체는 아직 Secure Boot가 켜진 상태에서는 시작할 수 없으므로, 스틱으로 부팅하기 전에 UEFI 설정에서 **Secure Boot**를 끄되, **TPM 2.0**은 켜 두세요.

아직 설치할 준비가 안 됐나요? 설치 프로그램의 시작 화면에서 `Space`를 누르면 디스크를 건드리지 않고 전체 Omarchy 데스크톱을 사용해 볼 수 있습니다. 해당 세션에 맞게 컴퓨터의 하드웨어와 드라이버가 설정되므로 Wi-Fi, 사운드, 테마와 앱을 실제로 테스트할 수 있습니다.

그런 다음 구성 질문에 답하고, 다음과 같이 확인하세요:

 ![install-config](images/install-config.webp)

그런 다음 설치할 드라이브를 선택하고, 앉아서 설치 쇼를 구경하세요. 가장 빠른 최신 컴퓨터에서는 1분도 안 걸려 끝날 수 있지만, 오래된 컴퓨터에서도 5분 이상 걸리지는 않을 것입니다.

 ![install-done](images/install-done.webp)

이제 Omarchy를 시작할 준비가 됐습니다!

### 유선 또는 2.4ghz 키보드를 사용하세요!

전체 디스크 암호화 때문에 시작할 때 Bluetooth 키보드로는 비밀번호를 입력할 수 없습니다. PC에서 Bluetooth 키보드로 BIOS에 들어갈 수 없는 것과 마찬가지입니다. 2.4ghz 동글을 사용하거나 케이블로 연결하는 키보드가 필요합니다(어차피 지연 시간 면에서도 케이블이 훨씬 낫습니다!). 저는 개인적으로 [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)를 정말 좋아합니다!

### 다른 소유자를 위해 설치하기

가족, 신입 직원, 구매자 등 다른 사람을 위해 컴퓨터를 설정하고 있다면, 그 사람을 대신해 개인 질문에 답해서는 안 됩니다. 설치 프로그램의 첫 번째 화면(키보드 선택)에서 `Ctrl + C`를 누르면 Omarchy가 대신 다른 소유자를 위해 컴퓨터를 준비할지 묻습니다. 시스템은 바로 설치되지만, 키보드 레이아웃, 사용자 이름, 비밀번호 같은 모든 개인 설정은 컴퓨터가 처음 부팅될 때까지 미뤄집니다. 드라이브는 여전히 암호화되며, 새 소유자가 첫 부팅 때 선택한 비밀번호가 암호화 비밀번호도 됩니다. (이미 사용하던 컴퓨터도 재설치 없이 넘길 수 있습니다 — [컴퓨터 초기화](48-security.md)를 참조하세요.)

### 무인 설치

ISO는 두 번째 드라이브로 구성을 전달받으면 키보드도, 마법사도 없이 완전히 혼자서 설치할 수도 있습니다. Omarchy를 VM과 다수 컴퓨터용 기본 이미지로 취급하는 방법이 바로 이것입니다. [무인 설치](51-unattended-installs.md)를 참조하세요.

### 암호화

Omarchy는 항상 암호화되어 설치됩니다. 잃어버리거나 도난당할 수 있는 모든 컴퓨터에 대한 안전하고 책임 있는 선택입니다. 하드웨어에 접근할 수 있는 사람이 내 데이터를 가져갈 수 있게 하고 싶지는 않을 것입니다!

원격 컴퓨터나 agent에게 맡긴 컴퓨터처럼 디스크 비밀번호를 입력할 사람이 없는 상태에서 부팅해야 하는 컴퓨터에서는 대신 [비밀번호 없는 로그인](48-security.md#passwordless-login)을 켜세요.

### 언어

Omarchy는 omarchy.org와 동일한 50개 언어를 지원하며, 기본값은 영어입니다. 전환하려면 Omarchy 메뉴를 열고 _설정 > 지역 > 언어_로 이동하거나, 터미널에서 `omarchy language <code>`를 실행하세요(`omarchy language list`를 실행하면 코드 목록이 표시됩니다). 메뉴, 데스크톱, Omarchy 자체 알림의 언어는 즉시 바뀌며, 이후에 여는 모든 애플리케이션도 마찬가지입니다. 이미 열려 있던 앱은 다시 시작하면 전환됩니다.

언어는 그대로 유지하면서 날짜, 시간, 숫자, 통화, 단위와 용지 크기를 다른 지역의 방식대로 표시하려면(예를 들어 영어를 사용하면서 유럽식 날짜와 24시간제를 쓰는 경우), 각 선택 항목마다 예시가 표시되는 _설정 > 지역 > 형식_에서 지역을 선택하거나 `omarchy region formats <code>`를 실행하세요(`omarchy region formats list`를 실행하면 코드 목록이 표시됩니다). _언어와 동일_을 선택하면 해당 언어 자체의 형식으로 돌아갑니다. 언어 전환과 마찬가지로, 이후에 여는 앱에 적용됩니다.

Omarchy는 두 가지 에디션으로 제공됩니다. 중국판에는 Omarchy의 중국 미러와, 차단된 앱을 대신해 중국 본토에서 작동하는 앱 및 그 단축키가 들어 있으며, 글로벌판은 그 외의 모든 경우를 위한 것입니다. 설치 프로그램은 중국 본토 시간대를 기준으로 중국판을 선택합니다. 전환하려면 _설정 > 지역 > 에디션_에서 _중국_ 또는 _글로벌_을 선택하거나, `omarchy region set cn` 또는 `omarchy region set global`을 실행하세요. 그러면 해당 에디션의 앱과 단축키가 추가되고 그 미러에서 시스템이 바로 업데이트됩니다. npm, pip, Go 같은 개발자 도구는 다음에 다시 시작한 뒤에 적용됩니다.

### 막혔을 때 도움 구하기

막혔다면 [커뮤니티 Discord](https://omarchy.org/discord)의 _#omarchy-help_ 채널에서 보통 도와줄 사람을 찾을 수 있습니다.
