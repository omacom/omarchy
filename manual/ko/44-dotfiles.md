# 구성 파일 (Dotfiles)

Omarchy에 관한 거의 모든 것은 일반 텍스트 파일에 설정되어 있고, 설정을 바꾼다는 것은 그 파일 중 하나를 편집한다는 뜻입니다. Linux에서는 이런 파일을 dotfiles라고 부릅니다. 이름이 점으로 시작하는 숨겨진 폴더 안에 있기 때문입니다. 알아 둘 곳은 두 군데입니다:

- `~/.config`에는 사용자의 파일이 들어 있고, 여기서 변경합니다. 업데이트는 이 파일들을 그대로 두지만, 드물게 업데이트 때문에 구성을 원래 상태로 복원해야 할 때가 있고, 그럴 때는 사용자의 버전이 `.bak.<timestamp>` 파일로 그 옆에 보관됩니다.
- `/usr/share/omarchy`에는 Omarchy 자체의 기본값이 들어 있습니다. 이 파일들은 편집하지 마세요: Omarchy 패키지에 속하므로, 변경한 내용은 다음 업데이트 때 그냥 덮어써집니다. 기본값을 바꾸려면 대신 `~/.config`에서 그 값을 오버라이드하세요.

가장 쉽게 들어가는 방법은 Omarchy 메뉴(`Super + Space`)입니다: _Setup > Keyboard > Keybindings_, _Setup > Hardware > Input_, _Setup > Config > [file]_을 선택하면 주요 구성이 편집기에서 열립니다 (새로 설치한 경우 Plain, 4.6 이전에 설치한 컴퓨터에서는 Neovim; _Setup > Defaults > Editor_에서 변경할 수 있습니다). 이런 방식으로 파일을 편집하면, 다시 시작해야 하는 것은 편집기를 닫을 때 자동으로 다시 시작됩니다.

### 주요 파일

