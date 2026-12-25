# 웹 앱

웹 앱은 자체 프레임 없는 창을 가진 웹사이트로, Omarchy 메뉴와 앱 그리드에 자체 항목이 있고, 원한다면 자체 단축키도 있다. 앱처럼 느껴지지만, 그 아래에는 브라우저가 있다. Omarchy는 몇 가지를 기본으로 제공하며, 어떤 사이트든 추가할 수 있다.

## 직접 추가하기

Omarchy 메뉴(`Super + Space`)에서 _Install > Web App_을 사용해 웹 앱을 추가한다. 앱 이름과 앱 URL을 묻고, 사이트 자체에서 아이콘을 가져올 수 없을 경우 아이콘 URL도 묻는다. 인기 있는 많은 웹 앱의 훌륭한 PNG 아이콘은 [Dashboard Icons](https://dashboardicons.com)에서 구할 수 있다.

그러면 Omarchy 메뉴(`Super + Space`)를 통해 접근할 수 있다. 단축키를 부여하거나 기존 단축키 중 하나를 변경하려면 _Setup > Keyboard > Keybindings_로 이동한다.

웹 앱을 제거하려면 Omarchy 메뉴에서 _Remove > Web App_으로 이동하면 된다.

알아둘 두 가지:

- 웹 앱을 사용하기 전에 일반 브라우저로 모든 계정에 로그인해 두는 게 가장 좋다. 프레임 없는 창은 1Password와 잘 작동하지 않으므로, 미리 로그인해 두는 편이 더 쉽다.
- 웹 앱 안에 있을 때 `Alt + Shift + L`을 사용해 현재 URL을 클립보드에 복사할 수 있다.

## 기본으로 설치되어 있는 웹 앱

| 웹 앱 | 단축키 | 설명 |
| --- | --- | --- |
| [HEY](https://www.hey.com/) 이메일 | `Super + Shift + E` (`Super + Shift + Alt + E`는 새 이메일 작성용) | Gmail, Outlook, Apple Mail에 지친 사람들에게 훌륭한 대안이 되는 이메일 서비스. Omarchy가 시작된 곳인 [37signals](https://37signals.com/)가 만들었다 |
| HEY Calendar | `Super + Shift + C` | HEY에 함께 제공되는 캘린더 |
| [Basecamp](https://basecamp.com/) | Omarchy 메뉴 | 소규모 팀이 더 빠르게 움직일 수 있게 돕는 프로젝트 관리 서비스로, Trello, Slack, Asana, Notion 등 이것저것 뒤섞인 것 대신 모든 것을 한곳에 둔다. 역시 37signals가 만들었다 |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | 세상에서 가장 인기 있는 AI 챗봇 |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI의 챗봇 |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | 세상에서 가장 인기 있는 메시징 서비스 중 하나. Omarchy의 WhatsApp Slim 확장으로 열리며, 테마를 따르게 하고 창이 좁을 때는 채팅 목록을 접는다 |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Omarchy 메뉴 | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X`는 새 게시물 작성용) | 뉴스가 터지는 곳 |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | 세상에서 가장 인기 있는 동영상 플랫폼 |
| [Netflix](https://www.netflix.com/) | Omarchy 메뉴 | 신규 설치에 포함됨 |
| [Zoom](https://zoom.us/) | Omarchy 메뉴 | 미국에서 쓰이는 가장 인기 있는 영상 채팅 시스템. Omarchy는 Zoom의 웹 클라이언트를 감싸고, Zoom 회의 링크는 바로 그 안에서 열린다. 유료 계정 없이도 40분 회의를 할 수 있다 |
| [Discord](https://discord.com/) | Omarchy 메뉴 | 대부분의 게이밍 및 오픈 소스 커뮤니티가 모이는 곳으로, [Omarchy 자체 커뮤니티](https://discord.gg/tXFUdasqhY)도 포함된다 |

[Spotify](22-commercial-apps-services.md#spotify)도 `Super + Shift + M`으로 열리는 웹 앱이다. 중국 에디션은 중국 본토에서 작동하지 않는 서비스를 현지 서비스로 교체한다; [앱 실행](10-hotkeys.md#launching-apps)을 참조한다.

## Microsoft 앱

_Install > Service > Microsoft_를 선택해 Outlook, Word, Excel, PowerPoint, Teams, OneDrive를 웹 앱으로 추가한다. 각 앱은 자체 런처를 가지며, 상용 Microsoft 365 URL과 기존 브라우저 프로필을 사용해 바로 열린다. Omarchy의 다른 웹 앱과 같은 프레임 없는 창에서 열리며, 별도의 Teams for Linux 클라이언트를 설치하지는 않는다.

번들은 _Remove > Service > Microsoft_로 제거하고, 개별 앱은 _Remove > Web App_으로 제거한다. _Install > Web App_을 통해 원하는 앱만 설치할 수도 있다.

### 기타 Microsoft 클라우드 및 업무 프로필

정부용 또는 소버린 클라우드의 경우, 조직에서 제공한 URL을 사용해 `~/.local/share/applications/` 아래 해당 런처(`Microsoft Teams.desktop` 등)의 `Exec=` 줄에 있는 URL을 편집한다. 그 줄에 리터럴 `%`를 쓸 때는 `%%`로 쓴다. 변경 사항은 다음 실행 시 적용된다. 번들 설치 프로그램을 다시 실행하면 그 런처들이 기본 URL로 교체된다.

업무 로그인을 분리해 유지하려면, 각 런처의 `Exec=` 줄에 브라우저 데이터 디렉터리를 추가한다:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

예시 디렉터리를 원하는 절대 경로로 교체하고, 여섯 런처 모두에 같은 경로를 사용해 업무 로그인을 서로 공유한다. 웹 앱은 Omarchy가 선택한 지원 브라우저를 사용하며, 기본 브라우저가 지원되지 않을 경우 Chrome, 그다음 Chromium으로 대체된다.
