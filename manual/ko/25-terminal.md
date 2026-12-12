# 터미널

터미널은 명령을 입력하는 곳이며, Omarchy에서는 터미널을 많이 사용하게 된다. `Super + Return`을 사용해 새 터미널을 연다.

[Foot](https://codeberg.org/dnkl/foot)은 Omarchy의 기본 터미널이다. 빠르고 가볍고 오래된 컴퓨터에서도 잘 동작한다. 다만 네이티브 탭이나 분할은 지원하지 않는다.

[Tmux](#tmux)를 사용한다면 상관없을 수도 있지만, 그렇지 않다면 Omarchy는 _Alacritty_, _Ghostty_, _Kitty_도 옵션으로 완벽하게 지원한다. Omarchy 메뉴의 _Install > Terminal_에서 원하는 것을 고른다. `Super + Return`은 그렇게 설치한 터미널을 자동으로 가리키며, _Setup > Defaults > Terminal_에서 설치된 터미널 사이를 전환할 수 있다.

## Tmux

Tmux는 하나의 터미널을 창(pane)과 윈도우(탭이라고도 한다)로 나누고, 터미널을 닫은 뒤에도 세션 안에서 계속 실행되게 유지한다. 어떤 터미널을 쓰든, 심지어 원격 호스트에서도 똑같이 동작하므로, 서버에 SSH로 접속할 때도 같은 방식을 사용할 수 있다.

`Super + Alt + Return`을 누르면 새 터미널에서 Tmux가 열린다. 처음에는 Work라는 세션을 시작한다. 그 터미널을 닫아도 세션은 종료되지 않으며, 같은 단축키를 누르면 바로 그 세션으로 돌아간다.

대부분의 Tmux 단축키는 접두사 키로 시작한다: `Ctrl + Space`를 누르고, 손을 떼고, 다음 키를 누른다. 따라서 `Ctrl + Space`를 누른 뒤 `s`를 누르면 활성화된 모든 세션이 표시된다.

Omarchy에는 인체공학적으로 최적화된 Tmux 설정이 포함되어 있으며, 배워야 할 단축키가 많으므로 [치트시트를 가까이 두자](10-hotkeys.md#tmux) (`Super + Alt + K`를 누르면 화면에 표시된다).

## Tmux 레이아웃 함수

Tmux는 프로그래밍이 가능하기 때문에, 명령 하나로 전체 레이아웃을 만들 수 있다. Omarchy에는 일반적인 개발자 레이아웃을 위한 네 가지 함수가 포함되어 있다. Tmux 세션 안에서 실행한다. 짧은 목록은 [셸 함수](28-shell-functions.md#dev-layouts)에 있다.

`tdl [agent]`는 왼쪽에 에디터, 오른쪽에 선택한 [AI agent](32-ai.md)(예: opencode는 `c`, Claude는 `cx`, OpenAI는 `codex`), 그리고 아래쪽에 터미널이 있는 3분할 IDE 같은 인터페이스를 시작한다.

에디터는 `$EDITOR`가 가리키는 것이므로, 먼저 _Setup > Defaults > Editor_에서 Neovim(또는 다른 터미널 에디터)을 선택한다. 새 설치 시 기본값인 Plain은 창(pane) 대신 자체 윈도우에서 열린다.

따라서 `tdl c`를 실행하면 다음과 같이 시작된다(또는 그냥 `ic`):

![tdl 레이아웃: 왼쪽에 에디터, 오른쪽에 에이전트, 아래쪽에 터미널](images/tmux-tdl.webp)

`tdl c cx`(opencode + claude)를 사용해 두 번째 에이전트를 시작할 수도 있다(또는 그냥 `icx`):

![오른쪽에 두 에이전트가 위아래로 쌓인 tdl 레이아웃](images/tmux-tdl2.webp)

또한 `tds`도 있는데, 이는 Neovim이 왼쪽 위, 실시간 diff 감시자가 오른쪽 위, 터미널이 왼쪽 아래, opencode가 오른쪽 아래에 있는 4분할 정사각형 레이아웃을 시작한다. _Install > CLI_의 Hunk와 _Install > AI > CLI_의 OpenCode가 필요하다.

또한 `tdlm [agent]`를 사용해 현재 디렉터리의 모든 하위 디렉터리에 대해 이 레이아웃 구성을 시작할 수 있으며, 그런 다음 `Alt + 1/2/3/4/5/...`를 사용해 탐색한다:

![프로젝트 폴더마다 하나의 tmux 윈도우가 있는 tdlm 레이아웃](images/tmux-tdlm.webp)

마지막으로, `tsl [panes] [command]`를 사용해 에이전트 무리(swarm)를 시작할 수 있다. 따라서 `tsl 4 c`를 실행하면 opencode 에이전트의 4분할 그리드가 제공된다:

![네 개의 에이전트가 그리드에 배치된 tsl 레이아웃](images/tmux-tsl.webp)
