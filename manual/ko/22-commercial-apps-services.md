# 상용 앱 및 서비스

Omarchy는 주로 무료 오픈 소스 소프트웨어를 제공하는 데 집중하지만, 그에 대해 종교적이지는 않다. 때로는 최고의 솔루션이 상용 제품인 경우도 있으며, 그건 전혀 문제없다. 다음은 Omarchy에서 쉽게 설치할 수 있도록 제공하는 일부 옵션이다. 대부분은 Omarchy 메뉴(`Super + Space`)의 _Install > Service_ 아래에 있다.

## 1Password

비밀번호를 비밀번호 관리자에 보관하는 것은 모범 사례다. 팀과 함께 작업한다면 두 배로 그렇다. 그리고 [1Password](https://1password.com/)는 훌륭한 솔루션이며, 스크립트에서 키 조회를 통합할 수 있는 명령줄 도구도 함께 제공한다.

1Password는 `Super + Shift + /`로 실행한다. 아직 설치되지 않았다면, 해당 단축키가 먼저 설치를 시작한다(Omarchy 메뉴의 _Install > Service > 1Password_를 사용할 수도 있다). 설치 프로그램은 1Password 명령줄 도구도 함께 가져오고 Chrome과 Chromium용 1Password 확장 프로그램을 설정한다; 브라우저를 다시 시작해 로드하라.

## Bitwarden

[Bitwarden](https://bitwarden.com/)은 비밀번호 관리자 분야의 오픈 소스 대안으로, 대부분의 개인 용도를 커버하는 무료 등급을 제공한다. Omarchy 메뉴의 _Install > Service > Bitwarden_으로 설치하면, Bitwarden 명령줄 도구도 함께 제공된다.

## Spotify

[Spotify](https://spotify.com/)는 세계에서 가장 인기 있는 스트리밍 음악 서비스다. Omarchy는 이를 [웹 앱](19-web-apps.md)으로 제공하며, 전체 플레이어, 미디어 키, Spotify Connect를 제공하지만 오프라인 다운로드는 제공하지 않는다. `Super + Shift + M`으로 실행한다.

## Slack

[Slack](https://slack.com/)은 많은 팀이 회사 내부와 외부 협력자 모두와 채팅하는 곳이다. Omarchy 메뉴의 _Install > Service > Slack_으로 설치하면, 준비되는 대로 바로 열린다.

## Notion

[Notion](https://www.notion.com/)은 메모, 문서, 프로젝트를 위한 워크스페이스다. Omarchy 메뉴의 _Install > Service > Notion_으로 데스크톱 앱을 설치하라.

## WeChat

[WeChat](https://www.wechat.com/)은 중국 대부분이 사용하는 메시징 앱으로, 채팅, 통화, 그리고 그곳에 사는 사람들과 연락을 유지하는 데 쓰인다. Omarchy 메뉴의 _Install > Service > WeChat_으로 Tencent의 공식 Linux 클라이언트를 설치하면, 준비되는 대로 바로 열린다. x86 컴퓨터에서만 사용할 수 있다.

## Dropbox

[Dropbox](https://www.dropbox.com/)는 클라우드에 백업을 유지하면서 기기 간에 파일을 동기화하는 훌륭한 방법이다. 설정하려면 Omarchy 메뉴에서 _Install > Service > Dropbox_를 선택하라. 상단 바에 Dropbox 아이콘이 추가된다: 클릭해 로그인한 다음, 같은 패널을 사용해 저장 공간을 확인하고 최근에 동기화된 파일을 열 수 있다.

## Tailscale

[Tailscale](https://tailscale.com/)은 메시 VPN이다: 모든 컴퓨터와 서버를 하나의 사설 네트워크인 tailnet으로 연결해, 인터넷을 통해 서로 안전하게 접근할 수 있게 한다. 설정하려면 Omarchy 메뉴에서 _Install > Service > Tailscale_을 선택하라.

[상단 바의 패널](09-the-top-bar.md#tailscale-and-dropbox), 관리 콘솔용 웹 앱, 그리고 기기 간에 파일을 보내는 Taildrop이 제공된다. [네트워킹](36-networking.md)을 참조하라.

## ONCE

[ONCE](https://once.com/)는 Campfire 채팅 시스템처럼 한 번 구매해 자신의 서버에서 실행하는 37signals의 소프트웨어 제품군이다. Omarchy 메뉴에서 _Install > Service > ONCE_를 선택해 설치하면, 백그라운드 서비스가 활성화되고 ONCE 터미널 인터페이스로 이동해 거기서부터 진행할 수 있다.

## NordVPN

[NordVPN](https://nordvpn.com/)은 인터넷 트래픽이 전 세계 대부분의 지역에서 나가는 것처럼 보이게 해주는 표준 VPN 서비스다. 설정하려면 Omarchy 메뉴에서 _Install > Service > NordVPN_을 선택하라. 요청하는 재부팅이 끝나면, `nordvpn login`을 실행해 인증하라.
