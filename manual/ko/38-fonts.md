# 글꼴

Omarchy는 기본적으로 JetBrainsMono Nerd Font를 터미널 글꼴과 시스템 글꼴로 모두 사용합니다. 단, 중국 본토용 설치(`cn` 지역)는 예외로 Maple Mono CN으로 시작합니다(아래 참조).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

Omarchy 메뉴(`Super + Space`)의 _Appearance > Font_ 메뉴에서 이를 변경할 수 있습니다. 그러면 터미널, 바, 그리고 고정폭 글꼴을 요청하는 모든 곳에서 고정폭 글꼴이 설정됩니다.

Omarchy 메뉴의 _Install > Style > Font_를 통해 다른 인기 있는 프로그래밍 글꼴도 설치할 수 있습니다. Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka, Maple Mono CN을 모두 클릭 한 번으로 설치할 수 있으며, 바와 터미널의 글리프가 계속 작동하도록 Nerd Font 버전으로 제공됩니다. 하나를 설치하면 전체 시스템도 그 글꼴로 전환되며, _Appearance > Font_에서 언제든지 다시 전환할 수 있습니다.

## 중국어, 일본어, 한국어

중국어, 일본어, 한국어는 많은 문자를 공유하지만 일부 문자는 다르게 그립니다. 그래서 같은 문자라도 한 독자에게는 제대로 보여도 다른 독자에게는 낯설게 보일 수 있습니다. _Setup > Region > Language_에서 이들 언어 중 하나를 선택하거나 해당 언어의 입력 방식을 선택하면 그에 맞는 형태가 설정됩니다. 직접 선택하려면 터미널에서 `omarchy font cjk jp`, `kr`, `sc`, `tc`(대만) 또는 `hk`(홍콩)를 실행하세요. `omarchy font cjk default`는 일본어 형태인 시스템의 선택으로 되돌아갑니다. 웹 페이지나 문서가 자체 언어로 표시한 텍스트는 그 언어의 형태를 유지하고, 데스크톱 전체도 이들 언어 중 하나로 설정되어 있는 동안에는 그 언어의 형태를 유지합니다.

중국어를 표시하는 터미널에서는 Maple Mono CN이 한자 문자를 직접 그리며, 각 문자는 정확히 두 셀 너비이고 라틴 문자와 아이콘과 같은 스타일로 그려집니다. 중국 본토용 설치는 이 글꼴로 시작합니다. 이 글꼴은 중국 본토 형태의 한자를 직접 그리기 때문에 위의 형태 설정과 페이지나 문서가 텍스트에 태그한 언어는 폴백 글꼴에만 적용됩니다. Maple Mono가 고정폭 글꼴인 곳에서는 고정폭 텍스트의 한자가 이 글꼴의 방식으로 그려집니다.
