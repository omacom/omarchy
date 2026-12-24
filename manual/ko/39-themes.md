# 테마

테마는 전체 시스템의 색상과 배경을 한 번에 설정합니다. Omarchy에는 아름다운 테마가 23개 들어 있습니다. Omarchy 메뉴(`Super + Space`)의 _모양 > 테마_에서 선택하거나, `Super + Ctrl + T`를 눌러 테마 선택기로 바로 이동할 수 있습니다.

각 테마는 데스크톱, 터미널, Neovim, Activity Monitor(btop), 브라우저(Chrome, Chromium, Edge 또는 Brave), 그리고 상단 바, 메뉴, 알림, 볼륨 및 밝기 팝업, 잠금 화면을 아우르는 전체 Omarchy 셸의 스타일을 바꿉니다. Obsidian에서는 앱 내부의 _모양 > 테마_에서 Omarchy 테마를 직접 선택해야 합니다.

테마마다 배경 이미지 세트가 있어 `Super + Ctrl + W`로 그중에서 고를 수 있습니다. 직접 추가하는 방법은 [배경](40-backgrounds.md)을 참고하세요.

[추가 테마 페이지](https://omarchy.org/themes/)에서 더 많은 테마를 찾거나, 직접 [테마를 만들](43-making-your-own-theme.md) 수도 있습니다.

### 마우스 커서

_모양 > 커서_를 열면 현재 색상으로 각 세트의 미리보기를 볼 수 있습니다. 기본값인 **Kite**는 접힌 모양의 포인터와 회전하는 링을 사용합니다. **Arcade**는 계단형 테두리와 픽셀 모래시계를 Arcade 아이콘과 조합합니다. 두 커서 모두 테마를 바꾸면 색상을 따라 바뀝니다. 표준 커서로 돌아가려면 **Adwaita**를 선택하세요.

패키지로 설치하거나 `~/.local/share/icons`에 넣어 직접 설치한 커서 테마도 같은 선택기에 자체 미리보기와 함께 나타납니다. 이런 커서는 자체 색상을 그대로 유지합니다.

`omarchy cursors list`, `omarchy cursors current`, `omarchy cursors set Kite`를 실행할 수도 있습니다. _설치 > 스타일 > 커서_에서 Git 저장소로 세트를 설치하거나 `omarchy cursors install <git-url>`을 사용하세요. 제거하려면 _제거 > 커서_를 사용하거나 `omarchy cursors remove <name>`을 실행하세요. 사용 중인 세트를 제거하면 Kite로 돌아갑니다.

데스크톱 포인터는 즉시 바뀝니다. 창에 이전 포인터가 계속 표시되면 런처에서 앱을 종료했다가 다시 여세요. Qt, Electron, XWayland, Flatpak 앱은 시작할 때 불러온 커서를 계속 쓸 수 있습니다. 이미 열어 둔 터미널은 이전 선택을 자식 프로세스에 넘길 수 있습니다.

### 앱 아이콘

앱 런처와 독의 아이콘은 테마 색상으로 그려지므로 테마와 함께 바뀝니다. 아이콘은 아이콘 세트에서 가져오며, 테마와 별도로 _모양 > 아이콘_에서 테마를 고르는 것과 같은 방식으로 각 세트의 미리보기를 보고 선택합니다:

- _Papercraft_가 기본값입니다: 설치된 모든 항목을 하나의 스타일로 그립니다. Chrome, HEY, YouTube처럼 로고로 알려진 앱은 형태를 유지한 채 테마 색상을 입습니다.
- _Arcade_는 같은 앱들을 옛날 게임 콘솔처럼 8비트 픽셀 아트로 그립니다.
- _Original_은 모든 앱을 만든 사람이 제공한 아이콘으로 표시합니다.

#### 아이콘 세트 설치 및 제작

다른 사람이 만든 아이콘 세트는 _설치 > 스타일 > 아이콘_(또는 `omarchy icons install <git url>`)으로 설치할 수 있고, _제거 > 아이콘_에서 다시 제거할 수 있습니다. _업데이트 > 추가 아이콘_은 설치한 세트의 최신 버전을 가져옵니다.

직접 만들려면 `~/.config/omarchy/icons/<name>/`에 아이콘을 앱당 파일 하나씩 넣고, 앱의 `.desktop` 파일(런처 항목)의 `Icon=` 줄을 따서 이름을 정하세요:

- `.svg`로 끝나는 파일은 그대로 표시됩니다.
- `.svg.tpl`로 끝나는 파일은 테마 색상으로 그려집니다: 색상이 들어갈 자리에 `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` 또는 `{{ icon_orange }}`를 쓰세요.
- 선택기에 세트를 표시하려면 `preview.png`를 추가하세요. 없으면 Omarchy가 아이콘으로 미리보기를 그립니다.

`/usr/share/omarchy/icons/papercraft/`에 있는 기본 세트에서 시작하는 것이 좋습니다. 기본 세트의 아이콘 하나만 바꾸려면 `~/.config/omarchy/icons/papercraft/`에 내 버전을 넣으세요.

### 부팅 및 로그인

컴퓨터가 시작될 때 드라이브 비밀번호를 묻는 화면과 로그인 화면도 테마를 따릅니다. 테마를 바꿀 때마다 배경, 텍스트, 강조, 빨간색을 가져오므로, 잠금 해제용 디자인을 따로 고를 필요가 없습니다. Apple Silicon Mac에서는 드라이브 비밀번호 화면이 테마와 관계없이 Omarchy의 기본 모습을 유지합니다.

![세 가지 테마로 표시한 드라이브 비밀번호 화면, 각 화면의 Omarchy 로고와 비밀번호 필드가 해당 테마 색상으로 표시됨](images/themes-login.webp)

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
