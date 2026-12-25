# 터미널 앱

TUI(terminal user interface)는 터미널 안에서 실행되고 키보드로 조작하는 전체 화면 앱이다. Omarchy가 이들에 의존하는 이유는 빠르고, 테마를 따르며, SSH를 통해서도 똑같이 작동하기 때문이다. 다음은 기본으로 설치되어 있는 것들이다.

## Lazygit

[Lazygit](https://github.com/jesseduffield/lazygit)는 GitHub Desktop 같은 앱의 즐거운 대안이며, 터미널 안에서 실행된다.

Git으로 관리되는 디렉터리로 이동해 `lazygit`를 실행하면 직접 실행할 수 있다. 또는 [Neovim](30-neovim.md) 안에서 실행할 수도 있는데, 여기서는 `Space G G`로 시작할 수 있다.

`Tab`을 사용해 여러 창 사이를 이동한다. Files 창에서는 `Space`로 스테이징할 파일을 선택한 뒤, `c`로 새 커밋을 만들 수 있다. `?`를 사용하면 사용 가능한 모든 명령을 볼 수 있다.

## Btop

[Btop](https://github.com/aristocratos/btop)은 메모리, CPU, 디스크, 네트워크 사용량을 보여주는 아름다운 리소스 관리자다. 또한 모든 활성 프로세스를 나열하고, 이를 관리할 수 있게 해준다.

Omarchy에서는 이를 Activity Monitor(Windows에서 왔다면 Task Manager)라고 부르며, 앱 런처에서 시작하거나 `Super + Shift + T`를 눌러 시작한다. 플로팅 창으로 열리며, `Super + T`로 타일링할 수 있다.

## Herdr

[Herdr](https://herdr.dev)는 코딩 [에이전트](32-ai.md)를 실행하기 위해 만들어진 터미널 워크스페이스 관리자다. 워크스페이스, 탭, 창을 제공하며, [Tmux](25-terminal.md#tmux)처럼 분리했다가 나중에 다시 돌아올 수 있는 지속적인 세션에서 이 모든 것을 계속 실행한다.

앱 런처에서 또는 `Super + Ctrl + Return`으로 시작하거나 기존 세션에 다시 연결할 수 있다. Omarchy는 Tmux 설정을 그대로 반영한 Herdr 설정을 제공하므로, 여기서도 접두사 키는 `Ctrl + Space`다. `Super + Ctrl + K`로 모든 단축키를 둘러볼 수 있다.

## Fastfetch

[Fastfetch](https://github.com/fastfetch-cli/fastfetch)는 커널 버전, 가동 시간, 테마, CPU, 메모리 등 시스템 정보를 보여준다. 인기 있는 neofetch 도구의 후계자다.

Omarchy는 이를 Omarchy 메뉴(`Super + Space`)의 _System > About_으로 패키징했다.

## Cliamp

[Cliamp](https://www.cliamp.stream/)는 Winamp 2.x에서 영감을 받은 레트로 터미널 음악 플레이어로, lo-fi 비트를 위한 내장 라디오 방송국까지 갖추고 있다. `Super + Shift + Alt + M`으로 실행하거나, Omarchy 메뉴의 _Apps_에서 실행한다. 전체 키 목록은 `?`를 눌러 확인한다.

## Wi-Fi와 Bluetooth는 어떨까?

Wi-Fi와 Bluetooth용 TUI는 찾을 수 없다. 그 작업은 [상단 바](09-the-top-bar.md#the-panels)의 패널이 맡는다. 상단 바의 Wi-Fi 아이콘을 클릭하거나(`Super + Ctrl + N`을 누르거나) 네트워크를 보고 연결하고, Bluetooth 아이콘을 클릭하거나(`Super + Ctrl + B`를 누르거나) 기기를 페어링하고 연결한다. 자세한 내용은 [네트워킹](36-networking.md)을 참조한다.

## 직접 추가하기

모든 터미널 프로그램은 완전한 앱 대우를 받을 수 있다. Omarchy 메뉴(`Super + Space`)에서 _Install > TUI_로 이동해 이름, 실행 명령, 창 스타일, 아이콘을 지정하면 다른 애플리케이션처럼 앱 런처에 표시된다. _Remove > TUI_에서 다시 제거할 수 있다.
