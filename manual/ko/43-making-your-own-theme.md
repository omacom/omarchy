# 나만의 테마 만들기

테마는 `~/.config/omarchy/themes` 안에 있는 폴더입니다. 그 핵심은 색상을 담은 파일 하나인 `colors.toml`이며, Omarchy는 이를 테마를 적용하는 모든 앱에 맞는 설정으로 바꿉니다. 테마가 그 폴더 안에 있기만 하면 테마 선택 메뉴에 포함됩니다.

만드는 방법은 세 가지입니다:

- **에이전트 사용하기.** 에이전트 패널에서 _Vibe Studios > Theme_을 선택하거나, 앱 실행기에서 Theme Studio를 열거나, `omarchy studio theme`을 실행한 뒤 원하는 모습이나 분위기, 장소를 설명하세요. Theme Studio는 에이전트가 작업하는 동안 테마를 데스크톱으로 그려 보여줍니다. 데스크톱을 클릭하면 메뉴와 패널을 볼 수 있고, 다시 클릭하면 배경화면만 볼 수 있으며, 원하는 색상이나 배경화면을 직접 바꾸고, 마음에 들면 _테마 적용_을 누르세요. _전체 테마_에 체크하면 테마가 담을 수 있는 모든 것을 갖춘 테마를 얻을 수 있습니다: 라이트와 다크, 창 모서리, 간격과 테두리, 애니메이션, 반투명 터미널, 메뉴, 커서, 로고. _이 테마에 포함된 항목_은 테마가 가진 것을 보여주고 없는 것을 추가하므로, 간단한 테마도 나중에 키워나갈 수 있습니다.
- **직접 만들기.** 기존 테마 중 하나를 복사해 바탕으로 삼은 뒤(`/usr/share/omarchy/themes`를 보세요) 마음껏 다듬으세요.
- **Aether 사용하기.** 포함된 Aether 애플리케이션을 사용하면 멋진 GUI로 색상을 가지고 놀고 배경을 검색하면서 새 테마를 만들 수 있습니다. `Super + Alt + Space`에서 앱 그리드로 시작하세요.

### colors.toml이 테마를 적용하는 대상

다듬어야 할 주요 파일은 `colors.toml`입니다. 이 파일은 다음 대상의 설정을 생성하는 데 쓰이는 색상 세트를 정의합니다:

- 전체 Omarchy 셸(상단 바, 메뉴, 알림, OSD, 잠금 화면)과 Hyprland
- 터미널(Foot/Alacritty/Ghostty/Kitty)과 btop
- Chrome 및 기타 Chromium 브라우저
- Neovim, Helix, VSCode, Obsidian
- Qt 앱, 앱 아이콘, 입력기, 화면 공유 선택기
- 키보드 백라이트
- 여러 AI 도구(Claude, Pi, Hermes, T3 Code, Herdr)

### 라이트 모드

라이트 모드 테마를 만들려면 `colors.toml` 맨 위에 `mode = "light"`를 설정하세요. 그러면 모든 앱에 대해 자동으로 라이트 모드와 짝을 이룹니다. (테마 루트에 `light.mode`라는 빈 파일을 넣어도 됩니다.)

### 부팅 및 로그인 화면

부팅 시 드라이브 비밀번호를 묻는 화면과 로그인 화면은 테마의 `background` 위에 `accent` 색상으로 Omarchy 로고를 그리고, 비밀번호 입력란은 `foreground` 색상을, 비밀번호가 틀리면 `red` 색상을 사용합니다. 이들을 위해 따로 제공할 것은 없지만, 테마가 제공할 수 있는 것도 있습니다: `splash/unlock.png`는 로고 자리를 대신하고, `splash/shutdown.png`는 종료 화면의 아이콘을 대신합니다. 최대 가로 320, 세로 200픽셀, 16가지 색상의 픽셀 아트로 그리세요. 더 큰 이미지는 그 크기로 축소됩니다. `colors.toml` 옆에 있는 `unlock.png`나 `preview-unlock.png`는 사용되지 않습니다. Apple Silicon Mac에서는 드라이브 비밀번호 화면이 테마와 관계없이 Omarchy의 기본 모습을 유지합니다.

### 시작음

테마는 로그인할 때 소리로 당신을 맞이할 수 있습니다. 약 2초 길이의 `startup.mp3`, `startup.ogg` 또는 `startup.wav`를 테마 루트에 추가하세요; 2.5초를 넘는 부분은 잘립니다. 시작음은 _모양 > 소리 > 시작음_에서 켜기 전까지 꺼져 있으며, 그곳에서는 현재 테마의 소리도 재생해 들어볼 수 있습니다. 다시 들으려면 `omarchy theme startup sound play`를 실행하세요.

### 아이콘, 커서, 화면 보호기와 글꼴

테마는 색상을 넘어 이런 요소들을 각각 직접 가져올 수 있습니다. 테마가 켜져 있는 동안 그것들이 표시되고, 다음 테마로 바꾸면 사람들이 직접 골랐던 것이 돌아옵니다:

- `icons/`는 앱 아이콘을 담으며, [아이콘 세트](39-themes.md)처럼 배치됩니다.
- `cursors/`는 마우스 커서를 담으며, 커서 세트처럼 배치됩니다.
- `screensaver/`는 반복 재생되는 `screensaver.mp4` 또는 그래픽 카드가 그릴 `screensaver.frag` 셰이더를 담습니다.
- `fonts/`는 바, 메뉴, 알림용 글꼴을 담습니다. `family`(글꼴의 이름)와 `file`(폴더 안의 해당 파일)이 하나를 선택합니다: `colors.toml`이 있는 테마에서는 `shell.toml`의 `[font]` 아래에, 전체 테마를 담고 `colors.toml`을 대신하는 `theme.toml`이 있는 테마에서는 `[shell.font]` 아래에 둡니다. 터미널은 사람들이 선택한 글꼴을 유지합니다.

