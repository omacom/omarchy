# 브라우저

Omarchy는 기본 브라우저로 [Google Chrome](https://www.google.com/chrome/)을 함께 제공합니다. `Super + Shift + Return`(또는 `Super + Shift + B`)을 누르면 열리고, `Super + Shift + Alt + B`를 누르면 비공개 창이 열립니다. 나머지 시스템과 어울리도록 테마가 적용되어 있고, 모든 [웹 앱](19-web-apps.md)이 이 안에서 실행됩니다.

![Omarchy 테마가 적용된 Google Chrome에 omarchy.org가 표시된 모습](images/browsers-chrome.webp)

Chrome은 곧바로 브라우저 창으로 열립니다. 시작 화면이나 로그인 안내가 없고, 사용 통계와 충돌 보고서가 Google로 전송되지 않으며, 광고 개인정보 보호 안내도 꺼져 있습니다. 동기화를 쓰고 싶을 때는 언제든 프로필 버튼에서 Google 계정에 로그인하면 됩니다.

Chrome이 취향에 맞지 않아도 그것만 써야 하는 건 아닙니다. Omarchy 메뉴의 _Install > Browser_에서는 [Chromium](https://www.chromium.org/)(Chrome의 기반이 된 순수한 오픈 소스 빌드), Edge(x86 기기에서만), Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/), [Ladybird](https://ladybird.org/)를 찾을 수 있습니다. 하나를 고르면 Omarchy가 그것을 설치하고, 합리적인 기본값으로 설정한 뒤, 현재 테마를 적용합니다.

## 기본 브라우저로 설정하기

브라우저를 설치한다고 해서 기본 브라우저가 되는 건 아닙니다. 바꾸려면 _Setup > Defaults > Browser_로 이동해서 하나를 고르세요. 현재 기본 브라우저에는 체크 표시가 되어 있고, 아직 설치하지 않은 브라우저를 고르면 먼저 설치합니다.

터미널에서는 다음과 같습니다.

```bash
omarchy default browser firefox
```

인자 없이 실행하면 현재 기본 브라우저를 알려줍니다. 이는 시스템 전체의 기본값을 설정하므로 Omarchy의 단축키만 따라가는 게 아닙니다. 채팅 앱부터 터미널 명령까지, 링크를 여는 모든 것이 당신이 고른 브라우저로 이동합니다.

## URL 복사와 비디오 다운로드

Chromium 계열 브라우저(Chromium 자체, Chrome, Edge, Brave, Brave Origin)에는 Omarchy 확장 프로그램 세 개가 함께 제공됩니다. 두 개는 브라우저 밖으로 나가 나머지 시스템과 연결되고, 하나는 WhatsApp을 정리합니다.

**Copy URL**은 `Alt + Shift + L`로 현재 탭의 주소를 클립보드에 넣습니다. 주소 표시줄을 클릭해서 복사하는 것보다 빠르고, 브라우저가 아니라 시스템 클립보드를 거치기 때문에 Omarchy 알림으로 확인을 받으며, URL이 [클립보드 기록](11-unified-clipboard-history.md)과 다른 모든 앱에서 즉시 사용할 수 있게 됩니다. 클릭하는 쪽을 선호한다면 도구 모음 버튼도 있습니다.

**Download Video**는 `Alt + Shift + D`로 보고 있는 페이지에서 재생 중인 비디오를 가져옵니다. URL을 [yt-dlp](https://github.com/yt-dlp/yt-dlp)에 넘겨주므로 YouTube보다 훨씬 많은 곳에서 작동하고, 다운로드는 `~/Videos`에 저장됩니다. 알림이 이름과 크기와 함께 다운로드를 따라가며, 끝나면 클릭해서 비디오를 재생할 수 있습니다. 다운로드가 실패하면 이유를 알려주고 다시 시도할 수 있게 제안합니다. 파일을 다른 곳에 저장하고 싶다면 `OMARCHY_YTDLP_DIR`를 설정하세요. 환경 변수를 어디에 넣어야 하는지는 [FAQ](51-faq.md)를 참조하세요.

두 확장 프로그램 모두 브라우저와 함께 자동으로 설치되는 작은 헬퍼를 통해 Omarchy와 통신합니다. 바로 이 헬퍼 덕분에 웹 페이지의 비디오가 홈 디렉터리에 저장되고 URL이 클립보드 기록에 들어가는데, 이는 일반 확장 프로그램만으로는 할 수 없는 일입니다.

**WhatsApp Slim**은 WhatsApp Web이 시스템 테마를 따르게 하고, 창이 좁을 때 채팅 목록을 접습니다.

이들은 Chromium 계열 전용입니다. Firefox와 Zen에서는 사용할 수 없습니다.

## Firefox와 Zen

Firefox와 Zen은 다른 계열이라 다르게 취급됩니다. Omarchy는 합리적인 기본값으로 설정하고 네이티브 Wayland 모드로 전환합니다(Wayland는 Omarchy가 실행되는 디스플레이 시스템입니다). 이는 분수 배율과 부드러운 트랙패드 스크롤에 필요합니다.

위 Chromium 확장 프로그램은 제공되지 않고 Omarchy가 테마를 적용하지도 않으므로, 그 부분의 경험은 직접 설정해야 합니다.

## Ladybird

Ladybird는 처음부터 새로 작성된 브라우저로, Chromium이나 Firefox가 아닌 자체 엔진을 사용합니다. 아직 알파 단계라 아직 작동하지 않는 사이트가 있을 것으로 예상해야 하며, Omarchy는 있는 그대로 설치합니다. 확장 프로그램도, 테마도, 정책도 없습니다. 비공개 창도 없어서 `Super + Shift + Alt + B`를 누르면 닫을 때 삭제되는 임시 프로필로 열립니다. [웹 앱](19-web-apps.md)은 계속 Chrome이나 Chromium에서 실행됩니다.

## 다시 제거하기

Chrome을 포함해 이 브라우저들은 모두 _Remove > Browser_에서 다시 제거할 수 있습니다. 그러면 다른 하나가 아직 설치되어 있는 경우 링크가 Chrome이나 Chromium으로 이동합니다.
