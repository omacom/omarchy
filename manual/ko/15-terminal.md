# 터미널

[Foot](https://codeberg.org/dnkl/foot)는 Omarchy의 기본 터미널이다. 빠르고 가벼우며, 오래된 컴퓨터에서도 문제없이 동작한다. 다만 네이티브 탭이나 분할은 지원하지 않는다.

Tmux를 쓴다면 신경 쓰지 않을 수도 있지만, 그렇지 않다면 _Alacritty_, _Ghostty_, _Kitty_도 옵션으로 완벽하게 지원한다. Omarchy 메뉴의 _Install > Terminal_에서 원하는 것을 고르면 된다.

새 터미널은 `Super + Return`으로 연다. (이 단축키는 _Install > Terminal_을 통해 설치한 터미널을 자동으로 가리키며, 설치된 터미널 간 전환은 _Setup > Defaults > Terminal_에서 할 수 있다.)

## Tmux

Tmux는 터미널과 상관없이 창(pane), 윈도우(탭이라고도 한다), 재개 가능한 세션을 위한 일관되고 프로그래밍 가능한 인터페이스를 제공한다. 원격 호스트에서도 동작하므로, 서버에 SSH로 접속했을 때도 같은 방식을 쓸 수 있다.

`Super + Alt + Return`은 새 터미널에서 Tmux를 연다. 처음 실행하면 Work라는 세션이 시작되며, Tmux는 상주 프로세스이기 때문에 그 터미널을 닫아도 세션은 끝나지 않고, 같은 단축키를 누르면 바로 다시 그 세션으로 돌아간다. `Ctrl + Space`(prefix 키라고 한다)를 누른 뒤 `s`를 누르면 활성화된 모든 세션을 볼 수 있다.

Omarchy에는 인체공학적으로 최적화된 Tmux 설정이 기본으로 들어 있으며, 익혀야 할 단축키가 많으므로 [치트시트](07-hotkeys.md#tmux)를 가까이 두어라.

## Tmux layout functions

Tmux는 프로그래밍이 가능하므로, 함수를 이용해 레이아웃을 만들 수 있다. Omarchy에는 일반적인 개발자 레이아웃을 위한 네 가지 함수가 기본으로 들어 있다.

`tdl [agent]`는 왼쪽에 에디터, 오른쪽에 선택한 AI 에이전트(`c`는 opencode, `cx`는 Claude, `codex`는 OpenAI 같은), 아래쪽에 터미널을 배치한 3분할 IDE 같은 인터페이스를 시작한다. 에디터는 `$EDITOR`가 가리키는 것이므로, 먼저 _Setup > Defaults > Editor_에서 Neovim(또는 다른 터미널 에디터)을 선택하라; 새로 설치할 때의 기본값인 Plain은 창(pane) 대신 자체 창에서 열린다.

따라서 `tdl c`를 실행하면 이렇게 시작된다(또는 그냥 `ic`):

 ![tmux-tdl](images/tmux-tdl.webp)

`tdl c cx`(opencode + claude)로 두 번째 에이전트를 시작할 수도 있다(또는 그냥 `icx`):

 ![tmux-tdl2](images/tmux-tdl2.webp)

`tds`도 있다. 이는 왼쪽 위에 Neovim, 오른쪽 위에 실시간 diff 감시기, 왼쪽 아래에 터미널, 오른쪽 아래에 opencode를 배치한 4분할 레이아웃을 시작한다. 이를 위해서는 _Install > CLI_의 Hunk와 _Install > AI > CLI_의 OpenCode가 필요하다.

현재 디렉터리의 모든 하위 디렉터리에 대해 이 레이아웃 설정을 `tdlm [agent]`로 시작할 수도 있으며, 이후 `alt + 1/2/3/4/5/...`로 이동할 수 있다:

 ![tmux-tdlm](images/tmux-tdlm.webp)

마지막으로, `tsl [panes] [command]`를 이용해 에이전트 떼(swarm)를 시작할 수 있다. 따라서 `tsl 4 c`를 실행하면 opencode 에이전트 4개가 격자로 배치된다:

 ![tmux-tsl](images/tmux-tsl.webp)
