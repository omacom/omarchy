# 설정 파일 (Dotfiles)

Omarchy에 관한 거의 모든 것은 일반 텍스트 파일에 설정되어 있으며, 설정을 바꾸는 것은 그중 하나를 편집하는 일입니다. Linux에서는 이를 dotfiles라고 부르는데, 이름이 점으로 시작하는 숨겨진 폴더에 있기 때문입니다. 알아야 할 장소는 두 곳입니다:

- `~/.config`에는 당신의 파일이 있으며, 당신이 변경하기 위한 곳입니다. 업데이트는 이를 그대로 두지만, 드물게 업데이트 때문에 설정을 원래 상태로 복원해야 할 경우 당신의 버전은 그 옆에 `.bak.<timestamp>` 파일로 보관됩니다.
- `/usr/share/omarchy`에는 Omarchy 자체의 기본값이 있습니다. 이를 편집하지 마세요: Omarchy 패키지에 속하므로, 당신의 변경 사항은 다음 업데이트 때 그냥 덮어씌워집니다. 기본값을 바꾸려면 대신 `~/.config`에서 그 값을 재정의하세요.

가장 쉬운 진입 방법은 Omarchy 메뉴(`Super + Space`)입니다: _Setup > Keyboard > Keybindings_, _Setup > Input_, 그리고 _Setup > Config > [file]_은 주요 설정을 당신의 편집기에서 엽니다(신규 설치에서는 Plain, 4.6 이전에 설치된 기기에서는 Neovim; _Setup > Defaults > Editor_에서 변경할 수 있습니다). 이런 방식으로 파일을 편집하면, 재시작이 필요한 항목은 편집기를 닫을 때 당신을 위해 재시작됩니다.

### 주요 파일