### Omarchy가 다루지 않는 앱 테마 적용하기

위 목록에 없는 앱을 쓴다면 템플릿을 이용해 Omarchy가 그 앱에 테마를 적용하도록 직접 가르칠 수 있습니다. `~/.config/omarchy/themed/`에 생성할 설정 이름에 `.tpl` 확장자를 붙인 파일을 넣고, `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}`부터 `{{ color15 }}`까지, 그리고 팔레트의 나머지를 플레이스홀더로 사용해 설정을 작성하세요. 테마를 바꿀 때마다 파일은 그 테마의 색상으로 다시 생성됩니다.

그 폴더에는 주석이 자세히 달린 `alacritty.toml.tpl.sample`이 있어 복사해 시작할 수 있습니다. 사용할 수 있는 모든 변수와, `#` 없이 색상을 원하거나 십진 RGB로 색상을 원하는 앱을 위한 `_strip` 및 `_rgb` 수정자가 나열되어 있습니다. 여러분의 템플릿이 Omarchy 자체 템플릿보다 우선하므로, 기본 앱에 테마를 적용하는 방식을 덮어쓰는 데에도 사용할 수 있습니다.

### 테마 배포하기

테마를 공유하려면 GitHub 같은 공개 git 서버에 올리세요. 그러면 사람들이 Omarchy 메뉴(`Super + Space`)에서 _모양 > 테마 > 설치_를 이용해 그 URL로 설치할 수 있습니다.

repo 이름을 `omarchy-[themename]-theme`로 지정하면 설치 후 테마 선택 메뉴에 테마가 `[themename]`으로만 올바르게 표시됩니다. 그 `[themename]`이 테마의 디렉터리 이름이 되므로, 거기에는 규칙이 있습니다:

- 문자, 숫자, 밑줄 중 하나로 시작해야 합니다.
- 나머지는 문자, 숫자, `.`, `_`, `+`, `-`를 포함할 수 있습니다.
- 대문자는 자동으로 소문자로 바뀝니다.
- 공백, 따옴표, 영어가 아닌 문자 같은 그 밖의 것은 설치 시 거부됩니다.

따라서 `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, `omarchy-c++-theme` 모두 잘 설치됩니다.

[추가 테마 페이지](https://omarchy.org/themes/)에 여러분의 테마를 추가하려면 [omarchy-site repo](https://github.com/omacom-io/omarchy-site)에 pull request를 보내세요.

### 설치된 테마가 포함할 수 있는 것

다른 사람의 테마를 설치하는 것은 데스크톱의 모습을 바꿔야지, 실행되는 것을 바꿔서는 안 됩니다. 그래서 Omarchy는 두 종류의 테마를 다르게 취급합니다:

- `~/.config/omarchy/themes`에 **직접 작성한 테마**는 원하는 무엇이든 포함할 수 있습니다. 여러분의 컴퓨터이고 여러분의 파일이므로, Omarchy는 그 전부를 적용합니다.
- `omarchy theme install`로 **다른 사람의 repo에서 설치한 테마**는 색상에 관한 모든 것은 유지하고, 컴퓨터에서 코드를 실행할 몇 안 되는 파일은 잃습니다.

설치된 테마에서 삭제되는 파일과 그 이유:

| 파일 | 삭제되는 이유 |
| --- | --- |
| 모든 `.lua` 파일 | 테마의 `hyprland.lua`는 로그인 시 컴포지터가 실행하는 Lua입니다 |
| 터미널 설정(`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | 터미널 설정은 터미널이 시작할 프로그램을 지정합니다 |
| `vscode.json` | 설치할 VSCode 확장을 지정합니다 |

테마에 `theme.toml`이 없는 한, 그 밖의 모든 것은 테마 작성자가 작성한 그대로 동작합니다: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, 배경, 미리보기, 그리고 모든 아이콘, 커서, 화면 보호기와 글꼴이 유지됩니다. 삭제된 것만 여러분의 컴퓨터에서 `colors.toml`로부터 다시 생성됩니다. 따라서 테마를 배포한다면 그런 파일을 중심으로 만들지 마세요. 대신 같은 모습을 `theme.toml`에 넣으면 설치하는 모든 사람에게 동작합니다.

Omarchy는 테마 안에 자체 git repo가 있는지를 보고 두 종류를 구분하는데, 이는 `omarchy theme install`이 클론할 때 남기는 것입니다.

## 전체 테마를 담는 파일 하나

`theme.toml` 하나가 전부 담을 수 있습니다: 색상, 터미널의 투명도 정도, 창의 레이아웃, 간격, 모서리, 그림자와 애니메이션, 바, 메뉴와 패널, 마우스 커서, 그리고 About에 있는 로고. 그러면 그림만 그 옆에 있고, 이전 파일들은 무시됩니다. 테마의 라이트 버전과 다크 버전도 담을 수 있습니다:

```toml
[theme]
mode = "dark"

[hyprland]
rounding = 12

[terminal]
opacity = 0.92

[dark.colors]
background = "#1a1b26"
foreground = "#a9b1d6"
accent = "#7aa2f7"
# and the rest of the palette

[light.colors]
background = "#e1e2e7"
foreground = "#3760bf"
accent = "#2e7de9"
# and the rest of the palette
```

`omarchy theme mode light`와 `omarchy theme mode dark`로 둘 사이를 전환하세요. [모든 설정은 여기에 나열되어 있습니다](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
