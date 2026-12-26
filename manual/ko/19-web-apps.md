# 웹 앱

웹 앱은 자체 프레임 없는 창에서 열리는 웹사이트로, Omarchy 메뉴와 앱 그리드에 자체 항목이 있으며, 원한다면 자체 단축키도 가질 수 있습니다. 앱처럼 느껴지지만, 그 아래에는 브라우저가 있습니다. Omarchy에는 여러 웹 앱이 기본으로 포함되어 있으며, 어떤 사이트든 추가할 수 있습니다.

## 직접 추가하기

Omarchy 메뉴(`Super + Space`)에서 _설치 > 웹 앱_을 사용해 웹 앱을 추가하세요. 사이트 자체에서 아이콘을 가져올 수 없는 경우, 앱 이름과 앱 URL, 아이콘 URL을 묻습니다. 많은 인기 웹 앱에 쓸 수 있는 훌륭한 PNG 아이콘은 [Dashboard Icons](https://dashboardicons.com)에서 구할 수 있습니다.

그러면 Omarchy 메뉴(`Super + Space`)를 통해 접근할 수 있습니다. 단축키를 지정하거나 기존 단축키를 변경하려면 _설정 > 키보드 > 키 바인딩_으로 이동하세요.

웹 앱을 제거하려면 Omarchy 메뉴에서 _제거 > 웹 앱_으로 이동하면 됩니다.

알아둘 점 두 가지:

- 웹 앱을 사용하기 전에 일반 브라우저를 사용해 모든 계정에 로그인해 두는 것이 가장 좋습니다. 프레임 없는 창은 1Password와 잘 작동하지 않으므로, 미리 로그인해 두는 편이 더 쉽습니다.
- 웹 앱에 있을 때는 `Alt + Shift + L`을 사용해 현재 URL을 클립보드에 복사할 수 있습니다.

## 기본으로 설치되어 오는 웹 앱

| 웹 앱 | 단축키 | 설명 |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E`, 새 이메일 작성) | Gmail, Outlook, Apple Mail에 지친 사람들에게 훌륭한 대안이 되는 이메일 서비스입니다. Omarchy가 시작된 [37signals](https://37signals.com/)에서 만들었습니다 |
| HEY Calendar | `Super + Shift + C` | HEY와 함께 제공되는 캘린더 |
| [Basecamp](https://basecamp.com/) | Omarchy 메뉴 | Trello, Slack, Asana, Notion 등 온갖 도구가 뒤섞인 대신 모든 것을 한곳에 모아 소규모 팀이 더 빠르게 움직일 수 있도록 돕는 프로젝트 관리 서비스입니다. 역시 37signals에서 만들었습니다 |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | 세계에서 가장 인기 있는 AI 챗봇 |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI의 챗봇 |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | 세계에서 가장 인기 있는 메시징 서비스 중 하나입니다. Omarchy의 WhatsApp Slim 확장과 함께 열리며, 이 확장은 테마를 따르게 하고 창이 좁을 때 채팅 목록을 접습니다 |
| Google Maps | `Super + Shift + S` | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X`, 새 게시물 작성) | 뉴스가 터지는 곳 |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | 세계에서 가장 인기 있는 동영상 플랫폼 |
| [Netflix](https://www.netflix.com/) | Omarchy 메뉴 | 신규 설치에 포함됨 |
| [Zoom](https://zoom.us/) | Omarchy 메뉴 | 미국에서 사용되는 가장 인기 있는 화상 채팅 시스템입니다. Omarchy는 Zoom의 웹 클라이언트를 감싸며, Zoom 회의 링크는 바로 그 안에서 열립니다. 유료 계정 없이도 40분 회의를 열 수 있습니다 |
| [Discord](https://discord.com/) | Omarchy 메뉴 | [Omarchy 자체 커뮤니티](https://discord.gg/tXFUdasqhY)를 포함해 대부분의 게이밍 및 오픈 소스 커뮤니티가 모이는 곳 |

[Spotify](22-commercial-apps-services.md#spotify)도 웹 앱이며, `Super + Shift + M`으로 열립니다. 중국판은 중국 본토에서 작동하지 않는 서비스를 현지 서비스로 교체합니다. [앱 실행](10-hotkeys.md#launching-apps)을 참조하세요.

## Google 앱

신규 설치에는 Omarchy 메뉴에 _Google Services_ 런처가 함께 제공됩니다. 이를 열면 아래 웹 앱들로 교체됩니다.

_설치 > 서비스 > Google_을 선택하면 Gmail, Calendar, Contacts, Docs, Drive, Meet, Messages, Photos, Sheets, Slides를 웹 앱으로 추가할 수 있습니다. _제거 > 서비스 > Google_로 번들을 제거하거나, _제거 > 웹 앱_으로 개별 앱을 제거하세요. _제거 > 사전 설치 항목_은 번들을 그대로 둡니다.

그 중 두 개에는 단축키가 있어, 번들을 설치했는지 여부와 관계없이 사이트를 엽니다. Messages는 `Super + Shift + Ctrl + G`, Photos는 `Super + Shift + P`입니다.

## Microsoft 앱

_설치 > 서비스 > Microsoft_를 선택하면 Outlook, Word, Excel, PowerPoint, Teams, OneDrive를 웹 앱으로 추가할 수 있습니다. 각 앱은 자체 런처를 가지며, 상용 Microsoft 365 URL과 기존 브라우저 프로필을 사용해 직접 열립니다. Omarchy의 다른 웹 앱과 같은 프레임 없는 창에서 열리며, 별도의 Teams for Linux 클라이언트를 설치하지 않습니다.

_제거 > 서비스 > Microsoft_로 번들을 제거하거나, _제거 > 웹 앱_으로 개별 앱을 제거하세요. _설치 > 웹 앱_을 통해 원하는 앱만 설치할 수도 있습니다.

### 기타 Microsoft 클라우드 및 업무용 프로필

정부용 또는 소버린 클라우드의 경우, 조직에서 제공한 URL을 사용해 `~/.local/share/applications/` 아래의 관련 런처(예: `Microsoft Teams.desktop`)에서 `Exec=` 줄의 URL을 편집하세요. 그 줄에 있는 리터럴 `%`는 모두 `%%`로 쓰세요. 변경 사항은 다음 실행 시 적용됩니다. 번들 설치 프로그램을 다시 실행하면 런처가 기본 URL로 교체됩니다.

업무용 로그인을 분리하려면 각 런처의 `Exec=` 줄에 브라우저 데이터 디렉터리를 추가하세요:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

예시 디렉터리를 원하는 절대 경로로 교체하고, 여섯 개 런처 모두에 같은 경로를 사용해 업무용 로그인을 공유하세요. 웹 앱은 Omarchy에서 선택한 지원 브라우저를 사용하며, 기본 브라우저가 지원되지 않을 경우 Chrome, 그 다음 Chromium으로 대체합니다.