| 파일 | 용도 |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | 주요 Hyprland 설정입니다. Omarchy 기본값과 아래의 당신 재정의 파일을 불러옵니다. [Hyprland 설정에 대해 자세히 알아보기](https://wiki.hypr.land/Configuring/). |
| `~/.config/hypr/bindings.lua` | 당신만의 단축키와 기본값 재정의입니다. |
| `~/.config/hypr/monitors.lua` | 회전, 추가 모드, 모니터를 끈 상태로 유지하기 등 모니터 패널에서 다루지 않는 모니터 설정입니다. |
| `~/.config/hypr/input.lua` | 키보드 레이아웃, 마우스, 트랙패드 설정을 제어합니다. |
| `~/.config/hypr/looknfeel.lua` | 간격, 테두리, 애니메이션 및 나머지 외관을 제어합니다. |
| `~/.config/hypr/autostart.lua` | 세션과 함께 시작되는 추가 프로세스를 제어합니다. |
| `~/.config/omarchy/shell.json` | 바 위치, 레이아웃, 위젯과 화면 보호기, 잠금, 유휴 시간 등 Omarchy 셸을 제어합니다. |
| `~/.config/foot/foot.ini` | 터미널을 제어합니다(foot이 기본값입니다). |
| `~/.XCompose` | 빠른 액세스 이모지와 이름/이메일 자동 완성을 정의합니다. 변경한 후에는 반드시 `omarchy restart xcompose`를 실행하세요. |

자신의 설정을 조정하기 위해 변경을 많이 하게 된다면, 이 모든 dotfiles를 백업하는 것이 좋습니다. [Stow가 그렇게 하기에 좋은 방법입니다](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### 기본값으로 재설정

설정을 엉망으로 만들었다면, 가벼운 것부터 과감한 것까지 세 단계의 되돌리기 방법이 있습니다:

| 무엇 | 방법 | 수행하는 작업 |
| --- | --- | --- |
| 설정 하나 | Omarchy 메뉴의 _Update > Config_ | 선택한 설정을 Omarchy 기본값으로 재설정합니다 |
| 모든 설정 | `omarchy reinstall configs` | 모든 설정을 기본값으로 재설정합니다 |
| 설정과 패키지 | `omarchy reinstall` | 기본 Omarchy 패키지를 모두 재설치하고, stable 채널로 전환하며(Apple Silicon에서는 edge), 너무 최신인 패키지는 다운그레이드하고, 모든 설정 파일을 재설정합니다 |

세 가지 모두 재설정 대상 설정에 대한 당신의 변경 사항을 덮어씌우므로, 보관하고 싶은 내용은 먼저 복사하세요.

문제가 자신의 편집이 아니라 업데이트 때문에 발생했다면, 대신 [스냅샷으로 롤백하세요](48-system-snapshots.md).

### 단축키 변경

`~/.config`에서 기본 단축키와 같은 거의 모든 기본값을 변경할 수 있습니다. `~/.config/hypr/bindings.lua`를 편집해, 예를 들어 [Obsidian](https://obsidian.md/)을 [Joplin](https://joplinapp.org/)으로 교체하세요(`omarchy pkg add joplin-bin`으로 설치):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind`는 대체 항목을 추가하기 전에 기존 바인딩을 제거합니다. 실행 도우미와 바인딩 옵션을 포함해 `o.bind`와 동일한 인수를 받습니다. 바인딩을 추가하려면 `o.bind`를 사용하고, 교체 없이 바인딩을 제거하려면 `hl.unbind`를 사용하세요.

### 세션과 함께 자신의 앱 시작하기

로그인할 때마다 동기화 데몬, 채팅 앱, 또는 자신만의 스크립트 같은 것이 실행되기를 원한다면, `~/.config/hypr/autostart.lua`에 넣으세요:

```lua
o.launch_on_start("my-service")
```

이는 해당 명령을 세션의 일부로 시작하므로, 다시 로그아웃할 때 제대로 정리됩니다.

### 자신만의 셸 내보내기, 함수, 별칭 추가하기

Omarchy에는 편리한 별칭과 유용한 함수가 많이 포함되어 있지만, 자신만의 것을 추가하고 싶은 경우가 매우 흔합니다. 별칭, 함수, 내보내기는 `~/.bashrc`에 추가하세요. 이 파일은 업데이트 시 덮어씌워지지 않습니다. Omarchy 기본값 중 어느 것을 바꾸고 싶다면, 여기서도 안전하게 할 수 있습니다.

### 데스크톱 환경 변수 설정

터미널만이 아닌 전체 데스크톱에서 보여야 하는 변수는 `~/.config/uwsm/env.d/` 아래의 파일에 속합니다(UWSM은 데스크톱을 시작하는 세션 관리자입니다). 이들 파일은 데스크톱이 시작되기 전에 실행되므로, 그중 하나에 셸 오류가 있으면 로그인 화면으로 돌아갈 수 있습니다. 편집하는 동안에는 작동하는 터미널을 열어 두세요. 재정의를 비활성화하려면 `env.d` 밖으로 이동하세요. 변경으로 인해 로그인이 불가능해지면 [로그인 복구](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen)를 참조하세요.

### 자신만의 메뉴 항목 추가하기

Omarchy 메뉴(`Super + Space`)는 `~/.config/omarchy/extensions/omarchy-menu.jsonc`를 편집해 자신만의 행으로 확장할 수 있습니다. 항목은 점으로 구분된 id를 키로 사용하며, id가 트리에서 항목이 배치될 위치를 결정하므로, `personal`은 루트 메뉴에 표시되고 `personal.notes`는 그 안에 표시됩니다:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

기존 id를 재사용하면 새 행을 추가하는 대신 그 행을 재정의합니다. 이 파일에는 사용 가능한 모든 필드가 주석으로 문서화되어 함께 제공됩니다.

### 시스템 이벤트에서 스크립트 실행하기

Omarchy는 몇 가지 시점에 hook을 발생시키며, 거기에 자신만의 스크립트를 걸 수 있습니다. 스크립트는 `~/.config/omarchy/hooks/<event>.d/`에 있으며, 이벤트당 디렉터리 하나가 있고, `.sample`로 끝나지 않는 그 안의 모든 파일은 이벤트가 발생할 때 bash로, 당신의 사용자로 실행됩니다:

| 이벤트 | 실행 시점 |
| ----- | ------------ |
| `post-boot` | 데스크톱이 시작된 직후 |
| `post-update` | 패키지, 마이그레이션, 서비스 재시작 후, mise tools가 업데이트되기 전, `omarchy update` 종료 무렵 |
| `pre-refresh-pacman` | `omarchy refresh pacman`이 패키지 설정을 다시 동기화한 후, 패키지를 업데이트하기 전; 채널 전환은 동일한 refresh 단계 중에 이를 실행합니다 |
| `theme-set` | 테마가 변경된 후(테마 이름이 `$1`에 들어감) |
| `font-set` | 글꼴이 변경된 후(글꼴 이름이 `$1`에 들어감) |
| `battery-low` | 배터리가 부족할 때(백분율이 `$1`에 들어감) |

이들 디렉터리 각각에는 이미 hook의 형태를 보여주는 `.sample` 파일이 있습니다. 이름에서 `.sample`을 제거하면 작동하게 됩니다. 다른 곳에 작성한 스크립트를 설치하려면 `omarchy hook install post-boot ~/my-hook`을 사용하세요. 이를 복사해 넣고 실행 가능하게 만듭니다.

패키지 hook에 대한 두 가지 참고 사항:

- `pre-refresh-pacman`은 패키지 트랜잭션 전에 실행되므로, 사용자 지정 저장소나 `IgnorePkg` 라인이 들어갈 곳입니다.
- `sudo`를 사용하는 hook은 비밀번호를 다시 묻지 않습니다: `post-update`는 `omarchy update`의 sudo 인증이 아직 유효한 동안 실행되고, `pre-refresh-pacman`은 `omarchy refresh pacman`이 자체적으로 sudo를 사용한 직후에 실행됩니다.

### Omarchy 자체 해킹하기

자, 이건 당신의 컴퓨터입니다. 원하는 대로 무엇이든 할 수 있습니다. 하지만 Omarchy 내부 파일을 굳이 변경하고 싶다면, `/usr/share/omarchy`를 편집하지 마세요. 대신 _Update > Channel > Dev_를 통해 dev 채널로 전환하세요. 그러면 Omarchy가 `~/omarchy`에 있는 소스 코드의 git 체크아웃에 연결되며, 마음껏 변경할 수 있습니다. 여기서 이래라저래라 할 사람은 아무도 없습니다!
