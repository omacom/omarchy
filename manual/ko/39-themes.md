# 테마

테마는 전체 시스템의 색상과 배경을 한 번에 설정합니다. Omarchy에는 아름다운 테마가 23개 들어 있습니다. Omarchy 메뉴(`Super + Space`)의 _Appearance > Theme_에서 테마를 선택하거나, `Super + Ctrl + T`를 눌러 테마 선택 화면으로 바로 이동할 수 있습니다.

각 테마는 데스크톱, 터미널, Neovim, Activity Monitor(btop), 브라우저(Chrome, Chromium, Edge 또는 Brave), 그리고 전체 Omarchy 셸의 스타일을 바꿉니다: 상단 바, 메뉴, 알림, 볼륨 및 밝기 팝업, 잠금 화면이 모두 바뀝니다. Obsidian의 경우 앱 안에서 _Appearance > Themes_를 통해 Omarchy 테마를 직접 선택해야 합니다.

테마마다 배경 이미지 세트가 있으며, `Super + Ctrl + W`를 눌러 그중에서 고를 수 있습니다. 직접 배경을 추가하는 방법은 [배경](40-backgrounds.md)을 참고하세요.

[추가 테마 페이지](https://omarchy.org/themes/)에서 더 많은 테마를 찾을 수도 있고, [나만의 테마 만들기](43-making-your-own-theme.md)를 통해 직접 만들 수도 있습니다.

### 앱 아이콘

앱 실행기와 독에 있는 아이콘은 테마의 색상으로 그려지므로 테마와 함께 바뀝니다. 아이콘은 아이콘 세트에서 가져오며, 테마와 별도로 _Appearance > Icons_에서 각 세트의 미리보기를 보며 테마를 고르는 것과 같은 방식으로 선택합니다:

- _Papercraft_가 기본값입니다: 설치된 모든 것이 하나의 스타일로 그려집니다. Chrome, HEY, YouTube처럼 로고로 알려진 앱은 그 모양을 유지한 채 테마의 색상을 입습니다.
- _Arcade_는 같은 앱들을 오래된 게임 콘솔처럼 8비트 픽셀 아트로 그립니다.
- _Original_은 모든 앱을 제작자가 제공한 아이콘 그대로 보여줍니다.

#### 아이콘 세트 설치 및 만들기

다른 사람이 만든 아이콘 세트는 _Install > Style > Icons_(또는 `omarchy icons install <git url>`)로 설치할 수 있고, _Remove > Icons_에서 다시 제거할 수 있습니다. _Update > Extra Icons_는 설치한 세트의 최신 버전을 가져옵니다.

나만의 아이콘 세트를 만들려면 아이콘을 `~/.config/omarchy/icons/<name>/`에 넣으세요. 앱당 파일 하나씩, 앱의 `.desktop` 파일(실행기 항목)의 `Icon=` 줄을 따서 이름을 붙입니다:

- `.svg`로 끝나는 파일은 그대로 표시됩니다.
- `.svg.tpl`로 끝나는 파일은 테마의 색상으로 그려집니다: 색상이 들어갈 자리에 `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` 또는 `{{ icon_orange }}`를 쓰세요.
- 선택 화면에 세트를 표시하려면 `preview.png`를 추가하세요. 없으면 Omarchy가 아이콘으로 미리보기를 그립니다.

기본 세트인 `/usr/share/omarchy/icons/papercraft/`에서 시작하는 것이 좋습니다. 기본 세트의 아이콘 하나만 바꾸려면 내 버전을 `~/.config/omarchy/icons/papercraft/`에 넣으세요.

### 부팅 및 로그인

컴퓨터가 시작될 때 드라이브 비밀번호를 묻는 화면과 로그인 화면도 테마를 따릅니다. 테마를 바꿀 때마다 배경, 텍스트, 강조, 빨간색이 테마에 맞게 바뀌므로 잠금 해제 디자인을 따로 고를 필요가 없습니다. Apple Silicon Mac에서는 드라이브 비밀번호 화면이 테마와 관계없이 Omarchy의 기본 모습을 유지합니다.

![세 가지 테마의 드라이브 비밀번호 화면, 각 화면의 Omarchy 로고와 비밀번호 입력란이 해당 테마의 색상으로 표시됨](images/themes-login.webp)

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
