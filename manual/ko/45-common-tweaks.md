# 자주 쓰는 조정

Omarchy의 외관에서 사람들이 가장 자주 바꾸는 작은 변경 사항들이다. 설정 파일이 어디에 있고 어떻게 작동하는지는 [설정 파일](44-dotfiles.md)을 참조하라.

가끔 시스템 업데이트로 인해 설정을 원래 상태로 복원해야 할 때가 있다. 이 경우 변경 사항은 사라지지 않고 원본 옆에 `.bak.<timestamp>` 파일로 보관된다.

뭔가를 망쳤다면 Omarchy 메뉴(`Super + Space`)에서 _Update > Config_를 통해 개별 설정을 복원할 수 있다. _정말로_ 모든 것을 망쳤다면 [기본값으로 재설정](44-dotfiles.md#resetting-to-the-defaults)을 참조하라.

### 트레이 아이콘을 항상 모두 표시하기

기본적으로 Dropbox, 1Password, Steam 같은 트레이 아이콘은 상단 바의 트레이 확장 화살표 뒤에 숨겨져 있으며, 그 위에 커서를 올리면 나타난다. 항상 노출되게 하고 싶다면 확장 화살표를 오른쪽 클릭해 트레이 아이콘 관리자를 연 다음, 계속 보이게 할 아이콘을 고정한다. 절대 보고 싶지 않은 아이콘은 숨길 수도 있다.

### 둥근 창 모서리

Omarchy의 기본 디자인은 각진 모서리이지만, 이를 조금 부드럽게 하고 싶다면 Omarchy 메뉴에서 _Appearance > Windows > Window Corners > Rounded Corners_를 선택하거나 `omarchy hyprland corners rounded`를 실행한다. _Theme Corners_는 테마가 사용하는 방식으로 되돌린다.

직접 반경을 선택하려면 _Theme Corners_(`omarchy hyprland corners theme`) 상태를 유지한다. Rounded와 Sharp는 설정 뒤에 로드되어 이를 덮어쓰기 때문이다. 그런 다음 `~/.config/hypr/looknfeel.lua`에서 rounding의 주석을 해제한다:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### 창 간격 제거하기

노트북 디스플레이에서는 창 간격에 픽셀을 낭비하고 싶어 하지 않는 사람들이 있다(심지어 `Super + Shift + Space`로 끌 수 있는 상단 바도 마찬가지다). Omarchy 메뉴에서 _Appearance > Windows > Window Gaps Off_를 선택하거나 `Super + Shift + Backspace`를 눌러 모든 간격과 테두리를 끈다. 다시 켤 때까지 꺼진 상태로 유지된다.

### 더 잘 보이게 만들기

화면을 읽기 어렵거나 너무 복잡할 때를 위한 몇 가지 설정이 Omarchy에 있다:

- **전체 화면 확대.** `Super + Ctrl + Z`는 포인터가 있는 곳을 확대하며, 이동하면 화면이 포인터를 따라간다. 다시 누르면 더 확대되고, `Super + Ctrl + Alt + Z`를 누르면 완전히 원래 크기로 돌아간다.
- **모든 곳에서 더 큰 텍스트.** 상단 바의 디스플레이 패널에는 다른 모든 것을 키우지 않고 Omarchy 자체 메뉴와 패널, 앱, 터미널의 텍스트를 확대하는 텍스트 크기 설정이 있다. 터미널에서는 `omarchy display text size 16`으로 설정하고, `omarchy display text size reset`으로 되돌린다.
- **모든 것을 더 크게.** `Super + /`는 디스플레이 배율을 한 단계 올리고 `Super + Alt + /`는 한 단계 내린다. [모니터](34-monitors.md)를 참조하라.
- **움직임 없음.** Omarchy 메뉴의 _Appearance > Animations Off_는 애니메이션, 블러, 그림자를 끈다.
- **불투명한 창.** _Appearance > Windows > Window Opacity > Opaque Windows_는 읽고 있는 내용 뒤로 아무것도 비치지 않게 한다.
- **타이핑 대신 받아쓰기.** `Right Alt`를 누른 채 말한다. [받아쓰기](15-text-extraction-dictation.md)를 참조하라.

Omarchy에는 화면 낭독기, 화면 키보드, 고정 키가 포함되어 있지 않다.
