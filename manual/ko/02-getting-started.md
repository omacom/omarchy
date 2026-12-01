# 시작하기

Omarchy는 ISO를 이용해 설치합니다. 전체 드라이브를 차지하는 전체 디스크 설치와, 드라이브의 할당되지 않은 공간에 Omarchy를 넣는 여유 공간 설치 중에서 선택할 수 있습니다 — 여유 공간 설치가 Windows나 다른 OS와 함께 듀얼 부팅하는 방법입니다([듀얼 부팅 설치](50-dual-boot-install.md) 참조 — 먼저 Windows에서 BitLocker를 꺼야 합니다). 어느 쪽이든 설치는 기본적으로 전체 암호화를 적용하며, 전체 디스크 옵션은 선택한 드라이브를 지우므로, 기존 드라이브를 사용하기 전에 반드시 백업을 해 두세요!

Apple Silicon Mac에서는 ISO나 USB 스틱 없이 macOS에서 대신 설치합니다. [Apple Silicon용 Omarchy](44-mac-support.md#omarchy-for-apple-silicon)를 참조하세요.

먼저 [Omarchy ISO를 다운로드](https://omarchy.org/)하고, USB 스틱에 넣은 뒤(Windows에서는 [Rufus](https://rufus.ie/), Mac에서는 [balenaEtcher](https://etcher.balena.io/), Linux에서는 [caligula](https://github.com/ifd3f/caligula)를 사용하세요), 그 스틱으로 부팅하세요.

_BIOS에서 Secure Boot 및/또는 TPM을 반드시 꺼야 합니다. Omarchy를 설치하려면 이들을 꺼야 합니다. 이것들은 Windows와 Microsoft 계열 Linux 배포판을 위한 Microsoft 보안 체계입니다._

그런 다음 구성 질문에 답하고, 다음과 같이 확인하세요:

 ![install-config](images/install-config.webp)

그런 다음 설치할 드라이브를 선택하고, 편히 앉아 설치 쇼가 진행되는 것을 지켜보세요. 가장 빠른 최신 컴퓨터에서는 1분도 안 걸려 끝날 수 있지만, 오래된 컴퓨터에서도 5분 이상 걸리지는 않을 것입니다.

 ![install-done](images/install-done.webp)

이제 Omarchy를 시작할 준비가 됐습니다!

### 유선 또는 2.4ghz 키보드를 사용하세요!

전체 디스크 암호화 때문에 시작할 때 Bluetooth 키보드로는 비밀번호를 입력할 수 없습니다. PC에서 Bluetooth 키보드로 BIOS에 들어갈 수 없는 것과 마찬가지입니다. 2.4ghz 동글을 사용하거나 케이블로 연결되는 키보드가 필요합니다(어차피 지연 시간 면에서도 케이블이 훨씬 낫습니다!). 저는 개인적으로 [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)를 정말 좋아합니다!

### 다른 소유자를 위해 설치하기

가족 구성원, 새 직원, 구매자 등 다른 사람을 위해 컴퓨터를 설정하고 있다면, 그 사람을 대신해 개인적인 질문에 답해서는 안 됩니다. 설치 프로그램의 맨 첫 화면(키보드 선택)에서 `Ctrl + C`를 누르면, Omarchy가 대신 다른 소유자를 위해 컴퓨터를 준비할지 제안합니다. 시스템은 바로 설치되지만, 키보드 레이아웃, 사용자 이름, 비밀번호 같은 모든 개인 설정은 컴퓨터가 처음 부팅될 때까지 미뤄집니다. 드라이브는 여전히 기본적으로 암호화되며, 새 소유자가 그 첫 부팅 때 고른 비밀번호가 암호화 비밀번호도 됩니다. (이미 사용하던 컴퓨터도 재설치 없이 넘길 수 있습니다 — [컴퓨터 초기화](48-security.md)를 참조하세요.)

### 무인 설치

ISO는 두 번째 드라이브에 구성이 전달되면 키보드도, 마법사도 없이 완전히 혼자서 설치할 수도 있습니다. 그것이 Omarchy를 VM과 플릿 머신용 베이스 이미지로 다루는 방법입니다. [무인 설치](51-unattended-installs.md)를 참조하세요.

### 암호화

Omarchy는 항상 암호화되어 설치됩니다. 잃어버리거나 도난당할 수 있는 모든 컴퓨터에 대한 안전하고 책임 있는 선택입니다. 하드웨어에 접근할 수 있는 누구나 당신의 데이터를 가져갈 수 있게 하고 싶지는 않을 것입니다!

원격 컴퓨터나 agent에게 맡긴 컴퓨터처럼 디스크 비밀번호를 입력할 사람이 아무도 없는 상태로 부팅해야 하는 컴퓨터라면, 대신 [비밀번호 없는 로그인](48-security.md#passwordless-login)을 켜세요.

### 언어

Omarchy는 50개 언어를 지원합니다 — omarchy.org와 동일한 세트입니다 — 그리고 기본값은 영어입니다. 전환하려면 Omarchy 메뉴를 열고 _설정 > 지역 > 언어_로 이동하거나, 터미널에서 `omarchy language <code>`를 실행하세요(`omarchy language list`가 코드들을 보여줍니다). 메뉴, 데스크톱, 그리고 Omarchy 자체 알림은 즉시 언어가 바뀌고, 이후에 여는 모든 애플리케이션도 따라 바뀝니다. 이미 열려 있던 앱은 다시 시작하면 전환됩니다.

언어는 그대로 유지하되 날짜, 시간, 숫자, 통화, 단위, 용지 크기를 다른 지역의 방식대로 쓰고 싶다면(예를 들어 영어를 쓰면서 유럽식 날짜와 24시간제를 쓰는 경우), 각 선택 항목마다 샘플이 표시되는 _설정 > 지역 > 형식_에서 지역을 고르거나, `omarchy region formats <code>`를 실행하세요(`omarchy region formats list`가 코드들을 보여줍니다). _언어와 동일_을 선택하면 언어 자체의 형식으로 돌아갑니다. 언어 전환과 마찬가지로, 이후에 여는 앱들에 적용됩니다.

Omarchy는 두 가지 에디션으로 제공됩니다. China 에디션에는 Omarchy의 중국 미러와, 차단된 앱을 대신해 중국 본토에서 작동하는 앱들이 그 단축키와 함께 들어 있고, 글로벌 에디션은 그 외의 모든 것입니다. 설치 프로그램은 중국 본토 시간대를 기준으로 China 에디션을 선택합니다. 전환하려면 _설정 > 지역 > 에디션_에서 _China_ 또는 _Global_을 고르거나, `omarchy region set cn` 또는 `omarchy region set global`을 실행하세요. 해당 에디션의 앱과 단축키가 추가되고 그 미러에서 시스템이 즉시 업데이트됩니다; npm, pip, Go 같은 개발자 도구는 다음 재시작 이후에 따라옵니다.

### 막혔을 때 도움받기

막히면 [커뮤니티 Discord](https://omarchy.org/discord)의 _#omarchy-help_ 채널에서 보통 도와줄 사람을 찾을 수 있습니다.
