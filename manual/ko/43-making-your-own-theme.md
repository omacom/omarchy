# 나만의 테마 만들기

테마는 `~/.config/omarchy/themes` 안에 있는 폴더입니다. 그 중심에는 색상을 담은 파일 하나, `colors.toml`이 있는데, Omarchy는 이를 테마를 적용하는 모든 앱에 맞는 설정으로 바꿉니다. 테마가 그 폴더 안에 있기만 하면 테마 선택 메뉴에 포함됩니다.

만드는 방법은 세 가지가 있습니다.

- **에이전트로.** 에이전트 패널에서 _멋진 것 만들기 > 테마_를 선택하거나, 앱 런처에서 Theme Studio를 열거나, `omarchy studio theme`을 실행한 뒤 원하는 모습, 분위기, 장소를 설명하세요. 에이전트가 작업하는 동안 Theme Studio는 테마를 데스크톱으로 그려 보여줍니다. 데스크톱을 클릭하면 창 없이 배경화면만 볼 수 있고, 색상이나 배경화면을 직접 바꿀 수도 있으며, 마음에 들면 _테마 적용_을 누르세요.
- **손으로 직접.** 기존 테마 중 하나를 기반 삼아 복사한 뒤( `/usr/share/omarchy/themes`를 보세요) 마음껏 다듬으세요.
- **Aether로.** 포함된 Aether 애플리케이션을 사용하면 사랑스러운 GUI로 색상을 가지고 놀고 배경을 검색하면서 새 테마를 만들 수 있습니다. `Super + Alt + Space`의 앱 그리드에서 실행하세요.

### colors.toml이 테마를 적용하는 대상

다듬어야 할 메인 파일은 `colors.toml`입니다. 이 파일은 다음을 위한 설정을 생성하는 데 쓰이는 색상 세트를 정의합니다.

- Omarchy 셸 전체(상단 바, 메뉴, 알림, OSD, 잠금 화면)와 Hyprland
- 터미널(Foot/Alacritty/Ghostty/Kitty)과 btop
- Chrome 및 기타 Chromium 브라우저
- Neovim, Helix, VSCode, Obsidian
- Qt 앱, 앱 아이콘, 입력 방식, 화면 공유 선택기
- 키보드 백라이트
- 여러 AI 도구(Claude, Pi, Hermes, T3 Code, Herdr)

### 라이트 모드

라이트 모드 테마를 만들고 있다면, `colors.toml` 맨 위에 `mode = "light"`를 설정하세요. 그러면 모든 앱에 라이트 모드가 자동으로 함께 적용됩니다. (테마 루트에 `light.mode`라는 빈 파일을 넣어도 됩니다.)

### 부팅 및 로그인 화면

부팅 시 드라이브 비밀번호를 묻는 화면과 로그인 화면은 테마의 `background` 위에 `accent` 색상으로 Omarchy 로고를 그리고, 비밀번호 입력란은 `foreground`로, 비밀번호가 틀렸을 때는 `red`로 표시합니다. 이를 위해 추가로 넣을 것은 없으며, 테마의 `unlock.png`나 `preview-unlock.png`는 사용되지 않습니다. Apple Silicon Mac에서는 드라이브 비밀번호 화면이 테마와 관계없이 Omarchy 기본 모습을 유지합니다.

### Omarchy가 지원하지 않는 앱에 테마 적용하기

위 목록에 없는 앱을 사용한다면 템플릿으로 Omarchy가 그 앱에 테마를 적용하도록 가르칠 수 있습니다. 생성할 설정 파일 이름에 `.tpl` 확장자를 붙여 `~/.config/omarchy/themed/`에 파일을 넣고, `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}`부터 `{{ color15 }}`까지, 그리고 나머지 팔레트를 플레이스홀더로 사용해 설정을 작성하세요. 테마를 바꿀 때마다 파일이 그 테마의 색상으로 다시 생성됩니다.

그 폴더에는 주석이 충분히 달린 `alacritty.toml.tpl.sample`이 있으니 복사해 쓰세요. 사용할 수 있는 모든 변수와, `#` 없이 색상을 원하거나 십진수 RGB로 색상을 원하는 앱을 위한 `_strip` 및 `_rgb` 수정자가 나열되어 있습니다. 여러분의 템플릿이 Omarchy 자체 템플릿보다 우선하므로, 기본 앱에 테마가 적용되는 방식을 재정의하는 데도 사용할 수 있습니다.

### 테마 배포하기

테마를 공유하려면 GitHub 같은 공개 git 서버에 올리세요. 그러면 다른 사람들이 그 URL로 Omarchy 메뉴(`Super + Space`)의 _모양 > 테마 > 설치_를 이용해 설치할 수 있습니다.

저장소 이름을 `omarchy-[themename]-theme`로 지으면 설치 후 테마 선택 메뉴에 `[themename]`으로만 올바르게 표시됩니다. 그 `[themename]`이 테마의 디렉터리 이름이 되므로 규칙이 있습니다.

- 글자, 숫자, 밑줄 중 하나로 시작해야 합니다.
- 나머지는 글자, 숫자, `.`, `_`, `+`, `-`를 포함할 수 있습니다.
- 대문자는 소문자로 바뀝니다.
- 공백, 따옴표, 영어가 아닌 문자 같은 그 외 문자는 설치 시 거부됩니다.

그래서 `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, `omarchy-c++-theme` 모두 문제없이 설치됩니다.

[omarchy-site 저장소](https://github.com/omacom-io/omarchy-site)에 pull request를 보내면 테마를 [추가 테마 페이지](https://omarchy.org/themes/)에 추가할 수 있습니다.

### 설치된 테마에 들어갈 수 있는 것

다른 사람의 테마를 설치하면 데스크톱의 모습은 바뀌어야 하지만, 실행되는 것까지 바뀌어서는 안 됩니다. 그래서 Omarchy는 두 종류의 테마를 다르게 취급합니다.

- `~/.config/omarchy/themes`에 **직접 작성한 테마**에는 원하는 무엇이든 넣을 수 있습니다. 여러분의 컴퓨터이고 여러분의 파일이니, Omarchy는 그 전부를 적용합니다.
- `omarchy theme install`로 **다른 사람의 저장소에서 설치한 테마**는 색상에 관한 모든 것을 유지하고, 컴퓨터에서 코드를 실행하게 될 소수의 파일을 잃습니다.

설치된 테마에서 삭제되는 것과 그 이유는 다음과 같습니다.

| 파일 | 삭제되는 이유 |
| --- | --- |
| 모든 `.lua` 파일 | 테마의 `hyprland.lua`는 로그인 시 컴포지터가 실행하는 Lua입니다 |
| 터미널 설정(`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | 터미널 설정은 터미널이 시작할 프로그램을 지정합니다 |
| `vscode.json` | 설치할 VSCode 확장을 지정합니다 |

그 밖의 모든 것은 테마 작성자가 작성한 그대로 동작합니다. `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, 배경화면과 미리보기는 모두 유지됩니다. 삭제된 것만 여러분의 컴퓨터에서 `colors.toml`로부터 다시 생성됩니다. 그러니 테마를 배포한다면 그런 파일을 중심으로 만들지 마세요.

Omarchy는 테마 안에 자체 git 저장소가 있는지를 보고 두 종류를 구분하는데, 이는 `omarchy theme install`이 클론할 때 남기는 것입니다.