| File                  | Purpose              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | 메인 Hyprland 구성 파일입니다. Omarchy 기본값과 아래의 사용자 오버라이드 파일을 불러옵니다. [Hyprland 구성에 대해 더 알아보기](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | 사용자 단축키와 기본값에 대한 오버라이드입니다. |
| `~/.config/hypr/monitors.lua` | 화면 회전, 추가 모드, 모니터 꺼 두기처럼 모니터 패널에서 다루지 않는 모니터 설정입니다. |
| `~/.config/hypr/input.lua` | 키보드 레이아웃, 마우스, 트랙패드 설정을 제어합니다. |
| `~/.config/hypr/looknfeel.lua` | 간격, 테두리, 애니메이션 등 나머지 외관을 제어합니다. |
| `~/.config/hypr/autostart.lua` | 세션과 함께 시작되는 추가 프로세스를 제어합니다. |
| `~/.config/omarchy/shell.json` | Omarchy 셸을 제어합니다: 바 위치, 레이아웃, 위젯, 그리고 화면 보호기, 잠금, 유휴 시간 설정이 여기에 있습니다. |
| `~/.config/foot/foot.ini` | 터미널을 제어합니다 (foot가 기본값입니다). |
| `~/.XCompose` | 빠르게 입력하는 이모지와 이름/이메일 자동 완성을 정의합니다. 변경한 뒤에는 반드시 `omarchy restart xcompose`를 실행하세요. |

결국 자신의 설정을 조정하느라 이것저것 많이 바꾸게 된다면, 이 dotfiles를 모두 백업해 두는 것이 좋습니다. [Stow가 그 작업을 하기에 아주 좋은 방법입니다](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### 기본값으로 초기화하기

구성을 엉망으로 만들었다면, 약한 방법부터 과감한 방법까지 세 단계의 되돌리기가 있습니다:

| What | How | What it does |
| --- | --- | --- |
| 구성 파일 하나 | Omarchy 메뉴의 _Update > Config_ | 선택한 구성을 Omarchy 기본값으로 초기화합니다 |
| 모든 구성 | `omarchy reinstall configs` | 모든 구성을 기본값으로 초기화합니다 |
| 구성과 패키지 | `omarchy reinstall` | 모든 기본 Omarchy 패키지를 다시 설치하고, stable 채널로 전환하며 (Apple Silicon에서는 edge), 너무 최신인 패키지는 다운그레이드하고, 모든 구성 파일을 초기화합니다 |

세 가지 방법 모두 초기화 대상 구성에 대한 사용자의 변경 내용을 덮어쓰므로, 유지하고 싶은 것이 있다면 먼저 복사해 두세요.

문제가 직접 편집한 내용이 아니라 업데이트에서 비롯됐다면, 대신 [스냅샷으로 롤백](48-system-snapshots.md)하세요.

### 단축키 변경하기

기본 단축키처럼 거의 모든 기본값을 `~/.config`에서 바꿀 수 있습니다. 예를 들어 [Obsidian](https://obsidian.md/)을 [Joplin](https://joplinapp.org/)으로 바꾸려면 (`omarchy pkg add joplin-bin`으로 설치) `~/.config/hypr/bindings.lua`를 편집하세요:

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind`는 기존 바인딩을 제거한 뒤 대체 바인딩을 추가합니다. 실행 헬퍼와 바인딩 옵션을 포함해 `o.bind`와 같은 인수를 받습니다. 바인딩을 추가하려면 `o.bind`를 사용하고, 대체하지 않고 제거만 하려면 `hl.unbind`를 사용하세요.

### 세션과 함께 사용자 앱 시작하기

동기화 데몬, 채팅 앱, 직접 만든 스크립트처럼 로그인할 때마다 실행하고 싶은 것이 있다면 `~/.config/hypr/autostart.lua`에 넣으세요:

```lua
o.launch_on_start("my-service")
```

이렇게 하면 해당 명령이 세션의 일부로 시작되므로, 로그아웃할 때 제대로 정리됩니다.

### 자신만의 셸 export, 함수, alias 추가하기

Omarchy에는 편리한 alias와 유용한 함수가 잔뜩 들어 있지만, 자신만의 것을 추가하고 싶어지는 경우도 아주 흔합니다. alias, 함수, export는 `~/.bashrc`에 추가하세요. 이 파일은 업데이트 때 덮어써지지 않습니다. Omarchy 기본값 중 바꾸고 싶은 것이 있어도 여기서 안전하게 바꿀 수 있습니다.

### 데스크톱 환경 변수 설정하기

그래픽 앱을 포함해 데스크톱 전체에서 보여야 하는 변수는 `~/.config/uwsm/env.d/` 아래 파일에 두어야 합니다. Omarchy 세션 헬퍼는 Hyprland를 시작하기 전에 이 Bash 파일들을 읽습니다. 편집하는 동안에는 작동하는 터미널을 하나 열어 두세요. 오버라이드를 비활성화하려면 `env.d` 밖으로 옮기세요. 변경 때문에 로그인할 수 없게 됐다면 [로그인 복구](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen)를 참고하세요.

### 사용자 메뉴 항목 추가하기

Omarchy 메뉴(`Super + Space`)는 `~/.config/omarchy/extensions/omarchy-menu.jsonc`를 편집해 자신만의 행으로 확장할 수 있습니다. 항목은 점으로 구분된 id를 키로 사용하고, 그 id가 트리에서 항목이 놓일 위치를 결정합니다. 그래서 `personal`은 루트 메뉴에 나타나고 `personal.notes`는 그 안에 나타납니다:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

기존 id를 재사용하면 새 행을 추가하는 대신 그 행을 오버라이드합니다. 이 파일에는 사용할 수 있는 모든 필드가 주석으로 설명되어 함께 제공됩니다.

### 시스템 이벤트에서 스크립트 실행하기

Omarchy는 몇몇 순간에 hook을 실행하고, 거기에 자신만의 스크립트를 걸 수 있습니다. hook은 `~/.config/omarchy/hooks/<event>.d/`에 있으며 이벤트마다 디렉터리가 하나씩 있고, 이벤트가 발생하면 그 안에 있는 파일 중 `.sample`로 끝나지 않는 모든 파일이 bash로, 사용자 권한으로 실행됩니다:

| Event | When it runs |
| ----- | ------------ |
| `post-boot` | 데스크톱이 시작된 직후 |
| `post-update` | `omarchy update`가 끝날 무렵, 패키지, 마이그레이션, 서비스 재시작이 끝난 뒤, mise 도구가 업데이트되기 전 |
| `pre-refresh-pacman` | `omarchy refresh pacman`이 패키지 구성을 다시 동기화한 뒤, 패키지를 업데이트하기 전; 채널 전환 시에도 같은 refresh 단계에서 실행됩니다 |
| `theme-set` | 테마가 변경된 뒤 (테마 이름은 `$1`) |
| `font-set` | 폰트가 변경된 뒤 (폰트 이름은 `$1`) |
| `battery-low` | 배터리가 부족할 때 (백분율은 `$1`) |

각 디렉터리에는 hook의 형태를 보여 주는 `.sample` 파일이 이미 들어 있습니다. 이름에서 `.sample`을 떼면 바로 작동합니다. 다른 곳에 작성한 스크립트를 설치하려면 `omarchy hook install post-boot ~/my-hook`를 사용하세요. 파일을 복사해 넣고 실행 가능하게 만들어 줍니다.

패키지 hook에 대한 참고 사항 두 가지:

- `pre-refresh-pacman`은 패키지 트랜잭션 전에 실행되므로, 커스텀 저장소나 `IgnorePkg` 줄은 여기에 두어야 합니다.
- `sudo`를 사용하는 hook은 비밀번호를 다시 묻지 않습니다: `post-update`는 `omarchy update`의 sudo 인증이 아직 유효할 때 실행되고, `pre-refresh-pacman`은 `omarchy refresh pacman`이 직접 sudo를 사용한 직후에 실행됩니다.

### Omarchy 자체를 해킹하기

솔직히 말해서, 이건 당신의 컴퓨터입니다. 마음대로 해도 됩니다. 그래도 굳이 Omarchy 내부 파일을 바꾸겠다면 `/usr/share/omarchy`를 편집하지 마세요. 대신 _Update > Channel > Dev_에서 dev 채널로 전환하세요. 그러면 Omarchy가 `~/omarchy`에 있는 소스 코드의 git 체크아웃에 연결되고, 그곳은 마음껏 바꿔도 됩니다. 여기서 이래라저래라 할 사람은 아무도 없습니다!
