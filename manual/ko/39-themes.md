# 테마

테마는 전체 시스템의 색상과 배경을 한 번에 설정합니다. Omarchy에는 아름다운 테마가 스물세 가지 포함되어 있습니다. Omarchy 메뉴(`Super + Space`)에서 _Appearance > Theme_을 통해 테마를 선택하거나, `Super + Ctrl + T`를 사용해 테마 선택기로 바로 이동할 수 있습니다.

각 테마는 데스크톱, 터미널, Neovim, Activity Monitor(btop), 브라우저(Chrome, Chromium, Edge 또는 Brave), 그리고 상단 바, 메뉴, 알림, 볼륨 및 밝기 팝업, 잠금 화면을 포함한 전체 Omarchy 셸의 스타일을 지정합니다. Obsidian의 경우 앱 안에서 _Appearance > Themes_를 통해 Omarchy 테마를 수동으로 선택해야 합니다.

테마에는 `Super + Ctrl + W`를 사용해 선택할 수 있는 배경 이미지 세트가 있습니다. 직접 추가하는 방법은 [배경](40-backgrounds.md)을 참조하세요.

[추가 테마 페이지](https://omarchy.org/themes/)에서 더 많은 테마를 찾을 수도 있고, [나만의 테마 만들기](43-making-your-own-theme.md)도 가능합니다.

### 마우스 커서

_Appearance > Cursors_를 열어 현재 색상으로 세트를 미리 볼 수 있습니다. **Kite**에는 접힌 포인터와 회전하는 링이 있습니다. **Arcade**는 계단 모양 가장자리와 픽셀 모래시계를 Arcade 아이콘과 짝지어 사용합니다. 두 가지 모두 테마를 변경하면 그 색상을 따릅니다. 표준 커서로 돌아가려면 **Adwaita**를 선택하세요.

직접 설치한 커서 테마는 패키지에서 설치했든 `~/.local/share/icons`에 넣었든 같은 선택기에 자체 미리보기와 함께 표시됩니다. 해당 테마는 자체 색상을 그대로 유지합니다.

`omarchy cursors list`, `omarchy cursors current`, `omarchy cursors set Kite`를 실행할 수도 있습니다. _Install > Style > Cursors_에서 Git 저장소로 세트를 설치하거나 `omarchy cursors install <git-url>`를 사용해 설치하세요. 제거하려면 _Remove > Cursors_ 또는 `omarchy cursors remove <name>`를 사용하세요. 활성 세트를 제거하면 Adwaita로 돌아갑니다.

데스크톱 포인터는 즉시 변경됩니다. 창에 여전히 이전 포인터가 표시되면 런처에서 앱을 종료하고 다시 여세요. Qt, Electron, XWayland 및 Flatpak 앱은 시작 시 불러온 커서를 그대로 유지할 수 있습니다. 이미 열어 둔 터미널은 이전 선택을 자식 프로세스에 전달할 수 있습니다.

### 앱 아이콘

앱 런처와 독에 있는 아이콘은 사용 중인 테마의 색상으로 그려지므로 테마와 함께 변경됩니다. 아이콘은 아이콘 세트에서 가져오며, 테마와 별도로 _Appearance > Icons_에서 각 세트의 미리보기를 보고 테마를 고르는 것과 같은 방식으로 선택합니다.

- _Papercraft_가 기본값입니다. 설치된 모든 항목을 하나의 스타일로 그립니다. Chrome, HEY, YouTube처럼 로고로 알려진 앱은 형태는 그대로 유지하고 테마의 색상을 입습니다.
- _Arcade_는 같은 앱들을 옛날 게임 콘솔이 그렸을 법한 8-bit 픽셀 아트로 그립니다.
- _Original_은 모든 앱을 제작자가 제공한 아이콘 그대로 표시합니다.

#### 아이콘 세트 설치 및 만들기

다른 사람이 만든 아이콘 세트는 _Install > Style > Icons_에서 설치하거나(`omarchy icons install <git url>`), _Remove > Icons_에서 다시 제거할 수 있습니다. _Update > Extra Icons_는 설치한 세트의 최신 버전을 가져옵니다.

직접 만들려면 아이콘을 `~/.config/omarchy/icons/<name>/`에 넣으세요. 앱당 파일 하나씩, 앱의 `.desktop` 파일(런처 항목)에 있는 `Icon=` 줄을 따서 이름을 정합니다.

- `.svg`로 끝나는 파일은 그대로 표시됩니다.
- `.svg.tpl`로 끝나는 파일은 테마의 색상으로 그려집니다. 색상이 들어갈 자리에 `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` 또는 `{{ icon_orange }}`를 쓰세요.
- 선택기에 세트를 표시하려면 `preview.png`를 추가하세요. 없으면 Omarchy가 아이콘을 이용해 미리보기를 그립니다.

`/usr/share/omarchy/icons/papercraft/`에 있는 기본 세트에서 시작하는 것이 좋습니다. 기본 세트의 아이콘 하나만 바꾸려면 만든 버전을 `~/.config/omarchy/icons/papercraft/`에 넣으세요.

### 부팅 및 로그인

컴퓨터가 시작될 때 드라이브 비밀번호를 묻는 화면과 로그인 화면도 테마를 따릅니다. 테마를 전환할 때마다 배경, 텍스트, 강조 색상, 빨간색을 가져오므로 별도로 선택할 잠금 해제 디자인은 없습니다. Apple Silicon Mac에서는 드라이브 비밀번호 화면이 어떤 테마를 사용하든 Omarchy의 기본 모습을 유지합니다.

![테마 세 가지로 표시된 드라이브 비밀번호 화면, 각 화면에는 해당 테마의 색상으로 Omarchy 로고와 비밀번호 입력란이 있다](images/themes-login.webp)

### 테마

 ![tokyo-night](../themes/tokyo-night/preview.png)
_Tokyo Night_

 ![catppuccin](../themes/catppuccin/preview.png)
_Catppuccin_

 ![lumon](../themes/lumon/preview.png)
_Lumon_

 ![ethereal](../themes/ethereal/preview.png)
_Ethereal_

 ![everforest](../themes/everforest/preview.png)
_Everforest_

 ![gruvbox](../themes/gruvbox/preview.png)
_Gruvbox_

 ![miasma](../themes/miasma/preview.png)
_Miasma_

 ![hackerman](../themes/hackerman/preview.png)
_Hackerman_

 ![jade-horse](../themes/jade-horse/preview.png)
_Jade Horse_

 ![kanagawa](../themes/kanagawa/preview.png)
_Kanagawa_

 ![nord](../themes/nord/preview.png)
_Nord_

 ![matte-black](../themes/matte-black/preview.png)
_Matte Black_

 ![vantablack](../themes/vantablack/preview.png)
_Vantablack_

 ![ristretto](../themes/ristretto/preview.png)
_Ristretto_

 ![afterglow](../themes/afterglow/preview.png)
_Afterglow_

 ![flexoki-light](../themes/flexoki-light/preview.png)
_Flexoki Light_

 ![rose-pine](../themes/rose-pine/preview.png)
_Rose Pine_

 ![catppuccin-latte](../themes/catppuccin-latte/preview.png)
_Catppuccin Latte_

 ![white](../themes/white/preview.png)
_White_

 ![last-horizon](../themes/last-horizon/preview.png)
_Last Horizon_

 ![lupine](../themes/lupine/preview.png)
_Lupine_

 ![solitude](../themes/solitude/preview.png)
_Solitude_

 ![starship](../themes/starship/preview.png)
_Starship_
