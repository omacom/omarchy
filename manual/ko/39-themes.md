# 테마

테마는 전체 시스템의 색상과 배경을 한 번에 설정합니다. Omarchy에는 아름다운 테마 서른 가지가 들어 있습니다. Omarchy 메뉴(`Super + Space`)에서 _Appearance > Theme > Choose_를 통해 선택하거나, `Super + Ctrl + T`를 사용해 테마 선택기로 바로 이동할 수 있습니다.

각 테마는 데스크톱, 터미널, Neovim, Activity Monitor(btop), 브라우저(Chrome, Chromium, Edge 또는 Brave), 그리고 상단 바, 메뉴, 알림, 볼륨 및 밝기 팝업, 잠금 화면을 포함한 전체 Omarchy 셸의 스타일을 바꿉니다. Obsidian에서는 앱 안에서 _Appearance > Themes_를 통해 Omarchy 테마를 직접 선택해야 합니다.

테마에는 `Super + Ctrl + W`를 사용해 고를 수 있는 배경 이미지 세트가 있습니다. 직접 추가하는 방법은 [배경](40-backgrounds.md)을 참고하세요.

_Vintage Machines_는 끝부분 가까이에 있는 별도의 카드입니다. `Enter`를 눌러 열고 _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_, _Omac OS X_ 중에서 선택하세요. 이 테마들은 자체 아이콘, 포인터, 타이틀바, 바, 화면 보호기, 잠금 화면으로 전체 데스크톱을 다른 컴퓨터로 바꿔줍니다. `Escape`를 누르면 돌아갑니다.

마지막 카드인 _More themes_를 열면 [themes.omarchy.org](https://themes.omarchy.org)에 있는 커뮤니티가 만든 테마가 열립니다. 입력해서 검색하고, `Enter`를 눌러 선택한 테마를 설치하고 그 테마로 전환하세요. _Appearance > Theme > Update_를 사용하면 최신 버전을 가져옵니다. [나만의 테마 만들기](43-making-your-own-theme.md)도 가능합니다.

### 마우스 커서

_Appearance > Cursors > Choose_를 열면 현재 색상으로 세트를 미리 볼 수 있습니다. 기본값인 **Kite**는 접힌 포인터와 회전하는 링을 가지고 있습니다. **Arcade**는 계단식 가장자리와 픽셀 모래시계를 Arcade 아이콘과 짝을 맞춥니다. **Monolith**는 차분한 쪽입니다: 꼬리가 없는 쐐기, 전체적으로 곧은 가장자리와 단단한 모서리, 그리고 대기 상태를 나타내는 블록 링을 가지고 있습니다. 세 가지 모두 테마를 바꾸면 색상을 따라갑니다. 표준 커서로 돌아가려면 **Adwaita**를 선택하세요.

패키지에서 설치하거나 `~/.local/share/icons`에 넣어 직접 설치한 커서 테마는 자체 미리보기와 함께 같은 선택기에 나타납니다. 그 테마들은 자체 색상을 유지합니다.

`omarchy cursors list`, `omarchy cursors current`, `omarchy cursors set Kite`를 실행할 수도 있습니다. _Appearance > Cursors > Install_에서, 또는 `omarchy cursors install <git-url>`로 Git 저장소에서 세트를 설치하세요. 제거하려면 _Appearance > Cursors > Remove_ 또는 `omarchy cursors remove <name>`을 사용하세요. 활성 세트를 제거하면 Kite로 돌아갑니다.

데스크톱 포인터는 즉시 바뀝니다. 창에 여전히 이전 포인터가 표시되면 앱을 종료하고 런처에서 다시 여세요. Qt, Electron, XWayland, Flatpak 앱은 시작할 때 불러온 커서를 유지할 수 있습니다. 이미 열어 둔 터미널은 이전 선택을 자식 프로세스에 전달할 수 있습니다.

### 앱 아이콘

앱 런처와 독의 아이콘은 테마 색상으로 그려지므로 테마와 함께 바뀝니다. 아이콘은 아이콘 세트에서 가져오며, 테마를 고르는 것과 같은 방식으로 각 세트의 미리보기를 보고 _Appearance > Icons > Choose_에서 테마와 별도로 선택합니다:

- _Papercraft_가 기본값입니다: 설치된 모든 것이 한 가지 스타일로 그려집니다. Chrome, HEY, YouTube처럼 로고로 알려진 앱은 형태를 유지하고 테마 색상을 입습니다.
- _Arcade_는 같은 앱들을 옛날 게임 콘솔이 그랬을 법한 8비트 픽셀 아트로 그립니다.
- _Cutout_은 종이 가장자리가 있는 대담한 손으로 오려낸 인쇄물처럼 그립니다. _Bound_에 함께 제공되는 세트입니다.
- _Original_은 모든 앱을 제작자가 제공한 아이콘으로 표시합니다.

#### 아이콘 세트 설치 및 제작

_Appearance > Icons > Install_(또는 `omarchy icons install <git url>`)로 다른 사람이 만든 아이콘 세트를 설치할 수 있고, _Appearance > Icons > Remove_에서 다시 제거할 수 있습니다. _Appearance > Icons > Update_는 설치한 세트의 최신 버전을 가져옵니다.

나만의 세트를 만들려면 아이콘을 `~/.config/omarchy/icons/<name>/`에 넣으세요. 앱당 파일 하나씩, 앱의 `.desktop` 파일(런처 항목)의 `Icon=` 줄을 따서 이름을 붙입니다:

- `.svg`로 끝나는 파일은 그대로 표시됩니다.
- `.svg.tpl`로 끝나는 파일은 테마 색상으로 그려집니다: 색상이 들어갈 자리에 `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}`, `{{ icon_orange }}` 중 하나를 쓰세요.
- 선택기에 세트를 표시하려면 `preview.png`를 추가하세요. 없으면 Omarchy가 아이콘으로 미리보기를 그립니다.

`/usr/share/omarchy/icons/papercraft/`에 있는 기본 세트에서 시작하는 것이 좋습니다. 기본 세트의 아이콘 하나만 바꾸려면 내 버전을 `~/.config/omarchy/icons/papercraft/`에 넣으세요.

### 부팅 및 로그인

컴퓨터가 시작될 때 드라이브 비밀번호를 묻는 화면과 로그인 화면도 테마를 따릅니다. 테마를 전환할 때마다 그 테마의 배경, 텍스트, 강조 색상과 빨간색을 적용하고, 테마에 자체 그림이 있으면 Omarchy 로고 대신 그 그림을 사용하므로, 별도로 선택할 잠금 해제 디자인은 없습니다. 테마는 종료 화면용 그림도 가질 수 있습니다. Apple Silicon Mac에서는 어떤 테마를 써도 드라이브 비밀번호 화면이 Omarchy 기본 모습을 유지합니다.

![The drive password screen in three themes, each with the Omarchy logo and password field in that theme's colors](images/themes-login.webp)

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

 ![bound](../themes/bound/preview.png)
_Bound_

 ![giants](../themes/giants/preview.png)
_Giants_
