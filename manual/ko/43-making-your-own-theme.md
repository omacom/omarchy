# 나만의 테마 만들기

테마는 `~/.config/omarchy/themes` 안의 폴더이다. 그 중심에는 색상 파일 하나인 `colors.toml`이 있으며, Omarchy는 이를 테마를 적용하는 모든 앱에 맞는 설정으로 변환한다. 테마가 그 폴더 안에 있는 한 테마 선택 메뉴에 포함된다.

만드는 방법은 세 가지이다:

- **에이전트를 이용하는 방법.** 에이전트 패널에서 _Vibe Studios > Theme_을 선택하거나, 앱 실행기에서 Theme Studio를 열거나, `omarchy studio theme`을 실행한 다음, 원하는 모습이나 분위기, 장소를 설명한다. Theme Studio는 에이전트가 작업하는 동안 테마를 데스크톱으로 그려 보여준다. 데스크톱을 클릭하면 메뉴와 패널을 볼 수 있고, 다시 클릭하면 배경화면만 볼 수 있으며, 색상이나 배경화면을 직접 변경하고 마음에 들면 _Apply theme_을 누른다. _A full theme_에 체크하면 테마가 담을 수 있는 모든 것을 갖춘 테마를 얻을 수 있다: 라이트와 다크, 창 모서리, 간격과 테두리, 애니메이션, 투명한 터미널, 메뉴, 커서, 로고. _In this theme_은 테마가 갖춘 것을 보여주고 부족한 것을 추가하므로, 간단한 테마도 나중에 확장할 수 있다.
- **직접 만드는 방법.** 기존 테마 중 하나를 베이스로 복사한 뒤(`/usr/share/omarchy/themes`를 살펴보라), 마음껏 다듬는다.
- **Aether를 이용하는 방법.** 포함된 Aether 애플리케이션을 사용하면 멋진 GUI로 색상을 가지고 놀고 배경을 검색하면서 새 테마를 만들 수 있다. `Super + Alt + Space`로 앱 그리드에서 시작한다.

### colors.toml이 테마를 적용하는 대상

주로 다듬어야 할 파일은 `colors.toml`이다. 이는 다음 대상의 설정을 생성하는 데 사용되는 색상 세트를 정의한다:

- Omarchy 셸 전체(상단 바, 메뉴, 알림, OSD, 잠금 화면)와 Hyprland
- 터미널(Foot/Alacritty/Ghostty/Kitty)과 btop
- Chrome과 기타 Chromium 브라우저
- Neovim, Helix, VSCode, Obsidian
- Qt 앱, 앱 아이콘, 입력 방식, 화면 공유 선택기
- 키보드 백라이트
- 여러 AI 도구(Claude, Pi, Hermes, T3 Code, Herdr)

### 라이트 모드

라이트 모드 테마를 만든다면 `colors.toml` 맨 위에 `mode = "light"`를 설정하라. 그러면 모든 앱에 라이트 모드가 자동으로 짝지어진다. (테마 루트에 `light.mode`라는 빈 파일을 넣어도 된다.)

### 부팅 및 로그인 화면

부팅 시 드라이브 비밀번호를 묻는 화면과 로그인 화면은 테마의 `background` 위에 `accent` 색상으로 Omarchy 로고를 그리고, 비밀번호 필드는 `foreground`로, 비밀번호가 틀렸을 때는 `red`로 표시한다. 이들을 위해 추가로 넣어야 할 것은 없지만, 테마가 넣을 수도 있다: `splash/unlock.png`는 로고 자리를 대신하고, `splash/shutdown.png`는 종료 화면의 아이콘을 대신한다. 최대 320 x 200 픽셀, 16가지 색상의 픽셀 아트로 그려라. 더 큰 이미지는 그 크기로 축소된다. `colors.toml` 옆에 있는 `unlock.png`나 `preview-unlock.png`는 사용되지 않는다. Apple Silicon Mac에서는 드라이브 비밀번호 화면이 테마와 관계없이 Omarchy의 기본 모습을 유지한다.

### 시작 소리

테마는 로그인할 때 소리로 당신을 맞이할 수 있다. 약 2초 길이의 `startup.mp3`, `startup.ogg` 또는 `startup.wav`를 테마 루트에 추가하라; 2.5초를 넘는 부분은 잘린다. 시작 소리는 _Appearance > Sounds > Startup_에서 켜기 전까지 꺼져 있으며, 그곳에서는 현재 테마의 소리를 재생해 들어볼 수도 있다. 다시 듣고 싶으면 `omarchy theme startup sound play`를 실행하라.

### 아이콘, 커서, 화면 보호기와 글꼴

테마는 색상을 넘어 각각을 직접 가져올 수 있다. 테마가 적용되는 동안 그것들이 표시되고, 사람들이 직접 골랐던 것은 다음 테마와 함께 돌아온다:

- `icons/`에는 앱 아이콘이 들어 있으며, [아이콘 세트](39-themes.md)처럼 구성된다.
- `cursors/`에는 마우스 커서가 들어 있으며, 커서 세트처럼 구성된다.
- `screensaver/`에는 반복 재생되는 `screensaver.mp4` 또는 그래픽 카드가 그릴 `screensaver.frag` 셰이더가 들어 있다.
- `fonts/`에는 바, 메뉴, 알림용 글꼴이 들어 있다. 글꼴 이름인 `family`와 폴더 안의 파일인 `file`로 하나를 선택한다: `colors.toml`이 있는 테마는 `shell.toml`의 `[font]` 아래에, `theme.toml`이 있는 테마는 `[shell.font]` 아래에 둔다. `theme.toml`은 테마 전체를 담고 `colors.toml`을 대신한다. 터미널은 사람들이 고른 글꼴을 유지한다. 단, `theme.toml`의 `[terminal]` 아래에 `font`가 있으면 예외이다.

