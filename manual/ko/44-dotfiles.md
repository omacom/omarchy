# 구성 파일 (Dotfiles)

Omarchy에 관한 거의 모든 것은 일반 텍스트 파일에 설정되어 있으며, 설정을 변경한다는 것은 그 파일 중 하나를 편집한다는 뜻입니다. Linux에서는 이를 닷파일(dotfiles)이라고 부릅니다. 이름이 점으로 시작하는 숨겨진 폴더 안에 있기 때문입니다. 알아야 할 장소는 두 곳입니다:

- `~/.config`는 사용자의 파일을 보관하며, 사용자가 변경하는 곳입니다. 업데이트는 이 파일들을 그대로 둡니다. 단, 업데이트가 구성을 원래 상태로 복원해야 하는 드문 경우를 제외하며, 그 경우 사용자의 버전은 `.bak.<timestamp>` 파일로 그 옆에 유지됩니다.
- `/usr/share/omarchy`는 Omarchy 자체의 기본값을 보관합니다. 이 파일들은 편집하지 마십시오. Omarchy 패키지에 속하므로, 변경 사항은 다음 업데이트 때 그냥 덮어씌워집니다. 기본값을 변경하려면 대신 `~/.config`에서 그 값을 재정의하십시오.

가장 쉽게 들어가는 방법은 Omarchy 메뉴(`Super + Space`)입니다: _설정 > 키보드 > 단축키_, _설정 > 입력_, 그리고 _설정 > 구성 > [file]_은 주요 구성 파일을 편집기에서 엽니다(새 설치에서는 Plain, 4.6 이전에 설치된 컴퓨터에서는 Neovim이며, _설정 > 기본값 > 편집기_에서 변경할 수 있습니다). 이 방법으로 파일을 편집하면, 재시작이 필요한 항목은 편집기를 닫을 때 자동으로 재시작됩니다.

### 주요 파일

