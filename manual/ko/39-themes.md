# 테마

테마는 전체 시스템의 색상과 배경을 한 번에 정한다. Omarchy에는 아름다운 테마가 스물세 가지 들어 있다. Omarchy 메뉴(`Super + Space`)에서 _외관 > 테마 > 선택_으로 테마를 고르거나, `Super + Ctrl + T`로 테마 선택 화면으로 바로 이동할 수 있다.

각 테마는 데스크톱, 터미널, Neovim, Activity Monitor(btop), 브라우저(Chrome, Chromium, Edge 또는 Brave), 그리고 상단 바, 메뉴, 알림, 볼륨 및 밝기 팝업, 잠금 화면으로 이루어진 전체 Omarchy 셸의 스타일을 정한다. Obsidian에서는 앱 안에서 _외관 > 테마_로 Omarchy 테마를 직접 선택해야 한다.

테마마다 배경 이미지가 여러 장 들어 있어서 `Super + Ctrl + W`로 골라 쓸 수 있다. 직접 추가하는 방법은 [배경](40-backgrounds.md)을 참고하라.

더 많은 테마는 [추가 테마 페이지](https://omarchy.org/themes/)에서 찾거나, [직접 테마 만들기](43-making-your-own-theme.md)를 할 수도 있다.

### 마우스 커서

현재 색상으로 각 세트를 미리 보려면 _외관 > 커서 > 선택_을 열어라. 기본값인 **Kite**는 접힌 모양의 포인터와 빙글빙글 도는 고리를 쓴다. **Arcade**는 계단 모양의 가장자리와 픽셀 모래시계를 Arcade 아이콘과 짝짓는다. **Monolith**는 점잖은 놈이다: 꼬리 없는 쐐기, 전반적으로 곧은 가장자리와 딱딱한 모서리, 그리고 대기 중에는 블록으로 된 고리가 나타난다. 세 가지 모두 테마를 바꾸면 그 색상을 따른다. 표준 커서로 돌아가려면 **Adwaita**를 선택하라.

패키지로 설치했든 `~/.local/share/icons`에 직접 넣었든, 스스로 설치한 커서 테마도 같은 선택 화면에 자체 미리보기와 함께 나타난다. 이 테마들은 자기 색상을 유지한다.

`omarchy cursors list`, `omarchy cursors current`, `omarchy cursors set Kite`를 실행할 수도 있다. Git 저장소에서 세트를 설치하려면 _외관 > 커서 > 설치_를 이용하거나 `omarchy cursors install <git-url>`를 실행하라. 삭제하려면 _외관 > 커서 > 삭제_를 이용하거나 `omarchy cursors remove <name>`를 실행하라. 사용 중인 세트를 삭제하면 Kite로 돌아간다.

데스크톱 포인터는 즉시 바뀐다. 창에 이전 포인터가 여전히 보이면 앱을 종료하고 런처에서 다시 열어라. Qt, Electron, XWayland, Flatpak 앱은 시작할 때 불러온 커서를 계속 쓸 수 있다. 이미 열어 둔 터미널은 이전 선택을 자식 프로세스에 물려줄 수 있다.

### 앱 아이콘

앱 런처와 독의 아이콘은 테마 색상으로 그려지므로 테마와 함께 바뀐다. 이 아이콘들은 아이콘 세트에서 오며, 테마와 따로 _외관 > 아이콘 > 선택_에서 고른다. 테마를 고를 때와 마찬가지로 각 세트의 미리보기를 보고 고르면 된다:

- _Papercraft_가 기본값이다: 설치된 모든 것이 한 가지 스타일로 그려진다. Chrome, HEY, YouTube처럼 로고로 알려진 앱은 그 모양을 유지하고 테마 색상을 입는다.
- _Arcade_는 같은 앱들을 옛날 게임기가 그랬듯 8비트 픽셀 아트로 그린다.
- _Original_은 모든 앱을 만든 사람이 부여한 아이콘 그대로 보여준다.

#### 아이콘 세트 설치하고 만들기

다른 사람이 만든 아이콘 세트는 _외관 > 아이콘 > 설치_(또는 `omarchy icons install <git url>`)로 설치할 수 있고, _외관 > 아이콘 > 삭제_에서 다시 삭제할 수 있다. _외관 > 아이콘 > 업데이트_는 설치한 세트의 최신 버전을 가져온다.

직접 만들려면 아이콘을 `~/.config/omarchy/icons/<name>/`에 넣어라. 앱당 파일 하나씩, 앱의 `.desktop` 파일(런처 항목)에 있는 `Icon=` 줄의 이름을 따라 파일명을 정한다:

- `.svg`로 끝나는 파일은 그대로 표시된다.
- `.svg.tpl`로 끝나는 파일은 테마 색상으로 그려진다: 색상이 들어갈 자리에 `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}`, `{{ icon_orange }}` 중 하나를 쓰면 된다.
- 선택 화면에 세트를 보여주려면 `preview.png`를 추가하라. 없으면 Omarchy가 아이콘들로 미리보기를 그린다.

`/usr/share/omarchy/icons/papercraft/`에 있는 기본 세트에서 시작하면 좋다. 기본 세트의 아이콘 하나만 바꾸려면 만든 버전을 `~/.config/omarchy/icons/papercraft/`에 넣어라.

### 부팅과 로그인

컴퓨터가 시작할 때 드라이브 비밀번호를 묻는 화면과 로그인 화면도 테마를 따른다. 테마를 바꿀 때마다 이 화면들은 그 테마의 배경, 텍스트, 강조, 빨간색을 가져오고, 테마에 자체 그림이 있으면 Omarchy 로고 대신 그 그림을 쓴다. 그래서 잠금 해제 디자인을 따로 고를 필요가 없다. 테마에는 종료 화면용 그림도 들어 있을 수 있다. Apple Silicon Mac에서는 드라이브 비밀번호 화면이 어떤 테마를 써도 Omarchy 기본 모양을 유지한다.

![세 가지 테마로 표시한 드라이브 비밀번호 화면, 각 화면의 Omarchy 로고와 비밀번호 입력란이 해당 테마 색상으로 표시된다](images/themes-login.webp)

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