### Omarchy가 다루지 않는 앱에 테마 적용하기

위 목록에 없는 앱을 사용한다면 템플릿으로 Omarchy가 그 앱에 테마를 적용하도록 직접 가르칠 수 있다. `~/.config/omarchy/themed/`에 생성할 설정 파일 이름에 `.tpl` 확장자를 붙인 파일을 넣고, `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}`부터 `{{ color15 }}`까지와 나머지 팔레트를 플레이스홀더로 사용해 설정을 작성하라. 테마를 전환할 때마다 파일은 해당 테마의 색상으로 다시 생성된다.

그 폴더에는 복사해서 쓸 수 있는, 주석이 충실히 달린 `alacritty.toml.tpl.sample`이 있다. 사용할 수 있는 모든 변수와, `#` 없이 색상을 원하거나 10진수 RGB로 색상을 원하는 앱을 위한 `_strip` 및 `_rgb` 수정자가 나열되어 있다. 당신의 템플릿이 Omarchy 자체 템플릿보다 우선하므로, 기본 제공 앱에 테마가 적용되는 방식을 재정의하는 데에도 사용할 수 있다.

### 테마 배포하기

테마를 공유하려면 GitHub 같은 공개 git 서버에 올려라. 그러면 사람들은 Omarchy 메뉴(`Super + Space`)의 _Appearance > Theme > Install_에서 해당 URL로 테마를 설치할 수 있다.

저장소 이름을 `omarchy-[themename]-theme`로 지으면 설치 후 테마 선택 메뉴에 테마가 `[themename]`으로만 올바르게 표시된다. 그 `[themename]`이 테마의 디렉터리 이름이 되므로 규칙이 있다:

- 문자, 숫자 또는 밑줄로 시작해야 한다.
- 나머지는 문자, 숫자, `.`, `_`, `+`, `-`를 포함할 수 있다.
- 대문자는 자동으로 소문자로 변환된다.
- 공백, 따옴표, 영어가 아닌 문자 등 그 외의 것은 설치 시 거부된다.

따라서 `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, `omarchy-c++-theme`은 모두 문제없이 설치된다.

[omarchy-site 저장소](https://github.com/omacom-io/omarchy-site)에 pull request를 보내면 테마를 [추가 테마 페이지](https://omarchy.org/themes/)에 추가할 수 있다.

### 설치된 테마가 포함할 수 있는 것

다른 사람의 테마를 설치하면 데스크톱이 실행하는 것이 아니라 데스크톱의 모습이 바뀌어야 한다. 그래서 Omarchy는 두 종류의 테마를 다르게 취급한다:

- **직접 작성한 테마**는 `~/.config/omarchy/themes`에 있으며 원하는 것은 무엇이든 포함할 수 있다. 당신의 컴퓨터이고 당신의 파일이며, Omarchy는 그 전부를 적용한다.
- `omarchy theme install`로 **다른 사람의 저장소에서 설치한 테마**는 색상에 관한 모든 것을 유지하고, 컴퓨터에서 코드를 실행할 몇 안 되는 파일은 잃는다.

설치된 테마에서 제외되는 것과 그 이유:

| 파일 | 제외 이유 |
| --- | --- |
| 모든 `.lua` 파일 | 테마의 `hyprland.lua`는 로그인 시 컴포지터가 실행하는 Lua이다 |
| 터미널 설정(`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | 터미널 설정은 터미널이 시작할 프로그램을 지정한다 |
| `vscode.json` | 설치할 VSCode 확장을 지정한다 |

테마에 `theme.toml`이 없는 한, 나머지는 모두 테마 작성자가 쓴 그대로 작동한다: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, 배경, 미리보기, 그리고 아이콘, 커서, 화면 보호기, 글꼴은 모두 유지된다. 제외된 것만 당신의 컴퓨터에서 `colors.toml`로부터 다시 생성된다. 따라서 테마를 배포한다면 그런 파일을 중심으로 만들지 마라. 대신 같은 모습을 `theme.toml`에 넣어라. 그러면 설치하는 모든 사람에게 작동한다.

Omarchy는 테마 안에 자체 git 저장소가 있는지를 보고 두 종류를 구분한다. 이는 `omarchy theme install`이 클론할 때 남기는 것이다.

## 테마 전체를 담는 파일 하나

`theme.toml` 하나에 모든 것을 담을 수 있다: 색상, 터미널 투명도, 창 레이아웃, 간격, 모서리, 그림자, 애니메이션, 제목 표시줄과 사진 프레임, 바, 메뉴와 패널, 마우스 커서, 정보(About)의 로고. 그러면 그림만 그 옆에 있고, 이전 파일들은 무시된다. 테마의 라이트 버전과 다크 버전도 담을 수 있다:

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

`omarchy theme mode light`와 `omarchy theme mode dark`로 전환한다. [모든 설정은 여기에 나열되어 있다](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
