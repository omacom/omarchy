# 웹 앱

웹 앱은 자체 프레임 없는 창에서 열리는 웹사이트로, Omarchy 메뉴와 앱 그리드에 자체 항목이 있고, 원한다면 자체 단축키도 있습니다. 앱처럼 느껴지지만, 그 아래에는 브라우저가 있습니다. Omarchy에는 몇 가지가 기본으로 들어 있으며, 어떤 사이트든 추가할 수 있습니다.

## 직접 추가하기

Omarchy 메뉴(`Super + Space`)에서 _Install > Web App_을 사용해 웹 앱을 추가하세요. 앱 이름, 앱 URL, 그리고 사이트 자체에서 아이콘을 가져올 수 없는 경우 아이콘 URL을 묻습니다. 많은 인기 웹 앱에 쓸 훌륭한 PNG 아이콘은 [Dashboard Icons](https://dashboardicons.com)에서 얻을 수 있습니다.

그러면 Omarchy 메뉴(`Super + Space`)를 통해 접근할 수 있습니다. 단축키를 지정하거나 기존 단축키 중 하나를 변경하려면 _Setup > Keyboard > Keybindings_로 이동하세요.

웹 앱을 제거하고 싶다면 Omarchy 메뉴에서 _Remove > Web App_으로 이동하면 됩니다.

알아둘 두 가지:

- 웹 앱을 사용하기 전에 일반 브라우저를 사용해 모든 계정에 로그인해 두는 것이 가장 좋습니다. 프레임 없는 창은 1Password와 잘 작동하지 않으므로, 이미 로그인해 두는 편이 더 쉽습니다.
- 웹 앱 안에 있을 때는 `Alt + Shift + L`을 사용해 현재 URL을 클립보드에 복사할 수 있습니다.

## 기본으로 설치되는 웹 앱

| 웹 앱 | 단축키 | 소개 |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E`는 새 이메일 작성용) | Gmail, Outlook, Apple Mail에 지친 사람들에게 훌륭한 대안이 되는 이메일 서비스입니다. Omarchy가 시작된 [37signals](https://37signals.com/)에서 만들었습니다 |
| HEY Calendar | `Super + Shift + C` | HEY와 함께 제공되는 캘린더 |
| [Basecamp](https://basecamp.com/) | Omarchy 메뉴 | Trello, Slack, Asana, Notion 같은 것들이 뒤섞인 상태가 아니라 모든 것을 한곳에 모아 작은 팀이 더 빠르게 움직일 수 있게 돕는 프로젝트 관리 서비스입니다. 역시 37signals에서 만들었습니다 |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | 세계에서 가장 인기 있는 AI 챗봇 |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI의 챗봇 |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | 세계에서 가장 인기 있는 메시징 서비스 중 하나입니다. Omarchy의 WhatsApp Slim 확장 프로그램과 함께 열리며, 테마를 따르고 창이 좁을 때는 채팅 목록을 접습니다 |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Omarchy 메뉴 | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X`는 새 게시물 작성용) | 뉴스가 터지는 곳 |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | 세계에서 가장 인기 있는 동영상 플랫폼 |
| [Netflix](https://www.netflix.com/) | Omarchy 메뉴 | 새 설치에 포함됨 |
| [Zoom](https://zoom.us/) | Omarchy 메뉴 | 미국에서 사용되는 가장 인기 있는 화상 채팅 시스템입니다. Omarchy는 Zoom의 웹 클라이언트를 감싸며, Zoom 회의 링크가 바로 그 안에서 열립니다. 유료 계정 없이도 40분 회의를 열 수 있습니다 |
| [Discord](https://discord.com/) | Omarchy 메뉴 | 대부분의 게임 및 오픈 소스 커뮤니티가 모이는 곳으로, [Omarchy의 자체 커뮤니티](https://discord.gg/tXFUdasqhY)도 포함됩니다 |

[Spotify](22-commercial-apps-services.md#spotify)도 웹 앱이며, `Super + Shift + M`으로 실행합니다. 중국 에디션은 중국 본토에서 작동하지 않는 서비스를 현지 서비스로 교체합니다. [앱 실행하기](10-hotkeys.md#launching-apps)를 참조하세요.

## Microsoft 앱

_Install > Service > Microsoft_를 선택하면 Outlook, Word, Excel, PowerPoint, Teams, OneDrive를 웹 앱으로 추가할 수 있습니다. 각 앱은 자체 실행기가 있고, 상용 Microsoft 365 URL과 기존 브라우저 프로필을 사용해 직접 열립니다. Omarchy의 다른 웹 앱과 같은 프레임 없는 창에서 열리며, 별도의 Teams for Linux 클라이언트를 설치하지 않습니다.

_Remove > Services > Microsoft_로 번들을 제거하거나, _Remove > Web App_으로 개별 앱을 제거하세요. _Install > Web App_을 통해 원하는 앱만 설치할 수도 있습니다.

### 기타 Microsoft 클라우드 및 업무용 프로필

정부용 또는 소버린 클라우드의 경우, 조직에서 제공한 URL을 사용해 `~/.local/share/applications/` 아래의 해당 실행기(예: `Microsoft Teams.desktop`)에서 `Exec=` 줄의 URL을 편집하세요. 그 줄에 있는 리터럴 `%`는 모두 `%%`로 쓰세요. 변경 사항은 다음 실행 시 적용됩니다. 번들 설치 프로그램을 다시 실행하면 해당 실행기가 기본 URL로 교체됩니다.

업무용 로그인을 분리해 유지하려면 각 실행기의 `Exec=` 줄에 브라우저 데이터 디렉터리를 추가하세요:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

예시 디렉터리를 원하는 절대 경로로 교체하고, 여섯 개 실행기 모두에 같은 경로를 사용해 업무용 로그인을 서로 공유하세요. 웹 앱은 Omarchy에서 선택한 지원 브라우저를 사용하며, 기본 브라우저가 지원되지 않을 경우 Chrome, 그다음 Chromium으로 대체합니다.
