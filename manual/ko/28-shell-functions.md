# 셸 함수

Omarchy에는 셸 함수 모음이 함께 제공된다: 터미널에 입력하는 짧은 명령으로 흔한 작업을 단순화하고 복잡한 매개변수 호출을 깔끔하게 감싼 것이다.

## 압축

- `compress [file/dir]`: 파일/디렉터리에서 tar.gz 아카이브를 만든다.
- `decompress [file.tar.gz]`: tar.gz 파일을 푼다.

## 드라이브

- `iso2sd [image.iso]`: 참조한 iso 파일을 사용하고 드라이브를 대화형으로 선택해 SD 카드에 부팅 가능한 드라이브를 만든다.
- `format-drive [device] [name]`: 디스크 전체를 단일 exFAT 파티션(Windows와 macOS에서도 작동한다)으로 포맷한다. 인자 없이 실행하면 사용 가능한 드라이브를 볼 수 있다. 조심할 것!

## 개발 레이아웃

Tmux를 위한 즉석 다중 창 개발 레이아웃이다. 각 레이아웃이 어떻게 생겼는지는 [Tmux 레이아웃 함수](25-terminal.md#tmux-layout-functions)를 참고하라.

- `tdl [ai]`: 편집기, AI 에이전트, 터미널을 갖춘 Tmux Dev Layout을 만든다. `tdl c`는 opencode, `tdl cx`는 Claude Code처럼 에이전트 별칭을 사용하거나, `tdl c cx`처럼 두 번째 에이전트를 전달해 둘 다 실행한다. 왼쪽 창에 넣으려면 _Setup > Defaults > Editor_에서 Neovim 같은 터미널 편집기를 설정하라; Plain은 자체 창에서 열린다.
- `tds`: Neovim, diff 감시(`hunk diff --watch` 사용), 터미널, opencode를 갖춘 Tmux Dev Square를 만든다. 먼저 _Install > CLI_에서 Hunk를, _Install > AI > CLI_에서 OpenCode를 설치하라.
- `tdlm [ai]`: 현재 디렉터리의 모든 하위 디렉터리에 대해 `tdl` 창을 만든다.
- `tsl [count] [command]`: 격자로 타일링된 창 무리를 만들어 모두 같은 명령을 실행한다(AI 에이전트에 안성맞춤이다).

같은 레이아웃을 [Herdr](29-tuis.md#herdr)에서는 `hdl`, `hds`, `hdlm`, `hsl`로 사용할 수 있다.

## Git 워크트리

워크트리는 같은 저장소를 자체 디렉터리에 한 번 더 체크아웃한 것으로, 두 브랜치에서 동시에 작업할 수 있게 해준다.

- `ga [branch]`: 현재 저장소 옆에 새 워크트리와 브랜치를 만들고 그곳으로 이동한다.
- `gd`: 현재 워크트리와 그 브랜치를 제거한다(먼저 확인을 묻는다).

## Rsync 워처

- `rsw [source] [destination]`: 무언가 바뀔 때마다 source를 destination으로 rsync하는 백그라운드 워처를 시작한다. destination은 `rsw ~/Work/app nyc-dev:Work/app`처럼 원격 호스트일 수 있다.
- `lsw`: 활성화된 모든 워처를 나열한다.
- `dsw`: 활성화된 모든 워처를 중지한다.

## SSH 포트 포워딩

원격 박스를 상대로 localhost 보안 컨텍스트 권한을 이용해 웹 개발을 하기에 이상적이다.

- `fip`: 원격 호스트에서 localhost로 SSH를 통해 하나 이상의 포트를 포워딩한다.
- `dip`: 포워딩된 포트 하나 이상의 연결을 끊는다.
- `lip`: 활성화된 모든 SSH 포트 포워딩을 나열한다.

`nyc-dev`로 접근할 수 있는 머신에서 포트 `3000`으로 개발 서버를 시작했다고 하자. 그러면 `fip nyc-dev 3000`을 실행해 해당 포트를 포워딩할 수 있고, 그래서 `localhost:3000`이 실제로는 `nyc-dev:3000`에 도달한다. 단, 웹 소켓 같은 것을 테스트하는 데 필요한 보안 컨텍스트를 구축하기 위해 SSL 인증서까지 갖출 필요는 없다.

## SSH 재연결

`ssh` 자체는 함수로 감싸져 있다. 원격 Tmux, Herdr, 또는 편집기가 터미널을 점유한 상태에서 연결이 끊기면 터미널을 정리하고, 대화형 세션이 끊기면 자동으로 다시 연결한다(`Ctrl + C`를 누르면 재시도 루프가 멈춘다).
