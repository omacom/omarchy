# 셸 함수

Omarchy에는 일반적인 작업을 단순화하고 복잡한 매개변수 호출을 캡슐화하는 셸 함수 세트가 함께 제공됩니다.

## 압축

- `compress [file/dir]`: 파일/디렉터리로 tar.gz 아카이브를 생성합니다.
- `decompress [file.tar.gz]`: tar.gz 파일을 펼칩니다.

## 드라이브

- `iso2sd [image.iso]`: 참조한 iso 파일을 사용해 SD 카드에 부팅 가능한 드라이브를 생성하며, 드라이브는 대화형으로 선택합니다.
- `format-drive [device] [name]`: 디스크 전체를 단일 exFAT 파티션으로 포맷합니다(Windows와 macOS에서도 작동합니다). 인수 없이 실행하면 사용 가능한 드라이브를 볼 수 있습니다. 주의하세요!

## 개발 레이아웃

tmux용 즉시 다중 창 개발 레이아웃:

- `tdl [ai]`: 편집기, AI 에이전트, 터미널로 Tmux Dev Layout을 생성합니다. `tdl c`처럼 opencode용, `tdl cx`처럼 Claude Code용 에이전트 별칭을 사용하거나, `tdl c cx`처럼 두 번째 에이전트를 전달해 둘 다 실행하세요. 왼쪽 창에 표시하려면 _Setup > Defaults > Editor_에서 Neovim 같은 터미널 편집기를 설정하세요; Plain은 자체 창에서 열립니다.
- `tds`: Neovim, diff 감시(`hunk diff --watch` 사용), 터미널, opencode로 Tmux Dev Square를 생성합니다. 먼저 _Install > CLI_에서 Hunk를, _Install > AI > CLI_에서 OpenCode를 설치하세요.
- `tdlm [ai]`: 현재 디렉터리의 모든 하위 디렉터리마다 `tdl` 창을 생성합니다.
- `tsl [count] [command]`: 모두 같은 명령을 실행하는 창들의 무리를 그리드에 타일 형태로 생성합니다(AI 에이전트에 아주 좋습니다).

같은 레이아웃을 Herdr에서는 `hdl`, `hds`, `hdlm`, `hsl`로 사용할 수 있습니다.

## Git 워크트리

- `ga [branch]`: 현재 저장소 옆에 새 워크트리와 브랜치를 생성하고 그 안으로 이동합니다.
- `gd`: 현재 워크트리와 그 브랜치를 제거합니다(먼저 확인을 요청합니다).

## Rsync 감시자

- `rsw [source] [destination]`: 무언가 변경될 때마다 소스를 대상으로 rsync하는 백그라운드 감시자를 시작합니다. 대상은 `rsw ~/Work/app nyc-dev:Work/app`처럼 원격 호스트일 수 있습니다.
- `lsw`: 활성 감시자를 모두 나열합니다.
- `dsw`: 활성 감시자를 모두 중지합니다.

## SSH 포트 포워딩

원격 박스에 대해 localhost 보안 컨텍스트 권한으로 웹 개발을 하기에 이상적입니다.

- `fip`: SSH를 통해 원격 호스트에서 localhost로 하나 이상의 포트를 포워딩합니다.
- `dip`: 포워딩된 포트 하나 이상의 연결을 끊습니다.
- `lip`: 활성 SSH 포트 포워드를 모두 나열합니다.

`nyc-dev`로 접근할 수 있는 머신에서 포트 `3000`으로 개발 서버를 시작했다고 치면, `fip nyc-dev 3000`을 실행해 해당 포트를 포워딩할 수 있으므로 `localhost:3000`이 실제로 `nyc-dev:3000`에 도달하지만, 웹 소켓 같은 것을 테스트하는 데 필요한 보안 컨텍스트를 구축하기 위한 SSL 인증서는 필요 없습니다.

## SSH 재연결

`ssh` 자체는 함수로 감싸져 있어, 원격 tmux, Herdr, 또는 편집기가 터미널을 점유한 상태에서 연결이 끊기면 터미널을 정리하고, 대화형 세션이 끊기면 자동으로 재연결합니다(Ctrl-C를 누르면 재시도 루프가 중지됩니다).
