# Omarchy 설치

Apple Silicon Mac에서는 ISO나 USB 스틱 없이 macOS에서 바로 설치합니다. [Apple Silicon용 Omarchy](05-mac-support.md#omarchy-for-apple-silicon)를 참고하세요.

그 외 지원되는 컴퓨터에서는 USB 스틱으로 Omarchy를 설치하는데, 가장 빠른 최신 컴퓨터에서는 몇 초면 되고 오래된 컴퓨터에서도 30초를 넘기지 않습니다. 설치는 항상 완전히 암호화되며, 전체 디스크 설치는 선택한 드라이브를 지우므로 기존 드라이브를 사용하기 전에는 반드시 백업하세요!

1. [Omarchy ISO 다운로드](https://omarchy.org/)를 컴퓨터에 맞게 받으세요(아래 [어떤 ISO](#which-iso) 참고).
2. USB 스틱에 넣으세요. Windows에서는 [Rufus](https://rufus.ie/), Mac에서는 [balenaEtcher](https://etcher.balena.io/), Linux에서는 [caligula](https://github.com/ifd3f/caligula)를 사용하세요.
3. UEFI 설정(구형 PC에서 BIOS라고 부르는 펌웨어 화면)에서 **Secure Boot**를 끄되, **TPM 2.0**은 켜 두세요. Omarchy는 Secure Boot를 지원하지만 USB 스틱 자체는 아직 Secure Boot가 켜진 상태에서는 시작할 수 없으므로, Omarchy를 설치한 뒤에 [설정](49-security.md#secure-boot)하세요.
4. 스틱으로 부팅하세요.
5. 구성 질문에 답하고, 다음과 같이 확인하세요:

   ![답변을 정리한 설치 프로그램의 검토 표, 아래에 Yes와 "No, change it"이 표시되어 있다](images/install-config.webp)

6. 설치할 드라이브를 선택하고, 편하게 앉아서 설치 쇼가 진행되는 것을 지켜보세요.

   ![Omarchy가 2.51초 만에 설치되었다고 알리는 설치 프로그램, Reboot Now 버튼이 표시되어 있다](images/install-done.webp)

이제 Omarchy를 즐길 준비가 끝났습니다!

아직 설치할 준비가 안 됐나요? 설치 프로그램의 환영 화면에서 `Space`를 누르면 디스크를 전혀 건드리지 않고 전체 Omarchy 데스크톱을 체험할 수 있습니다. 세션에 맞게 컴퓨터의 하드웨어와 드라이버가 설정되므로 Wi-Fi, 사운드, 테마, 앱을 실제로 테스트할 수 있습니다.

### 어떤 ISO

ISO는 세 가지가 있으니 컴퓨터에 맞는 것을 고르세요:

- **x86**은 Intel 또는 AMD 프로세서가 달린 PC용입니다.
- **ARM**은 NVIDIA DGX Spark, ASUS와 Dell의 RTX Spark 노트북, 그리고 Raspberry Pi 4용입니다.
- **Snapdragon**은 Qualcomm Snapdragon 프로세서가 달린 노트북용입니다.

중국 본토에서는 대신 [omarchy.cn](https://omarchy.cn/)에서 중국판 ISO를 다운로드하세요.

### 전체 디스크 또는 듀얼 부팅

설치 프로그램은 두 가지 설치 방식을 제공합니다:

- **전체 디스크 설치**는 드라이브 전체를 차지하고 지웁니다.
- **여유 공간 설치**는 드라이브의 할당되지 않은 공간에 Omarchy를 설치합니다. Windows나 다른 OS와 함께 듀얼 부팅하는 방법입니다. 먼저 Windows에서 BitLocker를 꺼야 합니다. [듀얼 부팅 설치](04-dual-boot-install.md)를 참고하세요.

### 유선 또는 2.4ghz 키보드를 사용하세요!

전체 디스크 암호화에서는 시작할 때 Bluetooth 키보드로 비밀번호를 입력할 수 없습니다. PC에서 Bluetooth 키보드로 BIOS에 들어갈 수 없는 것과 마찬가지입니다. 2.4ghz 동글을 사용하거나 케이블로 연결되는 키보드가 필요합니다(어차피 지연 시간 면에서도 케이블이 훨씬 낫습니다!). 저는 개인적으로 [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)를 정말 좋아합니다!

### 다른 소유자를 위해 설치하기

다른 사람(가족, 신입 직원, 구매자)을 위해 컴퓨터를 설정한다면, 그 사람을 대신해서 개인적인 질문에 답해서는 안 됩니다. 설치 프로그램의 맨 첫 화면(키보드 선택)에서 `Ctrl + C`를 누르면, Omarchy가 대신 다른 소유자를 위해 컴퓨터를 준비할지 묻습니다.

시스템은 바로 설치되지만, 모든 개인 설정(키보드 레이아웃, 사용자 이름, 비밀번호)은 컴퓨터가 처음 부팅될 때까지 미뤄집니다. 드라이브는 여전히 암호화되며, 새 소유자가 첫 부팅 때 정하는 비밀번호가 암호화 비밀번호도 됩니다.

이미 사용하던 컴퓨터도 재설치 없이 넘겨줄 수 있습니다. [컴퓨터 초기화](49-security.md)를 참고하세요.

### 무인 설치

ISO는 두 번째 드라이브에 구성을 전달받으면 키보드도 마법사도 없이 완전히 혼자서 설치할 수도 있습니다. Omarchy를 VM과 플릿 컴퓨터용 기본 이미지로 다루는 방법입니다. [무인 설치](06-unattended-installs.md)를 참고하세요.

### 암호화

암호화 없이 설치하는 옵션은 없습니다. 분실하거나 도난당할 수 있는 모든 컴퓨터에 안전하고 책임 있는 선택입니다. 하드웨어에 접근할 수 있는 누구나 여러분의 데이터를 가져갈 수 있게 하고 싶지는 않을 겁니다!

원격 컴퓨터나 agent에게 맡긴 컴퓨터처럼 디스크 비밀번호를 입력할 사람이 아무도 없는 상태로 부팅해야 하는 컴퓨터에서는 대신 [비밀번호 없는 로그인](49-security.md#passwordless-login)을 켜세요.

### 막혔을 때 도움받기

막히면 보통 [커뮤니티 Discord](https://omarchy.org/discord)의 _#omarchy-help_ 채널에서 기꺼이 도와줄 사람을 찾을 수 있습니다.
