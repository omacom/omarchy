# 테마

테마는 전체 시스템의 색상과 배경을 한 번에 설정합니다. Omarchy에는 아름다운 테마가 스물여덟 가지 들어 있습니다. Omarchy 메뉴(`Super + Space`)에서 _Appearance > Theme > Choose_로 선택하거나, `Super + Ctrl + T`를 이용해 테마 선택기로 바로 이동할 수 있습니다.

각 테마는 데스크톱, 터미널, Neovim, Activity Monitor (btop), 브라우저(Chrome, Chromium, Edge 또는 Brave), 그리고 전체 Omarchy 셸, 즉 상단 바, 메뉴, 알림, 볼륨 및 밝기 팝업, 잠금 화면까지 스타일을 입힙니다. Obsidian은 앱 안에서 _Appearance > Themes_를 통해 Omarchy 테마를 수동으로 선택해야 합니다.

테마에는 `Super + Ctrl + W`로 고를 수 있는 배경 이미지 세트가 있습니다. 직접 추가하는 방법은 [배경](40-backgrounds.md)을 참고하세요.

_Vintage Machines_는 끝쪽에 있는 별도의 카드입니다. `Enter`를 눌러 열고 _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_, _Omac OS X_ 중에서 고르면, 자체 아이콘, 포인터, 타이틀바, 바, 화면 보호기를 갖춘 다른 컴퓨터로 전체 데스크톱이 바뀝니다. `Escape`를 누르면 돌아갑니다.

마지막 카드인 _More themes_를 열면 [themes.omarchy.org](https://themes.omarchy.org)에서 커뮤니티가 만든 테마가 열립니다. 입력해서 검색하고, `Enter`를 눌러 고른 테마를 설치하고 전환하세요. _Appearance > Theme > Update_로 최신 버전을 가져옵니다. [나만의 테마 만들기](43-making-your-own-theme.md)도 할 수 있습니다.

### 마우스 커서

_Appearance > Cursors > Choose_를 열면 현재 색상으로 세트를 미리 볼 수 있습니다. 기본값인 **Kite**는 접힌 포인터와 회전하는 링을 갖췄습니다. **Arcade**는 계단식 가장자리와 픽셀 모래시계를 Arcade 아이콘과 짝지었습니다. **Monolith**는 차분한 쪽입니다. 꼬리 없는 쐐기형에 전체적으로 직선 가장자리와 날카로운 모서리를 쓰고, 대기 중에는 블록으로 된 링을 보여줍니다. 세 가지 모두 테마를 바꾸면 그 색상을 따라갑니다. 표준 커서로 돌아가려면 **Adwaita**를 고르세요.

패키지로 설치했든 `~/.local/share/icons`에 직접 넣었든, 직접 설치한 커서 테마도 같은 선택기에 자체 미리보기와 함께 나타납니다. 그 테마들은 자체 색상을 유지합니다.

`omarchy cursors list`, `omarchy cursors current`, `omarchy cursors set Kite`를 실행할 수도 있습니다. Git 저장소에서 세트를 설치하려면 _Appearance > Cursors > Install_을 이용하거나 `omarchy cursors install <git-url>`를 실행하세요. 제거하려면 _Appearance > Cursors > Remove_ 또는 `omarchy cursors remove <name>`을 사용하세요. 사용 중인 세트를 제거하면 Kite로 돌아갑니다.

데스크톱 포인터는 즉시 바뀝니다. 창에 여전히 이전 포인터가 보이면 앱을 종료하고 런처에서 다시 여세요. Qt, Electron, XWayland, Flatpak 앱은 시작할 때 불러온 커서를 계속 유지할 수 있습니다. 이미 열어 둔 터미널은 이전 선택을 자식 프로세스에 넘길 수 있습니다.

### 앱 아이콘

앱 런처와 독의 아이콘은 테마 색상으로 그려지므로 테마와 함께 바뀝니다. 아이콘은 아이콘 세트에서 오며, 테마와 별도로 _Appearance > Icons > Choose_에서 각 세트의 미리보기를 보고, 테마를 고르는 것과 같은 방식으로 고릅니다.

- _Papercraft_가 기본값입니다. 설치되어 오는 모든 것을 하나의 스타일로 그렸습니다. Chrome, HEY, YouTube처럼 로고로 알려진 앱은 그 형태를 유지하고 테마 색상을 입습니다.
- _Arcade_는 같은 앱들을 옛날 게임 콘솔이 그랬듯이 8비트 픽셀 아트로 그립니다.
- _Original_은 모든 앱을 만든 사람이 준 아이콘 그대로 보여줍니다.

#### 아이콘 세트 설치와 만들기

다른 사람이 만든 아이콘 세트는 _Appearance > Icons > Install_(또는 `omarchy icons install <git url>`)로 설치할 수 있고, _Appearance > Icons > Remove_에서 다시 제거할 수 있습니다. _Appearance > Icons > Update_는 설치한 세트의 최신 버전을 가져옵니다.

직접 만들려면 아이콘을 `~/.config/omarchy/icons/<name>/`에 넣으세요. 앱당 파일 하나씩, 앱의 `.desktop` 파일(런처 항목)의 `Icon=` 줄을 따라 이름을 짓습니다.

- `.svg`로 끝나는 파일은 그대로 표시됩니다.
- `.svg.tpl`로 끝나는 파일은 테마 색상으로 그려집니다. 색상이 들어갈 자리에 `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}`, `{{ icon_orange }}` 중 하나를 쓰세요.
- 선택기에 세트를 표시하려면 `preview.png`를 추가하세요. 없으면 Omarchy가 아이콘으로 미리보기를 그립니다.

`/usr/share/omarchy/icons/papercraft/`에 있는 기본 세트에서 시작하면 좋습니다. 기본 세트의 아이콘 하나만 바꾸려면 내 버전을 `~/.config/omarchy/icons/papercraft/`에 넣으세요.

### 부팅과 로그인

컴퓨터가 시작할 때 드라이브 비밀번호를 묻는 화면과 로그인 화면도 테마를 따릅니다. 테마를 바꿀 때마다 그 배경, 텍스트, 강조색, 빨간색을 가져오고, 테마에 자체 그림이 있으면 Omarchy 로고 대신 그 그림을 쓰므로, 따로 고를 잠금 해제 디자인은 없습니다. 테마는 종료 화면용 그림도 가질 수 있습니다. Apple Silicon Mac에서는 드라이브 비밀번호 화면이 어떤 테마에서도 Omarchy 기본 모습을 유지합니다.

![세 가지 테마의 드라이브 비밀번호 화면, 각 화면의 Omarchy 로고와 비밀번호 입력란이 해당 테마 색상으로 표시됨](images/themes-login.webp)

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