| 파일 | 용도 |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | 주 Hyprland 구성 파일입니다. Omarchy 기본값과 아래의 사용자 재정의 파일을 불러옵니다. [Hyprland 구성에 대해 더 알아보기](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | 사용자만의 단축키와 기본값 재정의입니다. |
| `~/.config/hypr/monitors.lua` | 회전, 추가 모드, 모니터 끄기 유지처럼 모니터 패널이 다루지 않는 모니터 설정입니다. |
| `~/.config/hypr/input.lua` | 키보드 레이아웃, 마우스, 트랙패드 설정을 제어합니다. |
| `~/.config/hypr/looknfeel.lua` | 간격, 테두리, 애니메이션 및 나머지 외관을 제어합니다. |
| `~/.config/hypr/autostart.lua` | 세션과 함께 시작되는 추가 프로세스를 제어합니다. |
| `~/.config/omarchy/shell.json` | Omarchy 셸을 제어합니다: 바 위치, 레이아웃, 위젯, 그리고 화면 보호기, 잠금, 유휴 시간 설정입니다. |
| `~/.config/foot/foot.ini` | 터미널을 제어합니다(foot가 기본값입니다). |
| `~/.XCompose` | 빠른 접근 이모지와 이름/이메일 자동 완성을 정의합니다. 변경한 후에는 반드시 `omarchy restart xcompose`를 실행하십시오. |

결국 자신의 설정을 조정하기 위해 많은 변경을 하게 된다면, 이 닷파일들을 모두 백업하는 것이 좋습니다. [Stow는 그렇게 하기에 아주 좋은 방법입니다](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### 기본값으로 재설정

구성을 엉망으로 만들었다면, 가벼운 것부터 과감한 것까지 세 단계의 되돌리기 방법이 있습니다:

| 항목 | 방법 | 동작 |
| --- | --- | --- |
| 구성 하나 | Omarchy 메뉴의 _업데이트 > 구성_ | 선택한 구성을 Omarchy의 기본값으로 재설정합니다 |
| 모든 구성 | `omarchy reinstall configs` | 모든 구성을 기본값으로 재설정합니다 |
| 구성 및 패키지 | `omarchy reinstall` | 기본 Omarchy 패키지를 모두 재설치하고, stable 채널로 전환하며(Apple Silicon에서는 edge), 너무 새로운 패키지는 다운그레이드하고, 모든 구성 파일을 재설정합니다 |

세 가지 모두 재설정하는 구성에 대한 사용자의 변경 사항을 덮어씌우므로, 유지하고 싶은 것이 있으면 먼저 복사해 두십시오.

문제가 자신의 편집이 아니라 업데이트 때문에 생긴 것이라면, 대신 [스냅샷으로 롤백](48-system-snapshots.md)하십시오.

### 단축키 변경

기본 단축키처럼 거의 모든 기본값을 `~/.config`에서 변경할 수 있습니다. 예를 들어 [Obsidian](https://obsidian.md/)을 [Joplin](https://joplinapp.org/)으로 바꾸려면(`omarchy pkg add joplin-bin`으로 설치) `~/.config/hypr/bindings.lua`를 편집하십시오:

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind`는 대체 항목을 추가하기 전에 기존 바인딩을 제거합니다. 실행 도우미와 바인딩 옵션을 포함해 `o.bind`와 같은 인수를 받습니다. 바인딩을 추가하려면 `o.bind`를 사용하고, 대체하지 않고 제거하려면 `hl.unbind`를 사용하십시오.

### 세션과 함께 자신의 앱 시작

동기화 데몬, 채팅 앱, 또는 자신의 스크립트처럼 로그인할 때마다 실행하고 싶은 것이 있다면 `~/.config/hypr/autostart.lua`에 넣으십시오:

```lua
o.launch_on_start("my-service")
```

이렇게 하면 명령이 세션의 일부로 시작되므로, 다시 로그아웃할 때 제대로 정리됩니다.

### 자신의 셸 내보내기, 함수, 별칭 추가

Omarchy는 편리한 별칭과 유용한 함수를 많이 제공하지만, 자신의 것을 추가하고 싶어지는 경우도 매우 흔합니다. 별칭, 함수, 내보내기는 `~/.bashrc`에 추가하십시오. 이 파일은 업데이트 때 덮어씌워지지 않습니다. Omarchy 기본값 중 어느 것이든 변경하고 싶다면, 여기서 안전하게 할 수도 있습니다.

### 데스크톱용 환경 변수 설정

그래픽 앱을 포함해 전체 데스크톱이 볼 수 있어야 하는 변수는 `~/.config/uwsm/env.d/` 아래의 파일에 속합니다. Omarchy 세션 도우미는 Hyprland를 시작하기 전에 이 Bash 파일들을 읽습니다. 편집하는 동안에는 작동하는 터미널을 열어 두십시오. 재정의를 비활성화하려면 `env.d` 밖으로 옮기십시오. 변경 때문에 로그인이 막히면 [로그인 복구](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen)를 참조하십시오.

### 자신의 메뉴 항목 추가

Omarchy 메뉴(`Super + Space`)는 `~/.config/omarchy/extensions/omarchy-menu.jsonc`를 편집하여 자신의 행으로 확장할 수 있습니다. 항목은 점으로 구분된 id를 키로 사용하며, 그 id가 트리에서 항목의 위치를 정합니다. 그래서 `personal`은 루트 메뉴에 나타나고 `personal.notes`는 그 안에 나타납니다:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

기존 id를 재사용하면 새 행을 추가하는 대신 그 행을 재정의합니다. 이 파일은 사용 가능한 모든 필드를 주석으로 문서화한 상태로 제공됩니다.

### 시스템 이벤트에서 스크립트 실행

Omarchy는 몇 가지 순간에 훅을 발생시키며, 거기에 자신의 스크립트를 걸 수 있습니다. 훅은 `~/.config/omarchy/hooks/<event>.d/`에 있으며, 이벤트마다 디렉터리가 하나씩 있고, `.sample`로 끝나지 않는 그 안의 모든 파일은 이벤트가 발생할 때 사용자로서 bash로 실행됩니다:

| 이벤트 | 실행 시점 |
| ----- | ------------ |
| `post-boot` | 데스크톱이 시작된 직후 |
| `post-update` | `omarchy update`의 끝 무렵, 패키지, 마이그레이션, 서비스 재시작 이후, mise 도구가 업데이트되기 전 |
| `pre-refresh-pacman` | `omarchy refresh pacman`이 패키지 구성을 다시 동기화한 후, 패키지를 업데이트하기 전; 채널 전환은 같은 새로고침 단계에서 이를 실행합니다 |
| `theme-set` | 테마 변경 후 (테마 이름은 `$1`) |
| `font-set` | 글꼴 변경 후 (글꼴 이름은 `$1`) |
| `battery-low` | 배터리가 부족할 때 (백분율은 `$1`) |

이 디렉터리들 각각에는 이미 훅의 형태를 보여주는 `.sample` 파일이 들어 있습니다. 이름에서 `.sample`을 떼어내면 실제로 작동하게 됩니다. 다른 곳에 작성한 스크립트를 설치하려면 `omarchy hook install post-boot ~/my-hook`를 사용하십시오. 스크립트를 복사해 넣고 실행 가능하게 만듭니다.

패키지 훅에 대한 두 가지 참고 사항:

- `pre-refresh-pacman`은 패키지 트랜잭션 전에 실행되므로, 사용자 지정 저장소나 `IgnorePkg` 줄이 들어가기에 적절한 곳입니다.
- `sudo`를 사용하는 훅은 비밀번호를 다시 묻지 않습니다: `post-update`는 `omarchy update`의 sudo 권한이 아직 유효한 동안 실행되고, `pre-refresh-pacman`은 `omarchy refresh pacman`이 자체적으로 sudo를 사용한 직후에 실행됩니다.

### Omarchy 자체 해킹

자, 이건 당신의 컴퓨터입니다. 원하는 것은 무엇이든 할 수 있습니다. 하지만 내부 Omarchy 파일을 꼭 변경하고 싶다면, `/usr/share/omarchy`를 편집하지 마십시오. 대신 _업데이트 > 채널 > Dev_를 통해 dev 채널로 전환하십시오. 그러면 Omarchy가 `~/omarchy`에 있는 소스 코드의 git 체크아웃에 연결되며, 마음껏 변경할 수 있습니다. 여기서 당신에게 이래라저래라 할 사람은 아무도 없습니다!
