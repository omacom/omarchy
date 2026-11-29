# 시작하기

Omarchy는 ISO를 사용해 설치합니다. 드라이브 전체를 차지하는 전체 디스크 설치와, 드라이브의 할당되지 않은 공간에 Omarchy를 넣는 여유 공간 설치 중에서 선택할 수 있습니다 — 여유 공간 설치가 Windows나 다른 OS와 함께 이중 부팅하는 방법입니다([이중 부팅 설치](50-dual-boot-install.md) 참조 — 먼저 Windows에서 BitLocker를 꺼야 합니다). 어느 쪽이든 설치는 기본적으로 전체 암호화를 적용하며, 전체 디스크 옵션을 선택하면 선택한 드라이브가 지워지므로 기존 드라이브를 사용하기 전에 반드시 백업하세요!

Apple Silicon Mac에서는 ISO나 USB 스틱 없이 macOS에서 대신 설치합니다. [Apple Silicon용 Omarchy](44-mac-support.md#omarchy-for-apple-silicon)를 참조하세요.

먼저 [Omarchy ISO를 다운로드](https://omarchy.org/)하고 USB 스틱에 넣은 뒤(Windows에서는 [Rufus](https://rufus.ie/), Mac에서는 [balenaEtcher](https://etcher.balena.io/), Linux에서는 [caligula](https://github.com/ifd3f/caligula) 사용) 스틱으로 부팅하세요.

_BIOS에서 Secure Boot 및/또는 TPM을 꺼야 합니다. Omarchy를 설치하려면 이들을 꺼야 합니다. 이들은 Windows와 Microsoft 제휴 Linux 배포판을 위한 Microsoft 보안 체계입니다._

그런 다음 구성 질문에 답하고 다음과 같이 확인하세요:

 ![install-config](images/install-config.webp)

그런 다음 설치할 드라이브를 선택하고 편안히 앉아 설치 쇼가 진행되는 것을 지켜보세요. 가장 빠른 최신 컴퓨터에서는 1분도 안 걸릴 수 있지만, 오래된 컴퓨터에서도 5분을 넘지 않아야 합니다.

 ![install-done](images/install-done.webp)

이제 Omarchy를 사용할 준비가 됐습니다!

### 유선 또는 2.4ghz 키보드를 사용하세요!

전체 디스크 암호화에서는 시작 시 Bluetooth 키보드로 비밀번호를 입력할 수 없습니다. PC에서 Bluetooth 키보드로 BIOS에 들어갈 수 없는 것과 마찬가지입니다. 2.4ghz 동글을 사용하거나 케이블로 연결하는 키보드가 필요합니다(어차피 지연 시간 면에서 케이블이 훨씬 낫습니다!). 개인적으로 [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)를 정말 좋아합니다!

### 다른 소유자를 위해 설치하기

가족, 신입 직원, 구매자 등 다른 사람을 위해 컴퓨터를 설정한다면 그 사람을 대신해 개인적인 질문에 답해서는 안 됩니다. 설치 프로그램의 맨 첫 화면(키보드 선택)에서 `Ctrl + C`를 누르면 Omarchy가 대신 다른 소유자를 위해 컴퓨터를 준비할지 묻습니다. 시스템은 바로 설치되지만 키보드 레이아웃, 사용자 이름, 비밀번호 같은 모든 개인 설정은 컴퓨터가 처음 부팅될 때까지 미뤄집니다. 드라이브는 여전히 기본적으로 암호화되며, 새 소유자가 첫 부팅 시 선택한 비밀번호가 암호화 비밀번호도 됩니다. (이미 사용하던 컴퓨터도 재설치 없이 넘길 수 있습니다 — [컴퓨터 초기화](48-security.md) 참조.)

### 무인 설치

ISO는 두 번째 드라이브에 구성이 전달되면 키보드도, 마법사도 없이 완전히 혼자서 설치할 수도 있습니다. 이것이 Omarchy를 VM과 플릿 컴퓨터용 기본 이미지로 취급하는 방법입니다. [무인 설치](51-unattended-installs.md)를 참조하세요.

### 암호화

Omarchy는 항상 암호화와 함께 설치됩니다. 분실하거나 도난당할 수 있는 모든 컴퓨터에 안전하고 책임 있는 선택입니다. 하드웨어에 접근할 수 있는 누구나 여러분의 데이터를 가져갈 수 있게 하고 싶지는 않을 겁니다!

원격 컴퓨터나 에이전트에게 맡긴 컴퓨터처럼 디스크 비밀번호를 입력할 사람이 아무도 없는 상태로 부팅해야 하는 컴퓨터라면 대신 [비밀번호 없는 로그인](48-security.md#passwordless-login)을 켜세요.

### 언어

Omarchy는 omarchy.org와 동일한 50개 언어를 지원하며 기본값은 영어입니다. 전환하려면 Omarchy 메뉴를 열고 _설정 > 지역 > 언어_로 이동하거나 터미널에서 `omarchy language <code>`를 실행하세요(`omarchy language list`는 코드 목록을 보여줍니다). 메뉴, 데스크톱, Omarchy 자체 알림은 즉시 언어가 바뀌며, 이후에 여는 모든 애플리케이션도 따라 바뀝니다. 이미 열려 있던 앱은 다시 시작하면 전환됩니다.

언어는 그대로 유지하면서 날짜, 시간, 숫자, 돈, 단위, 용지 크기를 다른 지역 방식으로 쓰려면(예: 유럽식 날짜와 24시간제를 쓰는 영어) _설정 > 지역 > 형식_에서 각 선택마다 샘플이 표시되는 지역을 선택하거나 `omarchy region formats <code>`를 실행하세요(`omarchy region formats list`는 코드 목록을 보여줍니다). _언어와 동일_을 선택하면 언어 자체 형식으로 돌아갑니다. 언어 전환과 마찬가지로 이후에 여는 앱에 적용됩니다.

### 막혔을 때 도움받기

막혔다면 보통 [커뮤니티 Discord](https://omarchy.org/discord)의 _#omarchy-help_ 채널에서 기꺼이 도와줄 사람을 찾을 수 있습니다.
